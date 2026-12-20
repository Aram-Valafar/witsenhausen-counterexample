import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853f3853cb853888532d852b9852308518f850dd8501784f4184e5c84d6,
        0xc84c6f84b6884a59849448482884709845e6844c08439884271841488402083e,
        0xf883dd283cad83b8b83a6a8394c838308371883601834ef833df832d2831c983,
        0x0c282fbf82ebf82dc282cc882bd282adf829ef8290182818827318264d8256b8,
        0x248d823b2822d982203821308206081f9281ec681dfd81d3781c7381bb181af2,
        0x81a358197a818c28180b81757816a4815f48154681499813ef81346812a0811f,
        0xb81157810b68101680f7880edc80e4180da880d1080c7a80be580b5280ac080a,
        0x30809a18091380887807fc80772806ea80663805dd80559804d580453803d280,
        0x352802d380255801d88015d800e2800697fff07ff797ff027fe8c7fe187fda47,
        0xfd317fcc07fc4f7fbdf7fb6f7fb017fa947fa277f9bb7f9507f8e67f87d7f814,
        0x7f7ac7f7457f6df7f6797f6147f5b07f54c7f4ea7f4877f4267f3c57f3657f30,
        0x67f2a77f2497f1ec7f18f7f1327f0d77f07c7f0217efc77ef6e7ef157eebd7ee,
        0x667ee0f7edb87ed627ed0d7ecb87ec637ec0f7ebbc7eb697eb177eac57ea747e,
        0xa237e9d27e9827e9337e8e47e8957e8477e7f97e7ac7e75f7e7137e6c77e67c7,
        0xe6317e5e67e59c7e5527e5087e4bf7e4767e42e7e3e67e39f7e3587e3117e2cb,
        0x7e2857e23f7e1fa7e1b57e1707e12c7e0e87e0a57e0617e01e7dfdc7df9a7df5,
        0x87df167ded57de947de547de147ddd47dd947dd557dd167dcd77dc997dc5a7dc,
        0x1d7dbdf7dba27db657db287daec7dab07da747da387d9fd7d9c27d9877d94d7d,
        0x9137d8d97d89f7d8657d82c7d7f37d7bb7d7827d74a7d7127d6da7d6a37d66c7,
        0xd6357d5fe7d5c87d5917d55b7d5267d4f07d4bb7d4857d4517d41c7d3e77d3b3,
        0x7d37f7d34b7d3187d2e47d2b17d27e7d24b7d2197d1e77d1b47d1837d1517d11,
        0xf7d0ee7d0bd7d08c7d05b7d02a7cffa7cfca7cf9a7cf6a7cf3a7cf0b7cedc7ce,
        0xad7ce7e7ce4f7ce217cdf27cdc47cd967cd687cd3b7cd0d7cce07ccb37cc867c,
        0xc597cc2c7cc007cbd37cba77cb7b7cb4f7cb247caf87cacd7caa27ca777ca4c7,
        0xca217c9f77c9cc7c9a27c9787c94e7c9247c8fa7c8d17c8a87c87e7c8557c82c,
        0x7c8047c7db7c7b27c78a7c7627c73a7c7127c6ea7c6c27c69b7c6737c64c7c62,
        0x57c5fe7c5d77c5b17c58a7c5647c53d7c5177c4f17c4cb7c4a57c4807c45a7c4,
        0x357c40f7c3ea7c3c57c3a07c37b7c3577c3327c30e7c2e97c2c57c2a17c27d7c,
        0x2597c2357c2127c1ee7c1cb7c1a87c1847c1617c13e7c11c7c0f97c0d67c0b47,
        0xc0917c06f7c04d7c02b7c0097bfe77bfc57bfa47bf827bf617bf407bf1e7befd,
        0x7bedc7bebb7be9b7be7a7be597be397be187bdf87bdd87bdb87bd987bd787bd5,
        0x87bd397bd197bcfa7bcda7bcbb7bc9c7bc7d7bc5e7bc3f7bc207bc017bbe27bb,
        0xc47bba57bb877bb697bb4b7bb2d7bb0f7baf17bad37bab57ba977ba7a7ba5c7b,
        0xa3f7ba227ba057b9e77b9ca7b9ae7b9917b9747b9577b93b7b91e7b9027b8e57,
        0xb8c97b8ad7b8917b8757b8597b83d7b8217b8067b7ea7b7ce7b7b37b7987b77c,
        0x7b7617b7467b72b7b7107b6f57b6da7b6c07b6a57b68a7b6707b6557b63b7b62,
        0x17b6077b5ed7b5d37b5b97b59f7b5857b56b7b5517b5387b51e7b5057b4eb7b4,
        0xd27b4b97b4a07b4877b46e7b4557b43c7b4237b40a7b3f27b3d97b3c17b3a87b,
        0x3907b3777b35f7b3477b32f7b3177b2ff7b2e77b2cf7b2b77b2a07b2887b2707,
        0xb2597b2427b22a7b2137b1fc7b1e47b1cd7b1b67b19f7b1887b1727b15b7b144,
        0x7b12d7b1177b1007b0ea7b0d37b0bd7b0a77b0917b07b7b0647b04e7b0387b02,
        0x37b00d7aff77afe17afcc7afb67afa07af8b7af767af607af4b7af367af217af,
        0x0b7aef67aee17aecc7aeb87aea37ae8e7ae797ae657ae507ae3c7ae277ae137a,
        0xdfe7adea7add67adc27adad7ad997ad857ad717ad5e7ad4a7ad367ad227ad0e7,
        0xacfb7ace77acd47acc07acad7ac9a7ac867ac737ac607ac4d7ac3a7ac277ac14,
        0x7ac017abee7abdb7abc87abb67aba37ab907ab7e7ab6b7ab597ab477ab347ab2,
        0x27ab107aafe7aaeb7aad97aac77aab57aaa37aa927aa807aa6e7aa5c7aa4b7aa,
        0x397aa277aa167aa047a9f37a9e27a9d07a9bf7a9ae7a99d7a98c7a97b7a96a7a,
        0x9597a9487a9377a9267a9157a9057a8f47a8e37a8d37a8c27a8b27a8a17a8917,
        0xa8817a8707a8607a8507a8407a8307a8207a8107a8007a7f07a7e07a7d07a7c0,
        0x7a7b17a7a17a7917a7827a7727a7637a7537a7447a7357a7257a7167a7077a6f,
        0x87a6e97a6d97a6ca7a6bb7a6ad7a69e7a68f7a6807a6717a6637a6547a6457a6,
        0x377a6287a61a7a60b7a5fd7a5ee7a5e07a5d27a5c47a5b67a5a77a5997a58b7a,
        0x57d7a56f7a5617a5547a5467a5387a52a7a51c7a50f7a5017a4f47a4e67a4d97,
        0xa4cb7a4be7a4b17a4a37a4967a4897a47c7a46e7a4617a4547a4477a43a7a42d,
        0x7a4207a4147a4077a3fa7a3ed7a3e17a3d47a3c87a3bb7a3ae7a3a27a3967a38,
        0x97a37d7a3717a3647a3587a34c7a3407a3347a3287a31c7a3107a3047a2f87a2,
        0xec7a2e07a2d57a2c97a2bd7a2b17a2a67a29a7a28f7a2837a2787a26d7a2617a,
        0x2567a24b7a23f7a2347a2297a21e7a2137a2087a1fd7a1f27a1e77a1dc7a1d17,
        0xa1c77a1bc7a1b17a1a67a19c7a1917a1877a17c7a1727a1677a15d7a1527a148,
        0x7a13e7a1347a1297a11f7a1157a10b7a1017a0f77a0ed7a0e37a0d97a0d07a0c,
        0x67a0bc7a0b27a0a97a09f7a0957a08c7a0827a0797a06f7a0667a05d7a0537a0,
        0x4a7a0417a0377a02e7a0257a01c7a0137a00a7a00179ff879fef79fe679fdd79,
        0xfd579fcc79fc379fbb79fb279fa979fa179f9879f9079f8779f7f79f7779f6e7,
        0x9f6679f5e79f5679f4d79f4579f3d79f3579f2d79f2579f1d79f1579f0d79f06,
        0x79efe79ef679eee79ee779edf79ed779ed079ec879ec179eb979eb279eab79ea,
        0x379e9c79e9579e8e79e8679e7f79e7879e7179e6a79e6379e5c79e5579e4f79e,
        0x4879e4179e3a79e3379e2d79e2679e2079e1979e1379e0c79e0679dff79df979,
        0xdf379dec79de679de079dda79dd379dcd79dc779dc179dbb79db579db079daa7,
        0x9da479d9e79d9879d9379d8d79d8779d8279d7c79d7779d7179d6c79d6679d61,
        0x79d5c79d5679d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1579d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe379cdf79cdb79cd779cd379cce79cca79cc679cc279cbe79cba79cb679cb379,
        0xcaf79cab79ca779ca379ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853f9853df853a98535a852f385274851df851358507984fac84ece84de384ce,
        0xc84beb84adf849cd848b48479784676845518442a84303841db840b283f8a83e,
        0x6483d3e83c1b83af9839d9838bc837a28368b8357783465833578324c8314483,
        0x03f82f3e82e3f82d4482c4c82b5882a66829778288c827a3826be825db824fb8,
        0x241f823458226e82199820c781ff881f2b81e6181d9a81cd581c1281b5181a93,
        0x819d78191d81866817b0816fd8164c8159c814ef814448139a812f28124d811a,
        0x9811068106680fc780f2a80e8e80df480d5b80cc480c2f80b9b80b0980a78809,
        0xe88095a808cd80841807b78072e806a6806208059b8051780494804128039180,
        0x31280294802168019a8011f800a58002c7ffb47ff3d7fec77fe527fdde7fd6b7,
        0xfcf87fc877fc167fba77fb387faca7fa5d7f9f17f9857f91b7f8b17f8487f7e0,
        0x7f7787f7127f6ac7f6467f5e27f57e7f51b7f4b87f4577f3f67f3957f3357f2d,
        0x67f2787f21a7f1bd7f1607f1047f0a97f04e7eff47ef9b7ef427eee97ee917ee,
        0x3a7ede37ed8d7ed377ece27ec8d7ec397ebe67eb937eb407eaee7ea9c7ea4b7e,
        0x9fa7e9aa7e95a7e90b7e8bc7e86e7e8207e7d37e7867e7397e6ed7e6a17e6567,
        0xe60b7e5c17e5777e52d7e4e47e49b7e4527e40a7e3c37e37b7e3347e2ee7e2a7,
        0x7e2627e21c7e1d77e1927e14e7e10a7e0c67e0837e0407dffd7dfbb7df797df3,
        0x77def67deb57de747de347ddf37ddb47dd747dd357dcf67dcb87dc797dc3b7db,
        0xfe7dbc07db837db467db0a7dace7da927da567da1b7d9df7d9a57d96a7d9307d,
        0x8f67d8bc7d8827d8497d8107d7d77d79e7d7667d72e7d6f67d6bf7d6877d6507,
        0xd6197d5e37d5ac7d5767d5407d50b7d4d57d4a07d46b7d4367d4027d3cd7d399,
        0x7d3657d3327d2fe7d2cb7d2987d2657d2327d2007d1cd7d19b7d16a7d1387d10,
        0x77d0d57d0a47d0737d0437d0127cfe27cfb27cf827cf527cf237cef37cec47ce,
        0x957ce667ce387ce097cddb7cdad7cd7f7cd517cd247ccf67ccc97cc9c7cc6f7c,
        0xc427cc167cbe97cbbd7cb917cb657cb3a7cb0e7cae37cab77ca8c7ca617ca367,
        0xca0c7c9e17c9b77c98d7c9637c9397c90f7c8e67c8bc7c8937c86a7c8417c818,
        0x7c7ef7c7c77c79e7c7767c74e7c7267c6fe7c6d67c6af7c6877c6607c6397c61,
        0x27c5eb7c5c47c59d7c5777c5507c52a7c5047c4de7c4b87c4927c46d7c4477c4,
        0x227c3fd7c3d87c3b37c38e7c3697c3447c3207c2fb7c2d77c2b37c28f7c26b7c,
        0x2477c2247c2007c1dd7c1b97c1967c1737c1507c12d7c10a7c0e87c0c57c0a37,
        0xc0807c05e7c03c7c01a7bff87bfd67bfb57bf937bf727bf507bf2f7bf0e7beed,
        0x7becc7beab7be8a7be6a7be497be297be087bde87bdc87bda87bd887bd687bd4,
        0x87bd297bd097bcea7bcca7bcab7bc8c7bc6d7bc4e7bc2f7bc107bbf27bbd37bb,
        0xb57bb967bb787bb5a7bb3c7bb1e7bb007bae27bac47baa67ba897ba6b7ba4e7b,
        0xa307ba137b9f67b9d97b9bc7b99f7b9827b9667b9497b92c7b9107b8f47b8d77,
        0xb8bb7b89f7b8837b8677b84b7b82f7b8137b7f87b7dc7b7c17b7a57b78a7b76f,
        0x7b7547b7397b71e7b7037b6e87b6cd7b6b27b6987b67d7b6637b6487b62e7b61,
        0x47b5fa7b5e07b5c67b5ac7b5927b5787b55e7b5457b52b7b5127b4f87b4df7b4,
        0xc67b4ac7b4937b47a7b4617b4487b42f7b4177b3fe7b3e57b3cd7b3b47b39c7b,
        0x3847b36b7b3537b33b7b3237b30b7b2f37b2db7b2c37b2ac7b2947b27c7b2657,
        0xb24d7b2367b21f7b2077b1f07b1d97b1c27b1ab7b1947b17d7b1667b14f7b139,
        0x7b1227b10c7b0f57b0df7b0c87b0b27b09c7b0867b06f7b0597b0437b02d7b01,
        0x87b0027afec7afd67afc17afab7af967af807af6b7af567af407af2b7af167af,
        0x017aeec7aed77aec27aead7ae987ae847ae6f7ae5a7ae467ae317ae1d7ae087a,
        0xdf47ade07adcc7adb87ada37ad8f7ad7b7ad677ad547ad407ad2c7ad187ad057,
        0xacf17acde7acca7acb77aca37ac907ac7d7ac697ac567ac437ac307ac1d7ac0a,
        0x7abf77abe47abd27abbf7abac7ab9a7ab877ab757ab627ab507ab3d7ab2b7ab1,
        0x97ab077aaf47aae27aad07aabe7aaac7aa9b7aa897aa777aa657aa537aa427aa,
        0x307aa1f7aa0d7a9fc7a9ea7a9d97a9c87a9b77a9a57a9947a9837a9727a9617a,
        0x9507a93f7a92e7a91e7a90d7a8fc7a8ec7a8db7a8ca7a8ba7a8a97a8997a8897,
        0xa8787a8687a8587a8487a8387a8287a8187a8087a7f87a7e87a7d87a7c87a7b8,
        0x7a7a97a7997a78a7a77a7a76a7a75b7a74c7a73c7a72d7a71e7a70e7a6ff7a6f,
        0x07a6e17a6d27a6c37a6b47a6a57a6967a6877a6797a66a7a65b7a64d7a63e7a6,
        0x2f7a6217a6127a6047a5f67a5e77a5d97a5cb7a5bd7a5ae7a5a07a5927a5847a,
        0x5767a5687a55a7a54d7a53f7a5317a5237a5167a5087a4fa7a4ed7a4df7a4d27,
        0xa4c57a4b77a4aa7a49d7a48f7a4827a4757a4687a45b7a44e7a4417a4347a427,
        0x7a41a7a40d7a4007a3f47a3e77a3da7a3ce7a3c17a3b57a3a87a39c7a38f7a38,
        0x37a3777a36a7a35e7a3527a3467a33a7a32e7a3227a3167a30a7a2fe7a2f27a2,
        0xe67a2da7a2cf7a2c37a2b77a2ac7a2a07a2957a2897a27e7a2727a2677a25c7a,
        0x2507a2457a23a7a22f7a2237a2187a20d7a2027a1f77a1ec7a1e27a1d77a1cc7,
        0xa1c17a1b67a1ac7a1a17a1967a18c7a1817a1777a16c7a1627a1587a14d7a143,
        0x7a1397a12f7a1247a11a7a1107a1067a0fc7a0f27a0e87a0de7a0d47a0cb7a0c,
        0x17a0b77a0ad7a0a47a09a7a0917a0877a07d7a0747a06b7a0617a0587a04f7a0,
        0x457a03c7a0337a02a7a0217a0177a00e7a00579ffd79ff479feb79fe279fd979,
        0xfd079fc879fbf79fb679fae79fa579f9c79f9479f8c79f8379f7b79f7279f6a7,
        0x9f6279f5a79f5179f4979f4179f3979f3179f2979f2179f1979f1179f0979f02,
        0x79efa79ef279eeb79ee379edb79ed479ecc79ec579ebd79eb679eae79ea779ea,
        0x079e9879e9179e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4b79e,
        0x4479e3e79e3779e3079e2979e2379e1c79e1679e0f79e0979e0279dfc79df679,
        0xdef79de979de379ddd79dd779dd079dca79dc479dbe79db879db279dad79da77,
        0x9da179d9b79d9579d9079d8a79d8579d7f79d7979d7479d6e79d6979d6479d5e,
        0x79d5979d5479d4f79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xd79d1879d1379d0e79d0a79d0579d0079cfc79cf779cf379cee79cea79ce679c,
        0xe179cdd79cd979cd579cd079ccc79cc879cc479cc079cbc79cb879cb479cb179,
        0xcad79ca979ca579ca279c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7579c7279c6f79c6c79c6979c6679c6379c6079c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4879c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 245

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
        checkHeight grid (reachTick 199 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P245
