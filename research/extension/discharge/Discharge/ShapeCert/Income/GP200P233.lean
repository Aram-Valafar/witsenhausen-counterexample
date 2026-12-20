import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P233

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000823fe823f8823ef823e1823d0823bb823a28238582365823418231a822f,
        0x0822c2822908225b82224821e9821ab8216b82127820e1820988204d81fff81f,
        0xaf81f5d81f0981eb381e5a81e0081da481d4681ce781c8681c2481bc081b5c81,
        0xaf681a8f81a26819bd81953818e88187d81810817a381736816c881659815ea8,
        0x157b8150b8149b8142b813ba8134a812d981268811f78118681115810a581034,
        0x80fc380f5380ee280e7280e0280d9280d2380cb380c4480bd580b6780af980a8,
        0xb80a1d809b080943808d78086b807ff8079480729806be80654805ea80581805,
        0x19804b080448803e18037a80313802ad80248801e38017e8011a800b6800537f,
        0xff07ff8d7ff2c7feca7fe697fe097fda97fd497fcea7fc8b7fc2d7fbd07fb727,
        0xfb167fab97fa5e7fa027f9a77f94d7f8f37f8997f8407f7e87f78f7f7387f6e0,
        0x7f6897f6337f5dd7f5877f5327f4dd7f4897f4357f3e27f38f7f33c7f2ea7f29,
        0x87f2477f1f67f1a57f1557f1057f0b67f0677f0187efca7ef7c7ef2e7eee17ee,
        0x947ee487edfc7edb07ed657ed1a7ecd07ec867ec3c7ebf27eba97eb607eb187e,
        0xad07ea887ea417e9fa7e9b37e96d7e9277e8e17e89b7e8567e8117e7cd7e7897,
        0xe7457e7017e6be7e67b7e6397e5f67e5b47e5737e5317e4f07e4af7e46f7e42f,
        0x7e3ef7e3af7e3707e3317e2f27e2b37e2757e2377e1f97e1bc7e17e7e1417e10,
        0x57e0c87e08c7e0507e0157dfd97df9e7df637df297deee7deb47de7a7de417de,
        0x077ddce7dd957dd5c7dd247dcec7dcb47dc7c7dc447dc0d7dbd67db9f7db687d,
        0xb327dafc7dac67da907da5a7da257d9f07d9bb7d9867d9527d91d7d8e97d8b57,
        0xd8817d84e7d81b7d7e87d7b57d7827d7507d71d7d6eb7d6b97d6877d6567d625,
        0x7d5f37d5c27d5927d5617d5317d5007d4d07d4a07d4717d4417d4127d3e37d3b,
        0x47d3857d3567d3287d2f97d2cb7d29d7d26f7d2427d2147d1e77d1ba7d18d7d1,
        0x607d1337d1077d0da7d0ae7d0827d0567d02a7cfff7cfd37cfa87cf7d7cf527c,
        0xf277cefd7ced27cea87ce7d7ce537ce297ce007cdd67cdac7cd837cd5a7cd317,
        0xcd087ccdf7ccb67cc8e7cc657cc3d7cc157cbed7cbc57cb9e7cb767cb4f7cb27,
        0x7cb007cad97cab27ca8b7ca657ca3e7ca187c9f17c9cb7c9a57c97f7c9597c93,
        0x47c90e7c8e97c8c47c89e7c8797c8547c8307c80b7c7e67c7c27c79d7c7797c7,
        0x557c7317c70d7c6e97c6c67c6a27c67f7c65c7c6387c6157c5f27c5cf7c5ad7c,
        0x58a7c5677c5457c5237c5007c4de7c4bc7c49a7c4787c4577c4357c4147c3f27,
        0xc3d17c3b07c38f7c36e7c34d7c32c7c30b7c2eb7c2ca7c2aa7c28a7c2697c249,
        0x7c2297c2097c1ea7c1ca7c1aa7c18b7c16b7c14c7c12d7c10e7c0ef7c0d07c0b,
        0x17c0927c0737c0557c0367c0187bffa7bfdb7bfbd7bf9f7bf817bf637bf467bf,
        0x287bf0a7beed7becf7beb27be957be787be5a7be3d7be207be047bde77bdca7b,
        0xdae7bd917bd757bd587bd3c7bd207bd047bce87bccc7bcb07bc947bc797bc5d7,
        0xbc417bc267bc0b7bbef7bbd47bbb97bb9e7bb837bb687bb4d7bb327bb187bafd,
        0x7bae37bac87baae7ba937ba797ba5f7ba457ba2b7ba117b9f77b9dd7b9c47b9a,
        0xa7b9907b9777b95e7b9447b92b7b9127b8f97b8df7b8c67b8ae7b8957b87c7b8,
        0x637b84b7b8327b8197b8017b7e97b7d07b7b87b7a07b7887b7707b7587b7407b,
        0x7287b7107b6f97b6e17b6c97b6b27b69a7b6837b66c7b6557b63d7b6267b60f7,
        0xb5f87b5e17b5ca7b5b47b59d7b5867b5707b5597b5437b52c7b5167b4ff7b4e9,
        0x7b4d37b4bd7b4a77b4917b47b7b4657b44f7b43a7b4247b40e7b3f97b3e37b3c,
        0xe7b3b87b3a37b38e7b3797b3637b34e7b3397b3247b30f7b2fa7b2e67b2d17b2,
        0xbc7b2a87b2937b27f7b26a7b2567b2417b22d7b2197b2057b1f07b1dc7b1c87b,
        0x1b47b1a17b18d7b1797b1657b1517b13e7b12a7b1177b1037b0f07b0dd7b0c97,
        0xb0b67b0a37b0907b07d7b06a7b0577b0447b0317b01e7b00b7aff87afe67afd3,
        0x7afc17afae7af9c7af897af777af657af527af407af2e7af1c7af0a7aef87aee,
        0x67aed47aec27aeb07ae9f7ae8d7ae7b7ae6a7ae587ae477ae357ae247ae127ae,
        0x017adf07addf7adce7adbc7adab7ad9a7ad897ad797ad687ad577ad467ad357a,
        0xd257ad147ad047acf37ace37acd27acc27acb17aca17ac917ac817ac717ac607,
        0xac507ac407ac307ac217ac117ac017abf17abe17abd27abc27abb27aba37ab93,
        0x7ab847ab757ab657ab567ab477ab377ab287ab197ab0a7aafb7aaec7aadd7aac,
        0xe7aabf7aab07aaa27aa937aa847aa767aa677aa587aa4a7aa3b7aa2d7aa1f7aa,
        0x107aa027a9f47a9e67a9d77a9c97a9bb7a9ad7a99f7a9917a9837a9757a9687a,
        0x95a7a94c7a93e7a9317a9237a9167a9087a8fb7a8ed7a8e07a8d37a8c57a8b87,
        0xa8ab7a89e7a8907a8837a8767a8697a85c7a84f7a8427a8367a8297a81c7a80f,
        0x7a8037a7f67a7e97a7dd7a7d07a7c47a7b77a7ab7a79f7a7927a7867a77a7a76,
        0xe7a7627a7557a7497a73d7a7317a7257a71a7a70e7a7027a6f67a6ea7a6df7a6,
        0xd37a6c77a6bc7a6b07a6a57a6997a68e7a6837a6777a66c7a6617a6557a64a7a,
        0x63f7a6347a6297a61e7a6137a6087a5fd7a5f27a5e77a5dd7a5d27a5c77a5bc7,
        0xa5b27a5a77a59d7a5927a5887a57d7a5737a5697a55e7a5547a54a7a5407a535,
        0x7a52b7a5217a5177a50d7a5037a4f97a4ef7a4e57a4dc7a4d27a4c87a4be7a4b,
        0x57a4ab7a4a27a4987a48f7a4857a47c7a4727a4697a4607a4567a44d7a4447a4,
        0x3b7a4327a4297a4207a4177a40e7a4057a3fc7a3f37a3ea7a3e17a3d97a3d07a,
        0x3c77a3bf7a3b67a3ad7a3a57a39c7a3947a38c7a3837a37b7a3737a36a7a3627,
        0xa35a7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30b7a3037a2fb,
        0x7a2f37a2ec7a2e47a2dd7a2d57a2ce7a2c67a2bf7a2b77a2b07a2a97a2a17a29,
        0xa7a2937a28c7a2857a27e7a2777a2707a2697a2627a25b7a2547a24d7a2477a2,
        0x407a2397a2327a22c7a2257a21f7a2187a2127a20b7a2057a1ff7a1f87a1f27a,
        0x1ec7a1e67a1df7a1d97a1d37a1cd7a1c77a1c17a1bb7a1b57a1b07a1aa7a1a47,
        0xa19e7a1997a1937a18d7a1887a1827a17d7a1777a1727a16c7a1677a1627a15c,
        0x7a1577a1527a14d7a1487a1427a13d7a1387a1337a12e7a12a7a1257a1207a11,
        0xb7a1167a1127a10d7a1087a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cc7a0c87a0c47a0c07a0bc7a0b87a0b47a0b07a,
        0x0ac7a0a97a0a57a0a17a09e7a09a7a0977a0937a0907a08c7a0897a0867a0827,
        0xa07f7a07c7a0797a0757a0727a06f7a06c7a0697a0667a0637a0617a05e7a05b,
        0x7a0587a0567a0537a0507a04e7a04b7a0497a0467a0447a0427a03f7a03d7a03,
        0xb7a0387a0367a0347a0327a0307a02e7a02c7a02a7a0287a0267a0257a0237a0,
        0x217a0207a01e7a01c7a01b7a0197a0187a0167a0157a0147a0127a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x823ff823fb823f3823e8823d8823c5823ae8239382375823538232e82305822d,
        0x8822a9822768224082206821ca8218b8214982104820bd820738202681fd781f,
        0x8681f3381ede81e8681e2d81dd281d7581d1681cb681c5581bf281b8e81b2881,
        0xac281a5a819f2819888191e818b281846817da8176c816ff8169081621815b28,
        0x1543814d381463813f28138281311812a08122f811bf8114e810dd8106c80ffb,
        0x80f8b80f1a80eaa80e3a80dca80d5a80ceb80c7b80c0c80b9e80b2f80ac180a5,
        0x4809e6809798090d808a080835807c98075e806f3806898061f805b68054d804,
        0xe48047c80414803ad80346802e08027a80215801b08014c800e880084800217f,
        0xfbe7ff5c7fefb7fe997fe397fdd97fd797fd197fcbb7fc5c7fbfe7fba17fb447,
        0xfae77fa8b7fa307f9d57f97a7f9207f8c67f86d7f8147f7bb7f7637f70c7f6b5,
        0x7f65e7f6087f5b27f55d7f5087f4b37f45f7f40b7f3b87f3657f3137f2c17f26,
        0xf7f21e7f1cd7f17d7f12d7f0dd7f08e7f03f7eff17efa37ef557ef087eebb7ee,
        0x6e7ee227edd67ed8b7ed407ecf57ecab7ec617ec177ebce7eb857eb3c7eaf47e,
        0xaac7ea647ea1d7e9d67e9907e9497e9047e8be7e8797e8347e7ef7e7ab7e7677,
        0xe7237e6e07e69d7e65a7e6187e5d57e5947e5527e5117e4d07e48f7e44f7e40f,
        0x7e3cf7e38f7e3507e3117e2d27e2947e2567e2187e1da7e19d7e1607e1237e0e,
        0x77e0aa7e06e7e0327dff77dfbc7df817df467df0b7ded17de977de5d7de247dd,
        0xea7ddb17dd797dd407dd087dccf7dc987dc607dc287dbf17dbba7db837db4d7d,
        0xb177dae07daab7da757da3f7da0a7d9d57d9a07d96c7d9377d9037d8cf7d89b7,
        0xd8687d8347d8017d7ce7d79b7d7697d7367d7047d6d27d6a07d66f7d63d7d60c,
        0x7d5db7d5aa7d5797d5497d5187d4e87d4b87d4887d4597d4297d3fa7d3cb7d39,
        0xc7d36d7d33f7d3107d2e27d2b47d2867d2587d22b7d1fd7d1d07d1a37d1767d1,
        0x497d11d7d0f07d0c47d0987d06c7d0407d0157cfe97cfbe7cf927cf677cf3d7c,
        0xf127cee77cebd7ce927ce687ce3e7ce147cdeb7cdc17cd987cd6e7cd457cd1c7,
        0xccf37cccb7cca27cc7a7cc517cc297cc017cbd97cbb17cb8a7cb627cb3b7cb14,
        0x7caed7cac67ca9f7ca787ca517ca2b7ca047c9de7c9b87c9927c96c7c9477c92,
        0x17c8fc7c8d67c8b17c88c7c8677c8427c81d7c7f97c7d47c7b07c78b7c7677c7,
        0x437c71f7c6fb7c6d87c6b47c6917c66d7c64a7c6277c6047c5e17c5be7c59b7c,
        0x5797c5567c5347c5117c4ef7c4cd7c4ab7c4897c4687c4467c4247c4037c3e27,
        0xc3c07c39f7c37e7c35d7c33c7c31c7c2fb7c2db7c2ba7c29a7c27a7c2597c239,
        0x7c2197c1fa7c1da7c1ba7c19b7c17b7c15c7c13c7c11d7c0fe7c0df7c0c07c0a,
        0x17c0837c0647c0467c0277c0097bfea7bfcc7bfae7bf907bf727bf547bf377bf,
        0x197befb7bede7bec17bea37be867be697be4c7be2f7be127bdf57bdd97bdbc7b,
        0xd9f7bd837bd677bd4a7bd2e7bd127bcf67bcda7bcbe7bca27bc867bc6b7bc4f7,
        0xbc347bc187bbfd7bbe27bbc67bbab7bb907bb757bb5b7bb407bb257bb0a7baf0,
        0x7bad57babb7baa17ba867ba6c7ba527ba387ba1e7ba047b9ea7b9d17b9b77b99,
        0xd7b9847b96a7b9517b9387b91e7b9057b8ec7b8d37b8ba7b8a17b8887b8707b8,
        0x577b83e7b8267b80d7b7f57b7dc7b7c47b7ac7b7947b77c7b7647b74c7b7347b,
        0x71c7b7047b6ed7b6d57b6be7b6a67b68f7b6777b6607b6497b6327b61b7b6047,
        0xb5ed7b5d67b5bf7b5a87b5927b57b7b5647b54e7b5377b5217b50b7b4f47b4de,
        0x7b4c87b4b27b49c7b4867b4707b45a7b4447b42f7b4197b4037b3ee7b3d87b3c,
        0x37b3ae7b3987b3837b36e7b3597b3447b32f7b31a7b3057b2f07b2db7b2c77b2,
        0xb27b29d7b2897b2747b2607b24b7b2377b2237b20f7b1fb7b1e67b1d27b1be7b,
        0x1aa7b1977b1837b16f7b15b7b1487b1347b1217b10d7b0fa7b0e67b0d37b0c07,
        0xb0ac7b0997b0867b0737b0607b04d7b03a7b0277b0157b0027afef7afdc7afca,
        0x7afb77afa57af927af807af6e7af5b7af497af377af257af137af017aeef7aed,
        0xd7aecb7aeb97aea77ae967ae847ae727ae617ae4f7ae3e7ae2d7ae1b7ae0a7ad,
        0xf97ade77add67adc57adb47ada37ad927ad817ad707ad5f7ad4f7ad3e7ad2d7a,
        0xd1c7ad0c7acfb7aceb7acda7acca7acba7aca97ac997ac897ac797ac697ac587,
        0xac487ac387ac297ac197ac097abf97abe97abda7abca7abba7abab7ab9b7ab8c,
        0x7ab7c7ab6d7ab5e7ab4e7ab3f7ab307ab217ab127ab027aaf37aae47aad67aac,
        0x77aab87aaa97aa9a7aa8c7aa7d7aa6e7aa607aa517aa437aa347aa267aa177aa,
        0x097a9fb7a9ed7a9de7a9d07a9c27a9b47a9a67a9987a98a7a97c7a96f7a9617a,
        0x9537a9457a9387a92a7a91c7a90f7a9017a8f47a8e77a8d97a8cc7a8bf7a8b17,
        0xa8a47a8977a88a7a87d7a8707a8637a8567a8497a83c7a82f7a8227a8167a809,
        0x7a7fc7a7f07a7e37a7d77a7ca7a7be7a7b17a7a57a7997a78c7a7807a7747a76,
        0x87a75c7a74f7a7437a7377a72b7a7207a7147a7087a6fc7a6f07a6e57a6d97a6,
        0xcd7a6c27a6b67a6ab7a69f7a6947a6887a67d7a6727a6667a65b7a6507a6457a,
        0x63a7a62e7a6237a6187a60d7a6027a5f87a5ed7a5e27a5d77a5cc7a5c27a5b77,
        0xa5ad7a5a27a5977a58d7a5827a5787a56e7a5637a5597a54f7a5457a53a7a530,
        0x7a5267a51c7a5127a5087a4fe7a4f47a4ea7a4e17a4d77a4cd7a4c37a4ba7a4b,
        0x07a4a67a49d7a4937a48a7a4807a4777a46e7a4647a45b7a4527a4497a43f7a4,
        0x367a42d7a4247a41b7a4127a4097a4007a3f77a3ee7a3e67a3dd7a3d47a3cc7a,
        0x3c37a3ba7a3b27a3a97a3a17a3987a3907a3877a37f7a3777a36f7a3667a35e7,
        0xa3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3077a2ff7a2f7,
        0x7a2f07a2e87a2e07a2d97a2d17a2ca7a2c27a2bb7a2b47a2ac7a2a57a29e7a29,
        0x77a28f7a2887a2817a27a7a2737a26c7a2657a25e7a2587a2517a24a7a2437a2,
        0x3c7a2367a22f7a2297a2227a21c7a2157a20f7a2087a2027a1fb7a1f57a1ef7a,
        0x1e97a1e37a1dc7a1d67a1d07a1ca7a1c47a1be7a1b87a1b27a1ad7a1a77a1a17,
        0xa19b7a1967a1907a18a7a1857a17f7a17a7a1747a16f7a16a7a1647a15f7a15a,
        0x7a1547a14f7a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11e7a11,
        0x97a1147a10f7a10b7a1067a1027a0fd7a0f87a0f47a0f07a0eb7a0e77a0e37a0,
        0xde7a0da7a0d67a0d27a0ce7a0ca7a0c67a0c27a0be7a0ba7a0b67a0b27a0ae7a,
        0x0ab7a0a77a0a37a09f7a09c7a0987a0957a0917a08e7a08b7a0877a0847a0817,
        0xa07d7a07a7a0777a0747a0717a06e7a06b7a0687a0657a0627a05f7a05c7a05a,
        0x7a0577a0547a0527a04f7a04c7a04a7a0487a0457a0437a0407a03e7a03c7a03,
        0xa7a0377a0357a0337a0317a02f7a02d7a02b7a0297a0277a0267a0247a0227a0,
        0x207a01f7a01d7a01c7a01a7a0197a0177a0167a0147a0137a0127a0117a00f7a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 233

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
        checkHeight grid (reachTick 200 233) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 233 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 233 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P233
