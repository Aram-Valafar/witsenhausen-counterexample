import Discharge.EndsEY3_0
import Discharge.EndsEY3_1
import Discharge.EndsEY3_2
import Discharge.EndsEY3_3
import Discharge.EndsData

/-! The model of the windowed risk on box 3 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE3 : TM := { c := [(1551109585584433328, -31429067563277294)], e0 := 1842694295, e1 := 19973063466596767, ok := true }

theorem totalE3 : totalG (PE 3) BdE3 = totE3 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE3_0, yE3_1, yE3_2, yE3_3, yE3_4, yE3_5, yE3_6, yE3_7, yE3_8, yE3_9,
        yE3_10, yE3_11, yE3_12, yE3_13, yE3_14, yE3_15, yE3_16, yE3_17, yE3_18, yE3_19,
        yE3_20, yE3_21, yE3_22, yE3_23, yE3_24, yE3_25, yE3_26, yE3_27, yE3_28, yE3_29,
        yE3_30, yE3_31, yE3_32, yE3_33, yE3_34, yE3_35, yE3_36, yE3_37, yE3_38, yE3_39,
        yE3_40, yE3_41, yE3_42, yE3_43, yE3_44, yE3_45, yE3_46, yE3_47, yE3_48, yE3_49,
        yE3_50, yE3_51, yE3_52, yE3_53, yE3_54, yE3_55, yE3_56, yE3_57, yE3_58, yE3_59,
        yE3_60, yE3_61, yE3_62, yE3_63, yE3_64, yE3_65, yE3_66, yE3_67, yE3_68, yE3_69,
        yE3_70, yE3_71, yE3_72, yE3_73, yE3_74, yE3_75, yE3_76, yE3_77, yE3_78, yE3_79,
        yE3_80, yE3_81, yE3_82, yE3_83, yE3_84, yE3_85, yE3_86, yE3_87, yE3_88, yE3_89,
        yE3_90, yE3_91, yE3_92, yE3_93, yE3_94, yE3_95, yE3_96, yE3_97, yE3_98, yE3_99,
        yE3_100, yE3_101, yE3_102, yE3_103, yE3_104, yE3_105, yE3_106, yE3_107, yE3_108, yE3_109,
        yE3_110, yE3_111, yE3_112, yE3_113, yE3_114, yE3_115, yE3_116, yE3_117, yE3_118, yE3_119,
        yE3_120, yE3_121, yE3_122, yE3_123, yE3_124, yE3_125, yE3_126, yE3_127, yE3_128, yE3_129,
        yE3_130, yE3_131, yE3_132, yE3_133, yE3_134, yE3_135, yE3_136, yE3_137, yE3_138, yE3_139,
        yE3_140, yE3_141, yE3_142, yE3_143, yE3_144, yE3_145, yE3_146, yE3_147, yE3_148, yE3_149,
        yE3_150, yE3_151, yE3_152, yE3_153, yE3_154, yE3_155, yE3_156, yE3_157, yE3_158, yE3_159,
        yE3_160, yE3_161, yE3_162, yE3_163, yE3_164, yE3_165, yE3_166, yE3_167, yE3_168, yE3_169,
        yE3_170, yE3_171, yE3_172, yE3_173, yE3_174, yE3_175, yE3_176, yE3_177, yE3_178, yE3_179,
        yE3_180, yE3_181, yE3_182, yE3_183, yE3_184, yE3_185, yE3_186, yE3_187, yE3_188, yE3_189,
        yE3_190, yE3_191, yE3_192, yE3_193, yE3_194, yE3_195, yE3_196, yE3_197, yE3_198, yE3_199,
        yE3_200, yE3_201, yE3_202, yE3_203, yE3_204, yE3_205, yE3_206, yE3_207, yE3_208, yE3_209,
        yE3_210, yE3_211, yE3_212, yE3_213, yE3_214, yE3_215, yE3_216, yE3_217, yE3_218, yE3_219,
        yE3_220, yE3_221, yE3_222, yE3_223, yE3_224, yE3_225, yE3_226, yE3_227, yE3_228, yE3_229,
        yE3_230, yE3_231, yE3_232, yE3_233, yE3_234, yE3_235, yE3_236, yE3_237, yE3_238, yE3_239,
        yE3_240, yE3_241, yE3_242, yE3_243, yE3_244, yE3_245, yE3_246, yE3_247, yE3_248, yE3_249,
        yE3_250, yE3_251, yE3_252, yE3_253, yE3_254, yE3_255, yE3_256, yE3_257, yE3_258, yE3_259,
        yE3_260, yE3_261, yE3_262, yE3_263, yE3_264, yE3_265, yE3_266, yE3_267, yE3_268, yE3_269,
        yE3_270, yE3_271, yE3_272, yE3_273, yE3_274, yE3_275, yE3_276, yE3_277, yE3_278, yE3_279,
        yE3_280, yE3_281, yE3_282, yE3_283, yE3_284, yE3_285, yE3_286, yE3_287, yE3_288, yE3_289,
        yE3_290, yE3_291, yE3_292, yE3_293, yE3_294, yE3_295, yE3_296, yE3_297, yE3_298, yE3_299,
        yE3_300, yE3_301, yE3_302, yE3_303, yE3_304, yE3_305, yE3_306, yE3_307, yE3_308, yE3_309,
        yE3_310, yE3_311, yE3_312, yE3_313, yE3_314, yE3_315, yE3_316, yE3_317, yE3_318, yE3_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
