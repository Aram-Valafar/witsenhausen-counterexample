import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfc83bef83bdb83bbe83b9983b6c83b3883afc83ab983a6f83a1d839c,
        0x683968839048389a8382b837b78373e836c18363f835b983530834a483414833,
        0x81832ec83254831bb8311f8308182fe282f4282ea182dff82d5b82cb882c1382,
        0xb6e82aca82a248297f828da8283582790826ec82647825a4825008245e823bc8,
        0x231a82279821da8213a8209c81ffe81f6181ec681e2b81d9181cf781c5f81bc8,
        0x81b3281a9c81a0881975818e281851817c181731816a3816168158a814fe8147,
        0x4813ea81362812db81254811cf8114a810c78104480fc380f4280ec280e4380d,
        0xc580d4880ccc80c5180bd780b5d80ae580a6d809f6809808090b808978082380,
        0x7b08073e806cd8065d805ee8057f80511804a480437803cb80360802f68028c8,
        0x0224801bb80154800ed80087800227ffbd7ff597fef57fe937fe307fdcf7fd6e,
        0x7fd0e7fcae7fc4f7fbf07fb937fb357fad97fa7c7fa217f9c67f96b7f9127f8b,
        0x87f85f7f8077f7af7f7587f7027f6ab7f6567f6017f5ac7f5587f5047f4b17f4,
        0x5e7f40c7f3ba7f3697f3187f2c77f2777f2287f1d97f18a7f13c7f0ee7f0a17f,
        0x0547f0087efbb7ef707ef257eeda7ee8f7ee457edfb7edb27ed697ed217ecd97,
        0xec917ec497ec027ebbc7eb757eb2f7eaea7eaa57ea607ea1b7e9d77e9937e94f,
        0x7e90c7e8c97e8877e8457e8037e7c17e7807e73f7e6fe7e6be7e67e7e63e7e5f,
        0xf7e5c07e5817e5427e5047e4c67e4887e44b7e40e7e3d17e3947e3587e31c7e2,
        0xe07e2a57e26a7e22f7e1f47e1ba7e1807e1467e10c7e0d37e09a7e0617e0287d,
        0xff07dfb87df807df487df117ded97dea27de6c7de357ddff7ddc97dd937dd5d7,
        0xdd287dcf37dcbe7dc897dc557dc217dbed7dbb97db857db527db1f7daec7dab9,
        0x7da867da547da227d9f07d9be7d98c7d95b7d92a7d8f97d8c87d8977d8677d83,
        0x67d8067d7d67d7a77d7777d7487d7197d6ea7d6bb7d68c7d65e7d6307d6027d5,
        0xd47d5a67d5787d54b7d51e7d4f17d4c47d4977d46b7d43e7d4127d3e67d3ba7d,
        0x38e7d3637d3377d30c7d2e17d2b67d28b7d2607d2367d20b7d1e17d1b77d18d7,
        0xd1647d13a7d1107d0e77d0be7d0957d06c7d0437d01b7cff27cfca7cfa27cf7a,
        0x7cf527cf2a7cf027cedb7ceb47ce8c7ce657ce3e7ce187cdf17cdca7cda47cd7,
        0xe7cd577cd317cd0b7cce67ccc07cc9a7cc757cc507cc2b7cc057cbe17cbbc7cb,
        0x977cb737cb4e7cb2a7cb067cae17cabe7ca9a7ca767ca527ca2f7ca0b7c9e87c,
        0x9c57c9a27c97f7c95c7c9397c9177c8f47c8d27c8b07c88e7c86c7c84a7c8287,
        0xc8067c7e47c7c37c7a17c7807c75f7c73e7c71d7c6fc7c6db7c6ba7c69a7c679,
        0x7c6597c6397c6187c5f87c5d87c5b97c5997c5797c5597c53a7c51b7c4fb7c4d,
        0xc7c4bd7c49e7c47f7c4607c4417c4237c4047c3e67c3c77c3a97c38b7c36d7c3,
        0x4f7c3317c3137c2f57c2d87c2ba7c29c7c27f7c2627c2457c2277c20a7c1ed7c,
        0x1d17c1b47c1977c17a7c15e7c1417c1257c1097c0ed7c0d07c0b47c0997c07d7,
        0xc0617c0457c02a7c00e7bff37bfd77bfbc7bfa17bf857bf6a7bf4f7bf347bf1a,
        0x7beff7bee47beca7beaf7be957be7a7be607be467be2c7be117bdf87bdde7bdc,
        0x47bdaa7bd907bd777bd5d7bd447bd2a7bd117bcf87bcde7bcc57bcac7bc937bc,
        0x7a7bc627bc497bc307bc177bbff7bbe67bbce7bbb67bb9d7bb857bb6d7bb557b,
        0xb3d7bb257bb0d7baf57bade7bac67baae7ba977ba7f7ba687ba517ba397ba227,
        0xba0b7b9f47b9dd7b9c67b9af7b9987b9817b96b7b9547b93e7b9277b9117b8fa,
        0x7b8e47b8ce7b8b87b8a17b88b7b8757b85f7b84a7b8347b81e7b8087b7f37b7d,
        0xd7b7c87b7b27b79d7b7877b7727b75d7b7487b7337b71e7b7097b6f47b6df7b6,
        0xca7b6b57b6a17b68c7b6777b6637b64e7b63a7b6267b6117b5fd7b5e97b5d57b,
        0x5c17b5ad7b5997b5857b5717b55d7b54a7b5367b5227b50f7b4fb7b4e87b4d47,
        0xb4c17b4ae7b49b7b4877b4747b4617b44e7b43b7b4287b4167b4037b3f07b3dd,
        0x7b3cb7b3b87b3a57b3937b3817b36e7b35c7b34a7b3377b3257b3137b3017b2e,
        0xf7b2dd7b2cb7b2b97b2a77b2967b2847b2727b2617b24f7b23e7b22c7b21b7b2,
        0x097b1f87b1e77b1d57b1c47b1b37b1a27b1917b1807b16f7b15e7b14e7b13d7b,
        0x12c7b11b7b10b7b0fa7b0ea7b0d97b0c97b0b87b0a87b0987b0877b0777b0677,
        0xb0577b0477b0377b0277b0177b0077aff77afe77afd87afc87afb87afa97af99,
        0x7af8a7af7a7af6b7af5c7af4c7af3d7af2e7af1f7af0f7af007aef17aee27aed,
        0x37aec47aeb67aea77ae987ae897ae7b7ae6c7ae5d7ae4f7ae407ae327ae237ae,
        0x157ae077adf87adea7addc7adce7adc07adb27ada47ad967ad887ad7a7ad6c7a,
        0xd5e7ad507ad437ad357ad277ad1a7ad0c7acff7acf17ace47acd67acc97acbc7,
        0xacae7aca17ac947ac877ac7a7ac6d7ac607ac537ac467ac397ac2c7ac1f7ac13,
        0x7ac067abf97abed7abe07abd37abc77abba7abae7aba27ab957ab897ab7d7ab7,
        0x17ab647ab587ab4c7ab407ab347ab287ab1c7ab107ab057aaf97aaed7aae17aa,
        0xd67aaca7aabe7aab37aaa77aa9c7aa907aa857aa797aa6e7aa637aa587aa4c7a,
        0xa417aa367aa2b7aa207aa157aa0a7a9ff7a9f47a9e97a9df7a9d47a9c97a9be7,
        0xa9b47a9a97a99f7a9947a98a7a97f7a9757a96a7a9607a9567a94b7a9417a937,
        0x7a92d7a9237a9197a90f7a9057a8fb7a8f17a8e77a8dd7a8d37a8ca7a8c07a8b,
        0x67a8ad7a8a37a8997a8907a8867a87d7a8747a86a7a8617a8587a84e7a8457a8,
        0x3c7a8337a82a7a8217a8187a80f7a8067a7fd7a7f47a7eb7a7e27a7da7a7d17a,
        0x7c87a7c07a7b77a7af7a7a67a79e7a7957a78d7a7847a77c7a7747a76b7a7637,
        0xa75b7a7537a74b7a7437a73b7a7337a72b7a7237a71b7a7137a70b7a7047a6fc,
        0x7a6f47a6ed7a6e57a6dd7a6d67a6ce7a6c77a6bf7a6b87a6b17a6a97a6a27a69,
        0xb7a6947a68d7a6857a67e7a6777a6707a6697a6627a65c7a6557a64e7a6477a6,
        0x407a63a7a6337a62c7a6267a61f7a6197a6127a60c7a6057a5ff7a5f97a5f37a,
        0x5ec7a5e67a5e07a5da7a5d47a5ce7a5c87a5c27a5bc7a5b67a5b07a5aa7a5a47,
        0xa59f7a5997a5937a58e7a5887a5827a57d7a5777a5727a56d7a5677a5627a55d,
        0x7a5577a5527a54d7a5487a5437a53e7a5397a5347a52f7a52a7a5257a5207a51,
        0xb7a5177a5127a50d7a5097a5047a4ff7a4fb7a4f67a4f27a4ee7a4e97a4e57a4,
        0xe17a4dc7a4d87a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b07a,
        0x4ad7a4a97a4a57a4a17a49e7a49a7a4977a4937a4907a48c7a4897a4867a4827,
        0xa47f7a47c7a4797a4767a4727a46f7a46c7a4697a4667a4647a4617a45e7a45b,
        0x7a4587a4567a4537a4507a44e7a44b7a4497a4467a4447a4427a43f7a43d7a43,
        0xb7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bfe83bf683be583bcc83bab83b8383b5283b1a83ada83a9483a46839f28399,
        0x783936838cf83863837f18377b836ff83680835fc83575834ea8345b833ca833,
        0x36832a0832078316c830cf8303182f9282ef182e4f82dad82d0982c6582bc082,
        0xb1c82a77829d18292c82887827e28273d82699825f582552824af8240c8236a8,
        0x22c98222982189820eb8204d81faf81f1381e7881ddd81d4481cab81c1381b7c,
        0x81ae781a52819be8192b818998180981779816ea8165c815cf81544814b98142,
        0xf813a68131e81297812118118c81108810858100380f8280f0280e8280e0480d,
        0x8780d0a80c8f80c1480b9a80b2180aa980a31809bb80945808d18085d807ea80,
        0x777807068069580625805b680548804da8046d80401803968032b802c1802588,
        0x01ef8018780120800ba800547ffef7ff8b7ff277fec47fe617fdff7fd9e7fd3e,
        0x7fcde7fc7e7fc207fbc17fb647fb077faaa7fa4f7f9f37f9997f93e7f8e57f88,
        0xc7f8337f7db7f7847f72d7f6d67f6807f62b7f5d67f5827f52e7f4da7f4877f4,
        0x357f3e37f3917f3407f2f07f29f7f2507f2007f1b27f1637f1157f0c87f07a7f,
        0x02e7efe17ef967ef4a7eeff7eeb47ee6a7ee207edd77ed8e7ed457ecfd7ecb57,
        0xec6d7ec267ebdf7eb987eb527eb0d7eac77ea827ea3d7e9f97e9b57e9717e92e,
        0x7e8eb7e8a87e8667e8247e7e27e7a07e75f7e71e7e6de7e69e7e65e7e61e7e5d,
        0xf7e5a07e5617e5237e4e57e4a77e46a7e42c7e3ef7e3b37e3767e33a7e2fe7e2,
        0xc37e2877e24c7e2117e1d77e19d7e1637e1297e0ef7e0b67e07d7e0447e00c7d,
        0xfd47df9c7df647df2c7def57debe7de877de507de1a7dde47ddae7dd787dd437,
        0xdd0e7dcd97dca47dc6f7dc3b7dc077dbd37db9f7db6b7db387db057dad27da9f,
        0x7da6d7da3b7da087d9d77d9a57d9737d9427d9117d8e07d8af7d87f7d84e7d81,
        0xe7d7ee7d7bf7d78f7d7607d7307d7017d6d27d6a47d6757d6477d6197d5eb7d5,
        0xbd7d58f7d5627d5347d5077d4da7d4ad7d4817d4547d4287d3fc7d3d07d3a47d,
        0x3787d34d7d3217d2f67d2cb7d2a07d2767d24b7d2217d1f67d1cc7d1a27d1787,
        0xd14f7d1257d0fc7d0d37d0a97d0807d0587d02f7d0067cfde7cfb67cf8e7cf66,
        0x7cf3e7cf167ceef7cec77cea07ce797ce527ce2b7ce047cdde7cdb77cd917cd6,
        0xa7cd447cd1e7ccf87ccd37ccad7cc887cc627cc3d7cc187cbf37cbce7cba97cb,
        0x857cb607cb3c7cb187caf47cacf7caac7ca887ca647ca417ca1d7c9fa7c9d77c,
        0x9b37c9907c96e7c94b7c9287c9067c8e37c8c17c89f7c87d7c85b7c8397c8177,
        0xc7f57c7d47c7b27c7917c7707c74e7c72d7c70c7c6ec7c6cb7c6aa7c68a7c669,
        0x7c6497c6297c6087c5e87c5c87c5a97c5897c5697c54a7c52a7c50b7c4ec7c4c,
        0xc7c4ad7c48e7c46f7c4517c4327c4137c3f57c3d67c3b87c39a7c37c7c35e7c3,
        0x407c3227c3047c2e67c2c97c2ab7c28e7c2707c2537c2367c2197c1fc7c1df7c,
        0x1c27c1a57c1897c16c7c1507c1337c1177c0fb7c0df7c0c27c0a67c08b7c06f7,
        0xc0537c0377c01c7c0007bfe57bfc97bfae7bf937bf787bf5d7bf427bf277bf0c,
        0x7bef27bed77bebc7bea27be877be6d7be537be397be1f7be047bdeb7bdd17bdb,
        0x77bd9d7bd837bd6a7bd507bd377bd1e7bd047bceb7bcd27bcb97bca07bc877bc,
        0x6e7bc557bc3c7bc247bc0b7bbf37bbda7bbc27bba97bb917bb797bb617bb497b,
        0xb317bb197bb017bae97bad27baba7baa37ba8b7ba747ba5c7ba457ba2e7ba177,
        0xb9ff7b9e87b9d17b9ba7b9a47b98d7b9767b95f7b9497b9327b91c7b9057b8ef,
        0x7b8d97b8c37b8ac7b8967b8807b86a7b8547b83f7b8297b8137b7fd7b7e87b7d,
        0x27b7bd7b7a77b7927b77d7b7677b7527b73d7b7287b7137b6fe7b6e97b6d47b6,
        0xc07b6ab7b6967b6827b66d7b6597b6447b6307b61c7b6077b5f37b5df7b5cb7b,
        0x5b77b5a37b58f7b57b7b5677b5547b5407b52c7b5197b5057b4f27b4de7b4cb7,
        0xb4b77b4a47b4917b47e7b46b7b4587b4457b4327b41f7b40c7b3f97b3e77b3d4,
        0x7b3c17b3af7b39c7b38a7b3777b3657b3537b3407b32e7b31c7b30a7b2f87b2e,
        0x67b2d47b2c27b2b07b29e7b28d7b27b7b2697b2587b2467b2357b2237b2127b2,
        0x017b1ef7b1de7b1cd7b1bc7b1ab7b19a7b1897b1787b1677b1567b1457b1347b,
        0x1247b1137b1027b0f27b0e17b0d17b0c07b0b07b0a07b08f7b07f7b06f7b05f7,
        0xb04f7b03f7b02f7b01f7b00f7afff7afef7afe07afd07afc07afb17afa17af92,
        0x7af827af737af637af547af457af357af267af177af087aef97aeea7aedb7aec,
        0xc7aebd7aeae7ae9f7ae917ae827ae737ae657ae567ae477ae397ae2b7ae1c7ae,
        0x0e7adff7adf17ade37add57adc77adb97adab7ad9d7ad8f7ad817ad737ad657a,
        0xd577ad497ad3c7ad2e7ad207ad137ad057acf87acea7acdd7acd07acc27acb57,
        0xaca87ac9b7ac8d7ac807ac737ac667ac597ac4c7ac3f7ac337ac267ac197ac0c,
        0x7ac007abf37abe67abda7abcd7abc17abb47aba87ab9c7ab8f7ab837ab777ab6,
        0xb7ab5e7ab527ab467ab3a7ab2e7ab227ab167ab0a7aaff7aaf37aae77aadb7aa,
        0xd07aac47aab87aaad7aaa17aa967aa8b7aa7f7aa747aa697aa5d7aa527aa477a,
        0xa3c7aa317aa267aa1b7aa107aa057a9fa7a9ef7a9e47a9d97a9ce7a9c47a9b97,
        0xa9ae7a9a47a9997a98f7a9847a97a7a9707a9657a95b7a9517a9467a93c7a932,
        0x7a9287a91e7a9147a90a7a9007a8f67a8ec7a8e27a8d87a8cf7a8c57a8bb7a8b,
        0x17a8a87a89e7a8957a88b7a8827a8787a86f7a8667a85c7a8537a84a7a8417a8,
        0x377a82e7a8257a81c7a8137a80a7a8017a7f87a7f07a7e77a7de7a7d57a7cd7a,
        0x7c47a7bb7a7b37a7aa7a7a27a7997a7917a7887a7807a7787a7707a7677a75f7,
        0xa7577a74f7a7477a73f7a7377a72f7a7277a71f7a7177a70f7a7077a7007a6f8,
        0x7a6f07a6e97a6e17a6da7a6d27a6cb7a6c37a6bc7a6b47a6ad7a6a67a69f7a69,
        0x77a6907a6897a6827a67b7a6747a66d7a6667a65f7a6587a6517a64b7a6447a6,
        0x3d7a6367a6307a6297a6237a61c7a6167a60f7a6097a6027a5fc7a5f67a5ef7a,
        0x5e97a5e37a5dd7a5d77a5d17a5cb7a5c57a5bf7a5b97a5b37a5ad7a5a77a5a17,
        0xa59c7a5967a5907a58b7a5857a5807a57a7a5757a56f7a56a7a5657a55f7a55a,
        0x7a5557a5507a54a7a5457a5407a53b7a5367a5317a52c7a5277a5237a51e7a51,
        0x97a5147a5107a50b7a5067a5027a4fd7a4f97a4f47a4f07a4eb7a4e77a4e37a4,
        0xdf7a4da7a4d67a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b27a4ae7a,
        0x4ab7a4a77a4a37a4a07a49c7a4987a4957a4917a48e7a48b7a4877a4847a4817,
        0xa47d7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45c7a45a,
        0x7a4577a4547a4527a44f7a44d7a44a7a4487a4457a4437a4407a43e7a43c7a43,
        0xa7a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 239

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
        checkHeight grid (reachTick 201 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P239
