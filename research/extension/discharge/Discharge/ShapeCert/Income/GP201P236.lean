import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffd82ff582fe882fd682fbe82fa182f7f82f5982f2d82efd82ec882e8,
        0xe82e5082e0e82dc882d7d82d2f82cdd82c8882c2e82bd282b7382b1182aac82a,
        0x44829da8296d828fe8288d8281a827a58272f826b78263e825c382547824ca82,
        0x44b823cc8234c822cb8224a821c882146820c38204081fbc81f3981eb581e318,
        0x1dad81d2981ca581c2181b9e81b1a81a9781a14819918190f8188d8180b8178a,
        0x817098168981609815898150a8148c8140e8139181314812988121c811a18112,
        0x7810ad8103380fbb80f4380ecb80e5480dde80d6980cf480c8080c0c80b9980b,
        0x2780ab580a44809d480964808f58088680818807ab8073e806d280667805fc80,
        0x59280529804c080458803f08038980322802bd80257801f38018f8012b800c88,
        0x0066800047ffa37ff427fee27fe837fe247fdc57fd677fd0a7fcad7fc517fbf5,
        0x7fb9a7fb3f7fae57fa8b7fa327f9d97f9817f9297f8d27f87b7f8257f7cf7f77,
        0xa7f7257f6d17f67d7f6297f5d67f5847f5317f4e07f48f7f43e7f3ed7f39e7f3,
        0x4e7f2ff7f2b07f2627f2147f1c77f17a7f12d7f0e17f0957f0497effe7efb47e,
        0xf697ef1f7eed67ee8d7ee447edfb7edb37ed6b7ed247ecdd7ec967ec507ec0a7,
        0xebc47eb7f7eb3a7eaf57eab17ea6d7ea2a7e9e67e9a37e9617e91e7e8dc7e89a,
        0x7e8597e8187e7d77e7967e7567e7167e6d77e6977e6587e6197e5db7e59d7e55,
        0xf7e5217e4e47e4a77e46a7e42d7e3f17e3b57e3797e33e7e3037e2c87e28d7e2,
        0x527e2187e1de7e1a57e16b7e1327e0f97e0c07e0887e04f7e0177dfe07dfa87d,
        0xf717df3a7df037decc7de967de607de2a7ddf47ddbf7dd897dd547dd1f7dceb7,
        0xdcb67dc827dc4e7dc1a7dbe77dbb37db807db4d7db1a7dae87dab67da837da51,
        0x7da207d9ee7d9bd7d98b7d95a7d92a7d8f97d8c87d8987d8687d8387d8087d7d,
        0x97d7aa7d77a7d74b7d71d7d6ee7d6bf7d6917d6637d6357d6077d5da7d5ac7d5,
        0x7f7d5527d5257d4f87d4cb7d49f7d4737d4477d41b7d3ef7d3c37d3987d36c7d,
        0x3417d3167d2eb7d2c07d2967d26b7d2417d2177d1ed7d1c37d1997d1707d1467,
        0xd11d7d0f47d0cb7d0a27d0797d0517d0287d0007cfd87cfb07cf887cf607cf39,
        0x7cf117ceea7cec37ce9c7ce757ce4e7ce277ce017cdda7cdb47cd8e7cd687cd4,
        0x27cd1c7ccf77ccd17ccac7cc867cc617cc3c7cc177cbf27cbce7cba97cb857cb,
        0x607cb3c7cb187caf47cad07caad7ca897ca657ca427ca1f7c9fc7c9d97c9b67c,
        0x9937c9707c94d7c92b7c9087c8e67c8c47c8a27c8807c85e7c83c7c81b7c7f97,
        0xc7d87c7b67c7957c7747c7537c7327c7117c6f07c6d07c6af7c68f7c66f7c64e,
        0x7c62e7c60e7c5ee7c5ce7c5af7c58f7c5707c5507c5317c5117c4f27c4d37c4b,
        0x47c4957c4777c4587c4397c41b7c3fc7c3de7c3c07c3a27c3847c3667c3487c3,
        0x2a7c30c7c2ef7c2d17c2b47c2967c2797c25c7c23f7c2227c2057c1e87c1cb7c,
        0x1af7c1927c1757c1597c13d7c1207c1047c0e87c0cc7c0b07c0947c0797c05d7,
        0xc0417c0267c00a7bfef7bfd47bfb97bf9d7bf827bf677bf4c7bf327bf177befc,
        0x7bee27bec77bead7be927be787be5e7be447be2a7be107bdf67bddc7bdc27bda,
        0x87bd8f7bd757bd5c7bd427bd297bd107bcf77bcde7bcc57bcac7bc937bc7a7bc,
        0x617bc487bc307bc177bbff7bbe67bbce7bbb67bb9d7bb857bb6d7bb557bb3d7b,
        0xb257bb0e7baf67bade7bac77baaf7ba987ba807ba697ba527ba3a7ba237ba0c7,
        0xb9f57b9de7b9c77b9b07b99a7b9837b96c7b9567b93f7b9297b9137b8fc7b8e6,
        0x7b8d07b8ba7b8a47b88e7b8787b8627b84c7b8367b8207b80b7b7f57b7e07b7c,
        0xa7b7b57b79f7b78a7b7757b7607b74b7b7367b7217b70c7b6f77b6e27b6cd7b6,
        0xb97b6a47b68f7b67b7b6667b6527b63e7b6297b6157b6017b5ed7b5d97b5c57b,
        0x5b17b59d7b5897b5757b5617b54e7b53a7b5267b5137b4ff7b4ec7b4d97b4c57,
        0xb4b27b49f7b48c7b4797b4667b4537b4407b42d7b41a7b4077b3f47b3e27b3cf,
        0x7b3bd7b3aa7b3987b3857b3737b3617b34e7b33c7b32a7b3187b3067b2f47b2e,
        0x27b2d07b2be7b2ac7b29b7b2897b2777b2667b2547b2437b2317b2207b20f7b1,
        0xfd7b1ec7b1db7b1ca7b1b97b1a87b1977b1867b1757b1647b1537b1427b1327b,
        0x1217b1107b1007b0ef7b0df7b0ce7b0be7b0ae7b09d7b08d7b07d7b06d7b05d7,
        0xb04d7b03d7b02d7b01d7b00d7affd7afed7afde7afce7afbe7afaf7af9f7af90,
        0x7af807af717af627af527af437af347af257af157af067aef77aee87aed97aec,
        0xb7aebc7aead7ae9e7ae8f7ae817ae727ae637ae557ae467ae387ae2a7ae1b7ae,
        0x0d7adff7adf07ade27add47adc67adb87adaa7ad9c7ad8e7ad807ad727ad647a,
        0xd577ad497ad3b7ad2e7ad207ad127ad057acf77acea7acdd7accf7acc27acb57,
        0xaca87ac9a7ac8d7ac807ac737ac667ac597ac4c7ac3f7ac337ac267ac197ac0c,
        0x7ac007abf37abe67abda7abcd7abc17abb57aba87ab9c7ab907ab837ab777ab6,
        0xb7ab5f7ab537ab477ab3b7ab2f7ab237ab177ab0b7aaff7aaf37aae87aadc7aa,
        0xd07aac57aab97aaae7aaa27aa977aa8b7aa807aa757aa697aa5e7aa537aa487a,
        0xa3d7aa317aa267aa1b7aa107aa067a9fb7a9f07a9e57a9da7a9cf7a9c57a9ba7,
        0xa9b07a9a57a99a7a9907a9857a97b7a9717a9667a95c7a9527a9487a93d7a933,
        0x7a9297a91f7a9157a90b7a9017a8f77a8ed7a8e37a8da7a8d07a8c67a8bc7a8b,
        0x37a8a97a8a07a8967a88d7a8837a87a7a8707a8677a85e7a8557a84b7a8427a8,
        0x397a8307a8277a81e7a8157a80c7a8037a7fa7a7f17a7e87a7e07a7d77a7ce7a,
        0x7c67a7bd7a7b47a7ac7a7a37a79b7a7927a78a7a7827a7797a7717a7697a7617,
        0xa7597a7507a7487a7407a7387a7307a7287a7217a7197a7117a7097a7017a6fa,
        0x7a6f27a6ea7a6e37a6db7a6d47a6cc7a6c57a6bd7a6b67a6af7a6a87a6a07a69,
        0x97a6927a68b7a6847a67d7a6767a66f7a6687a6617a65a7a6537a64c7a6467a6,
        0x3f7a6387a6317a62b7a6247a61e7a6177a6117a60a7a6047a5fe7a5f77a5f17a,
        0x5eb7a5e57a5df7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b57a5af7a5a97a5a37,
        0xa59d7a5987a5927a58c7a5877a5817a57c7a5767a5717a56c7a5667a5617a55c,
        0x7a5567a5517a54c7a5477a5427a53d7a5387a5337a52e7a5297a5247a51f7a51,
        0xb7a5167a5117a50d7a5087a5037a4ff7a4fa7a4f67a4f17a4ed7a4e97a4e47a4,
        0xe07a4dc7a4d87a4d37a4cf7a4cb7a4c77a4c37a4bf7a4bb7a4b77a4b47a4b07a,
        0x4ac7a4a87a4a57a4a17a49d7a49a7a4967a4937a48f7a48c7a4897a4857a4827,
        0xa47f7a47c7a4787a4757a4727a46f7a46c7a4697a4667a4637a4607a45e7a45b,
        0x7a4587a4557a4537a4507a44e7a44b7a4497a4467a4447a4417a43f7a43d7a43,
        0xb7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82fff82ff982fef82fdf82fca82fb082f9082f6c82f4382f1582ee282eab82e6,
        0xf82e2f82deb82da282d5682d0682cb282c5b82c0082ba382b4282ade82a7882a,
        0x0f829a382935828c582853827e08276a826f38267a8260082584825088248a82,
        0x40b8238c8230c8228a8220982187821048208181ffe81f7a81ef781e7381def8,
        0x1d6b81ce781c6381bdf81b5c81ad881a55819d281950818ce8184c817ca81749,
        0x816c981649815c98154a814cb8144d813cf81352812d68125a811de81164810e,
        0x98107080ff780f7e80f0780e9080e1980da380d2e80cba80c4680bd280b6080a,
        0xee80a7c80a0c8099b8092c808bd8084f807e180775807088069d80632805c780,
        0x55d804f48048c80424803bc80355802ef8028a80225801c08015d800f9800978,
        0x00357ffd37ff727ff127feb27fe537fdf47fd967fd387fcdb7fc7f7fc237fbc7,
        0x7fb6c7fb127fab87fa5e7fa057f9ad7f9557f8fd7f8a67f8507f7fa7f7a47f74,
        0xf7f6fb7f6a77f6537f6007f5ad7f55a7f5097f4b77f4667f4167f3c57f3767f3,
        0x267f2d77f2897f23b7f1ed7f1a07f1537f1077f0bb7f06f7f0247efd97ef8e7e,
        0xf447eefa7eeb17ee687ee1f7edd77ed8f7ed487ed007ecba7ec737ec2d7ebe77,
        0xeba27eb5d7eb187ead37ea8f7ea4b7ea087e9c57e9827e93f7e8fd7e8bb7e87a,
        0x7e8387e7f77e7b77e7767e7367e6f67e6b77e6787e6397e5fa7e5bc7e57e7e54,
        0x07e5027e4c57e4887e44b7e40f7e3d37e3977e35b7e3207e2e57e2aa7e2707e2,
        0x357e1fb7e1c17e1887e14e7e1157e0dc7e0a47e06c7e0337dffc7dfc47df8c7d,
        0xf557df1e7dee87deb17de7b7de457de0f7ddd97dda47dd6f7dd3a7dd057dcd07,
        0xdc9c7dc687dc347dc007dbcd7db9a7db677db347db017dacf7da9c7da6a7da38,
        0x7da077d9d57d9a47d9737d9427d9117d8e17d8b07d8807d8507d8207d7f17d7c,
        0x17d7927d7637d7347d7057d6d77d6a87d67a7d64c7d61e7d5f07d5c37d5967d5,
        0x687d53b7d50e7d4e27d4b57d4897d45d7d4317d4057d3d97d3ad7d3827d3577d,
        0x32b7d3007d2d67d2ab7d2807d2567d22c7d2027d1d87d1ae7d1857d15b7d1327,
        0xd1097d0df7d0b77d08e7d0657d03d7d0147cfec7cfc47cf9c7cf747cf4d7cf25,
        0x7cefe7ced67ceaf7ce887ce617ce3b7ce147cdee7cdc77cda17cd7b7cd557cd2,
        0xf7cd097cce47ccbe7cc997cc747cc4f7cc2a7cc057cbe07cbbb7cb977cb737cb,
        0x4e7cb2a7cb067cae27cabe7ca9b7ca777ca547ca307ca0d7c9ea7c9c77c9a47c,
        0x9817c95f7c93c7c91a7c8f77c8d57c8b37c8917c86f7c84d7c82b7c80a7c7e87,
        0xc7c77c7a67c7857c7637c7427c7227c7017c6e07c6c07c69f7c67f7c65e7c63e,
        0x7c61e7c5fe7c5de7c5bf7c59f7c57f7c5607c5407c5217c5027c4e37c4c47c4a,
        0x57c4867c4677c4497c42a7c40c7c3ed7c3cf7c3b17c3937c3757c3577c3397c3,
        0x1b7c2fd7c2e07c2c27c2a57c2887c26a7c24d7c2307c2137c1f67c1da7c1bd7c,
        0x1a07c1847c1677c14b7c12f7c1127c0f67c0da7c0be7c0a27c0867c06b7c04f7,
        0xc0347c0187bffd7bfe17bfc67bfab7bf907bf757bf5a7bf3f7bf247bf0a7beef,
        0x7bed47beba7bea07be857be6b7be517be377be1d7be037bde97bdcf7bdb57bd9,
        0xc7bd827bd697bd4f7bd367bd1c7bd037bcea7bcd17bcb87bc9f7bc867bc6d7bc,
        0x557bc3c7bc237bc0b7bbf27bbda7bbc27bbaa7bb917bb797bb617bb497bb317b,
        0xb1a7bb027baea7bad27babb7baa37ba8c7ba757ba5d7ba467ba2f7ba187ba017,
        0xb9ea7b9d37b9bc7b9a57b98e7b9787b9617b94b7b9347b91e7b9077b8f17b8db,
        0x7b8c57b8af7b8997b8837b86d7b8577b8417b82b7b8167b8007b7ea7b7d57b7b,
        0xf7b7aa7b7957b7807b76a7b7557b7407b72b7b7167b7017b6ec7b6d87b6c37b6,
        0xae7b69a7b6857b6717b65c7b6487b6337b61f7b60b7b5f77b5e37b5cf7b5bb7b,
        0x5a77b5937b57f7b56b7b5577b5447b5307b51d7b5097b4f67b4e27b4cf7b4bc7,
        0xb4a87b4957b4827b46f7b45c7b4497b4367b4237b4117b3fe7b3eb7b3d97b3c6,
        0x7b3b37b3a17b38e7b37c7b36a7b3577b3457b3337b3217b30f7b2fd7b2eb7b2d,
        0x97b2c77b2b57b2a47b2927b2807b26f7b25d7b24b7b23a7b2297b2177b2067b1,
        0xf57b1e37b1d27b1c17b1b07b19f7b18e7b17d7b16c7b15b7b14b7b13a7b1297b,
        0x1197b1087b0f77b0e77b0d67b0c67b0b67b0a57b0957b0857b0757b0657b0557,
        0xb0457b0357b0257b0157b0057aff57afe57afd67afc67afb77afa77af977af88,
        0x7af797af697af5a7af4b7af3b7af2c7af1d7af0e7aeff7aef07aee17aed27aec,
        0x37aeb47aea57ae977ae887ae797ae6b7ae5c7ae4e7ae3f7ae317ae227ae147ae,
        0x067adf77ade97addb7adcd7adbf7adb17ada37ad957ad877ad797ad6b7ad5d7a,
        0xd507ad427ad347ad277ad197ad0c7acfe7acf17ace37acd67acc97acbb7acae7,
        0xaca17ac947ac877ac7a7ac6d7ac607ac537ac467ac397ac2c7ac1f7ac137ac06,
        0x7abf97abed7abe07abd47abc77abbb7abae7aba27ab967ab897ab7d7ab717ab6,
        0x57ab597ab4d7ab417ab357ab297ab1d7ab117ab057aaf97aaee7aae27aad67aa,
        0xcb7aabf7aab37aaa87aa9c7aa917aa867aa7a7aa6f7aa647aa587aa4d7aa427a,
        0xa377aa2c7aa217aa167aa0b7aa007a9f57a9ea7a9e07a9d57a9ca7a9bf7a9b57,
        0xa9aa7a9a07a9957a98b7a9807a9767a96b7a9617a9577a94d7a9427a9387a92e,
        0x7a9247a91a7a9107a9067a8fc7a8f27a8e87a8df7a8d57a8cb7a8c17a8b87a8a,
        0xe7a8a47a89b7a8917a8887a87e7a8757a86c7a8627a8597a8507a8477a83e7a8,
        0x347a82b7a8227a8197a8107a8077a7fe7a7f67a7ed7a7e47a7db7a7d37a7ca7a,
        0x7c17a7b97a7b07a7a87a79f7a7977a78e7a7867a77e7a7757a76d7a7657a75d7,
        0xa7557a74c7a7447a73c7a7347a72c7a7257a71d7a7157a70d7a7057a6fe7a6f6,
        0x7a6ee7a6e77a6df7a6d87a6d07a6c97a6c17a6ba7a6b27a6ab7a6a47a69d7a69,
        0x57a68e7a6877a6807a6797a6727a66b7a6647a65d7a6567a6507a6497a6427a6,
        0x3b7a6357a62e7a6287a6217a61b7a6147a60e7a6077a6017a5fb7a5f47a5ee7a,
        0x5e87a5e27a5dc7a5d57a5cf7a5c97a5c37a5bd7a5b87a5b27a5ac7a5a67a5a07,
        0xa59b7a5957a58f7a58a7a5847a57f7a5797a5747a56e7a5697a5647a55e7a559,
        0x7a5547a54f7a54a7a5447a53f7a53a7a5357a5307a52b7a5277a5227a51d7a51,
        0x87a5147a50f7a50a7a5067a5017a4fd7a4f87a4f47a4ef7a4eb7a4e67a4e27a4,
        0xde7a4da7a4d67a4d17a4cd7a4c97a4c57a4c17a4bd7a4b97a4b67a4b27a4ae7a,
        0x4aa7a4a67a4a37a49f7a49c7a4987a4957a4917a48e7a48a7a4877a4847a4807,
        0xa47d7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45c7a459,
        0x7a4577a4547a4517a44f7a44c7a44a7a4477a4457a4437a4407a43e7a43c7a43,
        0x97a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 236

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
        checkHeight grid (reachTick 201 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P236
