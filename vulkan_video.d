/*
** Copyright 2015-2025 The Khronos Group Inc.
**
** SPDX-License-Identifier: Apache-2.0
*/

/*
** This header is generated from the Khronos Vulkan XML API Registry.
**
*/


module vulkan_video;

import std.bitmanip;
import std.string;
import core.sys.windows.windows;
import core.sys.posix.dlfcn;

extern(System):


// vulkan_video_codecs_common
uint VK_MAKE_VIDEO_STD_VERSION(uint major, uint minor, uint patch) { return (major << 22) | (minor << 12) | patch; }

// vulkan_video_codec_h264std
enum STD_VIDEO_H264_CPB_CNT_LIST_SIZE = 32;
enum STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS = 6;
enum STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS = 16;
enum STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS = 6;
enum STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS = 64;
enum STD_VIDEO_H264_MAX_NUM_LIST_REF = 32;
enum STD_VIDEO_H264_MAX_CHROMA_PLANES = 2;
enum STD_VIDEO_H264_NO_REFERENCE_PICTURE = 0xFF;
enum StdVideoH264ChromaFormatIdc {
    STD_VIDEO_H264_CHROMA_FORMAT_IDC_MONOCHROME = 0,
    STD_VIDEO_H264_CHROMA_FORMAT_IDC_420 = 1,
    STD_VIDEO_H264_CHROMA_FORMAT_IDC_422 = 2,
    STD_VIDEO_H264_CHROMA_FORMAT_IDC_444 = 3,
    STD_VIDEO_H264_CHROMA_FORMAT_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264ProfileIdc {
    STD_VIDEO_H264_PROFILE_IDC_BASELINE = 66,
    STD_VIDEO_H264_PROFILE_IDC_MAIN = 77,
    STD_VIDEO_H264_PROFILE_IDC_HIGH = 100,
    STD_VIDEO_H264_PROFILE_IDC_HIGH_444_PREDICTIVE = 244,
    STD_VIDEO_H264_PROFILE_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264LevelIdc {
    STD_VIDEO_H264_LEVEL_IDC_1_0 = 0,
    STD_VIDEO_H264_LEVEL_IDC_1_1 = 1,
    STD_VIDEO_H264_LEVEL_IDC_1_2 = 2,
    STD_VIDEO_H264_LEVEL_IDC_1_3 = 3,
    STD_VIDEO_H264_LEVEL_IDC_2_0 = 4,
    STD_VIDEO_H264_LEVEL_IDC_2_1 = 5,
    STD_VIDEO_H264_LEVEL_IDC_2_2 = 6,
    STD_VIDEO_H264_LEVEL_IDC_3_0 = 7,
    STD_VIDEO_H264_LEVEL_IDC_3_1 = 8,
    STD_VIDEO_H264_LEVEL_IDC_3_2 = 9,
    STD_VIDEO_H264_LEVEL_IDC_4_0 = 10,
    STD_VIDEO_H264_LEVEL_IDC_4_1 = 11,
    STD_VIDEO_H264_LEVEL_IDC_4_2 = 12,
    STD_VIDEO_H264_LEVEL_IDC_5_0 = 13,
    STD_VIDEO_H264_LEVEL_IDC_5_1 = 14,
    STD_VIDEO_H264_LEVEL_IDC_5_2 = 15,
    STD_VIDEO_H264_LEVEL_IDC_6_0 = 16,
    STD_VIDEO_H264_LEVEL_IDC_6_1 = 17,
    STD_VIDEO_H264_LEVEL_IDC_6_2 = 18,
    STD_VIDEO_H264_LEVEL_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264PocType {
    STD_VIDEO_H264_POC_TYPE_0 = 0,
    STD_VIDEO_H264_POC_TYPE_1 = 1,
    STD_VIDEO_H264_POC_TYPE_2 = 2,
    STD_VIDEO_H264_POC_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264AspectRatioIdc {
    STD_VIDEO_H264_ASPECT_RATIO_IDC_UNSPECIFIED = 0,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_SQUARE = 1,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_12_11 = 2,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_10_11 = 3,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_16_11 = 4,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_40_33 = 5,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_24_11 = 6,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_20_11 = 7,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_32_11 = 8,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_80_33 = 9,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_18_11 = 10,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_15_11 = 11,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_64_33 = 12,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_160_99 = 13,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_4_3 = 14,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_3_2 = 15,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_2_1 = 16,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_EXTENDED_SAR = 255,
    STD_VIDEO_H264_ASPECT_RATIO_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264WeightedBipredIdc {
    STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT = 0,
    STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT = 1,
    STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT = 2,
    STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264ModificationOfPicNumsIdc {
    STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_SUBTRACT = 0,
    STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_ADD = 1,
    STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_LONG_TERM = 2,
    STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_END = 3,
    STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264MemMgmtControlOp {
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_END = 0,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_SHORT_TERM = 1,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_LONG_TERM = 2,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_LONG_TERM = 3,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_SET_MAX_LONG_TERM_INDEX = 4,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_ALL = 5,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_CURRENT_AS_LONG_TERM = 6,
    STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264CabacInitIdc {
    STD_VIDEO_H264_CABAC_INIT_IDC_0 = 0,
    STD_VIDEO_H264_CABAC_INIT_IDC_1 = 1,
    STD_VIDEO_H264_CABAC_INIT_IDC_2 = 2,
    STD_VIDEO_H264_CABAC_INIT_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264DisableDeblockingFilterIdc {
    STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED = 0,
    STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED = 1,
    STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL = 2,
    STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264SliceType {
    STD_VIDEO_H264_SLICE_TYPE_P = 0,
    STD_VIDEO_H264_SLICE_TYPE_B = 1,
    STD_VIDEO_H264_SLICE_TYPE_I = 2,
    STD_VIDEO_H264_SLICE_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264PictureType {
    STD_VIDEO_H264_PICTURE_TYPE_P = 0,
    STD_VIDEO_H264_PICTURE_TYPE_B = 1,
    STD_VIDEO_H264_PICTURE_TYPE_I = 2,
    STD_VIDEO_H264_PICTURE_TYPE_IDR = 5,
    STD_VIDEO_H264_PICTURE_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoH264NonVclNaluType {
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_SPS = 0,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_PPS = 1,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_AUD = 2,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_PREFIX = 3,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_SEQUENCE = 4,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_STREAM = 5,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_PRECODED = 6,
    STD_VIDEO_H264_NON_VCL_NALU_TYPE_INVALID = 0x7FFFFFFF,
}
struct StdVideoH264SpsVuiFlags {
    mixin(bitfields!(
        uint, "aspect_ratio_info_present_flag", 1,
        uint, "overscan_info_present_flag", 1,
        uint, "overscan_appropriate_flag", 1,
        uint, "video_signal_type_present_flag", 1,
        uint, "video_full_range_flag", 1,
        uint, "color_description_present_flag", 1,
        uint, "chroma_loc_info_present_flag", 1,
        uint, "timing_info_present_flag", 1,
        uint, "fixed_frame_rate_flag", 1,
        uint, "bitstream_restriction_flag", 1,
        uint, "nal_hrd_parameters_present_flag", 1,
        uint, "vcl_hrd_parameters_present_flag", 1,
        uint, "", 20
    ));
}
struct StdVideoH264HrdParameters {
    ubyte cpb_cnt_minus1;
    ubyte bit_rate_scale;
    ubyte cpb_size_scale;
    ubyte reserved1;
    uint[STD_VIDEO_H264_CPB_CNT_LIST_SIZE] bit_rate_value_minus1;
    uint[STD_VIDEO_H264_CPB_CNT_LIST_SIZE] cpb_size_value_minus1;
    ubyte[STD_VIDEO_H264_CPB_CNT_LIST_SIZE] cbr_flag;
    uint initial_cpb_removal_delay_length_minus1;
    uint cpb_removal_delay_length_minus1;
    uint dpb_output_delay_length_minus1;
    uint time_offset_length;
}
struct StdVideoH264SequenceParameterSetVui {
    StdVideoH264SpsVuiFlags flags;
    StdVideoH264AspectRatioIdc aspect_ratio_idc;
    ushort sar_width;
    ushort sar_height;
    ubyte video_format;
    ubyte colour_primaries;
    ubyte transfer_characteristics;
    ubyte matrix_coefficients;
    uint num_units_in_tick;
    uint time_scale;
    ubyte max_num_reorder_frames;
    ubyte max_dec_frame_buffering;
    ubyte chroma_sample_loc_type_top_field;
    ubyte chroma_sample_loc_type_bottom_field;
    uint reserved1;
    const(StdVideoH264HrdParameters)* pHrdParameters;
}
struct StdVideoH264SpsFlags {
    mixin(bitfields!(
        uint, "constraint_set0_flag", 1,
        uint, "constraint_set1_flag", 1,
        uint, "constraint_set2_flag", 1,
        uint, "constraint_set3_flag", 1,
        uint, "constraint_set4_flag", 1,
        uint, "constraint_set5_flag", 1,
        uint, "direct_8x8_inference_flag", 1,
        uint, "mb_adaptive_frame_field_flag", 1,
        uint, "frame_mbs_only_flag", 1,
        uint, "delta_pic_order_always_zero_flag", 1,
        uint, "separate_colour_plane_flag", 1,
        uint, "gaps_in_frame_num_value_allowed_flag", 1,
        uint, "qpprime_y_zero_transform_bypass_flag", 1,
        uint, "frame_cropping_flag", 1,
        uint, "seq_scaling_matrix_present_flag", 1,
        uint, "vui_parameters_present_flag", 1,
        uint, "", 16
    ));
}
struct StdVideoH264ScalingLists {
    ushort scaling_list_present_mask;
    ushort use_default_scaling_matrix_mask;
    ubyte[STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS][STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS] ScalingList4x4;
    ubyte[STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS][STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS] ScalingList8x8;
}
struct StdVideoH264SequenceParameterSet {
    StdVideoH264SpsFlags flags;
    StdVideoH264ProfileIdc profile_idc;
    StdVideoH264LevelIdc level_idc;
    StdVideoH264ChromaFormatIdc chroma_format_idc;
    ubyte seq_parameter_set_id;
    ubyte bit_depth_luma_minus8;
    ubyte bit_depth_chroma_minus8;
    ubyte log2_max_frame_num_minus4;
    StdVideoH264PocType pic_order_cnt_type;
    int offset_for_non_ref_pic;
    int offset_for_top_to_bottom_field;
    ubyte log2_max_pic_order_cnt_lsb_minus4;
    ubyte num_ref_frames_in_pic_order_cnt_cycle;
    ubyte max_num_ref_frames;
    ubyte reserved1;
    uint pic_width_in_mbs_minus1;
    uint pic_height_in_map_units_minus1;
    uint frame_crop_left_offset;
    uint frame_crop_right_offset;
    uint frame_crop_top_offset;
    uint frame_crop_bottom_offset;
    uint reserved2;
    const(int)* pOffsetForRefFrame;
    const(StdVideoH264ScalingLists)* pScalingLists;
    const(StdVideoH264SequenceParameterSetVui)* pSequenceParameterSetVui;
}
struct StdVideoH264PpsFlags {
    mixin(bitfields!(
        uint, "transform_8x8_mode_flag", 1,
        uint, "redundant_pic_cnt_present_flag", 1,
        uint, "constrained_intra_pred_flag", 1,
        uint, "deblocking_filter_control_present_flag", 1,
        uint, "weighted_pred_flag", 1,
        uint, "bottom_field_pic_order_in_frame_present_flag", 1,
        uint, "entropy_coding_mode_flag", 1,
        uint, "pic_scaling_matrix_present_flag", 1,
        uint, "", 24
    ));
}
struct StdVideoH264PictureParameterSet {
    StdVideoH264PpsFlags flags;
    ubyte seq_parameter_set_id;
    ubyte pic_parameter_set_id;
    ubyte num_ref_idx_l0_default_active_minus1;
    ubyte num_ref_idx_l1_default_active_minus1;
    StdVideoH264WeightedBipredIdc weighted_bipred_idc;
    byte pic_init_qp_minus26;
    byte pic_init_qs_minus26;
    byte chroma_qp_index_offset;
    byte second_chroma_qp_index_offset;
    const(StdVideoH264ScalingLists)* pScalingLists;
}

// vulkan_video_codec_h264std_decode
enum VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE = 2;
enum VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h264_decode";
enum StdVideoDecodeH264FieldOrderCount {
    STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_TOP = 0,
    STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_BOTTOM = 1,
    STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_INVALID = 0x7FFFFFFF,
}
struct StdVideoDecodeH264PictureInfoFlags {
    mixin(bitfields!(
        uint, "field_pic_flag", 1,
        uint, "is_intra", 1,
        uint, "IdrPicFlag", 1,
        uint, "bottom_field_flag", 1,
        uint, "is_reference", 1,
        uint, "complementary_field_pair", 1,
        uint, "", 26
    ));
}
struct StdVideoDecodeH264PictureInfo {
    StdVideoDecodeH264PictureInfoFlags flags;
    ubyte seq_parameter_set_id;
    ubyte pic_parameter_set_id;
    ubyte reserved1;
    ubyte reserved2;
    ushort frame_num;
    ushort idr_pic_id;
    int[STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE] PicOrderCnt;
}
struct StdVideoDecodeH264ReferenceInfoFlags {
    mixin(bitfields!(
        uint, "top_field_flag", 1,
        uint, "bottom_field_flag", 1,
        uint, "used_for_long_term_reference", 1,
        uint, "is_non_existing", 1,
        uint, "", 28
    ));
}
struct StdVideoDecodeH264ReferenceInfo {
    StdVideoDecodeH264ReferenceInfoFlags flags;
    ushort FrameNum;
    ushort reserved;
    int[STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE] PicOrderCnt;
}

// vulkan_video_codec_h264std_encode
enum VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h264_encode";
struct StdVideoEncodeH264WeightTableFlags {
    uint luma_weight_l0_flag;
    uint chroma_weight_l0_flag;
    uint luma_weight_l1_flag;
    uint chroma_weight_l1_flag;
}
struct StdVideoEncodeH264WeightTable {
    StdVideoEncodeH264WeightTableFlags flags;
    ubyte luma_log2_weight_denom;
    ubyte chroma_log2_weight_denom;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF] luma_weight_l0;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF] luma_offset_l0;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF][STD_VIDEO_H264_MAX_CHROMA_PLANES] chroma_weight_l0;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF][STD_VIDEO_H264_MAX_CHROMA_PLANES] chroma_offset_l0;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF] luma_weight_l1;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF] luma_offset_l1;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF][STD_VIDEO_H264_MAX_CHROMA_PLANES] chroma_weight_l1;
    byte[STD_VIDEO_H264_MAX_NUM_LIST_REF][STD_VIDEO_H264_MAX_CHROMA_PLANES] chroma_offset_l1;
}
struct StdVideoEncodeH264SliceHeaderFlags {
    mixin(bitfields!(
        uint, "direct_spatial_mv_pred_flag", 1,
        uint, "num_ref_idx_active_override_flag", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoEncodeH264PictureInfoFlags {
    mixin(bitfields!(
        uint, "IdrPicFlag", 1,
        uint, "is_reference", 1,
        uint, "no_output_of_prior_pics_flag", 1,
        uint, "long_term_reference_flag", 1,
        uint, "adaptive_ref_pic_marking_mode_flag", 1,
        uint, "reserved", 27
    ));
}
struct StdVideoEncodeH264ReferenceInfoFlags {
    mixin(bitfields!(
        uint, "used_for_long_term_reference", 1,
        uint, "reserved", 31
    ));
}
struct StdVideoEncodeH264ReferenceListsInfoFlags {
    mixin(bitfields!(
        uint, "ref_pic_list_modification_flag_l0", 1,
        uint, "ref_pic_list_modification_flag_l1", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoEncodeH264RefListModEntry {
    StdVideoH264ModificationOfPicNumsIdc modification_of_pic_nums_idc;
    ushort abs_diff_pic_num_minus1;
    ushort long_term_pic_num;
}
struct StdVideoEncodeH264RefPicMarkingEntry {
    StdVideoH264MemMgmtControlOp memory_management_control_operation;
    ushort difference_of_pic_nums_minus1;
    ushort long_term_pic_num;
    ushort long_term_frame_idx;
    ushort max_long_term_frame_idx_plus1;
}
struct StdVideoEncodeH264ReferenceListsInfo {
    StdVideoEncodeH264ReferenceListsInfoFlags flags;
    ubyte num_ref_idx_l0_active_minus1;
    ubyte num_ref_idx_l1_active_minus1;
    ubyte[STD_VIDEO_H264_MAX_NUM_LIST_REF] RefPicList0;
    ubyte[STD_VIDEO_H264_MAX_NUM_LIST_REF] RefPicList1;
    ubyte refList0ModOpCount;
    ubyte refList1ModOpCount;
    ubyte refPicMarkingOpCount;
    ubyte[7] reserved1;
    const(StdVideoEncodeH264RefListModEntry)* pRefList0ModOperations;
    const(StdVideoEncodeH264RefListModEntry)* pRefList1ModOperations;
    const(StdVideoEncodeH264RefPicMarkingEntry)* pRefPicMarkingOperations;
}
struct StdVideoEncodeH264PictureInfo {
    StdVideoEncodeH264PictureInfoFlags flags;
    ubyte seq_parameter_set_id;
    ubyte pic_parameter_set_id;
    ushort idr_pic_id;
    StdVideoH264PictureType primary_pic_type;
    uint frame_num;
    int PicOrderCnt;
    ubyte temporal_id;
    ubyte[3] reserved1;
    const(StdVideoEncodeH264ReferenceListsInfo)* pRefLists;
}
struct StdVideoEncodeH264ReferenceInfo {
    StdVideoEncodeH264ReferenceInfoFlags flags;
    StdVideoH264PictureType primary_pic_type;
    uint FrameNum;
    int PicOrderCnt;
    ushort long_term_pic_num;
    ushort long_term_frame_idx;
    ubyte temporal_id;
}
struct StdVideoEncodeH264SliceHeader {
    StdVideoEncodeH264SliceHeaderFlags flags;
    uint first_mb_in_slice;
    StdVideoH264SliceType slice_type;
    byte slice_alpha_c0_offset_div2;
    byte slice_beta_offset_div2;
    byte slice_qp_delta;
    ubyte reserved1;
    StdVideoH264CabacInitIdc cabac_init_idc;
    StdVideoH264DisableDeblockingFilterIdc disable_deblocking_filter_idc;
    const(StdVideoEncodeH264WeightTable)* pWeightTable;
}

// vulkan_video_codec_h265std
enum STD_VIDEO_H265_SUBLAYERS_LIST_SIZE = 7;
enum STD_VIDEO_H265_CPB_CNT_LIST_SIZE = 32;
enum STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS = 6;
enum STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS = 16;
enum STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS = 6;
enum STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS = 64;
enum STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS = 6;
enum STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS = 64;
enum STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS = 2;
enum STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS = 64;
enum STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE = 3;
enum STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE = 128;
enum STD_VIDEO_H265_MAX_DPB_SIZE = 16;
enum STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS = 32;
enum STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE = 6;
enum STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE = 19;
enum STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE = 21;
enum STD_VIDEO_H265_MAX_NUM_LIST_REF = 15;
enum STD_VIDEO_H265_MAX_CHROMA_PLANES = 2;
enum STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS = 64;
enum STD_VIDEO_H265_MAX_LONG_TERM_PICS = 16;
enum STD_VIDEO_H265_MAX_DELTA_POC = 48;
enum STD_VIDEO_H265_NO_REFERENCE_PICTURE = 0xFF;
enum StdVideoH265ChromaFormatIdc {
    STD_VIDEO_H265_CHROMA_FORMAT_IDC_MONOCHROME = 0,
    STD_VIDEO_H265_CHROMA_FORMAT_IDC_420 = 1,
    STD_VIDEO_H265_CHROMA_FORMAT_IDC_422 = 2,
    STD_VIDEO_H265_CHROMA_FORMAT_IDC_444 = 3,
    STD_VIDEO_H265_CHROMA_FORMAT_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH265ProfileIdc {
    STD_VIDEO_H265_PROFILE_IDC_MAIN = 1,
    STD_VIDEO_H265_PROFILE_IDC_MAIN_10 = 2,
    STD_VIDEO_H265_PROFILE_IDC_MAIN_STILL_PICTURE = 3,
    STD_VIDEO_H265_PROFILE_IDC_FORMAT_RANGE_EXTENSIONS = 4,
    STD_VIDEO_H265_PROFILE_IDC_SCC_EXTENSIONS = 9,
    STD_VIDEO_H265_PROFILE_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH265LevelIdc {
    STD_VIDEO_H265_LEVEL_IDC_1_0 = 0,
    STD_VIDEO_H265_LEVEL_IDC_2_0 = 1,
    STD_VIDEO_H265_LEVEL_IDC_2_1 = 2,
    STD_VIDEO_H265_LEVEL_IDC_3_0 = 3,
    STD_VIDEO_H265_LEVEL_IDC_3_1 = 4,
    STD_VIDEO_H265_LEVEL_IDC_4_0 = 5,
    STD_VIDEO_H265_LEVEL_IDC_4_1 = 6,
    STD_VIDEO_H265_LEVEL_IDC_5_0 = 7,
    STD_VIDEO_H265_LEVEL_IDC_5_1 = 8,
    STD_VIDEO_H265_LEVEL_IDC_5_2 = 9,
    STD_VIDEO_H265_LEVEL_IDC_6_0 = 10,
    STD_VIDEO_H265_LEVEL_IDC_6_1 = 11,
    STD_VIDEO_H265_LEVEL_IDC_6_2 = 12,
    STD_VIDEO_H265_LEVEL_IDC_INVALID = 0x7FFFFFFF,
}
enum StdVideoH265SliceType {
    STD_VIDEO_H265_SLICE_TYPE_B = 0,
    STD_VIDEO_H265_SLICE_TYPE_P = 1,
    STD_VIDEO_H265_SLICE_TYPE_I = 2,
    STD_VIDEO_H265_SLICE_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoH265PictureType {
    STD_VIDEO_H265_PICTURE_TYPE_P = 0,
    STD_VIDEO_H265_PICTURE_TYPE_B = 1,
    STD_VIDEO_H265_PICTURE_TYPE_I = 2,
    STD_VIDEO_H265_PICTURE_TYPE_IDR = 3,
    STD_VIDEO_H265_PICTURE_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoH265AspectRatioIdc {
    STD_VIDEO_H265_ASPECT_RATIO_IDC_UNSPECIFIED = 0,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_SQUARE = 1,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_12_11 = 2,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_10_11 = 3,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_16_11 = 4,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_40_33 = 5,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_24_11 = 6,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_20_11 = 7,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_32_11 = 8,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_80_33 = 9,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_18_11 = 10,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_15_11 = 11,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_64_33 = 12,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_160_99 = 13,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_4_3 = 14,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_3_2 = 15,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_2_1 = 16,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_EXTENDED_SAR = 255,
    STD_VIDEO_H265_ASPECT_RATIO_IDC_INVALID = 0x7FFFFFFF,
}
struct StdVideoH265DecPicBufMgr {
    uint[STD_VIDEO_H265_SUBLAYERS_LIST_SIZE] max_latency_increase_plus1;
    ubyte[STD_VIDEO_H265_SUBLAYERS_LIST_SIZE] max_dec_pic_buffering_minus1;
    ubyte[STD_VIDEO_H265_SUBLAYERS_LIST_SIZE] max_num_reorder_pics;
}
struct StdVideoH265SubLayerHrdParameters {
    uint[STD_VIDEO_H265_CPB_CNT_LIST_SIZE] bit_rate_value_minus1;
    uint[STD_VIDEO_H265_CPB_CNT_LIST_SIZE] cpb_size_value_minus1;
    uint[STD_VIDEO_H265_CPB_CNT_LIST_SIZE] cpb_size_du_value_minus1;
    uint[STD_VIDEO_H265_CPB_CNT_LIST_SIZE] bit_rate_du_value_minus1;
    uint cbr_flag;
}
struct StdVideoH265HrdFlags {
    mixin(bitfields!(
        uint, "nal_hrd_parameters_present_flag", 1,
        uint, "vcl_hrd_parameters_present_flag", 1,
        uint, "sub_pic_hrd_params_present_flag", 1,
        uint, "sub_pic_cpb_params_in_pic_timing_sei_flag", 1,
        uint, "fixed_pic_rate_general_flag", 8,
        uint, "fixed_pic_rate_within_cvs_flag", 8,
        uint, "low_delay_hrd_flag", 8,
        uint, "", 4
    ));
}
struct StdVideoH265HrdParameters {
    StdVideoH265HrdFlags flags;
    ubyte tick_divisor_minus2;
    ubyte du_cpb_removal_delay_increment_length_minus1;
    ubyte dpb_output_delay_du_length_minus1;
    ubyte bit_rate_scale;
    ubyte cpb_size_scale;
    ubyte cpb_size_du_scale;
    ubyte initial_cpb_removal_delay_length_minus1;
    ubyte au_cpb_removal_delay_length_minus1;
    ubyte dpb_output_delay_length_minus1;
    ubyte[STD_VIDEO_H265_SUBLAYERS_LIST_SIZE] cpb_cnt_minus1;
    ushort[STD_VIDEO_H265_SUBLAYERS_LIST_SIZE] elemental_duration_in_tc_minus1;
    ushort[3] reserved;
    const(StdVideoH265SubLayerHrdParameters)* pSubLayerHrdParametersNal;
    const(StdVideoH265SubLayerHrdParameters)* pSubLayerHrdParametersVcl;
}
struct StdVideoH265VpsFlags {
    mixin(bitfields!(
        uint, "vps_temporal_id_nesting_flag", 1,
        uint, "vps_sub_layer_ordering_info_present_flag", 1,
        uint, "vps_timing_info_present_flag", 1,
        uint, "vps_poc_proportional_to_timing_flag", 1,
        uint, "", 28
    ));
}
struct StdVideoH265ProfileTierLevelFlags {
    mixin(bitfields!(
        uint, "general_tier_flag", 1,
        uint, "general_progressive_source_flag", 1,
        uint, "general_interlaced_source_flag", 1,
        uint, "general_non_packed_constraint_flag", 1,
        uint, "general_frame_only_constraint_flag", 1,
        uint, "", 27
    ));
}
struct StdVideoH265ProfileTierLevel {
    StdVideoH265ProfileTierLevelFlags flags;
    StdVideoH265ProfileIdc general_profile_idc;
    StdVideoH265LevelIdc general_level_idc;
}
struct StdVideoH265VideoParameterSet {
    StdVideoH265VpsFlags flags;
    ubyte vps_video_parameter_set_id;
    ubyte vps_max_sub_layers_minus1;
    ubyte reserved1;
    ubyte reserved2;
    uint vps_num_units_in_tick;
    uint vps_time_scale;
    uint vps_num_ticks_poc_diff_one_minus1;
    uint reserved3;
    const(StdVideoH265DecPicBufMgr)* pDecPicBufMgr;
    const(StdVideoH265HrdParameters)* pHrdParameters;
    const(StdVideoH265ProfileTierLevel)* pProfileTierLevel;
}
struct StdVideoH265ScalingLists {
    ubyte[STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS][STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS] ScalingList4x4;
    ubyte[STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS][STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS] ScalingList8x8;
    ubyte[STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS][STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS] ScalingList16x16;
    ubyte[STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS][STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS] ScalingList32x32;
    ubyte[STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS] ScalingListDCCoef16x16;
    ubyte[STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS] ScalingListDCCoef32x32;
}
struct StdVideoH265SpsVuiFlags {
    mixin(bitfields!(
        uint, "aspect_ratio_info_present_flag", 1,
        uint, "overscan_info_present_flag", 1,
        uint, "overscan_appropriate_flag", 1,
        uint, "video_signal_type_present_flag", 1,
        uint, "video_full_range_flag", 1,
        uint, "colour_description_present_flag", 1,
        uint, "chroma_loc_info_present_flag", 1,
        uint, "neutral_chroma_indication_flag", 1,
        uint, "field_seq_flag", 1,
        uint, "frame_field_info_present_flag", 1,
        uint, "default_display_window_flag", 1,
        uint, "vui_timing_info_present_flag", 1,
        uint, "vui_poc_proportional_to_timing_flag", 1,
        uint, "vui_hrd_parameters_present_flag", 1,
        uint, "bitstream_restriction_flag", 1,
        uint, "tiles_fixed_structure_flag", 1,
        uint, "motion_vectors_over_pic_boundaries_flag", 1,
        uint, "restricted_ref_pic_lists_flag", 1,
        uint, "", 14
    ));
}
struct StdVideoH265SequenceParameterSetVui {
    StdVideoH265SpsVuiFlags flags;
    StdVideoH265AspectRatioIdc aspect_ratio_idc;
    ushort sar_width;
    ushort sar_height;
    ubyte video_format;
    ubyte colour_primaries;
    ubyte transfer_characteristics;
    ubyte matrix_coeffs;
    ubyte chroma_sample_loc_type_top_field;
    ubyte chroma_sample_loc_type_bottom_field;
    ubyte reserved1;
    ubyte reserved2;
    ushort def_disp_win_left_offset;
    ushort def_disp_win_right_offset;
    ushort def_disp_win_top_offset;
    ushort def_disp_win_bottom_offset;
    uint vui_num_units_in_tick;
    uint vui_time_scale;
    uint vui_num_ticks_poc_diff_one_minus1;
    ushort min_spatial_segmentation_idc;
    ushort reserved3;
    ubyte max_bytes_per_pic_denom;
    ubyte max_bits_per_min_cu_denom;
    ubyte log2_max_mv_length_horizontal;
    ubyte log2_max_mv_length_vertical;
    const(StdVideoH265HrdParameters)* pHrdParameters;
}
struct StdVideoH265PredictorPaletteEntries {
    ushort[STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE][STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE] PredictorPaletteEntries;
}
struct StdVideoH265SpsFlags {
    mixin(bitfields!(
        uint, "sps_temporal_id_nesting_flag", 1,
        uint, "separate_colour_plane_flag", 1,
        uint, "conformance_window_flag", 1,
        uint, "sps_sub_layer_ordering_info_present_flag", 1,
        uint, "scaling_list_enabled_flag", 1,
        uint, "sps_scaling_list_data_present_flag", 1,
        uint, "amp_enabled_flag", 1,
        uint, "sample_adaptive_offset_enabled_flag", 1,
        uint, "pcm_enabled_flag", 1,
        uint, "pcm_loop_filter_disabled_flag", 1,
        uint, "long_term_ref_pics_present_flag", 1,
        uint, "sps_temporal_mvp_enabled_flag", 1,
        uint, "strong_intra_smoothing_enabled_flag", 1,
        uint, "vui_parameters_present_flag", 1,
        uint, "sps_extension_present_flag", 1,
        uint, "sps_range_extension_flag", 1,
        uint, "transform_skip_rotation_enabled_flag", 1,
        uint, "transform_skip_context_enabled_flag", 1,
        uint, "implicit_rdpcm_enabled_flag", 1,
        uint, "explicit_rdpcm_enabled_flag", 1,
        uint, "extended_precision_processing_flag", 1,
        uint, "intra_smoothing_disabled_flag", 1,
        uint, "high_precision_offsets_enabled_flag", 1,
        uint, "persistent_rice_adaptation_enabled_flag", 1,
        uint, "cabac_bypass_alignment_enabled_flag", 1,
        uint, "sps_scc_extension_flag", 1,
        uint, "sps_curr_pic_ref_enabled_flag", 1,
        uint, "palette_mode_enabled_flag", 1,
        uint, "sps_palette_predictor_initializers_present_flag", 1,
        uint, "intra_boundary_filtering_disabled_flag", 1,
        uint, "", 2
    ));
}
struct StdVideoH265ShortTermRefPicSetFlags {
    mixin(bitfields!(
        uint, "inter_ref_pic_set_prediction_flag", 1,
        uint, "delta_rps_sign", 1,
        uint, "", 30
    ));
}
struct StdVideoH265ShortTermRefPicSet {
    StdVideoH265ShortTermRefPicSetFlags flags;
    uint delta_idx_minus1;
    ushort use_delta_flag;
    ushort abs_delta_rps_minus1;
    ushort used_by_curr_pic_flag;
    ushort used_by_curr_pic_s0_flag;
    ushort used_by_curr_pic_s1_flag;
    ushort reserved1;
    ubyte reserved2;
    ubyte reserved3;
    ubyte num_negative_pics;
    ubyte num_positive_pics;
    ushort[STD_VIDEO_H265_MAX_DPB_SIZE] delta_poc_s0_minus1;
    ushort[STD_VIDEO_H265_MAX_DPB_SIZE] delta_poc_s1_minus1;
}
struct StdVideoH265LongTermRefPicsSps {
    uint used_by_curr_pic_lt_sps_flag;
    uint[STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS] lt_ref_pic_poc_lsb_sps;
}
struct StdVideoH265SequenceParameterSet {
    StdVideoH265SpsFlags flags;
    StdVideoH265ChromaFormatIdc chroma_format_idc;
    uint pic_width_in_luma_samples;
    uint pic_height_in_luma_samples;
    ubyte sps_video_parameter_set_id;
    ubyte sps_max_sub_layers_minus1;
    ubyte sps_seq_parameter_set_id;
    ubyte bit_depth_luma_minus8;
    ubyte bit_depth_chroma_minus8;
    ubyte log2_max_pic_order_cnt_lsb_minus4;
    ubyte log2_min_luma_coding_block_size_minus3;
    ubyte log2_diff_max_min_luma_coding_block_size;
    ubyte log2_min_luma_transform_block_size_minus2;
    ubyte log2_diff_max_min_luma_transform_block_size;
    ubyte max_transform_hierarchy_depth_inter;
    ubyte max_transform_hierarchy_depth_intra;
    ubyte num_short_term_ref_pic_sets;
    ubyte num_long_term_ref_pics_sps;
    ubyte pcm_sample_bit_depth_luma_minus1;
    ubyte pcm_sample_bit_depth_chroma_minus1;
    ubyte log2_min_pcm_luma_coding_block_size_minus3;
    ubyte log2_diff_max_min_pcm_luma_coding_block_size;
    ubyte reserved1;
    ubyte reserved2;
    ubyte palette_max_size;
    ubyte delta_palette_max_predictor_size;
    ubyte motion_vector_resolution_control_idc;
    ubyte sps_num_palette_predictor_initializers_minus1;
    uint conf_win_left_offset;
    uint conf_win_right_offset;
    uint conf_win_top_offset;
    uint conf_win_bottom_offset;
    const(StdVideoH265ProfileTierLevel)* pProfileTierLevel;
    const(StdVideoH265DecPicBufMgr)* pDecPicBufMgr;
    const(StdVideoH265ScalingLists)* pScalingLists;
    const(StdVideoH265ShortTermRefPicSet)* pShortTermRefPicSet;
    const(StdVideoH265LongTermRefPicsSps)* pLongTermRefPicsSps;
    const(StdVideoH265SequenceParameterSetVui)* pSequenceParameterSetVui;
    const(StdVideoH265PredictorPaletteEntries)* pPredictorPaletteEntries;
}
struct StdVideoH265PpsFlags {
    mixin(bitfields!(
        uint, "dependent_slice_segments_enabled_flag", 1,
        uint, "output_flag_present_flag", 1,
        uint, "sign_data_hiding_enabled_flag", 1,
        uint, "cabac_init_present_flag", 1,
        uint, "constrained_intra_pred_flag", 1,
        uint, "transform_skip_enabled_flag", 1,
        uint, "cu_qp_delta_enabled_flag", 1,
        uint, "pps_slice_chroma_qp_offsets_present_flag", 1,
        uint, "weighted_pred_flag", 1,
        uint, "weighted_bipred_flag", 1,
        uint, "transquant_bypass_enabled_flag", 1,
        uint, "tiles_enabled_flag", 1,
        uint, "entropy_coding_sync_enabled_flag", 1,
        uint, "uniform_spacing_flag", 1,
        uint, "loop_filter_across_tiles_enabled_flag", 1,
        uint, "pps_loop_filter_across_slices_enabled_flag", 1,
        uint, "deblocking_filter_control_present_flag", 1,
        uint, "deblocking_filter_override_enabled_flag", 1,
        uint, "pps_deblocking_filter_disabled_flag", 1,
        uint, "pps_scaling_list_data_present_flag", 1,
        uint, "lists_modification_present_flag", 1,
        uint, "slice_segment_header_extension_present_flag", 1,
        uint, "pps_extension_present_flag", 1,
        uint, "cross_component_prediction_enabled_flag", 1,
        uint, "chroma_qp_offset_list_enabled_flag", 1,
        uint, "pps_curr_pic_ref_enabled_flag", 1,
        uint, "residual_adaptive_colour_transform_enabled_flag", 1,
        uint, "pps_slice_act_qp_offsets_present_flag", 1,
        uint, "pps_palette_predictor_initializers_present_flag", 1,
        uint, "monochrome_palette_flag", 1,
        uint, "pps_range_extension_flag", 1,
        uint, "", 1
    ));
}
struct StdVideoH265PictureParameterSet {
    StdVideoH265PpsFlags flags;
    ubyte pps_pic_parameter_set_id;
    ubyte pps_seq_parameter_set_id;
    ubyte sps_video_parameter_set_id;
    ubyte num_extra_slice_header_bits;
    ubyte num_ref_idx_l0_default_active_minus1;
    ubyte num_ref_idx_l1_default_active_minus1;
    byte init_qp_minus26;
    ubyte diff_cu_qp_delta_depth;
    byte pps_cb_qp_offset;
    byte pps_cr_qp_offset;
    byte pps_beta_offset_div2;
    byte pps_tc_offset_div2;
    ubyte log2_parallel_merge_level_minus2;
    ubyte log2_max_transform_skip_block_size_minus2;
    ubyte diff_cu_chroma_qp_offset_depth;
    ubyte chroma_qp_offset_list_len_minus1;
    byte[STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE] cb_qp_offset_list;
    byte[STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE] cr_qp_offset_list;
    ubyte log2_sao_offset_scale_luma;
    ubyte log2_sao_offset_scale_chroma;
    byte pps_act_y_qp_offset_plus5;
    byte pps_act_cb_qp_offset_plus5;
    byte pps_act_cr_qp_offset_plus3;
    ubyte pps_num_palette_predictor_initializers;
    ubyte luma_bit_depth_entry_minus8;
    ubyte chroma_bit_depth_entry_minus8;
    ubyte num_tile_columns_minus1;
    ubyte num_tile_rows_minus1;
    ubyte reserved1;
    ubyte reserved2;
    ushort[STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE] column_width_minus1;
    ushort[STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE] row_height_minus1;
    uint reserved3;
    const(StdVideoH265ScalingLists)* pScalingLists;
    const(StdVideoH265PredictorPaletteEntries)* pPredictorPaletteEntries;
}

// vulkan_video_codec_h265std_decode
enum VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE = 8;
enum VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h265_decode";
struct StdVideoDecodeH265PictureInfoFlags {
    mixin(bitfields!(
        uint, "IrapPicFlag", 1,
        uint, "IdrPicFlag", 1,
        uint, "IsReference", 1,
        uint, "short_term_ref_pic_set_sps_flag", 1,
        uint, "", 28
    ));
}
struct StdVideoDecodeH265PictureInfo {
    StdVideoDecodeH265PictureInfoFlags flags;
    ubyte sps_video_parameter_set_id;
    ubyte pps_seq_parameter_set_id;
    ubyte pps_pic_parameter_set_id;
    ubyte NumDeltaPocsOfRefRpsIdx;
    int PicOrderCntVal;
    ushort NumBitsForSTRefPicSetInSlice;
    ushort reserved;
    ubyte[STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE] RefPicSetStCurrBefore;
    ubyte[STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE] RefPicSetStCurrAfter;
    ubyte[STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE] RefPicSetLtCurr;
}
struct StdVideoDecodeH265ReferenceInfoFlags {
    mixin(bitfields!(
        uint, "used_for_long_term_reference", 1,
        uint, "unused_for_reference", 1,
        uint, "", 30
    ));
}
struct StdVideoDecodeH265ReferenceInfo {
    StdVideoDecodeH265ReferenceInfoFlags flags;
    int PicOrderCntVal;
}

// vulkan_video_codec_h265std_encode
enum VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h265_encode";
struct StdVideoEncodeH265WeightTableFlags {
    ushort luma_weight_l0_flag;
    ushort chroma_weight_l0_flag;
    ushort luma_weight_l1_flag;
    ushort chroma_weight_l1_flag;
}
struct StdVideoEncodeH265WeightTable {
    StdVideoEncodeH265WeightTableFlags flags;
    ubyte luma_log2_weight_denom;
    byte delta_chroma_log2_weight_denom;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF] delta_luma_weight_l0;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF] luma_offset_l0;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF][STD_VIDEO_H265_MAX_CHROMA_PLANES] delta_chroma_weight_l0;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF][STD_VIDEO_H265_MAX_CHROMA_PLANES] delta_chroma_offset_l0;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF] delta_luma_weight_l1;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF] luma_offset_l1;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF][STD_VIDEO_H265_MAX_CHROMA_PLANES] delta_chroma_weight_l1;
    byte[STD_VIDEO_H265_MAX_NUM_LIST_REF][STD_VIDEO_H265_MAX_CHROMA_PLANES] delta_chroma_offset_l1;
}
struct StdVideoEncodeH265SliceSegmentHeaderFlags {
    mixin(bitfields!(
        uint, "first_slice_segment_in_pic_flag", 1,
        uint, "dependent_slice_segment_flag", 1,
        uint, "slice_sao_luma_flag", 1,
        uint, "slice_sao_chroma_flag", 1,
        uint, "num_ref_idx_active_override_flag", 1,
        uint, "mvd_l1_zero_flag", 1,
        uint, "cabac_init_flag", 1,
        uint, "cu_chroma_qp_offset_enabled_flag", 1,
        uint, "deblocking_filter_override_flag", 1,
        uint, "slice_deblocking_filter_disabled_flag", 1,
        uint, "collocated_from_l0_flag", 1,
        uint, "slice_loop_filter_across_slices_enabled_flag", 1,
        uint, "reserved", 20
    ));
}
struct StdVideoEncodeH265SliceSegmentHeader {
    StdVideoEncodeH265SliceSegmentHeaderFlags flags;
    StdVideoH265SliceType slice_type;
    uint slice_segment_address;
    ubyte collocated_ref_idx;
    ubyte MaxNumMergeCand;
    byte slice_cb_qp_offset;
    byte slice_cr_qp_offset;
    byte slice_beta_offset_div2;
    byte slice_tc_offset_div2;
    byte slice_act_y_qp_offset;
    byte slice_act_cb_qp_offset;
    byte slice_act_cr_qp_offset;
    byte slice_qp_delta;
    ushort reserved1;
    const(StdVideoEncodeH265WeightTable)* pWeightTable;
}
struct StdVideoEncodeH265ReferenceListsInfoFlags {
    mixin(bitfields!(
        uint, "ref_pic_list_modification_flag_l0", 1,
        uint, "ref_pic_list_modification_flag_l1", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoEncodeH265ReferenceListsInfo {
    StdVideoEncodeH265ReferenceListsInfoFlags flags;
    ubyte num_ref_idx_l0_active_minus1;
    ubyte num_ref_idx_l1_active_minus1;
    ubyte[STD_VIDEO_H265_MAX_NUM_LIST_REF] RefPicList0;
    ubyte[STD_VIDEO_H265_MAX_NUM_LIST_REF] RefPicList1;
    ubyte[STD_VIDEO_H265_MAX_NUM_LIST_REF] list_entry_l0;
    ubyte[STD_VIDEO_H265_MAX_NUM_LIST_REF] list_entry_l1;
}
struct StdVideoEncodeH265PictureInfoFlags {
    mixin(bitfields!(
        uint, "is_reference", 1,
        uint, "IrapPicFlag", 1,
        uint, "used_for_long_term_reference", 1,
        uint, "discardable_flag", 1,
        uint, "cross_layer_bla_flag", 1,
        uint, "pic_output_flag", 1,
        uint, "no_output_of_prior_pics_flag", 1,
        uint, "short_term_ref_pic_set_sps_flag", 1,
        uint, "slice_temporal_mvp_enabled_flag", 1,
        uint, "reserved", 23
    ));
}
struct StdVideoEncodeH265LongTermRefPics {
    ubyte num_long_term_sps;
    ubyte num_long_term_pics;
    ubyte[STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS] lt_idx_sps;
    ubyte[STD_VIDEO_H265_MAX_LONG_TERM_PICS] poc_lsb_lt;
    ushort used_by_curr_pic_lt_flag;
    ubyte[STD_VIDEO_H265_MAX_DELTA_POC] delta_poc_msb_present_flag;
    ubyte[STD_VIDEO_H265_MAX_DELTA_POC] delta_poc_msb_cycle_lt;
}
struct StdVideoEncodeH265PictureInfo {
    StdVideoEncodeH265PictureInfoFlags flags;
    StdVideoH265PictureType pic_type;
    ubyte sps_video_parameter_set_id;
    ubyte pps_seq_parameter_set_id;
    ubyte pps_pic_parameter_set_id;
    ubyte short_term_ref_pic_set_idx;
    int PicOrderCntVal;
    ubyte TemporalId;
    ubyte[7] reserved1;
    const(StdVideoEncodeH265ReferenceListsInfo)* pRefLists;
    const(StdVideoH265ShortTermRefPicSet)* pShortTermRefPicSet;
    const(StdVideoEncodeH265LongTermRefPics)* pLongTermRefPics;
}
struct StdVideoEncodeH265ReferenceInfoFlags {
    mixin(bitfields!(
        uint, "used_for_long_term_reference", 1,
        uint, "unused_for_reference", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoEncodeH265ReferenceInfo {
    StdVideoEncodeH265ReferenceInfoFlags flags;
    StdVideoH265PictureType pic_type;
    int PicOrderCntVal;
    ubyte TemporalId;
}

// vulkan_video_codec_av1std
enum STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS = 4;
enum STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME = 8;
enum STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS = 2;
enum STD_VIDEO_AV1_MAX_SEGMENTS = 8;
enum STD_VIDEO_AV1_SEG_LVL_MAX = 8;
enum STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS = 8;
enum STD_VIDEO_AV1_MAX_NUM_PLANES = 3;
enum STD_VIDEO_AV1_NUM_REF_FRAMES = 8;
enum STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS = 6;
enum STD_VIDEO_AV1_MAX_NUM_Y_POINTS = 14;
enum STD_VIDEO_AV1_MAX_NUM_CB_POINTS = 10;
enum STD_VIDEO_AV1_MAX_NUM_CR_POINTS = 10;
enum STD_VIDEO_AV1_MAX_NUM_POS_LUMA = 24;
enum STD_VIDEO_AV1_MAX_NUM_POS_CHROMA = 25;
enum STD_VIDEO_AV1_REFS_PER_FRAME = 7;
enum STD_VIDEO_AV1_MAX_TILE_COLS = 64;
enum STD_VIDEO_AV1_MAX_TILE_ROWS = 64;
enum STD_VIDEO_AV1_PRIMARY_REF_NONE = 7;
enum STD_VIDEO_AV1_SELECT_INTEGER_MV = 2;
enum STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS = 2;
enum STD_VIDEO_AV1_SKIP_MODE_FRAMES = 2;
enum StdVideoAV1Profile {
    STD_VIDEO_AV1_PROFILE_MAIN = 0,
    STD_VIDEO_AV1_PROFILE_HIGH = 1,
    STD_VIDEO_AV1_PROFILE_PROFESSIONAL = 2,
    STD_VIDEO_AV1_PROFILE_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1Level {
    STD_VIDEO_AV1_LEVEL_2_0 = 0,
    STD_VIDEO_AV1_LEVEL_2_1 = 1,
    STD_VIDEO_AV1_LEVEL_2_2 = 2,
    STD_VIDEO_AV1_LEVEL_2_3 = 3,
    STD_VIDEO_AV1_LEVEL_3_0 = 4,
    STD_VIDEO_AV1_LEVEL_3_1 = 5,
    STD_VIDEO_AV1_LEVEL_3_2 = 6,
    STD_VIDEO_AV1_LEVEL_3_3 = 7,
    STD_VIDEO_AV1_LEVEL_4_0 = 8,
    STD_VIDEO_AV1_LEVEL_4_1 = 9,
    STD_VIDEO_AV1_LEVEL_4_2 = 10,
    STD_VIDEO_AV1_LEVEL_4_3 = 11,
    STD_VIDEO_AV1_LEVEL_5_0 = 12,
    STD_VIDEO_AV1_LEVEL_5_1 = 13,
    STD_VIDEO_AV1_LEVEL_5_2 = 14,
    STD_VIDEO_AV1_LEVEL_5_3 = 15,
    STD_VIDEO_AV1_LEVEL_6_0 = 16,
    STD_VIDEO_AV1_LEVEL_6_1 = 17,
    STD_VIDEO_AV1_LEVEL_6_2 = 18,
    STD_VIDEO_AV1_LEVEL_6_3 = 19,
    STD_VIDEO_AV1_LEVEL_7_0 = 20,
    STD_VIDEO_AV1_LEVEL_7_1 = 21,
    STD_VIDEO_AV1_LEVEL_7_2 = 22,
    STD_VIDEO_AV1_LEVEL_7_3 = 23,
    STD_VIDEO_AV1_LEVEL_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1FrameType {
    STD_VIDEO_AV1_FRAME_TYPE_KEY = 0,
    STD_VIDEO_AV1_FRAME_TYPE_INTER = 1,
    STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY = 2,
    STD_VIDEO_AV1_FRAME_TYPE_SWITCH = 3,
    STD_VIDEO_AV1_FRAME_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1ReferenceName {
    STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME = 0,
    STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME = 1,
    STD_VIDEO_AV1_REFERENCE_NAME_LAST2_FRAME = 2,
    STD_VIDEO_AV1_REFERENCE_NAME_LAST3_FRAME = 3,
    STD_VIDEO_AV1_REFERENCE_NAME_GOLDEN_FRAME = 4,
    STD_VIDEO_AV1_REFERENCE_NAME_BWDREF_FRAME = 5,
    STD_VIDEO_AV1_REFERENCE_NAME_ALTREF2_FRAME = 6,
    STD_VIDEO_AV1_REFERENCE_NAME_ALTREF_FRAME = 7,
    STD_VIDEO_AV1_REFERENCE_NAME_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1InterpolationFilter {
    STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP = 0,
    STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH = 1,
    STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP = 2,
    STD_VIDEO_AV1_INTERPOLATION_FILTER_BILINEAR = 3,
    STD_VIDEO_AV1_INTERPOLATION_FILTER_SWITCHABLE = 4,
    STD_VIDEO_AV1_INTERPOLATION_FILTER_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1TxMode {
    STD_VIDEO_AV1_TX_MODE_ONLY_4X4 = 0,
    STD_VIDEO_AV1_TX_MODE_LARGEST = 1,
    STD_VIDEO_AV1_TX_MODE_SELECT = 2,
    STD_VIDEO_AV1_TX_MODE_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1FrameRestorationType {
    STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_NONE = 0,
    STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_WIENER = 1,
    STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SGRPROJ = 2,
    STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SWITCHABLE = 3,
    STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1ColorPrimaries {
    STD_VIDEO_AV1_COLOR_PRIMARIES_BT_709 = 1,
    STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED = 2,
    STD_VIDEO_AV1_COLOR_PRIMARIES_BT_UNSPECIFIED = STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED,
    STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_M = 4,
    STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_B_G = 5,
    STD_VIDEO_AV1_COLOR_PRIMARIES_BT_601 = 6,
    STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_240 = 7,
    STD_VIDEO_AV1_COLOR_PRIMARIES_GENERIC_FILM = 8,
    STD_VIDEO_AV1_COLOR_PRIMARIES_BT_2020 = 9,
    STD_VIDEO_AV1_COLOR_PRIMARIES_XYZ = 10,
    STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_431 = 11,
    STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_432 = 12,
    STD_VIDEO_AV1_COLOR_PRIMARIES_EBU_3213 = 22,
    STD_VIDEO_AV1_COLOR_PRIMARIES_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1TransferCharacteristics {
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_0 = 0,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_709 = 1,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_UNSPECIFIED = 2,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_3 = 3,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_M = 4,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_B_G = 5,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_601 = 6,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_240 = 7,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LINEAR = 8,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100 = 9,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100_SQRT10 = 10,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_IEC_61966 = 11,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_1361 = 12,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SRGB = 13,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_10_BIT = 14,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_12_BIT = 15,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_2084 = 16,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_428 = 17,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_HLG = 18,
    STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1MatrixCoefficients {
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_IDENTITY = 0,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_709 = 1,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_UNSPECIFIED = 2,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_RESERVED_3 = 3,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_FCC = 4,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_470_B_G = 5,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_601 = 6,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_240 = 7,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_YCGCO = 8,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_NCL = 9,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_CL = 10,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_2085 = 11,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_NCL = 12,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_CL = 13,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_ICTCP = 14,
    STD_VIDEO_AV1_MATRIX_COEFFICIENTS_INVALID = 0x7FFFFFFF,
}
enum StdVideoAV1ChromaSamplePosition {
    STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_UNKNOWN = 0,
    STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_VERTICAL = 1,
    STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_COLOCATED = 2,
    STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_RESERVED = 3,
    STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_INVALID = 0x7FFFFFFF,
}
struct StdVideoAV1ColorConfigFlags {
    mixin(bitfields!(
        uint, "mono_chrome", 1,
        uint, "color_range", 1,
        uint, "separate_uv_delta_q", 1,
        uint, "color_description_present_flag", 1,
        uint, "reserved", 28
    ));
}
struct StdVideoAV1ColorConfig {
    StdVideoAV1ColorConfigFlags flags;
    ubyte BitDepth;
    ubyte subsampling_x;
    ubyte subsampling_y;
    ubyte reserved1;
    StdVideoAV1ColorPrimaries color_primaries;
    StdVideoAV1TransferCharacteristics transfer_characteristics;
    StdVideoAV1MatrixCoefficients matrix_coefficients;
    StdVideoAV1ChromaSamplePosition chroma_sample_position;
}
struct StdVideoAV1TimingInfoFlags {
    mixin(bitfields!(
        uint, "equal_picture_interval", 1,
        uint, "reserved", 31
    ));
}
struct StdVideoAV1TimingInfo {
    StdVideoAV1TimingInfoFlags flags;
    uint num_units_in_display_tick;
    uint time_scale;
    uint num_ticks_per_picture_minus_1;
}
struct StdVideoAV1LoopFilterFlags {
    mixin(bitfields!(
        uint, "loop_filter_delta_enabled", 1,
        uint, "loop_filter_delta_update", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoAV1LoopFilter {
    StdVideoAV1LoopFilterFlags flags;
    ubyte[STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS] loop_filter_level;
    ubyte loop_filter_sharpness;
    ubyte update_ref_delta;
    byte[STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME] loop_filter_ref_deltas;
    ubyte update_mode_delta;
    byte[STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS] loop_filter_mode_deltas;
}
struct StdVideoAV1QuantizationFlags {
    mixin(bitfields!(
        uint, "using_qmatrix", 1,
        uint, "diff_uv_delta", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoAV1Quantization {
    StdVideoAV1QuantizationFlags flags;
    ubyte base_q_idx;
    byte DeltaQYDc;
    byte DeltaQUDc;
    byte DeltaQUAc;
    byte DeltaQVDc;
    byte DeltaQVAc;
    ubyte qm_y;
    ubyte qm_u;
    ubyte qm_v;
}
struct StdVideoAV1Segmentation {
    ubyte[STD_VIDEO_AV1_MAX_SEGMENTS] FeatureEnabled;
    short[STD_VIDEO_AV1_MAX_SEGMENTS][STD_VIDEO_AV1_SEG_LVL_MAX] FeatureData;
}
struct StdVideoAV1TileInfoFlags {
    mixin(bitfields!(
        uint, "uniform_tile_spacing_flag", 1,
        uint, "reserved", 31
    ));
}
struct StdVideoAV1TileInfo {
    StdVideoAV1TileInfoFlags flags;
    ubyte TileCols;
    ubyte TileRows;
    ushort context_update_tile_id;
    ubyte tile_size_bytes_minus_1;
    ubyte[7] reserved1;
    const(ushort)* pMiColStarts;
    const(ushort)* pMiRowStarts;
    const(ushort)* pWidthInSbsMinus1;
    const(ushort)* pHeightInSbsMinus1;
}
struct StdVideoAV1CDEF {
    ubyte cdef_damping_minus_3;
    ubyte cdef_bits;
    ubyte[STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS] cdef_y_pri_strength;
    ubyte[STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS] cdef_y_sec_strength;
    ubyte[STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS] cdef_uv_pri_strength;
    ubyte[STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS] cdef_uv_sec_strength;
}
struct StdVideoAV1LoopRestoration {
    StdVideoAV1FrameRestorationType[STD_VIDEO_AV1_MAX_NUM_PLANES] FrameRestorationType;
    ushort[STD_VIDEO_AV1_MAX_NUM_PLANES] LoopRestorationSize;
}
struct StdVideoAV1GlobalMotion {
    ubyte[STD_VIDEO_AV1_NUM_REF_FRAMES] GmType;
    int[STD_VIDEO_AV1_NUM_REF_FRAMES][STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS] gm_params;
}
struct StdVideoAV1FilmGrainFlags {
    mixin(bitfields!(
        uint, "chroma_scaling_from_luma", 1,
        uint, "overlap_flag", 1,
        uint, "clip_to_restricted_range", 1,
        uint, "update_grain", 1,
        uint, "reserved", 28
    ));
}
struct StdVideoAV1FilmGrain {
    StdVideoAV1FilmGrainFlags flags;
    ubyte grain_scaling_minus_8;
    ubyte ar_coeff_lag;
    ubyte ar_coeff_shift_minus_6;
    ubyte grain_scale_shift;
    ushort grain_seed;
    ubyte film_grain_params_ref_idx;
    ubyte num_y_points;
    ubyte[STD_VIDEO_AV1_MAX_NUM_Y_POINTS] point_y_value;
    ubyte[STD_VIDEO_AV1_MAX_NUM_Y_POINTS] point_y_scaling;
    ubyte num_cb_points;
    ubyte[STD_VIDEO_AV1_MAX_NUM_CB_POINTS] point_cb_value;
    ubyte[STD_VIDEO_AV1_MAX_NUM_CB_POINTS] point_cb_scaling;
    ubyte num_cr_points;
    ubyte[STD_VIDEO_AV1_MAX_NUM_CR_POINTS] point_cr_value;
    ubyte[STD_VIDEO_AV1_MAX_NUM_CR_POINTS] point_cr_scaling;
    byte[STD_VIDEO_AV1_MAX_NUM_POS_LUMA] ar_coeffs_y_plus_128;
    byte[STD_VIDEO_AV1_MAX_NUM_POS_CHROMA] ar_coeffs_cb_plus_128;
    byte[STD_VIDEO_AV1_MAX_NUM_POS_CHROMA] ar_coeffs_cr_plus_128;
    ubyte cb_mult;
    ubyte cb_luma_mult;
    ushort cb_offset;
    ubyte cr_mult;
    ubyte cr_luma_mult;
    ushort cr_offset;
}
struct StdVideoAV1SequenceHeaderFlags {
    mixin(bitfields!(
        uint, "still_picture", 1,
        uint, "reduced_still_picture_header", 1,
        uint, "use_128x128_superblock", 1,
        uint, "enable_filter_intra", 1,
        uint, "enable_intra_edge_filter", 1,
        uint, "enable_interintra_compound", 1,
        uint, "enable_masked_compound", 1,
        uint, "enable_warped_motion", 1,
        uint, "enable_dual_filter", 1,
        uint, "enable_order_hint", 1,
        uint, "enable_jnt_comp", 1,
        uint, "enable_ref_frame_mvs", 1,
        uint, "frame_id_numbers_present_flag", 1,
        uint, "enable_superres", 1,
        uint, "enable_cdef", 1,
        uint, "enable_restoration", 1,
        uint, "film_grain_params_present", 1,
        uint, "timing_info_present_flag", 1,
        uint, "initial_display_delay_present_flag", 1,
        uint, "reserved", 13
    ));
}
struct StdVideoAV1SequenceHeader {
    StdVideoAV1SequenceHeaderFlags flags;
    StdVideoAV1Profile seq_profile;
    ubyte frame_width_bits_minus_1;
    ubyte frame_height_bits_minus_1;
    ushort max_frame_width_minus_1;
    ushort max_frame_height_minus_1;
    ubyte delta_frame_id_length_minus_2;
    ubyte additional_frame_id_length_minus_1;
    ubyte order_hint_bits_minus_1;
    ubyte seq_force_integer_mv;
    ubyte seq_force_screen_content_tools;
    ubyte[5] reserved1;
    const(StdVideoAV1ColorConfig)* pColorConfig;
    const(StdVideoAV1TimingInfo)* pTimingInfo;
}

// vulkan_video_codec_av1std_decode
enum VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_av1_decode";
struct StdVideoDecodeAV1PictureInfoFlags {
    mixin(bitfields!(
        uint, "error_resilient_mode", 1,
        uint, "disable_cdf_update", 1,
        uint, "use_superres", 1,
        uint, "render_and_frame_size_different", 1,
        uint, "allow_screen_content_tools", 1,
        uint, "is_filter_switchable", 1,
        uint, "force_integer_mv", 1,
        uint, "frame_size_override_flag", 1,
        uint, "buffer_removal_time_present_flag", 1,
        uint, "allow_intrabc", 1,
        uint, "frame_refs_short_signaling", 1,
        uint, "allow_high_precision_mv", 1,
        uint, "is_motion_mode_switchable", 1,
        uint, "use_ref_frame_mvs", 1,
        uint, "disable_frame_end_update_cdf", 1,
        uint, "allow_warped_motion", 1,
        uint, "reduced_tx_set", 1,
        uint, "reference_select", 1,
        uint, "skip_mode_present", 1,
        uint, "delta_q_present", 1,
        uint, "delta_lf_present", 1,
        uint, "delta_lf_multi", 1,
        uint, "segmentation_enabled", 1,
        uint, "segmentation_update_map", 1,
        uint, "segmentation_temporal_update", 1,
        uint, "segmentation_update_data", 1,
        uint, "UsesLr", 1,
        uint, "usesChromaLr", 1,
        uint, "apply_grain", 1,
        uint, "reserved", 3
    ));
}
struct StdVideoDecodeAV1PictureInfo {
    StdVideoDecodeAV1PictureInfoFlags flags;
    StdVideoAV1FrameType frame_type;
    uint current_frame_id;
    ubyte OrderHint;
    ubyte primary_ref_frame;
    ubyte refresh_frame_flags;
    ubyte reserved1;
    StdVideoAV1InterpolationFilter interpolation_filter;
    StdVideoAV1TxMode TxMode;
    ubyte delta_q_res;
    ubyte delta_lf_res;
    ubyte[STD_VIDEO_AV1_SKIP_MODE_FRAMES] SkipModeFrame;
    ubyte coded_denom;
    ubyte[3] reserved2;
    ubyte[STD_VIDEO_AV1_NUM_REF_FRAMES] OrderHints;
    uint[STD_VIDEO_AV1_NUM_REF_FRAMES] expectedFrameId;
    const(StdVideoAV1TileInfo)* pTileInfo;
    const(StdVideoAV1Quantization)* pQuantization;
    const(StdVideoAV1Segmentation)* pSegmentation;
    const(StdVideoAV1LoopFilter)* pLoopFilter;
    const(StdVideoAV1CDEF)* pCDEF;
    const(StdVideoAV1LoopRestoration)* pLoopRestoration;
    const(StdVideoAV1GlobalMotion)* pGlobalMotion;
    const(StdVideoAV1FilmGrain)* pFilmGrain;
}
struct StdVideoDecodeAV1ReferenceInfoFlags {
    mixin(bitfields!(
        uint, "disable_frame_end_update_cdf", 1,
        uint, "segmentation_enabled", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoDecodeAV1ReferenceInfo {
    StdVideoDecodeAV1ReferenceInfoFlags flags;
    ubyte frame_type;
    ubyte RefFrameSignBias;
    ubyte OrderHint;
    ubyte[STD_VIDEO_AV1_NUM_REF_FRAMES] SavedOrderHints;
}

// vulkan_video_codec_av1std_encode
enum VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_av1_encode";
struct StdVideoEncodeAV1DecoderModelInfo {
    ubyte buffer_delay_length_minus_1;
    ubyte buffer_removal_time_length_minus_1;
    ubyte frame_presentation_time_length_minus_1;
    ubyte reserved1;
    uint num_units_in_decoding_tick;
}
struct StdVideoEncodeAV1ExtensionHeader {
    ubyte temporal_id;
    ubyte spatial_id;
}
struct StdVideoEncodeAV1OperatingPointInfoFlags {
    mixin(bitfields!(
        uint, "decoder_model_present_for_this_op", 1,
        uint, "low_delay_mode_flag", 1,
        uint, "initial_display_delay_present_for_this_op", 1,
        uint, "reserved", 29
    ));
}
struct StdVideoEncodeAV1OperatingPointInfo {
    StdVideoEncodeAV1OperatingPointInfoFlags flags;
    ushort operating_point_idc;
    ubyte seq_level_idx;
    ubyte seq_tier;
    uint decoder_buffer_delay;
    uint encoder_buffer_delay;
    ubyte initial_display_delay_minus_1;
}
struct StdVideoEncodeAV1PictureInfoFlags {
    mixin(bitfields!(
        uint, "error_resilient_mode", 1,
        uint, "disable_cdf_update", 1,
        uint, "use_superres", 1,
        uint, "render_and_frame_size_different", 1,
        uint, "allow_screen_content_tools", 1,
        uint, "is_filter_switchable", 1,
        uint, "force_integer_mv", 1,
        uint, "frame_size_override_flag", 1,
        uint, "buffer_removal_time_present_flag", 1,
        uint, "allow_intrabc", 1,
        uint, "frame_refs_short_signaling", 1,
        uint, "allow_high_precision_mv", 1,
        uint, "is_motion_mode_switchable", 1,
        uint, "use_ref_frame_mvs", 1,
        uint, "disable_frame_end_update_cdf", 1,
        uint, "allow_warped_motion", 1,
        uint, "reduced_tx_set", 1,
        uint, "skip_mode_present", 1,
        uint, "delta_q_present", 1,
        uint, "delta_lf_present", 1,
        uint, "delta_lf_multi", 1,
        uint, "segmentation_enabled", 1,
        uint, "segmentation_update_map", 1,
        uint, "segmentation_temporal_update", 1,
        uint, "segmentation_update_data", 1,
        uint, "UsesLr", 1,
        uint, "usesChromaLr", 1,
        uint, "show_frame", 1,
        uint, "showable_frame", 1,
        uint, "reserved", 3
    ));
}
struct StdVideoEncodeAV1PictureInfo {
    StdVideoEncodeAV1PictureInfoFlags flags;
    StdVideoAV1FrameType frame_type;
    uint frame_presentation_time;
    uint current_frame_id;
    ubyte order_hint;
    ubyte primary_ref_frame;
    ubyte refresh_frame_flags;
    ubyte coded_denom;
    ushort render_width_minus_1;
    ushort render_height_minus_1;
    StdVideoAV1InterpolationFilter interpolation_filter;
    StdVideoAV1TxMode TxMode;
    ubyte delta_q_res;
    ubyte delta_lf_res;
    ubyte[STD_VIDEO_AV1_NUM_REF_FRAMES] ref_order_hint;
    byte[STD_VIDEO_AV1_REFS_PER_FRAME] ref_frame_idx;
    ubyte[3] reserved1;
    uint[STD_VIDEO_AV1_REFS_PER_FRAME] delta_frame_id_minus_1;
    const(StdVideoAV1TileInfo)* pTileInfo;
    const(StdVideoAV1Quantization)* pQuantization;
    const(StdVideoAV1Segmentation)* pSegmentation;
    const(StdVideoAV1LoopFilter)* pLoopFilter;
    const(StdVideoAV1CDEF)* pCDEF;
    const(StdVideoAV1LoopRestoration)* pLoopRestoration;
    const(StdVideoAV1GlobalMotion)* pGlobalMotion;
    const(StdVideoEncodeAV1ExtensionHeader)* pExtensionHeader;
    const(uint)* pBufferRemovalTimes;
}
struct StdVideoEncodeAV1ReferenceInfoFlags {
    mixin(bitfields!(
        uint, "disable_frame_end_update_cdf", 1,
        uint, "segmentation_enabled", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoEncodeAV1ReferenceInfo {
    StdVideoEncodeAV1ReferenceInfoFlags flags;
    uint RefFrameId;
    StdVideoAV1FrameType frame_type;
    ubyte OrderHint;
    ubyte[3] reserved1;
    const(StdVideoEncodeAV1ExtensionHeader)* pExtensionHeader;
}

// vulkan_video_codec_vp9std
enum STD_VIDEO_VP9_MAX_REF_FRAMES = 4;
enum STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS = 2;
enum STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS = 7;
enum STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB = 3;
enum STD_VIDEO_VP9_MAX_SEGMENTS = 8;
enum STD_VIDEO_VP9_SEG_LVL_MAX = 4;
enum STD_VIDEO_VP9_NUM_REF_FRAMES = 8;
enum STD_VIDEO_VP9_REFS_PER_FRAME = 3;
enum StdVideoVP9Profile {
    STD_VIDEO_VP9_PROFILE_0 = 0,
    STD_VIDEO_VP9_PROFILE_1 = 1,
    STD_VIDEO_VP9_PROFILE_2 = 2,
    STD_VIDEO_VP9_PROFILE_3 = 3,
    STD_VIDEO_VP9_PROFILE_INVALID = 0x7FFFFFFF,
}
enum StdVideoVP9Level {
    STD_VIDEO_VP9_LEVEL_1_0 = 0,
    STD_VIDEO_VP9_LEVEL_1_1 = 1,
    STD_VIDEO_VP9_LEVEL_2_0 = 2,
    STD_VIDEO_VP9_LEVEL_2_1 = 3,
    STD_VIDEO_VP9_LEVEL_3_0 = 4,
    STD_VIDEO_VP9_LEVEL_3_1 = 5,
    STD_VIDEO_VP9_LEVEL_4_0 = 6,
    STD_VIDEO_VP9_LEVEL_4_1 = 7,
    STD_VIDEO_VP9_LEVEL_5_0 = 8,
    STD_VIDEO_VP9_LEVEL_5_1 = 9,
    STD_VIDEO_VP9_LEVEL_5_2 = 10,
    STD_VIDEO_VP9_LEVEL_6_0 = 11,
    STD_VIDEO_VP9_LEVEL_6_1 = 12,
    STD_VIDEO_VP9_LEVEL_6_2 = 13,
    STD_VIDEO_VP9_LEVEL_INVALID = 0x7FFFFFFF,
}
enum StdVideoVP9FrameType {
    STD_VIDEO_VP9_FRAME_TYPE_KEY = 0,
    STD_VIDEO_VP9_FRAME_TYPE_NON_KEY = 1,
    STD_VIDEO_VP9_FRAME_TYPE_INVALID = 0x7FFFFFFF,
}
enum StdVideoVP9ReferenceName {
    STD_VIDEO_VP9_REFERENCE_NAME_INTRA_FRAME = 0,
    STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME = 1,
    STD_VIDEO_VP9_REFERENCE_NAME_GOLDEN_FRAME = 2,
    STD_VIDEO_VP9_REFERENCE_NAME_ALTREF_FRAME = 3,
    STD_VIDEO_VP9_REFERENCE_NAME_INVALID = 0x7FFFFFFF,
}
enum StdVideoVP9InterpolationFilter {
    STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP = 0,
    STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH = 1,
    STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SHARP = 2,
    STD_VIDEO_VP9_INTERPOLATION_FILTER_BILINEAR = 3,
    STD_VIDEO_VP9_INTERPOLATION_FILTER_SWITCHABLE = 4,
    STD_VIDEO_VP9_INTERPOLATION_FILTER_INVALID = 0x7FFFFFFF,
}
enum StdVideoVP9ColorSpace {
    STD_VIDEO_VP9_COLOR_SPACE_UNKNOWN = 0,
    STD_VIDEO_VP9_COLOR_SPACE_BT_601 = 1,
    STD_VIDEO_VP9_COLOR_SPACE_BT_709 = 2,
    STD_VIDEO_VP9_COLOR_SPACE_SMPTE_170 = 3,
    STD_VIDEO_VP9_COLOR_SPACE_SMPTE_240 = 4,
    STD_VIDEO_VP9_COLOR_SPACE_BT_2020 = 5,
    STD_VIDEO_VP9_COLOR_SPACE_RESERVED = 6,
    STD_VIDEO_VP9_COLOR_SPACE_RGB = 7,
    STD_VIDEO_VP9_COLOR_SPACE_INVALID = 0x7FFFFFFF,
}
struct StdVideoVP9ColorConfigFlags {
    mixin(bitfields!(
        uint, "color_range", 1,
        uint, "reserved", 31
    ));
}
struct StdVideoVP9ColorConfig {
    StdVideoVP9ColorConfigFlags flags;
    ubyte BitDepth;
    ubyte subsampling_x;
    ubyte subsampling_y;
    ubyte reserved1;
    StdVideoVP9ColorSpace color_space;
}
struct StdVideoVP9LoopFilterFlags {
    mixin(bitfields!(
        uint, "loop_filter_delta_enabled", 1,
        uint, "loop_filter_delta_update", 1,
        uint, "reserved", 30
    ));
}
struct StdVideoVP9LoopFilter {
    StdVideoVP9LoopFilterFlags flags;
    ubyte loop_filter_level;
    ubyte loop_filter_sharpness;
    ubyte update_ref_delta;
    byte[STD_VIDEO_VP9_MAX_REF_FRAMES] loop_filter_ref_deltas;
    ubyte update_mode_delta;
    byte[STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS] loop_filter_mode_deltas;
}
struct StdVideoVP9SegmentationFlags {
    mixin(bitfields!(
        uint, "segmentation_update_map", 1,
        uint, "segmentation_temporal_update", 1,
        uint, "segmentation_update_data", 1,
        uint, "segmentation_abs_or_delta_update", 1,
        uint, "reserved", 28
    ));
}
struct StdVideoVP9Segmentation {
    StdVideoVP9SegmentationFlags flags;
    ubyte[STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS] segmentation_tree_probs;
    ubyte[STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB] segmentation_pred_prob;
    ubyte[STD_VIDEO_VP9_MAX_SEGMENTS] FeatureEnabled;
    short[STD_VIDEO_VP9_MAX_SEGMENTS][STD_VIDEO_VP9_SEG_LVL_MAX] FeatureData;
}

// vulkan_video_codec_vp9std_decode
enum VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0 = VK_MAKE_VIDEO_STD_VERSION(1, 0, 0);
enum VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION = VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0;
enum VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_vp9_decode";
struct StdVideoDecodeVP9PictureInfoFlags {
    mixin(bitfields!(
        uint, "error_resilient_mode", 1,
        uint, "intra_only", 1,
        uint, "allow_high_precision_mv", 1,
        uint, "refresh_frame_context", 1,
        uint, "frame_parallel_decoding_mode", 1,
        uint, "segmentation_enabled", 1,
        uint, "show_frame", 1,
        uint, "UsePrevFrameMvs", 1,
        uint, "reserved", 24
    ));
}
struct StdVideoDecodeVP9PictureInfo {
    StdVideoDecodeVP9PictureInfoFlags flags;
    StdVideoVP9Profile profile;
    StdVideoVP9FrameType frame_type;
    ubyte frame_context_idx;
    ubyte reset_frame_context;
    ubyte refresh_frame_flags;
    ubyte ref_frame_sign_bias_mask;
    StdVideoVP9InterpolationFilter interpolation_filter;
    ubyte base_q_idx;
    byte delta_q_y_dc;
    byte delta_q_uv_dc;
    byte delta_q_uv_ac;
    ubyte tile_cols_log2;
    ubyte tile_rows_log2;
    ushort[3] reserved1;
    const(StdVideoVP9ColorConfig)* pColorConfig;
    const(StdVideoVP9LoopFilter)* pLoopFilter;
    const(StdVideoVP9Segmentation)* pSegmentation;
}
