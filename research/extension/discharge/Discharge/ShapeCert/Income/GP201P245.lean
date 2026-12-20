import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853f6853d7853a48535d8530285297852198518c850ef8504484f8c84ec,
        0x984dfc84d2484c4384b5d84a6f8497d848868478a8468d8458d8448b84388842,
        0x84841818407d83f7a83e7783d7683c7683b7883a7b8398083887837908369c83,
        0x5a9834ba833cc832e0831f8831128302e82f4c82e6d82d9182cb782be082b0a8,
        0x2a38829678289a827ce827058263e82579824b7823f6823388227c821c28210a,
        0x8205481fa181eef81e3f81d9181ce481c3a81b9281aeb81a46819a3819018186,
        0x1817c3817268168b815f181559814c28142d8139a8130781277811e781159810,
        0xcc8104180fb780f2e80ea680e2080d9a80d1680c9380c1280b9180b1280a9380,
        0xa168099a8091f808a48082b807b38073c806c680651805dc80569804f7804858,
        0x0414803a580336802c88025b801ee8018380118800ae800457ffdc7ff757ff0e,
        0x7fea87fe427fddd7fd7a7fd167fcb47fc527fbf17fb907fb307fad17fa727fa1,
        0x47f9b77f95a7f8fe7f8a37f8487f7ee7f7947f73b7f6e27f68a7f6337f5dc7f5,
        0x857f5307f4da7f4867f4317f3de7f38a7f3387f2e57f2947f2427f1f27f1a17f,
        0x1527f1027f0b37f0657f0177efc97ef7c7ef307eee37ee987ee4c7ee017edb77,
        0xed6d7ed237ecd97ec917ec487ec007ebb87eb717eb2a7eae37ea9d7ea577ea11,
        0x7e9cc7e9887e9437e8ff7e8bb7e8787e8357e7f27e7b07e76e7e72c7e6eb7e6a,
        0x97e6697e6287e5e87e5a87e5697e52a7e4eb7e4ac7e46e7e4307e3f27e3b57e3,
        0x787e33b7e2fe7e2c27e2867e24a7e20f7e1d47e1997e15e7e1247e0ea7e0b07e,
        0x0767e03d7e0047dfcb7df937df5b7df227deeb7deb37de7c7de457de0e7ddd77,
        0xdda17dd6b7dd357dcff7dcca7dc957dc607dc2b7dbf67dbc27db8e7db5a7db26,
        0x7daf37dac07da8c7da5a7da277d9f57d9c27d9907d95f7d92d7d8fc7d8ca7d89,
        0x97d8687d8387d8077d7d77d7a77d7777d7487d7187d6e97d6ba7d68b7d65c7d6,
        0x2d7d5ff7d5d17d5a37d5757d5477d51a7d4ec7d4bf7d4927d4657d4387d40c7d,
        0x3e07d3b37d3877d35c7d3307d3047d2d97d2ae7d2837d2587d22d7d2037d1d87,
        0xd1ae7d1847d15a7d1307d1067d0dd7d0b37d08a7d0617d0387d00f7cfe77cfbe,
        0x7cf967cf6e7cf457cf1d7cef67cece7cea67ce7f7ce587ce317ce0a7cde37cdb,
        0xc7cd967cd6f7cd497cd237ccfd7ccd77ccb17cc8b7cc667cc407cc1b7cbf67cb,
        0xd17cbac7cb877cb627cb3e7cb197caf57cad17caad7ca897ca657ca417ca1d7c,
        0x9fa7c9d67c9b37c9907c96d7c94a7c9277c9057c8e27c8c07c89d7c87b7c8597,
        0xc8377c8157c7f37c7d17c7b07c78e7c76d7c74b7c72a7c7097c6e87c6c77c6a7,
        0x7c6867c6657c6457c6247c6047c5e47c5c47c5a47c5847c5647c5457c5257c50,
        0x67c4e67c4c77c4a87c4897c46a7c44b7c42c7c40d7c3ef7c3d07c3b27c3937c3,
        0x757c3577c3397c31b7c2fd7c2df7c2c27c2a47c2877c2697c24c7c22e7c2117c,
        0x1f47c1d77c1ba7c19e7c1817c1647c1487c12b7c10f7c0f27c0d67c0ba7c09e7,
        0xc0827c0667c04a7c02e7c0137bff77bfdc7bfc07bfa57bf8a7bf6f7bf537bf38,
        0x7bf1e7bf037bee87becd7beb37be987be7e7be637be497be2f7be147bdfa7bde,
        0x07bdc67bdad7bd937bd797bd5f7bd467bd2c7bd137bcfa7bce07bcc77bcae7bc,
        0x957bc7c7bc637bc4a7bc317bc197bc007bbe77bbcf7bbb77bb9e7bb867bb6e7b,
        0xb567bb3d7bb257bb0d7baf67bade7bac67baae7ba977ba7f7ba687ba507ba397,
        0xba227ba0b7b9f37b9dc7b9c57b9ae7b9987b9817b96a7b9537b93d7b9267b910,
        0x7b8f97b8e37b8cc7b8b67b8a07b88a7b8747b85e7b8487b8327b81c7b8077b7f,
        0x17b7db7b7c67b7b07b79b7b7857b7707b75b7b7467b7307b71b7b7067b6f17b6,
        0xdc7b6c87b6b37b69e7b6897b6757b6607b64c7b6377b6237b60e7b5fa7b5e67b,
        0x5d27b5be7b5aa7b5967b5827b56e7b55a7b5467b5337b51f7b50b7b4f87b4e47,
        0xb4d17b4be7b4aa7b4977b4847b4717b45d7b44a7b4377b4247b4127b3ff7b3ec,
        0x7b3d97b3c77b3b47b3a17b38f7b37c7b36a7b3587b3457b3337b3217b30f7b2f,
        0xd7b2eb7b2d97b2c77b2b57b2a37b2917b27f7b26e7b25c7b24a7b2397b2277b2,
        0x167b2047b1f37b1e27b1d17b1bf7b1ae7b19d7b18c7b17b7b16a7b1597b1487b,
        0x1387b1277b1167b1067b0f57b0e47b0d47b0c37b0b37b0a37b0927b0827b0727,
        0xb0627b0527b0417b0317b0217b0127b0027aff27afe27afd27afc37afb37afa3,
        0x7af947af847af757af657af567af477af377af287af197af0a7aefb7aeec7aed,
        0xd7aece7aebf7aeb07aea17ae927ae837ae757ae667ae577ae497ae3a7ae2c7ae,
        0x1d7ae0f7ae017adf27ade47add67adc87adba7adac7ad9d7ad907ad827ad747a,
        0xd667ad587ad4a7ad3c7ad2f7ad217ad147ad067acf87aceb7acde7acd07acc37,
        0xacb57aca87ac9b7ac8e7ac817ac747ac677ac5a7ac4d7ac407ac337ac267ac19,
        0x7ac0c7ac007abf37abe67abda7abcd7abc17abb47aba87ab9b7ab8f7ab837ab7,
        0x77ab6a7ab5e7ab527ab467ab3a7ab2e7ab227ab167ab0a7aafe7aaf27aae77aa,
        0xdb7aacf7aac47aab87aaac7aaa17aa957aa8a7aa7f7aa737aa687aa5d7aa517a,
        0xa467aa3b7aa307aa257aa1a7aa0f7aa047a9f97a9ee7a9e37a9d87a9ce7a9c37,
        0xa9b87a9ae7a9a37a9987a98e7a9837a9797a96f7a9647a95a7a9507a9457a93b,
        0x7a9317a9277a91d7a9137a9097a8ff7a8f57a8eb7a8e17a8d77a8cd7a8c47a8b,
        0xa7a8b07a8a77a89d7a8937a88a7a8807a8777a86e7a8647a85b7a8527a8487a8,
        0x3f7a8367a82d7a8247a81b7a8127a8097a8007a7f77a7ee7a7e57a7dd7a7d47a,
        0x7cb7a7c37a7ba7a7b17a7a97a7a07a7987a78f7a7877a77f7a7767a76e7a7667,
        0xa75e7a7557a74d7a7457a73d7a7357a72d7a7257a71d7a7157a70e7a7067a6fe,
        0x7a6f67a6ef7a6e77a6df7a6d87a6d07a6c97a6c17a6ba7a6b37a6ab7a6a47a69,
        0xd7a6967a68e7a6877a6807a6797a6727a66b7a6647a65d7a6567a6507a6497a6,
        0x427a63b7a6357a62e7a6277a6217a61a7a6147a60d7a6077a6017a5fa7a5f47a,
        0x5ee7a5e77a5e17a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ab7a5a67,
        0xa5a07a59a7a5947a58f7a5897a5847a57e7a5797a5737a56e7a5687a5637a55e,
        0x7a5587a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5177a5137a50e7a5097a5057a5007a4fc7a4f77a4f37a4ee7a4ea7a4e67a4,
        0xe17a4dd7a4d97a4d57a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa47f7a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44b7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fb853e6853bd853808532f852cd85258851d28513d8509984fe884f2a84e6,
        0x284d8f84cb384bcf84ae5849f584900848078470a8460c8450b8440884305842,
        0x01840fd83ffa83ef783df583cf483bf583af8839fc839028380a837158362183,
        0x53083442833558326b831848309f82fbc82edc82dfe82d2382c4b82b7482aa08,
        0x29cf829008283382769826a1825db825178245682397822da8221f82166820af,
        0x81ffa81f4781e9681de781d3a81c8f81be581b3e81a98819f481951818b08181,
        0x181774816d88163d815a58150d81478813e381350812bf8122e811a081112810,
        0x8680ffb80f7280eea80e6280ddd80d5880cd580c5280bd180b5180ad280a5480,
        0x9d88095c808e180868807ef80777807018068b80616805a280530804be8044c8,
        0x03dc8036d802ff8029180224801b88014d800e380079800107ffa87ff417feda,
        0x7fe757fe107fdab7fd487fce57fc837fc217fbc07fb607fb007faa17fa437f9e,
        0x67f9897f92c7f8d07f8757f81b7f7c17f7677f70e7f6b67f65e7f6077f5b07f5,
        0x5a7f5057f4b07f45b7f4077f3b47f3617f30e7f2bc7f26b7f21a7f1c97f1797f,
        0x12a7f0db7f08c7f03e7eff07efa37ef567ef097eebd7ee727ee277eddc7ed927,
        0xed487ecfe7ecb57ec6c7ec247ebdc7eb947eb4d7eb067eac07ea7a7ea347e9ef,
        0x7e9aa7e9657e9217e8dd7e8997e8567e8137e7d17e78f7e74d7e70b7e6ca7e68,
        0x97e6487e6087e5c87e5897e5497e50a7e4cb7e48d7e44f7e4117e3d37e3967e3,
        0x597e31d7e2e07e2a47e2687e22d7e1f17e1b67e17c7e1417e1077e0cd7e0937e,
        0x05a7e0217dfe87dfaf7df777df3e7df077decf7de977de607de297ddf37ddbc7,
        0xdd867dd507dd1a7dce47dcaf7dc7a7dc457dc107dbdc7dba87db747db407db0c,
        0x7dad97daa67da737da407da0e7d9db7d9a97d9777d9467d9147d8e37d8b27d88,
        0x17d8507d8207d7ef7d7bf7d78f7d75f7d7307d7007d6d17d6a27d6737d6457d6,
        0x167d5e87d5ba7d58c7d55e7d5307d5037d4d67d4a87d47c7d44f7d4227d3f67d,
        0x3ca7d39d7d3717d3467d31a7d2ef7d2c37d2987d26d7d2427d2187d1ed7d1c37,
        0xd1997d16f7d1457d11b7d0f17d0c87d09f7d0767d04d7d0247cffb7cfd27cfaa,
        0x7cf827cf597cf317cf0a7cee27ceba7ce937ce6b7ce447ce1d7cdf67cdcf7cda,
        0x97cd827cd5c7cd367cd107ccea7ccc47cc9e7cc787cc537cc2d7cc087cbe37cb,
        0xbe7cb997cb747cb507cb2b7cb077cae37cabf7ca9b7ca777ca537ca2f7ca0c7c,
        0x9e87c9c57c9a27c97f7c95c7c9397c9167c8f37c8d17c8ae7c88c7c86a7c8487,
        0xc8267c8047c7e27c7c07c79f7c77d7c75c7c73b7c71a7c6f97c6d87c6b77c696,
        0x7c6767c6557c6357c6147c5f47c5d47c5b47c5947c5747c5557c5357c5157c4f,
        0x67c4d77c4b77c4987c4797c45a7c43b7c41d7c3fe7c3e07c3c17c3a37c3847c3,
        0x667c3487c32a7c30c7c2ee7c2d17c2b37c2957c2787c25a7c23d7c2207c2037c,
        0x1e67c1c97c1ac7c18f7c1727c1567c1397c11d7c1007c0e47c0c87c0ac7c0907,
        0xc0747c0587c03c7c0217c0057bfe97bfce7bfb37bf977bf7c7bf617bf467bf2b,
        0x7bf107bef57bedb7bec07bea57be8b7be707be567be3c7be217be077bded7bdd,
        0x37bdb97bda07bd867bd6c7bd537bd397bd207bd067bced7bcd47bcba7bca17bc,
        0x887bc6f7bc577bc3e7bc257bc0c7bbf47bbdb7bbc37bbaa7bb927bb7a7bb627b,
        0xb497bb317bb197bb027baea7bad27baba7baa37ba8b7ba747ba5c7ba457ba2d7,
        0xba167b9ff7b9e87b9d17b9ba7b9a37b98c7b9757b95f7b9487b9317b91b7b904,
        0x7b8ee7b8d87b8c17b8ab7b8957b87f7b8697b8537b83d7b8277b8117b7fc7b7e,
        0x67b7d07b7bb7b7a57b7907b77b7b7657b7507b73b7b7267b7117b6fc7b6e77b6,
        0xd27b6bd7b6a87b6947b67f7b66a7b6567b6417b62d7b6197b6047b5f07b5dc7b,
        0x5c87b5b47b5a07b58c7b5787b5647b5507b53c7b5297b5157b5027b4ee7b4db7,
        0xb4c77b4b47b4a17b48d7b47a7b4677b4547b4417b42e7b41b7b4087b3f57b3e3,
        0x7b3d07b3bd7b3ab7b3987b3867b3737b3617b34e7b33c7b32a7b3187b3067b2f,
        0x47b2e27b2d07b2be7b2ac7b29a7b2887b2767b2657b2537b2427b2307b21f7b2,
        0x0d7b1fc7b1eb7b1d97b1c87b1b77b1a67b1957b1847b1737b1627b1517b1407b,
        0x12f7b11f7b10e7b0fd7b0ed7b0dc7b0cc7b0bb7b0ab7b09a7b08a7b07a7b06a7,
        0xb05a7b04a7b0397b0297b0197b00a7affa7afea7afda7afca7afbb7afab7af9b,
        0x7af8c7af7c7af6d7af5e7af4e7af3f7af307af207af117af027aef37aee47aed,
        0x57aec67aeb77aea87ae9a7ae8b7ae7c7ae6d7ae5f7ae507ae427ae337ae257ae,
        0x167ae087adfa7adeb7addd7adcf7adc17adb37ada57ad967ad897ad7b7ad6d7a,
        0xd5f7ad517ad437ad367ad287ad1a7ad0d7acff7acf27ace47acd77acc97acbc7,
        0xacaf7aca27ac947ac877ac7a7ac6d7ac607ac537ac467ac397ac2c7ac207ac13,
        0x7ac067abf97abed7abe07abd47abc77abbb7abae7aba27ab957ab897ab7d7ab7,
        0x07ab647ab587ab4c7ab407ab347ab287ab1c7ab107ab047aaf87aaed7aae17aa,
        0xd57aac97aabe7aab27aaa77aa9b7aa907aa847aa797aa6e7aa627aa577aa4c7a,
        0xa417aa357aa2a7aa1f7aa147aa097a9fe7a9f37a9e97a9de7a9d37a9c87a9be7,
        0xa9b37a9a87a99e7a9937a9897a97e7a9747a9697a95f7a9557a94a7a9407a936,
        0x7a92c7a9227a9187a90e7a9047a8fa7a8f07a8e67a8dc7a8d27a8c87a8bf7a8b,
        0x57a8ab7a8a27a8987a88f7a8857a87c7a8727a8697a8607a8567a84d7a8447a8,
        0x3b7a8327a8287a81f7a8167a80d7a8047a7fb7a7f37a7ea7a7e17a7d87a7d07a,
        0x7c77a7be7a7b67a7ad7a7a47a79c7a7947a78b7a7837a77a7a7727a76a7a7627,
        0xa7597a7517a7497a7417a7397a7317a7297a7217a7197a7127a70a7a7027a6fa,
        0x7a6f37a6eb7a6e37a6dc7a6d47a6cd7a6c57a6be7a6b67a6af7a6a87a6a07a69,
        0x97a6927a68b7a6847a67d7a6767a66f7a6687a6617a65a7a6537a64c7a6457a6,
        0x3f7a6387a6317a62b7a6247a61e7a6177a6117a60a7a6047a5fd7a5f77a5f17a,
        0x5eb7a5e47a5de7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5ae7a5a87a5a37,
        0xa59d7a5977a5927a58c7a5867a5817a57b7a5767a5707a56b7a5667a5607a55b,
        0x7a5567a5517a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51f7a51,
        0xa7a5157a5107a50c7a5077a5027a4fe7a4f97a4f57a4f07a4ec7a4e87a4e37a4,
        0xdf7a4db7a4d77a4d37a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b77a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49c7a4997a4957a4927a48e7a48b7a4887a4847a4817,
        0xa47e7a47b7a4777a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 245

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
        checkHeight grid (reachTick 201 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P245
