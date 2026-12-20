import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863e78639d863248627e861ae860bc85fa585e7585d2b85bcd85a5e858e,
        0x585761855d685445852b48512284f9184e0284c7584aec84969847e98466f844,
        0xfa8438b84222840bf83f6183e0a83cb983b6e83a28838e8837ad836798354983,
        0x41f832fa831da830bf82fa982e9882d8b82c8282b7d82a7e829828288a827958,
        0x26a5825b8824d0823ea82308822298214d8207581f9f81ecd81dfd81d3181c67,
        0x81b9f81adb81a19819598189c817e28172981673815bf8150e8145e813b18130,
        0x58125c811b58110f8106b80fc980f2980e8b80dee80d5380cba80c2280b8c80a,
        0xf880a65809d380943808b5808278079c80711806888060080579804f48047080,
        0x3ed8036c802eb8026c801ed80170800f48007a800007ff877ff0f7fe987fe227,
        0xfdae7fd3a7fcc77fc557fbe47fb747fb057fa967fa297f9bc7f9507f8e57f87b,
        0x7f8127f7a97f7417f6da7f6747f60e7f5a97f5457f4e27f47f7f41d7f3bc7f35,
        0xc7f2fc7f29c7f23e7f1e07f1827f1267f0ca7f06e7f0137efb97ef5f7ef067ee,
        0xae7ee567edfe7eda87ed517ecfc7eca67ec527ebfe7ebaa7eb577eb047eab27e,
        0xa607ea0f7e9bf7e96e7e91f7e8d07e8817e8327e7e57e7977e74a7e6fe7e6b17,
        0xe6667e61b7e5d07e5857e53b7e4f27e4a97e4607e4177e3cf7e3887e3407e2fa,
        0x7e2b37e26d7e2277e1e27e19d7e1587e1147e0d07e08c7e0497e0067dfc37df8,
        0x17df3f7defe7debc7de7b7de3b7ddfb7ddbb7dd7b7dd3b7dcfc7dcbe7dc7f7dc,
        0x417dc037dbc67db887db4b7db0f7dad27da967da5a7da1f7d9e37d9a87d96d7d,
        0x9337d8f97d8bf7d8857d84c7d8127d7d97d7a17d7687d7307d6f87d6c17d6897,
        0xd6527d61b7d5e47d5ae7d5777d5417d50c7d4d67d4a17d46c7d4377d4027d3cd,
        0x7d3997d3657d3317d2fe7d2ca7d2977d2647d2327d1ff7d1cd7d19b7d1697d13,
        0x77d1057d0d47d0a37d0727d0417d0117cfe07cfb07cf807cf507cf217cef17ce,
        0xc27ce937ce647ce367ce077cdd97cdab7cd7d7cd4f7cd217ccf47ccc67cc997c,
        0xc6c7cc407cc137cbe67cbba7cb8e7cb627cb367cb0b7cadf7cab47ca897ca5e7,
        0xca337ca087c9de7c9b37c9897c95f7c9357c90b7c8e27c8b87c88f7c8667c83d,
        0x7c8147c7eb7c7c27c79a7c7727c7497c7217c6fa7c6d27c6aa7c6837c65b7c63,
        0x47c60d7c5e67c5bf7c5997c5727c54c7c5257c4ff7c4d97c4b37c48d7c4687c4,
        0x427c41d7c3f87c3d27c3ad7c3897c3647c33f7c31b7c2f67c2d27c2ae7c28a7c,
        0x2667c2427c21e7c1fb7c1d77c1b47c1917c16d7c14a7c1287c1057c0e27c0bf7,
        0xc09d7c07b7c0587c0367c0147bff27bfd17bfaf7bf8d7bf6c7bf4a7bf297bf08,
        0x7bee77bec67bea57be847be647be437be237be027bde27bdc27bda27bd827bd6,
        0x27bd437bd237bd037bce47bcc57bca57bc867bc677bc487bc297bc0a7bbec7bb,
        0xcd7bbaf7bb907bb727bb547bb357bb177baf97badc7babe7baa07ba837ba657b,
        0xa487ba2a7ba0d7b9f07b9d37b9b67b9997b97c7b95f7b9437b9267b90a7b8ed7,
        0xb8d17b8b57b8997b87d7b8617b8457b8297b80d7b7f27b7d67b7ba7b79f7b784,
        0x7b7687b74d7b7327b7177b6fc7b6e17b6c77b6ac7b6917b6777b65c7b6427b62,
        0x87b60d7b5f37b5d97b5bf7b5a57b58b7b5727b5587b53e7b5257b50b7b4f27b4,
        0xd87b4bf7b4a67b48d7b4747b45b7b4427b4297b4107b3f87b3df7b3c67b3ae7b,
        0x3967b37d7b3657b34d7b3357b31d7b3057b2ed7b2d57b2bd7b2a57b28e7b2767,
        0xb25e7b2477b2307b2187b2017b1ea7b1d37b1bc7b1a57b18e7b1777b1607b149,
        0x7b1327b11c7b1057b0ef7b0d87b0c27b0ac7b0967b07f7b0697b0537b03d7b02,
        0x77b0117affc7afe67afd07afbb7afa57af8f7af7a7af657af4f7af3a7af257af,
        0x107aefb7aee67aed17aebc7aea77ae927ae7d7ae697ae547ae407ae2b7ae177a,
        0xe027adee7adda7adc67adb17ad9d7ad897ad757ad617ad4e7ad3a7ad267ad127,
        0xacff7aceb7acd77acc47acb17ac9d7ac8a7ac777ac637ac507ac3d7ac2a7ac17,
        0x7ac047abf17abdf7abcc7abb97aba67ab947ab817ab6f7ab5c7ab4a7ab377ab2,
        0x57ab137ab017aaef7aadd7aaca7aab87aaa77aa957aa837aa717aa5f7aa4e7aa,
        0x3c7aa2a7aa197aa077a9f67a9e57a9d37a9c27a9b17a9a07a98f7a97d7a96c7a,
        0x95b7a94a7a93a7a9297a9187a9077a8f77a8e67a8d57a8c57a8b47a8a47a8937,
        0xa8837a8737a8637a8527a8427a8327a8227a8127a8027a7f27a7e27a7d27a7c3,
        0x7a7b37a7a37a7947a7847a7747a7657a7567a7467a7377a7277a7187a7097a6f,
        0xa7a6eb7a6dc7a6cd7a6be7a6af7a6a07a6917a6827a6737a6657a6567a6477a6,
        0x397a62a7a61c7a60d7a5ff7a5f07a5e27a5d47a5c67a5b77a5a97a59b7a58d7a,
        0x57f7a5717a5637a5557a5477a53a7a52c7a51e7a5117a5037a4f57a4e87a4da7,
        0xa4cd7a4c07a4b27a4a57a4987a48a7a47d7a4707a4637a4567a4497a43c7a42f,
        0x7a4227a4157a4087a3fc7a3ef7a3e27a3d67a3c97a3bc7a3b07a3a37a3977a38,
        0xb7a37e7a3727a3667a35a7a34d7a3417a3357a3297a31d7a3117a3057a2f97a2,
        0xed7a2e27a2d67a2ca7a2be7a2b37a2a77a29c7a2907a2857a2797a26e7a2627a,
        0x2577a24c7a2417a2357a22a7a21f7a2147a2097a1fe7a1f37a1e87a1dd7a1d27,
        0xa1c87a1bd7a1b27a1a77a19d7a1927a1887a17d7a1737a1687a15e7a1537a149,
        0x7a13f7a1357a12a7a1207a1167a10c7a1027a0f87a0ee7a0e47a0da7a0d07a0c,
        0x77a0bd7a0b37a0a97a0a07a0967a08d7a0837a07a7a0707a0677a05d7a0547a0,
        0x4b7a0417a0387a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79,
        0xfd579fcd79fc479fbb79fb379faa79fa179f9979f9079f8879f8079f7779f6f7,
        0x9f6779f5e79f5679f4e79f4679f3e79f3679f2e79f2679f1e79f1679f0e79f06,
        0x79efe79ef779eef79ee779ee079ed879ed079ec979ec179eba79eb379eab79ea,
        0x479e9d79e9579e8e79e8779e8079e7979e7279e6b79e6479e5d79e5679e4f79e,
        0x4879e4179e3b79e3479e2d79e2779e2079e1979e1379e0c79e0679e0079df979,
        0xdf379ded79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa7,
        0x9da479d9e79d9979d9379d8d79d8879d8279d7c79d7779d7179d6c79d6779d61,
        0x79d5c79d5779d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1679d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379ccf79cca79cc679cc279cbe79cba79cb779cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5a79c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863f4863c286360862d086215861348602f85f0b85dce85c7a85b138599f8582,
        0x0856998550b8537a851e88505684ec784d3884bae84a28848a684729845b2844,
        0x40842d48416e8400e83eb383d5f83c1183ac9839868384983711835df834b383,
        0x38b832698314b8303382f1f82e1082d0582bfe82afc829fe829058280e8271c8,
        0x262e825438245c8237882297821ba820e08200981f3581e6481d9681ccb81c02,
        0x81b3d81a79819b8818fa8183e81785816ce8161981566814b5814078135b812b,
        0x08120881161810bd8101a80f7980eda80e3c80da080d0680c6e80bd780b4280a,
        0xae80a1c8098b808fc8086e807e180756806cc80644805bc80536804b28042e80,
        0x3ac8032b802ab8022c801af80132800b78003c7ffc37ff4b7fed37fe5d7fde87,
        0xfd747fd007fc8e7fc1c7fbac7fb3c7facd7fa5f7f9f27f9867f91a7f8b07f846,
        0x7f7dd7f7757f70d7f6a77f6417f5dc7f5777f5147f4b17f44e7f3ed7f38c7f32,
        0xb7f2cc7f26d7f20f7f1b17f1547f0f87f09c7f0417efe67ef8c7ef337eeda7ee,
        0x827ee2a7edd37ed7c7ed267ecd17ec7c7ec287ebd47eb807eb2d7eadb7ea897e,
        0xa387e9e77e9967e9477e8f77e8a87e8597e80b7e7be7e7717e7247e6d77e68c7,
        0xe6407e5f57e5aa7e5607e5167e4cd7e4847e43b7e3f37e3ab7e3647e31d7e2d6,
        0x7e2907e24a7e2047e1bf7e17a7e1367e0f27e0ae7e06b7e0277dfe57dfa27df6,
        0x07df1e7dedd7de9c7de5b7de1b7ddda7dd9b7dd5b7dd1c7dcdd7dc9e7dc607dc,
        0x227dbe47dba77db6a7db2d7daf07dab47da787da3c7da017d9c67d98b7d9507d,
        0x9167d8dc7d8a27d8687d82f7d7f67d7bd7d7857d74c7d7147d6dc7d6a57d66d7,
        0xd6367d5ff7d5c97d5927d55c7d5267d4f17d4bb7d4867d4517d41c7d3e87d3b3,
        0x7d37f7d34b7d3187d2e47d2b17d27e7d24b7d2187d1e67d1b47d1827d1507d11,
        0xe7d0ed7d0bb7d08a7d05a7d0297cff87cfc87cf987cf687cf397cf097ceda7ce,
        0xab7ce7c7ce4d7ce1e7cdf07cdc27cd947cd667cd387cd0a7ccdd7ccb07cc837c,
        0xc567cc297cbfd7cbd07cba47cb787cb4c7cb207caf57caca7ca9e7ca737ca487,
        0xca1e7c9f37c9c87c99e7c9747c94a7c9207c8f67c8cd7c8a47c87a7c8517c828,
        0x7c7ff7c7d77c7ae7c7867c75e7c7357c70d7c6e67c6be7c6967c66f7c6487c62,
        0x17c5fa7c5d37c5ac7c5857c55f7c5387c5127c4ec7c4c67c4a07c47b7c4557c4,
        0x307c40a7c3e57c3c07c39b7c3767c3517c32d7c3087c2e47c2c07c29c7c2787c,
        0x2547c2307c20c7c1e97c1c57c1a27c17f7c15c7c1397c1167c0f37c0d17c0ae7,
        0xc08c7c06a7c0477c0257c0037bfe27bfc07bf9e7bf7d7bf5b7bf3a7bf197bef8,
        0x7bed77beb67be957be747be547be337be137bdf27bdd27bdb27bd927bd727bd5,
        0x27bd337bd137bcf47bcd47bcb57bc967bc777bc587bc397bc1a7bbfb7bbdc7bb,
        0xbe7bb9f7bb817bb637bb457bb267bb087baeb7bacd7baaf7ba917ba747ba567b,
        0xa397ba1c7b9fe7b9e17b9c47b9a77b98a7b96e7b9517b9347b9187b8fb7b8df7,
        0xb8c37b8a77b88b7b86f7b8537b8377b81b7b7ff7b7e47b7c87b7ad7b7917b776,
        0x7b75b7b7407b7257b70a7b6ef7b6d47b6b97b69f7b6847b66a7b64f7b6357b61,
        0xb7b6007b5e67b5cc7b5b27b5987b57f7b5657b54b7b5327b5187b4ff7b4e57b4,
        0xcc7b4b37b4997b4807b4677b44e7b4367b41d7b4047b3eb7b3d37b3ba7b3a27b,
        0x3897b3717b3597b3417b3297b3117b2f97b2e17b2c97b2b17b2997b2827b26a7,
        0xb2537b23b7b2247b20d7b1f57b1de7b1c77b1b07b1997b1827b16b7b1557b13e,
        0x7b1277b1117b0fa7b0e47b0cd7b0b77b0a17b08a7b0747b05e7b0487b0327b01,
        0xc7b0067aff17afdb7afc57afb07af9a7af857af6f7af5a7af457af307af1a7af,
        0x057aef07aedb7aec67aeb17ae9d7ae887ae737ae5e7ae4a7ae357ae217ae0d7a,
        0xdf87ade47add07adbb7ada77ad937ad7f7ad6b7ad577ad447ad307ad1c7ad087,
        0xacf57ace17acce7acba7aca77ac947ac807ac6d7ac5a7ac477ac347ac217ac0e,
        0x7abfb7abe87abd57abc27abb07ab9d7ab8a7ab787ab657ab537ab417ab2e7ab1,
        0xc7ab0a7aaf87aae67aad37aac17aab07aa9e7aa8c7aa7a7aa687aa567aa457aa,
        0x337aa227aa107a9ff7a9ed7a9dc7a9cb7a9b97a9a87a9977a9867a9757a9647a,
        0x9537a9427a9317a9207a9107a8ff7a8ee7a8de7a8cd7a8bd7a8ac7a89c7a88b7,
        0xa87b7a86b7a85a7a84a7a83a7a82a7a81a7a80a7a7fa7a7ea7a7da7a7cb7a7bb,
        0x7a7ab7a79b7a78c7a77c7a76d7a75d7a74e7a73e7a72f7a7207a7117a7017a6f,
        0x27a6e37a6d47a6c57a6b67a6a77a6987a6897a67b7a66c7a65d7a64f7a6407a6,
        0x317a6237a6147a6067a5f87a5e97a5db7a5cd7a5be7a5b07a5a27a5947a5867a,
        0x5787a56a7a55c7a54e7a5417a5337a5257a5177a50a7a4fc7a4ef7a4e17a4d47,
        0xa4c67a4b97a4ac7a49e7a4917a4847a4777a4697a45c7a44f7a4427a4357a428,
        0x7a41c7a40f7a4027a3f57a3e97a3dc7a3cf7a3c37a3b67a3aa7a39d7a3917a38,
        0x47a3787a36c7a3607a3537a3477a33b7a32f7a3237a3177a30b7a2ff7a2f37a2,
        0xe77a2dc7a2d07a2c47a2b97a2ad7a2a17a2967a28a7a27f7a2737a2687a25d7a,
        0x2517a2467a23b7a2307a2257a21a7a20e7a2037a1f87a1ee7a1e37a1d87a1cd7,
        0xa1c27a1b77a1ad7a1a27a1977a18d7a1827a1787a16d7a1637a1597a14e7a144,
        0x7a13a7a12f7a1257a11b7a1117a1077a0fd7a0f37a0e97a0df7a0d57a0cb7a0c,
        0x27a0b87a0ae7a0a57a09b7a0917a0887a07e7a0757a06b7a0627a0597a04f7a0,
        0x467a03d7a0347a02a7a0217a0187a00f7a00679ffd79ff479feb79fe379fda79,
        0xfd179fc879fc079fb779fae79fa679f9d79f9579f8c79f8479f7b79f7379f6b7,
        0x9f6279f5a79f5279f4a79f4279f3a79f3279f2a79f2279f1a79f1279f0a79f02,
        0x79efa79ef379eeb79ee379edc79ed479ecd79ec579ebe79eb679eaf79ea879ea,
        0x079e9979e9279e8b79e8379e7c79e7579e6e79e6779e6079e5979e5279e4c79e,
        0x4579e3e79e3779e3179e2a79e2379e1d79e1679e1079e0979e0379dfc79df679,
        0xdf079de979de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da179d9b79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5f,
        0x79d5979d5479d4f79d4a79d4479d3f79d3a79d3579d3079d2b79d2679d2279d1,
        0xd79d1879d1379d0e79d0a79d0579d0179cfc79cf779cf379cef79cea79ce679c,
        0xe179cdd79cd979cd579cd179ccc79cc879cc479cc079cbc79cb879cb579cb179,
        0xcad79ca979ca579ca279c9e79c9b79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7679c7279c6f79c6c79c6979c6679c6379c6179c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4979c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 249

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
        checkHeight grid (reachTick 199 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P249
