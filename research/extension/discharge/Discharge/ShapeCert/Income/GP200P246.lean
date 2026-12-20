import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857f2857c98578685728856b18562585581854ca85401853278523d8514,
        0x88504784f3c84e2884d0f84bef84acc849a58487c8475184626844fb843cf842,
        0xa58417d8405683f3183e0e83cee83bd183ab68399f8388b837798366c8356183,
        0x45a8335683255831578305d82f6682e7282d8282c9482baa82ac2829de828fd8,
        0x281e827438266a82594824c1823f082322822578218e820c88200481f4281e83,
        0x81dc681d0b81c5381b9d81ae881a3681986818d88182c81781816d9816328158,
        0xe814eb8144a813aa8130c81270811d68113d810a58100f80f7b80ee880e5680d,
        0xc680d3880cab80c1f80b9480b0b80a83809fc80976808f28086f807ed8076c80,
        0x6ec8066e805f080574804f98047e804058038d803168029f8022a801b6801438,
        0x00d08005f7ffee7ff7e7ff0f7fea17fe347fdc87fd5c7fcf27fc887fc1f7fbb6,
        0x7fb4f7fae87fa827fa1d7f9b87f9547f8f17f88f7f82d7f7cc7f76b7f70b7f6a,
        0xc7f64e7f5f07f5937f5367f4da7f47f7f4247f3ca7f3707f3177f2bf7f2677f2,
        0x107f1b97f1637f10d7f0b87f0637f00f7efbc7ef697ef167eec47ee727ee217e,
        0xdd17ed807ed317ece27ec937ec457ebf77eba97eb5c7eb107eac47ea787ea2d7,
        0xe9e27e9977e94d7e9047e8bb7e8727e8297e7e17e79a7e7537e70c7e6c57e67f,
        0x7e6397e5f47e5af7e56a7e5267e4e27e49e7e45b7e4187e3d57e3937e3517e31,
        0x07e2ce7e28d7e24d7e20c7e1cc7e18d7e14d7e10e7e0cf7e0917e0537e0157df,
        0xd77df9a7df5d7df207dee47dea87de6c7de307ddf57ddba7dd7f7dd457dd0a7d,
        0xcd07dc977dc5d7dc247dbeb7dbb27db7a7db417db0a7dad27da9a7da637da2c7,
        0xd9f57d9bf7d9897d9527d91d7d8e77d8b27d87d7d8487d8137d7de7d7aa7d776,
        0x7d7427d70f7d6db7d6a87d6757d6427d6107d5de7d5ab7d5797d5487d5167d4e,
        0x57d4b47d4837d4527d4217d3f17d3c17d3917d3617d3317d3027d2d37d2a47d2,
        0x757d2467d2187d1e97d1bb7d18d7d15f7d1327d1047d0d77d0aa7d07d7d0507d,
        0x0237cff77cfca7cf9e7cf727cf477cf1b7ceef7cec47ce997ce6e7ce437ce187,
        0xcdee7cdc37cd997cd6f7cd457cd1b7ccf27ccc87cc9f7cc767cc4d7cc247cbfb,
        0x7cbd27cbaa7cb827cb597cb317cb0a7cae27caba7ca937ca6b7ca447ca1d7c9f,
        0x67c9cf7c9a87c9827c95c7c9357c90f7c8e97c8c37c89d7c8787c8527c82d7c8,
        0x077c7e27c7bd7c7987c7747c74f7c72a7c7067c6e27c6be7c6997c6767c6527c,
        0x62e7c60a7c5e77c5c47c5a07c57d7c55a7c5377c5147c4f27c4cf7c4ad7c48a7,
        0xc4687c4467c4247c4027c3e07c3bf7c39d7c37c7c35a7c3397c3187c2f77c2d6,
        0x7c2b57c2947c2737c2537c2327c2127c1f27c1d27c1b27c1927c1727c1527c13,
        0x37c1137c0f47c0d47c0b57c0967c0777c0587c0397c01a7bffb7bfdd7bfbe7bf,
        0xa07bf817bf637bf457bf277bf097beeb7becd7beb07be927be757be577be3a7b,
        0xe1d7be007bde27bdc57bda97bd8c7bd6f7bd527bd367bd197bcfd7bce17bcc47,
        0xbca87bc8c7bc707bc547bc397bc1d7bc017bbe67bbca7bbaf7bb937bb787bb5d,
        0x7bb427bb277bb0c7baf17bad67babc7baa17ba877ba6c7ba527ba377ba1d7ba0,
        0x37b9e97b9cf7b9b57b99b7b9817b9687b94e7b9347b91b7b9027b8e87b8cf7b8,
        0xb67b89d7b8847b86b7b8527b8397b8207b8077b7ef7b7d67b7be7b7a57b78d7b,
        0x7757b75c7b7447b72c7b7147b6fc7b6e47b6cd7b6b57b69d7b6867b66e7b6577,
        0xb63f7b6287b6117b5f97b5e27b5cb7b5b47b59d7b5867b5707b5597b5427b52c,
        0x7b5157b4ff7b4e87b4d27b4bb7b4a57b48f7b4797b4637b44d7b4377b4217b40,
        0xb7b3f67b3e07b3ca7b3b57b39f7b38a7b3747b35f7b34a7b3357b3207b30a7b2,
        0xf57b2e07b2cc7b2b77b2a27b28d7b2797b2647b24f7b23b7b2267b2127b1fe7b,
        0x1e97b1d57b1c17b1ad7b1997b1857b1717b15d7b1497b1367b1227b10e7b0fb7,
        0xb0e77b0d47b0c07b0ad7b09a7b0867b0737b0607b04d7b03a7b0277b0147b001,
        0x7afee7afdb7afc97afb67afa37af917af7e7af6c7af597af477af357af237af1,
        0x07aefe7aeec7aeda7aec87aeb67aea47ae927ae817ae6f7ae5d7ae4c7ae3a7ae,
        0x287ae177ae067adf47ade37add27adc07adaf7ad9e7ad8d7ad7c7ad6b7ad5a7a,
        0xd497ad387ad277ad177ad067acf57ace57acd47acc47acb37aca37ac937ac827,
        0xac727ac627ac527ac427ac317ac217ac117ac027abf27abe27abd27abc27abb3,
        0x7aba37ab937ab847ab747ab657ab557ab467ab377ab277ab187ab097aafa7aae,
        0xb7aadc7aacd7aabe7aaaf7aaa07aa917aa827aa747aa657aa567aa487aa397aa,
        0x2b7aa1c7aa0e7a9ff7a9f17a9e37a9d57a9c67a9b87a9aa7a99c7a98e7a9807a,
        0x9727a9647a9567a9497a93b7a92d7a91f7a9127a9047a8f77a8e97a8dc7a8ce7,
        0xa8c17a8b47a8a67a8997a88c7a87f7a8727a8657a8587a84b7a83e7a8317a824,
        0x7a8177a80a7a7fd7a7f17a7e47a7d77a7cb7a7be7a7b27a7a57a7997a78d7a78,
        0x07a7747a7687a75c7a7507a7437a7377a72b7a71f7a7137a7077a6fc7a6f07a6,
        0xe47a6d87a6cd7a6c17a6b57a6aa7a69e7a6937a6877a67c7a6707a6657a65a7a,
        0x64e7a6437a6387a62d7a6227a6177a60c7a6017a5f67a5eb7a5e07a5d57a5ca7,
        0xa5c07a5b57a5aa7a5a07a5957a58b7a5807a5767a56b7a5617a5577a54c7a542,
        0x7a5387a52e7a5237a5197a50f7a5057a4fb7a4f17a4e77a4dd7a4d47a4ca7a4c,
        0x07a4b67a4ad7a4a37a4997a4907a4867a47d7a4737a46a7a4617a4577a44e7a4,
        0x457a43c7a4327a4297a4207a4177a40e7a4057a3fc7a3f37a3ea7a3e27a3d97a,
        0x3d07a3c77a3bf7a3b67a3ae7a3a57a39c7a3947a38c7a3837a37b7a3727a36a7,
        0xa3627a35a7a3527a3497a3417a3397a3317a3297a3217a3197a3127a30a7a302,
        0x7a2fa7a2f37a2eb7a2e37a2dc7a2d47a2cd7a2c57a2be7a2b67a2af7a2a87a2a,
        0x07a2997a2927a28b7a2847a27c7a2757a26e7a2677a2607a25a7a2537a24c7a2,
        0x457a23e7a2387a2317a22a7a2247a21d7a2177a2107a20a7a2037a1fd7a1f77a,
        0x1f07a1ea7a1e47a1de7a1d77a1d17a1cb7a1c57a1bf7a1b97a1b37a1ae7a1a87,
        0xa1a27a19c7a1967a1917a18b7a1867a1807a17a7a1757a16f7a16a7a1657a15f,
        0x7a15a7a1557a1507a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11,
        0xe7a1197a1147a10f7a10b7a1067a1017a0fd7a0f87a0f47a0f07a0eb7a0e77a0,
        0xe27a0de7a0da7a0d67a0d27a0cd7a0c97a0c57a0c17a0bd7a0b97a0b67a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09b7a0987a0947a0917a08d7a08a7a0877a0837,
        0xa0807a07d7a07a7a0767a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857f9857de857a785757856ec8566b855d3855258546585393852b1851c2850c,
        0x784fc084eb184d9a84c7e84b5c84a378490f847e5846ba8458f8446384339842,
        0x0f840e883fc283e9e83d7c83c5e83b4283a298391483801836f1835e5834dc83,
        0x3d6832d4831d5830d982fe082eeb82df982d0a82c1e82b3582a4f8296d8288d8,
        0x27b0826d6825fe8252a8245882389822bc821f28212a8206581fa281ee281e24,
        0x81d6881cae81bf781b4281a8f819dd8192e81881817d68172d81685815e08153,
        0xc8149a813f98135b812be8122281189810f08105a80fc580f3180e9f80e0e80d,
        0x7f80cf180c6480bd980b4f80ac680a3f809b980934808b08082d807ac8072c80,
        0x6ad8062f805b280536804bb80442803c980351802da80265801f08017c801098,
        0x0097800267ffb67ff477fed87fe6b7fdfe7fd927fd277fcbd7fc537fbea7fb82,
        0x7fb1b7fab57fa4f7f9ea7f9867f9227f8c07f85d7f7fc7f79b7f73b7f6dc7f67,
        0xd7f61f7f5c17f5647f5087f4ac7f4517f3f77f39d7f3447f2eb7f2937f23b7f1,
        0xe47f18e7f1387f0e27f08e7f0397efe57ef927ef3f7eeed7ee9b7ee4a7edf97e,
        0xda87ed597ed097ecba7ec6c7ec1d7ebd07eb837eb367eaea7ea9e7ea527ea077,
        0xe9bd7e9727e9297e8df7e8967e84e7e8057e7be7e7767e72f7e6e87e6a27e65c,
        0x7e6177e5d17e58c7e5487e5047e4c07e47d7e4397e3f77e3b47e3727e3307e2e,
        0xf7e2ae7e26d7e22d7e1ec7e1ad7e16d7e12e7e0ef7e0b07e0727e0347dff67df,
        0xb97df7c7df3f7df027dec67de8a7de4e7de137ddd77dd9c7dd627dd277dced7d,
        0xcb37dc7a7dc407dc077dbce7db967db5e7db257daee7dab67da7f7da487da117,
        0xd9da7d9a47d96d7d9387d9027d8cc7d8977d8627d82d7d7f97d7c47d7907d75c,
        0x7d7297d6f57d6c27d68f7d65c7d6297d5f77d5c47d5927d5617d52f7d4fd7d4c,
        0xc7d49b7d46a7d43a7d4097d3d97d3a97d3797d3497d31a7d2ea7d2bb7d28c7d2,
        0x5d7d22f7d2007d1d27d1a47d1767d1487d11b7d0ed7d0c07d0937d0667d03a7d,
        0x00d7cfe17cfb47cf887cf5c7cf317cf057ceda7ceaf7ce837ce587ce2e7ce037,
        0xcdd97cdae7cd847cd5a7cd307cd077ccdd7ccb47cc8a7cc617cc387cc0f7cbe7,
        0x7cbbe7cb967cb6e7cb457cb1d7caf67cace7caa67ca7f7ca587ca307ca097c9e,
        0x37c9bc7c9957c96f7c9487c9227c8fc7c8d67c8b07c88a7c8657c83f7c81a7c7,
        0xf57c7d07c7ab7c7867c7617c73d7c7187c6f47c6d07c6ab7c6877c6647c6407c,
        0x61c7c5f97c5d57c5b27c58f7c56c7c5497c5267c5037c4e07c4be7c49c7c4797,
        0xc4577c4357c4137c3f17c3cf7c3ae7c38c7c36b7c34a7c3287c3077c2e67c2c5,
        0x7c2a57c2847c2637c2437c2227c2027c1e27c1c27c1a27c1827c1627c1427c12,
        0x37c1037c0e47c0c57c0a57c0867c0677c0487c0297c00b7bfec7bfcd7bfaf7bf,
        0x917bf727bf547bf367bf187befa7bedc7bebf7bea17be837be667be497be2b7b,
        0xe0e7bdf17bdd47bdb77bd9a7bd7d7bd617bd447bd287bd0b7bcef7bcd37bcb67,
        0xbc9a7bc7e7bc627bc467bc2b7bc0f7bbf37bbd87bbbc7bba17bb867bb6b7bb4f,
        0x7bb347bb197baff7bae47bac97baae7ba947ba797ba5f7ba457ba2a7ba107b9f,
        0x67b9dc7b9c27b9a87b98e7b9747b95b7b9417b9287b90e7b8f57b8dc7b8c27b8,
        0xa97b8907b8777b85e7b8457b82c7b8147b7fb7b7e27b7ca7b7b17b7997b7817b,
        0x7697b7507b7387b7207b7087b6f07b6d97b6c17b6a97b6917b67a7b6627b64b7,
        0xb6347b61c7b6057b5ee7b5d77b5c07b5a97b5927b57b7b5647b54e7b5377b520,
        0x7b50a7b4f37b4dd7b4c77b4b07b49a7b4847b46e7b4587b4427b42c7b4167b40,
        0x07b3eb7b3d57b3c07b3aa7b3957b37f7b36a7b3547b33f7b32a7b3157b3007b2,
        0xeb7b2d67b2c17b2ac7b2987b2837b26e7b25a7b2457b2317b21c7b2087b1f47b,
        0x1df7b1cb7b1b77b1a37b18f7b17b7b1677b1537b1407b12c7b1187b1057b0f17,
        0xb0dd7b0ca7b0b77b0a37b0907b07d7b06a7b0567b0437b0307b01d7b00a7aff8,
        0x7afe57afd27afbf7afad7af9a7af887af757af637af507af3e7af2c7af197af0,
        0x77aef57aee37aed17aebf7aead7ae9b7ae8a7ae787ae667ae547ae437ae317ae,
        0x207ae0e7adfd7adec7adda7adc97adb87ada77ad957ad847ad737ad627ad527a,
        0xd417ad307ad1f7ad0e7acfe7aced7acdd7accc7acbc7acab7ac9b7ac8a7ac7a7,
        0xac6a7ac5a7ac4a7ac397ac297ac197ac097abfa7abea7abda7abca7abba7abab,
        0x7ab9b7ab8c7ab7c7ab6d7ab5d7ab4e7ab3e7ab2f7ab207ab117ab017aaf27aae,
        0x37aad47aac57aab67aaa77aa997aa8a7aa7b7aa6c7aa5e7aa4f7aa417aa327aa,
        0x237aa157aa077a9f87a9ea7a9dc7a9ce7a9bf7a9b17a9a37a9957a9877a9797a,
        0x96b7a95d7a9507a9427a9347a9267a9197a90b7a8fd7a8f07a8e27a8d57a8c87,
        0xa8ba7a8ad7a8a07a8927a8857a8787a86b7a85e7a8517a8447a8377a82a7a81d,
        0x7a8117a8047a7f77a7ea7a7de7a7d17a7c57a7b87a7ac7a79f7a7937a7877a77,
        0xa7a76e7a7627a7567a7497a73d7a7317a7257a7197a70d7a7027a6f67a6ea7a6,
        0xde7a6d27a6c77a6bb7a6af7a6a47a6987a68d7a6817a6767a66b7a65f7a6547a,
        0x6497a63e7a6327a6277a61c7a6117a6067a5fb7a5f07a5e57a5db7a5d07a5c57,
        0xa5ba7a5b07a5a57a59a7a5907a5857a57b7a5707a5667a55c7a5517a5477a53d,
        0x7a5337a5287a51e7a5147a50a7a5007a4f67a4ec7a4e27a4d97a4cf7a4c57a4b,
        0xb7a4b27a4a87a49e7a4957a48b7a4827a4787a46f7a4657a45c7a4537a4497a4,
        0x407a4377a42e7a4257a41c7a4137a40a7a4017a3f87a3ef7a3e67a3dd7a3d57a,
        0x3cc7a3c37a3ba7a3b27a3a97a3a17a3987a3907a3877a37f7a3777a36e7a3667,
        0xa35e7a3567a34e7a3457a33d7a3357a32d7a3257a31d7a3167a30e7a3067a2fe,
        0x7a2f67a2ef7a2e77a2df7a2d87a2d07a2c97a2c17a2ba7a2b37a2ab7a2a47a29,
        0xd7a2957a28e7a2877a2807a2797a2727a26b7a2647a25d7a2567a24f7a2487a2,
        0x427a23b7a2347a22e7a2277a2207a21a7a2137a20d7a2067a2007a1fa7a1f37a,
        0x1ed7a1e77a1e17a1db7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1ab7a1a57,
        0xa19f7a1997a1947a18e7a1887a1837a17d7a1787a1727a16d7a1677a1627a15d,
        0x7a1577a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1167a1127a10d7a1087a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0317a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 246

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
        checkHeight grid (reachTick 200 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P246
