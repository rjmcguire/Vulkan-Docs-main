module vulkan_oo_ids;
public import vulkan_ids;

// Forward declarations
class Buffer;
class CommandBuffer;
class CommandPool;
class DebugUtilsMessengerEXT;
class DescriptorPool;
class DescriptorSet;
class DescriptorSetLayout;
class Device;
class DeviceMemory;
class Event;
class Fence;
class Framebuffer;
class Image;
class ImageView;
class Pipeline;
class PipelineLayout;
class QueryPool;
class Queue;
class RenderPass;
class Sampler;
class Semaphore;
class ShaderModule;
class SurfaceKHR;
class SwapchainKHR;
class Instance;
class Device;
class PhysicalDevice;
class Queue;
class CommandBuffer;

class AccelerationStructureKHR {
    VkAccelerationStructureKHR handle;
    this(VkAccelerationStructureKHR handle) {
        this.handle = handle;
    }
    void destroyAccelerationStructureKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyAccelerationStructureKHR(device, handle, pAllocator);
    }
}

class AccelerationStructureNV {
    VkAccelerationStructureNV handle;
    this(VkAccelerationStructureNV handle) {
        this.handle = handle;
    }
    void destroyAccelerationStructureNV(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyAccelerationStructureNV(device, handle, pAllocator);
    }
}

