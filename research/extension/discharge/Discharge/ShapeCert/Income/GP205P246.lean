import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857f9857e4857c08578f8575085706856ad8564a855da85560854db8544,
        0xe853b78531885271851c4851108505784f9984ed684e1084d4684c7984baa84a,
        0xd984a06849328485c84786846b0845d9845038442d8435884282841ae840db84,
        0x00983f3883e6883d9983ccc83c0183b3683a6d839a6838e18381d8375b8369a8,
        0x35db8351e83463833a9832f18323b83186830d38302282f7282ec582e1882d6e,
        0x82cc582c1d82b7782ad382a318298f828f082852827b58271a82680825e88255,
        0x1824bc82428823958230482274821e582158820cb8204081fb781f2e81ea781e,
        0x2181d9c81d1881c9581c1381b9381b1481a9581a188199c81920818a68182d81,
        0x7b58173e816c781652815dd8156a814f78148681415813a581336812c78125a8,
        0x11ed8118181116810ac8104380fda80f7280f0b80ea580e3f80dda80d7680d12,
        0x80caf80c4d80bec80b8b80b2b80acb80a6c80a0e809b080953808f78089b8084,
        0x0807e68078c80732806d98068180629805d28057c80526804d08047b80427803,
        0xd38037f8032c802da8028880236801e58019580145800f5800a680058800097f,
        0xfbc7ff6e7ff217fed57fe897fe3e7fdf27fda87fd5d7fd137fcca7fc817fc387,
        0xfbf07fba87fb617fb197fad37fa8c7fa467fa017f9bb7f9767f9327f8ee7f8aa,
        0x7f8667f8237f7e07f79e7f75c7f71a7f6d87f6977f6567f6167f5d67f5967f55,
        0x67f5177f4d87f4997f45b7f41d7f3df7f3a27f3657f3287f2eb7f2af7f2737f2,
        0x377f1fc7f1c17f1867f14b7f1117f0d77f09d7f0637f02a7eff17efb87ef7f7e,
        0xf477ef0f7eed77eea07ee687ee317edfa7edc47ed8d7ed577ed217ecec7ecb67,
        0xec817ec4c7ec177ebe37ebaf7eb7b7eb477eb137eae07eaac7ea797ea477ea14,
        0x7e9e27e9af7e97d7e94c7e91a7e8e97e8b87e8877e8567e8257e7f57e7c57e79,
        0x57e7657e7357e7067e6d77e6a87e6797e64a7e61c7e5ed7e5bf7e5917e5637e5,
        0x367e5087e4db7e4ae7e4817e4547e4277e3fb7e3cf7e3a37e3777e34b7e31f7e,
        0x2f47e2c97e29e7e2737e2487e21d7e1f37e1c87e19e7e1747e14a7e1207e0f77,
        0xe0cd7e0a47e07b7e0527e0297e0017dfd87dfb07df877df5f7df377df0f7dee8,
        0x7dec07de997de717de4a7de237ddfc7ddd67ddaf7dd897dd627dd3c7dd167dcf,
        0x07dcca7dca47dc7f7dc597dc347dc0f7dbea7dbc57dba07db7b7db577db327db,
        0x0e7daea7dac67daa27da7e7da5a7da377da137d9f07d9cc7d9a97d9867d9637d,
        0x9417d91e7d8fb7d8d97d8b67d8947d8727d8507d82e7d80c7d7eb7d7c97d7a87,
        0xd7867d7657d7447d7237d7027d6e17d6c07d69f7d67f7d65e7d63e7d61e7d5fe,
        0x7d5de7d5be7d59e7d57e7d55f7d53f7d5207d5007d4e17d4c27d4a37d4847d46,
        0x57d4467d4287d4097d3ea7d3cc7d3ae7d3907d3717d3537d3367d3187d2fa7d2,
        0xdc7d2bf7d2a17d2847d2667d2497d22c7d20f7d1f27d1d57d1b87d19c7d17f7d,
        0x1637d1467d12a7d10e7d0f17d0d57d0b97d09d7d0817d0667d04a7d02e7d0137,
        0xcff77cfdc7cfc17cfa67cf8a7cf6f7cf547cf3a7cf1f7cf047cee97cecf7ceb4,
        0x7ce9a7ce7f7ce657ce4b7ce317ce177cdfd7cde37cdc97cdaf7cd967cd7c7cd6,
        0x37cd497cd307cd177ccfd7cce47cccb7ccb27cc997cc807cc677cc4f7cc367cc,
        0x1e7cc057cbed7cbd47cbbc7cba47cb8b7cb737cb5b7cb437cb2c7cb147cafc7c,
        0xae47cacd7cab57ca9e7ca867ca6f7ca587ca407ca297ca127c9fb7c9e47c9cd7,
        0xc9b67c9a07c9897c9727c95c7c9457c92f7c9187c9027c8ec7c8d67c8bf7c8a9,
        0x7c8937c87d7c8687c8527c83c7c8267c8117c7fb7c7e67c7d07c7bb7c7a57c79,
        0x07c77b7c7667c7517c73c7c7277c7127c6fd7c6e87c6d37c6bf7c6aa7c6957c6,
        0x817c66c7c6587c6447c62f7c61b7c6077c5f37c5df7c5cb7c5b77c5a37c58f7c,
        0x57b7c5687c5547c5407c52d7c5197c5067c4f37c4df7c4cc7c4b97c4a57c4927,
        0xc47f7c46c7c4597c4467c4347c4217c40e7c3fb7c3e97c3d67c3c47c3b17c39f,
        0x7c38c7c37a7c3687c3567c3437c3317c31f7c30d7c2fb7c2e97c2d77c2c67c2b,
        0x47c2a27c2907c27f7c26d7c25c7c24a7c2397c2287c2167c2057c1f47c1e37c1,
        0xd27c1c07c1af7c19e7c18e7c17d7c16c7c15b7c14a7c13a7c1297c1197c1087c,
        0x0f87c0e77c0d77c0c67c0b67c0a67c0967c0857c0757c0657c0557c0457c0357,
        0xc0267c0167c0067bff67bfe77bfd77bfc77bfb87bfa87bf997bf897bf7a7bf6b,
        0x7bf5b7bf4c7bf3d7bf2e7bf1f7bf107bf017bef27bee37bed47bec57beb77bea,
        0x87be997be8a7be7c7be6d7be5f7be507be427be347be257be177be097bdfa7bd,
        0xec7bdde7bdd07bdc27bdb47bda67bd987bd8a7bd7d7bd6f7bd617bd537bd467b,
        0xd387bd2b7bd1d7bd107bd027bcf57bce77bcda7bccd7bcc07bcb27bca57bc987,
        0xbc8b7bc7e7bc717bc647bc577bc4b7bc3e7bc317bc247bc187bc0b7bbfe7bbf2,
        0x7bbe57bbd97bbcc7bbc07bbb47bba77bb9b7bb8f7bb837bb777bb6a7bb5e7bb5,
        0x27bb467bb3a7bb2e7bb237bb177bb0b7baff7baf47bae87badc7bad17bac57ba,
        0xba7baae7baa37ba977ba8c7ba817ba757ba6a7ba5f7ba547ba497ba3e7ba337b,
        0xa287ba1d7ba127ba077b9fc7b9f17b9e77b9dc7b9d17b9c77b9bc7b9b17b9a77,
        0xb99c7b9927b9887b97d7b9737b9697b95e7b9547b94a7b9407b9367b92c7b922,
        0x7b9187b90e7b9047b8fa7b8f07b8e67b8dd7b8d37b8c97b8c07b8b67b8ac7b8a,
        0x37b8997b8907b8877b87d7b8747b86b7b8617b8587b84f7b8467b83d7b8347b8,
        0x2b7b8227b8197b8107b8077b7fe7b7f57b7ec7b7e47b7db7b7d27b7ca7b7c17b,
        0x7b97b7b07b7a87b79f7b7977b78f7b7867b77e7b7767b76e7b7657b75d7b7557,
        0xb74d7b7457b73d7b7357b72d7b7257b71e7b7167b70e7b7067b6ff7b6f77b6f0,
        0x7b6e87b6e07b6d97b6d27b6ca7b6c37b6bb7b6b47b6ad7b6a67b69e7b6977b69,
        0x07b6897b6827b67b7b6747b66d7b6667b65f7b6597b6527b64b7b6447b63e7b6,
        0x377b6307b62a7b6237b61d7b6167b6107b60a7b6037b5fd7b5f77b5f17b5ea7b,
        0x5e47b5de7b5d87b5d27b5cc7b5c67b5c07b5ba7b5b57b5af7b5a97b5a37b59e7,
        0xb5987b5927b58d7b5877b5827b57c7b5777b5717b56c7b5677b5617b55c7b557,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5207b51b7b51,
        0x77b5127b50d7b5097b5047b5007b4fb7b4f77b4f27b4ee7b4ea7b4e57b4e17b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c87b4c57b4c17b4bd7b4b97b4b57b4b17b4ad7b,
        0x4aa7b4a67b4a27b49f7b49b7b4987b4947b4917b48d7b48a7b4877b4837b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4407b43e7b43c7b43,
        0xa7b4387b4357b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40c7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fc857ee857d2857a8857708572b856d98567b856128559d8551d854948540,
        0x285367852c48521a85169850b384ff784f3784e7284daa84cdf84c1184b4084a,
        0x6e8499b848c6847f08471a846448456e84497843c2842ec84218841448407183,
        0xfa083ecf83e0083d3283c6683b9b83ad183a09839438387e837bb836fa8363a8,
        0x357c834c0834058334c83295831e08312c8307a82fca82f1b82e6e82dc282d19,
        0x82c7082bca82b2582a81829e08293f828a08280382767826cd826348259c8250,
        0x682471823de8234c822bb8222c8219e821118208581ffb81f7281eea81e6381d,
        0xde81d5981cd681c5481bd381b5381ad481a56819da8195e818e381869817f181,
        0x779817028168c81617815a381530814be8144d813dd8136d812fe81290812238,
        0x11b78114c810e1810778100e80fa680f3e80ed880e7280e0c80da880d4480ce1,
        0x80c7e80c1c80bbb80b5b80afb80a9c80a3d809df8098280925808c98086e8081,
        0x3807b88075f80706806ad80655805fe805a780550804fb804a580451803fc803,
        0xa98035680303802b18025f8020e801bd8016d8011d800ce8007f800307ffe27f,
        0xf957ff487fefb7feaf7fe637fe187fdcd7fd827fd387fcef7fca57fc5c7fc147,
        0xfbcc7fb847fb3d7faf67faaf7fa697fa237f9de7f9997f9547f9107f8cc7f888,
        0x7f8457f8027f7bf7f77d7f73b7f6f97f6b87f6777f6367f5f67f5b67f5767f53,
        0x77f4f87f4b97f47a7f43c7f3fe7f3c17f3837f3467f3097f2cd7f2917f2557f2,
        0x197f1de7f1a37f1687f12e7f0f47f0ba7f0807f0467f00d7efd47ef9c7ef637e,
        0xf2b7eef37eebb7ee847ee4d7ee167eddf7eda97ed727ed3c7ed077ecd17ec9c7,
        0xec677ec327ebfd7ebc97eb957eb617eb2d7eaf97eac67ea937ea607ea2d7e9fb,
        0x7e9c97e9967e9657e9337e9017e8d07e89f7e86e7e83e7e80d7e7dd7e7ad7e77,
        0xd7e74d7e71e7e6ee7e6bf7e6907e6617e6337e6047e5d67e5a87e57a7e54c7e5,
        0x1f7e4f17e4c47e4977e46a7e43e7e4117e3e57e3b97e38d7e3617e3357e30a7e,
        0x2de7e2b37e2887e25d7e2327e2087e1dd7e1b37e1897e15f7e1357e10c7e0e27,
        0xe0b97e0907e0677e03e7e0157dfec7dfc47df9b7df737df4b7df237defb7ded4,
        0x7deac7de857de5e7de377de107dde97ddc27dd9c7dd757dd4f7dd297dd037dcd,
        0xd7dcb77dc927dc6c7dc477dc217dbfc7dbd77dbb27db8e7db697db457db207da,
        0xfc7dad87dab47da907da6c7da487da257da017d9de7d9bb7d9987d9757d9527d,
        0x92f7d90d7d8ea7d8c87d8a57d8837d8617d83f7d81d7d7fb7d7da7d7b87d7977,
        0xd7767d7547d7337d7127d6f17d6d07d6b07d68f7d66f7d64e7d62e7d60e7d5ee,
        0x7d5ce7d5ae7d58e7d56e7d54f7d52f7d5107d4f17d4d17d4b27d4937d4747d45,
        0x67d4377d4187d3fa7d3db7d3bd7d39f7d3817d3627d3447d3277d3097d2eb7d2,
        0xcd7d2b07d2927d2757d2587d23b7d21e7d2017d1e47d1c77d1aa7d18d7d1717d,
        0x1547d1387d11c7d0ff7d0e37d0c77d0ab7d08f7d0747d0587d03c7d0217d0057,
        0xcfea7cfce7cfb37cf987cf7d7cf627cf477cf2c7cf117cef77cedc7cec17cea7,
        0x7ce8d7ce727ce587ce3e7ce247ce0a7cdf07cdd67cdbc7cda37cd897cd6f7cd5,
        0x67cd3d7cd237cd0a7ccf17ccd87ccbf7cca67cc8d7cc747cc5b7cc427cc2a7cc,
        0x117cbf97cbe07cbc87cbb07cb987cb7f7cb677cb4f7cb377cb207cb087caf07c,
        0xad87cac17caa97ca927ca7a7ca637ca4c7ca357ca1e7ca077c9f07c9d97c9c27,
        0xc9ab7c9947c97e7c9677c9507c93a7c9247c90d7c8f77c8e17c8cb7c8b47c89e,
        0x7c8887c8727c85d7c8477c8317c81b7c8067c7f07c7db7c7c57c7b07c79b7c78,
        0x57c7707c75b7c7467c7317c71c7c7077c6f27c6de7c6c97c6b47c6a07c68b7c6,
        0x777c6627c64e7c63a7c6257c6117c5fd7c5e97c5d57c5c17c5ad7c5997c5857c,
        0x5727c55e7c54a7c5377c5237c5107c4fc7c4e97c4d67c4c27c4af7c49c7c4897,
        0xc4767c4637c4507c43d7c42a7c4177c4057c3f27c3df7c3cd7c3ba7c3a87c396,
        0x7c3837c3717c35f7c34c7c33a7c3287c3167c3047c2f27c2e07c2ce7c2bd7c2a,
        0xb7c2997c2887c2767c2657c2537c2427c2307c21f7c20e7c1fc7c1eb7c1da7c1,
        0xc97c1b87c1a77c1967c1857c1747c1637c1537c1427c1317c1217c1107c1007c,
        0x0ef7c0df7c0cf7c0be7c0ae7c09e7c08e7c07d7c06d7c05d7c04d7c03d7c02d7,
        0xc01e7c00e7bffe7bfee7bfdf7bfcf7bfc07bfb07bfa17bf917bf827bf727bf63,
        0x7bf547bf457bf367bf267bf177bf087bef97beea7bedc7becd7bebe7beaf7bea,
        0x07be927be837be757be667be587be497be3b7be2c7be1e7be107be027bdf37bd,
        0xe57bdd77bdc97bdbb7bdad7bd9f7bd917bd837bd767bd687bd5a7bd4d7bd3f7b,
        0xd317bd247bd167bd097bcfb7bcee7bce17bcd37bcc67bcb97bcac7bc9f7bc927,
        0xbc857bc787bc6b7bc5e7bc517bc447bc377bc2b7bc1e7bc117bc057bbf87bbec,
        0x7bbdf7bbd37bbc67bbba7bbad7bba17bb957bb897bb7d7bb707bb647bb587bb4,
        0xc7bb407bb347bb297bb1d7bb117bb057baf97baee7bae27bad67bacb7babf7ba,
        0xb47baa87ba9d7ba927ba867ba7b7ba707ba657ba597ba4e7ba437ba387ba2d7b,
        0xa227ba177ba0c7ba027b9f77b9ec7b9e17b9d77b9cc7b9c17b9b77b9ac7b9a27,
        0xb9977b98d7b9827b9787b96e7b9637b9597b94f7b9457b93b7b9317b9277b91d,
        0x7b9137b9097b8ff7b8f57b8eb7b8e17b8d87b8ce7b8c47b8bb7b8b17b8a87b89,
        0xe7b8957b88b7b8827b8797b86f7b8667b85d7b8547b84a7b8417b8387b82f7b8,
        0x267b81d7b8147b80b7b8027b7fa7b7f17b7e87b7df7b7d77b7ce7b7c67b7bd7b,
        0x7b47b7ac7b7a47b79b7b7937b78a7b7827b77a7b7727b76a7b7617b7597b7517,
        0xb7497b7417b7397b7317b7297b7227b71a7b7127b70a7b7037b6fb7b6f37b6ec,
        0x7b6e47b6dd7b6d57b6ce7b6c67b6bf7b6b87b6b07b6a97b6a27b69b7b6947b68,
        0xd7b6867b67f7b6787b6717b66a7b6637b65c7b6557b64e7b6487b6417b63a7b6,
        0x347b62d7b6277b6207b61a7b6137b60d7b6077b6007b5fa7b5f47b5ee7b5e77b,
        0x5e17b5db7b5d57b5cf7b5c97b5c37b5bd7b5b77b5b27b5ac7b5a67b5a07b59b7,
        0xb5957b58f7b58a7b5847b57f7b5797b5747b56f7b5697b5647b55f7b55a7b554,
        0x7b54f7b54a7b5457b5407b53b7b5367b5317b52c7b5277b5237b51e7b5197b51,
        0x47b5107b50b7b5077b5027b4fe7b4f97b4f57b4f07b4ec7b4e87b4e37b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4af7b4ac7b,
        0x4a87b4a47b4a17b49d7b4997b4967b4937b48f7b48c7b4887b4857b4827b47f7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 246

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
        checkHeight grid (reachTick 205 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P246
