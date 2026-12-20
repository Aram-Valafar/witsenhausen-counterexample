import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffc75fef75fda75fbc75f9775f6975f3375ef675eb175e6475e1075db,
        0x675d5575cec75c7e75c0a75b8f75b1075a8b75a0175973758e17584a757af757,
        0x107566e755c97552175476753c97531a75268751b5751007504974f9174ed874,
        0xe1d74d6374ca674bea74b2d74a6f749b2748f47483574777746b9745fc7453e7,
        0x4480743c3743077424b7418f740d47401973f6073ea773dee73d3773c8073bca,
        0x73b1573a60739ad738fa7384873797736e8736397358b734de7343273387732d,
        0xd732337318b730e47303e72f9972ef572e5172daf72d0e72c6e72bce72b3072a,
        0x93729f67295b728c0728277278e726f772660725ca72536724a27240f7237d72,
        0x2ec7225b721cc7213d720b07202371f9771f0c71e8271df971d7071ce871c617,
        0x1bdb71b5671ad271a4e719cb71949718c871847717c771748716ca7164c715d0,
        0x71553714d87145d713e37136a712f17127a712027118c71116710a17102c70fb,
        0x870f4570ed270e6070def70d7e70d0e70c9e70c2f70bc170b5370ae670a7970a,
        0x0d709a270937708cd70863707fa7079170729706c17065a705f47058d7052870,
        0x4c37045f703fb7039770334702d2702707020e701ad7014c700ec7008d7002e6,
        0xffcf6ff716ff136feb66fe596fdfc6fda06fd456fce96fc8f6fc346fbda6fb81,
        0x6fb286facf6fa776fa1f6f9c86f9716f91a6f8c46f86e6f8186f7c36f76e6f71,
        0xa6f6c66f6736f61f6f5cc6f57a6f5286f4d66f4846f4336f3e36f3926f3426f2,
        0xf26f2a36f2546f2056f1b76f1696f11b6f0cd6f0806f0346efe76ef9b6ef4f6e,
        0xf046eeb86ee6d6ee236edd86ed8e6ed456ecfb6ecb26ec696ec216ebd96eb916,
        0xeb496eb016eaba6ea736ea2d6e9e66e9a06e95b6e9156e8d06e88b6e8466e802,
        0x6e7be6e77a6e7366e6f36e6af6e66d6e62a6e5e76e5a56e5636e5226e4e06e49,
        0xf6e45e6e41d6e3dd6e39d6e35d6e31d6e2dd6e29e6e25f6e2206e1e16e1a36e1,
        0x656e1276e0e96e0ab6e06e6e0316dff46dfb76df7b6df3f6df036dec76de8b6d,
        0xe506de156ddda6dd9f6dd646dd2a6dcef6dcb56dc7c6dc426dc096dbcf6db966,
        0xdb5d6db256daec6dab46da7c6da446da0c6d9d56d99d6d9666d92f6d8f96d8c2,
        0x6d88b6d8556d81f6d7e96d7b36d77e6d7496d7136d6de6d6a96d6756d6406d60,
        0xc6d5d86d5a46d5706d53c6d5086d4d56d4a26d46f6d43c6d4096d3d76d3a46d3,
        0x726d3406d30e6d2dc6d2ab6d2796d2486d2176d1e66d1b56d1846d1536d1236d,
        0x0f36d0c36d0936d0636d0336d0046cfd46cfa56cf766cf476cf186cee96cebb6,
        0xce8d6ce5e6ce306ce026cdd46cda76cd796cd4c6cd1e6ccf16ccc46cc976cc6b,
        0x6cc3e6cc116cbe56cbb96cb8d6cb616cb356cb096cade6cab26ca876ca5c6ca3,
        0x06ca066c9db6c9b06c9856c95b6c9316c9066c8dc6c8b26c8886c85f6c8356c8,
        0x0c6c7e26c7b96c7906c7676c73e6c7156c6ed6c6c46c69c6c6736c64b6c6236c,
        0x5fb6c5d36c5ab6c5846c55c6c5356c50d6c4e66c4bf6c4986c4716c44b6c4246,
        0xc3fd6c3d76c3b16c38a6c3646c33e6c3186c2f36c2cd6c2a76c2826c25d6c237,
        0x6c2126c1ed6c1c86c1a36c17e6c15a6c1356c1116c0ec6c0c86c0a46c0806c05,
        0xc6c0386c0146bff16bfcd6bfaa6bf866bf636bf406bf1d6befa6bed76beb46be,
        0x926be6f6be4c6be2a6be086bde66bdc36bda16bd7f6bd5e6bd3c6bd1a6bcf96b,
        0xcd76bcb66bc946bc736bc526bc316bc106bbef6bbcf6bbae6bb8d6bb6d6bb4c6,
        0xbb2c6bb0c6baec6bacc6baac6ba8c6ba6c6ba4c6ba2d6ba0d6b9ee6b9ce6b9af,
        0x6b9906b9716b9526b9336b9146b8f56b8d66b8b86b8996b87b6b85c6b83e6b82,
        0x06b8026b7e46b7c66b7a86b78a6b76c6b74f6b7316b7146b6f66b6d96b6bc6b6,
        0x9f6b6826b6656b6486b62b6b60e6b5f16b5d56b5b86b59c6b57f6b5636b5476b,
        0x52b6b50f6b4f36b4d76b4bb6b49f6b4846b4686b44c6b4316b4166b3fa6b3df6,
        0xb3c46b3a96b38e6b3736b3586b33d6b3226b3086b2ed6b2d36b2b86b29e6b283,
        0x6b2696b24f6b2356b21b6b2016b1e76b1cd6b1b46b19a6b1806b1676b14e6b13,
        0x46b11b6b1026b0e86b0cf6b0b66b09d6b0856b06c6b0536b03a6b0226b0096af,
        0xf16afd86afc06afa86af8f6af776af5f6af476af2f6af186af006aee86aed06a,
        0xeb96aea16ae8a6ae726ae5b6ae446ae2d6ae156adfe6ade76add06adba6ada36,
        0xad8c6ad756ad5f6ad486ad326ad1b6ad056acef6acd86acc26acac6ac966ac80,
        0x6ac6a6ac546ac3f6ac296ac136abfe6abe86abd36abbd6aba86ab936ab7d6ab6,
        0x86ab536ab3e6ab296ab146aaff6aaeb6aad66aac16aaad6aa986aa846aa6f6aa,
        0x5b6aa476aa326aa1e6aa0a6a9f66a9e26a9ce6a9ba6a9a66a9936a97f6a96b6a,
        0x9586a9446a9316a91e6a90a6a8f76a8e46a8d16a8bd6a8aa6a8976a8856a8726,
        0xa85f6a84c6a83a6a8276a8146a8026a7ef6a7dd6a7cb6a7b86a7a66a7946a782,
        0x6a7706a75e6a74c6a73a6a7286a7176a7056a6f36a6e26a6d06a6bf6a6ad6a69,
        0xc6a68b6a67a6a6686a6576a6466a6356a6246a6136a6036a5f26a5e16a5d06a5,
        0xc06a5af6a59f6a58e6a57e6a56e6a55d6a54d6a53d6a52d6a51d6a50d6a4fd6a,
        0x4ed6a4dd6a4ce6a4be6a4ae6a49f6a48f6a4806a4706a4616a4516a4426a4336,
        0xa4246a4156a4066a3f76a3e86a3d96a3ca6a3bb6a3ad6a39e6a38f6a3816a372,
        0x6a3646a3566a3476a3396a32b6a31d6a30e6a3006a2f26a2e46a2d76a2c96a2b,
        0xb6a2ad6a2a06a2926a2846a2776a2696a25c6a24f6a2416a2346a2276a21a6a2,
        0x0d6a2006a1f36a1e66a1d96a1cc6a1c06a1b36a1a66a19a6a18d6a1816a1746a,
        0x1686a15c6a14f6a1436a1376a12b6a11f6a1136a1076a0fb6a0ef6a0e36a0d86,
        0xa0cc6a0c06a0b56a0a96a09e6a0926a0876a07c6a0716a0656a05a6a04f6a044,
        0x6a0396a02e6a0236a0196a00e6a00369ff969fee69fe369fd969fce69fc469fb,
        0xa69fb069fa569f9b69f9169f8769f7d69f7369f6969f5f69f5669f4c69f4269f,
        0x3869f2f69f2569f1c69f1369f0969f0069ef769eed69ee469edb69ed269ec969,
        0xec069eb769eaf69ea669e9d69e9569e8c69e8369e7b69e7269e6a69e6269e596,
        0x9e5169e4969e4169e3969e3169e2969e2169e1969e1169e0a69e0269dfa69df3,
        0x69deb69de469ddd69dd569dce69dc769dc069db869db169daa69da369d9c69d9,
        0x669d8f69d8869d8169d7b69d7469d6e69d6769d6169d5a69d5469d4e69d4869d,
        0x4269d3c69d3669d3069d2a69d2469d1e69d1869d1369d0d69d0769d0269cfc69,
        0xcf769cf269cec69ce769ce269cdd69cd869cd369cce69cc969cc469cbf69cbb6,
        0x9cb669cb169cad69ca869ca469c9f69c9b69c9769c9369c8f69c8a69c8669c82,
        0x69c7f69c7b69c7769c7369c6f69c6c69c6869c6569c6169c5e69c5b69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3c69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffe75ff575fe475fcb75fa975f8075f4e75f1575ed375e8b75e3a75de375d8,
        0x575d2075cb575c4475bcc75b5075ace75a46759ba7592a75895757fc7575f756,
        0xbf7561b75575754cb7541f75371752c17520e7515a750a474fec74f3474e7a74,
        0xdc074d0474c4874b8b74ace74a107495274894747d6747187465a7459c744df7,
        0x442174365742a8741ec741317407673fbc73f0373e4a73d9273cdb73c2473b6f,
        0x73aba73a0673953738a1737ef7373f73690735e17353473487733dc733317328,
        0x8731df731377309172feb72f4672ea372e0072d5e72cbd72c1e72b7f72ae172a,
        0x44729a87290d72873727da72742726ab7261572580724eb72458723c57233472,
        0x2a37221372184720f67206971fdd71f5171ec771e3d71db471d2c71ca571c1e7,
        0x1b9971b1471a9071a0c7198a71908718877180771788717097168b7160e71591,
        0x715167149b71420713a77132e712b57123e711c771151710db7106670ff270f7,
        0xe70f0b70e9970e2770db670d4670cd670c6670bf870b8a70b1c70aaf70a43709,
        0xd77096c70902708987082e707c57075d706f57068d70627705c07055b704f570,
        0x4917042c703c97036570303702a17023f701dd7017d7011c700bc7005d6fffe6,
        0xffa06ff426fee46fe876fe2a6fdce6fd726fd176fcbc6fc616fc076fbae6fb54,
        0x6fafb6faa36fa4b6f9f36f99c6f9456f8ef6f8996f8436f7ee6f7996f7446f6f,
        0x06f69c6f6496f5f66f5a36f5516f4ff6f4ad6f45c6f40b6f3ba6f36a6f31a6f2,
        0xca6f27b6f22c6f1de6f1906f1426f0f46f0a76f05a6f00d6efc16ef756ef296e,
        0xede6ee936ee486edfe6edb36ed6a6ed206ecd76ec8e6ec456ebfd6ebb46eb6d6,
        0xeb256eade6ea976ea506ea0a6e9c36e97e6e9386e8f36e8ad6e8696e8246e7e0,
        0x6e79c6e7586e7146e6d16e68e6e64b6e6096e5c66e5846e5426e5016e4c06e47,
        0xf6e43e6e3fd6e3bd6e37d6e33d6e2fd6e2be6e27e6e23f6e2016e1c26e1846e1,
        0x466e1086e0ca6e08d6e04f6e0126dfd66df996df5d6df216dee56dea96de6d6d,
        0xe326ddf76ddbc6dd816dd476dd0d6dcd26dc996dc5f6dc256dbec6dbb36db7a6,
        0xdb416db096dad06da986da606da286d9f16d9b96d9826d94b6d9146d8dd6d8a7,
        0x6d8706d83a6d8046d7ce6d7996d7636d72e6d6f96d6c46d68f6d65a6d6266d5f,
        0x26d5be6d58a6d5566d5226d4ef6d4bb6d4886d4556d4236d3f06d3bd6d38b6d3,
        0x596d3276d2f56d2c36d2926d2606d22f6d1fe6d1cd6d19c6d16c6d13b6d10b6d,
        0x0db6d0ab6d07b6d04b6d01b6cfec6cfbd6cf8d6cf5e6cf306cf016ced26cea46,
        0xce756ce476ce196cdeb6cdbd6cd906cd626cd356cd086ccdb6ccae6cc816cc54,
        0x6cc286cbfb6cbcf6cba36cb776cb4b6cb1f6caf36cac86ca9c6ca716ca466ca1,
        0xb6c9f06c9c56c99b6c9706c9466c91b6c8f16c8c76c89d6c8746c84a6c8206c7,
        0xf76c7ce6c7a46c77b6c7526c72a6c7016c6d86c6b06c6876c65f6c6376c60f6c,
        0x5e76c5bf6c5986c5706c5486c5216c4fa6c4d36c4ac6c4856c45e6c4376c4116,
        0xc3ea6c3c46c39e6c3776c3516c32b6c3066c2e06c2ba6c2956c26f6c24a6c225,
        0x6c2006c1db6c1b66c1916c16c6c1486c1236c0ff6c0da6c0b66c0926c06e6c04,
        0xa6c0266c0036bfdf6bfbb6bf986bf756bf526bf2e6bf0b6bee86bec66bea36be,
        0x806be5e6be3b6be196bdf76bdd46bdb26bd906bd6f6bd4d6bd2b6bd096bce86b,
        0xcc66bca56bc846bc636bc426bc216bc006bbdf6bbbe6bb9e6bb7d6bb5d6bb3c6,
        0xbb1c6bafc6badc6babc6ba9c6ba7c6ba5c6ba3c6ba1d6b9fd6b9de6b9bf6b99f,
        0x6b9806b9616b9426b9236b9056b8e66b8c76b8a96b88a6b86c6b84d6b82f6b81,
        0x16b7f36b7d56b7b76b7996b77b6b75e6b7406b7236b7056b6e86b6cb6b6ad6b6,
        0x906b6736b6566b6396b61c6b6006b5e36b5c76b5aa6b58e6b5716b5556b5396b,
        0x51d6b5016b4e56b4c96b4ad6b4916b4766b45a6b43f6b4236b4086b3ed6b3d16,
        0xb3b66b39b6b3806b3656b34a6b3306b3156b2fa6b2e06b2c56b2ab6b2916b276,
        0x6b25c6b2426b2286b20e6b1f46b1da6b1c16b1a76b18d6b1746b15a6b1416b12,
        0x86b10e6b0f56b0dc6b0c36b0aa6b0916b0786b05f6b0476b02e6b0156affd6af,
        0xe46afcc6afb46af9c6af836af6b6af536af3b6af236af0c6aef46aedc6aec56a,
        0xead6ae956ae7e6ae676ae4f6ae386ae216ae0a6adf36addc6adc56adae6ad976,
        0xad816ad6a6ad536ad3d6ad266ad106acfa6ace46accd6acb76aca16ac8b6ac75,
        0x6ac5f6ac4a6ac346ac1e6ac086abf36abdd6abc86abb36ab9d6ab886ab736ab5,
        0xe6ab496ab346ab1f6ab0a6aaf56aae06aacc6aab76aaa26aa8e6aa796aa656aa,
        0x516aa3d6aa286aa146aa006a9ec6a9d86a9c46a9b06a99d6a9896a9756a9626a,
        0x94e6a93b6a9276a9146a9016a8ed6a8da6a8c76a8b46a8a16a88e6a87b6a8686,
        0xa8566a8436a8306a81e6a80b6a7f96a7e66a7d46a7c26a7af6a79d6a78b6a779,
        0x6a7676a7556a7436a7316a7206a70e6a6fc6a6eb6a6d96a6c86a6b66a6a56a69,
        0x36a6826a6716a6606a64f6a63e6a62d6a61c6a60b6a5fa6a5e96a5d96a5c86a5,
        0xb86a5a76a5976a5866a5766a5666a5556a5456a5356a5256a5156a5056a4f56a,
        0x4e56a4d56a4c66a4b66a4a66a4976a4876a4786a4686a4596a44a6a43b6a42b6,
        0xa41c6a40d6a3fe6a3ef6a3e06a3d16a3c36a3b46a3a56a3976a3886a37a6a36b,
        0x6a35d6a34e6a3406a3326a3246a3156a3076a2f96a2eb6a2de6a2d06a2c26a2b,
        0x46a2a66a2996a28b6a27e6a2706a2636a2556a2486a23b6a22e6a2206a2136a2,
        0x066a1f96a1ec6a1e06a1d36a1c66a1b96a1ad6a1a06a1936a1876a17a6a16e6a,
        0x1626a1556a1496a13d6a1316a1256a1196a10d6a1016a0f56a0e96a0dd6a0d26,
        0xa0c66a0bb6a0af6a0a46a0986a08d6a0816a0766a06b6a0606a0556a04a6a03f,
        0x6a0346a0296a01e6a0136a00969ffe69ff369fe969fde69fd469fc969fbf69fb,
        0x569faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5169f4769f3d69f,
        0x3469f2a69f2169f1769f0e69f0569efb69ef269ee969ee069ed769ece69ec569,
        0xebc69eb369eaa69ea269e9969e9069e8869e7f69e7769e6e69e6669e5e69e556,
        0x9e4d69e4569e3d69e3569e2d69e2569e1d69e1569e0e69e0669dfe69df769def,
        0x69de869de069dd969dd269dca69dc369dbc69db569dae69da769da069d9969d9,
        0x269d8b69d8569d7e69d7769d7169d6a69d6469d5e69d5769d5169d4b69d4569d,
        0x3f69d3969d3369d2d69d2769d2169d1b69d1569d1069d0a69d0569cff69cfa69,
        0xcf469cef69cea69ce569cdf69cda69cd569cd069ccb69cc769cc269cbd69cb86,
        0x9cb469caf69cab69ca669ca269c9d69c9969c9569c9169c8c69c8869c8469c80,
        0x69c7d69c7969c7569c7169c6e69c6a69c6669c6369c6069c5c69c5969c5669c5,
        0x269c4f69c4c69c4969c4669c4369c4169c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 184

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
        checkHeight grid (reachTick 135 184) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 135 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 184 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 184 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 184 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P184
