import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fe833f9833f0833e3833d3833bf833a88338d8336f8334e833298330,
        0x1832d6832a883277832438320c831d2831958315683114830d0830898304082f,
        0xf582fa882f5882f0782eb482e5f82e0882db082d5682cfb82c9e82c3f82be082,
        0xb8082b1e82abb82a58829f38298e82927828c182859827f1827888271f826b58,
        0x264b825e0825768250b8249f82434823c88235c822f08228482218821ac82140,
        0x820d48206981ffd81f9181f2681eba81e4f81de481d7a81d0f81ca581c3b81bd,
        0x181b6881aff81a9681a2e819c68195e818f68188f81829817c28175d816f7816,
        0x928162d815c981565815028149e8143c813da8137881316812b581255811f581,
        0x19581136810d7810798101b80fbe80f6180f0480ea880e4c80df180d9680d3c8,
        0x0ce280c8980c2f80bd780b7f80b2780ad080a7980a22809cc8097680921808cc,
        0x8087880824807d08077d8072b806d88068680635805e48059380543804f3804a,
        0x38045480405803b7803698031b802ce8028180234801e88019c8015180106800,
        0xbb80071800277ffdd7ff947ff4b7ff037feba7fe737fe2b7fde47fd9d7fd567f,
        0xd107fcca7fc857fc3f7fbfb7fbb67fb727fb2e7faea7faa77fa647fa217f9df7,
        0xf99c7f95b7f9197f8d87f8977f8567f8167f7d67f7967f7577f7177f6d97f69a,
        0x7f65c7f61d7f5e07f5a27f5657f5287f4eb7f4af7f4727f4367f3fb7f3bf7f38,
        0x47f3497f30e7f2d47f29a7f2607f2267f1ed7f1b37f17a7f1427f1097f0d17f0,
        0x997f0617f0297eff27efbb7ef847ef4d7ef177eee17eeab7ee757ee3f7ee0a7e,
        0xdd57eda07ed6b7ed377ed027ecce7ec9a7ec677ec337ec007ebcd7eb9a7eb677,
        0xeb357eb037ead17ea9f7ea6d7ea3b7ea0a7e9d97e9a87e9777e9477e9167e8e6,
        0x7e8b67e8867e8577e8277e7f87e7c97e79a7e76b7e73c7e70e7e6e07e6b27e68,
        0x47e6567e6287e5fb7e5ce7e5a17e5747e5477e51a7e4ee7e4c27e4967e46a7e4,
        0x3e7e4127e3e77e3bb7e3907e3657e33a7e3107e2e57e2bb7e2907e2667e23c7e,
        0x2127e1e97e1bf7e1967e16d7e1437e11b7e0f27e0c97e0a07e0787e0507e0287,
        0xe0007dfd87dfb07df887df617df3a7df127deeb7dec47de9e7de777de507de2a,
        0x7de047ddde7ddb87dd927dd6c7dd467dd217dcfb7dcd67dcb17dc8c7dc677dc4,
        0x27dc1d7dbf97dbd47dbb07db8c7db687db447db207dafc7dad97dab57da927da,
        0x6e7da4b7da287da057d9e27d9c07d99d7d97a7d9587d9367d9147d8f17d8cf7d,
        0x8ae7d88c7d86a7d8497d8277d8067d7e57d7c37d7a27d7817d7617d7407d71f7,
        0xd6ff7d6de7d6be7d69e7d67e7d65e7d63e7d61e7d5fe7d5de7d5bf7d59f7d580,
        0x7d5617d5427d5237d5047d4e57d4c67d4a77d4897d46a7d44c7d42d7d40f7d3f,
        0x17d3d37d3b57d3977d3797d35b7d33e7d3207d3037d2e57d2c87d2ab7d28e7d2,
        0x717d2547d2377d21a7d1fe7d1e17d1c47d1a87d18c7d16f7d1537d1377d11b7d,
        0x0ff7d0e37d0c87d0ac7d0907d0757d0597d03e7d0237d0077cfec7cfd17cfb67,
        0xcf9b7cf807cf667cf4b7cf307cf167cefb7cee17cec77cead7ce927ce787ce5e,
        0x7ce447ce2b7ce117cdf77cddd7cdc47cdaa7cd917cd787cd5e7cd457cd2c7cd1,
        0x37ccfa7cce17ccc87ccaf7cc977cc7e7cc667cc4d7cc357cc1c7cc047cbec7cb,
        0xd47cbbb7cba37cb8c7cb747cb5c7cb447cb2c7cb157cafd7cae67cace7cab77c,
        0xaa07ca887ca717ca5a7ca437ca2c7ca157c9fe7c9e87c9d17c9ba7c9a47c98d7,
        0xc9777c9607c94a7c9347c91d7c9077c8f17c8db7c8c57c8af7c8997c8847c86e,
        0x7c8587c8437c82d7c8187c8027c7ed7c7d77c7c27c7ad7c7987c7837c76e7c75,
        0x97c7447c72f7c71a7c7067c6f17c6dc7c6c87c6b37c69f7c68a7c6767c6627c6,
        0x4e7c6397c6257c6117c5fd7c5e97c5d67c5c27c5ae7c59a7c5877c5737c55f7c,
        0x54c7c5387c5257c5127c4fe7c4eb7c4d87c4c57c4b27c49f7c48c7c4797c4667,
        0xc4537c4407c42e7c41b7c4097c3f67c3e37c3d17c3bf7c3ac7c39a7c3887c376,
        0x7c3637c3517c33f7c32d7c31b7c30a7c2f87c2e67c2d47c2c37c2b17c29f7c28,
        0xe7c27c7c26b7c2597c2487c2377c2267c2147c2037c1f27c1e17c1d07c1bf7c1,
        0xae7c19d7c18d7c17c7c16b7c15b7c14a7c1397c1297c1187c1087c0f87c0e77c,
        0x0d77c0c77c0b77c0a67c0967c0867c0767c0667c0567c0467c0377c0277c0177,
        0xc0077bff87bfe87bfd97bfc97bfba7bfaa7bf9b7bf8c7bf7c7bf6d7bf5e7bf4f,
        0x7bf407bf317bf227bf137bf047bef57bee67bed77bec97beba7beab7be9d7be8,
        0xe7be807be717be637be547be467be387be297be1b7be0d7bdff7bdf17bde37bd,
        0xd57bdc77bdb97bdab7bd9d7bd8f7bd817bd747bd667bd587bd4b7bd3d7bd307b,
        0xd227bd157bd087bcfa7bced7bce07bcd37bcc57bcb87bcab7bc9e7bc917bc847,
        0xbc777bc6a7bc5e7bc517bc447bc377bc2b7bc1e7bc117bc057bbf87bbec7bbdf,
        0x7bbd37bbc77bbba7bbae7bba27bb967bb8a7bb7e7bb717bb657bb597bb4d7bb4,
        0x27bb367bb2a7bb1e7bb127bb077bafb7baef7bae47bad87bacd7bac17bab67ba,
        0xaa7ba9f7ba947ba897ba7d7ba727ba677ba5c7ba517ba467ba3b7ba307ba257b,
        0xa1a7ba0f7ba047b9fa7b9ef7b9e47b9d97b9cf7b9c47b9ba7b9af7b9a57b99a7,
        0xb9907b9867b97b7b9717b9677b95d7b9527b9487b93e7b9347b92a7b9207b916,
        0x7b90c7b9037b8f97b8ef7b8e57b8dc7b8d27b8c87b8bf7b8b57b8ac7b8a27b89,
        0x97b88f7b8867b87d7b8737b86a7b8617b8587b84f7b8467b83d7b8347b82b7b8,
        0x227b8197b8107b8077b7fe7b7f57b7ed7b7e47b7db7b7d37b7ca7b7c27b7b97b,
        0x7b17b7a87b7a07b7987b78f7b7877b77f7b7777b76e7b7667b75e7b7567b74e7,
        0xb7467b73e7b7367b72e7b7277b71f7b7177b70f7b7087b7007b6f87b6f17b6e9,
        0x7b6e27b6da7b6d37b6cc7b6c47b6bd7b6b67b6ae7b6a77b6a07b6997b6927b68,
        0xb7b6847b67d7b6767b66f7b6687b6617b65a7b6547b64d7b6467b6407b6397b6,
        0x327b62c7b6257b61f7b6197b6127b60c7b6057b5ff7b5f97b5f37b5ed7b5e67b,
        0x5e07b5da7b5d47b5ce7b5c87b5c27b5bd7b5b77b5b17b5ab7b5a57b5a07b59a7,
        0xb5957b58f7b5897b5847b57f7b5797b5747b56e7b5697b5647b55f7b5597b554,
        0x7b54f7b54a7b5457b5407b53b7b5367b5317b52c7b5277b5237b51e7b5197b51,
        0x57b5107b50b7b5077b5027b4fe7b4f97b4f57b4f07b4ec7b4e87b4e47b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b47b4b07b4ac7b,
        0x4a87b4a57b4a17b49e7b49a7b4977b4937b4907b48c7b4897b4867b4827b47f7,
        0xb47c7b4797b4767b4737b4707b46d7b46a7b4677b4647b4617b45e7b45c7b459,
        0x7b4567b4547b4517b44e7b44c7b4497b4477b4457b4427b4407b43e7b43b7b43,
        0x97b4377b4357b4337b4317b42f7b42d7b42b7b4297b4277b4267b4247b4227b4,
        0x207b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40d7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833ff833fb833f4833e9833db833c9833b48339b8337e8335f8333c83315832e,
        0xc832bf8328f8325d83227831ef831b48317683135830f2830ad830658301b82f,
        0xce82f8082f3082edd82e8982e3382ddc82d8382d2882ccc82c6e82c1082bb082,
        0xb4f82aec82a8982a25829c08295a828f48288d82825827bc82753826ea826808,
        0x2615825ab82540824d582469823fe8239282326822ba8224e821e2821768210a,
        0x8209e8203381fc781f5b81ef081e8581e1a81daf81d4481cda81c7081c0681b9,
        0xc81b3381aca81a62819f9819928192a818c38185c817f58178f8172a816c4816,
        0x5f815fb8159781533814d08146d8140b813a981347812e68128581225811c581,
        0x16681107810a88104a80fec80f8f80f3280ed680e7a80e1f80dc480d6980d0f8,
        0x0cb580c5c80c0380bab80b5380afb80aa480a4d809f7809a18094c808f7808a2,
        0x8084e807fa807a78075480701806af8065d8060c805bb8056b8051a804cb8047,
        0xb8042c803de8039080342802f4802a78025b8020e801c2801778012b800e1800,
        0x968004c800027ffb97ff707ff277fede7fe967fe4f7fe077fdc07fd797fd337f,
        0xced7fca77fc627fc1d7fbd87fb947fb507fb0c7fac87fa857fa427fa007f9bd7,
        0xf97b7f93a7f8f87f8b77f8777f8367f7f67f7b67f7767f7377f6f87f6b97f67b,
        0x7f63c7f5fe7f5c17f5837f5467f5097f4cd7f4907f4547f4187f3dd7f3a27f36,
        0x67f32c7f2f17f2b77f27d7f2437f2097f1d07f1977f15e7f1257f0ed7f0b57f0,
        0x7d7f0457f00e7efd67ef9f7ef697ef327eefc7eec67ee907ee5a7ee257edef7e,
        0xdba7ed867ed517ed1d7ece87ecb47ec817ec4d7ec1a7ebe67ebb37eb817eb4e7,
        0xeb1c7eaea7eab87ea867ea547ea237e9f27e9c17e9907e95f7e92f7e8fe7e8ce,
        0x7e89e7e86e7e83f7e8107e7e07e7b17e7827e7547e7257e6f77e6c97e69b7e66,
        0xd7e63f7e6127e5e47e5b77e58a7e55d7e5317e5047e4d87e4ac7e4807e4547e4,
        0x287e3fc7e3d17e3a67e37b7e3507e3257e2fa7e2d07e2a57e27b7e2517e2277e,
        0x1fe7e1d47e1ab7e1817e1587e12f7e1067e0dd7e0b57e08c7e0647e03c7e0147,
        0xdfec7dfc47df9c7df757df4d7df267deff7ded87deb17de8a7de647de3d7de17,
        0x7ddf17ddcb7dda57dd7f7dd597dd337dd0e7dce97dcc37dc9e7dc797dc547dc3,
        0x07dc0b7dbe77dbc27db9e7db7a7db567db327db0e7daea7dac77daa37da807da,
        0x5d7da3a7da177d9f47d9d17d9ae7d98c7d9697d9477d9257d9027d8e07d8bf7d,
        0x89d7d87b7d8597d8387d8167d7f57d7d47d7b37d7927d7717d7507d7307d70f7,
        0xd6ef7d6ce7d6ae7d68e7d66e7d64e7d62e7d60e7d5ee7d5cf7d5af7d5907d570,
        0x7d5517d5327d5137d4f47d4d57d4b67d4987d4797d45b7d43c7d41e7d4007d3e,
        0x27d3c47d3a67d3887d36a7d34d7d32f7d3117d2f47d2d77d2ba7d29c7d27f7d2,
        0x627d2457d2297d20c7d1ef7d1d37d1b67d19a7d17e7d1617d1457d1297d10d7d,
        0x0f17d0d57d0ba7d09e7d0827d0677d04c7d0307d0157cffa7cfdf7cfc47cfa97,
        0xcf8e7cf737cf587cf3e7cf237cf097ceee7ced47ceba7ce9f7ce857ce6b7ce51,
        0x7ce377ce1e7ce047cdea7cdd17cdb77cd9e7cd847cd6b7cd527cd397cd1f7cd0,
        0x67ccee7ccd57ccbc7cca37cc8a7cc727cc597cc417cc287cc107cbf87cbe07cb,
        0xc87cbaf7cb977cb807cb687cb507cb387cb217cb097caf17cada7cac37caab7c,
        0xa947ca7d7ca667ca4f7ca387ca217ca0a7c9f37c9dc7c9c67c9af7c9987c9827,
        0xc96b7c9557c93f7c9297c9127c8fc7c8e67c8d07c8ba7c8a47c88f7c8797c863,
        0x7c84d7c8387c8227c80d7c7f77c7e27c7cd7c7b87c7a27c78d7c7787c7637c74,
        0xe7c73a7c7257c7107c6fb7c6e77c6d27c6be7c6a97c6957c6807c66c7c6587c6,
        0x447c62f7c61b7c6077c5f37c5df7c5cc7c5b87c5a47c5907c57d7c5697c5567c,
        0x5427c52f7c51b7c5087c4f57c4e27c4ce7c4bb7c4a87c4957c4827c46f7c45d7,
        0xc44a7c4377c4247c4127c3ff7c3ed7c3da7c3c87c3b57c3a37c3917c37f7c36d,
        0x7c35a7c3487c3367c3247c3127c3017c2ef7c2dd7c2cb7c2ba7c2a87c2977c28,
        0x57c2747c2627c2517c23f7c22e7c21d7c20c7c1fb7c1ea7c1d97c1c87c1b77c1,
        0xa67c1957c1847c1747c1637c1527c1427c1317c1217c1107c1007c0ef7c0df7c,
        0x0cf7c0bf7c0ae7c09e7c08e7c07e7c06e7c05e7c04e7c03f7c02f7c01f7c00f7,
        0xc0007bff07bfe07bfd17bfc17bfb27bfa37bf937bf847bf757bf667bf567bf47,
        0x7bf387bf297bf1a7bf0b7befc7beee7bedf7bed07bec17beb37bea47be957be8,
        0x77be787be6a7be5b7be4d7be3f7be307be227be147be067bdf87bdea7bddc7bd,
        0xce7bdc07bdb27bda47bd967bd887bd7b7bd6d7bd5f7bd527bd447bd377bd297b,
        0xd1c7bd0e7bd017bcf47bce67bcd97bccc7bcbf7bcb27bca57bc987bc8b7bc7e7,
        0xbc717bc647bc577bc4a7bc3e7bc317bc247bc187bc0b7bbff7bbf27bbe67bbd9,
        0x7bbcd7bbc17bbb47bba87bb9c7bb907bb847bb777bb6b7bb5f7bb537bb487bb3,
        0xc7bb307bb247bb187bb0d7bb017baf57baea7bade7bad27bac77babc7bab07ba,
        0xa57ba997ba8e7ba837ba787ba6c7ba617ba567ba4b7ba407ba357ba2a7ba1f7b,
        0xa147ba0a7b9ff7b9f47b9e97b9df7b9d47b9ca7b9bf7b9b47b9aa7b9a07b9957,
        0xb98b7b9807b9767b96c7b9627b9587b94d7b9437b9397b92f7b9257b91b7b911,
        0x7b9087b8fe7b8f47b8ea7b8e07b8d77b8cd7b8c47b8ba7b8b07b8a77b89e7b89,
        0x47b88b7b8817b8787b86f7b8667b85c7b8537b84a7b8417b8387b82f7b8267b8,
        0x1d7b8147b80b7b8037b7fa7b7f17b7e87b7e07b7d77b7ce7b7c67b7bd7b7b57b,
        0x7ac7b7a47b79c7b7937b78b7b7837b77b7b7727b76a7b7627b75a7b7527b74a7,
        0xb7427b73a7b7327b72a7b7237b71b7b7137b70b7b7047b6fc7b6f57b6ed7b6e6,
        0x7b6de7b6d77b6cf7b6c87b6c17b6b97b6b27b6ab7b6a47b69c7b6957b68e7b68,
        0x77b6807b6797b6727b66b7b6657b65e7b6577b6507b64a7b6437b63c7b6367b6,
        0x2f7b6297b6227b61c7b6157b60f7b6097b6027b5fc7b5f67b5f07b5ea7b5e37b,
        0x5dd7b5d77b5d17b5cb7b5c57b5c07b5ba7b5b47b5ae7b5a87b5a37b59d7b5977,
        0xb5927b58c7b5877b5817b57c7b5767b5717b56c7b5667b5617b55c7b5577b552,
        0x7b54d7b5477b5427b53d7b5387b5347b52f7b52a7b5257b5207b51c7b5177b51,
        0x27b50e7b5097b5047b5007b4fb7b4f77b4f37b4ee7b4ea7b4e67b4e27b4dd7b4,
        0xd97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b27b4ae7b4aa7b,
        0x4a77b4a37b49f7b49c7b4987b4957b4917b48e7b48b7b4877b4847b4817b47e7,
        0xb47a7b4777b4747b4717b46e7b46b7b4687b4657b4637b4607b45d7b45a7b458,
        0x7b4557b4527b4507b44d7b44b7b4487b4467b4437b4417b43f7b43d7b43a7b43,
        0x87b4367b4347b4327b4307b42e7b42c7b42a7b4287b4267b4257b4237b4217b4,
        0x207b41e7b41c7b41b7b4197b4187b4177b4157b4147b4137b4117b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 237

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
        checkHeight grid (reachTick 205 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P237
