import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086be686b9886b1886a698698f868928676e86630864da8636e861f28606,
        0xc85edd85d4685bab85a1085875856dc85545853b1852228509984f1484d9584c,
        0x1c84aaa8493d847d7846778451d843ca8427d8413583ff583eb883d8383c5383,
        0xb2883a02838e2837c6836b08359e834918338983284831858308982f9182e9d8,
        0x2dad82cc182bd982af382a12829338285882780826ab825da8250b8243f82376,
        0x822af821eb8212a8206b81faf81ef581e3d81d8881cd581c2481b7581ac981a1,
        0xe81975818cf8182a81787816e681647815a98150d81473813db81344812af812,
        0x1b81189810f88106980fdb80f4e80ec380e3a80db180d2a80ca480c2080b9d80,
        0xb1a80a9a80a1a8099b8091e808a280826807ac80733806bb80644805ce805598,
        0x04e580472804008038e8031e802af80240801d280166800fa8008f800247ffbb,
        0x7ff527feea7fe837fe1d7fdb77fd527fcee7fc8b7fc287fbc67fb657fb047faa,
        0x47fa457f9e67f9887f92b7f8ce7f8727f8177f7bc7f7627f7087f6af7f6577f5,
        0xff7f5a87f5517f4fb7f4a57f4507f3fb7f3a77f3547f3017f2ae7f25c7f20a7f,
        0x1b97f1697f1197f0c97f07a7f02b7efdd7ef8f7ef427eef57eea97ee5d7ee117,
        0xedc67ed7c7ed317ece77ec9e7ec557ec0c7ebc47eb7c7eb357eaee7eaa77ea60,
        0x7ea1a7e9d57e9907e94b7e9067e8c27e87e7e83b7e7f87e7b57e7737e7317e6e,
        0xf7e6ad7e66c7e62c7e5eb7e5ab7e56b7e52c7e4ec7e4ae7e46f7e4317e3f37e3,
        0xb57e3787e33b7e2fe7e2c17e2857e2497e20d7e1d27e1977e15c7e1217e0e77e,
        0x0ad7e0737e03a7e0007dfc77df8f7df567df1e7dee67deae7de777de407de087,
        0xddd27dd9b7dd657dd2f7dcf97dcc37dc8e7dc597dc247dbef7dbbb7db867db52,
        0x7db1f7daeb7dab87da847da517da1f7d9ec7d9ba7d9887d9567d9247d8f37d8c,
        0x17d8907d85f7d82e7d7fe7d7cd7d79d7d76d7d73e7d70e7d6df7d6af7d6807d6,
        0x517d6237d5f47d5c67d5987d56a7d53c7d50e7d4e17d4b47d4877d45a7d42d7d,
        0x4007d3d47d3a87d37c7d3507d3247d2f87d2cd7d2a27d2777d24c7d2217d1f67,
        0xd1cc7d1a17d1777d14d7d1237d0fa7d0d07d0a77d07d7d0547d02b7d0027cfda,
        0x7cfb17cf897cf607cf387cf107cee87cec17ce997ce727ce4a7ce237cdfc7cdd,
        0x57cdaf7cd887cd617cd3b7cd157ccef7ccc97cca37cc7d7cc587cc327cc0d7cb,
        0xe87cbc37cb9e7cb797cb547cb2f7cb0b7cae77cac27ca9e7ca7a7ca567ca337c,
        0xa0f7c9ec7c9c87c9a57c9827c95f7c93c7c9197c8f67c8d47c8b17c88f7c86c7,
        0xc84a7c8287c8067c7e47c7c37c7a17c7807c75e7c73d7c71c7c6fb7c6da7c6b9,
        0x7c6987c6777c6577c6367c6167c5f67c5d57c5b57c5957c5757c5567c5367c51,
        0x67c4f77c4d87c4b87c4997c47a7c45b7c43c7c41d7c3ff7c3e07c3c17c3a37c3,
        0x857c3667c3487c32a7c30c7c2ee7c2d17c2b37c2957c2787c25a7c23d7c2207c,
        0x2037c1e57c1c87c1ac7c18f7c1727c1557c1397c11c7c1007c0e47c0c77c0ab7,
        0xc08f7c0737c0577c03b7c0207c0047bfe97bfcd7bfb27bf967bf7b7bf607bf45,
        0x7bf2a7bf0f7bef47bed97bebf7bea47be897be6f7be557be3a7be207be067bde,
        0xc7bdd27bdb87bd9e7bd847bd6a7bd517bd377bd1e7bd047bceb7bcd27bcb97bc,
        0x9f7bc867bc6d7bc557bc3c7bc237bc0a7bbf27bbd97bbc17bba87bb907bb787b,
        0xb5f7bb477bb2f7bb177baff7bae77bad07bab87baa07ba897ba717ba5a7ba427,
        0xba2b7ba147b9fc7b9e57b9ce7b9b77b9a07b9897b9737b95c7b9457b92f7b918,
        0x7b9027b8eb7b8d57b8bf7b8a87b8927b87c7b8667b8507b83a7b8247b80e7b7f,
        0x97b7e37b7cd7b7b87b7a27b78d7b7787b7627b74d7b7387b7237b70e7b6f97b6,
        0xe47b6cf7b6ba7b6a57b6917b67c7b6677b6537b63e7b62a7b6157b6017b5ed7b,
        0x5d97b5c57b5b07b59c7b5887b5757b5617b54d7b5397b5257b5127b4fe7b4eb7,
        0xb4d77b4c47b4b07b49d7b48a7b4777b4647b4507b43d7b42a7b4187b4057b3f2,
        0x7b3df7b3cc7b3ba7b3a77b3957b3827b3707b35d7b34b7b3397b3267b3147b30,
        0x27b2f07b2de7b2cc7b2ba7b2a87b2967b2857b2737b2617b24f7b23e7b22c7b2,
        0x1b7b20a7b1f87b1e77b1d67b1c47b1b37b1a27b1917b1807b16f7b15e7b14d7b,
        0x13c7b12c7b11b7b10a7b0fa7b0e97b0d87b0c87b0b77b0a77b0977b0867b0767,
        0xb0667b0567b0467b0367b0267b0167b0067aff67afe67afd67afc77afb77afa7,
        0x7af987af887af797af697af5a7af4a7af3b7af2c7af1d7af0d7aefe7aeef7aee,
        0x07aed17aec27aeb37aea47ae967ae877ae787ae6a7ae5b7ae4c7ae3e7ae2f7ae,
        0x217ae127ae047adf67ade77add97adcb7adbd7adaf7ada17ad937ad857ad777a,
        0xd697ad5b7ad4d7ad407ad327ad247ad177ad097acfb7acee7ace07acd37acc67,
        0xacb87acab7ac9e7ac917ac837ac767ac697ac5c7ac4f7ac427ac357ac297ac1c,
        0x7ac0f7ac027abf67abe97abdc7abd07abc37abb77abaa7ab9e7ab927ab857ab7,
        0x97ab6d7ab617ab547ab487ab3c7ab307ab247ab187ab0c7ab007aaf57aae97aa,
        0xdd7aad17aac67aaba7aaaf7aaa37aa987aa8c7aa817aa757aa6a7aa5f7aa537a,
        0xa487aa3d7aa327aa277aa1c7aa117aa067a9fb7a9f07a9e57a9da7a9cf7a9c57,
        0xa9ba7a9af7a9a57a99a7a9907a9857a97b7a9707a9667a95b7a9517a9477a93d,
        0x7a9337a9287a91e7a9147a90a7a9007a8f67a8ec7a8e27a8d97a8cf7a8c57a8b,
        0xb7a8b27a8a87a89e7a8957a88b7a8827a8787a86f7a8667a85c7a8537a84a7a8,
        0x417a8377a82e7a8257a81c7a8137a80a7a8017a7f87a7ef7a7e77a7de7a7d57a,
        0x7cc7a7c47a7bb7a7b27a7aa7a7a17a7997a7907a7887a7807a7777a76f7a7677,
        0xa75f7a7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70f7a7077a6ff,
        0x7a6f77a6f07a6e87a6e07a6d97a6d17a6ca7a6c27a6bb7a6b47a6ac7a6a57a69,
        0xe7a6967a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6507a6497a6,
        0x437a63c7a6357a62f7a6287a6217a61b7a6147a60e7a6087a6017a5fb7a5f57a,
        0x5ee7a5e87a5e27a5dc7a5d67a5cf7a5c97a5c37a5bd7a5b87a5b27a5ac7a5a67,
        0xa5a07a59b7a5957a58f7a58a7a5847a57e7a5797a5737a56e7a5697a5637a55e,
        0x7a5597a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5187a5137a50e7a50a7a5057a5007a4fc7a4f77a4f37a4ef7a4ea7a4e67a4,
        0xe27a4dd7a4d97a4d57a4d17a4cd7a4c97a4c57a4c17a4bd7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa4807a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4377a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bf386bbf86b5886ac0869fb8690f867fe866cd8658386421862ae8612c85fa,
        0x185e0e85c7585adb8593f857a58560d85478852e68515b84fd484e5284cd684b,
        0x60849f18488884725845c88447184321841d78409383f5583e1c83ce983bbb83,
        0xa9383971838538373a83626835178340c8330583203831068300c82f1682e248,
        0x2d3682c4c82b6582a82829a2828c5827eb827158264282572824a4823d982312,
        0x8224c8218a820ca8200c81f5181e9881de281d2e81c7c81bcc81b1e81a73819c,
        0x9819228187c817d88173681696815f88155b814c0814278138f812f981264811,
        0xd181140810b08102180f9480f0980e7e80df580d6d80ce780c6280bde80b5b80,
        0xada80a59809da8095c808df80864807e98076f806f78067f80609805938051f8,
        0x04ab80438803c780356802e680277802098019c8012f800c4800597ffef7ff86,
        0x7ff1e7feb67fe507fdea7fd847fd207fcbc7fc597fbf77fb957fb347fad47fa7,
        0x47fa167f9b77f95a7f8fd7f8a07f8457f7e97f78f7f7357f6dc7f6837f62b7f5,
        0xd37f57c7f5267f4d07f47a7f4257f3d17f37d7f32a7f2d77f2857f2337f1e27f,
        0x1917f1417f0f17f0a27f0537f0047efb67ef697ef1c7eecf7ee837ee377edec7,
        0xeda17ed567ed0c7ecc37ec797ec307ebe87eba07eb587eb117eaca7ea847ea3d,
        0x7e9f87e9b27e96d7e9287e8e47e8a07e85d7e8197e7d67e7947e7527e7107e6c,
        0xe7e68d7e64c7e60b7e5cb7e58b7e54b7e50c7e4cd7e48e7e4507e4127e3d47e3,
        0x967e3597e31c7e2df7e2a37e2677e22b7e1f07e1b47e1797e13f7e1047e0ca7e,
        0x0907e0567e01d7dfe47dfab7df727df3a7df027deca7de927de5b7de247dded7,
        0xddb67dd807dd4a7dd147dcde7dca97dc737dc3e7dc0a7dbd57dba17db6c7db38,
        0x7db057dad17da9e7da6b7da387da057d9d37d9a17d96f7d93d7d90b7d8da7d8a,
        0x97d8787d8477d8167d7e67d7b57d7857d7557d7267d6f67d6c77d6987d6697d6,
        0x3a7d60c7d5dd7d5af7d5817d5537d5257d4f87d4ca7d49d7d4707d4437d4177d,
        0x3ea7d3be7d3927d3667d33a7d30e7d2e37d2b77d28c7d2617d2367d20b7d1e17,
        0xd1b77d18c7d1627d1387d10e7d0e57d0bb7d0927d0697d0407d0177cfee7cfc5,
        0x7cf9d7cf747cf4c7cf247cefc7ced57cead7ce857ce5e7ce377ce107cde97cdc,
        0x27cd9b7cd757cd4e7cd287cd027ccdc7ccb67cc907cc6a7cc457cc207cbfa7cb,
        0xd57cbb07cb8b7cb667cb427cb1d7caf97cad57cab07ca8c7ca687ca457ca217c,
        0x9fd7c9da7c9b77c9937c9707c94d7c92a7c9087c8e57c8c27c8a07c87e7c85b7,
        0xc8397c8177c7f57c7d47c7b27c7907c76f7c74d7c72c7c70b7c6ea7c6c97c6a8,
        0x7c6887c6677c6467c6267c6067c5e57c5c57c5a57c5857c5667c5467c5267c50,
        0x77c4e77c4c87c4a97c48a7c46b7c44c7c42d7c40e7c3ef7c3d17c3b27c3947c3,
        0x767c3577c3397c31b7c2fd7c2df7c2c27c2a47c2877c2697c24c7c22e7c2117c,
        0x1f47c1d77c1ba7c19d7c1807c1647c1477c12b7c10e7c0f27c0d57c0b97c09d7,
        0xc0817c0657c0497c02e7c0127bff67bfdb7bfbf7bfa47bf897bf6d7bf527bf37,
        0x7bf1c7bf017bee77becc7beb17be977be7c7be627be477be2d7be137bdf97bdd,
        0xf7bdc57bdab7bd917bd777bd5e7bd447bd2b7bd117bcf87bcde7bcc57bcac7bc,
        0x937bc7a7bc617bc487bc2f7bc177bbfe7bbe57bbcd7bbb47bb9c7bb847bb6b7b,
        0xb537bb3b7bb237bb0b7baf37badb7bac47baac7ba947ba7d7ba657ba4e7ba377,
        0xba1f7ba087b9f17b9da7b9c37b9ac7b9957b97e7b9677b9517b93a7b9237b90d,
        0x7b8f67b8e07b8ca7b8b37b89d7b8877b8717b85b7b8457b82f7b8197b8047b7e,
        0xe7b7d87b7c37b7ad7b7987b7827b76d7b7587b7427b72d7b7187b7037b6ee7b6,
        0xd97b6c47b6b07b69b7b6867b6727b65d7b6487b6347b6207b60b7b5f77b5e37b,
        0x5cf7b5ba7b5a67b5927b57e7b56b7b5577b5437b52f7b51c7b5087b4f47b4e17,
        0xb4ce7b4ba7b4a77b4947b4807b46d7b45a7b4477b4347b4217b40e7b3fb7b3e8,
        0x7b3d67b3c37b3b07b39e7b38b7b3797b3667b3547b3427b32f7b31d7b30b7b2f,
        0x97b2e77b2d57b2c37b2b17b29f7b28d7b27c7b26a7b2587b2477b2357b2247b2,
        0x127b2017b1ef7b1de7b1cd7b1bc7b1ab7b1997b1887b1777b1667b1567b1457b,
        0x1347b1237b1127b1027b0f17b0e17b0d07b0c07b0af7b09f7b08f7b07e7b06e7,
        0xb05e7b04e7b03e7b02e7b01e7b00e7affe7afee7afde7afce7afbf7afaf7af9f,
        0x7af907af807af717af617af527af437af337af247af157af067aef77aee87aed,
        0x97aeca7aebb7aeac7ae9d7ae8e7ae807ae717ae627ae547ae457ae367ae287ae,
        0x1a7ae0b7adfd7adef7ade07add27adc47adb67ada87ad9a7ad8c7ad7e7ad707a,
        0xd627ad547ad467ad397ad2b7ad1d7ad107ad027acf57ace77acda7accc7acbf7,
        0xacb27aca47ac977ac8a7ac7d7ac707ac637ac567ac497ac3c7ac2f7ac227ac15,
        0x7ac097abfc7abef7abe37abd67abc97abbd7abb17aba47ab987ab8b7ab7f7ab7,
        0x37ab677ab5a7ab4e7ab427ab367ab2a7ab1e7ab127ab067aafb7aaef7aae37aa,
        0xd77aacc7aac07aab47aaa97aa9d7aa927aa867aa7b7aa707aa647aa597aa4e7a,
        0xa437aa377aa2c7aa217aa167aa0b7aa007a9f57a9ea7a9e07a9d57a9ca7a9bf7,
        0xa9b57a9aa7a99f7a9957a98a7a9807a9757a96b7a9617a9567a94c7a9427a938,
        0x7a92d7a9237a9197a90f7a9057a8fb7a8f17a8e77a8de7a8d47a8ca7a8c07a8b,
        0x77a8ad7a8a37a89a7a8907a8877a87d7a8747a86a7a8617a8587a84e7a8457a8,
        0x3c7a8337a82a7a8217a8187a80f7a8067a7fd7a7f47a7eb7a7e27a7d97a7d17a,
        0x7c87a7bf7a7b77a7ae7a7a67a79d7a7957a78c7a7847a77b7a7737a76b7a7637,
        0xa75a7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7127a70b7a7037a6fb,
        0x7a6f37a6ec7a6e47a6dd7a6d57a6cd7a6c67a6bf7a6b77a6b07a6a97a6a17a69,
        0xa7a6937a68c7a6857a67d7a6767a66f7a6687a6617a65b7a6547a64d7a6467a6,
        0x3f7a6397a6327a62b7a6257a61e7a6187a6117a60b7a6047a5fe7a5f87a5f17a,
        0x5eb7a5e57a5df7a5d97a5d37a5cc7a5c67a5c07a5bb7a5b57a5af7a5a97a5a37,
        0xa59d7a5987a5927a58c7a5877a5817a57c7a5767a5717a56b7a5667a5617a55b,
        0x7a5567a5517a54c7a5477a5417a53c7a5377a5327a52d7a5297a5247a51f7a51,
        0xa7a5157a5117a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4cb7a4c77a4c37a4bf7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a87a4a47a4a07a49d7a4997a4967a4927a48f7a48b7a4887a4847a4817,
        0xa47e7a47b7a4787a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 251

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
        checkHeight grid (reachTick 201 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P251
