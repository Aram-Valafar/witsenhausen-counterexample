import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bfc84bee84bd884bb884b9184b6184b2884ae884aa084a50849f98499,
        0xb84936848cb8485a847e484768846e884662845d88454b844ba844268438e842,
        0xf384256841b7841168407383fce83f2883e8283dd983d3183c8783bde83b3483,
        0xa89839df839348388a837e0837368368d835e48353b83494833ed83346832a18,
        0x31fc83158830b58301382f7282ed182e3282d9482cf782c5a82bbf82b2582a8c,
        0x829f48295d828c7828338279f8270c8267b825eb8255b824cd82440823b48232,
        0x88229e822158218d821078208181ffc81f7881ef581e7381df281d7281cf381c,
        0x7581bf881b7c81b0181a8781a0d819958191d818a681831817bc81748816d481,
        0x662815f08158081510814a081432813c481358812ec8128081216811ac811438,
        0x10da810738100c80fa680f4080edb80e7780e1480db180d4f80ced80c8c80c2c,
        0x80bcc80b6d80b0f80ab180a54809f78099b80940808e58088b80831807d88077,
        0xf80727806d08067980622805cc8057780522804ce8047a80426803d380381803,
        0x2f802dd8028c8023c801ec8019c8014d800fe800b080062800157ffc87ff7b7f,
        0xf2f7fee37fe987fe4d7fe037fdb97fd6f7fd267fcdd7fc947fc4c7fc047fbbd7,
        0xfb767fb2f7fae97faa37fa5e7fa197f9d47f98f7f94b7f9087f8c47f8817f83e,
        0x7f7fc7f7ba7f7787f7367f6f57f6b57f6747f6347f5f47f5b47f5757f5367f4f,
        0x87f4b97f47b7f43d7f4007f3c37f3867f3497f30d7f2d17f2957f25a7f21e7f1,
        0xe37f1a97f16e7f1347f0fa7f0c07f0877f04e7f0157efdc7efa47ef6c7ef347e,
        0xefc7eec57ee8e7ee577ee207edea7edb37ed7d7ed487ed127ecdd7eca87ec737,
        0xec3e7ec0a7ebd67eba27eb6e7eb3a7eb077ead47eaa17ea6e7ea3c7ea097e9d7,
        0x7e9a57e9747e9427e9117e8e07e8af7e87e7e84e7e81d7e7ed7e7bd7e78d7e75,
        0xe7e72f7e6ff7e6d07e6a17e6737e6447e6167e5e87e5ba7e58c7e55f7e5317e5,
        0x047e4d77e4aa7e47d7e4517e4247e3f87e3cc7e3a07e3747e3497e31d7e2f27e,
        0x2c77e29c7e2717e2467e21c7e1f27e1c77e19d7e1737e14a7e1207e0f77e0cd7,
        0xe0a47e07b7e0527e02a7e0017dfd97dfb07df887df607df387df117dee97dec2,
        0x7de9a7de737de4c7de257ddff7ddd87ddb17dd8b7dd657dd3f7dd197dcf37dcc,
        0xd7dca87dc827dc5d7dc387dc127dbed7dbc97dba47db7f7db5b7db367db127da,
        0xee7daca7daa67da827da5f7da3b7da187d9f57d9d17d9ae7d98b7d9697d9467d,
        0x9237d9017d8de7d8bc7d89a7d8787d8567d8347d8127d7f17d7cf7d7ae7d78c7,
        0xd76b7d74a7d7297d7087d6e77d6c77d6a67d6867d6657d6457d6257d6057d5e5,
        0x7d5c57d5a57d5857d5667d5467d5277d5087d4e87d4c97d4aa7d48b7d46d7d44,
        0xe7d42f7d4117d3f27d3d47d3b67d3977d3797d35b7d33e7d3207d3027d2e47d2,
        0xc77d2a97d28c7d26f7d2527d2347d2177d1fb7d1de7d1c17d1a47d1887d16b7d,
        0x14f7d1337d1167d0fa7d0de7d0c27d0a67d08a7d06f7d0537d0377d01c7d0007,
        0xcfe57cfca7cfaf7cf947cf797cf5e7cf437cf287cf0d7cef37ced87cebe7cea3,
        0x7ce897ce6f7ce547ce3a7ce207ce067cdec7cdd37cdb97cd9f7cd867cd6c7cd5,
        0x37cd397cd207cd077ccee7ccd57ccbc7cca37cc8a7cc717cc597cc407cc277cc,
        0x0f7cbf67cbde7cbc67cbae7cb957cb7d7cb657cb4d7cb357cb1e7cb067caee7c,
        0xad77cabf7caa87ca907ca797ca627ca4a7ca337ca1c7ca057c9ee7c9d77c9c07,
        0xc9aa7c9937c97c7c9667c94f7c9397c9237c90c7c8f67c8e07c8ca7c8b47c89e,
        0x7c8887c8727c85c7c8467c8307c81b7c8057c7f07c7da7c7c57c7b07c79a7c78,
        0x57c7707c75b7c7467c7317c71c7c7077c6f27c6de7c6c97c6b47c6a07c68b7c6,
        0x777c6627c64e7c63a7c6257c6117c5fd7c5e97c5d57c5c17c5ad7c5997c5867c,
        0x5727c55e7c54b7c5377c5247c5107c4fd7c4e97c4d67c4c37c4b07c49d7c48a7,
        0xc4777c4647c4517c43e7c42b7c4187c4067c3f37c3e07c3ce7c3bb7c3a97c397,
        0x7c3847c3727c3607c34e7c33b7c3297c3177c3057c2f37c2e27c2d07c2be7c2a,
        0xc7c29b7c2897c2777c2667c2547c2437c2327c2207c20f7c1fe7c1ed7c1dc7c1,
        0xcb7c1ba7c1a97c1987c1877c1767c1657c1547c1447c1337c1237c1127c1017c,
        0x0f17c0e17c0d07c0c07c0b07c0a07c08f7c07f7c06f7c05f7c04f7c03f7c02f7,
        0xc0207c0107c0007bff07bfe17bfd17bfc27bfb27bfa37bf937bf847bf757bf65,
        0x7bf567bf477bf387bf297bf197bf0a7befc7beed7bede7becf7bec07beb17bea,
        0x37be947be857be777be687be5a7be4b7be3d7be2f7be207be127be047bdf67bd,
        0xe87bdda7bdcb7bdbd7bdb07bda27bd947bd867bd787bd6a7bd5d7bd4f7bd417b,
        0xd347bd267bd197bd0b7bcfe7bcf17bce37bcd67bcc97bcbc7bcae7bca17bc947,
        0xbc877bc7a7bc6d7bc607bc547bc477bc3a7bc2d7bc217bc147bc077bbfb7bbee,
        0x7bbe27bbd57bbc97bbbc7bbb07bba47bb987bb8b7bb7f7bb737bb677bb5b7bb4,
        0xf7bb437bb377bb2b7bb1f7bb147bb087bafc7baf07bae57bad97bace7bac27ba,
        0xb77baab7baa07ba947ba897ba7e7ba737ba677ba5c7ba517ba467ba3b7ba307b,
        0xa257ba1a7ba0f7ba047b9f97b9ef7b9e47b9d97b9cf7b9c47b9b97b9af7b9a47,
        0xb99a7b9907b9857b97b7b9707b9667b95c7b9527b9487b93e7b9337b9297b91f,
        0x7b9157b90c7b9027b8f87b8ee7b8e47b8da7b8d17b8c77b8be7b8b47b8aa7b8a,
        0x17b8977b88e7b8857b87b7b8727b8697b85f7b8567b84d7b8447b83b7b8327b8,
        0x297b8207b8177b80e7b8057b7fc7b7f47b7eb7b7e27b7d97b7d17b7c87b7c07b,
        0x7b77b7af7b7a67b79e7b7957b78d7b7857b77d7b7747b76c7b7647b75c7b7547,
        0xb74c7b7447b73c7b7347b72c7b7247b71c7b7157b70d7b7057b6fd7b6f67b6ee,
        0x7b6e77b6df7b6d87b6d07b6c97b6c27b6ba7b6b37b6ac7b6a47b69d7b6967b68,
        0xf7b6887b6817b67a7b6737b66c7b6657b65e7b6587b6517b64a7b6437b63d7b6,
        0x367b6307b6297b6237b61c7b6167b60f7b6097b6037b5fc7b5f67b5f07b5ea7b,
        0x5e47b5dd7b5d77b5d17b5cb7b5c57b5c07b5ba7b5b47b5ae7b5a87b5a37b59d7,
        0xb5977b5927b58c7b5877b5817b57c7b5767b5717b56b7b5667b5617b55c7b556,
        0x7b5517b54c7b5477b5427b53d7b5387b5337b52e7b5297b5257b5207b51b7b51,
        0x67b5127b50d7b5087b5047b4ff7b4fb7b4f67b4f27b4ee7b4e97b4e57b4e17b4,
        0xdd7b4d87b4d47b4d07b4cc7b4c87b4c47b4c07b4bc7b4b97b4b57b4b17b4ad7b,
        0x4a97b4a67b4a27b49f7b49b7b4977b4947b4917b48d7b48a7b4877b4837b4807,
        0xb47d7b47a7b4777b4737b4707b46d7b46a7b4677b4657b4627b45f7b45c7b459,
        0x7b4577b4547b4527b44f7b44c7b44a7b4477b4457b4437b4407b43e7b43c7b43,
        0xa7b4377b4357b4337b4317b42f7b42d7b42b7b4297b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfe84bf584be384bc884ba484b7984b4484b0884ac484a7884a24849ca8496,
        0x884901848938481f847a684728846a58461d84591845028446f843d984340842,
        0xa48420684166840c48402083f7b83ed583e2d83d8583cdc83c3283b8883ade83,
        0xa3383989838de838348378a836e1836388358f834e78344083399832f38324e8,
        0x31a9831068306382fc282f2182e8182de282d4582ca882c0c82b7282ad882a40,
        0x829a8829128287d827e882755826c382632825a28251482486823f98236e822e,
        0x38225a821d18214a820c38203e81fba81f3681eb481e3281db281d3281cb481c,
        0x3681bba81b3e81ac381a4a819d181959818e28186b817f6817818170e8169b81,
        0x629815b881547814d881469813fb8138e81321812b68124b811e1811778110e8,
        0x10a68103f80fd980f7380f0e80ea980e4580de280d8080d1e80cbc80c5c80bfc,
        0x80b9d80b3e80ae080a8280a26809c98096e80912808b88085e80804807ab8075,
        0x3806fb806a48064d805f7805a18054c804f8804a380450803fd803aa80358803,
        0x06802b58026480214801c48017480126800d7800898003b7ffee7ffa17ff557f,
        0xf097febe7fe737fe287fdde7fd947fd4a7fd017fcb87fc707fc287fbe17fb9a7,
        0xfb537fb0c7fac67fa817fa3b7f9f67f9b27f96d7f9297f8e67f8a27f8607f81d,
        0x7f7db7f7997f7577f7167f6d57f6947f6547f6147f5d47f5957f5567f5177f4d,
        0x87f49a7f45c7f41f7f3e17f3a47f3677f32b7f2ef7f2b37f2777f23c7f2017f1,
        0xc67f18b7f1517f1177f0dd7f0a47f06a7f0317eff97efc07ef887ef507ef187e,
        0xee17eea97ee727ee3b7ee057edce7ed987ed627ed2d7ecf77ecc27ec8d7ec587,
        0xec247ebf07ebbc7eb887eb547eb217eaed7eaba7ea887ea557ea227e9f07e9be,
        0x7e98c7e95b7e9297e8f87e8c77e8967e8667e8357e8057e7d57e7a57e7767e74,
        0x67e7177e6e87e6b97e68a7e65c7e62d7e5ff7e5d17e5a37e5757e5487e51a7e4,
        0xed7e4c07e4947e4677e43a7e40e7e3e27e3b67e38a7e35e7e3337e3077e2dc7e,
        0x2b17e2867e25c7e2317e2077e1dc7e1b27e1887e15f7e1357e10b7e0e27e0b97,
        0xe0907e0677e03e7e0157dfed7dfc57df9c7df747df4c7df257defd7ded57deae,
        0x7de877de607de397de127ddeb7ddc57dd9e7dd787dd527dd2c7dd067dce07dcb,
        0xa7dc957dc6f7dc4a7dc257dc007dbdb7dbb67db927db6d7db497db247db007da,
        0xdc7dab87da947da717da4d7da2a7da067d9e37d9c07d99d7d97a7d9577d9347d,
        0x9127d8ef7d8cd7d8ab7d8897d8677d8457d8237d8017d7e07d7be7d79d7d77c7,
        0xd75b7d73a7d7197d6f87d6d77d6b67d6967d6757d6557d6357d6157d5f57d5d5,
        0x7d5b57d5957d5767d5567d5377d5177d4f87d4d97d4ba7d49b7d47c7d45d7d43,
        0xf7d4207d4017d3e37d3c57d3a77d3887d36a7d34c7d32f7d3117d2f37d2d67d2,
        0xb87d29b7d27d7d2607d2437d2267d2097d1ec7d1cf7d1b37d1967d1797d15d7d,
        0x1417d1247d1087d0ec7d0d07d0b47d0987d07c7d0617d0457d02a7d00e7cff37,
        0xcfd77cfbc7cfa17cf867cf6b7cf507cf357cf1b7cf007cee57cecb7ceb07ce96,
        0x7ce7c7ce617ce477ce2d7ce137cdf97cde07cdc67cdac7cd937cd797cd607cd4,
        0x67cd2d7cd147ccfa7cce17ccc87ccaf7cc967cc7e7cc657cc4c7cc347cc1b7cc,
        0x037cbea7cbd27cbba7cba17cb897cb717cb597cb417cb2a7cb127cafa7cae27c,
        0xacb7cab37ca9c7ca857ca6d7ca567ca3f7ca287ca117c9fa7c9e37c9cc7c9b57,
        0xc99e7c9887c9717c95b7c9447c92e7c9177c9017c8eb7c8d57c8bf7c8a97c893,
        0x7c87d7c8677c8517c83b7c8267c8107c7fb7c7e57c7d07c7ba7c7a57c7907c77,
        0xb7c7657c7507c73b7c7267c7117c6fd7c6e87c6d37c6bf7c6aa7c6957c6817c6,
        0x6c7c6587c6447c6307c61b7c6077c5f37c5df7c5cb7c5b77c5a37c5907c57c7c,
        0x5687c5547c5417c52d7c51a7c5067c4f37c4e07c4cd7c4b97c4a67c4937c4807,
        0xc46d7c45a7c4477c4347c4227c40f7c3fc7c3ea7c3d77c3c57c3b27c3a07c38d,
        0x7c37b7c3697c3577c3447c3327c3207c30e7c2fc7c2eb7c2d97c2c77c2b57c2a,
        0x37c2927c2807c26f7c25d7c24c7c23a7c2297c2187c2067c1f57c1e47c1d37c1,
        0xc27c1b17c1a07c18f7c17e7c16e7c15d7c14c7c13b7c12b7c11a7c10a7c0f97c,
        0x0e97c0d87c0c87c0b87c0a87c0977c0877c0777c0677c0577c0477c0377c0287,
        0xc0187c0087bff87bfe97bfd97bfc97bfba7bfaa7bf9b7bf8c7bf7c7bf6d7bf5e,
        0x7bf4e7bf3f7bf307bf217bf127bf037bef47bee57bed67bec77beb97beaa7be9,
        0xb7be8d7be7e7be707be617be537be447be367be287be197be0b7bdfd7bdef7bd,
        0xe17bdd27bdc47bdb67bda97bd9b7bd8d7bd7f7bd717bd647bd567bd487bd3b7b,
        0xd2d7bd207bd127bd057bcf77bcea7bcdd7bccf7bcc27bcb57bca87bc9b7bc8e7,
        0xbc817bc747bc677bc5a7bc4d7bc407bc347bc277bc1a7bc0e7bc017bbf47bbe8,
        0x7bbdb7bbcf7bbc37bbb67bbaa7bb9e7bb927bb857bb797bb6d7bb617bb557bb4,
        0x97bb3d7bb317bb257bb197bb0e7bb027baf67baeb7badf7bad37bac87babc7ba,
        0xb17baa57ba9a7ba8f7ba837ba787ba6d7ba627ba577ba4c7ba407ba357ba2a7b,
        0xa207ba157ba0a7b9ff7b9f47b9e97b9df7b9d47b9c97b9bf7b9b47b9aa7b99f7,
        0xb9957b98a7b9807b9767b96b7b9617b9577b94d7b9437b9387b92e7b9247b91a,
        0x7b9107b9077b8fd7b8f37b8e97b8df7b8d67b8cc7b8c27b8b97b8af7b8a67b89,
        0xc7b8937b8897b8807b8777b86d7b8647b85b7b8527b8497b83f7b8367b82d7b8,
        0x247b81b7b8127b80a7b8017b7f87b7ef7b7e67b7de7b7d57b7cd7b7c47b7bb7b,
        0x7b37b7aa7b7a27b79a7b7917b7897b7817b7787b7707b7687b7607b7587b7507,
        0xb7487b7407b7387b7307b7287b7207b7187b7117b7097b7017b6fa7b6f27b6eb,
        0x7b6e37b6db7b6d47b6cd7b6c57b6be7b6b77b6af7b6a87b6a17b69a7b6937b68,
        0xc7b6847b67d7b6777b6707b6697b6627b65b7b6547b64d7b6477b6407b6397b6,
        0x337b62c7b6267b61f7b6197b6127b60c7b6067b5ff7b5f97b5f37b5ed7b5e77b,
        0x5e07b5da7b5d47b5ce7b5c87b5c27b5bd7b5b77b5b17b5ab7b5a57b5a07b59a7,
        0xb5947b58f7b5897b5847b57e7b5797b5737b56e7b5697b5637b55e7b5597b554,
        0x7b54f7b54a7b5457b53f7b53b7b5367b5317b52c7b5277b5227b51d7b5197b51,
        0x47b50f7b50b7b5067b5027b4fd7b4f97b4f47b4f07b4ec7b4e77b4e37b4df7b4,
        0xdb7b4d67b4d27b4ce7b4ca7b4c67b4c27b4be7b4ba7b4b77b4b37b4af7b4ab7b,
        0x4a87b4a47b4a07b49d7b4997b4967b4927b48f7b48c7b4887b4857b4827b47e7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4607b45e7b45b7b458,
        0x7b4557b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4367b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4217b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 243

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
        checkHeight grid (reachTick 205 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P243
