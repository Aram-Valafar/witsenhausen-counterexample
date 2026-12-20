import Discharge.EndsEY6_0
import Discharge.EndsEY6_1
import Discharge.EndsEY6_2
import Discharge.EndsEY6_3
import Discharge.EndsData

/-! The model of the windowed risk on box 6 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE6 : TM := { c := [(1614195255239840572, -35858871779227852)], e0 := 1986670441, e1 := 20902486025370893, ok := true }

theorem totalE6 : totalG (PE 6) BdE6 = totE6 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE6_0, yE6_1, yE6_2, yE6_3, yE6_4, yE6_5, yE6_6, yE6_7, yE6_8, yE6_9,
        yE6_10, yE6_11, yE6_12, yE6_13, yE6_14, yE6_15, yE6_16, yE6_17, yE6_18, yE6_19,
        yE6_20, yE6_21, yE6_22, yE6_23, yE6_24, yE6_25, yE6_26, yE6_27, yE6_28, yE6_29,
        yE6_30, yE6_31, yE6_32, yE6_33, yE6_34, yE6_35, yE6_36, yE6_37, yE6_38, yE6_39,
        yE6_40, yE6_41, yE6_42, yE6_43, yE6_44, yE6_45, yE6_46, yE6_47, yE6_48, yE6_49,
        yE6_50, yE6_51, yE6_52, yE6_53, yE6_54, yE6_55, yE6_56, yE6_57, yE6_58, yE6_59,
        yE6_60, yE6_61, yE6_62, yE6_63, yE6_64, yE6_65, yE6_66, yE6_67, yE6_68, yE6_69,
        yE6_70, yE6_71, yE6_72, yE6_73, yE6_74, yE6_75, yE6_76, yE6_77, yE6_78, yE6_79,
        yE6_80, yE6_81, yE6_82, yE6_83, yE6_84, yE6_85, yE6_86, yE6_87, yE6_88, yE6_89,
        yE6_90, yE6_91, yE6_92, yE6_93, yE6_94, yE6_95, yE6_96, yE6_97, yE6_98, yE6_99,
        yE6_100, yE6_101, yE6_102, yE6_103, yE6_104, yE6_105, yE6_106, yE6_107, yE6_108, yE6_109,
        yE6_110, yE6_111, yE6_112, yE6_113, yE6_114, yE6_115, yE6_116, yE6_117, yE6_118, yE6_119,
        yE6_120, yE6_121, yE6_122, yE6_123, yE6_124, yE6_125, yE6_126, yE6_127, yE6_128, yE6_129,
        yE6_130, yE6_131, yE6_132, yE6_133, yE6_134, yE6_135, yE6_136, yE6_137, yE6_138, yE6_139,
        yE6_140, yE6_141, yE6_142, yE6_143, yE6_144, yE6_145, yE6_146, yE6_147, yE6_148, yE6_149,
        yE6_150, yE6_151, yE6_152, yE6_153, yE6_154, yE6_155, yE6_156, yE6_157, yE6_158, yE6_159,
        yE6_160, yE6_161, yE6_162, yE6_163, yE6_164, yE6_165, yE6_166, yE6_167, yE6_168, yE6_169,
        yE6_170, yE6_171, yE6_172, yE6_173, yE6_174, yE6_175, yE6_176, yE6_177, yE6_178, yE6_179,
        yE6_180, yE6_181, yE6_182, yE6_183, yE6_184, yE6_185, yE6_186, yE6_187, yE6_188, yE6_189,
        yE6_190, yE6_191, yE6_192, yE6_193, yE6_194, yE6_195, yE6_196, yE6_197, yE6_198, yE6_199,
        yE6_200, yE6_201, yE6_202, yE6_203, yE6_204, yE6_205, yE6_206, yE6_207, yE6_208, yE6_209,
        yE6_210, yE6_211, yE6_212, yE6_213, yE6_214, yE6_215, yE6_216, yE6_217, yE6_218, yE6_219,
        yE6_220, yE6_221, yE6_222, yE6_223, yE6_224, yE6_225, yE6_226, yE6_227, yE6_228, yE6_229,
        yE6_230, yE6_231, yE6_232, yE6_233, yE6_234, yE6_235, yE6_236, yE6_237, yE6_238, yE6_239,
        yE6_240, yE6_241, yE6_242, yE6_243, yE6_244, yE6_245, yE6_246, yE6_247, yE6_248, yE6_249,
        yE6_250, yE6_251, yE6_252, yE6_253, yE6_254, yE6_255, yE6_256, yE6_257, yE6_258, yE6_259,
        yE6_260, yE6_261, yE6_262, yE6_263, yE6_264, yE6_265, yE6_266, yE6_267, yE6_268, yE6_269,
        yE6_270, yE6_271, yE6_272, yE6_273, yE6_274, yE6_275, yE6_276, yE6_277, yE6_278, yE6_279,
        yE6_280, yE6_281, yE6_282, yE6_283, yE6_284, yE6_285, yE6_286, yE6_287, yE6_288, yE6_289,
        yE6_290, yE6_291, yE6_292, yE6_293, yE6_294, yE6_295, yE6_296, yE6_297, yE6_298, yE6_299,
        yE6_300, yE6_301, yE6_302, yE6_303, yE6_304, yE6_305, yE6_306, yE6_307, yE6_308, yE6_309,
        yE6_310, yE6_311, yE6_312, yE6_313, yE6_314, yE6_315, yE6_316, yE6_317, yE6_318, yE6_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
