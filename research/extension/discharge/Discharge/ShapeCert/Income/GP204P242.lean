import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fc847ee847d8847ba84793847648472c846ed846a68465884602845a,
        0x684543844da8446b843f68437c842fe8427b841f384167840d88404683fb083f,
        0x1783e7d83ddf83d4083c9f83bfc83b5883ab383a0c83965838bd838158376c83,
        0x6c38361a83571834c88341f83376832ce832268317f830d88303282f8d82ee88,
        0x2e4482da182cff82c5d82bbd82b1d82a7e829e182944828a88280e82774826db,
        0x82644825ad8251882483823f08235e822cd8223c821ad8211f820928200681f7,
        0xb81ef181e6981de181d5a81cd481c4f81bcc81b4981ac781a46819c681947818,
        0xc98184c817d081755816da81661815e881571814fa814848140f8139b8132881,
        0x2b581243811d381163810f3810858101780faa80f3e80ed380e6880dfe80d958,
        0x0d2c80cc580c5d80bf780b9180b2c80ac880a6480a018099f8093d808dc8087c,
        0x8081c807bd8075e80700806a380646805ea8058f80534804d98047f80426803c,
        0xd803758031d802c68026f80219801c38016e8011a800c6800728001f7ffcc7ff,
        0x7a7ff287fed77fe877fe367fde67fd977fd487fcfa7fcac7fc5e7fc117fbc47f,
        0xb787fb2c7fae07fa957fa4b7fa007f9b67f96d7f9247f8db7f8937f84b7f8037,
        0xf7bc7f7757f72f7f6e97f6a37f65e7f6197f5d47f5907f54c7f5087f4c57f482,
        0x7f43f7f3fd7f3bb7f3797f3387f2f77f2b67f2767f2367f1f67f1b77f1787f13,
        0x97f0fa7f0bc7f07e7f0407f0037efc67ef897ef4c7ef107eed47ee997ee5d7ee,
        0x227ede77edac7ed727ed387ecfe7ecc57ec8b7ec527ec197ebe17eba87eb707e,
        0xb397eb017eaca7ea927ea5c7ea257e9ef7e9b87e9827e94d7e9177e8e27e8ad7,
        0xe8787e8447e80f7e7db7e7a77e7737e7407e70c7e6d97e6a77e6747e6417e60f,
        0x7e5dd7e5ab7e5797e5487e5177e4e67e4b57e4847e4547e4237e3f37e3c37e39,
        0x37e3647e3357e3057e2d67e2a87e2797e24a7e21c7e1ee7e1c07e1927e1657e1,
        0x377e10a7e0dd7e0b07e0837e0577e02a7dffe7dfd27dfa67df7a7df4f7df237d,
        0xef87decd7dea27de777de4d7de227ddf87ddce7dda47dd7a7dd507dd267dcfd7,
        0xdcd47dcaa7dc817dc597dc307dc077dbdf7dbb77db8e7db667db3f7db177daef,
        0x7dac87daa07da797da527da2b7da057d9de7d9b77d9917d96b7d9457d91f7d8f,
        0x97d8d37d8ad7d8887d8637d83d7d8187d7f37d7ce7d7aa7d7857d7617d73c7d7,
        0x187d6f47d6d07d6ac7d6887d6647d6417d61d7d5fa7d5d77d5b47d5917d56e7d,
        0x54b7d5297d5067d4e47d4c17d49f7d47d7d45b7d4397d4177d3f67d3d47d3b37,
        0xd3917d3707d34f7d32e7d30d7d2ec7d2cc7d2ab7d28a7d26a7d24a7d22a7d209,
        0x7d1e97d1ca7d1aa7d18a7d16a7d14b7d12b7d10c7d0ed7d0ce7d0af7d0907d07,
        0x17d0527d0347d0157cff77cfd87cfba7cf9c7cf7e7cf607cf427cf247cf067ce,
        0xe87cecb7cead7ce907ce737ce557ce387ce1b7cdfe7cde27cdc57cda87cd8b7c,
        0xd6f7cd527cd367cd1a7ccfe7cce27ccc67ccaa7cc8e7cc727cc567cc3b7cc1f7,
        0xcc047cbe87cbcd7cbb27cb977cb7c7cb617cb467cb2b7cb107caf67cadb7cac0,
        0x7caa67ca8c7ca717ca577ca3d7ca237ca097c9ef7c9d57c9bc7c9a27c9887c96,
        0xf7c9557c93c7c9237c9097c8f07c8d77c8be7c8a57c88c7c8737c85b7c8427c8,
        0x297c8117c7f87c7e07c7c87c7af7c7977c77f7c7677c74f7c7377c71f7c7087c,
        0x6f07c6d87c6c17c6a97c6927c67a7c6637c64c7c6357c61e7c6067c5f07c5d97,
        0xc5c27c5ab7c5947c57e7c5677c5507c53a7c5247c50d7c4f77c4e17c4cb7c4b4,
        0x7c49e7c4887c4737c45d7c4477c4317c41c7c4067c3f07c3db7c3c57c3b07c39,
        0xb7c3867c3707c35b7c3467c3317c31c7c3077c2f37c2de7c2c97c2b47c2a07c2,
        0x8b7c2777c2627c24e7c23a7c2257c2117c1fd7c1e97c1d57c1c17c1ad7c1997c,
        0x1857c1727c15e7c14a7c1377c1237c1107c0fc7c0e97c0d67c0c27c0af7c09c7,
        0xc0897c0767c0637c0507c03d7c02a7c0187c0057bff27bfe07bfcd7bfba7bfa8,
        0x7bf967bf837bf717bf5f7bf4c7bf3a7bf287bf167bf047bef27bee07becf7beb,
        0xd7beab7be997be887be767be657be537be427be307be1f7be0e7bdfc7bdeb7bd,
        0xda7bdc97bdb87bda77bd967bd857bd747bd637bd537bd427bd317bd217bd107b,
        0xd007bcef7bcdf7bcce7bcbe7bcae7bc9e7bc8d7bc7d7bc6d7bc5d7bc4d7bc3d7,
        0xbc2d7bc1d7bc0e7bbfe7bbee7bbde7bbcf7bbbf7bbb07bba07bb917bb817bb72,
        0x7bb637bb547bb447bb357bb267bb177bb087baf97baea7badb7bacc7babd7baa,
        0xf7baa07ba917ba837ba747ba667ba577ba497ba3a7ba2c7ba1d7ba0f7ba017b9,
        0xf37b9e57b9d77b9c87b9ba7b9ac7b99f7b9917b9837b9757b9677b95a7b94c7b,
        0x93e7b9317b9237b9167b9087b8fb7b8ed7b8e07b8d37b8c57b8b87b8ab7b89e7,
        0xb8917b8847b8777b86a7b85d7b8507b8437b8367b82a7b81d7b8107b8047b7f7,
        0x7b7eb7b7de7b7d27b7c57b7b97b7ad7b7a07b7947b7887b77c7b76f7b7637b75,
        0x77b74b7b73f7b7337b7277b71c7b7107b7047b6f87b6ed7b6e17b6d57b6ca7b6,
        0xbe7b6b37b6a77b69c7b6917b6857b67a7b66f7b6637b6587b64d7b6427b6377b,
        0x62c7b6217b6167b60b7b6007b5f57b5eb7b5e07b5d57b5cb7b5c07b5b57b5ab7,
        0xb5a07b5967b58b7b5817b5777b56c7b5627b5587b54e7b5437b5397b52f7b525,
        0x7b51b7b5117b5077b4fd7b4f47b4ea7b4e07b4d67b4cd7b4c37b4b97b4b07b4a,
        0x67b49d7b4937b48a7b4807b4777b46e7b4647b45b7b4527b4497b4407b4377b4,
        0x2e7b4257b41c7b4137b40a7b4017b3f87b3ef7b3e77b3de7b3d57b3cd7b3c47b,
        0x3bb7b3b37b3aa7b3a27b39a7b3917b3897b3817b3787b3707b3687b3607b3587,
        0xb3507b3487b3407b3387b3307b3287b3207b3187b3107b3097b3017b2f97b2f2,
        0x7b2ea7b2e37b2db7b2d47b2cc7b2c57b2bd7b2b67b2af7b2a87b2a07b2997b29,
        0x27b28b7b2847b27d7b2767b26f7b2687b2617b25a7b2537b24d7b2467b23f7b2,
        0x397b2327b22b7b2257b21e7b2187b2127b20b7b2057b1ff7b1f87b1f27b1ec7b,
        0x1e67b1e07b1d97b1d37b1cd7b1c77b1c27b1bc7b1b67b1b07b1aa7b1a47b19f7,
        0xb1997b1937b18e7b1887b1837b17d7b1787b1727b16d7b1687b1627b15d7b158,
        0x7b1537b14e7b1497b1437b13e7b1397b1347b1307b12b7b1267b1217b11c7b11,
        0x87b1137b10e7b10a7b1057b1017b0fc7b0f87b0f37b0ef7b0ea7b0e67b0e27b0,
        0xde7b0d97b0d57b0d17b0cd7b0c97b0c57b0c17b0bd7b0b97b0b57b0b27b0ae7b,
        0x0aa7b0a77b0a37b09f7b09c7b0987b0957b0917b08e7b08a7b0877b0847b0817,
        0xb07d7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b05f7b05d7b05a,
        0x7b0577b0557b0527b04f7b04d7b04a7b0487b0457b0437b0417b03e7b03c7b03,
        0xa7b0387b0367b0347b0317b02f7b02d7b02c7b02a7b0287b0267b0247b0227b0,
        0x217b01f7b01e7b01c7b01a7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fe847f5847e3847c9847a68477b847488470c846c98467f8462d845d48457,
        0x48450e844a284430843b98433d842bc84236841ad8411f8408f83ffa83f6383e,
        0xca83e2d83d8f83cef83c4d83ba983b0583a5f839b88391183868837c08371783,
        0x66e835c58351c83473833ca833228327a831d28312b8308582fdf82f3a82e958,
        0x2df282d4f82cad82c0c82b6c82acd82a2f82992828f68285b827c0827278268f,
        0x825f882562824cd82439823a68231582284821f482166820d88204c81fc081f3,
        0x681ead81e2481d9d81d1781c9181c0d81b8a81b0781a8681a068198681908818,
        0x8a8180e81792817178169d81624815ac81535814bf81449813d581361812ee81,
        0x27c8120b8119a8112b810bc8104e80fe080f7480f0880e9d80e3380dc980d608,
        0x0cf880c9180c2a80bc480b5f80afa80a9680a33809d08096e8090d808ac8084c,
        0x807ec8078e8072f806d28067580618805bc8056180506804ac80452803f9803a,
        0x180349802f18029a80244801ee8019980144800f08009c800487fff57ffa37ff,
        0x517ff007feaf7fe5e7fe0e7fdbf7fd6f7fd217fcd37fc857fc377fbea7fb9e7f,
        0xb527fb067fabb7fa707fa257f9db7f9927f9487f8ff7f8b77f86f7f8277f7e07,
        0xf7997f7527f70c7f6c67f6807f63b7f5f67f5b27f56e7f52a7f4e67f4a37f461,
        0x7f41e7f3dc7f39a7f3597f3187f2d77f2967f2567f2167f1d67f1977f1587f11,
        0x97f0db7f09d7f05f7f0227efe47efa77ef6b7ef2e7eef27eeb67ee7b7ee3f7ee,
        0x047edca7ed8f7ed557ed1b7ece17eca87ec6f7ec367ebfd7ebc57eb8c7eb547e,
        0xb1d7eae57eaae7ea777ea407ea0a7e9d37e99d7e9687e9327e8fd7e8c77e8927,
        0xe85e7e8297e7f57e7c17e78d7e75a7e7267e6f37e6c07e68d7e65b7e6287e5f6,
        0x7e5c47e5927e5617e52f7e4fe7e4cd7e49c7e46c7e43b7e40b7e3db7e3ab7e37,
        0xc7e34c7e31d7e2ee7e2bf7e2907e2627e2337e2057e1d77e1a97e17c7e14e7e1,
        0x217e0f47e0c77e09a7e06d7e0417e0147dfe87dfbc7df907df657df397df0e7d,
        0xee37deb77de8d7de627de377de0d7dde37ddb87dd8f7dd657dd3b7dd127dce87,
        0xdcbf7dc967dc6d7dc447dc1c7dbf37dbcb7dba27db7a7db527db2b7db037dadc,
        0x7dab47da8d7da667da3f7da187d9f17d9cb7d9a47d97e7d9587d9327d90c7d8e,
        0x67d8c07d89b7d8757d8507d82b7d8067d7e17d7bc7d7977d7737d74e7d72a7d7,
        0x067d6e27d6be7d69a7d6767d6537d62f7d60c7d5e87d5c57d5a27d57f7d55d7d,
        0x53a7d5177d4f57d4d27d4b07d48e7d46c7d44a7d4287d4077d3e57d3c37d3a27,
        0xd3817d3607d33f7d31e7d2fd7d2dc7d2bb7d29b7d27a7d25a7d23a7d2197d1f9,
        0x7d1d97d1ba7d19a7d17a7d15b7d13b7d11c7d0fd7d0dd7d0be7d09f7d0807d06,
        0x27d0437d0247d0067cfe77cfc97cfab7cf8d7cf6f7cf517cf337cf157cef77ce,
        0xda7cebc7ce9f7ce817ce647ce477ce2a7ce0d7cdf07cdd37cdb67cd9a7cd7d7c,
        0xd617cd447cd287cd0c7ccf07ccd47ccb87cc9c7cc807cc647cc487cc2d7cc117,
        0xcbf67cbdb7cbbf7cba47cb897cb6e7cb537cb387cb1e7cb037cae87cace7cab3,
        0x7ca997ca7e7ca647ca4a7ca307ca167c9fc7c9e27c9c87c9af7c9957c97b7c96,
        0x27c9497c92f7c9167c8fd7c8e47c8cb7c8b27c8997c8807c8677c84e7c8367c8,
        0x1d7c8057c7ec7c7d47c7bc7c7a37c78b7c7737c75b7c7437c72b7c7137c6fc7c,
        0x6e47c6cc7c6b57c69d7c6867c66f7c6577c6407c6297c6127c5fb7c5e47c5cd7,
        0xc5b67c5a07c5897c5727c55c7c5457c52f7c5187c5027c4ec7c4d67c4c07c4a9,
        0x7c4937c47e7c4687c4527c43c7c4267c4117c3fb7c3e67c3d07c3bb7c3a57c39,
        0x07c37b7c3667c3517c33c7c3277c3127c2fd7c2e87c2d37c2bf7c2aa7c2967c2,
        0x817c26d7c2587c2447c2307c21b7c2077c1f37c1df7c1cb7c1b77c1a37c18f7c,
        0x17c7c1687c1547c1417c12d7c11a7c1067c0f37c0df7c0cc7c0b97c0a67c0937,
        0xc07f7c06c7c0597c0477c0347c0217c00e7bffb7bfe97bfd67bfc47bfb17bf9f,
        0x7bf8c7bf7a7bf687bf567bf437bf317bf1f7bf0d7befb7bee97bed77bec67beb,
        0x47bea27be907be7f7be6d7be5c7be4a7be397be287be167be057bdf47bde37bd,
        0xd17bdc07bdaf7bd9e7bd8d7bd7d7bd6c7bd5b7bd4a7bd3a7bd297bd187bd087b,
        0xcf77bce77bcd77bcc67bcb67bca67bc957bc857bc757bc657bc557bc457bc357,
        0xbc257bc167bc067bbf67bbe67bbd77bbc77bbb77bba87bb997bb897bb7a7bb6a,
        0x7bb5b7bb4c7bb3d7bb2e7bb1e7bb0f7bb007baf17bae37bad47bac57bab67baa,
        0x77ba997ba8a7ba7b7ba6d7ba5e7ba507ba417ba337ba257ba167ba087b9fa7b9,
        0xec7b9de7b9d07b9c17b9b37b9a67b9987b98a7b97c7b96e7b9607b9537b9457b,
        0x9377b92a7b91c7b90f7b9017b8f47b8e77b8d97b8cc7b8bf7b8b27b8a57b8977,
        0xb88a7b87d7b8707b8637b8577b84a7b83d7b8307b8237b8177b80a7b7fd7b7f1,
        0x7b7e47b7d87b7cb7b7bf7b7b37b7a67b79a7b78e7b7827b7767b7697b75d7b75,
        0x17b7457b7397b72d7b7227b7167b70a7b6fe7b6f27b6e77b6db7b6d07b6c47b6,
        0xb97b6ad7b6a27b6967b68b7b6807b6747b6697b65e7b6537b6487b63d7b6317b,
        0x6267b61c7b6117b6067b5fb7b5f07b5e57b5db7b5d07b5c57b5bb7b5b07b5a67,
        0xb59b7b5917b5867b57c7b5727b5677b55d7b5537b5497b53e7b5347b52a7b520,
        0x7b5167b50c7b5027b4f97b4ef7b4e57b4db7b4d17b4c87b4be7b4b57b4ab7b4a,
        0x17b4987b48e7b4857b47c7b4727b4697b4607b4577b44d7b4447b43b7b4327b4,
        0x297b4207b4177b40e7b4057b3fc7b3f47b3eb7b3e27b3d97b3d17b3c87b3c07b,
        0x3b77b3af7b3a67b39e7b3957b38d7b3857b37c7b3747b36c7b3647b35c7b3547,
        0xb34c7b3447b33c7b3347b32c7b3247b31c7b3147b30c7b3057b2fd7b2f57b2ee,
        0x7b2e67b2df7b2d77b2d07b2c87b2c17b2ba7b2b27b2ab7b2a47b29d7b2967b28,
        0xe7b2877b2807b2797b2727b26b7b2657b25e7b2577b2507b2497b2437b23c7b2,
        0x357b22f7b2287b2227b21b7b2157b20e7b2087b2027b1fb7b1f57b1ef7b1e97b,
        0x1e37b1dd7b1d67b1d07b1ca7b1c47b1bf7b1b97b1b37b1ad7b1a77b1a27b19c7,
        0xb1967b1917b18b7b1857b1807b17b7b1757b1707b16a7b1657b1607b15b7b155,
        0x7b1507b14b7b1467b1417b13c7b1377b1327b12d7b1287b1237b11f7b11a7b11,
        0x57b1117b10c7b1077b1037b0fe7b0fa7b0f57b0f17b0ed7b0e87b0e47b0e07b0,
        0xdc7b0d77b0d37b0cf7b0cb7b0c77b0c37b0bf7b0bb7b0b77b0b47b0b07b0ac7b,
        0x0a87b0a57b0a17b09d7b09a7b0967b0937b0907b08c7b0897b0857b0827b07f7,
        0xb07c7b0797b0757b0727b06f7b06c7b0697b0677b0647b0617b05e7b05b7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0327b0307b02e7b02c7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 242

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
        checkHeight grid (reachTick 204 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P242
