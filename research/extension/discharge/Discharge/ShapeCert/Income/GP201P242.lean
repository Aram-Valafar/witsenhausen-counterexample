import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847f9847e6847c5847988475e8471a846c88466c8460584593845188449,
        0x58440884374842d7842358418c840de8402b83f7383eb783df883d3583c7083b,
        0xa883ade83a138394783879837aa836dc8360d8353e8346f833a0832d28320583,
        0x1388306c82fa182ed782e0e82d4782c8082bbb82af782a3582974828b5827f78,
        0x273b82680825c78250f82459823a5822f18224082190820e28203581f8a81ee0,
        0x81e3881d9281ced81c4981ba781b0681a67819c98192d81892817f881760816c,
        0x981634815a08150d8147b813eb8135c812cf81242811b78112d810a48101c80f,
        0x9580f1080e8b80e0880d8680d0580c8580c0680b8880b0b80a8f80a148099a80,
        0x921808a980832807bc80747806d38065f805ed8057b8050a8049a8042b803bd8,
        0x034f802e3802778020c801a180138800cf80067800007ff997ff337fece7fe69,
        0x7fe067fda37fd407fcde7fc7d7fc1d7fbbd7fb5e7faff7faa17fa447f9e77f98,
        0xb7f9307f8d57f87a7f8217f7c77f76f7f7177f6bf7f6687f6127f5bc7f5667f5,
        0x117f4bd7f4697f4167f3c37f3707f31e7f2cd7f27c7f22b7f1db7f18c7f13d7f,
        0x0ee7f0a07f0527f0057efb87ef6b7ef1f7eed47ee887ee3e7edf37eda97ed607,
        0xed167ecce7ec857ec3d7ebf57ebae7eb677eb217eadb7ea957ea4f7ea0a7e9c5,
        0x7e9817e93d7e8f97e8b67e8737e8307e7ee7e7ac7e76a7e7297e6e87e6a77e66,
        0x77e6277e5e77e5a77e5687e5297e4eb7e4ac7e46e7e4317e3f37e3b67e3797e3,
        0x3d7e3007e2c47e2897e24d7e2127e1d77e19c7e1627e1287e0ee7e0b47e07b7e,
        0x0427e0097dfd07df987df607df287def07deb97de827de4b7de147ddde7dda87,
        0xdd727dd3c7dd077dcd17dc9c7dc677dc337dbfe7dbca7db967db627db2f7dafb,
        0x7dac87da957da637da307d9fe7d9cc7d99a7d9687d9377d9057d8d47d8a37d87,
        0x37d8427d8127d7e27d7b27d7827d7527d7237d6f47d6c57d6967d6677d6397d6,
        0x0a7d5dc7d5ae7d5807d5537d5257d4f87d4cb7d49e7d4717d4457d4187d3ec7d,
        0x3c07d3947d3687d33d7d3117d2e67d2bb7d2907d2657d23a7d2107d1e57d1bb7,
        0xd1917d1677d13d7d1147d0ea7d0c17d0987d06f7d0467d01d7cff47cfcc7cfa3,
        0x7cf7b7cf537cf2b7cf047cedc7ceb47ce8d7ce667ce3f7ce187cdf17cdca7cda,
        0x47cd7d7cd577cd317cd0b7cce57ccbf7cc997cc747cc4f7cc297cc047cbdf7cb,
        0xba7cb957cb717cb4c7cb287cb037cadf7cabb7ca977ca737ca507ca2c7ca097c,
        0x9e57c9c27c99f7c97c7c9597c9367c9137c8f17c8ce7c8ac7c88a7c8687c8467,
        0xc8247c8027c7e07c7bf7c79d7c77c7c75a7c7397c7187c6f77c6d67c6b67c695,
        0x7c6747c6547c6347c6137c5f37c5d37c5b37c5937c5747c5547c5347c5157c4f,
        0x57c4d67c4b77c4987c4797c45a7c43b7c41d7c3fe7c3df7c3c17c3a37c3847c3,
        0x667c3487c32a7c30c7c2ef7c2d17c2b37c2967c2787c25b7c23e7c2207c2037c,
        0x1e67c1c97c1ad7c1907c1737c1577c13a7c11e7c1017c0e57c0c97c0ad7c0917,
        0xc0757c0597c03d7c0227c0067bfeb7bfcf7bfb47bf997bf7e7bf627bf477bf2c,
        0x7bf127bef77bedc7bec17bea77be8c7be727be587be3d7be237be097bdef7bdd,
        0x57bdbb7bda27bd887bd6e7bd557bd3b7bd227bd087bcef7bcd67bcbd7bca47bc,
        0x8b7bc727bc597bc407bc277bc0f7bbf67bbde7bbc57bbad7bb947bb7c7bb647b,
        0xb4c7bb347bb1c7bb047baec7bad57babd7baa57ba8e7ba767ba5f7ba477ba307,
        0xba197ba027b9eb7b9d47b9bd7b9a67b98f7b9787b9617b94b7b9347b91e7b907,
        0x7b8f17b8db7b8c47b8ae7b8987b8827b86c7b8567b8407b82a7b8147b7ff7b7e,
        0x97b7d47b7be7b7a97b7937b77e7b7697b7537b73e7b7297b7147b6ff7b6ea7b6,
        0xd57b6c07b6ac7b6977b6827b66e7b6597b6457b6307b61c7b6087b5f47b5df7b,
        0x5cb7b5b77b5a37b58f7b57b7b5677b5547b5407b52c7b5197b5057b4f27b4de7,
        0xb4cb7b4b77b4a47b4917b47e7b46b7b4587b4457b4327b41f7b40c7b3f97b3e6,
        0x7b3d47b3c17b3ae7b39c7b3897b3777b3647b3527b3407b32e7b31b7b3097b2f,
        0x77b2e57b2d37b2c17b2b07b29e7b28c7b27a7b2697b2577b2457b2347b2227b2,
        0x117b2007b1ee7b1dd7b1cc7b1bb7b1aa7b1987b1877b1777b1667b1557b1447b,
        0x1337b1227b1127b1017b0f17b0e07b0d07b0bf7b0af7b09e7b08e7b07e7b06e7,
        0xb05d7b04d7b03d7b02d7b01d7b00d7affe7afee7afde7afce7afbf7afaf7af9f,
        0x7af907af807af717af627af527af437af347af247af157af067aef77aee87aed,
        0x97aeca7aebb7aeac7ae9d7ae8f7ae807ae717ae637ae547ae457ae377ae297ae,
        0x1a7ae0c7adfd7adef7ade17add37adc57adb67ada87ad9a7ad8c7ad7e7ad717a,
        0xd637ad557ad477ad397ad2c7ad1e7ad117ad037acf67ace87acdb7accd7acc07,
        0xacb37aca57ac987ac8b7ac7e7ac717ac647ac577ac4a7ac3d7ac307ac237ac17,
        0x7ac0a7abfd7abf17abe47abd77abcb7abbe7abb27aba57ab997ab8d7ab807ab7,
        0x47ab687ab5c7ab507ab447ab387ab2c7ab207ab147ab087aafc7aaf07aae57aa,
        0xd97aacd7aac27aab67aaaa7aa9f7aa937aa887aa7d7aa717aa667aa5b7aa4f7a,
        0xa447aa397aa2e7aa237aa187aa0d7aa027a9f77a9ec7a9e17a9d77a9cc7a9c17,
        0xa9b67a9ac7a9a17a9977a98c7a9827a9777a96d7a9637a9587a94e7a9447a93a,
        0x7a92f7a9257a91b7a9117a9077a8fd7a8f37a8e97a8df7a8d67a8cc7a8c27a8b,
        0x87a8af7a8a57a89c7a8927a8897a87f7a8767a86c7a8637a85a7a8507a8477a8,
        0x3e7a8357a82c7a8237a81a7a8117a8087a7ff7a7f67a7ed7a7e47a7db7a7d37a,
        0x7ca7a7c17a7b97a7b07a7a87a79f7a7977a78e7a7867a77e7a7757a76d7a7657,
        0xa75d7a7547a74c7a7447a73c7a7347a72c7a7247a71c7a7157a70d7a7057a6fd,
        0x7a6f67a6ee7a6e67a6df7a6d77a6d07a6c87a6c17a6b97a6b27a6ab7a6a37a69,
        0xc7a6957a68e7a6877a6807a6787a6717a66a7a6647a65d7a6567a64f7a6487a6,
        0x417a63b7a6347a62d7a6277a6207a61a7a6137a60d7a6067a6007a5fa7a5f37a,
        0x5ed7a5e77a5e17a5db7a5d57a5ce7a5c87a5c27a5bc7a5b77a5b17a5ab7a5a57,
        0xa59f7a59a7a5947a58e7a5897a5837a57e7a5787a5737a56d7a5687a5637a55d,
        0x7a5587a5537a54e7a5487a5437a53e7a5397a5347a52f7a52a7a5257a5217a51,
        0xc7a5177a5127a50e7a5097a5047a5007a4fb7a4f77a4f27a4ee7a4ea7a4e57a4,
        0xe17a4dd7a4d97a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b17a,
        0x4ad7a4a97a4a57a4a27a49e7a49b7a4977a4937a4907a48d7a4897a4867a4837,
        0xa47f7a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44b7a4497a4467a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fd847f0847d6847af8477b8473c846f18469a84638845cc84555844d68444,
        0xe843bd8432584286841e0841358408483fce83f1483e5783d9683cd283c0b83b,
        0x4283a78839ac838df838118374283673835a4834d683407833388326b8319d83,
        0x0d18300682f3b82e7282daa82ce382c1d82b5982a96829d48291482856827988,
        0x26dd826238256a824b4823fe8234a82298821e8821398208b81fdf81f3581e8c,
        0x81de581d3f81c9a81bf781b5681ab681a188197b818df81845817ac817148167,
        0xe815e981556814c481433813a38131581288811fc81171810e88105f80fd880f,
        0x5280ecd80e4a80dc780d4580cc580c4580bc780b4980acd80a51809d78095e80,
        0x8e58086e807f7807818070d8069980626805b480542804d280462803f4803868,
        0x0319802ac80241801d68016c801038009b800337ffcc7ff667ff007fe9b7fe37,
        0x7fdd47fd717fd0f7fcae7fc4d7fbed7fb8d7fb2e7fad07fa727fa157f9b97f95,
        0xd7f9027f8a77f84d7f7f47f79b7f7437f6eb7f6937f63d7f5e67f5917f53c7f4,
        0xe77f4937f43f7f3ec7f3997f3477f2f67f2a47f2547f2037f1b47f1647f1157f,
        0x0c77f0797f02b7efde7ef917ef457eef97eeae7ee637ee187edce7ed847ed3b7,
        0xecf27eca97ec617ec197ebd27eb8b7eb447eafe7eab87ea727ea2d7e9e87e9a3,
        0x7e95f7e91b7e8d87e8947e8527e80f7e7cd7e78b7e7497e7087e6c77e6877e64,
        0x77e6077e5c77e5887e5497e50a7e4cb7e48d7e44f7e4127e3d57e3987e35b7e3,
        0x1e7e2e27e2a67e26b7e22f7e1f47e1ba7e17f7e1457e10b7e0d17e0987e05e7e,
        0x0257dfed7dfb47df7c7df447df0c7ded57de9d7de667de307ddf97ddc37dd8d7,
        0xdd577dd217dcec7dcb77dc827dc4d7dc187dbe47dbb07db7c7db497db157dae2,
        0x7daaf7da7c7da497da177d9e57d9b37d9817d94f7d91e7d8ed7d8bc7d88b7d85,
        0xa7d82a7d7fa7d7ca7d79a7d76a7d73b7d70b7d6dc7d6ad7d67f7d6507d6227d5,
        0xf37d5c57d5977d56a7d53c7d50f7d4e27d4b57d4887d45b7d42e7d4027d3d67d,
        0x3aa7d37e7d3527d3277d2fb7d2d07d2a57d27a7d24f7d2257d1fa7d1d07d1a67,
        0xd17c7d1527d1287d0ff7d0d57d0ac7d0837d05a7d0317d0097cfe07cfb87cf8f,
        0x7cf677cf3f7cf177cef07cec87cea17ce797ce527ce2b7ce047cdde7cdb77cd9,
        0x17cd6a7cd447cd1e7ccf87ccd27ccac7cc877cc617cc3c7cc177cbf27cbcd7cb,
        0xa87cb837cb5e7cb3a7cb167caf17cacd7caa97ca857ca627ca3e7ca1a7c9f77c,
        0x9d47c9b07c98d7c96a7c9487c9257c9027c8e07c8bd7c89b7c8797c8577c8357,
        0xc8137c7f17c7cf7c7ae7c78c7c76b7c74a7c7297c7087c6e77c6c67c6a57c685,
        0x7c6647c6447c6237c6037c5e37c5c37c5a37c5837c5647c5447c5257c5057c4e,
        0x67c4c77c4a77c4887c4697c44b7c42c7c40d7c3ef7c3d07c3b27c3937c3757c3,
        0x577c3397c31b7c2fd7c2e07c2c27c2a47c2877c26a7c24c7c22f7c2127c1f57c,
        0x1d87c1bb7c19e7c1827c1657c1487c12c7c1107c0f37c0d77c0bb7c09f7c0837,
        0xc0677c04b7c0307c0147bff87bfdd7bfc27bfa67bf8b7bf707bf557bf3a7bf1f,
        0x7bf047bee97becf7beb47be9a7be7f7be657be4b7be307be167bdfc7bde27bdc,
        0x87bdae7bd957bd7b7bd617bd487bd2e7bd157bcfc7bce27bcc97bcb07bc977bc,
        0x7e7bc657bc4c7bc347bc1b7bc027bbea7bbd17bbb97bba17bb887bb707bb587b,
        0xb407bb287bb107baf87bae07bac97bab17ba997ba827ba6a7ba537ba3c7ba247,
        0xba0d7b9f67b9df7b9c87b9b17b99a7b9847b96d7b9567b9407b9297b9137b8fc,
        0x7b8e67b8cf7b8b97b8a37b88d7b8777b8617b84b7b8357b81f7b80a7b7f47b7d,
        0xe7b7c97b7b37b79e7b7887b7737b75e7b7497b7347b71f7b70a7b6f57b6e07b6,
        0xcb7b6b67b6a17b68d7b6787b6647b64f7b63b7b6267b6127b5fe7b5e97b5d57b,
        0x5c17b5ad7b5997b5857b5717b55e7b54a7b5367b5227b50f7b4fb7b4e87b4d47,
        0xb4c17b4ae7b49b7b4877b4747b4617b44e7b43b7b4287b4157b4027b3f07b3dd,
        0x7b3ca7b3b87b3a57b3937b3807b36e7b35b7b3497b3377b3257b3127b3007b2e,
        0xe7b2dc7b2ca7b2b87b2a77b2957b2837b2717b2607b24e7b23d7b22b7b21a7b2,
        0x087b1f77b1e67b1d47b1c37b1b27b1a17b1907b17f7b16e7b15d7b14c7b13c7b,
        0x12b7b11a7b1097b0f97b0e87b0d87b0c77b0b77b0a77b0967b0867b0767b0667,
        0xb0557b0457b0357b0257b0157b0067aff67afe67afd67afc67afb77afa77af98,
        0x7af887af797af697af5a7af4a7af3b7af2c7af1d7af0e7aeff7aeef7aee07aed,
        0x17aec37aeb47aea57ae967ae877ae797ae6a7ae5b7ae4d7ae3e7ae307ae217ae,
        0x137ae057adf67ade87adda7adcc7adbe7adaf7ada17ad937ad857ad787ad6a7a,
        0xd5c7ad4e7ad407ad337ad257ad177ad0a7acfc7acef7ace17acd47acc77acb97,
        0xacac7ac9f7ac927ac857ac777ac6a7ac5d7ac507ac447ac377ac2a7ac1d7ac10,
        0x7ac047abf77abea7abde7abd17abc57abb87abac7ab9f7ab937ab877ab7a7ab6,
        0xe7ab627ab567ab4a7ab3e7ab327ab267ab1a7ab0e7ab027aaf67aaea7aadf7aa,
        0xd37aac77aabc7aab07aaa57aa997aa8e7aa827aa777aa6c7aa607aa557aa4a7a,
        0xa3f7aa347aa287aa1d7aa127aa077a9fd7a9f27a9e77a9dc7a9d17a9c77a9bc7,
        0xa9b17a9a77a99c7a9917a9877a97d7a9727a9687a95d7a9537a9497a93f7a934,
        0x7a92a7a9207a9167a90c7a9027a8f87a8ee7a8e47a8db7a8d17a8c77a8bd7a8b,
        0x47a8aa7a8a07a8977a88d7a8847a87a7a8717a8687a85e7a8557a84c7a8437a8,
        0x397a8307a8277a81e7a8157a80c7a8037a7fa7a7f17a7e97a7e07a7d77a7ce7a,
        0x7c67a7bd7a7b57a7ac7a7a37a79b7a7937a78a7a7827a7797a7717a7697a7617,
        0xa7587a7507a7487a7407a7387a7307a7287a7207a7187a7117a7097a7017a6f9,
        0x7a6f27a6ea7a6e27a6db7a6d37a6cc7a6c47a6bd7a6b67a6ae7a6a77a6a07a69,
        0x97a6917a68a7a6837a67c7a6757a66e7a6677a6607a6597a6527a64c7a6457a6,
        0x3e7a6377a6317a62a7a6247a61d7a6167a6107a60a7a6037a5fd7a5f77a5f07a,
        0x5ea7a5e47a5de7a5d87a5d17a5cb7a5c57a5bf7a5ba7a5b47a5ae7a5a87a5a27,
        0xa59c7a5977a5917a58b7a5867a5807a57b7a5757a5707a56b7a5657a5607a55b,
        0x7a5557a5507a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51e7a51,
        0x97a5157a5107a50b7a5077a5027a4fe7a4f97a4f57a4f07a4ec7a4e77a4e37a4,
        0xdf7a4db7a4d67a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49c7a4997a4957a4927a48e7a48b7a4887a4847a4817,
        0xa47e7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45d7a45a,
        0x7a4577a4547a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 242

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
        checkHeight grid (reachTick 201 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P242
