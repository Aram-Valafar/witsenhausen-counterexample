import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfb83bed83bd583bb583b8a83b5883b1c83ad983a8d83a39839dd8397,
        0xa83911838a083829837ad8372b836a58361983589834f48345d833c283323832,
        0x82831de831388309082fe682f3b82e8e82de182d3282c8382bd382b2382a7282,
        0x9c18291182860827b08270082651825a1824f38244582398822eb8223f821948,
        0x20ea8204181f9981ef281e4c81da781d0381c6081bbe81b1d81a7e819df81942,
        0x818a68180a81770816d881640815a9815148147f813ec8135a812c981239811a,
        0xb8111d810918100580f7b80ef180e6980de280d5c80cd680c5280bcf80b4d80a,
        0xcc80a4c809cd8094f808d180855807da8075f806e58066d805f58057e8050880,
        0x4938041f803ab80339802c780256801e680177801088009a8002d7ffc17ff557,
        0xfeeb7fe817fe177fdaf7fd477fce07fc797fc147fbaf7fb4a7fae67fa837fa21,
        0x7f9bf7f95e7f8fd7f89e7f83e7f7e07f7827f7247f6c77f66b7f60f7f5b47f55,
        0x97f4ff7f4a67f44d7f3f57f39d7f3467f2ef7f2987f2437f1ed7f1997f1447f0,
        0xf17f09d7f04b7eff87efa67ef557ef047eeb47ee647ee147edc57ed767ed287e,
        0xcda7ec8d7ec407ebf47eba77eb5c7eb117eac67ea7b7ea317e9e77e99e7e9557,
        0xe90d7e8c57e87d7e8357e7ee7e7a87e7617e71b7e6d67e6917e64c7e6077e5c3,
        0x7e57f7e53c7e4f87e4b57e4737e4317e3ef7e3ad7e36c7e32b7e2ea7e2aa7e26,
        0xa7e22a7e1eb7e1ac7e16d7e12f7e0f07e0b27e0757e0377dffa7dfbe7df817df,
        0x457df097decd7de927de577de1c7dde17dda77dd6c7dd337dcf97dcc07dc877d,
        0xc4e7dc157dbdd7dba57db6d7db357dafe7dac77da907da597da227d9ec7d9b67,
        0xd9807d94b7d9167d8e07d8ac7d8777d8427d80e7d7da7d7a67d7737d73f7d70c,
        0x7d6d97d6a67d6747d6427d60f7d5dd7d5ac7d57a7d5497d5187d4e77d4b67d48,
        0x57d4557d4247d3f47d3c57d3957d3657d3367d3077d2d87d2a97d27b7d24c7d2,
        0x1e7d1f07d1c27d1947d1677d1397d10c7d0df7d0b27d0867d0597d02d7d0007c,
        0xfd47cfa97cf7d7cf517cf267cefb7cecf7cea47ce7a7ce4f7ce257cdfa7cdd07,
        0xcda67cd7c7cd527cd297ccff7ccd67ccad7cc847cc5b7cc327cc0a7cbe17cbb9,
        0x7cb917cb697cb417cb197caf27caca7caa37ca7b7ca547ca2d7ca077c9e07c9b,
        0x97c9937c96d7c9477c9217c8fb7c8d57c8af7c88a7c8647c83f7c81a7c7f57c7,
        0xd07c7ab7c7867c7627c73d7c7197c6f57c6d17c6ad7c6897c6657c6427c61e7c,
        0x5fb7c5d87c5b47c5917c56f7c54c7c5297c5067c4e47c4c27c49f7c47d7c45b7,
        0xc4397c4177c3f67c3d47c3b27c3917c3707c34f7c32d7c30c7c2ec7c2cb7c2aa,
        0x7c2897c2697c2497c2287c2087c1e87c1c87c1a87c1887c1697c1497c12a7c10,
        0xa7c0eb7c0cc7c0ad7c08e7c06f7c0507c0317c0127bff47bfd57bfb77bf997bf,
        0x7b7bf5c7bf3e7bf217bf037bee57bec77beaa7be8c7be6f7be527be347be177b,
        0xdfa7bddd7bdc07bda47bd877bd6a7bd4e7bd317bd157bcf97bcdc7bcc07bca47,
        0xbc887bc6c7bc517bc357bc197bbfe7bbe27bbc77bbac7bb907bb757bb5a7bb3f,
        0x7bb247bb097baef7bad47bab97ba9f7ba847ba6a7ba507ba367ba1b7ba017b9e,
        0x77b9cd7b9b47b99a7b9807b9677b94d7b9337b91a7b9017b8e77b8ce7b8b57b8,
        0x9c7b8837b86a7b8517b8397b8207b8077b7ef7b7d67b7be7b7a67b78d7b7757b,
        0x75d7b7457b72d7b7157b6fd7b6e57b6cd7b6b67b69e7b6877b66f7b6587b6407,
        0xb6297b6127b5fb7b5e47b5cd7b5b67b59f7b5887b5717b55b7b5447b52e7b517,
        0x7b5017b4ea7b4d47b4be7b4a77b4917b47b7b4657b44f7b4397b4247b40e7b3f,
        0x87b3e37b3cd7b3b87b3a27b38d7b3777b3627b34d7b3387b3237b30e7b2f97b2,
        0xe47b2cf7b2ba7b2a57b2917b27c7b2677b2537b23e7b22a7b2167b2017b1ed7b,
        0x1d97b1c57b1b17b19d7b1897b1757b1617b14d7b13a7b1267b1127b0ff7b0eb7,
        0xb0d87b0c57b0b17b09e7b08b7b0787b0647b0517b03e7b02b7b0187b0067aff3,
        0x7afe07afcd7afbb7afa87af967af837af717af5e7af4c7af3a7af287af157af0,
        0x37aef17aedf7aecd7aebb7aea97ae987ae867ae747ae627ae517ae3f7ae2e7ae,
        0x1c7ae0b7adfa7ade87add77adc67adb57ada37ad927ad817ad707ad607ad4f7a,
        0xd3e7ad2d7ad1c7ad0c7acfb7acea7acda7acc97acb97aca97ac987ac887ac787,
        0xac687ac577ac477ac377ac277ac177ac077abf87abe87abd87abc87abb97aba9,
        0x7ab997ab8a7ab7a7ab6b7ab5b7ab4c7ab3d7ab2e7ab1e7ab0f7ab007aaf17aae,
        0x27aad37aac47aab57aaa67aa977aa897aa7a7aa6b7aa5d7aa4e7aa407aa317aa,
        0x237aa147aa067a9f77a9e97a9db7a9cd7a9bf7a9b17a9a27a9947a9867a9797a,
        0x96b7a95d7a94f7a9417a9347a9267a9187a90b7a8fd7a8f07a8e27a8d57a8c77,
        0xa8ba7a8ad7a8a07a8927a8857a8787a86b7a85e7a8517a8447a8377a82a7a81d,
        0x7a8117a8047a7f77a7eb7a7de7a7d17a7c57a7b87a7ac7a7a07a7937a7877a77,
        0xb7a76e7a7627a7567a74a7a73e7a7327a7267a71a7a70e7a7027a6f67a6ea7a6,
        0xdf7a6d37a6c77a6bc7a6b07a6a57a6997a68e7a6827a6777a66b7a6607a6557a,
        0x64a7a63f7a6337a6287a61d7a6127a6077a5fc7a5f17a5e67a5dc7a5d17a5c67,
        0xa5bb7a5b17a5a67a59c7a5917a5867a57c7a5727a5677a55d7a5537a5487a53e,
        0x7a5347a52a7a5207a5167a50b7a5017a4f87a4ee7a4e47a4da7a4d07a4c67a4b,
        0xd7a4b37a4a97a4a07a4967a48d7a4837a47a7a4707a4677a45e7a4547a44b7a4,
        0x427a4397a42f7a4267a41d7a4147a40b7a4027a3f97a3f07a3e87a3df7a3d67a,
        0x3cd7a3c57a3bc7a3b37a3ab7a3a27a39a7a3917a3897a3817a3787a3707a3687,
        0xa3607a3577a34f7a3477a33f7a3377a32f7a3277a31f7a3177a30f7a3087a300,
        0x7a2f87a2f07a2e97a2e17a2da7a2d27a2cb7a2c37a2bc7a2b47a2ad7a2a67a29,
        0xe7a2977a2907a2897a2827a27b7a2747a26d7a2667a25f7a2587a2517a24a7a2,
        0x437a23d7a2367a22f7a2297a2227a21c7a2157a20f7a2087a2027a1fb7a1f57a,
        0x1ef7a1e97a1e27a1dc7a1d67a1d07a1ca7a1c47a1be7a1b87a1b27a1ac7a1a77,
        0xa1a17a19b7a1957a1907a18a7a1847a17f7a1797a1747a16e7a1697a1647a15e,
        0x7a1597a1547a14f7a14a7a1447a13f7a13a7a1357a1307a12b7a1277a1227a11,
        0xd7a1187a1137a10f7a10a7a1057a1017a0fc7a0f87a0f37a0ef7a0ea7a0e67a0,
        0xe27a0de7a0d97a0d57a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b17a,
        0x0ad7a0aa7a0a67a0a27a09f7a09b7a0977a0947a0917a08d7a08a7a0867a0837,
        0xa0807a07c7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05c,
        0x7a0597a0567a0537a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0347a0327a0307a02e7a02c7a02a7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a0197a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bfe83bf483be183bc583b9f83b7183b3a83afa83ab283a6283a0a839ab8394,
        0x5838d883865837eb8376c836e88365e835d08353e834a88340f83372832d2832,
        0x2f8318b830e48303b82f9082ee482e3782d8982cda82c2a82b7a82aca82a1982,
        0x969828b88280882757826a8825f8825498249b823ee8234182295821e98213f8,
        0x209581fed81f4581e9f81df981d5481cb181c0e81b6d81acd81a2e81990818f3,
        0x81858817bd817248168b815f48155e814c981435813a38131181281811f28116,
        0x3810d68104a80fbf80f3680ead80e2580d9e80d1980c9480c1180b8e80b0c80a,
        0x8c80a0c8098d8091080893808178079c80722806a980631805b980543804cd80,
        0x459803e580372803008028e8021e801ae8013f800d1800637fff77ff8b7ff207,
        0xfeb57fe4c7fde37fd7b7fd137fcac7fc467fbe17fb7c7fb187fab57fa527f9f0,
        0x7f98e7f92e7f8cd7f86e7f80f7f7b07f7537f6f67f6997f63d7f5e27f5877f52,
        0xc7f4d37f4797f4217f3c97f3717f31a7f2c37f26d7f2187f1c37f16e7f11a7f0,
        0xc77f0747f0217efcf7ef7e7ef2d7eedc7ee8c7ee3c7eded7ed9e7ed4f7ed017e,
        0xcb47ec667ec1a7ebcd7eb827eb367eaeb7eaa07ea567ea0c7e9c37e97a7e9317,
        0xe8e97e8a17e8597e8127e7cb7e7847e73e7e6f97e6b37e66e7e6297e5e57e5a1,
        0x7e55d7e51a7e4d77e4947e4527e4107e3ce7e38d7e34b7e30b7e2ca7e28a7e24,
        0xa7e20b7e1cb7e18c7e14e7e10f7e0d17e0947e0567e0197dfdc7df9f7df637df,
        0x277deeb7deaf7de747de397ddfe7ddc47dd897dd507dd167dcdc7dca37dc6a7d,
        0xc317dbf97dbc17db897db517db197dae27daab7da747da3e7da077d9d17d99b7,
        0xd9667d9307d8fb7d8c67d8917d85d7d8287d7f47d7c07d78d7d7597d7267d6f3,
        0x7d6c07d68d7d65b7d6287d5f67d5c47d5937d5617d5307d4ff7d4ce7d49d7d46,
        0xd7d43d7d40c7d3dc7d3ad7d37d7d34e7d31f7d2ef7d2c17d2927d2637d2357d2,
        0x077d1d97d1ab7d17e7d1507d1237d0f67d0c97d09c7d06f7d0437d0177cfea7c,
        0xfbe7cf937cf677cf3b7cf107cee57ceba7ce8f7ce647ce3a7ce0f7cde57cdbb7,
        0xcd917cd677cd3e7cd147cceb7ccc17cc987cc6f7cc477cc1e7cbf57cbcd7cba5,
        0x7cb7d7cb557cb2d7cb057cade7cab67ca8f7ca687ca417ca1a7c9f37c9cd7c9a,
        0x67c9807c95a7c9347c90e7c8e87c8c27c89c7c8777c8527c82c7c8077c7e27c7,
        0xbd7c7997c7747c7507c72b7c7077c6e37c6bf7c69b7c6777c6547c6307c60d7c,
        0x5e97c5c67c5a37c5807c55d7c53a7c5187c4f57c4d37c4b07c48e7c46c7c44a7,
        0xc4287c4067c3e57c3c37c3a27c3807c35f7c33e7c31d7c2fc7c2db7c2ba7c29a,
        0x7c2797c2597c2387c2187c1f87c1d87c1b87c1987c1797c1597c1397c11a7c0f,
        0xb7c0db7c0bc7c09d7c07e7c05f7c0407c0227c0037bfe57bfc67bfa87bf8a7bf,
        0x6b7bf4d7bf2f7bf127bef47bed67beb87be9b7be7e7be607be437be267be097b,
        0xdec7bdcf7bdb27bd957bd797bd5c7bd3f7bd237bd077bceb7bcce7bcb27bc967,
        0xbc7a7bc5f7bc437bc277bc0c7bbf07bbd57bbb97bb9e7bb837bb687bb4d7bb32,
        0x7bb177bafc7bae17bac77baac7ba927ba777ba5d7ba437ba297ba0e7b9f47b9d,
        0xa7b9c17b9a77b98d7b9737b95a7b9407b9277b90d7b8f47b8db7b8c27b8a97b8,
        0x907b8777b85e7b8457b82c7b8147b7fb7b7e37b7ca7b7b27b7997b7817b7697b,
        0x7517b7397b7217b7097b6f17b6d97b6c27b6aa7b6927b67b7b6647b64c7b6357,
        0xb61e7b6067b5ef7b5d87b5c17b5aa7b5947b57d7b5667b54f7b5397b5227b50c,
        0x7b4f57b4df7b4c97b4b37b49c7b4867b4707b45a7b4447b42f7b4197b4037b3e,
        0xd7b3d87b3c27b3ad7b3977b3827b36d7b3577b3427b32d7b3187b3037b2ee7b2,
        0xd97b2c47b2b07b29b7b2867b2727b25d7b2497b2347b2207b20c7b1f77b1e37b,
        0x1cf7b1bb7b1a77b1937b17f7b16b7b1577b1447b1307b11c7b1097b0f57b0e27,
        0xb0ce7b0bb7b0a87b0947b0817b06e7b05b7b0487b0357b0227b00f7affc7afe9,
        0x7afd77afc47afb17af9f7af8c7af7a7af687af557af437af317af1e7af0c7aef,
        0xa7aee87aed67aec47aeb27aea07ae8f7ae7d7ae6b7ae5a7ae487ae377ae257ae,
        0x147ae027adf17ade07adce7adbd7adac7ad9b7ad8a7ad797ad687ad577ad467a,
        0xd357ad257ad147ad037acf37ace27acd27acc17acb17aca17ac907ac807ac707,
        0xac607ac4f7ac3f7ac2f7ac1f7ac0f7ac007abf07abe07abd07abc07abb17aba1,
        0x7ab927ab827ab737ab637ab547ab447ab357ab267ab177ab087aaf97aae97aad,
        0xa7aacb7aabd7aaae7aa9f7aa907aa817aa737aa647aa557aa477aa387aa2a7aa,
        0x1b7aa0d7a9ff7a9f07a9e27a9d47a9c67a9b87a9a97a99b7a98d7a97f7a9727a,
        0x9647a9567a9487a93a7a92d7a91f7a9117a9047a8f67a8e97a8db7a8ce7a8c17,
        0xa8b37a8a67a8997a88c7a87f7a8727a8647a8577a84b7a83e7a8317a8247a817,
        0x7a80a7a7fe7a7f17a7e47a7d87a7cb7a7bf7a7b27a7a67a7997a78d7a7817a77,
        0x47a7687a75c7a7507a7447a7387a72c7a7207a7147a7087a6fc7a6f07a6e57a6,
        0xd97a6cd7a6c27a6b67a6aa7a69f7a6937a6887a67d7a6717a6667a65b7a64f7a,
        0x6447a6397a62e7a6237a6187a60d7a6027a5f77a5ec7a5e17a5d67a5cb7a5c17,
        0xa5b67a5ab7a5a17a5967a58c7a5817a5777a56c7a5627a5587a54d7a5437a539,
        0x7a52f7a5257a51b7a5107a5067a4fd7a4f37a4e97a4df7a4d57a4cb7a4c17a4b,
        0x87a4ae7a4a47a49b7a4917a4887a47e7a4757a46c7a4627a4597a4507a4467a4,
        0x3d7a4347a42b7a4227a4197a4107a4077a3fe7a3f57a3ec7a3e37a3da7a3d27a,
        0x3c97a3c07a3b87a3af7a3a77a39e7a3967a38d7a3857a37c7a3747a36c7a3647,
        0xa35b7a3537a34b7a3437a33b7a3337a32b7a3237a31b7a3137a30c7a3047a2fc,
        0x7a2f47a2ed7a2e57a2dd7a2d67a2ce7a2c77a2bf7a2b87a2b17a2a97a2a27a29,
        0xb7a2947a28c7a2857a27e7a2777a2707a2697a2627a25b7a2547a24e7a2477a2,
        0x407a2397a2337a22c7a2257a21f7a2187a2127a20b7a2057a1ff7a1f87a1f27a,
        0x1ec7a1e67a1df7a1d97a1d37a1cd7a1c77a1c17a1bb7a1b57a1af7a1a97a1a47,
        0xa19e7a1987a1927a18d7a1877a1827a17c7a1777a1717a16c7a1667a1617a15c,
        0x7a1577a1517a14c7a1477a1427a13d7a1387a1337a12e7a1297a1247a11f7a11,
        0xa7a1167a1117a10c7a1087a1037a0ff7a0fa7a0f67a0f17a0ed7a0e87a0e47a0,
        0xe07a0db7a0d77a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0af7a,
        0x0ac7a0a87a0a47a0a07a09d7a0997a0967a0927a08f7a08b7a0887a0857a0817,
        0xa07e7a07b7a0787a0757a0717a06e7a06b7a0687a0667a0637a0607a05d7a05a,
        0x7a0577a0557a0527a0507a04d7a04a7a0487a0457a0437a0417a03e7a03c7a03,
        0xa7a0387a0367a0337a0317a02f7a02d7a02b7a0297a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 239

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
        checkHeight grid (reachTick 200 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P239
