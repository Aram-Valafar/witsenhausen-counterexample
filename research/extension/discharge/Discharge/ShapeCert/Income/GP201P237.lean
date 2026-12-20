import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fd833f4833e4833cf833b3833928336b8333e8330c832d4832978325,
        0x58320e831c2831718311c830c2830658300382f9e82f3582eca82e5b82de882d,
        0x7382cfc82c8282c0682b8882b0782a8582a028297d828f78286f827e68275c82,
        0x6d182646825ba8252d824a08241382385822f782269821db8214d820bf820308,
        0x1fa281f1581e8781dfa81d6d81ce181c5581bc981b3e81ab481a2a819a081918,
        0x8188f8180881780816fa81674815ef8156b814e781464813e281360812df8125,
        0xf811e081161810e38106680fea80f6e80ef380e7980dff80d8780d0f80c9780c,
        0x2180bab80b3680ac280a4e809db80969808f88088780817807a780739806cb80,
        0x65e805f1805858051a804af80445803dc803748030c802a48023e801d8801728,
        0x010e800aa800467ffe37ff817ff1f7febe7fe5d7fdfd7fd9e7fd3f7fce17fc83,
        0x7fc267fbca7fb6e7fb127fab77fa5d7fa037f9aa7f9517f8f87f8a17f8497f7f,
        0x27f79c7f7467f6f17f69c7f6487f5f47f5a07f54d7f4fb7f4a97f4577f4067f3,
        0xb57f3657f3157f2c67f2777f2287f1da7f18c7f13f7f0f27f0a67f0597f00e7e,
        0xfc37ef787ef2d7eee37ee997ee507ee077edbe7ed767ed2e7ece77ec9f7ec597,
        0xec127ebcc7eb867eb417eafc7eab77ea737ea2f7e9eb7e9a87e9647e9227e8df,
        0x7e89d7e85b7e81a7e7d97e7987e7577e7177e6d77e6977e6587e6197e5da7e59,
        0xc7e55e7e5207e4e27e4a57e4677e42b7e3ee7e3b27e3767e33a7e2ff7e2c47e2,
        0x897e24e7e2137e1d97e19f7e1667e12c7e0f37e0ba7e0827e0497e0117dfd97d,
        0xfa17df6a7df337defc7dec57de8e7de587de227ddec7ddb67dd817dd4c7dd177,
        0xdce27dcad7dc797dc457dc117dbdd7dbaa7db767db437db107dade7daab7da79,
        0x7da477da157d9e37d9b27d9807d94f7d91e7d8ee7d8bd7d88d7d85c7d82c7d7f,
        0xd7d7cd7d79e7d76e7d73f7d7107d6e27d6b37d6857d6567d6287d5fb7d5cd7d5,
        0x9f7d5727d5457d5187d4eb7d4be7d4927d4657d4397d40d7d3e17d3b67d38a7d,
        0x35f7d3337d3087d2dd7d2b27d2887d25d7d2337d2097d1df7d1b57d18b7d1627,
        0xd1387d10f7d0e67d0bd7d0947d06b7d0427d01a7cff27cfc97cfa17cf797cf52,
        0x7cf2a7cf037cedb7ceb47ce8d7ce667ce3f7ce187cdf27cdcb7cda57cd7f7cd5,
        0x97cd337cd0d7cce77ccc27cc9c7cc777cc527cc2d7cc087cbe37cbbe7cb9a7cb,
        0x757cb517cb2d7cb097cae57cac17ca9d7ca797ca567ca337ca0f7c9ec7c9c97c,
        0x9a67c9837c9607c93e7c91b7c8f97c8d77c8b47c8927c8707c84e7c82d7c80b7,
        0xc7e97c7c87c7a77c7857c7647c7437c7227c7017c6e17c6c07c6a07c67f7c65f,
        0x7c63f7c61e7c5fe7c5df7c5bf7c59f7c57f7c5607c5407c5217c5027c4e37c4c,
        0x37c4a57c4867c4677c4487c42a7c40b7c3ed7c3ce7c3b07c3927c3747c3567c3,
        0x387c31a7c2fd7c2df7c2c17c2a47c2877c2697c24c7c22f7c2127c1f57c1d87c,
        0x1bc7c19f7c1827c1667c1497c12d7c1117c0f57c0d97c0bd7c0a17c0857c0697,
        0xc04d7c0327c0167bffb7bfe07bfc47bfa97bf8e7bf737bf587bf3d7bf227bf08,
        0x7beed7bed27beb87be9d7be837be697be4f7be347be1a7be007bde77bdcd7bdb,
        0x37bd997bd807bd667bd4d7bd337bd1a7bd017bce87bcce7bcb57bc9c7bc847bc,
        0x6b7bc527bc397bc217bc087bbf07bbd77bbbf7bba77bb8f7bb767bb5e7bb467b,
        0xb2e7bb177baff7bae77bacf7bab87baa07ba897ba717ba5a7ba437ba2c7ba157,
        0xb9fe7b9e77b9d07b9b97b9a27b98b7b9747b95e7b9477b9317b91a7b9047b8ee,
        0x7b8d77b8c17b8ab7b8957b87f7b8697b8537b83e7b8287b8127b7fc7b7e77b7d,
        0x17b7bc7b7a77b7917b77c7b7677b7527b73d7b7287b7137b6fe7b6e97b6d47b6,
        0xbf7b6ab7b6967b6817b66d7b6587b6447b6307b61b7b6077b5f37b5df7b5cb7b,
        0x5b77b5a37b58f7b57b7b5677b5547b5407b52c7b5197b5057b4f27b4de7b4cb7,
        0xb4b87b4a57b4917b47e7b46b7b4587b4457b4327b41f7b40d7b3fa7b3e77b3d5,
        0x7b3c27b3af7b39d7b38b7b3787b3667b3547b3417b32f7b31d7b30b7b2f97b2e,
        0x77b2d57b2c37b2b17b2a07b28e7b27c7b26b7b2597b2477b2367b2257b2137b2,
        0x027b1f17b1df7b1ce7b1bd7b1ac7b19b7b18a7b1797b1687b1577b1477b1367b,
        0x1257b1157b1047b0f37b0e37b0d27b0c27b0b27b0a17b0917b0817b0717b0617,
        0xb0517b0417b0317b0217b0117b0017aff17afe17afd27afc27afb27afa37af93,
        0x7af847af757af657af567af477af377af287af197af0a7aefb7aeec7aedd7aec,
        0xe7aebf7aeb07aea17ae937ae847ae757ae677ae587ae4a7ae3b7ae2d7ae1e7ae,
        0x107ae027adf37ade57add77adc97adbb7adad7ad9f7ad917ad837ad757ad677a,
        0xd597ad4c7ad3e7ad307ad237ad157ad087acfa7aced7acdf7acd27acc57acb77,
        0xacaa7ac9d7ac907ac837ac767ac697ac5c7ac4f7ac427ac357ac287ac1b7ac0f,
        0x7ac027abf57abe97abdc7abd07abc37abb77abaa7ab9e7ab927ab857ab797ab6,
        0xd7ab617ab557ab497ab3d7ab317ab257ab197ab0d7ab017aaf57aaea7aade7aa,
        0xd27aac77aabb7aab07aaa47aa997aa8d7aa827aa767aa6b7aa607aa557aa4a7a,
        0xa3e7aa337aa287aa1d7aa127aa077a9fc7a9f17a9e77a9dc7a9d17a9c67a9bc7,
        0xa9b17a9a77a99c7a9917a9877a97d7a9727a9687a95e7a9537a9497a93f7a935,
        0x7a92b7a9207a9167a90c7a9027a8f97a8ef7a8e57a8db7a8d17a8c77a8be7a8b,
        0x47a8ab7a8a17a8977a88e7a8847a87b7a8727a8687a85f7a8567a84c7a8437a8,
        0x3a7a8317a8287a81f7a8167a80d7a8047a7fb7a7f27a7e97a7e17a7d87a7cf7a,
        0x7c77a7be7a7b57a7ad7a7a47a79c7a7937a78b7a7837a77a7a7727a76a7a7627,
        0xa75a7a7517a7497a7417a7397a7317a7297a7217a71a7a7127a70a7a7027a6fb,
        0x7a6f37a6eb7a6e47a6dc7a6d57a6cd7a6c67a6be7a6b77a6b07a6a87a6a17a69,
        0xa7a6937a68b7a6847a67d7a6767a66f7a6687a6617a65b7a6547a64d7a6467a6,
        0x3f7a6397a6327a62b7a6257a61e7a6187a6117a60b7a6057a5fe7a5f87a5f27a,
        0x5eb7a5e57a5df7a5d97a5d37a5cd7a5c77a5c17a5bb7a5b57a5af7a5a97a5a47,
        0xa59e7a5987a5937a58d7a5877a5827a57c7a5777a5717a56c7a5677a5617a55c,
        0x7a5577a5527a54c7a5477a5427a53d7a5387a5337a52e7a5297a5247a5207a51,
        0xb7a5167a5117a50d7a5087a5047a4ff7a4fb7a4f67a4f27a4ed7a4e97a4e57a4,
        0xe07a4dc7a4d87a4d47a4d07a4cb7a4c77a4c37a4bf7a4bc7a4b87a4b47a4b07a,
        0x4ac7a4a97a4a57a4a17a49e7a49a7a4967a4937a4907a48c7a4897a4857a4827,
        0xa47f7a47c7a4787a4757a4727a46f7a46c7a4697a4667a4637a4617a45e7a45b,
        0x7a4587a4567a4537a4507a44e7a44b7a4497a4467a4447a4417a43f7a43d7a43,
        0xb7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833fe833f8833ec833da833c1833a38337f8335583325832f0832b5832768323,
        0x1831e78319983146830ef830938303482fd082f6982eff82e9282e2182dae82d,
        0x3782cbf82c4482bc782b4782ac682a43829bf82939828b28282a827a18271682,
        0x68b8260082573824e682459823cc8233e822b08222282193821058207781fe98,
        0x1f5b81ece81e4081db381d2781c9b81c0f81b8481af981a6f819e58195c818d3,
        0x8184b817c48173d816b781631815ad81529814a581423813a1813208129f8121,
        0xf811a081122810a48102880fac80f3080eb680e3c80dc380d4a80cd380c5c80b,
        0xe680b7080afc80a8880a14809a280930808bf8084f807df80770807028069480,
        0x627805bb8054f804e48047a80411803a880340802d8802718020b801a5801408,
        0x00db80078800147ffb27ff507feee7fe8e7fe2d7fdce7fd6f7fd107fcb27fc55,
        0x7fbf87fb9c7fb407fae57fa8a7fa307f9d67f97d7f9247f8cc7f8757f81e7f7c,
        0x77f7717f71b7f6c67f6727f61e7f5ca7f5777f5247f4d27f4807f42e7f3dd7f3,
        0x8d7f33d7f2ed7f29e7f24f7f2017f1b37f1667f1187f0cc7f07f7f0347efe87e,
        0xf9d7ef527ef087eebe7ee747ee2b7ede27ed9a7ed527ed0a7ecc37ec7c7ec357,
        0xebef7eba97eb647eb1e7ead97ea957ea517ea0d7e9c97e9867e9437e9007e8be,
        0x7e87c7e83b7e7f97e7b87e7787e7377e6f77e6b77e6787e6387e5fa7e5bb7e57,
        0xd7e53f7e5017e4c37e4867e4497e40c7e3d07e3947e3587e31c7e2e17e2a67e2,
        0x6b7e2317e1f67e1bc7e1837e1497e1107e0d77e09e7e0657e02d7dff57dfbd7d,
        0xf857df4e7df177dee07dea97de737de3d7de077ddd17dd9b7dd667dd317dcfc7,
        0xdcc77dc937dc5f7dc2b7dbf77dbc37db907db5d7db2a7daf77dac47da927da60,
        0x7da2e7d9fc7d9ca7d9997d9687d9377d9067d8d57d8a57d8757d8447d8157d7e,
        0x57d7b57d7867d7577d7287d6f97d6ca7d69c7d66e7d63f7d6117d5e47d5b67d5,
        0x897d55b7d52e7d5017d4d57d4a87d47c7d44f7d4237d3f77d3cb7d3a07d3747d,
        0x3497d31e7d2f37d2c87d29d7d2737d2487d21e7d1f47d1ca7d1a07d1767d14d7,
        0xd1237d0fa7d0d17d0a87d07f7d0577d02e7d0067cfdd7cfb57cf8d7cf667cf3e,
        0x7cf167ceef7cec87cea07ce797ce527ce2c7ce057cddf7cdb87cd927cd6c7cd4,
        0x67cd207ccfa7ccd57ccaf7cc8a7cc657cc3f7cc1a7cbf67cbd17cbac7cb887cb,
        0x637cb3f7cb1b7caf77cad37caaf7ca8b7ca687ca447ca217c9fe7c9da7c9b77c,
        0x9957c9727c94f7c92c7c90a7c8e87c8c57c8a37c8817c85f7c83e7c81c7c7fa7,
        0xc7d97c7b77c7967c7757c7547c7337c7127c6f17c6d07c6b07c68f7c66f7c64f,
        0x7c62f7c60e7c5ee7c5cf7c5af7c58f7c5707c5507c5317c5117c4f27c4d37c4b,
        0x47c4957c4767c4577c4397c41a7c3fc7c3dd7c3bf7c3a17c3837c3657c3477c3,
        0x297c30b7c2ee7c2d07c2b37c2957c2787c25b7c23e7c2217c2047c1e77c1ca7c,
        0x1ad7c1917c1747c1587c13b7c11f7c1037c0e77c0cb7c0af7c0937c0777c05b7,
        0xc0407c0247c0097bfed7bfd27bfb77bf9b7bf807bf657bf4a7bf307bf157befa,
        0x7bee07bec57beab7be907be767be5c7be417be277be0d7bdf37bdda7bdc07bda,
        0x67bd8c7bd737bd597bd407bd277bd0d7bcf47bcdb7bcc27bca97bc907bc777bc,
        0x5e7bc467bc2d7bc147bbfc7bbe47bbcb7bbb37bb9b7bb827bb6a7bb527bb3a7b,
        0xb237bb0b7baf37badb7bac47baac7ba957ba7d7ba667ba4f7ba377ba207ba097,
        0xb9f27b9db7b9c47b9ad7b9977b9807b9697b9537b93c7b9267b90f7b8f97b8e3,
        0x7b8cc7b8b67b8a07b88a7b8747b85e7b8487b8337b81d7b8077b7f27b7dc7b7c,
        0x77b7b17b79c7b7877b7717b75c7b7477b7327b71d7b7087b6f37b6de7b6ca7b6,
        0xb57b6a07b68c7b6777b6637b64e7b63a7b6267b6117b5fd7b5e97b5d57b5c17b,
        0x5ad7b5997b5857b5717b55e7b54a7b5367b5237b50f7b4fc7b4e87b4d57b4c17,
        0xb4ae7b49b7b4887b4757b4627b44f7b43c7b4297b4167b4037b3f17b3de7b3cb,
        0x7b3b97b3a67b3947b3817b36f7b35d7b34a7b3387b3267b3147b3027b2f07b2d,
        0xe7b2cc7b2ba7b2a87b2977b2857b2737b2627b2507b23f7b22d7b21c7b20b7b1,
        0xf97b1e87b1d77b1c67b1b57b1a37b1927b1827b1717b1607b14f7b13e7b12d7b,
        0x11d7b10c7b0fc7b0eb7b0db7b0ca7b0ba7b0aa7b0997b0897b0797b0697b0597,
        0xb0497b0397b0297b0197b0097aff97afe97afda7afca7afba7afab7af9b7af8c,
        0x7af7c7af6d7af5d7af4e7af3f7af307af217af117af027aef37aee47aed57aec,
        0x67aeb87aea97ae9a7ae8b7ae7d7ae6e7ae5f7ae517ae427ae347ae257ae177ae,
        0x097adfb7adec7adde7add07adc27adb47ada67ad987ad8a7ad7c7ad6e7ad607a,
        0xd537ad457ad377ad2a7ad1c7ad0e7ad017acf37ace67acd97accb7acbe7acb17,
        0xaca47ac967ac897ac7c7ac6f7ac627ac557ac487ac3b7ac2f7ac227ac157ac08,
        0x7abfc7abef7abe37abd67abc97abbd7abb17aba47ab987ab8c7ab7f7ab737ab6,
        0x77ab5b7ab4f7ab437ab377ab2b7ab1f7ab137ab077aafb7aaf07aae47aad87aa,
        0xcd7aac17aab57aaaa7aa9e7aa937aa887aa7c7aa717aa667aa5a7aa4f7aa447a,
        0xa397aa2e7aa237aa187aa0d7aa027a9f77a9ec7a9e17a9d77a9cc7a9c17a9b67,
        0xa9ac7a9a17a9977a98c7a9827a9777a96d7a9637a9587a94e7a9447a93a7a930,
        0x7a9267a91b7a9117a9077a8fd7a8f47a8ea7a8e07a8d67a8cc7a8c37a8b97a8a,
        0xf7a8a67a89c7a8937a8897a8807a8767a86d7a8647a85a7a8517a8487a83f7a8,
        0x367a82c7a8237a81a7a8117a8087a8007a7f77a7ee7a7e57a7dc7a7d47a7cb7a,
        0x7c27a7ba7a7b17a7a97a7a07a7987a78f7a7877a77f7a7767a76e7a7667a75e7,
        0xa7557a74d7a7457a73d7a7357a72d7a7257a71e7a7167a70e7a7067a6fe7a6f7,
        0x7a6ef7a6e77a6e07a6d87a6d17a6c97a6c27a6bb7a6b37a6ac7a6a57a69d7a69,
        0x67a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6507a64a7a6437a6,
        0x3c7a6357a62f7a6287a6227a61b7a6157a60e7a6087a6017a5fb7a5f57a5ef7a,
        0x5e87a5e27a5dc7a5d67a5d07a5ca7a5c47a5be7a5b87a5b27a5ac7a5a77a5a17,
        0xa59b7a5957a5907a58a7a5857a57f7a57a7a5747a56f7a5697a5647a55f7a559,
        0x7a5547a54f7a54a7a5457a5407a53b7a5367a5317a52c7a5277a5227a51d7a51,
        0x97a5147a50f7a50a7a5067a5017a4fd7a4f87a4f47a4ef7a4eb7a4e77a4e27a4,
        0xde7a4da7a4d67a4d27a4ce7a4c97a4c57a4c17a4be7a4ba7a4b67a4b27a4ae7a,
        0x4aa7a4a77a4a37a49f7a49c7a4987a4957a4917a48e7a48a7a4877a4847a4807,
        0xa47d7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45c7a45a,
        0x7a4577a4547a4527a44f7a44c7a44a7a4477a4457a4437a4407a43e7a43c7a43,
        0x97a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 237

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
        checkHeight grid (reachTick 201 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P237
