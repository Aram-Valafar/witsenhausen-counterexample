import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fa843e6843c78439a843628431e842ce842748420f841a084127840a,
        0x58401c83f8a83ef083e5083daa83cff83c4e83b9983adf83a23839638389f837,
        0xda837138364a83580834b4833e88331b8324e83180830b482fe682f1a82e4e82,
        0xd8282cb882bee82b2582a5e82997828d28280e8274b8268a825ca8250b8244e8,
        0x2392822d88222082168820b381fff81f4c81e9b81dec81d3e81c9181be781b3d,
        0x81a95819ef8194a818a78180581764816c5816278158b814f081457813bf8132,
        0x881292811fe8116b810da8104a80fbb80f2d80ea080e1580d8b80d0280c7a80b,
        0xf380b6e80ae980a66809e380962808e280863807e580768806ec80671805f780,
        0x57d805058048e80418803a28032e802ba80247801d680165800f480085800177,
        0xffa97ff3c7fed07fe657fdfa7fd907fd277fcbf7fc577fbf07fb8a7fb257fac0,
        0x7fa5c7f9f97f9967f9347f8d37f8727f8127f7b37f7547f6f67f6987f63b7f5d,
        0xf7f5837f5287f4ce7f4747f41a7f3c17f3697f3117f2ba7f2637f20d7f1b77f1,
        0x627f10d7f0b97f0667f0137efc07ef6e7ef1c7eecb7ee7a7ee2a7edda7ed8b7e,
        0xd3c7eced7ec9f7ec527ec057ebb87eb6c7eb207ead47ea897ea3f7e9f47e9ab7,
        0xe9617e9187e8cf7e8877e83f7e7f87e7b17e76a7e7247e6de7e6987e6537e60e,
        0x7e5c97e5857e5417e4fd7e4ba7e4777e4347e3f27e3b07e36f7e32d7e2ec7e2a,
        0xc7e26c7e22c7e1ec7e1ac7e16d7e12e7e0f07e0b27e0747e0367dff97dfbc7df,
        0x7f7df437df067deca7de8f7de537de187dddd7dda37dd687dd2e7dcf47dcbb7d,
        0xc827dc497dc107dbd77db9f7db677db2f7daf77dac07da897da527da1c7d9e57,
        0xd9af7d9797d9437d90e7d8d97d8a47d86f7d83a7d8067d7d27d79e7d76a7d736,
        0x7d7037d6d07d69d7d66a7d6387d6067d5d47d5a27d5707d53e7d50d7d4dc7d4a,
        0xb7d47b7d44a7d41a7d3ea7d3ba7d38a7d35a7d32b7d2fc7d2cd7d29e7d26f7d2,
        0x417d2127d1e47d1b67d1887d15b7d12d7d1007d0d37d0a67d0797d04d7d0207c,
        0xff47cfc87cf9c7cf707cf447cf197ceee7cec27ce977ce6d7ce427ce177cded7,
        0xcdc37cd997cd6f7cd457cd1b7ccf27ccc87cc9f7cc767cc4d7cc247cbfc7cbd3,
        0x7cbab7cb837cb5b7cb337cb0b7cae37cabc7ca947ca6d7ca467ca1f7c9f87c9d,
        0x27c9ab7c9857c95e7c9387c9127c8ec7c8c67c8a17c87b7c8567c8307c80b7c7,
        0xe67c7c17c79c7c7787c7537c72f7c70a7c6e67c6c27c69e7c67a7c6567c6337c,
        0x60f7c5ec7c5c97c5a57c5827c55f7c53d7c51a7c4f77c4d57c4b27c4907c46e7,
        0xc44c7c42a7c4087c3e67c3c57c3a37c3827c3607c33f7c31e7c2fd7c2dc7c2bb,
        0x7c29b7c27a7c25a7c2397c2197c1f97c1d97c1b97c1997c1797c1597c13a7c11,
        0xa7c0fb7c0dc7c0bc7c09d7c07e7c05f7c0407c0227c0037bfe57bfc67bfa87bf,
        0x897bf6b7bf4d7bf2f7bf117bef37bed67beb87be9a7be7d7be607be427be257b,
        0xe087bdeb7bdce7bdb17bd947bd787bd5b7bd3e7bd227bd067bce97bccd7bcb17,
        0xbc957bc797bc5d7bc427bc267bc0a7bbef7bbd37bbb87bb9d7bb817bb667bb4b,
        0x7bb307bb157bafa7bae07bac57baaa7ba907ba757ba5b7ba417ba277ba0c7b9f,
        0x27b9d87b9bf7b9a57b98b7b9717b9587b93e7b9257b90b7b8f27b8d97b8bf7b8,
        0xa67b88d7b8747b85b7b8437b82a7b8117b7f97b7e07b7c87b7af7b7977b77f7b,
        0x7667b74e7b7367b71e7b7067b6ee7b6d77b6bf7b6a77b6907b6787b6617b6497,
        0xb6327b61b7b6047b5ec7b5d57b5be7b5a77b5917b57a7b5637b54c7b5367b51f,
        0x7b5097b4f27b4dc7b4c67b4af7b4997b4837b46d7b4577b4417b42b7b4167b40,
        0x07b3ea7b3d57b3bf7b3aa7b3947b37f7b3697b3547b33f7b32a7b3157b3007b2,
        0xeb7b2d67b2c17b2ac7b2987b2837b26e7b25a7b2457b2317b21c7b2087b1f47b,
        0x1e07b1cb7b1b77b1a37b18f7b17b7b1687b1547b1407b12c7b1197b1057b0f27,
        0xb0de7b0cb7b0b77b0a47b0917b07d7b06a7b0577b0447b0317b01e7b00b7aff9,
        0x7afe67afd37afc07afae7af9b7af897af767af647af517af3f7af2d7af1b7af0,
        0x87aef67aee47aed27aec07aeaf7ae9d7ae8b7ae797ae677ae567ae447ae337ae,
        0x217ae107adfe7aded7addc7adca7adb97ada87ad977ad867ad757ad647ad537a,
        0xd427ad327ad217ad107acff7acef7acde7acce7acbd7acad7ac9d7ac8c7ac7c7,
        0xac6c7ac5c7ac4b7ac3b7ac2b7ac1b7ac0b7abfc7abec7abdc7abcc7abbc7abad,
        0x7ab9d7ab8e7ab7e7ab6f7ab5f7ab507ab417ab317ab227ab137ab047aaf57aae,
        0x57aad67aac87aab97aaaa7aa9b7aa8c7aa7d7aa6f7aa607aa517aa437aa347aa,
        0x267aa177aa097a9fb7a9ec7a9de7a9d07a9c27a9b47a9a67a9977a9897a97c7a,
        0x96e7a9607a9527a9447a9367a9297a91b7a90e7a9007a8f27a8e57a8d87a8ca7,
        0xa8bd7a8b07a8a27a8957a8887a87b7a86e7a8617a8547a8477a83a7a82d7a820,
        0x7a8137a8067a7fa7a7ed7a7e07a7d47a7c77a7bb7a7ae7a7a27a7967a7897a77,
        0xd7a7717a7647a7587a74c7a7407a7347a7287a71c7a7107a7047a6f87a6ed7a6,
        0xe17a6d57a6c97a6be7a6b27a6a77a69b7a6907a6847a6797a66d7a6627a6577a,
        0x64c7a6407a6357a62a7a61f7a6147a6097a5fe7a5f37a5e87a5dd7a5d37a5c87,
        0xa5bd7a5b27a5a87a59d7a5937a5887a57e7a5737a5697a55e7a5547a54a7a540,
        0x7a5357a52b7a5217a5177a50d7a5037a4f97a4ef7a4e57a4db7a4d27a4c87a4b,
        0xe7a4b47a4ab7a4a17a4977a48e7a4847a47b7a4727a4687a45f7a4557a44c7a4,
        0x437a43a7a4317a4287a41e7a4157a40c7a4037a3fb7a3f27a3e97a3e07a3d77a,
        0x3ce7a3c67a3bd7a3b57a3ac7a3a37a39b7a3927a38a7a3827a3797a3717a3697,
        0xa3607a3587a3507a3487a3407a3387a3307a3287a3207a3187a3107a3087a301,
        0x7a2f97a2f17a2ea7a2e27a2da7a2d37a2cb7a2c47a2bc7a2b57a2ae7a2a67a29,
        0xf7a2987a2917a28a7a2827a27b7a2747a26d7a2667a25f7a2597a2527a24b7a2,
        0x447a23d7a2377a2307a2297a2237a21c7a2167a20f7a2097a2027a1fc7a1f67a,
        0x1ef7a1e97a1e37a1dd7a1d77a1d17a1cb7a1c47a1bf7a1b97a1b37a1ad7a1a77,
        0xa1a17a19b7a1967a1907a18a7a1857a17f7a17a7a1747a16f7a1697a1647a15f,
        0x7a15a7a1547a14f7a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11,
        0xd7a1187a1147a10f7a10a7a1067a1017a0fd7a0f87a0f47a0ef7a0eb7a0e67a0,
        0xe27a0de7a0da7a0d57a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b17a,
        0x0ae7a0aa7a0a67a0a27a09f7a09b7a0987a0947a0917a08d7a08a7a0867a0837,
        0xa0807a07d7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0327a0307a02e7a02c7a02a7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fd843f0843d6843b08437e84340842f6842a184241841d784163840e68406,
        0x083fd283f3c83ea083dfd83d5483ca683bf383b3b83a80839c2839008383c837,
        0x76836ae835e4835198344d83380832b4831e6831198304c82f7f82eb382de782,
        0xd1c82c5282b8982ac1829fa829348286f827ac826ea826298256a824ac823ef8,
        0x23358227b821c38210d8205881fa581ef381e4381d9481ce781c3b81b9181ae9,
        0x81a428199c818f881855817b48171481676815d98153d814a38140a81373812d,
        0xd81248811b581122810918100280f7380ee680e5a80dcf80d4680cbd80c3680b,
        0xb080b2b80aa780a24809a280922808a280824807a680729806ae80633805ba80,
        0x541804c980453803dd80368802f4802818020e8019d8012c800bc8004e7ffdf7,
        0xff727ff067fe9a7fe2f7fdc57fd5b7fcf37fc8b7fc247fbbd7fb577faf27fa8e,
        0x7fa2a7f9c77f9657f9037f8a27f8427f7e27f7837f7257f6c77f66a7f60d7f5b,
        0x17f5567f4fb7f4a07f4477f3ed7f3957f33d7f2e57f28e7f2387f1e27f18d7f1,
        0x387f0e37f08f7f03c7efe97ef977ef457eef37eea27ee527ee027edb27ed637e,
        0xd147ecc67ec787ec2b7ebde7eb927eb467eafa7eaaf7ea647ea197e9cf7e9867,
        0xe93d7e8f47e8ab7e8637e81b7e7d47e78d7e7477e7007e6bb7e6757e6307e5eb,
        0x7e5a77e5637e51f7e4db7e4987e4567e4137e3d17e38f7e34e7e30d7e2cc7e28,
        0xc7e24b7e20c7e1cc7e18d7e14e7e10f7e0d17e0937e0557e0177dfda7df9d7df,
        0x617df247dee87deac7de717de367ddfb7ddc07dd857dd4b7dd117dcd87dc9e7d,
        0xc657dc2c7dbf37dbbb7db837db4b7db137dadc7daa57da6e7da377da007d9ca7,
        0xd9947d95e7d9297d8f37d8be7d8897d8547d8207d7ec7d7b87d7847d7507d71d,
        0x7d6e97d6b67d6847d6517d61f7d5ed7d5bb7d5897d5577d5267d4f57d4c47d49,
        0x37d4627d4327d4027d3d27d3a27d3727d3427d3137d2e47d2b57d2867d2587d2,
        0x297d1fb7d1cd7d19f7d1717d1447d1177d0e97d0bc7d0907d0637d0367d00a7c,
        0xfde7cfb27cf867cf5a7cf2f7cf037ced87cead7ce827ce577ce2d7ce027cdd87,
        0xcdae7cd847cd5a7cd307cd067ccdd7ccb47cc8b7cc627cc397cc107cbe87cbbf,
        0x7cb977cb6f7cb477cb1f7caf77cad07caa87ca817ca5a7ca337ca0c7c9e57c9b,
        0xe7c9987c9717c94b7c9257c8ff7c8d97c8b37c88e7c8687c8437c81e7c7f97c7,
        0xd47c7af7c78a7c7657c7417c71c7c6f87c6d47c6b07c68c7c6687c6457c6217c,
        0x5fe7c5da7c5b77c5947c5717c54e7c52b7c5097c4e67c4c47c4a17c47f7c45d7,
        0xc43b7c4197c3f77c3d67c3b47c3937c3717c3507c32f7c30e7c2ed7c2cc7c2ab,
        0x7c28a7c26a7c24a7c2297c2097c1e97c1c97c1a97c1897c1697c14a7c12a7c10,
        0xb7c0eb7c0cc7c0ad7c08e7c06f7c0507c0317c0127bff47bfd57bfb77bf997bf,
        0x7a7bf5c7bf3e7bf207bf027bee47bec77bea97be8c7be6e7be517be347be167b,
        0xdf97bddc7bdc07bda37bd867bd697bd4d7bd307bd147bcf87bcdb7bcbf7bca37,
        0xbc877bc6b7bc4f7bc347bc187bbfc7bbe17bbc67bbaa7bb8f7bb747bb597bb3e,
        0x7bb237bb087baed7bad27bab87ba9d7ba837ba687ba4e7ba347ba1a7b9ff7b9e,
        0x57b9cb7b9b27b9987b97e7b9647b94b7b9317b9187b8ff7b8e57b8cc7b8b37b8,
        0x9a7b8817b8687b84f7b8367b81e7b8057b7ec7b7d47b7bb7b7a37b78b7b7727b,
        0x75a7b7427b72a7b7127b6fa7b6e37b6cb7b6b37b69b7b6847b66c7b6557b63e7,
        0xb6267b60f7b5f87b5e17b5ca7b5b37b59c7b5857b56e7b5587b5417b52b7b514,
        0x7b4fe7b4e77b4d17b4bb7b4a47b48e7b4787b4627b44c7b4367b4207b40b7b3f,
        0x57b3df7b3ca7b3b47b39f7b3897b3747b35f7b34a7b3347b31f7b30a7b2f57b2,
        0xe07b2cb7b2b77b2a27b28d7b2797b2647b24f7b23b7b2277b2127b1fe7b1ea7b,
        0x1d67b1c17b1ad7b1997b1857b1717b15e7b14a7b1367b1227b10f7b0fb7b0e87,
        0xb0d47b0c17b0ae7b09a7b0877b0747b0617b04e7b03b7b0287b0157b0027afef,
        0x7afdc7afca7afb77afa47af927af7f7af6d7af5b7af487af367af247af127aef,
        0xf7aeed7aedb7aec97aeb77aea67ae947ae827ae707ae5f7ae4d7ae3b7ae2a7ae,
        0x187ae077adf67ade47add37adc27adb17ada07ad8f7ad7e7ad6d7ad5c7ad4b7a,
        0xd3a7ad297ad187ad087acf77ace77acd67acc67acb57aca57ac947ac847ac747,
        0xac647ac547ac437ac337ac237ac137ac037abf47abe47abd47abc47abb57aba5,
        0x7ab957ab867ab767ab677ab587ab487ab397ab2a7ab1a7ab0b7aafc7aaed7aad,
        0xe7aacf7aac07aab17aaa27aa937aa857aa767aa677aa597aa4a7aa3c7aa2d7aa,
        0x1f7aa107aa027a9f47a9e57a9d77a9c97a9bb7a9ad7a99f7a9907a9837a9757a,
        0x9677a9597a94b7a93d7a9307a9227a9147a9077a8f97a8ec7a8de7a8d17a8c37,
        0xa8b67a8a97a89c7a88e7a8817a8747a8677a85a7a84d7a8407a8337a8267a81a,
        0x7a80d7a8007a7f37a7e77a7da7a7ce7a7c17a7b57a7a87a79c7a78f7a7837a77,
        0x77a76b7a75e7a7527a7467a73a7a72e7a7227a7167a70a7a6fe7a6f27a6e77a6,
        0xdb7a6cf7a6c47a6b87a6ac7a6a17a6957a68a7a67e7a6737a6687a65c7a6517a,
        0x6467a63b7a6307a6257a61a7a60f7a6047a5f97a5ee7a5e37a5d87a5cd7a5c27,
        0xa5b87a5ad7a5a37a5987a58d7a5837a5787a56e7a5647a5597a54f7a5457a53b,
        0x7a5307a5267a51c7a5127a5087a4fe7a4f47a4ea7a4e07a4d67a4cd7a4c37a4b,
        0x97a4af7a4a67a49c7a4937a4897a4807a4767a46d7a4637a45a7a4517a4487a4,
        0x3e7a4357a42c7a4237a41a7a4117a4087a3ff7a3f67a3ed7a3e47a3dc7a3d37a,
        0x3ca7a3c17a3b97a3b07a3a87a39f7a3977a38e7a3867a37d7a3757a36d7a3657,
        0xa35c7a3547a34c7a3447a33c7a3347a32c7a3247a31c7a3147a30c7a3057a2fd,
        0x7a2f57a2ed7a2e67a2de7a2d77a2cf7a2c87a2c07a2b97a2b17a2aa7a2a37a29,
        0xc7a2947a28d7a2867a27f7a2787a2717a26a7a2637a25c7a2557a24e7a2477a2,
        0x417a23a7a2337a22d7a2267a21f7a2197a2127a20c7a2067a1ff7a1f97a1f37a,
        0x1ec7a1e67a1e07a1da7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1aa7a1a47,
        0xa19e7a1997a1937a18d7a1887a1827a17d7a1777a1727a16c7a1677a1617a15c,
        0x7a1577a1527a14c7a1477a1427a13d7a1387a1337a12e7a1297a1247a1207a11,
        0xb7a1167a1117a10d7a1087a1037a0ff7a0fa7a0f67a0f17a0ed7a0e97a0e47a0,
        0xe07a0dc7a0d77a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0b07a,
        0x0ac7a0a87a0a47a0a17a09d7a0997a0967a0927a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03e7a03c7a03,
        0xa7a0387a0367a0337a0317a02f7a02d7a02b7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 241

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
        checkHeight grid (reachTick 200 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P241
