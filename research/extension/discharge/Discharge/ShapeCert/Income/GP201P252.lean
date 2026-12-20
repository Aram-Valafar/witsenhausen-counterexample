import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086fe186f8686ef186e2686d2a86c0786abb86952867d08663a86493862e,
        0x58612e85f7385db585bf985a3f8588a856d98552c85387851e98505184ec084d,
        0x3684bb584a3a848c68475a845f4844968433f841ef840a583f6183e2483ced83,
        0xbbb83a8f83969838488372c8361683504833f7832ee831eb830eb82ff082ef98,
        0x2e0682d1782c2b82b4382a5f8297e828a1827c7826f08261c8254b8247d823b2,
        0x822ea8222482161820a181fe381f2881e6f81db981d0481c5281ba281af581a4,
        0x98199f818f881852817ae8170c8166c815ce8153181496813fd81365812cf812,
        0x3b811a8811178108780ff880f6b80ee080e5580dcd80d4580cbf80c3a80bb680,
        0xb3380ab280a32809b380935808b88083d807c280749806d080659805e28056d8,
        0x04f98048580413803a180331802c180252801e4801778010b8009f800357ffcb,
        0x7ff627fefa7fe937fe2c7fdc67fd617fcfd7fc997fc367fbd47fb737fb127fab,
        0x27fa527f9f47f9957f9387f8db7f87f7f8237f7c87f76e7f7147f6bb7f6627f6,
        0x0a7f5b37f55c7f5067f4b07f45a7f4067f3b27f35e7f30b7f2b87f2667f2147f,
        0x1c37f1727f1227f0d37f0837f0357efe67ef987ef4b7eefe7eeb27ee667ee1a7,
        0xedcf7ed847ed397ecf07eca67ec5d7ec147ebcc7eb847eb3c7eaf57eaae7ea68,
        0x7ea227e9dc7e9977e9527e90d7e8c97e8857e8427e7ff7e7bc7e7797e7377e6f,
        0x57e6b47e6737e6327e5f17e5b17e5717e5327e4f27e4b47e4757e4377e3f97e3,
        0xbb7e37d7e3407e3037e2c77e28a7e24f7e2137e1d77e19c7e1617e1277e0ec7e,
        0x0b27e0787e03f7e0057dfcc7df947df5b7df237deeb7deb37de7b7de447de0d7,
        0xddd67dda07dd697dd337dcfd7dcc87dc927dc5d7dc287dbf37dbbf7db8b7db57,
        0x7db237daef7dabc7da887da557da237d9f07d9be7d98c7d95a7d9287d8f67d8c,
        0x57d8947d8637d8327d8017d7d17d7a17d7717d7417d7117d6e27d6b37d6847d6,
        0x557d6267d5f87d5c97d59b7d56d7d53f7d5127d4e47d4b77d48a7d45d7d4307d,
        0x4047d3d77d3ab7d37f7d3537d3277d2fb7d2d07d2a57d2797d24f7d2247d1f97,
        0xd1cf7d1a47d17a7d1507d1267d0fc7d0d37d0a97d0807d0577d02e7d0057cfdc,
        0x7cfb47cf8b7cf637cf3b7cf137ceeb7cec37ce9c7ce747ce4d7ce267cdff7cdd,
        0x87cdb17cd8a7cd647cd3d7cd177ccf17cccb7cca57cc7f7cc5a7cc347cc0f7cb,
        0xea7cbc57cba07cb7b7cb567cb327cb0d7cae97cac47caa07ca7c7ca587ca357c,
        0xa117c9ee7c9ca7c9a77c9847c9617c93e7c91b7c8f87c8d57c8b37c8917c86e7,
        0xc84c7c82a7c8087c7e67c7c47c7a37c7817c7607c73f7c71d7c6fc7c6db7c6ba,
        0x7c69a7c6797c6587c6387c6177c5f77c5d77c5b77c5977c5777c5577c5387c51,
        0x87c4f97c4d97c4ba7c49b7c47c7c45d7c43e7c41f7c4007c3e17c3c37c3a57c3,
        0x867c3687c34a7c32c7c30e7c2f07c2d27c2b47c2977c2797c25c7c23e7c2217c,
        0x2047c1e77c1ca7c1ad7c1907c1737c1577c13a7c11e7c1017c0e57c0c97c0ac7,
        0xc0907c0747c0597c03d7c0217c0057bfea7bfce7bfb37bf977bf7c7bf617bf46,
        0x7bf2b7bf107bef57beda7bec07bea57be8a7be707be567be3b7be217be077bde,
        0xd7bdd37bdb97bd9f7bd857bd6c7bd527bd387bd1f7bd057bcec7bcd37bcba7bc,
        0xa07bc877bc6e7bc567bc3d7bc247bc0b7bbf37bbda7bbc27bba97bb917bb787b,
        0xb607bb487bb307bb187bb007bae87bad07bab97baa17ba897ba727ba5a7ba437,
        0xba2c7ba147b9fd7b9e67b9cf7b9b87b9a17b98a7b9737b95d7b9467b92f7b919,
        0x7b9027b8ec7b8d67b8bf7b8a97b8937b87d7b8677b8517b83b7b8257b80f7b7f,
        0x97b7e47b7ce7b7b97b7a37b78e7b7787b7637b74e7b7397b7237b70e7b6f97b6,
        0xe47b6d07b6bb7b6a67b6917b67d7b6687b6537b63f7b62a7b6167b6027b5ee7b,
        0x5d97b5c57b5b17b59d7b5897b5757b5617b54d7b53a7b5267b5127b4ff7b4eb7,
        0xb4d87b4c47b4b17b49e7b48a7b4777b4647b4517b43e7b42b7b4187b4057b3f2,
        0x7b3e07b3cd7b3ba7b3a87b3957b3837b3707b35e7b34b7b3397b3277b3157b30,
        0x37b2f07b2de7b2cc7b2ba7b2a97b2977b2857b2737b2627b2507b23e7b22d7b2,
        0x1b7b20a7b1f97b1e77b1d67b1c57b1b47b1a27b1917b1807b16f7b15e7b14e7b,
        0x13d7b12c7b11b7b10b7b0fa7b0e97b0d97b0c87b0b87b0a77b0977b0877b0777,
        0xb0667b0567b0467b0367b0267b0167b0067aff67afe67afd77afc77afb77afa8,
        0x7af987af897af797af6a7af5a7af4b7af3b7af2c7af1d7af0e7aeff7aef07aee,
        0x17aed27aec37aeb47aea57ae967ae877ae797ae6a7ae5b7ae4d7ae3e7ae307ae,
        0x217ae137ae047adf67ade87add97adcb7adbd7adaf7ada17ad937ad857ad777a,
        0xd697ad5b7ad4e7ad407ad327ad247ad177ad097acfc7acee7ace17acd37acc67,
        0xacb97acab7ac9e7ac917ac847ac777ac6a7ac5d7ac507ac437ac367ac297ac1c,
        0x7ac0f7ac037abf67abe97abdd7abd07abc37abb77abab7ab9e7ab927ab857ab7,
        0x97ab6d7ab617ab557ab487ab3c7ab307ab247ab187ab0d7ab017aaf57aae97aa,
        0xdd7aad27aac67aaba7aaaf7aaa37aa987aa8c7aa817aa757aa6a7aa5f7aa547a,
        0xa487aa3d7aa327aa277aa1c7aa117aa067a9fb7a9f07a9e57a9da7a9d07a9c57,
        0xa9ba7a9af7a9a57a99a7a9907a9857a97b7a9707a9667a95c7a9517a9477a93d,
        0x7a9337a9297a91e7a9147a90a7a9007a8f67a8ec7a8e37a8d97a8cf7a8c57a8b,
        0xb7a8b27a8a87a89f7a8957a88b7a8827a8797a86f7a8667a85c7a8537a84a7a8,
        0x417a8387a82e7a8257a81c7a8137a80a7a8017a7f87a7f07a7e77a7de7a7d57a,
        0x7cc7a7c47a7bb7a7b37a7aa7a7a17a7997a7917a7887a7807a7777a76f7a7677,
        0xa75f7a7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70f7a7077a6ff,
        0x7a6f77a6f07a6e87a6e07a6d97a6d17a6ca7a6c27a6bb7a6b47a6ac7a6a57a69,
        0xe7a6967a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6507a64a7a6,
        0x437a63c7a6357a62f7a6287a6227a61b7a6147a60e7a6087a6017a5fb7a5f57a,
        0x5ee7a5e87a5e27a5dc7a5d67a5d07a5ca7a5c37a5be7a5b87a5b27a5ac7a5a67,
        0xa5a07a59b7a5957a58f7a58a7a5847a57e7a5797a5747a56e7a5697a5637a55e,
        0x7a5597a5547a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xd7a5187a5137a50e7a50a7a5057a5007a4fc7a4f77a4f37a4ef7a4ea7a4e67a4,
        0xe27a4dd7a4d97a4d57a4d17a4cd7a4c97a4c57a4c17a4bd7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a48a7a4867a4837,
        0xa4807a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4377a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ff186fb486f3b86e8b86da786c9786b5f86a048688f8670286563863b98620,
        0x68604d85e9085cd385b1985961857ae855ff85456852b58511a84f8584df884c,
        0x7384af48497d8480d846a584543843e984295841488400183ec083d8683c5283,
        0xb23839fa838d7837b88369f8358c8347c833718326c8316a8306d82f7382e7e8,
        0x2d8d82ca082bb682ad0829ee8290f828338275a82685825b3824e3824178234d,
        0x82286821c2821018204281f8581ecb81e1381d5e81cab81bfa81b4b81a9e819f,
        0x48194b818a4818008175d816bc8161c8157f814e381449813b18131a81285811,
        0xf18115f810ce8103f80fb180f2580e9a80e1180d8880d0280c7c80bf780b7480,
        0xaf280a72809f280974808f68087a807ff807858070c806948061d805a7805338,
        0x04bf8044c803da80369802f9802898021b801ad80141800d58006a800007ff96,
        0x7ff2e7fec67fe5f7fdf97fd947fd2f7fccb7fc687fc057fba37fb427fae27fa8,
        0x27fa237f9c47f9677f9097f8ad7f8517f7f67f79b7f7417f6e77f68f7f6367f5,
        0xde7f5877f5317f4db7f4857f4307f3dc7f3887f3347f2e17f28f7f23d7f1ec7f,
        0x19b7f14a7f0fa7f0ab7f05c7f00d7efbf7ef727ef247eed87ee8b7ee407edf47,
        0xeda97ed5f7ed147eccb7ec817ec387ebf07eba87eb607eb197ead27ea8b7ea45,
        0x7e9ff7e9b97e9747e9307e8eb7e8a77e8637e8207e7dd7e79a7e7587e7167e6d,
        0x57e6937e6527e6127e5d17e5917e5517e5127e4d37e4947e4567e4187e3da7e3,
        0x9c7e35f7e3227e2e57e2a97e26c7e2317e1f57e1ba7e17f7e1447e1097e0cf7e,
        0x0957e05c7e0227dfe97dfb07df777df3f7df077decf7de977de607de297ddf27,
        0xddbb7dd847dd4e7dd187dce37dcad7dc787dc437dc0e7dbd97dba57db717db3d,
        0x7db097dad57daa27da6f7da3c7da097d9d77d9a57d9737d9417d90f7d8de7d8a,
        0xc7d87b7d84a7d81a7d7e97d7b97d7897d7597d7297d6fa7d6ca7d69b7d66c7d6,
        0x3d7d60f7d5e07d5b27d5847d5567d5287d4fb7d4ce7d4a07d4737d4467d41a7d,
        0x3ed7d3c17d3957d3697d33d7d3117d2e67d2ba7d28f7d2647d2397d20e7d1e47,
        0xd1b97d18f7d1657d13b7d1117d0e77d0be7d0957d06b7d0427d0197cff17cfc8,
        0x7cf9f7cf777cf4f7cf277ceff7ced77ceaf7ce887ce607ce397ce127cdeb7cdc,
        0x47cd9e7cd777cd517cd2a7cd047ccde7ccb87cc927cc6d7cc477cc227cbfc7cb,
        0xd77cbb27cb8d7cb697cb447cb1f7cafb7cad77cab27ca8e7ca6a7ca477ca237c,
        0x9ff7c9dc7c9b87c9957c9727c94f7c92c7c9097c8e77c8c47c8a27c87f7c85d7,
        0xc83b7c8197c7f77c7d57c7b47c7927c7717c74f7c72e7c70d7c6ec7c6cb7c6aa,
        0x7c6897c6697c6487c6287c6077c5e77c5c77c5a77c5877c5677c5477c5287c50,
        0x87c4e97c4c97c4aa7c48b7c46c7c44d7c42e7c40f7c3f17c3d27c3b47c3957c3,
        0x777c3597c33b7c31d7c2ff7c2e17c2c37c2a57c2887c26a7c24d7c2307c2127c,
        0x1f57c1d87c1bb7c19e7c1827c1657c1487c12c7c10f7c0f37c0d77c0bb7c09e7,
        0xc0827c0667c04b7c02f7c0137bff77bfdc7bfc17bfa57bf8a7bf6f7bf537bf38,
        0x7bf1d7bf037bee87becd7beb27be987be7d7be637be487be2e7be147bdfa7bde,
        0x07bdc67bdac7bd927bd787bd5f7bd457bd2c7bd127bcf97bcdf7bcc67bcad7bc,
        0x947bc7b7bc627bc497bc307bc187bbff7bbe67bbce7bbb57bb9d7bb857bb6c7b,
        0xb547bb3c7bb247bb0c7baf47badc7bac57baad7ba957ba7e7ba667ba4f7ba377,
        0xba207ba097b9f27b9db7b9c47b9ad7b9967b97f7b9687b9517b93b7b9247b90e,
        0x7b8f77b8e17b8ca7b8b47b89e7b8887b8727b85c7b8467b8307b81a7b8047b7e,
        0xf7b7d97b7c37b7ae7b7987b7837b76e7b7587b7437b72e7b7197b7047b6ef7b6,
        0xda7b6c57b6b07b69c7b6877b6727b65e7b6497b6357b6207b60c7b5f87b5e37b,
        0x5cf7b5bb7b5a77b5937b57f7b56b7b5577b5447b5307b51c7b5097b4f57b4e27,
        0xb4ce7b4bb7b4a77b4947b4817b46e7b45b7b4487b4357b4227b40f7b3fc7b3e9,
        0x7b3d67b3c47b3b17b39e7b38c7b3797b3677b3557b3427b3307b31e7b30c7b2f,
        0x97b2e77b2d57b2c37b2b27b2a07b28e7b27c7b26a7b2597b2477b2367b2247b2,
        0x137b2017b1f07b1df7b1cd7b1bc7b1ab7b19a7b1897b1787b1677b1567b1457b,
        0x1347b1247b1137b1027b0f27b0e17b0d17b0c07b0b07b09f7b08f7b07f7b06e7,
        0xb05e7b04e7b03e7b02e7b01e7b00e7affe7afee7afdf7afcf7afbf7afaf7afa0,
        0x7af907af817af717af627af527af437af347af257af157af067aef77aee87aed,
        0x97aeca7aebb7aeac7ae9d7ae8f7ae807ae717ae637ae547ae457ae377ae287ae,
        0x1a7ae0c7adfd7adef7ade17add27adc47adb67ada87ad9a7ad8c7ad7e7ad707a,
        0xd627ad547ad477ad397ad2b7ad1e7ad107ad027acf57ace77acda7accd7acbf7,
        0xacb27aca57ac977ac8a7ac7d7ac707ac637ac567ac497ac3c7ac2f7ac227ac16,
        0x7ac097abfc7abef7abe37abd67abca7abbd7abb17aba47ab987ab8c7ab7f7ab7,
        0x37ab677ab5b7ab4f7ab427ab367ab2a7ab1e7ab137ab077aafb7aaef7aae37aa,
        0xd77aacc7aac07aab57aaa97aa9d7aa927aa877aa7b7aa707aa647aa597aa4e7a,
        0xa437aa387aa2c7aa217aa167aa0b7aa007a9f57a9eb7a9e07a9d57a9ca7a9c07,
        0xa9b57a9aa7a9a07a9957a98b7a9807a9767a96b7a9617a9567a94c7a9427a938,
        0x7a92e7a9237a9197a90f7a9057a8fb7a8f17a8e87a8de7a8d47a8ca7a8c07a8b,
        0x77a8ad7a8a37a89a7a8907a8877a87d7a8747a86a7a8617a8587a84f7a8457a8,
        0x3c7a8337a82a7a8217a8187a80f7a8067a7fd7a7f47a7eb7a7e27a7da7a7d17a,
        0x7c87a7bf7a7b77a7ae7a7a67a79d7a7957a78c7a7847a77c7a7737a76b7a7637,
        0xa75b7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7137a70b7a7037a6fb,
        0x7a6f37a6ec7a6e47a6dd7a6d57a6ce7a6c67a6bf7a6b77a6b07a6a97a6a17a69,
        0xa7a6937a68c7a6857a67e7a6767a66f7a6687a6627a65b7a6547a64d7a6467a6,
        0x3f7a6397a6327a62b7a6257a61e7a6187a6117a60b7a6047a5fe7a5f87a5f17a,
        0x5eb7a5e57a5df7a5d97a5d37a5cd7a5c67a5c17a5bb7a5b57a5af7a5a97a5a37,
        0xa59d7a5987a5927a58c7a5877a5817a57c7a5767a5717a56b7a5667a5617a55b,
        0x7a5567a5517a54c7a5477a5427a53c7a5377a5327a52e7a5297a5247a51f7a51,
        0xa7a5157a5117a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4cb7a4c77a4c37a4bf7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a87a4a47a4a07a49d7a4997a4967a4927a48f7a48b7a4887a4857a4817,
        0xa47e7a47b7a4787a4747a4717a46e7a46b7a4687a4657a4637a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 252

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
        checkHeight grid (reachTick 201 252) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 201 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P252