class Buffer {
    VkBufferId handle;
    Device parentRef;
    this(VkBufferId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    VkResult bindBufferMemory(VkDeviceMemory memory, VkDeviceSize memoryOffset) {
        return vulkan.vkBindBufferMemory(parentRef.handle, handle, memory, memoryOffset);
    }
    void getBufferMemoryRequirements(VkMemoryRequirements* pMemoryRequirements) {
        vulkan.vkGetBufferMemoryRequirements(parentRef.handle, handle, pMemoryRequirements);
    }
    void destroyBuffer(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyBuffer(parentRef.handle, handle, pAllocator);
    }
}

class BufferView {
    VkBufferView handle;
    this(VkBufferView handle) {
        this.handle = handle;
    }
    void destroyBufferView(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyBufferView(device, handle, pAllocator);
    }
}

class CommandBuffer {
    VkCommandBufferId handle;
    Device parentRef;
    this(VkCommandBufferId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    VkResult beginCommandBuffer(const(VkCommandBufferBeginInfo)* pBeginInfo) {
        return vulkan.vkBeginCommandBuffer(handle, pBeginInfo);
    }
    VkResult endCommandBuffer() {
        return vulkan.vkEndCommandBuffer(handle);
    }
    VkResult resetCommandBuffer(VkCommandBufferResetFlags flags) {
        return vulkan.vkResetCommandBuffer(handle, flags);
    }
    void cmdCopyBuffer(VkBuffer srcBuffer, VkBuffer dstBuffer, uint regionCount, const(VkBufferCopy)* pRegions) {
        vulkan.vkCmdCopyBuffer(handle, srcBuffer, dstBuffer, regionCount, pRegions);
    }
    void cmdCopyImage(VkImage srcImage, VkImageLayout srcImageLayout, VkImage dstImage, VkImageLayout dstImageLayout, uint regionCount, const(VkImageCopy)* pRegions) {
        vulkan.vkCmdCopyImage(handle, srcImage, srcImageLayout, dstImage, dstImageLayout, regionCount, pRegions);
    }
    void cmdCopyBufferToImage(VkBuffer srcBuffer, VkImage dstImage, VkImageLayout dstImageLayout, uint regionCount, const(VkBufferImageCopy)* pRegions) {
        vulkan.vkCmdCopyBufferToImage(handle, srcBuffer, dstImage, dstImageLayout, regionCount, pRegions);
    }
    void cmdCopyImageToBuffer(VkImage srcImage, VkImageLayout srcImageLayout, VkBuffer dstBuffer, uint regionCount, const(VkBufferImageCopy)* pRegions) {
        vulkan.vkCmdCopyImageToBuffer(handle, srcImage, srcImageLayout, dstBuffer, regionCount, pRegions);
    }
    void cmdUpdateBuffer(VkBuffer dstBuffer, VkDeviceSize dstOffset, VkDeviceSize dataSize, const(void)* pData) {
        vulkan.vkCmdUpdateBuffer(handle, dstBuffer, dstOffset, dataSize, pData);
    }
    void cmdFillBuffer(VkBuffer dstBuffer, VkDeviceSize dstOffset, VkDeviceSize size, uint data) {
        vulkan.vkCmdFillBuffer(handle, dstBuffer, dstOffset, size, data);
    }
    void cmdPipelineBarrier(VkPipelineStageFlags srcStageMask, VkPipelineStageFlags dstStageMask, VkDependencyFlags dependencyFlags, uint memoryBarrierCount, const(VkMemoryBarrier)* pMemoryBarriers, uint bufferMemoryBarrierCount, const(VkBufferMemoryBarrier)* pBufferMemoryBarriers, uint imageMemoryBarrierCount, const(VkImageMemoryBarrier)* pImageMemoryBarriers) {
        vulkan.vkCmdPipelineBarrier(handle, srcStageMask, dstStageMask, dependencyFlags, memoryBarrierCount, pMemoryBarriers, bufferMemoryBarrierCount, pBufferMemoryBarriers, imageMemoryBarrierCount, pImageMemoryBarriers);
    }
    void cmdBeginQuery(VkQueryPool queryPool, uint query, VkQueryControlFlags flags) {
        vulkan.vkCmdBeginQuery(handle, queryPool, query, flags);
    }
    void cmdEndQuery(VkQueryPool queryPool, uint query) {
        vulkan.vkCmdEndQuery(handle, queryPool, query);
    }
    void cmdResetQueryPool(VkQueryPool queryPool, uint firstQuery, uint queryCount) {
        vulkan.vkCmdResetQueryPool(handle, queryPool, firstQuery, queryCount);
    }
    void cmdWriteTimestamp(VkPipelineStageFlagBits pipelineStage, VkQueryPool queryPool, uint query) {
        vulkan.vkCmdWriteTimestamp(handle, pipelineStage, queryPool, query);
    }
    void cmdCopyQueryPoolResults(VkQueryPool queryPool, uint firstQuery, uint queryCount, VkBuffer dstBuffer, VkDeviceSize dstOffset, VkDeviceSize stride, VkQueryResultFlags flags) {
        vulkan.vkCmdCopyQueryPoolResults(handle, queryPool, firstQuery, queryCount, dstBuffer, dstOffset, stride, flags);
    }
    void cmdExecuteCommands(uint commandBufferCount, const(VkCommandBuffer)* pCommandBuffers) {
        vulkan.vkCmdExecuteCommands(handle, commandBufferCount, pCommandBuffers);
    }
    void cmdBindPipeline(VkPipelineBindPoint pipelineBindPoint, VkPipeline pipeline) {
        vulkan.vkCmdBindPipeline(handle, pipelineBindPoint, pipeline);
    }
    void cmdBindDescriptorSets(VkPipelineBindPoint pipelineBindPoint, VkPipelineLayout layout, uint firstSet, uint descriptorSetCount, const(VkDescriptorSet)* pDescriptorSets, uint dynamicOffsetCount, const(uint)* pDynamicOffsets) {
        vulkan.vkCmdBindDescriptorSets(handle, pipelineBindPoint, layout, firstSet, descriptorSetCount, pDescriptorSets, dynamicOffsetCount, pDynamicOffsets);
    }
    void cmdClearColorImage(VkImage image, VkImageLayout imageLayout, const(VkClearColorValue)* pColor, uint rangeCount, const(VkImageSubresourceRange)* pRanges) {
        vulkan.vkCmdClearColorImage(handle, image, imageLayout, pColor, rangeCount, pRanges);
    }
    void cmdDispatch(uint groupCountX, uint groupCountY, uint groupCountZ) {
        vulkan.vkCmdDispatch(handle, groupCountX, groupCountY, groupCountZ);
    }
    void cmdDispatchIndirect(VkBuffer buffer, VkDeviceSize offset) {
        vulkan.vkCmdDispatchIndirect(handle, buffer, offset);
    }
    void cmdSetEvent(VkEvent event, VkPipelineStageFlags stageMask) {
        vulkan.vkCmdSetEvent(handle, event, stageMask);
    }
    void cmdResetEvent(VkEvent event, VkPipelineStageFlags stageMask) {
        vulkan.vkCmdResetEvent(handle, event, stageMask);
    }
    void cmdWaitEvents(uint eventCount, const(VkEvent)* pEvents, VkPipelineStageFlags srcStageMask, VkPipelineStageFlags dstStageMask, uint memoryBarrierCount, const(VkMemoryBarrier)* pMemoryBarriers, uint bufferMemoryBarrierCount, const(VkBufferMemoryBarrier)* pBufferMemoryBarriers, uint imageMemoryBarrierCount, const(VkImageMemoryBarrier)* pImageMemoryBarriers) {
        vulkan.vkCmdWaitEvents(handle, eventCount, pEvents, srcStageMask, dstStageMask, memoryBarrierCount, pMemoryBarriers, bufferMemoryBarrierCount, pBufferMemoryBarriers, imageMemoryBarrierCount, pImageMemoryBarriers);
    }
    void cmdPushConstants(VkPipelineLayout layout, VkShaderStageFlags stageFlags, uint offset, uint size, const(void)* pValues) {
        vulkan.vkCmdPushConstants(handle, layout, stageFlags, offset, size, pValues);
    }
    void cmdSetViewport(uint firstViewport, uint viewportCount, const(VkViewport)* pViewports) {
        vulkan.vkCmdSetViewport(handle, firstViewport, viewportCount, pViewports);
    }
    void cmdSetScissor(uint firstScissor, uint scissorCount, const(VkRect2D)* pScissors) {
        vulkan.vkCmdSetScissor(handle, firstScissor, scissorCount, pScissors);
    }
    void cmdSetLineWidth(float lineWidth) {
        vulkan.vkCmdSetLineWidth(handle, lineWidth);
    }
    void cmdSetDepthBias(float depthBiasConstantFactor, float depthBiasClamp, float depthBiasSlopeFactor) {
        vulkan.vkCmdSetDepthBias(handle, depthBiasConstantFactor, depthBiasClamp, depthBiasSlopeFactor);
    }
    void cmdSetBlendConstants(const(float[4]) blendConstants) {
        vulkan.vkCmdSetBlendConstants(handle, blendConstants);
    }
    void cmdSetDepthBounds(float minDepthBounds, float maxDepthBounds) {
        vulkan.vkCmdSetDepthBounds(handle, minDepthBounds, maxDepthBounds);
    }
    void cmdSetStencilCompareMask(VkStencilFaceFlags faceMask, uint compareMask) {
        vulkan.vkCmdSetStencilCompareMask(handle, faceMask, compareMask);
    }
    void cmdSetStencilWriteMask(VkStencilFaceFlags faceMask, uint writeMask) {
        vulkan.vkCmdSetStencilWriteMask(handle, faceMask, writeMask);
    }
    void cmdSetStencilReference(VkStencilFaceFlags faceMask, uint reference) {
        vulkan.vkCmdSetStencilReference(handle, faceMask, reference);
    }
    void cmdBindIndexBuffer(VkBuffer buffer, VkDeviceSize offset, VkIndexType indexType) {
        vulkan.vkCmdBindIndexBuffer(handle, buffer, offset, indexType);
    }
    void cmdBindVertexBuffers(uint firstBinding, uint bindingCount, const(VkBuffer)* pBuffers, const(VkDeviceSize)* pOffsets) {
        vulkan.vkCmdBindVertexBuffers(handle, firstBinding, bindingCount, pBuffers, pOffsets);
    }
    void cmdDraw(uint vertexCount, uint instanceCount, uint firstVertex, uint firstInstance) {
        vulkan.vkCmdDraw(handle, vertexCount, instanceCount, firstVertex, firstInstance);
    }
    void cmdDrawIndexed(uint indexCount, uint instanceCount, uint firstIndex, int vertexOffset, uint firstInstance) {
        vulkan.vkCmdDrawIndexed(handle, indexCount, instanceCount, firstIndex, vertexOffset, firstInstance);
    }
    void cmdDrawIndirect(VkBuffer buffer, VkDeviceSize offset, uint drawCount, uint stride) {
        vulkan.vkCmdDrawIndirect(handle, buffer, offset, drawCount, stride);
    }
    void cmdDrawIndexedIndirect(VkBuffer buffer, VkDeviceSize offset, uint drawCount, uint stride) {
        vulkan.vkCmdDrawIndexedIndirect(handle, buffer, offset, drawCount, stride);
    }
    void cmdBlitImage(VkImage srcImage, VkImageLayout srcImageLayout, VkImage dstImage, VkImageLayout dstImageLayout, uint regionCount, const(VkImageBlit)* pRegions, VkFilter filter) {
        vulkan.vkCmdBlitImage(handle, srcImage, srcImageLayout, dstImage, dstImageLayout, regionCount, pRegions, filter);
    }
    void cmdClearDepthStencilImage(VkImage image, VkImageLayout imageLayout, const(VkClearDepthStencilValue)* pDepthStencil, uint rangeCount, const(VkImageSubresourceRange)* pRanges) {
        vulkan.vkCmdClearDepthStencilImage(handle, image, imageLayout, pDepthStencil, rangeCount, pRanges);
    }
    void cmdClearAttachments(uint attachmentCount, const(VkClearAttachment)* pAttachments, uint rectCount, const(VkClearRect)* pRects) {
        vulkan.vkCmdClearAttachments(handle, attachmentCount, pAttachments, rectCount, pRects);
    }
    void cmdResolveImage(VkImage srcImage, VkImageLayout srcImageLayout, VkImage dstImage, VkImageLayout dstImageLayout, uint regionCount, const(VkImageResolve)* pRegions) {
        vulkan.vkCmdResolveImage(handle, srcImage, srcImageLayout, dstImage, dstImageLayout, regionCount, pRegions);
    }
    void cmdBeginRenderPass(const(VkRenderPassBeginInfo)* pRenderPassBegin, VkSubpassContents contents) {
        vulkan.vkCmdBeginRenderPass(handle, pRenderPassBegin, contents);
    }
    void cmdNextSubpass(VkSubpassContents contents) {
        vulkan.vkCmdNextSubpass(handle, contents);
    }
    void cmdEndRenderPass() {
        vulkan.vkCmdEndRenderPass(handle);
    }
    void cmdSetDeviceMask(uint deviceMask) {
        vulkan.vkCmdSetDeviceMask(handle, deviceMask);
    }
    void cmdDispatchBase(uint baseGroupX, uint baseGroupY, uint baseGroupZ, uint groupCountX, uint groupCountY, uint groupCountZ) {
        vulkan.vkCmdDispatchBase(handle, baseGroupX, baseGroupY, baseGroupZ, groupCountX, groupCountY, groupCountZ);
    }
    void cmdDrawIndirectCount(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawIndirectCount(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdDrawIndexedIndirectCount(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawIndexedIndirectCount(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdBeginRenderPass2(const(VkRenderPassBeginInfo)* pRenderPassBegin, const(VkSubpassBeginInfo)* pSubpassBeginInfo) {
        vulkan.vkCmdBeginRenderPass2(handle, pRenderPassBegin, pSubpassBeginInfo);
    }
    void cmdNextSubpass2(const(VkSubpassBeginInfo)* pSubpassBeginInfo, const(VkSubpassEndInfo)* pSubpassEndInfo) {
        vulkan.vkCmdNextSubpass2(handle, pSubpassBeginInfo, pSubpassEndInfo);
    }
    void cmdEndRenderPass2(const(VkSubpassEndInfo)* pSubpassEndInfo) {
        vulkan.vkCmdEndRenderPass2(handle, pSubpassEndInfo);
    }
    void cmdPipelineBarrier2(const(VkDependencyInfo)* pDependencyInfo) {
        vulkan.vkCmdPipelineBarrier2(handle, pDependencyInfo);
    }
    void cmdWriteTimestamp2(VkPipelineStageFlags2 stage, VkQueryPool queryPool, uint query) {
        vulkan.vkCmdWriteTimestamp2(handle, stage, queryPool, query);
    }
    void cmdCopyBuffer2(const(VkCopyBufferInfo2)* pCopyBufferInfo) {
        vulkan.vkCmdCopyBuffer2(handle, pCopyBufferInfo);
    }
    void cmdCopyImage2(const(VkCopyImageInfo2)* pCopyImageInfo) {
        vulkan.vkCmdCopyImage2(handle, pCopyImageInfo);
    }
    void cmdCopyBufferToImage2(const(VkCopyBufferToImageInfo2)* pCopyBufferToImageInfo) {
        vulkan.vkCmdCopyBufferToImage2(handle, pCopyBufferToImageInfo);
    }
    void cmdCopyImageToBuffer2(const(VkCopyImageToBufferInfo2)* pCopyImageToBufferInfo) {
        vulkan.vkCmdCopyImageToBuffer2(handle, pCopyImageToBufferInfo);
    }
    void cmdSetEvent2(VkEvent event, const(VkDependencyInfo)* pDependencyInfo) {
        vulkan.vkCmdSetEvent2(handle, event, pDependencyInfo);
    }
    void cmdResetEvent2(VkEvent event, VkPipelineStageFlags2 stageMask) {
        vulkan.vkCmdResetEvent2(handle, event, stageMask);
    }
    void cmdWaitEvents2(uint eventCount, const(VkEvent)* pEvents, const(VkDependencyInfo)* pDependencyInfos) {
        vulkan.vkCmdWaitEvents2(handle, eventCount, pEvents, pDependencyInfos);
    }
    void cmdBlitImage2(const(VkBlitImageInfo2)* pBlitImageInfo) {
        vulkan.vkCmdBlitImage2(handle, pBlitImageInfo);
    }
    void cmdResolveImage2(const(VkResolveImageInfo2)* pResolveImageInfo) {
        vulkan.vkCmdResolveImage2(handle, pResolveImageInfo);
    }
    void cmdBeginRendering(const(VkRenderingInfo)* pRenderingInfo) {
        vulkan.vkCmdBeginRendering(handle, pRenderingInfo);
    }
    void cmdEndRendering() {
        vulkan.vkCmdEndRendering(handle);
    }
    void cmdSetCullMode(VkCullModeFlags cullMode) {
        vulkan.vkCmdSetCullMode(handle, cullMode);
    }
    void cmdSetFrontFace(VkFrontFace frontFace) {
        vulkan.vkCmdSetFrontFace(handle, frontFace);
    }
    void cmdSetPrimitiveTopology(VkPrimitiveTopology primitiveTopology) {
        vulkan.vkCmdSetPrimitiveTopology(handle, primitiveTopology);
    }
    void cmdSetViewportWithCount(uint viewportCount, const(VkViewport)* pViewports) {
        vulkan.vkCmdSetViewportWithCount(handle, viewportCount, pViewports);
    }
    void cmdSetScissorWithCount(uint scissorCount, const(VkRect2D)* pScissors) {
        vulkan.vkCmdSetScissorWithCount(handle, scissorCount, pScissors);
    }
    void cmdBindVertexBuffers2(uint firstBinding, uint bindingCount, const(VkBuffer)* pBuffers, const(VkDeviceSize)* pOffsets, const(VkDeviceSize)* pSizes, const(VkDeviceSize)* pStrides) {
        vulkan.vkCmdBindVertexBuffers2(handle, firstBinding, bindingCount, pBuffers, pOffsets, pSizes, pStrides);
    }
    void cmdSetDepthTestEnable(VkBool32 depthTestEnable) {
        vulkan.vkCmdSetDepthTestEnable(handle, depthTestEnable);
    }
    void cmdSetDepthWriteEnable(VkBool32 depthWriteEnable) {
        vulkan.vkCmdSetDepthWriteEnable(handle, depthWriteEnable);
    }
    void cmdSetDepthCompareOp(VkCompareOp depthCompareOp) {
        vulkan.vkCmdSetDepthCompareOp(handle, depthCompareOp);
    }
    void cmdSetDepthBoundsTestEnable(VkBool32 depthBoundsTestEnable) {
        vulkan.vkCmdSetDepthBoundsTestEnable(handle, depthBoundsTestEnable);
    }
    void cmdSetStencilTestEnable(VkBool32 stencilTestEnable) {
        vulkan.vkCmdSetStencilTestEnable(handle, stencilTestEnable);
    }
    void cmdSetStencilOp(VkStencilFaceFlags faceMask, VkStencilOp failOp, VkStencilOp passOp, VkStencilOp depthFailOp, VkCompareOp compareOp) {
        vulkan.vkCmdSetStencilOp(handle, faceMask, failOp, passOp, depthFailOp, compareOp);
    }
    void cmdSetRasterizerDiscardEnable(VkBool32 rasterizerDiscardEnable) {
        vulkan.vkCmdSetRasterizerDiscardEnable(handle, rasterizerDiscardEnable);
    }
    void cmdSetDepthBiasEnable(VkBool32 depthBiasEnable) {
        vulkan.vkCmdSetDepthBiasEnable(handle, depthBiasEnable);
    }
    void cmdSetPrimitiveRestartEnable(VkBool32 primitiveRestartEnable) {
        vulkan.vkCmdSetPrimitiveRestartEnable(handle, primitiveRestartEnable);
    }
    void cmdPushDescriptorSet(VkPipelineBindPoint pipelineBindPoint, VkPipelineLayout layout, uint set, uint descriptorWriteCount, const(VkWriteDescriptorSet)* pDescriptorWrites) {
        vulkan.vkCmdPushDescriptorSet(handle, pipelineBindPoint, layout, set, descriptorWriteCount, pDescriptorWrites);
    }
    void cmdPushDescriptorSetWithTemplate(VkDescriptorUpdateTemplate descriptorUpdateTemplate, VkPipelineLayout layout, uint set, const(void)* pData) {
        vulkan.vkCmdPushDescriptorSetWithTemplate(handle, descriptorUpdateTemplate, layout, set, pData);
    }
    void cmdBindDescriptorSets2(const(VkBindDescriptorSetsInfo)* pBindDescriptorSetsInfo) {
        vulkan.vkCmdBindDescriptorSets2(handle, pBindDescriptorSetsInfo);
    }
    void cmdPushConstants2(const(VkPushConstantsInfo)* pPushConstantsInfo) {
        vulkan.vkCmdPushConstants2(handle, pPushConstantsInfo);
    }
    void cmdPushDescriptorSet2(const(VkPushDescriptorSetInfo)* pPushDescriptorSetInfo) {
        vulkan.vkCmdPushDescriptorSet2(handle, pPushDescriptorSetInfo);
    }
    void cmdPushDescriptorSetWithTemplate2(const(VkPushDescriptorSetWithTemplateInfo)* pPushDescriptorSetWithTemplateInfo) {
        vulkan.vkCmdPushDescriptorSetWithTemplate2(handle, pPushDescriptorSetWithTemplateInfo);
    }
    void cmdSetLineStipple(uint lineStippleFactor, ushort lineStipplePattern) {
        vulkan.vkCmdSetLineStipple(handle, lineStippleFactor, lineStipplePattern);
    }
    void cmdBindIndexBuffer2(VkBuffer buffer, VkDeviceSize offset, VkDeviceSize size, VkIndexType indexType) {
        vulkan.vkCmdBindIndexBuffer2(handle, buffer, offset, size, indexType);
    }
    void cmdSetRenderingAttachmentLocations(const(VkRenderingAttachmentLocationInfo)* pLocationInfo) {
        vulkan.vkCmdSetRenderingAttachmentLocations(handle, pLocationInfo);
    }
    void cmdSetRenderingInputAttachmentIndices(const(VkRenderingInputAttachmentIndexInfo)* pInputAttachmentIndexInfo) {
        vulkan.vkCmdSetRenderingInputAttachmentIndices(handle, pInputAttachmentIndexInfo);
    }
    void cmdBeginVideoCodingKHR(const(VkVideoBeginCodingInfoKHR)* pBeginInfo) {
        vulkan.vkCmdBeginVideoCodingKHR(handle, pBeginInfo);
    }
    void cmdEndVideoCodingKHR(const(VkVideoEndCodingInfoKHR)* pEndCodingInfo) {
        vulkan.vkCmdEndVideoCodingKHR(handle, pEndCodingInfo);
    }
    void cmdControlVideoCodingKHR(const(VkVideoCodingControlInfoKHR)* pCodingControlInfo) {
        vulkan.vkCmdControlVideoCodingKHR(handle, pCodingControlInfo);
    }
    void cmdDecodeVideoKHR(const(VkVideoDecodeInfoKHR)* pDecodeInfo) {
        vulkan.vkCmdDecodeVideoKHR(handle, pDecodeInfo);
    }
    void cmdBeginRenderingKHR(const(VkRenderingInfo)* pRenderingInfo) {
        vulkan.vkCmdBeginRenderingKHR(handle, pRenderingInfo);
    }
    void cmdEndRenderingKHR() {
        vulkan.vkCmdEndRenderingKHR(handle);
    }
    void cmdSetDeviceMaskKHR(uint deviceMask) {
        vulkan.vkCmdSetDeviceMaskKHR(handle, deviceMask);
    }
    void cmdDispatchBaseKHR(uint baseGroupX, uint baseGroupY, uint baseGroupZ, uint groupCountX, uint groupCountY, uint groupCountZ) {
        vulkan.vkCmdDispatchBaseKHR(handle, baseGroupX, baseGroupY, baseGroupZ, groupCountX, groupCountY, groupCountZ);
    }
    void cmdPushDescriptorSetKHR(VkPipelineBindPoint pipelineBindPoint, VkPipelineLayout layout, uint set, uint descriptorWriteCount, const(VkWriteDescriptorSet)* pDescriptorWrites) {
        vulkan.vkCmdPushDescriptorSetKHR(handle, pipelineBindPoint, layout, set, descriptorWriteCount, pDescriptorWrites);
    }
    void cmdPushDescriptorSetWithTemplateKHR(VkDescriptorUpdateTemplate descriptorUpdateTemplate, VkPipelineLayout layout, uint set, const(void)* pData) {
        vulkan.vkCmdPushDescriptorSetWithTemplateKHR(handle, descriptorUpdateTemplate, layout, set, pData);
    }
    void cmdBeginRenderPass2KHR(const(VkRenderPassBeginInfo)* pRenderPassBegin, const(VkSubpassBeginInfo)* pSubpassBeginInfo) {
        vulkan.vkCmdBeginRenderPass2KHR(handle, pRenderPassBegin, pSubpassBeginInfo);
    }
    void cmdNextSubpass2KHR(const(VkSubpassBeginInfo)* pSubpassBeginInfo, const(VkSubpassEndInfo)* pSubpassEndInfo) {
        vulkan.vkCmdNextSubpass2KHR(handle, pSubpassBeginInfo, pSubpassEndInfo);
    }
    void cmdEndRenderPass2KHR(const(VkSubpassEndInfo)* pSubpassEndInfo) {
        vulkan.vkCmdEndRenderPass2KHR(handle, pSubpassEndInfo);
    }
    void cmdDrawIndirectCountKHR(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawIndirectCountKHR(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdDrawIndexedIndirectCountKHR(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawIndexedIndirectCountKHR(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdSetFragmentShadingRateKHR(const(VkExtent2D)* pFragmentSize, const(VkFragmentShadingRateCombinerOpKHR[2]) combinerOps) {
        vulkan.vkCmdSetFragmentShadingRateKHR(handle, pFragmentSize, combinerOps);
    }
    void cmdSetRenderingAttachmentLocationsKHR(const(VkRenderingAttachmentLocationInfo)* pLocationInfo) {
        vulkan.vkCmdSetRenderingAttachmentLocationsKHR(handle, pLocationInfo);
    }
    void cmdSetRenderingInputAttachmentIndicesKHR(const(VkRenderingInputAttachmentIndexInfo)* pInputAttachmentIndexInfo) {
        vulkan.vkCmdSetRenderingInputAttachmentIndicesKHR(handle, pInputAttachmentIndexInfo);
    }
    void cmdEncodeVideoKHR(const(VkVideoEncodeInfoKHR)* pEncodeInfo) {
        vulkan.vkCmdEncodeVideoKHR(handle, pEncodeInfo);
    }
    void cmdSetEvent2KHR(VkEvent event, const(VkDependencyInfo)* pDependencyInfo) {
        vulkan.vkCmdSetEvent2KHR(handle, event, pDependencyInfo);
    }
    void cmdResetEvent2KHR(VkEvent event, VkPipelineStageFlags2 stageMask) {
        vulkan.vkCmdResetEvent2KHR(handle, event, stageMask);
    }
    void cmdWaitEvents2KHR(uint eventCount, const(VkEvent)* pEvents, const(VkDependencyInfo)* pDependencyInfos) {
        vulkan.vkCmdWaitEvents2KHR(handle, eventCount, pEvents, pDependencyInfos);
    }
    void cmdPipelineBarrier2KHR(const(VkDependencyInfo)* pDependencyInfo) {
        vulkan.vkCmdPipelineBarrier2KHR(handle, pDependencyInfo);
    }
    void cmdWriteTimestamp2KHR(VkPipelineStageFlags2 stage, VkQueryPool queryPool, uint query) {
        vulkan.vkCmdWriteTimestamp2KHR(handle, stage, queryPool, query);
    }
    void cmdCopyBuffer2KHR(const(VkCopyBufferInfo2)* pCopyBufferInfo) {
        vulkan.vkCmdCopyBuffer2KHR(handle, pCopyBufferInfo);
    }
    void cmdCopyImage2KHR(const(VkCopyImageInfo2)* pCopyImageInfo) {
        vulkan.vkCmdCopyImage2KHR(handle, pCopyImageInfo);
    }
    void cmdCopyBufferToImage2KHR(const(VkCopyBufferToImageInfo2)* pCopyBufferToImageInfo) {
        vulkan.vkCmdCopyBufferToImage2KHR(handle, pCopyBufferToImageInfo);
    }
    void cmdCopyImageToBuffer2KHR(const(VkCopyImageToBufferInfo2)* pCopyImageToBufferInfo) {
        vulkan.vkCmdCopyImageToBuffer2KHR(handle, pCopyImageToBufferInfo);
    }
    void cmdBlitImage2KHR(const(VkBlitImageInfo2)* pBlitImageInfo) {
        vulkan.vkCmdBlitImage2KHR(handle, pBlitImageInfo);
    }
    void cmdResolveImage2KHR(const(VkResolveImageInfo2)* pResolveImageInfo) {
        vulkan.vkCmdResolveImage2KHR(handle, pResolveImageInfo);
    }
    void cmdTraceRaysIndirect2KHR(VkDeviceAddress indirectDeviceAddress) {
        vulkan.vkCmdTraceRaysIndirect2KHR(handle, indirectDeviceAddress);
    }
    void cmdBindIndexBuffer2KHR(VkBuffer buffer, VkDeviceSize offset, VkDeviceSize size, VkIndexType indexType) {
        vulkan.vkCmdBindIndexBuffer2KHR(handle, buffer, offset, size, indexType);
    }
    void cmdSetLineStippleKHR(uint lineStippleFactor, ushort lineStipplePattern) {
        vulkan.vkCmdSetLineStippleKHR(handle, lineStippleFactor, lineStipplePattern);
    }
    void cmdBindDescriptorSets2KHR(const(VkBindDescriptorSetsInfo)* pBindDescriptorSetsInfo) {
        vulkan.vkCmdBindDescriptorSets2KHR(handle, pBindDescriptorSetsInfo);
    }
    void cmdPushConstants2KHR(const(VkPushConstantsInfo)* pPushConstantsInfo) {
        vulkan.vkCmdPushConstants2KHR(handle, pPushConstantsInfo);
    }
    void cmdPushDescriptorSet2KHR(const(VkPushDescriptorSetInfo)* pPushDescriptorSetInfo) {
        vulkan.vkCmdPushDescriptorSet2KHR(handle, pPushDescriptorSetInfo);
    }
    void cmdPushDescriptorSetWithTemplate2KHR(const(VkPushDescriptorSetWithTemplateInfo)* pPushDescriptorSetWithTemplateInfo) {
        vulkan.vkCmdPushDescriptorSetWithTemplate2KHR(handle, pPushDescriptorSetWithTemplateInfo);
    }
    void cmdSetDescriptorBufferOffsets2EXT(const(VkSetDescriptorBufferOffsetsInfoEXT)* pSetDescriptorBufferOffsetsInfo) {
        vulkan.vkCmdSetDescriptorBufferOffsets2EXT(handle, pSetDescriptorBufferOffsetsInfo);
    }
    void cmdBindDescriptorBufferEmbeddedSamplers2EXT(const(VkBindDescriptorBufferEmbeddedSamplersInfoEXT)* pBindDescriptorBufferEmbeddedSamplersInfo) {
        vulkan.vkCmdBindDescriptorBufferEmbeddedSamplers2EXT(handle, pBindDescriptorBufferEmbeddedSamplersInfo);
    }
    void cmdCopyMemoryIndirectKHR(const(VkCopyMemoryIndirectInfoKHR)* pCopyMemoryIndirectInfo) {
        vulkan.vkCmdCopyMemoryIndirectKHR(handle, pCopyMemoryIndirectInfo);
    }
    void cmdCopyMemoryToImageIndirectKHR(const(VkCopyMemoryToImageIndirectInfoKHR)* pCopyMemoryToImageIndirectInfo) {
        vulkan.vkCmdCopyMemoryToImageIndirectKHR(handle, pCopyMemoryToImageIndirectInfo);
    }
    void cmdEndRendering2KHR(const(VkRenderingEndInfoKHR)* pRenderingEndInfo) {
        vulkan.vkCmdEndRendering2KHR(handle, pRenderingEndInfo);
    }
    void cmdDebugMarkerBeginEXT(const(VkDebugMarkerMarkerInfoEXT)* pMarkerInfo) {
        vulkan.vkCmdDebugMarkerBeginEXT(handle, pMarkerInfo);
    }
    void cmdDebugMarkerEndEXT() {
        vulkan.vkCmdDebugMarkerEndEXT(handle);
    }
    void cmdDebugMarkerInsertEXT(const(VkDebugMarkerMarkerInfoEXT)* pMarkerInfo) {
        vulkan.vkCmdDebugMarkerInsertEXT(handle, pMarkerInfo);
    }
    void cmdBindTransformFeedbackBuffersEXT(uint firstBinding, uint bindingCount, const(VkBuffer)* pBuffers, const(VkDeviceSize)* pOffsets, const(VkDeviceSize)* pSizes) {
        vulkan.vkCmdBindTransformFeedbackBuffersEXT(handle, firstBinding, bindingCount, pBuffers, pOffsets, pSizes);
    }
    void cmdBeginTransformFeedbackEXT(uint firstCounterBuffer, uint counterBufferCount, const(VkBuffer)* pCounterBuffers, const(VkDeviceSize)* pCounterBufferOffsets) {
        vulkan.vkCmdBeginTransformFeedbackEXT(handle, firstCounterBuffer, counterBufferCount, pCounterBuffers, pCounterBufferOffsets);
    }
    void cmdEndTransformFeedbackEXT(uint firstCounterBuffer, uint counterBufferCount, const(VkBuffer)* pCounterBuffers, const(VkDeviceSize)* pCounterBufferOffsets) {
        vulkan.vkCmdEndTransformFeedbackEXT(handle, firstCounterBuffer, counterBufferCount, pCounterBuffers, pCounterBufferOffsets);
    }
    void cmdBeginQueryIndexedEXT(VkQueryPool queryPool, uint query, VkQueryControlFlags flags, uint index) {
        vulkan.vkCmdBeginQueryIndexedEXT(handle, queryPool, query, flags, index);
    }
    void cmdEndQueryIndexedEXT(VkQueryPool queryPool, uint query, uint index) {
        vulkan.vkCmdEndQueryIndexedEXT(handle, queryPool, query, index);
    }
    void cmdDrawIndirectByteCountEXT(uint instanceCount, uint firstInstance, VkBuffer counterBuffer, VkDeviceSize counterBufferOffset, uint counterOffset, uint vertexStride) {
        vulkan.vkCmdDrawIndirectByteCountEXT(handle, instanceCount, firstInstance, counterBuffer, counterBufferOffset, counterOffset, vertexStride);
    }
    void cmdCuLaunchKernelNVX(const(VkCuLaunchInfoNVX)* pLaunchInfo) {
        vulkan.vkCmdCuLaunchKernelNVX(handle, pLaunchInfo);
    }
    void cmdDrawIndirectCountAMD(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawIndirectCountAMD(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdDrawIndexedIndirectCountAMD(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawIndexedIndirectCountAMD(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdBeginConditionalRenderingEXT(const(VkConditionalRenderingBeginInfoEXT)* pConditionalRenderingBegin) {
        vulkan.vkCmdBeginConditionalRenderingEXT(handle, pConditionalRenderingBegin);
    }
    void cmdEndConditionalRenderingEXT() {
        vulkan.vkCmdEndConditionalRenderingEXT(handle);
    }
    void cmdSetViewportWScalingNV(uint firstViewport, uint viewportCount, const(VkViewportWScalingNV)* pViewportWScalings) {
        vulkan.vkCmdSetViewportWScalingNV(handle, firstViewport, viewportCount, pViewportWScalings);
    }
    void cmdSetDiscardRectangleEXT(uint firstDiscardRectangle, uint discardRectangleCount, const(VkRect2D)* pDiscardRectangles) {
        vulkan.vkCmdSetDiscardRectangleEXT(handle, firstDiscardRectangle, discardRectangleCount, pDiscardRectangles);
    }
    void cmdSetDiscardRectangleEnableEXT(VkBool32 discardRectangleEnable) {
        vulkan.vkCmdSetDiscardRectangleEnableEXT(handle, discardRectangleEnable);
    }
    void cmdSetDiscardRectangleModeEXT(VkDiscardRectangleModeEXT discardRectangleMode) {
        vulkan.vkCmdSetDiscardRectangleModeEXT(handle, discardRectangleMode);
    }
    void cmdBeginDebugUtilsLabelEXT(const(VkDebugUtilsLabelEXT)* pLabelInfo) {
        vulkan.vkCmdBeginDebugUtilsLabelEXT(handle, pLabelInfo);
    }
    void cmdEndDebugUtilsLabelEXT() {
        vulkan.vkCmdEndDebugUtilsLabelEXT(handle);
    }
    void cmdInsertDebugUtilsLabelEXT(const(VkDebugUtilsLabelEXT)* pLabelInfo) {
        vulkan.vkCmdInsertDebugUtilsLabelEXT(handle, pLabelInfo);
    }
    void cmdSetSampleLocationsEXT(const(VkSampleLocationsInfoEXT)* pSampleLocationsInfo) {
        vulkan.vkCmdSetSampleLocationsEXT(handle, pSampleLocationsInfo);
    }
    void cmdBindShadingRateImageNV(VkImageView imageView, VkImageLayout imageLayout) {
        vulkan.vkCmdBindShadingRateImageNV(handle, imageView, imageLayout);
    }
    void cmdSetViewportShadingRatePaletteNV(uint firstViewport, uint viewportCount, const(VkShadingRatePaletteNV)* pShadingRatePalettes) {
        vulkan.vkCmdSetViewportShadingRatePaletteNV(handle, firstViewport, viewportCount, pShadingRatePalettes);
    }
    void cmdSetCoarseSampleOrderNV(VkCoarseSampleOrderTypeNV sampleOrderType, uint customSampleOrderCount, const(VkCoarseSampleOrderCustomNV)* pCustomSampleOrders) {
        vulkan.vkCmdSetCoarseSampleOrderNV(handle, sampleOrderType, customSampleOrderCount, pCustomSampleOrders);
    }
    void cmdBuildAccelerationStructureNV(const(VkAccelerationStructureInfoNV)* pInfo, VkBuffer instanceData, VkDeviceSize instanceOffset, VkBool32 update, VkAccelerationStructureNV dst, VkAccelerationStructureNV src, VkBuffer scratch, VkDeviceSize scratchOffset) {
        vulkan.vkCmdBuildAccelerationStructureNV(handle, pInfo, instanceData, instanceOffset, update, dst, src, scratch, scratchOffset);
    }
    void cmdCopyAccelerationStructureNV(VkAccelerationStructureNV dst, VkAccelerationStructureNV src, VkCopyAccelerationStructureModeKHR mode) {
        vulkan.vkCmdCopyAccelerationStructureNV(handle, dst, src, mode);
    }
    void cmdTraceRaysNV(VkBuffer raygenShaderBindingTableBuffer, VkDeviceSize raygenShaderBindingOffset, VkBuffer missShaderBindingTableBuffer, VkDeviceSize missShaderBindingOffset, VkDeviceSize missShaderBindingStride, VkBuffer hitShaderBindingTableBuffer, VkDeviceSize hitShaderBindingOffset, VkDeviceSize hitShaderBindingStride, VkBuffer callableShaderBindingTableBuffer, VkDeviceSize callableShaderBindingOffset, VkDeviceSize callableShaderBindingStride, uint width, uint height, uint depth) {
        vulkan.vkCmdTraceRaysNV(handle, raygenShaderBindingTableBuffer, raygenShaderBindingOffset, missShaderBindingTableBuffer, missShaderBindingOffset, missShaderBindingStride, hitShaderBindingTableBuffer, hitShaderBindingOffset, hitShaderBindingStride, callableShaderBindingTableBuffer, callableShaderBindingOffset, callableShaderBindingStride, width, height, depth);
    }
    void cmdWriteAccelerationStructuresPropertiesNV(uint accelerationStructureCount, const(VkAccelerationStructureNV)* pAccelerationStructures, VkQueryType queryType, VkQueryPool queryPool, uint firstQuery) {
        vulkan.vkCmdWriteAccelerationStructuresPropertiesNV(handle, accelerationStructureCount, pAccelerationStructures, queryType, queryPool, firstQuery);
    }
    void cmdWriteBufferMarkerAMD(VkPipelineStageFlagBits pipelineStage, VkBuffer dstBuffer, VkDeviceSize dstOffset, uint marker) {
        vulkan.vkCmdWriteBufferMarkerAMD(handle, pipelineStage, dstBuffer, dstOffset, marker);
    }
    void cmdWriteBufferMarker2AMD(VkPipelineStageFlags2 stage, VkBuffer dstBuffer, VkDeviceSize dstOffset, uint marker) {
        vulkan.vkCmdWriteBufferMarker2AMD(handle, stage, dstBuffer, dstOffset, marker);
    }
    void cmdDrawMeshTasksNV(uint taskCount, uint firstTask) {
        vulkan.vkCmdDrawMeshTasksNV(handle, taskCount, firstTask);
    }
    void cmdDrawMeshTasksIndirectNV(VkBuffer buffer, VkDeviceSize offset, uint drawCount, uint stride) {
        vulkan.vkCmdDrawMeshTasksIndirectNV(handle, buffer, offset, drawCount, stride);
    }
    void cmdDrawMeshTasksIndirectCountNV(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawMeshTasksIndirectCountNV(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
    void cmdSetExclusiveScissorEnableNV(uint firstExclusiveScissor, uint exclusiveScissorCount, const(VkBool32)* pExclusiveScissorEnables) {
        vulkan.vkCmdSetExclusiveScissorEnableNV(handle, firstExclusiveScissor, exclusiveScissorCount, pExclusiveScissorEnables);
    }
    void cmdSetExclusiveScissorNV(uint firstExclusiveScissor, uint exclusiveScissorCount, const(VkRect2D)* pExclusiveScissors) {
        vulkan.vkCmdSetExclusiveScissorNV(handle, firstExclusiveScissor, exclusiveScissorCount, pExclusiveScissors);
    }
    void cmdSetCheckpointNV(const(void)* pCheckpointMarker) {
        vulkan.vkCmdSetCheckpointNV(handle, pCheckpointMarker);
    }
    VkResult cmdSetPerformanceMarkerINTEL(const(VkPerformanceMarkerInfoINTEL)* pMarkerInfo) {
        return vulkan.vkCmdSetPerformanceMarkerINTEL(handle, pMarkerInfo);
    }
    VkResult cmdSetPerformanceStreamMarkerINTEL(const(VkPerformanceStreamMarkerInfoINTEL)* pMarkerInfo) {
        return vulkan.vkCmdSetPerformanceStreamMarkerINTEL(handle, pMarkerInfo);
    }
    VkResult cmdSetPerformanceOverrideINTEL(const(VkPerformanceOverrideInfoINTEL)* pOverrideInfo) {
        return vulkan.vkCmdSetPerformanceOverrideINTEL(handle, pOverrideInfo);
    }
    void cmdSetLineStippleEXT(uint lineStippleFactor, ushort lineStipplePattern) {
        vulkan.vkCmdSetLineStippleEXT(handle, lineStippleFactor, lineStipplePattern);
    }
    void cmdSetCullModeEXT(VkCullModeFlags cullMode) {
        vulkan.vkCmdSetCullModeEXT(handle, cullMode);
    }
    void cmdSetFrontFaceEXT(VkFrontFace frontFace) {
        vulkan.vkCmdSetFrontFaceEXT(handle, frontFace);
    }
    void cmdSetPrimitiveTopologyEXT(VkPrimitiveTopology primitiveTopology) {
        vulkan.vkCmdSetPrimitiveTopologyEXT(handle, primitiveTopology);
    }
    void cmdSetViewportWithCountEXT(uint viewportCount, const(VkViewport)* pViewports) {
        vulkan.vkCmdSetViewportWithCountEXT(handle, viewportCount, pViewports);
    }
    void cmdSetScissorWithCountEXT(uint scissorCount, const(VkRect2D)* pScissors) {
        vulkan.vkCmdSetScissorWithCountEXT(handle, scissorCount, pScissors);
    }
    void cmdBindVertexBuffers2EXT(uint firstBinding, uint bindingCount, const(VkBuffer)* pBuffers, const(VkDeviceSize)* pOffsets, const(VkDeviceSize)* pSizes, const(VkDeviceSize)* pStrides) {
        vulkan.vkCmdBindVertexBuffers2EXT(handle, firstBinding, bindingCount, pBuffers, pOffsets, pSizes, pStrides);
    }
    void cmdSetDepthTestEnableEXT(VkBool32 depthTestEnable) {
        vulkan.vkCmdSetDepthTestEnableEXT(handle, depthTestEnable);
    }
    void cmdSetDepthWriteEnableEXT(VkBool32 depthWriteEnable) {
        vulkan.vkCmdSetDepthWriteEnableEXT(handle, depthWriteEnable);
    }
    void cmdSetDepthCompareOpEXT(VkCompareOp depthCompareOp) {
        vulkan.vkCmdSetDepthCompareOpEXT(handle, depthCompareOp);
    }
    void cmdSetDepthBoundsTestEnableEXT(VkBool32 depthBoundsTestEnable) {
        vulkan.vkCmdSetDepthBoundsTestEnableEXT(handle, depthBoundsTestEnable);
    }
    void cmdSetStencilTestEnableEXT(VkBool32 stencilTestEnable) {
        vulkan.vkCmdSetStencilTestEnableEXT(handle, stencilTestEnable);
    }
    void cmdSetStencilOpEXT(VkStencilFaceFlags faceMask, VkStencilOp failOp, VkStencilOp passOp, VkStencilOp depthFailOp, VkCompareOp compareOp) {
        vulkan.vkCmdSetStencilOpEXT(handle, faceMask, failOp, passOp, depthFailOp, compareOp);
    }
    void cmdPreprocessGeneratedCommandsNV(const(VkGeneratedCommandsInfoNV)* pGeneratedCommandsInfo) {
        vulkan.vkCmdPreprocessGeneratedCommandsNV(handle, pGeneratedCommandsInfo);
    }
    void cmdExecuteGeneratedCommandsNV(VkBool32 isPreprocessed, const(VkGeneratedCommandsInfoNV)* pGeneratedCommandsInfo) {
        vulkan.vkCmdExecuteGeneratedCommandsNV(handle, isPreprocessed, pGeneratedCommandsInfo);
    }
    void cmdBindPipelineShaderGroupNV(VkPipelineBindPoint pipelineBindPoint, VkPipeline pipeline, uint groupIndex) {
        vulkan.vkCmdBindPipelineShaderGroupNV(handle, pipelineBindPoint, pipeline, groupIndex);
    }
    void cmdSetDepthBias2EXT(const(VkDepthBiasInfoEXT)* pDepthBiasInfo) {
        vulkan.vkCmdSetDepthBias2EXT(handle, pDepthBiasInfo);
    }
    void cmdDispatchTileQCOM(const(VkDispatchTileInfoQCOM)* pDispatchTileInfo) {
        vulkan.vkCmdDispatchTileQCOM(handle, pDispatchTileInfo);
    }
    void cmdBeginPerTileExecutionQCOM(const(VkPerTileBeginInfoQCOM)* pPerTileBeginInfo) {
        vulkan.vkCmdBeginPerTileExecutionQCOM(handle, pPerTileBeginInfo);
    }
    void cmdEndPerTileExecutionQCOM(const(VkPerTileEndInfoQCOM)* pPerTileEndInfo) {
        vulkan.vkCmdEndPerTileExecutionQCOM(handle, pPerTileEndInfo);
    }
    void cmdBindDescriptorBuffersEXT(uint bufferCount, const(VkDescriptorBufferBindingInfoEXT)* pBindingInfos) {
        vulkan.vkCmdBindDescriptorBuffersEXT(handle, bufferCount, pBindingInfos);
    }
    void cmdSetDescriptorBufferOffsetsEXT(VkPipelineBindPoint pipelineBindPoint, VkPipelineLayout layout, uint firstSet, uint setCount, const(uint)* pBufferIndices, const(VkDeviceSize)* pOffsets) {
        vulkan.vkCmdSetDescriptorBufferOffsetsEXT(handle, pipelineBindPoint, layout, firstSet, setCount, pBufferIndices, pOffsets);
    }
    void cmdBindDescriptorBufferEmbeddedSamplersEXT(VkPipelineBindPoint pipelineBindPoint, VkPipelineLayout layout, uint set) {
        vulkan.vkCmdBindDescriptorBufferEmbeddedSamplersEXT(handle, pipelineBindPoint, layout, set);
    }
    void cmdSetFragmentShadingRateEnumNV(VkFragmentShadingRateNV shadingRate, const(VkFragmentShadingRateCombinerOpKHR[2]) combinerOps) {
        vulkan.vkCmdSetFragmentShadingRateEnumNV(handle, shadingRate, combinerOps);
    }
    void cmdSetVertexInputEXT(uint vertexBindingDescriptionCount, const(VkVertexInputBindingDescription2EXT)* pVertexBindingDescriptions, uint vertexAttributeDescriptionCount, const(VkVertexInputAttributeDescription2EXT)* pVertexAttributeDescriptions) {
        vulkan.vkCmdSetVertexInputEXT(handle, vertexBindingDescriptionCount, pVertexBindingDescriptions, vertexAttributeDescriptionCount, pVertexAttributeDescriptions);
    }
    void cmdSubpassShadingHUAWEI() {
        vulkan.vkCmdSubpassShadingHUAWEI(handle);
    }
    void cmdBindInvocationMaskHUAWEI(VkImageView imageView, VkImageLayout imageLayout) {
        vulkan.vkCmdBindInvocationMaskHUAWEI(handle, imageView, imageLayout);
    }
    void cmdSetPatchControlPointsEXT(uint patchControlPoints) {
        vulkan.vkCmdSetPatchControlPointsEXT(handle, patchControlPoints);
    }
    void cmdSetRasterizerDiscardEnableEXT(VkBool32 rasterizerDiscardEnable) {
        vulkan.vkCmdSetRasterizerDiscardEnableEXT(handle, rasterizerDiscardEnable);
    }
    void cmdSetDepthBiasEnableEXT(VkBool32 depthBiasEnable) {
        vulkan.vkCmdSetDepthBiasEnableEXT(handle, depthBiasEnable);
    }
    void cmdSetLogicOpEXT(VkLogicOp logicOp) {
        vulkan.vkCmdSetLogicOpEXT(handle, logicOp);
    }
    void cmdSetPrimitiveRestartEnableEXT(VkBool32 primitiveRestartEnable) {
        vulkan.vkCmdSetPrimitiveRestartEnableEXT(handle, primitiveRestartEnable);
    }
    void cmdSetColorWriteEnableEXT(uint attachmentCount, const(VkBool32)* pColorWriteEnables) {
        vulkan.vkCmdSetColorWriteEnableEXT(handle, attachmentCount, pColorWriteEnables);
    }
    void cmdDrawMultiEXT(uint drawCount, const(VkMultiDrawInfoEXT)* pVertexInfo, uint instanceCount, uint firstInstance, uint stride) {
        vulkan.vkCmdDrawMultiEXT(handle, drawCount, pVertexInfo, instanceCount, firstInstance, stride);
    }
    void cmdDrawMultiIndexedEXT(uint drawCount, const(VkMultiDrawIndexedInfoEXT)* pIndexInfo, uint instanceCount, uint firstInstance, uint stride, const(int)* pVertexOffset) {
        vulkan.vkCmdDrawMultiIndexedEXT(handle, drawCount, pIndexInfo, instanceCount, firstInstance, stride, pVertexOffset);
    }
    void cmdBuildMicromapsEXT(uint infoCount, const(VkMicromapBuildInfoEXT)* pInfos) {
        vulkan.vkCmdBuildMicromapsEXT(handle, infoCount, pInfos);
    }
    void cmdCopyMicromapEXT(const(VkCopyMicromapInfoEXT)* pInfo) {
        vulkan.vkCmdCopyMicromapEXT(handle, pInfo);
    }
    void cmdCopyMicromapToMemoryEXT(const(VkCopyMicromapToMemoryInfoEXT)* pInfo) {
        vulkan.vkCmdCopyMicromapToMemoryEXT(handle, pInfo);
    }
    void cmdCopyMemoryToMicromapEXT(const(VkCopyMemoryToMicromapInfoEXT)* pInfo) {
        vulkan.vkCmdCopyMemoryToMicromapEXT(handle, pInfo);
    }
    void cmdWriteMicromapsPropertiesEXT(uint micromapCount, const(VkMicromapEXT)* pMicromaps, VkQueryType queryType, VkQueryPool queryPool, uint firstQuery) {
        vulkan.vkCmdWriteMicromapsPropertiesEXT(handle, micromapCount, pMicromaps, queryType, queryPool, firstQuery);
    }
    void cmdDrawClusterHUAWEI(uint groupCountX, uint groupCountY, uint groupCountZ) {
        vulkan.vkCmdDrawClusterHUAWEI(handle, groupCountX, groupCountY, groupCountZ);
    }
    void cmdDrawClusterIndirectHUAWEI(VkBuffer buffer, VkDeviceSize offset) {
        vulkan.vkCmdDrawClusterIndirectHUAWEI(handle, buffer, offset);
    }
    void cmdCopyMemoryIndirectNV(VkDeviceAddress copyBufferAddress, uint copyCount, uint stride) {
        vulkan.vkCmdCopyMemoryIndirectNV(handle, copyBufferAddress, copyCount, stride);
    }
    void cmdCopyMemoryToImageIndirectNV(VkDeviceAddress copyBufferAddress, uint copyCount, uint stride, VkImage dstImage, VkImageLayout dstImageLayout, const(VkImageSubresourceLayers)* pImageSubresources) {
        vulkan.vkCmdCopyMemoryToImageIndirectNV(handle, copyBufferAddress, copyCount, stride, dstImage, dstImageLayout, pImageSubresources);
    }
    void cmdDecompressMemoryNV(uint decompressRegionCount, const(VkDecompressMemoryRegionNV)* pDecompressMemoryRegions) {
        vulkan.vkCmdDecompressMemoryNV(handle, decompressRegionCount, pDecompressMemoryRegions);
    }
    void cmdDecompressMemoryIndirectCountNV(VkDeviceAddress indirectCommandsAddress, VkDeviceAddress indirectCommandsCountAddress, uint stride) {
        vulkan.vkCmdDecompressMemoryIndirectCountNV(handle, indirectCommandsAddress, indirectCommandsCountAddress, stride);
    }
    void cmdUpdatePipelineIndirectBufferNV(VkPipelineBindPoint pipelineBindPoint, VkPipeline pipeline) {
        vulkan.vkCmdUpdatePipelineIndirectBufferNV(handle, pipelineBindPoint, pipeline);
    }
    void cmdSetDepthClampEnableEXT(VkBool32 depthClampEnable) {
        vulkan.vkCmdSetDepthClampEnableEXT(handle, depthClampEnable);
    }
    void cmdSetPolygonModeEXT(VkPolygonMode polygonMode) {
        vulkan.vkCmdSetPolygonModeEXT(handle, polygonMode);
    }
    void cmdSetRasterizationSamplesEXT(VkSampleCountFlagBits rasterizationSamples) {
        vulkan.vkCmdSetRasterizationSamplesEXT(handle, rasterizationSamples);
    }
    void cmdSetSampleMaskEXT(VkSampleCountFlagBits samples, const(VkSampleMask)* pSampleMask) {
        vulkan.vkCmdSetSampleMaskEXT(handle, samples, pSampleMask);
    }
    void cmdSetAlphaToCoverageEnableEXT(VkBool32 alphaToCoverageEnable) {
        vulkan.vkCmdSetAlphaToCoverageEnableEXT(handle, alphaToCoverageEnable);
    }
    void cmdSetAlphaToOneEnableEXT(VkBool32 alphaToOneEnable) {
        vulkan.vkCmdSetAlphaToOneEnableEXT(handle, alphaToOneEnable);
    }
    void cmdSetLogicOpEnableEXT(VkBool32 logicOpEnable) {
        vulkan.vkCmdSetLogicOpEnableEXT(handle, logicOpEnable);
    }
    void cmdSetColorBlendEnableEXT(uint firstAttachment, uint attachmentCount, const(VkBool32)* pColorBlendEnables) {
        vulkan.vkCmdSetColorBlendEnableEXT(handle, firstAttachment, attachmentCount, pColorBlendEnables);
    }
    void cmdSetColorBlendEquationEXT(uint firstAttachment, uint attachmentCount, const(VkColorBlendEquationEXT)* pColorBlendEquations) {
        vulkan.vkCmdSetColorBlendEquationEXT(handle, firstAttachment, attachmentCount, pColorBlendEquations);
    }
    void cmdSetColorWriteMaskEXT(uint firstAttachment, uint attachmentCount, const(VkColorComponentFlags)* pColorWriteMasks) {
        vulkan.vkCmdSetColorWriteMaskEXT(handle, firstAttachment, attachmentCount, pColorWriteMasks);
    }
    void cmdSetTessellationDomainOriginEXT(VkTessellationDomainOrigin domainOrigin) {
        vulkan.vkCmdSetTessellationDomainOriginEXT(handle, domainOrigin);
    }
    void cmdSetRasterizationStreamEXT(uint rasterizationStream) {
        vulkan.vkCmdSetRasterizationStreamEXT(handle, rasterizationStream);
    }
    void cmdSetConservativeRasterizationModeEXT(VkConservativeRasterizationModeEXT conservativeRasterizationMode) {
        vulkan.vkCmdSetConservativeRasterizationModeEXT(handle, conservativeRasterizationMode);
    }
    void cmdSetExtraPrimitiveOverestimationSizeEXT(float extraPrimitiveOverestimationSize) {
        vulkan.vkCmdSetExtraPrimitiveOverestimationSizeEXT(handle, extraPrimitiveOverestimationSize);
    }
    void cmdSetDepthClipEnableEXT(VkBool32 depthClipEnable) {
        vulkan.vkCmdSetDepthClipEnableEXT(handle, depthClipEnable);
    }
    void cmdSetSampleLocationsEnableEXT(VkBool32 sampleLocationsEnable) {
        vulkan.vkCmdSetSampleLocationsEnableEXT(handle, sampleLocationsEnable);
    }
    void cmdSetColorBlendAdvancedEXT(uint firstAttachment, uint attachmentCount, const(VkColorBlendAdvancedEXT)* pColorBlendAdvanced) {
        vulkan.vkCmdSetColorBlendAdvancedEXT(handle, firstAttachment, attachmentCount, pColorBlendAdvanced);
    }
    void cmdSetProvokingVertexModeEXT(VkProvokingVertexModeEXT provokingVertexMode) {
        vulkan.vkCmdSetProvokingVertexModeEXT(handle, provokingVertexMode);
    }
    void cmdSetLineRasterizationModeEXT(VkLineRasterizationModeEXT lineRasterizationMode) {
        vulkan.vkCmdSetLineRasterizationModeEXT(handle, lineRasterizationMode);
    }
    void cmdSetLineStippleEnableEXT(VkBool32 stippledLineEnable) {
        vulkan.vkCmdSetLineStippleEnableEXT(handle, stippledLineEnable);
    }
    void cmdSetDepthClipNegativeOneToOneEXT(VkBool32 negativeOneToOne) {
        vulkan.vkCmdSetDepthClipNegativeOneToOneEXT(handle, negativeOneToOne);
    }
    void cmdSetViewportWScalingEnableNV(VkBool32 viewportWScalingEnable) {
        vulkan.vkCmdSetViewportWScalingEnableNV(handle, viewportWScalingEnable);
    }
    void cmdSetViewportSwizzleNV(uint firstViewport, uint viewportCount, const(VkViewportSwizzleNV)* pViewportSwizzles) {
        vulkan.vkCmdSetViewportSwizzleNV(handle, firstViewport, viewportCount, pViewportSwizzles);
    }
    void cmdSetCoverageToColorEnableNV(VkBool32 coverageToColorEnable) {
        vulkan.vkCmdSetCoverageToColorEnableNV(handle, coverageToColorEnable);
    }
    void cmdSetCoverageToColorLocationNV(uint coverageToColorLocation) {
        vulkan.vkCmdSetCoverageToColorLocationNV(handle, coverageToColorLocation);
    }
    void cmdSetCoverageModulationModeNV(VkCoverageModulationModeNV coverageModulationMode) {
        vulkan.vkCmdSetCoverageModulationModeNV(handle, coverageModulationMode);
    }
    void cmdSetCoverageModulationTableEnableNV(VkBool32 coverageModulationTableEnable) {
        vulkan.vkCmdSetCoverageModulationTableEnableNV(handle, coverageModulationTableEnable);
    }
    void cmdSetCoverageModulationTableNV(uint coverageModulationTableCount, const(float)* pCoverageModulationTable) {
        vulkan.vkCmdSetCoverageModulationTableNV(handle, coverageModulationTableCount, pCoverageModulationTable);
    }
    void cmdSetShadingRateImageEnableNV(VkBool32 shadingRateImageEnable) {
        vulkan.vkCmdSetShadingRateImageEnableNV(handle, shadingRateImageEnable);
    }
    void cmdSetRepresentativeFragmentTestEnableNV(VkBool32 representativeFragmentTestEnable) {
        vulkan.vkCmdSetRepresentativeFragmentTestEnableNV(handle, representativeFragmentTestEnable);
    }
    void cmdSetCoverageReductionModeNV(VkCoverageReductionModeNV coverageReductionMode) {
        vulkan.vkCmdSetCoverageReductionModeNV(handle, coverageReductionMode);
    }
    void cmdCopyTensorARM(const(VkCopyTensorInfoARM)* pCopyTensorInfo) {
        vulkan.vkCmdCopyTensorARM(handle, pCopyTensorInfo);
    }
    void cmdOpticalFlowExecuteNV(VkOpticalFlowSessionNV session, const(VkOpticalFlowExecuteInfoNV)* pExecuteInfo) {
        vulkan.vkCmdOpticalFlowExecuteNV(handle, session, pExecuteInfo);
    }
    void cmdBindShadersEXT(uint stageCount, const(VkShaderStageFlagBits)* pStages, const(VkShaderEXT)* pShaders) {
        vulkan.vkCmdBindShadersEXT(handle, stageCount, pStages, pShaders);
    }
    void cmdSetDepthClampRangeEXT(VkDepthClampModeEXT depthClampMode, const(VkDepthClampRangeEXT)* pDepthClampRange) {
        vulkan.vkCmdSetDepthClampRangeEXT(handle, depthClampMode, pDepthClampRange);
    }
    void cmdConvertCooperativeVectorMatrixNV(uint infoCount, const(VkConvertCooperativeVectorMatrixInfoNV)* pInfos) {
        vulkan.vkCmdConvertCooperativeVectorMatrixNV(handle, infoCount, pInfos);
    }
    void cmdDispatchDataGraphARM(VkDataGraphPipelineSessionARM session, const(VkDataGraphPipelineDispatchInfoARM)* pInfo) {
        vulkan.vkCmdDispatchDataGraphARM(handle, session, pInfo);
    }
    void cmdSetAttachmentFeedbackLoopEnableEXT(VkImageAspectFlags aspectMask) {
        vulkan.vkCmdSetAttachmentFeedbackLoopEnableEXT(handle, aspectMask);
    }
    void cmdBindTileMemoryQCOM(const(VkTileMemoryBindInfoQCOM)* pTileMemoryBindInfo) {
        vulkan.vkCmdBindTileMemoryQCOM(handle, pTileMemoryBindInfo);
    }
    void cmdDecompressMemoryEXT(const(VkDecompressMemoryInfoEXT)* pDecompressMemoryInfoEXT) {
        vulkan.vkCmdDecompressMemoryEXT(handle, pDecompressMemoryInfoEXT);
    }
    void cmdDecompressMemoryIndirectCountEXT(VkMemoryDecompressionMethodFlagsEXT decompressionMethod, VkDeviceAddress indirectCommandsAddress, VkDeviceAddress indirectCommandsCountAddress, uint maxDecompressionCount, uint stride) {
        vulkan.vkCmdDecompressMemoryIndirectCountEXT(handle, decompressionMethod, indirectCommandsAddress, indirectCommandsCountAddress, maxDecompressionCount, stride);
    }
    void cmdBuildClusterAccelerationStructureIndirectNV(const(VkClusterAccelerationStructureCommandsInfoNV)* pCommandInfos) {
        vulkan.vkCmdBuildClusterAccelerationStructureIndirectNV(handle, pCommandInfos);
    }
    void cmdBuildPartitionedAccelerationStructuresNV(const(VkBuildPartitionedAccelerationStructureInfoNV)* pBuildInfo) {
        vulkan.vkCmdBuildPartitionedAccelerationStructuresNV(handle, pBuildInfo);
    }
    void cmdPreprocessGeneratedCommandsEXT(const(VkGeneratedCommandsInfoEXT)* pGeneratedCommandsInfo, VkCommandBuffer stateCommandBuffer) {
        vulkan.vkCmdPreprocessGeneratedCommandsEXT(handle, pGeneratedCommandsInfo, stateCommandBuffer);
    }
    void cmdExecuteGeneratedCommandsEXT(VkBool32 isPreprocessed, const(VkGeneratedCommandsInfoEXT)* pGeneratedCommandsInfo) {
        vulkan.vkCmdExecuteGeneratedCommandsEXT(handle, isPreprocessed, pGeneratedCommandsInfo);
    }
    void cmdEndRendering2EXT(const(VkRenderingEndInfoKHR)* pRenderingEndInfo) {
        vulkan.vkCmdEndRendering2EXT(handle, pRenderingEndInfo);
    }
    void cmdBeginCustomResolveEXT(const(VkBeginCustomResolveInfoEXT)* pBeginCustomResolveInfo) {
        vulkan.vkCmdBeginCustomResolveEXT(handle, pBeginCustomResolveInfo);
    }
    void cmdSetComputeOccupancyPriorityNV(const(VkComputeOccupancyPriorityParametersNV)* pParameters) {
        vulkan.vkCmdSetComputeOccupancyPriorityNV(handle, pParameters);
    }
    void cmdBuildAccelerationStructuresKHR(uint infoCount, const(VkAccelerationStructureBuildGeometryInfoKHR)* pInfos, const(VkAccelerationStructureBuildRangeInfoKHR*)* ppBuildRangeInfos) {
        vulkan.vkCmdBuildAccelerationStructuresKHR(handle, infoCount, pInfos, ppBuildRangeInfos);
    }
    void cmdBuildAccelerationStructuresIndirectKHR(uint infoCount, const(VkAccelerationStructureBuildGeometryInfoKHR)* pInfos, const(VkDeviceAddress)* pIndirectDeviceAddresses, const(uint)* pIndirectStrides, const(uint*)* ppMaxPrimitiveCounts) {
        vulkan.vkCmdBuildAccelerationStructuresIndirectKHR(handle, infoCount, pInfos, pIndirectDeviceAddresses, pIndirectStrides, ppMaxPrimitiveCounts);
    }
    void cmdCopyAccelerationStructureKHR(const(VkCopyAccelerationStructureInfoKHR)* pInfo) {
        vulkan.vkCmdCopyAccelerationStructureKHR(handle, pInfo);
    }
    void cmdCopyAccelerationStructureToMemoryKHR(const(VkCopyAccelerationStructureToMemoryInfoKHR)* pInfo) {
        vulkan.vkCmdCopyAccelerationStructureToMemoryKHR(handle, pInfo);
    }
    void cmdCopyMemoryToAccelerationStructureKHR(const(VkCopyMemoryToAccelerationStructureInfoKHR)* pInfo) {
        vulkan.vkCmdCopyMemoryToAccelerationStructureKHR(handle, pInfo);
    }
    void cmdWriteAccelerationStructuresPropertiesKHR(uint accelerationStructureCount, const(VkAccelerationStructureKHR)* pAccelerationStructures, VkQueryType queryType, VkQueryPool queryPool, uint firstQuery) {
        vulkan.vkCmdWriteAccelerationStructuresPropertiesKHR(handle, accelerationStructureCount, pAccelerationStructures, queryType, queryPool, firstQuery);
    }
    void cmdTraceRaysKHR(const(VkStridedDeviceAddressRegionKHR)* pRaygenShaderBindingTable, const(VkStridedDeviceAddressRegionKHR)* pMissShaderBindingTable, const(VkStridedDeviceAddressRegionKHR)* pHitShaderBindingTable, const(VkStridedDeviceAddressRegionKHR)* pCallableShaderBindingTable, uint width, uint height, uint depth) {
        vulkan.vkCmdTraceRaysKHR(handle, pRaygenShaderBindingTable, pMissShaderBindingTable, pHitShaderBindingTable, pCallableShaderBindingTable, width, height, depth);
    }
    void cmdTraceRaysIndirectKHR(const(VkStridedDeviceAddressRegionKHR)* pRaygenShaderBindingTable, const(VkStridedDeviceAddressRegionKHR)* pMissShaderBindingTable, const(VkStridedDeviceAddressRegionKHR)* pHitShaderBindingTable, const(VkStridedDeviceAddressRegionKHR)* pCallableShaderBindingTable, VkDeviceAddress indirectDeviceAddress) {
        vulkan.vkCmdTraceRaysIndirectKHR(handle, pRaygenShaderBindingTable, pMissShaderBindingTable, pHitShaderBindingTable, pCallableShaderBindingTable, indirectDeviceAddress);
    }
    void cmdSetRayTracingPipelineStackSizeKHR(uint pipelineStackSize) {
        vulkan.vkCmdSetRayTracingPipelineStackSizeKHR(handle, pipelineStackSize);
    }
    void cmdDrawMeshTasksEXT(uint groupCountX, uint groupCountY, uint groupCountZ) {
        vulkan.vkCmdDrawMeshTasksEXT(handle, groupCountX, groupCountY, groupCountZ);
    }
    void cmdDrawMeshTasksIndirectEXT(VkBuffer buffer, VkDeviceSize offset, uint drawCount, uint stride) {
        vulkan.vkCmdDrawMeshTasksIndirectEXT(handle, buffer, offset, drawCount, stride);
    }
    void cmdDrawMeshTasksIndirectCountEXT(VkBuffer buffer, VkDeviceSize offset, VkBuffer countBuffer, VkDeviceSize countBufferOffset, uint maxDrawCount, uint stride) {
        vulkan.vkCmdDrawMeshTasksIndirectCountEXT(handle, buffer, offset, countBuffer, countBufferOffset, maxDrawCount, stride);
    }
}

class CommandPool {
    VkCommandPoolId handle;
    Device parentRef;
    this(VkCommandPoolId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyCommandPool(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyCommandPool(parentRef.handle, handle, pAllocator);
    }
    VkResult resetCommandPool(VkCommandPoolResetFlags flags) {
        return vulkan.vkResetCommandPool(parentRef.handle, handle, flags);
    }
    void trimCommandPool(VkCommandPoolTrimFlags flags) {
        vulkan.vkTrimCommandPool(parentRef.handle, handle, flags);
    }
    void trimCommandPoolKHR(VkCommandPoolTrimFlags flags) {
        vulkan.vkTrimCommandPoolKHR(parentRef.handle, handle, flags);
    }
}

class CuFunctionNVX {
    VkCuFunctionNVX handle;
    this(VkCuFunctionNVX handle) {
        this.handle = handle;
    }
    void destroyCuFunctionNVX(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyCuFunctionNVX(device, handle, pAllocator);
    }
}

class CuModuleNVX {
    VkCuModuleNVX handle;
    this(VkCuModuleNVX handle) {
        this.handle = handle;
    }
    void destroyCuModuleNVX(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyCuModuleNVX(device, handle, pAllocator);
    }
}

class DataGraphPipelineSessionARM {
    VkDataGraphPipelineSessionARM handle;
    this(VkDataGraphPipelineSessionARM handle) {
        this.handle = handle;
    }
    void destroyDataGraphPipelineSessionARM(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDataGraphPipelineSessionARM(device, handle, pAllocator);
    }
}

class DebugReportCallbackEXT {
    VkDebugReportCallbackEXT handle;
    this(VkDebugReportCallbackEXT handle) {
        this.handle = handle;
    }
    void destroyDebugReportCallbackEXT(VkInstance instance, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDebugReportCallbackEXT(instance, handle, pAllocator);
    }
}

class DebugUtilsMessengerEXT {
    VkDebugUtilsMessengerEXTId handle;
    Instance parentRef;
    this(VkDebugUtilsMessengerEXTId handle, Instance parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyDebugUtilsMessengerEXT(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDebugUtilsMessengerEXT(parentRef.handle, handle, pAllocator);
    }
}

class DeferredOperationKHR {
    VkDeferredOperationKHR handle;
    this(VkDeferredOperationKHR handle) {
        this.handle = handle;
    }
    void destroyDeferredOperationKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDeferredOperationKHR(device, handle, pAllocator);
    }
}

class DescriptorPool {
    VkDescriptorPoolId handle;
    Device parentRef;
    this(VkDescriptorPoolId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyDescriptorPool(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDescriptorPool(parentRef.handle, handle, pAllocator);
    }
    VkResult resetDescriptorPool(VkDescriptorPoolResetFlags flags) {
        return vulkan.vkResetDescriptorPool(parentRef.handle, handle, flags);
    }
}

class DescriptorSet {
    VkDescriptorSetId handle;
    Device parentRef;
    this(VkDescriptorSetId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void updateDescriptorSetWithTemplate(VkDescriptorUpdateTemplate descriptorUpdateTemplate, const(void)* pData) {
        vulkan.vkUpdateDescriptorSetWithTemplate(parentRef.handle, handle, descriptorUpdateTemplate, pData);
    }
    void updateDescriptorSetWithTemplateKHR(VkDescriptorUpdateTemplate descriptorUpdateTemplate, const(void)* pData) {
        vulkan.vkUpdateDescriptorSetWithTemplateKHR(parentRef.handle, handle, descriptorUpdateTemplate, pData);
    }
    void getDescriptorSetHostMappingVALVE(void** ppData) {
        vulkan.vkGetDescriptorSetHostMappingVALVE(parentRef.handle, handle, ppData);
    }
}

class DescriptorSetLayout {
    VkDescriptorSetLayoutId handle;
    Device parentRef;
    this(VkDescriptorSetLayoutId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyDescriptorSetLayout(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDescriptorSetLayout(parentRef.handle, handle, pAllocator);
    }
    void getDescriptorSetLayoutSizeEXT(VkDeviceSize* pLayoutSizeInBytes) {
        vulkan.vkGetDescriptorSetLayoutSizeEXT(parentRef.handle, handle, pLayoutSizeInBytes);
    }
    void getDescriptorSetLayoutBindingOffsetEXT(uint binding, VkDeviceSize* pOffset) {
        vulkan.vkGetDescriptorSetLayoutBindingOffsetEXT(parentRef.handle, handle, binding, pOffset);
    }
}

class DescriptorUpdateTemplate {
    VkDescriptorUpdateTemplate handle;
    this(VkDescriptorUpdateTemplate handle) {
        this.handle = handle;
    }
    void destroyDescriptorUpdateTemplate(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDescriptorUpdateTemplate(device, handle, pAllocator);
    }
    void destroyDescriptorUpdateTemplateKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDescriptorUpdateTemplateKHR(device, handle, pAllocator);
    }
}

class Device {
    VkDeviceId handle;
    PhysicalDevice parentRef;
    this(VkDeviceId handle, PhysicalDevice parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    PFN_vkVoidFunction getDeviceProcAddr(const(char)* pName) {
        return vulkan.vkGetDeviceProcAddr(handle, pName);
    }
    void destroyDevice(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyDevice(handle, pAllocator);
    }
    void getDeviceQueue(uint queueFamilyIndex, uint queueIndex, VkQueue* pQueue) {
        vulkan.vkGetDeviceQueue(handle, queueFamilyIndex, queueIndex, pQueue);
    }
    VkResult waitIdle() {
        return vulkan.vkDeviceWaitIdle(handle);
    }
    DeviceMemory allocateMemory(const(VkMemoryAllocateInfo)* pAllocateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDeviceMemoryId h;
        vulkan.vkAllocateMemory(handle, pAllocateInfo, pAllocator, &h);
        return new DeviceMemory(h, this);
    }
    void freeMemory(VkDeviceMemory memory, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkFreeMemory(handle, memory, pAllocator);
    }
    VkResult mapMemory(VkDeviceMemory memory, VkDeviceSize offset, VkDeviceSize size, VkMemoryMapFlags flags, void** ppData) {
        return vulkan.vkMapMemory(handle, memory, offset, size, flags, ppData);
    }
    void unmapMemory(VkDeviceMemory memory) {
        vulkan.vkUnmapMemory(handle, memory);
    }
    VkResult flushMappedMemoryRanges(uint memoryRangeCount, const(VkMappedMemoryRange)* pMemoryRanges) {
        return vulkan.vkFlushMappedMemoryRanges(handle, memoryRangeCount, pMemoryRanges);
    }
    VkResult invalidateMappedMemoryRanges(uint memoryRangeCount, const(VkMappedMemoryRange)* pMemoryRanges) {
        return vulkan.vkInvalidateMappedMemoryRanges(handle, memoryRangeCount, pMemoryRanges);
    }
    Fence createFence(const(VkFenceCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkFenceId h;
        vulkan.vkCreateFence(handle, pCreateInfo, pAllocator, &h);
        return new Fence(h, this);
    }
    VkResult resetFences(uint fenceCount, const(VkFence)* pFences) {
        return vulkan.vkResetFences(handle, fenceCount, pFences);
    }
    VkResult waitForFences(uint fenceCount, const(VkFence)* pFences, VkBool32 waitAll, ulong timeout) {
        return vulkan.vkWaitForFences(handle, fenceCount, pFences, waitAll, timeout);
    }
    Semaphore createSemaphore(const(VkSemaphoreCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSemaphoreId h;
        vulkan.vkCreateSemaphore(handle, pCreateInfo, pAllocator, &h);
        return new Semaphore(h, this);
    }
    QueryPool createQueryPool(const(VkQueryPoolCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkQueryPoolId h;
        vulkan.vkCreateQueryPool(handle, pCreateInfo, pAllocator, &h);
        return new QueryPool(h, this);
    }
    Buffer createBuffer(const(VkBufferCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkBufferId h;
        vulkan.vkCreateBuffer(handle, pCreateInfo, pAllocator, &h);
        return new Buffer(h, this);
    }
    Image createImage(const(VkImageCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkImageId h;
        vulkan.vkCreateImage(handle, pCreateInfo, pAllocator, &h);
        return new Image(h, this);
    }
    ImageView createImageView(const(VkImageViewCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkImageViewId h;
        vulkan.vkCreateImageView(handle, pCreateInfo, pAllocator, &h);
        return new ImageView(h, this);
    }
    CommandPool createCommandPool(const(VkCommandPoolCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkCommandPoolId h;
        vulkan.vkCreateCommandPool(handle, pCreateInfo, pAllocator, &h);
        return new CommandPool(h, this);
    }
    CommandBuffer allocateCommandBuffers(const(VkCommandBufferAllocateInfo)* pAllocateInfo) {
        VkCommandBufferId h;
        vulkan.vkAllocateCommandBuffers(handle, pAllocateInfo, &h);
        return new CommandBuffer(h, this);
    }
    void freeCommandBuffers(VkCommandPool commandPool, uint commandBufferCount, const(VkCommandBuffer)* pCommandBuffers) {
        vulkan.vkFreeCommandBuffers(handle, commandPool, commandBufferCount, pCommandBuffers);
    }
    Event createEvent(const(VkEventCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkEventId h;
        vulkan.vkCreateEvent(handle, pCreateInfo, pAllocator, &h);
        return new Event(h, this);
    }
    BufferView createBufferView(const(VkBufferViewCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkBufferView h;
        vulkan.vkCreateBufferView(handle, pCreateInfo, pAllocator, &h);
        return new BufferView(h, this);
    }
    ShaderModule createShaderModule(const(VkShaderModuleCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkShaderModuleId h;
        vulkan.vkCreateShaderModule(handle, pCreateInfo, pAllocator, &h);
        return new ShaderModule(h, this);
    }
    PipelineCache createPipelineCache(const(VkPipelineCacheCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineCache h;
        vulkan.vkCreatePipelineCache(handle, pCreateInfo, pAllocator, &h);
        return new PipelineCache(h, this);
    }
    Pipeline createComputePipelines(VkPipelineCache pipelineCache, uint createInfoCount, const(VkComputePipelineCreateInfo)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineId h;
        vulkan.vkCreateComputePipelines(handle, pipelineCache, createInfoCount, pCreateInfos, pAllocator, &h);
        return new Pipeline(h, this);
    }
    PipelineLayout createPipelineLayout(const(VkPipelineLayoutCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineLayoutId h;
        vulkan.vkCreatePipelineLayout(handle, pCreateInfo, pAllocator, &h);
        return new PipelineLayout(h, this);
    }
    Sampler createSampler(const(VkSamplerCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSamplerId h;
        vulkan.vkCreateSampler(handle, pCreateInfo, pAllocator, &h);
        return new Sampler(h, this);
    }
    DescriptorSetLayout createDescriptorSetLayout(const(VkDescriptorSetLayoutCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDescriptorSetLayoutId h;
        vulkan.vkCreateDescriptorSetLayout(handle, pCreateInfo, pAllocator, &h);
        return new DescriptorSetLayout(h, this);
    }
    DescriptorPool createDescriptorPool(const(VkDescriptorPoolCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDescriptorPoolId h;
        vulkan.vkCreateDescriptorPool(handle, pCreateInfo, pAllocator, &h);
        return new DescriptorPool(h, this);
    }
    DescriptorSet allocateDescriptorSets(const(VkDescriptorSetAllocateInfo)* pAllocateInfo) {
        VkDescriptorSetId h;
        vulkan.vkAllocateDescriptorSets(handle, pAllocateInfo, &h);
        return new DescriptorSet(h, this);
    }
    VkResult freeDescriptorSets(VkDescriptorPool descriptorPool, uint descriptorSetCount, const(VkDescriptorSet)* pDescriptorSets) {
        return vulkan.vkFreeDescriptorSets(handle, descriptorPool, descriptorSetCount, pDescriptorSets);
    }
    void updateDescriptorSets(uint descriptorWriteCount, const(VkWriteDescriptorSet)* pDescriptorWrites, uint descriptorCopyCount, const(VkCopyDescriptorSet)* pDescriptorCopies) {
        vulkan.vkUpdateDescriptorSets(handle, descriptorWriteCount, pDescriptorWrites, descriptorCopyCount, pDescriptorCopies);
    }
    Pipeline createGraphicsPipelines(VkPipelineCache pipelineCache, uint createInfoCount, const(VkGraphicsPipelineCreateInfo)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineId h;
        vulkan.vkCreateGraphicsPipelines(handle, pipelineCache, createInfoCount, pCreateInfos, pAllocator, &h);
        return new Pipeline(h, this);
    }
    Framebuffer createFramebuffer(const(VkFramebufferCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkFramebufferId h;
        vulkan.vkCreateFramebuffer(handle, pCreateInfo, pAllocator, &h);
        return new Framebuffer(h, this);
    }
    RenderPass createRenderPass(const(VkRenderPassCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkRenderPassId h;
        vulkan.vkCreateRenderPass(handle, pCreateInfo, pAllocator, &h);
        return new RenderPass(h, this);
    }
    void getRenderAreaGranularity(VkRenderPass renderPass, VkExtent2D* pGranularity) {
        vulkan.vkGetRenderAreaGranularity(handle, renderPass, pGranularity);
    }
    VkResult bindBufferMemory2(uint bindInfoCount, const(VkBindBufferMemoryInfo)* pBindInfos) {
        return vulkan.vkBindBufferMemory2(handle, bindInfoCount, pBindInfos);
    }
    VkResult bindImageMemory2(uint bindInfoCount, const(VkBindImageMemoryInfo)* pBindInfos) {
        return vulkan.vkBindImageMemory2(handle, bindInfoCount, pBindInfos);
    }
    void getDeviceGroupPeerMemoryFeatures(uint heapIndex, uint localDeviceIndex, uint remoteDeviceIndex, VkPeerMemoryFeatureFlags* pPeerMemoryFeatures) {
        vulkan.vkGetDeviceGroupPeerMemoryFeatures(handle, heapIndex, localDeviceIndex, remoteDeviceIndex, pPeerMemoryFeatures);
    }
    void getImageMemoryRequirements2(const(VkImageMemoryRequirementsInfo2)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetImageMemoryRequirements2(handle, pInfo, pMemoryRequirements);
    }
    void getBufferMemoryRequirements2(const(VkBufferMemoryRequirementsInfo2)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetBufferMemoryRequirements2(handle, pInfo, pMemoryRequirements);
    }
    void getImageSparseMemoryRequirements2(const(VkImageSparseMemoryRequirementsInfo2)* pInfo, uint* pSparseMemoryRequirementCount, VkSparseImageMemoryRequirements2* pSparseMemoryRequirements) {
        vulkan.vkGetImageSparseMemoryRequirements2(handle, pInfo, pSparseMemoryRequirementCount, pSparseMemoryRequirements);
    }
    void getDeviceQueue2(const(VkDeviceQueueInfo2)* pQueueInfo, VkQueue* pQueue) {
        vulkan.vkGetDeviceQueue2(handle, pQueueInfo, pQueue);
    }
    DescriptorUpdateTemplate createDescriptorUpdateTemplate(const(VkDescriptorUpdateTemplateCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDescriptorUpdateTemplate h;
        vulkan.vkCreateDescriptorUpdateTemplate(handle, pCreateInfo, pAllocator, &h);
        return new DescriptorUpdateTemplate(h, this);
    }
    void getDescriptorSetLayoutSupport(const(VkDescriptorSetLayoutCreateInfo)* pCreateInfo, VkDescriptorSetLayoutSupport* pSupport) {
        vulkan.vkGetDescriptorSetLayoutSupport(handle, pCreateInfo, pSupport);
    }
    SamplerYcbcrConversion createSamplerYcbcrConversion(const(VkSamplerYcbcrConversionCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSamplerYcbcrConversion h;
        vulkan.vkCreateSamplerYcbcrConversion(handle, pCreateInfo, pAllocator, &h);
        return new SamplerYcbcrConversion(h, this);
    }
    VkResult waitSemaphores(const(VkSemaphoreWaitInfo)* pWaitInfo, ulong timeout) {
        return vulkan.vkWaitSemaphores(handle, pWaitInfo, timeout);
    }
    VkResult signalSemaphore(const(VkSemaphoreSignalInfo)* pSignalInfo) {
        return vulkan.vkSignalSemaphore(handle, pSignalInfo);
    }
    VkDeviceAddress getBufferDeviceAddress(const(VkBufferDeviceAddressInfo)* pInfo) {
        return vulkan.vkGetBufferDeviceAddress(handle, pInfo);
    }
    uint64_t getBufferOpaqueCaptureAddress(const(VkBufferDeviceAddressInfo)* pInfo) {
        return vulkan.vkGetBufferOpaqueCaptureAddress(handle, pInfo);
    }
    uint64_t getDeviceMemoryOpaqueCaptureAddress(const(VkDeviceMemoryOpaqueCaptureAddressInfo)* pInfo) {
        return vulkan.vkGetDeviceMemoryOpaqueCaptureAddress(handle, pInfo);
    }
    RenderPass createRenderPass2(const(VkRenderPassCreateInfo2)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkRenderPassId h;
        vulkan.vkCreateRenderPass2(handle, pCreateInfo, pAllocator, &h);
        return new RenderPass(h, this);
    }
    PrivateDataSlot createPrivateDataSlot(const(VkPrivateDataSlotCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkPrivateDataSlot h;
        vulkan.vkCreatePrivateDataSlot(handle, pCreateInfo, pAllocator, &h);
        return new PrivateDataSlot(h, this);
    }
    VkResult setPrivateData(VkObjectType objectType, ulong objectHandle, VkPrivateDataSlot privateDataSlot, ulong data) {
        return vulkan.vkSetPrivateData(handle, objectType, objectHandle, privateDataSlot, data);
    }
    void getPrivateData(VkObjectType objectType, ulong objectHandle, VkPrivateDataSlot privateDataSlot, ulong* pData) {
        vulkan.vkGetPrivateData(handle, objectType, objectHandle, privateDataSlot, pData);
    }
    void getDeviceImageSparseMemoryRequirements(const(VkDeviceImageMemoryRequirements)* pInfo, uint* pSparseMemoryRequirementCount, VkSparseImageMemoryRequirements2* pSparseMemoryRequirements) {
        vulkan.vkGetDeviceImageSparseMemoryRequirements(handle, pInfo, pSparseMemoryRequirementCount, pSparseMemoryRequirements);
    }
    VkResult mapMemory2(const(VkMemoryMapInfo)* pMemoryMapInfo, void** ppData) {
        return vulkan.vkMapMemory2(handle, pMemoryMapInfo, ppData);
    }
    VkResult unmapMemory2(const(VkMemoryUnmapInfo)* pMemoryUnmapInfo) {
        return vulkan.vkUnmapMemory2(handle, pMemoryUnmapInfo);
    }
    void getDeviceImageSubresourceLayout(const(VkDeviceImageSubresourceInfo)* pInfo, VkSubresourceLayout2* pLayout) {
        vulkan.vkGetDeviceImageSubresourceLayout(handle, pInfo, pLayout);
    }
    VkResult copyMemoryToImage(const(VkCopyMemoryToImageInfo)* pCopyMemoryToImageInfo) {
        return vulkan.vkCopyMemoryToImage(handle, pCopyMemoryToImageInfo);
    }
    VkResult copyImageToMemory(const(VkCopyImageToMemoryInfo)* pCopyImageToMemoryInfo) {
        return vulkan.vkCopyImageToMemory(handle, pCopyImageToMemoryInfo);
    }
    VkResult copyImageToImage(const(VkCopyImageToImageInfo)* pCopyImageToImageInfo) {
        return vulkan.vkCopyImageToImage(handle, pCopyImageToImageInfo);
    }
    VkResult transitionImageLayout(uint transitionCount, const(VkHostImageLayoutTransitionInfo)* pTransitions) {
        return vulkan.vkTransitionImageLayout(handle, transitionCount, pTransitions);
    }
    void getRenderingAreaGranularity(const(VkRenderingAreaInfo)* pRenderingAreaInfo, VkExtent2D* pGranularity) {
        vulkan.vkGetRenderingAreaGranularity(handle, pRenderingAreaInfo, pGranularity);
    }
    SwapchainKHR createSwapchainKHR(const(VkSwapchainCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSwapchainKHRId h;
        vulkan.vkCreateSwapchainKHR(handle, pCreateInfo, pAllocator, &h);
        return new SwapchainKHR(h, this);
    }
    VkResult getSwapchainImagesKHR(VkSwapchainKHR swapchain, uint* pSwapchainImageCount, VkImage* pSwapchainImages) {
        return vulkan.vkGetSwapchainImagesKHR(handle, swapchain, pSwapchainImageCount, pSwapchainImages);
    }
    VkResult acquireNextImageKHR(VkSwapchainKHR swapchain, ulong timeout, VkSemaphore semaphore, VkFence fence, uint* pImageIndex) {
        return vulkan.vkAcquireNextImageKHR(handle, swapchain, timeout, semaphore, fence, pImageIndex);
    }
    VkResult getDeviceGroupSurfacePresentModesKHR(VkSurfaceKHR surface, VkDeviceGroupPresentModeFlagsKHR* pModes) {
        return vulkan.vkGetDeviceGroupSurfacePresentModesKHR(handle, surface, pModes);
    }
    VkResult acquireNextImage2KHR(const(VkAcquireNextImageInfoKHR)* pAcquireInfo, uint* pImageIndex) {
        return vulkan.vkAcquireNextImage2KHR(handle, pAcquireInfo, pImageIndex);
    }
    SwapchainKHR createSharedSwapchainsKHR(uint swapchainCount, const(VkSwapchainCreateInfoKHR)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkSwapchainKHRId h;
        vulkan.vkCreateSharedSwapchainsKHR(handle, swapchainCount, pCreateInfos, pAllocator, &h);
        return new SwapchainKHR(h, this);
    }
    VideoSessionKHR createVideoSessionKHR(const(VkVideoSessionCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkVideoSessionKHR h;
        vulkan.vkCreateVideoSessionKHR(handle, pCreateInfo, pAllocator, &h);
        return new VideoSessionKHR(h, this);
    }
    VkResult getVideoSessionMemoryRequirementsKHR(VkVideoSessionKHR videoSession, uint* pMemoryRequirementsCount, VkVideoSessionMemoryRequirementsKHR* pMemoryRequirements) {
        return vulkan.vkGetVideoSessionMemoryRequirementsKHR(handle, videoSession, pMemoryRequirementsCount, pMemoryRequirements);
    }
    VkResult bindVideoSessionMemoryKHR(VkVideoSessionKHR videoSession, uint bindSessionMemoryInfoCount, const(VkBindVideoSessionMemoryInfoKHR)* pBindSessionMemoryInfos) {
        return vulkan.vkBindVideoSessionMemoryKHR(handle, videoSession, bindSessionMemoryInfoCount, pBindSessionMemoryInfos);
    }
    VideoSessionParametersKHR createVideoSessionParametersKHR(const(VkVideoSessionParametersCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkVideoSessionParametersKHR h;
        vulkan.vkCreateVideoSessionParametersKHR(handle, pCreateInfo, pAllocator, &h);
        return new VideoSessionParametersKHR(h, this);
    }
    void getDeviceGroupPeerMemoryFeaturesKHR(uint heapIndex, uint localDeviceIndex, uint remoteDeviceIndex, VkPeerMemoryFeatureFlags* pPeerMemoryFeatures) {
        vulkan.vkGetDeviceGroupPeerMemoryFeaturesKHR(handle, heapIndex, localDeviceIndex, remoteDeviceIndex, pPeerMemoryFeatures);
    }
    VkResult getMemoryFdKHR(const(VkMemoryGetFdInfoKHR)* pGetFdInfo, int* pFd) {
        return vulkan.vkGetMemoryFdKHR(handle, pGetFdInfo, pFd);
    }
    VkResult getMemoryFdPropertiesKHR(VkExternalMemoryHandleTypeFlagBits handleType, int fd, VkMemoryFdPropertiesKHR* pMemoryFdProperties) {
        return vulkan.vkGetMemoryFdPropertiesKHR(handle, handleType, fd, pMemoryFdProperties);
    }
    VkResult importSemaphoreFdKHR(const(VkImportSemaphoreFdInfoKHR)* pImportSemaphoreFdInfo) {
        return vulkan.vkImportSemaphoreFdKHR(handle, pImportSemaphoreFdInfo);
    }
    VkResult getSemaphoreFdKHR(const(VkSemaphoreGetFdInfoKHR)* pGetFdInfo, int* pFd) {
        return vulkan.vkGetSemaphoreFdKHR(handle, pGetFdInfo, pFd);
    }
    DescriptorUpdateTemplate createDescriptorUpdateTemplateKHR(const(VkDescriptorUpdateTemplateCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDescriptorUpdateTemplate h;
        vulkan.vkCreateDescriptorUpdateTemplateKHR(handle, pCreateInfo, pAllocator, &h);
        return new DescriptorUpdateTemplate(h, this);
    }
    RenderPass createRenderPass2KHR(const(VkRenderPassCreateInfo2)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkRenderPassId h;
        vulkan.vkCreateRenderPass2KHR(handle, pCreateInfo, pAllocator, &h);
        return new RenderPass(h, this);
    }
    VkResult getSwapchainStatusKHR(VkSwapchainKHR swapchain) {
        return vulkan.vkGetSwapchainStatusKHR(handle, swapchain);
    }
    VkResult importFenceFdKHR(const(VkImportFenceFdInfoKHR)* pImportFenceFdInfo) {
        return vulkan.vkImportFenceFdKHR(handle, pImportFenceFdInfo);
    }
    VkResult getFenceFdKHR(const(VkFenceGetFdInfoKHR)* pGetFdInfo, int* pFd) {
        return vulkan.vkGetFenceFdKHR(handle, pGetFdInfo, pFd);
    }
    VkResult acquireProfilingLockKHR(const(VkAcquireProfilingLockInfoKHR)* pInfo) {
        return vulkan.vkAcquireProfilingLockKHR(handle, pInfo);
    }
    void releaseProfilingLockKHR() {
        vulkan.vkReleaseProfilingLockKHR(handle);
    }
    void getImageMemoryRequirements2KHR(const(VkImageMemoryRequirementsInfo2)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetImageMemoryRequirements2KHR(handle, pInfo, pMemoryRequirements);
    }
    void getBufferMemoryRequirements2KHR(const(VkBufferMemoryRequirementsInfo2)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetBufferMemoryRequirements2KHR(handle, pInfo, pMemoryRequirements);
    }
    void getImageSparseMemoryRequirements2KHR(const(VkImageSparseMemoryRequirementsInfo2)* pInfo, uint* pSparseMemoryRequirementCount, VkSparseImageMemoryRequirements2* pSparseMemoryRequirements) {
        vulkan.vkGetImageSparseMemoryRequirements2KHR(handle, pInfo, pSparseMemoryRequirementCount, pSparseMemoryRequirements);
    }
    SamplerYcbcrConversion createSamplerYcbcrConversionKHR(const(VkSamplerYcbcrConversionCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSamplerYcbcrConversion h;
        vulkan.vkCreateSamplerYcbcrConversionKHR(handle, pCreateInfo, pAllocator, &h);
        return new SamplerYcbcrConversion(h, this);
    }
    VkResult bindBufferMemory2KHR(uint bindInfoCount, const(VkBindBufferMemoryInfo)* pBindInfos) {
        return vulkan.vkBindBufferMemory2KHR(handle, bindInfoCount, pBindInfos);
    }
    VkResult bindImageMemory2KHR(uint bindInfoCount, const(VkBindImageMemoryInfo)* pBindInfos) {
        return vulkan.vkBindImageMemory2KHR(handle, bindInfoCount, pBindInfos);
    }
    void getDescriptorSetLayoutSupportKHR(const(VkDescriptorSetLayoutCreateInfo)* pCreateInfo, VkDescriptorSetLayoutSupport* pSupport) {
        vulkan.vkGetDescriptorSetLayoutSupportKHR(handle, pCreateInfo, pSupport);
    }
    VkResult waitSemaphoresKHR(const(VkSemaphoreWaitInfo)* pWaitInfo, ulong timeout) {
        return vulkan.vkWaitSemaphoresKHR(handle, pWaitInfo, timeout);
    }
    VkResult signalSemaphoreKHR(const(VkSemaphoreSignalInfo)* pSignalInfo) {
        return vulkan.vkSignalSemaphoreKHR(handle, pSignalInfo);
    }
    VkResult waitForPresentKHR(VkSwapchainKHR swapchain, ulong presentId, ulong timeout) {
        return vulkan.vkWaitForPresentKHR(handle, swapchain, presentId, timeout);
    }
    VkDeviceAddress getBufferDeviceAddressKHR(const(VkBufferDeviceAddressInfo)* pInfo) {
        return vulkan.vkGetBufferDeviceAddressKHR(handle, pInfo);
    }
    uint64_t getBufferOpaqueCaptureAddressKHR(const(VkBufferDeviceAddressInfo)* pInfo) {
        return vulkan.vkGetBufferOpaqueCaptureAddressKHR(handle, pInfo);
    }
    uint64_t getDeviceMemoryOpaqueCaptureAddressKHR(const(VkDeviceMemoryOpaqueCaptureAddressInfo)* pInfo) {
        return vulkan.vkGetDeviceMemoryOpaqueCaptureAddressKHR(handle, pInfo);
    }
    DeferredOperationKHR createDeferredOperationKHR(const(VkAllocationCallbacks)* pAllocator) {
        VkDeferredOperationKHR h;
        vulkan.vkCreateDeferredOperationKHR(handle, pAllocator, &h);
        return new DeferredOperationKHR(h, this);
    }
    uint32_t getDeferredOperationMaxConcurrencyKHR(VkDeferredOperationKHR operation) {
        return vulkan.vkGetDeferredOperationMaxConcurrencyKHR(handle, operation);
    }
    VkResult getDeferredOperationResultKHR(VkDeferredOperationKHR operation) {
        return vulkan.vkGetDeferredOperationResultKHR(handle, operation);
    }
    VkResult deferredOperationJoinKHR(VkDeferredOperationKHR operation) {
        return vulkan.vkDeferredOperationJoinKHR(handle, operation);
    }
    VkResult getPipelineExecutablePropertiesKHR(const(VkPipelineInfoKHR)* pPipelineInfo, uint* pExecutableCount, VkPipelineExecutablePropertiesKHR* pProperties) {
        return vulkan.vkGetPipelineExecutablePropertiesKHR(handle, pPipelineInfo, pExecutableCount, pProperties);
    }
    VkResult getPipelineExecutableStatisticsKHR(const(VkPipelineExecutableInfoKHR)* pExecutableInfo, uint* pStatisticCount, VkPipelineExecutableStatisticKHR* pStatistics) {
        return vulkan.vkGetPipelineExecutableStatisticsKHR(handle, pExecutableInfo, pStatisticCount, pStatistics);
    }
    VkResult getPipelineExecutableInternalRepresentationsKHR(const(VkPipelineExecutableInfoKHR)* pExecutableInfo, uint* pInternalRepresentationCount, VkPipelineExecutableInternalRepresentationKHR* pInternalRepresentations) {
        return vulkan.vkGetPipelineExecutableInternalRepresentationsKHR(handle, pExecutableInfo, pInternalRepresentationCount, pInternalRepresentations);
    }
    VkResult mapMemory2KHR(const(VkMemoryMapInfo)* pMemoryMapInfo, void** ppData) {
        return vulkan.vkMapMemory2KHR(handle, pMemoryMapInfo, ppData);
    }
    VkResult unmapMemory2KHR(const(VkMemoryUnmapInfo)* pMemoryUnmapInfo) {
        return vulkan.vkUnmapMemory2KHR(handle, pMemoryUnmapInfo);
    }
    VkResult getEncodedVideoSessionParametersKHR(const(VkVideoEncodeSessionParametersGetInfoKHR)* pVideoSessionParametersInfo, VkVideoEncodeSessionParametersFeedbackInfoKHR* pFeedbackInfo, size_t* pDataSize, void* pData) {
        return vulkan.vkGetEncodedVideoSessionParametersKHR(handle, pVideoSessionParametersInfo, pFeedbackInfo, pDataSize, pData);
    }
    void getDeviceImageSparseMemoryRequirementsKHR(const(VkDeviceImageMemoryRequirements)* pInfo, uint* pSparseMemoryRequirementCount, VkSparseImageMemoryRequirements2* pSparseMemoryRequirements) {
        vulkan.vkGetDeviceImageSparseMemoryRequirementsKHR(handle, pInfo, pSparseMemoryRequirementCount, pSparseMemoryRequirements);
    }
    void getRenderingAreaGranularityKHR(const(VkRenderingAreaInfo)* pRenderingAreaInfo, VkExtent2D* pGranularity) {
        vulkan.vkGetRenderingAreaGranularityKHR(handle, pRenderingAreaInfo, pGranularity);
    }
    void getDeviceImageSubresourceLayoutKHR(const(VkDeviceImageSubresourceInfo)* pInfo, VkSubresourceLayout2* pLayout) {
        vulkan.vkGetDeviceImageSubresourceLayoutKHR(handle, pInfo, pLayout);
    }
    VkResult waitForPresent2KHR(VkSwapchainKHR swapchain, const(VkPresentWait2InfoKHR)* pPresentWait2Info) {
        return vulkan.vkWaitForPresent2KHR(handle, swapchain, pPresentWait2Info);
    }
    PipelineBinaryHandlesInfoKHR createPipelineBinariesKHR(const(VkPipelineBinaryCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineBinaryHandlesInfoKHR h;
        vulkan.vkCreatePipelineBinariesKHR(handle, pCreateInfo, pAllocator, &h);
        return new PipelineBinaryHandlesInfoKHR(h, this);
    }
    VkResult getPipelineKeyKHR(const(VkPipelineCreateInfoKHR)* pPipelineCreateInfo, VkPipelineBinaryKeyKHR* pPipelineKey) {
        return vulkan.vkGetPipelineKeyKHR(handle, pPipelineCreateInfo, pPipelineKey);
    }
    VkResult getPipelineBinaryDataKHR(const(VkPipelineBinaryDataInfoKHR)* pInfo, VkPipelineBinaryKeyKHR* pPipelineBinaryKey, size_t* pPipelineBinaryDataSize, void* pPipelineBinaryData) {
        return vulkan.vkGetPipelineBinaryDataKHR(handle, pInfo, pPipelineBinaryKey, pPipelineBinaryDataSize, pPipelineBinaryData);
    }
    VkResult releaseCapturedPipelineDataKHR(const(VkReleaseCapturedPipelineDataInfoKHR)* pInfo, const(VkAllocationCallbacks)* pAllocator) {
        return vulkan.vkReleaseCapturedPipelineDataKHR(handle, pInfo, pAllocator);
    }
    VkResult releaseSwapchainImagesKHR(const(VkReleaseSwapchainImagesInfoKHR)* pReleaseInfo) {
        return vulkan.vkReleaseSwapchainImagesKHR(handle, pReleaseInfo);
    }
    VkResult getCalibratedTimestampsKHR(uint timestampCount, const(VkCalibratedTimestampInfoKHR)* pTimestampInfos, ulong* pTimestamps, ulong* pMaxDeviation) {
        return vulkan.vkGetCalibratedTimestampsKHR(handle, timestampCount, pTimestampInfos, pTimestamps, pMaxDeviation);
    }
    VkResult debugMarkerSetObjectTagEXT(const(VkDebugMarkerObjectTagInfoEXT)* pTagInfo) {
        return vulkan.vkDebugMarkerSetObjectTagEXT(handle, pTagInfo);
    }
    VkResult debugMarkerSetObjectNameEXT(const(VkDebugMarkerObjectNameInfoEXT)* pNameInfo) {
        return vulkan.vkDebugMarkerSetObjectNameEXT(handle, pNameInfo);
    }
    CuModuleNVX createCuModuleNVX(const(VkCuModuleCreateInfoNVX)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkCuModuleNVX h;
        vulkan.vkCreateCuModuleNVX(handle, pCreateInfo, pAllocator, &h);
        return new CuModuleNVX(h, this);
    }
    CuFunctionNVX createCuFunctionNVX(const(VkCuFunctionCreateInfoNVX)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkCuFunctionNVX h;
        vulkan.vkCreateCuFunctionNVX(handle, pCreateInfo, pAllocator, &h);
        return new CuFunctionNVX(h, this);
    }
    uint32_t getImageViewHandleNVX(const(VkImageViewHandleInfoNVX)* pInfo) {
        return vulkan.vkGetImageViewHandleNVX(handle, pInfo);
    }
    uint64_t getImageViewHandle64NVX(const(VkImageViewHandleInfoNVX)* pInfo) {
        return vulkan.vkGetImageViewHandle64NVX(handle, pInfo);
    }
    VkResult getShaderInfoAMD(VkPipeline pipeline, VkShaderStageFlagBits shaderStage, VkShaderInfoTypeAMD infoType, size_t* pInfoSize, void* pInfo) {
        return vulkan.vkGetShaderInfoAMD(handle, pipeline, shaderStage, infoType, pInfoSize, pInfo);
    }
    VkResult displayPowerControlEXT(VkDisplayKHR display, const(VkDisplayPowerInfoEXT)* pDisplayPowerInfo) {
        return vulkan.vkDisplayPowerControlEXT(handle, display, pDisplayPowerInfo);
    }
    VkResult registerDeviceEventEXT(const(VkDeviceEventInfoEXT)* pDeviceEventInfo, const(VkAllocationCallbacks)* pAllocator, VkFence* pFence) {
        return vulkan.vkRegisterDeviceEventEXT(handle, pDeviceEventInfo, pAllocator, pFence);
    }
    VkResult registerDisplayEventEXT(VkDisplayKHR display, const(VkDisplayEventInfoEXT)* pDisplayEventInfo, const(VkAllocationCallbacks)* pAllocator, VkFence* pFence) {
        return vulkan.vkRegisterDisplayEventEXT(handle, display, pDisplayEventInfo, pAllocator, pFence);
    }
    VkResult getSwapchainCounterEXT(VkSwapchainKHR swapchain, VkSurfaceCounterFlagBitsEXT counter, ulong* pCounterValue) {
        return vulkan.vkGetSwapchainCounterEXT(handle, swapchain, counter, pCounterValue);
    }
    VkResult getRefreshCycleDurationGOOGLE(VkSwapchainKHR swapchain, VkRefreshCycleDurationGOOGLE* pDisplayTimingProperties) {
        return vulkan.vkGetRefreshCycleDurationGOOGLE(handle, swapchain, pDisplayTimingProperties);
    }
    VkResult getPastPresentationTimingGOOGLE(VkSwapchainKHR swapchain, uint* pPresentationTimingCount, VkPastPresentationTimingGOOGLE* pPresentationTimings) {
        return vulkan.vkGetPastPresentationTimingGOOGLE(handle, swapchain, pPresentationTimingCount, pPresentationTimings);
    }
    void setHdrMetadataEXT(uint swapchainCount, const(VkSwapchainKHR)* pSwapchains, const(VkHdrMetadataEXT)* pMetadata) {
        vulkan.vkSetHdrMetadataEXT(handle, swapchainCount, pSwapchains, pMetadata);
    }
    VkResult setDebugUtilsObjectNameEXT(const(VkDebugUtilsObjectNameInfoEXT)* pNameInfo) {
        return vulkan.vkSetDebugUtilsObjectNameEXT(handle, pNameInfo);
    }
    VkResult setDebugUtilsObjectTagEXT(const(VkDebugUtilsObjectTagInfoEXT)* pTagInfo) {
        return vulkan.vkSetDebugUtilsObjectTagEXT(handle, pTagInfo);
    }
    ValidationCacheEXT createValidationCacheEXT(const(VkValidationCacheCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkValidationCacheEXT h;
        vulkan.vkCreateValidationCacheEXT(handle, pCreateInfo, pAllocator, &h);
        return new ValidationCacheEXT(h, this);
    }
    VkResult mergeValidationCachesEXT(VkValidationCacheEXT dstCache, uint srcCacheCount, const(VkValidationCacheEXT)* pSrcCaches) {
        return vulkan.vkMergeValidationCachesEXT(handle, dstCache, srcCacheCount, pSrcCaches);
    }
    VkResult getValidationCacheDataEXT(VkValidationCacheEXT validationCache, size_t* pDataSize, void* pData) {
        return vulkan.vkGetValidationCacheDataEXT(handle, validationCache, pDataSize, pData);
    }
    AccelerationStructureNV createAccelerationStructureNV(const(VkAccelerationStructureCreateInfoNV)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkAccelerationStructureNV h;
        vulkan.vkCreateAccelerationStructureNV(handle, pCreateInfo, pAllocator, &h);
        return new AccelerationStructureNV(h, this);
    }
    void getAccelerationStructureMemoryRequirementsNV(const(VkAccelerationStructureMemoryRequirementsInfoNV)* pInfo, VkMemoryRequirements2KHR* pMemoryRequirements) {
        vulkan.vkGetAccelerationStructureMemoryRequirementsNV(handle, pInfo, pMemoryRequirements);
    }
    VkResult bindAccelerationStructureMemoryNV(uint bindInfoCount, const(VkBindAccelerationStructureMemoryInfoNV)* pBindInfos) {
        return vulkan.vkBindAccelerationStructureMemoryNV(handle, bindInfoCount, pBindInfos);
    }
    Pipeline createRayTracingPipelinesNV(VkPipelineCache pipelineCache, uint createInfoCount, const(VkRayTracingPipelineCreateInfoNV)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineId h;
        vulkan.vkCreateRayTracingPipelinesNV(handle, pipelineCache, createInfoCount, pCreateInfos, pAllocator, &h);
        return new Pipeline(h, this);
    }
    VkResult getRayTracingShaderGroupHandlesKHR(VkPipeline pipeline, uint firstGroup, uint groupCount, size_t dataSize, void* pData) {
        return vulkan.vkGetRayTracingShaderGroupHandlesKHR(handle, pipeline, firstGroup, groupCount, dataSize, pData);
    }
    VkResult getRayTracingShaderGroupHandlesNV(VkPipeline pipeline, uint firstGroup, uint groupCount, size_t dataSize, void* pData) {
        return vulkan.vkGetRayTracingShaderGroupHandlesNV(handle, pipeline, firstGroup, groupCount, dataSize, pData);
    }
    VkResult getAccelerationStructureHandleNV(VkAccelerationStructureNV accelerationStructure, size_t dataSize, void* pData) {
        return vulkan.vkGetAccelerationStructureHandleNV(handle, accelerationStructure, dataSize, pData);
    }
    VkResult compileDeferredNV(VkPipeline pipeline, uint shader) {
        return vulkan.vkCompileDeferredNV(handle, pipeline, shader);
    }
    VkResult getMemoryHostPointerPropertiesEXT(VkExternalMemoryHandleTypeFlagBits handleType, const(void)* pHostPointer, VkMemoryHostPointerPropertiesEXT* pMemoryHostPointerProperties) {
        return vulkan.vkGetMemoryHostPointerPropertiesEXT(handle, handleType, pHostPointer, pMemoryHostPointerProperties);
    }
    VkResult getCalibratedTimestampsEXT(uint timestampCount, const(VkCalibratedTimestampInfoKHR)* pTimestampInfos, ulong* pTimestamps, ulong* pMaxDeviation) {
        return vulkan.vkGetCalibratedTimestampsEXT(handle, timestampCount, pTimestampInfos, pTimestamps, pMaxDeviation);
    }
    VkResult setSwapchainPresentTimingQueueSizeEXT(VkSwapchainKHR swapchain, uint size) {
        return vulkan.vkSetSwapchainPresentTimingQueueSizeEXT(handle, swapchain, size);
    }
    VkResult getSwapchainTimingPropertiesEXT(VkSwapchainKHR swapchain, VkSwapchainTimingPropertiesEXT* pSwapchainTimingProperties, ulong* pSwapchainTimingPropertiesCounter) {
        return vulkan.vkGetSwapchainTimingPropertiesEXT(handle, swapchain, pSwapchainTimingProperties, pSwapchainTimingPropertiesCounter);
    }
    VkResult getSwapchainTimeDomainPropertiesEXT(VkSwapchainKHR swapchain, VkSwapchainTimeDomainPropertiesEXT* pSwapchainTimeDomainProperties, ulong* pTimeDomainsCounter) {
        return vulkan.vkGetSwapchainTimeDomainPropertiesEXT(handle, swapchain, pSwapchainTimeDomainProperties, pTimeDomainsCounter);
    }
    VkResult getPastPresentationTimingEXT(const(VkPastPresentationTimingInfoEXT)* pPastPresentationTimingInfo, VkPastPresentationTimingPropertiesEXT* pPastPresentationTimingProperties) {
        return vulkan.vkGetPastPresentationTimingEXT(handle, pPastPresentationTimingInfo, pPastPresentationTimingProperties);
    }
    VkResult initializePerformanceApiINTEL(const(VkInitializePerformanceApiInfoINTEL)* pInitializeInfo) {
        return vulkan.vkInitializePerformanceApiINTEL(handle, pInitializeInfo);
    }
    void uninitializePerformanceApiINTEL() {
        vulkan.vkUninitializePerformanceApiINTEL(handle);
    }
    VkResult acquirePerformanceConfigurationINTEL(const(VkPerformanceConfigurationAcquireInfoINTEL)* pAcquireInfo, VkPerformanceConfigurationINTEL* pConfiguration) {
        return vulkan.vkAcquirePerformanceConfigurationINTEL(handle, pAcquireInfo, pConfiguration);
    }
    VkResult getPerformanceParameterINTEL(VkPerformanceParameterTypeINTEL parameter, VkPerformanceValueINTEL* pValue) {
        return vulkan.vkGetPerformanceParameterINTEL(handle, parameter, pValue);
    }
    void setLocalDimmingAMD(VkSwapchainKHR swapChain, VkBool32 localDimmingEnable) {
        vulkan.vkSetLocalDimmingAMD(handle, swapChain, localDimmingEnable);
    }
    VkDeviceAddress getBufferDeviceAddressEXT(const(VkBufferDeviceAddressInfo)* pInfo) {
        return vulkan.vkGetBufferDeviceAddressEXT(handle, pInfo);
    }
    VkResult copyMemoryToImageEXT(const(VkCopyMemoryToImageInfo)* pCopyMemoryToImageInfo) {
        return vulkan.vkCopyMemoryToImageEXT(handle, pCopyMemoryToImageInfo);
    }
    VkResult copyImageToMemoryEXT(const(VkCopyImageToMemoryInfo)* pCopyImageToMemoryInfo) {
        return vulkan.vkCopyImageToMemoryEXT(handle, pCopyImageToMemoryInfo);
    }
    VkResult copyImageToImageEXT(const(VkCopyImageToImageInfo)* pCopyImageToImageInfo) {
        return vulkan.vkCopyImageToImageEXT(handle, pCopyImageToImageInfo);
    }
    VkResult transitionImageLayoutEXT(uint transitionCount, const(VkHostImageLayoutTransitionInfo)* pTransitions) {
        return vulkan.vkTransitionImageLayoutEXT(handle, transitionCount, pTransitions);
    }
    VkResult releaseSwapchainImagesEXT(const(VkReleaseSwapchainImagesInfoKHR)* pReleaseInfo) {
        return vulkan.vkReleaseSwapchainImagesEXT(handle, pReleaseInfo);
    }
    void getGeneratedCommandsMemoryRequirementsNV(const(VkGeneratedCommandsMemoryRequirementsInfoNV)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetGeneratedCommandsMemoryRequirementsNV(handle, pInfo, pMemoryRequirements);
    }
    IndirectCommandsLayoutNV createIndirectCommandsLayoutNV(const(VkIndirectCommandsLayoutCreateInfoNV)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkIndirectCommandsLayoutNV h;
        vulkan.vkCreateIndirectCommandsLayoutNV(handle, pCreateInfo, pAllocator, &h);
        return new IndirectCommandsLayoutNV(h, this);
    }
    PrivateDataSlot createPrivateDataSlotEXT(const(VkPrivateDataSlotCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkPrivateDataSlot h;
        vulkan.vkCreatePrivateDataSlotEXT(handle, pCreateInfo, pAllocator, &h);
        return new PrivateDataSlot(h, this);
    }
    VkResult setPrivateDataEXT(VkObjectType objectType, ulong objectHandle, VkPrivateDataSlot privateDataSlot, ulong data) {
        return vulkan.vkSetPrivateDataEXT(handle, objectType, objectHandle, privateDataSlot, data);
    }
    void getPrivateDataEXT(VkObjectType objectType, ulong objectHandle, VkPrivateDataSlot privateDataSlot, ulong* pData) {
        vulkan.vkGetPrivateDataEXT(handle, objectType, objectHandle, privateDataSlot, pData);
    }
    void getDescriptorEXT(const(VkDescriptorGetInfoEXT)* pDescriptorInfo, size_t dataSize, void* pDescriptor) {
        vulkan.vkGetDescriptorEXT(handle, pDescriptorInfo, dataSize, pDescriptor);
    }
    VkResult getBufferOpaqueCaptureDescriptorDataEXT(const(VkBufferCaptureDescriptorDataInfoEXT)* pInfo, void* pData) {
        return vulkan.vkGetBufferOpaqueCaptureDescriptorDataEXT(handle, pInfo, pData);
    }
    VkResult getImageOpaqueCaptureDescriptorDataEXT(const(VkImageCaptureDescriptorDataInfoEXT)* pInfo, void* pData) {
        return vulkan.vkGetImageOpaqueCaptureDescriptorDataEXT(handle, pInfo, pData);
    }
    VkResult getImageViewOpaqueCaptureDescriptorDataEXT(const(VkImageViewCaptureDescriptorDataInfoEXT)* pInfo, void* pData) {
        return vulkan.vkGetImageViewOpaqueCaptureDescriptorDataEXT(handle, pInfo, pData);
    }
    VkResult getSamplerOpaqueCaptureDescriptorDataEXT(const(VkSamplerCaptureDescriptorDataInfoEXT)* pInfo, void* pData) {
        return vulkan.vkGetSamplerOpaqueCaptureDescriptorDataEXT(handle, pInfo, pData);
    }
    VkResult getAccelerationStructureOpaqueCaptureDescriptorDataEXT(const(VkAccelerationStructureCaptureDescriptorDataInfoEXT)* pInfo, void* pData) {
        return vulkan.vkGetAccelerationStructureOpaqueCaptureDescriptorDataEXT(handle, pInfo, pData);
    }
    VkResult getDeviceFaultInfoEXT(VkDeviceFaultCountsEXT* pFaultCounts, VkDeviceFaultInfoEXT* pFaultInfo) {
        return vulkan.vkGetDeviceFaultInfoEXT(handle, pFaultCounts, pFaultInfo);
    }
    VkResult getDeviceSubpassShadingMaxWorkgroupSizeHUAWEI(VkRenderPass renderpass, VkExtent2D* pMaxWorkgroupSize) {
        return vulkan.vkGetDeviceSubpassShadingMaxWorkgroupSizeHUAWEI(handle, renderpass, pMaxWorkgroupSize);
    }
    VkResult getMemoryRemoteAddressNV(const(VkMemoryGetRemoteAddressInfoNV)* pMemoryGetRemoteAddressInfo, VkRemoteAddressNV* pAddress) {
        return vulkan.vkGetMemoryRemoteAddressNV(handle, pMemoryGetRemoteAddressInfo, pAddress);
    }
    VkResult getPipelinePropertiesEXT(const(VkPipelineInfoEXT)* pPipelineInfo, VkBaseOutStructure* pPipelineProperties) {
        return vulkan.vkGetPipelinePropertiesEXT(handle, pPipelineInfo, pPipelineProperties);
    }
    MicromapEXT createMicromapEXT(const(VkMicromapCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkMicromapEXT h;
        vulkan.vkCreateMicromapEXT(handle, pCreateInfo, pAllocator, &h);
        return new MicromapEXT(h, this);
    }
    VkResult buildMicromapsEXT(VkDeferredOperationKHR deferredOperation, uint infoCount, const(VkMicromapBuildInfoEXT)* pInfos) {
        return vulkan.vkBuildMicromapsEXT(handle, deferredOperation, infoCount, pInfos);
    }
    VkResult copyMicromapEXT(VkDeferredOperationKHR deferredOperation, const(VkCopyMicromapInfoEXT)* pInfo) {
        return vulkan.vkCopyMicromapEXT(handle, deferredOperation, pInfo);
    }
    VkResult copyMicromapToMemoryEXT(VkDeferredOperationKHR deferredOperation, const(VkCopyMicromapToMemoryInfoEXT)* pInfo) {
        return vulkan.vkCopyMicromapToMemoryEXT(handle, deferredOperation, pInfo);
    }
    VkResult copyMemoryToMicromapEXT(VkDeferredOperationKHR deferredOperation, const(VkCopyMemoryToMicromapInfoEXT)* pInfo) {
        return vulkan.vkCopyMemoryToMicromapEXT(handle, deferredOperation, pInfo);
    }
    VkResult writeMicromapsPropertiesEXT(uint micromapCount, const(VkMicromapEXT)* pMicromaps, VkQueryType queryType, size_t dataSize, void* pData, size_t stride) {
        return vulkan.vkWriteMicromapsPropertiesEXT(handle, micromapCount, pMicromaps, queryType, dataSize, pData, stride);
    }
    void getDeviceMicromapCompatibilityEXT(const(VkMicromapVersionInfoEXT)* pVersionInfo, VkAccelerationStructureCompatibilityKHR* pCompatibility) {
        vulkan.vkGetDeviceMicromapCompatibilityEXT(handle, pVersionInfo, pCompatibility);
    }
    void getMicromapBuildSizesEXT(VkAccelerationStructureBuildTypeKHR buildType, const(VkMicromapBuildInfoEXT)* pBuildInfo, VkMicromapBuildSizesInfoEXT* pSizeInfo) {
        vulkan.vkGetMicromapBuildSizesEXT(handle, buildType, pBuildInfo, pSizeInfo);
    }
    void getDescriptorSetLayoutHostMappingInfoVALVE(const(VkDescriptorSetBindingReferenceVALVE)* pBindingReference, VkDescriptorSetLayoutHostMappingInfoVALVE* pHostMapping) {
        vulkan.vkGetDescriptorSetLayoutHostMappingInfoVALVE(handle, pBindingReference, pHostMapping);
    }
    void getPipelineIndirectMemoryRequirementsNV(const(VkComputePipelineCreateInfo)* pCreateInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetPipelineIndirectMemoryRequirementsNV(handle, pCreateInfo, pMemoryRequirements);
    }
    VkDeviceAddress getPipelineIndirectDeviceAddressNV(const(VkPipelineIndirectDeviceAddressInfoNV)* pInfo) {
        return vulkan.vkGetPipelineIndirectDeviceAddressNV(handle, pInfo);
    }
    TensorARM createTensorARM(const(VkTensorCreateInfoARM)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkTensorARM h;
        vulkan.vkCreateTensorARM(handle, pCreateInfo, pAllocator, &h);
        return new TensorARM(h, this);
    }
    TensorViewARM createTensorViewARM(const(VkTensorViewCreateInfoARM)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkTensorViewARM h;
        vulkan.vkCreateTensorViewARM(handle, pCreateInfo, pAllocator, &h);
        return new TensorViewARM(h, this);
    }
    void getTensorMemoryRequirementsARM(const(VkTensorMemoryRequirementsInfoARM)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetTensorMemoryRequirementsARM(handle, pInfo, pMemoryRequirements);
    }
    VkResult bindTensorMemoryARM(uint bindInfoCount, const(VkBindTensorMemoryInfoARM)* pBindInfos) {
        return vulkan.vkBindTensorMemoryARM(handle, bindInfoCount, pBindInfos);
    }
    VkResult getTensorOpaqueCaptureDescriptorDataARM(const(VkTensorCaptureDescriptorDataInfoARM)* pInfo, void* pData) {
        return vulkan.vkGetTensorOpaqueCaptureDescriptorDataARM(handle, pInfo, pData);
    }
    VkResult getTensorViewOpaqueCaptureDescriptorDataARM(const(VkTensorViewCaptureDescriptorDataInfoARM)* pInfo, void* pData) {
        return vulkan.vkGetTensorViewOpaqueCaptureDescriptorDataARM(handle, pInfo, pData);
    }
    OpticalFlowSessionNV createOpticalFlowSessionNV(const(VkOpticalFlowSessionCreateInfoNV)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkOpticalFlowSessionNV h;
        vulkan.vkCreateOpticalFlowSessionNV(handle, pCreateInfo, pAllocator, &h);
        return new OpticalFlowSessionNV(h, this);
    }
    VkResult bindOpticalFlowSessionImageNV(VkOpticalFlowSessionNV session, VkOpticalFlowSessionBindingPointNV bindingPoint, VkImageView view, VkImageLayout layout) {
        return vulkan.vkBindOpticalFlowSessionImageNV(handle, session, bindingPoint, view, layout);
    }
    void antiLagUpdateAMD(const(VkAntiLagDataAMD)* pData) {
        vulkan.vkAntiLagUpdateAMD(handle, pData);
    }
    ShaderEXT createShadersEXT(uint createInfoCount, const(VkShaderCreateInfoEXT)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkShaderEXT h;
        vulkan.vkCreateShadersEXT(handle, createInfoCount, pCreateInfos, pAllocator, &h);
        return new ShaderEXT(h, this);
    }
    VkResult getShaderBinaryDataEXT(VkShaderEXT shader, size_t* pDataSize, void* pData) {
        return vulkan.vkGetShaderBinaryDataEXT(handle, shader, pDataSize, pData);
    }
    VkResult getDynamicRenderingTilePropertiesQCOM(const(VkRenderingInfo)* pRenderingInfo, VkTilePropertiesQCOM* pProperties) {
        return vulkan.vkGetDynamicRenderingTilePropertiesQCOM(handle, pRenderingInfo, pProperties);
    }
    VkResult convertCooperativeVectorMatrixNV(const(VkConvertCooperativeVectorMatrixInfoNV)* pInfo) {
        return vulkan.vkConvertCooperativeVectorMatrixNV(handle, pInfo);
    }
    VkResult setLatencySleepModeNV(VkSwapchainKHR swapchain, const(VkLatencySleepModeInfoNV)* pSleepModeInfo) {
        return vulkan.vkSetLatencySleepModeNV(handle, swapchain, pSleepModeInfo);
    }
    VkResult latencySleepNV(VkSwapchainKHR swapchain, const(VkLatencySleepInfoNV)* pSleepInfo) {
        return vulkan.vkLatencySleepNV(handle, swapchain, pSleepInfo);
    }
    void setLatencyMarkerNV(VkSwapchainKHR swapchain, const(VkSetLatencyMarkerInfoNV)* pLatencyMarkerInfo) {
        vulkan.vkSetLatencyMarkerNV(handle, swapchain, pLatencyMarkerInfo);
    }
    void getLatencyTimingsNV(VkSwapchainKHR swapchain, VkGetLatencyMarkerInfoNV* pLatencyMarkerInfo) {
        vulkan.vkGetLatencyTimingsNV(handle, swapchain, pLatencyMarkerInfo);
    }
    Pipeline createDataGraphPipelinesARM(VkDeferredOperationKHR deferredOperation, VkPipelineCache pipelineCache, uint createInfoCount, const(VkDataGraphPipelineCreateInfoARM)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineId h;
        vulkan.vkCreateDataGraphPipelinesARM(handle, deferredOperation, pipelineCache, createInfoCount, pCreateInfos, pAllocator, &h);
        return new Pipeline(h, this);
    }
    DataGraphPipelineSessionARM createDataGraphPipelineSessionARM(const(VkDataGraphPipelineSessionCreateInfoARM)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDataGraphPipelineSessionARM h;
        vulkan.vkCreateDataGraphPipelineSessionARM(handle, pCreateInfo, pAllocator, &h);
        return new DataGraphPipelineSessionARM(h, this);
    }
    VkResult getDataGraphPipelineSessionBindPointRequirementsARM(const(VkDataGraphPipelineSessionBindPointRequirementsInfoARM)* pInfo, uint* pBindPointRequirementCount, VkDataGraphPipelineSessionBindPointRequirementARM* pBindPointRequirements) {
        return vulkan.vkGetDataGraphPipelineSessionBindPointRequirementsARM(handle, pInfo, pBindPointRequirementCount, pBindPointRequirements);
    }
    void getDataGraphPipelineSessionMemoryRequirementsARM(const(VkDataGraphPipelineSessionMemoryRequirementsInfoARM)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetDataGraphPipelineSessionMemoryRequirementsARM(handle, pInfo, pMemoryRequirements);
    }
    VkResult bindDataGraphPipelineSessionMemoryARM(uint bindInfoCount, const(VkBindDataGraphPipelineSessionMemoryInfoARM)* pBindInfos) {
        return vulkan.vkBindDataGraphPipelineSessionMemoryARM(handle, bindInfoCount, pBindInfos);
    }
    VkResult getDataGraphPipelineAvailablePropertiesARM(const(VkDataGraphPipelineInfoARM)* pPipelineInfo, uint* pPropertiesCount, VkDataGraphPipelinePropertyARM* pProperties) {
        return vulkan.vkGetDataGraphPipelineAvailablePropertiesARM(handle, pPipelineInfo, pPropertiesCount, pProperties);
    }
    VkResult getDataGraphPipelinePropertiesARM(const(VkDataGraphPipelineInfoARM)* pPipelineInfo, uint propertiesCount, VkDataGraphPipelinePropertyQueryResultARM* pProperties) {
        return vulkan.vkGetDataGraphPipelinePropertiesARM(handle, pPipelineInfo, propertiesCount, pProperties);
    }
    ExternalComputeQueueNV createExternalComputeQueueNV(const(VkExternalComputeQueueCreateInfoNV)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkExternalComputeQueueNV h;
        vulkan.vkCreateExternalComputeQueueNV(handle, pCreateInfo, pAllocator, &h);
        return new ExternalComputeQueueNV(h, this);
    }
    void getClusterAccelerationStructureBuildSizesNV(const(VkClusterAccelerationStructureInputInfoNV)* pInfo, VkAccelerationStructureBuildSizesInfoKHR* pSizeInfo) {
        vulkan.vkGetClusterAccelerationStructureBuildSizesNV(handle, pInfo, pSizeInfo);
    }
    void getPartitionedAccelerationStructuresBuildSizesNV(const(VkPartitionedAccelerationStructureInstancesInputNV)* pInfo, VkAccelerationStructureBuildSizesInfoKHR* pSizeInfo) {
        vulkan.vkGetPartitionedAccelerationStructuresBuildSizesNV(handle, pInfo, pSizeInfo);
    }
    void getGeneratedCommandsMemoryRequirementsEXT(const(VkGeneratedCommandsMemoryRequirementsInfoEXT)* pInfo, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetGeneratedCommandsMemoryRequirementsEXT(handle, pInfo, pMemoryRequirements);
    }
    IndirectCommandsLayoutEXT createIndirectCommandsLayoutEXT(const(VkIndirectCommandsLayoutCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkIndirectCommandsLayoutEXT h;
        vulkan.vkCreateIndirectCommandsLayoutEXT(handle, pCreateInfo, pAllocator, &h);
        return new IndirectCommandsLayoutEXT(h, this);
    }
    IndirectExecutionSetEXT createIndirectExecutionSetEXT(const(VkIndirectExecutionSetCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkIndirectExecutionSetEXT h;
        vulkan.vkCreateIndirectExecutionSetEXT(handle, pCreateInfo, pAllocator, &h);
        return new IndirectExecutionSetEXT(h, this);
    }
    void updateIndirectExecutionSetPipelineEXT(VkIndirectExecutionSetEXT indirectExecutionSet, uint executionSetWriteCount, const(VkWriteIndirectExecutionSetPipelineEXT)* pExecutionSetWrites) {
        vulkan.vkUpdateIndirectExecutionSetPipelineEXT(handle, indirectExecutionSet, executionSetWriteCount, pExecutionSetWrites);
    }
    void updateIndirectExecutionSetShaderEXT(VkIndirectExecutionSetEXT indirectExecutionSet, uint executionSetWriteCount, const(VkWriteIndirectExecutionSetShaderEXT)* pExecutionSetWrites) {
        vulkan.vkUpdateIndirectExecutionSetShaderEXT(handle, indirectExecutionSet, executionSetWriteCount, pExecutionSetWrites);
    }
    AccelerationStructureKHR createAccelerationStructureKHR(const(VkAccelerationStructureCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkAccelerationStructureKHR h;
        vulkan.vkCreateAccelerationStructureKHR(handle, pCreateInfo, pAllocator, &h);
        return new AccelerationStructureKHR(h, this);
    }
    VkResult buildAccelerationStructuresKHR(VkDeferredOperationKHR deferredOperation, uint infoCount, const(VkAccelerationStructureBuildGeometryInfoKHR)* pInfos, const(VkAccelerationStructureBuildRangeInfoKHR*)* ppBuildRangeInfos) {
        return vulkan.vkBuildAccelerationStructuresKHR(handle, deferredOperation, infoCount, pInfos, ppBuildRangeInfos);
    }
    VkResult copyAccelerationStructureKHR(VkDeferredOperationKHR deferredOperation, const(VkCopyAccelerationStructureInfoKHR)* pInfo) {
        return vulkan.vkCopyAccelerationStructureKHR(handle, deferredOperation, pInfo);
    }
    VkResult copyAccelerationStructureToMemoryKHR(VkDeferredOperationKHR deferredOperation, const(VkCopyAccelerationStructureToMemoryInfoKHR)* pInfo) {
        return vulkan.vkCopyAccelerationStructureToMemoryKHR(handle, deferredOperation, pInfo);
    }
    VkResult copyMemoryToAccelerationStructureKHR(VkDeferredOperationKHR deferredOperation, const(VkCopyMemoryToAccelerationStructureInfoKHR)* pInfo) {
        return vulkan.vkCopyMemoryToAccelerationStructureKHR(handle, deferredOperation, pInfo);
    }
    VkResult writeAccelerationStructuresPropertiesKHR(uint accelerationStructureCount, const(VkAccelerationStructureKHR)* pAccelerationStructures, VkQueryType queryType, size_t dataSize, void* pData, size_t stride) {
        return vulkan.vkWriteAccelerationStructuresPropertiesKHR(handle, accelerationStructureCount, pAccelerationStructures, queryType, dataSize, pData, stride);
    }
    VkDeviceAddress getAccelerationStructureDeviceAddressKHR(const(VkAccelerationStructureDeviceAddressInfoKHR)* pInfo) {
        return vulkan.vkGetAccelerationStructureDeviceAddressKHR(handle, pInfo);
    }
    void getDeviceAccelerationStructureCompatibilityKHR(const(VkAccelerationStructureVersionInfoKHR)* pVersionInfo, VkAccelerationStructureCompatibilityKHR* pCompatibility) {
        vulkan.vkGetDeviceAccelerationStructureCompatibilityKHR(handle, pVersionInfo, pCompatibility);
    }
    void getAccelerationStructureBuildSizesKHR(VkAccelerationStructureBuildTypeKHR buildType, const(VkAccelerationStructureBuildGeometryInfoKHR)* pBuildInfo, const(uint)* pMaxPrimitiveCounts, VkAccelerationStructureBuildSizesInfoKHR* pSizeInfo) {
        vulkan.vkGetAccelerationStructureBuildSizesKHR(handle, buildType, pBuildInfo, pMaxPrimitiveCounts, pSizeInfo);
    }
    Pipeline createRayTracingPipelinesKHR(VkDeferredOperationKHR deferredOperation, VkPipelineCache pipelineCache, uint createInfoCount, const(VkRayTracingPipelineCreateInfoKHR)* pCreateInfos, const(VkAllocationCallbacks)* pAllocator) {
        VkPipelineId h;
        vulkan.vkCreateRayTracingPipelinesKHR(handle, deferredOperation, pipelineCache, createInfoCount, pCreateInfos, pAllocator, &h);
        return new Pipeline(h, this);
    }
    VkResult getRayTracingCaptureReplayShaderGroupHandlesKHR(VkPipeline pipeline, uint firstGroup, uint groupCount, size_t dataSize, void* pData) {
        return vulkan.vkGetRayTracingCaptureReplayShaderGroupHandlesKHR(handle, pipeline, firstGroup, groupCount, dataSize, pData);
    }
    VkDeviceSize getRayTracingShaderGroupStackSizeKHR(VkPipeline pipeline, uint group, VkShaderGroupShaderKHR groupShader) {
        return vulkan.vkGetRayTracingShaderGroupStackSizeKHR(handle, pipeline, group, groupShader);
    }
}

class DeviceBufferMemoryRequirements {
    VkDeviceBufferMemoryRequirements handle;
    this(VkDeviceBufferMemoryRequirements handle) {
        this.handle = handle;
    }
    void getDeviceBufferMemoryRequirements(VkDevice device, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetDeviceBufferMemoryRequirements(device, handle, pMemoryRequirements);
    }
    void getDeviceBufferMemoryRequirementsKHR(VkDevice device, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetDeviceBufferMemoryRequirementsKHR(device, handle, pMemoryRequirements);
    }
}

class DeviceGroupPresentCapabilitiesKHR {
    VkDeviceGroupPresentCapabilitiesKHR handle;
    this(VkDeviceGroupPresentCapabilitiesKHR handle) {
        this.handle = handle;
    }
    VkResult getDeviceGroupPresentCapabilitiesKHR(VkDevice device) {
        return vulkan.vkGetDeviceGroupPresentCapabilitiesKHR(device, handle);
    }
}

class DeviceImageMemoryRequirements {
    VkDeviceImageMemoryRequirements handle;
    this(VkDeviceImageMemoryRequirements handle) {
        this.handle = handle;
    }
    void getDeviceImageMemoryRequirements(VkDevice device, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetDeviceImageMemoryRequirements(device, handle, pMemoryRequirements);
    }
    void getDeviceImageMemoryRequirementsKHR(VkDevice device, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetDeviceImageMemoryRequirementsKHR(device, handle, pMemoryRequirements);
    }
}

class DeviceMemory {
    VkDeviceMemoryId handle;
    Device parentRef;
    this(VkDeviceMemoryId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void getDeviceMemoryCommitment(VkDeviceSize* pCommittedMemoryInBytes) {
        vulkan.vkGetDeviceMemoryCommitment(parentRef.handle, handle, pCommittedMemoryInBytes);
    }
    void setDeviceMemoryPriorityEXT(float priority) {
        vulkan.vkSetDeviceMemoryPriorityEXT(parentRef.handle, handle, priority);
    }
}

class DeviceTensorMemoryRequirementsARM {
    VkDeviceTensorMemoryRequirementsARM handle;
    this(VkDeviceTensorMemoryRequirementsARM handle) {
        this.handle = handle;
    }
    void getDeviceTensorMemoryRequirementsARM(VkDevice device, VkMemoryRequirements2* pMemoryRequirements) {
        vulkan.vkGetDeviceTensorMemoryRequirementsARM(device, handle, pMemoryRequirements);
    }
}

class Event {
    VkEventId handle;
    Device parentRef;
    this(VkEventId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyEvent(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyEvent(parentRef.handle, handle, pAllocator);
    }
    VkResult getEventStatus() {
        return vulkan.vkGetEventStatus(parentRef.handle, handle);
    }
    VkResult setEvent() {
        return vulkan.vkSetEvent(parentRef.handle, handle);
    }
    VkResult resetEvent() {
        return vulkan.vkResetEvent(parentRef.handle, handle);
    }
}

class ExternalComputeQueueNV {
    VkExternalComputeQueueNV handle;
    this(VkExternalComputeQueueNV handle) {
        this.handle = handle;
    }
    void destroyExternalComputeQueueNV(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyExternalComputeQueueNV(device, handle, pAllocator);
    }
    void getExternalComputeQueueDataNV(VkExternalComputeQueueDataParamsNV* params, void* pData) {
        vulkan.vkGetExternalComputeQueueDataNV(handle, params, pData);
    }
}

class Fence {
    VkFenceId handle;
    Device parentRef;
    this(VkFenceId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyFence(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyFence(parentRef.handle, handle, pAllocator);
    }
    VkResult getFenceStatus() {
        return vulkan.vkGetFenceStatus(parentRef.handle, handle);
    }
}

class Format {
    VkFormat handle;
    this(VkFormat handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceFormatProperties(VkPhysicalDevice physicalDevice, VkFormatProperties* pFormatProperties) {
        vulkan.vkGetPhysicalDeviceFormatProperties(physicalDevice, handle, pFormatProperties);
    }
    VkResult getPhysicalDeviceImageFormatProperties(VkPhysicalDevice physicalDevice, VkImageType type, VkImageTiling tiling, VkImageUsageFlags usage, VkImageCreateFlags flags, VkImageFormatProperties* pImageFormatProperties) {
        return vulkan.vkGetPhysicalDeviceImageFormatProperties(physicalDevice, handle, type, tiling, usage, flags, pImageFormatProperties);
    }
    void getPhysicalDeviceSparseImageFormatProperties(VkPhysicalDevice physicalDevice, VkImageType type, VkSampleCountFlagBits samples, VkImageUsageFlags usage, VkImageTiling tiling, uint* pPropertyCount, VkSparseImageFormatProperties* pProperties) {
        vulkan.vkGetPhysicalDeviceSparseImageFormatProperties(physicalDevice, handle, type, samples, usage, tiling, pPropertyCount, pProperties);
    }
    void getPhysicalDeviceFormatProperties2(VkPhysicalDevice physicalDevice, VkFormatProperties2* pFormatProperties) {
        vulkan.vkGetPhysicalDeviceFormatProperties2(physicalDevice, handle, pFormatProperties);
    }
    void getPhysicalDeviceFormatProperties2KHR(VkPhysicalDevice physicalDevice, VkFormatProperties2* pFormatProperties) {
        vulkan.vkGetPhysicalDeviceFormatProperties2KHR(physicalDevice, handle, pFormatProperties);
    }
    VkResult getPhysicalDeviceExternalImageFormatPropertiesNV(VkPhysicalDevice physicalDevice, VkImageType type, VkImageTiling tiling, VkImageUsageFlags usage, VkImageCreateFlags flags, VkExternalMemoryHandleTypeFlagsNV externalHandleType, VkExternalImageFormatPropertiesNV* pExternalImageFormatProperties) {
        return vulkan.vkGetPhysicalDeviceExternalImageFormatPropertiesNV(physicalDevice, handle, type, tiling, usage, flags, externalHandleType, pExternalImageFormatProperties);
    }
}

class Framebuffer {
    VkFramebufferId handle;
    Device parentRef;
    this(VkFramebufferId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyFramebuffer(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyFramebuffer(parentRef.handle, handle, pAllocator);
    }
    VkResult getFramebufferTilePropertiesQCOM(uint* pPropertiesCount, VkTilePropertiesQCOM* pProperties) {
        return vulkan.vkGetFramebufferTilePropertiesQCOM(parentRef.handle, handle, pPropertiesCount, pProperties);
    }
}

class Image {
    VkImageId handle;
    Device parentRef;
    this(VkImageId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    VkResult bindImageMemory(VkDeviceMemory memory, VkDeviceSize memoryOffset) {
        return vulkan.vkBindImageMemory(parentRef.handle, handle, memory, memoryOffset);
    }
    void getImageMemoryRequirements(VkMemoryRequirements* pMemoryRequirements) {
        vulkan.vkGetImageMemoryRequirements(parentRef.handle, handle, pMemoryRequirements);
    }
    void getImageSparseMemoryRequirements(uint* pSparseMemoryRequirementCount, VkSparseImageMemoryRequirements* pSparseMemoryRequirements) {
        vulkan.vkGetImageSparseMemoryRequirements(parentRef.handle, handle, pSparseMemoryRequirementCount, pSparseMemoryRequirements);
    }
    void destroyImage(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyImage(parentRef.handle, handle, pAllocator);
    }
    void getImageSubresourceLayout(const(VkImageSubresource)* pSubresource, VkSubresourceLayout* pLayout) {
        vulkan.vkGetImageSubresourceLayout(parentRef.handle, handle, pSubresource, pLayout);
    }
    void getImageSubresourceLayout2(const(VkImageSubresource2)* pSubresource, VkSubresourceLayout2* pLayout) {
        vulkan.vkGetImageSubresourceLayout2(parentRef.handle, handle, pSubresource, pLayout);
    }
    void getImageSubresourceLayout2KHR(const(VkImageSubresource2)* pSubresource, VkSubresourceLayout2* pLayout) {
        vulkan.vkGetImageSubresourceLayout2KHR(parentRef.handle, handle, pSubresource, pLayout);
    }
    VkResult getImageDrmFormatModifierPropertiesEXT(VkImageDrmFormatModifierPropertiesEXT* pProperties) {
        return vulkan.vkGetImageDrmFormatModifierPropertiesEXT(parentRef.handle, handle, pProperties);
    }
    void getImageSubresourceLayout2EXT(const(VkImageSubresource2)* pSubresource, VkSubresourceLayout2* pLayout) {
        vulkan.vkGetImageSubresourceLayout2EXT(parentRef.handle, handle, pSubresource, pLayout);
    }
}

class ImageView {
    VkImageViewId handle;
    Device parentRef;
    this(VkImageViewId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyImageView(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyImageView(parentRef.handle, handle, pAllocator);
    }
    VkResult getImageViewAddressNVX(VkImageViewAddressPropertiesNVX* pProperties) {
        return vulkan.vkGetImageViewAddressNVX(parentRef.handle, handle, pProperties);
    }
}

class IndirectCommandsLayoutEXT {
    VkIndirectCommandsLayoutEXT handle;
    this(VkIndirectCommandsLayoutEXT handle) {
        this.handle = handle;
    }
    void destroyIndirectCommandsLayoutEXT(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyIndirectCommandsLayoutEXT(device, handle, pAllocator);
    }
}

class IndirectCommandsLayoutNV {
    VkIndirectCommandsLayoutNV handle;
    this(VkIndirectCommandsLayoutNV handle) {
        this.handle = handle;
    }
    void destroyIndirectCommandsLayoutNV(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyIndirectCommandsLayoutNV(device, handle, pAllocator);
    }
}

class IndirectExecutionSetEXT {
    VkIndirectExecutionSetEXT handle;
    this(VkIndirectExecutionSetEXT handle) {
        this.handle = handle;
    }
    void destroyIndirectExecutionSetEXT(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyIndirectExecutionSetEXT(device, handle, pAllocator);
    }
}

class Instance {
    VkInstance handle;
    this(VkInstance handle) {
        this.handle = handle;
    }
    void destroyInstance(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyInstance(handle, pAllocator);
    }
    VkResult enumeratePhysicalDevices(uint* pPhysicalDeviceCount, VkPhysicalDevice* pPhysicalDevices) {
        return vulkan.vkEnumeratePhysicalDevices(handle, pPhysicalDeviceCount, pPhysicalDevices);
    }
    PFN_vkVoidFunction getInstanceProcAddr(const(char)* pName) {
        return vulkan.vkGetInstanceProcAddr(handle, pName);
    }
    VkResult enumeratePhysicalDeviceGroups(uint* pPhysicalDeviceGroupCount, VkPhysicalDeviceGroupProperties* pPhysicalDeviceGroupProperties) {
        return vulkan.vkEnumeratePhysicalDeviceGroups(handle, pPhysicalDeviceGroupCount, pPhysicalDeviceGroupProperties);
    }
    SurfaceKHR createDisplayPlaneSurfaceKHR(const(VkDisplaySurfaceCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSurfaceKHRId h;
        vulkan.vkCreateDisplayPlaneSurfaceKHR(handle, pCreateInfo, pAllocator, &h);
        return new SurfaceKHR(h, this);
    }
    VkResult enumeratePhysicalDeviceGroupsKHR(uint* pPhysicalDeviceGroupCount, VkPhysicalDeviceGroupProperties* pPhysicalDeviceGroupProperties) {
        return vulkan.vkEnumeratePhysicalDeviceGroupsKHR(handle, pPhysicalDeviceGroupCount, pPhysicalDeviceGroupProperties);
    }
    DebugReportCallbackEXT createDebugReportCallbackEXT(const(VkDebugReportCallbackCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDebugReportCallbackEXT h;
        vulkan.vkCreateDebugReportCallbackEXT(handle, pCreateInfo, pAllocator, &h);
        return new DebugReportCallbackEXT(h, this);
    }
    void debugReportMessageEXT(VkDebugReportFlagsEXT flags, VkDebugReportObjectTypeEXT objectType, ulong object, size_t location, int messageCode, const(char)* pLayerPrefix, const(char)* pMessage) {
        vulkan.vkDebugReportMessageEXT(handle, flags, objectType, object, location, messageCode, pLayerPrefix, pMessage);
    }
    DebugUtilsMessengerEXT createDebugUtilsMessengerEXT(const(VkDebugUtilsMessengerCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDebugUtilsMessengerEXTId h;
        vulkan.vkCreateDebugUtilsMessengerEXT(handle, pCreateInfo, pAllocator, &h);
        return new DebugUtilsMessengerEXT(h, this);
    }
    void submitDebugUtilsMessageEXT(VkDebugUtilsMessageSeverityFlagBitsEXT messageSeverity, VkDebugUtilsMessageTypeFlagsEXT messageTypes, const(VkDebugUtilsMessengerCallbackDataEXT)* pCallbackData) {
        vulkan.vkSubmitDebugUtilsMessageEXT(handle, messageSeverity, messageTypes, pCallbackData);
    }
    SurfaceKHR createHeadlessSurfaceEXT(const(VkHeadlessSurfaceCreateInfoEXT)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkSurfaceKHRId h;
        vulkan.vkCreateHeadlessSurfaceEXT(handle, pCreateInfo, pAllocator, &h);
        return new SurfaceKHR(h, this);
    }
}

class InstanceCreateInfo {
    VkInstanceCreateInfo handle;
    this(VkInstanceCreateInfo handle) {
        this.handle = handle;
    }
    Instance createInstance(const(VkAllocationCallbacks)* pAllocator) {
        VkInstance h;
        vulkan.vkCreateInstance(handle, pAllocator, &h);
        return new Instance(h, this);
    }
}

class MicromapEXT {
    VkMicromapEXT handle;
    this(VkMicromapEXT handle) {
        this.handle = handle;
    }
    void destroyMicromapEXT(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyMicromapEXT(device, handle, pAllocator);
    }
}

class OpticalFlowSessionNV {
    VkOpticalFlowSessionNV handle;
    this(VkOpticalFlowSessionNV handle) {
        this.handle = handle;
    }
    void destroyOpticalFlowSessionNV(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyOpticalFlowSessionNV(device, handle, pAllocator);
    }
}

class PerformanceConfigurationINTEL {
    VkPerformanceConfigurationINTEL handle;
    this(VkPerformanceConfigurationINTEL handle) {
        this.handle = handle;
    }
    VkResult releasePerformanceConfigurationINTEL(VkDevice device) {
        return vulkan.vkReleasePerformanceConfigurationINTEL(device, handle);
    }
}

class PhysicalDevice {
    VkPhysicalDevice handle;
    this(VkPhysicalDevice handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceQueueFamilyProperties(uint* pQueueFamilyPropertyCount, VkQueueFamilyProperties* pQueueFamilyProperties) {
        vulkan.vkGetPhysicalDeviceQueueFamilyProperties(handle, pQueueFamilyPropertyCount, pQueueFamilyProperties);
    }
    Device createDevice(const(VkDeviceCreateInfo)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDeviceId h;
        vulkan.vkCreateDevice(handle, pCreateInfo, pAllocator, &h);
        return new Device(h, this);
    }
    VkResult enumerateDeviceExtensionProperties(const(char)* pLayerName, uint* pPropertyCount, VkExtensionProperties* pProperties) {
        return vulkan.vkEnumerateDeviceExtensionProperties(handle, pLayerName, pPropertyCount, pProperties);
    }
    VkResult enumerateDeviceLayerProperties(uint* pPropertyCount, VkLayerProperties* pProperties) {
        return vulkan.vkEnumerateDeviceLayerProperties(handle, pPropertyCount, pProperties);
    }
    VkResult getPhysicalDeviceImageFormatProperties2(const(VkPhysicalDeviceImageFormatInfo2)* pImageFormatInfo, VkImageFormatProperties2* pImageFormatProperties) {
        return vulkan.vkGetPhysicalDeviceImageFormatProperties2(handle, pImageFormatInfo, pImageFormatProperties);
    }
    void getPhysicalDeviceQueueFamilyProperties2(uint* pQueueFamilyPropertyCount, VkQueueFamilyProperties2* pQueueFamilyProperties) {
        vulkan.vkGetPhysicalDeviceQueueFamilyProperties2(handle, pQueueFamilyPropertyCount, pQueueFamilyProperties);
    }
    void getPhysicalDeviceSparseImageFormatProperties2(const(VkPhysicalDeviceSparseImageFormatInfo2)* pFormatInfo, uint* pPropertyCount, VkSparseImageFormatProperties2* pProperties) {
        vulkan.vkGetPhysicalDeviceSparseImageFormatProperties2(handle, pFormatInfo, pPropertyCount, pProperties);
    }
    void getPhysicalDeviceExternalBufferProperties(const(VkPhysicalDeviceExternalBufferInfo)* pExternalBufferInfo, VkExternalBufferProperties* pExternalBufferProperties) {
        vulkan.vkGetPhysicalDeviceExternalBufferProperties(handle, pExternalBufferInfo, pExternalBufferProperties);
    }
    void getPhysicalDeviceExternalFenceProperties(const(VkPhysicalDeviceExternalFenceInfo)* pExternalFenceInfo, VkExternalFenceProperties* pExternalFenceProperties) {
        vulkan.vkGetPhysicalDeviceExternalFenceProperties(handle, pExternalFenceInfo, pExternalFenceProperties);
    }
    void getPhysicalDeviceExternalSemaphoreProperties(const(VkPhysicalDeviceExternalSemaphoreInfo)* pExternalSemaphoreInfo, VkExternalSemaphoreProperties* pExternalSemaphoreProperties) {
        vulkan.vkGetPhysicalDeviceExternalSemaphoreProperties(handle, pExternalSemaphoreInfo, pExternalSemaphoreProperties);
    }
    VkResult getPhysicalDeviceToolProperties(uint* pToolCount, VkPhysicalDeviceToolProperties* pToolProperties) {
        return vulkan.vkGetPhysicalDeviceToolProperties(handle, pToolCount, pToolProperties);
    }
    VkResult getPhysicalDeviceSurfaceSupportKHR(uint queueFamilyIndex, VkSurfaceKHR surface, VkBool32* pSupported) {
        return vulkan.vkGetPhysicalDeviceSurfaceSupportKHR(handle, queueFamilyIndex, surface, pSupported);
    }
    VkResult getPhysicalDeviceSurfaceCapabilitiesKHR(VkSurfaceKHR surface, VkSurfaceCapabilitiesKHR* pSurfaceCapabilities) {
        return vulkan.vkGetPhysicalDeviceSurfaceCapabilitiesKHR(handle, surface, pSurfaceCapabilities);
    }
    VkResult getPhysicalDeviceSurfaceFormatsKHR(VkSurfaceKHR surface, uint* pSurfaceFormatCount, VkSurfaceFormatKHR* pSurfaceFormats) {
        return vulkan.vkGetPhysicalDeviceSurfaceFormatsKHR(handle, surface, pSurfaceFormatCount, pSurfaceFormats);
    }
    VkResult getPhysicalDeviceSurfacePresentModesKHR(VkSurfaceKHR surface, uint* pPresentModeCount, VkPresentModeKHR* pPresentModes) {
        return vulkan.vkGetPhysicalDeviceSurfacePresentModesKHR(handle, surface, pPresentModeCount, pPresentModes);
    }
    VkResult getPhysicalDevicePresentRectanglesKHR(VkSurfaceKHR surface, uint* pRectCount, VkRect2D* pRects) {
        return vulkan.vkGetPhysicalDevicePresentRectanglesKHR(handle, surface, pRectCount, pRects);
    }
    VkResult getPhysicalDeviceDisplayPropertiesKHR(uint* pPropertyCount, VkDisplayPropertiesKHR* pProperties) {
        return vulkan.vkGetPhysicalDeviceDisplayPropertiesKHR(handle, pPropertyCount, pProperties);
    }
    VkResult getPhysicalDeviceDisplayPlanePropertiesKHR(uint* pPropertyCount, VkDisplayPlanePropertiesKHR* pProperties) {
        return vulkan.vkGetPhysicalDeviceDisplayPlanePropertiesKHR(handle, pPropertyCount, pProperties);
    }
    VkResult getDisplayPlaneSupportedDisplaysKHR(uint planeIndex, uint* pDisplayCount, VkDisplayKHR* pDisplays) {
        return vulkan.vkGetDisplayPlaneSupportedDisplaysKHR(handle, planeIndex, pDisplayCount, pDisplays);
    }
    VkResult getDisplayModePropertiesKHR(VkDisplayKHR display, uint* pPropertyCount, VkDisplayModePropertiesKHR* pProperties) {
        return vulkan.vkGetDisplayModePropertiesKHR(handle, display, pPropertyCount, pProperties);
    }
    DisplayModeKHR createDisplayModeKHR(VkDisplayKHR display, const(VkDisplayModeCreateInfoKHR)* pCreateInfo, const(VkAllocationCallbacks)* pAllocator) {
        VkDisplayModeKHR h;
        vulkan.vkCreateDisplayModeKHR(handle, display, pCreateInfo, pAllocator, &h);
        return new DisplayModeKHR(h, this);
    }
    VkResult getDisplayPlaneCapabilitiesKHR(VkDisplayModeKHR mode, uint planeIndex, VkDisplayPlaneCapabilitiesKHR* pCapabilities) {
        return vulkan.vkGetDisplayPlaneCapabilitiesKHR(handle, mode, planeIndex, pCapabilities);
    }
    VkResult getPhysicalDeviceVideoCapabilitiesKHR(const(VkVideoProfileInfoKHR)* pVideoProfile, VkVideoCapabilitiesKHR* pCapabilities) {
        return vulkan.vkGetPhysicalDeviceVideoCapabilitiesKHR(handle, pVideoProfile, pCapabilities);
    }
    VkResult getPhysicalDeviceVideoFormatPropertiesKHR(const(VkPhysicalDeviceVideoFormatInfoKHR)* pVideoFormatInfo, uint* pVideoFormatPropertyCount, VkVideoFormatPropertiesKHR* pVideoFormatProperties) {
        return vulkan.vkGetPhysicalDeviceVideoFormatPropertiesKHR(handle, pVideoFormatInfo, pVideoFormatPropertyCount, pVideoFormatProperties);
    }
    VkResult getPhysicalDeviceImageFormatProperties2KHR(const(VkPhysicalDeviceImageFormatInfo2)* pImageFormatInfo, VkImageFormatProperties2* pImageFormatProperties) {
        return vulkan.vkGetPhysicalDeviceImageFormatProperties2KHR(handle, pImageFormatInfo, pImageFormatProperties);
    }
    void getPhysicalDeviceQueueFamilyProperties2KHR(uint* pQueueFamilyPropertyCount, VkQueueFamilyProperties2* pQueueFamilyProperties) {
        vulkan.vkGetPhysicalDeviceQueueFamilyProperties2KHR(handle, pQueueFamilyPropertyCount, pQueueFamilyProperties);
    }
    void getPhysicalDeviceSparseImageFormatProperties2KHR(const(VkPhysicalDeviceSparseImageFormatInfo2)* pFormatInfo, uint* pPropertyCount, VkSparseImageFormatProperties2* pProperties) {
        vulkan.vkGetPhysicalDeviceSparseImageFormatProperties2KHR(handle, pFormatInfo, pPropertyCount, pProperties);
    }
    void getPhysicalDeviceExternalBufferPropertiesKHR(const(VkPhysicalDeviceExternalBufferInfo)* pExternalBufferInfo, VkExternalBufferProperties* pExternalBufferProperties) {
        vulkan.vkGetPhysicalDeviceExternalBufferPropertiesKHR(handle, pExternalBufferInfo, pExternalBufferProperties);
    }
    void getPhysicalDeviceExternalSemaphorePropertiesKHR(const(VkPhysicalDeviceExternalSemaphoreInfo)* pExternalSemaphoreInfo, VkExternalSemaphoreProperties* pExternalSemaphoreProperties) {
        vulkan.vkGetPhysicalDeviceExternalSemaphorePropertiesKHR(handle, pExternalSemaphoreInfo, pExternalSemaphoreProperties);
    }
    void getPhysicalDeviceExternalFencePropertiesKHR(const(VkPhysicalDeviceExternalFenceInfo)* pExternalFenceInfo, VkExternalFenceProperties* pExternalFenceProperties) {
        vulkan.vkGetPhysicalDeviceExternalFencePropertiesKHR(handle, pExternalFenceInfo, pExternalFenceProperties);
    }
    VkResult enumeratePhysicalDeviceQueueFamilyPerformanceQueryCountersKHR(uint queueFamilyIndex, uint* pCounterCount, VkPerformanceCounterKHR* pCounters, VkPerformanceCounterDescriptionKHR* pCounterDescriptions) {
        return vulkan.vkEnumeratePhysicalDeviceQueueFamilyPerformanceQueryCountersKHR(handle, queueFamilyIndex, pCounterCount, pCounters, pCounterDescriptions);
    }
    void getPhysicalDeviceQueueFamilyPerformanceQueryPassesKHR(const(VkQueryPoolPerformanceCreateInfoKHR)* pPerformanceQueryCreateInfo, uint* pNumPasses) {
        vulkan.vkGetPhysicalDeviceQueueFamilyPerformanceQueryPassesKHR(handle, pPerformanceQueryCreateInfo, pNumPasses);
    }
    VkResult getPhysicalDeviceSurfaceCapabilities2KHR(const(VkPhysicalDeviceSurfaceInfo2KHR)* pSurfaceInfo, VkSurfaceCapabilities2KHR* pSurfaceCapabilities) {
        return vulkan.vkGetPhysicalDeviceSurfaceCapabilities2KHR(handle, pSurfaceInfo, pSurfaceCapabilities);
    }
    VkResult getPhysicalDeviceSurfaceFormats2KHR(const(VkPhysicalDeviceSurfaceInfo2KHR)* pSurfaceInfo, uint* pSurfaceFormatCount, VkSurfaceFormat2KHR* pSurfaceFormats) {
        return vulkan.vkGetPhysicalDeviceSurfaceFormats2KHR(handle, pSurfaceInfo, pSurfaceFormatCount, pSurfaceFormats);
    }
    VkResult getPhysicalDeviceDisplayProperties2KHR(uint* pPropertyCount, VkDisplayProperties2KHR* pProperties) {
        return vulkan.vkGetPhysicalDeviceDisplayProperties2KHR(handle, pPropertyCount, pProperties);
    }
    VkResult getPhysicalDeviceDisplayPlaneProperties2KHR(uint* pPropertyCount, VkDisplayPlaneProperties2KHR* pProperties) {
        return vulkan.vkGetPhysicalDeviceDisplayPlaneProperties2KHR(handle, pPropertyCount, pProperties);
    }
    VkResult getDisplayModeProperties2KHR(VkDisplayKHR display, uint* pPropertyCount, VkDisplayModeProperties2KHR* pProperties) {
        return vulkan.vkGetDisplayModeProperties2KHR(handle, display, pPropertyCount, pProperties);
    }
    VkResult getDisplayPlaneCapabilities2KHR(const(VkDisplayPlaneInfo2KHR)* pDisplayPlaneInfo, VkDisplayPlaneCapabilities2KHR* pCapabilities) {
        return vulkan.vkGetDisplayPlaneCapabilities2KHR(handle, pDisplayPlaneInfo, pCapabilities);
    }
    VkResult getPhysicalDeviceFragmentShadingRatesKHR(uint* pFragmentShadingRateCount, VkPhysicalDeviceFragmentShadingRateKHR* pFragmentShadingRates) {
        return vulkan.vkGetPhysicalDeviceFragmentShadingRatesKHR(handle, pFragmentShadingRateCount, pFragmentShadingRates);
    }
    VkResult getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR(const(VkPhysicalDeviceVideoEncodeQualityLevelInfoKHR)* pQualityLevelInfo, VkVideoEncodeQualityLevelPropertiesKHR* pQualityLevelProperties) {
        return vulkan.vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR(handle, pQualityLevelInfo, pQualityLevelProperties);
    }
    VkResult getPhysicalDeviceCooperativeMatrixPropertiesKHR(uint* pPropertyCount, VkCooperativeMatrixPropertiesKHR* pProperties) {
        return vulkan.vkGetPhysicalDeviceCooperativeMatrixPropertiesKHR(handle, pPropertyCount, pProperties);
    }
    VkResult getPhysicalDeviceCalibrateableTimeDomainsKHR(uint* pTimeDomainCount, VkTimeDomainKHR* pTimeDomains) {
        return vulkan.vkGetPhysicalDeviceCalibrateableTimeDomainsKHR(handle, pTimeDomainCount, pTimeDomains);
    }
    VkResult releaseDisplayEXT(VkDisplayKHR display) {
        return vulkan.vkReleaseDisplayEXT(handle, display);
    }
    VkResult getPhysicalDeviceSurfaceCapabilities2EXT(VkSurfaceKHR surface, VkSurfaceCapabilities2EXT* pSurfaceCapabilities) {
        return vulkan.vkGetPhysicalDeviceSurfaceCapabilities2EXT(handle, surface, pSurfaceCapabilities);
    }
    void getPhysicalDeviceMultisamplePropertiesEXT(VkSampleCountFlagBits samples, VkMultisamplePropertiesEXT* pMultisampleProperties) {
        vulkan.vkGetPhysicalDeviceMultisamplePropertiesEXT(handle, samples, pMultisampleProperties);
    }
    VkResult getPhysicalDeviceCalibrateableTimeDomainsEXT(uint* pTimeDomainCount, VkTimeDomainKHR* pTimeDomains) {
        return vulkan.vkGetPhysicalDeviceCalibrateableTimeDomainsEXT(handle, pTimeDomainCount, pTimeDomains);
    }
    VkResult getPhysicalDeviceToolPropertiesEXT(uint* pToolCount, VkPhysicalDeviceToolProperties* pToolProperties) {
        return vulkan.vkGetPhysicalDeviceToolPropertiesEXT(handle, pToolCount, pToolProperties);
    }
    VkResult getPhysicalDeviceCooperativeMatrixPropertiesNV(uint* pPropertyCount, VkCooperativeMatrixPropertiesNV* pProperties) {
        return vulkan.vkGetPhysicalDeviceCooperativeMatrixPropertiesNV(handle, pPropertyCount, pProperties);
    }
    VkResult getPhysicalDeviceSupportedFramebufferMixedSamplesCombinationsNV(uint* pCombinationCount, VkFramebufferMixedSamplesCombinationNV* pCombinations) {
        return vulkan.vkGetPhysicalDeviceSupportedFramebufferMixedSamplesCombinationsNV(handle, pCombinationCount, pCombinations);
    }
    VkResult acquireDrmDisplayEXT(int drmFd, VkDisplayKHR display) {
        return vulkan.vkAcquireDrmDisplayEXT(handle, drmFd, display);
    }
    VkResult getDrmDisplayEXT(int drmFd, uint connectorId, VkDisplayKHR* display) {
        return vulkan.vkGetDrmDisplayEXT(handle, drmFd, connectorId, display);
    }
    void getPhysicalDeviceExternalTensorPropertiesARM(const(VkPhysicalDeviceExternalTensorInfoARM)* pExternalTensorInfo, VkExternalTensorPropertiesARM* pExternalTensorProperties) {
        vulkan.vkGetPhysicalDeviceExternalTensorPropertiesARM(handle, pExternalTensorInfo, pExternalTensorProperties);
    }
    VkResult getPhysicalDeviceOpticalFlowImageFormatsNV(const(VkOpticalFlowImageFormatInfoNV)* pOpticalFlowImageFormatInfo, uint* pFormatCount, VkOpticalFlowImageFormatPropertiesNV* pImageFormatProperties) {
        return vulkan.vkGetPhysicalDeviceOpticalFlowImageFormatsNV(handle, pOpticalFlowImageFormatInfo, pFormatCount, pImageFormatProperties);
    }
    VkResult getPhysicalDeviceCooperativeVectorPropertiesNV(uint* pPropertyCount, VkCooperativeVectorPropertiesNV* pProperties) {
        return vulkan.vkGetPhysicalDeviceCooperativeVectorPropertiesNV(handle, pPropertyCount, pProperties);
    }
    VkResult getPhysicalDeviceQueueFamilyDataGraphPropertiesARM(uint queueFamilyIndex, uint* pQueueFamilyDataGraphPropertyCount, VkQueueFamilyDataGraphPropertiesARM* pQueueFamilyDataGraphProperties) {
        return vulkan.vkGetPhysicalDeviceQueueFamilyDataGraphPropertiesARM(handle, queueFamilyIndex, pQueueFamilyDataGraphPropertyCount, pQueueFamilyDataGraphProperties);
    }
    void getPhysicalDeviceQueueFamilyDataGraphProcessingEnginePropertiesARM(const(VkPhysicalDeviceQueueFamilyDataGraphProcessingEngineInfoARM)* pQueueFamilyDataGraphProcessingEngineInfo, VkQueueFamilyDataGraphProcessingEnginePropertiesARM* pQueueFamilyDataGraphProcessingEngineProperties) {
        vulkan.vkGetPhysicalDeviceQueueFamilyDataGraphProcessingEnginePropertiesARM(handle, pQueueFamilyDataGraphProcessingEngineInfo, pQueueFamilyDataGraphProcessingEngineProperties);
    }
    VkResult getPhysicalDeviceCooperativeMatrixFlexibleDimensionsPropertiesNV(uint* pPropertyCount, VkCooperativeMatrixFlexibleDimensionsPropertiesNV* pProperties) {
        return vulkan.vkGetPhysicalDeviceCooperativeMatrixFlexibleDimensionsPropertiesNV(handle, pPropertyCount, pProperties);
    }
    VkResult enumeratePhysicalDeviceQueueFamilyPerformanceCountersByRegionARM(uint queueFamilyIndex, uint* pCounterCount, VkPerformanceCounterARM* pCounters, VkPerformanceCounterDescriptionARM* pCounterDescriptions) {
        return vulkan.vkEnumeratePhysicalDeviceQueueFamilyPerformanceCountersByRegionARM(handle, queueFamilyIndex, pCounterCount, pCounters, pCounterDescriptions);
    }
}

class PhysicalDeviceFeatures {
    VkPhysicalDeviceFeatures handle;
    this(VkPhysicalDeviceFeatures handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceFeatures(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceFeatures(physicalDevice, handle);
    }
}

class PhysicalDeviceFeatures2 {
    VkPhysicalDeviceFeatures2 handle;
    this(VkPhysicalDeviceFeatures2 handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceFeatures2(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceFeatures2(physicalDevice, handle);
    }
    void getPhysicalDeviceFeatures2KHR(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceFeatures2KHR(physicalDevice, handle);
    }
}

class PhysicalDeviceMemoryProperties {
    VkPhysicalDeviceMemoryProperties handle;
    this(VkPhysicalDeviceMemoryProperties handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceMemoryProperties(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceMemoryProperties(physicalDevice, handle);
    }
}

class PhysicalDeviceMemoryProperties2 {
    VkPhysicalDeviceMemoryProperties2 handle;
    this(VkPhysicalDeviceMemoryProperties2 handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceMemoryProperties2(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceMemoryProperties2(physicalDevice, handle);
    }
    void getPhysicalDeviceMemoryProperties2KHR(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceMemoryProperties2KHR(physicalDevice, handle);
    }
}

class PhysicalDeviceProperties {
    VkPhysicalDeviceProperties handle;
    this(VkPhysicalDeviceProperties handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceProperties(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceProperties(physicalDevice, handle);
    }
}

class PhysicalDeviceProperties2 {
    VkPhysicalDeviceProperties2 handle;
    this(VkPhysicalDeviceProperties2 handle) {
        this.handle = handle;
    }
    void getPhysicalDeviceProperties2(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceProperties2(physicalDevice, handle);
    }
    void getPhysicalDeviceProperties2KHR(VkPhysicalDevice physicalDevice) {
        vulkan.vkGetPhysicalDeviceProperties2KHR(physicalDevice, handle);
    }
}

class Pipeline {
    VkPipelineId handle;
    Device parentRef;
    this(VkPipelineId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyPipeline(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyPipeline(parentRef.handle, handle, pAllocator);
    }
}

class PipelineBinaryKHR {
    VkPipelineBinaryKHR handle;
    this(VkPipelineBinaryKHR handle) {
        this.handle = handle;
    }
    void destroyPipelineBinaryKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyPipelineBinaryKHR(device, handle, pAllocator);
    }
}

class PipelineCache {
    VkPipelineCache handle;
    this(VkPipelineCache handle) {
        this.handle = handle;
    }
    void destroyPipelineCache(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyPipelineCache(device, handle, pAllocator);
    }
    VkResult getPipelineCacheData(VkDevice device, size_t* pDataSize, void* pData) {
        return vulkan.vkGetPipelineCacheData(device, handle, pDataSize, pData);
    }
    VkResult mergePipelineCaches(VkDevice device, uint srcCacheCount, const(VkPipelineCache)* pSrcCaches) {
        return vulkan.vkMergePipelineCaches(device, handle, srcCacheCount, pSrcCaches);
    }
}

class PipelineLayout {
    VkPipelineLayoutId handle;
    Device parentRef;
    this(VkPipelineLayoutId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyPipelineLayout(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyPipelineLayout(parentRef.handle, handle, pAllocator);
    }
}

class PrivateDataSlot {
    VkPrivateDataSlot handle;
    this(VkPrivateDataSlot handle) {
        this.handle = handle;
    }
    void destroyPrivateDataSlot(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyPrivateDataSlot(device, handle, pAllocator);
    }
    void destroyPrivateDataSlotEXT(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyPrivateDataSlotEXT(device, handle, pAllocator);
    }
}

class QueryPool {
    VkQueryPoolId handle;
    Device parentRef;
    this(VkQueryPoolId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyQueryPool(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyQueryPool(parentRef.handle, handle, pAllocator);
    }
    VkResult getQueryPoolResults(uint firstQuery, uint queryCount, size_t dataSize, void* pData, VkDeviceSize stride, VkQueryResultFlags flags) {
        return vulkan.vkGetQueryPoolResults(parentRef.handle, handle, firstQuery, queryCount, dataSize, pData, stride, flags);
    }
    void resetQueryPool(uint firstQuery, uint queryCount) {
        vulkan.vkResetQueryPool(parentRef.handle, handle, firstQuery, queryCount);
    }
    void resetQueryPoolEXT(uint firstQuery, uint queryCount) {
        vulkan.vkResetQueryPoolEXT(parentRef.handle, handle, firstQuery, queryCount);
    }
}

class Queue {
    VkQueueId handle;
    Device parentRef;
    this(VkQueueId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    VkResult submit(uint submitCount, const(VkSubmitInfo)* pSubmits, VkFence fence) {
        return vulkan.vkQueueSubmit(handle, submitCount, pSubmits, fence);
    }
    VkResult waitIdle() {
        return vulkan.vkQueueWaitIdle(handle);
    }
    VkResult bindSparse(uint bindInfoCount, const(VkBindSparseInfo)* pBindInfo, VkFence fence) {
        return vulkan.vkQueueBindSparse(handle, bindInfoCount, pBindInfo, fence);
    }
    VkResult submit2(uint submitCount, const(VkSubmitInfo2)* pSubmits, VkFence fence) {
        return vulkan.vkQueueSubmit2(handle, submitCount, pSubmits, fence);
    }
    VkResult presentKHR(const(VkPresentInfoKHR)* pPresentInfo) {
        return vulkan.vkQueuePresentKHR(handle, pPresentInfo);
    }
    VkResult submit2KHR(uint submitCount, const(VkSubmitInfo2)* pSubmits, VkFence fence) {
        return vulkan.vkQueueSubmit2KHR(handle, submitCount, pSubmits, fence);
    }
    void beginDebugUtilsLabelEXT(const(VkDebugUtilsLabelEXT)* pLabelInfo) {
        vulkan.vkQueueBeginDebugUtilsLabelEXT(handle, pLabelInfo);
    }
    void endDebugUtilsLabelEXT() {
        vulkan.vkQueueEndDebugUtilsLabelEXT(handle);
    }
    void insertDebugUtilsLabelEXT(const(VkDebugUtilsLabelEXT)* pLabelInfo) {
        vulkan.vkQueueInsertDebugUtilsLabelEXT(handle, pLabelInfo);
    }
    void getQueueCheckpointDataNV(uint* pCheckpointDataCount, VkCheckpointDataNV* pCheckpointData) {
        vulkan.vkGetQueueCheckpointDataNV(handle, pCheckpointDataCount, pCheckpointData);
    }
    void getQueueCheckpointData2NV(uint* pCheckpointDataCount, VkCheckpointData2NV* pCheckpointData) {
        vulkan.vkGetQueueCheckpointData2NV(handle, pCheckpointDataCount, pCheckpointData);
    }
    VkResult setPerformanceConfigurationINTEL(VkPerformanceConfigurationINTEL configuration) {
        return vulkan.vkQueueSetPerformanceConfigurationINTEL(handle, configuration);
    }
    void notifyOutOfBandNV(const(VkOutOfBandQueueTypeInfoNV)* pQueueTypeInfo) {
        vulkan.vkQueueNotifyOutOfBandNV(handle, pQueueTypeInfo);
    }
}

class RenderPass {
    VkRenderPassId handle;
    Device parentRef;
    this(VkRenderPassId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyRenderPass(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyRenderPass(parentRef.handle, handle, pAllocator);
    }
}

class Sampler {
    VkSamplerId handle;
    Device parentRef;
    this(VkSamplerId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroySampler(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroySampler(parentRef.handle, handle, pAllocator);
    }
}

class SamplerYcbcrConversion {
    VkSamplerYcbcrConversion handle;
    this(VkSamplerYcbcrConversion handle) {
        this.handle = handle;
    }
    void destroySamplerYcbcrConversion(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroySamplerYcbcrConversion(device, handle, pAllocator);
    }
    void destroySamplerYcbcrConversionKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroySamplerYcbcrConversionKHR(device, handle, pAllocator);
    }
}

class Semaphore {
    VkSemaphoreId handle;
    Device parentRef;
    this(VkSemaphoreId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroySemaphore(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroySemaphore(parentRef.handle, handle, pAllocator);
    }
    VkResult getSemaphoreCounterValue(ulong* pValue) {
        return vulkan.vkGetSemaphoreCounterValue(parentRef.handle, handle, pValue);
    }
    VkResult getSemaphoreCounterValueKHR(ulong* pValue) {
        return vulkan.vkGetSemaphoreCounterValueKHR(parentRef.handle, handle, pValue);
    }
}

class ShaderEXT {
    VkShaderEXT handle;
    this(VkShaderEXT handle) {
        this.handle = handle;
    }
    void destroyShaderEXT(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyShaderEXT(device, handle, pAllocator);
    }
}

class ShaderModule {
    VkShaderModuleId handle;
    Device parentRef;
    this(VkShaderModuleId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroyShaderModule(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyShaderModule(parentRef.handle, handle, pAllocator);
    }
    void getShaderModuleIdentifierEXT(VkShaderModuleIdentifierEXT* pIdentifier) {
        vulkan.vkGetShaderModuleIdentifierEXT(parentRef.handle, handle, pIdentifier);
    }
}

class ShaderModuleCreateInfo {
    VkShaderModuleCreateInfo handle;
    this(VkShaderModuleCreateInfo handle) {
        this.handle = handle;
    }
    void getShaderModuleCreateInfoIdentifierEXT(VkDevice device, VkShaderModuleIdentifierEXT* pIdentifier) {
        vulkan.vkGetShaderModuleCreateInfoIdentifierEXT(device, handle, pIdentifier);
    }
}

class SurfaceKHR {
    VkSurfaceKHRId handle;
    Instance parentRef;
    this(VkSurfaceKHRId handle, Instance parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroySurfaceKHR(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroySurfaceKHR(parentRef.handle, handle, pAllocator);
    }
}

class SwapchainKHR {
    VkSwapchainKHRId handle;
    Device parentRef;
    this(VkSwapchainKHRId handle, Device parentRef) {
        this.handle = handle;
        this.parentRef = parentRef;
    }
    void destroySwapchainKHR(const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroySwapchainKHR(parentRef.handle, handle, pAllocator);
    }
}

class TensorARM {
    VkTensorARM handle;
    this(VkTensorARM handle) {
        this.handle = handle;
    }
    void destroyTensorARM(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyTensorARM(device, handle, pAllocator);
    }
}

class TensorViewARM {
    VkTensorViewARM handle;
    this(VkTensorViewARM handle) {
        this.handle = handle;
    }
    void destroyTensorViewARM(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyTensorViewARM(device, handle, pAllocator);
    }
}

class ValidationCacheEXT {
    VkValidationCacheEXT handle;
    this(VkValidationCacheEXT handle) {
        this.handle = handle;
    }
    void destroyValidationCacheEXT(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyValidationCacheEXT(device, handle, pAllocator);
    }
}

class VideoSessionKHR {
    VkVideoSessionKHR handle;
    this(VkVideoSessionKHR handle) {
        this.handle = handle;
    }
    void destroyVideoSessionKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyVideoSessionKHR(device, handle, pAllocator);
    }
}

class VideoSessionParametersKHR {
    VkVideoSessionParametersKHR handle;
    this(VkVideoSessionParametersKHR handle) {
        this.handle = handle;
    }
    VkResult updateVideoSessionParametersKHR(VkDevice device, const(VkVideoSessionParametersUpdateInfoKHR)* pUpdateInfo) {
        return vulkan.vkUpdateVideoSessionParametersKHR(device, handle, pUpdateInfo);
    }
    void destroyVideoSessionParametersKHR(VkDevice device, const(VkAllocationCallbacks)* pAllocator) {
        vulkan.vkDestroyVideoSessionParametersKHR(device, handle, pAllocator);
    }
}

class char {
    char handle;
    this(char handle) {
        this.handle = handle;
    }
    VkResult enumerateInstanceExtensionProperties(uint* pPropertyCount, VkExtensionProperties* pProperties) {
        return vulkan.vkEnumerateInstanceExtensionProperties(handle, pPropertyCount, pProperties);
    }
}

class uint32_t {
    uint32_t handle;
    this(uint32_t handle) {
        this.handle = handle;
    }
    VkResult enumerateInstanceLayerProperties(VkLayerProperties* pProperties) {
        return vulkan.vkEnumerateInstanceLayerProperties(handle, pProperties);
    }
    VkResult enumerateInstanceVersion() {
        return vulkan.vkEnumerateInstanceVersion(handle);
    }
}
