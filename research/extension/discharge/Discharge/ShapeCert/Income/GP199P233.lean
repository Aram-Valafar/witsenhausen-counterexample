import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P233

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000823fe823f7823ec823dd823c9823b182395823748235082327822fb822c,
        0xa822968225e82223821e4821a18215c82113820c7820788202781fd381f7c81f,
        0x2281ec781e6981e0881da681d4281cdc81c7481c0b81ba081b3481ac681a5881,
        0x9e78197781904818918181e817a981734816be81648815d18155a814e28146a8,
        0x13f28137981301812888120f811978111e810a58102c80fb480f3b80ec380e4b,
        0x80dd380d5b80ce480c6d80bf680b7f80b0980a9480a1e809a980935808c18084,
        0xd807da80767806f58068380611805a080530804c080451803e28037380305802,
        0x988022b801bf80153800e88007d800137ffa97ff407fed87fe6f7fe087fda17f,
        0xd3a7fcd47fc6f7fc0a7fba67fb427fadf7fa7c7fa1a7f9b87f9577f8f67f8967,
        0xf8367f7d77f7797f71a7f6bd7f6607f6037f5a77f54b7f4f07f4957f43b7f3e1,
        0x7f3887f32f7f2d77f27f7f2287f1d17f17a7f1247f0cf7f07a7f0257efd17ef7,
        0xd7ef2a7eed77ee847ee327ede17ed8f7ed3f7ecee7ec9e7ec4f7ebff7ebb17eb,
        0x627eb147eac77ea797ea2d7e9e07e9947e9497e8fd7e8b27e8687e81e7e7d47e,
        0x78a7e7417e6f87e6b07e6687e6207e5d97e5927e54b7e5057e4bf7e4797e4347,
        0xe3ef7e3aa7e3667e3227e2de7e29b7e2577e2157e1d27e1907e14e7e10d7e0cb,
        0x7e08a7e04a7e0097dfc97df897df4a7df0b7decc7de8d7de4e7de107ddd37dd9,
        0x57dd587dd1b7dcde7dca17dc657dc297dbed7dbb27db777db3c7db017dac77da,
        0x8c7da527da197d9df7d9a67d96d7d9347d8fc7d8c37d88b7d8537d81c7d7e47d,
        0x7ad7d7767d7407d7097d6d37d69d7d6677d6327d5fc7d5c77d5927d55d7d5297,
        0xd4f47d4c07d48c7d4597d4257d3f27d3bf7d38c7d3597d3277d2f47d2c27d290,
        0x7d25f7d22d7d1fc7d1cb7d19a7d1697d1387d1087d0d87d0a77d0787d0487d01,
        0x87cfe97cfba7cf8b7cf5c7cf2d7ceff7ced17cea27ce747ce477ce197cdec7cd,
        0xbe7cd917cd647cd377cd0b7ccde7ccb27cc867cc5a7cc2e7cc027cbd77cbab7c,
        0xb807cb557cb2a7caff7cad47caaa7ca807ca557ca2b7ca017c9d87c9ae7c9857,
        0xc95b7c9327c9097c8e07c8b77c88f7c8667c83e7c8167c7ee7c7c67c79e7c776,
        0x7c74f7c7277c7007c6d97c6b27c68b7c6647c63d7c6177c5f07c5ca7c5a47c57,
        0xe7c5587c5327c50d7c4e77c4c27c49d7c4787c4527c42e7c4097c3e47c3c07c3,
        0x9b7c3777c3537c32f7c30b7c2e77c2c37c29f7c27c7c2587c2357c2127c1ef7c,
        0x1cc7c1a97c1867c1647c1417c11f7c0fd7c0da7c0b87c0967c0747c0537c0317,
        0xc00f7bfee7bfcd7bfab7bf8a7bf697bf487bf277bf077bee67bec57bea57be85,
        0x7be647be447be247be047bde47bdc57bda57bd857bd667bd467bd277bd087bce,
        0x97bcca7bcab7bc8c7bc6d7bc4f7bc307bc127bbf37bbd57bbb77bb997bb7b7bb,
        0x5d7bb3f7bb217bb037bae67bac87baab7ba8e7ba707ba537ba367ba197b9fc7b,
        0x9e07b9c37b9a67b98a7b96d7b9517b9357b9187b8fc7b8e07b8c47b8a87b88c7,
        0xb8717b8557b8397b81e7b8037b7e77b7cc7b7b17b7967b77b7b7607b7457b72a,
        0x7b70f7b6f57b6da7b6c07b6a57b68b7b6707b6567b63c7b6227b6087b5ee7b5d,
        0x47b5bb7b5a17b5877b56e7b5547b53b7b5227b5087b4ef7b4d67b4bd7b4a47b4,
        0x8b7b4727b45a7b4417b4287b4107b3f77b3df7b3c77b3ae7b3967b37e7b3667b,
        0x34e7b3367b31e7b3067b2ef7b2d77b2bf7b2a87b2907b2797b2617b24a7b2337,
        0xb21c7b2057b1ee7b1d77b1c07b1a97b1927b17c7b1657b14e7b1387b1217b10b,
        0x7b0f57b0de7b0c87b0b27b09c7b0867b0707b05a7b0447b02f7b0197b0037afe,
        0xe7afd87afc37afad7af987af837af6d7af587af437af2e7af197af047aeef7ae,
        0xda7aec57aeb17ae9c7ae887ae737ae5f7ae4a7ae367ae217ae0d7adf97ade57a,
        0xdd17adbd7ada97ad957ad817ad6d7ad597ad467ad327ad1e7ad0b7acf77ace47,
        0xacd17acbd7acaa7ac977ac847ac717ac5d7ac4a7ac387ac257ac127abff7abec,
        0x7abda7abc77abb47aba27ab8f7ab7d7ab6b7ab587ab467ab347ab227ab107aaf,
        0xd7aaeb7aad97aac87aab67aaa47aa927aa807aa6f7aa5d7aa4c7aa3a7aa297aa,
        0x177aa067a9f57a9e37a9d27a9c17a9b07a99f7a98e7a97d7a96c7a95b7a94a7a,
        0x9397a9297a9187a9077a8f77a8e67a8d67a8c57a8b57a8a57a8947a8847a8747,
        0xa8647a8547a8447a8347a8247a8147a8047a7f47a7e47a7d47a7c57a7b57a7a6,
        0x7a7967a7867a7777a7687a7587a7497a73a7a72a7a71b7a70c7a6fd7a6ee7a6d,
        0xf7a6d07a6c17a6b27a6a37a6957a6867a6777a6697a65a7a64b7a63d7a62e7a6,
        0x207a6127a6037a5f57a5e77a5d87a5ca7a5bc7a5ae7a5a07a5927a5847a5767a,
        0x5687a55b7a54d7a53f7a5317a5247a5167a5097a4fb7a4ee7a4e07a4d37a4c57,
        0xa4b87a4ab7a49e7a4907a4837a4767a4697a45c7a44f7a4427a4357a4297a41c,
        0x7a40f7a4027a3f67a3e97a3dc7a3d07a3c37a3b77a3aa7a39e7a3927a3857a37,
        0x97a36d7a3617a3557a3497a33c7a3307a3257a3197a30d7a3017a2f57a2e97a2,
        0xde7a2d27a2c67a2bb7a2af7a2a37a2987a28d7a2817a2767a26a7a25f7a2547a,
        0x2497a23d7a2327a2277a21c7a2117a2067a1fb7a1f07a1e67a1db7a1d07a1c57,
        0xa1bb7a1b07a1a57a19b7a1907a1867a17b7a1717a1667a15c7a1527a1487a13d,
        0x7a1337a1297a11f7a1157a10b7a1017a0f77a0ed7a0e37a0d97a0cf7a0c67a0b,
        0xc7a0b27a0a97a09f7a0967a08c7a0837a0797a0707a0667a05d7a0547a04a7a0,
        0x417a0387a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79fd679,
        0xfcd79fc479fbc79fb379fab79fa279f9a79f9179f8979f8079f7879f7079f677,
        0x9f5f79f5779f4f79f4779f3f79f3779f2f79f2779f1f79f1779f0f79f0779f00,
        0x79ef879ef079ee979ee179ed979ed279eca79ec379ebb79eb479ead79ea579e9,
        0xe79e9779e9079e8979e8279e7a79e7379e6c79e6579e5f79e5879e5179e4a79e,
        0x4379e3d79e3679e2f79e2979e2279e1b79e1579e0e79e0879e0279dfb79df579,
        0xdef79de879de279ddc79dd679dd079dca79dc479dbe79db879db279dac79da67,
        0x9da179d9b79d9579d9079d8a79d8479d7f79d7979d7479d6e79d6979d6479d5e,
        0x79d5979d5479d4f79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2279d1,
        0xd79d1879d1379d0f79d0a79d0579d0179cfc79cf879cf379cef79cea79ce679c,
        0xe279cde79cd979cd579cd179ccd79cc979cc579cc179cbd79cb979cb579cb179,
        0xcad79caa79ca679ca279c9f79c9b79c9779c9479c9079c8d79c8a79c8679c837,
        0x9c8079c7c79c7979c7679c7379c7079c6d79c6a79c6779c6479c6179c5e79c5c,
        0x79c5979c5679c5379c5179c4e79c4c79c4979c4779c4479c4279c4079c3d79c3,
        0xb79c3979c3779c3479c3279c3079c2e79c2c79c2a79c2979c2779c2579c2379c,
        0x2179c2079c1e79c1d79c1b79c1979c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x823ff823fa823f2823e4823d3823bd823a382384823628233b82311822e2822b,
        0x08227a8224082203821c38217f82137820ed820a08205081ffd81fa781f4f81e,
        0xf481e9781e3881dd781d7481d0f81ca881c3f81bd581b6a81afd81a8f81a1f81,
        0x9af8193d818cb81857817e38176e816f9816838160c815958151e814a68142e8,
        0x13b58133d812c48124c811d38115a810e18106880ff080f7780eff80e8780e0f,
        0x80d9780d1f80ca880c3180bba80b4480ace80a59809e48096f808fa808878081,
        0x3807a08072d806bb8064a805d980568804f88048880419803aa8033c802ce802,
        0x61801f5801898011d800b2800487ffde7ff747ff0c7fea37fe3b7fdd47fd6d7f,
        0xd077fca27fc3d7fbd87fb747fb107faad7fa4b7f9e97f9877f9267f8c67f8667,
        0xf8077f7a87f7497f6ec7f68e7f6317f5d57f5797f51e7f4c37f4687f40e7f3b5,
        0x7f35c7f3037f2ab7f2537f1fc7f1a67f14f7f0fa7f0a47f04f7effb7efa77ef5,
        0x37ef007eead7ee5b7ee097edb87ed677ed167ecc67ec767ec277ebd87eb897eb,
        0x3b7eaed7eaa07ea537ea067e9ba7e96e7e9237e8d87e88d7e8437e7f97e7af7e,
        0x7667e71d7e6d47e68c7e6447e5fc7e5b57e56e7e5287e4e27e49c7e4567e4117,
        0xe3cc7e3887e3447e3007e2bc7e2797e2367e1f37e1b17e16f7e12d7e0ec7e0ab,
        0x7e06a7e0297dfe97dfa97df697df2a7deeb7deac7de6e7de2f7ddf17ddb47dd7,
        0x67dd397dcfc7dcbf7dc837dc477dc0b7dbd07db947db597db1e7dae47daa97da,
        0x6f7da357d9fc7d9c27d9897d9507d9187d8df7d8a77d86f7d8387d8007d7c97d,
        0x7927d75b7d7247d6ee7d6b87d6827d64c7d6177d5e27d5ad7d5787d5437d50f7,
        0xd4da7d4a67d4737d43f7d40c7d3d87d3a57d3737d3407d30e7d2db7d2a97d277,
        0x7d2467d2147d1e37d1b27d1817d1507d1207d0f07d0bf7d08f7d0607d0307d00,
        0x17cfd17cfa27cf737cf457cf167cee87ceb97ce8b7ce5e7ce307ce027cdd57cd,
        0xa87cd7b7cd4e7cd217ccf47ccc87cc9c7cc707cc447cc187cbec7cbc17cb957c,
        0xb6a7cb3f7cb147caea7cabf7ca957ca6a7ca407ca167c9ec7c9c37c9997c9707,
        0xc9477c91d7c8f47c8cc7c8a37c87a7c8527c82a7c8027c7da7c7b27c78a7c762,
        0x7c73b7c7137c6ec7c6c57c69e7c6777c6517c62a7c6047c5dd7c5b77c5917c56,
        0xb7c5457c5207c4fa7c4d57c4af7c48a7c4657c4407c41b7c3f67c3d27c3ad7c3,
        0x897c3657c3417c31d7c2f97c2d57c2b17c28e7c26a7c2477c2247c2007c1dd7c,
        0x1bb7c1987c1757c1527c1307c10e7c0eb7c0c97c0a77c0857c0637c0427c0207,
        0xbfff7bfdd7bfbc7bf9b7bf7a7bf597bf387bf177bef67bed67beb57be957be74,
        0x7be547be347be147bdf47bdd47bdb57bd957bd757bd567bd377bd177bcf87bcd,
        0x97bcba7bc9b7bc7d7bc5e7bc3f7bc217bc027bbe47bbc67bba87bb8a7bb6c7bb,
        0x4e7bb307bb127baf57bad77baba7ba9c7ba7f7ba627ba457ba287ba0b7b9ee7b,
        0x9d17b9b57b9987b97b7b95f7b9437b9267b90a7b8ee7b8d27b8b67b89a7b87f7,
        0xb8637b8477b82c7b8107b7f57b7da7b7be7b7a37b7887b76d7b7527b7377b71d,
        0x7b7027b6e77b6cd7b6b27b6987b67e7b6637b6497b62f7b6157b5fb7b5e17b5c,
        0x87b5ae7b5947b57b7b5617b5487b52e7b5157b4fc7b4e37b4ca7b4b17b4987b4,
        0x7f7b4667b44d7b4357b41c7b4047b3eb7b3d37b3ba7b3a27b38a7b3727b35a7b,
        0x3427b32a7b3127b2fa7b2e37b2cb7b2b37b29c7b2857b26d7b2567b23f7b2277,
        0xb2107b1f97b1e27b1cb7b1b47b19e7b1877b1707b15a7b1437b12d7b1167b100,
        0x7b0ea7b0d37b0bd7b0a77b0917b07b7b0657b04f7b0397b0247b00e7aff87afe,
        0x37afcd7afb87afa27af8d7af787af637af4e7af387af237af0e7aefa7aee57ae,
        0xd07aebb7aea67ae927ae7d7ae697ae547ae407ae2c7ae177ae037adef7addb7a,
        0xdc77adb37ad9f7ad8b7ad777ad637ad4f7ad3c7ad287ad157ad017acee7acda7,
        0xacc77acb47aca07ac8d7ac7a7ac677ac547ac417ac2e7ac1b7ac087abf67abe3,
        0x7abd07abbe7abab7ab997ab867ab747ab617ab4f7ab3d7ab2b7ab197ab067aaf,
        0x47aae27aad17aabf7aaad7aa9b7aa897aa787aa667aa547aa437aa317aa207aa,
        0x0f7a9fd7a9ec7a9db7a9ca7a9b87a9a77a9967a9857a9747a9637a9537a9427a,
        0x9317a9207a9107a8ff7a8ef7a8de7a8ce7a8bd7a8ad7a89c7a88c7a87c7a86c7,
        0xa85c7a84c7a83c7a82c7a81c7a80c7a7fc7a7ec7a7dc7a7cd7a7bd7a7ad7a79e,
        0x7a78e7a77f7a76f7a7607a7517a7417a7327a7237a7147a7057a6f57a6e67a6d,
        0x77a6c97a6ba7a6ab7a69c7a68d7a67f7a6707a6617a6537a6447a6367a6277a6,
        0x197a60a7a5fc7a5ee7a5e07a5d17a5c37a5b57a5a77a5997a58b7a57d7a56f7a,
        0x5627a5547a5467a5387a52b7a51d7a50f7a5027a4f47a4e77a4d97a4cc7a4bf7,
        0xa4b27a4a47a4977a48a7a47d7a4707a4637a4567a4497a43c7a42f7a4227a415,
        0x7a4097a3fc7a3ef7a3e37a3d67a3ca7a3bd7a3b17a3a47a3987a38c7a37f7a37,
        0x37a3677a35b7a34f7a3437a3367a32a7a31f7a3137a3077a2fb7a2ef7a2e37a2,
        0xd87a2cc7a2c07a2b57a2a97a29e7a2927a2877a27b7a2707a2657a2597a24e7a,
        0x2437a2387a22d7a2227a2177a20c7a2017a1f67a1eb7a1e07a1d57a1cb7a1c07,
        0xa1b57a1ab7a1a07a1957a18b7a1807a1767a16c7a1617a1577a14d7a1427a138,
        0x7a12e7a1247a11a7a1107a1067a0fc7a0f27a0e87a0de7a0d47a0cb7a0c17a0b,
        0x77a0ae7a0a47a09a7a0917a0877a07e7a0747a06b7a0627a0587a04f7a0467a0,
        0x3d7a0337a02a7a0217a0187a00f7a00679ffd79ff479fec79fe379fda79fd179,
        0xfc979fc079fb779faf79fa679f9e79f9579f8d79f8479f7c79f7479f6c79f637,
        0x9f5b79f5379f4b79f4379f3b79f3379f2b79f2379f1b79f1379f0b79f0379efc,
        0x79ef479eec79ee579edd79ed679ece79ec779ebf79eb879eb079ea979ea279e9,
        0xb79e9379e8c79e8579e7e79e7779e7079e6979e6279e5b79e5479e4d79e4779e,
        0x4079e3979e3379e2c79e2579e1f79e1879e1279e0b79e0579dfe79df879df279,
        0xdec79de579ddf79dd979dd379dcd79dc779dc179dbb79db579daf79da979da47,
        0x9d9e79d9879d9279d8d79d8779d8279d7c79d7779d7179d6c79d6679d6179d5c,
        0x79d5679d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1f79d1,
        0xa79d1679d1179d0c79d0879d0379cfe79cfa79cf579cf179ced79ce879ce479c,
        0xe079cdb79cd779cd379ccf79ccb79cc779cc379cbf79cbb79cb779cb379caf79,
        0xcac79ca879ca479ca079c9d79c9979c9679c9279c8f79c8b79c8879c8579c817,
        0x9c7e79c7b79c7879c7579c7179c6e79c6b79c6879c6679c6379c6079c5d79c5a,
        0x79c5779c5579c5279c5079c4d79c4a79c4879c4579c4379c4179c3e79c3c79c3,
        0xa79c3879c3679c3379c3179c2f79c2d79c2b79c2979c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0379c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 233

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
        checkHeight grid (reachTick 199 233) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 233 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 233 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P233
