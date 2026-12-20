import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853fa853e8853c98539f8536985329852dc8528685226851bc85148850c,
        0xc8504984fbd84f2a84e9184df184d4d84ca484bf584b4384a8e849d584919848,
        0x5b8479b846d984616845518448c843c6843008423984173840ac83fe683f2083,
        0xe5b83d9783cd383c1083b4e83a8e839ce8390f8385283796836db836228356a8,
        0x34b3833fe8334a83298831e7831378308982fdd82f3282e8882de082d3982c94,
        0x82bf082b4e82aad82a0e82970828d3828388279e827058266e825d882543824b,
        0x08241e8238d822fe8226f821e282157820cc8204281fba81f3381ead81e2881d,
        0xa581d2281ca081c2081ba181b2281aa581a28819ad81933818b981841817ca81,
        0x753816dd81669815f581582815108149f8142f813bf81350812e3812768120a8,
        0x119e81134810ca8106180ff880f9180f2a80ec480e5f80dfa80d9680d3380cd0,
        0x80c6e80c0d80bac80b4c80aed80a8e80a30809d3809768091a808be808638080,
        0x9807af80756806fd806a58064d805f6805a08054a804f48049f8044b803f7803,
        0xa480351802fe802ad8025b8020a801ba8016a8011a800cb8007d8002e7ffe17f,
        0xf937ff477fefa7feae7fe637fe187fdcd7fd837fd397fcef7fca67fc5d7fc157,
        0xfbcd7fb867fb3e7faf87fab17fa6b7fa267f9e07f99b7f9577f9137f8cf7f88b,
        0x7f8487f8057f7c37f7807f73f7f6fd7f6bc7f67b7f63a7f5fa7f5ba7f57b7f53,
        0xb7f4fc7f4be7f47f7f4417f4037f3c67f3897f34c7f30f7f2d37f2977f25b7f2,
        0x1f7f1e47f1a97f16e7f1347f0fa7f0c07f0867f04d7f0147efdb7efa27ef6a7e,
        0xf327eefa7eec27ee8b7ee547ee1d7ede67edb07ed7a7ed447ed0e7ecd87eca37,
        0xec6e7ec397ec057ebd07eb9c7eb687eb357eb017eace7ea9b7ea687ea357ea03,
        0x7e9d07e99e7e96d7e93b7e90a7e8d87e8a77e8767e8467e8157e7e57e7b57e78,
        0x57e7557e7267e6f77e6c87e6997e66a7e63b7e60d7e5df7e5b17e5837e5557e5,
        0x277e4fa7e4cd7e4a07e4737e4467e41a7e3ee7e3c17e3957e36a7e33e7e3127e,
        0x2e77e2bc7e2917e2667e23b7e2117e1e67e1bc7e1927e1687e13e7e1157e0eb7,
        0xe0c27e0997e06f7e0477e01e7dff57dfcd7dfa47df7c7df547df2c7df057dedd,
        0x7deb57de8e7de677de407de197ddf27ddcb7dda57dd7e7dd587dd327dd0c7dce,
        0x67dcc07dc9b7dc757dc507dc2b7dc057dbe07dbbb7db977db727db4e7db297db,
        0x057dae17dabd7da997da757da517da2e7da0a7d9e77d9c47d9a17d97e7d95b7d,
        0x9387d9167d8f37d8d17d8ae7d88c7d86a7d8487d8267d8047d7e37d7c17d7a07,
        0xd77e7d75d7d73c7d71b7d6fa7d6d97d6b97d6987d6787d6577d6377d6177d5f7,
        0x7d5d77d5b77d5977d5777d5587d5387d5197d4f97d4da7d4bb7d49c7d47d7d45,
        0xe7d4407d4217d4037d3e47d3c67d3a77d3897d36b7d34d7d32f7d3127d2f47d2,
        0xd67d2b97d29b7d27e7d2617d2437d2267d2097d1ec7d1d07d1b37d1967d17a7d,
        0x15d7d1417d1247d1087d0ec7d0d07d0b47d0987d07c7d0607d0457d0297d00e7,
        0xcff27cfd77cfbc7cfa07cf857cf6a7cf4f7cf357cf1a7ceff7cee47ceca7ceaf,
        0x7ce957ce7b7ce607ce467ce2c7ce127cdf87cdde7cdc57cdab7cd917cd787cd5,
        0xe7cd457cd2b7cd127ccf97cce07ccc77ccae7cc957cc7c7cc637cc4b7cc327cc,
        0x197cc017cbe87cbd07cbb87cba07cb877cb6f7cb577cb3f7cb287cb107caf87c,
        0xae07cac97cab17ca9a7ca827ca6b7ca547ca3d7ca257ca0e7c9f77c9e07c9ca7,
        0xc9b37c99c7c9857c96f7c9587c9427c92b7c9157c8ff7c8e87c8d27c8bc7c8a6,
        0x7c8907c87a7c8647c84e7c8397c8237c80d7c7f87c7e27c7cd7c7b87c7a27c78,
        0xd7c7787c7637c74e7c7397c7247c70f7c6fa7c6e57c6d07c6bc7c6a77c6927c6,
        0x7e7c66a7c6557c6417c62d7c6187c6047c5f07c5dc7c5c87c5b47c5a07c58c7c,
        0x5797c5657c5517c53e7c52a7c5177c5037c4f07c4dd7c4c97c4b67c4a37c4907,
        0xc47d7c46a7c4577c4447c4317c41e7c40c7c3f97c3e67c3d47c3c17c3af7c39c,
        0x7c38a7c3787c3657c3537c3417c32f7c31d7c30b7c2f97c2e77c2d57c2c37c2b,
        0x27c2a07c28e7c27d7c26b7c25a7c2487c2377c2267c2147c2037c1f27c1e17c1,
        0xd07c1be7c1ad7c19d7c18c7c17b7c16a7c1597c1497c1387c1277c1177c1067c,
        0x0f67c0e57c0d57c0c57c0b47c0a47c0947c0847c0747c0647c0547c0447c0347,
        0xc0247c0147c0047bff57bfe57bfd57bfc67bfb67bfa77bf977bf887bf787bf69,
        0x7bf5a7bf4b7bf3c7bf2c7bf1d7bf0e7beff7bef07bee17bed37bec47beb57bea,
        0x67be987be897be7a7be6c7be5d7be4f7be417be327be247be167be077bdf97bd,
        0xeb7bddd7bdcf7bdc17bdb37bda57bd977bd897bd7b7bd6e7bd607bd527bd457b,
        0xd377bd297bd1c7bd0e7bd017bcf47bce67bcd97bccc7bcbe7bcb17bca47bc977,
        0xbc8a7bc7d7bc707bc637bc567bc497bc3d7bc307bc237bc177bc0a7bbfd7bbf1,
        0x7bbe47bbd87bbcb7bbbf7bbb37bba67bb9a7bb8e7bb827bb767bb697bb5d7bb5,
        0x17bb457bb397bb2e7bb227bb167bb0a7bafe7baf37bae77badb7bad07bac47ba,
        0xb97baad7baa27ba977ba8b7ba807ba757ba697ba5e7ba537ba487ba3d7ba327b,
        0xa277ba1c7ba117ba067b9fb7b9f17b9e67b9db7b9d07b9c67b9bb7b9b17b9a67,
        0xb99c7b9917b9877b97d7b9727b9687b95e7b9537b9497b93f7b9357b92b7b921,
        0x7b9177b90d7b9037b8f97b8f07b8e67b8dc7b8d27b8c97b8bf7b8b57b8ac7b8a,
        0x27b8997b88f7b8867b87d7b8737b86a7b8617b8587b84e7b8457b83c7b8337b8,
        0x2a7b8217b8187b80f7b8067b7fe7b7f57b7ec7b7e37b7db7b7d27b7c97b7c17b,
        0x7b87b7b07b7a77b79f7b7977b78e7b7867b77e7b7757b76d7b7657b75d7b7557,
        0xb74d7b7457b73d7b7357b72d7b7257b71d7b7167b70e7b7067b6fe7b6f77b6ef,
        0x7b6e87b6e07b6d97b6d17b6ca7b6c27b6bb7b6b47b6ac7b6a57b69e7b6977b69,
        0x07b6897b6827b67b7b6747b66d7b6667b65f7b6587b6527b64b7b6447b63d7b6,
        0x377b6307b62a7b6237b61d7b6167b6107b6097b6037b5fd7b5f77b5f07b5ea7b,
        0x5e47b5de7b5d87b5d27b5cc7b5c67b5c07b5ba7b5b47b5af7b5a97b5a37b59d7,
        0xb5987b5927b58c7b5877b5817b57c7b5777b5717b56c7b5677b5617b55c7b557,
        0x7b5527b54d7b5477b5427b53d7b5387b5337b52f7b52a7b5257b5207b51b7b51,
        0x77b5127b50d7b5097b5047b5007b4fb7b4f77b4f27b4ee7b4ea7b4e57b4e17b4,
        0xdd7b4d97b4d57b4d07b4cc7b4c87b4c47b4c07b4bd7b4b97b4b57b4b17b4ad7b,
        0x4aa7b4a67b4a27b49f7b49b7b4987b4947b4917b48d7b48a7b4877b4837b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4407b43e7b43c7b43,
        0xa7b4387b4357b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40c7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fd853f1853d8853b4853848534985302852b185256851f1851828510a8508,
        0xa8500284f7384edd84e4184d9f84cf884c4c84b9c84ae884a3184976848b9847,
        0xfa8473984677845b3844ee84428843628429c841d58410f8404883f8283ebd83,
        0xdf883d3483c7183bae83aed83a2d8396e838b0837f3837388367e835c58350e8,
        0x3458833a3832f08323f8318f830e08303382f8782edd82e3482d8c82ce682c42,
        0x82b9f82afd82a5d829be8292182885827ea82751826b9826228258d824f98246,
        0x7823d582345822b6822298219c821118208781ffe81f7681ef081e6a81de681d,
        0x6381ce181c6081be081b6181ae381a66819eb81970818f68187d818058178e81,
        0x718816a38162f815bb81549814d781467813f78138881319812ac8123f811d48,
        0x1169810fe810958102c80fc480f5d80ef780e9180e2c80dc880d6480d0180c9f,
        0x80c3d80bdc80b7c80b1d80abe80a5f80a01809a480948808ec8089180836807d,
        0xc8078280729806d18067980622805cb805758051f804ca8047580421803cd803,
        0x7a80328802d58028480233801e28019280142800f3800a480055800077ffba7f,
        0xf6d7ff207fed47fe887fe3d7fdf27fda87fd5d7fd147fccb7fc827fc397fbf17,
        0xfba97fb627fb1b7fad47fa8e7fa487fa037f9be7f9797f9357f8f17f8ad7f869,
        0x7f8267f7e47f7a17f75f7f71e7f6dc7f69b7f65b7f61a7f5da7f59a7f55b7f51,
        0xc7f4dd7f49e7f4607f4227f3e47f3a77f36a7f32d7f2f17f2b57f2797f23d7f2,
        0x027f1c77f18c7f1517f1177f0dd7f0a37f0697f0307eff77efbe7ef867ef4e7e,
        0xf167eede7eea77ee6f7ee387ee017edcb7ed957ed5f7ed297ecf37ecbe7ec897,
        0xec547ec1f7ebea7ebb67eb827eb4e7eb1b7eae77eab47ea817ea4e7ea1c7e9ea,
        0x7e9b77e9857e9547e9227e8f17e8c07e88f7e85e7e82e7e7fd7e7cd7e79d7e76,
        0xd7e73e7e70e7e6df7e6b07e6817e6527e6247e5f67e5c87e59a7e56c7e53e7e5,
        0x117e4e47e4b67e48a7e45d7e4307e4047e3d87e3ab7e3807e3547e3287e2fd7e,
        0x2d17e2a67e27b7e2517e2267e1fb7e1d17e1a77e17d7e1537e1297e1007e0d67,
        0xe0ad7e0847e05b7e0327e0097dfe17dfb97df907df687df407df187def17dec9,
        0x7dea27de7a7de537de2c7de057dddf7ddb87dd927dd6b7dd457dd1f7dcf97dcd,
        0x37dcad7dc887dc627dc3d7dc187dbf37dbce7dba97db847db607db3b7db177da,
        0xf37dacf7daab7da877da637da407da1c7d9f97d9d57d9b27d98f7d96c7d94a7d,
        0x9277d9047d8e27d8bf7d89d7d87b7d8597d8377d8157d7f47d7d27d7b17d78f7,
        0xd76e7d74d7d72c7d70b7d6ea7d6c97d6a87d6887d6677d6477d6277d6077d5e7,
        0x7d5c77d5a77d5877d5677d5487d5287d5097d4ea7d4cb7d4ac7d48d7d46e7d44,
        0xf7d4307d4127d3f37d3d57d3b77d3987d37a7d35c7d33e7d3207d3037d2e57d2,
        0xc77d2aa7d28c7d26f7d2527d2357d2187d1fb7d1de7d1c17d1a47d1887d16b7d,
        0x14f7d1327d1167d0fa7d0de7d0c27d0a67d08a7d06e7d0537d0377d01b7d0007,
        0xcfe57cfc97cfae7cf937cf787cf5d7cf427cf277cf0c7cef27ced77cebd7cea2,
        0x7ce887ce6e7ce537ce397ce1f7ce057cdeb7cdd17cdb87cd9e7cd847cd6b7cd5,
        0x17cd387cd1f7cd067ccec7ccd37ccba7cca17cc887cc707cc577cc3e7cc267cc,
        0x0d7cbf57cbdc7cbc47cbac7cb947cb7b7cb637cb4b7cb347cb1c7cb047caec7c,
        0xad57cabd7caa67ca8e7ca777ca5f7ca487ca317ca1a7ca037c9ec7c9d57c9be7,
        0xc9a77c9917c97a7c9637c94d7c9367c9207c90a7c8f37c8dd7c8c77c8b17c89b,
        0x7c8857c86f7c8597c8447c82e7c8187c8037c7ed7c7d87c7c27c7ad7c7987c78,
        0x27c76d7c7587c7437c72e7c7197c7047c6ef7c6db7c6c67c6b17c69d7c6887c6,
        0x747c65f7c64b7c6377c6227c60e7c5fa7c5e67c5d27c5be7c5aa7c5967c5837c,
        0x56f7c55b7c5487c5347c5207c50d7c4fa7c4e67c4d37c4c07c4ad7c4997c4867,
        0xc4737c4607c44d7c43b7c4287c4157c4027c3f07c3dd7c3cb7c3b87c3a67c393,
        0x7c3817c36f7c35c7c34a7c3387c3267c3147c3027c2f07c2de7c2cc7c2bb7c2a,
        0x97c2977c2867c2747c2627c2517c2407c22e7c21d7c20c7c1fa7c1e97c1d87c1,
        0xc77c1b67c1a57c1947c1837c1727c1627c1517c1407c1307c11f7c10e7c0fe7c,
        0x0ed7c0dd7c0cd7c0bc7c0ac7c09c7c08c7c07c7c06c7c05c7c04c7c03c7c02c7,
        0xc01c7c00c7bffc7bfed7bfdd7bfcd7bfbe7bfae7bf9f7bf907bf807bf717bf62,
        0x7bf527bf437bf347bf257bf167bf077bef87bee97beda7becb7bebc7beae7be9,
        0xf7be907be827be737be657be567be487be397be2b7be1d7be0e7be007bdf27bd,
        0xe47bdd67bdc87bdba7bdac7bd9e7bd907bd827bd747bd677bd597bd4b7bd3e7b,
        0xd307bd237bd157bd087bcfa7bced7bce07bcd27bcc57bcb87bcab7bc9e7bc917,
        0xbc847bc777bc6a7bc5d7bc507bc437bc367bc2a7bc1d7bc107bc047bbf77bbeb,
        0x7bbde7bbd27bbc57bbb97bbac7bba07bb947bb887bb7c7bb6f7bb637bb577bb4,
        0xb7bb3f7bb337bb287bb1c7bb107bb047baf97baed7bae17bad67baca7babf7ba,
        0xb37baa87ba9c7ba917ba867ba7a7ba6f7ba647ba597ba4e7ba427ba377ba2c7b,
        0xa217ba177ba0c7ba017b9f67b9eb7b9e07b9d67b9cb7b9c17b9b67b9ab7b9a17,
        0xb9967b98c7b9827b9777b96d7b9637b9597b94e7b9447b93a7b9307b9267b91c,
        0x7b9127b9087b8fe7b8f47b8eb7b8e17b8d77b8cd7b8c47b8ba7b8b17b8a77b89,
        0xe7b8947b88b7b8817b8787b86f7b8657b85c7b8537b84a7b8417b8387b82f7b8,
        0x267b81d7b8147b80b7b8027b7f97b7f07b7e87b7df7b7d67b7ce7b7c57b7bd7b,
        0x7b47b7ac7b7a37b79b7b7927b78a7b7827b7797b7717b7697b7617b7597b7517,
        0xb7497b7417b7397b7317b7297b7217b7197b7127b70a7b7027b6fb7b6f37b6eb,
        0x7b6e47b6dc7b6d57b6cd7b6c67b6bf7b6b77b6b07b6a97b6a27b69b7b6937b68,
        0xc7b6857b67e7b6777b6707b6697b6637b65c7b6557b64e7b6477b6417b63a7b6,
        0x347b62d7b6267b6207b6197b6137b60d7b6067b6007b5fa7b5f47b5ed7b5e77b,
        0x5e17b5db7b5d57b5cf7b5c97b5c37b5bd7b5b77b5b17b5ac7b5a67b5a07b59b7,
        0xb5957b58f7b58a7b5847b57f7b5797b5747b56e7b5697b5647b55f7b5597b554,
        0x7b54f7b54a7b5457b5407b53b7b5367b5317b52c7b5277b5227b51e7b5197b51,
        0x47b5107b50b7b5067b5027b4fd7b4f97b4f57b4f07b4ec7b4e87b4e37b4df7b4,
        0xdb7b4d77b4d37b4ce7b4ca7b4c67b4c27b4bf7b4bb7b4b77b4b37b4af7b4ab7b,
        0x4a87b4a47b4a17b49d7b4997b4967b4927b48f7b48c7b4887b4857b4827b47f7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4607b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4367b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 245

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
        checkHeight grid (reachTick 205 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P245
