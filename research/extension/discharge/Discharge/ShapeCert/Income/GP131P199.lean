import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bdb79b6e79abc799c8798997973b795a9793f4792207903178e2d78c1,
        0xe78a04787e3785bd783997817577f5777d3c77b257791777711775127731a771,
        0x2c76f4676d6876b93769c6768027664676493762e77614475fa775e1275c8575,
        0xaff75980758077569475528753c3752647510a74fb574e6774d1e74bda74a9a7,
        0x49607482b746fb745ce744a77438374264741497403173f1e73e0e73d0273bfa,
        0x73af5739f3738f5737fa737027360d7351c7342d7334173257731717308d72fa,
        0xc72ecd72df172d1772c4072b6b72a98729c8728f97282d727637269b725d5725,
        0x117244f7238f722d1722147215a720a171fea71f3471e8171dcf71d1e71c6f71,
        0xbc271b1671a6c719c37191c71876717d17172e7168c715ec7154d714af714127,
        0x1377712dd71244711ac711167108170fec70f5970ec770e3670da770d1870c8a,
        0x70bfe70b7270ae770a5e709d57094d708c670841707bc70738706b570632705b,
        0x170530704b170432703b470337702bb7023f701c47014a700d1700596ffe16ff,
        0x6a6fef46fe7e6fe0a6fd956fd226fcaf6fc3d6fbcc6fb5b6faeb6fa7c6fa0d6f,
        0x99f6f9326f8c56f8596f7ed6f7826f7186f6ae6f6456f5dc6f5746f50d6f4a66,
        0xf4406f3da6f3746f3106f2ac6f2486f1e56f1826f1206f0be6f05d6effd6ef9d,
        0x6ef3d6eede6ee7f6ee216edc36ed666ed096ecad6ec516ebf56eb9a6eb406eae,
        0x66ea8c6ea336e9da6e9826e92a6e8d26e87b6e8246e7ce6e7786e7226e6cd6e6,
        0x786e6246e5d06e57c6e5296e4d66e4836e4316e3e06e38e6e33d6e2ec6e29c6e,
        0x24c6e1fc6e1ad6e15e6e10f6e0c16e0736e0256dfd86df8b6df3e6def26dea66,
        0xde5a6de0f6ddc46dd796dd2f6dce56dc9b6dc516dc086dbbf6db766db2e6dae6,
        0x6da9e6da566da0f6d9c86d9826d93b6d8f56d8af6d86a6d8246d7df6d79b6d75,
        0x66d7126d6ce6d68a6d6476d6036d5c16d57e6d53b6d4f96d4b76d4766d4346d3,
        0xf36d3b26d3716d3316d2f06d2b06d2716d2316d1f26d1b36d1746d1356d0f76d,
        0x0b86d07a6d03d6cfff6cfc26cf856cf486cf0b6cecf6ce936ce576ce1b6cddf6,
        0xcda46cd686cd2e6ccf36ccb86cc7e6cc446cc0a6cbd06cb966cb5d6cb246caeb,
        0x6cab26ca796ca416ca086c9d06c9996c9616c9296c8f26c8bb6c8846c84d6c81,
        0x76c7e06c7aa6c7746c73e6c7086c6d36c69d6c6686c6336c5fe6c5ca6c5956c5,
        0x616c52d6c4f96c4c56c4916c45e6c42a6c3f76c3c46c3916c35f6c32c6c2fa6c,
        0x2c86c2966c2646c2326c2006c1cf6c19e6c16c6c13b6c10b6c0da6c0a96c0796,
        0xc0496c0196bfe96bfb96bf896bf5a6bf2b6befb6becc6be9d6be6f6be406be11,
        0x6bde36bdb56bd876bd596bd2b6bcfd6bcd06bca36bc756bc486bc1b6bbee6bbc,
        0x26bb956bb696bb3c6bb106bae46bab86ba8c6ba606ba356ba0a6b9de6b9b36b9,
        0x886b95d6b9326b9086b8dd6b8b36b8886b85e6b8346b80a6b7e06b7b76b78d6b,
        0x7646b73a6b7116b6e86b6bf6b6966b66d6b6456b61c6b5f46b5cc6b5a36b57b6,
        0xb5536b52c6b5046b4dc6b4b56b48d6b4666b43f6b4186b3f16b3ca6b3a36b37d,
        0x6b3566b3306b30a6b2e36b2bd6b2976b2726b24c6b2266b2016b1db6b1b66b19,
        0x16b16b6b1466b1226b0fd6b0d86b0b36b08f6b06a6b0466b0226affe6afda6af,
        0xb66af926af6e6af4b6af276af046aee06aebd6ae9a6ae776ae546ae316ae0f6a,
        0xdec6adc96ada76ad856ad626ad406ad1e6acfc6acda6acb86ac976ac756ac536,
        0xac326ac116abef6abce6abad6ab8c6ab6b6ab4b6ab2a6ab096aae96aac86aaa8,
        0x6aa886aa676aa476aa276aa076a9e86a9c86a9a86a9896a9696a94a6a92a6a90,
        0xb6a8ec6a8cd6a8ae6a88f6a8706a8526a8336a8146a7f66a7d76a7b96a79b6a7,
        0x7d6a75f6a7416a7236a7056a6e76a6ca6a6ac6a68f6a6716a6546a6376a6196a,
        0x5fc6a5df6a5c26a5a56a5896a56c6a54f6a5336a5166a4fa6a4de6a4c16a4a56,
        0xa4896a46d6a4516a4356a41a6a3fe6a3e26a3c76a3ab6a3906a3756a3596a33e,
        0x6a3236a3086a2ed6a2d26a2b76a29d6a2826a2686a24d6a2336a2186a1fe6a1e,
        0x46a1ca6a1b06a1966a17c6a1626a1486a12e6a1156a0fb6a0e26a0c86a0af6a0,
        0x966a07c6a0636a04a6a0316a01869fff69fe769fce69fb569f9d69f8469f6c69,
        0xf5369f3b69f2369f0b69ef269eda69ec269eab69e9369e7b69e6369e4c69e346,
        0x9e1d69e0569dee69dd769dbf69da869d9169d7a69d6369d4c69d3569d1f69d08,
        0x69cf169cdb69cc469cae69c9869c8169c6b69c5569c3f69c2969c1369bfd69be,
        0x769bd169bbc69ba669b9069b7b69b6569b5069b3b69b2569b1069afb69ae669a,
        0xd169abc69aa769a9269a7d69a6969a5469a4069a2b69a1769a02699ee699da69,
        0x9c5699b16999d6998969975699616994e6993a6992669912698ff698eb698d86,
        0x98c4698b16989e6988b6987769864698516983e6982b6981969806697f3697e0,
        0x697ce697bb697a96979669784697726975f6974d6973b697296971769705696f,
        0x3696e1696cf696be696ac6969a69689696776966669654696436963269621696,
        0x10695ff695ee695dd695cc695bb695aa69599695896957869567695576954669,
        0x536695266951669505694f5694e5694d5694c5694b5694a56949569486694766,
        0x946669457694476943869428694196940a693fb693eb693dc693cd693be693af,
        0x693a06939169383693746936569357693486933a6932b6931d6930e69300692f,
        0x2692e4692d6692c8692ba692ac6929e69290692826927569267692596924c692,
        0x3e69231692236921669209691fc691ee691e1691d4691c7691ba691ae691a169,
        0x194691876917b6916e6916169155691496913c6913069124691176910b690ff6,
        0x90f3690e7690db690cf690c3690b8690ac690a069095690896907e6907269067,
        0x6905c69050690456903a6902f69024690196900e6900368ff868fee68fe368fd,
        0x868fce68fc368fb968fae68fa468f9968f8f68f8568f7b68f7168f6768f5d68f,
        0x5368f4968f3f68f3568f2c68f2268f1868f0f68f0568efc68ef368ee968ee068,
        0xed768ece68ec468ebb68eb268eaa68ea168e9868e8f68e8668e7e68e7568e6d6,
        0x8e6468e5c68e5368e4b68e4368e3b68e3268e2a68e2268e1a68e1268e0b68e03,
        0x68dfb68df368dec68de468ddd68dd568dce68dc668dbf68db868db168daa68da,
        0x368d9b68d9568d8e68d8768d8068d7968d7368d6c68d6568d5f68d5968d5268d,
        0x4c68d4668d3f68d3968d3368d2d68d2768d2168d1b68d1668d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cdf68cd968cd468ccf68cca68cc568cc16,
        0x8cbc68cb768cb268cae68ca968ca568ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8368c7f68c7b68c7768c7368c6f68c6c68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bee79ba579b1579a417992f797e87966f794cc793077912578f2b78d2278b0,
        0xd788ef786cb784a6782837806277e4577c2c77a1a778107760e7741377220770,
        0x3676e5476c7b76aaa768e1767217656a763ba762137607375eda75d4a75bc075,
        0xa3d758c17574c755dd7547475312751b57505e74f0d74dc174c7a74b39749fc7,
        0x48c474792746637453974414742f2741d5740bc73fa773e9573d8773c7d73b77,
        0x73a7373973738777377d7368773594734a3733b6732cb731e3730fe7301c72f3,
        0xc72e5e72d8372cab72bd572b0172a2f7296072893727c8726ff7263872573724,
        0xb0723ef7233072272721b7720fd7204571f8f71eda71e2771d7671cc671c1871,
        0xb6c71ac171a177196f718c8718237177f716dd7163c7159c714fe71460713c47,
        0x132a71290711f871161710cb7103670fa370f1070e7f70dee70d5f70cd170c44,
        0x70bb870b2c70aa270a19709917090a70883707fe70779706f670673705f17057,
        0x1704f070471703f370375702f97027d70201701877010e700957001d6ffa56ff,
        0x2f6feb96fe446fdcf6fd5c6fce96fc766fc056fb946fb236fab46fa456f9d66f,
        0x9686f8fb6f88f6f8236f7b86f74d6f6e36f6796f6116f5a86f5406f4d96f4736,
        0xf40d6f3a76f3426f2de6f27a6f2166f1b36f1516f0ef6f08e6f02d6efcc6ef6d,
        0x6ef0d6eeae6ee506edf26ed946ed376ecdb6ec7f6ec236ebc86eb6d6eb136eab,
        0x96ea5f6ea066e9ae6e9556e8fe6e8a66e84f6e7f96e7a36e74d6e6f76e6a26e6,
        0x4e6e5fa6e5a66e5526e4ff6e4ad6e45a6e4086e3b76e3656e3156e2c46e2746e,
        0x2246e1d56e1856e1376e0e86e09a6e04c6dfff6dfb26df656df186decc6de806,
        0xde356dde96dd9e6dd546dd0a6dcc06dc766dc2c6dbe36db9a6db526db0a6dac2,
        0x6da7a6da336d9ec6d9a56d95e6d9186d8d26d88c6d8476d8026d7bd6d7786d73,
        0x46d6f06d6ac6d6686d6256d5e26d59f6d55d6d51a6d4d86d4966d4556d4136d3,
        0xd26d3916d3516d3106d2d06d2906d2516d2116d1d26d1936d1546d1166d0d86d,
        0x0996d05c6d01e6cfe06cfa36cf666cf2a6ceed6ceb16ce756ce396cdfd6cdc16,
        0xcd866cd4b6cd106ccd56cc9b6cc616cc276cbed6cbb36cb796cb406cb076cace,
        0x6ca956ca5d6ca256c9ec6c9b46c97d6c9456c90e6c8d66c89f6c8696c8326c7f,
        0xb6c7c56c78f6c7596c7236c6ee6c6b86c6836c64e6c6196c5e46c5af6c57b6c5,
        0x476c5136c4df6c4ab6c4776c4446c4116c3de6c3ab6c3786c3456c3136c2e16c,
        0x2af6c27d6c24b6c2196c1e86c1b66c1856c1546c1236c0f26c0c26c0916c0616,
        0xc0316c0016bfd16bfa16bf726bf426bf136bee46beb56be866be576be296bdfa,
        0x6bdcc6bd9e6bd706bd426bd146bce76bcb96bc8c6bc5f6bc326bc056bbd86bba,
        0xb6bb7f6bb526bb266bafa6bace6baa26ba766ba4b6ba1f6b9f46b9c96b99e6b9,
        0x736b9486b91d6b8f26b8c86b89d6b8736b8496b81f6b7f56b7cb6b7a26b7786b,
        0x74f6b7266b6fd6b6d36b6ab6b6826b6596b6306b6086b5e06b5b76b58f6b5676,
        0xb53f6b5186b4f06b4c86b4a16b47a6b4536b42b6b4046b3de6b3b76b3906b36a,
        0x6b3436b31d6b2f76b2d06b2aa6b2846b25f6b2396b2136b1ee6b1c86b1a36b17,
        0xe6b1596b1346b10f6b0ea6b0c66b0a16b07d6b0586b0346b0106afec6afc86af,
        0xa46af806af5d6af396af156aef26aecf6aeac6ae896ae666ae436ae206adfd6a,
        0xddb6adb86ad966ad736ad516ad2f6ad0d6aceb6acc96aca76ac866ac646ac436,
        0xac216ac006abdf6abbe6ab9d6ab7c6ab5b6ab3a6ab1a6aaf96aad86aab86aa98,
        0x6aa776aa576aa376aa176a9f76a9d86a9b86a9986a9796a9596a93a6a91b6a8f,
        0xc6a8dc6a8bd6a89e6a8806a8616a8426a8246a8056a7e76a7c86a7aa6a78c6a7,
        0x6e6a7506a7326a7146a6f66a6d86a6bb6a69d6a6806a6626a6456a6286a60b6a,
        0x5ee6a5d16a5b46a5976a57a6a55e6a5416a5256a5086a4ec6a4d06a4b36a4976,
        0xa47b6a45f6a4436a4286a40c6a3f06a3d56a3b96a39e6a3826a3676a34c6a331,
        0x6a3166a2fb6a2e06a2c56a2aa6a28f6a2756a25a6a2406a2256a20b6a1f16a1d,
        0x76a1bd6a1a36a1896a16f6a1556a13b6a1216a1086a0ee6a0d56a0bb6a0a26a0,
        0x896a0706a0576a03e6a0256a00c69ff369fda69fc269fa969f9069f7869f5f69,
        0xf4769f2f69f1769eff69ee669ece69eb769e9f69e8769e6f69e5869e4069e286,
        0x9e1169dfa69de269dcb69db469d9d69d8669d6f69d5869d4169d2a69d1369cfd,
        0x69ce669cd069cb969ca369c8c69c7669c6069c4a69c3469c1e69c0869bf269bd,
        0xc69bc669bb169b9b69b8669b7069b5b69b4569b3069b1b69b0669af069adb69a,
        0xc669ab169a9d69a8869a7369a5e69a4a69a3569a2169a0c699f8699e4699d069,
        0x9bb699a7699936997f6996b6995769944699306991c69909698f5698e2698ce6,
        0x98bb698a769894698816986e6985b6984869835698226980f697fc697ea697d7,
        0x697c4697b26979f6978d6977b69768697566974469732697206970e696fc696e,
        0xa696d8696c6696b5696a369692696806966f6965d6964c6963b6962969618696,
        0x07695f6695e5695d4695c3695b2695a26959169580695706955f6954f6953e69,
        0x52e6951e6950d694fd694ed694dd694cd694bd694ad6949d6948e6947e6946e6,
        0x945f6944f6944069430694216941169402693f3693e4693d5693c6693b7693a8,
        0x693996938a6937b6936d6935e6934f6934169332693246931669307692f9692e,
        0xb692dd692cf692c1692b3692a569297692896927b6926e692606925269245692,
        0x376922a6921d6920f69202691f5691e8691db691ce691c1691b4691a76919a69,
        0x18e6918169174691686915b6914f69142691366912a6911d6911169105690f96,
        0x90ed690e1690d5690c9690be690b2690a66909b6908f69083690786906d69061,
        0x690566904b6904069034690296901e690136900968ffe68ff368fe868fdd68fd,
        0x368fc868fbe68fb368fa968f9f68f9468f8a68f8068f7668f6c68f6268f5868f,
        0x4e68f4468f3a68f3068f2768f1d68f1468f0a68f0168ef768eee68ee568edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9368e8b68e8268e7968e7168e686,
        0x8e6068e5868e4f68e4768e3f68e3768e2e68e2668e1e68e1668e0f68e0768dff,
        0x68df768df068de868de068dd968dd168dca68dc368dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7d68d7668d6f68d6968d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1868d1368d0d68d0768d0268,
        0xcfc68cf768cf168cec68ce768ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb568cb068cab68ca768ca268c9e68c9a68c9568c9168c8d68c8968c85,
        0x68c8168c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 199

