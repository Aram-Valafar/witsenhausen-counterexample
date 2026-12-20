import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857f0857c2857758570a85684855e68552d854608537f8528c851898507,
        0xa84f5f84e3a84d0c84bd984aa18496784829846e9845a98446a8432b841ed840,
        0xb183f7883e4183d0d83bdc83aae839848385d8373a8361b834ff833e7832d383,
        0x1c2830b582fac82ea782da582ca782bac82ab5829c1828d1827e3826fa826138,
        0x252f8244f8237282297821bf820ea8201881f4981e7d81db381ceb81c2681b64,
        0x81aa4819e68192a81871817ba8170581653815a2814f3814478139c812f38124,
        0xc811a7811048106380fc380f2580e8880dee80d5480cbd80c2780b9280aff80a,
        0x6d809dd8094e808c180835807aa8072180699806128058c80508804848040380,
        0x382803028028380206801898010e800948001b7ffa27ff2b7feb57fe3f7fdcb7,
        0xfd587fce57fc747fc037fb937fb247fab67fa497f9dd7f9717f9077f89d7f834,
        0x7f7cb7f7647f6fd7f6977f6327f5cd7f5697f5067f4a37f4427f3e17f3807f32,
        0x07f2c17f2637f2057f1a87f14b7f0ef7f0947f0397efdf7ef857ef2c7eed47ee,
        0x7c7ee257edce7ed787ed227eccd7ec787ec247ebd07eb7d7eb2b7ead97ea877e,
        0xa367e9e57e9957e9457e8f67e8a77e8597e80b7e7be7e7717e7247e6d87e68c7,
        0xe6417e5f67e5ac7e5627e5187e4cf7e4867e43e7e3f67e3ae7e3677e3207e2d9,
        0x7e2937e24d7e2087e1c37e17e7e13a7e0f67e0b27e06f7e02c7dfe97dfa77df6,
        0x57df237dee27dea17de607de207dde07dda07dd607dd217dce37dca47dc667dc,
        0x287dbea7dbad7db707db337daf77daba7da7e7da437da077d9cc7d9917d9577d,
        0x91d7d8e37d8a97d86f7d8367d7fd7d7c47d78c7d7537d71b7d6e47d6ac7d6757,
        0xd63e7d6077d5d07d59a7d5647d52e7d4f97d4c37d48e7d4597d4247d3f07d3bb,
        0x7d3877d3537d3207d2ec7d2b97d2867d2537d2217d1ee7d1bc7d18a7d1587d12,
        0x77d0f57d0c47d0937d0627d0327d0017cfd17cfa17cf717cf417cf127cee27ce,
        0xb37ce847ce567ce277cdf97cdca7cd9c7cd6e7cd417cd137cce67ccb97cc8c7c,
        0xc5f7cc327cc067cbd97cbad7cb817cb557cb2a7cafe7cad37caa77ca7c7ca517,
        0xca277c9fc7c9d27c9a77c97d7c9537c9297c9007c8d67c8ad7c8837c85a7c831,
        0x7c8097c7e07c7b77c78f7c7677c73f7c7177c6ef7c6c77c6a07c6787c6517c62,
        0xa7c6037c5dc7c5b57c58f7c5687c5427c51b7c4f57c4cf7c4aa7c4847c45e7c4,
        0x397c4137c3ee7c3c97c3a47c37f7c35b7c3367c3127c2ed7c2c97c2a57c2817c,
        0x25d7c2397c2167c1f27c1cf7c1ab7c1887c1657c1427c11f7c0fd7c0da7c0b77,
        0xc0957c0737c0517c02e7c00d7bfeb7bfc97bfa77bf867bf647bf437bf227bf01,
        0x7bee07bebf7be9e7be7d7be5d7be3c7be1c7bdfb7bddb7bdbb7bd9b7bd7b7bd5,
        0xb7bd3c7bd1c7bcfd7bcdd7bcbe7bc9f7bc7f7bc607bc427bc237bc047bbe57bb,
        0xc77bba87bb8a7bb6c7bb4d7bb2f7bb117baf37bad67bab87ba9a7ba7d7ba5f7b,
        0xa427ba247ba077b9ea7b9cd7b9b07b9937b9767b95a7b93d7b9217b9047b8e87,
        0xb8cc7b8af7b8937b8777b85b7b83f7b8247b8087b7ec7b7d17b7b57b79a7b77f,
        0x7b7637b7487b72d7b7127b6f77b6dd7b6c27b6a77b68d7b6727b6587b63d7b62,
        0x37b6097b5ef7b5d57b5bb7b5a17b5877b56d7b5537b53a7b5207b5077b4ed7b4,
        0xd47b4bb7b4a27b4897b4707b4577b43e7b4257b40c7b3f47b3db7b3c27b3aa7b,
        0x3927b3797b3617b3497b3317b3197b3017b2e97b2d17b2b97b2a17b28a7b2727,
        0xb25b7b2437b22c7b2157b1fd7b1e67b1cf7b1b87b1a17b18a7b1737b15c7b146,
        0x7b12f7b1187b1027b0eb7b0d57b0bf7b0a87b0927b07c7b0667b0507b03a7b02,
        0x47b00e7aff87afe37afcd7afb77afa27af8c7af777af627af4c7af377af227af,
        0x0d7aef87aee37aece7aeb97aea47ae8f7ae7b7ae667ae517ae3d7ae287ae147a,
        0xe007adeb7add77adc37adaf7ad9b7ad877ad737ad5f7ad4b7ad377ad237ad107,
        0xacfc7ace87acd57acc17acae7ac9b7ac877ac747ac617ac4e7ac3b7ac287ac15,
        0x7ac027abef7abdc7abc97abb77aba47ab917ab7f7ab6c7ab5a7ab487ab357ab2,
        0x37ab117aaff7aaec7aada7aac87aab67aaa47aa937aa817aa6f7aa5d7aa4c7aa,
        0x3a7aa287aa177aa057a9f47a9e37a9d17a9c07a9af7a99e7a98d7a97b7a96a7a,
        0x95a7a9497a9387a9277a9167a9057a8f57a8e47a8d47a8c37a8b37a8a27a8927,
        0xa8817a8717a8617a8517a8417a8307a8207a8107a8007a7f07a7e17a7d17a7c1,
        0x7a7b17a7a27a7927a7827a7737a7637a7547a7457a7357a7267a7177a7077a6f,
        0x87a6e97a6da7a6cb7a6bc7a6ad7a69e7a68f7a6817a6727a6637a6547a6467a6,
        0x377a6297a61a7a60c7a5fd7a5ef7a5e17a5d27a5c47a5b67a5a87a59a7a58c7a,
        0x57e7a5707a5627a5547a5467a5387a52b7a51d7a50f7a5027a4f47a4e77a4d97,
        0xa4cc7a4be7a4b17a4a47a4967a4897a47c7a46f7a4627a4557a4487a43b7a42e,
        0x7a4217a4147a4077a3fb7a3ee7a3e17a3d57a3c87a3bb7a3af7a3a27a3967a38,
        0xa7a37d7a3717a3657a3597a34c7a3407a3347a3287a31c7a3107a3047a2f87a2,
        0xec7a2e17a2d57a2c97a2be7a2b27a2a67a29b7a28f7a2847a2787a26d7a2627a,
        0x2567a24b7a2407a2357a2297a21e7a2137a2087a1fd7a1f27a1e77a1dc7a1d27,
        0xa1c77a1bc7a1b17a1a77a19c7a1917a1877a17c7a1727a1687a15d7a1537a148,
        0x7a13e7a1347a12a7a1207a1157a10b7a1017a0f77a0ed7a0e37a0da7a0d07a0c,
        0x67a0bc7a0b27a0a97a09f7a0967a08c7a0827a0797a0707a0667a05d7a0537a0,
        0x4a7a0417a0387a02e7a0257a01c7a0137a00a7a00179ff879fef79fe679fde79,
        0xfd579fcc79fc379fbb79fb279faa79fa179f9879f9079f8879f7f79f7779f6e7,
        0x9f6679f5e79f5679f4e79f4579f3d79f3579f2d79f2579f1d79f1579f0e79f06,
        0x79efe79ef679eee79ee779edf79ed879ed079ec979ec179eba79eb279eab79ea,
        0x479e9c79e9579e8e79e8779e7f79e7879e7179e6a79e6379e5c79e5679e4f79e,
        0x4879e4179e3a79e3479e2d79e2679e2079e1979e1379e0c79e0679dff79df979,
        0xdf379dec79de679de079dda79dd479dcd79dc779dc179dbb79db679db079daa7,
        0x9da479d9e79d9879d9379d8d79d8779d8279d7c79d7779d7179d6c79d6679d61,
        0x79d5c79d5679d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1579d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379cce79cca79cc679cc279cbe79cba79cb679cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857f8857d98579b8573f856c78563585589854c6853ef85304852098510084fe,
        0xb84eca84da184c7184b3c84a02848c6847878464784508843c98428a8414e840,
        0x1383edb83da683c7383b4383a17838ef837ca836a98358b834718335b8324983,
        0x13a8303082f2882e2482d2582c2882b2f82a3a82948828598276e82685825a08,
        0x24be823df823038222a821548208181fb081ee281e1781d4e81c8881bc481b03,
        0x81a4481988818cd818158175f816ab815fa8154a8149d813f1813478129f811f,
        0x981155810b38101280f7380ed680e3a80da080d0880c7180bdc80b4880ab680a,
        0x2580995809078087b807ef80765806dc80655805cf8054a804c680443803c280,
        0x341802c280244801c78014b800d1800577ffde7ff667fef07fe7a7fe057fd917,
        0xfd1e7fcac7fc3b7fbcb7fb5c7faed7fa807fa137f9a77f93c7f8d27f8687f7ff,
        0x7f7977f7307f6ca7f6647f5ff7f59b7f5377f4d57f4727f4117f3b07f3507f2f,
        0x17f2927f2347f1d67f1797f11d7f0c17f0667f00c7efb27ef597ef007eea87ee,
        0x507edf97eda37ed4d7ecf77eca27ec4e7ebfa7eba77eb547eb017eab07ea5e7e,
        0xa0d7e9bd7e96d7e91e7e8cf7e8807e8327e7e47e7977e74a7e6fe7e6b27e6677,
        0xe61b7e5d17e5877e53d7e4f37e4aa7e4627e4197e3d27e38a7e3437e2fc7e2b6,
        0x7e2707e22a7e1e57e1a07e15c7e1187e0d47e0907e04d7e00a7dfc87df867df4,
        0x47df027dec17de807de407de007ddc07dd807dd417dd027dcc37dc857dc477dc,
        0x097dbcc7db8e7db517db157dad87da9c7da617da257d9ea7d9af7d9747d93a7d,
        0x9007d8c67d88c7d8537d8197d7e17d7a87d7707d7377d7007d6c87d6907d6597,
        0xd6227d5ec7d5b57d57f7d5497d5137d4de7d4a87d4737d43f7d40a7d3d57d3a1,
        0x7d36d7d33a7d3067d2d37d29f7d26d7d23a7d2077d1d57d1a37d1717d13f7d10,
        0xe7d0dd7d0ab7d07b7d04a7d0197cfe97cfb97cf897cf597cf297cefa7cecb7ce,
        0x9c7ce6d7ce3e7ce107cde17cdb37cd857cd587cd2a7ccfd7cccf7cca27cc757c,
        0xc487cc1c7cbef7cbc37cb977cb6b7cb3f7cb147cae87cabd7ca927ca677ca3c7,
        0xca117c9e77c9bc7c9927c9687c93e7c9147c8eb7c8c17c8987c86f7c8467c81d,
        0x7c7f47c7cc7c7a37c77b7c7537c72b7c7037c6db7c6b37c68c7c6657c63d7c61,
        0x67c5ef7c5c87c5a27c57b7c5557c52f7c5087c4e27c4bc7c4977c4717c44c7c4,
        0x267c4017c3dc7c3b77c3927c36d7c3487c3247c2ff7c2db7c2b77c2937c26f7c,
        0x24b7c2277c2047c1e07c1bd7c19a7c1777c1547c1317c10e7c0eb7c0c97c0a67,
        0xc0847c0627c03f7c01d7bffc7bfda7bfb87bf967bf757bf547bf327bf117bef0,
        0x7becf7beae7be8e7be6d7be4c7be2c7be0c7bdeb7bdcb7bdab7bd8b7bd6b7bd4,
        0xc7bd2c7bd0c7bced7bccd7bcae7bc8f7bc707bc517bc327bc137bbf57bbd67bb,
        0xb77bb997bb7b7bb5c7bb3e7bb207bb027bae47bac77baa97ba8b7ba6e7ba507b,
        0xa337ba167b9f97b9dc7b9bf7b9a27b9857b9687b94b7b92f7b9127b8f67b8da7,
        0xb8bd7b8a17b8857b8697b84d7b8327b8167b7fa7b7df7b7c37b7a87b78c7b771,
        0x7b7567b73b7b7207b7057b6ea7b6cf7b6b47b69a7b67f7b6657b64a7b6307b61,
        0x67b5fc7b5e27b5c87b5ae7b5947b57a7b5607b5477b52d7b5147b4fa7b4e17b4,
        0xc87b4ae7b4957b47c7b4637b44a7b4317b4197b4007b3e77b3cf7b3b67b39e7b,
        0x3857b36d7b3557b33d7b3257b30d7b2f57b2dd7b2c57b2ad7b2967b27e7b2667,
        0xb24f7b2387b2207b2097b1f27b1db7b1c37b1ac7b1957b17f7b1687b1517b13a,
        0x7b1247b10d7b0f77b0e07b0ca7b0b47b09d7b0877b0717b05b7b0457b02f7b01,
        0x97b0037afee7afd87afc27afad7af977af827af6c7af577af427af2c7af177af,
        0x027aeed7aed87aec37aeae7ae9a7ae857ae707ae5c7ae477ae337ae1e7ae0a7a,
        0xdf57ade17adcd7adb97ada57ad917ad7d7ad697ad557ad417ad2d7ad197ad067,
        0xacf27acdf7accb7acb87aca47ac917ac7e7ac6b7ac577ac447ac317ac1e7ac0b,
        0x7abf87abe67abd37abc07abad7ab9b7ab887ab767ab637ab517ab3e7ab2c7ab1,
        0xa7ab087aaf57aae37aad17aabf7aaad7aa9b7aa8a7aa787aa667aa547aa437aa,
        0x317aa207aa0e7a9fd7a9eb7a9da7a9c97a9b77a9a67a9957a9847a9737a9627a,
        0x9517a9407a92f7a91f7a90e7a8fd7a8ec7a8dc7a8cb7a8bb7a8aa7a89a7a88a7,
        0xa8797a8697a8597a8497a8387a8287a8187a8087a7f87a7e97a7d97a7c97a7b9,
        0x7a7a97a79a7a78a7a77b7a76b7a75c7a74c7a73d7a72e7a71e7a70f7a7007a6f,
        0x17a6e27a6d37a6c47a6b57a6a67a6977a6887a6797a66b7a65c7a64d7a63f7a6,
        0x307a6227a6137a6057a5f67a5e87a5da7a5cb7a5bd7a5af7a5a17a5937a5857a,
        0x5777a5697a55b7a54d7a53f7a5327a5247a5167a5097a4fb7a4ed7a4e07a4d27,
        0xa4c57a4b87a4aa7a49d7a4907a4837a4757a4687a45b7a44e7a4417a4347a427,
        0x7a41b7a40e7a4017a3f47a3e87a3db7a3ce7a3c27a3b57a3a97a39c7a3907a38,
        0x37a3777a36b7a35f7a3527a3467a33a7a32e7a3227a3167a30a7a2fe7a2f27a2,
        0xe77a2db7a2cf7a2c37a2b87a2ac7a2a17a2957a2897a27e7a2737a2677a25c7a,
        0x2517a2457a23a7a22f7a2247a2197a20e7a2037a1f87a1ed7a1e27a1d77a1cc7,
        0xa1c17a1b77a1ac7a1a17a1977a18c7a1827a1777a16d7a1627a1587a14e7a143,
        0x7a1397a12f7a1257a11b7a1107a1067a0fc7a0f27a0e87a0df7a0d57a0cb7a0c,
        0x17a0b77a0ae7a0a47a09a7a0917a0877a07e7a0747a06b7a0617a0587a04f7a0,
        0x467a03c7a0337a02a7a0217a0187a00f7a00679ffd79ff479feb79fe279fd979,
        0xfd079fc879fbf79fb679fae79fa579f9d79f9479f8c79f8379f7b79f7379f6a7,
        0x9f6279f5a79f5279f4979f4179f3979f3179f2979f2179f1979f1179f0a79f02,
        0x79efa79ef279eeb79ee379edb79ed479ecc79ec579ebd79eb679eaf79ea779ea,
        0x079e9979e9179e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4b79e,
        0x4479e3e79e3779e3079e2a79e2379e1c79e1679e0f79e0979e0379dfc79df679,
        0xdef79de979de379ddd79dd779dd179dca79dc479dbe79db879db379dad79da77,
        0x9da179d9b79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5e,
        0x79d5979d5479d4f79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xd79d1879d1379d0e79d0a79d0579d0079cfc79cf779cf379cee79cea79ce679c,
        0xe179cdd79cd979cd579cd179ccc79cc879cc479cc079cbc79cb879cb479cb179,
        0xcad79ca979ca579ca279c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7579c7279c6f79c6c79c6979c6679c6379c6079c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4879c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 246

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
        checkHeight grid (reachTick 199 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P246
