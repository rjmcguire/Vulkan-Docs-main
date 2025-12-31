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
                 **kwargs
                 ):
        super().__init__(**kwargs)
        self.prefixText = prefixText
        self.genFuncPointers = genFuncPointers
        self.apicall = apicall
        self.apientry = apientry
        self.apientryp = apientryp
        self.alignFuncParam = alignFuncParam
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

    def mapDType(self, typeName):
        """Map C types to D types."""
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

    def cleanValue(self, value):
        """Clean C-style integer values for D."""
        if value is None:
            return None
        # Replace 0x...ULL with 0x...uL
        value = re.sub(r'([0-9a-fA-F]+)([Uu][Ll][Ll])', r'\1uL', value)
        # Replace 0x...LL with 0x...L
        value = re.sub(r'([0-9a-fA-F]+)([Ll][Ll])', r'\1L', value)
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
                type_parts.append(tail.replace('struct ', '').replace('union ', ''))
            elif child.tag == 'name':
                name_str = noneStr(child.text)
                suffix += noneStr(child.tail)
                after_name = True
            elif after_name:
                # Accumulate everything after name (like [ <enum>... ] )
                suffix += noneStr(child.text) + noneStr(child.tail)
            else:
                # Elements before name (like pointers between type and name)
                text = noneStr(child.text)
                type_parts.append(text.replace('struct ', '').replace('union ', ''))
                tail = noneStr(child.tail)
                type_parts.append(tail.replace('struct ', '').replace('union ', ''))
        
        full_type = "".join(type_parts).strip()
        
        # D specific: Move array suffix from name to type
        if '[' in suffix:
            full_type += suffix.strip()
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
        write('module vulkan;', file=self.outFile)
        self.newline()
        write('extern(System):', file=self.outFile)
        self.newline()

    def endFile(self):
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
        
        if category in ('struct', 'union'):
            self.genStruct(typeinfo, name, alias)
            return

        section = category if category != 'funcpointer' else 'struct'
        body = ''
        
        if alias:
            body = f"alias {name} = {alias};"
        elif category == 'define':
            if name == 'VK_MAKE_API_VERSION':
                body = "uint VK_MAKE_API_VERSION(uint variant, uint major, uint minor, uint patch) { return (variant << 29) | (major << 22) | (minor << 12) | patch; }"
            elif name.startswith('VK_API_VERSION_') and not name.endswith('_H_'):
                pass 
        elif category == 'handle':
            type_text = "".join(typeElem.itertext())
            if 'NON_DISPATCHABLE' in type_text:
                body = f"alias {name} = ulong;"
            else:
                body = f"struct {name}_handle; alias {name} = {name}_handle*;"
        elif category == 'basetype':
            type_elem = type_elem = typeElem.find('type')
            if type_elem is not None:
                body = f"alias {name} = {self.mapDType(type_elem.text)};"
        elif category == 'bitmask':
            type_elem = typeElem.find('type')
            if type_elem is not None:
                body = f"alias {name} = {self.mapDType(type_elem.text)};"
        
        if body:
            self.sections[section].append(body)
            self.feature_not_empty = True

    def genStruct(self, typeinfo, typeName, alias):
        super().genStruct(typeinfo, typeName, alias)
        typeElem = typeinfo.elem
        body = ''
        if alias:
            body = f"alias {typeName} = {alias};"
        else:
            category = typeElem.get('category')
            body = f"{category} {typeName} {{\n"
            for member in typeElem.findall('.//member'):
                body += f"    {self.makeDParamDecl(member)};\n"
            body += "}"
        self.sections['struct'].append(body)
        self.feature_not_empty = True

    def genGroup(self, groupinfo, groupName, alias=None):
        super().genGroup(groupinfo, groupName, alias)
        groupElem = groupinfo.elem
        body = ''
        if alias:
            body = f"alias {groupName} = {alias};"
        else:
            body = f"enum {groupName} {{\n"
            generated_members = set()
            for elem in groupElem.findall('enum'):
                name = elem.get('name')
                if name in generated_members:
                    continue
                generated_members.add(name)
                _, strVal = self.enumToValue(elem, True)
                body += f"    {name} = {self.cleanValue(strVal)},\n"
            body += "}"
        self.sections['group'].append(body)
        self.feature_not_empty = True

    def genCmd(self, cmdinfo, name, alias):
        super().genCmd(cmdinfo, name, alias)
        proto = cmdinfo.elem.find('proto')
        return_type = self.mapDType("".join(proto.find('type').itertext()))
        
        # Check return type for pointers
        ret_indirection = noneStr(proto.find('type').tail).strip()
        return_type += ret_indirection

        params = [self.makeDParamDecl(p) for p in cmdinfo.elem.findall('param')]
        param_str = ", ".join(params)
        
        self.sections['command'].append(f"{return_type} {name}({param_str});")
        if self.genOpts.genFuncPointers:
            self.sections['commandPointer'].append(f"alias PFN_{name} = {return_type} function({param_str});")
        self.feature_not_empty = True