private def matrix : ℕ → ℕ → ℕ
    | 0, 0 => eval% (column (codes grid (probes heights) 0 0) - 1)
    | 1, 0 => eval% (column (codes grid (probes heights) 1 0) - 1)
    | 1, 1 => eval% (column (codes grid (probes heights) 1 1) - 1)
    | 2, 0 => eval% (column (codes grid (probes heights) 2 0) - 1)
    | 2, 1 => eval% (column (codes grid (probes heights) 2 1) - 1)
    | 2, 2 => eval% (column (codes grid (probes heights) 2 2) - 1)
    | 3, 0 => eval% (column (codes grid (probes heights) 3 0) - 1)
    | 3, 1 => eval% (column (codes grid (probes heights) 3 1) - 1)
    | 3, 2 => eval% (column (codes grid (probes heights) 3 2) - 1)
    | 3, 3 => eval% (column (codes grid (probes heights) 3 3) - 1)
    | 4, 0 => eval% (column (codes grid (probes heights) 4 0) - 1)
    | 4, 1 => eval% (column (codes grid (probes heights) 4 1) - 1)
    | 4, 2 => eval% (column (codes grid (probes heights) 4 2) - 1)
    | 4, 3 => eval% (column (codes grid (probes heights) 4 3) - 1)
    | 4, 4 => eval% (column (codes grid (probes heights) 4 4) - 1)
    | 5, 0 => eval% (column (codes grid (probes heights) 5 0) - 1)
    | 5, 1 => eval% (column (codes grid (probes heights) 5 1) - 1)
    | 5, 2 => eval% (column (codes grid (probes heights) 5 2) - 1)
    | 5, 3 => eval% (column (codes grid (probes heights) 5 3) - 1)
    | 5, 4 => eval% (column (codes grid (probes heights) 5 4) - 1)
    | 5, 5 => eval% (column (codes grid (probes heights) 5 5) - 1)
    | _, _ => 0

private def raw := totalPlane (fun i => variance grid i (probes middles i)) 10 0

private def speedTable : Plane := ⟨
    ⟨eval% raw.c.a,eval% raw.c.b,eval% raw.c.c,eval% raw.c.d⟩,
    ⟨eval% raw.x.a,eval% raw.x.b,eval% raw.x.c,eval% raw.x.d⟩,
    ⟨eval% raw.y.a,eval% raw.y.b,eval% raw.y.c,eval% raw.y.d⟩⟩

def ledger : Ledger := ⟨matrix,speedTable⟩

private theorem heights_ok :
        checkHeight grid (reachTick 131 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 199 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 199 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 199 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 199 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 199 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 199 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P199
