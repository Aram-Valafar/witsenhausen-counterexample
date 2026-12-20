import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P193

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000783f8783e1783bb7838578341782ef7828e78221781a7781207808e77ff,
        0x177f4a77e9877dde77d1c77c5277b8177aaa779cd778eb778047771a7762b775,
        0x3a774467734f772577715d7706276f6776e6b76d6e76c7176b7476a787697c76,
        0x881767877668d765957649d763a8762b3761c0760ce75fde75eef75e0275d177,
        0x5c2d75b4575a5f7597b75898757b7756d8755fb7551f754467536e75298751c4,
        0x750f17502174f5274e8574db974cf074c2874b6174a9d749da74919748597479,
        0xb746df746247456a744b3743fd7434874295741e3741337408473fd673f2a73e,
        0x8073dd673d2f73c8873be373b3f73a9c739fb7395a738bc7381e73781736e673,
        0x64c735b37351b73484733ef7335a732c773235731a3731137308472ff672f697,
        0x2edc72e5172dc772d3e72cb572c2e72ba872b2272a9e72a1a729977291572894,
        0x728147279472716726987261b7259f72523724a97242f723b67233e722c67224,
        0xf721d972164720ef7207b7200871f9571f2471eb271e4271dd271d6371cf471c,
        0x8671c1971bad71b4171ad571a6a71a00719977192e718c57185d717f67178f71,
        0x729716c47165f715fa7159671533714d07146d7140c713aa71349712e9712897,
        0x122a711cb7116d7110f710b17105470ff870f9c70f4070ee570e8b70e3170dd7,
        0x70d7d70d2570ccc70c7470c1d70bc570b6f70b1870ac270a6d70a18709c37096,
        0xf7091b708c77087470821707cf7077d7072b706da7068970638705e870598705,
        0x49704fa704ab7045c7040e703c07037370326702d97028d70241701f5701a970,
        0x15e70114700c97007f700356ffeb6ffa26ff596ff116fec86fe806fe396fdf16,
        0xfdaa6fd636fd1c6fcd66fc906fc4a6fc056fbc06fb7b6fb366faf26faae6fa6a,
        0x6fa266f9e36f9a06f95d6f91b6f8d96f8976f8556f8136f7d26f7916f7506f71,
        0x06f6d06f6906f6506f6106f5d16f5926f5536f5156f4d66f4986f45a6f41d6f3,
        0xdf6f3a26f3656f3286f2ec6f2af6f2736f2376f1fc6f1c06f1856f14a6f10f6f,
        0x0d46f09a6f0606f0266efec6efb26ef796ef406ef076eece6ee956ee5d6ee256,
        0xeded6edb56ed7d6ed466ed0e6ecd76eca16ec6a6ec336ebfd6ebc76eb916eb5b,
        0x6eb266eaf06eabb6ea866ea516ea1c6e9e86e9b36e97f6e94b6e9176e8e46e8b,
        0x06e87d6e84a6e8176e7e46e7b16e77f6e74c6e71a6e6e86e6b66e6846e6536e6,
        0x226e5f06e5bf6e58e6e55e6e52d6e4fc6e4cc6e49c6e46c6e43c6e40c6e3dd6e,
        0x3ae6e37e6e34f6e3206e2f16e2c36e2946e2666e2386e20a6e1dc6e1ae6e1806,
        0xe1536e1256e0f86e0cb6e09e6e0716e0446e0186dfeb6dfbf6df936df676df3b,
        0x6df0f6dee46deb86de8d6de616de366de0b6dde06ddb66dd8b6dd616dd366dd0,
        0xc6dce26dcb86dc8e6dc646dc3b6dc116dbe86dbbf6db966db6d6db446db1b6da,
        0xf26daca6daa16da796da516da296da016d9d96d9b16d98a6d9626d93b6d9146d,
        0x8ed6d8c66d89f6d8786d8516d82b6d8046d7de6d7b76d7916d76b6d7456d71f6,
        0xd6fa6d6d46d6af6d6896d6646d63f6d61a6d5f56d5d06d5ab6d5866d5626d53d,
        0x6d5196d4f56d4d16d4ad6d4896d4656d4416d41d6d3fa6d3d66d3b36d3906d36,
        0xd6d34a6d3276d3046d2e16d2be6d29c6d2796d2576d2356d2136d1f06d1ce6d1,
        0xad6d18b6d1696d1476d1266d1046d0e36d0c26d0a16d0806d05f6d03e6d01d6c,
        0xffc6cfdc6cfbb6cf9b6cf7a6cf5a6cf3a6cf1a6cefa6ceda6ceba6ce9a6ce7b6,
        0xce5b6ce3c6ce1c6cdfd6cdde6cdbf6cda06cd816cd626cd436cd246cd066cce7,
        0x6ccc96ccaa6cc8c6cc6e6cc506cc316cc146cbf66cbd86cbba6cb9c6cb7f6cb6,
        0x16cb446cb276cb096caec6cacf6cab26ca956ca796ca5c6ca3f6ca226ca066c9,
        0xe96c9cd6c9b16c9956c9786c95c6c9406c9246c9096c8ed6c8d16c8b66c89a6c,
        0x87f6c8636c8486c82d6c8126c7f66c7db6c7c16c7a66c78b6c7706c7566c73b6,
        0xc7206c7066c6ec6c6d16c6b76c69d6c6836c6696c64f6c6356c61b6c6026c5e8,
        0x6c5cf6c5b56c59c6c5826c5696c5506c5376c51e6c5056c4ec6c4d36c4ba6c4a,
        0x16c4896c4706c4586c43f6c4276c40e6c3f66c3de6c3c66c3ae6c3966c37e6c3,
        0x666c34e6c3376c31f6c3076c2f06c2d86c2c16c2aa6c2926c27b6c2646c24d6c,
        0x2366c21f6c2086c1f16c1db6c1c46c1ad6c1976c1806c16a6c1546c13d6c1276,
        0xc1116c0fb6c0e56c0cf6c0b96c0a36c08e6c0786c0626c04d6c0376c0226c00c,
        0x6bff76bfe26bfcc6bfb76bfa26bf8d6bf786bf636bf4e6bf3a6bf256bf106bef,
        0xc6bee76bed36bebe6beaa6be966be816be6d6be596be456be316be1d6be096bd,
        0xf56bde26bdce6bdba6bda76bd936bd806bd6c6bd596bd466bd336bd1f6bd0c6b,
        0xcf96bce66bcd36bcc06bcae6bc9b6bc886bc766bc636bc506bc3e6bc2c6bc196,
        0xbc076bbf56bbe36bbd06bbbe6bbac6bb9a6bb896bb776bb656bb536bb426bb30,
        0x6bb1e6bb0d6bafb6baea6bad96bac86bab66baa56ba946ba836ba726ba616ba5,
        0x06ba3f6ba2f6ba1e6ba0d6b9fd6b9ec6b9dc6b9cb6b9bb6b9ab6b99a6b98a6b9,
        0x7a6b96a6b95a6b94a6b93a6b92a6b91a6b90a6b8fb6b8eb6b8db6b8cc6b8bc6b,
        0x8ad6b89e6b88e6b87f6b8706b8616b8526b8426b8336b8246b8166b8076b7f86,
        0xb7e96b7db6b7cc6b7bd6b7af6b7a06b7926b7846b7756b7676b7596b74b6b73d,
        0x6b72f6b7216b7136b7056b6f76b6e96b6dc6b6ce6b6c06b6b36b6a56b6986b68,
        0xa6b67d6b6706b6626b6556b6486b63b6b62e6b6216b6146b6076b5fa6b5ee6b5,
        0xe16b5d46b5c86b5bb6b5af6b5a26b5966b58a6b57d6b5716b5656b5596b54d6b,
        0x5416b5356b5296b51d6b5116b5056b4fa6b4ee6b4e26b4d76b4cb6b4c06b4b46,
        0xb4a96b49e6b4936b4876b47c6b4716b4666b45b6b4506b4456b43b6b4306b425,
        0x6b41a6b4106b4056b3fb6b3f06b3e66b3dc6b3d16b3c76b3bd6b3b36b3a96b39,
        0xf6b3956b38b6b3816b3776b36d6b3646b35a6b3506b3476b33d6b3346b32a6b3,
        0x216b3186b30e6b3056b2fc6b2f36b2ea6b2e16b2d86b2cf6b2c66b2be6b2b56b,
        0x2ac6b2a46b29b6b2936b28a6b2826b2796b2716b2696b2616b2586b2506b2486,
        0xb2406b2386b2316b2296b2216b2196b2126b20a6b2026b1fb6b1f36b1ec6b1e5,
        0x6b1dd6b1d66b1cf6b1c86b1c16b1ba6b1b36b1ac6b1a56b19e6b1976b1916b18,
        0xa6b1836b17d6b1766b1706b16a6b1636b15d6b1576b1516b14a6b1446b13e6b1,
        0x386b1326b12d6b1276b1216b11b6b1166b1106b10b6b1056b1006b0fa6b0f56b,
        0x0f06b0eb6b0e66b0e16b0db6b0d76b0d26b0cd6b0c86b0c36b0be6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a36b09f6b09b6b0976b0936b08e6b08a6b0866b0836b07f,
        0x6b07b6b0776b0736b0706b06c6b0696b0656b0626b05e6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x783fc783ed783ce783a07836378318782bf78258781e478163780d77803f77f9,
        0xd77ef077e3b77d7c77cb677be977b1577a3b7795b778777778e776a2775b2774,
        0xbf773ca772d3771d9770df76fe476ee876deb76cef76bf276af5769f9768fe76,
        0x803767097661076518764227632d76239761467605575f6675e7875d8c75ca17,
        0x5bb875ad1759ec759097582775747756697558c754b2753d9753037522d7515a,
        0x7508974fb974eeb74e1e74d5474c8b74bc474aff74a3b74979748b8747fa7473,
        0xc74681745c77450e74457743a2742ee7423b7418a740db7402d73f8073ed573e,
        0x2b73d8273cdb73c3573b9073aed73a4b739aa7390b7386c737cf737337369973,
        0x5ff73567734cf73439733a4733107327d731ec7315b730cb7303c72faf72f227,
        0x2e9772e0c72d8272cf972c7272beb72b6572ae072a5b729d872956728d472853,
        0x727d472755726d772659725dd72561724e67246c723f27237a723027228a7221,
        0x47219e72129720b57204171fcf71f5c71eeb71e7a71e0a71d9a71d2b71cbd71c,
        0x5071be371b7671b0b71aa071a35719cb71962718f9718917182a717c37175c71,
        0x6f6716917162c715c871564715017149e7143c713db7137a71319712b9712597,
        0x11fa7119c7113e710e0710837102670fca70f6e70f1370eb870e5e70e0470daa,
        0x70d5170cf870ca070c4870bf170b9a70b4370aed70a9770a42709ed709997094,
        0x5708f17089d7084a707f8707a67075470702706b17066070610705c070570705,
        0x21704d27048370435703e77039a7034c70300702b3702677021b701cf7018470,
        0x139700ee700a47005a700106ffc76ff7e6ff356feec6fea46fe5c6fe156fdcd6,
        0xfd866fd406fcf96fcb36fc6d6fc286fbe26fb9d6fb596fb146fad06fa8c6fa48,
        0x6fa056f9c26f97f6f93c6f8fa6f8b86f8766f8346f7f36f7b26f7716f7306f6f,
        0x06f6b06f6706f6306f5f16f5b26f5736f5346f4f56f4b76f4796f43b6f3fe6f3,
        0xc06f3836f3466f30a6f2cd6f2916f2556f2196f1de6f1a26f1676f12c6f0f26f,
        0x0b76f07d6f0436f0096efcf6ef966ef5c6ef236eeea6eeb26ee796ee416ee096,
        0xedd16ed996ed616ed2a6ecf36ecbc6ec856ec4f6ec186ebe26ebac6eb766eb40,
        0x6eb0b6ead56eaa06ea6b6ea376ea026e9cd6e9996e9656e9316e8fd6e8ca6e89,
        0x66e8636e8306e7fd6e7ca6e7986e7656e7336e7016e6cf6e69d6e66c6e63a6e6,
        0x096e5d86e5a76e5766e5456e5156e4e46e4b46e4846e4546e4246e3f56e3c56e,
        0x3966e3676e3386e3096e2da6e2ab6e27d6e24f6e2216e1f36e1c56e1976e1696,
        0xe13c6e10f6e0e16e0b46e0876e05b6e02e6e0026dfd56dfa96df7d6df516df25,
        0x6def96dece6dea26de776de4c6de216ddf66ddcb6dda06dd766dd4b6dd216dcf,
        0x76dccd6dca36dc796dc506dc266dbfd6dbd36dbaa6db816db586db2f6db076da,
        0xde6dab66da8d6da656da3d6da156d9ed6d9c56d99e6d9766d94f6d9276d9006d,
        0x8d96d8b26d88b6d8646d83e6d8176d7f16d7cb6d7a46d77e6d7586d7326d70d6,
        0xd6e76d6c16d69c6d6776d6516d62c6d6076d5e26d5be6d5996d5746d5506d52b,
        0x6d5076d4e36d4bf6d49b6d4776d4536d42f6d40c6d3e86d3c56d3a16d37e6d35,
        0xb6d3386d3156d2f26d2d06d2ad6d28b6d2686d2466d2246d2016d1df6d1bd6d1,
        0x9c6d17a6d1586d1376d1156d0f46d0d26d0b16d0906d06f6d04e6d02d6d00d6c,
        0xfec6cfcb6cfab6cf8a6cf6a6cf4a6cf2a6cf0a6ceea6ceca6ceaa6ce8a6ce6b6,
        0xce4b6ce2c6ce0d6cded6cdce6cdaf6cd906cd716cd526cd346cd156ccf66ccd8,
        0x6ccb96cc9b6cc7d6cc5f6cc406cc226cc056cbe76cbc96cbab6cb8e6cb706cb5,
        0x36cb356cb186cafb6cade6cac16caa46ca876ca6a6ca4d6ca316ca146c9f86c9,
        0xdb6c9bf6c9a36c9876c96a6c94e6c9326c9176c8fb6c8df6c8c36c8a86c88c6c,
        0x8716c8566c83a6c81f6c8046c7e96c7ce6c7b36c7986c77e6c7636c7486c72e6,
        0xc7136c6f96c6df6c6c46c6aa6c6906c6766c65c6c6426c6286c60f6c5f56c5db,
        0x6c5c26c5a86c58f6c5766c55c6c5436c52a6c5116c4f86c4df6c4c66c4ae6c49,
        0x56c47c6c4646c44b6c4336c41b6c4026c3ea6c3d26c3ba6c3a26c38a6c3726c3,
        0x5a6c3426c32b6c3136c2fc6c2e46c2cd6c2b56c29e6c2876c2706c2596c2426c,
        0x22b6c2146c1fd6c1e66c1cf6c1b96c1a26c18c6c1756c15f6c1496c1326c11c6,
        0xc1066c0f06c0da6c0c46c0ae6c0986c0836c06d6c0576c0426c02c6c0176c002,
        0x6bfec6bfd76bfc26bfad6bf986bf836bf6e6bf596bf446bf2f6bf1b6bf066bef,
        0x16bedd6bec86beb46bea06be8b6be776be636be4f6be3b6be276be136bdff6bd,
        0xec6bdd86bdc46bdb16bd9d6bd8a6bd766bd636bd4f6bd3c6bd296bd166bd036b,
        0xcf06bcdd6bcca6bcb76bca46bc926bc7f6bc6c6bc5a6bc476bc356bc226bc106,
        0xbbfe6bbec6bbd96bbc76bbb56bba36bb916bb806bb6e6bb5c6bb4a6bb396bb27,
        0x6bb166bb046baf36bae16bad06babf6baae6ba9d6ba8c6ba7b6ba6a6ba596ba4,
        0x86ba376ba266ba166ba056b9f46b9e46b9d36b9c36b9b36b9a26b9926b9826b9,
        0x726b9626b9526b9426b9326b9226b9126b9036b8f36b8e36b8d46b8c46b8b56b,
        0x8a56b8966b8876b8776b8686b8596b84a6b83b6b82c6b81d6b80e6b7ff6b7f16,
        0xb7e26b7d36b7c56b7b66b7a86b7996b78b6b77c6b76e6b7606b7526b7446b736,
        0x6b7286b71a6b70c6b6fe6b6f06b6e26b6d56b6c76b6b96b6ac6b69e6b6916b68,
        0x46b6766b6696b65c6b64f6b6426b6356b6286b61b6b60e6b6016b5f46b5e76b5,
        0xdb6b5ce6b5c16b5b56b5a96b59c6b5906b5836b5776b56b6b55f6b5536b5476b,
        0x53b6b52f6b5236b5176b50b6b4ff6b4f46b4e86b4dd6b4d16b4c66b4ba6b4af6,
        0xb4a36b4986b48d6b4826b4776b46c6b4616b4566b44b6b4406b4356b42a6b420,
        0x6b4156b40b6b4006b3f66b3eb6b3e16b3d66b3cc6b3c26b3b86b3ae6b3a46b39,
        0xa6b3906b3866b37c6b3726b3686b35f6b3556b34b6b3426b3386b32f6b3266b3,
        0x1c6b3136b30a6b3016b2f86b2ef6b2e66b2dd6b2d46b2cb6b2c26b2b96b2b16b,
        0x2a86b29f6b2976b28e6b2866b27d6b2756b26d6b2656b25c6b2546b24c6b2446,
        0xb23c6b2346b22d6b2256b21d6b2156b20e6b2066b1ff6b1f76b1f06b1e86b1e1,
        0x6b1da6b1d36b1cb6b1c46b1bd6b1b66b1af6b1a86b1a26b19b6b1946b18d6b18,
        0x76b1806b17a6b1736b16d6b1666b1606b15a6b1546b14d6b1476b1416b13b6b1,
        0x356b1306b12a6b1246b11e6b1196b1136b10d6b1086b1036b0fd6b0f86b0f36b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c66b0c16b0bc6b0b86b0b36,
        0xb0ae6b0aa6b0a66b0a16b09d6b0996b0956b0916b08c6b0886b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06a6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 193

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
        checkHeight grid (reachTick 140 193) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 193 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 193 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 193 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 193 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 193 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 193 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 193 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 193 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 193 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 193 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 193 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 193 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 193 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P193
