import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bf884be284bbc84b8784b4484af484a9684a2c849b584933848a68480,
        0xf8476f846c7846168455f844a1843de843158424884177840a483fcd83ef383e,
        0x1883d3c83c5e83b7f83aa0839c0838e1838028372483646835698348d833b283,
        0x2d883200831298305382f7f82ead82ddc82d0d82c3f82b7482aaa829e28291c8,
        0x285882795826d582616825598249d823e48232c82276821c2821108205f81fb1,
        0x81f0381e5881dae81d0681c5f81bbb81b1781a76819d5819378189a817fe8176,
        0x4816cb816348159e8150981476813e481354812c481236811aa8111e81094810,
        0x0b80f8480efd80e7880df480d7080cee80c6e80bee80b6f80af180a75809f980,
        0x97f809058088c808158079e80728806b380640805cd8055a804e980479804098,
        0x039b8032d802c080253801e88017d80114800aa800427ffdb7ff747ff0e7fea8,
        0x7fe447fde07fd7c7fd1a7fcb87fc567fbf67fb967fb377fad87fa7a7fa1d7f9c,
        0x07f9637f9087f8ad7f8527f7f97f79f7f7477f6ee7f6977f6407f5e97f5937f5,
        0x3e7f4e97f4947f4417f3ed7f39a7f3487f2f67f2a47f2537f2037f1b37f1637f,
        0x1147f0c67f0777f02a7efdc7ef8f7ef437eef77eeab7ee607ee157edcb7ed817,
        0xed377ecee7eca67ec5d7ec157ebce7eb867eb3f7eaf97eab37ea6d7ea287e9e3,
        0x7e99e7e95a7e9167e8d27e88f7e84c7e8097e7c77e7857e7437e7027e6c17e68,
        0x07e6407e6007e5c07e5817e5427e5037e4c47e4867e4487e40a7e3cd7e3907e3,
        0x537e3177e2db7e29f7e2637e2287e1ec7e1b27e1777e13d7e1037e0c97e08f7e,
        0x0567e01d7dfe47dfac7df737df3b7df047decc7de957de5e7de277ddf07ddba7,
        0xdd847dd4e7dd187dce37dcae7dc797dc447dc0f7dbdb7dba77db737db3f7db0c,
        0x7dad97daa67da737da407da0e7d9db7d9a97d9787d9467d9157d8e37d8b27d88,
        0x27d8517d8207d7f07d7c07d7907d7617d7317d7027d6d37d6a47d6757d6467d6,
        0x187d5ea7d5bc7d58e7d5607d5327d5057d4d87d4ab7d47e7d4517d4257d3f87d,
        0x3cc7d3a07d3747d3487d31d7d2f27d2c67d29b7d2707d2467d21b7d1f07d1c67,
        0xd19c7d1727d1487d11e7d0f57d0cb7d0a27d0797d0507d0277cfff7cfd67cfae,
        0x7cf857cf5d7cf357cf0e7cee67cebe7ce977ce707ce487ce217cdfb7cdd47cda,
        0xd7cd877cd607cd3a7cd147ccee7ccc87cca27cc7d7cc577cc327cc0d7cbe87cb,
        0xc37cb9e7cb797cb557cb307cb0c7cae87cac37ca9f7ca7c7ca587ca347ca117c,
        0x9ed7c9ca7c9a77c9847c9617c93e7c91b7c8f87c8d67c8b47c8917c86f7c84d7,
        0xc82b7c8097c7e77c7c67c7a47c7837c7617c7407c71f7c6fe7c6dd7c6bc7c69c,
        0x7c67b7c65b7c63a7c61a7c5fa7c5da7c5ba7c59a7c57a7c55a7c53b7c51b7c4f,
        0xc7c4dc7c4bd7c49e7c47f7c4607c4417c4237c4047c3e57c3c77c3a87c38a7c3,
        0x6c7c34e7c3307c3127c2f47c2d67c2b97c29b7c27e7c2607c2437c2267c2097c,
        0x1ec7c1cf7c1b27c1957c1787c15c7c13f7c1237c1077c0ea7c0ce7c0b27c0967,
        0xc07a7c05e7c0427c0277c00b7bff07bfd47bfb97bf9d7bf827bf677bf4c7bf31,
        0x7bf167befb7bee17bec67beab7be917be767be5c7be427be287be0d7bdf37bdd,
        0x97bdc07bda67bd8c7bd727bd597bd3f7bd267bd0c7bcf37bcda7bcc17bca87bc,
        0x8f7bc767bc5d7bc447bc2b7bc127bbfa7bbe17bbc97bbb07bb987bb807bb687b,
        0xb507bb387bb207bb087baf07bad87bac07baa97ba917ba7a7ba627ba4b7ba347,
        0xba1c7ba057b9ee7b9d77b9c07b9a97b9927b97b7b9657b94e7b9377b9217b90a,
        0x7b8f47b8de7b8c77b8b17b89b7b8857b86f7b8597b8437b82d7b8177b8027b7e,
        0xc7b7d67b7c17b7ab7b7967b7817b76b7b7567b7417b72c7b7177b7027b6ed7b6,
        0xd87b6c37b6ae7b69a7b6857b6707b65c7b6477b6337b61f7b60a7b5f67b5e27b,
        0x5ce7b5ba7b5a67b5927b57e7b56a7b5567b5427b52f7b51b7b5087b4f47b4e17,
        0xb4cd7b4ba7b4a67b4937b4807b46d7b45a7b4477b4347b4217b40e7b3fb7b3e8,
        0x7b3d67b3c37b3b07b39e7b38b7b3797b3677b3547b3427b3307b31e7b30b7b2f,
        0x97b2e77b2d57b2c37b2b17b2a07b28e7b27c7b26a7b2597b2477b2367b2247b2,
        0x137b2027b1f07b1df7b1ce7b1bd7b1ab7b19a7b1897b1787b1677b1567b1467b,
        0x1357b1247b1137b1037b0f27b0e27b0d17b0c17b0b07b0a07b0907b07f7b06f7,
        0xb05f7b04f7b03f7b02f7b01f7b00f7afff7afef7afe07afd07afc07afb07afa1,
        0x7af917af827af727af637af547af447af357af267af177af077aef87aee97aed,
        0xa7aecb7aebc7aeae7ae9f7ae907ae817ae737ae647ae557ae477ae387ae2a7ae,
        0x1b7ae0d7adff7adf07ade27add47adc67adb87adaa7ad9c7ad8e7ad807ad727a,
        0xd647ad567ad487ad3b7ad2d7ad1f7ad127ad047acf77ace97acdc7acce7acc17,
        0xacb47aca77ac997ac8c7ac7f7ac727ac657ac587ac4b7ac3e7ac317ac247ac18,
        0x7ac0b7abfe7abf17abe57abd87abcc7abbf7abb37aba67ab9a7ab8e7ab817ab7,
        0x57ab697ab5d7ab517ab457ab397ab2d7ab217ab157ab097aafd7aaf17aae57aa,
        0xda7aace7aac27aab77aaab7aaa07aa947aa897aa7d7aa727aa677aa5b7aa507a,
        0xa457aa3a7aa2f7aa247aa197aa0e7aa037a9f87a9ed7a9e27a9d77a9cd7a9c27,
        0xa9b77a9ad7a9a27a9977a98d7a9827a9787a96e7a9637a9597a94f7a9447a93a,
        0x7a9307a9267a91c7a9127a9087a8fe7a8f47a8ea7a8e07a8d67a8cc7a8c37a8b,
        0x97a8af7a8a67a89c7a8937a8897a8807a8767a86d7a8647a85a7a8517a8487a8,
        0x3f7a8357a82c7a8237a81a7a8117a8087a7ff7a7f67a7ed7a7e57a7dc7a7d37a,
        0x7ca7a7c27a7b97a7b17a7a87a7a07a7977a78f7a7867a77e7a7767a76d7a7657,
        0xa75d7a7557a74d7a7457a73d7a7357a72d7a7257a71d7a7157a70d7a7057a6fe,
        0x7a6f67a6ee7a6e77a6df7a6d77a6d07a6c87a6c17a6ba7a6b27a6ab7a6a47a69,
        0xc7a6957a68e7a6877a6807a6797a6727a66b7a6647a65d7a6567a64f7a6487a6,
        0x427a63b7a6347a62e7a6277a6207a61a7a6137a60d7a6077a6007a5fa7a5f47a,
        0x5ed7a5e77a5e17a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ab7a5a57,
        0xa59f7a59a7a5947a58e7a5897a5837a57e7a5787a5737a56d7a5687a5637a55d,
        0x7a5587a5537a54e7a5497a5437a53e7a5397a5347a52f7a52a7a5267a5217a51,
        0xc7a5177a5127a50e7a5097a5057a5007a4fb7a4f77a4f37a4ee7a4ea7a4e57a4,
        0xe17a4dd7a4d97a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b17a,
        0x4ad7a4a97a4a57a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa47f7a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44b7a4497a4467a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfc84bed84bcf84ba184b6684b1c84ac584a61849f084974848ec8485a847b,
        0xf8471b8466e845ba844ff8443e84379842ae841df8410d8403783f5f83e8583d,
        0xa983ccc83bed83b0f83a2f839508387183792836b4835d7834fa8341e8334483,
        0x26b83193830bd82fe882f1582e4482d7482ca582bd982b0e82a468297e828b98,
        0x27f68273482674825b6824fa8244082387822d18221c82169820b78200881f5a,
        0x81ead81e0381d5a81cb281c0d81b6881ac681a2581986818e88184b817b08171,
        0x78167f815e881553814bf8142d8139b8130c8127d811f081164810d98105080f,
        0xc780f4080eba80e3580db280d2f80cae80c2d80bae80b3080ab380a37809bc80,
        0x942808c880850807d980763806ee80679806068059380522804b180441803d28,
        0x0363802f6802898021e801b380148800df800768000e7ffa77ff407fedb7fe76,
        0x7fe117fdae7fd4b7fce97fc877fc267fbc67fb667fb077faa97fa4b7f9ee7f99,
        0x17f9367f8da7f8807f8257f7cc7f7737f71a7f6c27f66b7f6147f5be7f5687f5,
        0x137f4bf7f46a7f4177f3c47f3717f31f7f2cd7f27c7f22b7f1db7f18b7f13c7f,
        0x0ed7f09e7f0507f0037efb67ef697ef1d7eed17ee867ee3b7edf07eda67ed5c7,
        0xed137ecca7ec817ec397ebf17ebaa7eb637eb1c7ead67ea907ea4a7ea057e9c0,
        0x7e97c7e9387e8f47e8b07e86d7e82a7e7e87e7a67e7647e7237e6e17e6a17e66,
        0x07e6207e5e07e5a07e5617e5227e4e37e4a57e4677e4297e3ec7e3af7e3727e3,
        0x357e2f97e2bd7e2817e2457e20a7e1cf7e1947e15a7e1207e0e67e0ac7e0737e,
        0x03a7e0017dfc87df907df577df207dee87deb07de797de427de0c7ddd57dd9f7,
        0xdd697dd337dcfe7dcc87dc937dc5e7dc2a7dbf57dbc17db8d7db597db267daf2,
        0x7dabf7da8c7da597da277d9f57d9c27d9917d95f7d92d7d8fc7d8cb7d89a7d86,
        0x97d8397d8087d7d87d7a87d7787d7497d7197d6ea7d6bb7d68c7d65e7d62f7d6,
        0x017d5d37d5a57d5777d5497d51c7d4ee7d4c17d4947d4687d43b7d40e7d3e27d,
        0x3b67d38a7d35e7d3337d3077d2dc7d2b17d2867d25b7d2307d2067d1db7d1b17,
        0xd1877d15d7d1337d10a7d0e07d0b77d08e7d0657d03c7d0137cfea7cfc27cf9a,
        0x7cf717cf497cf217cefa7ced27ceab7ce837ce5c7ce357ce0e7cde77cdc07cd9,
        0xa7cd737cd4d7cd277cd017ccdb7ccb57cc907cc6a7cc457cc1f7cbfa7cbd57cb,
        0xb07cb8c7cb677cb427cb1e7cafa7cad57cab17ca8d7ca6a7ca467ca227c9ff7c,
        0x9dc7c9b87c9957c9727c94f7c92c7c90a7c8e77c8c57c8a27c8807c85e7c83c7,
        0xc81a7c7f87c7d77c7b57c7947c7727c7517c7307c70f7c6ee7c6cd7c6ac7c68b,
        0x7c66b7c64a7c62a7c60a7c5ea7c5ca7c5aa7c58a7c56a7c54a7c52b7c50b7c4e,
        0xc7c4cd7c4ae7c48f7c4707c4517c4327c4137c3f57c3d67c3b87c3997c37b7c3,
        0x5d7c33f7c3217c3037c2e57c2c87c2aa7c28c7c26f7c2527c2347c2177c1fa7c,
        0x1dd7c1c07c1a37c1877c16a7c14e7c1317c1157c0f87c0dc7c0c07c0a47c0887,
        0xc06c7c0507c0357c0197bffd7bfe27bfc67bfab7bf907bf757bf5a7bf3f7bf24,
        0x7bf097beee7bed37beb97be9e7be847be697be4f7be357be1b7be007bde67bdc,
        0xd7bdb37bd997bd7f7bd667bd4c7bd327bd197bd007bce67bccd7bcb47bc9b7bc,
        0x827bc697bc507bc377bc1f7bc067bbee7bbd57bbbd7bba47bb8c7bb747bb5c7b,
        0xb447bb2c7bb147bafc7bae47bacc7bab57ba9d7ba857ba6e7ba577ba3f7ba287,
        0xba117b9fa7b9e27b9cb7b9b57b99e7b9877b9707b9597b9437b92c7b9167b8ff,
        0x7b8e97b8d37b8bc7b8a67b8907b87a7b8647b84e7b8387b8227b80d7b7f77b7e,
        0x17b7cc7b7b67b7a17b78b7b7767b7617b74c7b7367b7217b70c7b6f77b6e27b6,
        0xce7b6b97b6a47b68f7b67b7b6667b6527b63d7b6297b6157b6007b5ec7b5d87b,
        0x5c47b5b07b59c7b5887b5747b5607b54c7b5397b5257b5117b4fe7b4ea7b4d77,
        0xb4c37b4b07b49d7b48a7b4767b4637b4507b43d7b42a7b4177b4057b3f27b3df,
        0x7b3cc7b3ba7b3a77b3957b3827b3707b35d7b34b7b3397b3277b3147b3027b2f,
        0x07b2de7b2cc7b2ba7b2a97b2977b2857b2737b2627b2507b23f7b22d7b21c7b2,
        0x0a7b1f97b1e87b1d67b1c57b1b47b1a37b1927b1817b1707b15f7b14e7b13d7b,
        0x12d7b11c7b10b7b0fb7b0ea7b0d97b0c97b0b97b0a87b0987b0887b0777b0677,
        0xb0577b0477b0377b0277b0177b0077aff77afe77afd87afc87afb87afa97af99,
        0x7af8a7af7a7af6b7af5b7af4c7af3d7af2d7af1e7af0f7af007aef17aee27aed,
        0x37aec47aeb57aea67ae977ae897ae7a7ae6b7ae5d7ae4e7ae407ae317ae237ae,
        0x147ae067adf87ade97addb7adcd7adbf7adb17ada37ad957ad877ad797ad6b7a,
        0xd5d7ad4f7ad417ad347ad267ad197ad0b7acfd7acf07ace37acd57acc87acba7,
        0xacad7aca07ac937ac867ac797ac6b7ac5e7ac517ac457ac387ac2b7ac1e7ac11,
        0x7ac047abf87abeb7abdf7abd27abc57abb97abad7aba07ab947ab887ab7b7ab6,
        0xf7ab637ab577ab4b7ab3f7ab337ab277ab1b7ab0f7ab037aaf77aaeb7aae07aa,
        0xd47aac87aabd7aab17aaa57aa9a7aa8e7aa837aa787aa6c7aa617aa567aa4b7a,
        0xa3f7aa347aa297aa1e7aa137aa087a9fd7a9f27a9e87a9dd7a9d27a9c77a9bc7,
        0xa9b27a9a77a99d7a9927a9887a97d7a9737a9687a95e7a9547a9497a93f7a935,
        0x7a92b7a9217a9177a90d7a9037a8f97a8ef7a8e57a8db7a8d17a8c87a8be7a8b,
        0x47a8ab7a8a17a8977a88e7a8847a87b7a8727a8687a85f7a8567a84c7a8437a8,
        0x3a7a8317a8287a81f7a8167a80d7a8047a7fb7a7f27a7e97a7e07a7d87a7cf7a,
        0x7c67a7be7a7b57a7ac7a7a47a79b7a7937a78b7a7827a77a7a7727a7697a7617,
        0xa7597a7517a7497a7417a7397a7317a7297a7217a7197a7117a7097a7017a6fa,
        0x7a6f27a6ea7a6e37a6db7a6d47a6cc7a6c57a6bd7a6b67a6af7a6a77a6a07a69,
        0x97a6927a68a7a6837a67c7a6757a66e7a6677a6607a6597a6537a64c7a6457a6,
        0x3e7a6387a6317a62a7a6247a61d7a6177a6107a60a7a6037a5fd7a5f77a5f07a,
        0x5ea7a5e47a5de7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5ae7a5a87a5a27,
        0xa59d7a5977a5917a58c7a5867a5817a57b7a5767a5707a56b7a5657a5607a55b,
        0x7a5557a5507a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51e7a51,
        0xa7a5157a5107a50b7a5077a5027a4fe7a4f97a4f57a4f07a4ec7a4e87a4e37a4,
        0xdf7a4db7a4d77a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49c7a4997a4957a4927a48e7a48b7a4887a4847a4817,
        0xa47e7a47b7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 243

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
        checkHeight grid (reachTick 201 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P243
