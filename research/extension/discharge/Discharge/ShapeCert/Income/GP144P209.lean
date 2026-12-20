import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3d97c3637c2a37c19f7c05c7bee87bd3f7bb757b98b7b7897b5757b35,
        0x77b1307af057acd77aaae7a8877a6677a44d7a2397a02e79e2d79c3479a43798,
        0x5c7967f794ab792e07911d78f6478db378c0c78a6c788d578744785bc7843c78,
        0x2c27815077fe477e7e77d1f77bc777a7577928777e07769f775637742c772f97,
        0x71cc770a376f7f76e6076d4576c2e76b1a76a0c76901767fa766f6765f6764f9,
        0x764007630a76218761287603c75f5275e6c75d8875ca775bc975aee75a157593,
        0xf7586a75799756ca755fd755337546a753a4752e07521e7515e750a074fe474f,
        0x2a74e7274dbc74d0774c5574ba374af474a477499b748f074847747a0746fb74,
        0x656745b37451274472743d4743377429b7420174167740cf7403973fa373f0f7,
        0x3e7c73deb73d5a73ccb73c3c73baf73b2373a9873a0e73985738fd73877737f1,
        0x7376c736e873665735e373562734e273463733e473367732ea7326f731f47317,
        0xa73100730887301072f9a72f2472eae72e3a72dc672d5372ce172c6f72bff72b,
        0x8f72b1f72ab072a42729d572968728fc7289172826727bc72753726ea7268272,
        0x61a725b37254d724e7724827241d723b972355722f2722907222e721cd7216c7,
        0x210c720ac7204d71fee71f9071f3271ed571e7871e1c71dc071d6571d0a71cb0,
        0x71c5671bfd71ba471b4b71af371a9c71a44719ee7199771942718ec718977184,
        0x3717ee7179b71747716f4716a27164f715fe715ac7155b7150a714ba7146a714,
        0x1b713cc7137d7132e712e07129271245711f8711ab7115f71113710c77107c71,
        0x03170fe670f9c70f5270f0870ebf70e7670e2d70de570d9d70d5570d0d70cc67,
        0x0c7f70c3970bf270bac70b6770b2170adc70a9770a5270a0e709ca7098670943,
        0x70900708bd7087a70838707f6707b47077270731706f0706af7066e7062e705e,
        0xe705ae7056e7052f704f0704b17047370434703f6703b87037b7033d70300702,
        0xc3702867024a7020d701d1701967015a7011f700e3700a87006e700336fff96f,
        0xfbf6ff856ff4b6ff126fed86fe9f6fe666fe2e6fdf56fdbd6fd856fd4d6fd166,
        0xfcde6fca76fc706fc396fc026fbcc6fb956fb5f6fb296faf46fabe6fa896fa53,
        0x6fa1e6f9ea6f9b56f9806f94c6f9186f8e46f8b06f87d6f8496f8166f7e36f7b,
        0x06f77d6f74b6f7186f6e66f6b46f6826f6506f61f6f5ed6f5bc6f58b6f55a6f5,
        0x296f4f96f4c86f4986f4686f4386f4086f3d86f3a96f3796f34a6f31b6f2ec6f,
        0x2bd6f28f6f2606f2326f2046f1d66f1a86f17a6f14c6f11f6f0f16f0c46f0976,
        0xf06a6f03e6f0116efe46efb86ef8c6ef606ef346ef086eedc6eeb16ee856ee5a,
        0x6ee2f6ee046edd96edae6ed846ed596ed2f6ed056ecda6ecb06ec876ec5d6ec3,
        0x36ec0a6ebe06ebb76eb8e6eb656eb3c6eb136eaeb6eac26ea9a6ea726ea4a6ea,
        0x226e9fa6e9d26e9aa6e9836e95b6e9346e90d6e8e66e8bf6e8986e8716e84a6e,
        0x8246e7fd6e7d76e7b16e78b6e7656e73f6e7196e6f36e6ce6e6a86e6836e65e6,
        0xe6396e6146e5ef6e5ca6e5a56e5816e55c6e5386e5146e4f06e4cc6e4a86e484,
        0x6e4606e43c6e4196e3f56e3d26e3af6e38c6e3686e3456e3236e3006e2dd6e2b,
        0xb6e2986e2766e2546e2316e20f6e1ed6e1cb6e1aa6e1886e1666e1456e1236e1,
        0x026e0e16e0c06e09f6e07e6e05d6e03c6e01b6dffb6dfda6dfba6df9a6df796d,
        0xf596df396df196def96ded96deba6de9a6de7b6de5b6de3c6de1d6ddfd6ddde6,
        0xddbf6dda06dd826dd636dd446dd266dd076dce96dcca6dcac6dc8e6dc706dc52,
        0x6dc346dc166dbf86dbdb6dbbd6dba06db826db656db486db2a6db0d6daf06dad,
        0x36dab66da9a6da7d6da606da446da276da0b6d9ef6d9d26d9b66d99a6d97e6d9,
        0x626d9466d92b6d90f6d8f36d8d86d8bc6d8a16d8866d86a6d84f6d8346d8196d,
        0x7fe6d7e36d7c86d7ae6d7936d7796d75e6d7446d7296d70f6d6f56d6db6d6c16,
        0xd6a76d68d6d6736d6596d63f6d6266d60c6d5f36d5d96d5c06d5a76d58d6d574,
        0x6d55b6d5426d5296d5106d4f76d4df6d4c66d4ad6d4956d47d6d4646d44c6d43,
        0x46d41b6d4036d3eb6d3d36d3bb6d3a36d38c6d3746d35c6d3456d32d6d3166d2,
        0xfe6d2e76d2d06d2b96d2a26d28a6d2746d25d6d2466d22f6d2186d2026d1eb6d,
        0x1d46d1be6d1a86d1916d17b6d1656d14f6d1386d1226d10c6d0f76d0e16d0cb6,
        0xd0b56d0a06d08a6d0746d05f6d04a6d0346d01f6d00a6cff56cfe06cfca6cfb6,
        0x6cfa16cf8c6cf776cf626cf4e6cf396cf246cf106cefc6cee76ced36cebf6cea,
        0xa6ce966ce826ce6e6ce5a6ce466ce336ce1f6ce0b6cdf86cde46cdd06cdbd6cd,
        0xaa6cd966cd836cd706cd5c6cd496cd366cd236cd106ccfd6cceb6ccd86ccc56c,
        0xcb26cca06cc8d6cc7b6cc686cc566cc446cc316cc1f6cc0d6cbfb6cbe96cbd76,
        0xcbc56cbb36cba26cb906cb7e6cb6c6cb5b6cb496cb386cb266cb156cb046caf3,
        0x6cae16cad06cabf6caae6ca9d6ca8c6ca7b6ca6b6ca5a6ca496ca396ca286ca1,
        0x86ca076c9f76c9e66c9d66c9c66c9b66c9a56c9956c9856c9756c9656c9566c9,
        0x466c9366c9266c9176c9076c8f76c8e86c8d96c8c96c8ba6c8ab6c89b6c88c6c,
        0x87d6c86e6c85f6c8506c8416c8326c8236c8156c8066c7f76c7e96c7da6c7cc6,
        0xc7bd6c7af6c7a16c7926c7846c7766c7686c75a6c74c6c73e6c7306c7226c714,
        0x6c7076c6f96c6eb6c6de6c6d06c6c36c6b56c6a86c69b6c68d6c6806c6736c66,
        0x66c6596c64c6c63f6c6326c6256c6186c60c6c5ff6c5f26c5e66c5d96c5cd6c5,
        0xc06c5b46c5a86c59b6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5236c5186c50c6c5006c4f56c4e96c4de6c4d26c4c76c4bc6c4b06c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44e6c4436c4386c42e6c4236c4186c40e,
        0x6c4036c3f96c3ef6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3816c3776c36d6c3646c35a6c3516c3476c33e6c3346c32b6c3226c3196c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2da6c2d16c2c86c2bf6c2b76c2ae6c2a66c,
        0x29d6c2956c28c6c2846c27c6c2746c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2346c22c6c2246c21d6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1626c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e66c0e16c0dc6c0d76c0d26c0cd6c0c86c0c46c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0846c0806c07c,
        0x6c0786c0756c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0216c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3ec7c39e7c3037c2207c0fc7bf9f7be117bc577ba7d7b8867b67b7b4617b23,
        0xf7b0167ade97abbe7a9967a7737a5557a33e7a12f79f2979d2d79b387994c797,
        0x6a79592793c2791fb7903d78e8978cdd78b397899e7880a7867e784fa7837d78,
        0x2077809877f2f77dcd77c7277b1c779cd778837773e775ff774c677391772617,
        0x71367701076eee76dd176cb876ba376a92769857687c7677776675765777647c,
        0x76384762907619f760b175fc675ede75df975d1775c3875b5b75a81759a9758d,
        0x475801757317566375597754ce75407753427527f751be750ff7504274f8774e,
        0xce74e1774d6174cae74bfc74b4b74a9d749f0749457489b747f37474d746a874,
        0x60474562744c27442374385742e87424d741b47411b7408473fee73f5973ec67,
        0x3e3373da273d1273c8373bf673b6973add73a53739ca73941738ba73833737ae,
        0x7372a736a673624735a273522734a273423733a573328732ac73231731b67313,
        0xd730c47304c72fd572f5e72ee972e7472e0072d8c72d1a72ca872c3772bc672b,
        0x5772ae872a7972a0c7299f72932728c67285b727f1727877271e726b67264e72,
        0x5e6725807251a724b47244f723eb7238772324722c17225f721fd7219c7213c7,
        0x20dc7207c7201d71fbf71f6171f0371ea671e4a71dee71d9371d3871cdd71c83,
        0x71c2971bd071b7771b1f71ac771a7071a19719c37196c71917718c27186d7181,
        0x8717c4717717171e716cb7167871626715d57158471533714e27149271442713,
        0xf3713a47135571307712b97126c7121f711d27118571139710ed710a27105771,
        0x00c70fc170f7770f2d70ee470e9a70e5170e0970dc170d7970d3170cea70ca37,
        0x0c5c70c1570bcf70b8970b4470afe70ab970a7570a30709ec709a87096570921,
        0x708de7089b7085970817707d5707937075170710706cf7068f7064e7060e705c,
        0xe7058e7054f70510704d1704927045370415703d7703997035c7031e702e1702,
        0xa5702687022c701ef701b3701787013c70101700c67008b70050700166ffdc6f,
        0xfa26ff686ff2e6fef56febc6fe836fe4a6fe126fdd96fda16fd696fd316fcfa6,
        0xfcc26fc8b6fc546fc1d6fbe76fbb06fb7a6fb446fb0e6fad96faa36fa6e6fa39,
        0x6fa046f9cf6f99b6f9666f9326f8fe6f8ca6f8966f8636f8306f7fc6f7c96f79,
        0x76f7646f7316f6ff6f6cd6f69b6f6696f6376f6066f5d56f5a36f5726f5426f5,
        0x116f4e06f4b06f4806f4506f4206f3f06f3c06f3916f3626f3326f3036f2d56f,
        0x2a66f2776f2496f21b6f1ed6f1bf6f1916f1636f1356f1086f0db6f0ae6f0816,
        0xf0546f0276effb6efce6efa26ef766ef4a6ef1e6eef26eec76ee9b6ee706ee44,
        0x6ee196edee6edc46ed996ed6e6ed446ed1a6ecef6ecc56ec9c6ec726ec486ec1,
        0xf6ebf56ebcc6eba36eb7a6eb516eb286eaff6ead76eaae6ea866ea5e6ea366ea,
        0x0e6e9e66e9be6e9966e96f6e9476e9206e8f96e8d26e8ab6e8846e85e6e8376e,
        0x8106e7ea6e7c46e79e6e7786e7526e72c6e7066e6e16e6bb6e6966e6716e64b6,
        0xe6266e6016e5dd6e5b86e5936e56f6e54a6e5266e5026e4de6e4ba6e4966e472,
        0x6e44e6e42a6e4076e3e46e3c06e39d6e37a6e3576e3346e3116e2ef6e2cc6e2a,
        0x96e2876e2656e2426e2206e1fe6e1dc6e1ba6e1996e1776e1566e1346e1136e0,
        0xf16e0d06e0af6e08e6e06d6e04c6e02c6e00b6dfea6dfca6dfaa6df896df696d,
        0xf496df296df096dee96deca6deaa6de8a6de6b6de4c6de2c6de0d6ddee6ddcf6,
        0xddb06dd916dd726dd536dd356dd166dcf86dcd96dcbb6dc9d6dc7f6dc616dc43,
        0x6dc256dc076dbea6dbcc6dbae6db916db736db566db396db1c6daff6dae26dac,
        0x56daa86da8b6da6f6da526da366da196d9fd6d9e16d9c46d9a86d98c6d9706d9,
        0x546d9396d91d6d9016d8e66d8ca6d8af6d8936d8786d85d6d8426d8276d80c6d,
        0x7f16d7d66d7bb6d7a06d7866d76b6d7516d7366d71c6d7026d6e86d6ce6d6b46,
        0xd69a6d6806d6666d64c6d6326d6196d5ff6d5e66d5cc6d5b36d59a6d5816d568,
        0x6d54f6d5366d51d6d5046d4eb6d4d26d4ba6d4a16d4896d4706d4586d4406d42,
        0x76d40f6d3f76d3df6d3c76d3af6d3986d3806d3686d3516d3396d3226d30a6d2,
        0xf36d2db6d2c46d2ad6d2966d27f6d2686d2516d23a6d2246d20d6d1f66d1e06d,
        0x1c96d1b36d19c6d1866d1706d15a6d1436d12d6d1176d1016d0ec6d0d66d0c06,
        0xd0aa6d0956d07f6d06a6d0546d03f6d02a6d0146cfff6cfea6cfd56cfc06cfab,
        0x6cf966cf816cf6d6cf586cf436cf2f6cf1a6cf066cef16cedd6cec96ceb56cea,
        0x06ce8c6ce786ce646ce506ce3d6ce296ce156ce016cdee6cdda6cdc76cdb36cd,
        0xa06cd8d6cd796cd666cd536cd406cd2d6cd1a6cd076ccf46cce16ccce6ccbc6c,
        0xca96cc976cc846cc726cc5f6cc4d6cc3b6cc286cc166cc046cbf26cbe06cbce6,
        0xcbbc6cbaa6cb996cb876cb756cb646cb526cb416cb2f6cb1e6cb0c6cafb6caea,
        0x6cad96cac86cab76caa66ca956ca846ca736ca626ca526ca416ca306ca206ca0,
        0xf6c9ff6c9ee6c9de6c9ce6c9be6c9ad6c99d6c98d6c97d6c96d6c95d6c94e6c9,
        0x3e6c92e6c91e6c90f6c8ff6c8f06c8e06c8d16c8c16c8b26c8a36c8946c8856c,
        0x8766c8666c8576c8496c83a6c82b6c81c6c80d6c7ff6c7f06c7e26c7d36c7c56,
        0xc7b66c7a86c79a6c78b6c77d6c76f6c7616c7536c7456c7376c7296c71b6c70e,
        0x6c7006c6f26c6e56c6d76c6ca6c6bc6c6af6c6a16c6946c6876c67a6c66d6c65,
        0xf6c6526c6456c6386c62c6c61f6c6126c6056c5f96c5ec6c5df6c5d36c5c66c5,
        0xba6c5ae6c5a16c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c5296c,
        0x51d6c5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c16c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43d6c4336c4286c41e6c4136c409,
        0x6c3fe6c3f46c3ea6c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x56c37c6c3726c3686c35f6c3556c34c6c3426c3396c3306c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cc6c2c46c2bb6c2b26c2aa6c2a16c,
        0x2996c2916c2886c2806c2786c26f6c2676c25f6c2576c24f6c2476c23f6c2386,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1de6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11e6c1186c1126c10d6c1086c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 209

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
        checkHeight grid (reachTick 144 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 209 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 209 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 209 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 209 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 209 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 209 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P209
