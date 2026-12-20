import Discharge.EndsEY0_0
import Discharge.EndsEY0_1
import Discharge.EndsEY0_2
import Discharge.EndsEY0_3
import Discharge.EndsData

/-! The model of the windowed risk on box 0 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE0 : TM := { c := [(1581614197649716478, -33646549839459162)], e0 := 1910382603, e1 := 41951598992085520, ok := true }

theorem totalE0 : totalG (PE 0) BdE0 = totE0 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE0_0, yE0_1, yE0_2, yE0_3, yE0_4, yE0_5, yE0_6, yE0_7, yE0_8, yE0_9,
        yE0_10, yE0_11, yE0_12, yE0_13, yE0_14, yE0_15, yE0_16, yE0_17, yE0_18, yE0_19,
        yE0_20, yE0_21, yE0_22, yE0_23, yE0_24, yE0_25, yE0_26, yE0_27, yE0_28, yE0_29,
        yE0_30, yE0_31, yE0_32, yE0_33, yE0_34, yE0_35, yE0_36, yE0_37, yE0_38, yE0_39,
        yE0_40, yE0_41, yE0_42, yE0_43, yE0_44, yE0_45, yE0_46, yE0_47, yE0_48, yE0_49,
        yE0_50, yE0_51, yE0_52, yE0_53, yE0_54, yE0_55, yE0_56, yE0_57, yE0_58, yE0_59,
        yE0_60, yE0_61, yE0_62, yE0_63, yE0_64, yE0_65, yE0_66, yE0_67, yE0_68, yE0_69,
        yE0_70, yE0_71, yE0_72, yE0_73, yE0_74, yE0_75, yE0_76, yE0_77, yE0_78, yE0_79,
        yE0_80, yE0_81, yE0_82, yE0_83, yE0_84, yE0_85, yE0_86, yE0_87, yE0_88, yE0_89,
        yE0_90, yE0_91, yE0_92, yE0_93, yE0_94, yE0_95, yE0_96, yE0_97, yE0_98, yE0_99,
        yE0_100, yE0_101, yE0_102, yE0_103, yE0_104, yE0_105, yE0_106, yE0_107, yE0_108, yE0_109,
        yE0_110, yE0_111, yE0_112, yE0_113, yE0_114, yE0_115, yE0_116, yE0_117, yE0_118, yE0_119,
        yE0_120, yE0_121, yE0_122, yE0_123, yE0_124, yE0_125, yE0_126, yE0_127, yE0_128, yE0_129,
        yE0_130, yE0_131, yE0_132, yE0_133, yE0_134, yE0_135, yE0_136, yE0_137, yE0_138, yE0_139,
        yE0_140, yE0_141, yE0_142, yE0_143, yE0_144, yE0_145, yE0_146, yE0_147, yE0_148, yE0_149,
        yE0_150, yE0_151, yE0_152, yE0_153, yE0_154, yE0_155, yE0_156, yE0_157, yE0_158, yE0_159,
        yE0_160, yE0_161, yE0_162, yE0_163, yE0_164, yE0_165, yE0_166, yE0_167, yE0_168, yE0_169,
        yE0_170, yE0_171, yE0_172, yE0_173, yE0_174, yE0_175, yE0_176, yE0_177, yE0_178, yE0_179,
        yE0_180, yE0_181, yE0_182, yE0_183, yE0_184, yE0_185, yE0_186, yE0_187, yE0_188, yE0_189,
        yE0_190, yE0_191, yE0_192, yE0_193, yE0_194, yE0_195, yE0_196, yE0_197, yE0_198, yE0_199,
        yE0_200, yE0_201, yE0_202, yE0_203, yE0_204, yE0_205, yE0_206, yE0_207, yE0_208, yE0_209,
        yE0_210, yE0_211, yE0_212, yE0_213, yE0_214, yE0_215, yE0_216, yE0_217, yE0_218, yE0_219,
        yE0_220, yE0_221, yE0_222, yE0_223, yE0_224, yE0_225, yE0_226, yE0_227, yE0_228, yE0_229,
        yE0_230, yE0_231, yE0_232, yE0_233, yE0_234, yE0_235, yE0_236, yE0_237, yE0_238, yE0_239,
        yE0_240, yE0_241, yE0_242, yE0_243, yE0_244, yE0_245, yE0_246, yE0_247, yE0_248, yE0_249,
        yE0_250, yE0_251, yE0_252, yE0_253, yE0_254, yE0_255, yE0_256, yE0_257, yE0_258, yE0_259,
        yE0_260, yE0_261, yE0_262, yE0_263, yE0_264, yE0_265, yE0_266, yE0_267, yE0_268, yE0_269,
        yE0_270, yE0_271, yE0_272, yE0_273, yE0_274, yE0_275, yE0_276, yE0_277, yE0_278, yE0_279,
        yE0_280, yE0_281, yE0_282, yE0_283, yE0_284, yE0_285, yE0_286, yE0_287, yE0_288, yE0_289,
        yE0_290, yE0_291, yE0_292, yE0_293, yE0_294, yE0_295, yE0_296, yE0_297, yE0_298, yE0_299,
        yE0_300, yE0_301, yE0_302, yE0_303, yE0_304, yE0_305, yE0_306, yE0_307, yE0_308, yE0_309,
        yE0_310, yE0_311, yE0_312, yE0_313, yE0_314, yE0_315, yE0_316, yE0_317, yE0_318, yE0_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
