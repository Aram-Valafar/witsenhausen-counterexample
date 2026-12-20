import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P235

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082bfe82bf782beb82bdb82bc782bae82b9182b7082b4a82b2082af282ac,
        0x082a8a82a5182a13829d28298e82946828fb828ad8285c82808827b282758826,
        0xfc8269e8263e825db8257682510824a78243d823d182364822f5822858221482,
        0x1a28212f820ba8204581fcf81f5881ee181e6981df181d7881cff81c8581c0b8,
        0x1b9181b1781a9d81a22819a88192d818b381839817be81745816cb81651815d8,
        0x8155e814e68146d813f58137d813058128e81217811a18112b810b68104180fc,
        0xc80f5880ee580e7280dff80d8d80d1b80caa80c3a80bca80b5a80aeb80a7d80a,
        0x0f809a280935808c98085d807f2807888071e806b48064c805e38057b8051480,
        0x4ad80447803e28037d80318802b480251801ee8018c8012a800c980068800087,
        0xffa87ff497feea7fe8c7fe2e7fdd17fd757fd187fcbd7fc627fc077fbad7fb53,
        0x7fafa7faa17fa497f9f17f99a7f9437f8ed7f8977f8427f7ed7f7987f7447f6f,
        0x07f69d7f64b7f5f87f5a67f5557f5047f4b37f4637f4137f3c47f3757f3267f2,
        0xd87f28a7f23d7f1f07f1a37f1577f10b7f0c07f0757f02a7efe07ef967ef4c7e,
        0xf037eeba7ee727ee2a7ede27ed9a7ed537ed0d7ecc67ec807ec3a7ebf57ebb07,
        0xeb6b7eb277eae37ea9f7ea5c7ea187e9d67e9937e9517e90f7e8cd7e88c7e84b,
        0x7e80a7e7ca7e78a7e74a7e70b7e6cb7e68c7e64e7e60f7e5d17e5947e5567e51,
        0x97e4dc7e49f7e4627e4267e3ea7e3af7e3737e3387e2fd7e2c37e2887e24e7e2,
        0x147e1da7e1a17e1687e12f7e0f67e0be7e0867e04e7e0167dfde7dfa77df707d,
        0xf397df027decc7de967de607de2a7ddf57ddbf7dd8a7dd567dd217dced7dcb87,
        0xdc847dc507dc1d7dbe97dbb67db837db507db1e7daeb7dab97da877da557da24,
        0x7d9f27d9c17d9907d95f7d92f7d8fe7d8ce7d89e7d86e7d83e7d80e7d7df7d7b,
        0x07d7817d7527d7237d6f57d6c67d6987d66a7d63c7d60f7d5e17d5b47d5877d5,
        0x5a7d52d7d5007d4d37d4a77d47b7d44f7d4237d3f77d3cc7d3a07d3757d34a7d,
        0x31f7d2f47d2c97d29f7d2757d24a7d2207d1f67d1cd7d1a37d17a7d1507d1277,
        0xd0fe7d0d57d0ac7d0847d05b7d0337d00b7cfe37cfbb7cf937cf6b7cf447cf1c,
        0x7cef57cece7cea77ce807ce597ce337ce0c7cde67cdbf7cd997cd737cd4d7cd2,
        0x87cd027ccdd7ccb77cc927cc6d7cc487cc237cbfe7cbda7cbb57cb917cb6c7cb,
        0x487cb247cb007cadc7cab97ca957ca727ca4e7ca2b7ca087c9e57c9c27c99f7c,
        0x97c7c95a7c9377c9157c8f37c8d17c8af7c88d7c86b7c8497c8277c8067c7e47,
        0xc7c37c7a27c7817c7607c73f7c71e7c6fd7c6dd7c6bc7c69c7c67c7c65b7c63b,
        0x7c61b7c5fb7c5dc7c5bc7c59c7c57d7c55d7c53e7c51f7c5007c4e07c4c27c4a,
        0x37c4847c4657c4477c4287c40a7c3eb7c3cd7c3af7c3917c3737c3557c3377c3,
        0x1a7c2fc7c2de7c2c17c2a47c2867c2697c24c7c22f7c2127c1f57c1d97c1bc7c,
        0x19f7c1837c1677c14a7c12e7c1127c0f67c0da7c0be7c0a27c0867c06a7c04f7,
        0xc0337c0187bffd7bfe17bfc67bfab7bf907bf757bf5a7bf3f7bf247bf0a7beef,
        0x7bed57beba7bea07be867be6b7be517be377be1d7be037bde97bdd07bdb67bd9,
        0xc7bd837bd697bd507bd377bd1d7bd047bceb7bcd27bcb97bca07bc877bc6f7bc,
        0x567bc3d7bc257bc0c7bbf47bbdb7bbc37bbab7bb937bb7b7bb637bb4b7bb337b,
        0xb1b7bb037baec7bad47babc7baa57ba8e7ba767ba5f7ba487ba317ba197ba027,
        0xb9eb7b9d57b9be7b9a77b9907b97a7b9637b94d7b9367b9207b9097b8f37b8dd,
        0x7b8c77b8b17b89b7b8857b86f7b8597b8437b82d7b8187b8027b7ed7b7d77b7c,
        0x27b7ac7b7977b7827b76d7b7587b7437b72e7b7197b7047b6ef7b6da7b6c57b6,
        0xb17b69c7b6887b6737b65f7b64a7b6367b6227b60e7b5f97b5e57b5d17b5bd7b,
        0x5a97b5957b5827b56e7b55a7b5477b5337b51f7b50c7b4f97b4e57b4d27b4bf7,
        0xb4ab7b4987b4857b4727b45f7b44c7b4397b4267b4147b4017b3ee7b3dc7b3c9,
        0x7b3b67b3a47b3927b37f7b36d7b35b7b3487b3367b3247b3127b3007b2ee7b2d,
        0xc7b2ca7b2b87b2a77b2957b2837b2727b2607b24f7b23d7b22c7b21a7b2097b1,
        0xf87b1e77b1d67b1c47b1b37b1a27b1917b1807b1707b15f7b14e7b13d7b12d7b,
        0x11c7b10b7b0fb7b0ea7b0da7b0c97b0b97b0a97b0997b0887b0787b0687b0587,
        0xb0487b0387b0287b0187b0087aff97afe97afd97afca7afba7afaa7af9b7af8b,
        0x7af7c7af6d7af5d7af4e7af3f7af307af217af117af027aef37aee47aed57aec,
        0x77aeb87aea97ae9a7ae8c7ae7d7ae6e7ae607ae517ae437ae347ae267ae187ae,
        0x097adfb7aded7addf7add07adc27adb47ada67ad987ad8b7ad7d7ad6f7ad617a,
        0xd537ad467ad387ad2a7ad1d7ad0f7ad027acf47ace77acda7accc7acbf7acb27,
        0xaca57ac977ac8a7ac7d7ac707ac637ac567ac497ac3d7ac307ac237ac167ac0a,
        0x7abfd7abf07abe47abd77abcb7abbe7abb27aba67ab997ab8d7ab817ab747ab6,
        0x87ab5c7ab507ab447ab387ab2c7ab207ab147ab097aafd7aaf17aae57aada7aa,
        0xce7aac27aab77aaab7aaa07aa947aa897aa7e7aa727aa677aa5c7aa517aa467a,
        0xa3a7aa2f7aa247aa197aa0e7aa047a9f97a9ee7a9e37a9d87a9ce7a9c37a9b87,
        0xa9ae7a9a37a9997a98e7a9847a9797a96f7a9657a95a7a9507a9467a93c7a931,
        0x7a9277a91d7a9137a9097a8ff7a8f57a8ec7a8e27a8d87a8ce7a8c57a8bb7a8b,
        0x17a8a87a89e7a8957a88b7a8827a8787a86f7a8667a85c7a8537a84a7a8417a8,
        0x387a82e7a8257a81c7a8137a80b7a8027a7f97a7f07a7e77a7de7a7d67a7cd7a,
        0x7c47a7bc7a7b37a7ab7a7a27a79a7a7917a7897a7817a7787a7707a7687a7607,
        0xa7587a74f7a7477a73f7a7377a72f7a7277a7207a7187a7107a7087a7007a6f9,
        0x7a6f17a6ea7a6e27a6da7a6d37a6cb7a6c47a6bd7a6b57a6ae7a6a77a69f7a69,
        0x87a6917a68a7a6837a67c7a6757a66e7a6677a6607a6597a6527a64c7a6457a6,
        0x3e7a6377a6317a62a7a6247a61d7a6177a6107a60a7a6037a5fd7a5f77a5f17a,
        0x5ea7a5e47a5de7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5ae7a5a87a5a37,
        0xa59d7a5977a5927a58c7a5867a5817a57b7a5767a5717a56b7a5667a5617a55b,
        0x7a5567a5517a54c7a5477a5417a53c7a5377a5327a52e7a5297a5247a51f7a51,
        0xa7a5167a5117a50c7a5087a5037a4fe7a4fa7a4f57a4f17a4ed7a4e87a4e47a4,
        0xe07a4dc7a4d77a4d37a4cf7a4cb7a4c77a4c37a4bf7a4bb7a4b77a4b37a4b07a,
        0x4ac7a4a87a4a47a4a17a49d7a49a7a4967a4937a48f7a48c7a4887a4857a4827,
        0xa47f7a47b7a4787a4757a4727a46f7a46c7a4697a4667a4637a4607a45e7a45b,
        0x7a4587a4557a4537a4507a44e7a44b7a4497a4467a4447a4417a43f7a43d7a43,
        0xa7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4257a4237a4,
        0x217a41f7a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82bff82bfa82bf182be382bd182bbb82ba082b8082b5d82b3582b0982ad982aa,
        0x582a6d82a32829f3829b08296a82921828d48288482832827dd827858272a826,
        0xcd8266e8260c825a982543824db82472824078239a8232c822bd8224d821db82,
        0x168820f48207f8200a81f9381f1c81ea581e2d81db481d3b81cc281c4881bce8,
        0x1b5481ada81a5f819e58196a818f081876817fb81781817078168e816148159b,
        0x81522814a981431813b981341812ca81253811dc81166810f08107b8100680f9,
        0x280f1e80eab80e3880dc680d5480ce380c7280c0280b9280b2380ab480a46809,
        0xd88096b808ff8089380828807bd80753806e98068080617805af80548804e180,
        0x47a80414803af8034a802e6802828021f801bd8015b800f980098800387ffd87,
        0xff787ff197febb7fe5d7fe007fda37fd467fcea7fc8f7fc347fbda7fb807fb27,
        0x7face7fa757fa1d7f9c67f96f7f9187f8c27f86c7f8177f7c27f76e7f71a7f6c,
        0x77f6747f6217f5cf7f57d7f52c7f4db7f48b7f43b7f3eb7f39c7f34d7f2ff7f2,
        0xb17f2647f2167f1ca7f17d7f1317f0e67f09a7f04f7f0057efbb7ef717ef287e,
        0xedf7ee967ee4e7ee067edbe7ed777ed307ece97eca37ec5d7ec187ebd27eb8e7,
        0xeb497eb057eac17ea7d7ea3a7e9f77e9b47e9727e9307e8ee7e8ad7e86c7e82b,
        0x7e7ea7e7aa7e76a7e72a7e6eb7e6ac7e66d7e62f7e5f07e5b27e5757e5377e4f,
        0xa7e4bd7e4817e4447e4087e3cc7e3917e3567e31b7e2e07e2a57e26b7e2317e1,
        0xf77e1be7e1847e14b7e1127e0da7e0a27e0697e0327dffa7dfc37df8b7df547d,
        0xf1e7dee77deb17de7b7de457de0f7ddda7dda57dd707dd3b7dd077dcd27dc9e7,
        0xdc6a7dc377dc037dbd07db9d7db6a7db377db057dad27daa07da6e7da3d7da0b,
        0x7d9da7d9a97d9787d9477d9167d8e67d8b67d8867d8567d8267d7f77d7c77d79,
        0x87d7697d73a7d70c7d6dd7d6af7d6817d6537d6257d5f87d5ca7d59d7d5707d5,
        0x437d5167d4ea7d4bd7d4917d4657d4397d40d7d3e17d3b67d38b7d35f7d3347d,
        0x3097d2df7d2b47d28a7d25f7d2357d20b7d1e27d1b87d18e7d1657d13c7d1127,
        0xd0e97d0c17d0987d06f7d0477d01f7cff77cfcf7cfa77cf7f7cf577cf307cf09,
        0x7cee17ceba7ce937ce6d7ce467ce1f7cdf97cdd37cdac7cd867cd607cd3b7cd1,
        0x57ccef7ccca7cca57cc7f7cc5a7cc357cc117cbec7cbc77cba37cb7f7cb5a7cb,
        0x367cb127caee7cacb7caa77ca837ca607ca3d7ca1a7c9f67c9d37c9b17c98e7c,
        0x96b7c9497c9267c9047c8e27c8c07c89e7c87c7c85a7c8387c8177c7f57c7d47,
        0xc7b37c7917c7707c74f7c72f7c70e7c6ed7c6cd7c6ac7c68c7c66c7c64b7c62b,
        0x7c60b7c5eb7c5cc7c5ac7c58c7c56d7c54e7c52e7c50f7c4f07c4d17c4b27c49,
        0x37c4757c4567c4377c4197c3fb7c3dc7c3be7c3a07c3827c3647c3467c3287c3,
        0x0b7c2ed7c2d07c2b27c2957c2787c25b7c23e7c2217c2047c1e77c1ca7c1ae7c,
        0x1917c1757c1587c13c7c1207c1047c0e87c0cc7c0b07c0947c0787c05d7c0417,
        0xc0267c00a7bfef7bfd47bfb87bf9d7bf827bf677bf4d7bf327bf177befc7bee2,
        0x7bec77bead7be937be797be5e7be447be2a7be107bdf67bddd7bdc37bda97bd9,
        0x07bd767bd5d7bd437bd2a7bd117bcf87bcdf7bcc67bcad7bc947bc7b7bc627bc,
        0x4a7bc317bc187bc007bbe87bbcf7bbb77bb9f7bb877bb6f7bb577bb3f7bb277b,
        0xb0f7baf77bae07bac87bab17ba997ba827ba6b7ba537ba3c7ba257ba0e7b9f77,
        0xb9e07b9c97b9b27b99c7b9857b96e7b9587b9417b92b7b9157b8fe7b8e87b8d2,
        0x7b8bc7b8a67b8907b87a7b8647b84e7b8387b8237b80d7b7f77b7e27b7cc7b7b,
        0x77b7a27b78d7b7777b7627b74d7b7387b7237b70e7b6f97b6e47b6d07b6bb7b6,
        0xa67b6927b67d7b6697b6547b6407b62c7b6187b6037b5ef7b5db7b5c77b5b37b,
        0x59f7b58c7b5787b5647b5507b53d7b5297b5167b5027b4ef7b4dc7b4c87b4b57,
        0xb4a27b48f7b47c7b4697b4567b4437b4307b41d7b40a7b3f87b3e57b3d27b3c0,
        0x7b3ad7b39b7b3887b3767b3647b3517b33f7b32d7b31b7b3097b2f77b2e57b2d,
        0x37b2c17b2b07b29e7b28c7b27b7b2697b2577b2467b2357b2237b2127b2017b1,
        0xef7b1de7b1cd7b1bc7b1ab7b19a7b1897b1787b1677b1567b1467b1357b1247b,
        0x1147b1037b0f37b0e27b0d27b0c17b0b17b0a17b0907b0807b0707b0607b0507,
        0xb0407b0307b0207b0107b0017aff17afe17afd17afc27afb27afa37af937af84,
        0x7af747af657af567af467af377af287af197af0a7aefb7aeec7aedd7aece7aeb,
        0xf7aeb07aea27ae937ae847ae767ae677ae587ae4a7ae3c7ae2d7ae1f7ae107ae,
        0x027adf47ade67add87adc97adbb7adad7ad9f7ad917ad847ad767ad687ad5a7a,
        0xd4c7ad3f7ad317ad247ad167ad087acfb7acee7ace07acd37acc67acb87acab7,
        0xac9e7ac917ac847ac777ac6a7ac5d7ac507ac437ac367ac297ac1d7ac107ac03,
        0x7abf77abea7abdd7abd17abc57abb87abac7ab9f7ab937ab877ab7b7ab6e7ab6,
        0x27ab567ab4a7ab3e7ab327ab267ab1a7ab0e7ab037aaf77aaeb7aadf7aad47aa,
        0xc87aabd7aab17aaa67aa9a7aa8f7aa837aa787aa6d7aa627aa567aa4b7aa407a,
        0xa357aa2a7aa1f7aa147aa097a9fe7a9f37a9e87a9de7a9d37a9c87a9be7a9b37,
        0xa9a87a99e7a9937a9897a97e7a9747a96a7a95f7a9557a94b7a9417a9377a92c,
        0x7a9227a9187a90e7a9047a8fa7a8f17a8e77a8dd7a8d37a8c97a8c07a8b67a8a,
        0xc7a8a37a8997a8907a8867a87d7a8747a86a7a8617a8587a84e7a8457a83c7a8,
        0x337a82a7a8217a8187a80f7a8067a7fd7a7f47a7ec7a7e37a7da7a7d17a7c97a,
        0x7c07a7b77a7af7a7a67a79e7a7967a78d7a7857a77c7a7747a76c7a7647a75c7,
        0xa7537a74b7a7437a73b7a7337a72b7a7247a71c7a7147a70c7a7047a6fd7a6f5,
        0x7a6ed7a6e67a6de7a6d77a6cf7a6c87a6c07a6b97a6b27a6aa7a6a37a69c7a69,
        0x57a68e7a6867a67f7a6787a6717a66a7a6637a65d7a6567a64f7a6487a6417a6,
        0x3b7a6347a62d7a6277a6207a61a7a6137a60d7a6077a6007a5fa7a5f47a5ed7a,
        0x5e77a5e17a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ab7a5a67a5a07,
        0xa59a7a5947a58f7a5897a5847a57e7a5797a5737a56e7a5687a5637a55e7a559,
        0x7a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51d7a51,
        0x87a5137a50f7a50a7a5057a5017a4fc7a4f87a4f37a4ef7a4eb7a4e67a4e27a4,
        0xde7a4d97a4d57a4d17a4cd7a4c97a4c57a4c17a4bd7a4b97a4b57a4b27a4ae7a,
        0x4aa7a4a67a4a37a49f7a49b7a4987a4947a4917a48d7a48a7a4877a4837a4807,
        0xa47d7a47a7a4777a4747a4707a46d7a46a7a4687a4657a4627a45f7a45c7a459,
        0x7a4577a4547a4517a44f7a44c7a44a7a4477a4457a4427a4407a43e7a43c7a43,
        0x97a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4257a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 235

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
        checkHeight grid (reachTick 201 235) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 235 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 235 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P235
