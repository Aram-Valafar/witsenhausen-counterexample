import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P231

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000081bff81bfa81bf381be981bdc81bcc81bba81ba481b8c81b7181b5481b3,
        0x481b1181aec81ac481a9a81a6d81a3e81a0d819d9819a48196c81932818f6818,
        0xb88187881837817f3817ae817678171f816d58168a8163d815ef8159f8154f81,
        0x4fd814aa8145581400813aa81353812fb812a281249811ef8119481138810dc8,
        0x107f8102280fc480f6680f0780ea880e4980de980d8980d2980cc980c6880c07,
        0x80ba680b4580ae480a8380a22809c18095f808fe8089d8083c807db8077a8071,
        0x9806b880658805f78059780537804d78047780418803b880359802fa8029c802,
        0x3d801df8018180124800c78006a8000d7ffb07ff547fef97fe9d7fe427fde77f,
        0xd8c7fd327fcd87fc7f7fc267fbcd7fb747fb1c7fac47fa6d7fa157f9bf7f9687,
        0xf9127f8bc7f8677f8127f7bd7f7697f7157f6c17f66e7f61b7f5c87f5767f524,
        0x7f4d27f4817f4307f3e07f38f7f3407f2f07f2a17f2527f2047f1b67f1687f11,
        0xa7f0cd7f0817f0347efe87ef9c7ef517ef067eebb7ee717ee277eddd7ed937ed,
        0x4a7ed017ecb97ec717ec297ebe17eb9a7eb537eb0c7eac67ea807ea3a7e9f57e,
        0x9b07e96b7e9277e8e27e89e7e85b7e8177e7d47e7927e74f7e70d7e6cb7e6897,
        0xe6487e6077e5c67e5867e5457e5057e4c67e4867e4477e4087e3ca7e38b7e34d,
        0x7e30f7e2d27e2947e2577e21a7e1de7e1a17e1657e1297e0ee7e0b27e0777e03,
        0xc7e0027dfc77df8d7df537df1a7dee07dea77de6e7de357ddfd7ddc47dd8c7dd,
        0x547dd1d7dce57dcae7dc777dc407dc097dbd37db9d7db677db317dafc7dac67d,
        0xa917da5c7da287d9f37d9bf7d98b7d9577d9237d8f07d8bc7d8897d8567d8247,
        0xd7f17d7bf7d78c7d75a7d7297d6f77d6c67d6947d6637d6327d6027d5d17d5a1,
        0x7d5717d5417d5117d4e17d4b27d4827d4537d4247d3f67d3c77d3997d36a7d33,
        0xc7d30e7d2e07d2b37d2857d2587d22b7d1fe7d1d17d1a47d1787d14b7d11f7d0,
        0xf37d0c77d09c7d0707d0447d0197cfee7cfc37cf987cf6e7cf437cf197ceee7c,
        0xec47ce9a7ce707ce477ce1d7cdf47cdca7cda17cd787cd4f7cd277ccfe7ccd67,
        0xccad7cc857cc5d7cc357cc0d7cbe67cbbe7cb977cb6f7cb487cb217cafa7cad4,
        0x7caad7ca877ca607ca3a7ca147c9ee7c9c87c9a27c97c7c9577c9327c90c7c8e,
        0x77c8c27c89d7c8787c8547c82f7c80b7c7e67c7c27c79e7c77a7c7567c7327c7,
        0x0f7c6eb7c6c87c6a47c6817c65e7c63b7c6187c5f57c5d37c5b07c58e7c56b7c,
        0x5497c5277c5057c4e37c4c17c49f7c47e7c45c7c43b7c4197c3f87c3d77c3b67,
        0xc3957c3747c3537c3337c3127c2f27c2d27c2b17c2917c2717c2517c2317c212,
        0x7c1f27c1d27c1b37c1947c1747c1557c1367c1177c0f87c0d97c0ba7c09c7c07,
        0xd7c05f7c0407c0227c0047bfe67bfc87bfaa7bf8c7bf6e7bf517bf337bf167be,
        0xf87bedb7bebe7bea07be837be667be497be2d7be107bdf37bdd77bdba7bd9e7b,
        0xd817bd657bd497bd2d7bd117bcf57bcd97bcbd7bca27bc867bc6b7bc4f7bc347,
        0xbc187bbfd7bbe27bbc77bbac7bb917bb767bb5c7bb417bb267bb0c7baf17bad7,
        0x7babd7baa27ba887ba6e7ba547ba3a7ba207ba067b9ed7b9d37b9b97b9a07b98,
        0x77b96d7b9547b93b7b9227b9087b8ef7b8d67b8be7b8a57b88c7b8737b85b7b8,
        0x427b82a7b8117b7f97b7e17b7c97b7b17b7987b7807b7697b7517b7397b7217b,
        0x7097b6f27b6da7b6c37b6ab7b6947b67d7b6667b64f7b6377b6207b6097b5f37,
        0xb5dc7b5c57b5ae7b5987b5817b56b7b5547b53e7b5277b5117b4fb7b4e57b4cf,
        0x7b4b97b4a37b48d7b4777b4617b44b7b4367b4207b40b7b3f57b3e07b3ca7b3b,
        0x57b3a07b38b7b3767b3607b34b7b3367b3227b30d7b2f87b2e37b2cf7b2ba7b2,
        0xa57b2917b27c7b2687b2547b23f7b22b7b2177b2037b1ef7b1db7b1c77b1b37b,
        0x19f7b18b7b1787b1647b1507b13d7b1297b1167b1027b0ef7b0dc7b0c97b0b57,
        0xb0a27b08f7b07c7b0697b0567b0437b0317b01e7b00b7aff87afe67afd37afc1,
        0x7afae7af9c7af8a7af777af657af537af417af2f7af1d7af0b7aef97aee77aed,
        0x57aec37aeb17aea07ae8e7ae7c7ae6b7ae597ae487ae377ae257ae147ae037ad,
        0xf17ade07adcf7adbe7adad7ad9c7ad8b7ad7a7ad6a7ad597ad487ad377ad277a,
        0xd167ad067acf57ace57acd47acc47acb47aca37ac937ac837ac737ac637ac537,
        0xac437ac337ac237ac137ac047abf47abe47abd47abc57abb57aba67ab967ab87,
        0x7ab787ab687ab597ab4a7ab3b7ab2b7ab1c7ab0d7aafe7aaef7aae07aad17aac,
        0x37aab47aaa57aa967aa887aa797aa6b7aa5c7aa4d7aa3f7aa317aa227aa147aa,
        0x067a9f87a9e97a9db7a9cd7a9bf7a9b17a9a37a9957a9877a9797a96c7a95e7a,
        0x9507a9437a9357a9277a91a7a90c7a8ff7a8f17a8e47a8d77a8c97a8bc7a8af7,
        0xa8a27a8957a8887a87b7a86e7a8617a8547a8477a83a7a82d7a8217a8147a807,
        0x7a7fb7a7ee7a7e17a7d57a7c87a7bc7a7b07a7a37a7977a78b7a77f7a7727a76,
        0x67a75a7a74e7a7427a7367a72a7a71e7a7127a7077a6fb7a6ef7a6e37a6d87a6,
        0xcc7a6c17a6b57a6aa7a69e7a6937a6877a67c7a6717a6667a65a7a64f7a6447a,
        0x6397a62e7a6237a6187a60d7a6027a5f77a5ec7a5e27a5d77a5cc7a5c17a5b77,
        0xa5ac7a5a27a5977a58d7a5827a5787a56e7a5637a5597a54f7a5457a53a7a530,
        0x7a5267a51c7a5127a5087a4fe7a4f47a4eb7a4e17a4d77a4cd7a4c47a4ba7a4b,
        0x07a4a77a49d7a4947a48a7a4817a4777a46e7a4657a45b7a4527a4497a4407a4,
        0x377a42e7a4257a41c7a4137a40a7a4017a3f87a3ef7a3e67a3de7a3d57a3cc7a,
        0x3c47a3bb7a3b27a3aa7a3a17a3997a3917a3887a3807a3787a36f7a3677a35f7,
        0xa3577a34f7a3477a33f7a3377a32f7a3277a31f7a3177a30f7a3087a3007a2f8,
        0x7a2f17a2e97a2e17a2da7a2d27a2cb7a2c47a2bc7a2b57a2ae7a2a67a29f7a29,
        0x87a2917a28a7a2827a27b7a2747a26d7a2677a2607a2597a2527a24b7a2447a2,
        0x3e7a2377a2307a22a7a2237a21d7a2167a2107a2097a2037a1fd7a1f77a1f07a,
        0x1ea7a1e47a1de7a1d87a1d27a1cc7a1c67a1c07a1ba7a1b47a1ae7a1a87a1a27,
        0xa19d7a1977a1917a18c7a1867a1817a17b7a1767a1707a16b7a1667a1607a15b,
        0x7a1567a1517a14b7a1467a1417a13c7a1377a1327a12d7a1297a1247a11f7a11,
        0xa7a1157a1117a10c7a1077a1037a0fe7a0fa7a0f57a0f17a0ed7a0e87a0e47a0,
        0xe07a0db7a0d77a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0b07a,
        0x0ac7a0a87a0a47a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07f7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05b,
        0x7a0587a0557a0537a0507a04d7a04b7a0487a0467a0447a0417a03f7a03d7a03,
        0xa7a0387a0367a0347a0327a0307a02e7a02c7a02a7a0287a0267a0257a0237a0,
        0x217a01f7a01e7a01c7a01b7a0197a0187a0167a0157a0147a0127a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x81bff81bfc81bf781bee81be281bd481bc381baf81b9881b7f81b6381b4481b2,
        0x281afe81ad881aaf81a8381a5681a26819f3819be819888194f81914818d7818,
        0x988185781815817d18178b81743816fa816af8166381616815c7815778152581,
        0x4d38147f8142b813d58137f81327812cf812768121c811c1811668110a810ad8,
        0x105080ff380f9580f3680ed880e7880e1980db980d5980cf980c9880c3780bd7,
        0x80b7680b1580ab380a52809f1809908092f808cd8086c8080b807aa80749806e,
        0x88068880627805c78056780507804a780447803e8803898032a802cb8026c802,
        0x0e801b080152800f5800988003b7ffde7ff827ff267fecb7fe6f7fe147fdba7f,
        0xd5f7fd057fcab7fc527fbf97fba07fb487faf07fa987fa417f9ea7f9937f93d7,
        0xf8e77f8917f83c7f7e77f7937f73e7f6eb7f6977f6447f5f17f59f7f54d7f4fb,
        0x7f4aa7f4597f4087f3b77f3677f3187f2c97f27a7f22b7f1dd7f18f7f1417f0f,
        0x47f0a77f05a7f00e7efc27ef777ef2b7eee07ee967ee4c7ee027edb87ed6f7ed,
        0x267ecdd7ec957ec4d7ec057ebbe7eb767eb307eae97eaa37ea5d7ea187e9d27e,
        0x98d7e9497e9047e8c07e87d7e8397e7f67e7b37e7707e72e7e6ec7e6aa7e6697,
        0xe6277e5e77e5a67e5667e5257e4e67e4a67e4677e4287e3e97e3aa7e36c7e32e,
        0x7e2f07e2b37e2767e2397e1fc7e1bf7e1837e1477e10c7e0d07e0957e05a7e01,
        0xf7dfe57dfaa7df707df367defd7dec37de8a7de517de197dde07dda87dd707dd,
        0x387dd017dcc97dc927dc5b7dc257dbee7dbb87db827db4c7db167dae17daac7d,
        0xa777da427da0d7d9d97d9a57d9717d93d7d9097d8d67d8a37d8707d83d7d80a7,
        0xd7d87d7a67d7737d7427d7107d6de7d6ad7d67c7d64b7d61a7d5e97d5b97d589,
        0x7d5597d5297d4f97d4c97d49a7d46b7d43c7d40d7d3de7d3b07d3817d3537d32,
        0x57d2f77d2ca7d29c7d26f7d2417d2147d1e77d1bb7d18e7d1627d1357d1097d0,
        0xdd7d0b17d0867d05a7d02f7d0047cfd97cfae7cf837cf587cf2e7cf037ced97c,
        0xeaf7ce857ce5b7ce327ce087cddf7cdb67cd8d7cd647cd3b7cd127ccea7ccc17,
        0xcc997cc717cc497cc217cbf97cbd27cbaa7cb837cb5c7cb357cb0e7cae77cac0,
        0x7ca9a7ca737ca4d7ca277ca017c9db7c9b57c98f7c96a7c9447c91f7c8fa7c8d,
        0x57c8b07c88b7c8667c8417c81d7c7f87c7d47c7b07c78c7c7687c7447c7207c6,
        0xfd7c6d97c6b67c6937c66f7c64c7c6297c6077c5e47c5c17c59f7c57c7c55a7c,
        0x5387c5167c4f47c4d27c4b07c48e7c46d7c44b7c42a7c4097c3e87c3c67c3a57,
        0xc3857c3647c3437c3237c3027c2e27c2c17c2a17c2817c2617c2417c2217c202,
        0x7c1e27c1c37c1a37c1847c1657c1467c1267c1077c0e97c0ca7c0ab7c08d7c06,
        0xe7c0507c0317c0137bff57bfd77bfb97bf9b7bf7d7bf5f7bf427bf247bf077be,
        0xe97becc7beaf7be927be757be587be3b7be1e7be027bde57bdc87bdac7bd907b,
        0xd737bd577bd3b7bd1f7bd037bce77bccb7bcb07bc947bc787bc5d7bc417bc267,
        0xbc0b7bbf07bbd57bbba7bb9f7bb847bb697bb4e7bb347bb197bafe7bae47baca,
        0x7baaf7ba957ba7b7ba617ba477ba2d7ba137b9fa7b9e07b9c67b9ad7b9937b97,
        0xa7b9617b9477b92e7b9157b8fc7b8e37b8ca7b8b17b8987b8807b8677b84f7b8,
        0x367b81e7b8057b7ed7b7d57b7bd7b7a47b78c7b7747b75d7b7457b72d7b7157b,
        0x6fe7b6e67b6cf7b6b77b6a07b6897b6717b65a7b6437b62c7b6157b5fe7b5e77,
        0xb5d07b5ba7b5a37b58c7b5767b55f7b5497b5337b51c7b5067b4f07b4da7b4c4,
        0x7b4ae7b4987b4827b46c7b4567b4417b42b7b4157b4007b3ea7b3d57b3c07b3a,
        0xa7b3957b3807b36b7b3567b3417b32c7b3177b3027b2ee7b2d97b2c47b2b07b2,
        0x9b7b2877b2727b25e7b24a7b2357b2217b20d7b1f97b1e57b1d17b1bd7b1a97b,
        0x1957b1827b16e7b15a7b1477b1337b1207b10c7b0f97b0e67b0d27b0bf7b0ac7,
        0xb0997b0867b0737b0607b04d7b03a7b0277b0147b0027afef7afdd7afca7afb8,
        0x7afa57af937af807af6e7af5c7af4a7af387af267af147af027aef07aede7aec,
        0xc7aeba7aea87ae977ae857ae747ae627ae517ae3f7ae2e7ae1d7ae0b7adfa7ad,
        0xe97add87adc77adb67ada57ad947ad837ad727ad617ad507ad407ad2f7ad1e7a,
        0xd0e7acfd7aced7acdd7accc7acbc7acac7ac9b7ac8b7ac7b7ac6b7ac5b7ac4b7,
        0xac3b7ac2b7ac1b7ac0b7abfc7abec7abdc7abcd7abbd7abae7ab9e7ab8f7ab7f,
        0x7ab707ab617ab517ab427ab337ab247ab157ab067aaf77aae87aad97aaca7aab,
        0xb7aaac7aa9e7aa8f7aa807aa727aa637aa557aa467aa387aa297aa1b7aa0d7a9,
        0xff7a9f07a9e27a9d47a9c67a9b87a9aa7a99c7a98e7a9807a9737a9657a9577a,
        0x9497a93c7a92e7a9217a9137a9067a8f87a8eb7a8dd7a8d07a8c37a8b67a8a87,
        0xa89b7a88e7a8817a8747a8677a85a7a84d7a8407a8347a8277a81a7a80d7a801,
        0x7a7f47a7e87a7db7a7cf7a7c27a7b67a7a97a79d7a7917a7857a7787a76c7a76,
        0x07a7547a7487a73c7a7307a7247a7187a70d7a7017a6f57a6e97a6de7a6d27a6,
        0xc67a6bb7a6af7a6a47a6987a68d7a6827a6767a66b7a6607a6557a64a7a63e7a,
        0x6337a6287a61d7a6127a6077a5fd7a5f27a5e77a5dc7a5d17a5c77a5bc7a5b27,
        0xa5a77a59c7a5927a5887a57d7a5737a5687a55e7a5547a54a7a53f7a5357a52b,
        0x7a5217a5177a50d7a5037a4f97a4ef7a4e67a4dc7a4d27a4c87a4bf7a4b57a4a,
        0xb7a4a27a4987a48f7a4857a47c7a4737a4697a4607a4577a44e7a4447a43b7a4,
        0x327a4297a4207a4177a40e7a4057a3fc7a3f47a3eb7a3e27a3d97a3d17a3c87a,
        0x3bf7a3b77a3ae7a3a67a39d7a3957a38c7a3847a37c7a3747a36b7a3637a35b7,
        0xa3537a34b7a3437a33b7a3337a32b7a3237a31b7a3137a30c7a3047a2fc7a2f4,
        0x7a2ed7a2e57a2de7a2d67a2cf7a2c77a2c07a2b87a2b17a2aa7a2a37a29b7a29,
        0x47a28d7a2867a27f7a2787a2717a26a7a2637a25c7a2557a24f7a2487a2417a2,
        0x3a7a2347a22d7a2277a2207a21a7a2137a20d7a2067a2007a1fa7a1f37a1ed7a,
        0x1e77a1e17a1db7a1d57a1cf7a1c97a1c37a1bd7a1b77a1b17a1ab7a1a57a1a07,
        0xa19a7a1947a18f7a1897a1837a17e7a1787a1737a16e7a1687a1637a15e7a158,
        0x7a1537a14e7a1497a1447a13f7a13a7a1357a1307a12b7a1267a1217a11c7a11,
        0x87a1137a10e7a10a7a1057a1017a0fc7a0f87a0f37a0ef7a0ea7a0e67a0e27a0,
        0xde7a0d97a0d57a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b17a0ae7a,
        0x0aa7a0a67a0a37a09f7a09b7a0987a0947a0917a08d7a08a7a0877a0837a0807,
        0xa07d7a07a7a0777a0737a0707a06d7a06a7a0677a0657a0627a05f7a05c7a059,
        0x7a0577a0547a0517a04f7a04c7a04a7a0477a0457a0427a0407a03e7a03c7a03,
        0x97a0377a0357a0337a0317a02f7a02d7a02b7a0297a0277a0257a0247a0227a0,
        0x207a01f7a01d7a01b7a01a7a0197a0177a0167a0147a0137a0127a0117a00f7a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 231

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
        checkHeight grid (reachTick 200 231) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 231 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 231 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P231
