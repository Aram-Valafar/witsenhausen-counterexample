import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fe753f8753ef753e2753d1753bd753a4753897536a7534775320752f,
        0x7752ca75299752667522f751f5751b87517875135750ef750a77505c7500e74f,
        0xbe74f6b74f1674ebe74e6574e0974dab74d4b74cea74c8674c2174bba74b5274,
        0xae774a7c74a0f749a174931748c17484f747dc74768746f47467e74607745907,
        0x45187449f74426743ac74332742b77423c741c074144740c87404b73fce73f51,
        0x73ed473e5673dd973d5b73cdd73c6073be273b6473ae773a69739ec7396e738f,
        0x173874737f77377b736fe73682736067358a7350e73493734187339d73323732,
        0xa97322f731b67313d730c47304c72fd472f5c72ee572e6e72df772d8172d0c72,
        0xc9672c2272bad72b3972ac672a52729e07296d728fc7288a72819727a9727387,
        0x26c972659725eb7257c7250e724a172434723c77235b722ef7228472219721af,
        0x72145720dc720727200a71fa271f3a71ed371e6c71e0571d9f71d3a71cd471c7,
        0x071c0b71ba871b4471ae171a7e71a1c719ba71959718f87189871837717d8717,
        0x787171a716bb7165d715ff715a271545714e87148c71431713d57137a7132071,
        0x2c57126b71212711b97116071108710b0710587100170faa70f5370efd70ea77,
        0x0e5270dfd70da870d5470cff70cac70c5870c0570bb370b6070b0e70abc70a6b,
        0x70a1a709c97097970929708d9708897083a707eb7079d7074f70701706b37066,
        0x670619705cc7058070534704e87049c7045170406703bc7037170327702dd702,
        0x947024b70202701b97017170129700e170099700527000b6ffc46ff7e6ff376f,
        0xef16feac6fe666fe216fddc6fd976fd536fd0f6fccb6fc876fc446fc016fbbe6,
        0xfb7b6fb386faf66fab46fa726fa316f9f06f9af6f96e6f92d6f8ed6f8ad6f86d,
        0x6f82d6f7ee6f7ae6f76f6f7316f6f26f6b46f6766f6386f5fa6f5bc6f57f6f54,
        0x26f5056f4c96f48c6f4506f4146f3d86f39c6f3616f3266f2eb6f2b06f2756f2,
        0x3b6f2016f1c76f18d6f1536f11a6f0e06f0a76f06f6f0366effd6efc56ef8d6e,
        0xf556ef1d6eee66eeae6ee776ee406ee096edd26ed9c6ed666ed2f6ecf96ecc46,
        0xec8e6ec586ec236ebee6ebb96eb846eb506eb1b6eae76eab36ea7f6ea4b6ea17,
        0x6e9e46e9b16e97d6e94b6e9186e8e56e8b26e8806e84e6e81c6e7ea6e7b86e78,
        0x76e7556e7246e6f36e6c26e6916e6606e6306e5ff6e5cf6e59f6e56f6e53f6e5,
        0x106e4e06e4b16e4826e4536e4246e3f56e3c66e3986e3696e33b6e30d6e2df6e,
        0x2b16e2836e2566e2296e1fb6e1ce6e1a16e1746e1476e11b6e0ee6e0c26e0966,
        0xe06a6e03e6e0126dfe66dfba6df8f6df646df386df0d6dee26deb86de8d6de62,
        0x6de386de0d6dde36ddb96dd8f6dd656dd3c6dd126dce86dcbf6dc966dc6d6dc4,
        0x46dc1b6dbf26dbc96dba16db786db506db286daff6dad76dab06da886da606da,
        0x396da116d9ea6d9c36d99b6d9746d94e6d9276d9006d8da6d8b36d88d6d8666d,
        0x8406d81a6d7f46d7cf6d7a96d7836d75e6d7386d7136d6ee6d6c96d6a46d67f6,
        0xd65a6d6356d6116d5ec6d5c86d5a46d57f6d55b6d5376d5136d4f06d4cc6d4a8,
        0x6d4856d4616d43e6d41b6d3f86d3d56d3b26d38f6d36c6d34a6d3276d3046d2e,
        0x26d2c06d29e6d27c6d25a6d2386d2166d1f46d1d36d1b16d1906d16e6d14d6d1,
        0x2c6d10b6d0ea6d0c96d0a86d0876d0676d0466d0266d0056cfe56cfc56cfa56c,
        0xf856cf656cf456cf256cf056cee66cec66cea76ce876ce686ce496ce2a6ce0b6,
        0xcdec6cdcd6cdae6cd906cd716cd526cd346cd166ccf76ccd96ccbb6cc9d6cc7f,
        0x6cc616cc436cc266cc086cbea6cbcd6cbb06cb926cb756cb586cb3b6cb1e6cb0,
        0x16cae46cac76caab6ca8e6ca716ca556ca386ca1c6ca006c9e46c9c86c9ac6c9,
        0x906c9746c9586c93c6c9216c9056c8ea6c8ce6c8b36c8986c87c6c8616c8466c,
        0x82b6c8106c7f66c7db6c7c06c7a56c78b6c7706c7566c73c6c7216c7076c6ed6,
        0xc6d36c6b96c69f6c6856c66c6c6526c6386c61f6c6056c5ec6c5d26c5b96c5a0,
        0x6c5876c56e6c5556c53c6c5236c50a6c4f16c4d96c4c06c4a86c48f6c4776c45,
        0xe6c4466c42e6c4166c3fe6c3e66c3ce6c3b66c39e6c3866c36f6c3576c33f6c3,
        0x286c3116c2f96c2e26c2cb6c2b46c29c6c2856c26e6c2586c2416c22a6c2136c,
        0x1fd6c1e66c1d06c1b96c1a36c18c6c1766c1606c14a6c1346c11e6c1086c0f26,
        0xc0dc6c0c66c0b16c09b6c0856c0706c05a6c0456c0306c01a6c0056bff06bfdb,
        0x6bfc66bfb16bf9c6bf876bf726bf5e6bf496bf346bf206bf0b6bef76bee36bec,
        0xe6beba6bea66be926be7e6be6a6be566be426be2e6be1a6be066bdf36bddf6bd,
        0xcc6bdb86bda56bd916bd7e6bd6b6bd586bd446bd316bd1e6bd0b6bcf86bce66b,
        0xcd36bcc06bcad6bc9b6bc886bc766bc636bc516bc3f6bc2c6bc1a6bc086bbf66,
        0xbbe46bbd26bbc06bbae6bb9c6bb8a6bb796bb676bb556bb446bb326bb216bb0f,
        0x6bafe6baed6badc6bacb6bab96baa86ba976ba866ba766ba656ba546ba436ba3,
        0x36ba226ba116ba016b9f16b9e06b9d06b9c06b9af6b99f6b98f6b97f6b96f6b9,
        0x5f6b94f6b93f6b92f6b9206b9106b9006b8f16b8e16b8d26b8c26b8b36b8a46b,
        0x8956b8856b8766b8676b8586b8496b83a6b82b6b81c6b80e6b7ff6b7f06b7e26,
        0xb7d36b7c56b7b66b7a86b7996b78b6b77d6b76f6b7616b7526b7446b7366b729,
        0x6b71b6b70d6b6ff6b6f16b6e46b6d66b6c96b6bb6b6ae6b6a06b6936b6866b67,
        0x86b66b6b65e6b6516b6446b6376b62a6b61d6b6106b6046b5f76b5ea6b5de6b5,
        0xd16b5c46b5b86b5ac6b59f6b5936b5876b57a6b56e6b5626b5566b54a6b53e6b,
        0x5326b5276b51b6b50f6b5036b4f86b4ec6b4e16b4d56b4ca6b4be6b4b36b4a86,
        0xb49d6b4916b4866b47b6b4706b4656b45a6b4506b4456b43a6b42f6b4256b41a,
        0x6b40f6b4056b3fb6b3f06b3e66b3dc6b3d16b3c76b3bd6b3b36b3a96b39f6b39,
        0x56b38b6b3816b3786b36e6b3646b35b6b3516b3476b33e6b3356b32b6b3226b3,
        0x196b3106b3066b2fd6b2f46b2eb6b2e26b2d96b2d16b2c86b2bf6b2b66b2ae6b,
        0x2a56b29d6b2946b28c6b2836b27b6b2736b26b6b2626b25a6b2526b24a6b2426,
        0xb23a6b2336b22b6b2236b21b6b2146b20c6b2056b1fd6b1f66b1ee6b1e76b1e0,
        0x6b1d86b1d16b1ca6b1c36b1bc6b1b56b1ae6b1a76b1a16b19a6b1936b18d6b18,
        0x66b17f6b1796b1736b16c6b1666b1606b1596b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b12a6b1246b11e6b1196b1136b10d6b1086b1036b0fd6b0f86b0f36b,
        0x0ee6b0e86b0e36b0de6b0d96b0d46b0cf6b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0ab6b0a66b0a26b09e6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b07a6b0766b0726b06f6b06b6b0686b0646b0616b05e6b05a6b0576b0546b05,
        0x16b04e6b04b6b0486b0456b0426b03f6b03d6b03a6b0386b0356b0336b0306b0,
        0x2e6b02c6b0296b0276b0256b0236b0216b01f6b01d6b01b6b0196b0186b0166b,
        0x0156b0136b0116b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753fb753f4753e8753d9753c7753b1753977537975358753347530c752e,
        0x0752b17527f7524a75212751d6751987515675112750cb750817503574fe674f,
        0x9474f4074eea74e9174e3774dda74d7b74d1a74cb874c5474bed74b8674b1c74,
        0xab274a45749d874969748f97488874815747a27472e746b974642745cb745547,
        0x44db74463743e97436f742f474279741fe7418274106740897400c73f8f73f12,
        0x73e9573e1773d9a73d1c73c9e73c2173ba373b2573aa873a2a739ad73930738b,
        0x273835737b97373c736c073644735c87354c734d073455733db73360732e6732,
        0x6c731f27317973100730887300f72f9872f2072ea972e3372dbc72d4672cd172,
        0xc5c72be772b7372aff72a8c72a19729a672934728c372851727e172770727007,
        0x269172622725b372545724d87246a723fd7239172325722ba7224f721e47217a,
        0x72110720a77203e71fd671f6e71f0671e9f71e3871dd271d6c71d0771ca271c3,
        0xd71bd971b7671b1271ab071a4d719eb7198a71929718c87186771808717a8717,
        0x49716ea7168c7162e715d07157371517714ba7145e71403713a87134d712f271,
        0x2987123f711e57118c71134710dc710847102c70fd570f7f70f2870ed270e7d7,
        0x0e2770dd270d7e70d2970cd670c8270c2f70bdc70b8970b3770ae570a9470a42,
        0x709f1709a17095170901708b17086270813707c47077670728706da7068c7063,
        0xf705f2705a67055a7050e704c2704777042c703e1703967034c70302702b9702,
        0x6f70226701dd701957014d70105700bd700767002e6ffe76ffa16ff5a6ff146f,
        0xece6fe896fe446fdff6fdba6fd756fd316fced6fca96fc656fc226fbdf6fb9c6,
        0xfb5a6fb176fad56fa936fa526fa106f9cf6f98e6f94d6f90d6f8cd6f88d6f84d,
        0x6f80d6f7ce6f78f6f7506f7116f6d36f6956f6576f6196f5db6f59e6f5616f52,
        0x46f4e76f4aa6f46e6f4326f3f66f3ba6f37f6f3436f3086f2cd6f2936f2586f2,
        0x1e6f1e46f1aa6f1706f1366f0fd6f0c46f08b6f0526f01a6efe16efa96ef716e,
        0xf396ef016eeca6ee936ee5b6ee246edee6edb76ed816ed4a6ed146ecde6eca96,
        0xec736ec3e6ec096ebd46eb9f6eb6a6eb356eb016eacd6ea996ea656ea316e9fe,
        0x6e9ca6e9976e9646e9316e8fe6e8cc6e8996e8676e8356e8036e7d16e79f6e76,
        0xe6e73d6e70b6e6da6e6a96e6796e6486e6186e5e76e5b76e5876e5576e5286e4,
        0xf86e4c96e4996e46a6e43b6e40c6e3de6e3af6e3806e3526e3246e2f66e2c86e,
        0x29a6e26d6e23f6e2126e1e56e1b86e18b6e15e6e1316e1056e0d86e0ac6e0806,
        0xe0546e0286dffc6dfd06dfa56df796df4e6df236def86decd6dea26de786de4d,
        0x6de236ddf86ddce6dda46dd7a6dd506dd276dcfd6dcd46dcaa6dc816dc586dc2,
        0xf6dc066dbdd6dbb56db8c6db646db3c6db136daeb6dac36da9c6da746da4c6da,
        0x256d9fd6d9d66d9af6d9886d9616d93a6d9136d8ed6d8c66d8a06d87a6d8536d,
        0x82d6d8076d7e16d7bc6d7966d7706d74b6d7266d7006d6db6d6b66d6916d66c6,
        0xd6486d6236d5fe6d5da6d5b66d5916d56d6d5496d5256d5016d4de6d4ba6d496,
        0x6d4736d4506d42c6d4096d3e66d3c36d3a06d37e6d35b6d3386d3166d2f36d2d,
        0x16d2af6d28d6d26b6d2496d2276d2056d1e36d1c26d1a06d17f6d15e6d13c6d1,
        0x1b6d0fa6d0d96d0b86d0986d0776d0566d0366d0156cff56cfd56cfb56cf956c,
        0xf756cf556cf356cf156cef56ced66ceb66ce976ce786ce586ce396ce1a6cdfb6,
        0xcddc6cdbe6cd9f6cd806cd626cd436cd256cd066cce86ccca6ccac6cc8e6cc70,
        0x6cc526cc356cc176cbf96cbdc6cbbe6cba16cb846cb666cb496cb2c6cb0f6caf,
        0x26cad66cab96ca9c6ca806ca636ca476ca2a6ca0e6c9f26c9d66c9ba6c99e6c9,
        0x826c9666c94a6c92f6c9136c8f76c8dc6c8c16c8a56c88a6c86f6c8546c8396c,
        0x81e6c8036c7e86c7cd6c7b36c7986c77e6c7636c7496c72f6c7146c6fa6c6e06,
        0xc6c66c6ac6c6926c6786c65f6c6456c62b6c6126c5f86c5df6c5c66c5ad6c593,
        0x6c57a6c5616c5486c52f6c5166c4fe6c4e56c4cc6c4b46c49b6c4836c46a6c45,
        0x26c43a6c4226c40a6c3f26c3da6c3c26c3aa6c3926c37a6c3636c34b6c3346c3,
        0x1c6c3056c2ee6c2d66c2bf6c2a86c2916c27a6c2636c24c6c2356c21f6c2086c,
        0x1f16c1db6c1c46c1ae6c1986c1816c16b6c1556c13f6c1296c1136c0fd6c0e76,
        0xc0d16c0bb6c0a66c0906c07b6c0656c0506c03a6c0256c0106bffb6bfe56bfd0,
        0x6bfbb6bfa66bf926bf7d6bf686bf536bf3f6bf2a6bf166bf016beed6bed86bec,
        0x46beb06be9c6be886be746be606be4c6be386be246be106bdfd6bde96bdd56bd,
        0xc26bdae6bd9b6bd886bd746bd616bd4e6bd3b6bd286bd156bd026bcef6bcdc6b,
        0xcc96bcb76bca46bc916bc7f6bc6c6bc5a6bc486bc356bc236bc116bbff6bbed6,
        0xbbdb6bbc96bbb76bba56bb936bb816bb706bb5e6bb4d6bb3b6bb2a6bb186bb07,
        0x6baf66bae46bad36bac26bab16baa06ba8f6ba7e6ba6d6ba5c6ba4c6ba3b6ba2,
        0xa6ba1a6ba096b9f96b9e86b9d86b9c86b9b76b9a76b9976b9876b9776b9676b9,
        0x576b9476b9376b9286b9186b9086b8f96b8e96b8da6b8ca6b8bb6b8ab6b89c6b,
        0x88d6b87e6b86f6b8606b8516b8426b8336b8246b8156b8066b7f86b7e96b7da6,
        0xb7cc6b7bd6b7af6b7a16b7926b7846b7766b7686b75a6b74b6b73d6b7306b722,
        0x6b7146b7066b6f86b6eb6b6dd6b6cf6b6c26b6b46b6a76b69a6b68c6b67f6b67,
        0x26b6656b6576b64a6b63d6b6306b6246b6176b60a6b5fd6b5f06b5e46b5d76b5,
        0xcb6b5be6b5b26b5a56b5996b58d6b5816b5746b5686b55c6b5506b5446b5386b,
        0x52c6b5216b5156b5096b4fe6b4f26b4e66b4db6b4cf6b4c46b4b96b4ad6b4a26,
        0xb4976b48c6b4816b4766b46b6b4606b4556b44a6b43f6b4356b42a6b41f6b415,
        0x6b40a6b4006b3f56b3eb6b3e16b3d66b3cc6b3c26b3b86b3ae6b3a46b39a6b39,
        0x06b3866b37c6b3736b3696b35f6b3566b34c6b3436b3396b3306b3276b31d6b3,
        0x146b30b6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2bb6b2b26b2a96b,
        0x2a16b2986b2906b2886b27f6b2776b26f6b2676b25e6b2566b24e6b2466b23e6,
        0xb2366b22f6b2276b21f6b2186b2106b2086b2016b1f96b1f26b1eb6b1e36b1dc,
        0x6b1d56b1ce6b1c76b1c06b1b96b1b26b1ab6b1a46b19d6b1976b1906b1896b18,
        0x36b17c6b1766b16f6b1696b1636b15c6b1566b1506b14a6b1446b13e6b1386b1,
        0x326b12c6b1276b1216b11b6b1166b1106b10b6b1056b1006b0fb6b0f56b0f06b,
        0x0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66b0b16,
        0xb0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f6b07c,
        0x6b0786b0746b0706b06d6b0696b0666b0636b05f6b05c6b0596b0556b0526b04,
        0xf6b04c6b0496b0466b0446b0416b03e6b03b6b0396b0366b0346b0316b02f6b0,
        0x2d6b02a6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 181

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
        checkHeight grid (reachTick 140 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 140 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 140 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 181 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 181 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 181 :=
    (Slice.join 143807
        range330_0
        range330_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 181 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 181 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 181 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P181
