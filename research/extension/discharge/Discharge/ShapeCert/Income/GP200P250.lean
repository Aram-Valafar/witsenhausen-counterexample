import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867e78679b8671e866738659f864a78638a862538610385f9e85e2985ca,
        0x985b1f8598e857f985663854cc85337851a48501384e8784d0184b7f84a02848,
        0x8b8471b845b08444b842ec841948404183ef583dae83c6e83b33839fe838ce83,
        0x7a38367e8355e834438332c8321b8310e8300582f0182e0182d0582c0d82b198,
        0x2a298293c828548276e8268c825ae824d2823fa823258225382184820b781fee,
        0x81f2781e6381da181ce281c2581b6b81ab3819fd8194a81899817e98173c8169,
        0x1815e8815418149c813f981357812b88121a8117d810e38104a80fb380f1d80e,
        0x8980df680d6580cd680c4780bbb80b2f80aa580a1c809958090f8088a8080680,
        0x78480702806828060380585805098048d804138039980321802a980233801bd8,
        0x0149800d5800637fff17ff817ff117fea27fe347fdc77fd5b7fcef7fc847fc1b,
        0x7fbb27fb497fae27fa7b7fa157f9b07f94b7f8e87f8857f8227f7c17f7607f70,
        0x07f6a07f6417f5e37f5857f5287f4cc7f4707f4157f3ba7f3607f3077f2ae7f2,
        0x567f1fe7f1a77f1517f0fb7f0a57f0507effc7efa87ef557ef027eeb07ee5e7e,
        0xe0d7edbc7ed6b7ed1c7eccc7ec7d7ec2f7ebe17eb937eb467eaf97eaad7ea617,
        0xea167e9cb7e9807e9367e8ec7e8a37e85a7e8127e7c97e7827e73a7e6f37e6ad,
        0x7e6667e6217e5db7e5967e5517e50d7e4c97e4857e4427e3ff7e3bc7e37a7e33,
        0x87e2f67e2b57e2747e2337e1f37e1b37e1737e1337e0f47e0b57e0777e0397df,
        0xfb7dfbd7df807df437df067deca7de8d7de517de167ddda7dd9f7dd657dd2a7d,
        0xcf07dcb67dc7c7dc437dc097dbd07db987db5f7db277daef7dab77da807da497,
        0xda127d9db7d9a47d96e7d9387d9027d8cd7d8977d8627d82d7d7f87d7c47d790,
        0x7d75c7d7287d6f47d6c17d68e7d65b7d6287d5f57d5c37d5917d55f7d52d7d4f,
        0xc7d4ca7d4997d4687d4387d4077d3d77d3a77d3777d3477d3177d2e87d2b97d2,
        0x8a7d25b7d22c7d1fe7d1cf7d1a17d1737d1457d1187d0ea7d0bd7d0907d0637d,
        0x0367d00a7cfdd7cfb17cf857cf597cf2d7cf017ced67ceab7ce807ce557ce2a7,
        0xcdff7cdd57cdaa7cd807cd567cd2c7cd027ccd97ccaf7cc867cc5d7cc347cc0b,
        0x7cbe27cbba7cb917cb697cb417cb197caf17cac97caa27ca7a7ca537ca2c7ca0,
        0x57c9de7c9b77c9907c96a7c9437c91d7c8f77c8d17c8ab7c8857c8607c83a7c8,
        0x157c7f07c7ca7c7a57c7817c75c7c7377c7137c6ee7c6ca7c6a67c6827c65e7c,
        0x63a7c6177c5f37c5d07c5ac7c5897c5667c5437c5207c4fd7c4db7c4b87c4967,
        0xc4737c4517c42f7c40d7c3eb7c3ca7c3a87c3867c3657c3447c3227c3017c2e0,
        0x7c2bf7c29e7c27e7c25d7c23d7c21c7c1fc7c1dc7c1bc7c19c7c17c7c15c7c13,
        0xc7c11d7c0fd7c0de7c0be7c09f7c0807c0617c0427c0237c0047bfe67bfc77bf,
        0xa97bf8a7bf6c7bf4e7bf307bf127bef47bed67beb87be9b7be7d7be607be427b,
        0xe257be087bdeb7bdce7bdb17bd947bd777bd5a7bd3e7bd217bd057bce87bccc7,
        0xbcb07bc947bc787bc5c7bc407bc247bc097bbed7bbd17bbb67bb9b7bb7f7bb64,
        0x7bb497bb2e7bb137baf87badd7bac37baa87ba8d7ba737ba587ba3e7ba247ba0,
        0xa7b9ef7b9d57b9bb7b9a27b9887b96e7b9547b93b7b9217b9087b8ee7b8d57b8,
        0xbc7b8a37b88a7b8717b8587b83f7b8267b80d7b7f57b7dc7b7c37b7ab7b7937b,
        0x77a7b7627b74a7b7327b71a7b7027b6ea7b6d27b6ba7b6a37b68b7b6737b65c7,
        0xb6457b62d7b6167b5ff7b5e77b5d07b5b97b5a27b58c7b5757b55e7b5477b531,
        0x7b51a7b5037b4ed7b4d77b4c07b4aa7b4947b47e7b4687b4527b43c7b4267b41,
        0x07b3fa7b3e47b3cf7b3b97b3a47b38e7b3797b3637b34e7b3397b3247b30f7b2,
        0xfa7b2e57b2d07b2bb7b2a67b2917b27d7b2687b2537b23f7b22a7b2167b2027b,
        0x1ed7b1d97b1c57b1b17b19d7b1897b1757b1617b14d7b1397b1267b1127b0fe7,
        0xb0eb7b0d77b0c47b0b07b09d7b08a7b0777b0637b0507b03d7b02a7b0177b004,
        0x7aff27afdf7afcc7afb97afa77af947af827af6f7af5d7af4a7af387af267af1,
        0x47af017aeef7aedd7aecb7aeb97aea77ae957ae847ae727ae607ae4f7ae3d7ae,
        0x2b7ae1a7ae087adf77ade67add47adc37adb27ada17ad907ad7f7ad6e7ad5d7a,
        0xd4c7ad3b7ad2a7ad197ad097acf87ace77acd77acc67acb67aca57ac957ac857,
        0xac747ac647ac547ac447ac347ac247ac147ac047abf47abe47abd47abc57abb5,
        0x7aba57ab967ab867ab777ab677ab587ab487ab397ab2a7ab1a7ab0b7aafc7aae,
        0xd7aade7aacf7aac07aab17aaa27aa937aa847aa767aa677aa587aa4a7aa3b7aa,
        0x2d7aa1e7aa107aa017a9f37a9e57a9d67a9c87a9ba7a9ac7a99e7a9907a9827a,
        0x9747a9667a9587a94a7a93d7a92f7a9217a9147a9067a8f87a8eb7a8dd7a8d07,
        0xa8c37a8b57a8a87a89b7a88d7a8807a8737a8667a8597a84c7a83f7a8327a825,
        0x7a8187a80c7a7ff7a7f27a7e67a7d97a7cc7a7c07a7b37a7a77a79a7a78e7a78,
        0x27a7757a7697a75d7a7517a7457a7397a72d7a7217a7157a7097a6fd7a6f17a6,
        0xe57a6d97a6ce7a6c27a6b67a6ab7a69f7a6947a6887a67d7a6727a6667a65b7a,
        0x6507a6447a6397a62e7a6237a6187a60d7a6027a5f77a5ec7a5e17a5d67a5cb7,
        0xa5c17a5b67a5ab7a5a17a5967a58c7a5817a5777a56c7a5627a5577a54d7a543,
        0x7a5397a52e7a5247a51a7a5107a5067a4fc7a4f27a4e87a4de7a4d47a4cb7a4c,
        0x17a4b77a4ae7a4a47a49a7a4917a4877a47e7a4747a46b7a4617a4587a44f7a4,
        0x467a43c7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3eb7a3e27a3da7a,
        0x3d17a3c87a3bf7a3b77a3ae7a3a67a39d7a3957a38c7a3847a37b7a3737a36b7,
        0xa3637a35a7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30a7a303,
        0x7a2fb7a2f37a2eb7a2e47a2dc7a2d57a2cd7a2c67a2be7a2b77a2af7a2a87a2a,
        0x17a2997a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2,
        0x457a23f7a2387a2317a22b7a2247a21d7a2177a2107a20a7a2047a1fd7a1f77a,
        0x1f17a1ea7a1e47a1de7a1d87a1d27a1cc7a1c67a1c07a1ba7a1b47a1ae7a1a87,
        0xa1a27a19c7a1977a1917a18b7a1867a1807a17b7a1757a1707a16a7a1657a160,
        0x7a15a7a1557a1507a14b7a1467a1407a13b7a1367a1317a12c7a1287a1237a11,
        0xe7a1197a1147a1107a10b7a1067a1027a0fd7a0f97a0f47a0f07a0eb7a0e77a0,
        0xe37a0de7a0da7a0d67a0d27a0ce7a0c97a0c57a0c17a0bd7a0ba7a0b67a0b27a,
        0x0ae7a0aa7a0a77a0a37a09f7a09c7a0987a0947a0917a08e7a08a7a0877a0837,
        0xa0807a07d7a07a7a0777a0737a0707a06d7a06a7a0677a0647a0627a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0457a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02d7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867f3867c08675c866c8866088652286417862ed861a98604e85ee185d6685be,
        0x185a54858c18572b85594853fe8526a850d884f4a84dc184c3d84abe84944847,
        0xd184663844fb843998423e840e883f9983e5083d0d83bcf83a96839648383783,
        0x70f835ed834cf833b6832a2831938308882f8282e8082d8282c8882b9282aa08,
        0x29b2828c7827e0826fc8261c8253f824658238f822bb821eb8211d8205281f8a,
        0x81ec481e0181d4181c8381bc781b0e81a57819a3818f18184081792816e68163,
        0xc81594814ee8144a813a88130781268811cb811308109680ffe80f6880ed380e,
        0x3f80dae80d1d80c8e80c0180b7480aea80a60809d880951808cc80848807c480,
        0x743806c280642805c480547804cb80450803d68035d802e58026e801f8801838,
        0x010f8009c8002a7ffb97ff497fed97fe6b7fdfd7fd907fd257fcb97fc4f7fbe6,
        0x7fb7d7fb157faae7fa487f9e27f97e7f9197f8b67f8537f7f17f7907f7307f6d,
        0x07f6707f6127f5b47f5577f4fa7f49e7f4427f3e77f38d7f3347f2da7f2827f2,
        0x2a7f1d37f17c7f1267f0d07f07b7f0267efd27ef7e7ef2b7eed97ee877ee357e,
        0xde47ed937ed437ecf47eca57ec567ec087ebba7eb6c7eb1f7ead37ea877ea3b7,
        0xe9f07e9a57e95b7e9117e8c87e87e7e8367e7ed7e7a57e75e7e7177e6d07e68a,
        0x7e6437e5fe7e5b87e5747e52f7e4eb7e4a77e4637e4207e3dd7e39b7e3597e31,
        0x77e2d57e2947e2537e2137e1d37e1937e1537e1147e0d57e0967e0587e01a7df,
        0xdc7df9e7df617df247dee87deab7de6f7de347ddf87ddbd7dd827dd477dd0d7d,
        0xcd37dc997dc5f7dc267dbed7dbb47db7b7db437db0b7dad37da9b7da647da2d7,
        0xd9f67d9bf7d9897d9537d91d7d8e77d8b27d87d7d8487d8137d7de7d7aa7d776,
        0x7d7427d70e7d6db7d6a77d6747d6417d60f7d5dc7d5aa7d5787d5467d5157d4e,
        0x37d4b27d4817d4507d41f7d3ef7d3bf7d38f7d35f7d32f7d3007d2d07d2a17d2,
        0x727d2437d2157d1e67d1b87d18a7d15c7d12e7d1017d0d47d0a67d0797d04d7d,
        0x0207cff37cfc77cf9b7cf6f7cf437cf177ceec7cec07ce957ce6a7ce3f7ce147,
        0xcdea7cdbf7cd957cd6b7cd417cd177cced7ccc47cc9b7cc717cc487cc1f7cbf7,
        0x7cbce7cba57cb7d7cb557cb2d7cb057cadd7cab57ca8e7ca667ca3f7ca187c9f,
        0x17c9ca7c9a37c97d7c9567c9307c90a7c8e47c8be7c8987c8727c84d7c8277c8,
        0x027c7dd7c7b87c7937c76e7c74a7c7257c7017c6dc7c6b87c6947c6707c64c7c,
        0x6287c6057c5e17c5be7c59b7c5777c5547c5327c50f7c4ec7c4c97c4a77c4857,
        0xc4627c4407c41e7c3fc7c3da7c3b97c3977c3767c3547c3337c3127c2f17c2d0,
        0x7c2af7c28e7c26d7c24d7c22c7c20c7c1ec7c1cc7c1ac7c18c7c16c7c14c7c12,
        0xc7c10d7c0ed7c0ce7c0af7c0907c0707c0517c0337c0147bff57bfd67bfb87bf,
        0x9a7bf7b7bf5d7bf3f7bf217bf037bee57bec77bea97be8c7be6e7be517be347b,
        0xe167bdf97bddc7bdbf7bda27bd857bd697bd4c7bd2f7bd137bcf77bcda7bcbe7,
        0xbca27bc867bc6a7bc4e7bc327bc167bbfb7bbdf7bbc47bba87bb8d7bb727bb57,
        0x7bb3b7bb207bb067baeb7bad07bab57ba9b7ba807ba667ba4b7ba317ba177b9f,
        0xd7b9e27b9c87b9af7b9957b97b7b9617b9487b92e7b9147b8fb7b8e27b8c87b8,
        0xaf7b8967b87d7b8647b84b7b8327b81a7b8017b7e87b7d07b7b77b79f7b7867b,
        0x76e7b7567b73e7b7267b70e7b6f67b6de7b6c67b6ae7b6977b67f7b6687b6507,
        0xb6397b6227b60a7b5f37b5dc7b5c57b5ae7b5977b5807b5697b5537b53c7b525,
        0x7b50f7b4f87b4e27b4cb7b4b57b49f7b4897b4737b45d7b4477b4317b41b7b40,
        0x57b3ef7b3da7b3c47b3ae7b3997b3847b36e7b3597b3447b32e7b3197b3047b2,
        0xef7b2da7b2c57b2b07b29c7b2877b2727b25e7b2497b2357b2207b20c7b1f87b,
        0x1e37b1cf7b1bb7b1a77b1937b17f7b16b7b1577b1437b1307b11c7b1087b0f57,
        0xb0e17b0ce7b0ba7b0a77b0947b0807b06d7b05a7b0477b0347b0217b00e7affb,
        0x7afe87afd57afc37afb07af9d7af8b7af787af667af547af417af2f7af1d7af0,
        0xa7aef87aee67aed47aec27aeb07ae9e7ae8d7ae7b7ae697ae577ae467ae347ae,
        0x237ae117ae007adee7addd7adcc7adbb7ada97ad987ad877ad767ad657ad547a,
        0xd437ad337ad227ad117ad007acf07acdf7accf7acbe7acae7ac9d7ac8d7ac7d7,
        0xac6c7ac5c7ac4c7ac3c7ac2c7ac1c7ac0c7abfc7abec7abdc7abcc7abbd7abad,
        0x7ab9d7ab8e7ab7e7ab6f7ab5f7ab507ab417ab317ab227ab137ab047aaf47aae,
        0x57aad67aac77aab87aaaa7aa9b7aa8c7aa7d7aa6e7aa607aa517aa427aa347aa,
        0x257aa177aa097a9fa7a9ec7a9de7a9cf7a9c17a9b37a9a57a9977a9897a97b7a,
        0x96d7a95f7a9517a9437a9367a9287a91a7a90d7a8ff7a8f27a8e47a8d77a8c97,
        0xa8bc7a8af7a8a17a8947a8877a87a7a86d7a8607a8537a8467a8397a82c7a81f,
        0x7a8127a8057a7f97a7ec7a7df7a7d37a7c67a7ba7a7ad7a7a17a7947a7887a77,
        0xc7a76f7a7637a7577a74b7a73f7a7337a7277a71b7a70f7a7037a6f77a6eb7a6,
        0xdf7a6d47a6c87a6bc7a6b17a6a57a69a7a68e7a6837a6777a66c7a6607a6557a,
        0x64a7a63f7a6347a6287a61d7a6127a6077a5fc7a5f17a5e77a5dc7a5d17a5c67,
        0xa5bb7a5b17a5a67a59b7a5917a5867a57c7a5717a5677a55d7a5527a5487a53e,
        0x7a5347a5297a51f7a5157a50b7a5017a4f77a4ed7a4e37a4d97a4d07a4c67a4b,
        0xc7a4b27a4a97a49f7a4957a48c7a4827a4797a4707a4667a45d7a4537a44a7a4,
        0x417a4387a42f7a4267a41c7a4137a40a7a4017a3f87a3f07a3e77a3de7a3d57a,
        0x3cc7a3c47a3bb7a3b27a3aa7a3a17a3997a3907a3887a3807a3777a36f7a3677,
        0xa35e7a3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3067a2ff,
        0x7a2f77a2ef7a2e87a2e07a2d87a2d17a2c97a2c27a2ba7a2b37a2ac7a2a47a29,
        0xd7a2967a28f7a2887a2807a2797a2727a26b7a2647a25d7a2567a2507a2497a2,
        0x427a23b7a2357a22e7a2277a2217a21a7a2147a20d7a2077a2007a1fa7a1f47a,
        0x1ed7a1e77a1e17a1db7a1d57a1cf7a1c97a1c37a1bd7a1b77a1b17a1ab7a1a57,
        0xa19f7a19a7a1947a18e7a1897a1837a17d7a1787a1727a16d7a1687a1627a15d,
        0x7a1587a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1177a1127a10d7a1097a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cc7a0c77a0c37a0bf7a0bc7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07f7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0327a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 250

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
        checkHeight grid (reachTick 200 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P250
