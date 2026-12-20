import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abe57ab967ab137aa5f7a97e7a8777a7467a5f77a48c7a3077a16e79fc,
        0x779e1279c5279a8b798c0796f279525793567918978fc078dfb78c3978a7b788,
        0xc47871278565783bf7821f7808477ef177d6477bdc77a5c778e17776c775fd77,
        0x49477331771d37707b76f2876ddb76c9376b5076a11768d8767a376673765477,
        0x6420762fd761de760c375fac75e9975d8975c7e75b7675a72759717587375778,
        0x756817558d7549b753ad752c2751da750f47501174f3174e5374d7874c9f74bc,
        0x974af574a237495474887747bc746f47462d74568744a6743e5743277426a741,
        0xaf740f67403f73f8973ed673e2473d7373cc573c1873b6c73ac273a1a7397373,
        0x8cd7382973787736e573646735a77350a7346e733d47333a732a37320c731767,
        0x30e27304f72fbd72f2c72e9c72e0d72d8072cf372c6872bdd72b5472acb72a44,
        0x729be72938728b472830727ae7272c726ab7262b725ac7252e724b172434723b,
        0x97233e722c47224b721d27215b720e47206e71ff971f8471f1071e9d71e2b71d,
        0xb971d4871cd871c6871bf971b8b71b1e71ab171a44719d97196e719037189a71,
        0x830717c871760716f9716927162c715c671561714fc7149971435713d2713707,
        0x130e712ad7124c711ec7118c7112d710ce710707101370fb570f5970efc70ea1,
        0x70e4570dea70d9070d3670cdd70c8470c2b70bd370b7b70b2470acd70a7670a2,
        0x0709cb7097670921708cc7087870825707d27077f7072c706da7068970637705,
        0xe67059670546704f6704a67045770409703ba7036c7031e702d1702847023770,
        0x1eb7019f7015370108700bd70072700286ffde6ff946ff4b6ff026feb96fe706,
        0xfe286fde06fd996fd516fd0a6fcc46fc7d6fc376fbf16fbac6fb666fb216fadd,
        0x6fa986fa546fa106f9cc6f9896f9466f9036f8c06f87e6f83c6f7fa6f7b96f77,
        0x86f7366f6f66f6b56f6756f6356f5f56f5b56f5766f5376f4f86f4ba6f47b6f4,
        0x3d6f3ff6f3c26f3846f3476f30a6f2cd6f2916f2546f2186f1dc6f1a16f1656f,
        0x12a6f0ef6f0b46f0796f03f6f0056efcb6ef916ef586ef1e6eee56eeac6ee736,
        0xee3b6ee026edca6ed926ed5a6ed236ecec6ecb46ec7d6ec466ec106ebd96eba3,
        0x6eb6d6eb376eb016eacc6ea976ea616ea2c6e9f86e9c36e98e6e95a6e9266e8f,
        0x26e8be6e88b6e8576e8246e7f16e7be6e78b6e7596e7266e6f46e6c26e6906e6,
        0x5e6e62d6e5fb6e5ca6e5996e5686e5376e5066e4d66e4a56e4756e4456e4156e,
        0x3e56e3b66e3866e3576e3286e2f96e2ca6e29b6e26d6e23e6e2106e1e26e1b46,
        0xe1866e1586e12b6e0fd6e0d06e0a36e0766e0496e01c6dff06dfc36df976df6b,
        0x6df3f6df136dee76debb6de906de646de396de0e6dde36ddb86dd8d6dd636dd3,
        0x86dd0e6dce46dcba6dc906dc666dc3c6dc126dbe96dbc06db966db6d6db446db,
        0x1b6daf36daca6daa16da796da516da286da006d9d86d9b16d9896d9616d93a6d,
        0x9136d8eb6d8c46d89d6d8766d84f6d8296d8026d7dc6d7b56d78f6d7696d7436,
        0xd71d6d6f76d6d16d6ac6d6866d6616d63c6d6176d5f26d5cd6d5a86d5836d55e,
        0x6d53a6d5156d4f16d4cd6d4a96d4856d4616d43d6d4196d3f56d3d26d3af6d38,
        0xb6d3686d3456d3226d2ff6d2dc6d2b96d2976d2746d2526d22f6d20d6d1eb6d1,
        0xc96d1a76d1856d1636d1426d1206d0fe6d0dd6d0bc6d09a6d0796d0586d0376d,
        0x0176cff66cfd56cfb46cf946cf746cf536cf336cf136cef36ced36ceb36ce936,
        0xce736ce546ce346ce156cdf66cdd66cdb76cd986cd796cd5a6cd3b6cd1c6ccfe,
        0x6ccdf6ccc16cca26cc846cc666cc486cc296cc0b6cbee6cbd06cbb26cb946cb7,
        0x76cb596cb3c6cb1e6cb016cae46cac76caaa6ca8d6ca706ca536ca366ca1a6c9,
        0xfd6c9e16c9c46c9a86c98c6c9706c9536c9376c91b6c9006c8e46c8c86c8ac6c,
        0x8916c8756c85a6c83f6c8236c8086c7ed6c7d26c7b76c79c6c7816c7676c74c6,
        0xc7316c7176c6fc6c6e26c6c86c6ae6c6936c6796c65f6c6456c62b6c6126c5f8,
        0x6c5de6c5c56c5ab6c5926c5786c55f6c5466c52d6c5146c4fb6c4e26c4c96c4b,
        0x06c4976c47f6c4666c44d6c4356c41d6c4046c3ec6c3d46c3bc6c3a46c38c6c3,
        0x746c35c6c3446c32c6c3156c2fd6c2e56c2ce6c2b76c29f6c2886c2716c25a6c,
        0x2436c22c6c2156c1fe6c1e76c1d06c1ba6c1a36c18c6c1766c1606c1496c1336,
        0xc11d6c1076c0f06c0da6c0c46c0af6c0996c0836c06d6c0586c0426c02c6c017,
        0x6c0026bfec6bfd76bfc26bfad6bf986bf826bf6e6bf596bf446bf2f6bf1a6bf0,
        0x66bef16bedc6bec86beb46be9f6be8b6be776be636be4e6be3a6be266be126bd,
        0xff6bdeb6bdd76bdc36bdb06bd9c6bd896bd756bd626bd4e6bd3b6bd286bd156b,
        0xd026bcef6bcdc6bcc96bcb66bca36bc906bc7e6bc6b6bc586bc466bc336bc216,
        0xbc0f6bbfc6bbea6bbd86bbc66bbb46bba26bb906bb7e6bb6c6bb5a6bb496bb37,
        0x6bb256bb146bb026baf16bae06bace6babd6baac6ba9b6ba8a6ba796ba686ba5,
        0x76ba466ba356ba246ba146ba036b9f26b9e26b9d16b9c16b9b16b9a06b9906b9,
        0x806b9706b9606b9506b9406b9306b9206b9106b9006b8f16b8e16b8d16b8c26b,
        0x8b26b8a36b8946b8846b8756b8666b8576b8486b8386b8296b81b6b80c6b7fd6,
        0xb7ee6b7df6b7d16b7c26b7b46b7a56b7976b7886b77a6b76c6b75d6b74f6b741,
        0x6b7336b7256b7176b7096b6fb6b6ed6b6e06b6d26b6c46b6b76b6a96b69c6b68,
        0xe6b6816b6746b6666b6596b64c6b63f6b6326b6256b6186b60b6b5fe6b5f16b5,
        0xe56b5d86b5cb6b5bf6b5b26b5a66b5996b58d6b5816b5746b5686b55c6b5506b,
        0x5446b5386b52c6b5206b5146b5086b4fd6b4f16b4e56b4da6b4ce6b4c36b4b76,
        0xb4ac6b4a16b4956b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4326b428,
        0x6b41d6b4126b4086b3fd6b3f36b3e86b3de6b3d46b3c96b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b36f6b3666b35c6b3526b3496b33f6b3366b32c6b3,
        0x236b3196b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b66b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2726b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21a6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1de6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf37abbd7ab547aab97a9ee7a8f97a7dd7a69d7a53f7a3c77a2387a09879ee,
        0x979d2f79b6b799a2797d6796087943a7926d790a178eda78d1778b577899d787,
        0xe87863978490782ec7814f77fb877e2877c9e77b1a7799c77824776b37754777,
        0x3e1772817712676fd076e8076d3676bf076aaf769737683c7670a765dc764b27,
        0x638d7626c7614f7603675f2175e1075d0375bf975af3759f0758f1757f5756fc,
        0x756067551375424753377524d751667508274fa074ec174de574d0b74c3374b5,
        0xe74a8b749bb748ed748217475774690745ca745077444574385742c87420c741,
        0x527409a73fe473f2f73e7c73dcb73d1c73c6e73bc173b1773a6d739c67392073,
        0x87b737d87373673695735f673558734bc7342173387732ee73257731c17312c7,
        0x30987300572f7472ee472e5472dc672d3972cad72c2272b9872b0f72a8772a01,
        0x7297b728f672872727ef7276c726eb7266b725eb7256d724ef72472723f67237,
        0xb72301722877220e721967211f720a97203371fbe71f4a71ed671e6471df271d,
        0x8071d1071ca071c3171bc271b5471ae771a7a71a0e719a371938718ce7186571,
        0x7fc717947172c716c57165f715f9715937152f714ca7146771404713a17133f7,
        0x12dd7127c7121c711bc7115d710fe7109f7104170fe470f8770f2a70ece70e73,
        0x70e1870dbd70d6370d0970cb070c5770bff70ba770b4f70af870aa270a4b709f,
        0x5709a07094b708f6708a27084e707fb707a87075570703706b1706607060f705,
        0xbe7056e7051e704ce7047f70430703e17039370345702f8702aa7025e7021170,
        0x1c5701797012e700e2700987004d700036ffb96ff6f6ff266fedd6fe946fe4c6,
        0xfe046fdbc6fd756fd2e6fce76fca06fc5a6fc146fbce6fb896fb446faff6faba,
        0x6fa766fa326f9ee6f9ab6f9676f9246f8e26f89f6f85d6f81b6f7da6f7986f75,
        0x76f7166f6d56f6956f6556f6156f5d56f5966f5576f5186f4d96f49a6f45c6f4,
        0x1e6f3e06f3a36f3656f3286f2eb6f2af6f2726f2366f1fa6f1be6f1836f1476f,
        0x10c6f0d16f0976f05c6f0226efe86efae6ef746ef3b6ef026eec96ee906ee576,
        0xee1f6ede66edae6ed766ed3f6ed076ecd06ec996ec626ec2b6ebf56ebbe6eb88,
        0x6eb526eb1c6eae76eab16ea7c6ea476ea126e9dd6e9a96e9746e9406e90c6e8d,
        0x86e8a56e8716e83e6e80a6e7d76e7a56e7726e73f6e70d6e6db6e6a96e6776e6,
        0x456e6146e5e26e5b16e5806e54f6e51f6e4ee6e4bd6e48d6e45d6e42d6e3fd6e,
        0x3ce6e39e6e36f6e33f6e3106e2e16e2b36e2846e2566e2276e1f96e1cb6e19d6,
        0xe16f6e1426e1146e0e76e0ba6e08c6e0606e0336e0066dfda6dfad6df816df55,
        0x6df296defd6ded16dea66de7a6de4f6de246ddf96ddce6dda36dd786dd4e6dd2,
        0x36dcf96dccf6dca56dc7b6dc516dc276dbfe6dbd46dbab6db826db596db306db,
        0x076dade6dab66da8d6da656da3d6da146d9ec6d9c56d99d6d9756d94e6d9266d,
        0x8ff6d8d86d8b16d88a6d8636d83c6d8156d7ef6d7c86d7a26d77c6d7566d7306,
        0xd70a6d6e46d6bf6d6996d6746d64e6d6296d6046d5df6d5ba6d5956d5716d54c,
        0x6d5286d5036d4df6d4bb6d4976d4736d44f6d42b6d4076d3e46d3c06d39d6d37,
        0xa6d3566d3336d3106d2ed6d2cb6d2a86d2856d2636d2416d21e6d1fc6d1da6d1,
        0xb86d1966d1746d1526d1316d10f6d0ee6d0cc6d0ab6d08a6d0696d0486d0276d,
        0x0066cfe56cfc56cfa46cf846cf636cf436cf236cf036cee36cec36cea36ce836,
        0xce646ce446ce256ce056cde66cdc76cda86cd896cd6a6cd4b6cd2c6cd0d6ccef,
        0x6ccd06ccb26cc936cc756cc576cc386cc1a6cbfc6cbdf6cbc16cba36cb856cb6,
        0x86cb4a6cb2d6cb106caf26cad56cab86ca9b6ca7e6ca616ca456ca286ca0b6c9,
        0xef6c9d26c9b66c99a6c97e6c9616c9456c9296c90e6c8f26c8d66c8ba6c89f6c,
        0x8836c8686c84c6c8316c8166c7fb6c7e06c7c56c7aa6c78f6c7746c7596c73f6,
        0xc7246c70a6c6ef6c6d56c6bb6c6a06c6866c66c6c6526c6386c61f6c6056c5eb,
        0x6c5d26c5b86c59e6c5856c56c6c5526c5396c5206c5076c4ee6c4d56c4bc6c4a,
        0x46c48b6c4726c45a6c4416c4296c4106c3f86c3e06c3c86c3b06c3986c3806c3,
        0x686c3506c3386c3206c3096c2f16c2da6c2c26c2ab6c2946c27c6c2656c24e6c,
        0x2376c2206c2096c1f26c1dc6c1c56c1ae6c1986c1816c16b6c1546c13e6c1286,
        0xc1126c0fb6c0e56c0cf6c0b96c0a46c08e6c0786c0626c04d6c0376c0226c00c,
        0x6bff76bfe26bfcc6bfb76bfa26bf8d6bf786bf636bf4e6bf396bf256bf106bef,
        0xb6bee76bed26bebe6bea96be956be816be6d6be586be446be306be1c6be086bd,
        0xf56bde16bdcd6bdb96bda66bd926bd7f6bd6b6bd586bd456bd326bd1e6bd0b6b,
        0xcf86bce56bcd26bcbf6bcac6bc9a6bc876bc746bc626bc4f6bc3d6bc2a6bc186,
        0xbc066bbf36bbe16bbcf6bbbd6bbab6bb996bb876bb756bb636bb526bb406bb2e,
        0x6bb1d6bb0b6bafa6bae86bad76bac66bab46baa36ba926ba816ba706ba5f6ba4,
        0xe6ba3d6ba2d6ba1c6ba0b6b9fb6b9ea6b9da6b9c96b9b96b9a86b9986b9886b9,
        0x786b9686b9586b9486b9386b9286b9186b9086b8f86b8e96b8d96b8ca6b8ba6b,
        0x8ab6b89b6b88c6b87d6b86d6b85e6b84f6b8406b8316b8226b8136b8046b7f56,
        0xb7e76b7d86b7c96b7bb6b7ac6b79e6b78f6b7816b7736b7646b7566b7486b73a,
        0x6b72c6b71e6b7106b7026b6f46b6e76b6d96b6cb6b6be6b6b06b6a26b6956b68,
        0x86b67a6b66d6b6606b6536b6456b6386b62b6b61e6b6116b6046b5f86b5eb6b5,
        0xde6b5d26b5c56b5b86b5ac6b59f6b5936b5876b57a6b56e6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50e6b5026b4f76b4eb6b4df6b4d46b4c86b4bd6b4b26,
        0xb4a66b49b6b4906b4846b4796b46e6b4636b4586b44d6b4436b4386b42d6b422,
        0x6b4186b40d6b4026b3f86b3ed6b3e36b3d96b3ce6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36a6b3616b3576b34d6b3446b33a6b3316b3276b3,
        0x1e6b3156b30c6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c46b2bb6b2b26b,
        0x2a96b2a16b2986b2906b2876b27f6b2776b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2176b20f6b2076b2006b1f86b1f16b1e96b1e2,
        0x6b1db6b1d46b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19c6b1956b18e6b18,
        0x86b1816b17a6b1746b16e6b1676b1616b15b6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0de6b0d96b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 203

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
        checkHeight grid (reachTick 140 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 203 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 203 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 203 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 203 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 203 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 203 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P203
