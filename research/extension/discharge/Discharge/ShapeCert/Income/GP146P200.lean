import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff679fd779fa479f5d79f0279e9779e1779d8879ce979c3b79b7e79ab,
        0x5799e07990079816797237962979528794207931379202790ee78fd678ebb78d,
        0x9f78c8278b6378a447892478804786e6785c8784aa7838f782747815b7804477,
        0xf2f77e1c77d0a77bfb77aee779e3778db777d5776d1775d0774d0773d4772d97,
        0x71e2770ec76ffa76f0976e1b76d2f76c4576b5e76a7976997768b7767d9766fd,
        0x766237654c76476763a3762d176202761357606a75fa175eda75e1475d5175c8,
        0xf75bcf75b1175a557599a758e17582a75775756c17560f7555e754af75401753,
        0x55752ab752027515a750b47500f74f6c74eca74e2974d8a74cec74c4f74bb474,
        0xb1a74a81749e974952748bd74829747967470474673745e374555744c77443b7,
        0x43af743257429b742137418c741057408073ffb73f7873ef573e7373df273d72,
        0x73cf373c7573bf873b7b73b0073a8573a0b7399273919738a17382b737b47373,
        0xf736ca73657735e473571734ff7348e7341e733af73340732d173264731f7731,
        0x8b7311f730b47304a72fe072f7772f0e72ea672e3f72dd872d7272d0d72ca872,
        0xc4372bdf72b7c72b1972ab772a56729f47299472934728d47287572817727b87,
        0x275b726fe726a172645725ea7258e72534724da7248072427723ce723757231d,
        0x722c67226f72218721c27216c72117720c27206d7201971fc571f7271f1f71ec,
        0xc71e7a71e2971dd771d8671d3671ce571c9571c4671bf771ba871b5a71b0b71a,
        0xbe71a7071a23719d77198a7193e718f3718a77185c71812717c77177d7173471,
        0x6ea716a17165971610715c87158071539714f1714ab714647141e713d8713927,
        0x134c71307712c27127e7123a711f6711b27116e7112b710e8710a57106371021,
        0x70fdf70f9d70f5c70f1b70eda70e9a70e5970e1970dd970d9a70d5a70d1b70cd,
        0xc70c9e70c6070c2170be370ba670b6870b2b70aee70ab170a7570a39709fd709,
        0xc1709857094a7090f708d4708997085e70824707ea707b0707767073d7070470,
        0x6cb706927065970621705e8705b0705787054170509704d27049b704647042d7,
        0x03f7703c17038b703557031f702e9702b47027f7024a70215701e0701ac70177,
        0x701437010f700dc700a870075700417000e6ffdb6ffa96ff766ff446ff116fed,
        0xf6feae6fe7c6fe4a6fe196fde86fdb66fd866fd556fd246fcf46fcc36fc936fc,
        0x636fc346fc046fbd46fba56fb766fb476fb186fae96faba6fa8c6fa5e6fa2f6f,
        0xa016f9d36f9a66f9786f94b6f91d6f8f06f8c36f8966f86a6f83d6f8106f7e46,
        0xf7b86f78c6f7606f7346f7096f6dd6f6b26f6866f65b6f6306f6056f5db6f5b0,
        0x6f5866f55b6f5316f5076f4dd6f4b36f4896f4606f4366f40d6f3e46f3bb6f39,
        0x26f3696f3406f3186f2ef6f2c76f29f6f2766f24e6f2266f1ff6f1d76f1b06f1,
        0x886f1616f13a6f1136f0ec6f0c56f09e6f0776f0516f02b6f0046efde6efb86e,
        0xf926ef6c6ef466ef216eefb6eed66eeb16ee8b6ee666ee416ee1c6edf86edd36,
        0xedaf6ed8a6ed666ed416ed1d6ecf96ecd56ecb26ec8e6ec6a6ec476ec236ec00,
        0x6ebdd6ebba6eb966eb746eb516eb2e6eb0b6eae96eac66eaa46ea826ea606ea3,
        0xe6ea1c6e9fa6e9d86e9b66e9956e9736e9526e9316e90f6e8ee6e8cd6e8ac6e8,
        0x8b6e86b6e84a6e8296e8096e7e96e7c86e7a86e7886e7686e7486e7286e7086e,
        0x6e96e6c96e6aa6e68a6e66b6e64c6e62d6e60d6e5ee6e5d06e5b16e5926e5736,
        0xe5556e5366e5186e4fa6e4db6e4bd6e49f6e4816e4636e4466e4286e40a6e3ed,
        0x6e3cf6e3b26e3946e3776e35a6e33d6e3206e3036e2e66e2c96e2ad6e2906e27,
        0x46e2576e23b6e21e6e2026e1e66e1ca6e1ae6e1926e1766e15b6e13f6e1236e1,
        0x086e0ec6e0d16e0b66e09a6e07f6e0646e0496e02e6e0136dff96dfde6dfc36d,
        0xfa96df8e6df746df596df3f6df256df0b6def16ded76debd6dea36de896de706,
        0xde566de3c6de236de0a6ddf06ddd76ddbe6dda56dd8b6dd736dd5a6dd416dd28,
        0x6dd0f6dcf76dcde6dcc56dcad6dc956dc7c6dc646dc4c6dc346dc1c6dc046dbe,
        0xc6dbd46dbbc6dba56db8d6db756db5e6db466db2f6db186db006dae96dad26da,
        0xbb6daa46da8d6da766da5f6da496da326da1b6da056d9ee6d9d86d9c26d9ab6d,
        0x9956d97f6d9696d9536d93d6d9276d9116d8fb6d8e66d8d06d8ba6d8a56d88f6,
        0xd87a6d8656d84f6d83a6d8256d8106d7fb6d7e66d7d16d7bc6d7a76d7936d77e,
        0x6d7696d7556d7406d72c6d7176d7036d6ef6d6db6d6c76d6b26d69e6d68a6d67,
        0x76d6636d64f6d63b6d6286d6146d6006d5ed6d5d96d5c66d5b36d5a06d58c6d5,
        0x796d5666d5536d5406d52d6d51a6d5086d4f56d4e26d4d06d4bd6d4aa6d4986d,
        0x4866d4736d4616d44f6d43d6d42a6d4186d4066d3f46d3e36d3d16d3bf6d3ad6,
        0xd39c6d38a6d3786d3676d3556d3446d3336d3216d3106d2ff6d2ee6d2dd6d2cc,
        0x6d2bb6d2aa6d2996d2886d2786d2676d2566d2466d2356d2256d2156d2046d1f,
        0x46d1e46d1d36d1c36d1b36d1a36d1936d1836d1736d1646d1546d1446d1356d1,
        0x256d1156d1066d0f66d0e76d0d86d0c96d0b96d0aa6d09b6d08c6d07d6d06e6d,
        0x05f6d0506d0416d0336d0246d0156d0076cff86cfea6cfdb6cfcd6cfbf6cfb06,
        0xcfa26cf946cf866cf786cf6a6cf5c6cf4e6cf406cf326cf246cf176cf096cefb,
        0x6ceee6cee06ced36cec66ceb86ceab6ce9e6ce916ce836ce766ce696ce5c6ce4,
        0xf6ce436ce366ce296ce1c6ce106ce036cdf66cdea6cddd6cdd16cdc56cdb86cd,
        0xac6cda06cd946cd876cd7b6cd6f6cd636cd586cd4c6cd406cd346cd286cd1d6c,
        0xd116cd066ccfa6ccef6cce36ccd86cccd6ccc16ccb66ccab6cca06cc956cc8a6,
        0xcc7f6cc746cc696cc5e6cc546cc496cc3e6cc346cc296cc1f6cc146cc0a6cc00,
        0x6cbf56cbeb6cbe16cbd76cbcd6cbc36cbb96cbaf6cba56cb9b6cb916cb886cb7,
        0xe6cb746cb6b6cb616cb586cb4e6cb456cb3c6cb326cb296cb206cb176cb0e6cb,
        0x056cafc6caf36caea6cae16cad86cad06cac76cabe6cab66caad6caa56ca9c6c,
        0xa946ca8c6ca836ca7b6ca736ca6b6ca636ca5b6ca536ca4b6ca436ca3b6ca346,
        0xca2c6ca246ca1d6ca156ca0e6ca066c9ff6c9f76c9f06c9e96c9e26c9db6c9d3,
        0x6c9cc6c9c56c9bf6c9b86c9b16c9aa6c9a36c99d6c9966c98f6c9896c9826c97,
        0xc6c9766c96f6c9696c9636c95d6c9576c9516c94b6c9456c93f6c9396c9336c9,
        0x2d6c9286c9226c91c6c9176c9116c90c6c9076c9016c8fc6c8f76c8f26c8ec6c,
        0x8e76c8e26c8dd6c8d96c8d46c8cf6c8ca6c8c56c8c16c8bc6c8b86c8b36c8af6,
        0xc8aa6c8a66c8a26c89e6c8996c8956c8916c88d6c8896c8866c8826c87e6c87a,
        0x6c8776c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8416c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffb79fe679fbd79f8079f2f79ecc79e5779dd079d3879c9179bdc79b1979a4,
        0xa7996f7988a7979c796a5795a7794a3793997928a791777906178f4878e2c78d,
        0x0f78bf178ad2789b2788937877478655785387841c78300781e7780cf77fb877,
        0xea477d9277c8177b7377a687795e77857777527764f7754f77451773567725d7,
        0x71667707276f8076e9176da476cb976bd176aeb76a0776926768477676a7668f,
        0x765b7764e07640c7633a762697619b760cf7600575f3d75e7675db275cef75c2,
        0xe75b7075ab2759f77593d75885757cf7571a75667755b67550675458753ab753,
        0x0075256751ae751077506174fbd74f1b74e7974dd974d3b74c9d74c0174b6674,
        0xacd74a347499d7490774872747df7474c746bb7462b7459c7450e74481743f57,
        0x436a742e074257741cf74148740c27403d73fb973f3673eb473e3373db273d33,
        0x73cb473c3673bb973b3d73ac273a48739ce73955738dd73866737ef7377a7370,
        0x5736907361d735aa73538734c773456733e673377733087329a7322d731c1731,
        0x55730e97307f7301572fab72f4272eda72e7372e0c72da572d3f72cda72c7572,
        0xc1172bae72b4b72ae872a8672a25729c47296472904728a572846727e77278a7,
        0x272c726cf7267372617725bc7256172507724ad72453723fa723a172349722f1,
        0x7229a72243721ed7219772141720ec720977204371fef71f9c71f4871ef671ea,
        0x371e5171e0071daf71d5e71d0d71cbd71c6e71c1e71bcf71b8171b3271ae571a,
        0x9771a4a719fd719b07196471918718cd7188271837717ed717a2717597170f71,
        0x6c67167d71634715ec715a47155c71515714ce7148771441713fb713b57136f7,
        0x132a712e5712a07125c71217711d4711907114d7110a710c7710847104271000,
        0x70fbe70f7d70f3c70efb70eba70e7970e3970df970dba70d7a70d3b70cfc70cb,
        0xd70c7f70c4070c0270bc570b8770b4a70b0d70ad070a9370a5770a1b709df709,
        0xa3709677092c708f1708b67087c7084170807707cd707937075a70720706e770,
        0x6ae706757063d70604705cc705947055d70525704ee704b67048070449704127,
        0x03dc703a67036f7033a70304702cf70299702647022f701fb701c6701927015d,
        0x70129700f5700c27008e7005b700286fff56ffc26ff8f6ff5d6ff2b6fef86fec,
        0x66fe956fe636fe316fe006fdcf6fd9e6fd6d6fd3c6fd0c6fcdc6fcab6fc7b6fc,
        0x4b6fc1c6fbec6fbbd6fb8d6fb5e6fb2f6fb006fad26faa36fa756fa466fa186f,
        0x9ea6f9bd6f98f6f9616f9346f9076f8da6f8ad6f8806f8536f8276f7fa6f7ce6,
        0xf7a26f7766f74a6f71e6f6f36f6c76f69c6f6716f6466f61b6f5f06f5c56f59b,
        0x6f5706f5466f51c6f4f26f4c86f49e6f4756f44b6f4226f3f86f3cf6f3a66f37,
        0xd6f3556f32c6f3036f2db6f2b36f28a6f2626f23a6f2136f1eb6f1c36f19c6f1,
        0x746f14d6f1266f0ff6f0d86f0b16f08b6f0646f03e6f0176eff16efcb6efa56e,
        0xf7f6ef596ef346ef0e6eee96eec36ee9e6ee796ee546ee2f6ee0a6ede56edc16,
        0xed9c6ed786ed546ed2f6ed0b6ece76ecc36eca06ec7c6ec586ec356ec126ebee,
        0x6ebcb6eba86eb856eb626eb3f6eb1d6eafa6ead86eab56ea936ea716ea4f6ea2,
        0xd6ea0b6e9e96e9c76e9a66e9846e9636e9416e9206e8ff6e8de6e8bd6e89c6e8,
        0x7b6e85a6e83a6e8196e7f96e7d86e7b86e7986e7786e7586e7386e7186e6f96e,
        0x6d96e6b96e69a6e67b6e65b6e63c6e61d6e5fe6e5df6e5c06e5a16e5836e5646,
        0xe5466e5276e5096e4eb6e4cc6e4ae6e4906e4726e4546e4376e4196e3fb6e3de,
        0x6e3c06e3a36e3866e3696e34b6e32e6e3116e2f56e2d86e2bb6e29e6e2826e26,
        0x56e2496e22d6e2106e1f46e1d86e1bc6e1a06e1846e1686e14d6e1316e1166e0,
        0xfa6e0df6e0c36e0a86e08d6e0726e0576e03c6e0216e0066dfeb6dfd16dfb66d,
        0xf9b6df816df676df4c6df326df186defe6dee46deca6deb06de966de7c6de636,
        0xde496de306de166ddfd6dde46ddca6ddb16dd986dd7f6dd666dd4d6dd346dd1c,
        0x6dd036dcea6dcd26dcb96dca16dc886dc706dc586dc406dc286dc106dbf86dbe,
        0x06dbc86dbb06db996db816db6a6db526db3b6db236db0c6daf56dade6dac76da,
        0xb06da996da826da6b6da546da3d6da276da106d9fa6d9e36d9cd6d9b76d9a06d,
        0x98a6d9746d95e6d9486d9326d91c6d9066d8f16d8db6d8c56d8b06d89a6d8856,
        0xd86f6d85a6d8456d8306d81a6d8056d7f06d7db6d7c76d7b26d79d6d7886d774,
        0x6d75f6d74a6d7366d7226d70d6d6f96d6e56d6d16d6bc6d6a86d6946d6816d66,
        0xd6d6596d6456d6316d61e6d60a6d5f76d5e36d5d06d5bc6d5a96d5966d5836d5,
        0x706d55d6d54a6d5376d5246d5116d4fe6d4eb6d4d96d4c66d4b46d4a16d48f6d,
        0x47c6d46a6d4586d4466d4346d4216d40f6d3fd6d3ec6d3da6d3c86d3b66d3a46,
        0xd3936d3816d3706d35e6d34d6d33b6d32a6d3196d3086d2f76d2e56d2d46d2c3,
        0x6d2b36d2a26d2916d2806d26f6d25f6d24e6d23e6d22d6d21d6d20c6d1fc6d1e,
        0xc6d1dc6d1cb6d1bb6d1ab6d19b6d18b6d17b6d16c6d15c6d14c6d13c6d12d6d1,
        0x1d6d10e6d0fe6d0ef6d0df6d0d06d0c16d0b26d0a36d0936d0846d0756d0676d,
        0x0586d0496d03a6d02b6d01d6d00e6cfff6cff16cfe36cfd46cfc66cfb76cfa96,
        0xcf9b6cf8d6cf7f6cf716cf636cf556cf476cf396cf2b6cf1e6cf106cf026cef5,
        0x6cee76ceda6cecc6cebf6ceb26cea46ce976ce8a6ce7d6ce706ce636ce566ce4,
        0x96ce3c6ce2f6ce236ce166ce096cdfd6cdf06cde46cdd76cdcb6cdbe6cdb26cd,
        0xa66cd9a6cd8e6cd816cd756cd696cd5e6cd526cd466cd3a6cd2e6cd236cd176c,
        0xd0b6cd006ccf46cce96ccde6ccd26ccc76ccbc6ccb16cca66cc9a6cc8f6cc846,
        0xcc7a6cc6f6cc646cc596cc4e6cc446cc396cc2f6cc246cc1a6cc0f6cc056cbfa,
        0x6cbf06cbe66cbdc6cbd26cbc86cbbe6cbb46cbaa6cba06cb966cb8c6cb836cb7,
        0x96cb6f6cb666cb5c6cb536cb4a6cb406cb376cb2e6cb246cb1b6cb126cb096cb,
        0x006caf76caee6cae56cadd6cad46cacb6cac36caba6cab16caa96caa16ca986c,
        0xa906ca886ca7f6ca776ca6f6ca676ca5f6ca576ca4f6ca476ca3f6ca376ca306,
        0xca286ca206ca196ca116ca0a6ca026c9fb6c9f46c9ec6c9e56c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b46c9ad6c9a76c9a06c9996c9936c98c6c9866c97f6c97,
        0x96c9726c96c6c9666c9606c95a6c9546c94e6c9486c9426c93c6c9366c9306c9,
        0x2a6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cd6c8c86c8c36c8bf6c8ba6c8b56c8b16c8ad6,
        0xc8a86c8a46c8a06c89c6c8976c8936c88f6c88b6c8876c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c85a6c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83d6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 200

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
        checkHeight grid (reachTick 146 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 200 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 200 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 200 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 200 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 200 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 200 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P200
