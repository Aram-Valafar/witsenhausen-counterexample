import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff578fd478f9c78f4f78eee78e7a78df078d5678cab78bef78b2578a4,
        0xd78969788797877f7867c7857178460783487822a7810977fe477ebc77d9277c,
        0x6577b3977a0a778dc777ae776807755377427772fd771d4770ac76f8776e6376,
        0xd4176c2376b05769eb768d2767bd766aa765997648b7638076277761717606d7,
        0x5f6c75e6e75d7275c7875b8275a8d7599c758ac757c0756d5755ed7550775424,
        0x753437526475188750ad74fd574eff74e2b74d5974c8a74bbc74af074a267495,
        0xe74898747d4747127465274593744d67441b74361742aa741f37413f7408c73f,
        0xdb73f2b73e7d73dd073d2573c7b73bd273b2b73a86739e27393f7389d737fd73,
        0x75e736c17362473589734ef73457733bf7332973294732007316d730db7304a7,
        0x2fbb72f2c72e9f72e1272d8772cfc72c7372bea72b6372adc72a56729d27294e,
        0x728cb72849727c872748726c87264a725cc7254f724d372458723de72364722e,
        0xb72273721fc721857210f7209a7202671fb271f3f71ecd71e5c71deb71d7b71d,
        0x0b71c9c71c2e71bc071b5471ae771a7c71a11719a67193c718d37186b7180371,
        0x79b71734716ce71668716037159e7153a714d77147471411713b07134e712ed7,
        0x128d7122d711ce7116f71110710b27105570ff870f9c70f4070ee470e8970e2e,
        0x70dd470d7a70d2170cc870c7070c1870bc070b6970b1270abc70a6670a11709b,
        0xc7096770913708bf7086b70818707c67077370721706d07067f7062e705dd705,
        0x8d7053d704ee7049f7045070402703b47036670319702cc7027f70233701e770,
        0x19b7015070105700ba70070700266ffdc6ff936ff4a6ff016feb86fe706fe286,
        0xfde16fd996fd526fd0c6fcc56fc7f6fc396fbf46fbae6fb696fb256fae06fa9c,
        0x6fa586fa146f9d16f98e6f94b6f9086f8c66f8846f8426f8006f7bf6f77e6f73,
        0xd6f6fc6f6bc6f67c6f63c6f5fc6f5bd6f57e6f53f6f5006f4c26f4846f4466f4,
        0x086f3cb6f38d6f3506f3136f2d76f29a6f25e6f2226f1e66f1ab6f1706f1346f,
        0x0fa6f0bf6f0846f04a6f0106efd66ef9d6ef636ef2a6eef16eeb86ee7f6ee476,
        0xee0f6edd76ed9f6ed676ed306ecf86ecc16ec8a6ec546ec1d6ebe76ebb06eb7a,
        0x6eb456eb0f6eada6eaa46ea6f6ea3a6ea066e9d16e99d6e9686e9346e9016e8c,
        0xd6e8996e8666e8336e8006e7cd6e79a6e7686e7356e7036e6d16e69f6e66d6e6,
        0x3c6e60b6e5d96e5a86e5776e5476e5166e4e56e4b56e4856e4556e4256e3f56e,
        0x3c66e3966e3676e3386e3096e2da6e2ac6e27d6e24f6e2216e1f26e1c56e1976,
        0xe1696e13c6e10e6e0e16e0b46e0876e05a6e02d6e0016dfd46dfa86df7c6df50,
        0x6df246def86decd6dea16de766de4a6de1f6ddf46ddc96dd9f6dd746dd4a6dd1,
        0xf6dcf56dccb6dca16dc776dc4e6dc246dbfa6dbd16dba86db7f6db566db2d6db,
        0x046dadc6dab36da8b6da626da3a6da126d9ea6d9c26d99b6d9736d94c6d9246d,
        0x8fd6d8d66d8af6d8886d8616d83b6d8146d7ee6d7c76d7a16d77b6d7556d72f6,
        0xd7096d6e36d6be6d6986d6736d64e6d6296d6036d5df6d5ba6d5956d5706d54c,
        0x6d5276d5036d4df6d4bb6d4976d4736d44f6d42b6d4086d3e46d3c16d39d6d37,
        0xa6d3576d3346d3116d2ee6d2cb6d2a96d2866d2646d2416d21f6d1fd6d1db6d1,
        0xb96d1976d1756d1546d1326d1106d0ef6d0ce6d0ac6d08b6d06a6d0496d0286d,
        0x0086cfe76cfc66cfa66cf856cf656cf456cf256cf056cee56cec56cea56ce856,
        0xce666ce466ce276ce076cde86cdc96cdaa6cd8b6cd6c6cd4d6cd2e6cd106ccf1,
        0x6ccd26ccb46cc966cc776cc596cc3b6cc1d6cbff6cbe16cbc46cba66cb886cb6,
        0xb6cb4d6cb306cb136caf56cad86cabb6ca9e6ca816ca656ca486ca2b6ca0f6c9,
        0xf26c9d66c9b96c99d6c9816c9656c9496c92d6c9116c8f56c8d96c8be6c8a26c,
        0x8876c86b6c8506c8356c8196c7fe6c7e36c7c86c7ad6c7926c7786c75d6c7426,
        0xc7286c70d6c6f36c6d96c6be6c6a46c68a6c6706c6566c63c6c6226c6096c5ef,
        0x6c5d56c5bc6c5a26c5896c5706c5566c53d6c5246c50b6c4f26c4d96c4c06c4a,
        0x86c48f6c4766c45e6c4456c42d6c4156c3fc6c3e46c3cc6c3b46c39c6c3846c3,
        0x6c6c3546c33c6c3256c30d6c2f66c2de6c2c76c2af6c2986c2816c26a6c2536c,
        0x23c6c2256c20e6c1f76c1e06c1c96c1b36c19c6c1866c16f6c1596c1436c12c6,
        0xc1166c1006c0ea6c0d46c0be6c0a86c0926c07d6c0676c0516c03c6c0266c011,
        0x6bffc6bfe66bfd16bfbc6bfa76bf926bf7d6bf686bf536bf3e6bf296bf156bf0,
        0x06beeb6bed76bec26beae6be9a6be866be716be5d6be496be356be216be0d6bd,
        0xf96bde66bdd26bdbe6bdab6bd976bd846bd706bd5d6bd4a6bd366bd236bd106b,
        0xcfd6bcea6bcd76bcc46bcb16bc9e6bc8c6bc796bc666bc546bc416bc2f6bc1d6,
        0xbc0a6bbf86bbe66bbd46bbc26bbb06bb9e6bb8c6bb7a6bb686bb566bb456bb33,
        0x6bb216bb106baff6baed6badc6baca6bab96baa86ba976ba866ba756ba646ba5,
        0x36ba426ba316ba216ba106b9ff6b9ef6b9de6b9ce6b9be6b9ad6b99d6b98d6b9,
        0x7d6b96c6b95c6b94c6b93c6b92c6b91d6b90d6b8fd6b8ed6b8de6b8ce6b8bf6b,
        0x8af6b8a06b8916b8816b8726b8636b8546b8456b8366b8276b8186b8096b7fa6,
        0xb7eb6b7dd6b7ce6b7bf6b7b16b7a26b7946b7866b7776b7696b75b6b74d6b73f,
        0x6b7306b7236b7156b7076b6f96b6eb6b6dd6b6d06b6c26b6b46b6a76b6996b68,
        0xc6b67f6b6716b6646b6576b64a6b63d6b6306b6236b6166b6096b5fc6b5ef6b5,
        0xe36b5d66b5c96b5bd6b5b06b5a46b5976b58b6b57f6b5726b5666b55a6b54e6b,
        0x5426b5366b52a6b51e6b5126b5076b4fb6b4ef6b4e46b4d86b4cd6b4c16b4b66,
        0xb4aa6b49f6b4946b4896b47d6b4726b4676b45c6b4516b4476b43c6b4316b426,
        0x6b41c6b4116b4066b3fc6b3f16b3e76b3dd6b3d26b3c86b3be6b3b46b3aa6b3a,
        0x06b3966b38c6b3826b3786b36e6b3646b35b6b3516b3486b33e6b3356b32b6b3,
        0x226b3186b30f6b3066b2fd6b2f46b2eb6b2e26b2d96b2d06b2c76b2be6b2b66b,
        0x2ad6b2a46b29c6b2936b28b6b2826b27a6b2726b2696b2616b2596b2516b2496,
        0xb2416b2396b2316b2296b2216b21a6b2126b20a6b2036b1fb6b1f46b1ec6b1e5,
        0x6b1de6b1d76b1cf6b1c86b1c16b1ba6b1b36b1ac6b1a56b19f6b1986b1916b18,
        0xa6b1846b17d6b1776b1706b16a6b1646b15d6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1216b11c6b1166b1106b10b6b1066b1006b0fb6b0f56b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffa78fe478fb878f7678f1e78eb378e3578da378d0078c4d78b8978ab8789d,
        0xb788f1787fb786fd785f6784e8783d3782b8781987807577f4f77e2677cfa77b,
        0xce77aa0779727784477715775e8774bc77391772677713f7701876ef476dd176,
        0xcb176b9376a777695d7684776733766217651176405762fb761f3760ee75fec7,
        0x5eec75def75cf475bfc75b0775a1475923758357574a756617557a75495753b3,
        0x752d3751f57511a7504174f6974e9574dc274cf174c2274b5574a8b749c2748f,
        0xb7483674773746b1745f27453474478743be743057424e74199740e57403373f,
        0x8273ed373e2673d7a73ccf73c2673b7e73ad873a3373990738ee7384d737ad73,
        0x70f73672735d67353c734a37340b73374732de73249731b67312473092730027,
        0x2f7372ee572e5872dcc72d4172cb772c2e72ba672b1f72a9972a14729907290c,
        0x7288a728087278872708726897260b7258e72511724967241b723a172327722a,
        0xf72237721c07214a720d57206071fec71f7971f0671e9471e2371db271d4371c,
        0xd371c6571bf771b8a71b1d71ab171a46719db71971719087189f71836717cf71,
        0x768717017169b71636715d17156c71509714a571443713e07137f7131e712bd7,
        0x125d711fd7119e7113f710e1710847102670fca70f6d70f1270eb670e5c70e01,
        0x70da770d4e70cf570c9c70c4470bec70b9570b3e70ae770a9170a3b709e67099,
        0x17093d708e97089570842707ef7079c7074a706f8706a77065670605705b5705,
        0x6570516704c67047870429703db7038d70340702f2702a6702597020d701c170,
        0x1767012b700e0700957004b700016ffb86ff6e6ff256fedd6fe946fe4c6fe046,
        0xfdbd6fd766fd2f6fce86fca26fc5c6fc166fbd16fb8c6fb476fb026fabe6fa7a,
        0x6fa366f9f26f9af6f96c6f9296f8e76f8a56f8636f8216f7e06f79e6f75d6f71,
        0xd6f6dc6f69c6f65c6f61c6f5dd6f59d6f55e6f5206f4e16f4a36f4656f4276f3,
        0xe96f3ac6f36f6f3326f2f56f2b86f27c6f2406f2046f1c96f18d6f1526f1176f,
        0x0dc6f0a26f0676f02d6eff36efb96ef806ef466ef0d6eed46ee9c6ee636ee2b6,
        0xedf36edbb6ed836ed4b6ed146ecdd6eca66ec6f6ec386ec026ebcc6eb956eb60,
        0x6eb2a6eaf46eabf6ea8a6ea556ea206e9eb6e9b76e9836e94e6e91a6e8e76e8b,
        0x36e8806e84c6e8196e7e66e7b46e7816e74e6e71c6e6ea6e6b86e6866e6556e6,
        0x236e5f26e5c16e5906e55f6e52e6e4fe6e4cd6e49d6e46d6e43d6e40d6e3de6e,
        0x3ae6e37f6e3506e3216e2f26e2c36e2946e2666e2386e2096e1db6e1ae6e1806,
        0xe1526e1256e0f76e0ca6e09d6e0706e0446e0176dfea6dfbe6df926df666df3a,
        0x6df0e6dee26deb76de8b6de606de356de0a6dddf6ddb46dd896dd5f6dd356dd0,
        0xa6dce06dcb66dc8c6dc626dc396dc0f6dbe66dbbc6db936db6a6db416db196da,
        0xf06dac76da9f6da766da4e6da266d9fe6d9d66d9af6d9876d95f6d9386d9116d,
        0x8ea6d8c26d89b6d8756d84e6d8276d8016d7da6d7b46d78e6d7686d7426d71c6,
        0xd6f66d6d16d6ab6d6866d6606d63b6d6166d5f16d5cc6d5a76d5836d55e6d53a,
        0x6d5156d4f16d4cd6d4a96d4856d4616d43d6d4196d3f66d3d26d3af6d38c6d36,
        0x86d3456d3226d2ff6d2dd6d2ba6d2976d2756d2536d2306d20e6d1ec6d1ca6d1,
        0xa86d1866d1646d1436d1216d1006d0de6d0bd6d09c6d07b6d05a6d0396d0186c,
        0xff76cfd76cfb66cf966cf756cf556cf356cf156cef56ced56ceb56ce956ce766,
        0xce566ce366ce176cdf86cdd86cdb96cd9a6cd7b6cd5c6cd3e6cd1f6cd006cce2,
        0x6ccc36cca56cc876cc686cc4a6cc2c6cc0e6cbf06cbd26cbb56cb976cb796cb5,
        0xc6cb3f6cb216cb046cae76caca6caad6ca906ca736ca566ca396ca1d6ca006c9,
        0xe46c9c76c9ab6c98f6c9736c9576c93b6c91f6c9036c8e76c8cb6c8b06c8946c,
        0x8796c85d6c8426c8276c80c6c7f16c7d66c7bb6c7a06c7856c76a6c7506c7356,
        0xc71b6c7006c6e66c6cc6c6b16c6976c67d6c6636c6496c62f6c6166c5fc6c5e2,
        0x6c5c96c5af6c5966c57c6c5636c54a6c5316c5186c4ff6c4e66c4cd6c4b46c49,
        0xb6c4836c46a6c4526c4396c4216c4086c3f06c3d86c3c06c3a86c3906c3786c3,
        0x606c3486c3316c3196c3016c2ea6c2d26c2bb6c2a46c28c6c2756c25e6c2476c,
        0x2306c2196c2026c1eb6c1d56c1be6c1a76c1916c17a6c1646c14e6c1376c1216,
        0xc10b6c0f56c0df6c0c96c0b36c09d6c0886c0726c05c6c0476c0316c01c6c006,
        0x6bff16bfdc6bfc66bfb16bf9c6bf876bf726bf5d6bf486bf346bf1f6bf0a6bef,
        0x66bee16becd6beb86bea46be906be7b6be676be536be3f6be2b6be176be036bd,
        0xf06bddc6bdc86bdb46bda16bd8d6bd7a6bd676bd536bd406bd2d6bd1a6bd066b,
        0xcf36bce06bccd6bcbb6bca86bc956bc826bc706bc5d6bc4b6bc386bc266bc136,
        0xbc016bbef6bbdd6bbcb6bbb96bba76bb956bb836bb716bb5f6bb4e6bb3c6bb2a,
        0x6bb196bb076baf66bae46bad36bac26bab16baa06ba8e6ba7d6ba6c6ba5b6ba4,
        0xb6ba3a6ba296ba186ba086b9f76b9e76b9d66b9c66b9b56b9a56b9956b9856b9,
        0x746b9646b9546b9446b9346b9256b9156b9056b8f56b8e66b8d66b8c76b8b76b,
        0x8a86b8986b8896b87a6b86a6b85b6b84c6b83d6b82e6b81f6b8106b8016b7f36,
        0xb7e46b7d56b7c76b7b86b7aa6b79b6b78d6b77e6b7706b7626b7546b7466b738,
        0x6b7296b71c6b70e6b7006b6f26b6e46b6d66b6c96b6bb6b6ae6b6a06b6936b68,
        0x56b6786b66b6b65e6b6506b6436b6366b6296b61c6b60f6b6026b5f66b5e96b5,
        0xdc6b5d06b5c36b5b66b5aa6b59e6b5916b5856b5796b56c6b5606b5546b5486b,
        0x53c6b5306b5246b5186b50c6b5016b4f56b4e96b4de6b4d26b4c76b4bb6b4b06,
        0xb4a56b4996b48e6b4836b4786b46d6b4626b4576b44c6b4416b4366b42c6b421,
        0x6b4166b40c6b4016b3f76b3ec6b3e26b3d76b3cd6b3c36b3b96b3af6b3a56b39,
        0xb6b3916b3876b37d6b3736b3696b3606b3566b34c6b3436b3396b3306b3266b3,
        0x1d6b3146b30b6b3016b2f86b2ef6b2e66b2dd6b2d46b2cb6b2c36b2ba6b2b16b,
        0x2a96b2a06b2976b28f6b2866b27e6b2766b26d6b2656b25d6b2556b24d6b2456,
        0xb23d6b2356b22d6b2256b21e6b2166b20e6b2076b1ff6b1f86b1f06b1e96b1e1,
        0x6b1da6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19b6b1946b18e6b18,
        0x76b1806b17a6b1736b16d6b1676b1606b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1246b11f6b1196b1136b10e6b1086b1036b0fd6b0f86b0f36b,
        0x0ee6b0e86b0e36b0de6b0d96b0d46b0cf6b0cb6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a16b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 196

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
        checkHeight grid (reachTick 140 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 196 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 196 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 196 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 196 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 196 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 196 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P196
