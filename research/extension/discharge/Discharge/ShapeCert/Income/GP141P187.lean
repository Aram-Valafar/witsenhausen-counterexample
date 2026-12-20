import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfd76bf276be176bc976baa76b8676b5a76b2876aef76ab176a6c76a2,
        0x2769d27697c76921768c17685c767f276784767117669a7661f765a17651e764,
        0x987641076384762f576263761cf76139760a17600675f6b75ecc75e2d75d8c75,
        0xcea75c4775ba275afd75a57759b07590975861757b97571075667755be755157,
        0x546b753c27531975270751c77511f7507674fce74f2774e8074dd974d3374c8d,
        0x74be874b4374a9f749fc74959748b77481574774746d47463574596744f87445,
        0xb743bf7432374288741ee74155740bd7402573f8e73ef873e6373dce73d3a73c,
        0xa773c1573b8473af473a64739d573947738ba7382d737a2737177368c7360373,
        0x57b734f37346c733e673360732db73257731d473152730d07304f72fcf72f4f7,
        0x2ed072e5272dd572d5872cdc72c6172be672b6c72af372a7b72a037298b72915,
        0x7289f7282a727b572741726ce7265b725e972577725077249672427723b87234,
        0x9722db7226e722017219572129720be7205471fea71f8171f1871eb071e4871d,
        0xe171d7a71d1471cae71c4971be571b8171b1d71aba71a57719f5719947193271,
        0x8d27187271812717b371754716f6716987163a715dd7158171525714c97146e7,
        0x1413713b97135f71305712ac71254711fb711a47114c710f57109e7104870ff2,
        0x70f9d70f4870ef370e9f70e4b70df770da470d5170cff70cad70c5b70c0970bb,
        0x870b6870b1770ac770a7870a28709da7098b7093d708ef708a17085470807707,
        0xba7076e70722706d67068b70640705f5705ab7056070517704cd704847043b70,
        0x3f2703aa703627031a702d27028b70244701fe701b7701717012b700e6700a17,
        0x005c700176ffd26ff8e6ff4a6ff076fec36fe806fe3d6fdfb6fdb86fd766fd34,
        0x6fcf26fcb16fc706fc2f6fbee6fbae6fb6e6fb2e6faee6faaf6fa6f6fa306f9f,
        0x26f9b36f9756f9376f8f96f8bb6f87e6f8406f8036f7c76f78a6f74e6f7126f6,
        0xd66f69a6f65e6f6236f5e86f5ad6f5736f5386f4fe6f4c46f48a6f4506f4176f,
        0x3de6f3a56f36c6f3336f2fb6f2c26f28a6f2526f21b6f1e36f1ac6f1756f13e6,
        0xf1076f0d06f09a6f0646f02e6eff86efc26ef8d6ef576ef226eeed6eeb86ee84,
        0x6ee4f6ee1b6ede76edb36ed7f6ed4c6ed186ece56ecb26ec7f6ec4c6ec196ebe,
        0x76ebb56eb826eb506eb1f6eaed6eabb6ea8a6ea596ea286e9f76e9c66e9966e9,
        0x656e9356e9056e8d56e8a56e8756e8466e8166e7e76e7b86e7896e75a6e72c6e,
        0x6fd6e6cf6e6a06e6726e6446e6176e5e96e5bb6e58e6e5616e5346e5076e4da6,
        0xe4ad6e4816e4546e4286e3fc6e3d06e3a46e3786e34c6e3216e2f56e2ca6e29f,
        0x6e2746e2496e21e6e1f46e1c96e19f6e1746e14a6e1206e0f66e0cd6e0a36e07,
        0x96e0506e0276dffe6dfd56dfac6df836df5a6df326df096dee16deb96de906de,
        0x696de416de196ddf16ddca6dda26dd7b6dd546dd2d6dd066dcdf6dcb86dc916d,
        0xc6b6dc456dc1e6dbf86dbd26dbac6db866db606db3b6db156daf06daca6daa56,
        0xda806da5b6da366da116d9ec6d9c86d9a36d97f6d95b6d9366d9126d8ee6d8ca,
        0x6d8a66d8836d85f6d83c6d8186d7f56d7d26d7af6d78b6d7696d7466d7236d70,
        0x06d6de6d6bb6d6996d6776d6556d6336d6116d5ef6d5cd6d5ab6d58a6d5686d5,
        0x476d5256d5046d4e36d4c26d4a16d4806d45f6d43e6d41e6d3fd6d3dd6d3bd6d,
        0x39c6d37c6d35c6d33c6d31c6d2fc6d2dd6d2bd6d29d6d27e6d25f6d23f6d2206,
        0xd2016d1e26d1c36d1a46d1856d1666d1486d1296d10b6d0ec6d0ce6d0b06d092,
        0x6d0746d0566d0386d01a6cffc6cfdf6cfc16cfa46cf866cf696cf4c6cf2e6cf1,
        0x16cef46ced76cebb6ce9e6ce816ce646ce486ce2b6ce0f6cdf36cdd76cdba6cd,
        0x9e6cd826cd666cd4b6cd2f6cd136ccf76ccdc6ccc06cca56cc8a6cc6e6cc536c,
        0xc386cc1d6cc026cbe76cbcc6cbb26cb976cb7c6cb626cb476cb2d6cb136caf86,
        0xcade6cac46caaa6ca906ca766ca5d6ca436ca296ca106c9f66c9dd6c9c36c9aa,
        0x6c9916c9776c95e6c9456c92c6c9136c8fb6c8e26c8c96c8b06c8986c87f6c86,
        0x76c84f6c8366c81e6c8066c7ee6c7d66c7be6c7a66c78e6c7766c75f6c7476c7,
        0x306c7186c7016c6e96c6d26c6bb6c6a46c68c6c6756c65e6c6476c6316c61a6c,
        0x6036c5ec6c5d66c5bf6c5a96c5936c57c6c5666c5506c53a6c5236c50d6c4f86,
        0xc4e26c4cc6c4b66c4a06c48b6c4756c4606c44a6c4356c41f6c40a6c3f56c3e0,
        0x6c3cb6c3b66c3a16c38c6c3776c3626c34d6c3396c3246c3106c2fb6c2e76c2d,
        0x26c2be6c2aa6c2966c2826c26d6c2596c2466c2326c21e6c20a6c1f66c1e36c1,
        0xcf6c1bc6c1a86c1956c1816c16e6c15b6c1486c1356c1216c10e6c0fc6c0e96c,
        0x0d66c0c36c0b06c09e6c08b6c0796c0666c0546c0416c02f6c01d6c00a6bff86,
        0xbfe66bfd46bfc26bfb06bf9e6bf8d6bf7b6bf696bf586bf466bf346bf236bf12,
        0x6bf006beef6bede6becd6bebb6beaa6be996be886be776be676be566be456be3,
        0x46be246be136be036bdf26bde26bdd16bdc16bdb16bda16bd916bd806bd706bd,
        0x606bd516bd416bd316bd216bd116bd026bcf26bce36bcd36bcc46bcb46bca56b,
        0xc966bc866bc776bc686bc596bc4a6bc3b6bc2c6bc1d6bc0f6bc006bbf16bbe36,
        0xbbd46bbc66bbb76bba96bb9a6bb8c6bb7e6bb706bb616bb536bb456bb376bb29,
        0x6bb1b6bb0e6bb006baf26bae46bad76bac96babc6baae6baa16ba936ba866ba7,
        0x96ba6c6ba5f6ba516ba446ba376ba2b6ba1e6ba116ba046b9f76b9eb6b9de6b9,
        0xd16b9c56b9b86b9ac6b9a06b9936b9876b97b6b96f6b9636b9576b94b6b93f6b,
        0x9336b9276b91b6b90f6b9046b8f86b8ec6b8e16b8d56b8ca6b8bf6b8b36b8a86,
        0xb89d6b8926b8876b87b6b8706b8656b85b6b8506b8456b83a6b82f6b8256b81a,
        0x6b8106b8056b7fb6b7f06b7e66b7dc6b7d16b7c76b7bd6b7b36b7a96b79f6b79,
        0x56b78b6b7816b7786b76e6b7646b75b6b7516b7486b73e6b7356b72b6b7226b7,
        0x196b7106b7066b6fd6b6f46b6eb6b6e26b6d96b6d16b6c86b6bf6b6b66b6ae6b,
        0x6a56b69d6b6946b68c6b6836b67b6b6736b66b6b6626b65a6b6526b64a6b6426,
        0xb63a6b6336b62b6b6236b61b6b6146b60c6b6056b5fd6b5f66b5ee6b5e76b5e0,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a16b59a6b5936b58d6b58,
        0x66b57f6b5796b5736b56c6b5666b5606b5596b5536b54d6b5476b5416b53b6b5,
        0x356b52f6b52a6b5246b51e6b5196b5136b50d6b5086b5036b4fd6b4f86b4f36b,
        0x4ed6b4e86b4e36b4de6b4d96b4d46b4cf6b4cb6b4c66b4c16b4bd6b4b86b4b36,
        0xb4af6b4aa6b4a66b4a26b49e6b4996b4956b4916b48d6b4896b4856b4816b47d,
        0x6b47a6b4766b4726b46f6b46b6b4686b4646b4616b45e6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b43f6b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4156b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfe76bf776bea76bd576bba76b9876b7076b4176b0b76ad076a8e76a47769f,
        0xa769a77694e768f17688e76827767bb7674a766d57665c765e07655f764db764,
        0x54763c97633c762ac7621976184760ed7605375fb875f1b75e7c75ddc75d3b75,
        0xc9875bf475b4f75aaa75a037595c758b57580c75764756bb7561275569754c07,
        0x54167536d752c47521b75173750ca7502274f7a74ed374e2c74d8574cdf74c3a,
        0x74b9574af174a4d749aa7490774865747c47472474684745e574547744a97440,
        0xd74371742d57423b741a1741087407073fd973f4373ead73e1873d8473cf173c,
        0x5e73bcc73b3c73aab73a1c7398e7390073873737e77375c736d173648735bf73,
        0x536734af73428733a37331d732997321673193731117308f7300f72f8f72f107,
        0x2e9172e1372d9672d1a72c9e72c2372ba972b3072ab772a3e729c772950728da,
        0x72864727ef7277b727077269472622725b07253f724ce7245e723ef723807231,
        0x2722a472237721cb7215f720f4720897201f71fb571f4c71ee471e7c71e1471d,
        0xad71d4771ce171c7c71c1771bb271b4f71aeb71a8871a26719c4719637190271,
        0x8a271842717e27178371725716c7716697160c715af71553714f77149b714407,
        0x13e67138c71332712d97128071227711cf7117871120710ca710737101d70fc7,
        0x70f7270f1d70ec970e7570e2170dce70d7a70d2870cd670c8470c3270be170b9,
        0x070b4070aef70aa070a5070a01709b27096470916708c87087a7082d707e0707,
        0x9470748706fc706b0706657061a705d0705857053b704f2704a87045f7041670,
        0x3ce703867033e702f6702af7026870221701da701947014e70109700c37007e7,
        0x00396fff56ffb06ff6c6ff286fee56fea26fe5f6fe1c6fdd96fd976fd556fd13,
        0x6fcd26fc906fc4f6fc0f6fbce6fb8e6fb4e6fb0e6face6fa8f6fa506fa116f9d,
        0x26f9946f9566f9186f8da6f89c6f85f6f8226f7e56f7a86f76c6f7306f6f46f6,
        0xb86f67c6f6416f6066f5cb6f5906f5556f51b6f4e16f4a76f46d6f4346f3fa6f,
        0x3c16f3886f34f6f3176f2de6f2a66f26e6f2376f1ff6f1c76f1906f1596f1226,
        0xf0ec6f0b56f07f6f0496f0136efdd6efa76ef726ef3d6ef086eed36ee9e6ee69,
        0x6ee356ee016edcd6ed996ed656ed326ecfe6eccb6ec986ec656ec336ec006ebc,
        0xe6eb9b6eb696eb376eb066ead46eaa36ea716ea406ea0f6e9df6e9ae6e97d6e9,
        0x4d6e91d6e8ed6e8bd6e88d6e85d6e82e6e7ff6e7d06e7a16e7726e7436e7146e,
        0x6e66e6b86e6896e65b6e62e6e6006e5d26e5a56e5776e54a6e51d6e4f06e4c36,
        0xe4976e46a6e43e6e4126e3e66e3ba6e38e6e3626e3366e30b6e2e06e2b46e289,
        0x6e25e6e2346e2096e1de6e1b46e18a6e15f6e1356e10b6e0e16e0b86e08e6e06,
        0x56e03b6e0126dfe96dfc06df976df6e6df466df1d6def56decd6dea56de7c6de,
        0x556de2d6de056dddd6ddb66dd8f6dd676dd406dd196dcf26dccb6dca56dc7e6d,
        0xc586dc316dc0b6dbe56dbbf6db996db736db4d6db286db026dadd6dab86da926,
        0xda6d6da486da246d9ff6d9da6d9b56d9916d96d6d9486d9246d9006d8dc6d8b8,
        0x6d8956d8716d84d6d82a6d8076d7e36d7c06d79d6d77a6d7576d7346d7126d6e,
        0xf6d6cd6d6aa6d6886d6666d6446d6226d6006d5de6d5bc6d59a6d5796d5576d5,
        0x366d5156d4f36d4d26d4b16d4906d4706d44f6d42e6d40e6d3ed6d3cd6d3ac6d,
        0x38c6d36c6d34c6d32c6d30c6d2ec6d2cd6d2ad6d28e6d26e6d24f6d2306d2106,
        0xd1f16d1d26d1b36d1956d1766d1576d1396d11a6d0fc6d0dd6d0bf6d0a16d083,
        0x6d0656d0476d0296d00b6cfee6cfd06cfb26cf956cf786cf5a6cf3d6cf206cf0,
        0x36cee66cec96ceac6ce8f6ce736ce566ce3a6ce1d6ce016cde56cdc86cdac6cd,
        0x906cd746cd586cd3d6cd216cd056ccea6ccce6ccb36cc976cc7c6cc616cc466c,
        0xc2b6cc106cbf56cbda6cbbf6cba46cb8a6cb6f6cb556cb3a6cb206cb066caeb6,
        0xcad16cab76ca9d6ca836ca696ca506ca366ca1c6ca036c9e96c9d06c9b66c99d,
        0x6c9846c96b6c9526c9396c9206c9076c8ee6c8d56c8bd6c8a46c88c6c8736c85,
        0xb6c8426c82a6c8126c7fa6c7e26c7ca6c7b26c79a6c7826c76b6c7536c73b6c7,
        0x246c70c6c6f56c6de6c6c66c6af6c6986c6816c66a6c6536c63c6c6256c60f6c,
        0x5f86c5e16c5cb6c5b46c59e6c5876c5716c55b6c5456c52f6c5186c5026c4ed6,
        0xc4d76c4c16c4ab6c4966c4806c46a6c4556c43f6c42a6c4156c4006c3ea6c3d5,
        0x6c3c06c3ab6c3966c3816c36d6c3586c3436c32e6c31a6c3056c2f16c2dd6c2c,
        0x86c2b46c2a06c28c6c2786c2636c24f6c23c6c2286c2146c2006c1ed6c1d96c1,
        0xc56c1b26c19e6c18b6c1786c1646c1516c13e6c12b6c1186c1056c0f26c0df6c,
        0x0cc6c0ba6c0a76c0946c0826c06f6c05d6c04a6c0386c0266c0146c0016bfef6,
        0xbfdd6bfcb6bfb96bfa76bf966bf846bf726bf606bf4f6bf3d6bf2c6bf1a6bf09,
        0x6bef86bee66bed56bec46beb36bea26be916be806be6f6be5e6be4d6be3d6be2,
        0xc6be1b6be0b6bdfa6bdea6bdda6bdc96bdb96bda96bd996bd886bd786bd686bd,
        0x586bd496bd396bd296bd196bd0a6bcfa6bcea6bcdb6bccb6bcbc6bcad6bc9d6b,
        0xc8e6bc7f6bc706bc616bc526bc436bc346bc256bc166bc076bbf96bbea6bbdb6,
        0xbbcd6bbbe6bbb06bba16bb936bb856bb776bb686bb5a6bb4c6bb3e6bb306bb22,
        0x6bb156bb076baf96baeb6bade6bad06bac26bab56baa86ba9a6ba8d6ba806ba7,
        0x26ba656ba586ba4b6ba3e6ba316ba246ba176ba0a6b9fe6b9f16b9e46b9d86b9,
        0xcb6b9bf6b9b26b9a66b9996b98d6b9816b9756b9696b95d6b9516b9456b9396b,
        0x92d6b9216b9156b9096b8fe6b8f26b8e76b8db6b8d06b8c46b8b96b8ae6b8a26,
        0xb8976b88c6b8816b8766b86b6b8606b8556b84a6b8406b8356b82a6b81f6b815,
        0x6b80a6b8006b7f56b7eb6b7e16b7d76b7cc6b7c26b7b86b7ae6b7a46b79a6b79,
        0x06b7866b77d6b7736b7696b75f6b7566b74c6b7436b7396b7306b7276b71d6b7,
        0x146b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c36b6bb6b6b26b6a96b,
        0x6a16b6986b6906b6886b67f6b6776b66f6b6676b65e6b6566b64e6b6466b63e6,
        0xb6366b62f6b6276b61f6b6186b6106b6086b6016b5f96b5f26b5eb6b5e36b5dc,
        0x6b5d56b5ce6b5c76b5c06b5b96b5b26b5ab6b5a46b59d6b5976b5906b5896b58,
        0x36b57c6b5766b56f6b5696b5636b55c6b5566b5506b54a6b5446b53e6b5386b5,
        0x326b52c6b5276b5216b51b6b5166b5106b50b6b5056b5006b4fb6b4f56b4f06b,
        0x4eb6b4e66b4e16b4dc6b4d76b4d26b4cd6b4c86b4c46b4bf6b4ba6b4b66b4b16,
        0xb4ad6b4a86b4a46b4a06b49b6b4976b4936b48f6b48b6b4876b4836b47f6b47c,
        0x6b4786b4746b4706b46d6b4696b4666b4636b45f6b45c6b4596b4556b4526b44,
        0xf6b44c6b4496b4466b4446b4416b43e6b43b6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 187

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
        checkHeight grid (reachTick 141 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 187 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 187 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 187 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 187 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 187 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 187 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P187
