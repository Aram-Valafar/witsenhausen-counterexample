import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086fdd86f7686ecd86de786ccc86b8686a1386885866dc8651f863548618,
        0x285faa85dcf85bf385a1c858488567c854b4852f48513b84f8c84de484c4484a,
        0xac8491e8479784618844a184332841cb8406c83f1383dc283c7783b33839f683,
        0x8be8378d836618353b8341b83300831ea830d982fcd82ec582dc282cc482bc98,
        0x2ad3829e1828f382808827218263e8255e82481823a8822d2821ff8212f82062,
        0x81f9881ed181e0c81d4a81c8a81bcd81b1381a5b819a5818f18184081791816e,
        0x48163981590814e981444813a0812ff81260811c2811268108c80ff380f5c80e,
        0xc680e3380da080d0f80c8080bf280b6580ada80a50809c880941808bb8083680,
        0x7b380731806b080630805b180534804b88043c803c280349802d18025a801e48,
        0x016f800fb80088800157ffa47ff347fec47fe567fde87fd7b7fd0f7fca47fc3a,
        0x7fbd07fb687fb007fa997fa327f9cd7f9687f9047f8a07f83d7f7db7f77a7f71,
        0xa7f6ba7f65a7f5fc7f59e7f5407f4e47f4887f42c7f3d17f3777f31d7f2c47f2,
        0x6c7f2147f1bd7f1667f1107f0ba7f0657f0107efbc7ef697ef157eec37ee717e,
        0xe1f7edce7ed7e7ed2e7ecde7ec8f7ec407ebf27eba47eb577eb0a7eabd7ea717,
        0xea267e9db7e9907e9467e8fc7e8b27e8697e8207e7d87e7907e7497e7027e6bb,
        0x7e6757e62f7e5e97e5a47e55f7e51a7e4d67e4927e44f7e40c7e3c97e3867e34,
        0x47e3027e2c17e2807e23f7e1fe7e1be7e17e7e13f7e1007e0c17e0827e0447e0,
        0x067dfc87df8b7df4d7df117ded47de987de5c7de207dde57dda97dd6f7dd347d,
        0xcfa7dcbf7dc867dc4c7dc137dbda7dba17db687db307daf87dac07da897da517,
        0xda1a7d9e37d9ad7d9777d9407d90a7d8d57d89f7d86a7d8357d8007d7cc7d798,
        0x7d7647d7307d6fc7d6c97d6957d6627d6307d5fd7d5cb7d5987d5667d5357d50,
        0x37d4d27d4a07d46f7d43f7d40e7d3de7d3ad7d37d7d34e7d31e7d2ee7d2bf7d2,
        0x907d2617d2327d2047d1d57d1a77d1797d14b7d11e7d0f07d0c37d0967d0697d,
        0x03c7d00f7cfe37cfb77cf8a7cf5e7cf337cf077cedc7ceb07ce857ce5a7ce2f7,
        0xce047cdda7cdb07cd857cd5b7cd317cd077ccde7ccb47cc8b7cc627cc397cc10,
        0x7cbe77cbbe7cb967cb6e7cb467cb1d7caf67cace7caa67ca7f7ca577ca307ca0,
        0x97c9e27c9bb7c9957c96e7c9487c9217c8fb7c8d57c8af7c8897c8647c83e7c8,
        0x197c7f47c7cf7c7aa7c7857c7607c73b7c7177c6f27c6ce7c6aa7c6867c6627c,
        0x63e7c61a7c5f77c5d37c5b07c58d7c56a7c5477c5247c5017c4de7c4bc7c4997,
        0xc4777c4557c4337c4117c3ef7c3cd7c3ab7c38a7c3687c3477c3267c3047c2e3,
        0x7c2c37c2a27c2817c2607c2407c21f7c1ff7c1df7c1bf7c19f7c17f7c15f7c13,
        0xf7c1207c1007c0e17c0c17c0a27c0837c0647c0457c0267c0077bfe97bfca7bf,
        0xac7bf8d7bf6f7bf517bf327bf147bef77bed97bebb7be9d7be807be627be457b,
        0xe277be0a7bded7bdd07bdb37bd967bd797bd5d7bd407bd247bd077bceb7bcce7,
        0xbcb27bc967bc7a7bc5e7bc427bc277bc0b7bbef7bbd47bbb87bb9d7bb827bb66,
        0x7bb4b7bb307bb157bafa7badf7bac57baaa7ba8f7ba757ba5a7ba407ba267ba0,
        0xc7b9f27b9d77b9bd7b9a47b98a7b9707b9567b93d7b9237b90a7b8f07b8d77b8,
        0xbe7b8a57b88b7b8727b85a7b8417b8287b80f7b7f67b7de7b7c57b7ad7b7947b,
        0x77c7b7647b74c7b7347b71c7b7047b6ec7b6d47b6bc7b6a47b68d7b6757b65e7,
        0xb6467b62f7b6187b6007b5e97b5d27b5bb7b5a47b58d7b5767b55f7b5497b532,
        0x7b51b7b5057b4ee7b4d87b4c27b4ab7b4957b47f7b4697b4537b43d7b4277b41,
        0x17b3fc7b3e67b3d07b3bb7b3a57b3907b37a7b3657b3507b33a7b3257b3107b2,
        0xfb7b2e67b2d17b2bc7b2a77b2937b27e7b2697b2557b2407b22c7b2177b2037b,
        0x1ef7b1da7b1c67b1b27b19e7b18a7b1767b1627b14e7b13b7b1277b1137b1007,
        0xb0ec7b0d87b0c57b0b27b09e7b08b7b0787b0657b0517b03e7b02b7b0187b005,
        0x7aff37afe07afcd7afba7afa87af957af837af707af5e7af4b7af397af277af1,
        0x57af027aef07aede7aecc7aeba7aea87ae967ae857ae737ae617ae4f7ae3e7ae,
        0x2c7ae1b7ae097adf87ade77add57adc47adb37ada27ad917ad807ad6f7ad5e7a,
        0xd4d7ad3c7ad2b7ad1a7ad097acf97ace87acd87acc77acb77aca67ac967ac867,
        0xac757ac657ac557ac457ac357ac257ac157ac057abf57abe57abd57abc57abb6,
        0x7aba67ab967ab877ab777ab687ab587ab497ab3a7ab2a7ab1b7ab0c7aafd7aae,
        0xe7aadf7aad07aac17aab27aaa37aa947aa857aa767aa687aa597aa4a7aa3c7aa,
        0x2d7aa1f7aa107aa027a9f47a9e57a9d77a9c97a9bb7a9ad7a99e7a9907a9827a,
        0x9747a9677a9597a94b7a93d7a92f7a9227a9147a9067a8f97a8eb7a8de7a8d07,
        0xa8c37a8b67a8a87a89b7a88e7a8817a8747a8677a85a7a84d7a8407a8337a826,
        0x7a8197a80c7a7ff7a7f37a7e67a7d97a7cd7a7c07a7b47a7a77a79b7a78f7a78,
        0x27a7767a76a7a75d7a7517a7457a7397a72d7a7217a7157a7097a6fd7a6f17a6,
        0xe67a6da7a6ce7a6c27a6b77a6ab7a6a07a6947a6897a67d7a6727a6677a65b7a,
        0x6507a6457a63a7a62e7a6237a6187a60d7a6027a5f77a5ec7a5e17a5d77a5cc7,
        0xa5c17a5b67a5ac7a5a17a5967a58c7a5817a5777a56d7a5627a5587a54d7a543,
        0x7a5397a52f7a5257a51a7a5107a5067a4fc7a4f27a4e87a4df7a4d57a4cb7a4c,
        0x17a4b77a4ae7a4a47a49b7a4917a4877a47e7a4747a46b7a4627a4587a44f7a4,
        0x467a43d7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3eb7a3e37a3da7a,
        0x3d17a3c87a3c07a3b77a3ae7a3a67a39d7a3957a38c7a3847a37c7a3737a36b7,
        0xa3637a35b7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30a7a303,
        0x7a2fb7a2f37a2ec7a2e47a2dc7a2d57a2cd7a2c67a2be7a2b77a2af7a2a87a2a,
        0x17a29a7a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2,
        0x467a23f7a2387a2317a22b7a2247a21e7a2177a2117a20a7a2047a1fd7a1f77a,
        0x1f17a1ea7a1e47a1de7a1d87a1d27a1cc7a1c67a1c07a1ba7a1b47a1ae7a1a87,
        0xa1a27a19d7a1977a1917a18b7a1867a1807a17b7a1757a1707a16a7a1657a160,
        0x7a15a7a1557a1507a14b7a1467a1407a13b7a1367a1317a12c7a1287a1237a11,
        0xe7a1197a1147a1107a10b7a1067a1027a0fd7a0f97a0f47a0f07a0eb7a0e77a0,
        0xe37a0de7a0da7a0d67a0d27a0ce7a0ca7a0c57a0c17a0be7a0ba7a0b67a0b27a,
        0x0ae7a0aa7a0a77a0a37a09f7a09c7a0987a0957a0917a08e7a08a7a0877a0837,
        0xa0807a07d7a07a7a0777a0737a0707a06d7a06a7a0677a0647a0627a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0457a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0317a02e7a02d7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86fef86fa986f2186e5986d5886c2786aca86949867ad865fa86435862678609,
        0x285eb885cdd85b038592e8575e85594853d0852148506084eb584d1184b75849,
        0xe284858846d58455a843e78427c8411983fbd83e6983d1b83bd383a938395883,
        0x824836f6835cd834aa8338c83274831608305182f4882e4382d4282c4582b4d8,
        0x2a59829698287c82794826ae825cd824ef824148233c8226882196820c881ffc,
        0x81f3481e6d81daa81ce981c2b81b6f81ab6819ff8194a81898817e88173a8168,
        0xe815e48153c81496813f28134f812af8121081173810d88103f80fa780f1180e,
        0x7c80de980d5780cc780c3980bab80b1f80a9580a0c80984808fe80878807f480,
        0x772806f080670805f180572804f68047a803ff803858030d802958021f801a98,
        0x0134800c18004e7ffdd7ff6c7fefc7fe8d7fe1f7fdb17fd457fcda7fc6f7fc05,
        0x7fb9c7fb347facc7fa657f9ff7f99a7f9357f8d27f86f7f80c7f7ab7f74a7f6e,
        0x97f68a7f62b7f5cd7f56f7f5127f4b67f45a7f3ff7f3a47f34a7f2f17f2987f2,
        0x407f1e87f1917f13b7f0e57f08f7f03a7efe67ef927ef3f7eeec7ee9a7ee487e,
        0xdf77eda67ed567ed067ecb67ec677ec197ebcb7eb7d7eb307eae47ea977ea4c7,
        0xea007e9b57e96b7e9217e8d77e88e7e8457e7fc7e7b47e76c7e7257e6de7e698,
        0x7e6517e60c7e5c67e5817e53c7e4f87e4b47e4707e42d7e3ea7e3a77e3657e32,
        0x37e2e27e2a07e25f7e21f7e1de7e19e7e15f7e11f7e0e07e0a17e0637e0257df,
        0xe77dfa97df6c7df2f7def27deb67de7a7de3e7de027ddc77dd8c7dd517dd177d,
        0xcdc7dca27dc697dc2f7dbf67dbbd7db857db4c7db147dadc7daa47da6d7da367,
        0xd9ff7d9c87d9927d95b7d9257d8f07d8ba7d8857d8507d81b7d7e67d7b27d77e,
        0x7d74a7d7167d6e27d6af7d67c7d6497d6167d5e47d5b17d57f7d54d7d51c7d4e,
        0xa7d4b97d4887d4577d4267d3f67d3c57d3957d3657d3367d3067d2d77d2a87d2,
        0x797d24a7d21b7d1ed7d1be7d1907d1627d1357d1077d0da7d0ac7d07f7d0527d,
        0x0267cff97cfcd7cfa17cf747cf497cf1d7cef17cec67ce9b7ce6f7ce457ce1a7,
        0xcdef7cdc57cd9a7cd707cd467cd1c7ccf37ccc97cca07cc767cc4d7cc247cbfb,
        0x7cbd37cbaa7cb827cb5a7cb317cb097cae27caba7ca927ca6b7ca447ca1d7c9f,
        0x67c9cf7c9a87c9817c95b7c9347c90e7c8e87c8c27c89c7c8777c8517c82c7c8,
        0x067c7e17c7bc7c7977c7727c74d7c7297c7047c6e07c6bc7c6987c6747c6507c,
        0x62c7c6097c5e57c5c27c59e7c57b7c5587c5357c5127c4f07c4cd7c4aa7c4887,
        0xc4667c4447c4227c4007c3de7c3bc7c39a7c3797c3587c3367c3157c2f47c2d3,
        0x7c2b27c2917c2717c2507c2307c20f7c1ef7c1cf7c1af7c18f7c16f7c14f7c12,
        0xf7c1107c0f07c0d17c0b27c0927c0737c0547c0357c0177bff87bfd97bfbb7bf,
        0x9c7bf7e7bf607bf427bf237bf057bee87beca7beac7be8e7be717be537be367b,
        0xe197bdfc7bddf7bdc27bda57bd887bd6b7bd4e7bd327bd157bcf97bcdd7bcc07,
        0xbca47bc887bc6c7bc507bc347bc197bbfd7bbe17bbc67bbab7bb8f7bb747bb59,
        0x7bb3e7bb237bb087baed7bad27bab77ba9d7ba827ba687ba4d7ba337ba197b9f,
        0xf7b9e47b9ca7b9b17b9977b97d7b9637b9497b9307b9167b8fd7b8e47b8ca7b8,
        0xb17b8987b87f7b8667b84d7b8347b81b7b8037b7ea7b7d27b7b97b7a17b7887b,
        0x7707b7587b7407b7287b7107b6f87b6e07b6c87b6b07b6987b6817b6697b6527,
        0xb63a7b6237b60c7b5f57b5de7b5c67b5af7b5997b5827b56b7b5547b53d7b527,
        0x7b5107b4fa7b4e37b4cd7b4b77b4a07b48a7b4747b45e7b4487b4327b41c7b40,
        0x67b3f17b3db7b3c57b3b07b39a7b3857b36f7b35a7b3457b3307b31b7b3057b2,
        0xf07b2dc7b2c77b2b27b29d7b2887b2747b25f7b24a7b2367b2217b20d7b1f97b,
        0x1e57b1d07b1bc7b1a87b1947b1807b16c7b1587b1447b1317b11d7b1097b0f67,
        0xb0e27b0cf7b0bb7b0a87b0957b0817b06e7b05b7b0487b0357b0227b00f7affc,
        0x7afe97afd67afc47afb17af9e7af8c7af797af677af557af427af307af1e7af0,
        0xb7aef97aee77aed57aec37aeb17ae9f7ae8d7ae7c7ae6a7ae587ae477ae357ae,
        0x247ae127ae017adef7adde7adcd7adbb7adaa7ad997ad887ad777ad667ad557a,
        0xd447ad337ad237ad127ad017acf17ace07accf7acbf7acae7ac9e7ac8e7ac7d7,
        0xac6d7ac5d7ac4d7ac3d7ac2d7ac1d7ac0d7abfd7abed7abdd7abcd7abbd7abae,
        0x7ab9e7ab8f7ab7f7ab707ab607ab517ab417ab327ab237ab137ab047aaf57aae,
        0x67aad77aac87aab97aaaa7aa9b7aa8c7aa7e7aa6f7aa607aa527aa437aa357aa,
        0x267aa187aa097a9fb7a9ec7a9de7a9d07a9c27a9b47a9a67a9977a9897a97b7a,
        0x96e7a9607a9527a9447a9367a9297a91b7a90d7a9007a8f27a8e57a8d77a8ca7,
        0xa8bc7a8af7a8a27a8957a8877a87a7a86d7a8607a8537a8467a8397a82c7a81f,
        0x7a8137a8067a7f97a7ec7a7e07a7d37a7c77a7ba7a7ae7a7a17a7957a7887a77,
        0xc7a7707a7647a7577a74b7a73f7a7337a7277a71b7a70f7a7037a6f77a6ec7a6,
        0xe07a6d47a6c87a6bd7a6b17a6a57a69a7a68e7a6837a6787a66c7a6617a6567a,
        0x64a7a63f7a6347a6297a61e7a6137a6087a5fd7a5f27a5e77a5dc7a5d17a5c67,
        0xa5bc7a5b17a5a67a59c7a5917a5877a57c7a5727a5677a55d7a5537a5487a53e,
        0x7a5347a52a7a5207a5157a50b7a5017a4f77a4ed7a4e47a4da7a4d07a4c67a4b,
        0xc7a4b37a4a97a49f7a4967a48c7a4837a4797a4707a4667a45d7a4547a44a7a4,
        0x417a4387a42f7a4267a41d7a4147a40b7a4027a3f97a3f07a3e77a3de7a3d57a,
        0x3cd7a3c47a3bb7a3b37a3aa7a3a27a3997a3917a3887a3807a3777a36f7a3677,
        0xa35f7a3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3077a2ff,
        0x7a2f77a2ef7a2e87a2e07a2d97a2d17a2c97a2c27a2bb7a2b37a2ac7a2a57a29,
        0xd7a2967a28f7a2887a2817a2797a2727a26b7a2647a25d7a2577a2507a2497a2,
        0x427a23b7a2357a22e7a2277a2217a21a7a2147a20d7a2077a2007a1fa7a1f47a,
        0x1ee7a1e77a1e17a1db7a1d57a1cf7a1c97a1c37a1bd7a1b77a1b17a1ab7a1a57,
        0xa19f7a19a7a1947a18e7a1897a1837a17e7a1787a1737a16d7a1687a1627a15d,
        0x7a1587a1537a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1177a1127a10d7a1097a1047a0ff7a0fb7a0f67a0f27a0ee7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cc7a0c87a0c37a0bf7a0bc7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07f7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05b,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0327a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 252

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
        checkHeight grid (reachTick 200 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P252
