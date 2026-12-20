import Discharge.EndsEY1_0
import Discharge.EndsEY1_1
import Discharge.EndsEY1_2
import Discharge.EndsEY1_3
import Discharge.EndsData

/-! The model of the windowed risk on box 1 of the early pair. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

set_option maxRecDepth 100000

def totE1 : TM := { c := [(1573276403793552493, -33055739449673779)], e0 := 1898869826, e1 := 41705953024198343, ok := true }

theorem totalE1 : totalG (PE 1) BdE1 = totE1 := by
    unfold totalG
    rw [cellList_lit]
    simp only [List.foldl_cons, List.foldl_nil,
        yE1_0, yE1_1, yE1_2, yE1_3, yE1_4, yE1_5, yE1_6, yE1_7, yE1_8, yE1_9,
        yE1_10, yE1_11, yE1_12, yE1_13, yE1_14, yE1_15, yE1_16, yE1_17, yE1_18, yE1_19,
        yE1_20, yE1_21, yE1_22, yE1_23, yE1_24, yE1_25, yE1_26, yE1_27, yE1_28, yE1_29,
        yE1_30, yE1_31, yE1_32, yE1_33, yE1_34, yE1_35, yE1_36, yE1_37, yE1_38, yE1_39,
        yE1_40, yE1_41, yE1_42, yE1_43, yE1_44, yE1_45, yE1_46, yE1_47, yE1_48, yE1_49,
        yE1_50, yE1_51, yE1_52, yE1_53, yE1_54, yE1_55, yE1_56, yE1_57, yE1_58, yE1_59,
        yE1_60, yE1_61, yE1_62, yE1_63, yE1_64, yE1_65, yE1_66, yE1_67, yE1_68, yE1_69,
        yE1_70, yE1_71, yE1_72, yE1_73, yE1_74, yE1_75, yE1_76, yE1_77, yE1_78, yE1_79,
        yE1_80, yE1_81, yE1_82, yE1_83, yE1_84, yE1_85, yE1_86, yE1_87, yE1_88, yE1_89,
        yE1_90, yE1_91, yE1_92, yE1_93, yE1_94, yE1_95, yE1_96, yE1_97, yE1_98, yE1_99,
        yE1_100, yE1_101, yE1_102, yE1_103, yE1_104, yE1_105, yE1_106, yE1_107, yE1_108, yE1_109,
        yE1_110, yE1_111, yE1_112, yE1_113, yE1_114, yE1_115, yE1_116, yE1_117, yE1_118, yE1_119,
        yE1_120, yE1_121, yE1_122, yE1_123, yE1_124, yE1_125, yE1_126, yE1_127, yE1_128, yE1_129,
        yE1_130, yE1_131, yE1_132, yE1_133, yE1_134, yE1_135, yE1_136, yE1_137, yE1_138, yE1_139,
        yE1_140, yE1_141, yE1_142, yE1_143, yE1_144, yE1_145, yE1_146, yE1_147, yE1_148, yE1_149,
        yE1_150, yE1_151, yE1_152, yE1_153, yE1_154, yE1_155, yE1_156, yE1_157, yE1_158, yE1_159,
        yE1_160, yE1_161, yE1_162, yE1_163, yE1_164, yE1_165, yE1_166, yE1_167, yE1_168, yE1_169,
        yE1_170, yE1_171, yE1_172, yE1_173, yE1_174, yE1_175, yE1_176, yE1_177, yE1_178, yE1_179,
        yE1_180, yE1_181, yE1_182, yE1_183, yE1_184, yE1_185, yE1_186, yE1_187, yE1_188, yE1_189,
        yE1_190, yE1_191, yE1_192, yE1_193, yE1_194, yE1_195, yE1_196, yE1_197, yE1_198, yE1_199,
        yE1_200, yE1_201, yE1_202, yE1_203, yE1_204, yE1_205, yE1_206, yE1_207, yE1_208, yE1_209,
        yE1_210, yE1_211, yE1_212, yE1_213, yE1_214, yE1_215, yE1_216, yE1_217, yE1_218, yE1_219,
        yE1_220, yE1_221, yE1_222, yE1_223, yE1_224, yE1_225, yE1_226, yE1_227, yE1_228, yE1_229,
        yE1_230, yE1_231, yE1_232, yE1_233, yE1_234, yE1_235, yE1_236, yE1_237, yE1_238, yE1_239,
        yE1_240, yE1_241, yE1_242, yE1_243, yE1_244, yE1_245, yE1_246, yE1_247, yE1_248, yE1_249,
        yE1_250, yE1_251, yE1_252, yE1_253, yE1_254, yE1_255, yE1_256, yE1_257, yE1_258, yE1_259,
        yE1_260, yE1_261, yE1_262, yE1_263, yE1_264, yE1_265, yE1_266, yE1_267, yE1_268, yE1_269,
        yE1_270, yE1_271, yE1_272, yE1_273, yE1_274, yE1_275, yE1_276, yE1_277, yE1_278, yE1_279,
        yE1_280, yE1_281, yE1_282, yE1_283, yE1_284, yE1_285, yE1_286, yE1_287, yE1_288, yE1_289,
        yE1_290, yE1_291, yE1_292, yE1_293, yE1_294, yE1_295, yE1_296, yE1_297, yE1_298, yE1_299,
        yE1_300, yE1_301, yE1_302, yE1_303, yE1_304, yE1_305, yE1_306, yE1_307, yE1_308, yE1_309,
        yE1_310, yE1_311, yE1_312, yE1_313, yE1_314, yE1_315, yE1_316, yE1_317, yE1_318, yE1_319]
    decide +kernel

end Witsenhausen.Anchor.Discharge.EndsTM
