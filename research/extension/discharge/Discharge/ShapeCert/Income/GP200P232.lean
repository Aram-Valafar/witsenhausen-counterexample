import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P232

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000081ffe81ff981ff181fe581fd681fc481fae81f9681f7a81f5b81f3981f1,
        0x481eec81ec181e9381e6381e3081dfa81dc181d8681d4981d0981cc781c8381c,
        0x3c81bf481ba981b5d81b0f81abf81a6d81a1a819c58196e81916818bd8186381,
        0x807817ab8174d816ee8168e8162e815cc8156a81507814a38143f813da813758,
        0x130f812a881242811db811738110b810a38103b80fd380f6a80f0280e9980e30,
        0x80dc880d5f80cf680c8d80c2580bbc80b5480aeb80a8380a1b809b38094c808e,
        0x48087d80816807af80749806e38067d80617805b28054d804e88048480420803,
        0xbc80359802f68029380231801cf8016e8010d800ac8004b7ffeb7ff8c7ff2d7f,
        0xece7fe6f7fe117fdb47fd577fcfa7fc9d7fc417fbe67fb8b7fb307fad67fa7c7,
        0xfa227f9c97f9707f9187f8c07f8687f8117f7ba7f7647f70e7f6b97f6647f60f,
        0x7f5ba7f5677f5137f4c07f46d7f41b7f3c97f3777f3267f2d57f2847f2347f1e,
        0x57f1957f1467f0f87f0a97f05c7f00e7efc17ef747ef287eedc7ee907ee447ed,
        0xf97edaf7ed647ed1a7ecd17ec877ec3e7ebf67ebae7eb667eb1e7ead77ea907e,
        0xa497ea037e9bd7e9777e9317e8ec7e8a87e8637e81f7e7db7e7987e7547e7117,
        0xe6cf7e68c7e64a7e6087e5c77e5867e5457e5047e4c47e4847e4447e4047e3c5,
        0x7e3867e3487e3097e2cb7e28d7e24f7e2127e1d57e1987e15b7e11f7e0e37e0a,
        0x77e06c7e0307dff57dfba7df807df457df0b7ded17de987de5e7de257ddec7dd,
        0xb47dd7b7dd437dd0b7dcd37dc9b7dc647dc2d7dbf67dbbf7db897db537db1d7d,
        0xae77dab17da7c7da477da127d9dd7d9a87d9747d9407d90c7d8d87d8a57d8717,
        0xd83e7d80b7d7d87d7a67d7737d7417d70f7d6dd7d6ac7d67a7d6497d6187d5e7,
        0x7d5b67d5867d5567d5257d4f57d4c67d4967d4677d4377d4087d3d97d3aa7d37,
        0xc7d34d7d31f7d2f17d2c37d2957d2687d23a7d20d7d1e07d1b37d1867d15a7d1,
        0x2d7d1017d0d57d0a97d07d7d0517d0267cffa7cfcf7cfa47cf797cf4e7cf247c,
        0xef97cecf7cea57ce7a7ce517ce277cdfd7cdd47cdaa7cd817cd587cd2f7cd067,
        0xccde7ccb57cc8d7cc657cc3c7cc147cbed7cbc57cb9d7cb767cb4f7cb277cb00,
        0x7cad97cab37ca8c7ca657ca3f7ca197c9f37c9cd7c9a77c9817c95b7c9367c91,
        0x07c8eb7c8c67c8a17c87c7c8577c8327c80d7c7e97c7c57c7a07c77c7c7587c7,
        0x347c7117c6ed7c6c97c6a67c6827c65f7c63c7c6197c5f67c5d37c5b17c58e7c,
        0x56c7c5497c5277c5057c4e37c4c17c49f7c47d7c45c7c43a7c4197c3f77c3d67,
        0xc3b57c3947c3737c3527c3327c3117c2f17c2d07c2b07c2907c26f7c24f7c22f,
        0x7c2107c1f07c1d07c1b17c1917c1727c1537c1337c1147c0f57c0d67c0b87c09,
        0x97c07a7c05c7c03d7c01f7c0017bfe27bfc47bfa67bf887bf6b7bf4d7bf2f7bf,
        0x127bef47bed77beba7be9c7be7f7be627be457be287be0b7bdef7bdd27bdb67b,
        0xd997bd7d7bd607bd447bd287bd0c7bcf07bcd47bcb87bc9d7bc817bc657bc4a7,
        0xbc2e7bc137bbf87bbdd7bbc17bba67bb8b7bb717bb567bb3b7bb207bb067baeb,
        0x7bad17bab77ba9c7ba827ba687ba4e7ba347ba1a7ba007b9e67b9cd7b9b37b99,
        0xa7b9807b9677b94d7b9347b91b7b9027b8e97b8d07b8b77b89e7b8857b86d7b8,
        0x547b83b7b8237b80a7b7f27b7da7b7c27b7a97b7917b7797b7617b7497b7327b,
        0x71a7b7027b6eb7b6d37b6bb7b6a47b68d7b6757b65e7b6477b6307b6197b6027,
        0xb5eb7b5d47b5bd7b5a77b5907b5797b5637b54c7b5367b5207b5097b4f37b4dd,
        0x7b4c77b4b17b49b7b4857b46f7b4597b4437b42e7b4187b4037b3ed7b3d87b3c,
        0x27b3ad7b3987b3827b36d7b3587b3437b32e7b3197b3047b2f07b2db7b2c67b2,
        0xb27b29d7b2897b2747b2607b24b7b2377b2237b20f7b1fb7b1e67b1d27b1be7b,
        0x1ab7b1977b1837b16f7b15c7b1487b1347b1217b10d7b0fa7b0e77b0d37b0c07,
        0xb0ad7b09a7b0877b0747b0617b04e7b03b7b0287b0157b0027aff07afdd7afcb,
        0x7afb87afa67af937af817af6f7af5c7af4a7af387af267af147af027aef07aed,
        0xe7aecc7aeba7aea97ae977ae857ae747ae627ae517ae3f7ae2e7ae1c7ae0b7ad,
        0xfa7ade97add87adc67adb57ada47ad937ad827ad727ad617ad507ad3f7ad2f7a,
        0xd1e7ad0d7acfd7acec7acdc7accc7acbb7acab7ac9b7ac8b7ac7a7ac6a7ac5a7,
        0xac4a7ac3a7ac2a7ac1a7ac0b7abfb7abeb7abdb7abcc7abbc7abad7ab9d7ab8e,
        0x7ab7e7ab6f7ab607ab507ab417ab327ab237ab147ab057aaf67aae77aad87aac,
        0x97aaba7aaab7aa9c7aa8e7aa7f7aa707aa627aa537aa457aa367aa287aa1a7aa,
        0x0b7a9fd7a9ef7a9e17a9d37a9c57a9b67a9a87a99b7a98d7a97f7a9717a9637a,
        0x9557a9487a93a7a92c7a91f7a9117a9047a8f67a8e97a8dc7a8ce7a8c17a8b47,
        0xa8a77a8997a88c7a87f7a8727a8657a8587a84b7a83f7a8327a8257a8187a80c,
        0x7a7ff7a7f27a7e67a7d97a7cd7a7c07a7b47a7a77a79b7a78f7a7837a7767a76,
        0xa7a75e7a7527a7467a73a7a72e7a7227a7167a70a7a6ff7a6f37a6e77a6db7a6,
        0xd07a6c47a6b97a6ad7a6a27a6967a68b7a6807a6747a6697a65e7a6527a6477a,
        0x63c7a6317a6267a61b7a6107a6057a5fa7a5ef7a5e57a5da7a5cf7a5c47a5ba7,
        0xa5af7a5a57a59a7a5907a5857a57b7a5707a5667a55c7a5527a5477a53d7a533,
        0x7a5297a51f7a5157a50b7a5017a4f77a4ed7a4e37a4d97a4d07a4c67a4bc7a4b,
        0x37a4a97a4a07a4967a48d7a4837a47a7a4707a4677a45e7a4547a44b7a4427a4,
        0x397a4307a4277a41e7a4157a40c7a4037a3fa7a3f17a3e87a3e07a3d77a3ce7a,
        0x3c67a3bd7a3b47a3ac7a3a37a39b7a3927a38a7a3827a3797a3717a3697a3617,
        0xa3597a3517a3487a3407a3387a3307a3297a3217a3197a3117a3097a3017a2fa,
        0x7a2f27a2ea7a2e37a2db7a2d47a2cc7a2c57a2be7a2b67a2af7a2a87a2a07a29,
        0x97a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2467a2,
        0x3f7a2387a2327a22b7a2247a21e7a2177a2117a20a7a2047a1fe7a1f77a1f17a,
        0x1eb7a1e57a1df7a1d97a1d27a1cc7a1c67a1c07a1bb7a1b57a1af7a1a97a1a37,
        0xa19e7a1987a1927a18d7a1877a1817a17c7a1767a1717a16c7a1667a1617a15c,
        0x7a1567a1517a14c7a1477a1427a13d7a1387a1337a12e7a1297a1247a11f7a11,
        0xb7a1167a1117a10d7a1087a1037a0ff7a0fa7a0f67a0f17a0ed7a0e97a0e47a0,
        0xe07a0dc7a0d87a0d47a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0897a0857a0827,
        0xa07f7a07c7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05e7a05b,
        0x7a0587a0557a0537a0507a04e7a04b7a0497a0467a0447a0417a03f7a03d7a03,
        0xb7a0387a0367a0347a0327a0307a02e7a02c7a02a7a0287a0267a0257a0237a0,
        0x217a0207a01e7a01c7a01b7a0197a0187a0167a0157a0147a0127a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x81fff81ffc81ff581feb81fde81fcd81fb981fa281f8881f6b81f4a81f2781f0,
        0x081ed781eaa81e7b81e4981e1581dde81da481d6881d2981ce881ca581c5f81c,
        0x1881bcf81b8381b3681ae681a9681a43819ef8199981942818ea818908183581,
        0x7d98177c8171d816be8165e815fd8159b81538814d5814718140c813a7813418,
        0x12db812758120e811a78113f810d78106f8100780f9e80f3680ecd80e6580dfc,
        0x80d9380d2a80cc280c5980bf080b8880b1f80ab780a4f809e78097f80918808b,
        0x180849807e38077c80716806b08064a805e48057f8051a804b680452803ee803,
        0x8a80327802c480262802008019e8013d800dc8007b8001b7ffbb7ff5c7fefd7f,
        0xe9e7fe407fde37fd857fd287fccb7fc6f7fc147fbb87fb5d7fb037faa87fa4f7,
        0xf9f57f99c7f9447f8ec7f8947f83d7f7e67f78f7f7397f6e37f68e7f6397f5e5,
        0x7f5907f53d7f4e97f4967f4447f3f27f3a07f34e7f2fd7f2ad7f25c7f20c7f1b,
        0xd7f16e7f11f7f0d07f0827f0357efe77ef9a7ef4e7ef027eeb67ee6a7ee1f7ed,
        0xd47ed897ed3f7ecf67ecac7ec637ec1a7ebd27eb897eb427eafa7eab37ea6c7e,
        0xa267e9df7e99a7e9547e90f7e8ca7e8857e8417e7fd7e7b97e7767e7337e6f07,
        0xe6ad7e66b7e6297e5e87e5a67e5657e5247e4e47e4a47e4647e4247e3e57e3a6,
        0x7e3677e3287e2ea7e2ac7e26e7e2317e1f37e1b67e17a7e13d7e1017e0c57e08,
        0x97e04e7e0137dfd87df9d7df637df287deee7deb57de7b7de427de097ddd07dd,
        0x977dd5f7dd277dcef7dcb77dc807dc497dc127dbdb7dba47db6e7db387db027d,
        0xacc7da977da617da2c7d9f77d9c37d98e7d95a7d9267d8f27d8be7d88b7d8587,
        0xd8257d7f27d7bf7d78d7d75a7d7287d6f67d6c57d6937d6627d6317d6007d5cf,
        0x7d59e7d56e7d53e7d50d7d4de7d4ae7d47e7d44f7d4207d3f17d3c27d3937d36,
        0x57d3367d3087d2da7d2ac7d27f7d2517d2247d1f77d1ca7d19d7d1707d1437d1,
        0x177d0eb7d0bf7d0937d0677d03b7d0107cfe57cfb97cf8e7cf647cf397cf0e7c,
        0xee47ceba7ce8f7ce657ce3c7ce127cde87cdbf7cd967cd6d7cd447cd1b7ccf27,
        0xccc97cca17cc797cc507cc287cc017cbd97cbb17cb8a7cb627cb3b7cb147caed,
        0x7cac67ca9f7ca797ca527ca2c7ca067c9e07c9ba7c9947c96e7c9487c9237c8f,
        0xd7c8d87c8b37c88e7c8697c8447c8207c7fb7c7d77c7b27c78e7c76a7c7467c7,
        0x227c6ff7c6db7c6b87c6947c6717c64e7c62b7c6087c5e57c5c27c59f7c57d7c,
        0x55a7c5387c5167c4f47c4d27c4b07c48e7c46d7c44b7c4297c4087c3e77c3c67,
        0xc3a57c3847c3637c3427c3217c3017c2e07c2c07c2a07c27f7c25f7c23f7c220,
        0x7c2007c1e07c1c07c1a17c1827c1627c1437c1247c1057c0e67c0c77c0a87c08,
        0xa7c06b7c04c7c02e7c0107bff27bfd37bfb57bf977bf7a7bf5c7bf3e7bf207bf,
        0x037bee67bec87beab7be8e7be717be547be377be1a7bdfd7bde07bdc47bda77b,
        0xd8b7bd6f7bd527bd367bd1a7bcfe7bce27bcc67bcaa7bc8f7bc737bc587bc3c7,
        0xbc217bc057bbea7bbcf7bbb47bb997bb7e7bb637bb487bb2e7bb137baf97bade,
        0x7bac47baa97ba8f7ba757ba5b7ba417ba277ba0d7b9f37b9da7b9c07b9a67b98,
        0xd7b9737b95a7b9417b9277b90e7b8f57b8dc7b8c37b8aa7b8927b8797b8607b8,
        0x487b82f7b8177b7fe7b7e67b7ce7b7b57b79d7b7857b76d7b7557b73e7b7267b,
        0x70e7b6f67b6df7b6c77b6b07b6987b6817b66a7b6537b63b7b6247b60d7b5f67,
        0xb5e07b5c97b5b27b59b7b5857b56e7b5587b5417b52b7b5147b4fe7b4e87b4d2,
        0x7b4bc7b4a67b4907b47a7b4647b44e7b4397b4237b40d7b3f87b3e27b3cd7b3b,
        0x87b3a27b38d7b3787b3637b34e7b3397b3247b30f7b2fa7b2e57b2d17b2bc7b2,
        0xa77b2937b27e7b26a7b2557b2417b22d7b2197b2057b1f07b1dc7b1c87b1b57b,
        0x1a17b18d7b1797b1657b1527b13e7b12b7b1177b1047b0f07b0dd7b0ca7b0b67,
        0xb0a37b0907b07d7b06a7b0577b0447b0317b01f7b00c7aff97afe77afd47afc1,
        0x7afaf7af9c7af8a7af787af657af537af417af2f7af1d7af0b7aef97aee77aed,
        0x57aec37aeb17aea07ae8e7ae7c7ae6b7ae597ae487ae367ae257ae147ae027ad,
        0xf17ade07adcf7adbe7adad7ad9c7ad8b7ad7a7ad697ad587ad487ad377ad267a,
        0xd167ad057acf57ace47acd47acc37acb37aca37ac937ac827ac727ac627ac527,
        0xac427ac327ac227ac137ac037abf37abe37abd47abc47abb47aba57ab957ab86,
        0x7ab777ab677ab587ab497ab397ab2a7ab1b7ab0c7aafd7aaee7aadf7aad07aac,
        0x17aab37aaa47aa957aa867aa787aa697aa5b7aa4c7aa3e7aa2f7aa217aa137aa,
        0x047a9f67a9e87a9da7a9cc7a9be7a9af7a9a27a9947a9867a9787a96a7a95c7a,
        0x94f7a9417a9337a9267a9187a90b7a8fd7a8f07a8e27a8d57a8c87a8ba7a8ad7,
        0xa8a07a8937a8867a8797a86c7a85f7a8527a8457a8387a82b7a81f7a8127a805,
        0x7a7f97a7ec7a7df7a7d37a7c67a7ba7a7ae7a7a17a7957a7897a77d7a7707a76,
        0x47a7587a74c7a7407a7347a7287a71c7a7107a7057a6f97a6ed7a6e17a6d67a6,
        0xca7a6be7a6b37a6a77a69c7a6917a6857a67a7a66f7a6637a6587a64d7a6427a,
        0x6377a62c7a6217a6167a60b7a6007a5f57a5ea7a5df7a5d57a5ca7a5bf7a5b57,
        0xa5aa7a59f7a5957a58a7a5807a5767a56b7a5617a5577a54c7a5427a5387a52e,
        0x7a5247a51a7a5107a5067a4fc7a4f27a4e87a4de7a4d57a4cb7a4c17a4b87a4a,
        0xe7a4a47a49b7a4917a4887a47e7a4757a46c7a4627a4597a4507a4477a43d7a4,
        0x347a42b7a4227a4197a4107a4077a3fe7a3f67a3ed7a3e47a3db7a3d37a3ca7a,
        0x3c17a3b97a3b07a3a87a39f7a3977a38e7a3867a37e7a3757a36d7a3657a35d7,
        0xa3557a34c7a3447a33c7a3347a32c7a3257a31d7a3157a30d7a3057a2fe7a2f6,
        0x7a2ee7a2e77a2df7a2d87a2d07a2c97a2c17a2ba7a2b37a2ab7a2a47a29d7a29,
        0x67a28e7a2877a2807a2797a2727a26b7a2647a25d7a2577a2507a2497a2427a2,
        0x3c7a2357a22e7a2287a2217a21b7a2147a20e7a2077a2017a1fb7a1f47a1ee7a,
        0x1e87a1e27a1dc7a1d67a1cf7a1c97a1c37a1be7a1b87a1b27a1ac7a1a67a1a07,
        0xa19b7a1957a18f7a18a7a1847a17f7a1797a1747a16e7a1697a1647a15e7a159,
        0x7a1547a14f7a14a7a1447a13f7a13a7a1357a1307a12c7a1277a1227a11d7a11,
        0x87a1147a10f7a10a7a1067a1017a0fd7a0f87a0f47a0ef7a0eb7a0e77a0e27a0,
        0xde7a0da7a0d67a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b67a0b27a0ae7a,
        0x0aa7a0a77a0a37a09f7a09c7a0987a0957a0917a08e7a08a7a0877a0847a0807,
        0xa07d7a07a7a0777a0747a0717a06e7a06b7a0687a0657a0627a05f7a05c7a05a,
        0x7a0577a0547a0517a04f7a04c7a04a7a0477a0457a0437a0407a03e7a03c7a03,
        0x97a0377a0357a0337a0317a02f7a02d7a02b7a0297a0277a0267a0247a0227a0,
        0x207a01f7a01d7a01c7a01a7a0197a0177a0167a0147a0137a0127a0117a00f7a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 232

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
        checkHeight grid (reachTick 200 232) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 232 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 232 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P232
