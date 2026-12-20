import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bed78bb578b5978ad978a37789797889a787a2786927856b78431782e,
        0x77818f7802977eb977d4277bc477a41778bb77731775a77741d772927710876f,
        0x8176dfc76c7976afa7697d768047668f7651f763b27624a760e575f8675e2b75,
        0xcd375b8175a32758e8757a27566175524753eb752b5751857505874f2f74e097,
        0x4ce774bca74ab07499974886747767466a745617445b74359742597415d74063,
        0x73f6d73e7973d8873c9a73baf73ac6739e0738fd7381c7373d7366173587734b,
        0x0733da7330773236731687309b72fd072f0872e4172d7d72cba72bf972b3a72a,
        0x7d729c1729087285072799726e57263272581724d17242372376722ca7222172,
        0x178720d17202c71f8871ee571e4471da471d0571c6771bcb71b3071a96719fe7,
        0x1966718d07183b717a77171471682715f171562714d371446713b97132e712a3,
        0x7121a71191711097108370ffd70f7870ef470e7170def70d6e70cee70c6e70be,
        0xf70b7170af470a78709fd70982709087088f708167079f70728706b27063c705,
        0xc870554704e07046e703fc7038b7031a702aa7023b701cc7015e700f17008470,
        0x0186ffac6ff426fed76fe6e6fe046fd9c6fd346fccd6fc666fbff6fb9a6fb356,
        0xfad06fa6c6fa086f9a56f9436f8e16f87f6f81e6f7be6f75d6f6fe6f69f6f640,
        0x6f5e26f5856f5276f4cb6f46e6f4136f3b76f35c6f3026f2a86f24e6f1f56f19,
        0xd6f1446f0ec6f0956f03e6efe76ef916ef3b6eee66ee916ee3c6ede86ed946ed,
        0x406eced6ec9a6ec486ebf66eba46eb536eb026eab16ea616ea116e9c26e9736e,
        0x9246e8d56e8876e8396e7ec6e79f6e7526e7056e6b96e66d6e6226e5d66e58b6,
        0xe5416e4f66e4ac6e4636e4196e3d06e3876e33f6e2f76e2af6e2676e2206e1d9,
        0x6e1926e14b6e1056e0bf6e07a6e0346dfef6dfaa6df666df216dedd6de996de5,
        0x66de136ddcf6dd8d6dd4a6dd086dcc66dc846dc436dc016dbc06db7f6db3f6da,
        0xff6dabe6da7f6da3f6da006d9c06d9826d9436d9046d8c66d8886d84a6d80d6d,
        0x7cf6d7926d7556d7196d6dc6d6a06d6646d6286d5ec6d5b16d5766d53b6d5006,
        0xd4c56d48b6d4516d4176d3dd6d3a36d36a6d3316d2f86d2bf6d2866d24e6d215,
        0x6d1dd6d1a66d16e6d1366d0ff6d0c86d0916d05a6d0246cfed6cfb76cf816cf4,
        0xb6cf156cee06ceab6ce756ce406ce0c6cdd76cda26cd6e6cd3a6cd066ccd26cc,
        0x9f6cc6b6cc386cc056cbd26cb9f6cb6c6cb3a6cb076cad56caa36ca716ca406c,
        0xa0e6c9dd6c9ab6c97a6c9496c9196c8e86c8b86c8876c8576c8276c7f76c7c76,
        0xc7986c7686c7396c70a6c6db6c6ac6c67d6c64f6c6206c5f26c5c46c5966c568,
        0x6c53a6c50c6c4df6c4b26c4846c4576c42a6c3fe6c3d16c3a46c3786c34c6c32,
        0x06c2f46c2c86c29c6c2706c2456c21a6c1ee6c1c36c1986c16d6c1436c1186c0,
        0xee6c0c36c0996c06f6c0456c01b6bff16bfc86bf9e6bf756bf4b6bf226bef96b,
        0xed06bea86be7f6be566be2e6be066bddd6bdb56bd8d6bd656bd3e6bd166bcee6,
        0xbcc76bca06bc786bc516bc2a6bc046bbdd6bbb66bb906bb696bb436bb1d6baf7,
        0x6bad16baab6ba856ba5f6ba3a6ba146b9ef6b9ca6b9a46b97f6b95a6b9366b91,
        0x16b8ec6b8c86b8a36b87f6b85b6b8366b8126b7ee6b7cb6b7a76b7836b7606b7,
        0x3c6b7196b6f66b6d36b6af6b68c6b66a6b6476b6246b6026b5df6b5bd6b59a6b,
        0x5786b5566b5346b5126b4f06b4cf6b4ad6b48c6b46a6b4496b4276b4066b3e56,
        0xb3c46b3a36b3826b3626b3416b3216b3006b2e06b2bf6b29f6b27f6b25f6b23f,
        0x6b21f6b2006b1e06b1c06b1a16b1816b1626b1436b1246b1056b0e66b0c76b0a,
        0x86b0896b06a6b04c6b02d6b00f6aff16afd26afb46af966af786af5a6af3c6af,
        0x1f6af016aee36aec66aea96ae8b6ae6e6ae516ae346ae176adfa6addd6adc06a,
        0xda36ad876ad6a6ad4e6ad316ad156acf96acdc6acc06aca46ac886ac6d6ac516,
        0xac356ac196abfe6abe26abc76abac6ab906ab756ab5a6ab3f6ab246ab096aaee,
        0x6aad46aab96aa9e6aa846aa696aa4f6aa356aa1b6aa006a9e66a9cc6a9b26a99,
        0x96a97f6a9656a94b6a9326a9186a8ff6a8e56a8cc6a8b36a89a6a8816a8686a8,
        0x4f6a8366a81d6a8046a7ec6a7d36a7bb6a7a26a78a6a7716a7596a7416a7296a,
        0x7116a6f96a6e16a6c96a6b16a69a6a6826a66a6a6536a63b6a6246a60d6a5f56,
        0xa5de6a5c76a5b06a5996a5826a56b6a5556a53e6a5276a5116a4fa6a4e46a4cd,
        0x6a4b76a4a16a48b6a4746a45e6a4486a4326a41d6a4076a3f16a3db6a3c66a3b,
        0x06a39b6a3856a3706a35b6a3456a3306a31b6a3066a2f16a2dc6a2c76a2b26a2,
        0x9e6a2896a2746a2606a24b6a2376a2236a20e6a1fa6a1e66a1d26a1be6a1aa6a,
        0x1966a1826a16e6a15a6a1476a1336a11f6a10c6a0f96a0e56a0d26a0bf6a0ab6,
        0xa0986a0856a0726a05f6a04c6a0396a0276a0146a00169fef69fdc69fca69fb7,
        0x69fa569f9369f8069f6e69f5c69f4a69f3869f2669f1469f0269ef069edf69ec,
        0xd69ebb69eaa69e9869e8769e7669e6469e5369e4269e3169e2069e0f69dfe69d,
        0xed69ddc69dcb69dba69daa69d9969d8869d7869d6869d5769d4769d3769d2669,
        0xd1669d0669cf669ce669cd669cc669cb669ca769c9769c8769c7869c6869c596,
        0x9c4969c3a69c2b69c1b69c0c69bfd69bee69bdf69bd069bc169bb269ba369b94,
        0x69b8669b7769b6969b5a69b4c69b3d69b2f69b2069b1269b0469af669ae869ad,
        0xa69acc69abe69ab069aa269a9469a8769a7969a6c69a5e69a5169a4369a3669a,
        0x2869a1b69a0e69a01699f4699e7699da699cd699c0699b3699a66999a6998d69,
        0x98169974699676995b6994f69942699366992a6991e6991269906698fa698ee6,
        0x98e2698d6698ca698bf698b3698a76989c6989069885698796986e6986369858,
        0x6984c69841698366982b69820698156980b69800697f5697ea697e0697d5697c,
        0xb697c0697b6697ac697a1697976978d69783697796976f697656975b69751697,
        0x476973d697346972a69721697176970e69704696fb696f1696e8696df696d669,
        0x6cd696c4696bb696b2696a9696a0696976968f696866967e696756966d696646,
        0x965c696536964b696436963b696336962b696236961b696136960b69603695fc,
        0x695f4695ed695e5695de695d6695cf695c7695c0695b9695b2695ab695a46959,
        0xd695966958f69588695816957b695746956e69567695616955a695546954e695,
        0x47695416953b695356952f69529695236951d69517695126950c695066950169,
        0x4fb694f6694f1694eb694e6694e1694dc694d7694d1694cc694c8694c3694be6,
        0x94b9694b4694b0694ab694a7694a26949e6949a69495694916948d6948969485,
        0x694816947d6947969475694716946e6946a6946769463694606945c694596945,
        0x6694526944f6944c694496944669443694406943e6943b694386943669433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941369411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bf778bd178b8778b1978a88789d7789097881d78719785fd784cd7838a7823,
        0x9780da77f6f77dfc77c8177b007797c777f477669774df77355771cb7704276e,
        0xbc76d3876bb776a39768be76748765d576467762fc761967603475ed675d7d75,
        0xc2875ad87598c7584475700755c1754867534f7521c750ed74fc274e9b74d777,
        0x4c5774b3c74a237490e747fd746ef745e4744dd743d9742d8741da740df73fe7,
        0x73ef273e0073d1173c2473b3a73a537396e7388c737ac736ce735f37351b7344,
        0x4733707329e731ce731017303572f6c72ea472dde72d1b72c5972b9972adb72a,
        0x1f72964728ab727f47273f7268b725d97252872479723cc7232072275721cc72,
        0x1257207e71fda71f3671e9471df371d5471cb671c1971b7d71ae371a4a719b27,
        0x191b71885717f07175d716cb7163a715a97151a7148c713ff71373712e87125e,
        0x711d57114d710c67104070fba70f3670eb370e3070dae70d2e70cae70c2e70bb,
        0x070b3370ab670a3a709bf70945708cb70852707db70763706ed7067770602705,
        0x8e7051a704a770435703c370352702e270272702037019570127700ba7004e6f,
        0xfe26ff776ff0c6fea26fe396fdd06fd686fd006fc996fc326fbcc6fb676fb026,
        0xfa9e6fa3a6f9d76f9746f9116f8b06f84e6f7ee6f78d6f72e6f6ce6f66f6f611,
        0x6f5b36f5566f4f96f49c6f4406f3e56f38a6f32f6f2d56f27b6f2226f1c96f17,
        0x06f1186f0c16f0696f0126efbc6ef666ef106eebb6ee666ee126edbe6ed6a6ed,
        0x176ecc46ec716ec1f6ebcd6eb7b6eb2a6eada6ea896ea396e9e96e99a6e94b6e,
        0x8fc6e8ae6e8606e8126e7c56e7786e72b6e6df6e6936e6476e5fc6e5b16e5666,
        0xe51c6e4d16e4886e43e6e3f56e3ac6e3636e31b6e2d36e28b6e2436e1fc6e1b5,
        0x6e16f6e1286e0e26e09c6e0576e0126dfcd6df886df436deff6debb6de786de3,
        0x46ddf16ddae6dd6b6dd296dce76dca56dc636dc226dbe16dba06db5f6db1f6da,
        0xde6da9e6da5f6da1f6d9e06d9a16d9626d9246d8e56d8a76d8696d82b6d7ee6d,
        0x7b16d7746d7376d6fa6d6be6d6826d6466d60a6d5cf6d5936d5586d51d6d4e36,
        0xd4a86d46e6d4346d3fa6d3c06d3866d34d6d3146d2db6d2a26d26a6d2326d1f9,
        0x6d1c16d18a6d1526d11b6d0e36d0ac6d0766d03f6d0086cfd26cf9c6cf666cf3,
        0x06cefb6cec56ce906ce5b6ce266cdf16cdbd6cd886cd546cd206ccec6ccb86cc,
        0x856cc526cc1e6cbeb6cbb86cb866cb536cb216caee6cabc6ca8a6ca586ca276c,
        0x9f56c9c46c9936c9626c9316c9006c8d06c89f6c86f6c83f6c80f6c7df6c7b06,
        0xc7806c7516c7216c6f26c6c36c6956c6666c6376c6096c5db6c5ad6c57f6c551,
        0x6c5236c4f66c4c86c49b6c46e6c4416c4146c3e76c3bb6c38e6c3626c3366c30,
        0xa6c2de6c2b26c2866c25b6c22f6c2046c1d96c1ae6c1836c1586c12d6c1036c0,
        0xd86c0ae6c0846c05a6c0306c0066bfdc6bfb36bf896bf606bf376bf0e6bee56b,
        0xebc6be936be6b6be426be1a6bdf16bdc96bda16bd796bd516bd2a6bd026bcdb6,
        0xbcb36bc8c6bc656bc3e6bc176bbf06bbc96bba36bb7c6bb566bb306bb0a6bae4,
        0x6babe6ba986ba726ba4c6ba276ba016b9dc6b9b76b9926b96d6b9486b9236b8f,
        0xe6b8da6b8b56b8916b86d6b8486b8246b8006b7dd6b7b96b7956b7716b74e6b7,
        0x2b6b7076b6e46b6c16b69e6b67b6b6586b6366b6136b5f06b5ce6b5ac6b5896b,
        0x5676b5456b5236b5016b4e06b4be6b49c6b47b6b4596b4386b4176b3f66b3d56,
        0xb3b46b3936b3726b3516b3316b3106b2f06b2d06b2af6b28f6b26f6b24f6b22f,
        0x6b20f6b1f06b1d06b1b16b1916b1726b1526b1336b1146b0f56b0d66b0b76b09,
        0x86b07a6b05b6b03d6b01e6b0006afe26afc36afa56af876af696af4b6af2e6af,
        0x106aef26aed56aeb76ae9a6ae7d6ae5f6ae426ae256ae086adeb6adce6adb26a,
        0xd956ad786ad5c6ad3f6ad236ad076aceb6acce6acb26ac966ac7a6ac5f6ac436,
        0xac276ac0c6abf06abd56abb96ab9e6ab836ab686ab4d6ab326ab176aafc6aae1,
        0x6aac66aaac6aa916aa776aa5c6aa426aa286aa0d6a9f36a9d96a9bf6a9a56a98,
        0xc6a9726a9586a93f6a9256a90c6a8f26a8d96a8c06a8a66a88d6a8746a85b6a8,
        0x426a8296a8116a7f86a7df6a7c76a7ae6a7966a77e6a7656a74d6a7356a71d6a,
        0x7056a6ed6a6d56a6bd6a6a56a68e6a6766a65f6a6476a6306a6186a6016a5ea6,
        0xa5d36a5bc6a5a56a58e6a5776a5606a5496a5336a51c6a5056a4ef6a4d86a4c2,
        0x6a4ac6a4966a47f6a4696a4536a43d6a4276a4126a3fc6a3e66a3d06a3bb6a3a,
        0x56a3906a37b6a3656a3506a33b6a3266a3116a2fb6a2e76a2d26a2bd6a2a86a2,
        0x936a27f6a26a6a2566a2416a22d6a2186a2046a1f06a1dc6a1c86a1b46a1a06a,
        0x18c6a1786a1646a1516a13d6a1296a1166a1026a0ef6a0db6a0c86a0b56a0a26,
        0xa08f6a07c6a0696a0566a0436a0306a01d6a00b69ff869fe569fd369fc069fae,
        0x69f9c69f8969f7769f6569f5369f4169f2f69f1d69f0b69ef969ee869ed669ec,
        0x469eb369ea169e9069e7e69e6d69e5c69e4a69e3969e2869e1769e0669df569d,
        0xe469dd369dc369db269da169d9169d8069d7069d5f69d4f69d3f69d2e69d1e69,
        0xd0e69cfe69cee69cde69cce69cbe69cae69c9f69c8f69c7f69c7069c6069c516,
        0x9c4169c3269c2369c1469c0469bf569be669bd769bc869bb969bab69b9c69b8d,
        0x69b7e69b7069b6169b5369b4469b3669b2869b1969b0b69afd69aef69ae169ad,
        0x369ac569ab769aa969a9b69a8e69a8069a7269a6569a5769a4a69a3c69a2f69a,
        0x2269a1569a07699fa699ed699e0699d3699c6699ba699ad699a0699936998769,
        0x97a6996e6996169955699496993c6993069924699186990c69900698f4698e86,
        0x98dc698d0698c4698b9698ad698a2698966988b6987f69874698686985d69852,
        0x698476983c69831698266981b6981069805697fa697f0697e5697db697d0697c,
        0x6697bb697b1697a66979c69792697886977e697746976a69760697566974c697,
        0x42697396972f697256971c6971269709696ff696f6696ed696e4696da696d169,
        0x6c8696bf696b6696ad696a56969c696936968a69682696796967169668696606,
        0x96586964f696476963f696376962f696276961f696176960f6960769600695f8,
        0x695f0695e9695e1695da695d2695cb695c4695bd695b5695ae695a7695a06959,
        0x9695926958c695856957e69577695716956a695646955d69557695516954a695,
        0x446953e69538695326952c69526695206951a695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e3694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69497694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945a694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 195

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
        checkHeight grid (reachTick 133 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 195 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 195 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 195 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 195 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 195 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 195 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P195
