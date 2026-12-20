import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086feb86fae86f4886ebd86e0e86d4186c5486b4f86a3486904867c48667,
        0x986522863c38625d860f485f8985e1d85cb185b45859dc8587785714855b4854,
        0x5985302851b08506284f1984dd584c9684b5c84a27848f8847cc846a68458484,
        0x4678434f8423b8412c8402083f1a83e1783d1983c1e83b2883a3483945838598,
        0x37718368c835ab834cd833f28331a8324583173830a482fd882f0f82e4882d84,
        0x82cc382c0482b4782a8d829d58291f8286c827bb8270c8265f825b48250b8246,
        0x4823bf8231c8227b821db8213d820a18200781f6e81ed781e4281dae81d1b81c,
        0x8a81bfb81b6d81ae081a55819cb81942818bb81835817b18172d816ab8162a81,
        0x5aa8152b814ae81431813b68133c812c38124b811d38115d810e881074810018,
        0x0f8f80f1e80ead80e3e80dcf80d6280cf580c8980c1e80bb380b4a80ae180a79,
        0x80a12809ac80947808e28087e8081a807b880756806f58069480634805d58057,
        0x780519804bc8045f80403803a88034d802f38029980240801e88019080139800,
        0xe38008d800377ffe27ff8e7ff3a7fee67fe937fe417fdef7fd9e7fd4d7fcfd7f,
        0xcad7fc5d7fc0e7fbc07fb727fb247fad77fa8a7fa3e7f9f37f9a77f95c7f9127,
        0xf8c87f87e7f8357f7ec7f7a37f75b7f7147f6cc7f6867f63f7f5f97f5b37f56e,
        0x7f5297f4e47f4a07f45c7f4187f3d57f3927f3507f30e7f2cc7f28a7f2497f20,
        0x87f1c87f1887f1487f1087f0c97f08a7f04b7f00d7efcf7ef917ef547ef177ee,
        0xda7ee9d7ee617ee257ede97edae7ed737ed387ecfd7ecc37ec897ec4f7ec157e,
        0xbdc7eba37eb6a7eb327eafa7eac27ea8a7ea527ea1b7e9e47e9ad7e9777e9417,
        0xe90b7e8d57e89f7e86a7e8357e8007e7cb7e7977e7637e72f7e6fb7e6c77e694,
        0x7e6617e62e7e5fb7e5c97e5967e5647e5327e5017e4cf7e49e7e46d7e43c7e40,
        0xb7e3db7e3ab7e37a7e34b7e31b7e2eb7e2bc7e28d7e25e7e22f7e2017e1d27e1,
        0xa47e1767e1487e11a7e0ed7e0bf7e0927e0657e0387e00c7dfdf7dfb37df877d,
        0xf5b7df2f7df037ded87deac7de817de567de2b7de017ddd67ddac7dd827dd577,
        0xdd2e7dd047dcda7dcb17dc877dc5e7dc357dc0c7dbe47dbbb7db927db6a7db42,
        0x7db1a7daf27daca7daa37da7b7da547da2d7da067d9df7d9b87d9917d96b7d94,
        0x57d91e7d8f87d8d27d8ac7d8877d8617d83c7d8167d7f17d7cc7d7a77d7827d7,
        0x5d7d7397d7147d6f07d6cc7d6a87d6847d6607d63c7d6197d5f57d5d27d5ae7d,
        0x58b7d5687d5457d5227d5007d4dd7d4bb7d4987d4767d4547d4327d4107d3ee7,
        0xd3cc7d3ab7d3897d3687d3477d3257d3047d2e37d2c37d2a27d2817d2617d240,
        0x7d2207d2007d1df7d1bf7d19f7d1807d1607d1407d1217d1017d0e27d0c37d0a,
        0x37d0847d0657d0477d0287d0097cfeb7cfcc7cfae7cf8f7cf717cf537cf357cf,
        0x177cef97cedb7cebe7cea07ce837ce657ce487ce2b7ce0e7cdf17cdd47cdb77c,
        0xd9a7cd7d7cd617cd447cd287cd0b7ccef7ccd37ccb77cc9b7cc7f7cc637cc477,
        0xcc2c7cc107cbf47cbd97cbbe7cba27cb877cb6c7cb517cb367cb1b7cb007cae6,
        0x7cacb7cab07ca967ca7c7ca617ca477ca2d7ca137c9f97c9df7c9c57c9ab7c99,
        0x17c9787c95e7c9457c92b7c9127c8f87c8df7c8c67c8ad7c8947c87b7c8627c8,
        0x497c8317c8187c7ff7c7e77c7cf7c7b67c79e7c7867c76e7c7557c73d7c7257c,
        0x70e7c6f67c6de7c6c67c6af7c6977c6807c6687c6517c63a7c6237c60b7c5f47,
        0xc5dd7c5c67c5af7c5997c5827c56b7c5557c53e7c5287c5117c4fb7c4e47c4ce,
        0x7c4b87c4a27c48c7c4767c4607c44a7c4347c41f7c4097c3f37c3de7c3c87c3b,
        0x37c39d7c3887c3737c35e7c3487c3337c31e7c3097c2f47c2e07c2cb7c2b67c2,
        0xa17c28d7c2787c2647c24f7c23b7c2277c2127c1fe7c1ea7c1d67c1c27c1ae7c,
        0x19a7c1867c1727c15f7c14b7c1377c1247c1107c0fd7c0e97c0d67c0c37c0af7,
        0xc09c7c0897c0767c0637c0507c03d7c02a7c0177c0047bff27bfdf7bfcc7bfba,
        0x7bfa77bf957bf827bf707bf5e7bf4b7bf397bf277bf157bf037bef17bedf7bec,
        0xd7bebb7beaa7be987be867be757be637be517be407be2e7be1d7be0c7bdfa7bd,
        0xe97bdd87bdc77bdb67bda57bd947bd837bd727bd617bd507bd407bd2f7bd1e7b,
        0xd0e7bcfd7bced7bcdc7bccc7bcbb7bcab7bc9b7bc8b7bc7a7bc6a7bc5a7bc4a7,
        0xbc3a7bc2a7bc1a7bc0b7bbfb7bbeb7bbdb7bbcc7bbbc7bbad7bb9d7bb8e7bb7e,
        0x7bb6f7bb5f7bb507bb417bb327bb237bb137bb047baf57bae67bad87bac97bab,
        0xa7baab7ba9c7ba8e7ba7f7ba707ba627ba537ba457ba367ba287ba1a7ba0b7b9,
        0xfd7b9ef7b9e17b9d37b9c47b9b67b9a87b99a7b98d7b97f7b9717b9637b9557b,
        0x9487b93a7b92c7b91f7b9117b9047b8f67b8e97b8dc7b8ce7b8c17b8b47b8a77,
        0xb8997b88c7b87f7b8727b8657b8587b84c7b83f7b8327b8257b8187b80c7b7ff,
        0x7b7f27b7e67b7d97b7cd7b7c07b7b47b7a87b79b7b78f7b7837b7777b76b7b75,
        0xf7b7527b7467b73a7b72e7b7237b7177b70b7b6ff7b6f37b6e87b6dc7b6d07b6,
        0xc57b6b97b6ae7b6a27b6977b68c7b6807b6757b66a7b65e7b6537b6487b63d7b,
        0x6327b6277b61c7b6117b6067b5fb7b5f07b5e67b5db7b5d07b5c57b5bb7b5b07,
        0xb5a67b59b7b5917b5867b57c7b5727b5677b55d7b5537b5487b53e7b5347b52a,
        0x7b5207b5167b50c7b5027b4f87b4ee7b4e57b4db7b4d17b4c77b4be7b4b47b4a,
        0xb7b4a17b4987b48e7b4857b47b7b4727b4697b45f7b4567b44d7b4447b43b7b4,
        0x317b4287b41f7b4167b40e7b4057b3fc7b3f37b3ea7b3e17b3d97b3d07b3c77b,
        0x3bf7b3b67b3ae7b3a57b39d7b3947b38c7b3847b37b7b3737b36b7b3637b35b7,
        0xb3537b34b7b3427b33b7b3337b32b7b3237b31b7b3137b30b7b3047b2fc7b2f4,
        0x7b2ed7b2e57b2de7b2d67b2cf7b2c77b2c07b2b87b2b17b2aa7b2a37b29b7b29,
        0x47b28d7b2867b27f7b2787b2717b26a7b2637b25c7b2567b24f7b2487b2417b2,
        0x3b7b2347b22d7b2277b2207b21a7b2137b20d7b2077b2007b1fa7b1f47b1ee7b,
        0x1e77b1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b77b1b17b1ac7b1a67b1a07,
        0xb19a7b1957b18f7b18a7b1847b17f7b1797b1747b16e7b1697b1647b15e7b159,
        0x7b1547b14f7b14a7b1457b1407b13b7b1367b1317b12c7b1277b1227b11d7b11,
        0x97b1147b10f7b10b7b1067b1017b0fd7b0f87b0f47b0f07b0eb7b0e77b0e37b0,
        0xde7b0da7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b27b0af7b,
        0x0ab7b0a77b0a37b0a07b09c7b0997b0957b0927b08e7b08b7b0887b0847b0817,
        0xb07e7b07b7b0777b0747b0717b06e7b06b7b0687b0657b0637b0607b05d7b05a,
        0x7b0577b0557b0527b0507b04d7b04b7b0487b0467b0437b0417b03f7b03c7b03,
        0xa7b0387b0367b0347b0327b0307b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ff686fcc86f7b86f0286e6586da786cca86bd086ac08699a868628671c865c,
        0xb864708630e861a68603c85ed185d6585bf985a8e85927857c38566285504853,
        0xab852578510784fbb84e7584d3384bf784ac08498e848608473784613844f484,
        0x3da842c4841b2840a583f9c83e9883d9783c9a83ba283aad839bc838ce837e48,
        0x36fe8361b8353b8345f83385832af831dc8310b8303e82f7382eab82de682d23,
        0x82c6382ba582ae982a308297a828c58281382763826b5826098255f824b78241,
        0x18236d822cb8222b8218c820ef8205481fba81f2281e8c81df781d6481cd281c,
        0x4281bb381b2681a9a81a1081986818fe81878817f38176f816ec8166a815ea81,
        0x56a814ec8146f813f381379812ff812868120f8119881123810ae8103a80fc88,
        0x0f5680ee580e7580e0680d9880d2b80cbf80c5380be880b7f80b1580aad80a46,
        0x809df8097980914808b08084c807e98078780725806c48066480605805a68054,
        0x8804ea8048d80431803d58037a80320802c68026d80214801bc801658010e800,
        0xb7800628000c7ffb87ff637ff107febd7fe6a7fe187fdc67fd757fd257fcd57f,
        0xc857fc367fbe77fb997fb4b7fafe7fab17fa647fa187f9cd7f9827f9377f8ed7,
        0xf8a37f8597f8107f7c87f77f7f7387f6f07f6a97f6627f61c7f5d67f5917f54b,
        0x7f5067f4c27f47e7f43a7f3f77f3b47f3717f32f7f2ed7f2ab7f26a7f2297f1e,
        0x87f1a87f1687f1287f0e87f0a97f06b7f02c7efee7efb07ef727ef357eef87ee,
        0xbb7ee7f7ee437ee077edcb7ed907ed557ed1a7ece07eca67ec6c7ec327ebf97e,
        0xbc07eb877eb4e7eb167eade7eaa67ea6e7ea377ea007e9c97e9927e95c7e9267,
        0xe8f07e8ba7e8847e84f7e81a7e7e57e7b17e77d7e7497e7157e6e17e6ad7e67a,
        0x7e6477e6147e5e27e5af7e57d7e54b7e5197e4e87e4b77e4857e4547e4247e3f,
        0x37e3c37e3937e3637e3337e3037e2d47e2a47e2757e2477e2187e1e97e1bb7e1,
        0x8d7e15f7e1317e1037e0d67e0a97e07c7e04f7e0227dff57dfc97df9d7df717d,
        0xf457df197deee7dec27de977de6c7de417de167ddeb7ddc17dd977dd6c7dd427,
        0xdd197dcef7dcc57dc9c7dc737dc4a7dc217dbf87dbcf7dba77db7e7db567db2e,
        0x7db067dade7dab77da8f7da687da407da197d9f27d9cb7d9a57d97e7d9587d93,
        0x17d90b7d8e57d8bf7d89a7d8747d84e7d8297d8047d7df7d7b97d7957d7707d7,
        0x4b7d7277d7027d6de7d6ba7d6967d6727d64e7d62a7d6077d5e37d5c07d59d7d,
        0x57a7d5577d5347d5117d4ee7d4cc7d4a97d4877d4657d4437d4217d3ff7d3dd7,
        0xd3bc7d39a7d3797d3577d3367d3157d2f47d2d37d2b27d2917d2717d2507d230,
        0x7d2107d1ef7d1cf7d1af7d18f7d1707d1507d1307d1117d0f27d0d27d0b37d09,
        0x47d0757d0567d0377d0187cffa7cfdb7cfbd7cf9e7cf807cf627cf447cf267cf,
        0x087ceea7cecd7ceaf7ce917ce747ce577ce397ce1c7cdff7cde27cdc57cda87c,
        0xd8c7cd6f7cd527cd367cd1a7ccfd7cce17ccc57cca97cc8d7cc717cc557cc397,
        0xcc1e7cc027cbe77cbcb7cbb07cb957cb7a7cb5f7cb447cb297cb0e7caf37cad8,
        0x7cabe7caa37ca897ca6e7ca547ca3a7ca207ca067c9ec7c9d27c9b87c99e7c98,
        0x47c96b7c9517c9387c91e7c9057c8ec7c8d37c8ba7c8a07c8887c86f7c8567c8,
        0x3d7c8247c80c7c7f37c7db7c7c27c7aa7c7927c77a7c7617c7497c7317c71a7c,
        0x7027c6ea7c6d27c6bb7c6a37c68b7c6747c65d7c6457c62e7c6177c6007c5e97,
        0xc5d27c5bb7c5a47c58d7c5777c5607c5497c5337c51c7c5067c4f07c4d97c4c3,
        0x7c4ad7c4977c4817c46b7c4557c43f7c4297c4147c3fe7c3e87c3d37c3bd7c3a,
        0x87c3937c37d7c3687c3537c33e7c3297c3147c2ff7c2ea7c2d57c2c07c2ac7c2,
        0x977c2837c26e7c25a7c2457c2317c21d7c2087c1f47c1e07c1cc7c1b87c1a47c,
        0x1907c17c7c1687c1557c1417c12d7c11a7c1067c0f37c0e07c0cc7c0b97c0a67,
        0xc0927c07f7c06c7c0597c0467c0337c0217c00e7bffb7bfe87bfd67bfc37bfb1,
        0x7bf9e7bf8c7bf797bf677bf557bf427bf307bf1e7bf0c7befa7bee87bed67bec,
        0x47beb27bea17be8f7be7d7be6c7be5a7be497be377be267be147be037bdf27bd,
        0xe17bdd07bdbe7bdad7bd9c7bd8b7bd7a7bd6a7bd597bd487bd377bd277bd167b,
        0xd057bcf57bce47bcd47bcc47bcb37bca37bc937bc837bc727bc627bc527bc427,
        0xbc327bc227bc137bc037bbf37bbe37bbd47bbc47bbb47bba57bb957bb867bb76,
        0x7bb677bb587bb497bb397bb2a7bb1b7bb0c7bafd7baee7badf7bad07bac17bab,
        0x27baa47ba957ba867ba787ba697ba5a7ba4c7ba3e7ba2f7ba217ba127ba047b9,
        0xf67b9e87b9da7b9cb7b9bd7b9af7b9a17b9937b9867b9787b96a7b95c7b94e7b,
        0x9417b9337b9267b9187b90b7b8fd7b8f07b8e27b8d57b8c87b8ba7b8ad7b8a07,
        0xb8937b8867b8797b86c7b85f7b8527b8457b8387b82b7b81f7b8127b8057b7f9,
        0x7b7ec7b7e07b7d37b7c77b7ba7b7ae7b7a27b7957b7897b77d7b7717b7657b75,
        0x87b74c7b7407b7347b7297b71d7b7117b7057b6f97b6ee7b6e27b6d67b6cb7b6,
        0xbf7b6b47b6a87b69d7b6917b6867b67b7b66f7b6647b6597b64e7b6437b6377b,
        0x62c7b6217b6167b60c7b6017b5f67b5eb7b5e07b5d57b5cb7b5c07b5b67b5ab7,
        0xb5a07b5967b58b7b5817b5777b56c7b5627b5587b54e7b5437b5397b52f7b525,
        0x7b51b7b5117b5077b4fd7b4f37b4ea7b4e07b4d67b4cc7b4c37b4b97b4af7b4a,
        0x67b49c7b4937b4897b4807b4777b46d7b4647b45b7b4517b4487b43f7b4367b4,
        0x2d7b4247b41b7b4127b4097b4007b3f77b3ef7b3e67b3dd7b3d47b3cc7b3c37b,
        0x3bb7b3b27b3aa7b3a17b3997b3907b3887b3807b3777b36f7b3677b35f7b3577,
        0xb34f7b3477b33f7b3377b32f7b3277b31f7b3177b30f7b3087b3007b2f87b2f1,
        0x7b2e97b2e17b2da7b2d27b2cb7b2c47b2bc7b2b57b2ae7b2a67b29f7b2987b29,
        0x17b28a7b2837b27c7b2757b26e7b2677b2607b2597b2527b24b7b2457b23e7b2,
        0x377b2317b22a7b2247b21d7b2177b2107b20a7b2047b1fd7b1f77b1f17b1ea7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b47b1af7b1a97b1a37b19d7,
        0xb1987b1927b18c7b1877b1817b17c7b1767b1717b16c7b1667b1617b15c7b157,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b1297b1247b1207b11b7b11,
        0x67b1117b10d7b1087b1047b0ff7b0fb7b0f67b0f27b0ed7b0e97b0e57b0e17b0,
        0xdc7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b47b0b07b0ad7b,
        0x0a97b0a57b0a27b09e7b09a7b0977b0937b0907b08d7b0897b0867b0837b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05c7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0087b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 252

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
        checkHeight grid (reachTick 204 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P252
