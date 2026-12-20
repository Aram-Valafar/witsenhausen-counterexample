import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853f9853e4853c285391853548530b852b485252851e58516d850eb8506,
        0x084fcc84f2f84e8b84de184d3084c7a84bbe84afe84a3a84973848a9847dc847,
        0x0d8463d8456b84498843c4842ef8421b841478407283f9e83ecb83df883d2683,
        0xc5583b8683ab7839e98391d8385383789836c1835fb8353683473833b2832f28,
        0x323383177830bc8300382f4b82e9582de182d2e82c7d82bce82b2182a75829ca,
        0x829218287a827d5827318268e825ed8254e824af8241382378822de82246821a,
        0xf8211a8208681ff381f6181ed181e4281db581d2881c9d81c1481b8b81b0481a,
        0x7d819f881974818f181870817ef8176f816f181673815f78157c815018148881,
        0x40f8139881321812ac81237811c481151810df8106e80ffe80f8e80f2080eb28,
        0x0e4580dd980d6e80d0380c9a80c3180bc980b6180afb80a9580a30809cb80967,
        0x80904808a280840807df8077f8071f806c08066180603805a68054a804ee8049,
        0x280437803dd803848032a802d28027a80223801cc8017680120800ca80076800,
        0x227ffce7ff7b7ff287fed67fe847fe337fde27fd927fd427fcf37fca47fc557f,
        0xc087fbba7fb6d7fb207fad47fa887fa3d7f9f27f9a77f95d7f9147f8ca7f8817,
        0xf8397f7f17f7a97f7627f71b7f6d47f68e7f6487f6027f5bd7f5797f5347f4f0,
        0x7f4ac7f4697f4267f3e37f3a17f35f7f31d7f2dc7f29b7f25a7f21a7f1d97f19,
        0xa7f15a7f11b7f0dc7f09e7f05f7f0217efe47efa67ef697ef2d7eef07eeb47ee,
        0x787ee3c7ee017edc67ed8b7ed507ed167ecdc7eca27ec697ec2f7ebf67ebbe7e,
        0xb857eb4d7eb157eadd7eaa67ea6e7ea377ea017e9ca7e9947e95e7e9287e8f27,
        0xe8bd7e8887e8537e81e7e7e97e7b57e7817e74d7e71a7e6e67e6b37e6807e64d,
        0x7e61b7e5e87e5b67e5847e5537e5217e4f07e4be7e48e7e45d7e42c7e3fc7e3c,
        0xc7e39c7e36c7e33c7e30d7e2de7e2af7e2807e2517e2227e1f47e1c67e1987e1,
        0x6a7e13d7e10f7e0e27e0b57e0887e05b7e02e7e0027dfd67dfaa7df7e7df527d,
        0xf267defb7ded07dea57de7a7de4f7de247ddfa7ddcf7dda57dd7b7dd517dd277,
        0xdcfe7dcd47dcab7dc827dc597dc307dc077dbdf7dbb67db8e7db667db3e7db16,
        0x7daee7dac77da9f7da787da517da2a7da037d9dc7d9b67d98f7d9697d9427d91,
        0xc7d8f67d8d17d8ab7d8857d8607d83a7d8157d7f07d7cb7d7a67d7827d75d7d7,
        0x397d7147d6f07d6cc7d6a87d6847d6607d63d7d6197d5f67d5d27d5af7d58c7d,
        0x5697d5467d5247d5017d4df7d4bc7d49a7d4787d4567d4347d4127d3f07d3cf7,
        0xd3ad7d38c7d36a7d3497d3287d3077d2e67d2c57d2a57d2847d2647d2437d223,
        0x7d2037d1e37d1c37d1a37d1837d1647d1447d1257d1057d0e67d0c77d0a87d08,
        0x97d06a7d04b7d02c7d00e7cfef7cfd17cfb27cf947cf767cf587cf3a7cf1c7ce,
        0xfe7cee17cec37cea67ce887ce6b7ce4e7ce307ce137cdf67cdd97cdbd7cda07c,
        0xd837cd677cd4a7cd2e7cd117ccf57ccd97ccbd7cca17cc857cc697cc4e7cc327,
        0xcc167cbfb7cbe07cbc47cba97cb8e7cb737cb587cb3d7cb227cb077caed7cad2,
        0x7cab77ca9d7ca837ca687ca4e7ca347ca1a7ca007c9e67c9cc7c9b27c9997c97,
        0xf7c9657c94c7c9337c9197c9007c8e77c8ce7c8b57c89c7c8837c86a7c8517c8,
        0x387c8207c8077c7ef7c7d67c7be7c7a67c78e7c7757c75d7c7457c72e7c7167c,
        0x6fe7c6e67c6ce7c6b77c69f7c6887c6717c6597c6427c62b7c6147c5fd7c5e67,
        0xc5cf7c5b87c5a17c58a7c5747c55d7c5467c5307c51a7c5037c4ed7c4d77c4c1,
        0x7c4aa7c4947c47e7c4697c4537c43d7c4277c4117c3fc7c3e67c3d17c3bb7c3a,
        0x67c3917c37c7c3667c3517c33c7c3277c3127c2fd7c2e87c2d47c2bf7c2aa7c2,
        0x967c2817c26d7c2587c2447c2307c21b7c2077c1f37c1df7c1cb7c1b77c1a37c,
        0x18f7c17b7c1687c1547c1407c12d7c1197c1067c0f27c0df7c0cc7c0b87c0a57,
        0xc0927c07f7c06c7c0597c0467c0337c0207c00d7bffb7bfe87bfd57bfc37bfb0,
        0x7bf9e7bf8c7bf797bf677bf557bf427bf307bf1e7bf0c7befa7bee87bed67bec,
        0x47beb37bea17be8f7be7e7be6c7be5b7be497be387be267be157be047bdf27bd,
        0xe17bdd07bdbf7bdae7bd9d7bd8c7bd7b7bd6a7bd597bd497bd387bd277bd177b,
        0xd067bcf67bce57bcd57bcc47bcb47bca47bc947bc847bc737bc637bc537bc437,
        0xbc337bc237bc147bc047bbf47bbe47bbd57bbc57bbb67bba67bb977bb877bb78,
        0x7bb687bb597bb4a7bb3b7bb2c7bb1c7bb0d7bafe7baef7bae07bad27bac37bab,
        0x47baa57ba967ba887ba797ba6b7ba5c7ba4e7ba3f7ba317ba227ba147ba067b9,
        0xf87b9e97b9db7b9cd7b9bf7b9b17b9a37b9957b9877b97a7b96c7b95e7b9507b,
        0x9437b9357b9277b91a7b90c7b8ff7b8f27b8e47b8d77b8ca7b8bc7b8af7b8a27,
        0xb8957b8887b87b7b86e7b8617b8547b8477b83a7b82e7b8217b8147b8077b7fb,
        0x7b7ee7b7e27b7d57b7c97b7bc7b7b07b7a47b7977b78b7b77f7b7737b7677b75,
        0xb7b74f7b7437b7377b72b7b71f7b7137b7077b6fc7b6f07b6e47b6d87b6cd7b6,
        0xc17b6b67b6aa7b69f7b6947b6887b67d7b6727b6667b65b7b6507b6457b63a7b,
        0x62f7b6247b6197b60e7b6037b5f87b5ed7b5e37b5d87b5cd7b5c37b5b87b5ad7,
        0xb5a37b5987b58e7b5837b5797b56f7b5647b55a7b5507b5467b53c7b5327b528,
        0x7b51e7b5147b50a7b5007b4f67b4ec7b4e27b4d87b4cf7b4c57b4bb7b4b27b4a,
        0x87b49f7b4957b48c7b4827b4797b4707b4667b45d7b4547b44b7b4427b4387b4,
        0x2f7b4267b41d7b4147b40c7b4037b3fa7b3f17b3e87b3e07b3d77b3ce7b3c67b,
        0x3bd7b3b47b3ac7b3a37b39b7b3937b38a7b3827b37a7b3727b3697b3617b3597,
        0xb3517b3497b3417b3397b3317b3297b3217b3197b3127b30a7b3027b2fb7b2f3,
        0x7b2eb7b2e47b2dc7b2d57b2cd7b2c67b2bf7b2b77b2b07b2a97b2a17b29a7b29,
        0x37b28c7b2857b27e7b2777b2707b2697b2627b25b7b2547b24e7b2477b2407b2,
        0x3a7b2337b22c7b2267b21f7b2197b2127b20c7b2067b1ff7b1f97b1f37b1ed7b,
        0x1e67b1e07b1da7b1d47b1ce7b1c87b1c27b1bc7b1b67b1b17b1ab7b1a57b19f7,
        0xb19a7b1947b18e7b1897b1837b17e7b1787b1737b16e7b1687b1637b15e7b158,
        0x7b1537b14e7b1497b1447b13f7b13a7b1357b1307b12b7b1267b1227b11d7b11,
        0x87b1137b10f7b10a7b1057b1017b0fc7b0f87b0f47b0ef7b0eb7b0e67b0e27b0,
        0xde7b0da7b0d67b0d27b0cd7b0c97b0c57b0c17b0be7b0ba7b0b67b0b27b0ae7b,
        0x0aa7b0a77b0a37b0a07b09c7b0987b0957b0917b08e7b08b7b0877b0847b0817,
        0xb07e7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b0607b05d7b05a,
        0x7b0577b0557b0527b04f7b04d7b04a7b0487b0467b0437b0417b03e7b03c7b03,
        0xa7b0387b0367b0347b0327b0307b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fd853ef853d3853a9853738532f852df852838521c851a98512c850a58501,
        0x584f7d84edd84e3584d8884cd484c1b84b5d84a9b849d68490e8484284774846,
        0xa4845d3845008442d8435984284841b0840db8400783f3483e6083d8e83cbd83,
        0xbed83b1d83a4f83982838b7837ed837258365d83598834d48341283351832928,
        0x31d4831198305f82fa682ef082e3a82d8782cd582c2582b7782aca82a1f82975,
        0x828cd8282782782826df8263d8259d824fe82461823c58232b82292821fa8216,
        0x4820cf8203c81faa81f1981e8981dfb81d6e81ce381c5881bcf81b4781ac081a,
        0x3a819b681933818b08182f817af81730816b281635815b98153e814c48144b81,
        0x3d38135c812e681271811fd8118a81118810a68103580fc680f5780ee980e7b8,
        0x0e0f80da380d3880cce80c6580bfd80b9580b2e80ac880a62809fd8099980936,
        0x808d3808718080f807af8074f806ef8069080632805d5805788051b804c08046,
        0x58040a803b080357802fe802a68024e801f7801a18014a800f5800a08004c7ff,
        0xf87ffa47ff517feff7fead7fe5b7fe0a7fdba7fd6a7fd1a7fccb7fc7d7fc2e7f,
        0xbe17fb937fb477fafa7faae7fa637fa177f9cd7f9827f9387f8ef7f8a67f85d7,
        0xf8157f7cd7f7857f73e7f6f77f6b17f66b7f6257f5e07f59b7f5567f5127f4ce,
        0x7f48b7f4477f4047f3c27f3807f33e7f2fc7f2bb7f27a7f23a7f1f97f1ba7f17,
        0xa7f13b7f0fc7f0bd7f07e7f0407f0037efc57ef887ef4b7ef0e7eed27ee967ee,
        0x5a7ee1e7ede37eda87ed6e7ed337ecf97ecbf7ec857ec4c7ec137ebda7eba17e,
        0xb697eb317eaf97eac17ea8a7ea537ea1c7e9e57e9af7e9797e9437e90d7e8d77,
        0xe8a27e86d7e8387e8047e7cf7e79b7e7677e7337e7007e6cd7e6997e6677e634,
        0x7e6017e5cf7e59d7e56b7e53a7e5087e4d77e4a67e4757e4447e4147e3e47e3b,
        0x47e3847e3547e3257e2f57e2c67e2977e2687e23a7e20b7e1dd7e1af7e1817e1,
        0x537e1267e0f87e0cb7e09e7e0717e0457e0187dfec7dfc07df947df687df3c7d,
        0xf117dee57deba7de8f7de647de397de0f7dde47ddba7dd907dd667dd3c7dd137,
        0xdce97dcc07dc967dc6d7dc447dc1c7dbf37dbcb7dba27db7a7db527db2a7db02,
        0x7dadb7dab37da8c7da647da3d7da167d9f07d9c97d9a27d97c7d9567d92f7d90,
        0x97d8e37d8be7d8987d8727d84d7d8287d8037d7de7d7b97d7947d76f7d74b7d7,
        0x267d7027d6de7d6ba7d6967d6727d64e7d62b7d6077d5e47d5c17d59e7d57b7d,
        0x5587d5357d5127d4f07d4cd7d4ab7d4897d4677d4457d4237d4017d3df7d3be7,
        0xd39c7d37b7d35a7d3397d3187d2f77d2d67d2b57d2957d2747d2547d2337d213,
        0x7d1f37d1d37d1b37d1937d1737d1547d1347d1157d0f67d0d67d0b77d0987d07,
        0x97d05a7d03c7d01d7cffe7cfe07cfc27cfa37cf857cf677cf497cf2b7cf0d7ce,
        0xef7ced27ceb47ce977ce797ce5c7ce3f7ce227ce057cde87cdcb7cdae7cd917c,
        0xd757cd587cd3c7cd207cd037cce77cccb7ccaf7cc937cc777cc5b7cc407cc247,
        0xcc097cbed7cbd27cbb77cb9b7cb807cb657cb4a7cb2f7cb157cafa7cadf7cac5,
        0x7caaa7ca907ca757ca5b7ca417ca277ca0d7c9f37c9d97c9bf7c9a57c98c7c97,
        0x27c9597c93f7c9267c90d7c8f37c8da7c8c17c8a87c88f7c8767c85e7c8457c8,
        0x2c7c8147c7fb7c7e37c7ca7c7b27c79a7c7827c7697c7517c7397c7227c70a7c,
        0x6f27c6da7c6c37c6ab7c6947c67c7c6657c64e7c6367c61f7c6087c5f17c5da7,
        0xc5c37c5ac7c5967c57f7c5687c5527c53b7c5257c50e7c4f87c4e27c4cc7c4b6,
        0x7c49f7c4897c4737c45e7c4487c4327c41c7c4077c3f17c3dc7c3c67c3b17c39,
        0xb7c3867c3717c35c7c3477c3327c31d7c3087c2f37c2de7c2c97c2b57c2a07c2,
        0x8b7c2777c2627c24e7c23a7c2257c2117c1fd7c1e97c1d57c1c17c1ad7c1997c,
        0x1857c1717c15e7c14a7c1367c1237c10f7c0fc7c0e97c0d57c0c27c0af7c09c7,
        0xc0887c0757c0627c04f7c03c7c02a7c0177c0047bff17bfdf7bfcc7bfba7bfa7,
        0x7bf957bf827bf707bf5e7bf4c7bf397bf277bf157bf037bef17bedf7becd7beb,
        0xc7beaa7be987be867be757be637be527be407be2f7be1e7be0c7bdfb7bdea7bd,
        0xd97bdc87bdb67bda57bd947bd847bd737bd627bd517bd407bd307bd1f7bd0f7b,
        0xcfe7bced7bcdd7bccd7bcbc7bcac7bc9c7bc8c7bc7b7bc6b7bc5b7bc4b7bc3b7,
        0xbc2b7bc1c7bc0c7bbfc7bbec7bbdd7bbcd7bbbd7bbae7bb9e7bb8f7bb7f7bb70,
        0x7bb617bb527bb427bb337bb247bb157bb067baf77bae87bad97baca7babb7baa,
        0xd7ba9e7ba8f7ba807ba727ba637ba557ba467ba387ba2a7ba1b7ba0d7b9ff7b9,
        0xf17b9e27b9d47b9c67b9b87b9aa7b99c7b98e7b9807b9737b9657b9577b9497b,
        0x93c7b92e7b9217b9137b9067b8f87b8eb7b8de7b8d07b8c37b8b67b8a97b89b7,
        0xb88e7b8817b8747b8677b85a7b84e7b8417b8347b8277b81a7b80e7b8017b7f5,
        0x7b7e87b7dc7b7cf7b7c37b7b67b7aa7b79e7b7917b7857b7797b76d7b7617b75,
        0x57b7497b73d7b7317b7257b7197b70d7b7017b6f67b6ea7b6de7b6d37b6c77b6,
        0xbc7b6b07b6a57b6997b68e7b6837b6777b66c7b6617b6567b64a7b63f7b6347b,
        0x6297b61e7b6137b6087b5fe7b5f37b5e87b5dd7b5d37b5c87b5bd7b5b37b5a87,
        0xb59e7b5937b5897b57e7b5747b56a7b55f7b5557b54b7b5417b5377b52d7b523,
        0x7b5197b50f7b5057b4fb7b4f17b4e77b4dd7b4d47b4ca7b4c07b4b77b4ad7b4a,
        0x37b49a7b4917b4877b47e7b4747b46b7b4627b4597b44f7b4467b43d7b4347b4,
        0x2b7b4227b4197b4107b4077b3fe7b3f57b3ed7b3e47b3db7b3d37b3ca7b3c17b,
        0x3b97b3b07b3a87b39f7b3977b38f7b3867b37e7b3767b36d7b3657b35d7b3557,
        0xb34d7b3457b33d7b3357b32d7b3257b31d7b3167b30e7b3067b2fe7b2f77b2ef,
        0x7b2e87b2e07b2d87b2d17b2ca7b2c27b2bb7b2b47b2ac7b2a57b29e7b2977b29,
        0x07b2887b2817b27a7b2737b26c7b2667b25f7b2587b2517b24a7b2447b23d7b2,
        0x367b2307b2297b2237b21c7b2167b20f7b2097b2037b1fc7b1f67b1f07b1ea7b,
        0x1e37b1dd7b1d77b1d17b1cb7b1c57b1bf7b1b97b1b47b1ae7b1a87b1a27b19d7,
        0xb1977b1917b18c7b1867b1817b17b7b1767b1707b16b7b1667b1607b15b7b156,
        0x7b1517b14c7b1477b1417b13c7b1377b1337b12e7b1297b1247b11f7b11a7b11,
        0x67b1117b10c7b1087b1037b0ff7b0fa7b0f67b0f17b0ed7b0e97b0e47b0e07b0,
        0xdc7b0d87b0d47b0cf7b0cb7b0c77b0c37b0bf7b0bc7b0b87b0b47b0b07b0ac7b,
        0x0a97b0a57b0a17b09e7b09a7b0977b0937b0907b08c7b0897b0867b0827b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05b7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 245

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
        checkHeight grid (reachTick 204 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P245
