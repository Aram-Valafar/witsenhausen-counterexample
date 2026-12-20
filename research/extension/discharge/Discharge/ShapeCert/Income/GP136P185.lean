import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fc763ef763d9763bb76394763667632e762f0762a97625b76205761a,
        0x876145760da7606975ff275f7675ef475e6c75ddf75d4e75cb975c1f75b8175a,
        0xe075a3b75993758e97583b7578b756d9756257556f754b7753fe753437528875,
        0x1cb7510e7504f74f9174ed174e1274d5274c9274bd274b1274a5274993748d37,
        0x48147475674698745da7451d74461743a5742ea7423074176740be7400673f4f,
        0x73e9873de373d2f73c7b73bc973b1773a67739b7739087385b737ae737027365,
        0x8735ae735057345e733b7733117326d731c9731277308572fe572f4572ea672e,
        0x0972d6c72cd172c3672b9c72b0372a6c729d57293f728aa7281672783726f172,
        0x660725cf72540724b272424723977230b72280721f67216d720e47205d71fd67,
        0x1f5071ecb71e4671dc371d4071cbe71c3d71bbc71b3d71abe71a40719c271946,
        0x718ca7184e717d47175a716e171668715f17157a715037148e71419713a47133,
        0x0712bd7124b711d971168710f7710877101870fa970f3b70ece70e6170df470d,
        0x8970d1d70cb370c4970bdf70b7670b0e70aa670a3f709d8709727090c708a770,
        0x842707de7077a70717706b470652705f07058f7052e704ce7046e7040f703b07,
        0x0351702f37029670239701dc7018070124700c97006e700146ffba6ff606ff07,
        0x6feae6fe566fdfe6fda66fd4f6fcf86fca26fc4c6fbf66fba16fb4c6faf86faa,
        0x46fa506f9fd6f9aa6f9576f9056f8b36f8626f8106f7c06f76f6f71f6f6cf6f6,
        0x806f6316f5e26f5946f5456f4f86f4aa6f45d6f4106f3c46f3786f32c6f2e06f,
        0x2956f24a6f1ff6f1b56f16b6f1216f0d86f08f6f0466effd6efb56ef6d6ef256,
        0xeede6ee976ee506ee096edc36ed7d6ed376ecf26ecad6ec686ec236ebdf6eb9a,
        0x6eb576eb136eacf6ea8c6ea496ea076e9c46e9826e9406e8ff6e8bd6e87c6e83,
        0xb6e7fb6e7ba6e77a6e73a6e6fa6e6bb6e67b6e63c6e5fe6e5bf6e5816e5436e5,
        0x056e4c76e4896e44c6e40f6e3d26e3966e3596e31d6e2e16e2a56e26a6e22e6e,
        0x1f36e1b86e17d6e1436e1096e0ce6e0956e05b6e0216dfe86dfaf6df766df3d6,
        0xdf046decc6de946de5c6de246ddec6ddb56dd7e6dd466dd106dcd96dca26dc6c,
        0x6dc366dc006dbca6db946db5f6db296daf46dabf6da8b6da566da216d9ed6d9b,
        0x96d9856d9516d91e6d8ea6d8b76d8846d8516d81e6d7eb6d7b96d7876d7556d7,
        0x236d6f16d6bf6d68d6d65c6d62b6d5fa6d5c96d5986d5676d5376d5076d4d66d,
        0x4a66d4776d4476d4176d3e86d3b86d3896d35a6d32b6d2fd6d2ce6d2a06d2716,
        0xd2436d2156d1e76d1ba6d18c6d15f6d1316d1046d0d76d0aa6d07d6d0516d024,
        0x6cff86cfcb6cf9f6cf736cf476cf1c6cef06cec46ce996ce6e6ce436ce186cde,
        0xd6cdc26cd986cd6d6cd436cd186ccee6ccc46cc9a6cc716cc476cc1e6cbf46cb,
        0xcb6cba26cb796cb506cb276cafe6cad66caad6ca856ca5d6ca356ca0d6c9e56c,
        0x9bd6c9956c96e6c9466c91f6c8f86c8d16c8aa6c8836c85c6c8356c80f6c7e86,
        0xc7c26c79c6c7766c7506c72a6c7046c6de6c6b96c6936c66e6c6496c6236c5fe,
        0x6c5d96c5b56c5906c56b6c5476c5226c4fe6c4d96c4b56c4916c46d6c4496c42,
        0x66c4026c3de6c3bb6c3986c3746c3516c32e6c30b6c2e86c2c66c2a36c2806c2,
        0x5e6c23b6c2196c1f76c1d56c1b36c1916c16f6c14d6c12b6c10a6c0e86c0c76c,
        0x0a66c0846c0636c0426c0216c0016bfe06bfbf6bf9f6bf7e6bf5e6bf3d6bf1d6,
        0xbefd6bedd6bebd6be9d6be7d6be5e6be3e6be1e6bdff6bde06bdc06bda16bd82,
        0x6bd636bd446bd256bd066bce86bcc96bcab6bc8c6bc6e6bc506bc316bc136bbf,
        0x56bbd76bbb96bb9c6bb7e6bb606bb436bb256bb086baeb6bacd6bab06ba936ba,
        0x766ba596ba3c6ba206ba036b9e66b9ca6b9ad6b9916b9756b9596b93c6b9206b,
        0x9046b8e86b8cd6b8b16b8956b87a6b85e6b8436b8276b80c6b7f16b7d56b7ba6,
        0xb79f6b7846b76a6b74f6b7346b7196b6ff6b6e46b6ca6b6b06b6956b67b6b661,
        0x6b6476b62d6b6136b5f96b5df6b5c66b5ac6b5926b5796b55f6b5466b52d6b51,
        0x46b4fa6b4e16b4c86b4af6b4966b47e6b4656b44c6b4346b41b6b4036b3ea6b3,
        0xd26b3ba6b3a16b3896b3716b3596b3416b3296b3126b2fa6b2e26b2cb6b2b36b,
        0x29c6b2846b26d6b2566b23f6b2276b2106b1f96b1e26b1cc6b1b56b19e6b1876,
        0xb1716b15a6b1446b12d6b1176b1016b0ea6b0d46b0be6b0a86b0926b07c6b066,
        0x6b0516b03b6b0256b0106affa6afe56afcf6afba6afa56af906af7a6af656af5,
        0x06af3b6af266af126aefd6aee86aed36aebf6aeaa6ae966ae816ae6d6ae596ae,
        0x456ae306ae1c6ae086adf46ade06adcc6adb96ada56ad916ad7e6ad6a6ad566a,
        0xd436ad306ad1c6ad096acf66ace36acd06acbd6acaa6ac976ac846ac716ac5e6,
        0xac4c6ac396ac266ac146ac016abef6abdd6abca6abb86aba66ab946ab826ab70,
        0x6ab5e6ab4c6ab3a6ab296ab176ab056aaf46aae26aad16aabf6aaae6aa9d6aa8,
        0xb6aa7a6aa696aa586aa476aa366aa256aa146aa046a9f36a9e26a9d26a9c16a9,
        0xb06a9a06a9906a97f6a96f6a95f6a94f6a93f6a92e6a91e6a90f6a8ff6a8ef6a,
        0x8df6a8cf6a8c06a8b06a8a06a8916a8826a8726a8636a8546a8446a8356a8266,
        0xa8176a8086a7f96a7ea6a7db6a7cd6a7be6a7af6a7a06a7926a7836a7756a767,
        0x6a7586a74a6a73c6a72e6a71f6a7116a7036a6f56a6e76a6da6a6cc6a6be6a6b,
        0x06a6a36a6956a6886a67a6a66d6a65f6a6526a6456a6386a62a6a61d6a6106a6,
        0x036a5f66a5e96a5dd6a5d06a5c36a5b66a5aa6a59d6a5916a5846a5786a56c6a,
        0x55f6a5536a5476a53b6a52f6a5236a5176a50b6a4ff6a4f36a4e76a4dc6a4d06,
        0xa4c46a4b96a4ad6a4a26a4966a48b6a4806a4756a4696a45e6a4536a4486a43d,
        0x6a4326a4286a41d6a4126a4076a3fd6a3f26a3e86a3dd6a3d36a3c86a3be6a3b,
        0x46a3aa6a39f6a3956a38b6a3816a3776a36e6a3646a35a6a3506a3476a33d6a3,
        0x336a32a6a3206a3176a30e6a3046a2fb6a2f26a2e96a2e06a2d76a2ce6a2c56a,
        0x2bc6a2b36a2aa6a2a26a2996a2906a2886a27f6a2776a26f6a2666a25e6a2566,
        0xa24e6a2456a23d6a2356a22d6a2266a21e6a2166a20e6a2076a1ff6a1f76a1f0,
        0x6a1e86a1e16a1da6a1d26a1cb6a1c46a1bd6a1b66a1af6a1a86a1a16a19a6a19,
        0x36a18c6a1866a17f6a1786a1726a16b6a1656a15f6a1586a1526a14c6a1466a1,
        0x406a13a6a1346a12e6a1286a1226a11c6a1176a1116a10b6a1066a1006a0fb6a,
        0x0f56a0f06a0eb6a0e66a0e16a0db6a0d66a0d16a0cd6a0c86a0c36a0be6a0b96,
        0xa0b56a0b06a0ac6a0a76a0a36a09e6a09a6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0726a06f6a06b6a0686a0646a0616a05d6a05a6a0576a05,
        0x46a0506a04d6a04a6a0476a0446a0426a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fe763f5763e4763ca763a77637d7634a7630f762cc7628276230761d67617,
        0x67610f760a17602d75fb475f3475eb075e2675d9775d0375c6c75bd075b3075a,
        0x8d759e77593e75891757e3757317567e755c9755127545a753a0752e57522975,
        0x16c750ae74fef74f3074e7174db274cf274c3274b7274ab2749f274933748737,
        0x47b5746f6746397457b744bf74402743477428c741d37411a7406173faa73ef3,
        0x73e3d73d8873cd573c2173b6f73abe73a0e7395f738b17380473758736ac7360,
        0x273559734b17340a73364732bf7321b73178730d57303472f9472ef572e5772d,
        0xba72d1e72c8372be972b4f72ab772a207298a728f472860727cc7273a726a872,
        0x61772587724f97246a723dd72351722c67223b721b172128720a07201971f937,
        0x1f0d71e8871e0471d8171cff71c7d71bfc71b7c71afd71a7f71a017198471907,
        0x7188c71811717977171d716a47162c715b57153e714c871453713de7136a712f,
        0x77128471212711a071130710bf7105070fe170f7270f0470e9770e2a70dbe70d,
        0x5370ce870c7e70c1470bab70b4270ada70a7270a0b709a57093f708d97087470,
        0x810707ac70748706e57068370621705bf7055e704fe7049e7043e703df703807,
        0x0322702c5702677020a701ae70152700f77009b700416ffe76ff8d6ff336feda,
        0x6fe826fe2a6fdd26fd7b6fd246fccd6fc776fc216fbcc6fb776fb226face6fa7,
        0xa6fa266f9d36f9806f92e6f8dc6f88a6f8396f7e86f7976f7476f6f76f6a76f6,
        0x586f6096f5bb6f56c6f51e6f4d16f4846f4376f3ea6f39e6f3526f3066f2ba6f,
        0x26f6f2256f1da6f1906f1466f0fd6f0b36f06a6f0226efd96ef916ef496ef026,
        0xeeba6ee736ee2d6ede66eda06ed5a6ed156eccf6ec8a6ec456ec016ebbc6eb78,
        0x6eb356eaf16eaae6ea6b6ea286e9e66e9a36e9616e9206e8de6e89d6e85c6e81,
        0xb6e7da6e79a6e75a6e71a6e6da6e69b6e65c6e61d6e5de6e5a06e5626e5246e4,
        0xe66e4a86e46b6e42e6e3f16e3b46e3776e33b6e2ff6e2c36e2876e24c6e2116e,
        0x1d66e19b6e1606e1266e0eb6e0b16e0786e03e6e0046dfcb6df926df596df216,
        0xdee86deb06de786de406de086ddd16dd996dd626dd2b6dcf46dcbe6dc876dc51,
        0x6dc1b6dbe56dbaf6db796db446db0f6dada6daa56da706da3c6da076d9d36d99,
        0xf6d96b6d9386d9046d8d16d89d6d86a6d8376d8056d7d26d7a06d76e6d73b6d7,
        0x0a6d6d86d6a66d6756d6436d6126d5e16d5b06d5806d54f6d51f6d4ef6d4be6d,
        0x48e6d45f6d42f6d3ff6d3d06d3a16d3726d3436d3146d2e56d2b76d2896d25a6,
        0xd22c6d1fe6d1d06d1a36d1756d1486d11b6d0ed6d0c06d0946d0676d03a6d00e,
        0x6cfe16cfb56cf896cf5d6cf316cf066ceda6ceaf6ce836ce586ce2d6ce026cdd,
        0x76cdad6cd826cd586cd2e6cd036ccd96ccaf6cc866cc5c6cc326cc096cbe06cb,
        0xb66cb8d6cb646cb3b6cb136caea6cac16ca996ca716ca496ca216c9f96c9d16c,
        0x9a96c9816c95a6c9336c90b6c8e46c8bd6c8966c86f6c8496c8226c7fc6c7d56,
        0xc7af6c7896c7636c73d6c7176c6f16c6cc6c6a66c6816c65b6c6366c6116c5ec,
        0x6c5c76c5a26c57d6c5596c5346c5106c4ec6c4c76c4a36c47f6c45b6c4386c41,
        0x46c3f06c3cd6c3a96c3866c3636c3406c31d6c2fa6c2d76c2b46c2926c26f6c2,
        0x4d6c22a6c2086c1e66c1c46c1a26c1806c15e6c13c6c11b6c0f96c0d86c0b66c,
        0x0956c0746c0536c0326c0116bff06bfcf6bfaf6bf8e6bf6e6bf4e6bf2d6bf0d6,
        0xbeed6becd6bead6be8d6be6d6be4e6be2e6be0f6bdef6bdd06bdb16bd926bd73,
        0x6bd546bd356bd166bcf76bcd86bcba6bc9b6bc7d6bc5f6bc406bc226bc046bbe,
        0x66bbc86bbab6bb8d6bb6f6bb526bb346bb176baf96badc6babf6baa26ba856ba,
        0x686ba4b6ba2e6ba116b9f56b9d86b9bc6b99f6b9836b9676b94a6b92e6b9126b,
        0x8f66b8da6b8bf6b8a36b8876b86c6b8506b8356b8196b7fe6b7e36b7c86b7ad6,
        0xb7926b7776b75c6b7416b7276b70c6b6f26b6d76b6bd6b6a26b6886b66e6b654,
        0x6b63a6b6206b6066b5ec6b5d26b5b96b59f6b5866b56c6b5536b5396b5206b50,
        0x76b4ee6b4d56b4bc6b4a36b48a6b4716b4596b4406b4276b40f6b3f66b3de6b3,
        0xc66b3ae6b3956b37d6b3656b34d6b3356b31e6b3066b2ee6b2d76b2bf6b2a76b,
        0x2906b2796b2616b24a6b2336b21c6b2056b1ee6b1d76b1c06b1a96b1936b17c6,
        0xb1666b14f6b1396b1226b10c6b0f66b0df6b0c96b0b36b09d6b0876b0716b05c,
        0x6b0466b0306b01b6b0056afef6afda6afc56afaf6af9a6af856af706af5b6af4,
        0x66af316af1c6af076aef26aede6aec96aeb56aea06ae8c6ae776ae636ae4f6ae,
        0x3a6ae266ae126adfe6adea6add66adc26adaf6ad9b6ad876ad746ad606ad4d6a,
        0xd396ad266ad136acff6acec6acd96acc66acb36aca06ac8d6ac7a6ac686ac556,
        0xac426ac306ac1d6ac0b6abf86abe66abd46abc16abaf6ab9d6ab8b6ab796ab67,
        0x6ab556ab436ab316ab206ab0e6aafc6aaeb6aad96aac86aab76aaa56aa946aa8,
        0x36aa726aa616aa506aa3f6aa2e6aa1d6aa0c6a9fb6a9ea6a9da6a9c96a9b96a9,
        0xa86a9986a9876a9776a9676a9576a9476a9366a9266a9166a9076a8f76a8e76a,
        0x8d76a8c76a8b86a8a86a8996a8896a87a6a86a6a85b6a84c6a83d6a82e6a81e6,
        0xa80f6a8006a7f26a7e36a7d46a7c56a7b66a7a86a7996a78b6a77c6a76e6a75f,
        0x6a7516a7436a7356a7266a7186a70a6a6fc6a6ee6a6e06a6d36a6c56a6b76a6a,
        0x96a69c6a68e6a6816a6736a6666a6596a64b6a63e6a6316a6246a6176a60a6a5,
        0xfd6a5f06a5e36a5d66a5c96a5bd6a5b06a5a46a5976a58b6a57e6a5726a5656a,
        0x5596a54d6a5416a5356a5296a51d6a5116a5056a4f96a4ed6a4e16a4d66a4ca6,
        0xa4bf6a4b36a4a86a49c6a4916a4866a47a6a46f6a4646a4596a44e6a4436a438,
        0x6a42d6a4226a4176a40d6a4026a3f76a3ed6a3e26a3d86a3ce6a3c36a3b96a3a,
        0xf6a3a56a39a6a3906a3866a37c6a3726a3696a35f6a3556a34b6a3426a3386a3,
        0x2f6a3256a31c6a3126a3096a3006a2f76a2ed6a2e46a2db6a2d26a2c96a2c06a,
        0x2b86a2af6a2a66a29d6a2956a28c6a2846a27b6a2736a26a6a2626a25a6a2526,
        0xa24a6a2416a2396a2316a2296a2226a21a6a2126a20a6a2036a1fb6a1f46a1ec,
        0x6a1e56a1dd6a1d66a1cf6a1c76a1c06a1b96a1b26a1ab6a1a46a19d6a1966a19,
        0x06a1896a1826a17c6a1756a16f6a1686a1626a15b6a1556a14f6a1496a1436a1,
        0x3d6a1376a1316a12b6a1256a11f6a1196a1146a10e6a1096a1036a0fe6a0f86a,
        0x0f36a0ee6a0e86a0e36a0de6a0d96a0d46a0cf6a0ca6a0c56a0c16a0bc6a0b76,
        0xa0b36a0ae6a0a96a0a56a0a16a09c6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0746a0716a06d6a0696a0666a0626a05f6a05c6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03d6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 185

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
        checkHeight grid (reachTick 136 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 185 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 185 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 185 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 185 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 185 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 185 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P185
