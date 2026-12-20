import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f6777d7777a47775d77703776977761877589774ea7743b7737e772b,
        0x4771de770fc7701076f1c76e1f76d1b76c1076aff769ea768d1767b576694765,
        0x727644f7632a76204760dd75fb675e9075d6b75c4575b22759ff758dd757be75,
        0x69f75583754687535075239751257501374f0374df674ceb74be274adc749d77,
        0x48d6747d6746da745df744e7743f1742fe7420d7411e7403173f4773e5f73d7a,
        0x73c9673bb573ad5739f87391d738447376e73699735c6734f573426733597328,
        0xe731c5730fd7303872f7472eb272df172d3372c7672bba72b0172a4972992728,
        0xdd7282a72778726c8726197256b724bf724157236c722c47221d72178720d472,
        0x03271f9071ef071e5271db471d1871c7d71be371b4a71ab271a1c71986718f27,
        0x185f717cd7173b716ab7161c7158e7150171475713ea71360712d77124f711c7,
        0x71141710bb7103770fb370f3070eae70e2d70dad70d2d70cae70c3170bb470b3,
        0x770abc70a41709c77094e708d57085e707e770770706fb70686706127059e705,
        0x2c704ba70448703d770367702f8702897021b701ad70140700d4700686fffd6f,
        0xf926ff286febf6fe566fded6fd866fd1f6fcb86fc526fbec6fb876fb236fabf6,
        0xfa5c6f9f96f9966f9346f8d36f8726f8126f7b26f7526f6f46f6956f6376f5da,
        0x6f57c6f5206f4c46f4686f40d6f3b26f3576f2fd6f2a46f24b6f1f26f19a6f14,
        0x26f0ea6f0936f03d6efe76ef916ef3b6eee66ee926ee3d6ede96ed966ed436ec,
        0xf06ec9d6ec4b6ebfa6eba86eb576eb076eab66ea676ea176e9c86e9796e92a6e,
        0x8dc6e88e6e8416e7f36e7a66e75a6e70e6e6c26e6766e62b6e5e06e5956e54b6,
        0xe5006e4b76e46d6e4246e3db6e3926e34a6e3026e2ba6e2736e22c6e1e56e19e,
        0x6e1586e1126e0cc6e0876e0416dffc6dfb86df736df2f6deeb6dea76de646de2,
        0x16ddde6dd9b6dd596dd176dcd56dc936dc526dc116dbd06db8f6db4f6db0f6da,
        0xcf6da8f6da4f6da106d9d16d9926d9546d9156d8d76d8996d85b6d81e6d7e16d,
        0x7a46d7676d72a6d6ee6d6b26d6766d63a6d5fe6d5c36d5886d54d6d5126d4d86,
        0xd49d6d4636d4296d3f06d3b66d37d6d3446d30b6d2d26d2996d2616d2296d1f1,
        0x6d1b96d1816d14a6d1136d0db6d0a56d06e6d0376d0016cfcb6cf956cf5f6cf2,
        0x96cef46cebf6ce8a6ce556ce206cdeb6cdb76cd826cd4e6cd1a6cce76ccb36cc,
        0x806cc4c6cc196cbe66cbb46cb816cb4e6cb1c6caea6cab86ca866ca546ca236c,
        0x9f26c9c06c98f6c95e6c92e6c8fd6c8cd6c89c6c86c6c83c6c80c6c7dc6c7ad6,
        0xc77d6c74e6c71f6c6f06c6c16c6926c6646c6356c6076c5d96c5ab6c57d6c54f,
        0x6c5226c4f46c4c76c49a6c46d6c4406c4136c3e66c3ba6c38d6c3616c3356c30,
        0x96c2dd6c2b16c2866c25a6c22f6c2046c1d96c1ae6c1836c1586c12d6c1036c0,
        0xd96c0ae6c0846c05a6c0306c0076bfdd6bfb36bf8a6bf616bf386bf0f6bee66b,
        0xebd6be946be6c6be436be1b6bdf36bdcb6bda36bd7b6bd536bd2b6bd046bcdc6,
        0xbcb56bc8e6bc676bc406bc196bbf26bbcb6bba56bb7e6bb586bb326bb0c6bae6,
        0x6bac06ba9a6ba746ba4f6ba296ba046b9df6b9b96b9946b96f6b94b6b9266b90,
        0x16b8dd6b8b86b8946b8706b84b6b8276b8036b7e06b7bc6b7986b7756b7516b7,
        0x2e6b70b6b6e76b6c46b6a16b67e6b65c6b6396b6166b5f46b5d16b5af6b58d6b,
        0x56b6b5496b5276b5056b4e36b4c26b4a06b47f6b45d6b43c6b41b6b3fa6b3d96,
        0xb3b86b3976b3766b3556b3356b3146b2f46b2d46b2b36b2936b2736b2536b233,
        0x6b2146b1f46b1d46b1b56b1956b1766b1576b1386b1196b0fa6b0db6b0bc6b09,
        0xd6b07e6b0606b0416b0236b0046afe66afc86afaa6af8c6af6e6af506af326af,
        0x156aef76aed96aebc6ae9f6ae816ae646ae476ae2a6ae0d6adf06add36adb76a,
        0xd9a6ad7d6ad616ad446ad286ad0c6acf06acd36acb76ac9b6ac806ac646ac486,
        0xac2c6ac116abf56abda6abbe6aba36ab886ab6d6ab526ab376ab1c6ab016aae6,
        0x6aacc6aab16aa966aa7c6aa626aa476aa2d6aa136a9f96a9df6a9c56a9ab6a99,
        0x16a9776a95e6a9446a92a6a9116a8f86a8de6a8c56a8ac6a8936a87a6a8616a8,
        0x486a82f6a8166a7fd6a7e56a7cc6a7b46a79b6a7836a76b6a7536a73a6a7226a,
        0x70a6a6f26a6da6a6c36a6ab6a6936a67c6a6646a64d6a6356a61e6a6076a5ef6,
        0xa5d86a5c16a5aa6a5936a57c6a5666a54f6a5386a5226a50b6a4f56a4de6a4c8,
        0x6a4b16a49b6a4856a46f6a4596a4436a42d6a4176a4016a3ec6a3d66a3c16a3a,
        0xb6a3966a3806a36b6a3566a3406a32b6a3166a3016a2ec6a2d76a2c26a2ae6a2,
        0x996a2846a2706a25b6a2476a2326a21e6a20a6a1f66a1e16a1cd6a1b96a1a56a,
        0x1916a17e6a16a6a1566a1426a12f6a11b6a1086a0f46a0e16a0ce6a0bb6a0a76,
        0xa0946a0816a06e6a05b6a0486a0366a0236a01069ffe69feb69fd869fc669fb4,
        0x69fa169f8f69f7d69f6b69f5869f4669f3469f2269f1169eff69eed69edb69ec,
        0xa69eb869ea769e9569e8469e7269e6169e5069e3f69e2e69e1d69e0c69dfb69d,
        0xea69dd969dc869db769da769d9669d8669d7569d6569d5469d4469d3469d2469,
        0xd1369d0369cf369ce369cd369cc469cb469ca469c9469c8569c7569c6669c566,
        0x9c4769c3769c2869c1969c0a69bfb69beb69bdc69bcd69bbf69bb069ba169b92,
        0x69b8469b7569b6669b5869b4969b3b69b2d69b1e69b1069b0269af469ae669ad,
        0x869aca69abc69aae69aa069a9369a8569a7769a6a69a5c69a4f69a4169a3469a,
        0x2769a1969a0c699ff699f2699e5699d8699cb699be699b2699a5699986998b69,
        0x97f69972699666995a6994d6994169935699286991c6991069904698f8698ec6,
        0x98e0698d5698c9698bd698b2698a66989a6988f69883698786986d6986269856,
        0x6984b69840698356982a6981f6981469809697ff697f4697e9697df697d4697c,
        0xa697bf697b5697aa697a0697966978c69782697786976e697646975a69750697,
        0x466973c697336972969720697166970d69703696fa696f1696e7696de696d569,
        0x6cc696c3696ba696b1696a86969f696976968e696856967d696746966c696636,
        0x965b696536964b696426963a696326962a696226961a696126960b69603695fb,
        0x695f4695ec695e4695dd695d6695ce695c7695c0695b9695b1695aa695a36959,
        0xc695956958f69588695816957a695746956d69567695606955a695536954d695,
        0x47695416953b695356952f69529695236951d69517695116950c695066950169,
        0x4fb694f6694f0694eb694e6694e1694db694d6694d1694cc694c7694c3694be6,
        0x94b9694b4694b0694ab694a7694a26949e6949969495694916948d6948969485,
        0x694816947d6947969475694716946e6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fb777e6777bd7778077730776cd77658775d07753977492773dc773187724,
        0x97716d7708676f9576e9c76d9c76c9476b8776a747695d768427672376602764,
        0xe0763bb762967616f7604975f2275dfc75cd775bb375a8f7596d7584c7572d75,
        0x610754f5753db752c3751ae7509b74f8a74e7c74d6f74c6674b5e74a59749567,
        0x4855747577465c745627446b743777428474194740a773fbc73ed373dec73d07,
        0x73c2573b4473a667398a738b0737d8737037362f7355d7348d733bf732f37322,
        0x9731607309a72fd572f1272e5172d9272cd472c1872b5d72aa4729ed72937728,
        0x83727d17272072670725c2725157246a723c07231772270721ca721267208371,
        0xfe171f4071ea171e0371d6671cca71c2f71b9671afe71a67719d17193c718a87,
        0x181571784716f371664715d571547714bb7142f713a57131b712927120b71184,
        0x710fe7107970ff570f7170eef70e6d70ded70d6d70cee70c6f70bf270b7570af,
        0x970a7e70a047098a709127089970822707ab70736706c07064c705d870565704,
        0xf2704817040f7039f7032f702c070251701e4701767010a7009d700326ffc76f,
        0xf5d6fef36fe8a6fe216fdb96fd526fceb6fc856fc1f6fbba6fb556faf16fa8d6,
        0xfa2a6f9c76f9656f9046f8a36f8426f7e26f7826f7236f6c46f6666f6086f5ab,
        0x6f54e6f4f26f4966f43a6f3df6f3856f32a6f2d16f2776f21e6f1c66f16e6f11,
        0x66f0bf6f0686f0126efbc6ef666ef116eebc6ee676ee136edbf6ed6c6ed196ec,
        0xc76ec746ec226ebd16eb806eb2f6eadf6ea8e6ea3f6e9ef6e9a06e9516e9036e,
        0x8b56e8676e81a6e7cd6e7806e7346e6e86e69c6e6506e6056e5ba6e5706e5256,
        0xe4db6e4926e4496e3ff6e3b76e36e6e3266e2de6e2976e24f6e2086e1c26e17b,
        0x6e1356e0ef6e0a96e0646e01f6dfda6df956df516df0d6dec96de866de426ddf,
        0xf6ddbd6dd7a6dd386dcf66dcb46dc736dc316dbf06dbaf6db6f6db2f6daee6da,
        0xaf6da6f6da306d9f06d9b26d9736d9346d8f66d8b86d87a6d83d6d7ff6d7c26d,
        0x7856d7496d70c6d6d06d6946d6586d61c6d5e16d5a56d56a6d5306d4f56d4ba6,
        0xd4806d4466d40c6d3d36d3996d3606d3276d2ee6d2b66d27d6d2456d20d6d1d5,
        0x6d19d6d1666d12e6d0f76d0c06d0896d0536d01c6cfe66cfb06cf7a6cf446cf0,
        0xf6ced96cea46ce6f6ce3a6ce056cdd16cd9d6cd686cd346cd016cccd6cc996cc,
        0x666cc336cc006cbcd6cb9a6cb686cb356cb036cad16ca9f6ca6d6ca3c6ca0a6c,
        0x9d96c9a86c9776c9466c9156c8e56c8b46c8846c8546c8246c7f46c7c56c7956,
        0xc7666c7376c7076c6d96c6aa6c67b6c64d6c61e6c5f06c5c26c5946c5666c539,
        0x6c50b6c4de6c4b06c4836c4566c4296c3fd6c3d06c3a46c3776c34b6c31f6c2f,
        0x36c2c76c29c6c2706c2456c2196c1ee6c1c36c1986c16d6c1436c1186c0ee6c0,
        0xc36c0996c06f6c0456c01b6bff26bfc86bf9f6bf756bf4c6bf236befa6bed16b,
        0xea96be806be576be2f6be076bddf6bdb76bd8f6bd676bd3f6bd176bcf06bcc96,
        0xbca16bc7a6bc536bc2c6bc056bbdf6bbb86bb926bb6b6bb456bb1f6baf96bad3,
        0x6baad6ba876ba626ba3c6ba176b9f16b9cc6b9a76b9826b95d6b9386b9136b8e,
        0xf6b8ca6b8a66b8826b85d6b8396b8156b7f16b7ce6b7aa6b7866b7636b73f6b7,
        0x1c6b6f96b6d66b6b36b6906b66d6b64a6b6286b6056b5e36b5c06b59e6b57c6b,
        0x55a6b5386b5166b4f46b4d26b4b16b48f6b46e6b44d6b42b6b40a6b3e96b3c86,
        0xb3a76b3866b3666b3456b3256b3046b2e46b2c46b2a36b2836b2636b2436b224,
        0x6b2046b1e46b1c56b1a56b1866b1666b1476b1286b1096b0ea6b0cb6b0ac6b08,
        0xe6b06f6b0506b0326b0146aff56afd76afb96af9b6af7d6af5f6af416af236af,
        0x066aee86aecb6aead6ae906ae736ae566ae386ae1b6adff6ade26adc56ada86a,
        0xd8c6ad6f6ad536ad366ad1a6acfe6ace26acc56aca96ac8e6ac726ac566ac3a6,
        0xac1f6ac036abe86abcc6abb16ab966ab7a6ab5f6ab446ab296ab0e6aaf46aad9,
        0x6aabe6aaa46aa896aa6f6aa546aa3a6aa206aa066a9ec6a9d26a9b86a99e6a98,
        0x46a96a6a9516a9376a91e6a9046a8eb6a8d26a8b86a89f6a8866a86d6a8546a8,
        0x3b6a8236a80a6a7f16a7d96a7c06a7a86a78f6a7776a75f6a7466a72e6a7166a,
        0x6fe6a6e66a6cf6a6b76a69f6a6876a6706a6586a6416a62a6a6126a5fb6a5e46,
        0xa5cd6a5b66a59f6a5886a5716a55a6a5446a52d6a5166a5006a4e96a4d36a4bd,
        0x6a4a66a4906a47a6a4646a44e6a4386a4226a40c6a3f76a3e16a3cb6a3b66a3a,
        0x06a38b6a3766a3606a34b6a3366a3216a30c6a2f76a2e26a2cd6a2b86a2a36a2,
        0x8f6a27a6a2666a2516a23d6a2286a2146a2006a1ec6a1d76a1c36a1af6a19b6a,
        0x1886a1746a1606a14c6a1396a1256a1126a0fe6a0eb6a0d76a0c46a0b16a09e6,
        0xa08b6a0786a0656a0526a03f6a02c6a0196a00769ff469fe269fcf69fbd69faa,
        0x69f9869f8669f7469f6169f4f69f3d69f2b69f1a69f0869ef669ee469ed269ec,
        0x169eaf69e9e69e8c69e7b69e6a69e5869e4769e3669e2569e1469e0369df269d,
        0xe169dd069dc069daf69d9e69d8e69d7d69d6d69d5c69d4c69d3c69d2c69d1b69,
        0xd0b69cfb69ceb69cdb69ccb69cbc69cac69c9c69c8c69c7d69c6d69c5e69c4e6,
        0x9c3f69c3069c2069c1169c0269bf369be469bd569bc669bb769ba869b9a69b8b,
        0x69b7c69b6e69b5f69b5169b4269b3469b2669b1769b0969afb69aed69adf69ad,
        0x169ac369ab569aa769a9969a8c69a7e69a7069a6369a5569a4869a3b69a2d69a,
        0x2069a1369a06699f9699ec699df699d2699c5699b8699ab6999e699926998569,
        0x9796996c6996069953699476993b6992f69922699166990a698fe698f2698e66,
        0x98db698cf698c3698b7698ac698a069895698896987e69872698676985c69851,
        0x698466983b69830698256981a6980f69804697f9697ef697e4697d9697cf697c,
        0x4697ba697b0697a56979b69791697876977d69773697696975f697556974b697,
        0x41697386972e697246971b6971169708696ff696f5696ec696e3696da696d169,
        0x6c8696bf696b6696ad696a46969b696926968a696816967969670696686965f6,
        0x96576964f696466963e696366962e696266961e696166960f69607695ff695f7,
        0x695f0695e8695e1695d9695d2695cb695c3695bc695b5695ae695a7695a06959,
        0x9695926958b695846957e69577695706956a695636955d69557695506954a695,
        0x446953e69538695326952c69526695206951a695146950f6950969503694fe69,
        0x4f8694f3694ee694e8694e3694de694d9694d4694cf694ca694c5694c0694bb6,
        0x94b7694b2694ad694a9694a4694a06949c69497694936948f6948b6948769483,
        0x6947f6947b69477694736946f6946c6946869465694616945e6945a694576945,
        0x4694516944e6944a6944769445694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 190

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
        checkHeight grid (reachTick 133 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 190 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 190 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 190 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 190 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 190 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 190 :=
    (Slice.join 136639
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 133 190 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P190
