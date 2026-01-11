#!/usr/bin/env python3
#
# Copyright 2025 The Khronos Group Inc.
#
# SPDX-License-Identifier: Apache-2.0

import os
import re
import sys
from dgenerator import DOutputGenerator, DGeneratorOptions, write, noneStr

class DOOOutputGenerator(DOutputGenerator):
    """Generates Object-Oriented D wrappers for Vulkan API."""

    def __init__(self,
                 errFile=sys.stderr,
                 warnFile=sys.stderr,
                 diagFile=sys.stderr):
        super().__init__(errFile, warnFile, diagFile)
        self.classes = {}   # Map HandleName -> { 'methods': [cmdinfo], 'parent': parentHandleName }
        self.cmd_params = {} # Map global map of cmd params for easy lookup
        
        # Explicit Parent Hierarchy
        self.PARENTS = {
            'VkDevice': 'VkPhysicalDevice',
            'VkQueue': 'VkDevice',
            'VkCommandBuffer': 'VkDevice', # Or VkCommandPool? Device is safer for general ops
            'VkDeviceMemory': 'VkDevice',
            'VkBuffer': 'VkDevice',
            'VkImage': 'VkDevice',
            'VkImageView': 'VkDevice',
            'VkShaderModule': 'VkDevice',
            'VkPipeline': 'VkDevice',
            'VkPipelineLayout': 'VkDevice',
            'VkSampler': 'VkDevice',
            'VkDescriptorSet': 'VkDevice',
            'VkDescriptorSetLayout': 'VkDevice',
            'VkFence': 'VkDevice',
            'VkSemaphore': 'VkDevice',
            'VkEvent': 'VkDevice',
            'VkQueryPool': 'VkDevice',
            'VkFramebuffer': 'VkDevice',
            'VkRenderPass': 'VkDevice',
            'VkCommandPool': 'VkDevice',
            'VkDescriptorPool': 'VkDevice',
            'VkSwapchainKHR': 'VkDevice',
            'VkSurfaceKHR': 'VkInstance',
            'VkDebugUtilsMessengerEXT': 'VkInstance',
        }
        
        # Initialize default classes including a global one
        self.classes['Global'] = {'methods': [], 'parent': None}

    def getHandleType(self, handleName):
        """Returns the handle type name, optionally appending Id."""
        if self.genOpts.appendHandleId and handleName in self.PARENTS:
            return handleName + 'Id'
        # Also check if it looks like a handle but isn't in PARENTS (unlikely for dispatchable, but possible)
        if self.genOpts.appendHandleId and handleName.startswith('Vk') and not handleName.endswith('Id'):
             # Heuristic: if it's in PARENTS or we know it's a handle
             # Ideally we check self.handle_types from parent, but that requires successful parsing
             # For now, rely on PARENTS keys which cover all dispatchable and most nondispatchable handles.
             pass
        # Actually, self.PARENTS only has the mapping. Let's assume if it is a key in PARENTS it is a handle.
        return handleName

    def beginFile(self, genOpts):
        # We don't call super().beginFile because we don't want the flat API header
        # Instead we just setup our internal state
        self.genOpts = genOpts
        self.outFile = None # Will set later or ignore
        
        # Open file manually since we write everything at end
        filename = genOpts.filename
        if genOpts.directory:
            filename = os.path.join(genOpts.directory, filename)
        self.outFile = open(filename, 'w', encoding='utf-8')
        
        # Module name is filename without extension
        moduleName = os.path.splitext(filename)[0]
        # if path involved, split
        moduleName = os.path.basename(moduleName)
        
        write(f"module {moduleName};", file=self.outFile)
        
        if genOpts.appendHandleId:
             write("public import vulkan_ids;", file=self.outFile)
        else:
             write("public import vulkan;", file=self.outFile)
        
        write("\n// Forward declarations", file=self.outFile)
        for clsName in sorted(self.PARENTS.keys()):
            simpleName = clsName[2:] if clsName.startswith('Vk') else clsName
            write(f"class {simpleName};", file=self.outFile)
        # Also ensure common ones are there
        for base in ['Instance', 'Device', 'PhysicalDevice', 'Queue', 'CommandBuffer']:
            write(f"class {base};", file=self.outFile)
        
        # We will write classes at endFile
        
    def endFile(self):
        # Generate all classes
        
        # Sorted to ensure forward declarations or consistent order
        for clsName in sorted(self.classes.keys()):
            self.genClass(clsName, self.classes[clsName])
            
        self.outFile.close()

    def genClass(self, clsName, clsInfo):
        if clsName == 'Global':
             # Generate static Vulkan class? or just loop?
             # For now, let's skip Global or print it as static
             return

        # Simplify class name: VkDevice -> Device
        simpleName = clsName
        if simpleName.startswith('Vk'):
            simpleName = simpleName[2:]
            
        write(f"\nclass {simpleName} {{", file=self.outFile)
        
        # Handle Type
        handleType = self.getHandleType(clsName)
        write(f"    {handleType} handle;", file=self.outFile)
        
        # Parent Logic
        parentHandle = self.PARENTS.get(clsName)
        simpleParent = None
        if parentHandle:
             simpleParent = parentHandle[2:] if parentHandle.startswith('Vk') else parentHandle
             write(f"    {simpleParent} parentRef;", file=self.outFile)
        
        # Constructor
        if simpleParent:
             write(f"    this({handleType} handle, {simpleParent} parentRef) {{", file=self.outFile)
             write(f"        this.handle = handle;", file=self.outFile)
             write(f"        this.parentRef = parentRef;", file=self.outFile)
             write(f"    }}", file=self.outFile)
        else:
             write(f"    this({handleType} handle) {{", file=self.outFile)
             write(f"        this.handle = handle;", file=self.outFile)
             write(f"    }}", file=self.outFile)
        
        for cmd in clsInfo['methods']:
            self.genMethod(cmd, clsName)
            
        write("}", file=self.outFile)

    def beginFeature(self, interface, emit):
        # We process things, but don't let parent write to sections or file
        super().beginFeature(interface, emit)

    def endFeature(self):
        # Do nothing to prevent parent from writing accumulated sections
        pass

    # Override all type-generation methods to do nothing
    def genType(self, typeinfo, name, alias):
        pass
    def genStruct(self, typeinfo, name, alias):
        pass
    def genGroup(self, groupinfo, name, alias):
        pass
    def genEnum(self, enuminfo, name, alias):
        pass
    def genBitmask(self, bitmaskinfo, name, alias):
        pass

    def genMethod(self, cmdName, ownerHandle):
        # 1. Get parameters and Return Type
        params = self.cmd_params[cmdName]
        proto = self.cmd_params[cmdName + '_proto']
        
        # Parse return type
        # Get full text "VkResult vkCreateInstance"
        fullProto = "".join(proto.itertext())
        # Split by command name to get prefix "VkResult "
        retType = fullProto.split(cmdName)[0].strip()
        
        # Map return type? Usually valid D types or Handles
        # For simplicity, if it's 'void', we don't return.
        hasReturn = (retType != 'void')
        
        # 2. Determine method name
        # Strip 'vk'
        methodName = cmdName[2:]
        # Strip owner name if present at start (e.g. DeviceWaitIdle -> WaitIdle)
        simpleOwner = ownerHandle[2:] if ownerHandle.startswith('Vk') else ownerHandle
        if methodName.startswith(simpleOwner):
            methodName = methodName[len(simpleOwner):]
        # Lowercase first char
        methodName = methodName[0].lower() + methodName[1:]
        
        # 3. Build signature
        dParams = []
        cCallArgs = []
        
        # We need to find which parameter is "this"
        thisIndex = -1
        for i, param in enumerate(params):
            if param.find('type').text == ownerHandle:
                thisIndex = i
                break
        
        # FACTORY DETECTION
        factoryHandle = None
        factoryIndex = -1
        if cmdName.startswith('vkCreate') or cmdName.startswith('vkAllocate'):
            # Find the last parameter that is a pointer to a handle
            for i, param in enumerate(params):
                pType = param.find('type').text
                pTail = noneStr(param.find('type').tail)
                if pType.startswith('Vk') and '*' in pTail:
                    # Potential output handle
                    factoryHandle = pType
                    factoryIndex = i
                    # Don't break, we want the LAST one (e.g. multiple handles in AllocateDescriptorSets?)
                    # Actually for now, assume single handle factory.
        
        for i, param in enumerate(params):
            paramName = param.find('name').text
            pType = param.find('type').text
            
            if i == thisIndex:
                cCallArgs.append("handle")
                continue
            
            if i == factoryIndex:
                cCallArgs.append("&h")
                continue
                
            # Use self.makeDParamDecl(param) from parent
            # BUT we need to intercept handle types in params!
            # Since makeDParamDecl is in dgenerator.py and we don't want to duplicate it ALL,
            # we rely on it. However, dgenerator.py's makeDParamDecl uses mapDType.
            # DOutputGenerator.mapDType checks self.genOpts.appendHandleId and adds Id suffix.
            # So dParams should be correct automatically if we passed appendHandleId to options!
            
            decl = self.makeDParamDecl(param) # This returns "Type Name"
            
            # Heuristic for detecting parent handle parameter
            if pType.startswith('Vk'):
                if ownerHandle in self.PARENTS and self.PARENTS[ownerHandle] == pType:
                    cCallArgs.append("parentRef.handle")
                    continue
            
            dParams.append(decl)
            cCallArgs.append(paramName)
            
        # Return Type Transformation
        effectiveRetType = retType
        
        # Logic for factory return types
        if factoryHandle:
            # simpleName = Image
            # output handle type?
            # factoryHandle is like VkImage. 
            # We want to return 'Image' class.
            effectiveRetType = factoryHandle[2:] if factoryHandle.startswith('Vk') else factoryHandle
        
        # Also need to handle regular return types that are handles? 
        # e.g. VkResult is fine. But what if it returns VkImage handle directly? (rare in Vulkan)
        
        retDecl = effectiveRetType + " " if (hasReturn or factoryHandle) else "void "
        write(f"    {retDecl}{methodName}({', '.join(dParams)}) {{", file=self.outFile)
        
        if factoryHandle:
            # factoryHandle needs to be the actual C type.
            # If appendHandleId is on, makeDParamDecl returns VkImageId.
            # But here we are declaring a local variable to pass to C.
            # vulkan_ids functions expect VkImageId*.
            
            localHandleType = self.getHandleType(factoryHandle)
            write(f"        {localHandleType} h;", file=self.outFile)
            write(f"        vulkan.{cmdName}({', '.join(cCallArgs)});", file=self.outFile)
            # return new Image(h, this)
            write(f"        return new {effectiveRetType}(h, this);", file=self.outFile)
        else:
            callPrefix = "return " if hasReturn else ""
            write(f"        {callPrefix}vulkan.{cmdName}({', '.join(cCallArgs)});", file=self.outFile)
            
        write(f"    }}", file=self.outFile)

    def genCmd(self, cmdinfo, name, alias):
        # Store command for processing at end of file
        super().genCmd(cmdinfo, name, alias) # Let parent track generated names if needed
        
        params = cmdinfo.elem.findall('param')
        self.cmd_params[name] = params
        
        # Store proto for return type
        self.cmd_params[name + '_proto'] = cmdinfo.elem.find('proto')
        
        # Determine Owner
        # 1. vkCmd... -> CommandBuffer (always)
        if name.startswith('vkCmd'):
            owner = 'VkCommandBuffer'
            
        # 2. vkCreate... / vkAllocate... -> Parent is the owner (Factory)
        elif name.startswith('vkCreate') or name.startswith('vkAllocate'):
            if params:
                owner = params[0].find('type').text
        
        # 3. Operations with explicit subjects in name (e.g. vkGetImageMemoryRequirements)
        else:
             # Heuristic: Find a handle type that matches a part of the command name
             # and is present in the parameters.
             found_owner = None
             
             # Search through parameters to find a "subject" handle
             for i, p in enumerate(params):
                 pType = p.find('type').text
                 if pType.startswith('Vk'):
                     # If the command name contains the handle name (minus Vk)
                     # e.g. GetImage... contains Image
                     simplePType = pType[2:]
                     if simplePType in name:
                         # We prefer index 1 if index 0 is Device/Instance
                         if i == 0:
                             found_owner = pType
                         elif i == 1 and params[0].find('type').text in ('VkDevice', 'VkInstance', 'VkPhysicalDevice'):
                             found_owner = pType
                             break # Prefer index 1 as subject
                             
             if found_owner:
                 owner = found_owner
             elif params:
                 # Fallback to dispatch handle
                 owner = params[0].find('type').text

        # Register method
        if owner not in self.classes:
            self.classes[owner] = {'methods': [], 'parent': None} 
            
        self.classes[owner]['methods'].append(name)
