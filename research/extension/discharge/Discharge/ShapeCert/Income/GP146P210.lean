import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7db7c76d7c6b87c5c27c4917c3317c19f7bfeb7be187bc2d7ba2e7b82,
        0x67b6147b3fc7b1e17afc97adb37aba37a9977a7907a5937a39e7a1b079fca79d,
        0xed79c1a79a4e7988c796d17952079377791d67903d78eac78d2278b9f78a2578,
        0x8b078743785dc7847c78321781ce7808077f3777df477cb677b7d77a4a7791b7,
        0x77f2776cc775ac774907737877264771547704876f4076e3c76d3b76c3d76b44,
        0x76a4d7695a7686a7677d76693765ac764c8763e6763087622c761537607c75fa,
        0x875ed675e0775d3975c6f75ba675ae075a1c7595975899757db7571f75665755,
        0xad754f7754427538f752de7522f75181750d57502b74f8274edb74e3574d9174,
        0xcef74c4d74bae74b0f74a72749d77493d748a47480c74775746e07464c745ba7,
        0x452874498744097437b742ee74262741d77414d740c57403d73fb773f3173eac,
        0x73e2973da673d2473ca473c2473ba573b2773aaa73a2e739b273938738be7384,
        0x5737cd73756736df7366a735f5735817350d7349b73429733b873347732d7732,
        0x68731fa7318c73120730b37304872fdd72f7272f0972ea072e3772dcf72d6872,
        0xd0172c9b72c3672bd172b6d72b0972aa672a44729e2729807291f728bf7285f7,
        0x2800727a172743726e5726877262b725ce7257372517724bc7246272408723af,
        0x72356722fd722a57224e721f6721a072149720f47209e7204971ff471fa071f4,
        0xc71ef971ea671e5471e0171db071d5e71d0d71cbd71c6c71c1d71bcd71b7e71b,
        0x2f71ae171a9371a45719f8719ab7195e71912718c67187b7182f717e47179a71,
        0x75071706716bc716737162a715e1715997155171509714c27147b71434713ed7,
        0x13a7713617131c712d6712917124d71208711c4711807113c710f9710b671073,
        0x7103170fee70fac70f6b70f2970ee870ea770e6670e2670de670da670d6670d2,
        0x770ce870ca970c6a70c2c70bed70baf70b7270b3470af770aba70a7d70a4170a,
        0x04709c87098c7095170915708da7089f708647082a707ef707b57077b7074170,
        0x708706cf706967065d70624705ec705b37057b705437050c704d47049d704667,
        0x042f703f8703c27038b703557031f702ea702b47027f7024970214701e0701ab,
        0x70177701427010e700da700a670073700407000c6ffd96ffa66ff746ff416ff0,
        0xf6fedc6feaa6fe796fe476fe156fde46fdb36fd826fd516fd206fcef6fcbf6fc,
        0x8f6fc5f6fc2f6fbff6fbcf6fba06fb706fb416fb126fae36fab56fa866fa586f,
        0xa296f9fb6f9cd6f99f6f9726f9446f9176f8e96f8bc6f88f6f8636f8366f8096,
        0xf7dd6f7b16f7846f7586f72c6f7016f6d56f6aa6f67e6f6536f6286f5fd6f5d2,
        0x6f5a86f57d6f5536f5286f4fe6f4d46f4aa6f4806f4576f42d6f4046f3db6f3b,
        0x16f3886f35f6f3376f30e6f2e56f2bd6f2956f26d6f2446f21d6f1f56f1cd6f1,
        0xa56f17e6f1576f12f6f1086f0e16f0ba6f0936f06d6f0466f0206eff96efd36e,
        0xfad6ef876ef616ef3b6ef166eef06eecb6eea56ee806ee5b6ee366ee116edec6,
        0xedc86eda36ed7f6ed5a6ed366ed126ecee6ecca6eca66ec826ec5e6ec3b6ec17,
        0x6ebf46ebd16ebae6eb8a6eb686eb456eb226eaff6eadd6eaba6ea986ea766ea5,
        0x36ea316ea0f6e9ed6e9cc6e9aa6e9886e9676e9456e9246e9036e8e26e8c16e8,
        0xa06e87f6e85e6e83d6e81d6e7fc6e7dc6e7bc6e79b6e77b6e75b6e73b6e71b6e,
        0x6fb6e6dc6e6bc6e69d6e67d6e65e6e63f6e61f6e6006e5e16e5c26e5a46e5856,
        0xe5666e5486e5296e50b6e4ec6e4ce6e4b06e4926e4746e4566e4386e41b6e3fd,
        0x6e3df6e3c26e3a46e3876e36a6e34d6e3306e3136e2f66e2d96e2bc6e29f6e28,
        0x36e2666e24a6e22d6e2116e1f56e1d96e1bd6e1a16e1856e1696e14d6e1316e1,
        0x166e0fa6e0df6e0c36e0a86e08d6e0726e0576e03c6e0216e0066dfeb6dfd06d,
        0xfb66df9b6df816df666df4c6df326df176defd6dee36dec96deaf6de966de7c6,
        0xde626de486de2f6de156ddfc6dde36ddc96ddb06dd976dd7e6dd656dd4c6dd33,
        0x6dd1a6dd026dce96dcd06dcb86dca06dc876dc6f6dc576dc3e6dc266dc0e6dbf,
        0x66dbde6dbc76dbaf6db976db7f6db686db506db396db226db0a6daf36dadc6da,
        0xc56daae6da976da806da696da526da3b6da256da0e6d9f86d9e16d9cb6d9b46d,
        0x99e6d9886d9726d95c6d9466d9306d91a6d9046d8ee6d8d96d8c36d8ad6d8986,
        0xd8826d86d6d8586d8426d82d6d8186d8036d7ee6d7d96d7c46d7af6d79a6d786,
        0x6d7716d75c6d7486d7336d71f6d70b6d6f66d6e26d6ce6d6ba6d6a66d6926d67,
        0xe6d66a6d6566d6426d62e6d61b6d6076d5f46d5e06d5cd6d5b96d5a66d5936d5,
        0x806d56d6d55a6d5476d5346d5216d50e6d4fb6d4e86d4d66d4c36d4b16d49e6d,
        0x48c6d4796d4676d4556d4426d4306d41e6d40c6d3fa6d3e86d3d66d3c56d3b36,
        0xd3a16d38f6d37e6d36c6d35b6d3496d3386d3276d3156d3046d2f36d2e26d2d1,
        0x6d2c06d2af6d29e6d28d6d27d6d26c6d25b6d24b6d23a6d22a6d2196d2096d1f,
        0x86d1e86d1d86d1c86d1b86d1a86d1986d1886d1786d1686d1586d1486d1396d1,
        0x296d11a6d10a6d0fb6d0eb6d0dc6d0cd6d0bd6d0ae6d09f6d0906d0816d0726d,
        0x0636d0546d0456d0366d0286d0196d00a6cffc6cfed6cfdf6cfd06cfc26cfb46,
        0xcfa66cf976cf896cf7b6cf6d6cf5f6cf516cf436cf356cf286cf1a6cf0c6ceff,
        0x6cef16cee46ced66cec96cebb6ceae6cea16ce936ce866ce796ce6c6ce5f6ce5,
        0x26ce456ce386ce2c6ce1f6ce126ce066cdf96cdec6cde06cdd36cdc76cdbb6cd,
        0xae6cda26cd966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd366cd2b6cd1f6c,
        0xd136cd086ccfc6ccf16cce56ccda6cccf6ccc36ccb86ccad6cca26cc976cc8c6,
        0xcc816cc766cc6b6cc606cc566cc4b6cc406cc366cc2b6cc216cc166cc0c6cc01,
        0x6cbf76cbed6cbe36cbd86cbce6cbc46cbba6cbb06cba66cb9d6cb936cb896cb7,
        0xf6cb766cb6c6cb636cb596cb506cb466cb3d6cb346cb2a6cb216cb186cb0f6cb,
        0x066cafd6caf46caeb6cae26cad96cad16cac86cabf6cab76caae6caa66ca9d6c,
        0xa956ca8d6ca846ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca446ca3c6ca356,
        0xca2d6ca256ca1e6ca166ca0e6ca076ca006c9f86c9f16c9ea6c9e26c9db6c9d4,
        0x6c9cd6c9c66c9bf6c9b86c9b16c9ab6c9a46c99d6c9976c9906c98a6c9836c97,
        0xd6c9766c9706c96a6c9636c95d6c9576c9516c94b6c9456c93f6c9396c9346c9,
        0x2e6c9286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c,
        0x8e86c8e36c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bd6c8b86c8b46c8af6,
        0xc8ab6c8a66c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87a,
        0x6c8776c8736c8706c86c6c8696c8656c8626c85f6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8136c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7ed7c7a47c7127c63c7c5287c3df7c2657c0c27befe7bd1f7bb297b9267b71,
        0x97b5037b2ea7b0d17aeba7aca67aa987a88f7a68d7a4947a2a37a0b979ed879d,
        0x0079b317996a797ac795f679448792a47910778f7278de578c5e78ae07896878,
        0x7f87868e7852a783cd782767812577fda77e9477d5377c1877ae3779b1778857,
        0x775e7763b7751d77403772ed771db770cd76fc376ebd76dba76cbb76bc076ac7,
        0x769d3768e1767f2767077661e76539764567637676299761bf760e77601175f3,
        0xe75e6e75d9f75cd375c0a75b4275a7d759ba758f97583a7577d756c275609755,
        0x517549c753e87533675286751d87512b7508074fd674f2e74e8874de374d4074,
        0xc9e74bfd74b5e74ac174a2474989748f074857747c07472b7469674603745717,
        0x44e074450743c174334742a77421c74192741097408173ffa73f7473eee73e6a,
        0x73de773d6573ce473c6473be473b6673ae873a6c739f073975738fb738817380,
        0x9737917371a736a47362f735bb73547734d473462733f07337f7330f732a0732,
        0x31731c373156730e97307d7301272fa772f3d72ed472e6b72e0372d9c72d3572,
        0xcce72c6972c0472b9f72b3b72ad872a7572a12729b172950728ef7288f7282f7,
        0x27d07277272714726b672659725fc725a072545724ea7248f72435723db72382,
        0x72329722d17227972222721cb721747211e720c9720737201f71fca71f7671f2,
        0x371ed071e7d71e2a71dd871d8771d3671ce571c9471c4471bf571ba571b5671b,
        0x0871aba71a6c71a1e719d17198471938718ec718a0718557180a717bf7177571,
        0x72a716e1716977164e71605715bd715757152d714e57149e7145771410713ca7,
        0x13847133e712f9712b47126f7122a711e6711a27115e7111b710d77109571052,
        0x7100f70fcd70f8c70f4a70f0970ec870e8770e4670e0670dc670d8670d4670d0,
        0x770cc870c8970c4b70c0c70bce70b9170b5370b1670ad870a9b70a5f70a22709,
        0xe6709aa7096e70933708f7708bc70881708477080c707d2707987075e7072570,
        0x6eb706b2706797064070608705cf705977055f70527704f0704b8704817044a7,
        0x0414703dd703a7703707033a70304702cf70299702647022f701fa701c570191,
        0x7015c70128700f4700c07008d70059700266fff36ffc06ff8d6ff5a6ff286fef,
        0x66fec36fe916fe606fe2e6fdfd6fdcb6fd9a6fd696fd386fd086fcd76fca76fc,
        0x776fc476fc176fbe76fbb86fb886fb596fb2a6fafb6facc6fa9d6fa6f6fa406f,
        0xa126f9e46f9b66f9896f95b6f92d6f9006f8d36f8a66f8796f84c6f81f6f7f36,
        0xf7c76f79a6f76e6f7426f7176f6eb6f6bf6f6946f6696f63e6f6136f5e86f5bd,
        0x6f5926f5686f53d6f5136f4e96f4bf6f4956f46c6f4426f4196f3ef6f3c66f39,
        0xd6f3746f34b6f3226f2fa6f2d16f2a96f2816f2586f2306f2096f1e16f1b96f1,
        0x926f16a6f1436f11c6f0f56f0ce6f0a76f0806f05a6f0336f00d6efe66efc06e,
        0xf9a6ef746ef4e6ef296ef036eede6eeb86ee936ee6e6ee496ee246edff6edda6,
        0xedb56ed916ed6c6ed486ed246ed006ecdc6ecb86ec946ec706ec4d6ec296ec06,
        0x6ebe26ebbf6eb9c6eb796eb566eb336eb116eaee6eacb6eaa96ea876ea646ea4,
        0x26ea206e9fe6e9dc6e9bb6e9996e9786e9566e9356e9136e8f26e8d16e8b06e8,
        0x8f6e86e6e84e6e82d6e80c6e7ec6e7cc6e7ab6e78b6e76b6e74b6e72b6e70b6e,
        0x6ec6e6cc6e6ac6e68d6e66e6e64e6e62f6e6106e5f16e5d26e5b36e5946e5766,
        0xe5576e5386e51a6e4fc6e4dd6e4bf6e4a16e4836e4656e4476e4296e40c6e3ee,
        0x6e3d16e3b36e3966e3786e35b6e33e6e3216e3046e2e76e2ca6e2ae6e2916e27,
        0x46e2586e23c6e21f6e2036e1e76e1cb6e1af6e1936e1776e15b6e13f6e1246e1,
        0x086e0ed6e0d16e0b66e09b6e07f6e0646e0496e02e6e0136dff86dfde6dfc36d,
        0xfa86df8e6df736df596df3f6df256df0a6def06ded66debc6dea26de896de6f6,
        0xde556de3c6de226de096ddef6ddd66ddbd6dda46dd8b6dd716dd596dd406dd27,
        0x6dd0e6dcf56dcdd6dcc46dcac6dc936dc7b6dc636dc4a6dc326dc1a6dc026dbe,
        0xa6dbd26dbbb6dba36db8b6db746db5c6db456db2d6db166daff6dae76dad06da,
        0xb96daa26da8b6da746da5e6da476da306da196da036d9ec6d9d66d9c06d9a96d,
        0x9936d97d6d9676d9516d93b6d9256d90f6d8f96d8e36d8ce6d8b86d8a36d88d6,
        0xd8786d8626d84d6d8386d8236d80d6d7f86d7e36d7ce6d7ba6d7a56d7906d77b,
        0x6d7676d7526d73e6d7296d7156d7006d6ec6d6d86d6c46d6b06d69c6d6886d67,
        0x46d6606d64c6d6386d6256d6116d5fd6d5ea6d5d66d5c36d5b06d59d6d5896d5,
        0x766d5636d5506d53d6d52a6d5176d5046d4f26d4df6d4cc6d4ba6d4a76d4956d,
        0x4826d4706d45e6d44b6d4396d4276d4156d4036d3f16d3df6d3cd6d3bc6d3aa6,
        0xd3986d3876d3756d3646d3526d3416d32f6d31e6d30d6d2fc6d2eb6d2d96d2c8,
        0x6d2b86d2a76d2966d2856d2746d2646d2536d2426d2326d2216d2116d2016d1f,
        0x06d1e06d1d06d1c06d1b06d1a06d1906d1806d1706d1606d1506d1416d1316d1,
        0x216d1126d1026d0f36d0e46d0d46d0c56d0b66d0a76d0976d0886d0796d06a6d,
        0x05b6d04d6d03e6d02f6d0206d0126d0036cff56cfe66cfd86cfc96cfbb6cfad6,
        0xcf9e6cf906cf826cf746cf666cf586cf4a6cf3c6cf2f6cf216cf136cf056cef8,
        0x6ceea6cedd6cecf6cec26ceb56cea76ce9a6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce326ce256ce196ce0c6cdff6cdf36cde66cdda6cdcd6cdc16cdb56cd,
        0xa86cd9c6cd906cd846cd786cd6c6cd606cd546cd486cd3c6cd316cd256cd196c,
        0xd0e6cd026ccf76cceb6cce06ccd46ccc96ccbe6ccb36cca86cc9c6cc916cc866,
        0xcc7b6cc716cc666cc5b6cc506cc466cc3b6cc306cc266cc1b6cc116cc076cbfc,
        0x6cbf26cbe86cbde6cbd36cbc96cbbf6cbb56cbab6cba26cb986cb8e6cb846cb7,
        0xb6cb716cb676cb5e6cb546cb4b6cb426cb386cb2f6cb266cb1d6cb136cb0a6cb,
        0x016caf86caf06cae76cade6cad56cacc6cac46cabb6cab36caaa6caa26ca996c,
        0xa916ca896ca806ca786ca706ca686ca606ca586ca506ca486ca406ca386ca316,
        0xca296ca216ca1a6ca126ca0b6ca036c9fc6c9f56c9ed6c9e66c9df6c9d86c9d1,
        0x6c9ca6c9c36c9bc6c9b56c9ae6c9a76c9a16c99a6c9936c98d6c9866c9806c97,
        0x96c9736c96d6c9676c9606c95a6c9546c94e6c9486c9426c93c6c9366c9316c9,
        0x2b6c9256c9206c91a6c9156c90f6c90a6c9046c8ff6c8fa6c8f56c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d26c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87c6c879,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8576c8536c8506c84,
        0xd6c84a6c8486c8456c8426c83f6c83d6c83a6c8376c8356c8336c8306c82e6c8,
        0x2c6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 210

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
        checkHeight grid (reachTick 146 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 210 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 210 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 210 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 210 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 210 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 210 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P210
