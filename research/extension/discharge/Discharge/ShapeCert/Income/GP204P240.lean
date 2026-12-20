import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffd83ff383fe383fcc83faf83f8c83f6383f3483eff83ec483e8383e3,
        0xe83df383da383d4e83cf583c9783c3683bd083b6683af983a8883a148399d839,
        0x24838a883829837a883725836a08361a83592835088347e833f183364832d783,
        0x248831b983129830988300882f7782ee682e5482dc382d3282ca182c1082b7f8,
        0x2aee82a5e829ce8293e828af82820827928270582677825eb8255f824d482449,
        0x823bf82336822ae822268219f82118820938200e81f8a81f0681e8481e0281d8,
        0x181d0181c8181c0281b8581b0781a8b81a10819958191b818a281829817b1817,
        0x3b816c48164f815da81567814f3814818140f8139f8132e812bf81250811e281,
        0x175811088109d8103180fc780f5d80ef480e8b80e2480dbc80d5680cf080c8b8,
        0x0c2680bc280b5f80afc80a9a80a39809d88097880918808b98085a807fc8079f,
        0x80742806e68068a8062f805d58057b80521804c88047080418803c0803698031,
        0x3802bd8026880213801be8016a80117800c4800718001f7ffce7ff7c7ff2c7fe,
        0xdc7fe8c7fe3c7fded7fd9f7fd517fd037fcb67fc697fc1d7fbd17fb857fb3a7f,
        0xaef7faa57fa5b7fa117f9c87f97f7f9367f8ee7f8a77f85f7f8187f7d27f78b7,
        0xf7457f7007f6bb7f6767f6317f5ed7f5a97f5667f5227f4df7f49d7f45b7f419,
        0x7f3d77f3967f3557f3147f2d47f2947f2547f2157f1d67f1977f1587f11a7f0d,
        0xc7f09e7f0617f0247efe77efaa7ef6e7ef327eef67eebb7ee807ee457ee0a7ed,
        0xd07ed967ed5c7ed227ece97ecaf7ec777ec3e7ec057ebcd7eb957eb5e7eb267e,
        0xaef7eab87ea817ea4b7ea157e9df7e9a97e9737e93e7e9097e8d47e89f7e86b7,
        0xe8367e8027e7ce7e79b7e7677e7347e7017e6ce7e69c7e6697e6377e6057e5d3,
        0x7e5a27e5707e53f7e50e7e4dd7e4ad7e47c7e44c7e41c7e3ec7e3bc7e38d7e35,
        0xd7e32e7e2ff7e2d17e2a27e2747e2457e2177e1e97e1bc7e18e7e1617e1337e1,
        0x067e0d97e0ad7e0807e0547e0287dffb7dfd07dfa47df787df4d7df227def67d,
        0xecc7dea17de767de4c7de217ddf77ddcd7dda37dd797dd507dd267dcfd7dcd47,
        0xdcab7dc827dc597dc317dc087dbe07dbb87db907db687db407db197daf17daca,
        0x7daa37da7c7da557da2e7da077d9e17d9ba7d9947d96e7d9487d9227d8fc7d8d,
        0x67d8b17d88c7d8667d8417d81c7d7f77d7d37d7ae7d7897d7657d7417d71c7d6,
        0xf87d6d47d6b17d68d7d6697d6467d6237d5ff7d5dc7d5b97d5967d5737d5517d,
        0x52e7d50c7d4e97d4c77d4a57d4837d4617d43f7d41e7d3fc7d3db7d3b97d3987,
        0xd3777d3567d3357d3147d2f37d2d27d2b27d2917d2717d2517d2317d2117d1f1,
        0x7d1d17d1b17d1917d1727d1527d1337d1147d0f57d0d57d0b67d0987d0797d05,
        0xa7d03b7d01d7cfff7cfe07cfc27cfa47cf867cf687cf4a7cf2c7cf0e7cef17ce,
        0xd37ceb67ce987ce7b7ce5e7ce417ce247ce077cdea7cdcd7cdb17cd947cd787c,
        0xd5b7cd3f7cd237cd077ccea7cccf7ccb37cc977cc7b7cc5f7cc447cc287cc0d7,
        0xcbf27cbd67cbbb7cba07cb857cb6a7cb4f7cb347cb1a7caff7cae47caca7caaf,
        0x7ca957ca7b7ca617ca477ca2d7ca137c9f97c9df7c9c57c9ac7c9927c9787c95,
        0xf7c9467c92c7c9137c8fa7c8e17c8c87c8af7c8967c87d7c8657c84c7c8337c8,
        0x1b7c8027c7ea7c7d27c7b97c7a17c7897c7717c7597c7417c7297c7127c6fa7c,
        0x6e27c6cb7c6b37c69c7c6857c66d7c6567c63f7c6287c6117c5fa7c5e37c5cc7,
        0xc5b57c59e7c5887c5717c55b7c5447c52e7c5187c5017c4eb7c4d57c4bf7c4a9,
        0x7c4937c47d7c4677c4517c43c7c4267c4107c3fb7c3e57c3d07c3bb7c3a57c39,
        0x07c37b7c3667c3517c33c7c3277c3127c2fd7c2e87c2d37c2bf7c2aa7c2967c2,
        0x817c26d7c2587c2447c2307c21c7c2077c1f37c1df7c1cb7c1b77c1a47c1907c,
        0x17c7c1687c1557c1417c12e7c11a7c1077c0f37c0e07c0cd7c0ba7c0a67c0937,
        0xc0807c06d7c05a7c0487c0357c0227c00f7bffc7bfea7bfd77bfc57bfb27bfa0,
        0x7bf8e7bf7b7bf697bf577bf457bf337bf207bf0e7befd7beeb7bed97bec77beb,
        0x57bea47be927be807be6f7be5d7be4c7be3a7be297be187be077bdf57bde47bd,
        0xd37bdc27bdb17bda07bd8f7bd7e7bd6e7bd5d7bd4c7bd3b7bd2b7bd1a7bd0a7b,
        0xcf97bce97bcd87bcc87bcb87bca87bc977bc877bc777bc677bc577bc477bc377,
        0xbc277bc187bc087bbf87bbe87bbd97bbc97bbba7bbaa7bb9b7bb8b7bb7c7bb6d,
        0x7bb5d7bb4e7bb3f7bb307bb217bb127bb037baf47bae57bad67bac77bab87baa,
        0xa7ba9b7ba8c7ba7e7ba6f7ba617ba527ba447ba357ba277ba197ba0b7b9fc7b9,
        0xee7b9e07b9d27b9c47b9b67b9a87b99a7b98c7b97e7b9717b9637b9557b9487b,
        0x93a7b92c7b91f7b9117b9047b8f77b8e97b8dc7b8cf7b8c17b8b47b8a77b89a7,
        0xb88d7b8807b8737b8667b8597b84c7b8407b8337b8267b8197b80d7b8007b7f4,
        0x7b7e77b7db7b7ce7b7c27b7b57b7a97b79d7b7917b7847b7787b76c7b7607b75,
        0x47b7487b73c7b7307b7247b7187b70d7b7017b6f57b6ea7b6de7b6d27b6c77b6,
        0xbb7b6b07b6a47b6997b68e7b6827b6777b66c7b6617b6557b64a7b63f7b6347b,
        0x6297b61e7b6137b6087b5fe7b5f37b5e87b5dd7b5d37b5c87b5bd7b5b37b5a87,
        0xb59e7b5937b5897b57f7b5747b56a7b5607b5567b54b7b5417b5377b52d7b523,
        0x7b5197b50f7b5057b4fb7b4f17b4e87b4de7b4d47b4cb7b4c17b4b77b4ae7b4a,
        0x47b49b7b4917b4887b47e7b4757b46c7b4637b4597b4507b4477b43e7b4357b4,
        0x2c7b4237b41a7b4117b4087b3ff7b3f67b3ee7b3e57b3dc7b3d47b3cb7b3c27b,
        0x3ba7b3b17b3a97b3a07b3987b3907b3877b37f7b3777b36f7b3667b35e7b3567,
        0xb34e7b3467b33e7b3367b32e7b3267b31f7b3177b30f7b3077b3007b2f87b2f0,
        0x7b2e97b2e17b2da7b2d27b2cb7b2c47b2bc7b2b57b2ae7b2a67b29f7b2987b29,
        0x17b28a7b2837b27c7b2757b26e7b2677b2607b2597b2537b24c7b2457b23e7b2,
        0x387b2317b22b7b2247b21e7b2177b2117b20a7b2047b1fe7b1f77b1f17b1eb7b,
        0x1e57b1df7b1d97b1d37b1cd7b1c77b1c17b1bb7b1b57b1af7b1a97b1a47b19e7,
        0xb1987b1937b18d7b1887b1827b17d7b1777b1727b16c7b1677b1627b15d7b157,
        0x7b1527b14d7b1487b1437b13e7b1397b1347b12f7b12a7b1257b1217b11c7b11,
        0x77b1127b10e7b1097b1057b1007b0fc7b0f77b0f37b0ee7b0ea7b0e67b0e27b0,
        0xdd7b0d97b0d57b0d17b0cd7b0c97b0c57b0c17b0bd7b0b97b0b57b0b17b0ae7b,
        0x0aa7b0a67b0a37b09f7b09b7b0987b0947b0917b08e7b08a7b0877b0847b0807,
        0xb07d7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b05f7b05c7b05a,
        0x7b0577b0547b0527b04f7b04d7b04a7b0487b0457b0437b0417b03e7b03c7b03,
        0xa7b0387b0367b0337b0317b02f7b02d7b02b7b02a7b0287b0267b0247b0227b0,
        0x217b01f7b01e7b01c7b01a7b0197b0187b0167b0157b0137b0127b0117b0107b,
        0x00f7b00e7b00d7b00b7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83ffe83ff883feb83fd783fbe83f9e83f7883f4b83f1983ee183ea483e6183e1,
        0x983dcb83d7983d2283cc683c6683c0283b9b83b2f83ac083a4e839d983960838,
        0xe583868837e883766836e28365d835d58354d834c383437833ab8331d8328f83,
        0x20083170830e08305082fbf82f2e82e9d82e0b82d7a82ce982c5882bc782b368,
        0x2aa582a1582986828f682867827d98274b826be82631825a5825198248e82404,
        0x8237a822f282269821e28215b820d58205081fcb81f4881ec581e4381dc181d4,
        0x081cc181c4281bc381b4681ac981a4d819d281958818de81865817ed81776816,
        0xff8168a81615815a08152d814ba81448813d781366812f78128781219811ab81,
        0x13e810d28106780ffc80f9280f2880ebf80e5780df080d8980d2380cbd80c588,
        0x0bf480b9080b2d80acb80a6980a08809a880948808e8808898082b807ce80770,
        0x80714806b88065d80602805a78054e804f48049c80443803ec803958033e802e,
        0x8802928023d801e88019480140800ed8009a800487fff67ffa57ff547ff047fe,
        0xb37fe647fe157fdc67fd787fd2a7fcdc7fc8f7fc437fbf77fbab7fb5f7fb147f,
        0xaca7fa807fa367f9ec7f9a37f95b7f9127f8ca7f8837f83c7f7f57f7ae7f7687,
        0xf7237f6dd7f6987f6537f60f7f5cb7f5877f5447f5017f4be7f47c7f43a7f3f8,
        0x7f3b67f3757f3357f2f47f2b47f2747f2347f1f57f1b67f1777f1397f0fb7f0b,
        0xd7f0807f0427f0057efc97ef8c7ef507ef147eed97ee9d7ee627ee277eded7ed,
        0xb37ed797ed3f7ed057eccc7ec937ec5a7ec227ebe97ebb17eb7a7eb427eb0b7e,
        0xad47ea9d7ea667ea307e9fa7e9c47e98e7e9587e9237e8ee7e8b97e8857e8507,
        0xe81c7e7e87e7b57e7817e74e7e71b7e6e87e6b57e6827e6507e61e7e5ec7e5ba,
        0x7e5897e5587e5277e4f67e4c57e4947e4647e4347e4047e3d47e3a57e3757e34,
        0x67e3177e2e87e2b97e28b7e25c7e22e7e2007e1d27e1a57e1777e14a7e11d7e0,
        0xf07e0c37e0967e06a7e03e7e0117dfe67dfba7df8e7df637df377df0c7dee17d,
        0xeb67de8b7de617de367de0c7dde27ddb87dd8e7dd657dd3b7dd127dce87dcbf7,
        0xdc967dc6e7dc457dc1c7dbf47dbcc7dba47db7c7db547db2c7db057dadd7dab6,
        0x7da8f7da687da417da1a7d9f47d9cd7d9a77d9817d95b7d9357d90f7d8e97d8c,
        0x47d89e7d8797d8547d82f7d80a7d7e57d7c07d79c7d7777d7537d72f7d70a7d6,
        0xe67d6c37d69f7d67b7d6587d6347d6117d5ee7d5cb7d5a87d5857d5627d53f7d,
        0x51d7d4fb7d4d87d4b67d4947d4727d4507d42e7d40d7d3eb7d3ca7d3a97d3877,
        0xd3667d3457d3247d3037d2e37d2c27d2a27d2817d2617d2417d2217d2017d1e1,
        0x7d1c17d1a17d1827d1627d1437d1237d1047d0e57d0c67d0a77d0887d0697d04,
        0xb7d02c7d00e7cfef7cfd17cfb37cf957cf777cf597cf3b7cf1d7cf007cee27ce,
        0xc57cea77ce8a7ce6d7ce4f7ce327ce157cdf97cddc7cdbf7cda27cd867cd697c,
        0xd4d7cd317cd157ccf97ccdc7ccc17cca57cc897cc6d7cc527cc367cc1b7cbff7,
        0xcbe47cbc97cbad7cb927cb777cb5d7cb427cb277cb0c7caf27cad77cabd7caa2,
        0x7ca887ca6e7ca547ca3a7ca207ca067c9ec7c9d27c9b87c99f7c9857c96c7c95,
        0x27c9397c9207c9077c8ed7c8d47c8bb7c8a37c88a7c8717c8587c8407c8277c8,
        0x0f7c7f67c7de7c7c67c7ad7c7957c77d7c7657c74d7c7357c71e7c7067c6ee7c,
        0x6d77c6bf7c6a87c6907c6797c6627c64a7c6337c61c7c6057c5ee7c5d77c5c17,
        0xc5aa7c5937c57d7c5667c54f7c5397c5237c50c7c4f67c4e07c4ca7c4b47c49e,
        0x7c4887c4727c45c7c4467c4317c41b7c4067c3f07c3db7c3c57c3b07c39b7c38,
        0x57c3707c35b7c3467c3317c31c7c3077c2f37c2de7c2c97c2b57c2a07c28b7c2,
        0x777c2637c24e7c23a7c2267c2127c1fd7c1e97c1d57c1c17c1ae7c19a7c1867c,
        0x1727c15f7c14b7c1377c1247c1107c0fd7c0ea7c0d67c0c37c0b07c09d7c08a7,
        0xc0777c0647c0517c03e7c02b7c0197c0067bff37bfe17bfce7bfbc7bfa97bf97,
        0x7bf847bf727bf607bf4e7bf3c7bf2a7bf177bf067bef47bee27bed07bebe7bea,
        0xc7be9b7be897be787be667be557be437be327be207be0f7bdfe7bded7bddc7bd,
        0xcb7bdba7bda97bd987bd877bd767bd657bd547bd447bd337bd227bd127bd017b,
        0xcf17bce17bcd07bcc07bcb07bc9f7bc8f7bc7f7bc6f7bc5f7bc4f7bc3f7bc2f7,
        0xbc1f7bc107bc007bbf07bbe17bbd17bbc17bbb27bba27bb937bb847bb747bb65,
        0x7bb567bb477bb377bb287bb197bb0a7bafb7baec7badd7bacf7bac07bab17baa,
        0x27ba947ba857ba767ba687ba597ba4b7ba3d7ba2e7ba207ba127ba037b9f57b9,
        0xe77b9d97b9cb7b9bd7b9af7b9a17b9937b9857b9787b96a7b95c7b94e7b9417b,
        0x9337b9267b9187b90b7b8fd7b8f07b8e37b8d57b8c87b8bb7b8ae7b8a17b8947,
        0xb8867b8797b86d7b8607b8537b8467b8397b82c7b8207b8137b8067b7fa7b7ed,
        0x7b7e17b7d47b7c87b7bc7b7af7b7a37b7977b78a7b77e7b7727b7667b75a7b74,
        0xe7b7427b7367b72a7b71e7b7137b7077b6fb7b6ef7b6e47b6d87b6cd7b6c17b6,
        0xb67b6aa7b69f7b6937b6887b67d7b6717b6667b65b7b6507b6457b63a7b62f7b,
        0x6247b6197b60e7b6037b5f87b5ed7b5e37b5d87b5cd7b5c37b5b87b5ae7b5a37,
        0xb5997b58e7b5847b5797b56f7b5657b55b7b5507b5467b53c7b5327b5287b51e,
        0x7b5147b50a7b5007b4f67b4ed7b4e37b4d97b4cf7b4c67b4bc7b4b27b4a97b49,
        0xf7b4967b48d7b4837b47a7b4707b4677b45e7b4557b44c7b4427b4397b4307b4,
        0x277b41e7b4157b40c7b4047b3fb7b3f27b3e97b3e17b3d87b3cf7b3c77b3be7b,
        0x3b67b3ad7b3a57b39c7b3947b38b7b3837b37b7b3737b36b7b3627b35a7b3527,
        0xb34a7b3427b33a7b3327b32a7b3237b31b7b3137b30b7b3037b2fc7b2f47b2ed,
        0x7b2e57b2de7b2d67b2cf7b2c77b2c07b2b97b2b17b2aa7b2a37b29c7b2947b28,
        0xd7b2867b27f7b2787b2717b26a7b2647b25d7b2567b24f7b2487b2427b23b7b2,
        0x347b22e7b2277b2217b21a7b2147b20e7b2077b2017b1fb7b1f47b1ee7b1e87b,
        0x1e27b1dc7b1d67b1d07b1ca7b1c47b1be7b1b87b1b27b1ac7b1a77b1a17b19b7,
        0xb1967b1907b18a7b1857b17f7b17a7b1757b16f7b16a7b1647b15f7b15a7b155,
        0x7b1507b14b7b1457b1407b13b7b1367b1327b12d7b1287b1237b11e7b1197b11,
        0x57b1107b10c7b1077b1027b0fe7b0f97b0f57b0f17b0ec7b0e87b0e47b0df7b0,
        0xdb7b0d77b0d37b0cf7b0cb7b0c77b0c37b0bf7b0bb7b0b77b0b37b0b07b0ac7b,
        0x0a87b0a47b0a17b09d7b09a7b0967b0937b08f7b08c7b0897b0857b0827b07f7,
        0xb07c7b0787b0757b0727b06f7b06c7b0697b0667b0637b0617b05e7b05b7b058,
        0x7b0567b0537b0507b04e7b04b7b0497b0467b0447b0427b03f7b03d7b03b7b03,
        0x97b0377b0347b0327b0307b02e7b02c7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 240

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
        checkHeight grid (reachTick 204 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P240
