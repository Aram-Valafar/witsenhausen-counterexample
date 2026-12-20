import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fa763e9763cd763a57637276336762ee7629c76240761da7616b760f,
        0x47607475feb75f5b75ec475e2675d8275cd775c2775b7275ab8759fa75937758,
        0x71757a8756db7560c7553a7546675390752b9751e0751077502b74f5074e7474,
        0xd9774cbb74bdd74b0074a24749477486b74790746b4745da7450174428743507,
        0x4279741a2740ce73ff973f2773e5573d8473cb573be773b1a73a4e73984738bb,
        0x737f37372c73667735a3734e17341f73360732a1731e4731287306d72fb472ef,
        0xc72e4572d9072cdc72c2972b7872ac772a197296b728be7281372769726c0726,
        0x1872572724cd7242972386722e472243721a3721057206871fcb71f3071e9671,
        0xdfd71d6571cce71c3871ba371b1071a7d719eb7195a718ca7183b717ad7171f7,
        0x1693716087157e714f47146b713e47135d712d771252711cd7114a710c771045,
        0x70fc470f4470ec470e4670dc870d4a70cce70c5270bd770b5d70ae470a6b709f,
        0x37097b709057088f70819707a570731706bd7064b705d970567704f770487704,
        0x17703a87033a702cc7025f701f3701877011c700b1700476ffdd6ff746ff0c6f,
        0xea46fe3c6fdd66fd6f6fd096fca46fc406fbdb6fb786fb146fab26fa4f6f9ee6,
        0xf98d6f92c6f8cb6f86c6f80c6f7ad6f74f6f6f16f6946f6376f5da6f57e6f522,
        0x6f4c76f46c6f4126f3b86f35e6f3056f2ac6f2546f1fc6f1a46f14d6f0f66f0a,
        0x06f04a6eff56ef9f6ef4b6eef66eea26ee4e6edfb6eda86ed566ed036ecb16ec,
        0x606ec0f6ebbe6eb6e6eb1d6eace6ea7e6ea2f6e9e06e9926e9446e8f66e8a96e,
        0x85b6e80f6e7c26e7766e72a6e6df6e6936e6486e5fe6e5b36e5696e5206e4d66,
        0xe48d6e4446e3fc6e3b36e36b6e3246e2dc6e2956e24e6e2086e1c16e17b6e135,
        0x6e0f06e0ab6e0666e0216dfdc6df986df546df116decd6de8a6de476de046ddc,
        0x26dd806dd3e6dcfc6dcbb6dc796dc396dbf86dbb76db776db376daf76dab86da,
        0x786da396d9fa6d9bc6d97d6d93f6d9016d8c36d8866d8486d80b6d7ce6d7926d,
        0x7556d7196d6dd6d6a16d6656d62a6d5ef6d5b46d5796d53e6d5046d4c96d48f6,
        0xd4566d41c6d3e26d3a96d3706d3376d2ff6d2c66d28e6d2566d21e6d1e66d1ae,
        0x6d1776d1406d1096d0d26d09b6d0656d02f6cff96cfc36cf8d6cf576cf226cee,
        0xd6ceb86ce836ce4e6ce196cde56cdb16cd7d6cd496cd156cce16ccae6cc7b6cc,
        0x486cc156cbe26cbaf6cb7d6cb4b6cb196cae76cab56ca836ca526ca206c9ef6c,
        0x9be6c98d6c95c6c92c6c8fb6c8cb6c89b6c86b6c83b6c80b6c7dc6c7ac6c77d6,
        0xc74e6c71f6c6f06c6c16c6936c6646c6366c6086c5da6c5ac6c57e6c5516c523,
        0x6c4f66c4c96c49c6c46f6c4426c4156c3e96c3bc6c3906c3646c3386c30c6c2e,
        0x06c2b56c2896c25e6c2326c2076c1dc6c1b16c1876c15c6c1326c1076c0dd6c0,
        0xb36c0896c05f6c0356c00b6bfe26bfb86bf8f6bf666bf3d6bf146beeb6bec26b,
        0xe9a6be716be496be216bdf96bdd16bda96bd816bd596bd326bd0a6bce36bcbc6,
        0xbc946bc6d6bc476bc206bbf96bbd26bbac6bb866bb5f6bb396bb136baed6bac7,
        0x6baa26ba7c6ba576ba316ba0c6b9e76b9c16b99c6b9786b9536b92e6b9096b8e,
        0x56b8c16b89c6b8786b8546b8306b80c6b7e86b7c56b7a16b77e6b75a6b7376b7,
        0x146b6f06b6cd6b6ab6b6886b6656b6426b6206b5fd6b5db6b5b96b5976b5746b,
        0x5526b5316b50f6b4ed6b4cb6b4aa6b4896b4676b4466b4256b4046b3e36b3c26,
        0xb3a16b3806b3606b33f6b31f6b2fe6b2de6b2be6b29e6b27e6b25e6b23e6b21e,
        0x6b1ff6b1df6b1c06b1a06b1816b1626b1436b1236b1046b0e66b0c76b0a86b08,
        0x96b06b6b04c6b02e6b0106aff16afd36afb56af976af796af5b6af3e6af206af,
        0x026aee56aec76aeaa6ae8d6ae706ae536ae366ae196adfc6addf6adc26ada66a,
        0xd896ad6c6ad506ad346ad176acfb6acdf6acc36aca76ac8b6ac706ac546ac386,
        0xac1d6ac016abe66abca6abaf6ab946ab796ab5e6ab436ab286ab0d6aaf26aad8,
        0x6aabd6aaa26aa886aa6e6aa536aa396aa1f6aa056a9eb6a9d16a9b76a99d6a98,
        0x36a96a6a9506a9376a91d6a9046a8ea6a8d16a8b86a89f6a8866a86d6a8546a8,
        0x3b6a8226a80a6a7f16a7d96a7c06a7a86a78f6a7776a75f6a7476a72f6a7176a,
        0x6ff6a6e76a6cf6a6b76a6a06a6886a6706a6596a6426a62a6a6136a5fc6a5e56,
        0xa5ce6a5b76a5a06a5896a5726a55b6a5446a52e6a5176a5016a4ea6a4d46a4be,
        0x6a4a86a4916a47b6a4656a44f6a4396a4246a40e6a3f86a3e26a3cd6a3b76a3a,
        0x26a38c6a3776a3626a34d6a3376a3226a30d6a2f86a2e36a2cf6a2ba6a2a56a2,
        0x916a27c6a2676a2536a23f6a22a6a2166a2026a1ee6a1d96a1c56a1b16a19e6a,
        0x18a6a1766a1626a14e6a13b6a1276a1146a1006a0ed6a0da6a0c66a0b36a0a06,
        0xa08d6a07a6a0676a0546a0416a02f6a01c6a00969ff769fe469fd269fbf69fad,
        0x69f9b69f8869f7669f6469f5269f4069f2e69f1c69f0a69ef969ee769ed569ec,
        0x469eb269ea169e8f69e7e69e6d69e5b69e4a69e3969e2869e1769e0669df569d,
        0xe469dd369dc369db269da169d9169d8069d7069d6069d4f69d3f69d2f69d1f69,
        0xd0e69cfe69cee69cde69ccf69cbf69caf69c9f69c9069c8069c7069c6169c526,
        0x9c4269c3369c2469c1469c0569bf669be769bd869bc969bba69bac69b9d69b8e,
        0x69b7f69b7169b6269b5469b4569b3769b2969b1b69b0c69afe69af069ae269ad,
        0x469ac669ab869aab69a9d69a8f69a8169a7469a6669a5969a4b69a3e69a3169a,
        0x2369a1669a09699fc699ef699e2699d5699c8699bb699af699a2699956998969,
        0x97c6997069963699576994a6993e69932699266991a6990e69902698f6698ea6,
        0x98de698d2698c6698bb698af698a4698986988d69881698766986b6985f69854,
        0x698496983e69833698286981d6981269807697fd697f2697e7697dd697d2697c,
        0x8697bd697b3697a96979e697946978a69780697766976c69762697586974e697,
        0x456973b69731697286971e697156970b69702696f8696ef696e6696dd696d469,
        0x6cb696c2696b9696b0696a76969e696956968d696846967c696736966b696626,
        0x965a6965269649696416963969631696296962169619696116960a69602695fa,
        0x695f3695eb695e4695dc695d5695cd695c6695bf695b8695b1695a9695a26959,
        0xc695956958e69587695806957a695736956c695666956069559695536954d695,
        0x46695406953a695346952e69528695226951c69517695116950b695066950069,
        0x4fb694f5694f0694eb694e5694e0694db694d6694d1694cc694c7694c2694bd6,
        0x94b9694b4694af694ab694a6694a26949d6949969495694916948c6948869484,
        0x694806947c6947969475694716946d6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fd763f2763db763b97638c7635476312762c57626e7620d761a37612f760b,
        0x47602f75fa375f0f75e7575dd475d2c75c7f75bcc75b1575a5975998758d4758,
        0x0c7574175673755a2754cf753fa753247524c751737509874fbd74ee174e0574,
        0xd2874c4b74b6e74a91749b5748d9747fd74721746477456d74494743bb742e37,
        0x420d741377406373f8f73ebd73dec73d1c73c4d73b8073ab3739e87391f73856,
        0x7378f736c9736057354273480733bf733007324273185730ca7301072f5872ea,
        0x072dea72d3672c8272bd072b1f72a70729c17291472868727bd727147266c725,
        0xc57251f7247a723d77233472293721f372154720b67201971f7e71ee371e4971,
        0xdb171d1971c8371bee71b5971ac671a33719a27191171882717f371766716d97,
        0x164d715c271539714b071427713a071319712947120f7118b711087108671004,
        0x70f8470f0470e8570e0670d8970d0c70c9070c1570b9a70b2070aa770a2f709b,
        0x770940708ca70854707df7076b706f77068470612705a07052f704bf7044f703,
        0xe070371703037029670229701bd70151700e67007c700126ffa96ff406fed86f,
        0xe706fe096fda26fd3c6fcd76fc726fc0d6fba96fb466fae36fa806fa1e6f9bd6,
        0xf95c6f8fb6f89b6f83c6f7dd6f77e6f7206f6c26f6656f6086f5ac6f5506f4f4,
        0x6f4996f43f6f3e46f38b6f3316f2d86f2806f2286f1d06f1796f1226f0cb6f07,
        0x56f01f6efca6ef756ef206eecc6ee786ee256edd16ed7f6ed2c6ecda6ec896ec,
        0x376ebe66eb966eb456eaf56eaa66ea576ea086e9b96e96b6e91d6e8cf6e8826e,
        0x8356e7e86e79c6e7506e7046e6b96e66e6e6236e5d96e58e6e5446e4fb6e4b26,
        0xe4696e4206e3d76e38f6e3476e3006e2b96e2726e22b6e1e46e19e6e1586e113,
        0x6e0cd6e0886e0436dfff6dfba6df766df326deef6deac6de686de266dde36dda,
        0x16dd5f6dd1d6dcdb6dc9a6dc596dc186dbd76db976db576db176dad76da986da,
        0x596da1a6d9db6d99c6d95e6d9206d8e26d8a46d8676d82a6d7ed6d7b06d7736d,
        0x7376d6fb6d6bf6d6836d6486d60c6d5d16d5966d55b6d5216d4e76d4ac6d4726,
        0xd4396d3ff6d3c66d38d6d3546d31b6d2e26d2aa6d2726d23a6d2026d1ca6d193,
        0x6d15b6d1246d0ed6d0b76d0806d04a6d0146cfde6cfa86cf726cf3d6cf076ced,
        0x26ce9d6ce686ce346cdff6cdcb6cd976cd636cd2f6ccfb6ccc86cc946cc616cc,
        0x2e6cbfb6cbc96cb966cb646cb326cb006cace6ca9c6ca6a6ca396ca086c9d76c,
        0x9a66c9756c9446c9146c8e36c8b36c8836c8536c8236c7f46c7c46c7956c7656,
        0xc7366c7076c6d96c6aa6c67c6c64d6c61f6c5f16c5c36c5956c5676c53a6c50d,
        0x6c4df6c4b26c4856c4586c42c6c3ff6c3d26c3a66c37a6c34e6c3226c2f66c2c,
        0xa6c29f6c2736c2486c21d6c1f26c1c76c19c6c1716c1476c11c6c0f26c0c86c0,
        0x9e6c0746c04a6c0206bff76bfcd6bfa46bf7b6bf516bf286bf006bed76beae6b,
        0xe866be5d6be356be0d6bde56bdbd6bd956bd6d6bd456bd1e6bcf66bccf6bca86,
        0xbc816bc5a6bc336bc0c6bbe66bbbf6bb996bb726bb4c6bb266bb006bada6bab5,
        0x6ba8f6ba696ba446ba1e6b9f96b9d46b9af6b98a6b9656b9406b91c6b8f76b8d,
        0x36b8ae6b88a6b8666b8426b81e6b7fa6b7d66b7b36b78f6b76c6b7486b7256b7,
        0x026b6df6b6bc6b6996b6766b6546b6316b60f6b5ec6b5ca6b5a86b5866b5636b,
        0x5426b5206b4fe6b4dc6b4bb6b4996b4786b4576b4356b4146b3f36b3d26b3b16,
        0xb3916b3706b34f6b32f6b30f6b2ee6b2ce6b2ae6b28e6b26e6b24e6b22e6b20f,
        0x6b1ef6b1cf6b1b06b1916b1716b1526b1336b1146b0f56b0d66b0b76b0996b07,
        0xa6b05c6b03d6b01f6b0006afe26afc46afa66af886af6a6af4d6af2f6af116ae,
        0xf46aed66aeb96ae9b6ae7e6ae616ae446ae276ae0a6aded6add16adb46ad976a,
        0xd7b6ad5e6ad426ad266ad096aced6acd16acb56ac996ac7d6ac626ac466ac2a6,
        0xac0f6abf36abd86abbd6aba26ab866ab6b6ab506ab356ab1a6ab006aae56aaca,
        0x6aab06aa956aa7b6aa606aa466aa2c6aa126a9f86a9de6a9c46a9aa6a9906a97,
        0x76a95d6a9436a92a6a9106a8f76a8de6a8c56a8ab6a8926a8796a8606a8486a8,
        0x2f6a8166a7fd6a7e56a7cc6a7b46a79b6a7836a76b6a7536a73b6a7236a70b6a,
        0x6f36a6db6a6c36a6ab6a6946a67c6a6656a64d6a6366a61f6a6076a5f06a5d96,
        0xa5c26a5ab6a5946a57d6a5676a5506a5396a5236a50c6a4f66a4df6a4c96a4b3,
        0x6a49c6a4866a4706a45a6a4446a42e6a4196a4036a3ed6a3d86a3c26a3ad6a39,
        0x76a3826a36c6a3576a3426a32d6a3186a3036a2ee6a2d96a2c46a2b06a29b6a2,
        0x866a2726a25d6a2496a2346a2206a20c6a1f86a1e36a1cf6a1bb6a1a76a1946a,
        0x1806a16c6a1586a1456a1316a11e6a10a6a0f76a0e36a0d06a0bd6a0aa6a0976,
        0xa0846a0716a05e6a04b6a0386a0256a0136a00069fed69fdb69fc969fb669fa4,
        0x69f9269f7f69f6d69f5b69f4969f3769f2569f1369f0269ef069ede69ecc69eb,
        0xb69ea969e9869e8769e7569e6469e5369e4269e3069e1f69e0e69dfd69ded69d,
        0xdc69dcb69dba69daa69d9969d8969d7869d6869d5769d4769d3769d2769d1669,
        0xd0669cf669ce669cd769cc769cb769ca769c9769c8869c7869c6969c5969c4a6,
        0x9c3b69c2b69c1c69c0d69bfe69bef69be069bd169bc269bb369ba469b9569b87,
        0x69b7869b6a69b5b69b4d69b3e69b3069b2269b1369b0569af769ae969adb69ac,
        0xd69abf69ab169aa469a9669a8869a7b69a6d69a6069a5269a4569a3769a2a69a,
        0x1d69a1069a03699f5699e8699db699cf699c2699b5699a86999b6998f6998269,
        0x976699696995d6995169944699386992c699206991469908698fc698f0698e46,
        0x98d8698cc698c1698b5698a96989e69892698876987b69870698656985a6984f,
        0x69843698386982d69822698186980d69802697f7697ed697e2697d7697cd697c,
        0x2697b8697ae697a3697996978f697856977b69771697676975d6975369749697,
        0x40697366972c69723697196971069706696fd696f4696eb696e1696d8696cf69,
        0x6c6696bd696b4696ab696a36969a696916968869680696776966f696666965e6,
        0x96566964e696456963d696356962d696256961d696156960d69606695fe695f6,
        0x695ef695e7695e0695d8695d1695ca695c2695bb695b4695ad695a66959f6959,
        0x8695916958a695846957d695766957069569695636955c695566955069549695,
        0x436953d69537695316952b695256951f69519695146950e6950869503694fd69,
        0x4f8694f3694ed694e8694e3694de694d8694d3694ce694c9694c5694c0694bb6,
        0x94b6694b2694ad694a9694a4694a06949b69497694936948f6948a6948669482,
        0x6947e6947b69477694736946f6946c6946869464694616945e6945a694576945,
        0x4694516944d6944a6944769444694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941669,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 185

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
        checkHeight grid (reachTick 133 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 185 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 185 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 185 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 185 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 185 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 185 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P185
