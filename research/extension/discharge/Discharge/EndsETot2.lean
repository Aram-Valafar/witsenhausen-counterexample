import Discharge.EndsEY2_0
import Discharge.EndsEY2_1
import Discharge.EndsEY2_2
import Discharge.EndsEY2_3
import Discharge.EndsData

/-! The model of the windowed risk on box 2 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE2 : TM := { c := [(1561046771779680965, -32168822907328880)], e0 := 1956440584, e1 := 87793900162704038, ok := true }

theorem totalE2 : totalG (PE 2) BdE2 = totE2 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE2_0, yE2_1, yE2_2, yE2_3, yE2_4, yE2_5, yE2_6, yE2_7, yE2_8, yE2_9,
        yE2_10, yE2_11, yE2_12, yE2_13, yE2_14, yE2_15, yE2_16, yE2_17, yE2_18, yE2_19,
        yE2_20, yE2_21, yE2_22, yE2_23, yE2_24, yE2_25, yE2_26, yE2_27, yE2_28, yE2_29,
        yE2_30, yE2_31, yE2_32, yE2_33, yE2_34, yE2_35, yE2_36, yE2_37, yE2_38, yE2_39,
        yE2_40, yE2_41, yE2_42, yE2_43, yE2_44, yE2_45, yE2_46, yE2_47, yE2_48, yE2_49,
        yE2_50, yE2_51, yE2_52, yE2_53, yE2_54, yE2_55, yE2_56, yE2_57, yE2_58, yE2_59,
        yE2_60, yE2_61, yE2_62, yE2_63, yE2_64, yE2_65, yE2_66, yE2_67, yE2_68, yE2_69,
        yE2_70, yE2_71, yE2_72, yE2_73, yE2_74, yE2_75, yE2_76, yE2_77, yE2_78, yE2_79,
        yE2_80, yE2_81, yE2_82, yE2_83, yE2_84, yE2_85, yE2_86, yE2_87, yE2_88, yE2_89,
        yE2_90, yE2_91, yE2_92, yE2_93, yE2_94, yE2_95, yE2_96, yE2_97, yE2_98, yE2_99,
        yE2_100, yE2_101, yE2_102, yE2_103, yE2_104, yE2_105, yE2_106, yE2_107, yE2_108, yE2_109,
        yE2_110, yE2_111, yE2_112, yE2_113, yE2_114, yE2_115, yE2_116, yE2_117, yE2_118, yE2_119,
        yE2_120, yE2_121, yE2_122, yE2_123, yE2_124, yE2_125, yE2_126, yE2_127, yE2_128, yE2_129,
        yE2_130, yE2_131, yE2_132, yE2_133, yE2_134, yE2_135, yE2_136, yE2_137, yE2_138, yE2_139,
        yE2_140, yE2_141, yE2_142, yE2_143, yE2_144, yE2_145, yE2_146, yE2_147, yE2_148, yE2_149,
        yE2_150, yE2_151, yE2_152, yE2_153, yE2_154, yE2_155, yE2_156, yE2_157, yE2_158, yE2_159,
        yE2_160, yE2_161, yE2_162, yE2_163, yE2_164, yE2_165, yE2_166, yE2_167, yE2_168, yE2_169,
        yE2_170, yE2_171, yE2_172, yE2_173, yE2_174, yE2_175, yE2_176, yE2_177, yE2_178, yE2_179,
        yE2_180, yE2_181, yE2_182, yE2_183, yE2_184, yE2_185, yE2_186, yE2_187, yE2_188, yE2_189,
        yE2_190, yE2_191, yE2_192, yE2_193, yE2_194, yE2_195, yE2_196, yE2_197, yE2_198, yE2_199,
        yE2_200, yE2_201, yE2_202, yE2_203, yE2_204, yE2_205, yE2_206, yE2_207, yE2_208, yE2_209,
        yE2_210, yE2_211, yE2_212, yE2_213, yE2_214, yE2_215, yE2_216, yE2_217, yE2_218, yE2_219,
        yE2_220, yE2_221, yE2_222, yE2_223, yE2_224, yE2_225, yE2_226, yE2_227, yE2_228, yE2_229,
        yE2_230, yE2_231, yE2_232, yE2_233, yE2_234, yE2_235, yE2_236, yE2_237, yE2_238, yE2_239,
        yE2_240, yE2_241, yE2_242, yE2_243, yE2_244, yE2_245, yE2_246, yE2_247, yE2_248, yE2_249,
        yE2_250, yE2_251, yE2_252, yE2_253, yE2_254, yE2_255, yE2_256, yE2_257, yE2_258, yE2_259,
        yE2_260, yE2_261, yE2_262, yE2_263, yE2_264, yE2_265, yE2_266, yE2_267, yE2_268, yE2_269,
        yE2_270, yE2_271, yE2_272, yE2_273, yE2_274, yE2_275, yE2_276, yE2_277, yE2_278, yE2_279,
        yE2_280, yE2_281, yE2_282, yE2_283, yE2_284, yE2_285, yE2_286, yE2_287, yE2_288, yE2_289,
        yE2_290, yE2_291, yE2_292, yE2_293, yE2_294, yE2_295, yE2_296, yE2_297, yE2_298, yE2_299,
        yE2_300, yE2_301, yE2_302, yE2_303, yE2_304, yE2_305, yE2_306, yE2_307, yE2_308, yE2_309,
        yE2_310, yE2_311, yE2_312, yE2_313, yE2_314, yE2_315, yE2_316, yE2_317, yE2_318, yE2_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
