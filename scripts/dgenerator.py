#!/usr/bin/env python3
#
# Copyright 2025 The Khronos Group Inc.
#
# SPDX-License-Identifier: Apache-2.0

import os
import re
from generator import (GeneratorOptions,
                       MissingGeneratorOptionsConventionsError,
                       MissingGeneratorOptionsError, MissingRegistryError,
                       OutputGenerator, noneStr, write)

class DGeneratorOptions(GeneratorOptions):
    """DGeneratorOptions - subclass of GeneratorOptions.

    Adds options used by DOutputGenerator objects during D language module
    generation."""

    def __init__(self,
                 prefixText='',
                 genFuncPointers=True,
                 apicall='',
                 apientry='',
                 apientryp='',
                 alignFuncParam=0,
                 appendHandleId=False,
                 # Arguments ignored by D generator but passed by genvk.py
                 protectFile=None,
                 protectFeature=None,
                 protectProto=None,
                 protectProtoStr=None,
                 misracstyle=None,
                 misracppstyle=None,
                 moduleName='vulkan_api',
                 imports=None,

                 manualVideoTypes=False,
                 genLoader=True,
                 **kwargs
                 ):
        super().__init__(**kwargs)
        self.prefixText = prefixText
        self.genFuncPointers = genFuncPointers
        self.apicall = apicall
        self.apientry = apientry
        self.apientryp = apientryp
        self.alignFuncParam = alignFuncParam
        self.appendHandleId = appendHandleId
        self.moduleName = moduleName
        self.imports = imports if imports else []
        self.manualVideoTypes = manualVideoTypes
        self.genLoader = genLoader
        self.codeGenerator = True


