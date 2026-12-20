import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P230

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000817ff817fa817f3817e9817dc817cd817bb817a68178e81773817568173,
        0x781715816f0816c98169f816738164581614815e1815ac815758153c81501814,
        0xc4814858144481401813bd813778132f812e68129c8125081203811b48116481,
        0x113810c18106e8101a80fc480f6e80f1780ebf80e6780e0d80db380d5880cfd8,
        0x0ca180c4480be780b8a80b2c80ace80a6f80a10809b180951808f28089280832,
        0x807d18077180710806b08064f805ee8058e8052d804cc8046c8040b803ab8034,
        0xb802ea8028a8022a801ca8016b8010b800ac8004c7ffee7ff8f7ff307fed27fe,
        0x747fe167fdb97fd5b7fcfe7fca27fc457fbe97fb8d7fb327fad67fa7c7fa217f,
        0x9c77f96d7f9137f8ba7f8607f8087f7af7f7577f7007f6a87f6517f5fb7f5a47,
        0xf54e7f4f97f4a37f44e7f3fa7f3a57f3517f2fe7f2ab7f2587f2057f1b37f161,
        0x7f1107f0be7f06e7f01d7efcd7ef7d7ef2e7eedf7ee907ee417edf37eda57ed5,
        0x87ed0b7ecbe7ec727ec267ebda7eb8e7eb437eaf97eaae7ea647ea1a7e9d17e9,
        0x887e93f7e8f67e8ae7e8667e81e7e7d77e7907e7497e7037e6bd7e6777e6327e,
        0x5ed7e5a87e5637e51f7e4db7e4977e4547e4117e3ce7e38b7e3497e3077e2c57,
        0xe2847e2437e2027e1c17e1817e1417e1017e0c17e0827e0437e0047dfc67df88,
        0x7df4a7df0c7dece7de917de547de187dddb7dd9f7dd637dd277dcec7dcb17dc7,
        0x67dc3b7dc007dbc67db8c7db527db197dadf7daa67da6d7da357d9fc7d9c47d9,
        0x8c7d9547d91d7d8e57d8ae7d8777d8407d80a7d7d47d79e7d7687d7327d6fd7d,
        0x6c77d6927d65e7d6297d5f47d5c07d58c7d5587d5257d4f17d4be7d48b7d4587,
        0xd4257d3f37d3c17d38f7d35d7d32b7d2f97d2c87d2977d2667d2357d2047d1d4,
        0x7d1a47d1737d1437d1147d0e47d0b57d0857d0567d0277cff97cfca7cf9c7cf6,
        0xd7cf3f7cf117cee47ceb67ce897ce5b7ce2e7ce017cdd47cda87cd7b7cd4f7cd,
        0x237ccf77cccb7cc9f7cc747cc487cc1d7cbf27cbc77cb9c7cb717cb477cb1c7c,
        0xaf27cac87ca9e7ca747ca4b7ca217c9f87c9ce7c9a57c97c7c9537c92b7c9027,
        0xc8da7c8b17c8897c8617c8397c8117c7ea7c7c27c79b7c7747c74c7c7257c6ff,
        0x7c6d87c6b17c68b7c6647c63e7c6187c5f27c5cc7c5a67c5817c55b7c5367c51,
        0x07c4eb7c4c67c4a17c47c7c4587c4337c40f7c3ea7c3c67c3a27c37e7c35a7c3,
        0x367c3137c2ef7c2cc7c2a87c2857c2627c23f7c21c7c1f97c1d67c1b47c1917c,
        0x16f7c14d7c12b7c1097c0e77c0c57c0a37c0817c0607c03e7c01d7bffc7bfdb7,
        0xbfba7bf997bf787bf577bf367bf167bef57bed57beb57be957be757be557be35,
        0x7be157bdf57bdd67bdb67bd977bd787bd587bd397bd1a7bcfb7bcdc7bcbe7bc9,
        0xf7bc807bc627bc447bc257bc077bbe97bbcb7bbad7bb8f7bb717bb547bb367bb,
        0x197bafb7bade7bac07baa37ba867ba697ba4c7ba2f7ba137b9f67b9d97b9bd7b,
        0x9a07b9847b9687b94c7b92f7b9137b8f77b8dc7b8c07b8a47b8887b86d7b8517,
        0xb8367b81b7b8007b7e47b7c97b7ae7b7937b7787b75e7b7437b7287b70e7b6f3,
        0x7b6d97b6bf7b6a47b68a7b6707b6567b63c7b6227b6087b5ee7b5d57b5bb7b5a,
        0x27b5887b56f7b5557b53c7b5237b50a7b4f17b4d87b4bf7b4a67b48d7b4757b4,
        0x5c7b4447b42b7b4137b3fa7b3e27b3ca7b3b27b39a7b3827b36a7b3527b33a7b,
        0x3227b30a7b2f37b2db7b2c47b2ac7b2957b27e7b2667b24f7b2387b2217b20a7,
        0xb1f37b1dc7b1c67b1af7b1987b1827b16b7b1557b13e7b1287b1127b0fb7b0e5,
        0x7b0cf7b0b97b0a37b08d7b0777b0617b04c7b0367b0207b00b7aff57afe07afc,
        0xa7afb57afa07af8b7af757af607af4b7af367af217af0c7aef87aee37aece7ae,
        0xba7aea57ae907ae7c7ae687ae537ae3f7ae2b7ae167ae027adee7adda7adc67a,
        0xdb27ad9e7ad8b7ad777ad637ad507ad3c7ad287ad157ad027acee7acdb7acc87,
        0xacb47aca17ac8e7ac7b7ac687ac557ac427ac2f7ac1d7ac0a7abf77abe57abd2,
        0x7abbf7abad7ab9b7ab887ab767ab647ab517ab3f7ab2d7ab1b7ab097aaf77aae,
        0x57aad37aac17aab07aa9e7aa8c7aa7b7aa697aa587aa467aa357aa237aa127aa,
        0x017a9ef7a9de7a9cd7a9bc7a9ab7a99a7a9897a9787a9677a9577a9467a9357a,
        0x9257a9147a9037a8f37a8e27a8d27a8c27a8b17a8a17a8917a8817a8717a8617,
        0xa8507a8407a8317a8217a8117a8017a7f17a7e27a7d27a7c27a7b37a7a37a794,
        0x7a7847a7757a7657a7567a7477a7387a7297a7197a70a7a6fb7a6ec7a6dd7a6c,
        0xe7a6c07a6b17a6a27a6937a6857a6767a6677a6597a64a7a63c7a62e7a61f7a6,
        0x117a6037a5f47a5e67a5d87a5ca7a5bc7a5ae7a5a07a5927a5847a5767a5687a,
        0x55b7a54d7a53f7a5317a5247a5167a5097a4fb7a4ee7a4e17a4d37a4c67a4b97,
        0xa4ab7a49e7a4917a4847a4777a46a7a45d7a4507a4437a4367a42a7a41d7a410,
        0x7a4037a3f77a3ea7a3de7a3d17a3c57a3b87a3ac7a39f7a3937a3877a37b7a36,
        0xe7a3627a3567a34a7a33e7a3327a3267a31a7a30e7a3037a2f77a2eb7a2df7a2,
        0xd47a2c87a2bd7a2b17a2a67a29a7a28f7a2837a2787a26d7a2617a2567a24b7a,
        0x2407a2357a22a7a21f7a2147a2097a1fe7a1f37a1e87a1dd7a1d37a1c87a1bd7,
        0xa1b37a1a87a19d7a1937a1887a17e7a1747a1697a15f7a1557a14a7a1407a136,
        0x7a12c7a1227a1187a10e7a1047a0fa7a0f07a0e67a0dc7a0d37a0c97a0bf7a0b,
        0x67a0ac7a0a27a0997a08f7a0867a07c7a0737a06a7a0607a0577a04e7a0457a0,
        0x3b7a0327a0297a0207a0177a00e7a00579ffc79ff479feb79fe279fd979fd179,
        0xfc879fbf79fb779fae79fa679f9d79f9579f8c79f8479f7c79f7379f6b79f637,
        0x9f5b79f5379f4a79f4279f3a79f3279f2a79f2379f1b79f1379f0b79f0379efc,
        0x79ef479eec79ee579edd79ed679ece79ec779ebf79eb879eb179ea979ea279e9,
        0xb79e9479e8c79e8579e7e79e7779e7079e6979e6279e5b79e5579e4e79e4779e,
        0x4079e3a79e3379e2c79e2679e1f79e1979e1279e0c79e0579dff79df979df279,
        0xdec79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa79da47,
        0x9d9f79d9979d9379d8e79d8879d8279d7d79d7779d7279d6d79d6779d6279d5d,
        0x79d5779d5279d4d79d4879d4379d3e79d3979d3479d2f79d2a79d2579d2079d1,
        0xb79d1779d1279d0d79d0979d0479cff79cfb79cf679cf279cee79ce979ce579c,
        0xe179cdc79cd879cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcad79ca979ca579ca179c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7679c7279c6f79c6c79c6979c6679c6479c6179c5e79c5b,
        0x79c5879c5679c5379c5079c4e79c4b79c4979c4679c4479c4279c3f79c3d79c3,
        0xb79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2779c2579c2379c,
        0x2179c2079c1e79c1c79c1b79c1979c1879c1679c1579c1479c1279c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x817ff817fc817f7817ee817e3817d5817c4817b08179a8178181765817478172,
        0x681702816dc816b4816898165c8162c815fb815c781591815588151e814e2814,
        0xa48146481422813df8139a813538130b812c18127681229811db8118c8113c81,
        0x0ea810978104480fef80f9980f4380eeb80e9380e3a80de080d8580d2a80ccf8,
        0x0c7280c1680bb880b5b80afd80a9e80a3f809e08098180921808c18086180801,
        0x807a180740806e08067f8061f805be8055d804fd8049c8043b803db8037b8031,
        0xa802ba8025a801fa8019a8013b800db8007c8001d7ffbe7ff5f7ff017fea37fe,
        0x457fde77fd8a7fd2d7fcd07fc737fc177fbbb7fb5f7fb047faa97fa4e7f9f47f,
        0x9997f9407f8e67f88d7f8347f7db7f7837f72b7f6d47f67d7f6267f5cf7f5797,
        0xf5237f4ce7f4797f4247f3cf7f37b7f3277f2d47f2817f22e7f1dc7f18a7f138,
        0x7f0e77f0967f0457eff57efa57ef557ef067eeb77ee687ee1a7edcc7ed7f7ed3,
        0x17ece47ec987ec4c7ec007ebb47eb697eb1e7ead37ea897ea3f7e9f57e9ac7e9,
        0x637e91a7e8d27e88a7e8427e7fb7e7b37e76d7e7267e6e07e69a7e6547e60f7e,
        0x5ca7e5857e5417e4fd7e4b97e4757e4327e3ef7e3ac7e36a7e3287e2e67e2a47,
        0xe2637e2227e1e17e1a17e1617e1217e0e17e0a27e0637e0247dfe57dfa77df69,
        0x7df2b7deed7deb07de737de367ddf97ddbd7dd817dd457dd097dcce7dc937dc5,
        0x87dc1e7dbe37dba97db6f7db357dafc7dac37da8a7da517da187d9e07d9a87d9,
        0x707d9387d9017d8ca7d8937d85c7d8257d7ef7d7b97d7837d74d7d7177d6e27d,
        0x6ad7d6787d6437d60f7d5da7d5a67d5727d53f7d50b7d4d87d4a47d4727d43f7,
        0xd40c7d3da7d3a87d3767d3447d3127d2e17d2af7d27e7d24d7d21d7d1ec7d1bc,
        0x7d18b7d15b7d12c7d0fc7d0cc7d09d7d06e7d03f7d0107cfe17cfb37cf857cf5,
        0x67cf287cefa7cecd7ce9f7ce727ce457ce187cdeb7cdbe7cd927cd657cd397cd,
        0x0d7cce17ccb57cc897cc5e7cc337cc077cbdc7cbb17cb877cb5c7cb327cb077c,
        0xadd7cab37ca897ca5f7ca367ca0c7c9e37c9ba7c9917c9687c93f7c9167c8ee7,
        0xc8c57c89d7c8757c84d7c8257c7fe7c7d67c7ae7c7877c7607c7397c7127c6eb,
        0x7c6c47c69e7c6777c6517c62b7c6057c5df7c5b97c5937c56e7c5487c5237c4f,
        0xe7c4d97c4b47c48f7c46a7c4457c4217c3fc7c3d87c3b47c3907c36c7c3487c3,
        0x247c3017c2dd7c2ba7c2977c2737c2507c22d7c20b7c1e87c1c57c1a37c1807c,
        0x15e7c13c7c11a7c0f87c0d67c0b47c0927c0717c04f7c02e7c00c7bfeb7bfca7,
        0xbfa97bf887bf677bf477bf267bf067bee57bec57bea57be857be657be457be25,
        0x7be057bde67bdc67bda77bd877bd687bd497bd2a7bd0b7bcec7bccd7bcae7bc9,
        0x07bc717bc537bc347bc167bbf87bbda7bbbc7bb9e7bb807bb627bb457bb277bb,
        0x0a7baec7bacf7bab27ba957ba787ba5b7ba3e7ba217ba047b9e87b9cb7b9af7b,
        0x9927b9767b95a7b93e7b9217b9057b8ea7b8ce7b8b27b8967b87b7b85f7b8447,
        0xb8287b80d7b7f27b7d77b7bc7b7a17b7867b76b7b7507b7367b71b7b7017b6e6,
        0x7b6cc7b6b17b6977b67d7b6637b6497b62f7b6157b5fb7b5e27b5c87b5ae7b59,
        0x57b57c7b5627b5497b5307b5177b4fd7b4e47b4cb7b4b37b49a7b4817b4687b4,
        0x507b4377b41f7b4067b3ee7b3d67b3be7b3a67b38e7b3767b35e7b3467b32e7b,
        0x3167b2ff7b2e77b2d07b2b87b2a17b2897b2727b25b7b2447b22d7b2167b1ff7,
        0xb1e87b1d17b1ba7b1a47b18d7b1767b1607b1497b1337b11d7b1067b0f07b0da,
        0x7b0c47b0ae7b0987b0827b06c7b0567b0417b02b7b0167b0007afea7afd57afc,
        0x07afaa7af957af807af6b7af567af417af2c7af177af027aeed7aed97aec47ae,
        0xaf7ae9b7ae867ae727ae5d7ae497ae357ae217ae0c7adf87ade47add07adbc7a,
        0xda87ad957ad817ad6d7ad597ad467ad327ad1f7ad0b7acf87ace57acd17acbe7,
        0xacab7ac987ac857ac727ac5f7ac4c7ac397ac267ac137ac017abee7abdb7abc9,
        0x7abb67aba47ab917ab7f7ab6d7ab5a7ab487ab367ab247ab127ab007aaee7aad,
        0xc7aaca7aab97aaa77aa957aa837aa727aa607aa4f7aa3d7aa2c7aa1b7aa097a9,
        0xf87a9e77a9d67a9c57a9b47a9a37a9927a9817a9707a95f7a94e7a93e7a92d7a,
        0x91c7a90c7a8fb7a8eb7a8da7a8ca7a8ba7a8a97a8997a8897a8797a8697a8587,
        0xa8487a8397a8297a8197a8097a7f97a7e97a7da7a7ca7a7ba7a7ab7a79b7a78c,
        0x7a77d7a76d7a75e7a74f7a73f7a7307a7217a7127a7037a6f47a6e57a6d67a6c,
        0x77a6b87a6a97a69b7a68c7a67d7a66f7a6607a6527a6437a6357a6267a6187a6,
        0x0a7a5fb7a5ed7a5df7a5d17a5c37a5b57a5a77a5997a58b7a57d7a56f7a5617a,
        0x5547a5467a5387a52b7a51d7a5107a5027a4f57a4e77a4da7a4cd7a4bf7a4b27,
        0xa4a57a4987a48b7a47d7a4707a4637a4577a44a7a43d7a4307a4237a4167a40a,
        0x7a3fd7a3f07a3e47a3d77a3cb7a3be7a3b27a3a67a3997a38d7a3817a3757a36,
        0x87a35c7a3507a3447a3387a32c7a3207a3147a3097a2fd7a2f17a2e57a2da7a2,
        0xce7a2c27a2b77a2ab7a2a07a2947a2897a27e7a2727a2677a25c7a2517a2457a,
        0x23a7a22f7a2247a2197a20e7a2037a1f87a1ee7a1e37a1d87a1cd7a1c37a1b87,
        0xa1ad7a1a37a1987a18e7a1837a1797a16e7a1647a15a7a1507a1457a13b7a131,
        0x7a1277a11d7a1137a1097a0ff7a0f57a0eb7a0e17a0d77a0ce7a0c47a0ba7a0b,
        0x17a0a77a09e7a0947a08b7a0817a0787a06e7a0657a05c7a0527a0497a0407a0,
        0x377a02e7a0257a01c7a0137a00a7a00179ff879fef79fe679fde79fd579fcc79,
        0xfc479fbb79fb279faa79fa179f9979f9079f8879f8079f7779f6f79f6779f5f7,
        0x9f5779f4e79f4679f3e79f3679f2e79f2779f1f79f1779f0f79f0779eff79ef8,
        0x79ef079ee879ee179ed979ed279eca79ec379ebc79eb479ead79ea679e9e79e9,
        0x779e9079e8979e8279e7b79e7479e6d79e6679e5f79e5879e5179e4a79e4479e,
        0x3d79e3679e3079e2979e2279e1c79e1579e0f79e0979e0279dfc79df679def79,
        0xde979de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da779da17,
        0x9d9c79d9679d9079d8b79d8579d8079d7a79d7579d6f79d6a79d6579d5f79d5a,
        0x79d5579d5079d4a79d4579d4079d3b79d3679d3179d2c79d2779d2379d1e79d1,
        0x979d1479d1079d0b79d0679d0279cfd79cf979cf479cf079ceb79ce779ce379c,
        0xdf79cda79cd679cd279cce79cca79cc679cc279cbe79cba79cb679cb279cae79,
        0xcab79ca779ca379ca079c9c79c9879c9579c9179c8e79c8b79c8779c8479c817,
        0x9c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c79c5a,
        0x79c5779c5479c5279c4f79c4d79c4a79c4879c4579c4379c4079c3e79c3c79c3,
        0xa79c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2679c2479c2279c,
        0x2079c1f79c1d79c1c79c1a79c1979c1779c1679c1479c1379c1279c1179c0f79,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0379c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 230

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
        checkHeight grid (reachTick 199 230) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 230 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 230 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P230
