import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797fb797ea797cf797aa7977a79740796fc796ae79657795f77958e7951,
        0xd794a4794237939a7930b79276791da791397909378fe778f3878e8478dcc78d,
        0x1178c5378b9278acf78a097894178878787ad786e1786147854578477783a878,
        0x2d878209781397806977f9a77ecb77dfc77d2e77c6077b9377ac7779fb779317,
        0x78677779e776d7776107754a77486773c2773007723f7717f770c17700376f47,
        0x76e8c76dd376d1a76c6376bad76af976a4576993768e37683376785766d87662,
        0xc76582764d9764307638a762e4762407619d760fb7605a75fba75f1c75e7e75d,
        0xe275d4775cad75c1475b7d75ae675a50759bc75928758967580575774756e575,
        0x657755c97553d754b2754277539e753157528e7520775181750fc7507874ff57,
        0x4f7374ef274e7174df274d7374cf574c7874bfb74b8074b0574a8b74a1274999,
        0x74922748ab74835747bf7474a746d674663745f17457f7450d7449d7442d743b,
        0xe7434f742e174274742087419c74130740c67405c73ff273f8973f2173eb973e,
        0x5273dec73d8673d2073cbb73c5773bf373b9073b2e73acc73a6a73a09739a873,
        0x948738e97388a7382b737cd7377073713736b67365a735ff735a473549734ef7,
        0x34957343c733e37338b73333732db732847322d731d7731817312c730d773082,
        0x7302e72fdb72f8772f3472ee272e9072e3e72dec72d9b72d4b72cfa72cab72c5,
        0xb72c0c72bbd72b6f72b2172ad372a8672a38729ec7299f7295372908728bc728,
        0x7172827727dc7279272749726ff726b67266e72625725dd725957254e7250672,
        0x4c07247972433723ed723a7723627231c722d7722937224f7220b721c7721837,
        0x2140720fd720bb720787203671ff471fb371f7171f3071ef071eaf71e6f71e2f,
        0x71def71daf71d7071d3171cf271cb471c7571c3771bf971bbc71b7e71b4171b0,
        0x471ac771a8b71a4f71a13719d77199b7196071925718ea718af718757183b718,
        0x01717c77178d717547171b716e2716a9716707163871600715c8715907155871,
        0x521714ea714b37147c714457140f713d9713a37136d7133771302712cc712977,
        0x12627122e711f9711c5711907115c71129710f5710c17108e7105b7102870ff5,
        0x70fc370f9070f5e70f2c70efa70ec870e9670e6570e3370e0270dd170da170d7,
        0x070d3f70d0f70cdf70caf70c7f70c4f70c2070bf070bc170b9270b6370b3470b,
        0x0670ad770aa970a7a70a4c70a1e709f1709c370996709687093b7090e708e170,
        0x8b4708887085b7082f70803707d7707ab7077f7075370728706fc706d1706a67,
        0x067b7065070625705fb705d0705a67057c7055270528704fe704d4704ab70481,
        0x704587042f70405703dd703b47038b703627033a70312702e9702c1702997027,
        0x17024a70222701fa701d3701ac701857015e7013770110700e9700c27009c700,
        0x767004f70029700036ffdd6ffb76ff926ff6c6ff476ff216fefc6fed76feb26f,
        0xe8d6fe686fe436fe1f6fdfa6fdd66fdb16fd8d6fd696fd456fd216fcfd6fcda6,
        0xfcb66fc936fc6f6fc4c6fc296fc066fbe36fbc06fb9d6fb7a6fb586fb356fb13,
        0x6faf06face6faac6fa8a6fa686fa466fa256fa036f9e16f9c06f99f6f97d6f95,
        0xc6f93b6f91a6f8f96f8d96f8b86f8976f8776f8566f8366f8166f7f56f7d56f7,
        0xb56f7966f7766f7566f7366f7176f6f76f6d86f6b96f69a6f67a6f65b6f63c6f,
        0x61e6f5ff6f5e06f5c26f5a36f5856f5666f5486f52a6f50c6f4ee6f4d06f4b26,
        0xf4946f4766f4596f43b6f41e6f4016f3e36f3c66f3a96f38c6f36f6f3526f335,
        0x6f3196f2fc6f2df6f2c36f2a66f28a6f26e6f2526f2366f21a6f1fe6f1e26f1c,
        0x66f1aa6f18f6f1736f1586f13c6f1216f1066f0ea6f0cf6f0b46f0996f07e6f0,
        0x646f0496f02e6f0146eff96efdf6efc46efaa6ef906ef756ef5b6ef416ef276e,
        0xf0d6eef46eeda6eec06eea76ee8d6ee746ee5a6ee416ee286ee0f6edf56eddc6,
        0xedc36edab6ed926ed796ed606ed486ed2f6ed176ecfe6ece66ecce6ecb56ec9d,
        0x6ec856ec6d6ec556ec3d6ec256ec0e6ebf66ebde6ebc76ebaf6eb986eb806eb6,
        0x96eb526eb3b6eb246eb0d6eaf66eadf6eac86eab16ea9a6ea846ea6d6ea576ea,
        0x406ea2a6ea136e9fd6e9e76e9d16e9bb6e9a56e98f6e9796e9636e94d6e9386e,
        0x9226e90c6e8f76e8e16e8cc6e8b76e8a16e88c6e8776e8626e84d6e8386e8236,
        0xe80e6e7f96e7e46e7d06e7bb6e7a76e7926e77e6e7696e7556e7416e72c6e718,
        0x6e7046e6f06e6dc6e6c86e6b46e6a16e68d6e6796e6666e6526e63f6e62b6e61,
        0x86e6046e5f16e5de6e5cb6e5b86e5a56e5926e57f6e56c6e5596e5466e5336e5,
        0x216e50e6e4fc6e4e96e4d76e4c46e4b26e4a06e48e6e47b6e4696e4576e4456e,
        0x4336e4226e4106e3fe6e3ec6e3db6e3c96e3b76e3a66e3956e3836e3726e3616,
        0xe34f6e33e6e32d6e31c6e30b6e2fa6e2e96e2d86e2c86e2b76e2a66e2966e285,
        0x6e2756e2646e2546e2436e2336e2236e2136e2026e1f26e1e26e1d26e1c26e1b,
        0x36e1a36e1936e1836e1746e1646e1546e1456e1356e1266e1176e1076e0f86e0,
        0xe96e0da6e0cb6e0bc6e0ad6e09e6e08f6e0806e0716e0626e0546e0456e0376e,
        0x0286e01a6e00b6dffd6dfef6dfe06dfd26dfc46dfb66dfa86df9a6df8c6df7e6,
        0xdf706df626df546df476df396df2b6df1e6df106df036def66dee86dedb6dece,
        0x6dec06deb36dea66de996de8c6de7f6de726de656de596de4c6de3f6de336de2,
        0x66de196de0d6de006ddf46dde86dddb6ddcf6ddc36ddb76ddab6dd9f6dd936dd,
        0x876dd7b6dd6f6dd636dd576dd4c6dd406dd346dd296dd1d6dd126dd076dcfb6d,
        0xcf06dce56dcd96dcce6dcc36dcb86dcad6dca26dc976dc8c6dc826dc776dc6c6,
        0xdc616dc576dc4c6dc426dc376dc2d6dc226dc186dc0e6dc046dbfa6dbef6dbe5,
        0x6dbdb6dbd16dbc76dbbe6dbb46dbaa6dba06db976db8d6db836db7a6db706db6,
        0x76db5d6db546db4b6db426db386db2f6db266db1d6db146db0b6db026dafa6da,
        0xf16dae86dadf6dad76dace6dac66dabd6dab56daac6daa46da9c6da936da8b6d,
        0xa836da7b6da736da6b6da636da5b6da536da4b6da446da3c6da346da2d6da256,
        0xda1e6da166da0f6da076da006d9f96d9f26d9ea6d9e36d9dc6d9d56d9ce6d9c7,
        0x6d9c16d9ba6d9b36d9ac6d9a66d99f6d9996d9926d98c6d9856d97f6d9786d97,
        0x26d96c6d9666d9606d95a6d9546d94e6d9486d9426d93c6d9366d9316d92b6d9,
        0x266d9206d91b6d9156d9106d90a6d9056d9006d8fb6d8f56d8f06d8eb6d8e66d,
        0x8e16d8dd6d8d86d8d36d8ce6d8ca6d8c56d8c06d8bc6d8b76d8b36d8af6d8aa6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87e6d87b6d877,
        0x6d8736d8706d86c6d8696d8666d8626d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fd797f2797dd797bd797927975d7971e796d57968379627795c279555794e,
        0x079463793de79352792c0792287918a790e67903d78f8f78ede78e2878d6e78c,
        0xb278bf278b3078a6b789a4788dc78812787467867a785ac784de7840f7833f78,
        0x270781a0780d07800177f3277e6377d9477cc677bf977b2c77a6177995778cb7,
        0x78027773a77673775ac774e777423773617729f771df771207706276fa576ee9,
        0x76e2f76d7676cbe76c0876b5276a9f769ec7693b7688a767dc7672e76682765d,
        0x77652d76484763dd7633676292761ee7614b760aa7600a75f6b75ecd75e3075d,
        0x9475cfa75c6075bc875b3175a9b75a0675972758df7584d757bc7572c7569e75,
        0x61075583754f77546c753e275359752d17524a751c47513f750ba7503774fb47,
        0x4f3274eb174e3174db274d3474cb674c3974bbd74b4274ac874a4e749d57495d,
        0x748e674870747fa74785747107469d7462a745b774546744d574465743f57438,
        0x674318742ab7423e741d174166740fb740907402773fbd73f5573eed73e8673e,
        0x1f73db873d5373cee73c8973c2573bc273b5f73afc73a9b73a39739d97397873,
        0x918738b97385b737fc7379f73741736e5736887362c735d1735767351c734c27,
        0x34687340f733b77335e73307732af7325973202731ac7315773101730ad73058,
        0x7300472fb172f5e72f0b72eb972e6772e1572dc472d7372d2372cd272c8372c3,
        0x372be472b9672b4872afa72aac72a5f72a12729c6729797292e728e272897728,
        0x4c72802727b77276e72724726db726927264972601725b9725717252a724e372,
        0x49c7245672410723ca723847233f722fa722b5722717222d721e9721a5721627,
        0x211f720dc72099720577201571fd371f9271f5171f1071ecf71e8f71e4f71e0f,
        0x71dcf71d9071d5071d1171cd371c9471c5671c1871bda71b9d71b6071b2371ae,
        0x671aa971a6d71a31719f5719b97197e7194271907718cd71892718587181e717,
        0xe4717aa7177071737716fe716c57168c716547161c715e4715ac715747153d71,
        0x505714ce71497714617142a713f4713be71388713527131c712e7712b27127d7,
        0x124871213711df711aa71176711427110f710db710a871074710417100f70fdc,
        0x70fa970f7770f4570f1370ee170eaf70e7d70e4c70e1b70dea70db970d8870d5,
        0x870d2770cf770cc770c9770c6770c3770c0870bd970ba970b7a70b4c70b1d70a,
        0xee70ac070a9270a6370a3570a08709da709ac7097f7095270925708f8708cb70,
        0x89e708717084570819707ed707c170795707697073d70712706e7706bb706907,
        0x06657063b70610705e5705bb70591705677053d70513704e9704bf704967046c,
        0x704437041a703f1703c87039f703777034e70326702fd702d5702ad702857025,
        0xd702367020e701e7701bf70198701717014a70123700fc700d6700af70089700,
        0x637003c700166fff06ffca6ffa56ff7f6ff596ff346ff0f6fee96fec46fe9f6f,
        0xe7a6fe566fe316fe0c6fde86fdc46fd9f6fd7b6fd576fd336fd0f6fcec6fcc86,
        0xfca46fc816fc5e6fc3a6fc176fbf46fbd16fbae6fb8c6fb696fb466fb246fb02,
        0x6fadf6fabd6fa9b6fa796fa576fa366fa146f9f26f9d16f9af6f98e6f96d6f94,
        0xc6f92b6f90a6f8e96f8c86f8a76f8876f8666f8466f8266f8066f7e56f7c56f7,
        0xa56f7866f7666f7466f7276f7076f6e86f6c86f6a96f68a6f66b6f64c6f62d6f,
        0x60e6f5ef6f5d16f5b26f5946f5756f5576f5396f51b6f4fd6f4df6f4c16f4a36,
        0xf4856f4686f44a6f42d6f40f6f3f26f3d56f3b76f39a6f37d6f3616f3446f327,
        0x6f30a6f2ee6f2d16f2b56f2986f27c6f2606f2446f2286f20c6f1f06f1d46f1b,
        0x86f19c6f1816f1656f14a6f12e6f1136f0f86f0dd6f0c26f0a76f08c6f0716f0,
        0x566f03b6f0216f0066efec6efd16efb76ef9d6ef836ef686ef4e6ef346ef1a6e,
        0xf016eee76eecd6eeb36ee9a6ee806ee676ee4e6ee346ee1b6ee026ede96edd06,
        0xedb76ed9e6ed856ed6d6ed546ed3b6ed236ed0a6ecf26ecda6ecc16eca96ec91,
        0x6ec796ec616ec496ec316ec1a6ec026ebea6ebd36ebbb6eba46eb8c6eb756eb5,
        0xe6eb466eb2f6eb186eb016eaea6ead36eabd6eaa66ea8f6ea786ea626ea4b6ea,
        0x356ea1f6ea086e9f26e9dc6e9c66e9b06e99a6e9846e96e6e9586e9426e92d6e,
        0x9176e9026e8ec6e8d76e8c16e8ac6e8976e8816e86c6e8576e8426e82d6e8186,
        0xe8046e7ef6e7da6e7c56e7b16e79c6e7886e7736e75f6e74b6e7376e7226e70e,
        0x6e6fa6e6e66e6d26e6be6e6ab6e6976e6836e66f6e65c6e6486e6356e6216e60,
        0xe6e5fb6e5e76e5d46e5c16e5ae6e59b6e5886e5756e5626e5506e53d6e52a6e5,
        0x176e5056e4f26e4e06e4ce6e4bb6e4a96e4976e4856e4726e4606e44e6e43c6e,
        0x42a6e4196e4076e3f56e3e36e3d26e3c06e3af6e39d6e38c6e37b6e3696e3586,
        0xe3476e3366e3256e3146e3036e2f26e2e16e2d06e2bf6e2af6e29e6e28d6e27d,
        0x6e26c6e25c6e24b6e23b6e22b6e21b6e20b6e1fa6e1ea6e1da6e1ca6e1ba6e1a,
        0xb6e19b6e18b6e17b6e16c6e15c6e14d6e13d6e12e6e11e6e10f6e1006e0f16e0,
        0xe16e0d26e0c36e0b46e0a56e0966e0876e0796e06a6e05b6e04d6e03e6e02f6e,
        0x0216e0126e0046dff66dfe76dfd96dfcb6dfbd6dfaf6dfa16df936df856df776,
        0xdf696df5b6df4e6df406df326df256df176df0a6defc6deef6dee26ded46dec7,
        0x6deba6dead6dea06de936de866de796de6c6de5f6de526de466de396de2c6de2,
        0x06de136de076ddfa6ddee6dde26ddd56ddc96ddbd6ddb16dda56dd996dd8d6dd,
        0x816dd756dd696dd5d6dd526dd466dd3a6dd2f6dd236dd186dd0c6dd016dcf66d,
        0xcea6dcdf6dcd46dcc96dcbe6dcb36dca86dc9d6dc926dc876dc7c6dc716dc676,
        0xdc5c6dc526dc476dc3c6dc326dc286dc1d6dc136dc096dbff6dbf46dbea6dbe0,
        0x6dbd66dbcc6dbc26dbb96dbaf6dba56db9b6db926db886db7f6db756db6c6db6,
        0x26db596db506db466db3d6db346db2b6db226db196db106db076dafe6daf56da,
        0xec6dae46dadb6dad26daca6dac16dab96dab06daa86daa06da976da8f6da876d,
        0xa7f6da776da6f6da676da5f6da576da4f6da476da406da386da306da296da216,
        0xda1a6da126da0b6da046d9fc6d9f56d9ee6d9e76d9e06d9d96d9d26d9cb6d9c4,
        0x6d9bd6d9b66d9b06d9a96d9a26d99c6d9956d98f6d9886d9826d97c6d9756d96,
        0xf6d9696d9636d95d6d9576d9516d94b6d9456d93f6d9396d9346d92e6d9286d9,
        0x236d91d6d9186d9126d90d6d9086d9026d8fd6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8da6d8d56d8d16d8cc6d8c76d8c36d8be6d8ba6d8b56d8b16d8ac6d8a86,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8806d87d6d8796d875,
        0x6d8726d86e6d86b6d8676d8646d8616d85e6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8466d8436d8406d83e6d83b6d8386d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 198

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
        checkHeight grid (reachTick 150 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 198 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 198 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 198 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 198 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P198
