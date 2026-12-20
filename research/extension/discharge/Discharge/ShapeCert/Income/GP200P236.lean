import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffd82ff482fe582fd082fb582f9482f6e82f4282f1082ed982e9d82e5,
        0xc82e1682dcb82d7c82d2882cd082c7482c1482bb082b4982adf82a7182a01829,
        0x8d829178289f82825827a882729826a882626825a38251e82497824108238882,
        0x2fe82274821ea8215e820d28204681fb981f2d81e9f81e1281d8581cf881c6b8,
        0x1bde81b5181ac581a38819ac81921818958180b81780816f68166d815e48155c,
        0x814d48144d813c681340812bb81236811b38112f810ad8102b80faa80f2980ea,
        0x980e2a80dac80d2e80cb180c3580bba80b3f80ac580a4b809d38095b808e4808,
        0x6e807f8807838070f8069b80628805b680545804d480464803f5803868031980,
        0x2ab8023f801d380168800fd800938002a7ffc17ff597fef27fe8b7fe257fdc07,
        0xfd5b7fcf77fc937fc307fbce7fb6c7fb0b7faaa7fa4a7f9eb7f98c7f92e7f8d0,
        0x7f8737f8167f7ba7f75e7f7037f6a97f64f7f5f57f59c7f5447f4ec7f4947f43,
        0xd7f3e77f3917f33c7f2e77f2927f23e7f1ea7f1977f1457f0f27f0a17f04f7ef,
        0xfe7efae7ef5e7ef0e7eebf7ee717ee227edd47ed877ed3a7eced7eca17ec557e,
        0xc0a7ebbf7eb747eb2a7eae07ea967ea4d7ea047e9bc7e9747e92c7e8e57e89e7,
        0xe8577e8117e7cb7e7857e7407e6fb7e6b77e6727e62f7e5eb7e5a87e5657e522,
        0x7e4e07e49e7e45c7e41b7e3da7e3997e3597e3197e2d97e2997e25a7e21b7e1d,
        0xc7e19e7e1607e1227e0e57e0a77e06a7e02e7dff17dfb57df797df3d7df027de,
        0xc77de8c7de517de177dddd7dda37dd6a7dd307dcf77dcbe7dc867dc4d7dc157d,
        0xbdd7dba67db6e7db377db007dac97da937da5d7da277d9f17d9bb7d9867d9517,
        0xd91c7d8e77d8b27d87e7d84a7d8167d7e37d7af7d77c7d7497d7167d6e37d6b1,
        0x7d67e7d64c7d61b7d5e97d5b77d5867d5557d5247d4f37d4c37d4937d4627d43,
        0x27d4037d3d37d3a47d3747d3457d3167d2e87d2b97d28b7d25d7d22f7d2017d1,
        0xd37d1a67d1787d14b7d11e7d0f17d0c47d0987d06c7d03f7d0137cfe77cfbc7c,
        0xf907cf657cf3a7cf0e7cee37ceb97ce8e7ce647ce397ce0f7cde57cdbb7cd917,
        0xcd687cd3e7cd157ccec7ccc37cc9a7cc717cc497cc207cbf87cbd07cba87cb80,
        0x7cb587cb307cb097cae17caba7ca937ca6c7ca457ca1e7c9f87c9d17c9ab7c98,
        0x57c95f7c9397c9137c8ed7c8c87c8a27c87d7c8587c8337c80e7c7e97c7c47c7,
        0xa07c77b7c7577c7337c70e7c6ea7c6c77c6a37c67f7c65c7c6387c6157c5f27c,
        0x5ce7c5ac7c5897c5667c5437c5217c4fe7c4dc7c4ba7c4987c4767c4547c4327,
        0xc4107c3ef7c3cd7c3ac7c38b7c3697c3487c3277c3077c2e67c2c57c2a57c284,
        0x7c2647c2437c2237c2037c1e37c1c37c1a47c1847c1647c1457c1267c1067c0e,
        0x77c0c87c0a97c08a7c06b7c04d7c02e7c00f7bff17bfd37bfb47bf967bf787bf,
        0x5a7bf3c7bf1e7bf017bee37bec57bea87be8b7be6d7be507be337be167bdf97b,
        0xddc7bdbf7bda37bd867bd6a7bd4d7bd317bd147bcf87bcdc7bcc07bca47bc887,
        0xbc6d7bc517bc357bc1a7bbfe7bbe37bbc77bbac7bb917bb767bb5b7bb407bb25,
        0x7bb0b7baf07bad57babb7baa07ba867ba6c7ba517ba377ba1d7ba037b9e97b9c,
        0xf7b9b67b99c7b9827b9697b94f7b9367b91c7b9037b8ea7b8d17b8b87b89f7b8,
        0x867b86d7b8547b83b7b8237b80a7b7f27b7d97b7c17b7a97b7907b7787b7607b,
        0x7487b7307b7187b7017b6e97b6d17b6b97b6a27b68a7b6737b65c7b6447b62d7,
        0xb6167b5ff7b5e87b5d17b5ba7b5a37b58c7b5767b55f7b5487b5327b51b7b505,
        0x7b4ef7b4d87b4c27b4ac7b4967b4807b46a7b4547b43e7b4297b4137b3fd7b3e,
        0x87b3d27b3bd7b3a77b3927b37c7b3677b3527b33d7b3287b3137b2fe7b2e97b2,
        0xd47b2bf7b2ab7b2967b2827b26d7b2587b2447b2307b21b7b2077b1f37b1df7b,
        0x1cb7b1b77b1a37b18f7b17b7b1677b1537b1407b12c7b1187b1057b0f17b0de7,
        0xb0cb7b0b77b0a47b0917b07e7b06b7b0587b0457b0327b01f7b00c7aff97afe6,
        0x7afd47afc17afaf7af9c7af8a7af777af657af537af407af2e7af1c7af0a7aef,
        0x87aee67aed47aec27aeb07ae9e7ae8d7ae7b7ae697ae587ae467ae357ae237ae,
        0x127ae007adef7adde7adcd7adbb7adaa7ad997ad887ad777ad667ad567ad457a,
        0xd347ad237ad137ad027acf17ace17acd07acc07acb07ac9f7ac8f7ac7f7ac6f7,
        0xac5f7ac4e7ac3e7ac2e7ac1e7ac0f7abff7abef7abdf7abcf7abc07abb07aba1,
        0x7ab917ab827ab727ab637ab537ab447ab357ab267ab167ab077aaf87aae97aad,
        0xa7aacb7aabc7aaad7aa9f7aa907aa817aa737aa647aa557aa477aa387aa2a7aa,
        0x1b7aa0d7a9ff7a9f07a9e27a9d47a9c67a9b87a9aa7a99c7a98e7a9807a9727a,
        0x9647a9567a9497a93b7a92d7a9207a9127a9047a8f77a8e97a8dc7a8cf7a8c17,
        0xa8b47a8a77a89a7a88c7a87f7a8727a8657a8587a84b7a83e7a8327a8257a818,
        0x7a80b7a7ff7a7f27a7e57a7d97a7cc7a7c07a7b37a7a77a79a7a78e7a7827a77,
        0x67a7697a75d7a7517a7457a7397a72d7a7217a7157a7097a6fd7a6f27a6e67a6,
        0xda7a6ce7a6c37a6b77a6ac7a6a07a6957a6897a67e7a6737a6677a65c7a6517a,
        0x6467a63a7a62f7a6247a6197a60e7a6037a5f87a5ed7a5e37a5d87a5cd7a5c27,
        0xa5b87a5ad7a5a27a5987a58d7a5837a5787a56e7a5647a5597a54f7a5457a53b,
        0x7a5307a5267a51c7a5127a5087a4fe7a4f47a4ea7a4e17a4d77a4cd7a4c37a4b,
        0xa7a4b07a4a67a49d7a4937a48a7a4807a4777a46d7a4647a45b7a4517a4487a4,
        0x3f7a4367a42d7a4247a41b7a4127a4097a4007a3f77a3ee7a3e57a3dc7a3d47a,
        0x3cb7a3c27a3ba7a3b17a3a97a3a07a3987a38f7a3877a37e7a3767a36e7a3667,
        0xa35d7a3557a34d7a3457a33d7a3357a32d7a3257a31d7a3157a30d7a3067a2fe,
        0x7a2f67a2ef7a2e77a2df7a2d87a2d07a2c97a2c17a2ba7a2b37a2ab7a2a47a29,
        0xd7a2967a28e7a2877a2807a2797a2727a26b7a2647a25d7a2567a2507a2497a2,
        0x427a23b7a2357a22e7a2277a2217a21a7a2147a20d7a2077a2017a1fa7a1f47a,
        0x1ee7a1e77a1e17a1db7a1d57a1cf7a1c97a1c37a1bd7a1b77a1b17a1ab7a1a67,
        0xa1a07a19a7a1947a18f7a1897a1847a17e7a1787a1737a16e7a1687a1637a15e,
        0x7a1587a1537a14e7a1497a1447a13f7a13a7a1357a1307a12b7a1267a1217a11,
        0xc7a1177a1137a10e7a1097a1057a1007a0fc7a0f77a0f37a0ee7a0ea7a0e67a0,
        0xe17a0dd7a0d97a0d57a0d07a0cc7a0c87a0c47a0c07a0bc7a0b87a0b57a0b17a,
        0x0ad7a0a97a0a67a0a27a09e7a09b7a0977a0947a0907a08d7a0897a0867a0837,
        0xa07f7a07c7a0797a0767a0737a0707a06d7a06a7a0677a0647a0617a05e7a05b,
        0x7a0597a0567a0537a0517a04e7a04b7a0497a0477a0447a0427a03f7a03d7a03,
        0xb7a0397a0367a0347a0327a0307a02e7a02c7a02a7a0287a0277a0257a0237a0,
        0x217a0207a01e7a01c7a01b7a0197a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82ffe82ff882fec82fda82fc282fa482f8182f5882f2982ef582ebb82e7d82e3,
        0x982df182da382d5282cfc82ca282c4482be282b7c82b1482aa882a39829c7829,
        0x52828db82862827e682768826e882667825e482560824da82453823cc8234382,
        0x2b98222f821a4821188208c81fff81f7381ee681e5981dcb81d3e81cb181c248,
        0x1b9781b0a81a7e819f281966818db81850817c58173b816b181628815a081518,
        0x814908140981383812fd81278811f481171810ee8106b80fea80f6980ee980e6,
        0x980deb80d6d80cef80c7380bf780b7c80b0280a8880a0f809978091f808a9808,
        0x33807bd80749806d580662805ef8057d8050c8049c8042d803be8034f802e280,
        0x275802098019d80132800c88005e7fff67ff8d7ff267febf7fe587fdf37fd8d7,
        0xfd297fcc57fc627fbff7fb9d7fb3b7fadb7fa7a7fa1b7f9bb7f95d7f8ff7f8a1,
        0x7f8447f7e87f78c7f7317f6d67f67c7f6227f5c97f5707f5187f4c07f4697f41,
        0x27f3bc7f3667f3117f2bc7f2687f2147f1c17f16e7f11b7f0c97f0787f0277ef,
        0xd67ef867ef367eee77ee987ee497edfb7edae7ed607ed137ecc77ec7b7ec2f7e,
        0xbe47eb997eb4f7eb057eabb7ea727ea297e9e07e9987e9507e9087e8c17e87a7,
        0xe8347e7ee7e7a87e7637e71e7e6d97e6947e6507e60d7e5c97e5867e5437e501,
        0x7e4bf7e47d7e43c7e3fa7e3b97e3797e3397e2f97e2b97e27a7e23a7e1fc7e1b,
        0xd7e17f7e1417e1037e0c67e0897e04c7e00f7dfd37df977df5b7df207dee47de,
        0xa97de6f7de347ddfa7ddc07dd867dd4d7dd147dcdb7dca27dc6a7dc317dbf97d,
        0xbc17db8a7db537db1c7dae57daae7da787da427da0c7d9d67d9a07d96b7d9367,
        0xd9017d8cd7d8987d8647d8307d7fc7d7c97d7957d7627d72f7d6fc7d6ca7d698,
        0x7d6657d6337d6027d5d07d59f7d56e7d53d7d50c7d4db7d4ab7d47a7d44a7d41,
        0xb7d3eb7d3bb7d38c7d35d7d32e7d2ff7d2d07d2a27d2747d2467d2187d1ea7d1,
        0xbc7d18f7d1627d1347d1087d0db7d0ae7d0827d0557d0297cffd7cfd27cfa67c,
        0xf7a7cf4f7cf247cef97cece7cea37ce797ce4e7ce247cdfa7cdd07cda67cd7d7,
        0xcd537cd2a7cd007ccd77ccae7cc867cc5d7cc347cc0c7cbe47cbbc7cb947cb6c,
        0x7cb447cb1c7caf57cace7caa77ca7f7ca597ca327ca0b7c9e57c9be7c9987c97,
        0x27c94c7c9267c9007c8db7c8b57c8907c86a7c8457c8207c7fb7c7d77c7b27c7,
        0x8d7c7697c7457c7207c6fc7c6d87c6b57c6917c66d7c64a7c6267c6037c5e07c,
        0x5bd7c59a7c5777c5557c5327c50f7c4ed7c4cb7c4a97c4877c4657c4437c4217,
        0xc3ff7c3de7c3bc7c39b7c37a7c3597c3387c3177c2f67c2d57c2b57c2947c274,
        0x7c2547c2337c2137c1f37c1d37c1b47c1947c1747c1557c1357c1167c0f77c0d,
        0x87c0b97c09a7c07b7c05c7c03d7c01f7c0007bfe27bfc37bfa57bf877bf697bf,
        0x4b7bf2d7bf0f7bef27bed47beb77be997be7c7be5f7be427be247be077bdeb7b,
        0xdce7bdb17bd947bd787bd5b7bd3f7bd237bd067bcea7bcce7bcb27bc967bc7a7,
        0xbc5f7bc437bc277bc0c7bbf07bbd57bbba7bb9f7bb847bb697bb4e7bb337bb18,
        0x7bafd7bae37bac87baad7ba937ba797ba5e7ba447ba2a7ba107b9f67b9dc7b9c,
        0x27b9a97b98f7b9757b95c7b9427b9297b9107b8f67b8dd7b8c47b8ab7b8927b8,
        0x797b8617b8487b82f7b8177b7fe7b7e67b7cd7b7b57b79d7b7847b76c7b7547b,
        0x73c7b7247b70c7b6f57b6dd7b6c57b6ae7b6967b67f7b6677b6507b6397b6227,
        0xb60a7b5f37b5dc7b5c57b5af7b5987b5817b56a7b5547b53d7b5277b5107b4fa,
        0x7b4e47b4cd7b4b77b4a17b48b7b4757b45f7b4497b4337b41e7b4087b3f27b3d,
        0xd7b3c77b3b27b39c7b3877b3727b35d7b3487b3327b31d7b3087b2f37b2df7b2,
        0xca7b2b57b2a07b28c7b2777b2637b24e7b23a7b2267b2117b1fd7b1e97b1d57b,
        0x1c17b1ad7b1997b1857b1717b15d7b14a7b1367b1227b10f7b0fb7b0e87b0d47,
        0xb0c17b0ae7b09a7b0877b0747b0617b04e7b03b7b0287b0157b0037aff07afdd,
        0x7afca7afb87afa57af937af807af6e7af5c7af497af377af257af137af017aee,
        0xf7aedd7aecb7aeb97aea77ae957ae847ae727ae607ae4f7ae3d7ae2c7ae1a7ae,
        0x097adf87ade67add57adc47adb37ada27ad917ad807ad6f7ad5e7ad4d7ad3c7a,
        0xd2c7ad1b7ad0a7acfa7ace97acd97acc87acb87aca87ac977ac877ac777ac677,
        0xac567ac467ac367ac267ac177ac077abf77abe77abd77abc87abb87aba87ab99,
        0x7ab897ab7a7ab6a7ab5b7ab4c7ab3c7ab2d7ab1e7ab0f7ab007aaf17aae27aad,
        0x37aac47aab57aaa67aa977aa897aa7a7aa6b7aa5d7aa4e7aa407aa317aa237aa,
        0x147aa067a9f87a9e97a9db7a9cd7a9bf7a9b17a9a37a9957a9877a9797a96b7a,
        0x95d7a94f7a9427a9347a9267a9197a90b7a8fe7a8f07a8e37a8d57a8c87a8bb7,
        0xa8ad7a8a07a8937a8867a8797a86c7a85f7a8527a8457a8387a82b7a81e7a812,
        0x7a8057a7f87a7ec7a7df7a7d27a7c67a7b97a7ad7a7a17a7947a7887a77c7a76,
        0xf7a7637a7577a74b7a73f7a7337a7277a71b7a70f7a7037a6f77a6ec7a6e07a6,
        0xd47a6c97a6bd7a6b17a6a67a69a7a68f7a6847a6787a66d7a6627a6567a64b7a,
        0x6407a6357a62a7a61f7a6147a6097a5fe7a5f37a5e87a5dd7a5d27a5c87a5bd7,
        0xa5b27a5a87a59d7a5937a5887a57e7a5737a5697a55f7a5547a54a7a5407a536,
        0x7a52b7a5217a5177a50d7a5037a4f97a4ef7a4e57a4dc7a4d27a4c87a4be7a4b,
        0x57a4ab7a4a17a4987a48e7a4857a47b7a4727a4697a45f7a4567a44d7a4447a4,
        0x3a7a4317a4287a41f7a4167a40d7a4047a3fb7a3f27a3ea7a3e17a3d87a3cf7a,
        0x3c77a3be7a3b57a3ad7a3a47a39c7a3937a38b7a3837a37a7a3727a36a7a3617,
        0xa3597a3517a3497a3417a3397a3317a3297a3217a3197a3117a30a7a3027a2fa,
        0x7a2f27a2eb7a2e37a2dc7a2d47a2cd7a2c57a2be7a2b67a2af7a2a87a2a07a29,
        0x97a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2457a2,
        0x3f7a2387a2317a22b7a2247a21e7a2177a2117a20a7a2047a1fd7a1f77a1f17a,
        0x1eb7a1e47a1de7a1d87a1d27a1cc7a1c67a1c07a1ba7a1b47a1ae7a1a87a1a37,
        0xa19d7a1977a1927a18c7a1867a1817a17b7a1767a1707a16b7a1667a1607a15b,
        0x7a1567a1517a14b7a1467a1417a13c7a1377a1327a12d7a1287a1237a11f7a11,
        0xa7a1157a1107a10c7a1077a1027a0fe7a0f97a0f57a0f07a0ec7a0e87a0e37a0,
        0xdf7a0db7a0d77a0d37a0ce7a0ca7a0c67a0c27a0be7a0ba7a0b77a0b37a0af7a,
        0x0ab7a0a77a0a47a0a07a09c7a0997a0957a0927a08e7a08b7a0887a0847a0817,
        0xa07e7a07b7a0777a0747a0717a06e7a06b7a0687a0657a0627a0607a05d7a05a,
        0x7a0577a0557a0527a04f7a04d7a04a7a0487a0457a0437a0417a03e7a03c7a03,
        0xa7a0387a0357a0337a0317a02f7a02d7a02b7a0297a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 236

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
        checkHeight grid (reachTick 200 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P236
