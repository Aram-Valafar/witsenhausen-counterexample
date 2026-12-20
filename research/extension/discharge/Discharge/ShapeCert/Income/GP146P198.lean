import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f8797e0797b87978079739796e5796817961079591795067946f793c,
        0xd793217926a791ab790e37901478f3f78e6278d8078c9a78baf78ac0789ce788,
        0xd9787e1786e8785ed784f0783f2782f4781f6780f877ffa77efc77dfe77d0277,
        0xc0677b0b77a1277919778227772d77638775467745577366772787718c770a27,
        0x6fba76ed476def76d0d76c2c76b4d76a7076995768bc767e47670f7663b76569,
        0x76499763cb762ff762347616c760a575fe075f1c75e5a75d9a75cdc75c1f75b6,
        0x475aaa759f37593c75887757d47572375672755c4755167546b753c075317752,
        0x70751ca751257508174fdf74f3e74e9f74e0074d6374cc774c2d74b9374afb74,
        0xa64749ce74939748a67481374782746f274662745d474547744bb74430743a57,
        0x431c742947420d74187741017407d73ffa73f7773ef573e7573df573d7673cf7,
        0x73c7a73bfe73b8273b0773a8d73a147399b73923738ac73836737c17374c736d,
        0x873665735f2735807350f7349f7342f733c073352732e4732777320a7319e731,
        0x33730c97305f72ff572f8d72f2472ebd72e5672df072d8a72d2472cc072c5c72,
        0xbf872b9572b3372ad172a6f72a0e729ae7294e728ef7289072832727d4727777,
        0x271a726bd7266172606725ab72551724f67249d72444723eb723937233b722e4,
        0x7228d72236721e07218a72135720e07208c7203871fe471f9171f3e71eec71e9,
        0xa71e4871df771da671d5571d0571cb571c6671c1771bc871b7a71b2c71ade71a,
        0x9171a44719f7719ab7195f71913718c87187d71832717e87179e717547170b71,
        0x6c27167971631715e9715a17155a71512714cc714857143f713f9713b37136e7,
        0x1328712e47129f7125b71217711d37118f7114c71109710c7710847104271000,
        0x70fbf70f7d70f3c70efb70ebb70e7a70e3a70dfa70dbb70d7b70d3c70cfd70cb,
        0xf70c8070c4270c0470bc770b8970b4c70b0f70ad270a9670a5970a1d709e2709,
        0xa67096a7092f708f4708ba7087f708457080a707d1707977075d70724706eb70,
        0x6b2706797064170609705d1705997056170529704f2704bb704847044d704177,
        0x03e1703aa703747033f70309702d47029e702697023570200701cb7019770163,
        0x7012f700fb700c770094700617002e6fffb6ffc86ff956ff636ff316fefe6fec,
        0xd6fe9b6fe696fe386fe066fdd56fda46fd746fd436fd126fce26fcb26fc826fc,
        0x526fc226fbf36fbc36fb946fb656fb366fb076fad86faaa6fa7c6fa4d6fa1f6f,
        0x9f16f9c46f9966f9686f93b6f90e6f8e16f8b46f8876f85a6f82e6f8026f7d56,
        0xf7a96f77d6f7516f7266f6fa6f6cf6f6a36f6786f64d6f6226f5f76f5cd6f5a2,
        0x6f5786f54e6f5246f4fa6f4d06f4a66f47c6f4536f4296f4006f3d76f3ae6f38,
        0x56f35c6f3346f30b6f2e36f2ba6f2926f26a6f2426f21a6f1f36f1cb6f1a46f1,
        0x7c6f1556f12e6f1076f0e06f0b96f0936f06c6f0466f01f6eff96efd36efad6e,
        0xf876ef616ef3c6ef166eef16eecb6eea66ee816ee5c6ee376ee126edee6edc96,
        0xeda46ed806ed5c6ed386ed136ecf06eccc6eca86ec846ec616ec3d6ec1a6ebf6,
        0x6ebd36ebb06eb8d6eb6a6eb486eb256eb026eae06eabd6ea9b6ea796ea576ea3,
        0x56ea136e9f16e9cf6e9ae6e98c6e96b6e9496e9286e9076e8e66e8c56e8a46e8,
        0x836e8636e8426e8226e8016e7e16e7c06e7a06e7806e7606e7406e7216e7016e,
        0x6e16e6c26e6a26e6836e6646e6446e6256e6066e5e76e5c86e5aa6e58b6e56c6,
        0xe54e6e52f6e5116e4f36e4d56e4b76e4986e47b6e45d6e43f6e4216e4046e3e6,
        0x6e3c96e3ab6e38e6e3716e3546e3376e31a6e2fd6e2e06e2c36e2a76e28a6e26,
        0xe6e2516e2356e2196e1fc6e1e06e1c46e1a86e18c6e1716e1556e1396e11e6e1,
        0x026e0e76e0cb6e0b06e0956e07a6e05f6e0446e0296e00e6dff36dfd96dfbe6d,
        0xfa36df896df6f6df546df3a6df206df066deec6ded26deb86de9e6de846de6b6,
        0xde516de386de1e6de056ddeb6ddd26ddb96dda06dd876dd6e6dd556dd3c6dd23,
        0x6dd0b6dcf26dcda6dcc16dca96dc906dc786dc606dc486dc306dc176dc006dbe,
        0x86dbd06dbb86dba06db896db716db5a6db426db2b6db146dafc6dae56dace6da,
        0xb76daa06da896da726da5c6da456da2e6da186da016d9eb6d9d46d9be6d9a86d,
        0x9926d97b6d9656d94f6d9396d9246d90e6d8f86d8e26d8cd6d8b76d8a26d88c6,
        0xd8776d8616d84c6d8376d8226d80d6d7f86d7e36d7ce6d7b96d7a46d78f6d77b,
        0x6d7666d7526d73d6d7296d7146d7006d6ec6d6d86d6c46d6b06d69c6d6886d67,
        0x46d6606d64c6d6386d6256d6116d5fe6d5ea6d5d76d5c36d5b06d59d6d58a6d5,
        0x776d5646d5516d53e6d52b6d5186d5056d4f26d4e06d4cd6d4ba6d4a86d4966d,
        0x4836d4716d45f6d44c6d43a6d4286d4166d4046d3f26d3e06d3ce6d3bd6d3ab6,
        0xd3996d3886d3766d3656d3536d3426d3316d31f6d30e6d2fd6d2ec6d2db6d2ca,
        0x6d2b96d2a86d2976d2866d2766d2656d2556d2446d2336d2236d2136d2026d1f,
        0x26d1e26d1d26d1c26d1b16d1a16d1916d1826d1726d1626d1526d1426d1336d1,
        0x236d1146d1046d0f56d0e56d0d66d0c76d0b86d0a96d0996d08a6d07b6d06c6d,
        0x05e6d04f6d0406d0316d0226d0146d0056cff76cfe86cfda6cfcc6cfbd6cfaf6,
        0xcfa16cf936cf846cf766cf686cf5a6cf4d6cf3f6cf316cf236cf156cf086cefa,
        0x6ceed6cedf6ced26cec46ceb76ceaa6ce9d6ce8f6ce826ce756ce686ce5b6ce4,
        0xe6ce416ce356ce286ce1b6ce0e6ce026cdf56cde96cddc6cdd06cdc46cdb76cd,
        0xab6cd9f6cd936cd876cd7a6cd6e6cd636cd576cd4b6cd3f6cd336cd286cd1c6c,
        0xd106cd056ccf96ccee6cce26ccd76cccc6ccc16ccb56ccaa6cc9f6cc946cc896,
        0xcc7e6cc736cc686cc5e6cc536cc486cc3e6cc336cc296cc1e6cc146cc096cbff,
        0x6cbf56cbea6cbe06cbd66cbcc6cbc26cbb86cbae6cba46cb9a6cb916cb876cb7,
        0xd6cb746cb6a6cb616cb576cb4e6cb446cb3b6cb326cb286cb1f6cb166cb0d6cb,
        0x046cafb6caf26cae96cae16cad86cacf6cac66cabe6cab56caad6caa46ca9c6c,
        0xa946ca8b6ca836ca7b6ca736ca6b6ca626ca5a6ca526ca4b6ca436ca3b6ca336,
        0xca2c6ca246ca1c6ca156ca0d6ca066c9fe6c9f76c9f06c9e96c9e16c9da6c9d3,
        0x6c9cc6c9c56c9be6c9b76c9b16c9aa6c9a36c99c6c9966c98f6c9896c9826c97,
        0xc6c9756c96f6c9696c9636c95c6c9566c9506c94a6c9446c93e6c9396c9336c9,
        0x2d6c9276c9226c91c6c9176c9116c90c6c9066c9016c8fc6c8f76c8f16c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d46c8cf6c8ca6c8c56c8c16c8bc6c8b86c8b36c8af6,
        0xc8aa6c8a66c8a26c89e6c8996c8956c8916c88d6c8896c8856c8826c87e6c87a,
        0x6c8766c8736c86f6c86c6c8686c8656c8626c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8406c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81b6c8196c8176c8166c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fc797ec797cc7979c7975d7970f796b379648795d07954b794ba7941d7937,
        0x6792c57920a791467907b78fa978ed078df178d0c78c2478b3778a4678952788,
        0x5c78764786697856d784707837278274781767807877f7a77e7c77d7f77c8377,
        0xb8877a8e779957789d777a6776b2775be774cc773dc772ee77201771167702d7,
        0x6f4676e6176d7d76c9b76bbc76ade76a02769277684f76779766a4765d276501,
        0x764327636576299761d0761087604275f7d75ebb75dfa75d3b75c7d75bc175b0,
        0x775a4e75997758e17582d7577b756ca7561b7556d754c0754157536b752c3752,
        0x1c75177750d37503074f8e74eee74e4f74db174d1574c7a74be074b4774aaf74,
        0xa1974983748ef7485c747ca74739746aa7461b7458d7450074475743ea743617,
        0x42d874250741ca74144740bf7403b73fb873f3673eb573e3473db573d3673cb9,
        0x73c3c73bc073b4473aca73a50739d77395f738e873871737fb73786737127369,
        0xe7362b735b973548734d773467733f7733897331a732ad73240731d473169730,
        0xfe730937302a72fc172f5872ef072e8972e2372dbd72d5772cf272c8e72c2a72,
        0xbc672b6472b0272aa072a3f729de7297e7291e728bf7286172803727a5727487,
        0x26eb7268f72634725d87257e72523724ca7247072417723bf723677230f722b8,
        0x722617220b721b5721607210b720b6720627200e71fba71f6771f1571ec371e7,
        0x171e1f71dce71d7d71d2d71cdd71c8d71c3e71bef71ba171b5371b0571ab771a,
        0x6a71a1d719d17198571939718ee718a2718587180d717c37177971730716e771,
        0x69e716557160d715c57157d71536714ef714a8714627141c713d6713907134b7,
        0x1306712c17127d71239711f5711b17116e7112b710e8710a5710637102170fdf,
        0x70f9e70f5d70f1c70edb70e9a70e5a70e1a70ddb70d9b70d5c70d1d70cde70ca,
        0x070c6170c2370be670ba870b6b70b2e70af170ab470a7870a3b709ff709c4709,
        0x887094d70912708d77089c7086270828707ed707b47077a7074170707706ce70,
        0x6967065d70625705ed705b57057d705457050e704d7704a07046970432703fc7,
        0x03c57038f7035a70324702ee702b9702847024f7021a701e6701b17017d70149,
        0x70115700e1700ae7007a70047700146ffe16ffaf6ff7c6ff4a6ff176fee56feb,
        0x46fe826fe506fe1f6fdee6fdbd6fd8c6fd5b6fd2b6fcfa6fcca6fc9a6fc6a6fc,
        0x3a6fc0a6fbdb6fbac6fb7c6fb4d6fb1f6faf06fac16fa936fa646fa366fa086f,
        0x9da6f9ad6f97f6f9526f9246f8f76f8ca6f89d6f8716f8446f8186f7eb6f7bf6,
        0xf7936f7676f73c6f7106f6e46f6b96f68e6f6636f6386f60d6f5e26f5b86f58d,
        0x6f5636f5396f50f6f4e56f4bb6f4916f4686f43e6f4156f3ec6f3c26f39a6f37,
        0x16f3486f31f6f2f76f2cf6f2a66f27e6f2566f22e6f2076f1df6f1b76f1906f1,
        0x696f1426f11b6f0f46f0cd6f0a66f07f6f0596f0336f00c6efe66efc06ef9a6e,
        0xf746ef4f6ef296ef036eede6eeb96ee946ee6e6ee4a6ee256ee006eddb6edb76,
        0xed926ed6e6ed4a6ed266ed016ecde6ecba6ec966ec726ec4f6ec2b6ec086ebe5,
        0x6ebc26eb9f6eb7c6eb596eb366eb146eaf16eacf6eaac6ea8a6ea686ea466ea2,
        0x46ea026e9e06e9bf6e99d6e97c6e95a6e9396e9186e8f76e8d56e8b56e8946e8,
        0x736e8526e8326e8116e7f16e7d16e7b06e7906e7706e7506e7306e7116e6f16e,
        0x6d16e6b26e6936e6736e6546e6356e6166e5f76e5d86e5b96e59a6e57c6e55d6,
        0xe53f6e5206e5026e4e46e4c66e4a76e48a6e46c6e44e6e4306e4126e3f56e3d7,
        0x6e3ba6e39d6e37f6e3626e3456e3286e30b6e2ee6e2d26e2b56e2986e27c6e25,
        0xf6e2436e2276e20a6e1ee6e1d26e1b66e19a6e17e6e1636e1476e12b6e1106e0,
        0xf46e0d96e0be6e0a36e0876e06c6e0516e0366e01b6e0016dfe66dfcb6dfb16d,
        0xf966df7c6df616df476df2d6df136def96dedf6dec56deab6de916de786de5e6,
        0xde446de2b6de116ddf86dddf6ddc66ddac6dd936dd7a6dd616dd496dd306dd17,
        0x6dcfe6dce66dccd6dcb56dc9c6dc846dc6c6dc546dc3c6dc246dc0c6dbf46dbd,
        0xc6dbc46dbac6db956db7d6db656db4e6db376db1f6db086daf16dada6dac36da,
        0xac6da956da7e6da676da506da3a6da236da0c6d9f66d9e06d9c96d9b36d99d6d,
        0x9876d9706d95a6d9446d92e6d9196d9036d8ed6d8d76d8c26d8ac6d8976d8816,
        0xd86c6d8576d8426d82c6d8176d8026d7ed6d7d86d7c36d7af6d79a6d7856d771,
        0x6d75c6d7476d7336d71f6d70a6d6f66d6e26d6ce6d6ba6d6a66d6926d67e6d66,
        0xa6d6566d6426d62f6d61b6d6076d5f46d5e06d5cd6d5ba6d5a76d5936d5806d5,
        0x6d6d55a6d5476d5346d5216d50e6d4fc6d4e96d4d66d4c46d4b16d49f6d48c6d,
        0x47a6d4686d4556d4436d4316d41f6d40d6d3fb6d3e96d3d76d3c66d3b46d3a26,
        0xd3916d37f6d36d6d35c6d34b6d3396d3286d3176d3066d2f46d2e36d2d26d2c1,
        0x6d2b16d2a06d28f6d27e6d26d6d25d6d24c6d23c6d22b6d21b6d20a6d1fa6d1e,
        0xa6d1da6d1ca6d1b96d1a96d1996d18a6d17a6d16a6d15a6d14a6d13b6d12b6d1,
        0x1c6d10c6d0fd6d0ed6d0de6d0cf6d0bf6d0b06d0a16d0926d0836d0746d0656d,
        0x0566d0476d0396d02a6d01b6d00d6cffe6cff06cfe16cfd36cfc46cfb66cfa86,
        0xcf9a6cf8c6cf7d6cf6f6cf616cf536cf466cf386cf2a6cf1c6cf0f6cf016cef3,
        0x6cee66ced86cecb6cebe6ceb06cea36ce966ce896ce7c6ce6f6ce626ce556ce4,
        0x86ce3b6ce2e6ce216ce156ce086cdfc6cdef6cde36cdd66cdca6cdbd6cdb16cd,
        0xa56cd996cd8d6cd806cd746cd686cd5d6cd516cd456cd396cd2d6cd226cd166c,
        0xd0b6ccff6ccf46cce86ccdd6ccd16ccc66ccbb6ccb06cca56cc9a6cc8f6cc846,
        0xcc796cc6e6cc636cc586cc4e6cc436cc386cc2e6cc236cc196cc0e6cc046cbfa,
        0x6cbf06cbe56cbdb6cbd16cbc76cbbd6cbb36cba96cb9f6cb966cb8c6cb826cb7,
        0x86cb6f6cb656cb5c6cb526cb496cb406cb366cb2d6cb246cb1b6cb126cb096cb,
        0x006caf76caee6cae56cadc6cad36cacb6cac26caba6cab16caa96caa06ca986c,
        0xa8f6ca876ca7f6ca776ca6f6ca666ca5e6ca566ca4f6ca476ca3f6ca376ca2f6,
        0xca286ca206ca196ca116ca0a6ca026c9fb6c9f36c9ec6c9e56c9de6c9d76c9d0,
        0x6c9c96c9c26c9bb6c9b46c9ad6c9a66c9a06c9996c9926c98c6c9856c97f6c97,
        0x96c9726c96c6c9666c9606c9596c9536c94d6c9476c9416c93c6c9366c9306c9,
        0x2a6c9256c91f6c9196c9146c90e6c9096c9046c8fe6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cc6c8c86c8c36c8be6c8ba6c8b56c8b16c8ad6,
        0xc8a86c8a46c8a06c89b6c8976c8936c88f6c88b6c8876c8846c8806c87c6c878,
        0x6c8756c8716c86e6c86a6c8676c8636c8606c85d6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8456c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 198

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
        checkHeight grid (reachTick 146 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 198 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 198 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 198 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 198 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 198 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 198 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P198
