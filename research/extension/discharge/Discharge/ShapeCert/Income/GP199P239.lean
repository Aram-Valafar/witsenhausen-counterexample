import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfb83bea83bd083baa83b7a83b4183afd83ab183a5b839fc839948392,
        0x5838af83831837ac8372183690835fa8355f834bf8341c83375832ca8321c831,
        0x6b830b98300482f4d82e9482ddb82d2082c6582ba982aed82a2f82973828b682,
        0x7f98273d82681825c68250b8245182398822df8222882171820bc8200781f548,
        0x1ea181df081d4081c9281be481b3881a8d819e38193b81894817ee81749816a6,
        0x8160481564814c48142681389812ee81253811ba811238108c80ff780f6380ed,
        0x080e3e80dae80d1f80c9080c0480b7880aed80a63809db80954808cd80848807,
        0xc480741806bf8063e805be8053f804c180444803c88034d802d38025a801e180,
        0x16a800f38007e800097ff957ff227feb07fe3f7fdce7fd5f7fcf07fc827fc157,
        0xfba87fb3c7fad17fa677f9fe7f9957f92d7f8c67f85f7f7f97f7947f7307f6cc,
        0x7f6697f6067f5a47f5437f4e27f4827f4237f3c47f3667f3097f2ac7f2507f1f,
        0x47f1997f13e7f0e47f08b7f0327efd97ef817ef2a7eed37ee7d7ee277edd27ed,
        0x7d7ed297ecd57ec827ec307ebdd7eb8b7eb3a7eae97ea997ea497e9f97e9aa7e,
        0x95c7e90e7e8c07e8737e8267e7d97e78d7e7427e6f67e6ac7e6617e6177e5cd7,
        0xe5847e53b7e4f37e4ab7e4637e41c7e3d57e38e7e3487e3027e2bd7e2777e233,
        0x7e1ee7e1aa7e1667e1237e0e07e09d7e05a7e0187dfd67df957df547df137ded,
        0x27de927de527de127ddd37dd947dd557dd177dcd97dc9b7dc5d7dc207dbe37db,
        0xa67db6a7db2e7daf27dab67da7b7da407da057d9ca7d9907d9567d91c7d8e27d,
        0x8a97d8707d8377d7ff7d7c67d78e7d7577d71f7d6e87d6b17d67a7d6437d60d7,
        0xd5d67d5a17d56b7d5357d5007d4cb7d4967d4627d42d7d3f97d3c57d3917d35e,
        0x7d32a7d2f77d2c47d2927d25f7d22d7d1fb7d1c97d1977d1657d1347d1037d0d,
        0x27d0a17d0717d0407d0107cfe07cfb07cf817cf517cf227cef37cec47ce957ce,
        0x677ce387ce0a7cddc7cdae7cd817cd537cd267ccf97cccc7cc9f7cc727cc467c,
        0xc197cbed7cbc17cb957cb697cb3e7cb137cae77cabc7ca917ca677ca3c7ca117,
        0xc9e77c9bd7c9937c9697c93f7c9167c8ec7c8c37c89a7c8717c8487c8207c7f7,
        0x7c7cf7c7a67c77e7c7567c72e7c7077c6df7c6b87c6907c6697c6427c61b7c5f,
        0x47c5ce7c5a77c5817c55a7c5347c50e7c4e87c4c37c49d7c4787c4527c42d7c4,
        0x087c3e37c3be7c3997c3747c3507c32b7c3077c2e37c2bf7c29b7c2777c2537c,
        0x2307c20c7c1e97c1c67c1a37c1807c15d7c13a7c1177c0f57c0d27c0b07c08e7,
        0xc06b7c0497c0287c0067bfe47bfc27bfa17bf7f7bf5e7bf3d7bf1c7befb7beda,
        0x7beb97be997be787be587be377be177bdf77bdd77bdb77bd977bd777bd577bd3,
        0x87bd187bcf97bcda7bcba7bc9b7bc7c7bc5d7bc3f7bc207bc017bbe37bbc47bb,
        0xa67bb887bb697bb4b7bb2d7bb0f7baf27bad47bab67ba997ba7b7ba5e7ba407b,
        0xa237ba067b9e97b9cc7b9af7b9937b9767b9597b93d7b9207b9047b8e87b8cb7,
        0xb8af7b8937b8777b85c7b8407b8247b8087b7ed7b7d17b7b67b79b7b7807b764,
        0x7b7497b72e7b7137b6f97b6de7b6c37b6a97b68e7b6747b6597b63f7b6257b60,
        0xb7b5f17b5d77b5bd7b5a37b5897b56f7b5567b53c7b5237b5097b4f07b4d77b4,
        0xbe7b4a47b48b7b4727b45a7b4417b4287b40f7b3f77b3de7b3c67b3ad7b3957b,
        0x37d7b3647b34c7b3347b31c7b3047b2ec7b2d57b2bd7b2a57b28e7b2767b25f7,
        0xb2477b2307b2197b2017b1ea7b1d37b1bc7b1a57b18e7b1787b1617b14a7b134,
        0x7b11d7b1067b0f07b0da7b0c37b0ad7b0977b0817b06b7b0557b03f7b0297b01,
        0x37affd7afe87afd27afbd7afa77af927af7c7af677af527af3c7af277af127ae,
        0xfd7aee87aed37aebe7aeaa7ae957ae807ae6c7ae577ae427ae2e7ae1a7ae057a,
        0xdf17addd7adc97adb57ada07ad8d7ad797ad657ad517ad3d7ad297ad167ad027,
        0xacef7acdb7acc87acb47aca17ac8e7ac7a7ac677ac547ac417ac2e7ac1b7ac08,
        0x7abf57abe37abd07abbd7abab7ab987ab857ab737ab617ab4e7ab3c7ab2a7ab1,
        0x77ab057aaf37aae17aacf7aabd7aaab7aa997aa877aa767aa647aa527aa417aa,
        0x2f7aa1e7aa0c7a9fb7a9ea7a9d87a9c77a9b67a9a57a9937a9827a9717a9607a,
        0x9507a93f7a92e7a91d7a90c7a8fc7a8eb7a8db7a8ca7a8ba7a8a97a8997a8887,
        0xa8787a8687a8587a8487a8387a8287a8187a8087a7f87a7e87a7d87a7c87a7b9,
        0x7a7a97a7997a78a7a77a7a76b7a75b7a74c7a73c7a72d7a71e7a70f7a7007a6f,
        0x07a6e17a6d27a6c37a6b47a6a67a6977a6887a6797a66a7a65c7a64d7a63f7a6,
        0x307a6227a6137a6057a5f67a5e87a5da7a5cc7a5bd7a5af7a5a17a5937a5857a,
        0x5777a5697a55b7a54e7a5407a5327a5247a5177a5097a4fc7a4ee7a4e17a4d37,
        0xa4c67a4b87a4ab7a49e7a4917a4837a4767a4697a45c7a44f7a4427a4357a428,
        0x7a41b7a40f7a4027a3f57a3e87a3dc7a3cf7a3c37a3b67a3aa7a39d7a3917a38,
        0x57a3787a36c7a3607a3547a3477a33b7a32f7a3237a3177a30b7a3007a2f47a2,
        0xe87a2dc7a2d07a2c57a2b97a2ad7a2a27a2967a28b7a27f7a2747a2697a25d7a,
        0x2527a2477a23c7a2307a2257a21a7a20f7a2047a1f97a1ee7a1e37a1d97a1ce7,
        0xa1c37a1b87a1ae7a1a37a1987a18e7a1837a1797a16e7a1647a15a7a14f7a145,
        0x7a13b7a1317a1267a11c7a1127a1087a0fe7a0f47a0ea7a0e07a0d67a0cd7a0c,
        0x37a0b97a0af7a0a67a09c7a0937a0897a0807a0767a06d7a0637a05a7a0517a0,
        0x477a03e7a0357a02c7a0237a01a7a0117a00879fff79ff679fed79fe479fdb79,
        0xfd279fca79fc179fb879fb079fa779f9f79f9679f8e79f8579f7d79f7579f6c7,
        0x9f6479f5c79f5479f4b79f4379f3b79f3379f2b79f2379f1b79f1379f0c79f04,
        0x79efc79ef479eed79ee579edd79ed679ece79ec779ebf79eb879eb179ea979ea,
        0x279e9b79e9379e8c79e8579e7e79e7779e7079e6979e6279e5b79e5479e4d79e,
        0x4679e4079e3979e3279e2c79e2579e1e79e1879e1179e0b79e0479dfe79df879,
        0xdf179deb79de579ddf79dd979dd279dcc79dc679dc079dba79db479daf79da97,
        0x9da379d9d79d9779d9279d8c79d8679d8179d7b79d7679d7079d6b79d6679d60,
        0x79d5b79d5679d5079d4b79d4679d4179d3c79d3779d3279d2d79d2879d2379d1,
        0xe79d1a79d1579d1079d0b79d0779d0279cfe79cf979cf579cf079cec79ce779c,
        0xe379cdf79cda79cd679cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcae79cab79ca779ca379c9f79c9c79c9879c9579c9179c8e79c8a79c8779c847,
        0x9c8079c7d79c7a79c7779c7479c7179c6d79c6a79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bfd83bf383bdd83bbd83b9283b5e83b1f83ad783a8683a2b839c88395c838e,
        0xa8386f837ee83766836d883645835ac8350f8346d833c88331f83272831c3831,
        0x118305e82fa882ef082e3782d7d82cc282c0682b4a82a8d829d0829148285782,
        0x79b826df8262382568824ad823f48233b82283821cc821168206181fad81efa8,
        0x1e4881d9881ce981c3a81b8e81ae281a388198f818e7818408179b816f781655,
        0x815b38151381475813d78133b812a0812078116e810d78104180fac80f1980e8,
        0x780df680d6680cd780c4a80bbd80b3280aa880a1f80997809108088b80806807,
        0x82807008067e805fe8057e8050080482804068038a80310802968021d801a580,
        0x12e800b8800437ffcf7ff5c7fee97fe777fe077fd967fd277fcb97fc4b7fbde7,
        0xfb727fb077fa9c7fa327f9c97f9617f8f97f8927f82c7f7c67f7627f6fd7f69a,
        0x7f6377f5d57f5737f5137f4b27f4537f3f47f3957f3377f2da7f27e7f2227f1c,
        0x67f16b7f1117f0b77f05e7f0057efad7ef567eeff7eea87ee527edfd7eda87ed,
        0x537ecff7ecac7ec597ec067ebb47eb637eb127eac17ea717ea217e9d27e9837e,
        0x9357e8e77e8997e84c7e7ff7e7b37e7677e71c7e6d17e6867e63c7e5f27e5a97,
        0xe5607e5177e4cf7e4877e43f7e3f87e3b17e36b7e3257e2df7e29a7e2557e210,
        0x7e1cc7e1887e1447e1017e0be7e07c7e0397dff77dfb67df747df337def37deb,
        0x27de727de327ddf37ddb47dd757dd367dcf87dcba7dc7c7dc3f7dc017dbc57db,
        0x887db4c7db107dad47da987da5d7da227d9e77d9ad7d9737d9397d8ff7d8c67d,
        0x88d7d8547d81b7d7e37d7aa7d7727d73b7d7037d6cc7d6957d65e7d6287d5f27,
        0xd5bb7d5867d5507d51b7d4e57d4b17d47c7d4477d4137d3df7d3ab7d3777d344,
        0x7d3117d2de7d2ab7d2787d2467d2147d1e27d1b07d17e7d14d7d11b7d0ea7d0b,
        0xa7d0897d0587d0287cff87cfc87cf987cf697cf3a7cf0a7cedb7cead7ce7e7ce,
        0x507ce217cdf37cdc57cd977cd6a7cd3c7cd0f7cce27ccb57cc887cc5c7cc2f7c,
        0xc037cbd77cbab7cb7f7cb547cb287cafd7cad27caa77ca7c7ca517ca277c9fc7,
        0xc9d27c9a87c97e7c9547c92b7c9017c8d87c8af7c8867c85d7c8347c80b7c7e3,
        0x7c7ba7c7927c76a7c7427c71a7c6f37c6cb7c6a47c67d7c6567c62f7c6087c5e,
        0x17c5ba7c5947c56e7c5477c5217c4fb7c4d67c4b07c48a7c4657c43f7c41a7c3,
        0xf57c3d07c3ab7c3877c3627c33e7c3197c2f57c2d17c2ad7c2897c2657c2427c,
        0x21e7c1fb7c1d77c1b47c1917c16e7c14b7c1297c1067c0e37c0c17c09f7c07d7,
        0xc05a7c0387c0177bff57bfd37bfb27bf907bf6f7bf4e7bf2c7bf0b7beea7beca,
        0x7bea97be887be687be477be277be077bde77bdc77bda77bd877bd677bd487bd2,
        0x87bd097bce97bcca7bcab7bc8c7bc6d7bc4e7bc2f7bc107bbf27bbd37bbb57bb,
        0x977bb787bb5a7bb3c7bb1e7bb007bae37bac57baa77ba8a7ba6c7ba4f7ba327b,
        0xa157b9f87b9db7b9be7b9a17b9847b9687b94b7b92e7b9127b8f67b8da7b8bd7,
        0xb8a17b8857b8697b84e7b8327b8167b7fb7b7df7b7c47b7a87b78d7b7727b757,
        0x7b73c7b7217b7067b6eb7b6d17b6b67b69b7b6817b6667b64c7b6327b6187b5f,
        0xe7b5e47b5ca7b5b07b5967b57c7b5637b5497b52f7b5167b4fd7b4e37b4ca7b4,
        0xb17b4987b47f7b4667b44d7b4347b41c7b4037b3ea7b3d27b3b97b3a17b3897b,
        0x3707b3587b3407b3287b3107b2f87b2e07b2c97b2b17b2997b2827b26a7b2537,
        0xb23c7b2247b20d7b1f67b1df7b1c87b1b17b19a7b1837b16c7b1557b13f7b128,
        0x7b1127b0fb7b0e57b0ce7b0b87b0a27b08c7b0767b0607b04a7b0347b01e7b00,
        0x87aff37afdd7afc77afb27af9c7af877af727af5c7af477af327af1d7af087ae,
        0xf37aede7aec97aeb47ae9f7ae8b7ae767ae617ae4d7ae387ae247ae0f7adfb7a,
        0xde77add37adbf7adab7ad967ad837ad6f7ad5b7ad477ad337ad207ad0c7acf87,
        0xace57acd17acbe7acab7ac977ac847ac717ac5e7ac4b7ac387ac257ac127abff,
        0x7abec7abd97abc67abb47aba17ab8f7ab7c7ab6a7ab577ab457ab337ab207ab0,
        0xe7aafc7aaea7aad87aac67aab47aaa27aa907aa7f7aa6d7aa5b7aa4a7aa387aa,
        0x267aa157aa047a9f27a9e17a9d07a9be7a9ad7a99c7a98b7a97a7a9697a9587a,
        0x9477a9367a9267a9157a9047a8f37a8e37a8d27a8c27a8b17a8a17a8917a8807,
        0xa8707a8607a8507a8407a8307a8207a8107a8007a7f07a7e07a7d07a7c07a7b1,
        0x7a7a17a7917a7827a7727a7637a7547a7447a7357a7267a7167a7077a6f87a6e,
        0x97a6da7a6cb7a6bc7a6ad7a69e7a68f7a6817a6727a6637a6547a6467a6377a6,
        0x297a61a7a60c7a5fe7a5ef7a5e17a5d37a5c57a5b67a5a87a59a7a58c7a57e7a,
        0x5707a5627a5557a5477a5397a52b7a51e7a5107a5027a4f57a4e77a4da7a4cc7,
        0xa4bf7a4b27a4a47a4977a48a7a47d7a4707a4637a4567a4497a43c7a42f7a422,
        0x7a4157a4087a3fc7a3ef7a3e27a3d67a3c97a3bc7a3b07a3a47a3977a38b7a37,
        0xe7a3727a3667a35a7a34e7a3417a3357a3297a31d7a3117a3057a2fa7a2ee7a2,
        0xe27a2d67a2cb7a2bf7a2b37a2a87a29c7a2917a2857a27a7a26e7a2637a2587a,
        0x24c7a2417a2367a22b7a2207a2157a20a7a1ff7a1f47a1e97a1de7a1d37a1c87,
        0xa1be7a1b37a1a87a19e7a1937a1897a17e7a1747a1697a15f7a1547a14a7a140,
        0x7a1367a12b7a1217a1177a10d7a1037a0f97a0ef7a0e57a0db7a0d27a0c87a0b,
        0xe7a0b47a0ab7a0a17a0977a08e7a0847a07b7a0717a0687a05f7a0557a04c7a0,
        0x437a03a7a0307a0277a01e7a0157a00c7a00379ffa79ff179fe879fe079fd779,
        0xfce79fc579fbd79fb479fab79fa379f9a79f9279f8979f8179f7979f7079f687,
        0x9f6079f5879f5079f4779f3f79f3779f2f79f2779f1f79f1779f1079f0879f00,
        0x79ef879ef079ee979ee179eda79ed279ecb79ec379ebc79eb479ead79ea679e9,
        0xe79e9779e9079e8979e8179e7a79e7379e6c79e6579e5e79e5879e5179e4a79e,
        0x4379e3c79e3679e2f79e2879e2279e1b79e1579e0e79e0879e0179dfb79df579,
        0xdee79de879de279ddc79dd679dcf79dc979dc379dbd79db779db279dac79da67,
        0x9da079d9a79d9579d8f79d8979d8479d7e79d7979d7379d6e79d6879d6379d5e,
        0x79d5879d5379d4e79d4979d4479d3e79d3979d3479d2f79d2a79d2679d2179d1,
        0xc79d1779d1279d0e79d0979d0479d0079cfb79cf779cf279cee79cea79ce579c,
        0xe179cdd79cd879cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcac79ca979ca579ca179c9e79c9a79c9779c9379c9079c8c79c8979c8579c827,
        0x9c7f79c7c79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5b,
        0x79c5879c5579c5379c5079c4d79c4b79c4879c4679c4379c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 239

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
        checkHeight grid (reachTick 199 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P239
