import Discharge.EndsEY4_0
import Discharge.EndsEY4_1
import Discharge.EndsEY4_2
import Discharge.EndsEY4_3
import Discharge.EndsData

/-! The model of the windowed risk on box 4 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE4 : TM := { c := [(1590099648193367412, -34236993965339941)], e0 := 1926086120, e1 := 42208139160950684, ok := true }

theorem totalE4 : totalG (PE 4) BdE4 = totE4 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE4_0, yE4_1, yE4_2, yE4_3, yE4_4, yE4_5, yE4_6, yE4_7, yE4_8, yE4_9,
        yE4_10, yE4_11, yE4_12, yE4_13, yE4_14, yE4_15, yE4_16, yE4_17, yE4_18, yE4_19,
        yE4_20, yE4_21, yE4_22, yE4_23, yE4_24, yE4_25, yE4_26, yE4_27, yE4_28, yE4_29,
        yE4_30, yE4_31, yE4_32, yE4_33, yE4_34, yE4_35, yE4_36, yE4_37, yE4_38, yE4_39,
        yE4_40, yE4_41, yE4_42, yE4_43, yE4_44, yE4_45, yE4_46, yE4_47, yE4_48, yE4_49,
        yE4_50, yE4_51, yE4_52, yE4_53, yE4_54, yE4_55, yE4_56, yE4_57, yE4_58, yE4_59,
        yE4_60, yE4_61, yE4_62, yE4_63, yE4_64, yE4_65, yE4_66, yE4_67, yE4_68, yE4_69,
        yE4_70, yE4_71, yE4_72, yE4_73, yE4_74, yE4_75, yE4_76, yE4_77, yE4_78, yE4_79,
        yE4_80, yE4_81, yE4_82, yE4_83, yE4_84, yE4_85, yE4_86, yE4_87, yE4_88, yE4_89,
        yE4_90, yE4_91, yE4_92, yE4_93, yE4_94, yE4_95, yE4_96, yE4_97, yE4_98, yE4_99,
        yE4_100, yE4_101, yE4_102, yE4_103, yE4_104, yE4_105, yE4_106, yE4_107, yE4_108, yE4_109,
        yE4_110, yE4_111, yE4_112, yE4_113, yE4_114, yE4_115, yE4_116, yE4_117, yE4_118, yE4_119,
        yE4_120, yE4_121, yE4_122, yE4_123, yE4_124, yE4_125, yE4_126, yE4_127, yE4_128, yE4_129,
        yE4_130, yE4_131, yE4_132, yE4_133, yE4_134, yE4_135, yE4_136, yE4_137, yE4_138, yE4_139,
        yE4_140, yE4_141, yE4_142, yE4_143, yE4_144, yE4_145, yE4_146, yE4_147, yE4_148, yE4_149,
        yE4_150, yE4_151, yE4_152, yE4_153, yE4_154, yE4_155, yE4_156, yE4_157, yE4_158, yE4_159,
        yE4_160, yE4_161, yE4_162, yE4_163, yE4_164, yE4_165, yE4_166, yE4_167, yE4_168, yE4_169,
        yE4_170, yE4_171, yE4_172, yE4_173, yE4_174, yE4_175, yE4_176, yE4_177, yE4_178, yE4_179,
        yE4_180, yE4_181, yE4_182, yE4_183, yE4_184, yE4_185, yE4_186, yE4_187, yE4_188, yE4_189,
        yE4_190, yE4_191, yE4_192, yE4_193, yE4_194, yE4_195, yE4_196, yE4_197, yE4_198, yE4_199,
        yE4_200, yE4_201, yE4_202, yE4_203, yE4_204, yE4_205, yE4_206, yE4_207, yE4_208, yE4_209,
        yE4_210, yE4_211, yE4_212, yE4_213, yE4_214, yE4_215, yE4_216, yE4_217, yE4_218, yE4_219,
        yE4_220, yE4_221, yE4_222, yE4_223, yE4_224, yE4_225, yE4_226, yE4_227, yE4_228, yE4_229,
        yE4_230, yE4_231, yE4_232, yE4_233, yE4_234, yE4_235, yE4_236, yE4_237, yE4_238, yE4_239,
        yE4_240, yE4_241, yE4_242, yE4_243, yE4_244, yE4_245, yE4_246, yE4_247, yE4_248, yE4_249,
        yE4_250, yE4_251, yE4_252, yE4_253, yE4_254, yE4_255, yE4_256, yE4_257, yE4_258, yE4_259,
        yE4_260, yE4_261, yE4_262, yE4_263, yE4_264, yE4_265, yE4_266, yE4_267, yE4_268, yE4_269,
        yE4_270, yE4_271, yE4_272, yE4_273, yE4_274, yE4_275, yE4_276, yE4_277, yE4_278, yE4_279,
        yE4_280, yE4_281, yE4_282, yE4_283, yE4_284, yE4_285, yE4_286, yE4_287, yE4_288, yE4_289,
        yE4_290, yE4_291, yE4_292, yE4_293, yE4_294, yE4_295, yE4_296, yE4_297, yE4_298, yE4_299,
        yE4_300, yE4_301, yE4_302, yE4_303, yE4_304, yE4_305, yE4_306, yE4_307, yE4_308, yE4_309,
        yE4_310, yE4_311, yE4_312, yE4_313, yE4_314, yE4_315, yE4_316, yE4_317, yE4_318, yE4_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
