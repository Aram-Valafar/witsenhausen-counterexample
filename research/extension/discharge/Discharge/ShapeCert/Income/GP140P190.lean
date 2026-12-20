import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fb777ea777d0777aa7777a77741776fc776af77658775f87758f7751,
        0xe774a4774237739a7730b77275771d9771377708f76fe376f3276e7d76dc476d,
        0x0776c4776b8476abe769f67692b7685f76792766c2765f2765207644e7637c76,
        0x2a8761d5761017602d75f5975e8675db375ce075c0e75b3c75a6b7599b758cb7,
        0x57fc7572f7566275596754cb754017533875271751aa750e57502174f5e74e9c,
        0x74ddc74d1d74c5e74ba274ae674a2c74973748bb74805747507469c745e97453,
        0x774487743d87432a7427e741d3741297408073fd873f3173e8c73de873d4573c,
        0xa373c0273b6373ac473a277398b738f073856737bd737257368e735f87356373,
        0x4cf7343c733ab7331a7328a731fb7316d730e07305472fc972f3f72eb672e2d7,
        0x2da672d1f72c9a72c1572b9172b0e72a8b72a0a729897290a7288a7280c7278f,
        0x72712726967261b725a172527724ae72436723be72348722d17225c721e87217,
        0x4721007208e7201c71faa71f3a71eca71e5a71dec71d7e71d1071ca371c3771b,
        0xcb71b6071af671a8c71a22719ba71952718ea718837181c717b671751716ec71,
        0x68871624715c17155e714fc7149a71439713d87137871318712b97125a711fb7,
        0x119e71140710e3710877102b70fcf70f7470f1970ebf70e6570e0c70db370d5a,
        0x70d0270cab70c5370bfd70ba670b5070afa70aa570a50709fc709a8709547090,
        0x1708ae7085b70809707b77076670715706c47067470624705d47058570536704,
        0xe7704997044b703fd703b07036370317702ca7027e70233701e77019c7015270,
        0x107700bd700737002a6ffe16ff986ff4f6ff076febf6fe776fe306fde96fda26,
        0xfd5c6fd156fcd06fc8a6fc446fbff6fbba6fb766fb326faed6faaa6fa666fa23,
        0x6f9e06f99d6f95b6f9186f8d66f8956f8536f8126f7d16f7906f7506f7106f6d,
        0x06f6906f6506f6116f5d26f5936f5556f5166f4d86f49a6f45c6f41f6f3e26f3,
        0xa56f3686f32b6f2ef6f2b36f2776f23b6f2006f1c46f1896f14e6f1146f0d96f,
        0x09f6f0656f02b6eff26efb86ef7f6ef466ef0d6eed46ee9c6ee646ee2c6edf46,
        0xedbc6ed856ed4d6ed166ecdf6eca86ec726ec3b6ec056ebcf6eb996eb646eb2e,
        0x6eaf96eac46ea8f6ea5a6ea266e9f16e9bd6e9896e9556e9216e8ee6e8ba6e88,
        0x76e8546e8216e7ee6e7bc6e7896e7576e7256e6f36e6c16e6906e65e6e62d6e5,
        0xfc6e5cb6e59a6e5696e5396e5086e4d86e4a86e4786e4486e4196e3e96e3ba6e,
        0x38b6e35c6e32d6e2fe6e2cf6e2a16e2736e2456e2166e1e96e1bb6e18d6e1606,
        0xe1326e1056e0d86e0ab6e07f6e0526e0256dff96dfcd6dfa16df756df496df1d,
        0x6def16dec66de9b6de706de446de196ddef6ddc46dd996dd6f6dd456dd1b6dcf,
        0x06dcc76dc9d6dc736dc496dc206dbf76dbcd6dba46db7b6db536db2a6db016da,
        0xd96dab06da886da606da386da106d9e86d9c16d9996d9726d94a6d9236d8fc6d,
        0x8d56d8ae6d8876d8616d83a6d8136d7ed6d7c76d7a16d77b6d7556d72f6d7096,
        0xd6e46d6be6d6996d6746d64f6d6296d6056d5e06d5bb6d5966d5726d54d6d529,
        0x6d5056d4e16d4bd6d4996d4756d4516d42d6d40a6d3e66d3c36d3a06d37d6d35,
        0xa6d3376d3146d2f16d2ce6d2ac6d2896d2676d2456d2236d2016d1df6d1bd6d1,
        0x9b6d1796d1586d1366d1156d0f36d0d26d0b16d0906d06f6d04e6d02d6d00c6c,
        0xfec6cfcb6cfab6cf8a6cf6a6cf4a6cf2a6cf0a6ceea6ceca6ceab6ce8b6ce6b6,
        0xce4c6ce2c6ce0d6cdee6cdcf6cdb06cd916cd726cd536cd346cd166ccf76ccd9,
        0x6ccba6cc9c6cc7e6cc606cc426cc246cc066cbe86cbca6cbad6cb8f6cb726cb5,
        0x46cb376cb1a6cafc6cadf6cac26caa56ca896ca6c6ca4f6ca336ca166c9fa6c9,
        0xdd6c9c16c9a56c9886c96c6c9506c9356c9196c8fd6c8e16c8c66c8aa6c88f6c,
        0x8736c8586c83d6c8216c8066c7eb6c7d06c7b66c79b6c7806c7656c74b6c7306,
        0xc7166c6fb6c6e16c6c76c6ad6c6936c6796c65f6c6456c62b6c6116c5f86c5de,
        0x6c5c56c5ab6c5926c5796c55f6c5466c52d6c5146c4fb6c4e26c4ca6c4b16c49,
        0x86c47f6c4676c44e6c4366c41e6c4056c3ed6c3d56c3bd6c3a56c38d6c3756c3,
        0x5e6c3466c32e6c3176c2ff6c2e86c2d06c2b96c2a26c28a6c2736c25c6c2456c,
        0x22e6c2176c2006c1ea6c1d36c1bc6c1a66c18f6c1796c1636c14c6c1366c1206,
        0xc10a6c0f46c0de6c0c86c0b26c09c6c0866c0716c05b6c0466c0306c01b6c005,
        0x6bff06bfdb6bfc66bfb16bf9c6bf876bf726bf5d6bf486bf336bf1f6bf0a6bef,
        0x56bee16becd6beb86bea46be906be7b6be676be536be3f6be2b6be176be036bd,
        0xf06bddc6bdc86bdb56bda16bd8e6bd7a6bd676bd546bd406bd2d6bd1a6bd076b,
        0xcf46bce16bcce6bcbb6bca96bc966bc836bc716bc5e6bc4c6bc396bc276bc146,
        0xbc026bbf06bbde6bbcc6bbba6bba86bb966bb846bb726bb606bb4f6bb3d6bb2c,
        0x6bb1a6bb096baf76bae66bad46bac36bab26baa16ba906ba7f6ba6e6ba5d6ba4,
        0xc6ba3b6ba2b6ba1a6ba096b9f96b9e86b9d86b9c76b9b76b9a76b9976b9866b9,
        0x766b9666b9566b9466b9366b9266b9176b9076b8f76b8e86b8d86b8c96b8b96b,
        0x8aa6b89a6b88b6b87c6b86d6b85d6b84e6b83f6b8306b8216b8136b8046b7f56,
        0xb7e66b7d86b7c96b7ba6b7ac6b79d6b78f6b7816b7726b7646b7566b7486b73a,
        0x6b72c6b71e6b7106b7026b6f46b6e76b6d96b6cb6b6be6b6b06b6a36b6956b68,
        0x86b67b6b66d6b6606b6536b6466b6396b62c6b61f6b6126b6056b5f86b5ec6b5,
        0xdf6b5d26b5c66b5b96b5ad6b5a06b5946b5876b57b6b56f6b5636b5576b54b6b,
        0x53f6b5336b5276b51b6b50f6b5036b4f86b4ec6b4e16b4d56b4ca6b4be6b4b36,
        0xb4a76b49c6b4916b4866b47b6b4706b4656b45a6b44f6b4446b4396b42e6b424,
        0x6b4196b40e6b4046b3f96b3ef6b3e56b3da6b3d06b3c66b3bc6b3b16b3a76b39,
        0xd6b3936b3896b3806b3766b36c6b3626b3596b34f6b3466b33c6b3336b3296b3,
        0x206b3176b30d6b3046b2fb6b2f26b2e96b2e06b2d76b2ce6b2c56b2bd6b2b46b,
        0x2ab6b2a36b29a6b2926b2896b2816b2786b2706b2686b2606b2586b2506b2476,
        0xb2406b2386b2306b2286b2206b2186b2116b2096b2026b1fa6b1f36b1eb6b1e4,
        0x6b1dd6b1d56b1ce6b1c76b1c06b1b96b1b26b1ab6b1a46b19e6b1976b1906b18,
        0x96b1836b17c6b1766b16f6b1696b1636b15c6b1566b1506b14a6b1446b13e6b1,
        0x386b1326b12c6b1266b1216b11b6b1156b1106b10a6b1056b0ff6b0fa6b0f56b,
        0x0f06b0ea6b0e56b0e06b0db6b0d66b0d16b0cc6b0c86b0c36b0be6b0ba6b0b56,
        0xb0b06b0ac6b0a86b0a36b09f6b09b6b0976b0926b08e6b08a6b0866b0826b07f,
        0x6b07b6b0776b0736b0706b06c6b0696b0656b0626b05e6b05b6b0586b0556b05,
        0x26b04e6b04b6b0496b0466b0436b0406b03d6b03b6b0386b0356b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fd777f3777dd777bd777927775d7771f776d67768477628775c377556774e,
        0x177463773de77352772bf7722677187770e37703976f8a76ed776e2076d6576c,
        0xa676be576b2076a5976990768c5767f8767297665a76589764b7763e47631176,
        0x23e7616a7609775fc375eef75e1c75d4975c7675ba475ad375a0275932758637,
        0x5795756c8755fb75530754657539c752d47520d751477508274fbf74efd74e3b,
        0x74d7c74cbd74c0074b4374a89749cf749177485f747aa746f57464274590744d,
        0xf7442f74381742d4742287417d740d47402b73f8473ede73e3a73d9673cf473c,
        0x5273bb273b1373a75739d87393d738a27380973770736d973642735ad7351973,
        0x486733f373362732d273242731b4731277309a7300f72f8472efa72e7172dea7,
        0x2d6372cdc72c5772bd372b4f72acc72a4b729c972949728ca7284b727cd72750,
        0x726d472658725de72564724ea72472723fa723837230c7229772222721ad7213,
        0xa720c77205471fe371f7271f0271e9271e2371db471d4771cd971c6d71c0171b,
        0x9671b2b71ac171a57719ee719867191e718b671850717e9717847171e716ba71,
        0x656715f27158f7152d714cb7146971408713a871348712e8712897122a711cc7,
        0x116f71112710b57105970ffd70fa270f4770eec70e9270e3970ddf70d8770d2e,
        0x70cd670c7f70c2870bd170b7b70b2570ad070a7b70a26709d27097e7092a708d,
        0x77088570832707e07078f7073d706ec7069c7064c705fc705ac7055d7050e704,
        0xc07047270424703d77038a7033d702f0702a4702587020d701c2701777012c70,
        0x0e2700987004f700056ffbc6ff746ff2b6fee36fe9b6fe546fe0d6fdc66fd7f6,
        0xfd396fcf26fcad6fc676fc226fbdd6fb986fb546fb0f6facc6fa886fa446fa01,
        0x6f9be6f97c6f93a6f8f76f8b66f8746f8336f7f16f7b16f7706f7306f6f06f6b,
        0x06f6706f6316f5f16f5b26f5746f5356f4f76f4b96f47b6f43e6f4006f3c36f3,
        0x866f34a6f30d6f2d16f2956f2596f21d6f1e26f1a76f16c6f1316f0f76f0bc6f,
        0x0826f0486f00e6efd56ef9b6ef626ef296eef16eeb86ee806ee486ee106edd86,
        0xeda06ed696ed326ecfb6ecc46ec8d6ec576ec206ebea6ebb46eb7f6eb496eb14,
        0x6eade6eaa96ea756ea406ea0b6e9d76e9a36e96f6e93b6e9076e8d46e8a16e86,
        0xd6e83a6e8086e7d56e7a26e7706e73e6e70c6e6da6e6a86e6776e6456e6146e5,
        0xe36e5b26e5816e5516e5206e4f06e4c06e4906e4606e4306e4016e3d26e3a26e,
        0x3736e3446e3156e2e76e2b86e28a6e25c6e22d6e2006e1d26e1a46e1766e1496,
        0xe11c6e0ef6e0c26e0956e0686e03c6e00f6dfe36dfb76df8b6df5f6df336df07,
        0x6dedc6deb06de856de5a6de2f6de046ddd96ddaf6dd846dd5a6dd306dd056dcd,
        0xb6dcb26dc886dc5e6dc356dc0b6dbe26dbb96db906db676db3e6db166daed6da,
        0xc56da9c6da746da4c6da246d9fc6d9d46d9ad6d9856d95e6d9376d90f6d8e86d,
        0x8c16d89b6d8746d84d6d8276d8006d7da6d7b46d78e6d7686d7426d71c6d6f76,
        0xd6d16d6ac6d6866d6616d63c6d6176d5f26d5cd6d5a96d5846d55f6d53b6d517,
        0x6d4f36d4cf6d4ab6d4876d4636d43f6d41c6d3f86d3d56d3b16d38e6d36b6d34,
        0x86d3256d3036d2e06d2bd6d29b6d2786d2566d2346d2126d1f06d1ce6d1ac6d1,
        0x8a6d1686d1476d1256d1046d0e36d0c16d0a06d07f6d05e6d03d6d01d6cffc6c,
        0xfdc6cfbb6cf9b6cf7a6cf5a6cf3a6cf1a6cefa6ceda6ceba6ce9b6ce7b6ce5c6,
        0xce3c6ce1d6cdfe6cdde6cdbf6cda06cd816cd626cd446cd256cd066cce86ccca,
        0x6ccab6cc8d6cc6f6cc516cc336cc156cbf76cbd96cbbb6cb9e6cb806cb636cb4,
        0x66cb286cb0b6caee6cad16cab46ca976ca7a6ca5d6ca416ca246ca086c9eb6c9,
        0xcf6c9b36c9976c97a6c95e6c9426c9276c90b6c8ef6c8d36c8b86c89c6c8816c,
        0x8666c84a6c82f6c8146c7f96c7de6c7c36c7a86c78d6c7736c7586c73e6c7236,
        0xc7096c6ee6c6d46c6ba6c6a06c6866c66c6c6526c6386c61e6c6056c5eb6c5d1,
        0x6c5b86c59f6c5856c56c6c5536c53a6c5216c5086c4ef6c4d66c4bd6c4a46c48,
        0xc6c4736c45b6c4426c42a6c4126c3f96c3e16c3c96c3b16c3996c3816c3696c3,
        0x526c33a6c3226c30b6c2f36c2dc6c2c46c2ad6c2966c27f6c2686c2516c23a6c,
        0x2236c20c6c1f56c1de6c1c86c1b16c19b6c1846c16e6c1576c1416c12b6c1156,
        0xc0ff6c0e96c0d36c0bd6c0a76c0916c07c6c0666c0506c03b6c0256c0106bffb,
        0x6bfe66bfd06bfbb6bfa66bf916bf7c6bf676bf526bf3e6bf296bf146bf006bee,
        0xb6bed76bec26beae6be9a6be856be716be5d6be496be356be216be0d6bdfa6bd,
        0xe66bdd26bdbf6bdab6bd976bd846bd716bd5d6bd4a6bd376bd246bd116bcfd6b,
        0xcea6bcd86bcc56bcb26bc9f6bc8c6bc7a6bc676bc556bc426bc306bc1e6bc0b6,
        0xbbf96bbe76bbd56bbc36bbb16bb9f6bb8d6bb7b6bb696bb586bb466bb346bb23,
        0x6bb116bb006baee6badd6bacc6babb6baaa6ba986ba876ba766ba656ba556ba4,
        0x46ba336ba226ba126ba016b9f16b9e06b9d06b9bf6b9af6b99f6b98e6b97e6b9,
        0x6e6b95e6b94e6b93e6b92e6b91f6b90f6b8ff6b8ef6b8e06b8d06b8c16b8b16b,
        0x8a26b8936b8836b8746b8656b8566b8476b8386b8296b81a6b80b6b7fc6b7ee6,
        0xb7df6b7d06b7c26b7b36b7a56b7966b7886b77a6b76b6b75d6b74f6b7416b733,
        0x6b7256b7176b7096b6fb6b6ed6b6e06b6d26b6c46b6b76b6a96b69c6b68f6b68,
        0x16b6746b6676b6596b64c6b63f6b6326b6256b6186b60b6b5ff6b5f26b5e56b5,
        0xd96b5cc6b5bf6b5b36b5a66b59a6b58e6b5816b5756b5696b55d6b5516b5456b,
        0x5396b52d6b5216b5156b5096b4fe6b4f26b4e66b4db6b4cf6b4c46b4b86b4ad6,
        0xb4a26b4976b48b6b4806b4756b46a6b45f6b4546b4496b43e6b4346b4296b41e,
        0x6b4146b4096b3ff6b3f46b3ea6b3df6b3d56b3cb6b3c16b3b66b3ac6b3a26b39,
        0x86b38e6b3856b37b6b3716b3676b35d6b3546b34a6b3416b3376b32e6b3256b3,
        0x1b6b3126b3096b3006b2f66b2ed6b2e46b2dc6b2d36b2ca6b2c16b2b86b2b06b,
        0x2a76b29e6b2966b28d6b2856b27d6b2746b26c6b2646b25c6b2546b24b6b2436,
        0xb23c6b2346b22c6b2246b21c6b2156b20d6b2056b1fe6b1f66b1ef6b1e86b1e0,
        0x6b1d96b1d26b1cb6b1c46b1bd6b1b66b1af6b1a86b1a16b19a6b1936b18d6b18,
        0x66b1806b1796b1736b16c6b1666b1606b1596b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b1296b1246b11e6b1186b1136b10d6b1086b1026b0fd6b0f76b0f26b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c56b0c16b0bc6b0b76b0b36,
        0xb0ae6b0aa6b0a56b0a16b09d6b0996b0946b0906b08c6b0886b0846b0806b07d,
        0x6b0796b0756b0716b06e6b06a6b0676b0636b0606b05d6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0156b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 190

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
        checkHeight grid (reachTick 140 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 190 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 190 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 190 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 190 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 190 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 190 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P190
