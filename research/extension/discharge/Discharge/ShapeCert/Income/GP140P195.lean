import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf678bd978ba878b6478b0d78aa678a2b789a27890978861787ab786e,
        0x97861b785417845e783727827e781847808377f7c77e7077d6277c4f77b3977a,
        0x2177907777ec776d0775b3774967737a7725e771427702876f0e76df676ce076,
        0xbca76ab7769a676896767887667d765747646c7636776265761647606675f697,
        0x5e7075d7875c8475b9175aa0759b2758c6757dc756f5756107552d7544c7536d,
        0x75291751b6750de7500874f3374e6174d9174cc274bf674b2c74a637499c748d,
        0x8748147475374694745d67451a7445f743a7742ef7423a74186740d37402373f,
        0x7373ec673e1973d6e73cc573c1d73b7673ad173a2d7398a738e973849737aa73,
        0x70d73671735d67353c734a37340c73376732e07324c731ba7312873097730077,
        0x2f7972eeb72e5f72dd372d4972cbf72c3772baf72b2872aa372a1e7299a72917,
        0x7289572814727937271472695726177259a7251e724a372428723ae72335722b,
        0xd72246721cf72159720e47206f71ffb71f8871f1671ea471e3371dc371d5371c,
        0xe471c7671c0871b9b71b2e71ac271a57719ed7198371919718b071848717e171,
        0x77a71713716ad71648715e37157f7151b714b871455713f37139171330712d07,
        0x127071210711b171152710f4710977103a70fdd70f8170f2570eca70e6f70e15,
        0x70dbb70d6170d0870caf70c5770c0070ba870b5170afb70aa570a4f709fa709a,
        0x570951708fd708a97085670803707b07075e7070c706bb7066a70619705c9705,
        0x7970529704da7048b7043d703ef703a17035370306702b97026d70221701d570,
        0x1897013e700f3700a97005f700156ffcb6ff826ff396fef06fea86fe606fe186,
        0xfdd16fd896fd436fcfc6fcb66fc706fc2a6fbe46fb9f6fb5a6fb166fad16fa8d,
        0x6fa496fa066f9c26f97f6f93d6f8fa6f8b86f8766f8346f7f36f7b16f7706f73,
        0x06f6ef6f6af6f66f6f62f6f5f06f5b06f5716f5336f4f46f4b66f4786f43a6f3,
        0xfc6f3bf6f3816f3446f3086f2cb6f28f6f2536f2176f1db6f1a06f1646f1296f,
        0x0ef6f0b46f07a6f03f6f0056efcc6ef926ef596ef206eee76eeae6ee756ee3d6,
        0xee056edcd6ed956ed5d6ed266ecef6ecb86ec816ec4a6ec146ebdd6eba76eb71,
        0x6eb3c6eb066ead16ea9b6ea666ea316e9fd6e9c86e9946e9606e92c6e8f86e8c,
        0x46e8916e85e6e82a6e7f86e7c56e7926e7606e72d6e6fb6e6c96e6976e6666e6,
        0x346e6036e5d26e5a16e5706e53f6e50e6e4de6e4ae6e47e6e44e6e41e6e3ee6e,
        0x3bf6e38f6e3606e3316e3026e2d36e2a56e2766e2486e21a6e1ec6e1be6e1906,
        0xe1626e1356e1086e0da6e0ad6e0806e0546e0276dffa6dfce6dfa26df766df4a,
        0x6df1e6def26dec76de9b6de706de456de196ddef6ddc46dd996dd6e6dd446dd1,
        0xa6dcf06dcc56dc9c6dc726dc486dc1e6dbf56dbcc6dba36db796db506db286da,
        0xff6dad66daae6da856da5d6da356da0d6d9e56d9bd6d9966d96e6d9476d91f6d,
        0x8f86d8d16d8aa6d8836d85d6d8366d80f6d7e96d7c36d79c6d7766d7506d72a6,
        0xd7056d6df6d6b96d6946d66f6d6496d6246d5ff6d5da6d5b56d5916d56c6d548,
        0x6d5236d4ff6d4db6d4b76d4936d46f6d44b6d4276d4046d3e06d3bd6d3996d37,
        0x66d3536d3306d30d6d2ea6d2c86d2a56d2826d2606d23e6d21b6d1f96d1d76d1,
        0xb56d1936d1726d1506d12e6d10d6d0ec6d0ca6d0a96d0886d0676d0466d0256d,
        0x0046cfe46cfc36cfa36cf826cf626cf426cf226cf016cee26cec26cea26ce826,
        0xce636ce436ce246ce046cde56cdc66cda76cd886cd696cd4a6cd2b6cd0d6ccee,
        0x6ccd06ccb16cc936cc756cc566cc386cc1a6cbfc6cbdf6cbc16cba36cb856cb6,
        0x86cb4b6cb2d6cb106caf36cad66cab96ca9c6ca7f6ca626ca456ca296ca0c6c9,
        0xf06c9d36c9b76c99b6c97e6c9626c9466c92a6c90e6c8f36c8d76c8bb6c8a06c,
        0x8846c8696c84e6c8326c8176c7fc6c7e16c7c66c7ab6c7906c7756c75b6c7406,
        0xc7266c70b6c6f16c6d76c6bc6c6a26c6886c66e6c6546c63a6c6206c6076c5ed,
        0x6c5d36c5ba6c5a06c5876c56e6c5556c53b6c5226c5096c4f06c4d76c4bf6c4a,
        0x66c48d6c4746c45c6c4436c42b6c4136c3fa6c3e26c3ca6c3b26c39a6c3826c3,
        0x6a6c3526c33b6c3236c30b6c2f46c2dc6c2c56c2ae6c2966c27f6c2686c2516c,
        0x23a6c2236c20c6c1f56c1df6c1c86c1b16c19b6c1846c16e6c1576c1416c12b6,
        0xc1156c0ff6c0e96c0d36c0bd6c0a76c0916c07b6c0666c0506c03a6c0256c010,
        0x6bffa6bfe56bfd06bfba6bfa56bf906bf7b6bf666bf526bf3d6bf286bf136bef,
        0xf6beea6bed66bec16bead6be996be846be706be5c6be486be346be206be0c6bd,
        0xf86bde46bdd16bdbd6bda96bd966bd826bd6f6bd5c6bd486bd356bd226bd0f6b,
        0xcfc6bce96bcd66bcc36bcb06bc9d6bc8b6bc786bc656bc536bc406bc2e6bc1c6,
        0xbc096bbf76bbe56bbd36bbc16bbaf6bb9d6bb8b6bb796bb676bb556bb446bb32,
        0x6bb216bb0f6bafe6baec6badb6baca6bab86baa76ba966ba856ba746ba636ba5,
        0x26ba416ba316ba206ba0f6b9ff6b9ee6b9de6b9cd6b9bd6b9ac6b99c6b98c6b9,
        0x7c6b96c6b95c6b94c6b93c6b92c6b91c6b90c6b8fc6b8ed6b8dd6b8ce6b8be6b,
        0x8af6b89f6b8906b8816b8716b8626b8536b8446b8356b8266b8176b8086b7f96,
        0xb7eb6b7dc6b7cd6b7bf6b7b06b7a26b7936b7856b7776b7686b75a6b74c6b73e,
        0x6b7306b7226b7146b7066b6f86b6eb6b6dd6b6cf6b6c16b6b46b6a66b6996b68,
        0xc6b67e6b6716b6646b6566b6496b63c6b62f6b6226b6156b6086b5fc6b5ef6b5,
        0xe26b5d56b5c96b5bc6b5b06b5a36b5976b58b6b57e6b5726b5666b55a6b54e6b,
        0x5426b5366b52a6b51e6b5126b5066b4fb6b4ef6b4e36b4d86b4cc6b4c16b4b56,
        0xb4aa6b49f6b4936b4886b47d6b4726b4676b45c6b4516b4466b43b6b4316b426,
        0x6b41b6b4116b4066b3fc6b3f16b3e76b3dc6b3d26b3c86b3be6b3b36b3a96b39,
        0xf6b3956b38b6b3816b3786b36e6b3646b35a6b3516b3476b33e6b3346b32b6b3,
        0x226b3186b30f6b3066b2fd6b2f46b2eb6b2e26b2d96b2d06b2c76b2be6b2b56b,
        0x2ad6b2a46b29b6b2936b28b6b2826b27a6b2716b2696b2616b2596b2516b2496,
        0xb2416b2396b2316b2296b2216b21a6b2126b20a6b2036b1fb6b1f46b1ec6b1e5,
        0x6b1de6b1d66b1cf6b1c86b1c16b1ba6b1b36b1ac6b1a56b19e6b1986b1916b18,
        0xa6b1846b17d6b1776b1706b16a6b1636b15d6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1216b11c6b1166b1106b10b6b1056b1006b0fb6b0f56b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfb78be778bc078b8678b3878ad978a68789e678955788b478805787497868,
        0x1785ad784cf783e7782f8782007810377ffe77ef577de877cd777bc377aab779,
        0x93778787775d776407752377407772ea771cf770b476f9a76e8176d6a76c5476,
        0xb4076a2d7691d7680e76702765f7764ef763e9762e5761e3760e475fe775eec7,
        0x5df375cfd75c0975b1875a287593b7585075768756827559e754bc753dc752fe,
        0x75223751497507274f9d74eca74df874d2974c5c74b9074ac7749ff749397487,
        0x5747b3746f37463474577744bc744027434a74294741df7412c7407b73fcb73f,
        0x1c73e6f73dc373d1973c7073bc973b2373a7e739db7393973899737f97375b73,
        0x6be7362373588734ef73457733c07332b732967320373170730df7304f72fc07,
        0x2f3272ea572e1972d8e72d0472c7b72bf372b6b72ae572a60729dc72958728d6,
        0x72854727d372753726d472656725d97255c724e072465723eb72372722f97228,
        0x17220a721947211e720a97203571fc271f4f71edd71e6b71dfb71d8b71d1b71c,
        0xad71c3f71bd171b6471af871a8d71a22719b77194e718e57187c71814717ad71,
        0x746716e07167a71615715b17154d714e97148671424713c27136171300712a07,
        0x1240711e07118271123710c5710687100b70faf70f5370ef770e9c70e4270de7,
        0x70d8e70d3570cdc70c8370c2b70bd470b7d70b2670ad070a7a70a24709cf7097,
        0xb70926708d37087f7082c707d97078770735706e37069270641705f1705a1705,
        0x5170502704b37046470416703c87037a7032d702e07029370247701fb701af70,
        0x16470119700ce700847003a6fff06ffa76ff5d6ff156fecc6fe846fe3c6fdf46,
        0xfdad6fd666fd1f6fcd96fc936fc4d6fc076fbc26fb7d6fb386faf36faaf6fa6b,
        0x6fa276f9e46f9a16f95e6f91b6f8d96f8976f8556f8136f7d26f7916f7506f70,
        0xf6f6cf6f68f6f64f6f60f6f5d06f5916f5526f5136f4d56f4976f4596f41b6f3,
        0xdd6f3a06f3636f3266f2e96f2ad6f2716f2356f1f96f1bd6f1826f1476f10c6f,
        0x0d16f0976f05c6f0226efe96efaf6ef756ef3c6ef036eeca6ee916ee596ee216,
        0xede96edb16ed796ed426ed0a6ecd36ec9c6ec656ec2f6ebf86ebc26eb8c6eb56,
        0x6eb216eaeb6eab66ea816ea4c6ea176e9e36e9ae6e97a6e9466e9126e8de6e8a,
        0xb6e8776e8446e8116e7de6e7ab6e7796e7466e7146e6e26e6b06e67e6e64d6e6,
        0x1b6e5ea6e5b96e5886e5576e5276e4f66e4c66e4966e4666e4366e4066e3d66e,
        0x3a76e3786e3496e31a6e2eb6e2bc6e28e6e25f6e2316e2036e1d56e1a76e1796,
        0xe14c6e11e6e0f16e0c46e0976e06a6e03d6e0116dfe46dfb86df8c6df606df34,
        0x6df086dedc6deb16de856de5a6de2f6de046ddd96ddae6dd846dd596dd2f6dd0,
        0x56dcda6dcb06dc876dc5d6dc336dc0a6dbe06dbb76db8e6db656db3c6db136da,
        0xeb6dac26da9a6da716da496da216d9f96d9d16d9aa6d9826d95a6d9336d90c6d,
        0x8e56d8be6d8976d8706d8496d8236d7fc6d7d66d7af6d7896d7636d73d6d7176,
        0xd6f26d6cc6d6a76d6816d65c6d6376d6126d5ed6d5c86d5a36d57e6d55a6d535,
        0x6d5116d4ed6d4c96d4a56d4816d45d6d4396d4156d3f26d3ce6d3ab6d3886d36,
        0x56d3416d31f6d2fc6d2d96d2b66d2946d2716d24f6d22d6d20a6d1e86d1c66d1,
        0xa46d1836d1616d13f6d11e6d0fc6d0db6d0ba6d0986d0776d0566d0356d0156c,
        0xff46cfd36cfb36cf926cf726cf526cf326cf126cef26ced26ceb26ce926ce726,
        0xce536ce336ce146cdf56cdd56cdb66cd976cd786cd596cd3b6cd1c6ccfd6ccdf,
        0x6ccc06cca26cc846cc656cc476cc296cc0b6cbed6cbd06cbb26cb946cb776cb5,
        0x96cb3c6cb1f6cb016cae46cac76caaa6ca8d6ca706ca546ca376ca1a6c9fe6c9,
        0xe16c9c56c9a96c98c6c9706c9546c9386c91c6c9016c8e56c8c96c8ae6c8926c,
        0x8776c85b6c8406c8256c8096c7ee6c7d36c7b86c79e6c7836c7686c74d6c7336,
        0xc7186c6fe6c6e46c6c96c6af6c6956c67b6c6616c6476c62d6c6146c5fa6c5e0,
        0x6c5c76c5ad6c5946c57a6c5616c5486c52f6c5166c4fd6c4e46c4cb6c4b26c49,
        0x96c4816c4686c4506c4376c41f6c4076c3ee6c3d66c3be6c3a66c38e6c3766c3,
        0x5e6c3476c32f6c3176c3006c2e86c2d16c2b96c2a26c28b6c2746c25c6c2456c,
        0x22e6c2186c2016c1ea6c1d36c1bd6c1a66c18f6c1796c1636c14c6c1366c1206,
        0xc10a6c0f46c0de6c0c86c0b26c09c6c0866c0706c05b6c0456c0306c01a6c005,
        0x6bff06bfda6bfc56bfb06bf9b6bf866bf716bf5c6bf476bf326bf1e6bf096bef,
        0x46bee06becb6beb76bea36be8e6be7a6be666be526be3e6be2a6be166be026bd,
        0xee6bddb6bdc76bdb36bda06bd8c6bd796bd656bd526bd3f6bd2c6bd186bd056b,
        0xcf26bcdf6bccc6bcba6bca76bc946bc816bc6f6bc5c6bc4a6bc376bc256bc126,
        0xbc006bbee6bbdc6bbca6bbb86bba66bb946bb826bb706bb5e6bb4d6bb3b6bb29,
        0x6bb186bb066baf56bae46bad26bac16bab06ba9f6ba8e6ba7d6ba6c6ba5b6ba4,
        0xa6ba396ba286ba186ba076b9f66b9e66b9d56b9c56b9b56b9a46b9946b9846b9,
        0x746b9646b9546b9446b9346b9246b9146b9046b8f56b8e56b8d56b8c66b8b66b,
        0x8a76b8986b8886b8796b86a6b85b6b84c6b83c6b82e6b81f6b8106b8016b7f26,
        0xb7e36b7d56b7c66b7b86b7a96b79b6b78c6b77e6b7706b7616b7536b7456b737,
        0x6b7296b71b6b70d6b6ff6b6f16b6e46b6d66b6c86b6bb6b6ad6b6a06b6926b68,
        0x56b6786b66a6b65d6b6506b6436b6366b6296b61c6b60f6b6026b5f56b5e86b5,
        0xdc6b5cf6b5c36b5b66b5aa6b59d6b5916b5846b5786b56c6b5606b5546b5486b,
        0x53c6b5306b5246b5186b50c6b5006b4f56b4e96b4dd6b4d26b4c66b4bb6b4b06,
        0xb4a46b4996b48e6b4836b4786b46c6b4616b4576b44c6b4416b4366b42b6b421,
        0x6b4166b40b6b4016b3f66b3ec6b3e16b3d76b3cd6b3c36b3b86b3ae6b3a46b39,
        0xa6b3906b3866b37d6b3736b3696b35f6b3566b34c6b3436b3396b3306b3266b3,
        0x1d6b3146b30a6b3016b2f86b2ef6b2e66b2dd6b2d46b2cb6b2c26b2ba6b2b16b,
        0x2a86b2a06b2976b28f6b2866b27e6b2766b26d6b2656b25d6b2556b24d6b2456,
        0xb23d6b2356b22d6b2256b21d6b2166b20e6b2066b1ff6b1f76b1f06b1e96b1e1,
        0x6b1da6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19b6b1946b18e6b18,
        0x76b1806b17a6b1736b16d6b1676b1606b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1246b11e6b1196b1136b10e6b1086b1036b0fd6b0f86b0f36b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a16b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 195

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
        checkHeight grid (reachTick 140 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 195 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 195 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 195 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 195 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 195 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 195 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P195
