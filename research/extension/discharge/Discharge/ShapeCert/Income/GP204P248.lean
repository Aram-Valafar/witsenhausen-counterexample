import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff585fd485f9d85f5185ef185e7f85df885d6285cbc85c0685b4385a7,
        0x58599c858ba857ce856dc855e4854e7853e6852e1851d9850d184fc684ebb84d,
        0xaf84ca484b9984a90849878487f8477a846778457584476843788427e8418684,
        0x09083f9d83ead83dbf83cd383beb83b0583a22839418386383788836af835d88,
        0x3505834348336583299831cf831078304282f7f82ebe82e0082d4482c8a82bd2,
        0x82b1c82a68829b78290782859827ad827038265b825b4825108246d823cc8232,
        0xc8228e821f282157820be8202781f9181efc81e6981dd881d4881cb981c2b81b,
        0x9f81b1581a8b81a038197c818f681872817ef8176d816ec8166c815ed8157081,
        0x4f381478813fd813848130c812948121e811a981134810c18104f80fdd80f6c8,
        0x0efc80e8e80e1f80db280d4680cda80c7080c0680b9d80b3480acd80a6680a00,
        0x8099b80936808d28086f8080d807ab8074a806ea8068a8062b805cc8056f8051,
        0x2804b580459803fe803a380349802f0802978023f801e78019080139800e3800,
        0x8d800387ffe47ff907ff3c7feea7fe977fe457fdf47fda37fd527fd027fcb37f,
        0xc647fc157fbc77fb7a7fb2c7fae07fa937fa477f9fc7f9b17f9667f91c7f8d27,
        0xf8897f8407f7f77f7af7f7677f7207f6d97f6927f64c7f6067f5c07f57b7f536,
        0x7f4f27f4ae7f46a7f4277f3e47f3a17f35f7f31d7f2db7f29a7f2597f2187f1d,
        0x87f1987f1587f1187f0d97f09a7f05c7f01e7efe07efa27ef657ef287eeeb7ee,
        0xaf7ee737ee377edfb7edc07ed857ed4a7ed0f7ecd57ec9b7ec617ec287ebef7e,
        0xbb67eb7d7eb457eb0d7ead57ea9d7ea667ea2e7e9f77e9c17e98a7e9547e91e7,
        0xe8e87e8b37e87e7e8487e8147e7df7e7ab7e7767e7437e70f7e6db7e6a87e675,
        0x7e6427e60f7e5dd7e5ab7e5797e5477e5157e4e47e4b27e4817e4507e4207e3e,
        0xf7e3bf7e38f7e35f7e32f7e3007e2d17e2a27e2737e2447e2157e1e77e1b97e1,
        0x8b7e15d7e12f7e1027e0d47e0a77e07a7e04d7e0217dff47dfc87df9c7df707d,
        0xf447df187deed7dec17de967de6b7de407de167ddeb7ddc17dd967dd6c7dd427,
        0xdd197dcef7dcc57dc9c7dc737dc4a7dc217dbf87dbd07dba77db7f7db577db2f,
        0x7db077dadf7dab87da907da697da427da1a7d9f47d9cd7d9a67d9807d9597d93,
        0x37d90d7d8e77d8c17d89b7d8767d8507d82b7d8067d7e07d7bb7d7977d7727d7,
        0x4d7d7297d7047d6e07d6bc7d6987d6747d6507d62d7d6097d5e67d5c37d59f7d,
        0x57c7d5597d5367d5147d4f17d4cf7d4ac7d48a7d4687d4467d4247d4027d3e07,
        0xd3bf7d39d7d37c7d35a7d3397d3187d2f77d2d67d2b57d2957d2747d2547d233,
        0x7d2137d1f37d1d37d1b37d1937d1737d1547d1347d1157d0f57d0d67d0b77d09,
        0x87d0797d05a7d03b7d01c7cffe7cfdf7cfc17cfa27cf847cf667cf487cf2a7cf,
        0x0c7ceee7ced17ceb37ce967ce787ce5b7ce3e7ce207ce037cde67cdca7cdad7c,
        0xd907cd737cd577cd3a7cd1e7cd027cce57ccc97ccad7cc917cc757cc5a7cc3e7,
        0xcc227cc077cbeb7cbd07cbb57cb997cb7e7cb637cb487cb2d7cb127caf87cadd,
        0x7cac27caa87ca8d7ca737ca597ca3f7ca247ca0a7c9f07c9d77c9bd7c9a37c98,
        0x97c9707c9567c93d7c9237c90a7c8f17c8d77c8be7c8a57c88c7c8747c85b7c8,
        0x427c8297c8117c7f87c7e07c7c77c7af7c7977c77f7c7667c74e7c7367c71f7c,
        0x7077c6ef7c6d77c6c07c6a87c6917c6797c6627c64a7c6337c61c7c6057c5ee7,
        0xc5d77c5c07c5a97c5927c57c7c5657c54e7c5387c5217c50b7c4f57c4de7c4c8,
        0x7c4b27c49c7c4867c4707c45a7c4447c42f7c4197c4037c3ee7c3d87c3c37c3a,
        0xd7c3987c3837c36d7c3587c3437c32e7c3197c3047c2ef7c2da7c2c67c2b17c2,
        0x9c7c2887c2737c25f7c24a7c2367c2227c20d7c1f97c1e57c1d17c1bd7c1a97c,
        0x1957c1817c16e7c15a7c1467c1337c11f7c10c7c0f87c0e57c0d17c0be7c0ab7,
        0xc0987c0847c0717c05e7c04b7c0397c0267c0137c0007bfed7bfdb7bfc87bfb6,
        0x7bfa37bf917bf7e7bf6c7bf5a7bf487bf357bf237bf117beff7beed7bedb7bec,
        0x97beb87bea67be947be827be717be5f7be4e7be3c7be2b7be1a7be087bdf77bd,
        0xe67bdd57bdc37bdb27bda17bd907bd7f7bd6f7bd5e7bd4d7bd3c7bd2c7bd1b7b,
        0xd0a7bcfa7bce97bcd97bcc97bcb87bca87bc987bc887bc777bc677bc577bc477,
        0xbc377bc277bc177bc087bbf87bbe87bbd87bbc97bbb97bbaa7bb9a7bb8b7bb7b,
        0x7bb6c7bb5d7bb4d7bb3e7bb2f7bb207bb117bb027baf37bae47bad57bac67bab,
        0x77baa87ba9a7ba8b7ba7c7ba6e7ba5f7ba517ba427ba347ba257ba177ba097b9,
        0xfb7b9ec7b9de7b9d07b9c27b9b47b9a67b9987b98a7b97c7b96f7b9617b9537b,
        0x9457b9387b92a7b91d7b90f7b9027b8f47b8e77b8da7b8cc7b8bf7b8b27b8a57,
        0xb8987b88a7b87d7b8707b8637b8567b84a7b83d7b8307b8237b8177b80a7b7fd,
        0x7b7f17b7e47b7d87b7cb7b7bf7b7b27b7a67b79a7b78d7b7817b7757b7697b75,
        0xd7b7517b7457b7397b72d7b7217b7157b7097b6fe7b6f27b6e67b6da7b6cf7b6,
        0xc37b6b87b6ac7b6a17b6957b68a7b67f7b6737b6687b65d7b6527b6477b63c7b,
        0x6317b6267b61b7b6107b6057b5fa7b5ef7b5e47b5da7b5cf7b5c47b5ba7b5af7,
        0xb5a47b59a7b58f7b5857b57b7b5707b5667b55c7b5527b5477b53d7b5337b529,
        0x7b51f7b5157b50b7b5017b4f77b4ed7b4e47b4da7b4d07b4c67b4bd7b4b37b4a,
        0xa7b4a07b4977b48d7b4847b47a7b4717b4687b45e7b4557b44c7b4437b43a7b4,
        0x317b4287b41f7b4167b40d7b4047b3fb7b3f27b3e97b3e17b3d87b3cf7b3c77b,
        0x3be7b3b57b3ad7b3a47b39c7b3947b38b7b3837b37b7b3727b36a7b3627b35a7,
        0xb3527b34a7b3427b33a7b3327b32a7b3227b31a7b3127b30b7b3037b2fb7b2f4,
        0x7b2ec7b2e57b2dd7b2d67b2ce7b2c77b2bf7b2b87b2b17b2a97b2a27b29b7b29,
        0x47b28d7b2867b27f7b2787b2717b26a7b2637b25c7b2557b24e7b2487b2417b2,
        0x3a7b2347b22d7b2267b2207b2197b2137b20d7b2067b2007b1fa7b1f37b1ed7b,
        0x1e77b1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b77b1b17b1ab7b1a67b1a07,
        0xb19a7b1947b18f7b1897b1847b17e7b1797b1737b16e7b1697b1637b15e7b159,
        0x7b1547b14f7b1497b1447b13f7b13a7b1357b1307b12b7b1277b1227b11d7b11,
        0x87b1147b10f7b10a7b1067b1017b0fd7b0f87b0f47b0ef7b0eb7b0e77b0e27b0,
        0xde7b0da7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b27b0ae7b,
        0x0ab7b0a77b0a37b0a07b09c7b0997b0957b0927b08e7b08b7b0877b0847b0817,
        0xb07e7b07b7b0777b0747b0717b06e7b06b7b0687b0657b0627b0607b05d7b05a,
        0x7b0577b0557b0527b0507b04d7b04a7b0487b0467b0437b0417b03f7b03c7b03,
        0xa7b0387b0367b0347b0327b0307b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffa85fe485fb885f7785f2185eb785e3b85dad85d0e85c6085ba485adc85a0,
        0x88592a85843857548565f8556485465853628525c851548504a84f3f84e3484d,
        0x2884c1d84b1384a0a84902847fb846f7845f5844f4843f6842fa842018410a84,
        0x01583f2483e3483d4883c5e83b7783a92839b0838d1837f58371a836438356e8,
        0x349b833cc832fe832338316a830a482fe082f1e82e5f82da282ce682c2d82b77,
        0x82ac282a0f8295e828af8280282757826ae8260782561824be8241c8237b822d,
        0xd82240821a48210a8207281fdc81f4681eb381e2081d8f81d0081c7281be581b,
        0x5a81ad081a47819bf81939818b481830817ad8172c816ac8162c815ae8153181,
        0x4b58143a813c181348812d081259811e38116e810fa810888101680fa480f348,
        0x0ec580e5680de980d7c80d1080ca580c3b80bd180b6880b0080a9980a33809cd,
        0x8096880904808a18083e807dc8077a8071a806ba8065a805fc8059d80540804e,
        0x3804878042b803d1803768031c802c38026b80213801bb801648010e800b8800,
        0x638000e7ffba7ff667ff137fec07fe6e7fe1c7fdcb7fd7b7fd2a7fcdb7fc8b7f,
        0xc3c7fbee7fba07fb537fb067fab97fa6d7fa217f9d67f98b7f9417f8f77f8ad7,
        0xf8647f81b7f7d37f78b7f7437f6fc7f6b57f66f7f6297f5e37f59e7f5597f514,
        0x7f4d07f48c7f4487f4057f3c27f3807f33e7f2fc7f2ba7f2797f2387f1f87f1b,
        0x87f1787f1387f0f97f0ba7f07b7f03d7efff7efc17ef837ef467ef097eecd7ee,
        0x917ee557ee197eddd7eda27ed677ed2d7ecf27ecb87ec7e7ec457ec0b7ebd27e,
        0xb997eb617eb297eaf17eab97ea817ea4a7ea137e9dc7e9a67e96f7e9397e9037,
        0xe8ce7e8987e8637e82e7e7f97e7c57e7907e75c7e7297e6f57e6c27e68e7e65b,
        0x7e6297e5f67e5c47e5927e5607e52e7e4fc7e4cb7e49a7e4697e4387e4087e3d,
        0x77e3a77e3777e3477e3187e2e87e2b97e28a7e25b7e22c7e1fe7e1d07e1a27e1,
        0x747e1467e1187e0eb7e0be7e0907e0647e0377e00a7dfde7dfb27df867df5a7d,
        0xf2e7df027ded77deac7de817de567de2b7de007ddd67ddab7dd817dd577dd2d7,
        0xdd047dcda7dcb17dc887dc5e7dc357dc0d7dbe47dbbb7db937db6b7db437db1b,
        0x7daf37dacb7daa47da7c7da557da2e7da077d9e07d9b97d9937d96c7d9467d92,
        0x07d8fa7d8d47d8ae7d8887d8637d83d7d8187d7f37d7ce7d7a97d7847d7607d7,
        0x3b7d7177d6f27d6ce7d6aa7d6867d6627d63f7d61b7d5f87d5d47d5b17d58e7d,
        0x56b7d5487d5257d5027d4e07d4bd7d49b7d4797d4577d4357d4137d3f17d3cf7,
        0xd3ae7d38c7d36b7d34a7d3297d3087d2e77d2c67d2a57d2857d2647d2447d223,
        0x7d2037d1e37d1c37d1a37d1837d1637d1447d1247d1057d0e67d0c67d0a77d08,
        0x87d0697d04a7d02c7d00d7cfee7cfd07cfb27cf937cf757cf577cf397cf1b7ce,
        0xfd7cee07cec27cea47ce877ce6a7ce4c7ce2f7ce127cdf57cdd87cdbb7cd9e7c,
        0xd827cd657cd497cd2c7cd107ccf47ccd77ccbb7cc9f7cc837cc687cc4c7cc307,
        0xcc157cbf97cbde7cbc27cba77cb8c7cb717cb567cb3b7cb207cb057caea7cad0,
        0x7cab57ca9b7ca807ca667ca4c7ca327ca177c9fd7c9e37c9ca7c9b07c9967c97,
        0xc7c9637c9497c9307c9177c8fd7c8e47c8cb7c8b27c8997c8807c8677c84e7c8,
        0x367c81d7c8047c7ec7c7d47c7bb7c7a37c78b7c7737c75a7c7427c72a7c7137c,
        0x6fb7c6e37c6cb7c6b47c69c7c6857c66d7c6567c63f7c6287c6107c5f97c5e27,
        0xc5cb7c5b57c59e7c5877c5707c55a7c5437c52d7c5167c5007c4ea7c4d37c4bd,
        0x7c4a77c4917c47b7c4657c44f7c4397c4247c40e7c3f87c3e37c3cd7c3b87c3a,
        0x27c38d7c3787c3637c34e7c3397c3237c30f7c2fa7c2e57c2d07c2bb7c2a77c2,
        0x927c27d7c2697c2557c2407c22c7c2187c2037c1ef7c1db7c1c77c1b37c19f7c,
        0x18b7c1777c1647c1507c13c7c1297c1157c1027c0ee7c0db7c0c87c0b47c0a17,
        0xc08e7c07b7c0687c0557c0427c02f7c01c7c0097bff77bfe47bfd17bfbf7bfac,
        0x7bf9a7bf887bf757bf637bf517bf3e7bf2c7bf1a7bf087bef67bee47bed27bec,
        0x07beaf7be9d7be8b7be7a7be687be567be457be347be227be117be007bdee7bd,
        0xdd7bdcc7bdbb7bdaa7bd997bd887bd777bd667bd557bd457bd347bd237bd137b,
        0xd027bcf27bce17bcd17bcc07bcb07bca07bc907bc7f7bc6f7bc5f7bc4f7bc3f7,
        0xbc2f7bc1f7bc107bc007bbf07bbe07bbd17bbc17bbb17bba27bb927bb837bb74,
        0x7bb647bb557bb467bb377bb277bb187bb097bafa7baeb7badc7bacd7babf7bab,
        0x07baa17ba927ba847ba757ba677ba587ba4a7ba3b7ba2d7ba1e7ba107ba027b9,
        0xf47b9e57b9d77b9c97b9bb7b9ad7b99f7b9917b9837b9767b9687b95a7b94c7b,
        0x93f7b9317b9237b9167b9087b8fb7b8ee7b8e07b8d37b8c67b8b87b8ab7b89e7,
        0xb8917b8847b8777b86a7b85d7b8507b8437b8367b82a7b81d7b8107b8047b7f7,
        0x7b7ea7b7de7b7d17b7c57b7b97b7ac7b7a07b7947b7877b77b7b76f7b7637b75,
        0x77b74b7b73f7b7337b7277b71b7b70f7b7037b6f87b6ec7b6e07b6d57b6c97b6,
        0xbe7b6b27b6a77b69b7b6907b6847b6797b66e7b6637b6577b64c7b6417b6367b,
        0x62b7b6207b6157b60a7b5ff7b5f47b5ea7b5df7b5d47b5ca7b5bf7b5b47b5aa7,
        0xb59f7b5957b58a7b5807b5757b56b7b5617b5577b54c7b5427b5387b52e7b524,
        0x7b51a7b5107b5067b4fc7b4f27b4e87b4df7b4d57b4cb7b4c27b4b87b4ae7b4a,
        0x57b49b7b4927b4887b47f7b4767b46c7b4637b45a7b4517b4477b43e7b4357b4,
        0x2c7b4237b41a7b4117b4087b3ff7b3f67b3ee7b3e57b3dc7b3d47b3cb7b3c27b,
        0x3ba7b3b17b3a97b3a07b3987b38f7b3877b37f7b3777b36e7b3667b35e7b3567,
        0xb34e7b3467b33e7b3367b32e7b3267b31e7b3167b30f7b3077b2ff7b2f87b2f0,
        0x7b2e87b2e17b2d97b2d27b2ca7b2c37b2bc7b2b47b2ad7b2a67b29f7b2977b29,
        0x07b2897b2827b27b7b2747b26d7b2667b25f7b2597b2527b24b7b2447b23e7b2,
        0x377b2307b22a7b2237b21d7b2167b2107b2097b2037b1fd7b1f77b1f07b1ea7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b47b1ae7b1a87b1a37b19d7,
        0xb1977b1927b18c7b1877b1817b17c7b1767b1717b16b7b1667b1617b15b7b156,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b1297b1247b11f7b11b7b11,
        0x67b1117b10d7b1087b1037b0ff7b0fa7b0f67b0f27b0ed7b0e97b0e57b0e07b0,
        0xdc7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b47b0b07b0ad7b,
        0x0a97b0a57b0a17b09e7b09a7b0977b0937b0907b08d7b0897b0867b0837b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05b7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 248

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
        checkHeight grid (reachTick 204 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P248
