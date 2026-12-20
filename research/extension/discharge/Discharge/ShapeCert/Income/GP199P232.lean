import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P232

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000081ffe81ff881fef81fe181fd081fbc81fa381f8781f6881f4481f1e81ef,
        0x481ec681e9681e6281e2b81df181db481d7581d3281ced81ca581c5b81c0e81b,
        0xc081b6e81b1b81ac681a6e81a15819ba8195e81900818a08183f817dd8177981,
        0x714816ae81647815df815768150c814a181436813ca8135d812f081282812148,
        0x11a681137810c88105880fe980f7980f0980e9980e2980db980d4880cd880c68,
        0x80bf880b8880b1880aa980a39809ca8095b808ec8087d8080f807a180733806c,
        0x680659805ec8058080514804a88043d803d280367802fd802938022a801c1801,
        0x58800f080089800227ffbb7ff547feef7fe897fe247fdc07fd5c7fcf87fc957f,
        0xc327fbd07fb6e7fb0d7faac7fa4c7f9ec7f98c7f92d7f8cf7f8717f8137f7b67,
        0xf7597f6fd7f6a17f6467f5eb7f5917f5377f4dd7f4847f42c7f3d37f37c7f324,
        0x7f2cd7f2777f2217f1cb7f1767f1217f0cd7f0797f0267efd27ef807ef2e7eed,
        0xc7ee8a7ee397ede87ed987ed487ecf97ecaa7ec5b7ec0d7ebbf7eb717eb247ea,
        0xd77ea8b7ea3f7e9f37e9a87e95d7e9127e8c87e87e7e8347e7eb7e7a27e75a7e,
        0x7117e6ca7e6827e63b7e5f47e5ae7e5677e5217e4dc7e4977e4527e40d7e3c97,
        0xe3857e3417e2fe7e2bb7e2787e2367e1f47e1b27e1707e12f7e0ee7e0ae7e06d,
        0x7e02d7dfed7dfae7df6e7df307def17deb27de747de367ddf97ddbb7dd7e7dd4,
        0x27dd057dcc97dc8d7dc517dc157dbda7db9f7db647db2a7daef7dab57da7c7da,
        0x427da097d9d07d9977d95e7d9267d8ee7d8b67d87e7d8467d80f7d7d87d7a17d,
        0x76b7d7347d6fe7d6c87d6937d65d7d6287d5f37d5be7d5897d5557d5217d4ec7,
        0xd4b97d4857d4527d41e7d3eb7d3b87d3867d3537d3217d2ef7d2bd7d28b7d25a,
        0x7d2297d1f77d1c77d1967d1657d1357d1057d0d57d0a57d0757d0457d0167cfe,
        0x77cfb87cf897cf5b7cf2c7cefe7ced07cea27ce747ce467ce197cdec7cdbe7cd,
        0x917cd657cd387cd0b7ccdf7ccb37cc877cc5b7cc2f7cc047cbd87cbad7cb827c,
        0xb577cb2c7cb027cad77caad7ca827ca587ca2e7ca057c9db7c9b27c9887c95f7,
        0xc9367c90d7c8e47c8bb7c8937c86b7c8427c81a7c7f27c7ca7c7a37c77b7c754,
        0x7c72c7c7057c6de7c6b77c6907c66a7c6437c61d7c5f67c5d07c5aa7c5847c55,
        0xf7c5397c5137c4ee7c4c97c4a37c47e7c4597c4357c4107c3eb7c3c77c3a27c3,
        0x7e7c35a7c3367c3127c2ee7c2cb7c2a77c2847c2607c23d7c21a7c1f77c1d47c,
        0x1b17c18f7c16c7c14a7c1277c1057c0e37c0c17c09f7c07d7c05b7c03a7c0187,
        0xbff77bfd57bfb47bf937bf727bf517bf307bf107beef7becf7beae7be8e7be6e,
        0x7be4e7be2e7be0e7bdee7bdce7bdae7bd8f7bd6f7bd507bd317bd127bcf37bcd,
        0x47bcb57bc967bc777bc597bc3a7bc1c7bbfd7bbdf7bbc17bba37bb857bb677bb,
        0x497bb2b7bb0e7baf07bad37bab57ba987ba7b7ba5e7ba417ba247ba077b9ea7b,
        0x9cd7b9b17b9947b9787b95b7b93f7b9237b9077b8eb7b8cf7b8b37b8977b87b7,
        0xb8607b8447b8297b80d7b7f27b7d77b7bc7b7a17b7867b76b7b7507b7357b71a,
        0x7b7007b6e57b6cb7b6b07b6967b67c7b6617b6477b62d7b6137b5f97b5e07b5c,
        0x67b5ac7b5937b5797b5607b5467b52d7b5147b4fa7b4e17b4c87b4af7b4977b4,
        0x7e7b4657b44c7b4347b41b7b4037b3ea7b3d27b3ba7b3a17b3897b3717b3597b,
        0x3417b3297b3127b2fa7b2e27b2cb7b2b37b29c7b2847b26d7b2567b23e7b2277,
        0xb2107b1f97b1e27b1cb7b1b57b19e7b1877b1707b15a7b1437b12d7b1167b100,
        0x7b0ea7b0d47b0be7b0a77b0917b07b7b0667b0507b03a7b0247b00f7aff97afe,
        0x37afce7afb97afa37af8e7af797af647af4e7af397af247af0f7aefa7aee67ae,
        0xd17aebc7aea87ae937ae7e7ae6a7ae557ae417ae2d7ae187ae047adf07addc7a,
        0xdc87adb47ada07ad8c7ad787ad657ad517ad3d7ad2a7ad167ad037acef7acdc7,
        0xacc87acb57aca27ac8f7ac7c7ac697ac567ac437ac307ac1d7ac0a7abf77abe5,
        0x7abd27abc07abad7ab9a7ab887ab767ab637ab517ab3f7ab2d7ab1b7ab087aaf,
        0x67aae47aad37aac17aaaf7aa9d7aa8b7aa7a7aa687aa577aa457aa347aa227aa,
        0x117a9ff7a9ee7a9dd7a9cc7a9bb7a9aa7a9997a9887a9777a9667a9557a9447a,
        0x9337a9237a9127a9027a8f17a8e07a8d07a8c07a8af7a89f7a88f7a87e7a86e7,
        0xa85e7a84e7a83e7a82e7a81e7a80e7a7fe7a7ef7a7df7a7cf7a7c07a7b07a7a0,
        0x7a7917a7817a7727a7637a7537a7447a7357a7267a7167a7077a6f87a6e97a6d,
        0xa7a6cb7a6bc7a6ae7a69f7a6907a6817a6737a6647a6557a6477a6387a62a7a6,
        0x1c7a60d7a5ff7a5f17a5e27a5d47a5c67a5b87a5aa7a59c7a58e7a5807a5727a,
        0x5647a5577a5497a53b7a52e7a5207a5127a5057a4f77a4ea7a4dc7a4cf7a4c27,
        0xa4b57a4a77a49a7a48d7a4807a4737a4667a4597a44c7a43f7a4327a4257a418,
        0x7a40c7a3ff7a3f27a3e67a3d97a3cd7a3c07a3b47a3a77a39b7a38f7a3827a37,
        0x67a36a7a35e7a3527a3467a33a7a32e7a3227a3167a30a7a2fe7a2f27a2e67a2,
        0xdb7a2cf7a2c37a2b87a2ac7a2a17a2957a28a7a27e7a2737a2687a25d7a2517a,
        0x2467a23b7a2307a2257a21a7a20f7a2047a1f97a1ee7a1e37a1d87a1ce7a1c37,
        0xa1b87a1ae7a1a37a1987a18e7a1847a1797a16f7a1647a15a7a1507a1457a13b,
        0x7a1317a1277a11d7a1137a1097a0ff7a0f57a0eb7a0e17a0d77a0ce7a0c47a0b,
        0xa7a0b07a0a77a09d7a0947a08a7a0817a0777a06e7a0657a05b7a0527a0497a0,
        0x407a0367a02d7a0247a01b7a0127a0097a00079ff779fef79fe679fdd79fd479,
        0xfcc79fc379fba79fb279fa979fa179f9879f9079f8779f7f79f7779f6e79f667,
        0x9f5e79f5679f4e79f4679f3d79f3579f2d79f2679f1e79f1679f0e79f0679efe,
        0x79ef779eef79ee779ee079ed879ed179ec979ec279eba79eb379eac79ea479e9,
        0xd79e9679e8f79e8879e8179e7a79e7279e6c79e6579e5e79e5779e5079e4979e,
        0x4279e3c79e3579e2e79e2879e2179e1b79e1479e0e79e0779e0179dfb79df479,
        0xdee79de879de279ddb79dd579dcf79dc979dc379dbd79db779db179dac79da67,
        0x9da079d9a79d9579d8f79d8979d8479d7e79d7979d7379d6e79d6879d6379d5e,
        0x79d5979d5379d4e79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xc79d1879d1379d0e79d0a79d0579d0079cfc79cf779cf379cee79cea79ce679c,
        0xe179cdd79cd979cd579cd179ccd79cc879cc479cc079cbd79cb979cb579cb179,
        0xcad79ca979ca679ca279c9e79c9b79c9779c9479c9079c8d79c8979c8679c837,
        0x9c8079c7c79c7979c7679c7379c7079c6d79c6a79c6779c6479c6179c5e79c5b,
        0x79c5979c5679c5379c5179c4e79c4c79c4979c4779c4479c4279c3f79c3d79c3,
        0xb79c3979c3779c3479c3279c3079c2e79c2c79c2a79c2879c2779c2579c2379c,
        0x2179c2079c1e79c1c79c1b79c1979c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x81fff81ffb81ff481fe881fd981fc681faf81f9581f7781f5681f3181f0981ed,
        0xd81eae81e7c81e4681e0e81dd381d9481d5381d0f81cc981c8081c3581be781b,
        0x9781b4581af081a9a81a42819e88198c8192f818d08186f8180e817ab8174681,
        0x6e18167a81612815aa81541814d68146b814008139381326812b98124b811dd8,
        0x116e810ff810908102080fb180f4180ed180e6080df080d8080d1080ca080c30,
        0x80bc080b5080ae080a7180a018099280923808b580846807d88076a806fc8068,
        0xf80622805b680549804de80472804078039c80332802c88025e801f58018c801,
        0x24800bc800557ffee7ff877ff217febc7fe567fdf27fd8e7fd2a7fcc67fc637f,
        0xc017fb9f7fb3d7fadc7fa7c7fa1c7f9bc7f95d7f8fe7f8a07f8427f7e57f7887,
        0xf72b7f6cf7f6747f6197f5be7f5647f50a7f4b17f4587f3ff7f3a77f3507f2f9,
        0x7f2a27f24c7f1f67f1a17f14c7f0f77f0a37f04f7effc7efa97ef577ef057eeb,
        0x37ee627ee117edc07ed707ed207ecd17ec827ec347ebe67eb987eb4a7eafe7ea,
        0xb17ea657ea197e9cd7e9827e9377e8ed7e8a37e8597e8107e7c67e77e7e7357e,
        0x6ed7e6a67e65e7e6177e5d17e58a7e5447e4ff7e4b97e4747e42f7e3eb7e3a77,
        0xe3637e3207e2dc7e29a7e2577e2157e1d37e1917e1507e10f7e0ce7e08d7e04d,
        0x7e00d7dfcd7df8e7df4f7df107ded27de937de557de187ddda7dd9d7dd607dd2,
        0x37dce77dcab7dc6f7dc337dbf87dbbc7db827db477db0c7dad27da987da5f7da,
        0x257d9ec7d9b37d97a7d9427d90a7d8d27d89a7d8627d82b7d7f47d7bd7d7867d,
        0x7507d7197d6e37d6ad7d6787d6427d60d7d5d87d5a47d56f7d53b7d5067d4d27,
        0xd49f7d46b7d4387d4057d3d27d39f7d36d7d33a7d3087d2d67d2a47d2737d241,
        0x7d2107d1df7d1ae7d17d7d14d7d11d7d0ed7d0bd7d08d7d05d7d02e7cfff7cfc,
        0xf7cfa17cf727cf437cf157cee77ceb97ce8b7ce5d7ce307ce027cdd57cda87cd,
        0x7b7cd4e7cd227ccf57ccc97cc9d7cc717cc457cc197cbee7cbc37cb977cb6c7c,
        0xb427cb177caec7cac27ca987ca6d7ca437ca1a7c9f07c9c67c99d7c9747c94a7,
        0xc9217c8f97c8d07c8a77c87f7c8567c82e7c8067c7de7c7b77c78f7c7677c740,
        0x7c7197c6f27c6cb7c6a47c67d7c6567c6307c60a7c5e37c5bd7c5977c5717c54,
        0xc7c5267c5017c4db7c4b67c4917c46c7c4477c4227c3fd7c3d97c3b57c3907c3,
        0x6c7c3487c3247c3007c2dc7c2b97c2957c2727c24f7c22b7c2087c1e57c1c37c,
        0x1a07c17d7c15b7c1387c1167c0f47c0d27c0b07c08e7c06c7c04a7c0297c0077,
        0xbfe67bfc57bfa47bf837bf627bf417bf207beff7bedf7bebe7be9e7be7e7be5e,
        0x7be3e7be1e7bdfe7bdde7bdbe7bd9f7bd7f7bd607bd407bd217bd027bce37bcc,
        0x47bca57bc877bc687bc497bc2b7bc0c7bbee7bbd07bbb27bb947bb767bb587bb,
        0x3a7bb1d7baff7bae17bac47baa77ba897ba6c7ba4f7ba327ba157b9f97b9dc7b,
        0x9bf7b9a37b9867b96a7b94d7b9317b9157b8f97b8dd7b8c17b8a57b8897b86e7,
        0xb8527b8377b81b7b8007b7e47b7c97b7ae7b7937b7787b75d7b7427b7287b70d,
        0x7b6f27b6d87b6bd7b6a37b6897b66e7b6547b63a7b6207b6067b5ec7b5d37b5b,
        0x97b59f7b5867b56c7b5537b53a7b5207b5077b4ee7b4d57b4bc7b4a37b48a7b4,
        0x717b4597b4407b4277b40f7b3f67b3de7b3c67b3ae7b3957b37d7b3657b34d7b,
        0x3357b31e7b3067b2ee7b2d67b2bf7b2a77b2907b2797b2617b24a7b2337b21c7,
        0xb2057b1ee7b1d77b1c07b1a97b1927b17c7b1657b14f7b1387b1227b10b7b0f5,
        0x7b0df7b0c97b0b37b09c7b0867b0717b05b7b0457b02f7b0197b0047afee7afd,
        0x97afc37afae7af997af837af6e7af597af447af2f7af1a7af057aef07aedb7ae,
        0xc77aeb27ae9d7ae897ae747ae607ae4b7ae377ae237ae0e7adfa7ade67add27a,
        0xdbe7adaa7ad967ad827ad6f7ad5b7ad477ad337ad207ad0c7acf97ace67acd27,
        0xacbf7acac7ac987ac857ac727ac5f7ac4c7ac397ac267ac147ac017abee7abdb,
        0x7abc97abb67aba47ab917ab7f7ab6d7ab5a7ab487ab367ab247ab127aaff7aae,
        0xd7aadc7aaca7aab87aaa67aa947aa837aa717aa5f7aa4e7aa3c7aa2b7aa197aa,
        0x087a9f77a9e67a9d47a9c37a9b27a9a17a9907a97f7a96e7a95d7a94d7a93c7a,
        0x92b7a91a7a90a7a8f97a8e97a8d87a8c87a8b77a8a77a8977a8877a8767a8667,
        0xa8567a8467a8367a8267a8167a8067a7f77a7e77a7d77a7c77a7b87a7a87a799,
        0x7a7897a77a7a76a7a75b7a74c7a73c7a72d7a71e7a70f7a7007a6f17a6e27a6d,
        0x37a6c47a6b57a6a67a6977a6897a67a7a66b7a65d7a64e7a6407a6317a6237a6,
        0x147a6067a5f87a5ea7a5db7a5cd7a5bf7a5b17a5a37a5957a5877a5797a56b7a,
        0x55e7a5507a5427a5347a5277a5197a50c7a4fe7a4f17a4e37a4d67a4c87a4bb7,
        0xa4ae7a4a17a4937a4867a4797a46c7a45f7a4527a4457a4387a42c7a41f7a412,
        0x7a4057a3f97a3ec7a3df7a3d37a3c67a3ba7a3ae7a3a17a3957a3897a37c7a37,
        0x07a3647a3587a34c7a3407a3347a3287a31c7a3107a3047a2f87a2ec7a2e17a2,
        0xd57a2c97a2be7a2b27a2a77a29b7a2907a2847a2797a26d7a2627a2577a24c7a,
        0x2417a2357a22a7a21f7a2147a2097a1fe7a1f37a1e97a1de7a1d37a1c87a1be7,
        0xa1b37a1a87a19e7a1937a1897a17e7a1747a1697a15f7a1557a14b7a1407a136,
        0x7a12c7a1227a1187a10e7a1047a0fa7a0f07a0e67a0dc7a0d27a0c97a0bf7a0b,
        0x57a0ac7a0a27a0997a08f7a0857a07c7a0737a0697a0607a0577a04d7a0447a0,
        0x3b7a0327a0297a0207a0177a00e7a00579ffc79ff379fea79fe179fd979fd079,
        0xfc779fbf79fb679fad79fa579f9c79f9479f8b79f8379f7b79f7279f6a79f627,
        0x9f5a79f5279f4a79f4279f3979f3179f2a79f2279f1a79f1279f0a79f0279efb,
        0x79ef379eeb79ee479edc79ed579ecd79ec679ebe79eb779eaf79ea879ea179e9,
        0xa79e9279e8b79e8479e7d79e7679e6f79e6879e6179e5a79e5379e4d79e4679e,
        0x3f79e3879e3279e2b79e2479e1e79e1779e1179e0a79e0479dfe79df779df179,
        0xdeb79de579ddf79dd879dd279dcc79dc679dc079dba79db479daf79da979da37,
        0x9d9d79d9779d9279d8c79d8779d8179d7c79d7679d7179d6b79d6679d6179d5b,
        0x79d5679d5179d4c79d4679d4179d3c79d3779d3279d2d79d2879d2479d1f79d1,
        0xa79d1579d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879ce479c,
        0xdf79cdb79cd779cd379ccf79ccb79cc679cc279cbf79cbb79cb779cb379caf79,
        0xcab79ca879ca479ca079c9d79c9979c9679c9279c8f79c8b79c8879c8479c817,
        0x9c7e79c7b79c7879c7479c7179c6e79c6b79c6879c6579c6279c6079c5d79c5a,
        0x79c5779c5579c5279c4f79c4d79c4a79c4879c4579c4379c4179c3e79c3c79c3,
        0xa79c3879c3579c3379c3179c2f79c2d79c2b79c2979c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0379c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 232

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
        checkHeight grid (reachTick 199 232) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 232 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 232 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P232
