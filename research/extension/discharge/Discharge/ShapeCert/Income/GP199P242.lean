import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847f8847de847b48477a8472f846d78466e845f884575844e68444a843a,
        0x5842f68423d8417c840b583fe683f1383e3a83d5c83c7c83b9883ab2839c9838,
        0xdf837f4837088361c8352f83443833578326c831818309982fb082ec982de482,
        0xd0082c1f82b3e82a5f82983828a8827cf826f882623825518247f823b1822e48,
        0x2219821508208a81fc581f0281e4181d8281cc681c0b81b5281a9b819e681932,
        0x81881817d18172381677815cd815248147d813d78133481292811f181152810b,
        0x58101980f7e80ee680e4e80db880d2380c9080bfe80b6e80adf80a51809c4809,
        0x39808af808268079e80718806928060e8058b8050980489804098038a8030d80,
        0x290802158019a80121800a8800317ffba7ff457fed07fe5c7fde97fd777fd067,
        0xfc967fc277fbb87fb4a7fade7fa717fa067f99c7f9327f8c97f8617f7f97f793,
        0x7f72d7f6c77f6637f5ff7f59c7f5397f4d77f4767f4167f3b67f3577f2f87f29,
        0xa7f23d7f1e07f1847f1297f0ce7f0737f0197efc07ef687ef107eeb87ee617ee,
        0x0b7edb57ed5f7ed0a7ecb67ec627ec0f7ebbc7eb697eb187eac67ea757ea257e,
        0x9d57e9857e9367e8e87e8997e84c7e7fe7e7b17e7657e7197e6cd7e6827e6377,
        0xe5ed7e5a37e55a7e5107e4c87e47f7e4377e3f07e3a87e3627e31b7e2d57e28f,
        0x7e24a7e2057e1c07e17c7e1387e0f47e0b17e06e7e02b7dfe97dfa77df657df2,
        0x47dee37dea27de627de227dde27dda27dd637dd247dce67dca77dc697dc2c7db,
        0xee7dbb17db747db387dafc7dac07da847da487da0d7d9d27d9987d95d7d9237d,
        0x8e97d8b07d8777d83d7d8057d7cc7d7947d75c7d7247d6ec7d6b57d67e7d6477,
        0xd6107d5da7d5a37d56d7d5387d5027d4cd7d4987d4637d42e7d3fa7d3c67d392,
        0x7d35e7d32b7d2f77d2c47d2917d25e7d22c7d1fa7d1c87d1967d1647d1327d10,
        0x17d0d07d09f7d06e7d03e7d00d7cfdd7cfad7cf7e7cf4e7cf1f7ceef7cec07ce,
        0x917ce637ce347ce067cdd87cdaa7cd7c7cd4e7cd217ccf47ccc67cc997cc6d7c,
        0xc407cc147cbe77cbbb7cb8f7cb637cb387cb0c7cae17cab67ca8b7ca607ca357,
        0xca0b7c9e07c9b67c98c7c9627c9387c90e7c8e57c8bc7c8927c8697c8407c818,
        0x7c7ef7c7c67c79e7c7767c74e7c7267c6fe7c6d67c6af7c6877c6607c6397c61,
        0x27c5eb7c5c57c59e7c5777c5517c52b7c5057c4df7c4b97c4937c46e7c4487c4,
        0x237c3fe7c3d97c3b47c38f7c36a7c3467c3217c2fd7c2d97c2b57c2917c26d7c,
        0x2497c2257c2027c1df7c1bb7c1987c1757c1527c12f7c10c7c0ea7c0c77c0a57,
        0xc0837c0607c03e7c01c7bffb7bfd97bfb77bf967bf747bf537bf327bf117bef0,
        0x7becf7beae7be8d7be6d7be4c7be2c7be0b7bdeb7bdcb7bdab7bd8b7bd6b7bd4,
        0xc7bd2c7bd0d7bced7bcce7bcaf7bc8f7bc707bc517bc337bc147bbf57bbd77bb,
        0xb87bb9a7bb7c7bb5d7bb3f7bb217bb037bae57bac87baaa7ba8c7ba6f7ba527b,
        0xa347ba177b9fa7b9dd7b9c07b9a37b9867b96a7b94d7b9307b9147b8f87b8db7,
        0xb8bf7b8a37b8877b86b7b84f7b8337b8187b7fc7b7e07b7c57b7aa7b78e7b773,
        0x7b7587b73d7b7227b7077b6ec7b6d17b6b77b69c7b6827b6677b64d7b6327b61,
        0x87b5fe7b5e47b5ca7b5b07b5967b57c7b5637b5497b5307b5167b4fd7b4e37b4,
        0xca7b4b17b4987b47f7b4667b44d7b4347b41b7b4037b3ea7b3d17b3b97b3a17b,
        0x3887b3707b3587b3407b3287b3107b2f87b2e07b2c87b2b07b2997b2817b26a7,
        0xb2527b23b7b2237b20c7b1f57b1de7b1c77b1b07b1997b1827b16b7b1547b13e,
        0x7b1277b1107b0fa7b0e47b0cd7b0b77b0a17b08b7b0747b05e7b0487b0327b01,
        0xd7b0077aff17afdb7afc67afb07af9b7af857af707af5b7af457af307af1b7af,
        0x067aef17aedc7aec77aeb27ae9d7ae897ae747ae5f7ae4b7ae367ae227ae0d7a,
        0xdf97ade57add17adbd7ada87ad947ad807ad6c7ad597ad457ad317ad1d7ad0a7,
        0xacf67ace37accf7acbc7aca87ac957ac827ac6e7ac5b7ac487ac357ac227ac0f,
        0x7abfc7abea7abd77abc47abb17ab9f7ab8c7ab7a7ab677ab557ab427ab307ab1,
        0xe7ab0c7aaf97aae77aad57aac37aab17aaa07aa8e7aa7c7aa6a7aa587aa477aa,
        0x357aa247aa127aa017a9ef7a9de7a9cd7a9bc7a9aa7a9997a9887a9777a9667a,
        0x9557a9447a9337a9237a9127a9017a8f17a8e07a8cf7a8bf7a8ae7a89e7a88e7,
        0xa87d7a86d7a85d7a84d7a83d7a82c7a81c7a80c7a7fd7a7ed7a7dd7a7cd7a7bd,
        0x7a7ae7a79e7a78e7a77f7a76f7a7607a7507a7417a7327a7227a7137a7047a6f,
        0x57a6e67a6d77a6c87a6b97a6aa7a69b7a68c7a67d7a66f7a6607a6517a6437a6,
        0x347a6267a6177a6097a5fa7a5ec7a5de7a5cf7a5c17a5b37a5a57a5977a5897a,
        0x57b7a56d7a55f7a5517a5437a5367a5287a51a7a50d7a4ff7a4f17a4e47a4d77,
        0xa4c97a4bc7a4ae7a4a17a4947a4877a4797a46c7a45f7a4527a4457a4387a42b,
        0x7a41f7a4127a4057a3f87a3eb7a3df7a3d27a3c67a3b97a3ad7a3a07a3947a38,
        0x77a37b7a36f7a3637a3567a34a7a33e7a3327a3267a31a7a30e7a3027a2f67a2,
        0xea7a2df7a2d37a2c77a2bc7a2b07a2a47a2997a28d7a2827a2767a26b7a2607a,
        0x2547a2497a23e7a2337a2287a21d7a2117a2067a1fb7a1f17a1e67a1db7a1d07,
        0xa1c57a1ba7a1b07a1a57a19a7a1907a1857a17b7a1707a1667a15c7a1517a147,
        0x7a13d7a1327a1287a11e7a1147a10a7a1007a0f67a0ec7a0e27a0d87a0ce7a0c,
        0x57a0bb7a0b17a0a77a09e7a0947a08b7a0817a0787a06e7a0657a05c7a0527a0,
        0x497a0407a0367a02d7a0247a01b7a0127a0097a00079ff779fee79fe579fdd79,
        0xfd479fcb79fc279fba79fb179fa879fa079f9779f8f79f8779f7e79f7679f6d7,
        0x9f6579f5d79f5579f4d79f4479f3c79f3479f2c79f2479f1c79f1579f0d79f05,
        0x79efd79ef579eee79ee679ede79ed779ecf79ec879ec079eb979eb179eaa79ea,
        0x379e9c79e9479e8d79e8679e7f79e7879e7179e6a79e6379e5c79e5579e4e79e,
        0x4779e4079e3a79e3379e2c79e2679e1f79e1979e1279e0c79e0579dff79df879,
        0xdf279dec79de679ddf79dd979dd379dcd79dc779dc179dbb79db579daf79da97,
        0x9da379d9e79d9879d9279d8d79d8779d8179d7c79d7679d7179d6b79d6679d61,
        0x79d5b79d5679d5179d4c79d4779d4179d3c79d3779d3279d2d79d2879d2479d1,
        0xf79d1a79d1579d1079d0c79d0779d0279cfe79cf979cf579cf079cec79ce879c,
        0xe379cdf79cdb79cd779cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcaf79cab79ca779ca379ca079c9c79c9879c9579c9179c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fc847eb847c9847978475484703846a284633845b68452d84497843f78434,
        0xd84299841dc841188404d83f7c83ea583dca83ceb83c0983b2483a3c83953838,
        0x698377d83691835a4834b8833cc832e0831f68310c8302382f3c82e5682d7182,
        0xc8e82bad82ace829f0829148283b827638268d825b9824e782417823498227e8,
        0x21b4820ec8202781f6381ea181de181d2381c6881bae81af681a408198b818d9,
        0x818288177a816cd8162181578814d08142a81385812e281241811a1811038106,
        0x680fcb80f3280e9980e0380d6d80cd980c4780bb680b2680a9780a0a8097e808,
        0xf38086a807e28075b806d580650805cc8054a804c980449803c98034b802ce80,
        0x252801d78015d800e48006c7fff57ff7f7ff0a7fe967fe237fdb07fd3f7fcce7,
        0xfc5e7fbef7fb817fb147faa77fa3c7f9d17f9677f8fd7f8957f82d7f7c67f75f,
        0x7f6fa7f6957f6317f5cd7f56a7f5087f4a77f4467f3e67f3867f3277f2c97f26,
        0xb7f20e7f1b27f1567f0fb7f0a07f0467efed7ef947ef3b7eee47ee8c7ee367ed,
        0xdf7ed8a7ed357ece07ec8c7ec387ebe57eb937eb407eaef7ea9e7ea4d7e9fd7e,
        0x9ad7e95e7e90f7e8c07e8727e8257e7d87e78b7e73f7e6f37e6a87e65d7e6127,
        0xe5c87e57e7e5357e4ec7e4a37e45b7e4137e3cc7e3857e33e7e2f87e2b27e26c,
        0x7e2277e1e27e19e7e15a7e1167e0d27e08f7e04c7e00a7dfc87df867df447df0,
        0x37dec27de827de417de027ddc27dd837dd447dd057dcc77dc887dc4b7dc0d7db,
        0xd07db937db567db1a7dade7daa27da667da2b7d9f07d9b57d97b7d9407d9067d,
        0x8cd7d8937d85a7d8217d7e87d7b07d7787d7407d7087d6d07d6997d6627d62b7,
        0xd5f57d5be7d5887d5537d51d7d4e87d4b27d47d7d4497d4147d3e07d3ac7d378,
        0x7d3447d3117d2de7d2ab7d2787d2457d2137d1e17d1af7d17d7d14b7d11a7d0e,
        0x97d0b87d0877d0567d0267cff57cfc57cf957cf667cf367cf077ced87cea97ce,
        0x7a7ce4b7ce1d7cdef7cdc17cd937cd657cd387cd0a7ccdd7ccb07cc837cc567c,
        0xc2a7cbfd7cbd17cba57cb797cb4e7cb227caf77cacb7caa07ca757ca4a7ca207,
        0xc9f57c9cb7c9a17c9777c94d7c9237c8fa7c8d07c8a77c87e7c8557c82c7c803,
        0x7c7db7c7b27c78a7c7627c73a7c7127c6ea7c6c37c69b7c6747c64d7c6267c5f,
        0xf7c5d87c5b17c58b7c5647c53e7c5187c4f27c4cc7c4a67c4817c45b7c4367c4,
        0x117c3eb7c3c67c3a17c37d7c3587c3347c30f7c2eb7c2c77c2a37c27f7c25b7c,
        0x2377c2147c1f07c1cd7c1aa7c1867c1637c1417c11e7c0fb7c0d97c0b67c0947,
        0xc0727c04f7c02d7c00c7bfea7bfc87bfa67bf857bf647bf427bf217bf007bedf,
        0x7bebe7be9e7be7d7be5c7be3c7be1c7bdfb7bddb7bdbb7bd9b7bd7b7bd5b7bd3,
        0xc7bd1c7bcfd7bcdd7bcbe7bc9f7bc807bc617bc427bc237bc057bbe67bbc77bb,
        0xa97bb8b7bb6c7bb4e7bb307bb127baf47bad77bab97ba9b7ba7e7ba607ba437b,
        0xa267ba087b9eb7b9ce7b9b17b9957b9787b95b7b93f7b9227b9067b8e97b8cd7,
        0xb8b17b8957b8797b85d7b8417b8257b80a7b7ee7b7d37b7b77b79c7b7817b765,
        0x7b74a7b72f7b7147b6fa7b6df7b6c47b6a97b68f7b6747b65a7b6407b6257b60,
        0xb7b5f17b5d77b5bd7b5a37b5897b5707b5567b53c7b5237b5097b4f07b4d77b4,
        0xbe7b4a47b48b7b4727b4597b4417b4287b40f7b3f67b3de7b3c57b3ad7b3947b,
        0x37c7b3647b34c7b3347b31c7b3047b2ec7b2d47b2bc7b2a47b28d7b2757b25e7,
        0xb2467b22f7b2187b2007b1e97b1d27b1bb7b1a47b18d7b1767b1607b1497b132,
        0x7b11c7b1057b0ef7b0d87b0c27b0ac7b0967b07f7b0697b0537b03d7b0277b01,
        0x27affc7afe67afd17afbb7afa57af907af7b7af657af507af3b7af267af107ae,
        0xfb7aee67aed17aebd7aea87ae937ae7e7ae6a7ae557ae417ae2c7ae187ae037a,
        0xdef7addb7adc77adb27ad9e7ad8a7ad767ad637ad4f7ad3b7ad277ad137ad007,
        0xacec7acd97acc57acb27ac9f7ac8b7ac787ac657ac527ac3f7ac2c7ac197ac06,
        0x7abf37abe07abcd7abbb7aba87ab957ab837ab707ab5e7ab4c7ab397ab277ab1,
        0x57ab037aaf07aade7aacc7aaba7aaa87aa977aa857aa737aa617aa507aa3e7aa,
        0x2c7aa1b7aa097a9f87a9e77a9d57a9c47a9b37a9a27a9917a9807a96f7a95e7a,
        0x94d7a93c7a92b7a91a7a9097a8f97a8e87a8d87a8c77a8b77a8a67a8967a8857,
        0xa8757a8657a8557a8457a8357a8247a8147a8057a7f57a7e57a7d57a7c57a7b5,
        0x7a7a67a7967a7877a7777a7687a7587a7497a7397a72a7a71b7a70c7a6fc7a6e,
        0xd7a6de7a6cf7a6c07a6b17a6a27a6947a6857a6767a6677a6597a64a7a63b7a6,
        0x2d7a61e7a6107a6027a5f37a5e57a5d77a5c87a5ba7a5ac7a59e7a5907a5827a,
        0x5747a5667a5587a54a7a53d7a52f7a5217a5137a5067a4f87a4eb7a4dd7a4d07,
        0xa4c27a4b57a4a87a49a7a48d7a4807a4737a4667a4597a44c7a43f7a4327a425,
        0x7a4187a40b7a3ff7a3f27a3e57a3d97a3cc7a3bf7a3b37a3a67a39a7a38e7a38,
        0x17a3757a3697a35c7a3507a3447a3387a32c7a3207a3147a3087a2fc7a2f07a2,
        0xe57a2d97a2cd7a2c17a2b67a2aa7a29f7a2937a2887a27c7a2717a2657a25a7a,
        0x24f7a2447a2387a22d7a2227a2177a20c7a2017a1f67a1eb7a1e07a1d57a1cb7,
        0xa1c07a1b57a1aa7a1a07a1957a18b7a1807a1767a16b7a1617a1567a14c7a142,
        0x7a1387a12d7a1237a1197a10f7a1057a0fb7a0f17a0e77a0dd7a0d37a0ca7a0c,
        0x07a0b67a0ac7a0a37a0997a08f7a0867a07c7a0737a06a7a0607a0577a04e7a0,
        0x447a03b7a0327a0297a0207a0177a00e7a00579ffc79ff379fea79fe179fd879,
        0xfcf79fc779fbe79fb579fad79fa479f9c79f9379f8b79f8279f7a79f7279f697,
        0x9f6179f5979f5179f4979f4079f3879f3079f2879f2079f1979f1179f0979f01,
        0x79ef979ef279eea79ee279edb79ed379ecc79ec479ebd79eb579eae79ea679e9,
        0xf79e9879e9179e8a79e8279e7b79e7479e6d79e6679e5f79e5879e5179e4b79e,
        0x4479e3d79e3679e3079e2979e2279e1c79e1579e0f79e0879e0279dfc79df579,
        0xdef79de979de279ddc79dd679dd079dca79dc479dbe79db879db279dac79da67,
        0x9da179d9b79d9579d8f79d8a79d8479d7f79d7979d7479d6e79d6979d6379d5e,
        0x79d5979d5479d4e79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xc79d1879d1379d0e79d0979d0579d0079cfc79cf779cf379cee79cea79ce579c,
        0xe179cdd79cd979cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcad79ca979ca579ca279c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5e79c5b,
        0x79c5879c5579c5379c5079c4d79c4b79c4879c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 242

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
        checkHeight grid (reachTick 199 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P242