class DOutputGenerator(OutputGenerator):
    """Generates D-language API interfaces."""

    # Section ordering
    TYPE_SECTIONS = ['include', 'define', 'basetype', 'handle', 'enum',
                     'group', 'bitmask', 'funcpointer', 'struct']
    ALL_SECTIONS = TYPE_SECTIONS + ['commandPointer', 'command']

    # D keyword set for escaping
    D_KEYWORDS = {
        'module', 'version', 'pure', 'cast', 'ref', 'out', 'in', 'lazy',
        'alias', 'immutable', 'shared', 'init', 'typeid', 'align', 'asm',
        'body', 'const', 'debug', 'delegate', 'enum', 'export', 'extern',
        'final', 'finally', 'foreach', 'foreach_reverse', 'function',
        'import', 'inout', 'interface', 'invariant', 'is', 'macro', 'mixin',
        'new', 'nothrow', 'override', 'package', 'pragma', 'private',
        'protected', 'public', 'return', 'scope', 'static', 'struct',
        'super', 'switch', 'template', 'this', 'throw', 'true', 'try',
        'typedef', 'typeof', 'union', 'unittest', 'while', 'with',
        '__gshared', '__traits', '__vector', '__parameters'
    }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.sections = {section: [] for section in self.ALL_SECTIONS}
        self.feature_not_empty = False
        self.generated_names = set()
        
        # Loader lists
        self.global_cmds = []
        self.instance_cmds = []
        self.device_cmds = []
        
        self.handle_types = set()

    def mapDType(self, typeName):
        """Map C types to D types."""
        # Optional Handle ID suffix
        if self.genOpts.appendHandleId and typeName in self.handle_types:
            return typeName + 'Id'
            
        mapping = {
            'uint32_t': 'uint',
            'uint64_t': 'ulong',
            'uint16_t': 'ushort',
            'uint8_t': 'ubyte',
            'int32_t': 'int',
            'int64_t': 'long',
            'int16_t': 'short',
            'int8_t': 'byte',
            'size_t': 'size_t',
            'float': 'float',
            'double': 'double',
            'char': 'char',
            'void': 'void',
            'int': 'int',
            'long': 'long',
        }
        return mapping.get(typeName, typeName)

    TYPO_FIXES = {
        'nullptr': 'null',
    }

    def cleanValue(self, value):
        """Clean C-style integer values for D and fix common typos."""
        if value is None:
            return None
        
        # Replace nullptr with null (case sensitive from C)
        if value == 'nullptr':
            return 'null'
            
        # Replace numeric hex/dec suffixes (e.g., 0x...ULL with 0x...uL, 5ULL with 5uL)
        # We ensure it's a numeric literal by checking for digits or 0x prefix
        # and using word boundaries to avoid mangling identifiers.
        value = re.sub(r'\b(0[xX][0-9a-fA-F]+)[Uu][Ll][Ll]\b', r'\1uL', value)
        value = re.sub(r'\b([0-9]+)[Uu][Ll][Ll]\b', r'\1uL', value)
        value = re.sub(r'\b(0[xX][0-9a-fA-F]+)[Ll][Ll]\b', r'\1L', value)
        value = re.sub(r'\b([0-9]+)[Ll][Ll]\b', r'\1L', value)
        
        # Replace (float)1.0f with 1.0f
        value = re.sub(r'\(float\)', '', value)
        
        # Apply typo fixes (avoid partial matches that would double up letters)
        for typo, fix in self.TYPO_FIXES.items():
            if typo in value:
                value = value.replace(typo, fix)
            
        return value

    def makeDParamDecl(self, param):
        """Format a parameter or member for D."""
        # Accumulate parts
        type_parts = []
        text = noneStr(param.text)
        # Strip struct/union keywords which are not used in D type decls
        text = text.replace('struct ', '').replace('union ', '')
        type_parts.append(text)
        
        name_str = ''
        suffix = ''
        after_name = False
        
        for child in param:
            if child.tag == 'type':
                type_parts.append(self.mapDType(noneStr(child.text)))
                tail = noneStr(child.tail)
                # Strip bitfields :24 and struct/union keywords
                tail = re.sub(r':\s*\d+', '', tail)
                type_parts.append(tail.replace('struct ', '').replace('union ', ''))
            elif child.tag == 'name':
                name_str = noneStr(child.text)
                suffix += noneStr(child.tail)
                after_name = True
            elif after_name:
                # Accumulate everything after name (like [ <enum>... ] )
                suffix += (noneStr(child.text) + noneStr(child.tail))
                # Strip bitfields from suffix too (unlikely but possible)
                suffix = re.sub(r':\s*\d+', '', suffix)
            else:
                # Elements before name (like pointers between type and name)
                text = noneStr(child.text)
                type_parts.append(text.replace('struct ', '').replace('union ', ''))
                tail = noneStr(child.tail)
                tail = re.sub(r':\s*\d+', '', tail)
                type_parts.append(tail.replace('struct ', '').replace('union ', ''))
        
        # Join and apply typo fixes to the type and name
        full_type = "".join(type_parts).strip()
        for typo, fix in self.TYPO_FIXES.items():
            full_type = full_type.replace(typo, fix)
            name_str = name_str.replace(typo, fix)
        
        # D specific: Move array suffix from name to type
        if '[' in suffix:
            # Clean up suffix (remove spaces for D array syntax)
            clean_suffix = suffix.replace(' ', '').strip()
            full_type += clean_suffix
            suffix = ''
            
        # Refine const handling
        if 'const' in full_type:
            # Simple transitive const for D: const(Type)* bits
            
            # Count pointers
            ptr_count = full_type.count('*')
            # Strip all const and * to get base type
            base_type = full_type.replace('const', '').replace('*', '').strip()
            # Reconstruct
            if ptr_count == 1:
                full_type = f"const({base_type})*"
            elif ptr_count == 2:
                full_type = f"const({base_type}*)*"
            else:
                # Fallback for higher indirection or no pointers
                full_type = full_type.replace('const ', 'const(')
                if 'const(' in full_type:
                    if '*' in full_type:
                        full_type = full_type.replace('*', ')*', 1)
                    else:
                        full_type += ')'

        # Escape D keywords
        if name_str in self.D_KEYWORDS:
            name_str += '_'

        return f"{full_type} {name_str}".strip()

    def beginFile(self, genOpts):
        super().beginFile(genOpts)
        if genOpts.prefixText:
            for s in genOpts.prefixText:
                write(s, file=self.outFile)
        self.newline()
        write(f'module {genOpts.moduleName};', file=self.outFile)
        self.newline()
        for imp in genOpts.imports:
             write(f'public import {imp};', file=self.outFile)
        write('import std.bitmanip;', file=self.outFile)
        write("import std.string;", file=self.outFile)
        write("import core.sys.windows.windows;", file=self.outFile)
        write("import core.sys.posix.dlfcn;", file=self.outFile)
        self.newline()
        
        if genOpts.genLoader:
            write("extern(System) void sharedStub() {", file=self.outFile)
            write("    import std.stdio;", file=self.outFile)
            write('    stderr.writeln("Missing symbol called");', file=self.outFile)
            write('    assert(0, "Attempted to call a missing Vulkan function");', file=self.outFile)
            write("}", file=self.outFile)
            self.newline()
            
        write('extern(System):', file=self.outFile)
        self.newline()

    def endFile(self):
        # Write out loader functions
        if not self.genOpts.genLoader:
            super().endFile()
            return

        write("\n// Dynamic Loader", file=self.outFile)
        
        # loadGlobal
        write("void loadVulkanGlobal(string libName = \"vulkan-1.dll\") {", file=self.outFile)
        write("    version(Windows) {", file=self.outFile)
        write("        auto lib = LoadLibraryA(toStringz(libName));", file=self.outFile)
        write("        if (!lib) throw new Exception(\"Failed to load Vulkan library\");", file=self.outFile)
        write("        auto getInstanceProcAddr = cast(PFN_vkGetInstanceProcAddr) GetProcAddress(lib, \"vkGetInstanceProcAddr\");", file=self.outFile)
        write("    } else version(Posix) {", file=self.outFile)
        write("        auto lib = dlopen(toStringz(libName), RTLD_NOW);", file=self.outFile)
        write("        if (!lib) throw new Exception(\"Failed to load Vulkan library\");", file=self.outFile)
        write("        auto getInstanceProcAddr = cast(PFN_vkGetInstanceProcAddr) dlsym(lib, \"vkGetInstanceProcAddr\");", file=self.outFile)
        write("    }", file=self.outFile)
        write("    if (!getInstanceProcAddr) throw new Exception(\"Failed to load vkGetInstanceProcAddr\");", file=self.outFile)
        write("    vkGetInstanceProcAddr = getInstanceProcAddr;", file=self.outFile)
        
        for cmd in self.global_cmds:
            if cmd == 'vkGetInstanceProcAddr': continue 
            write(f"    {cmd} = cast(PFN_{cmd}) vkGetInstanceProcAddr(null, \"{cmd}\");", file=self.outFile)
            write(f"    if (!{cmd}) {cmd} = cast(PFN_{cmd}) &sharedStub;", file=self.outFile)
        write("}", file=self.outFile)

        # loadInstance
        write("\nvoid loadVulkanInstance(VkInstance instance) {", file=self.outFile)
        write("    vkGetDeviceProcAddr = cast(PFN_vkGetDeviceProcAddr) vkGetInstanceProcAddr(instance, \"vkGetDeviceProcAddr\");", file=self.outFile)
        write("    if (!vkGetDeviceProcAddr) vkGetDeviceProcAddr = cast(PFN_vkGetDeviceProcAddr) &sharedStub;", file=self.outFile)
        
        for cmd in self.instance_cmds:
            if cmd == 'vkGetDeviceProcAddr': continue
            write(f"    {cmd} = cast(PFN_{cmd}) vkGetInstanceProcAddr(instance, \"{cmd}\");", file=self.outFile)
            write(f"    if (!{cmd}) {cmd} = cast(PFN_{cmd}) &sharedStub;", file=self.outFile)
        write("}", file=self.outFile)

        # loadDevice
        write("\nvoid loadVulkanDevice(VkDevice device) {", file=self.outFile)
        # Optimized loading for vkGetDeviceProcAddr (safe reload)
        write("    if (vkGetDeviceProcAddr && vkGetDeviceProcAddr != cast(PFN_vkGetDeviceProcAddr)&sharedStub) {", file=self.outFile)
        write("        auto optimizedGetDeviceProcAddr = cast(PFN_vkGetDeviceProcAddr) vkGetDeviceProcAddr(device, \"vkGetDeviceProcAddr\");", file=self.outFile)
        write("        if (optimizedGetDeviceProcAddr) vkGetDeviceProcAddr = optimizedGetDeviceProcAddr;", file=self.outFile)
        write("    }", file=self.outFile)
        
        for cmd in self.device_cmds:
            if cmd == 'vkGetDeviceProcAddr': continue
            write(f"    {cmd} = cast(PFN_{cmd}) vkGetDeviceProcAddr(device, \"{cmd}\");", file=self.outFile)
            write(f"    if (!{cmd}) {cmd} = cast(PFN_{cmd}) &sharedStub;", file=self.outFile)
        write("}", file=self.outFile)

        # reportVulkanSupport
        write("\nvoid reportVulkanSupport() {", file=self.outFile)
        write("    import std.stdio;", file=self.outFile)
        write("    writefln(\"Vulkan Loader Results:\");", file=self.outFile)
        write("    ", file=self.outFile)
        write("    int total = 0, missing = 0;", file=self.outFile)
        
        # Check Global
        write("    writefln(\"  Global:\");", file=self.outFile)
        for cmd in self.global_cmds:
            write(f"    total++; if (cast(void*){cmd} == cast(void*)&sharedStub) {{ missing++; writefln(\"    ! MISSING: {cmd}\"); }}", file=self.outFile)
            
        # Check Instance
        write("    writefln(\"  Instance:\");", file=self.outFile)
        for cmd in self.instance_cmds:
             write(f"    total++; if (cast(void*){cmd} == cast(void*)&sharedStub) {{ missing++; writefln(\"    ! MISSING: {cmd}\"); }}", file=self.outFile)

        # Check Device
        write("    writefln(\"  Device:\");", file=self.outFile)
        for cmd in self.device_cmds:
             write(f"    total++; if (cast(void*){cmd} == cast(void*)&sharedStub) {{ missing++; writefln(\"    ! MISSING: {cmd}\"); }}", file=self.outFile)
             
        write("    writefln(\"  Summary: %d/%d functions loaded.\", total - missing, total);", file=self.outFile)
        write("}", file=self.outFile)

        # Finish up
        write("\n// Feature End", file=self.outFile)
        super().endFile()

    def beginFeature(self, interface, emit):
        super().beginFeature(interface, emit)
        self.sections = {section: [] for section in self.ALL_SECTIONS}
        self.feature_not_empty = False

    def endFeature(self):
        if self.emit and self.feature_not_empty:
            self.newline()
            write(f'// {self.featureName}', file=self.outFile)
            for section in self.TYPE_SECTIONS:
                if self.sections[section]:
                    write('\n'.join(self.sections[section]), file=self.outFile)
            if self.genOpts.genFuncPointers and self.sections['commandPointer']:
                write('\n'.join(self.sections['commandPointer']), file=self.outFile)
            if self.sections['command']:
                write('\n'.join(self.sections['command']), file=self.outFile)
        super().endFeature()

    def genType(self, typeinfo, name, alias):
        super().genType(typeinfo, name, alias)
        typeElem = typeinfo.elem
        category = typeElem.get('category')
        requires = typeElem.get('requires')
        
        if category in ('struct', 'union'):
            self.genStruct(typeinfo, name, alias)
            return

        if name in self.generated_names:
            return

        section = category
        body = ''
        
        if alias:
            body = f"alias {name} = {alias};"
        elif category == 'define':
            if name == 'VK_MAKE_API_VERSION':
                body = "uint VK_MAKE_API_VERSION(uint variant, uint major, uint minor, uint patch) { return (variant << 29) | (major << 22) | (minor << 12) | patch; }"
            elif name == 'VK_MAKE_VIDEO_STD_VERSION':
                body = "uint VK_MAKE_VIDEO_STD_VERSION(uint major, uint minor, uint patch) { return (major << 22) | (minor << 12) | patch; }"
            elif name.startswith('VK_API_VERSION_') and not name.endswith('_H_'):
                pass 
            else:
                # Try to extract constant value from define
                # <type category="define">#define <name>VK_MAX_...</name> 256</type>
                full_text = "".join(typeElem.itertext())
                match = re.search(r'#define\s+' + re.escape(name) + r'\s+(.*)', full_text)
                if match:
                    val = match.group(1).strip()
                    # Remove comments
                    if '//' in val:
                        val = val.split('//')[0].strip()
                    # Strip C suffixes
                    val = self.cleanValue(val)
                    if val.startswith('(') and val.endswith(')'):
                        val = val[1:-1]
                    body = f"enum {name} = {val};"
        elif category == 'funcpointer':
            # Parse funcpointer declaration
            # typedef void (VKAPI_PTR *PFN_vkAllocationFunction)(...);
            full_text = "".join(typeElem.itertext())
            # Use re.S (DOTALL) to handle multiline declarations
            m = re.search(r'typedef\s+(.*?)\s*\(\s*VKAPI_PTR\s*\*.*?\)\s*\((.*?)\);', full_text, re.S)
            if m:
                ret_type = self.mapDType(m.group(1).strip())
                params_raw = m.group(2).strip()
                params_raw = re.sub(r'\s+', ' ', params_raw) # Normalize whitespace
                
                params = []
                if params_raw and params_raw != 'void':
                    for p in params_raw.split(','):
                        p = p.strip()
                        # Handle C function pointer parameters if they exist
                        # (Vulkan has some nested ones occasionally)
                        if '(' in p and ')' in p:
                            params.append(p) # Raw fallback
                            continue
                            
                        p_parts = p.rsplit(' ', 1)
                        if len(p_parts) == 2:
                            ptype = self.mapDType(p_parts[0].strip())
                            pname = p_parts[1].strip()
                            # Handle pointer in ptype
                            if pname.startswith('*'):
                                ptype += '*'
                                pname = pname[1:]
                            params.append(f"{ptype} {pname}")
                        else:
                            params.append(self.mapDType(p))
                body = f"alias {name} = {ret_type} function({', '.join(params)});"
        elif category == 'handle':
            self.handle_types.add(name)
            if self.genOpts.appendHandleId:
                name = name + 'Id'
            # Always use opaque pointers for strict type safety
            body = f"struct {name}_handle; alias {name} = {name}_handle*;"
        elif category == 'basetype':
            type_inner = typeElem.find('type')
            if type_inner is not None:
                body = f"alias {name} = {self.mapDType(type_inner.text)};"
        elif category == 'bitmask':
            type_inner = typeElem.find('type')
            if type_inner is not None:
                body = f"alias {name} = {self.mapDType(type_inner.text)};"
        elif category is None and requires and requires.startswith('vk_video/'):
            # External video codec types - provide opaque definitions for compilation
            # unless we are manually handling them (e.g. by importing a video module)
            if self.genOpts.manualVideoTypes:
                 return

            if any(x in name for x in ('Idc', 'Profile', 'Level', 'Type', 'SliceType')):
                body = f"alias {name} = int;"
            else:
                body = f"struct {name} {{}}"
            section = 'basetype' # Put them in basetype section early
        
        if body:
            self.generated_names.add(name)
            self.sections[section].append(body)
            self.feature_not_empty = True

    def genStruct(self, typeinfo, typeName, alias):
        super().genStruct(typeinfo, typeName, alias)
        if typeName in self.generated_names:
            return
        self.generated_names.add(typeName)
        
        typeElem = typeinfo.elem
        body = ''
        if alias:
            body = f"alias {typeName} = {alias};"
        else:
            category = typeElem.get('category')
            body = f"{category} {typeName} {{\n"
            
            # Processing members for bitfields
            members = typeElem.findall('.//member')
            i = 0
            while i < len(members):
                member = members[i]
                
                # Check for bitfield
                # XML format: <member><type>uint32_t</type> <name>flagName</name> : 1</member>
                full_text = "".join(member.itertext())
                
                if ':' in full_text and not full_text.strip().startswith('const'): # Avoid confusion if needed, though usually safe
                    # Collect all consecutive bitfields
                    bitfields = []
                    while i < len(members):
                        m = members[i]
                        m_text = "".join(m.itertext())
                        if ':' not in m_text:
                            break
                            
                        # Extract name, type, width
                        # <type>uint32_t</type> <name>foo</name> : 1
                        m_type_elem = m.find('type')
                        m_name_elem = m.find('name')
                        
                        if m_type_elem is not None and m_name_elem is not None:
                            # Map type
                            d_type = self.mapDType(noneStr(m_type_elem.text))
                            d_name = m_name_elem.text
                            
                            # Extract width from tail of name or end of member
                            # Note: width is often in the tail of the name element or the member text
                            # " : 1"
                            text_after_name = noneStr(m_name_elem.tail).strip()
                            width_match = re.search(r':\s*(\d+)', text_after_name)
                            if width_match:
                                width = int(width_match.group(1))
                                bitfields.append((d_type, d_name, width))
                            else:
                                # Fallback or error? ignore valid bitfield
                                break
                        else:
                             break
                        i += 1
                    
                    if bitfields:
                        # Calculate total width and padding
                        total_width = sum(b[2] for b in bitfields)
                        # Assume base type size from the first element
                        first_type = bitfields[0][0]
                        type_bits = {
                            'uint': 32, 'int': 32, 
                            'ushort': 16, 'short': 16, 
                            'ubyte': 8, 'byte': 8, 
                            'ulong': 64, 'long': 64
                        }.get(first_type, 32)
                        
                        padding = type_bits - (total_width % type_bits)
                        if padding != type_bits: # If 0 needed, padding is type_bits (since mod is 0) -> we want 0. check logic.
                            # if total 12, size 32 -> 12 % 32 = 12. 32-12 = 20. Correct.
                            # if total 32, size 32 -> 32 % 32 = 0. 32-0 = 32. We don't want 32 bits of padding.
                            if padding == type_bits:
                                padding = 0
                                
                            if padding > 0:
                                bitfields.append((first_type, "", padding))
                        
                        # Generate mixin(bitfields!(...));
                        body += "    mixin(bitfields!(\n"
                        for bf in bitfields:
                             body += f"        {bf[0]}, \"{bf[1]}\", {bf[2]},\n"
                        
                        body = body.rstrip(",\n") + "\n    ));\n"
                        continue # loop loop continues from updated i
                
                # Standard member
                body += f"    {self.makeDParamDecl(member)};\n"
                i += 1
                
            body += "}"
        self.sections['struct'].append(body)
        self.feature_not_empty = True

    def genGroup(self, groupinfo, groupName, alias=None):
        super().genGroup(groupinfo, groupName, alias)
        if groupName in self.generated_names:
            return
        self.generated_names.add(groupName)
        
        groupElem = groupinfo.elem
        body = ''
        if alias:
            body = f"alias {groupName} = {alias};"
        elif groupName == 'API Constants':
            # Emit these as top-level constants
            for elem in groupElem.findall('enum'):
                name = elem.get('name')
                if name in self.generated_names:
                    continue
                
                # Use enumToValue to get the string representation
                # Use needsNum=False to avoid crash on floats like 1000.0F
                _, strVal = self.enumToValue(elem, False)
                
                if strVal:
                    self.generated_names.add(name)
                    # Clean up value
                    strVal = self.cleanValue(strVal)
                    if strVal.startswith('(') and strVal.endswith(')'):
                        strVal = strVal[1:-1]
                    body += f"enum {name} = {strVal};\n"
            
            if body:
                self.sections['define'].append(body.strip())
                self.feature_not_empty = True
            return
        else:
            bitwidth = groupElem.get('bitwidth')
            base_type = ' : ulong' if bitwidth == '64' else ''
            body = f"enum {groupName}{base_type} {{\n"
            has_members = False
            generated_members = set()
            for elem in groupElem.findall('enum'):
                name = elem.get('name')
                if name in generated_members:
                    continue
                generated_members.add(name)
                _, strVal = self.enumToValue(elem, False)
                body += f"    {name} = {self.cleanValue(strVal)},\n"
                has_members = True
            
            if not has_members:
                body += "    _None = 0,\n"
                
            body += "}"
        self.sections['group'].append(body)
        self.feature_not_empty = True

    def genEnum(self, enuminfo, name, alias):
        """Generate interface for an enum (constant)."""
        super().genEnum(enuminfo, name, alias)
        if name in self.generated_names:
            return
        self.generated_names.add(name)
        
        if alias:
            self.sections['define'].append(f"alias {name} = {alias};")
        else:
            _, strVal = self.enumToValue(enuminfo.elem, False)
            if strVal:
                strVal = self.cleanValue(strVal)
                if strVal.startswith('(') and strVal.endswith(')'):
                    strVal = strVal[1:-1]
                self.sections['define'].append(f"enum {name} = {strVal};")
        self.feature_not_empty = True

    def genCmd(self, cmdinfo, name, alias):
        super().genCmd(cmdinfo, name, alias)
        if name in self.generated_names:
            return
        self.generated_names.add(name)
        
        proto = cmdinfo.elem.find('proto')
        return_type = self.mapDType("".join(proto.find('type').itertext()))
        
        # Check return type for pointers
        ret_indirection = noneStr(proto.find('type').tail).strip()
        return_type += ret_indirection

        params = [self.makeDParamDecl(p) for p in cmdinfo.elem.findall('param')]
        param_str = ", ".join(params)
        
        # Determine command level for loader
        level = 'Global'
        if params:
            first_type = params[0].split(' ')[0] # Simple parsing
            if first_type in ('VkInstance', 'VkPhysicalDevice'):
                level = 'Instance'
            elif first_type in ('VkDevice', 'VkCommandBuffer', 'VkQueue'):
                level = 'Device'
        
        # Special case for core global functions
        if name in ('vkGetInstanceProcAddr', 'vkCreateInstance', 'vkEnumerateInstanceExtensionProperties', 'vkEnumerateInstanceLayerProperties', 'vkEnumerateInstanceVersion'):
            level = 'Global'

        # Store for loader generation
        if level == 'Global':
            self.global_cmds.append(name)
        elif level == 'Instance':
            self.instance_cmds.append(name)
        else:
            self.device_cmds.append(name)

        # Generate function pointer variable (replacing static declaration)
        # __gshared PFN_vkCreateInstance vkCreateInstance;
        self.sections['command'].append(f"__gshared PFN_{name} {name};")
        
        # Ensure PFN typedef is generated
        self.sections['commandPointer'].append(f"alias PFN_{name} = {return_type} function({param_str});")
        self.feature_not_empty = True
