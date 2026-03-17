set ModuleHierarchy {[{
"Name" : "yuv_filter","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "rgb2yuv_U0","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_rgb2yuv_Pipeline_RGB2YUV_LOOP_X_RGB2YUV_LOOP_Y_fu_72","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "RGB2YUV_LOOP_X_RGB2YUV_LOOP_Y","ID" : "3","Type" : "pipeline"},]},]},
	{"Name" : "entry_proc_U0","ID" : "4","Type" : "sequential"},
	{"Name" : "yuv_scale_U0","ID" : "5","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_yuv_scale_Pipeline_YUV_SCALE_LOOP_X_YUV_SCALE_LOOP_Y_fu_96","ID" : "6","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "YUV_SCALE_LOOP_X_YUV_SCALE_LOOP_Y","ID" : "7","Type" : "pipeline"},]},]},
	{"Name" : "yuv2rgb_U0","ID" : "8","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_yuv2rgb_Pipeline_YUV2RGB_LOOP_X_YUV2RGB_LOOP_Y_fu_72","ID" : "9","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "YUV2RGB_LOOP_X_YUV2RGB_LOOP_Y","ID" : "10","Type" : "pipeline"},]},]},]
}]}