import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P234

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000827fd827f6827e9827d7827c0827a5827848275e8273482705826d28269,
        0xb8265f8261e825da8259282546824f7824a48244d823f48239782338822d5822,
        0x70822098219f82133820c48205481fe281f6f81ef981e8381e0a81d9181d1681,
        0xc9a81c1e81ba081b2281aa381a23819a381923818a1818208179e8171d8169b8,
        0x1618815968151481492814108138e8130c8128b8120a81189811088108881008,
        0x80f8880f0980e8a80e0c80d8e80d1080c9380c1780b9b80b2080aa580a2b809b,
        0x180938808bf80847807d080759806e38066d805f880584805108049d8042a803,
        0xb880347802d680266801f68018880119800ac8003f7ffd27ff667fefb7fe917f,
        0xe277fdbd7fd557fcec7fc857fc1e7fbb77fb527faec7fa887fa247f9c07f95d7,
        0xf8fb7f8997f8387f7d77f7777f7177f6b87f65a7f5fc7f59e7f5417f4e57f489,
        0x7f42e7f3d37f3787f31e7f2c57f26c7f2147f1bc7f1647f10d7f0b77f0617f00,
        0xc7efb67ef627ef0e7eeba7ee677ee147edc27ed707ed1e7eccd7ec7d7ec2c7eb,
        0xdd7eb8d7eb3e7eaf07eaa27ea547ea077e9ba7e96d7e9217e8d57e88a7e83f7e,
        0x7f47e7aa7e7607e7177e6ce7e6857e63c7e5f47e5ad7e5657e51e7e4d87e4917,
        0xe44b7e4067e3c17e37c7e3377e2f37e2af7e26b7e2287e1e57e1a27e1607e11e,
        0x7e0dc7e09a7e0597e0187dfd87df987df587df187ded87de997de5b7de1c7ddd,
        0xe7dda07dd627dd257dce87dcab7dc6e7dc327dbf67dbba7db7e7db437db087da,
        0xcd7da937da587da1e7d9e57d9ab7d9727d9397d9007d8c77d88f7d8577d81f7d,
        0x7e77d7b07d7797d7427d70b7d6d57d69e7d6687d6327d5fd7d5c77d5927d55d7,
        0xd5297d4f47d4c07d48c7d4587d4247d3f17d3bd7d38a7d3577d3257d2f27d2c0,
        0x7d28e7d25c7d22a7d1f97d1c77d1967d1657d1347d1047d0d37d0a37d0737d04,
        0x37d0147cfe47cfb57cf867cf577cf287cef97cecb7ce9d7ce6f7ce417ce137cd,
        0xe57cdb87cd8b7cd5d7cd317cd047ccd77ccab7cc7e7cc527cc267cbfb7cbcf7c,
        0xba37cb787cb4d7cb227caf77cacc7caa27ca777ca4d7ca237c9f97c9cf7c9a57,
        0xc97c7c9527c9297c9007c8d77c8ae7c8857c85d7c8347c80c7c7e47c7bc7c794,
        0x7c76c7c7457c71d7c6f67c6cf7c6a77c6817c65a7c6337c60c7c5e67c5c07c59,
        0xa7c5737c54e7c5287c5027c4dc7c4b77c4927c46d7c4477c4227c3fe7c3d97c3,
        0xb47c3907c36c7c3477c3237c2ff7c2db7c2b77c2947c2707c24d7c2297c2067c,
        0x1e37c1c07c19d7c17b7c1587c1357c1137c0f17c0ce7c0ac7c08a7c0687c0467,
        0xc0257c0037bfe27bfc07bf9f7bf7e7bf5d7bf3c7bf1b7befa7bed97beb97be98,
        0x7be787be587be387be187bdf87bdd87bdb87bd987bd797bd597bd3a7bd1a7bcf,
        0xb7bcdc7bcbd7bc9e7bc7f7bc607bc427bc237bc057bbe67bbc87bbaa7bb8c7bb,
        0x6e7bb507bb327bb147baf77bad97babb7ba9e7ba817ba637ba467ba297ba0c7b,
        0x9ef7b9d37b9b67b9997b97d7b9607b9447b9277b90b7b8ef7b8d37b8b77b89b7,
        0xb87f7b8637b8487b82c7b8117b7f57b7da7b7bf7b7a47b7887b76d7b7527b738,
        0x7b71d7b7027b6e77b6cd7b6b27b6987b67e7b6637b6497b62f7b6157b5fb7b5e,
        0x17b5c77b5ad7b5947b57a7b5617b5477b52e7b5147b4fb7b4e27b4c97b4b07b4,
        0x977b47e7b4657b44c7b4347b41b7b4037b3ea7b3d27b3b97b3a17b3897b3717b,
        0x3597b3417b3297b3117b2f97b2e17b2ca7b2b27b29b7b2837b26c7b2547b23d7,
        0xb2267b20f7b1f87b1e17b1ca7b1b37b19c7b1857b16f7b1587b1417b12b7b114,
        0x7b0fe7b0e87b0d27b0bb7b0a57b08f7b0797b0637b04d7b0377b0227b00c7aff,
        0x67afe17afcb7afb67afa07af8b7af767af617af4b7af367af217af0c7aef77ae,
        0xe27aece7aeb97aea47ae8f7ae7b7ae667ae527ae3d7ae297ae157ae017adec7a,
        0xdd87adc47adb07ad9c7ad887ad747ad617ad4d7ad397ad267ad127acfe7aceb7,
        0xacd87acc47acb17ac9e7ac8a7ac777ac647ac517ac3e7ac2b7ac187ac067abf3,
        0x7abe07abcd7abbb7aba87ab967ab837ab717ab5e7ab4c7ab3a7ab287ab167ab0,
        0x37aaf17aadf7aacd7aabc7aaaa7aa987aa867aa757aa637aa517aa407aa2e7aa,
        0x1d7aa0b7a9fa7a9e97a9d87a9c67a9b57a9a47a9937a9827a9717a9607a94f7a,
        0x93f7a92e7a91d7a90c7a8fc7a8eb7a8db7a8ca7a8ba7a8aa7a8997a8897a8797,
        0xa8687a8587a8487a8387a8287a8187a8087a7f97a7e97a7d97a7c97a7ba7a7aa,
        0x7a79a7a78b7a77b7a76c7a75d7a74d7a73e7a72f7a71f7a7107a7017a6f27a6e,
        0x37a6d47a6c57a6b67a6a77a6997a68a7a67b7a66c7a65e7a64f7a6417a6327a6,
        0x247a6157a6077a5f97a5ea7a5dc7a5ce7a5c07a5b27a5a47a5967a5887a57a7a,
        0x56c7a55e7a5507a5427a5357a5277a5197a50c7a4fe7a4f17a4e37a4d67a4c97,
        0xa4bb7a4ae7a4a17a4947a4867a4797a46c7a45f7a4527a4457a4387a42c7a41f,
        0x7a4127a4057a3f97a3ec7a3df7a3d37a3c67a3ba7a3ad7a3a17a3947a3887a37,
        0xc7a3707a3637a3577a34b7a33f7a3337a3277a31b7a30f7a3037a2f77a2ec7a2,
        0xe07a2d47a2c97a2bd7a2b17a2a67a29a7a28f7a2837a2787a26d7a2617a2567a,
        0x24b7a2407a2357a2297a21e7a2137a2087a1fd7a1f27a1e87a1dd7a1d27a1c77,
        0xa1bd7a1b27a1a77a19d7a1927a1887a17d7a1737a1687a15e7a1547a1497a13f,
        0x7a1357a12b7a1217a1177a10d7a1037a0f97a0ef7a0e57a0db7a0d17a0c77a0b,
        0xe7a0b47a0aa7a0a17a0977a08e7a0847a07b7a0717a0687a05e7a0557a04c7a0,
        0x437a0397a0307a0277a01e7a0157a00c7a00379ffa79ff179fe979fe079fd779,
        0xfce79fc679fbd79fb479fac79fa379f9b79f9279f8a79f8179f7979f7179f697,
        0x9f6079f5879f5079f4879f4079f3879f3079f2879f2079f1879f1079f0879f01,
        0x79ef979ef179eea79ee279eda79ed379ecb79ec479ebc79eb579eae79ea679e9,
        0xf79e9879e9179e8979e8279e7b79e7479e6d79e6679e5f79e5879e5279e4b79e,
        0x4479e3d79e3779e3079e2979e2379e1c79e1679e0f79e0979e0279dfc79df679,
        0xdef79de979de379ddd79dd779dd179dca79dc479dbe79db979db379dad79da77,
        0x9da179d9b79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5f,
        0x79d5a79d5479d4f79d4a79d4579d4079d3b79d3679d3179d2c79d2779d2279d1,
        0xd79d1879d1479d0f79d0a79d0679d0179cfd79cf879cf479cef79ceb79ce679c,
        0xe279cde79cda79cd579cd179ccd79cc979cc579cc179cbd79cb979cb579cb179,
        0xcae79caa79ca679ca279c9f79c9b79c9879c9479c9179c8d79c8a79c8679c837,
        0x9c8079c7d79c7979c7679c7379c7079c6d79c6a79c6779c6479c6179c5e79c5c,
        0x79c5979c5679c5479c5179c4e79c4c79c4979c4779c4479c4279c4079c3d79c3,
        0xb79c3979c3779c3579c3279c3079c2e79c2c79c2a79c2979c2779c2579c2379c,
        0x2179c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x827ff827fa827ef827e0827cc827b28279482771827498271d826ec826b68267,
        0xc8263e825fc825b68256c8251e824cd8247882420823c58236782306822a2822,
        0x3c821d482169820fb8208c8201b81fa881f3481ebe81e4681dcd81d5381cd881,
        0xc5c81bdf81b6181ae281a63819e381963818e281861817df8175d816db816598,
        0x15d781555814d381451813cf8134d812cb8124a811c981148810c88104880fc8,
        0x80f4880ec980e4b80dcc80d4f80cd280c5580bd980b5d80ae280a67809ed8097,
        0x4808fb808838080b807948071d806a880632805bd80549804d680463803f1803,
        0x7f8030e8029e8022e801bf80150800e280075800087ff9c7ff317fec67fe5c7f,
        0xdf27fd897fd207fcb87fc517fbea7fb847fb1f7faba7fa567f9f27f98f7f92c7,
        0xf8ca7f8687f8077f7a77f7477f6e87f6897f62b7f5cd7f5707f5137f4b77f45b,
        0x7f4007f3a57f34b7f2f27f2987f2407f1e87f1907f1397f0e27f08c7f0367efe,
        0x17ef8c7ef387eee47ee907ee3d7edeb7ed997ed477ecf67eca57ec547ec047eb,
        0xb57eb667eb177eac97ea7b7ea2d7e9e07e9937e9477e8fb7e8af7e8647e8197e,
        0x7cf7e7857e73b7e6f27e6a97e6617e6187e5d07e5897e5427e4fb7e4b47e46e7,
        0xe4297e3e37e39e7e3597e3157e2d17e28d7e2497e2067e1c37e1817e13f7e0fd,
        0x7e0bb7e07a7e0397dff87dfb87df777df387def87deb97de7a7de3b7ddfd7ddb,
        0xf7dd817dd437dd067dcc97dc8c7dc507dc147dbd87db9c7db617db257daea7da,
        0xb07da757da3b7da017d9c87d98e7d9557d91c7d8e47d8ab7d8737d83b7d8037d,
        0x7cc7d7947d75d7d7267d6f07d6b97d6837d64d7d6187d5e27d5ad7d5787d5437,
        0xd50e7d4da7d4a67d4727d43e7d40a7d3d77d3a47d3717d33e7d30b7d2d97d2a7,
        0x7d2757d2437d2117d1e07d1af7d17e7d14d7d11c7d0ec7d0bb7d08b7d05b7d02,
        0xb7cffc7cfcc7cf9d7cf6e7cf3f7cf117cee27ceb47ce867ce587ce2a7cdfc7cd,
        0xce7cda17cd747cd477cd1a7cced7ccc17cc957cc687cc3c7cc107cbe57cbb97c,
        0xb8e7cb627cb377cb0c7cae27cab77ca8c7ca627ca387ca0e7c9e47c9ba7c9907,
        0xc9677c93e7c9147c8eb7c8c27c89a7c8717c8487c8207c7f87c7d07c7a87c780,
        0x7c7587c7317c7097c6e27c6bb7c6947c66d7c6467c6207c5f97c5d37c5ad7c58,
        0x67c5607c53b7c5157c4ef7c4ca7c4a47c47f7c45a7c4357c4107c3eb7c3c77c3,
        0xa27c37e7c3597c3357c3117c2ed7c2c97c2a67c2827c25f7c23b7c2187c1f57c,
        0x1d27c1af7c18c7c1697c1477c1247c1027c0df7c0bd7c09b7c0797c0577c0367,
        0xc0147bff27bfd17bfb07bf8e7bf6d7bf4c7bf2b7bf0b7beea7bec97bea97be88,
        0x7be687be487be287be087bde87bdc87bda87bd887bd697bd497bd2a7bd0b7bce,
        0xc7bccc7bcae7bc8f7bc707bc517bc327bc147bbf67bbd77bbb97bb9b7bb7d7bb,
        0x5f7bb417bb237bb057bae87baca7baad7ba8f7ba727ba557ba387ba1b7b9fe7b,
        0x9e17b9c47b9a77b98b7b96e7b9527b9367b9197b8fd7b8e17b8c57b8a97b88d7,
        0xb8717b8567b83a7b81e7b8037b7e87b7cc7b7b17b7967b77b7b7607b7457b72a,
        0x7b70f7b6f57b6da7b6c07b6a57b68b7b6707b6567b63c7b6227b6087b5ee7b5d,
        0x47b5ba7b5a17b5877b56d7b5547b53a7b5217b5087b4ef7b4d57b4bc7b4a37b4,
        0x8a7b4727b4597b4407b4277b40f7b3f67b3de7b3c67b3ad7b3957b37d7b3657b,
        0x34d7b3357b31d7b3057b2ed7b2d67b2be7b2a67b28f7b2777b2607b2497b2327,
        0xb21a7b2037b1ec7b1d57b1be7b1a77b1917b17a7b1637b14d7b1367b1207b109,
        0x7b0f37b0dd7b0c67b0b07b09a7b0847b06e7b0587b0427b02d7b0177b0017afe,
        0xc7afd67afc07afab7af967af807af6b7af567af417af2c7af177af027aeed7ae,
        0xd87aec37aeae7ae9a7ae857ae717ae5c7ae487ae337ae1f7ae0b7adf67ade27a,
        0xdce7adba7ada67ad927ad7e7ad6b7ad577ad437ad2f7ad1c7ad087acf57ace17,
        0xacce7acbb7aca77ac947ac817ac6e7ac5b7ac487ac357ac227ac0f7abfc7abe9,
        0x7abd77abc47abb17ab9f7ab8c7ab7a7ab687ab557ab437ab317ab1f7ab0d7aaf,
        0xa7aae87aad67aac57aab37aaa17aa8f7aa7d7aa6c7aa5a7aa497aa377aa267aa,
        0x147aa037a9f17a9e07a9cf7a9be7a9ad7a99c7a98b7a97a7a9697a9587a9477a,
        0x9367a9257a9157a9047a8f47a8e37a8d37a8c27a8b27a8a17a8917a8817a8717,
        0xa8607a8507a8407a8307a8207a8107a8007a7f17a7e17a7d17a7c17a7b27a7a2,
        0x7a7937a7837a7747a7647a7557a7467a7367a7277a7187a7097a6fa7a6eb7a6d,
        0xc7a6cd7a6be7a6af7a6a07a6917a6827a6747a6657a6567a6487a6397a62b7a6,
        0x1d7a60e7a6007a5f17a5e37a5d57a5c77a5b97a5ab7a59d7a58f7a5817a5737a,
        0x5657a5577a5497a53c7a52e7a5207a5137a5057a4f87a4ea7a4dd7a4cf7a4c27,
        0xa4b57a4a77a49a7a48d7a4807a4737a4667a4597a44c7a43f7a4327a4257a418,
        0x7a40c7a3ff7a3f27a3e67a3d97a3cc7a3c07a3b37a3a77a39b7a38e7a3827a37,
        0x67a36a7a35d7a3517a3457a3397a32d7a3217a3157a3097a2fd7a2f27a2e67a2,
        0xda7a2ce7a2c37a2b77a2ac7a2a07a2957a2897a27e7a2727a2677a25c7a2507a,
        0x2457a23a7a22f7a2247a2197a20e7a2037a1f87a1ed7a1e27a1d77a1cd7a1c27,
        0xa1b77a1ad7a1a27a1977a18d7a1827a1787a16d7a1637a1597a14e7a1447a13a,
        0x7a1307a1267a11c7a1127a1087a0fe7a0f47a0ea7a0e07a0d67a0cc7a0c27a0b,
        0x97a0af7a0a57a09c7a0927a0897a07f7a0767a06c7a0637a05a7a0517a0477a0,
        0x3e7a0357a02c7a0237a01a7a0117a00879fff79ff679fed79fe479fdb79fd379,
        0xfca79fc179fb979fb079fa779f9f79f9679f8e79f8679f7d79f7579f6d79f647,
        0x9f5c79f5479f4c79f4479f3c79f3479f2c79f2479f1c79f1479f0c79f0479efd,
        0x79ef579eed79ee679ede79ed779ecf79ec879ec079eb979eb179eaa79ea379e9,
        0xb79e9479e8d79e8679e7f79e7879e7179e6a79e6379e5c79e5579e4e79e4779e,
        0x4179e3a79e3379e2d79e2679e1f79e1979e1279e0c79e0679dff79df979df279,
        0xdec79de679de079dda79dd479dce79dc779dc179dbc79db679db079daa79da47,
        0x9d9e79d9979d9379d8d79d8879d8279d7d79d7779d7279d6c79d6779d6179d5c,
        0x79d5779d5279d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d2079d1,
        0xb79d1679d1179d0d79d0879d0379cff79cfa79cf679cf179ced79ce979ce479c,
        0xe079cdc79cd779cd379ccf79ccb79cc779cc379cbf79cbb79cb779cb379cb079,
        0xcac79ca879ca479ca179c9d79c9979c9679c9279c8f79c8c79c8879c8579c827,
        0x9c7e79c7b79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5a,
        0x79c5879c5579c5279c5079c4d79c4b79c4879c4679c4379c4179c3e79c3c79c3,
        0xa79c3879c3679c3379c3179c2f79c2d79c2b79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0379c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 234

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
        checkHeight grid (reachTick 199 234) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 234 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 234 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P234
