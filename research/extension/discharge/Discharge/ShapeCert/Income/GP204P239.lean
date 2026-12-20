import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfd83bf583be783bd383bba83b9c83b7983b5083b2283aef83ab783a7,
        0xb83a3a839f5839ab8395d8390b838b58385c837ff8379e8373b836d58366b835,
        0xff8359183520834ad83437833c083347832cd83251831d383154830d48305382,
        0xfd182f4f82ecb82e4782dc282d3d82cb782c3182baa82b2482a9d82a17829908,
        0x290982883827fc82776826f08266a825e48255f824da82456823d28234f822cc,
        0x82249821c782145820c48204481fc481f4581ec681e4881dcb81d4e81cd281c5,
        0x681bdb81b6181ae781a6e819f68197f81908818918181c817a781733816bf816,
        0x4d815da81569814f88148881418813a98133b812ce81261811f5811898111e81,
        0x0b48104a80fe180f7980f1180eaa80e4480dde80d7980d1480cb080c4c80bea8,
        0x0b8780b2680ac480a6480a04809a580946808e88088a8082d807d08077480718,
        0x806bd8066380609805b080557804fe804a68044f803f8803a18034c802f6802a,
        0x18024d801f9801a580152800ff800ad8005b8000a7ffb97ff697ff197fec97fe,
        0x7a7fe2b7fddd7fd8f7fd427fcf57fca87fc5c7fc107fbc57fb7a7fb2f7fae57f,
        0xa9b7fa527fa087f9c07f9777f92f7f8e87f8a07f8597f8137f7cd7f7877f7417,
        0xf6fc7f6b77f6737f62f7f5eb7f5a77f5647f5217f4df7f49d7f45b7f4197f3d8,
        0x7f3977f3567f3167f2d67f2967f2577f2187f1d97f19a7f15c7f11e7f0e07f0a,
        0x37f0667f0297efec7efb07ef747ef387eefc7eec17ee867ee4b7ee117edd77ed,
        0x9d7ed637ed2a7ecf07ecb77ec7f7ec467ec0e7ebd67eb9e7eb677eb2f7eaf87e,
        0xac27ea8b7ea557ea1f7e9e97e9b37e97e7e9487e9137e8de7e8aa7e8767e8417,
        0xe80d7e7da7e7a67e7737e7407e70d7e6da7e6a87e6757e6437e6117e5e07e5ae,
        0x7e57d7e54c7e51b7e4ea7e4ba7e4897e4597e4297e3f97e3ca7e39a7e36b7e33,
        0xc7e30d7e2de7e2b07e2817e2537e2257e1f77e1ca7e19c7e16f7e1427e1157e0,
        0xe87e0bb7e08f7e0627e0367e00a7dfde7dfb37df877df5c7df317df057dedb7d,
        0xeb07de857de5b7de307de067dddc7ddb27dd897dd5f7dd367dd0d7dce37dcba7,
        0xdc927dc697dc407dc187dbf07dbc87dba07db787db507db287db017dada7dab3,
        0x7da8b7da657da3e7da177d9f17d9ca7d9a47d97e7d9587d9327d90c7d8e77d8c,
        0x17d89c7d8777d8517d82c7d8077d7e37d7be7d79a7d7757d7517d72d7d7097d6,
        0xe57d6c17d69d7d67a7d6567d6337d6107d5ed7d5ca7d5a77d5847d5617d53f7d,
        0x51c7d4fa7d4d87d4b57d4937d4727d4507d42e7d40c7d3eb7d3ca7d3a87d3877,
        0xd3667d3457d3247d3047d2e37d2c27d2a27d2817d2617d2417d2217d2017d1e1,
        0x7d1c17d1a27d1827d1637d1437d1247d1057d0e67d0c77d0a87d0897d06a7d04,
        0xc7d02d7d00f7cff17cfd27cfb47cf967cf787cf5a7cf3c7cf1f7cf017cee37ce,
        0xc67cea97ce8b7ce6e7ce517ce347ce177cdfa7cdde7cdc17cda47cd887cd6b7c,
        0xd4f7cd337cd177ccfb7ccdf7ccc37cca77cc8b7cc6f7cc547cc387cc1d7cc017,
        0xcbe67cbcb7cbb07cb957cb7a7cb5f7cb447cb297cb0f7caf47cada7cabf7caa5,
        0x7ca8b7ca707ca567ca3c7ca227ca087c9ef7c9d57c9bb7c9a27c9887c96f7c95,
        0x57c93c7c9237c90a7c8f07c8d77c8be7c8a67c88d7c8747c85b7c8437c82a7c8,
        0x127c7f97c7e17c7c97c7b17c7987c7807c7687c7517c7397c7217c7097c6f27c,
        0x6da7c6c27c6ab7c6947c67c7c6657c64e7c6377c6207c6097c5f27c5db7c5c47,
        0xc5ad7c5977c5807c56a7c5537c53d7c5267c5107c4fa7c4e47c4cd7c4b77c4a1,
        0x7c48c7c4767c4607c44a7c4347c41f7c4097c3f47c3de7c3c97c3b47c39e7c38,
        0x97c3747c35f7c34a7c3357c3207c30b7c2f67c2e27c2cd7c2b87c2a47c28f7c2,
        0x7b7c2677c2527c23e7c22a7c2167c2017c1ed7c1d97c1c57c1b27c19e7c18a7c,
        0x1767c1637c14f7c13b7c1287c1147c1017c0ee7c0da7c0c77c0b47c0a17c08e7,
        0xc07b7c0687c0557c0427c02f7c01d7c00a7bff77bfe57bfd27bfc07bfad7bf9b,
        0x7bf897bf767bf647bf527bf407bf2e7bf1c7bf0a7bef87bee67bed47bec27beb,
        0x17be9f7be8d7be7c7be6a7be597be477be367be257be137be027bdf17bde07bd,
        0xcf7bdbe7bdad7bd9c7bd8b7bd7a7bd697bd597bd487bd377bd277bd167bd067b,
        0xcf57bce57bcd47bcc47bcb47bca47bc947bc837bc737bc637bc537bc437bc337,
        0xbc247bc147bc047bbf47bbe57bbd57bbc67bbb67bba77bb977bb887bb787bb69,
        0x7bb5a7bb4b7bb3c7bb2c7bb1d7bb0e7baff7baf07bae27bad37bac47bab57baa,
        0x67ba987ba897ba7b7ba6c7ba5e7ba4f7ba417ba327ba247ba167ba087b9f97b9,
        0xeb7b9dd7b9cf7b9c17b9b37b9a57b9977b9897b97c7b96e7b9607b9537b9457b,
        0x9377b92a7b91c7b90f7b9017b8f47b8e77b8d97b8cc7b8bf7b8b27b8a57b8987,
        0xb88b7b87e7b8717b8647b8577b84a7b83d7b8307b8247b8177b80a7b7fe7b7f1,
        0x7b7e57b7d87b7cc7b7c07b7b37b7a77b79b7b78e7b7827b7767b76a7b75e7b75,
        0x27b7467b73a7b72e7b7227b7167b70b7b6ff7b6f37b6e87b6dc7b6d07b6c57b6,
        0xb97b6ae7b6a37b6977b68c7b6817b6757b66a7b65f7b6547b6497b63e7b6337b,
        0x6287b61d7b6127b6077b5fc7b5f17b5e67b5dc7b5d17b5c67b5bc7b5b17b5a77,
        0xb59c7b5927b5887b57d7b5737b5697b55e7b5547b54a7b5407b5367b52c7b522,
        0x7b5187b50e7b5047b4fa7b4f07b4e67b4dd7b4d37b4c97b4c07b4b67b4ac7b4a,
        0x37b4997b4907b4877b47d7b4747b46b7b4617b4587b44f7b4467b43d7b4347b4,
        0x2b7b4227b4197b4107b4077b3fe7b3f57b3ed7b3e47b3db7b3d37b3ca7b3c17b,
        0x3b97b3b07b3a87b39f7b3977b38f7b3867b37e7b3767b36e7b3667b35d7b3557,
        0xb34d7b3457b33d7b3357b32d7b3267b31e7b3167b30e7b3077b2ff7b2f77b2f0,
        0x7b2e87b2e17b2d97b2d27b2ca7b2c37b2bc7b2b47b2ad7b2a67b29f7b2977b29,
        0x07b2897b2827b27b7b2747b26d7b2667b2607b2597b2527b24b7b2447b23e7b2,
        0x377b2317b22a7b2247b21d7b2177b2107b20a7b2047b1fd7b1f77b1f17b1eb7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b57b1af7b1a97b1a37b19e7,
        0xb1987b1927b18d7b1877b1827b17c7b1777b1717b16c7b1677b1617b15c7b157,
        0x7b1527b14d7b1487b1437b13e7b1397b1347b12f7b12a7b1257b1207b11c7b11,
        0x77b1127b10e7b1097b1047b1007b0fb7b0f77b0f37b0ee7b0ea7b0e67b0e17b0,
        0xdd7b0d97b0d57b0d17b0cd7b0c97b0c57b0c17b0bd7b0b97b0b57b0b17b0ad7b,
        0x0aa7b0a67b0a27b09f7b09b7b0987b0947b0917b08d7b08a7b0877b0837b0807,
        0xb07d7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b05f7b05c7b05a,
        0x7b0577b0547b0527b04f7b04d7b04a7b0487b0457b0437b0417b03e7b03c7b03,
        0xa7b0387b0357b0337b0317b02f7b02d7b02b7b02a7b0287b0267b0247b0227b0,
        0x217b01f7b01d7b01c7b01a7b0197b0187b0167b0157b0137b0127b0117b0107b,
        0x00f7b00e7b00d7b00b7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bff83bf983bee83bdd83bc783bab83b8a83b6483b3983b0983ad383a9983a5,
        0xb83a17839d08398483934838e0838888382d837ce8376d83708836a083635835,
        0xc883558834e683472833fc833848330a8328f832128319483114830948301282,
        0xf9082f0d82e8982e0482d7f82cfa82c7482bed82b6782ae082a5a829d38294c8,
        0x28c68283f827b982732826ad82627825a28251d8249882414823908230d8228a,
        0x822088218682105820848200481f8481f0581e8781e0981d8c81d0f81c9481c1,
        0x881b9e81b2481aab81a32819ba81943818cc81856817e18176d816f981686816,
        0x13815a181530814c081450813e18137281304812978122b811bf81154810e981,
        0x07f8101680fad80f4580ede80e7780e1180dab80d4680ce280c7e80c1b80bb88,
        0x0b5680af580a9480a34809d48097580916808b98085b807fe807a280746806eb,
        0x8069080636805dc805838052a804d28047a80423803cd8037680321802cb8027,
        0x780222801cf8017b80128800d680084800337ffe17ff917ff417fef17fea27fe,
        0x537fe047fdb67fd697fd1b7fcce7fc827fc367fbea7fb9f7fb547fb0a7fac07f,
        0xa767fa2d7f9e47f99b7f9537f90b7f8c47f87d7f8367f7f07f7aa7f7647f71f7,
        0xf6da7f6957f6517f60d7f5c97f5867f5437f5007f4be7f47c7f43a7f3f87f3b7,
        0x7f3767f3367f2f67f2b67f2767f2377f1f87f1b97f17b7f13d7f0ff7f0c17f08,
        0x47f0477f00a7efce7ef927ef567ef1a7eedf7eea47ee697ee2e7edf47edba7ed,
        0x807ed467ed0d7ecd47ec9b7ec627ec2a7ebf27ebba7eb827eb4b7eb147eadd7e,
        0xaa67ea707ea3a7ea047e9ce7e9987e9637e92e7e8f97e8c47e8907e85b7e8277,
        0xe7f47e7c07e78c7e7597e7267e6f37e6c17e68e7e65c7e62a7e5f97e5c77e596,
        0x7e5647e5337e5027e4d27e4a17e4717e4417e4117e3e17e3b27e3837e3537e32,
        0x47e2f67e2c77e2997e26a7e23c7e20e7e1e17e1b37e1867e1587e12b7e0fe7e0,
        0xd27e0a57e0797e04c7e0207dff47dfc87df9d7df717df467df1b7def07dec57d,
        0xe9a7de707de467de1b7ddf17ddc77dd9e7dd747dd4a7dd217dcf87dccf7dca67,
        0xdc7d7dc557dc2c7dc047dbdc7dbb47db8c7db647db3c7db157daed7dac67da9f,
        0x7da787da517da2a7da047d9dd7d9b77d9917d96b7d9457d91f7d8f97d8d47d8a,
        0xe7d8897d8647d83f7d81a7d7f57d7d07d7ac7d7877d7637d73f7d71b7d6f77d6,
        0xd37d6af7d68b7d6687d6457d6217d5fe7d5db7d5b87d5957d5737d5507d52d7d,
        0x50b7d4e97d4c77d4a47d4827d4617d43f7d41d7d3fc7d3da7d3b97d3987d3777,
        0xd3567d3357d3147d2f37d2d37d2b27d2927d2717d2517d2317d2117d1f17d1d1,
        0x7d1b27d1927d1727d1537d1347d1157d0f57d0d67d0b77d0997d07a7d05b7d03,
        0xd7d01e7d0007cfe17cfc37cfa57cf877cf697cf4b7cf2d7cf107cef27ced57ce,
        0xb77ce9a7ce7d7ce607ce437ce267ce097cdec7cdcf7cdb37cd967cd7a7cd5d7c,
        0xd417cd257cd097cced7ccd17ccb57cc997cc7d7cc627cc467cc2b7cc0f7cbf47,
        0xcbd97cbbd7cba27cb877cb6c7cb527cb377cb1c7cb017cae77cacc7cab27ca98,
        0x7ca7e7ca637ca497ca2f7ca157c9fc7c9e27c9c87c9ae7c9957c97b7c9627c94,
        0x97c92f7c9167c8fd7c8e47c8cb7c8b27c8997c8807c8687c84f7c8367c81e7c8,
        0x067c7ed7c7d57c7bd7c7a57c78c7c7747c75c7c7457c72d7c7157c6fd7c6e67c,
        0x6ce7c6b77c69f7c6887c6717c6597c6427c62b7c6147c5fd7c5e67c5cf7c5b97,
        0xc5a27c58b7c5757c55e7c5487c5317c51b7c5057c4ef7c4d97c4c27c4ac7c496,
        0x7c4817c46b7c4557c43f7c42a7c4147c3ff7c3e97c3d47c3be7c3a97c3947c37,
        0xf7c3697c3547c33f7c32b7c3167c3017c2ec7c2d77c2c37c2ae7c29a7c2857c2,
        0x717c25c7c2487c2347c2207c20b7c1f77c1e37c1cf7c1bb7c1a87c1947c1807c,
        0x16c7c1597c1457c1327c11e7c10b7c0f77c0e47c0d17c0be7c0ab7c0977c0847,
        0xc0717c05e7c04c7c0397c0267c0137c0017bfee7bfdb7bfc97bfb67bfa47bf92,
        0x7bf7f7bf6d7bf5b7bf497bf377bf257bf137bf017beef7bedd7becb7beb97bea,
        0x87be967be857be737be617be507be3f7be2d7be1c7be0b7bdfa7bde87bdd77bd,
        0xc67bdb57bda47bd937bd837bd727bd617bd507bd407bd2f7bd1e7bd0e7bcfd7b,
        0xced7bcdd7bccc7bcbc7bcac7bc9c7bc8b7bc7b7bc6b7bc5b7bc4b7bc3b7bc2c7,
        0xbc1c7bc0c7bbfc7bbed7bbdd7bbcd7bbbe7bbae7bb9f7bb8f7bb807bb717bb62,
        0x7bb527bb437bb347bb257bb167bb077baf87bae97bada7bacb7babd7baae7ba9,
        0xf7ba907ba827ba737ba657ba567ba487ba3a7ba2b7ba1d7ba0f7ba007b9f27b9,
        0xe47b9d67b9c87b9ba7b9ac7b99e7b9907b9837b9757b9677b9597b94c7b93e7b,
        0x9317b9237b9167b9087b8fb7b8ed7b8e07b8d37b8c67b8b87b8ab7b89e7b8917,
        0xb8847b8777b86a7b85d7b8507b8447b8377b82a7b81d7b8117b8047b7f87b7eb,
        0x7b7df7b7d27b7c67b7b97b7ad7b7a17b7957b7887b77c7b7707b7647b7587b74,
        0xc7b7407b7347b7287b71c7b7117b7057b6f97b6ed7b6e27b6d67b6cb7b6bf7b6,
        0xb47b6a87b69d7b6917b6867b67b7b6707b6647b6597b64e7b6437b6387b62d7b,
        0x6227b6177b60c7b6017b5f77b5ec7b5e17b5d67b5cc7b5c17b5b77b5ac7b5a27,
        0xb5977b58d7b5827b5787b56e7b5637b5597b54f7b5457b53b7b5317b5277b51d,
        0x7b5137b5097b4ff7b4f57b4eb7b4e17b4d87b4ce7b4c47b4bb7b4b17b4a87b49,
        0xe7b4957b48b7b4827b4797b46f7b4667b45d7b4547b44a7b4417b4387b42f7b4,
        0x267b41d7b4147b40b7b4037b3fa7b3f17b3e87b3e07b3d77b3ce7b3c67b3bd7b,
        0x3b57b3ac7b3a47b39b7b3937b38b7b3827b37a7b3727b36a7b3617b3597b3517,
        0xb3497b3417b3397b3317b32a7b3227b31a7b3127b30a7b3037b2fb7b2f37b2ec,
        0x7b2e47b2dd7b2d57b2ce7b2c77b2bf7b2b87b2b17b2a97b2a27b29b7b2947b28,
        0xd7b2867b27f7b2787b2717b26a7b2637b25c7b2557b24f7b2487b2417b23b7b2,
        0x347b22d7b2277b2207b21a7b2137b20d7b2077b2007b1fa7b1f47b1ee7b1e77b,
        0x1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b87b1b27b1ac7b1a67b1a07b19b7,
        0xb1957b1907b18a7b1847b17f7b17a7b1747b16f7b1697b1647b15f7b15a7b154,
        0x7b14f7b14a7b1457b1407b13b7b1367b1317b12c7b1287b1237b11e7b1197b11,
        0x57b1107b10b7b1077b1027b0fe7b0f97b0f57b0f07b0ec7b0e87b0e37b0df7b0,
        0xdb7b0d77b0d37b0cf7b0cb7b0c77b0c37b0bf7b0bb7b0b77b0b37b0af7b0ac7b,
        0x0a87b0a47b0a17b09d7b09a7b0967b0937b08f7b08c7b0887b0857b0827b07f7,
        0xb07b7b0787b0757b0727b06f7b06c7b0697b0667b0637b0617b05e7b05b7b058,
        0x7b0567b0537b0507b04e7b04b7b0497b0467b0447b0427b03f7b03d7b03b7b03,
        0x97b0377b0347b0327b0307b02e7b02c7b02a7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 239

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
        checkHeight grid (reachTick 204 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P239
