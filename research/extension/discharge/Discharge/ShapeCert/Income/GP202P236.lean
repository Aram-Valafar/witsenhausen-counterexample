import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffe82ff782feb82fdb82fc682fad82f8f82f6d82f4782f1c82eed82eb,
        0xb82e8482e4a82e0b82dc982d8482d3b82cef82ca082c4e82bf982ba182b4682a,
        0xe982a8a82a28829c48295e828f68288c82821827b482746826d582664825f282,
        0x57e8250a824948241e823a78232f822b78223e821c58214b820d18205681fdb8,
        0x1f6081ee581e6a81def81d7481cf881c7d81c0281b8781b0c81a9281a188199e,
        0x81924818aa81831817b881740816c881650815d981562814ec81476814018138,
        0xc81317812a381230811bd8114b810d98106780ff780f8680f1780ea780e3980d,
        0xcb80d5d80cf080c8480c1880bad80b4280ad880a6e80a068099d80935808ce80,
        0x867808018079b80736806d18066d8060a805a780545804e38048280421803c18,
        0x036180302802a380245801e78018a8012d800d1800768001b7ffc07ff667ff0c,
        0x7feb37fe5b7fe027fdab7fd547fcfd7fca77fc517fbfb7fba67fb527fafe7faa,
        0xa7fa577fa057f9b27f9617f90f7f8be7f86e7f81e7f7ce7f77f7f7307f6e17f6,
        0x937f6467f5f87f5ac7f55f7f5137f4c77f47c7f4317f3e77f39c7f3537f3097f,
        0x2c07f2777f22f7f1e77f19f7f1587f1117f0ca7f0847f03e7eff97efb37ef6e7,
        0xef2a7eee67eea27ee5e7ee1b7edd87ed957ed537ed117eccf7ec8d7ec4c7ec0c,
        0x7ebcb7eb8b7eb4b7eb0b7eacc7ea8d7ea4e7ea0f7e9d17e9937e9567e9187e8d,
        0xb7e89e7e8627e8257e7e97e7ad7e7727e7377e6fc7e6c17e6867e64c7e6127e5,
        0xd87e59f7e5667e52d7e4f47e4bb7e4837e44b7e4137e3dc7e3a47e36d7e3367e,
        0x2ff7e2c97e2937e25d7e2277e1f17e1bc7e1877e1527e11d7e0e97e0b57e0807,
        0xe04d7e0197dfe67dfb27df7f7df4c7df1a7dee77deb57de837de517de1f7ddee,
        0x7ddbd7dd8c7dd5b7dd2a7dcfa7dcc97dc997dc697dc397dc0a7dbda7dbab7db7,
        0xc7db4d7db1e7daf07dac17da937da657da377da0a7d9dc7d9af7d9817d9547d9,
        0x287d8fb7d8ce7d8a27d8767d84a7d81e7d7f27d7c67d79b7d7707d7457d71a7d,
        0x6ef7d6c47d69a7d66f7d6457d61b7d5f17d5c77d59e7d5747d54b7d5227d4f97,
        0xd4d07d4a77d47e7d4567d42e7d4057d3dd7d3b57d38e7d3667d33e7d3177d2f0,
        0x7d2c97d2a27d27b7d2547d22d7d2077d1e17d1ba7d1947d16e7d1487d1237d0f,
        0xd7d0d87d0b27d08d7d0687d0437d01e7cff97cfd57cfb07cf8c7cf677cf437cf,
        0x1f7cefb7ced87ceb47ce907ce6d7ce497ce267ce037cde07cdbd7cd9a7cd787c,
        0xd557cd337cd107ccee7cccc7ccaa7cc887cc667cc447cc237cc017cbe07cbbf7,
        0xcb9d7cb7c7cb5b7cb3b7cb1a7caf97cad87cab87ca987ca777ca577ca377ca17,
        0x7c9f77c9d77c9b87c9987c9797c9597c93a7c91b7c8fc7c8dc7c8be7c89f7c88,
        0x07c8617c8437c8247c8067c7e87c7c97c7ab7c78d7c76f7c7517c7347c7167c6,
        0xf87c6db7c6be7c6a07c6837c6667c6497c62c7c60f7c5f27c5d57c5b97c59c7c,
        0x5807c5637c5477c52b7c50f7c4f37c4d77c4bb7c49f7c4837c4687c44c7c4307,
        0xc4157c3fa7c3de7c3c37c3a87c38d7c3727c3577c33d7c3227c3077c2ed7c2d2,
        0x7c2b87c29d7c2837c2697c24f7c2357c21b7c2017c1e77c1cd7c1b47c19a7c18,
        0x17c1677c14e7c1357c11b7c1027c0e97c0d07c0b77c09e7c0857c06d7c0547c0,
        0x3b7c0237c00a7bff27bfda7bfc17bfa97bf917bf797bf617bf497bf317bf1a7b,
        0xf027beea7bed37bebb7bea47be8c7be757be5e7be477be2f7be187be017bdea7,
        0xbdd47bdbd7bda67bd8f7bd797bd627bd4c7bd357bd1f7bd097bcf27bcdc7bcc6,
        0x7bcb07bc9a7bc847bc6e7bc587bc437bc2d7bc177bc027bbec7bbd77bbc17bba,
        0xc7bb977bb827bb6d7bb577bb427bb2d7bb187bb047baef7bada7bac57bab17ba,
        0x9c7ba887ba737ba5f7ba4a7ba367ba227ba0e7b9fa7b9e67b9d27b9be7b9aa7b,
        0x9967b9827b96e7b95b7b9477b9347b9207b90d7b8f97b8e67b8d37b8bf7b8ac7,
        0xb8997b8867b8737b8607b84d7b83a7b8277b8157b8027b7ef7b7dd7b7ca7b7b8,
        0x7b7a57b7937b7807b76e7b75c7b74a7b7377b7257b7137b7017b6ef7b6de7b6c,
        0xc7b6ba7b6a87b6967b6857b6737b6627b6507b63f7b62d7b61c7b60b7b5fa7b5,
        0xe87b5d77b5c67b5b57b5a47b5937b5827b5717b5617b5507b53f7b52f7b51e7b,
        0x50d7b4fd7b4ec7b4dc7b4cc7b4bb7b4ab7b49b7b48b7b47a7b46a7b45a7b44a7,
        0xb43a7b42a7b41b7b40b7b3fb7b3eb7b3dc7b3cc7b3bc7b3ad7b39d7b38e7b37f,
        0x7b36f7b3607b3517b3417b3327b3237b3147b3057b2f67b2e77b2d87b2c97b2b,
        0xb7b2ac7b29d7b28e7b2807b2717b2637b2547b2467b2377b2297b21b7b20c7b1,
        0xfe7b1f07b1e27b1d47b1c67b1b77b1aa7b19c7b18e7b1807b1727b1647b1577b,
        0x1497b13b7b12e7b1207b1137b1057b0f87b0ea7b0dd7b0d07b0c27b0b57b0a87,
        0xb09b7b08e7b0817b0747b0677b05a7b04d7b0407b0337b0277b01a7b00d7b001,
        0x7aff47afe77afdb7afce7afc27afb67afa97af9d7af917af847af787af6c7af6,
        0x07af547af487af3c7af307af247af187af0c7af017aef57aee97aede7aed27ae,
        0xc67aebb7aeaf7aea47ae987ae8d7ae827ae767ae6b7ae607ae557ae4a7ae3f7a,
        0xe337ae287ae1d7ae127ae087adfd7adf27ade77addc7add27adc77adbc7adb27,
        0xada77ad9d7ad927ad887ad7d7ad737ad697ad5e7ad547ad4a7ad407ad367ad2c,
        0x7ad227ad187ad0e7ad047acfa7acf07ace67acdc7acd37acc97acbf7acb67aca,
        0xc7aca27ac997ac8f7ac867ac7d7ac737ac6a7ac617ac577ac4e7ac457ac3c7ac,
        0x337ac2a7ac217ac187ac0f7ac067abfd7abf47abeb7abe37abda7abd17abc97a,
        0xbc07abb87abaf7aba77ab9e7ab967ab8d7ab857ab7d7ab747ab6c7ab647ab5c7,
        0xab547ab4c7ab447ab3c7ab347ab2c7ab247ab1c7ab147ab0c7ab057aafd7aaf5,
        0x7aaee7aae67aadf7aad77aad07aac87aac17aaba7aab27aaab7aaa47aa9c7aa9,
        0x57aa8e7aa877aa807aa797aa727aa6b7aa647aa5d7aa567aa507aa497aa427aa,
        0x3c7aa357aa2e7aa287aa217aa1b7aa147aa0e7aa077aa017a9fb7a9f57a9ee7a,
        0x9e87a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ac7a9a77a9a17,
        0xa99b7a9957a9907a98a7a9857a97f7a97a7a9747a96f7a96a7a9647a95f7a95a,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9237a91e7a91,
        0x97a9147a9107a90b7a9067a9027a8fd7a8f97a8f47a8f07a8ec7a8e77a8e37a8,
        0xdf7a8db7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b37a8af7a,
        0x8ab7a8a77a8a47a8a07a89d7a8997a8957a8927a88f7a88b7a8887a8857a8817,
        0xa87e7a87b7a8787a8757a8717a86e7a86b7a8697a8667a8637a8607a85d7a85a,
        0x7a8587a8557a8527a8507a84d7a84b7a8487a8467a8437a8417a83f7a83c7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8247a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82fff82ffa82ff182fe382fd082fb982f9e82f7e82f5a82f3282f0582ed482e9,
        0xf82e6782e2a82dea82da682d5f82d1582cc782c7782c2382bcd82b7382b1782a,
        0xb982a59829f6829918292a828c182856827ea8277d8270d8269d8262b825b882,
        0x544824cf82459823e28236b822f38227a82201821878210d820938201881f9d8,
        0x1f2281ea781e2c81db181d3681cba81c3f81bc481b4a81acf81a55819da81960,
        0x818e78186e817f58177c817048168c816148159d81527814b18143b813c68135,
        0x1812dd81269811f68118481111810a08102f80fbe80f4e80edf80e7080e0280d,
        0x9480d2780cba80c4e80be280b7780b0d80aa380a3a809d180969809018089a80,
        0x834807ce80768807048069f8063c805d88057680514804b280451803f0803918,
        0x0331802d28027480216801b98015c800ff800a3800487ffed7ff937ff397fee0,
        0x7fe877fe2e7fdd67fd7f7fd287fcd27fc7c7fc267fbd17fb7c7fb287fad47fa8,
        0x17fa2e7f9db7f9897f9387f8e77f8967f8467f7f67f7a67f7577f7097f6ba7f6,
        0x6c7f61f7f5d27f5857f5397f4ed7f4a27f4567f40c7f3c17f3777f32e7f2e47f,
        0x29c7f2537f20b7f1c37f17c7f1347f0ee7f0a77f0617f01b7efd67ef917ef4c7,
        0xef087eec47ee807ee3c7edf97edb67ed747ed327ecf07ecae7ec6d7ec2c7ebeb,
        0x7ebab7eb6b7eb2b7eaeb7eaac7ea6d7ea2f7e9f07e9b27e9747e9377e8fa7e8b,
        0xd7e8807e8437e8077e7cb7e7907e7547e7197e6de7e6a47e6697e62f7e5f57e5,
        0xbc7e5827e5497e5107e4d87e49f7e4677e42f7e3f77e3c07e3897e3527e31b7e,
        0x2e47e2ae7e2787e2427e20c7e1d77e1a17e16c7e1387e1037e0cf7e09a7e0677,
        0xe0337dfff7dfcc7df997df667df337df007dece7de9c7de6a7de387de077ddd5,
        0x7dda47dd737dd427dd127dce17dcb17dc817dc517dc217dbf27dbc37db937db6,
        0x47db367db077dad97daaa7da7c7da4e7da207d9f37d9c57d9987d96b7d93e7d9,
        0x117d8e57d8b87d88c7d8607d8347d8087d7dc7d7b17d7857d75a7d72f7d7047d,
        0x6da7d6af7d6857d65a7d6307d6067d5dc7d5b37d5897d5607d5367d50d7d4e47,
        0xd4bb7d4937d46a7d4427d4197d3f17d3c97d3a17d37a7d3527d32b7d3037d2dc,
        0x7d2b57d28e7d2677d2417d21a7d1f47d1cd7d1a77d1817d15b7d1357d1107d0e,
        0xa7d0c57d0a07d07a7d0557d0307d00c7cfe77cfc27cf9e7cf7a7cf557cf317cf,
        0x0d7cee97cec67cea27ce7f7ce5b7ce387ce157cdf27cdcf7cdac7cd897cd667c,
        0xd447cd217ccff7ccdd7ccbb7cc997cc777cc557cc347cc127cbf17cbcf7cbae7,
        0xcb8d7cb6c7cb4b7cb2a7cb097cae97cac87caa87ca877ca677ca477ca277ca07,
        0x7c9e77c9c87c9a87c9887c9697c94a7c92a7c90b7c8ec7c8cd7c8ae7c88f7c87,
        0x17c8527c8337c8157c7f77c7d87c7ba7c79c7c77e7c7607c7437c7257c7077c6,
        0xea7c6cc7c6af7c6927c6747c6577c63a7c61d7c6007c5e47c5c77c5aa7c58e7c,
        0x5727c5557c5397c51d7c5017c4e57c4c97c4ad7c4917c4757c45a7c43e7c4237,
        0xc4077c3ec7c3d17c3b67c39b7c3807c3657c34a7c32f7c3157c2fa7c2df7c2c5,
        0x7c2ab7c2907c2767c25c7c2427c2287c20e7c1f47c1da7c1c17c1a77c18d7c17,
        0x47c15b7c1417c1287c10f7c0f67c0dd7c0c47c0ab7c0927c0797c0607c0487c0,
        0x2f7c0177bffe7bfe67bfce7bfb57bf9d7bf857bf6d7bf557bf3d7bf257bf0e7b,
        0xef67bede7bec77beaf7be987be817be697be527be3b7be247be0d7bdf67bddf7,
        0xbdc87bdb17bd9b7bd847bd6d7bd577bd407bd2a7bd147bcfd7bce77bcd17bcbb,
        0x7bca57bc8f7bc797bc637bc4e7bc387bc227bc0d7bbf77bbe27bbcc7bbb77bba,
        0x27bb8c7bb777bb627bb4d7bb387bb237bb0e7baf97bae47bad07babb7baa67ba,
        0x927ba7d7ba697ba557ba407ba2c7ba187ba047b9f07b9dc7b9c87b9b47b9a07b,
        0x98c7b9787b9657b9517b93d7b92a7b9167b9037b8ef7b8dc7b8c97b8b67b8a37,
        0xb88f7b87c7b8697b8567b8447b8317b81e7b80b7b7f87b7e67b7d37b7c17b7ae,
        0x7b79c7b7897b7777b7657b7537b7417b72e7b71c7b70a7b6f87b6e67b6d57b6c,
        0x37b6b17b69f7b68e7b67c7b66b7b6597b6487b6367b6257b6137b6027b5f17b5,
        0xe07b5cf7b5be7b5ad7b59c7b58b7b57a7b5697b5587b5487b5377b5267b5167b,
        0x5057b4f57b4e47b4d47b4c37b4b37b4a37b4937b4837b4727b4627b4527b4427,
        0xb4327b4237b4137b4037b3f37b3e47b3d47b3c47b3b57b3a57b3967b3867b377,
        0x7b3687b3587b3497b33a7b32b7b31c7b30d7b2fe7b2ef7b2e07b2d17b2c27b2b,
        0x37b2a47b2967b2877b2787b26a7b25b7b24d7b23e7b2307b2227b2137b2057b1,
        0xf77b1e97b1db7b1cd7b1be7b1b07b1a37b1957b1877b1797b16b7b15d7b1507b,
        0x1427b1347b1277b1197b10c7b0fe7b0f17b0e47b0d67b0c97b0bc7b0af7b0a17,
        0xb0947b0877b07a7b06d7b0607b0537b0477b03a7b02d7b0207b0137b0077affa,
        0x7afee7afe17afd57afc87afbc7afaf7afa37af977af8b7af7e7af727af667af5,
        0xa7af4e7af427af367af2a7af1e7af127af077aefb7aeef7aee37aed87aecc7ae,
        0xc17aeb57aeaa7ae9e7ae937ae877ae7c7ae717ae667ae5a7ae4f7ae447ae397a,
        0xe2e7ae237ae187ae0d7ae027adf77aded7ade27add77adcc7adc27adb77adac7,
        0xada27ad977ad8d7ad837ad787ad6e7ad647ad597ad4f7ad457ad3b7ad317ad27,
        0x7ad1d7ad137ad097acff7acf57aceb7ace17acd77acce7acc47acba7acb17aca,
        0x77ac9e7ac947ac8b7ac817ac787ac6f7ac657ac5c7ac537ac4a7ac407ac377ac,
        0x2e7ac257ac1c7ac137ac0a7ac027abf97abf07abe77abde7abd67abcd7abc47a,
        0xbbc7abb37abab7aba27ab9a7ab917ab897ab817ab797ab707ab687ab607ab587,
        0xab507ab487ab407ab387ab307ab287ab207ab187ab107ab097ab017aaf97aaf2,
        0x7aaea7aae27aadb7aad37aacc7aac57aabd7aab67aaaf7aaa77aaa07aa997aa9,
        0x27aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5a7aa537aa4c7aa467aa3f7aa,
        0x387aa327aa2b7aa247aa1e7aa177aa117aa0b7aa047a9fe7a9f87a9f17a9eb7a,
        0x9e57a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9af7a9a97a9a47a99e7,
        0xa9987a9937a98d7a9877a9827a97c7a9777a9727a96c7a9677a9627a95c7a957,
        0x7a9527a94d7a9487a9437a93e7a9397a9347a92f7a92a7a9257a9207a91b7a91,
        0x77a9127a90d7a9097a9047a9007a8fb7a8f77a8f27a8ee7a8e97a8e57a8e17a8,
        0xdd7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b57a8b17a8ad7a,
        0x8a97a8a67a8a27a89e7a89b7a8977a8947a8907a88d7a8897a8867a8837a8807,
        0xa87c7a8797a8767a8737a8707a86d7a86a7a8677a8647a8617a85e7a85c7a859,
        0x7a8567a8547a8517a84e7a84c7a8497a8477a8457a8427a8407a83e7a83b7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 236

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
        checkHeight grid (reachTick 202 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P236
