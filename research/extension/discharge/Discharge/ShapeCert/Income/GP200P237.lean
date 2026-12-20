import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fc833f2833e0833c8833a9833838335683324832eb832ab832668321,
        0xb831cb831758311a830ba8305682fed82f8082f0f82e9a82e2282da782d2882c,
        0xa682c2382b9c82b1382a88829fb8296d828dd8284c827b98272582691825fc82,
        0x565824cf82438823a08230882270821d882140820a88201081f7881ee181e498,
        0x1db281d1c81c8681bf081b5c81ac781a33819a08190e8187c817eb8175a816cb,
        0x8163c815ad8152081493814078137d812f281269811e181159810d28104c80fc,
        0x780f4380ebf80e3d80dbb80d3a80cba80c3b80bbc80b3e80ac280a46809cb809,
        0x50808d78085e807e68076f806f9806848060f8059b80528804b580444803d380,
        0x363802f38028580217801a98013d800d1800667fffc7ff927ff297fec17fe597,
        0xfdf27fd8c7fd267fcc17fc5c7fbf97fb967fb337fad17fa707fa0f7f9af7f94f,
        0x7f8f17f8927f8347f7d77f77b7f71f7f6c37f6687f60e7f5b47f55a7f5027f4a,
        0x97f4517f3fa7f3a37f34d7f2f77f2a27f24d7f1f97f1a57f1527f0ff7f0ac7f0,
        0x5a7f0097efb87ef677ef177eec77ee787ee297eddb7ed8d7ed3f7ecf27eca57e,
        0xc597ec0d7ebc27eb777eb2c7eae17ea977ea4e7ea057e9bc7e9737e92b7e8e47,
        0xe89c7e8557e80f7e7c87e7827e73d7e6f87e6b37e66e7e62a7e5e67e5a37e55f,
        0x7e51d7e4da7e4987e4567e4147e3d37e3927e3517e3117e2d17e2917e2527e21,
        0x27e1d47e1957e1577e1197e0db7e09d7e0607e0237dfe77dfaa7df6e7df337de,
        0xf77debc7de817de467de0b7ddd17dd977dd5d7dd247dceb7dcb27dc797dc417d,
        0xc087dbd07db987db617db2a7daf37dabc7da857da4f7da197d9e37d9ad7d9777,
        0xd9427d90d7d8d87d8a47d86f7d83b7d8077d7d37d7a07d76d7d7397d7067d6d4,
        0x7d6a17d66f7d63d7d60b7d5d97d5a77d5767d5457d5147d4e37d4b37d4827d45,
        0x27d4227d3f27d3c37d3937d3647d3357d3067d2d77d2a87d27a7d24c7d21e7d1,
        0xf07d1c27d1947d1677d13a7d10d7d0e07d0b37d0877d05a7d02e7d0027cfd67c,
        0xfaa7cf7f7cf537cf287cefd7ced27cea77ce7c7ce527ce287cdfd7cdd37cda97,
        0xcd807cd567cd2c7cd037ccda7ccb17cc887cc5f7cc377cc0e7cbe67cbbe7cb96,
        0x7cb6e7cb467cb1e7caf77cacf7caa87ca817ca5a7ca337ca0c7c9e67c9bf7c99,
        0x97c9737c94d7c9277c9017c8db7c8b67c8907c86b7c8467c8217c7fc7c7d77c7,
        0xb27c78e7c7697c7457c7207c6fc7c6d87c6b47c6917c66d7c6497c6267c6037c,
        0x5df7c5bc7c5997c5777c5547c5317c50f7c4ec7c4ca7c4a87c4867c4647c4427,
        0xc4207c3fe7c3dd7c3bb7c39a7c3797c3577c3367c3157c2f57c2d47c2b37c293,
        0x7c2727c2527c2327c2117c1f17c1d17c1b27c1927c1727c1537c1337c1147c0f,
        0x57c0d57c0b67c0977c0787c05a7c03b7c01c7bffe7bfdf7bfc17bfa37bf857bf,
        0x677bf497bf2b7bf0d7beef7bed27beb47be977be797be5c7be3f7be227be057b,
        0xde87bdcb7bdae7bd917bd757bd587bd3c7bd207bd037bce77bccb7bcaf7bc937,
        0xbc777bc5b7bc407bc247bc097bbed7bbd27bbb67bb9b7bb807bb657bb4a7bb2f,
        0x7bb147bafa7badf7bac47baaa7ba8f7ba757ba5b7ba417ba267ba0c7b9f27b9d,
        0x97b9bf7b9a57b98b7b9727b9587b93f7b9257b90c7b8f37b8d97b8c07b8a77b8,
        0x8e7b8757b85d7b8447b82b7b8137b7fa7b7e27b7c97b7b17b7997b7807b7687b,
        0x7507b7387b7207b7087b6f17b6d97b6c17b6aa7b6927b67b7b6637b64c7b6357,
        0xb61d7b6067b5ef7b5d87b5c17b5aa7b5947b57d7b5667b54f7b5397b5227b50c,
        0x7b4f67b4df7b4c97b4b37b49d7b4877b4717b45b7b4457b42f7b4197b4047b3e,
        0xe7b3d87b3c37b3ad7b3987b3837b36d7b3587b3437b32e7b3197b3047b2ef7b2,
        0xda7b2c57b2b17b29c7b2877b2737b25e7b24a7b2357b2217b20d7b1f87b1e47b,
        0x1d07b1bc7b1a87b1947b1807b16c7b1597b1457b1317b11e7b10a7b0f77b0e37,
        0xb0d07b0bc7b0a97b0967b0837b0707b05c7b0497b0377b0247b0117affe7afeb,
        0x7afd87afc67afb37afa17af8e7af7c7af697af577af457af337af207af0e7aef,
        0xc7aeea7aed87aec67aeb47aea37ae917ae7f7ae6d7ae5c7ae4a7ae397ae277ae,
        0x167ae047adf37ade27add17adbf7adae7ad9d7ad8c7ad7b7ad6a7ad597ad497a,
        0xd387ad277ad167ad067acf57ace57acd47acc47acb37aca37ac937ac827ac727,
        0xac627ac527ac427ac327ac227ac127ac027abf27abe27abd37abc37abb37aba4,
        0x7ab947ab857ab757ab667ab567ab477ab387ab297ab197ab0a7aafb7aaec7aad,
        0xd7aace7aabf7aab07aaa27aa937aa847aa757aa677aa587aa4a7aa3b7aa2d7aa,
        0x1e7aa107aa017a9f37a9e57a9d77a9c97a9ba7a9ac7a99e7a9907a9827a9747a,
        0x9677a9597a94b7a93d7a9307a9227a9147a9077a8f97a8ec7a8de7a8d17a8c47,
        0xa8b67a8a97a89c7a88f7a8827a8757a8677a85a7a84d7a8417a8347a8277a81a,
        0x7a80d7a8017a7f47a7e77a7db7a7ce7a7c27a7b57a7a97a79c7a7907a7847a77,
        0x87a76b7a75f7a7537a7477a73b7a72f7a7237a7177a70b7a6ff7a6f37a6e87a6,
        0xdc7a6d07a6c57a6b97a6ad7a6a27a6967a68b7a6807a6747a6697a65e7a6527a,
        0x6477a63c7a6317a6267a61b7a6107a6057a5fa7a5ef7a5e47a5d97a5cf7a5c47,
        0xa5b97a5ae7a5a47a5997a58f7a5847a57a7a56f7a5657a55b7a5507a5467a53c,
        0x7a5327a5287a51e7a5137a5097a4ff7a4f67a4ec7a4e27a4d87a4ce7a4c47a4b,
        0xb7a4b17a4a77a49e7a4947a48b7a4817a4787a46e7a4657a45c7a4527a4497a4,
        0x407a4377a42e7a4257a41c7a4137a40a7a4017a3f87a3ef7a3e67a3dd7a3d57a,
        0x3cc7a3c37a3bb7a3b27a3a97a3a17a3987a3907a3887a37f7a3777a36f7a3667,
        0xa35e7a3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3067a2ff,
        0x7a2f77a2ef7a2e87a2e07a2d97a2d17a2ca7a2c27a2bb7a2b37a2ac7a2a57a29,
        0xd7a2967a28f7a2887a2817a27a7a2737a26c7a2657a25e7a2577a2507a2497a2,
        0x437a23c7a2357a22e7a2287a2217a21b7a2147a20e7a2077a2017a1fb7a1f47a,
        0x1ee7a1e87a1e27a1dc7a1d57a1cf7a1c97a1c37a1bd7a1b77a1b27a1ac7a1a67,
        0xa1a07a19a7a1957a18f7a1897a1847a17e7a1797a1737a16e7a1697a1637a15e,
        0x7a1597a1537a14e7a1497a1447a13f7a13a7a1357a1307a12b7a1267a1217a11,
        0xc7a1187a1137a10e7a10a7a1057a1007a0fc7a0f77a0f37a0ef7a0ea7a0e67a0,
        0xe17a0dd7a0d97a0d57a0d17a0cd7a0c97a0c47a0c17a0bd7a0b97a0b57a0b17a,
        0x0ad7a0a97a0a67a0a27a09e7a09b7a0977a0947a0907a08d7a0897a0867a0837,
        0xa0807a07c7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05b,
        0x7a0597a0567a0537a0517a04e7a04c7a0497a0477a0447a0427a03f7a03d7a03,
        0xb7a0397a0377a0347a0327a0307a02e7a02c7a02a7a0287a0277a0257a0237a0,
        0x217a0207a01e7a01c7a01b7a0197a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833fe833f7833e9833d4833b8833968336d8333d83307832cb8328983240831f,
        0x3831a083147830ea830888302182fb682f4782ed482e5e82de482d6782ce782c,
        0x6482bdf82b5782acd82a41829b48292582894828028276f826db82646825b082,
        0x51a82483823eb82354822bc822248218c820f38205b81fc481f2c81e9581dfd8,
        0x1d6781cd181c3b81ba681b1181a7d819e981956818c481833817a28171281683,
        0x815f481566814d98144d813c281337812ad812248119c811158108f8100980f8,
        0x480f0180e7e80dfb80d7a80cf980c7a80bfb80b7d80b0080a8380a088098d809,
        0x138089a80822807ab80734806be80649805d580561804ee8047c8040b8039b80,
        0x32b802bc8024d801e080173801078009b800317ffc77ff5d7fef57fe8d7fe257,
        0xfdbf7fd597fcf37fc8e7fc2a7fbc77fb647fb027faa07fa3f7f9df7f97f7f920,
        0x7f8c17f8637f8067f7a97f74c7f6f17f6957f63b7f5e07f5877f52e7f4d57f47,
        0xd7f4267f3cf7f3787f3227f2cd7f2777f2237f1cf7f17b7f1287f0d67f0837f0,
        0x327efe07ef907ef3f7eeef7eea07ee517ee027edb47ed667ed197eccc7ec7f7e,
        0xc337ebe77eb9c7eb517eb067eabc7ea737ea297e9e07e9987e94f7e9077e8c07,
        0xe8797e8327e7eb7e7a57e7607e71a7e6d57e6907e64c7e6087e5c47e5817e53e,
        0x7e4fb7e4b97e4777e4357e3f47e3b27e3727e3317e2f17e2b17e2717e2327e1f,
        0x37e1b47e1767e1387e0fa7e0bc7e07f7e0427e0057dfc97df8c7df507df157de,
        0xd97de9e7de637de297ddee7ddb47dd7a7dd417dd077dcce7dc957dc5d7dc247d,
        0xbec7dbb47db7d7db457db0e7dad77daa07da6a7da347d9fe7d9c87d9927d95d7,
        0xd9287d8f37d8be7d8897d8557d8217d7ed7d7ba7d7867d7537d7207d6ed7d6ba,
        0x7d6887d6567d6247d5f27d5c07d58f7d55e7d52c7d4fc7d4cb7d49a7d46a7d43,
        0xa7d40a7d3da7d3ab7d37b7d34c7d31d7d2ee7d2c07d2917d2637d2357d2077d1,
        0xd97d1ab7d17e7d1507d1237d0f67d0ca7d09d7d0707d0447d0187cfec7cfc07c,
        0xf947cf697cf3e7cf127cee77cebc7ce927ce677ce3d7ce127cde87cdbe7cd947,
        0xcd6b7cd417cd187ccef7ccc57cc9c7cc747cc4b7cc227cbfa7cbd27cbaa7cb82,
        0x7cb5a7cb327cb0a7cae37cabc7ca947ca6d7ca477ca207c9f97c9d37c9ac7c98,
        0x67c9607c93a7c9147c8ee7c8c87c8a37c87e7c8587c8337c80e7c7e97c7c47c7,
        0xa07c77b7c7577c7337c70e7c6ea7c6c67c6a37c67f7c65b7c6387c6147c5f17c,
        0x5ce7c5ab7c5887c5657c5427c5207c4fd7c4db7c4b97c4977c4757c4537c4317,
        0xc40f7c3ed7c3cc7c3aa7c3897c3687c3477c3267c3057c2e47c2c37c2a37c282,
        0x7c2627c2427c2227c2017c1e17c1c27c1a27c1827c1627c1437c1247c1047c0e,
        0x57c0c67c0a77c0887c0697c04a7c02c7c00d7bfef7bfd07bfb27bf947bf767bf,
        0x587bf3a7bf1c7befe7bee07bec37bea57be887be6b7be4d7be307be137bdf67b,
        0xdd97bdbc7bda07bd837bd677bd4a7bd2e7bd117bcf57bcd97bcbd7bca17bc857,
        0xbc697bc4e7bc327bc167bbfb7bbdf7bbc47bba97bb8e7bb737bb587bb3d7bb22,
        0x7bb077baec7bad27bab77ba9d7ba827ba687ba4e7ba347ba197b9ff7b9e57b9c,
        0xc7b9b27b9987b97e7b9657b94b7b9327b9197b8ff7b8e67b8cd7b8b47b89b7b8,
        0x827b8697b8507b8387b81f7b8067b7ee7b7d57b7bd7b7a57b78c7b7747b75c7b,
        0x7447b72c7b7147b6fc7b6e57b6cd7b6b57b69e7b6867b66f7b6577b6407b6297,
        0xb6127b5fb7b5e47b5cd7b5b67b59f7b5887b5717b55b7b5447b52e7b5177b501,
        0x7b4ea7b4d47b4be7b4a87b4927b47c7b4667b4507b43a7b4247b40e7b3f97b3e,
        0x37b3ce7b3b87b3a37b38d7b3787b3637b34e7b3397b3237b30e7b2f97b2e57b2,
        0xd07b2bb7b2a67b2927b27d7b2687b2547b2407b22b7b2177b2037b1ee7b1da7b,
        0x1c67b1b27b19e7b18a7b1767b1637b14f7b13b7b1277b1147b1007b0ed7b0d97,
        0xb0c67b0b37b09f7b08c7b0797b0667b0537b0407b02d7b01a7b0077aff57afe2,
        0x7afcf7afbd7afaa7af977af857af737af607af4e7af3c7af297af177af057aef,
        0x37aee17aecf7aebd7aeab7ae9a7ae887ae767ae657ae537ae417ae307ae1e7ae,
        0x0d7adfc7adea7add97adc87adb77ada67ad957ad847ad737ad627ad517ad407a,
        0xd2f7ad1f7ad0e7acfd7aced7acdc7accc7acbb7acab7ac9b7ac8b7ac7a7ac6a7,
        0xac5a7ac4a7ac3a7ac2a7ac1a7ac0a7abfa7abea7abdb7abcb7abbb7abac7ab9c,
        0x7ab8c7ab7d7ab6e7ab5e7ab4f7ab3f7ab307ab217ab127ab037aaf47aae57aad,
        0x67aac77aab87aaa97aa9a7aa8b7aa7d7aa6e7aa5f7aa517aa427aa347aa257aa,
        0x177aa097a9fa7a9ec7a9de7a9d07a9c17a9b37a9a57a9977a9897a97b7a96e7a,
        0x9607a9527a9447a9367a9297a91b7a90e7a9007a8f37a8e57a8d87a8ca7a8bd7,
        0xa8b07a8a37a8957a8887a87b7a86e7a8617a8547a8477a83a7a82d7a8207a814,
        0x7a8077a7fa7a7ee7a7e17a7d47a7c87a7bb7a7af7a7a37a7967a78a7a77e7a77,
        0x17a7657a7597a74d7a7417a7357a7297a71d7a7117a7057a6f97a6ed7a6e27a6,
        0xd67a6ca7a6bf7a6b37a6a87a69c7a6917a6857a67a7a66f7a6637a6587a64d7a,
        0x6427a6367a62b7a6207a6157a60a7a5ff7a5f47a5ea7a5df7a5d47a5c97a5be7,
        0xa5b47a5a97a59f7a5947a58a7a57f7a5757a56a7a5607a5567a54b7a5417a537,
        0x7a52d7a5237a5197a50e7a5047a4fb7a4f17a4e77a4dd7a4d37a4c97a4c07a4b,
        0x67a4ac7a4a37a4997a4907a4867a47d7a4737a46a7a4607a4577a44e7a4457a4,
        0x3b7a4327a4297a4207a4177a40e7a4057a3fc7a3f37a3eb7a3e27a3d97a3d07a,
        0x3c87a3bf7a3b67a3ae7a3a57a39d7a3947a38c7a3837a37b7a3737a36b7a3627,
        0xa35a7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30a7a3037a2fb,
        0x7a2f37a2eb7a2e47a2dc7a2d57a2cd7a2c67a2be7a2b77a2b07a2a87a2a17a29,
        0xa7a2937a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2547a24d7a2467a2,
        0x3f7a2387a2327a22b7a2257a21e7a2187a2117a20b7a2047a1fe7a1f87a1f17a,
        0x1eb7a1e57a1df7a1d87a1d27a1cc7a1c67a1c07a1ba7a1b57a1af7a1a97a1a37,
        0xa19d7a1987a1927a18c7a1877a1817a17c7a1767a1717a16b7a1667a1617a15b,
        0x7a1567a1517a14c7a1477a1417a13c7a1377a1327a12d7a1297a1247a11f7a11,
        0xa7a1157a1117a10c7a1077a1037a0fe7a0fa7a0f57a0f17a0ec7a0e87a0e47a0,
        0xdf7a0db7a0d77a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0af7a,
        0x0ab7a0a87a0a47a0a07a09d7a0997a0967a0927a08f7a08b7a0887a0847a0817,
        0xa07e7a07b7a0787a0747a0717a06e7a06b7a0687a0657a0627a0607a05d7a05a,
        0x7a0577a0557a0527a04f7a04d7a04a7a0487a0457a0437a0417a03e7a03c7a03,
        0xa7a0387a0357a0337a0317a02f7a02d7a02b7a0297a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 237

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
        checkHeight grid (reachTick 200 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P237
