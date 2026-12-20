import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfcd7bf377be437bcfa7bb667b9997b7917b5677b31d7b0bd7ae4e7abd,
        0xb7a9647a6ec7a4787a20d79faa79d5179b03798be796877945c7923c7902778e,
        0x1f78c2378a317884a7866e7849c782d57811877f6477dba77c1777a7d778ec77,
        0x763775e277467772f4771887702476ec576d6c76c1a76ace76987768467670a7,
        0x65d3764a2763757624d761297600a75ef075dd975cc775bb875aae759a7758a4,
        0x757a4756a8755af754ba753c7752d8751ec751027501c74f3974e5874d7a74c9,
        0xe74bc574aef74a1b749497487a747ad746e37461a745547448f743cd7430d742,
        0x4f74193740d87402073f6973eb473e0173d5073ca073bf273b4573a9a739f173,
        0x949738a3737fe7375b736b9736197357a734dc73440733a57330b73272731db7,
        0x3145730b07301d72f8a72ef972e6972dda72d4c72cbf72c3472ba972b1f72a96,
        0x72a0f72988729037287e727fa72778726f672675725f572576724f77247a723f,
        0xd72382723077228d722137219b72123720ac7203671fc171f4d71ed971e6671d,
        0xf371d8171d1071ca071c3171bc271b5371ae671a7971a0d719a171936718cc71,
        0x862717f97179071729716c17165b715f47158f7152a714c571462713fe7139b7,
        0x1339712d87127671216711b671156710f7710987103a70fdc70f7f70f2370ec6,
        0x70e6b70e1070db570d5a70d0170ca770c4e70bf670b9e70b4670aef70a9870a4,
        0x2709ec7099670941708ec7089870844707f17079e7074b706f9706a770655706,
        0x04705b37056370513704c37047470425703d6703887033a702ec7029f7025270,
        0x205701b97016d70122700d67008c700416fff76ffad6ff636ff1a6fed16fe886,
        0xfe406fdf86fdb06fd686fd216fcda6fc946fc4d6fc076fbc26fb7c6fb376faf2,
        0x6faad6fa696fa256f9e16f99e6f95a6f9176f8d56f8926f8506f80e6f7cc6f78,
        0xb6f74a6f7096f6c86f6886f6476f6086f5c86f5886f5496f50a6f4cb6f48d6f4,
        0x4f6f4116f3d36f3956f3586f31b6f2de6f2a16f2656f2296f1ed6f1b16f1756f,
        0x13a6f0ff6f0c46f0896f04f6f0146efda6efa06ef676ef2d6eef46eebb6ee826,
        0xee496ee116edd96eda16ed696ed316ecf96ecc26ec8b6ec546ec1d6ebe76ebb1,
        0x6eb7a6eb446eb0f6ead96eaa46ea6e6ea396ea046e9d06e99b6e9676e9326e8f,
        0xe6e8cb6e8976e8636e8306e7fd6e7ca6e7976e7646e7326e7006e6cd6e69b6e6,
        0x6a6e6386e6066e5d56e5a46e5736e5426e5116e4e06e4b06e4806e4506e4206e,
        0x3f06e3c06e3916e3616e3326e3036e2d46e2a56e2776e2486e21a6e1ec6e1be6,
        0xe1906e1626e1346e1076e0da6e0ac6e07f6e0526e0266dff96dfcc6dfa06df74,
        0x6df486df1c6def06dec46de996de6d6de426de176ddec6ddc16dd966dd6b6dd4,
        0x16dd166dcec6dcc26dc986dc6e6dc446dc1a6dbf16dbc76db9e6db756db4c6db,
        0x236dafa6dad16daa96da806da586da306da086d9e06d9b86d9906d9696d9416d,
        0x91a6d8f26d8cb6d8a46d87d6d8566d8306d8096d7e26d7bc6d7966d7706d7496,
        0xd7246d6fe6d6d86d6b26d68d6d6676d6426d61d6d5f86d5d36d5ae6d5896d564,
        0x6d5406d51b6d4f76d4d36d4af6d48b6d4676d4436d41f6d3fb6d3d86d3b46d39,
        0x16d36e6d34a6d3276d3046d2e26d2bf6d29c6d27a6d2576d2356d2126d1f06d1,
        0xce6d1ac6d18a6d1686d1476d1256d1046d0e26d0c16d0a06d07e6d05d6d03c6d,
        0x01b6cffb6cfda6cfb96cf996cf786cf586cf386cf186cef76ced76ceb86ce986,
        0xce786ce586ce396ce196cdfa6cddb6cdbc6cd9c6cd7d6cd5e6cd406cd216cd02,
        0x6cce36ccc56cca66cc886cc6a6cc4c6cc2e6cc0f6cbf26cbd46cbb66cb986cb7,
        0xb6cb5d6cb406cb226cb056cae86cacb6caae6ca916ca746ca576ca3a6ca1d6ca,
        0x016c9e46c9c86c9ac6c98f6c9736c9576c93b6c91f6c9036c8e76c8cc6c8b06c,
        0x8946c8796c85d6c8426c8276c80c6c7f06c7d56c7ba6c79f6c7856c76a6c74f6,
        0xc7356c71a6c7006c6e56c6cb6c6b16c6966c67c6c6626c6486c62e6c6156c5fb,
        0x6c5e16c5c86c5ae6c5956c57b6c5626c5496c5306c5166c4fd6c4e46c4cb6c4b,
        0x36c49a6c4816c4696c4506c4386c41f6c4076c3ef6c3d66c3be6c3a66c38e6c3,
        0x766c35e6c3466c32f6c3176c2ff6c2e86c2d06c2b96c2a26c28a6c2736c25c6c,
        0x2456c22e6c2176c2006c1e96c1d36c1bc6c1a56c18f6c1786c1626c14b6c1356,
        0xc11f6c1096c0f36c0dd6c0c76c0b16c09b6c0856c06f6c05a6c0446c02e6c019,
        0x6c0046bfee6bfd96bfc46bfaf6bf996bf846bf6f6bf5a6bf466bf316bf1c6bf0,
        0x76bef36bede6beca6beb56bea16be8d6be786be646be506be3c6be286be146be,
        0x006bdec6bdd96bdc56bdb16bd9e6bd8a6bd776bd636bd506bd3d6bd296bd166b,
        0xd036bcf06bcdd6bcca6bcb76bca56bc926bc7f6bc6c6bc5a6bc476bc356bc226,
        0xbc106bbfe6bbec6bbd96bbc76bbb56bba36bb916bb7f6bb6e6bb5c6bb4a6bb38,
        0x6bb276bb156bb046baf26bae16bad06babe6baad6ba9c6ba8b6ba7a6ba696ba5,
        0x86ba476ba366ba256ba156ba046b9f46b9e36b9d36b9c26b9b26b9a16b9916b9,
        0x816b9716b9616b9516b9416b9316b9216b9116b9016b8f26b8e26b8d26b8c36b,
        0x8b36b8a46b8956b8856b8766b8676b8586b8486b8396b82a6b81b6b80d6b7fe6,
        0xb7ef6b7e06b7d26b7c36b7b46b7a66b7976b7896b77b6b76c6b75e6b7506b742,
        0x6b7346b7266b7186b70a6b6fc6b6ee6b6e06b6d36b6c56b6b76b6aa6b69c6b68,
        0xf6b6826b6746b6676b65a6b64d6b6406b6326b6256b6186b60c6b5ff6b5f26b5,
        0xe56b5d86b5cc6b5bf6b5b36b5a66b59a6b58d6b5816b5756b5696b55c6b5506b,
        0x5446b5386b52c6b5206b5156b5096b4fd6b4f16b4e66b4da6b4cf6b4c36b4b86,
        0xb4ac6b4a16b4966b48b6b47f6b4746b4696b45e6b4536b4486b43e6b4336b428,
        0x6b41d6b4136b4086b3fe6b3f36b3e96b3de6b3d46b3ca6b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b3706b3666b35c6b3536b3496b33f6b3366b32d6b3,
        0x236b31a6b3116b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2736b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1586b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1176b1116b10b6b1066b1016b0fb6b0f66b,
        0x0f16b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06d6b0696b0666b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bfe77bf827bebc7bd9d7bc2d7ba7c7b8917b6777b43d7b1e87af807ad0f7aa9,
        0x97a8227a5ac7a33d7a0d679e7879c25799db7979e7956d793487912d78f1f78d,
        0x1d78b267893a7875978582783b6781f47803b77e8c77ce577b47779b37782577,
        0x6a077523773ac7723c770d476f7376e1776cc276b7276a29768e5767a77666d7,
        0x65397640a762e0761ba7609975f7c75e6375d4f75c3f75b3275a297592475823,
        0x757257562b755337543f7534f75261751767508e74faa74ec774de874d0b74c3,
        0x174b5974a84749b1748e174813747477467e745b6744f17442e7436d742ae741,
        0xf0741357407c73fc473f0e73e5a73da873cf773c4873b9b73af073a457399d73,
        0x8f673850737ac7370a73669735c97352b7348e733f273357732be73226731907,
        0x30fa7306672fd372f4172eb172e2172d9372d0572c7972bee72b6472adb72a52,
        0x729cb72945728c07283c727b972736726b572635725b572536724b87243b723b,
        0xf72344722ca72250721d77215f720e87207171ffc71f8771f1271e9f71e2c71d,
        0xba71d4971cd871c6871bf971b8a71b1d71aaf71a43719d77196c719017189771,
        0x82d717c57175c716f57168e71627715c27155c714f87149371430713cd7136a7,
        0x1308712a771246711e57118671126710c7710697100b70fae70f5170ef470e99,
        0x70e3d70de270d8870d2d70cd470c7b70c2270bca70b7270b1a70ac370a6d70a1,
        0x7709c17096c70917708c27086e7081a707c77077470722706d07067e7062c705,
        0xdb7058b7053b704eb7049b7044c703fd703af7036170313702c5702787022c70,
        0x1df7019370147700fc700b1700667001c6ffd26ff886ff3e6fef56feac6fe646,
        0xfe1c6fdd46fd8c6fd456fcfe6fcb76fc706fc2a6fbe46fb9f6fb596fb146fad0,
        0x6fa8b6fa476fa036f9bf6f97c6f9396f8f66f8b36f8716f82f6f7ed6f7ac6f76,
        0xa6f7296f6e86f6a86f6686f6276f5e86f5a86f5696f52a6f4eb6f4ac6f46e6f4,
        0x306f3f26f3b46f3776f3396f2fc6f2c06f2836f2476f20b6f1cf6f1936f1586f,
        0x11c6f0e16f0a66f06c6f0316eff76efbd6ef836ef4a6ef116eed76ee9e6ee666,
        0xee2d6edf56edbd6ed856ed4d6ed156ecde6eca76ec706ec396ec026ebcc6eb95,
        0x6eb5f6eb296eaf46eabe6ea896ea546ea1f6e9ea6e9b56e9816e94d6e9186e8e,
        0x46e8b16e87d6e84a6e8166e7e36e7b06e77e6e74b6e7196e6e66e6b46e6826e6,
        0x516e61f6e5ee6e5bc6e58b6e55a6e5296e4f96e4c86e4986e4686e4386e4086e,
        0x3d86e3a86e3796e34a6e31b6e2ec6e2bd6e28e6e25f6e2316e2036e1d56e1a76,
        0xe1796e14b6e11e6e0f06e0c36e0966e0696e03c6e00f6dfe36dfb66df8a6df5e,
        0x6df326df066deda6deae6de836de576de2c6de016ddd66ddab6dd806dd566dd2,
        0xb6dd016dcd76dcad6dc836dc596dc2f6dc066dbdc6dbb36db896db606db376db,
        0x0f6dae66dabd6da956da6c6da446da1c6d9f46d9cc6d9a46d97c6d9556d92d6d,
        0x9066d8df6d8b86d8916d86a6d8436d81c6d7f66d7cf6d7a96d7836d75d6d7366,
        0xd7116d6eb6d6c56d6a06d67a6d6556d62f6d60a6d5e56d5c06d59b6d5776d552,
        0x6d52e6d5096d4e56d4c16d49d6d4796d4556d4316d40d6d3e96d3c66d3a36d37,
        0xf6d35c6d3396d3166d2f36d2d06d2ad6d28b6d2686d2466d2246d2016d1df6d1,
        0xbd6d19b6d1796d1586d1366d1146d0f36d0d16d0b06d08f6d06e6d04d6d02c6d,
        0x00b6cfea6cfca6cfa96cf896cf686cf486cf286cf086cee76cec86cea86ce886,
        0xce686ce496ce296ce0a6cdea6cdcb6cdac6cd8d6cd6e6cd4f6cd306cd116ccf3,
        0x6ccd46ccb66cc976cc796cc5b6cc3d6cc1f6cc016cbe36cbc56cba76cb896cb6,
        0xc6cb4e6cb316cb146caf66cad96cabc6ca9f6ca826ca656ca486ca2c6ca0f6c9,
        0xf36c9d66c9ba6c99d6c9816c9656c9496c92d6c9116c8f56c8d96c8be6c8a26c,
        0x8876c86b6c8506c8346c8196c7fe6c7e36c7c86c7ad6c7926c7776c75d6c7426,
        0xc7276c70d6c6f26c6d86c6be6c6a46c6896c66f6c6556c63b6c6226c6086c5ee,
        0x6c5d46c5bb6c5a16c5886c56f6c5556c53c6c5236c50a6c4f16c4d86c4bf6c4a,
        0x66c48e6c4756c45c6c4446c42b6c4136c3fb6c3e26c3ca6c3b26c39a6c3826c3,
        0x6a6c3526c33b6c3236c30b6c2f46c2dc6c2c56c2ad6c2966c27f6c2686c2506c,
        0x2396c2226c20c6c1f56c1de6c1c76c1b16c19a6c1836c16d6c1576c1406c12a6,
        0xc1146c0fe6c0e86c0d26c0bc6c0a66c0906c07a6c0646c04f6c0396c0246c00e,
        0x6bff96bfe46bfce6bfb96bfa46bf8f6bf7a6bf656bf506bf3b6bf266bf126bef,
        0xd6bee96bed46bec06beab6be976be836be6e6be5a6be466be326be1e6be0a6bd,
        0xf66bde36bdcf6bdbb6bda86bd946bd806bd6d6bd5a6bd466bd336bd206bd0d6b,
        0xcfa6bce76bcd46bcc16bcae6bc9b6bc886bc766bc636bc516bc3e6bc2c6bc196,
        0xbc076bbf56bbe26bbd06bbbe6bbac6bb9a6bb886bb766bb656bb536bb416bb30,
        0x6bb1e6bb0c6bafb6baea6bad86bac76bab66baa56ba936ba826ba716ba606ba4,
        0xf6ba3f6ba2e6ba1d6ba0c6b9fc6b9eb6b9db6b9ca6b9ba6b9aa6b9996b9896b9,
        0x796b9696b9596b9496b9396b9296b9196b9096b8f96b8ea6b8da6b8cb6b8bb6b,
        0x8ac6b89c6b88d6b87e6b86e6b85f6b8506b8416b8326b8236b8146b8056b7f66,
        0xb7e86b7d96b7ca6b7bc6b7ad6b79f6b7906b7826b7746b7656b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e76b6da6b6cc6b6be6b6b16b6a36b6966b68,
        0x86b67b6b66e6b6606b6536b6466b6396b62c6b61f6b6126b6056b5f86b5ec6b5,
        0xdf6b5d26b5c66b5b96b5ac6b5a06b5946b5876b57b6b56f6b5636b5566b54a6b,
        0x53e6b5326b5266b51b6b50f6b5036b4f76b4ec6b4e06b4d46b4c96b4bd6b4b26,
        0xb4a76b49b6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42d6b423,
        0x6b4186b40d6b4036b3f86b3ee6b3e36b3d96b3cf6b3c56b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3756b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1e6b3156b30c6b3036b2fa6b2f16b2e76b2df6b2d66b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2996b2906b2886b27f6b2776b26f6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2176b20f6b2086b2006b1f86b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cd6b1c56b1be6b1b76b1b06b1a96b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1556b14e6b1486b1426b13c6b1,
        0x366b1306b12b6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 208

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
        checkHeight grid (reachTick 140 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 208 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 208 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 208 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 208 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 208 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 208 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P208
