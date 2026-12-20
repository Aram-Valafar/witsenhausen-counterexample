import Discharge.EndsEY5_0
import Discharge.EndsEY5_1
import Discharge.EndsEY5_2
import Discharge.EndsEY5_3
import Discharge.EndsData

/-! The model of the windowed risk on box 5 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE5 : TM := { c := [(1603104481984532205, -35121985880860815)], e0 := 2039632992, e1 := 90361779487763358, ok := true }

theorem totalE5 : totalG (PE 5) BdE5 = totE5 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE5_0, yE5_1, yE5_2, yE5_3, yE5_4, yE5_5, yE5_6, yE5_7, yE5_8, yE5_9,
        yE5_10, yE5_11, yE5_12, yE5_13, yE5_14, yE5_15, yE5_16, yE5_17, yE5_18, yE5_19,
        yE5_20, yE5_21, yE5_22, yE5_23, yE5_24, yE5_25, yE5_26, yE5_27, yE5_28, yE5_29,
        yE5_30, yE5_31, yE5_32, yE5_33, yE5_34, yE5_35, yE5_36, yE5_37, yE5_38, yE5_39,
        yE5_40, yE5_41, yE5_42, yE5_43, yE5_44, yE5_45, yE5_46, yE5_47, yE5_48, yE5_49,
        yE5_50, yE5_51, yE5_52, yE5_53, yE5_54, yE5_55, yE5_56, yE5_57, yE5_58, yE5_59,
        yE5_60, yE5_61, yE5_62, yE5_63, yE5_64, yE5_65, yE5_66, yE5_67, yE5_68, yE5_69,
        yE5_70, yE5_71, yE5_72, yE5_73, yE5_74, yE5_75, yE5_76, yE5_77, yE5_78, yE5_79,
        yE5_80, yE5_81, yE5_82, yE5_83, yE5_84, yE5_85, yE5_86, yE5_87, yE5_88, yE5_89,
        yE5_90, yE5_91, yE5_92, yE5_93, yE5_94, yE5_95, yE5_96, yE5_97, yE5_98, yE5_99,
        yE5_100, yE5_101, yE5_102, yE5_103, yE5_104, yE5_105, yE5_106, yE5_107, yE5_108, yE5_109,
        yE5_110, yE5_111, yE5_112, yE5_113, yE5_114, yE5_115, yE5_116, yE5_117, yE5_118, yE5_119,
        yE5_120, yE5_121, yE5_122, yE5_123, yE5_124, yE5_125, yE5_126, yE5_127, yE5_128, yE5_129,
        yE5_130, yE5_131, yE5_132, yE5_133, yE5_134, yE5_135, yE5_136, yE5_137, yE5_138, yE5_139,
        yE5_140, yE5_141, yE5_142, yE5_143, yE5_144, yE5_145, yE5_146, yE5_147, yE5_148, yE5_149,
        yE5_150, yE5_151, yE5_152, yE5_153, yE5_154, yE5_155, yE5_156, yE5_157, yE5_158, yE5_159,
        yE5_160, yE5_161, yE5_162, yE5_163, yE5_164, yE5_165, yE5_166, yE5_167, yE5_168, yE5_169,
        yE5_170, yE5_171, yE5_172, yE5_173, yE5_174, yE5_175, yE5_176, yE5_177, yE5_178, yE5_179,
        yE5_180, yE5_181, yE5_182, yE5_183, yE5_184, yE5_185, yE5_186, yE5_187, yE5_188, yE5_189,
        yE5_190, yE5_191, yE5_192, yE5_193, yE5_194, yE5_195, yE5_196, yE5_197, yE5_198, yE5_199,
        yE5_200, yE5_201, yE5_202, yE5_203, yE5_204, yE5_205, yE5_206, yE5_207, yE5_208, yE5_209,
        yE5_210, yE5_211, yE5_212, yE5_213, yE5_214, yE5_215, yE5_216, yE5_217, yE5_218, yE5_219,
        yE5_220, yE5_221, yE5_222, yE5_223, yE5_224, yE5_225, yE5_226, yE5_227, yE5_228, yE5_229,
        yE5_230, yE5_231, yE5_232, yE5_233, yE5_234, yE5_235, yE5_236, yE5_237, yE5_238, yE5_239,
        yE5_240, yE5_241, yE5_242, yE5_243, yE5_244, yE5_245, yE5_246, yE5_247, yE5_248, yE5_249,
        yE5_250, yE5_251, yE5_252, yE5_253, yE5_254, yE5_255, yE5_256, yE5_257, yE5_258, yE5_259,
        yE5_260, yE5_261, yE5_262, yE5_263, yE5_264, yE5_265, yE5_266, yE5_267, yE5_268, yE5_269,
        yE5_270, yE5_271, yE5_272, yE5_273, yE5_274, yE5_275, yE5_276, yE5_277, yE5_278, yE5_279,
        yE5_280, yE5_281, yE5_282, yE5_283, yE5_284, yE5_285, yE5_286, yE5_287, yE5_288, yE5_289,
        yE5_290, yE5_291, yE5_292, yE5_293, yE5_294, yE5_295, yE5_296, yE5_297, yE5_298, yE5_299,
        yE5_300, yE5_301, yE5_302, yE5_303, yE5_304, yE5_305, yE5_306, yE5_307, yE5_308, yE5_309,
        yE5_310, yE5_311, yE5_312, yE5_313, yE5_314, yE5_315, yE5_316, yE5_317, yE5_318, yE5_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
