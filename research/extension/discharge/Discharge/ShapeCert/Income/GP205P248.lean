import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff685fd985fa985f6785f1285ead85e3685db285d1e85c7c85bce85b1,
        0x685a5385986858b1857d6856f48560d85521854318533e85249851528505984f,
        0x5f84e6684d6c84c7284b7884a8084989848938479e846ac845ba844cb843de84,
        0x2f38420a841238403e83f5c83e7c83d9e83cc383be983b1383a3e8396c8389c8,
        0x37cf837038363b83574834af833ed8332c8326e831b2830f88304082f8a82ed6,
        0x82e2482d7482cc682c1a82b6f82ac782a208297b828d78283682796826f78265,
        0xa825bf825258248d823f782361822ce8223b821aa8211b8208d8200081f7581e,
        0xeb81e6281dda81d5481cce81c4a81bc881b4681ac581a46819c88194b818cf81,
        0x853817d981761816e981672815fc81587815128149f8142d813bc8134b812dc8,
        0x126d811ff8119281126810bb8105080fe780f7e80f1680eae80e4880de280d7d,
        0x80d1880cb580c5280bef80b8e80b2d80acd80a6d80a0e809b080952808f58089,
        0x98083d807e2807888072e806d48067c80623805cc805758051e804c880473804,
        0x1e803c98037680322802cf8027d8022b801da8018980139800e9800998004a7f,
        0xffc7ffae7ff607ff137fec77fe7a7fe2f7fde37fd987fd4e7fd047fcba7fc717,
        0xfc287fbdf7fb977fb4f7fb087fac17fa7b7fa347f9ef7f9a97f9647f91f7f8db,
        0x7f8977f8537f8107f7cd7f78a7f7487f7067f6c57f6837f6427f6027f5c17f58,
        0x27f5427f5027f4c37f4857f4467f4087f3ca7f38d7f3507f3137f2d67f29a7f2,
        0x5d7f2227f1e67f1ab7f1707f1357f0fb7f0c17f0877f04d7f0147efdb7efa27e,
        0xf697ef317eef97eec17ee897ee527ee1b7ede47edad7ed777ed417ed0b7ecd57,
        0xeca07ec6a7ec357ec017ebcc7eb987eb647eb307eafc7eac97ea957ea627ea30,
        0x7e9fd7e9cb7e9987e9667e9357e9037e8d27e8a17e8707e83f7e80e7e7de7e7a,
        0xe7e77e7e74e7e71e7e6ef7e6c07e6917e6627e6337e6047e5d67e5a87e57a7e5,
        0x4c7e51f7e4f17e4c47e4977e46a7e43d7e4107e3e47e3b87e38c7e3607e3347e,
        0x3087e2dd7e2b27e2877e25c7e2317e2067e1dc7e1b17e1877e15d7e1337e10a7,
        0xe0e07e0b77e08d7e0647e03b7e0137dfea7dfc17df997df717df497df217def9,
        0x7ded17deaa7de827de5b7de347de0d7dde67ddbf7dd997dd727dd4c7dd267dd0,
        0x07dcda7dcb47dc8e7dc697dc437dc1e7dbf97dbd47dbaf7db8a7db657db417db,
        0x1c7daf87dad47dab07da8c7da687da447da217d9fd7d9da7d9b77d9947d9717d,
        0x94e7d92b7d9087d8e67d8c37d8a17d87f7d85d7d83b7d8197d7f77d7d57d7b47,
        0xd7927d7717d7507d72f7d70e7d6ed7d6cc7d6ab7d68b7d66a7d64a7d6297d609,
        0x7d5e97d5c97d5a97d5897d56a7d54a7d52a7d50b7d4ec7d4cd7d4ad7d48e7d46,
        0xf7d4517d4327d4137d3f57d3d67d3b87d39a7d37b7d35d7d33f7d3217d3047d2,
        0xe67d2c87d2ab7d28d7d2707d2537d2357d2187d1fb7d1de7d1c27d1a57d1887d,
        0x16c7d14f7d1337d1167d0fa7d0de7d0c27d0a67d08a7d06e7d0527d0377d01b7,
        0xd0007cfe47cfc97cfae7cf937cf777cf5c7cf417cf277cf0c7cef17ced77cebc,
        0x7cea27ce877ce6d7ce537ce387ce1e7ce047cdea7cdd17cdb77cd9d7cd837cd6,
        0xa7cd507cd377cd1e7cd047cceb7ccd27ccb97cca07cc877cc6e7cc557cc3d7cc,
        0x247cc0c7cbf37cbdb7cbc27cbaa7cb927cb7a7cb627cb4a7cb327cb1a7cb027c,
        0xaea7cad37cabb7caa47ca8c7ca757ca5e7ca467ca2f7ca187ca017c9ea7c9d37,
        0xc9bc7c9a57c98f7c9787c9617c94b7c9347c91e7c9087c8f17c8db7c8c57c8af,
        0x7c8997c8837c86d7c8577c8417c82b7c8167c8007c7eb7c7d57c7c07c7aa7c79,
        0x57c7807c76b7c7557c7407c72b7c7167c7027c6ed7c6d87c6c37c6af7c69a7c6,
        0x857c6717c65d7c6487c6347c6207c60b7c5f77c5e37c5cf7c5bb7c5a77c5937c,
        0x5807c56c7c5587c5457c5317c51d7c50a7c4f77c4e37c4d07c4bd7c4aa7c4967,
        0xc4837c4707c45d7c44a7c4377c4257c4127c3ff7c3ec7c3da7c3c77c3b57c3a2,
        0x7c3907c37e7c36b7c3597c3477c3357c3237c3117c2ff7c2ed7c2db7c2c97c2b,
        0x77c2a67c2947c2827c2717c25f7c24e7c23c7c22b7c21a7c2087c1f77c1e67c1,
        0xd57c1c47c1b37c1a27c1917c1807c16f7c15e7c14d7c13d7c12c7c11b7c10b7c,
        0x0fa7c0ea7c0da7c0c97c0b97c0a97c0987c0887c0787c0687c0587c0487c0387,
        0xc0287c0187c0097bff97bfe97bfda7bfca7bfba7bfab7bf9b7bf8c7bf7d7bf6d,
        0x7bf5e7bf4f7bf407bf307bf217bf127bf037bef47bee57bed67bec87beb97bea,
        0xa7be9b7be8d7be7e7be707be617be537be447be367be277be197be0b7bdfd7bd,
        0xee7bde07bdd27bdc47bdb67bda87bd9a7bd8c7bd7f7bd717bd637bd557bd487b,
        0xd3a7bd2d7bd1f7bd127bd047bcf77bce97bcdc7bccf7bcc17bcb47bca77bc9a7,
        0xbc8d7bc807bc737bc667bc597bc4c7bc3f7bc337bc267bc197bc0d7bc007bbf3,
        0x7bbe77bbda7bbce7bbc27bbb57bba97bb9d7bb907bb847bb787bb6c7bb607bb5,
        0x47bb487bb3c7bb307bb247bb187bb0c7bb017baf57bae97bade7bad27bac77ba,
        0xbb7bab07baa47ba997ba8d7ba827ba777ba6c7ba607ba557ba4a7ba3f7ba347b,
        0xa297ba1e7ba137ba087b9fd7b9f37b9e87b9dd7b9d27b9c87b9bd7b9b37b9a87,
        0xb99e7b9937b9897b97e7b9747b96a7b95f7b9557b94b7b9417b9377b92d7b923,
        0x7b9197b90f7b9057b8fb7b8f17b8e77b8de7b8d47b8ca7b8c17b8b77b8ad7b8a,
        0x47b89a7b8917b8877b87e7b8757b86b7b8627b8597b8507b8477b83e7b8347b8,
        0x2b7b8227b8197b8117b8087b7ff7b7f67b7ed7b7e57b7dc7b7d37b7cb7b7c27b,
        0x7b97b7b17b7a87b7a07b7987b78f7b7877b77f7b7767b76e7b7667b75e7b7567,
        0xb74e7b7467b73e7b7367b72e7b7267b71e7b7167b70f7b7077b6ff7b6f87b6f0,
        0x7b6e97b6e17b6d97b6d27b6cb7b6c37b6bc7b6b57b6ad7b6a67b69f7b6987b69,
        0x17b68a7b6827b67b7b6757b66e7b6677b6607b6597b6527b64b7b6457b63e7b6,
        0x377b6317b62a7b6247b61d7b6177b6107b60a7b6047b5fd7b5f77b5f17b5eb7b,
        0x5e57b5df7b5d87b5d27b5cc7b5c67b5c17b5bb7b5b57b5af7b5a97b5a47b59e7,
        0xb5987b5937b58d7b5877b5827b57c7b5777b5727b56c7b5677b5627b55c7b557,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5207b51c7b51,
        0x77b5127b50e7b5097b5047b5007b4fb7b4f77b4f37b4ee7b4ea7b4e67b4e17b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ae7b,
        0x4aa7b4a67b4a37b49f7b49b7b4987b4947b4917b48e7b48a7b4877b4847b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4417b43e7b43c7b43,
        0xa7b4387b4357b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40d7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffb85fe885fc185f8885f3c85edf85e7285df485d6785ccd85c2585b7285ab,
        0x4859ec8591b85843857648567f85596854a8853b6852c2851cc850d484fdb84e,
        0xe184de784cee84bf484afb84a038490d84818847248463284542844548436784,
        0x27d84196840b083fcc83eeb83e0c83d3083c5583b7d83aa8839d583903838358,
        0x37688369e835d6835118344d8338c832cd8320f831558309c82fe582f3082e7d,
        0x82dcc82d1d82c7082bc482b1b82a73829cd8292982886827e582746826a88260,
        0xc82572824d982441823ac8231782284821f382162820d48204681fba81f2f81e,
        0xa681e1e81d9781d1181c8c81c0981b8781b0581a8681a07819898190c8189181,
        0x8168179d81724816ad81636815c18154c814d981466813f48138381313812a48,
        0x1236811c98115c810f0810858101b80fb280f4980ee280e7b80e1480daf80d4a,
        0x80ce680c8380c2080bbe80b5d80afd80a9d80a3d809df8098180924808c78086,
        0xb80810807b58075a80701806a88064f805f7805a080549804f38049d80448803,
        0xf38039f8034c802f9802a68025480202801b18016180111800c180072800237f,
        0xfd57ff877ff3a7feed7fea07fe547fe097fdbe7fd737fd297fcdf7fc957fc4c7,
        0xfc037fbbb7fb737fb2c7fae47fa9e7fa577fa117f9cc7f9867f9427f8fd7f8b9,
        0x7f8757f8327f7ee7f7ac7f7697f7277f6e57f6a47f6637f6227f5e27f5a17f56,
        0x27f5227f4e37f4a47f4657f4277f3e97f3ab7f36e7f3317f2f47f2b87f27b7f2,
        0x3f7f2047f1c87f18d7f1527f1187f0de7f0a47f06a7f0307eff77efbe7ef857e,
        0xf4d7ef157eedd7eea57ee6d7ee367edff7edc97ed927ed5c7ed267ecf07ecba7,
        0xec857ec507ec1b7ebe67ebb27eb7e7eb4a7eb167eae27eaaf7ea7c7ea497ea16,
        0x7e9e47e9b27e97f7e94e7e91c7e8ea7e8b97e8887e8577e8277e7f67e7c67e79,
        0x67e7667e7367e7077e6d77e6a87e6797e64a7e61c7e5ed7e5bf7e5917e5637e5,
        0x357e5087e4da7e4ad7e4807e4537e4277e3fa7e3ce7e3a27e3767e34a7e31e7e,
        0x2f37e2c77e29c7e2717e2467e21c7e1f17e1c77e19c7e1727e1487e11f7e0f57,
        0xe0cb7e0a27e0797e0507e0277dffe7dfd67dfad7df857df5d7df357df0d7dee5,
        0x7debd7de967de6f7de477de207ddf97ddd37ddac7dd857dd5f7dd397dd137dce,
        0xd7dcc77dca17dc7b7dc567dc317dc0b7dbe67dbc17db9c7db787db537db2f7db,
        0x0a7dae67dac27da9e7da7a7da567da337da0f7d9ec7d9c87d9a57d9827d95f7d,
        0x93c7d91a7d8f77d8d57d8b27d8907d86e7d84c7d82a7d8087d7e67d7c57d7a37,
        0xd7827d7607d73f7d71e7d6fd7d6dc7d6bc7d69b7d67a7d65a7d6397d6197d5f9,
        0x7d5d97d5b97d5997d5797d55a7d53a7d51b7d4fb7d4dc7d4bd7d49e7d47f7d46,
        0x07d4417d4237d4047d3e57d3c77d3a97d38b7d36c7d34e7d3307d3137d2f57d2,
        0xd77d2ba7d29c7d27f7d2617d2447d2277d20a7d1ed7d1d07d1b37d1977d17a7d,
        0x15d7d1417d1257d1087d0ec7d0d07d0b47d0987d07c7d0607d0457d0297d00d7,
        0xcff27cfd77cfbb7cfa07cf857cf6a7cf4f7cf347cf197cefe7cee47cec97ceaf,
        0x7ce947ce7a7ce607ce457ce2b7ce117cdf77cddd7cdc47cdaa7cd907cd777cd5,
        0xd7cd447cd2a7cd117ccf87ccdf7ccc57ccac7cc947cc7b7cc627cc497cc307cc,
        0x187cbff7cbe77cbcf7cbb67cb9e7cb867cb6e7cb567cb3e7cb267cb0e7caf67c,
        0xadf7cac77caaf7ca987ca817ca697ca527ca3b7ca237ca0c7c9f57c9de7c9c87,
        0xc9b17c99a7c9837c96d7c9567c93f7c9297c9137c8fc7c8e67c8d07c8ba7c8a4,
        0x7c88e7c8787c8627c84c7c8367c8217c80b7c7f57c7e07c7ca7c7b57c7a07c78,
        0xa7c7757c7607c74b7c7367c7217c70c7c6f77c6e27c6ce7c6b97c6a47c6907c6,
        0x7b7c6677c6527c63e7c62a7c6167c6017c5ed7c5d97c5c57c5b17c59d7c58a7c,
        0x5767c5627c54e7c53b7c5277c5147c5007c4ed7c4da7c4c67c4b37c4a07c48d7,
        0xc47a7c4677c4547c4417c42e7c41b7c4097c3f67c3e37c3d17c3be7c3ac7c399,
        0x7c3877c3747c3627c3507c33e7c32c7c31a7c3087c2f67c2e47c2d27c2c07c2a,
        0xe7c29d7c28b7c2797c2687c2567c2457c2347c2227c2117c2007c1ee7c1dd7c1,
        0xcc7c1bb7c1aa7c1997c1887c1777c1677c1567c1457c1347c1247c1137c1037c,
        0x0f27c0e27c0d17c0c17c0b17c0a17c0907c0807c0707c0607c0507c0407c0307,
        0xc0207c0117c0017bff17bfe17bfd27bfc27bfb37bfa37bf947bf847bf757bf66,
        0x7bf567bf477bf387bf297bf1a7bf0b7befc7beed7bede7becf7bec07beb17bea,
        0x37be947be857be777be687be5a7be4b7be3d7be2f7be207be127be047bdf57bd,
        0xe77bdd97bdcb7bdbd7bdaf7bda17bd937bd857bd787bd6a7bd5c7bd4f7bd417b,
        0xd337bd267bd187bd0b7bcfd7bcf07bce37bcd57bcc87bcbb7bcae7bca17bc937,
        0xbc867bc797bc6c7bc607bc537bc467bc397bc2c7bc207bc137bc067bbfa7bbed,
        0x7bbe17bbd47bbc87bbbb7bbaf7bba37bb977bb8a7bb7e7bb727bb667bb5a7bb4,
        0xe7bb427bb367bb2a7bb1e7bb127bb077bafb7baef7bae37bad87bacc7bac17ba,
        0xb57baaa7ba9e7ba937ba887ba7c7ba717ba667ba5b7ba507ba457ba397ba2e7b,
        0xa237ba197ba0e7ba037b9f87b9ed7b9e27b9d87b9cd7b9c27b9b87b9ad7b9a37,
        0xb9987b98e7b9837b9797b96f7b9657b95a7b9507b9467b93c7b9327b9287b91e,
        0x7b9147b90a7b9007b8f67b8ec7b8e27b8d97b8cf7b8c57b8bc7b8b27b8a97b89,
        0xf7b8967b88c7b8837b8797b8707b8677b85e7b8547b84b7b8427b8397b8307b8,
        0x277b81e7b8157b80c7b8037b7fa7b7f27b7e97b7e07b7d77b7cf7b7c67b7be7b,
        0x7b57b7ad7b7a47b79c7b7937b78b7b7837b77b7b7727b76a7b7627b75a7b7527,
        0xb74a7b7427b73a7b7327b72a7b7227b71a7b7137b70b7b7037b6fc7b6f47b6ec,
        0x7b6e57b6dd7b6d67b6ce7b6c77b6c07b6b87b6b17b6aa7b6a27b69b7b6947b68,
        0xd7b6867b67f7b6787b6717b66a7b6637b65c7b6567b64f7b6487b6417b63b7b6,
        0x347b62e7b6277b6217b61a7b6147b60d7b6077b6017b5fa7b5f47b5ee7b5e87b,
        0x5e27b5dc7b5d57b5cf7b5c97b5c47b5be7b5b87b5b27b5ac7b5a67b5a17b59b7,
        0xb5957b5907b58a7b5857b57f7b57a7b5747b56f7b56a7b5647b55f7b55a7b555,
        0x7b54f7b54a7b5457b5407b53b7b5367b5317b52c7b5287b5237b51e7b5197b51,
        0x57b5107b50b7b5077b5027b4fe7b4f97b4f57b4f07b4ec7b4e87b4e37b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4af7b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4887b4857b4827b47f7,
        0xb47c7b4787b4757b4727b46f7b46c7b4697b4667b4637b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 248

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
        checkHeight grid (reachTick 205 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P248
