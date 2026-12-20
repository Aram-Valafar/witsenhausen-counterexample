import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ff584fd284f9984f4a84ee684e7084de484d4984c9c84be184b1784a4,
        0x28496184877847848468a8458a844858437c8426f841608405083f3e83e2a83d,
        0x1783c0583af3839e2838d2837c4836b8835ae834a6833a18329d8319d8309f82,
        0xfa382eaa82db482cc182bd082ae2829f78290f82829827468266682588824ad8,
        0x23d5822ff8222c8215b8208d81fc181ef881e3181d6c81caa81bea81b2c81a70,
        0x819b6818ff8184981796816e48163581588814dc814328138a812e48123f8119,
        0xd810fb8105c80fbe80f2280e8880def80d5780cc180c2d80b9a80b0880a78809,
        0xe98095b808cf80844807ba80732806ab80625805a08051d8049b804198039980,
        0x31a8029c80220801a480129800af800377ffbf7ff487fed37fe5e7fdea7fd777,
        0xfd057fc947fc247fbb47fb467fad87fa6b7f9ff7f9947f92a7f8c07f8577f7ef,
        0x7f7887f7217f6bb7f6567f5f27f58e7f52b7f4c97f4677f4067f3a67f3467f2e,
        0x77f2897f22b7f1ce7f1717f1167f0ba7f0607f0067efac7ef537eefb7eea37ee,
        0x4c7edf57ed9f7ed497ecf47ec9f7ec4b7ebf87eba57eb527eb007eaae7ea5d7e,
        0xa0c7e9bc7e96d7e91d7e8cf7e8807e8327e7e57e7987e74b7e6ff7e6b37e6687,
        0xe61d7e5d37e5897e53f7e4f67e4ad7e4647e41c7e3d57e38d7e3467e3007e2ba,
        0x7e2747e22e7e1e97e1a47e1607e11c7e0d87e0957e0527e00f7dfcd7df8b7df4,
        0x97df087dec77de867de457de057ddc67dd867dd477dd087dcc97dc8b7dc4d7dc,
        0x0f7dbd27db957db587db1c7dadf7daa37da687da2c7d9f17d9b67d97b7d9417d,
        0x9077d8cd7d8937d85a7d8217d7e87d7b07d7777d73f7d7077d6d07d6987d6617,
        0xd62a7d5f47d5bd7d5877d5517d51b7d4e67d4b17d47c7d4477d4127d3de7d3aa,
        0x7d3767d3427d30f7d2db7d2a87d2757d2437d2107d1de7d1ac7d17a7d1487d11,
        0x77d0e57d0b47d0837d0537d0227cff27cfc27cf927cf627cf337cf037ced47ce,
        0xa57ce767ce477ce197cdeb7cdbd7cd8f7cd617cd337cd067ccd97ccab7cc7f7c,
        0xc527cc257cbf97cbcc7cba07cb747cb497cb1d7caf27cac67ca9b7ca707ca457,
        0xca1b7c9f07c9c67c99c7c9727c9487c91e7c8f47c8cb7c8a27c8787c84f7c826,
        0x7c7fe7c7d57c7ad7c7847c75c7c7347c70c7c6e47c6bd7c6957c66e7c6477c62,
        0x07c5f97c5d27c5ab7c5857c55e7c5387c5127c4ec7c4c67c4a07c47b7c4557c4,
        0x307c40a7c3e57c3c07c39b7c3767c3527c32d7c3097c2e57c2c07c29c7c2787c,
        0x2557c2317c20d7c1ea7c1c67c1a37c1807c15d7c13a7c1177c0f57c0d27c0b07,
        0xc08d7c06b7c0497c0277c0057bfe37bfc17bfa07bf7e7bf5d7bf3c7bf1a7bef9,
        0x7bed87beb87be977be767be567be357be157bdf57bdd47bdb47bd947bd747bd5,
        0x57bd357bd157bcf67bcd77bcb77bc987bc797bc5a7bc3b7bc1c7bbfe7bbdf7bb,
        0xc17bba27bb847bb667bb477bb297bb0b7baed7bad07bab27ba947ba777ba597b,
        0xa3c7ba1f7ba027b9e47b9c77b9ab7b98e7b9717b9547b9387b91b7b8ff7b8e27,
        0xb8c67b8aa7b88e7b8727b8567b83a7b81f7b8037b7e77b7cc7b7b07b7957b77a,
        0x7b75f7b7437b7287b70d7b6f37b6d87b6bd7b6a27b6887b66d7b6537b6397b61,
        0xe7b6047b5ea7b5d07b5b67b59c7b5827b5697b54f7b5357b51c7b5037b4e97b4,
        0xd07b4b77b49e7b4847b46b7b4537b43a7b4217b4087b3f07b3d77b3be7b3a67b,
        0x38e7b3757b35d7b3457b32d7b3157b2fd7b2e57b2cd7b2b57b29e7b2867b26e7,
        0xb2577b2407b2287b2117b1fa7b1e37b1cb7b1b47b19d7b1877b1707b1597b142,
        0x7b12c7b1157b0ff7b0e87b0d27b0bb7b0a57b08f7b0797b0637b04d7b0377b02,
        0x17b00b7aff57afe07afca7afb47af9f7af897af747af5f7af497af347af1f7af,
        0x0a7aef57aee07aecb7aeb67aea17ae8c7ae787ae637ae4f7ae3a7ae267ae117a,
        0xdfd7ade97add47adc07adac7ad987ad847ad707ad5c7ad487ad357ad217ad0d7,
        0xacf97ace67acd27acbf7acac7ac987ac857ac727ac5f7ac4b7ac387ac257ac12,
        0x7ac007abed7abda7abc77abb47aba27ab8f7ab7d7ab6a7ab587ab457ab337ab2,
        0x17ab0f7aafc7aaea7aad87aac67aab47aaa27aa907aa7f7aa6d7aa5b7aa4a7aa,
        0x387aa267aa157aa037a9f27a9e17a9cf7a9be7a9ad7a99c7a98b7a97a7a9697a,
        0x9587a9477a9367a9257a9147a9047a8f37a8e27a8d27a8c17a8b17a8a07a8907,
        0xa8807a86f7a85f7a84f7a83f7a82f7a81f7a80f7a7ff7a7ef7a7df7a7cf7a7bf,
        0x7a7b07a7a07a7907a7817a7717a7627a7527a7437a7347a7247a7157a7067a6f,
        0x77a6e87a6d97a6ca7a6bb7a6ac7a69d7a68e7a67f7a6707a6627a6537a6457a6,
        0x367a6277a6197a60a7a5fc7a5ee7a5df7a5d17a5c37a5b57a5a77a5997a58b7a,
        0x57d7a56f7a5617a5537a5457a5377a52a7a51c7a50e7a5017a4f37a4e67a4d87,
        0xa4cb7a4bd7a4b07a4a37a4957a4887a47b7a46e7a4617a4547a4477a43a7a42d,
        0x7a4207a4137a4067a3fa7a3ed7a3e07a3d47a3c77a3ba7a3ae7a3a17a3957a38,
        0x97a37c7a3707a3647a3587a34b7a33f7a3337a3277a31b7a30f7a3037a2f77a2,
        0xec7a2e07a2d47a2c87a2bd7a2b17a2a57a29a7a28e7a2837a2787a26c7a2617a,
        0x2557a24a7a23f7a2347a2297a21e7a2127a2077a1fc7a1f27a1e77a1dc7a1d17,
        0xa1c67a1bb7a1b17a1a67a19b7a1917a1867a17c7a1717a1677a15c7a1527a148,
        0x7a13e7a1337a1297a11f7a1157a10b7a1017a0f77a0ed7a0e37a0d97a0cf7a0c,
        0x57a0bc7a0b27a0a87a09f7a0957a08b7a0827a0787a06f7a0667a05c7a0537a0,
        0x4a7a0407a0377a02e7a0257a01c7a0137a00a7a00179ff879fef79fe679fdd79,
        0xfd479fcc79fc379fba79fb279fa979fa179f9879f9079f8779f7f79f7679f6e7,
        0x9f6679f5e79f5579f4d79f4579f3d79f3579f2d79f2579f1d79f1579f0d79f05,
        0x79efe79ef679eee79ee679edf79ed779ed079ec879ec179eb979eb279eab79ea,
        0x379e9c79e9579e8d79e8679e7f79e7879e7179e6a79e6379e5c79e5579e4e79e,
        0x4879e4179e3a79e3379e2d79e2679e1f79e1979e1279e0c79e0579dff79df979,
        0xdf279dec79de679de079dda79dd379dcd79dc779dc179dbb79db579daf79daa7,
        0x9da479d9e79d9879d9379d8d79d8779d8279d7c79d7779d7179d6c79d6679d61,
        0x79d5c79d5679d5179d4c79d4779d4279d3d79d3879d3279d2e79d2979d2479d1,
        0xf79d1a79d1579d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe379cdf79cdb79cd779cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcaf79cab79ca779ca379ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffa84fe384fb684f7284f1884eab84e2a84d9684cf284c3e84b7b84aab849d,
        0x1848eb847fc847068460984506843ff842f4841e6840d683fc583eb383d9f83c,
        0x8d83b7b83a69839598384a8373d8363283529834228331e8321c8311d8302082,
        0xf2682e2e82d3982c4782b5882a6c829828289b827b7826d5825f68251a824408,
        0x236982295821c3820f48202781f5c81e9481dce81d0a81c4981b8a81acd81a13,
        0x8195a818a4817ef8173d8168c815de8153181486813de8133681291811ed8114,
        0xc810ab8100d80f7080ed580e3b80da380d0c80c7680be380b5080abf80a30809,
        0xa28091580889807ff80776806ee80668805e28055e804db8045a803d98035980,
        0x2db8025e801e180166800ec800737fffb7ff837ff0d7fe987fe247fdb07fd3e7,
        0xfccc7fc5b7fbec7fb7d7fb0f7faa17fa357f9c97f95f7f8f47f88b7f8237f7bb,
        0x7f7547f6ee7f6887f6247f5c07f55c7f4fa7f4987f4367f3d67f3767f3177f2b,
        0x87f25a7f1fc7f1a07f1437f0e87f08d7f0327efd97ef7f7ef277eecf7ee777ee,
        0x207edca7ed747ed1e7ecc97ec757ec217ebce7eb7b7eb297ead77ea867ea357e,
        0x9e47e9947e9457e8f67e8a77e8597e80c7e7be7e7727e7257e6d97e68e7e6437,
        0xe5f87e5ae7e5647e51a7e4d17e4897e4407e3f87e3b17e36a7e3237e2dd7e297,
        0x7e2517e20c7e1c77e1827e13e7e0fa7e0b77e0737e0307dfee7dfac7df6a7df2,
        0x87dee77dea67de667de257dde57dda67dd667dd277dce97dcaa7dc6c7dc2e7db,
        0xf17dbb37db767db3a7dafd7dac17da857da4a7da0e7d9d37d9997d95e7d9247d,
        0x8ea7d8b07d8777d83d7d8057d7cc7d7937d75b7d7237d6eb7d6b47d67d7d6467,
        0xd60f7d5d87d5a27d56c7d5367d5017d4cb7d4967d4617d42d7d3f87d3c47d390,
        0x7d35c7d3287d2f57d2c27d28f7d25c7d2297d1f77d1c57d1937d1617d12f7d0f,
        0xe7d0cd7d09c7d06b7d03a7d00a7cfda7cfaa7cf7a7cf4a7cf1b7ceec7cebc7ce,
        0x8d7ce5f7ce307ce027cdd47cda67cd787cd4a7cd1c7ccef7ccc27cc957cc687c,
        0xc3b7cc0f7cbe37cbb67cb8a7cb5f7cb337cb077cadc7cab17ca867ca5b7ca307,
        0xca057c9db7c9b17c9877c95d7c9337c9097c8e07c8b67c88d7c8647c83b7c812,
        0x7c7e97c7c17c7987c7707c7487c7207c6f87c6d17c6a97c6827c65a7c6337c60,
        0xc7c5e57c5bf7c5987c5727c54b7c5257c4ff7c4d97c4b37c48d7c4687c4427c4,
        0x1d7c3f87c3d37c3ae7c3897c3647c3407c31b7c2f77c2d27c2ae7c28a7c2667c,
        0x2437c21f7c1fb7c1d87c1b57c1927c16f7c14c7c1297c1067c0e37c0c17c09e7,
        0xc07c7c05a7c0387c0167bff47bfd27bfb17bf8f7bf6e7bf4c7bf2b7bf0a7bee9,
        0x7bec87bea77be867be667be457be257be057bde47bdc47bda47bd847bd657bd4,
        0x57bd257bd067bce67bcc77bca87bc897bc6a7bc4b7bc2c7bc0d7bbee7bbd07bb,
        0xb17bb937bb757bb567bb387bb1a7bafc7badf7bac17baa37ba867ba687ba4b7b,
        0xa2d7ba107b9f37b9d67b9b97b99c7b97f7b9637b9467b9297b90d7b8f17b8d47,
        0xb8b87b89c7b8807b8647b8487b82c7b8117b7f57b7da7b7be7b7a37b7877b76c,
        0x7b7517b7367b71b7b7007b6e57b6ca7b6b07b6957b67b7b6607b6467b62c7b61,
        0x17b5f77b5dd7b5c37b5a97b58f7b5767b55c7b5427b5297b50f7b4f67b4dd7b4,
        0xc37b4aa7b4917b4787b45f7b4467b42d7b4147b3fc7b3e37b3cb7b3b27b39a7b,
        0x3817b3697b3517b3397b3217b3097b2f17b2d97b2c17b2aa7b2927b27a7b2637,
        0xb24b7b2347b21d7b2057b1ee7b1d77b1c07b1a97b1927b17b7b1647b14e7b137,
        0x7b1207b10a7b0f37b0dd7b0c77b0b07b09a7b0847b06e7b0587b0427b02c7b01,
        0x67b0007afea7afd57afbf7afaa7af947af7f7af697af547af3f7af2a7af147ae,
        0xff7aeea7aed57aec07aeac7ae977ae827ae6d7ae597ae447ae307ae1b7ae077a,
        0xdf37adde7adca7adb67ada27ad8e7ad7a7ad667ad527ad3e7ad2b7ad177ad037,
        0xacf07acdc7acc97acb57aca27ac8f7ac7b7ac687ac557ac427ac2f7ac1c7ac09,
        0x7abf67abe37abd07abbe7abab7ab987ab867ab737ab617ab4f7ab3c7ab2a7ab1,
        0x87ab057aaf37aae17aacf7aabd7aaab7aa997aa887aa767aa647aa527aa417aa,
        0x2f7aa1e7aa0c7a9fb7a9e97a9d87a9c77a9b67a9a47a9937a9827a9717a9607a,
        0x94f7a93e7a92d7a91d7a90c7a8fb7a8eb7a8da7a8c97a8b97a8a97a8987a8887,
        0xa8787a8677a8577a8477a8377a8277a8177a8077a7f77a7e77a7d77a7c77a7b8,
        0x7a7a87a7987a7897a7797a76a7a75a7a74b7a73b7a72c7a71d7a70e7a6fe7a6e,
        0xf7a6e07a6d17a6c27a6b37a6a47a6957a6877a6787a6697a65a7a64c7a63d7a6,
        0x2f7a6207a6127a6037a5f57a5e77a5d87a5ca7a5bc7a5ae7a5a07a5927a5847a,
        0x5767a5687a55a7a54c7a53e7a5307a5237a5157a5077a4fa7a4ec7a4df7a4d17,
        0xa4c47a4b77a4a97a49c7a48f7a4827a4747a4677a45a7a44d7a4407a4337a426,
        0x7a41a7a40d7a4007a3f37a3e77a3da7a3cd7a3c17a3b47a3a87a39b7a38f7a38,
        0x37a3767a36a7a35e7a3527a3457a3397a32d7a3217a3157a3097a2fd7a2f27a2,
        0xe67a2da7a2ce7a2c37a2b77a2ab7a2a07a2947a2897a27d7a2727a2667a25b7a,
        0x2507a2457a2397a22e7a2237a2187a20d7a2027a1f77a1ec7a1e17a1d67a1cc7,
        0xa1c17a1b67a1ab7a1a17a1967a18c7a1817a1777a16c7a1627a1577a14d7a143,
        0x7a1387a12e7a1247a11a7a1107a1067a0fc7a0f27a0e87a0de7a0d47a0ca7a0c,
        0x17a0b77a0ad7a0a37a09a7a0907a0877a07d7a0747a06a7a0617a0587a04e7a0,
        0x457a03c7a0337a0297a0207a0177a00e7a00579ffc79ff379fea79fe279fd979,
        0xfd079fc779fbf79fb679fad79fa579f9c79f9479f8b79f8379f7b79f7279f6a7,
        0x9f6279f5979f5179f4979f4179f3979f3179f2979f2179f1979f1179f0979f01,
        0x79efa79ef279eea79ee379edb79ed379ecc79ec479ebd79eb679eae79ea779ea,
        0x079e9879e9179e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4b79e,
        0x4479e3d79e3779e3079e2979e2379e1c79e1679e0f79e0979e0279dfc79df679,
        0xdef79de979de379ddd79dd679dd079dca79dc479dbe79db879db279dac79da77,
        0x9da179d9b79d9579d9079d8a79d8479d7f79d7979d7479d6e79d6979d6479d5e,
        0x79d5979d5479d4f79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xc79d1879d1379d0e79d0a79d0579d0079cfc79cf779cf379cee79cea79ce679c,
        0xe179cdd79cd979cd579cd079ccc79cc879cc479cc079cbc79cb879cb479cb179,
        0xcad79ca979ca579ca279c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7579c7279c6f79c6c79c6979c6679c6379c6079c5e79c5b,
        0x79c5879c5579c5379c5079c4d79c4b79c4879c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 244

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
        checkHeight grid (reachTick 199 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P244
