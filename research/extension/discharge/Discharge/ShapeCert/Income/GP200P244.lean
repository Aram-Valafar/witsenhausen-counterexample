import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ff684fd884fa684f6084f0884e9f84e2484d9a84d0084c5884ba484ae,
        0x484a1a8494684869847868469c845ad844ba843c2842c7841ca840cc83fcb83e,
        0xca83dc983cc783bc783ac6839c7838c9837cc836d1835d8834e0833eb832f883,
        0x206831188302b82f4182e5982d7382c9082bb082ad1829f68291c82845827708,
        0x269e825ce82501824358236c822a6821e18211f8205e81fa181ee581e2b81d73,
        0x81cbd81c0981b5781aa7819f98194d818a2817fa81753816ae8160a81569814c,
        0x98142a8138d812f281258811c081129810948100080f6d80edc80e4d80dbe80d,
        0x3180ca680c1b80b9280b0a80a83809fe8097a808f780875807f480774806f580,
        0x678805fb80580805058048c804148039c80326802b08023c801c880155800e48,
        0x0073800037ff937ff257feb87fe4b7fddf7fd747fd0a7fca07fc387fbd07fb69,
        0x7fb027fa9d7fa387f9d37f9707f90d7f8ab7f8497f7e87f7887f7297f6ca7f66,
        0xc7f60e7f5b17f5557f4f97f49e7f4437f3e97f3907f3377f2df7f2877f2307f1,
        0xd97f1837f12e7f0d97f0847f0307efdd7ef8a7ef377eee57ee947ee437edf27e,
        0xda27ed527ed037ecb47ec667ec187ebcb7eb7e7eb327eae67ea9a7ea4f7ea047,
        0xe9ba7e9707e9267e8dd7e8947e84c7e8047e7bc7e7757e72e7e6e77e6a17e65b,
        0x7e6167e5d17e58c7e5487e5047e4c07e47d7e43a7e3f87e3b57e3737e3327e2f,
        0x07e2af7e26f7e22e7e1ee7e1af7e16f7e1307e0f17e0b37e0757e0377dff97df,
        0xbc7df7f7df427df057dec97de8d7de527de167dddb7dda07dd667dd2b7dcf17d,
        0xcb87dc7e7dc457dc0c7dbd37db9b7db627db2a7daf37dabb7da847da4d7da167,
        0xd9df7d9a97d9737d93d7d9077d8d27d89d7d8687d8337d7ff7d7ca7d7967d762,
        0x7d72f7d6fb7d6c87d6957d6627d62f7d5fd7d5cb7d5997d5677d5357d5047d4d,
        0x37d4a27d4717d4407d4107d3e07d3b07d3807d3507d3217d2f17d2c27d2937d2,
        0x647d2367d2077d1d97d1ab7d17d7d1507d1227d0f57d0c77d09a7d06e7d0417d,
        0x0147cfe87cfbc7cf907cf647cf387cf0d7cee17ceb67ce8b7ce607ce357ce0b7,
        0xcde07cdb67cd8c7cd627cd387cd0e7cce57ccbb7cc927cc697cc407cc177cbef,
        0x7cbc67cb9e7cb757cb4d7cb257cafe7cad67caae7ca877ca607ca397ca117c9e,
        0xb7c9c47c99d7c9777c9507c92a7c9047c8de7c8b87c8937c86d7c8487c8227c7,
        0xfd7c7d87c7b37c78e7c7697c7457c7207c6fc7c6d87c6b47c6907c66c7c6487c,
        0x6247c6017c5dd7c5ba7c5977c5747c5517c52e7c50b7c4e97c4c67c4a47c4827,
        0xc45f7c43d7c41b7c3f97c3d87c3b67c3957c3737c3527c3317c30f7c2ee7c2ce,
        0x7c2ad7c28c7c26b7c24b7c22b7c20a7c1ea7c1ca7c1aa7c18a7c16a7c14b7c12,
        0xb7c10b7c0ec7c0cd7c0ae7c08e7c06f7c0507c0327c0137bff47bfd67bfb77bf,
        0x997bf7b7bf5c7bf3e7bf207bf027bee47bec77bea97be8c7be6e7be517be337b,
        0xe167bdf97bddc7bdbf7bda27bd857bd697bd4c7bd307bd137bcf77bcdb7bcbe7,
        0xbca27bc867bc6a7bc4e7bc337bc177bbfb7bbe07bbc47bba97bb8e7bb737bb57,
        0x7bb3c7bb217bb077baec7bad17bab67ba9c7ba817ba677ba4c7ba327ba187b9f,
        0xe7b9e47b9ca7b9b07b9967b97c7b9637b9497b92f7b9167b8fd7b8e37b8ca7b8,
        0xb17b8987b87f7b8667b84d7b8347b81b7b8037b7ea7b7d27b7b97b7a17b7887b,
        0x7707b7587b7407b7287b7107b6f87b6e07b6c87b6b17b6997b6817b66a7b6537,
        0xb63b7b6247b60d7b5f57b5de7b5c77b5b07b5997b5837b56c7b5557b53e7b528,
        0x7b5117b4fb7b4e47b4ce7b4b87b4a27b48b7b4757b45f7b4497b4337b41e7b40,
        0x87b3f27b3dc7b3c77b3b17b39c7b3867b3717b35c7b3467b3317b31c7b3077b2,
        0xf27b2dd7b2c87b2b37b29f7b28a7b2757b2617b24c7b2387b2237b20f7b1fb7b,
        0x1e67b1d27b1be7b1aa7b1967b1827b16e7b15a7b1467b1337b11f7b10b7b0f87,
        0xb0e47b0d17b0bd7b0aa7b0977b0847b0707b05d7b04a7b0377b0247b0117affe,
        0x7afec7afd97afc67afb37afa17af8e7af7c7af697af577af457af327af207af0,
        0xe7aefc7aeea7aed87aec67aeb47aea27ae907ae7e7ae6d7ae5b7ae497ae387ae,
        0x267ae157ae037adf27ade17adcf7adbe7adad7ad9c7ad8b7ad7a7ad697ad587a,
        0xd477ad367ad257ad157ad047acf37ace37acd27acc27acb17aca17ac917ac807,
        0xac707ac607ac507ac407ac307ac207ac107ac007abf07abe07abd07abc07abb1,
        0x7aba17ab927ab827ab737ab637ab547ab447ab357ab267ab177ab077aaf87aae,
        0x97aada7aacb7aabc7aaad7aa9e7aa907aa817aa727aa637aa557aa467aa387aa,
        0x297aa1b7aa0c7a9fe7a9f07a9e17a9d37a9c57a9b77a9a97a99b7a98d7a97f7a,
        0x9717a9637a9557a9477a9397a92c7a91e7a9107a9037a8f57a8e87a8da7a8cd7,
        0xa8c07a8b27a8a57a8987a88b7a87d7a8707a8637a8567a8497a83c7a82f7a823,
        0x7a8167a8097a7fc7a7f07a7e37a7d67a7ca7a7bd7a7b17a7a47a7987a78c7a77,
        0xf7a7737a7677a75b7a74e7a7427a7367a72a7a71e7a7127a7067a6fb7a6ef7a6,
        0xe37a6d77a6cc7a6c07a6b47a6a97a69d7a6927a6867a67b7a66f7a6647a6597a,
        0x64e7a6427a6377a62c7a6217a6167a60b7a6007a5f57a5ea7a5df7a5d47a5ca7,
        0xa5bf7a5b47a5aa7a59f7a5947a58a7a57f7a5757a56a7a5607a5567a54b7a541,
        0x7a5377a52d7a5237a5197a50f7a5047a4fb7a4f17a4e77a4dd7a4d37a4c97a4b,
        0xf7a4b67a4ac7a4a27a4997a48f7a4867a47c7a4737a4697a4607a4577a44e7a4,
        0x447a43b7a4327a4297a4207a4177a40e7a4057a3fc7a3f37a3ea7a3e17a3d87a,
        0x3d07a3c77a3be7a3b67a3ad7a3a57a39c7a3947a38b7a3837a37a7a3727a36a7,
        0xa3627a3597a3517a3497a3417a3397a3317a3297a3217a3197a3117a3097a302,
        0x7a2fa7a2f27a2ea7a2e37a2db7a2d47a2cc7a2c57a2bd7a2b67a2af7a2a77a2a,
        0x07a2997a2917a28a7a2837a27c7a2757a26e7a2677a2607a2597a2527a24c7a2,
        0x457a23e7a2377a2317a22a7a2237a21d7a2167a2107a2097a2037a1fd7a1f67a,
        0x1f07a1ea7a1e47a1dd7a1d77a1d17a1cb7a1c57a1bf7a1b97a1b37a1ad7a1a77,
        0xa1a27a19c7a1967a1917a18b7a1857a1807a17a7a1757a16f7a16a7a1657a15f,
        0x7a15a7a1557a14f7a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11,
        0xd7a1197a1147a10f7a10b7a1067a1017a0fd7a0f87a0f47a0ef7a0eb7a0e77a0,
        0xe27a0de7a0da7a0d67a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09b7a0987a0947a0917a08d7a08a7a0877a0837,
        0xa0807a07d7a07a7a0767a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0327a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffb84fe784fbf84f8384f3484ed384e6184dde84d4c84cac84bfd84b4384a7,
        0xe849af848d7847f78471084624845328443c84343842488414a8404a83f4983e,
        0x4883d4783c4683b4583a4583946838498374d836538355b83464833708327e83,
        0x18e830a082fb582ecc82de582d0182c1f82b3f82a6382988828b0827da827068,
        0x2635825678249a823d082308822438217f820be81fff81f4281e8781dce81d17,
        0x81c6381bb081aff81a50819a2818f78184e817a6817008165c815b9815188147,
        0x9813db8133f812a58120c81174810de8104980fb680f2580e9480e0580d7880c,
        0xeb80c6080bd680b4e80ac680a40809bc80938808b580834807b480734806b680,
        0x639805bd80542804c980450803d880361802eb80276802028018f8011c800ab8,
        0x003a7ffcb7ff5c7feee7fe817fe157fda97fd3f7fcd57fc6c7fc047fb9c7fb35,
        0x7facf7fa6a7fa057f9a17f93e7f8dc7f87a7f8197f7b87f7587f6f97f69b7f63,
        0xd7f5df7f5837f5277f4cb7f4707f4167f3bc7f3637f30b7f2b37f25b7f2047f1,
        0xae7f1587f1037f0ae7f05a7f0067efb37ef607ef0e7eebc7ee6b7ee1a7edca7e,
        0xd7a7ed2b7ecdc7ec8d7ec3f7ebf27eba47eb587eb0b7eac07ea747ea297e9df7,
        0xe9947e94b7e9017e8b87e8707e8287e7e07e7987e7517e70b7e6c47e67e7e639,
        0x7e5f37e5af7e56a7e5267e4e27e49f7e45c7e4197e3d67e3947e3527e3117e2d,
        0x07e28f7e24e7e20e7e1ce7e18f7e1507e1117e0d27e0947e0567e0187dfda7df,
        0x9d7df607df247dee77deab7de6f7de347ddf97ddbe7dd837dd497dd0e7dcd47d,
        0xc9b7dc617dc287dbef7dbb77db7e7db467db0e7dad77da9f7da687da317d9fb7,
        0xd9c47d98e7d9587d9227d8ed7d8b77d8827d84d7d8197d7e47d7b07d77c7d748,
        0x7d7157d6e17d6ae7d67b7d6497d6167d5e47d5b27d5807d54e7d51d7d4eb7d4b,
        0xa7d4897d4597d4287d3f87d3c87d3987d3687d3387d3097d2da7d2ab7d27c7d2,
        0x4d7d21f7d1f07d1c27d1947d1667d1397d10b7d0de7d0b17d0847d0577d02b7c,
        0xffe7cfd27cfa67cf7a7cf4e7cf227cef77cecc7cea17ce767ce4b7ce207cdf67,
        0xcdcb7cda17cd777cd4d7cd237ccfa7ccd07cca77cc7e7cc557cc2c7cc037cbda,
        0x7cbb27cb8a7cb617cb397cb117caea7cac27ca9b7ca737ca4c7ca257c9fe7c9d,
        0x77c9b17c98a7c9647c93d7c9177c8f17c8cb7c8a57c8807c85a7c8357c8107c7,
        0xea7c7c57c7a17c77c7c7577c7337c70e7c6ea7c6c67c6a27c67e7c65a7c6367c,
        0x6137c5ef7c5cc7c5a97c5857c5627c53f7c51d7c4fa7c4d77c4b57c4937c4707,
        0xc44e7c42c7c40a7c3e97c3c77c3a57c3847c3627c3417c3207c2ff7c2de7c2bd,
        0x7c29c7c27c7c25b7c23b7c21a7c1fa7c1da7c1ba7c19a7c17a7c15a7c13b7c11,
        0xb7c0fc7c0dc7c0bd7c09e7c07f7c0607c0417c0227c0047bfe57bfc67bfa87bf,
        0x8a7bf6b7bf4d7bf2f7bf117bef37bed67beb87be9a7be7d7be5f7be427be257b,
        0xe087bdeb7bdce7bdb17bd947bd777bd5a7bd3e7bd217bd057bce97bccc7bcb07,
        0xbc947bc787bc5c7bc417bc257bc097bbee7bbd27bbb77bb9b7bb807bb657bb4a,
        0x7bb2f7bb147baf97bade7bac47baa97ba8e7ba747ba5a7ba3f7ba257ba0b7b9f,
        0x17b9d77b9bd7b9a37b9897b96f7b9567b93c7b9237b9097b8f07b8d77b8be7b8,
        0xa47b88b7b8727b8597b8417b8287b80f7b7f67b7de7b7c57b7ad7b7957b77c7b,
        0x7647b74c7b7347b71c7b7047b6ec7b6d47b6bd7b6a57b68d7b6767b65e7b6477,
        0xb62f7b6187b6017b5ea7b5d37b5bc7b5a57b58e7b5777b5607b54a7b5337b51c,
        0x7b5067b4f07b4d97b4c37b4ad7b4967b4807b46a7b4547b43e7b4287b4137b3f,
        0xd7b3e77b3d27b3bc7b3a67b3917b37c7b3667b3517b33c7b3277b3127b2fd7b2,
        0xe87b2d37b2be7b2a97b2947b2807b26b7b2567b2427b22e7b2197b2057b1f17b,
        0x1dc7b1c87b1b47b1a07b18c7b1787b1647b1507b13d7b1297b1157b1027b0ee7,
        0xb0db7b0c77b0b47b0a07b08d7b07a7b0677b0547b0417b02e7b01b7b0087aff5,
        0x7afe27afcf7afbd7afaa7af987af857af737af607af4e7af3b7af297af177af0,
        0x57aef37aee17aecf7aebd7aeab7ae997ae877ae757ae647ae527ae417ae2f7ae,
        0x1d7ae0c7adfb7ade97add87adc77adb67ada47ad937ad827ad717ad607ad4f7a,
        0xd3f7ad2e7ad1d7ad0c7acfc7aceb7acdb7acca7acba7aca97ac997ac887ac787,
        0xac687ac587ac487ac387ac287ac187ac087abf87abe87abd87abc87abb97aba9,
        0x7ab997ab8a7ab7a7ab6b7ab5b7ab4c7ab3d7ab2d7ab1e7ab0f7ab007aaf17aae,
        0x27aad37aac47aab57aaa67aa977aa887aa797aa6b7aa5c7aa4e7aa3f7aa307aa,
        0x227aa147aa057a9f77a9e97a9da7a9cc7a9be7a9b07a9a27a9947a9867a9787a,
        0x96a7a95c7a94e7a9407a9337a9257a9177a90a7a8fc7a8ef7a8e17a8d47a8c67,
        0xa8b97a8ac7a89e7a8917a8847a8777a86a7a85d7a8507a8437a8367a8297a81c,
        0x7a80f7a8037a7f67a7e97a7dd7a7d07a7c47a7b77a7ab7a79e7a7927a7857a77,
        0x97a76d7a7617a7557a7487a73c7a7307a7247a7187a70c7a7017a6f57a6e97a6,
        0xdd7a6d17a6c67a6ba7a6ae7a6a37a6977a68c7a6817a6757a66a7a65e7a6537a,
        0x6487a63d7a6327a6267a61b7a6107a6057a5fa7a5f07a5e57a5da7a5cf7a5c47,
        0xa5ba7a5af7a5a47a59a7a58f7a5857a57a7a5707a5657a55b7a5517a5467a53c,
        0x7a5327a5287a51e7a5147a50a7a5007a4f67a4ec7a4e27a4d87a4ce7a4c47a4b,
        0xb7a4b17a4a77a49e7a4947a48b7a4817a4787a46e7a4657a45b7a4527a4497a4,
        0x407a4367a42d7a4247a41b7a4127a4097a4007a3f77a3ee7a3e67a3dd7a3d47a,
        0x3cb7a3c37a3ba7a3b17a3a97a3a07a3987a38f7a3877a37f7a3767a36e7a3667,
        0xa35d7a3557a34d7a3457a33d7a3357a32d7a3257a31d7a3157a30d7a3057a2fe,
        0x7a2f67a2ee7a2e77a2df7a2d77a2d07a2c87a2c17a2ba7a2b27a2ab7a2a47a29,
        0xc7a2957a28e7a2877a2807a2797a2727a26b7a2647a25d7a2567a24f7a2487a2,
        0x417a23b7a2347a22d7a2277a2207a21a7a2137a20d7a2067a2007a1f97a1f37a,
        0x1ed7a1e77a1e07a1da7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1aa7a1a57,
        0xa19f7a1997a1937a18e7a1887a1837a17d7a1777a1727a16d7a1677a1627a15d,
        0x7a1577a1527a14d7a1487a1437a13e7a1387a1337a12f7a12a7a1257a1207a11,
        0xb7a1167a1127a10d7a1087a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e47a0,
        0xe07a0dc7a0d87a0d47a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b47a0b07a,
        0x0ac7a0a87a0a47a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0317a02f7a02d7a02b7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 244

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
        checkHeight grid (reachTick 200 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P244
