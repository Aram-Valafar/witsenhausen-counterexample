import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085feb85fab85f4385eb485e0085d2e85c3a85b2f85a0c858d48578c8563,
        0x9854da85372852048509384f1f84dab84c3784ac384953847e58467b84514843,
        0xb184253840fa83fa683e5683d0b83bc683a868394b83815836e4835b88349183,
        0x36e83251831388302382f1382e0782d0082bfc82afd82a018290a82816827268,
        0x2639825508246b82388822a9821cd820f48201f81f4c81e7c81daf81ce481c1c,
        0x81b5781a95819d4819178185b817a2816ec8163781585814d5814278137b812d,
        0x08122881182810de8103b80f9a80efb80e5e80dc280d2880c9080bf980b6480a,
        0xd080a3e809ad8091e808908080480779806ef80666805df80559804d48045180,
        0x3cf8034d802ce8024f801d180154800d98005f7ffe57ff6d7fef57fe7f7fe0a7,
        0xfd957fd227fcaf7fc3e7fbcd7fb5d7faee7fa807fa137f9a77f93b7f8d17f867,
        0x7f7fe7f7957f72e7f6c77f6617f5fc7f5977f5337f4d07f46e7f40c7f3ab7f34,
        0xb7f2eb7f28c7f22e7f1d07f1737f1167f0ba7f05f7f0047efaa7ef517eef87ee,
        0xa07ee487edf17ed9a7ed447ecee7ec997ec457ebf17eb9d7eb4a7eaf87eaa67e,
        0xa547ea037e9b37e9637e9137e8c47e8757e8277e7da7e78c7e73f7e6f37e6a77,
        0xe65b7e6107e5c67e57b7e5317e4e87e49f7e4567e40e7e3c67e37e7e3377e2f0,
        0x7e2aa7e2647e21e7e1d97e1947e14f7e10b7e0c77e0847e0417dffe7dfbb7df7,
        0x97df377def67deb57de747de337ddf37ddb37dd737dd347dcf57dcb67dc787dc,
        0x3a7dbfc7dbbf7db817db447db087dacb7da8f7da547da187d9dd7d9a27d9677d,
        0x92d7d8f27d8b97d87f7d8457d80c7d7d37d79b7d7627d72a7d6f27d6bb7d6837,
        0xd64c7d6157d5df7d5a87d5727d53c7d5067d4d17d49b7d4667d4317d3fd7d3c8,
        0x7d3947d3607d32c7d2f97d2c67d2927d25f7d22d7d1fa7d1c87d1967d1647d13,
        0x27d1017d0d07d09e7d06e7d03d7d00c7cfdc7cfac7cf7c7cf4c7cf1d7ceed7ce,
        0xbe7ce8f7ce607ce317ce037cdd57cda77cd797cd4b7cd1d7ccf07ccc27cc957c,
        0xc687cc3c7cc0f7cbe37cbb67cb8a7cb5e7cb337cb077cadc7cab07ca857ca5a7,
        0xca2f7ca057c9da7c9b07c9867c95c7c9327c9087c8de7c8b57c88c7c8627c839,
        0x7c8117c7e87c7bf7c7977c76f7c7467c71e7c6f77c6cf7c6a77c6807c6587c63,
        0x17c60a7c5e37c5bc7c5967c56f7c5497c5237c4fc7c4d67c4b07c48b7c4657c4,
        0x407c41a7c3f57c3d07c3ab7c3867c3617c33d7c3187c2f47c2cf7c2ab7c2877c,
        0x2637c23f7c21c7c1f87c1d57c1b17c18e7c16b7c1487c1257c1027c0e07c0bd7,
        0xc09b7c0787c0567c0347c0127bff07bfce7bfad7bf8b7bf6a7bf487bf277bf06,
        0x7bee57bec47bea37be827be627be417be217be007bde07bdc07bda07bd807bd6,
        0x07bd417bd217bd017bce27bcc37bca37bc847bc657bc467bc277bc097bbea7bb,
        0xcb7bbad7bb8e7bb707bb527bb347bb167baf87bada7babc7ba9e7ba817ba637b,
        0xa467ba297ba0b7b9ee7b9d17b9b47b9977b97a7b95e7b9417b9257b9087b8ec7,
        0xb8cf7b8b37b8977b87b7b85f7b8437b8277b80c7b7f07b7d47b7b97b79e7b782,
        0x7b7677b74c7b7317b7167b6fb7b6e07b6c57b6ab7b6907b6757b65b7b6417b62,
        0x67b60c7b5f27b5d87b5be7b5a47b58a7b5707b5577b53d7b5237b50a7b4f17b4,
        0xd77b4be7b4a57b48c7b4737b45a7b4417b4287b40f7b3f67b3de7b3c57b3ad7b,
        0x3947b37c7b3647b34c7b3337b31b7b3037b2eb7b2d47b2bc7b2a47b28c7b2757,
        0xb25d7b2467b22e7b2177b2007b1e97b1d27b1bb7b1a47b18d7b1767b15f7b148,
        0x7b1327b11b7b1047b0ee7b0d77b0c17b0ab7b0957b07e7b0687b0527b03c7b02,
        0x67b0107affb7afe57afcf7afba7afa47af8f7af797af647af4f7af397af247af,
        0x0f7aefa7aee57aed07aebb7aea67ae917ae7d7ae687ae537ae3f7ae2a7ae167a,
        0xe027aded7add97adc57adb17ad9d7ad897ad757ad617ad4d7ad397ad257ad127,
        0xacfe7acea7acd77acc37acb07ac9d7ac897ac767ac637ac507ac3d7ac297ac16,
        0x7ac047abf17abde7abcb7abb87aba67ab937ab817ab6e7ab5c7ab497ab377ab2,
        0x57ab127ab007aaee7aadc7aaca7aab87aaa67aa947aa827aa707aa5f7aa4d7aa,
        0x3b7aa2a7aa187aa077a9f57a9e47a9d37a9c17a9b07a99f7a98e7a97d7a96c7a,
        0x95b7a94a7a9397a9287a9177a9077a8f67a8e57a8d57a8c47a8b47a8a37a8937,
        0xa8837a8727a8627a8527a8427a8327a8227a8127a8027a7f27a7e27a7d27a7c2,
        0x7a7b27a7a37a7937a7847a7747a7657a7557a7467a7367a7277a7187a7097a6f,
        0x97a6ea7a6db7a6cc7a6bd7a6ae7a69f7a6907a6827a6737a6647a6557a6477a6,
        0x387a62a7a61b7a60d7a5fe7a5f07a5e27a5d37a5c57a5b77a5a97a59b7a58d7a,
        0x57f7a5717a5637a5557a5477a5397a52c7a51e7a5107a5037a4f57a4e87a4da7,
        0xa4cd7a4bf7a4b27a4a57a4977a48a7a47d7a4707a4637a4567a4497a43c7a42f,
        0x7a4227a4157a4087a3fb7a3ef7a3e27a3d57a3c97a3bc7a3b07a3a37a3977a38,
        0xa7a37e7a3727a3657a3597a34d7a3417a3357a3297a31d7a3117a3057a2f97a2,
        0xed7a2e17a2d67a2ca7a2be7a2b37a2a77a29b7a2907a2847a2797a26d7a2627a,
        0x2577a24c7a2407a2357a22a7a21f7a2147a2097a1fe7a1f37a1e87a1dd7a1d27,
        0xa1c77a1bd7a1b27a1a77a19d7a1927a1877a17d7a1727a1687a15e7a1537a149,
        0x7a13f7a1347a12a7a1207a1167a10c7a1027a0f87a0ee7a0e47a0da7a0d07a0c,
        0x67a0bd7a0b37a0a97a0a07a0967a08c7a0837a0797a0707a0677a05d7a0547a0,
        0x4b7a0417a0387a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79,
        0xfd579fcc79fc479fbb79fb279faa79fa179f9979f9079f8879f7f79f7779f6f7,
        0x9f6679f5e79f5679f4e79f4679f3e79f3679f2e79f2679f1e79f1679f0e79f06,
        0x79efe79ef679eef79ee779edf79ed879ed079ec979ec179eba79eb279eab79ea,
        0x479e9c79e9579e8e79e8779e8079e7979e7279e6b79e6479e5d79e5679e4f79e,
        0x4879e4179e3a79e3479e2d79e2679e2079e1979e1379e0c79e0679dff79df979,
        0xdf379ded79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa7,
        0x9da479d9e79d9979d9379d8d79d8879d8279d7c79d7779d7179d6c79d6779d61,
        0x79d5c79d5779d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1679d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379cce79cca79cc679cc279cbe79cba79cb679cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5a79c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ff585fcb85f7785efb85e5985d9685cb385bb385a9c8596e8582e856e08558,
        0x785424852b88514984fd684e6384cef84b7b84a088489a8472e845c584460843,
        0x00841a48404e83efc83dae83c6783b24839e7838ae8377b8364c83523833fe83,
        0x2de831c3830ac82f9982e8c82d8282c7d82b7b82a7e829848288f8279d826ae8,
        0x25c4824dc823f8823188223a821608208981fb481ee381e1581d4981c8081bb9,
        0x81af581a3481975818b9817fe8174781691815de8152c8147d813d0813258127,
        0xc811d58112f8108c80fea80f4a80eac80e1080d7580cdc80c4480bae80b1a80a,
        0x87809f580965808d78084a807be80733806aa806228059c80516804928040f80,
        0x38e8030d8028e8021080192801168009b800227ffa97ff317feba7fe447fdcf7,
        0xfd5b7fce87fc767fc057fb957fb267fab77fa4a7f9dd7f9717f9067f89b7f832,
        0x7f7c97f7617f6fa7f6947f62e7f5c97f5657f5027f49f7f43d7f3db7f37b7f31,
        0xb7f2bb7f25d7f1ff7f1a17f1447f0e87f08d7f0327efd77ef7e7ef247eecc7ee,
        0x747ee1c7edc57ed6f7ed197ecc47ec6f7ec1b7ebc77eb747eb217eacf7ea7d7e,
        0xa2c7e9db7e98b7e93b7e8ec7e89d7e84e7e8007e7b37e7667e7197e6cd7e6817,
        0xe6367e5eb7e5a07e5567e50c7e4c37e47a7e4327e3ea7e3a27e35b7e3147e2cd,
        0x7e2877e2417e1fc7e1b67e1727e12d7e0e97e0a67e0627e01f7dfdc7df9a7df5,
        0x87df167ded57de947de537de137ddd37dd937dd547dd157dcd67dc977dc597dc,
        0x1b7dbdd7dba07db637db267daea7daad7da717da367d9fa7d9bf7d9847d94a7d,
        0x90f7d8d57d89c7d8627d8297d7f07d7b77d77f7d7467d70e7d6d77d69f7d6687,
        0xd6317d5fa7d5c37d58d7d5577d5217d4eb7d4b67d4817d44c7d4177d3e27d3ae,
        0x7d37a7d3467d3137d2df7d2ac7d2797d2467d2137d1e17d1af7d17d7d14b7d11,
        0xa7d0e87d0b77d0867d0557d0247cff47cfc47cf947cf647cf347cf057ced67ce,
        0xa67ce777ce497ce1a7cdec7cdbe7cd907cd627cd347cd067ccd97ccac7cc7f7c,
        0xc527cc257cbf97cbcd7cba07cb747cb497cb1d7caf17cac67ca9b7ca707ca457,
        0xca1a7c9ef7c9c57c99b7c9717c9477c91d7c8f37c8ca7c8a07c8777c84e7c825,
        0x7c7fc7c7d47c7ab7c7837c75a7c7327c70a7c6e37c6bb7c6937c66c7c6457c61,
        0xe7c5f77c5d07c5a97c5827c55c7c5367c50f7c4e97c4c37c49e7c4787c4527c4,
        0x2d7c4087c3e27c3bd7c3987c3747c34f7c32a7c3067c2e17c2bd7c2997c2757c,
        0x2517c22e7c20a7c1e67c1c37c1a07c17d7c15a7c1377c1147c0f17c0ce7c0ac7,
        0xc08a7c0677c0457c0237c0017bfdf7bfbe7bf9c7bf7a7bf597bf387bf177bef5,
        0x7bed47beb47be937be727be517be317be117bdf07bdd07bdb07bd907bd707bd5,
        0x07bd317bd117bcf27bcd27bcb37bc947bc757bc567bc377bc187bbf97bbdb7bb,
        0xbc7bb9e7bb7f7bb617bb437bb257bb077bae97bacb7baad7ba907ba727ba557b,
        0xa377ba1a7b9fd7b9e07b9c37b9a67b9897b96c7b94f7b9337b9167b8fa7b8de7,
        0xb8c17b8a57b8897b86d7b8517b8357b81a7b7fe7b7e27b7c77b7ab7b7907b775,
        0x7b7597b73e7b7237b7087b6ed7b6d37b6b87b69d7b6837b6687b64e7b6337b61,
        0x97b5ff7b5e57b5cb7b5b17b5977b57d7b5637b54a7b5307b5177b4fd7b4e47b4,
        0xcb7b4b17b4987b47f7b4667b44d7b4347b41c7b4037b3ea7b3d27b3b97b3a17b,
        0x3887b3707b3587b3407b3277b30f7b2f77b2e07b2c87b2b07b2987b2817b2697,
        0xb2527b23a7b2237b20c7b1f47b1dd7b1c67b1af7b1987b1817b16a7b1547b13d,
        0x7b1267b1107b0f97b0e37b0cc7b0b67b0a07b0897b0737b05d7b0477b0317b01,
        0xb7b0067aff07afda7afc47afaf7af997af847af6e7af597af447af2f7af197af,
        0x047aeef7aeda7aec57aeb17ae9c7ae877ae727ae5e7ae497ae357ae207ae0c7a,
        0xdf77ade37adcf7adbb7ada77ad937ad7f7ad6b7ad577ad437ad2f7ad1b7ad087,
        0xacf47ace17accd7acba7aca67ac937ac807ac6c7ac597ac467ac337ac207ac0d,
        0x7abfa7abe77abd47abc27abaf7ab9c7ab8a7ab777ab657ab527ab407ab2e7ab1,
        0xb7ab097aaf77aae57aad37aac17aaaf7aa9d7aa8b7aa797aa687aa567aa447aa,
        0x337aa217aa107a9fe7a9ed7a9db7a9ca7a9b97a9a87a9977a9857a9747a9637a,
        0x9527a9427a9317a9207a90f7a8fe7a8ee7a8dd7a8cd7a8bc7a8ac7a89b7a88b7,
        0xa87a7a86a7a85a7a84a7a83a7a82a7a81a7a80a7a7fa7a7ea7a7da7a7ca7a7ba,
        0x7a7ab7a79b7a78b7a77c7a76c7a75d7a74d7a73e7a72f7a71f7a7107a7017a6f,
        0x27a6e37a6d47a6c57a6b67a6a77a6987a6897a67a7a66c7a65d7a64e7a6407a6,
        0x317a6227a6147a6067a5f77a5e97a5db7a5cc7a5be7a5b07a5a27a5947a5867a,
        0x5787a56a7a55c7a54e7a5407a5327a5257a5177a5097a4fc7a4ee7a4e17a4d37,
        0xa4c67a4b97a4ab7a49e7a4917a4837a4767a4697a45c7a44f7a4427a4357a428,
        0x7a41b7a40e7a4027a3f57a3e87a3dc7a3cf7a3c27a3b67a3a97a39d7a3917a38,
        0x47a3787a36c7a35f7a3537a3477a33b7a32f7a3237a3177a30b7a2ff7a2f37a2,
        0xe77a2db7a2d07a2c47a2b87a2ad7a2a17a2967a28a7a27f7a2737a2687a25c7a,
        0x2517a2467a23b7a2307a2247a2197a20e7a2037a1f87a1ed7a1e27a1d87a1cd7,
        0xa1c27a1b77a1ad7a1a27a1977a18d7a1827a1787a16d7a1637a1587a14e7a144,
        0x7a13a7a12f7a1257a11b7a1117a1077a0fd7a0f37a0e97a0df7a0d57a0cb7a0c,
        0x27a0b87a0ae7a0a47a09b7a0917a0887a07e7a0757a06b7a0627a0587a04f7a0,
        0x467a03d7a0337a02a7a0217a0187a00f7a00679ffd79ff479feb79fe279fda79,
        0xfd179fc879fbf79fb779fae79fa679f9d79f9579f8c79f8479f7b79f7379f6b7,
        0x9f6279f5a79f5279f4a79f4279f3a79f3279f2a79f2279f1a79f1279f0a79f02,
        0x79efa79ef379eeb79ee379edc79ed479ecd79ec579ebe79eb679eaf79ea779ea,
        0x079e9979e9279e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4b79e,
        0x4579e3e79e3779e3079e2a79e2379e1d79e1679e1079e0979e0379dfc79df679,
        0xdf079de979de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da179d9b79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5f,
        0x79d5979d5479d4f79d4a79d4479d3f79d3a79d3579d3079d2b79d2679d2279d1,
        0xd79d1879d1379d0e79d0a79d0579d0179cfc79cf779cf379cef79cea79ce679c,
        0xe179cdd79cd979cd579cd179ccc79cc879cc479cc079cbc79cb879cb579cb179,
        0xcad79ca979ca579ca279c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7679c7279c6f79c6c79c6979c6679c6379c6179c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4979c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 248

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
        checkHeight grid (reachTick 199 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P248
