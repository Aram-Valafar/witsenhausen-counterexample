import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfcb7cf2d7ce2e7ccd67cb317c9537c7397c4fe7c2a47c0367bdba7bb3,
        0xc7b8bb7b63c7b3c27b1527aeeb7ac907aa407a7fb7a5c47a39a7a17c79f6979d,
        0x6379b6a7997b79798795c0793f27922f7907678ec678d2178b82789ee7886278,
        0x6dd78561783eb7827d7811677fb677e5c77d0977bbb77a7477932777f6776bf7,
        0x758d774607733877215770f676fdc76ec676db476ca676b9c76a967699476895,
        0x7679a766a2765ae764bd763ce762e3761fc761177603475f5575e7875d9e75cc,
        0x775bf275b2075a5075982758b7757ee7572775662755a0754e07542175365752,
        0xaa751f27513b7508674fd374f2274e7274dc474d1874c6e74bc474b1d74a7774,
        0x9d3749307488f747ef74750746b3746177457d744e47444c743b5743207428c7,
        0x41f974167740d77404773fb973f2c73ea073e1573d8b73d0373c7b73bf473b6e,
        0x73aea73a66739e373961738e173861737e273763736e67366a735ee73574734f,
        0xa7348173409733917331b732a573230731bc73148730d57306372ff272f8272f,
        0x1272ea372e3472dc672d5972ced72c8172c1672bac72b4272ad972a7072a0872,
        0x9a17293a728d47286e72809727a572741726de7267b72619725b872556724f67,
        0x249672437723d8723797231b722be7226172204721a97214d720f2720987203e,
        0x71fe471f8b71f3271eda71e8271e2b71dd471d7e71d2871cd271c7d71c2871bd,
        0x471b8071b2d71ada71a8771a35719e37199171940718ef7189f7184f717ff717,
        0xb07176171713716c47167771629715dc7158f71543714f7714ab714607141571,
        0x3ca7138071336712ec712a37125971211711c87118071138710f1710a9710637,
        0x101c70fd670f9070f4a70f0470ebf70e7a70e3670df170dad70d6a70d2670ce3,
        0x70ca070c5d70c1b70bd970b9770b5570b1470ad370a9270a5270a11709d17099,
        0x17095270913708d4708957085670818707da7079c7075e70721706e4706a7706,
        0x6a7062e705f1705b5705797053e70503704c77048c7045270417703dd703a370,
        0x3697032f702f6702bd702847024b70212701da701a27016a70132700fa700c37,
        0x008c700557001e6ffe76ffb16ff7b6ff456ff0f6fed96fea36fe6e6fe396fe04,
        0x6fdcf6fd9b6fd666fd326fcfe6fcca6fc966fc636fc2f6fbfc6fbc96fb966fb6,
        0x46fb316faff6facd6fa9b6fa696fa376fa066f9d46f9a36f9726f9416f9116f8,
        0xe06f8b06f87f6f84f6f81f6f7f06f7c06f7916f7616f7326f7036f6d46f6a66f,
        0x6776f6496f61a6f5ec6f5be6f5906f5636f5356f5086f4db6f4ad6f4806f4546,
        0xf4276f3fa6f3ce6f3a26f3766f34a6f31e6f2f26f2c66f29b6f2706f2446f219,
        0x6f1ee6f1c46f1996f16e6f1446f11a6f0f06f0c56f09c6f0726f0486f01f6eff,
        0x56efcc6efa36ef7a6ef516ef286eeff6eed76eeae6ee866ee5e6ee366ee0e6ed,
        0xe66edbe6ed976ed6f6ed486ed216ecfa6ecd36ecac6ec856ec5e6ec386ec116e,
        0xbeb6ebc56eb9f6eb796eb536eb2d6eb076eae26eabc6ea976ea726ea4c6ea276,
        0xea036e9de6e9b96e9946e9706e94b6e9276e9036e8df6e8bb6e8976e8736e850,
        0x6e82c6e8096e7e56e7c26e79f6e77c6e7596e7366e7136e6f06e6ce6e6ab6e68,
        0x96e6676e6446e6226e6006e5de6e5bd6e59b6e5796e5586e5366e5156e4f46e4,
        0xd36e4b26e4916e4706e44f6e42e6e40e6e3ed6e3cd6e3ac6e38c6e36c6e34c6e,
        0x32c6e30c6e2ec6e2cd6e2ad6e28d6e26e6e24f6e22f6e2106e1f16e1d26e1b36,
        0xe1946e1766e1576e1386e11a6e0fb6e0dd6e0bf6e0a16e0836e0656e0476e029,
        0x6e00b6dfed6dfd06dfb26df956df786df5a6df3d6df206df036dee66dec96dea,
        0xc6de906de736de566de3a6de1e6de016dde56ddc96ddad6dd916dd756dd596dd,
        0x3d6dd226dd066dcea6dccf6dcb46dc986dc7d6dc626dc476dc2c6dc116dbf66d,
        0xbdb6dbc06dba66db8b6db716db566db3c6db226db076daed6dad36dab96da9f6,
        0xda856da6c6da526da386da1f6da056d9ec6d9d26d9b96d9a06d9876d96e6d955,
        0x6d93c6d9236d90a6d8f16d8d96d8c06d8a86d88f6d8776d85e6d8466d82e6d81,
        0x66d7fe6d7e66d7ce6d7b66d79e6d7876d76f6d7576d7406d7286d7116d6fa6d6,
        0xe26d6cb6d6b46d69d6d6866d66f6d6586d6416d62b6d6146d5fd6d5e76d5d06d,
        0x5ba6d5a46d58d6d5776d5616d54b6d5356d51f6d5096d4f36d4dd6d4c86d4b26,
        0xd49c6d4876d4716d45c6d4476d4316d41c6d4076d3f26d3dd6d3c86d3b36d39e,
        0x6d3896d3756d3606d34b6d3376d3226d30e6d2fa6d2e56d2d16d2bd6d2a96d29,
        0x56d2816d26d6d2596d2456d2316d21d6d20a6d1f66d1e36d1cf6d1bc6d1a86d1,
        0x956d1826d16f6d15c6d1496d1366d1236d1106d0fd6d0ea6d0d76d0c56d0b26d,
        0x0a06d08d6d07b6d0686d0566d0446d0316d01f6d00d6cffb6cfe96cfd76cfc56,
        0xcfb46cfa26cf906cf7e6cf6d6cf5b6cf4a6cf386cf276cf166cf056cef36cee2,
        0x6ced16cec06ceaf6ce9e6ce8d6ce7d6ce6c6ce5b6ce4a6ce3a6ce296ce196ce0,
        0x86cdf86cde86cdd76cdc76cdb76cda76cd976cd876cd776cd676cd576cd476cd,
        0x386cd286cd186cd096ccf96ccea6ccdb6cccb6ccbc6ccad6cc9e6cc8e6cc7f6c,
        0xc706cc616cc526cc446cc356cc266cc176cc096cbfa6cbeb6cbdd6cbce6cbc06,
        0xcbb26cba36cb956cb876cb796cb6b6cb5d6cb4f6cb416cb336cb256cb176cb0a,
        0x6cafc6caef6cae16cad36cac66cab96caab6ca9e6ca916ca846ca766ca696ca5,
        0xc6ca4f6ca426ca366ca296ca1c6ca0f6ca036c9f66c9e96c9dd6c9d06c9c46c9,
        0xb86c9ab6c99f6c9936c9876c97b6c96e6c9626c9576c94b6c93f6c9336c9276c,
        0x91c6c9106c9046c8f96c8ed6c8e26c8d66c8cb6c8c06c8b56c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85d6c8526c8476c83c6c8326c8276c81d6c8126c808,
        0x6c7fd6c7f36c7e96c7df6c7d46c7ca6c7c06c7b66c7ac6c7a26c7996c78f6c78,
        0x56c77b6c7726c7686c75e6c7556c74b6c7426c7396c72f6c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cd6c6c46c6bb6c6b36c6aa6c6a26c,
        0x6996c6916c6896c6806c6786c6706c6686c6606c6586c6506c6486c6406c6386,
        0xc6306c6296c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e66c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5856c57,
        0xf6c5796c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5146c50e6c5096c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4926c48e6c48b6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfe57cf7c7cead7cd807cc017ca3e7c8417c6167c3cb7c1677bef17bc747b9f,
        0x57b7757b4f87b2847b0187adb87ab637a9187a6da7a4aa7a2877a06e79e6279c,
        0x6379a6f79886796a9794d57930d7915078f9b78df178c4f78ab6789257879d78,
        0x61d784a478332781c87806477f0877db177c6077b16779d27789377759776247,
        0x74f5773cb772a5771847706876f5076e3c76d2c76c2076b1876a147691476817,
        0x7671d766277653476445763587626f76188760a575fc475ee675e0b75d3275c5,
        0xc75b8875ab7759e87591c758527578a756c4756017553f75480753c275307752,
        0x4e75196750e07502c74f7a74ec974e1b74d6e74cc274c1974b7074aca74a2574,
        0x981748df7483e7479f7470174665745ca7453074497744007436a742d5742427,
        0x41b07411f7408f7400073f7273ee673e5a73dd073d4773cbe73c3773bb173b2c,
        0x73aa873a24739a273921738a073821737a273725736a87362c735b173536734b,
        0xd73444733cd73356732e07326a731f6731827310f7309c7302b72fba72f4972e,
        0xda72e6b72dfd72d9072d2372cb772c4b72be172b7672b0d72aa472a3c729d472,
        0x96d72907728a17283c727d7727737270f726ac7264a725e87258772526724c67,
        0x246672407723a87234a722ec7228f72233721d67217b72120720c57206b72011,
        0x71fb771f5f71f0671eae71e5771e0071da971d5371cfd71ca871c5371bfe71ba,
        0xa71b5671b0371ab071a5e71a0c719ba7196871918718c77187771827717d8717,
        0x897173a716eb7169e7165071603715b6715697151d714d1714857143a713ef71,
        0x3a57135b71311712c77127e71235711ec711a47115c71114710cd710867103f7,
        0x0ff970fb270f6d70f2770ee270e9d70e5870e1470dcf70d8b70d4870d0570cc1,
        0x70c7f70c3c70bfa70bb870b7670b3570af370ab370a7270a31709f1709b17097,
        0x270932708f3708b47087570837707f9707bb7077d7073f70702706c570688706,
        0x4c7060f705d3705977055c70520704e5704aa7046f70434703fa703c07038670,
        0x34c70313702d9702a0702677022f701f6701be701867014e70116700df700a77,
        0x007070039700036ffcc6ff966ff606ff2a6fef46febe6fe896fe546fe1e6fdea,
        0x6fdb56fd806fd4c6fd186fce46fcb06fc7d6fc496fc166fbe36fbb06fb7d6fb4,
        0xa6fb186fae66fab46fa826fa506fa1e6f9ed6f9bc6f98b6f95a6f9296f8f86f8,
        0xc86f8986f8676f8376f8086f7d86f7a86f7796f74a6f71b6f6ec6f6bd6f68e6f,
        0x6606f6316f6036f5d56f5a76f57a6f54c6f51e6f4f16f4c46f4976f46a6f43d6,
        0xf4116f3e46f3b86f38c6f3606f3346f3086f2dc6f2b16f2856f25a6f22f6f204,
        0x6f1d96f1ae6f1846f1596f12f6f1056f0da6f0b16f0876f05d6f0336f00a6efe,
        0x16efb76ef8e6ef656ef3c6ef146eeeb6eec36ee9a6ee726ee4a6ee226edfa6ed,
        0xd26edab6ed836ed5c6ed346ed0d6ece66ecbf6ec986ec726ec4b6ec246ebfe6e,
        0xbd86ebb26eb8c6eb666eb406eb1a6eaf46eacf6eaa96ea846ea5f6ea3a6ea156,
        0xe9f06e9cb6e9a76e9826e95e6e9396e9156e8f16e8cd6e8a96e8856e8616e83e,
        0x6e81a6e7f76e7d46e7b06e78d6e76a6e7476e7246e7026e6df6e6bd6e69a6e67,
        0x86e6566e6336e6116e5ef6e5ce6e5ac6e58a6e5696e5476e5266e5046e4e36e4,
        0xc26e4a16e4806e45f6e43f6e41e6e3fd6e3dd6e3bd6e39c6e37c6e35c6e33c6e,
        0x31c6e2fc6e2dc6e2bd6e29d6e27e6e25e6e23f6e2206e2016e1e26e1c36e1a46,
        0xe1856e1666e1486e1296e10b6e0ec6e0ce6e0b06e0926e0746e0566e0386e01a,
        0x6dffc6dfdf6dfc16dfa46df866df696df4c6df2e6df116def46ded86debb6de9,
        0xe6de816de656de486de2c6de0f6ddf36ddd76ddbb6dd9f6dd836dd676dd4b6dd,
        0x2f6dd146dcf86dcdd6dcc16dca66dc8b6dc6f6dc546dc396dc1e6dc036dbe86d,
        0xbce6dbb36db986db7e6db636db496db2f6db146dafa6dae06dac66daac6da926,
        0xda786da5f6da456da2b6da126d9f86d9df6d9c66d9ac6d9936d97a6d9616d948,
        0x6d92f6d9166d8fe6d8e56d8cc6d8b46d89b6d8836d86b6d8526d83a6d8226d80,
        0xa6d7f26d7da6d7c26d7aa6d7926d77b6d7636d74c6d7346d71d6d7056d6ee6d6,
        0xd76d6c06d6a96d6926d67b6d6646d64d6d6366d61f6d6096d5f26d5dc6d5c56d,
        0x5af6d5996d5826d56c6d5566d5406d52a6d5146d4fe6d4e86d4d36d4bd6d4a76,
        0xd4926d47c6d4676d4516d43c6d4276d4126d3fd6d3e76d3d26d3be6d3a96d394,
        0x6d37f6d36a6d3566d3416d32d6d3186d3046d2ef6d2db6d2c76d2b36d29f6d28,
        0xb6d2776d2636d24f6d23b6d2276d2146d2006d1ec6d1d96d1c66d1b26d19f6d1,
        0x8c6d1786d1656d1526d13f6d12c6d1196d1066d0f36d0e16d0ce6d0bb6d0a96d,
        0x0966d0846d0716d05f6d04d6d03b6d0286d0166d0046cff26cfe06cfce6cfbc6,
        0xcfab6cf996cf876cf766cf646cf536cf416cf306cf1e6cf0d6cefc6ceeb6ceda,
        0x6cec96ceb86cea76ce966ce856ce746ce636ce536ce426ce326ce216ce116ce0,
        0x06cdf06cde06cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd4f6cd406cd,
        0x306cd206cd116cd016ccf26cce26ccd36ccc46ccb46cca56cc966cc876cc786c,
        0xc696cc5a6cc4b6cc3c6cc2d6cc1f6cc106cc016cbf36cbe46cbd66cbc76cbb96,
        0xcbab6cb9c6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1e6cb116cb03,
        0x6caf56cae86cada6cacd6cabf6cab26caa56ca976ca8a6ca7d6ca706ca636ca5,
        0x66ca496ca3c6ca2f6ca226ca166ca096c9fc6c9f06c9e36c9d76c9ca6c9be6c9,
        0xb16c9a56c9996c98d6c9816c9746c9686c95c6c9516c9456c9396c92d6c9216c,
        0x9166c90a6c8ff6c8f36c8e86c8dc6c8d16c8c56c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84c6c8426c8376c82c6c8226c8176c80d6c803,
        0x6c7f86c7ee6c7e46c7da6c7cf6c7c56c7bb6c7b16c7a76c79d6c7946c78a6c78,
        0x06c7766c76d6c7636c75a6c7506c7476c73d6c7346c72b6c7226c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6da6c6d16c6c86c6c06c6b76c6ae6c6a66c69d6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6166c60e6c6076c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b16c5aa6c5a36c59d6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4686c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 212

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
        checkHeight grid (reachTick 145 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 212 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 212 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 212 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 212 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 212 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 212 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 212 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P212
