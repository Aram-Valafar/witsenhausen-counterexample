import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P231

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000081bfe81bf981bf181be681bd781bc581bb081b9881b7c81b5e81b3c81b1,
        0x881af081ac681a9981a6981a3781a01819ca819908195381914818d38188f818,
        0x4a81802817b98176d81720816d1816808162e815da815858152e814d68147c81,
        0x422813c6813698130b812ac8124d811ec8118b81129810c68106380fff80f9a8,
        0x0f3580ecf80e6a80e0380d9d80d3680cce80c6780bff80b9880b3080ac880a60,
        0x809f78098f80927808bf80857807ef807878071f806b880650805e9805828051,
        0xb804b48044d803e7803818031b802b680251801ec8018780123800bf8005b7ff,
        0xf87ff957ff327fecf7fe6d7fe0c7fdab7fd4a7fce97fc897fc297fbca7fb6b7f,
        0xb0c7faae7fa507f9f37f9967f9397f8dd7f8817f8257f7ca7f7707f7157f6bc7,
        0xf6627f6097f5b07f5587f5007f4a97f4527f3fb7f3a57f34f7f2f97f2a47f24f,
        0x7f1fb7f1a77f1547f1017f0ae7f05b7f0097efb87ef677ef167eec57ee757ee2,
        0x57edd67ed877ed387ecea7ec9c7ec4f7ec017ebb47eb687eb1c7ead07ea857ea,
        0x3a7e9ef7e9a47e95a7e9117e8c77e87e7e8367e7ed7e7a57e75d7e7167e6cf7e,
        0x6887e6427e5fc7e5b67e5707e52b7e4e67e4a27e45d7e4197e3d67e3927e34f7,
        0xe30d7e2ca7e2887e2467e2047e1c37e1827e1417e1017e0c17e0817e0417e002,
        0x7dfc37df847df457df077dec97de8b7de4e7de117ddd47dd977dd5a7dd1e7dce,
        0x27dca77dc6b7dc307dbf57dbba7db807db457db0b7dad27da987da5f7da267d9,
        0xed7d9b47d97c7d9447d90c7d8d47d89d7d8657d82e7d7f87d7c17d78b7d7547d,
        0x71f7d6e97d6b37d67e7d6497d6147d5df7d5ab7d5767d5427d50e7d4db7d4a77,
        0xd4747d4417d40e7d3db7d3a97d3767d3447d3127d2e17d2af7d27e7d24c7d21b,
        0x7d1eb7d1ba7d1897d1597d1297d0f97d0c97d09a7d06a7d03b7d00c7cfdd7cfa,
        0xe7cf807cf517cf237cef57cec77ce997ce6c7ce3f7ce117cde47cdb77cd8b7cd,
        0x5e7cd317cd057ccd97ccad7cc817cc567cc2a7cbff7cbd37cba87cb7d7cb537c,
        0xb287cafe7cad37caa97ca7f7ca557ca2b7ca027c9d87c9af7c9867c95d7c9347,
        0xc90b7c8e27c8ba7c8917c8697c8417c8197c7f17c7ca7c7a27c77b7c7537c72c,
        0x7c7057c6de7c6b77c6917c66a7c6447c61d7c5f77c5d17c5ab7c5857c5607c53,
        0xa7c5157c4ef7c4ca7c4a57c4807c45b7c4377c4127c3ed7c3c97c3a57c3817c3,
        0x5d7c3397c3157c2f17c2ce7c2aa7c2877c2647c2407c21d7c1fb7c1d87c1b57c,
        0x1927c1707c14e7c12b7c1097c0e77c0c57c0a37c0827c0607c03e7c01d7bffc7,
        0xbfda7bfb97bf987bf777bf567bf367bf157bef47bed47beb47be937be737be53,
        0x7be337be137bdf47bdd47bdb47bd957bd767bd567bd377bd187bcf97bcda7bcb,
        0xb7bc9c7bc7e7bc5f7bc417bc227bc047bbe67bbc87bbaa7bb8c7bb6e7bb507bb,
        0x337bb157baf77bada7babd7ba9f7ba827ba657ba487ba2b7ba0e7b9f27b9d57b,
        0x9b97b99c7b9807b9637b9477b92b7b90f7b8f37b8d77b8bb7b89f7b8847b8687,
        0xb84c7b8317b8167b7fa7b7df7b7c47b7a97b78e7b7737b7587b73d7b7237b708,
        0x7b6ee7b6d37b6b97b69e7b6847b66a7b6507b6367b61c7b6027b5e87b5cf7b5b,
        0x57b59b7b5827b5697b54f7b5367b51d7b5047b4ea7b4d17b4b97b4a07b4877b4,
        0x6e7b4557b43d7b4247b40c7b3f37b3db7b3c37b3ab7b3937b37b7b3637b34b7b,
        0x3337b31b7b3037b2ec7b2d47b2bd7b2a57b28e7b2767b25f7b2487b2317b21a7,
        0xb2037b1ec7b1d57b1be7b1a77b1917b17a7b1637b14d7b1377b1207b10a7b0f4,
        0x7b0dd7b0c77b0b17b09b7b0857b06f7b05a7b0447b02e7b0187b0037afed7afd,
        0x87afc27afad7af987af837af6d7af587af437af2e7af197af047aef07aedb7ae,
        0xc67aeb17ae9d7ae887ae747ae5f7ae4b7ae377ae227ae0e7adfa7ade67add27a,
        0xdbe7adaa7ad967ad827ad6f7ad5b7ad477ad347ad207ad0d7acf97ace67acd27,
        0xacbf7acac7ac997ac867ac737ac607ac4d7ac3a7ac277ac147ac017abef7abdc,
        0x7abc97abb77aba47ab927ab807ab6d7ab5b7ab497ab377ab247ab127ab007aae,
        0xe7aadc7aacb7aab97aaa77aa957aa847aa727aa607aa4f7aa3d7aa2c7aa1b7aa,
        0x097a9f87a9e77a9d67a9c57a9b37a9a27a9917a9807a9707a95f7a94e7a93d7a,
        0x92d7a91c7a90b7a8fb7a8ea7a8da7a8c97a8b97a8a97a8987a8887a8787a8687,
        0xa8587a8487a8387a8287a8187a8087a7f87a7e97a7d97a7c97a7ba7a7aa7a79a,
        0x7a78b7a77c7a76c7a75d7a74e7a73e7a72f7a7207a7117a7027a6f37a6e47a6d,
        0x57a6c67a6b77a6a87a6997a68b7a67c7a66d7a65f7a6507a6427a6337a6257a6,
        0x177a6087a5fa7a5ec7a5de7a5cf7a5c17a5b37a5a57a5977a5897a57b7a56e7a,
        0x5607a5527a5447a5377a5297a51b7a50e7a5007a4f37a4e67a4d87a4cb7a4be7,
        0xa4b07a4a37a4967a4897a47c7a46f7a4627a4557a4487a43b7a42e7a4217a415,
        0x7a4087a3fb7a3ef7a3e27a3d57a3c97a3bc7a3b07a3a47a3977a38b7a37f7a37,
        0x37a3667a35a7a34e7a3427a3367a32a7a31e7a3127a3067a2fb7a2ef7a2e37a2,
        0xd77a2cc7a2c07a2b57a2a97a29e7a2927a2877a27b7a2707a2657a25a7a24e7a,
        0x2437a2387a22d7a2227a2177a20c7a2017a1f67a1eb7a1e07a1d67a1cb7a1c07,
        0xa1b67a1ab7a1a07a1967a18b7a1817a1777a16c7a1627a1587a14d7a1437a139,
        0x7a12f7a1257a11b7a1117a1077a0fd7a0f37a0e97a0df7a0d57a0cb7a0c27a0b,
        0x87a0ae7a0a57a09b7a0927a0887a07f7a0757a06c7a0637a0597a0507a0477a0,
        0x3e7a0357a02b7a0227a0197a0107a00779ffe79ff679fed79fe479fdb79fd279,
        0xfca79fc179fb979fb079fa779f9f79f9779f8e79f8679f7d79f7579f6d79f657,
        0x9f5c79f5479f4c79f4479f3c79f3479f2c79f2479f1c79f1479f0d79f0579efd,
        0x79ef579eee79ee679edf79ed779ed079ec879ec179eb979eb279eab79ea379e9,
        0xc79e9579e8e79e8779e7f79e7879e7179e6a79e6479e5d79e5679e4f79e4879e,
        0x4179e3b79e3479e2d79e2779e2079e1a79e1379e0d79e0679e0079dfa79df379,
        0xded79de779de179ddb79dd579dce79dc879dc279dbd79db779db179dab79da57,
        0x9d9f79d9a79d9479d8e79d8979d8379d7e79d7879d7379d6d79d6879d6379d5d,
        0x79d5879d5379d4e79d4879d4379d3e79d3979d3479d2f79d2a79d2679d2179d1,
        0xc79d1779d1279d0e79d0979d0579d0079cfb79cf779cf279cee79cea79ce579c,
        0xe179cdd79cd979cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb179,
        0xcad79ca979ca579ca279c9e79c9b79c9779c9479c9079c8d79c8979c8679c837,
        0x9c7f79c7c79c7979c7679c7379c7079c6d79c6a79c6779c6479c6179c5e79c5b,
        0x79c5979c5679c5379c5179c4e79c4b79c4979c4679c4479c4279c3f79c3d79c3,
        0xb79c3979c3679c3479c3279c3079c2e79c2c79c2a79c2879c2779c2579c2379c,
        0x2179c2079c1e79c1c79c1b79c1979c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x81bff81bfc81bf581beb81bde81bce81bba81ba481b8a81b6d81b4d81b2a81b0,
        0x481adb81aaf81a8181a5081a1c819e6819ad8197181933818f4818b18186d818,
        0x26817de8179381747816f8816a88165781604815af8155981502814a98144f81,
        0x3f4813988133a812dc8127d8121c811bb8115a810f7810948103080fcc80f678,
        0x0f0280e9c80e3680dd080d6980d0280c9a80c3380bcb80b6380afb80a9380a2b,
        0x809c38095b808f38088b80823807bb80753806eb806848061c805b58054e804e,
        0x7804818041a803b48034e802e8802838021e801b980155800f08008d800297ff,
        0xc67ff637ff007fe9e7fe3c7fddb7fd7a7fd197fcb97fc597fbf97fb9a7fb3b7f,
        0xadd7fa7f7fa217f9c47f9677f90b7f8af7f8537f7f87f79d7f7427f6e87f68f7,
        0xf6357f5dd7f5847f52c7f4d47f47d7f4267f3d07f37a7f3247f2cf7f27a7f225,
        0x7f1d17f17d7f12a7f0d77f0847f0327efe17ef8f7ef3e7eeed7ee9d7ee4d7edf,
        0xe7edae7ed607ed117ecc37ec757ec287ebdb7eb8e7eb427eaf67eaaa7ea5f7ea,
        0x147e9ca7e97f7e9357e8ec7e8a37e85a7e8117e7c97e7817e73a7e6f27e6ab7e,
        0x6657e61f7e5d97e5937e54e7e5097e4c47e47f7e43b7e3f77e3b47e3717e32e7,
        0xe2eb7e2a97e2677e2257e1e47e1a37e1627e1217e0e17e0a17e0617e0217dfe2,
        0x7dfa37df657df267dee87deaa7de6c7de2f7ddf27ddb57dd797dd3c7dd007dcc,
        0x47dc897dc4d7dc127dbd77db9d7db627db287daee7dab57da7b7da427da097d9,
        0xd17d9987d9607d9287d8f07d8b87d8817d84a7d8137d7dc7d7a67d7707d7397d,
        0x7047d6ce7d6997d6637d62e7d5fa7d5c57d5917d55c7d5287d4f57d4c17d48e7,
        0xd45a7d4277d3f57d3c27d3907d35d7d32b7d2f97d2c87d2967d2657d2347d203,
        0x7d1d27d1a27d1717d1417d1117d0e17d0b17d0827d0537d0237cff57cfc67cf9,
        0x77cf697cf3a7cf0c7cede7ceb07ce837ce557ce287cdfb7cdce7cda17cd747cd,
        0x487cd1b7ccef7ccc37cc977cc6b7cc407cc147cbe97cbbe7cb937cb687cb3d7c,
        0xb137cae87cabe7ca947ca6a7ca407ca167c9ed7c9c47c99a7c9717c9487c91f7,
        0xc8f77c8ce7c8a67c87d7c8557c82d7c8057c7dd7c7b67c78e7c7677c7407c718,
        0x7c6f17c6cb7c6a47c67d7c6577c6307c60a7c5e47c5be7c5987c5737c54d7c52,
        0x77c5027c4dd7c4b87c4937c46e7c4497c4247c4007c3db7c3b77c3937c36f7c3,
        0x4b7c3277c3037c2df7c2bc7c2997c2757c2527c22f7c20c7c1e97c1c67c1a47c,
        0x1817c15f7c13c7c11a7c0f87c0d67c0b47c0927c0717c04f7c02e7c00c7bfeb7,
        0xbfca7bfa97bf887bf677bf467bf257bf057bee47bec47bea47be837be637be43,
        0x7be237be047bde47bdc47bda57bd857bd667bd477bd277bd087bce97bccb7bca,
        0xc7bc8d7bc6f7bc507bc327bc137bbf57bbd77bbb97bb9b7bb7d7bb5f7bb417bb,
        0x247bb067bae97bacb7baae7ba917ba747ba577ba3a7ba1d7ba007b9e37b9c77b,
        0x9aa7b98e7b9717b9557b9397b91d7b9017b8e57b8c97b8ad7b8917b8767b85a7,
        0xb83f7b8237b8087b7ed7b7d27b7b67b79b7b7807b7667b74b7b7307b7157b6fb,
        0x7b6e07b6c67b6ac7b6917b6777b65d7b6437b6297b60f7b5f57b5dc7b5c27b5a,
        0x87b58f7b5757b55c7b5437b5297b5107b4f77b4de7b4c57b4ac7b4937b47a7b4,
        0x627b4497b4317b4187b4007b3e77b3cf7b3b77b39f7b3877b36f7b3577b33f7b,
        0x3277b30f7b2f87b2e07b2c87b2b17b2997b2827b26b7b2547b23c7b2257b20e7,
        0xb1f77b1e07b1ca7b1b37b19c7b1857b16f7b1587b1427b12b7b1157b0ff7b0e8,
        0x7b0d27b0bc7b0a67b0907b07a7b0647b04f7b0397b0237b00e7aff87afe37afc,
        0xd7afb87afa27af8d7af787af637af4e7af397af247af0f7aefa7aee57aed07ae,
        0xbc7aea77ae937ae7e7ae6a7ae557ae417ae2d7ae187ae047adf07addc7adc87a,
        0xdb47ada07ad8c7ad787ad657ad517ad3d7ad2a7ad167ad037acef7acdc7acc97,
        0xacb67aca27ac8f7ac7c7ac697ac567ac437ac307ac1e7ac0b7abf87abe57abd3,
        0x7abc07abae7ab9b7ab897ab767ab647ab527ab407ab2e7ab1b7ab097aaf77aae,
        0x57aad47aac27aab07aa9e7aa8c7aa7b7aa697aa587aa467aa357aa237aa127aa,
        0x017a9ef7a9de7a9cd7a9bc7a9ab7a99a7a9897a9787a9677a9567a9467a9357a,
        0x9247a9147a9037a8f27a8e27a8d27a8c17a8b17a8a17a8907a8807a8707a8607,
        0xa8507a8407a8307a8207a8107a8007a7f07a7e17a7d17a7c17a7b27a7a27a793,
        0x7a7837a7747a7657a7557a7467a7377a7287a7187a7097a6fa7a6eb7a6dc7a6c,
        0xd7a6be7a6b07a6a17a6927a6837a6757a6667a6587a6497a63b7a62c7a61e7a6,
        0x0f7a6017a5f37a5e57a5d77a5c87a5ba7a5ac7a59e7a5907a5827a5757a5677a,
        0x5597a54b7a53e7a5307a5227a5157a5077a4fa7a4ec7a4df7a4d17a4c47a4b77,
        0xa4aa7a49c7a48f7a4827a4757a4687a45b7a44e7a4417a4357a4287a41b7a40e,
        0x7a4027a3f57a3e87a3dc7a3cf7a3c37a3b67a3aa7a39e7a3917a3857a3797a36,
        0xc7a3607a3547a3487a33c7a3307a3247a3187a30c7a3017a2f57a2e97a2dd7a2,
        0xd27a2c67a2ba7a2af7a2a37a2987a28d7a2817a2767a26a7a25f7a2547a2497a,
        0x23e7a2337a2277a21c7a2117a2077a1fc7a1f17a1e67a1db7a1d07a1c67a1bb7,
        0xa1b07a1a67a19b7a1917a1867a17c7a1717a1677a15d7a1527a1487a13e7a134,
        0x7a12a7a1207a1167a10c7a1027a0f87a0ee7a0e47a0da7a0d07a0c77a0bd7a0b,
        0x37a0aa7a0a07a0967a08d7a0837a07a7a0717a0677a05e7a0557a04b7a0427a0,
        0x397a0307a0277a01e7a0157a00c7a00379ffa79ff179fe879fe079fd779fce79,
        0xfc579fbd79fb479fac79fa379f9b79f9279f8a79f8279f7979f7179f6979f607,
        0x9f5879f5079f4879f4079f3879f3079f2879f2079f1879f1179f0979f0179ef9,
        0x79ef279eea79ee279edb79ed379ecc79ec479ebd79eb679eae79ea779ea079e9,
        0x879e9179e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4c79e4579e,
        0x3e79e3779e3179e2a79e2479e1d79e1679e1079e0a79e0379dfd79df779df079,
        0xdea79de479dde79dd879dd279dcb79dc579dbf79dba79db479dae79da879da27,
        0x9d9c79d9779d9179d8c79d8679d8079d7b79d7579d7079d6b79d6579d6079d5b,
        0x79d5579d5079d4b79d4679d4179d3c79d3779d3279d2d79d2879d2379d1e79d1,
        0xa79d1579d1079d0b79d0779d0279cfe79cf979cf579cf079cec79ce879ce379c,
        0xdf79cdb79cd779cd279cce79cca79cc679cc279cbe79cba79cb679cb379caf79,
        0xcab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8879c8479c817,
        0x9c7e79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5d79c5a,
        0x79c5779c5479c5279c4f79c4d79c4a79c4879c4579c4379c4179c3e79c3c79c3,
        0xa79c3879c3579c3379c3179c2f79c2d79c2b79c2979c2779c2679c2479c2279c,
        0x2079c1f79c1d79c1c79c1a79c1979c1779c1679c1479c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0379c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 231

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
        checkHeight grid (reachTick 199 231) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 231 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 231 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P231
