import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fe837f6837ea837da837c4837aa8378b837688374183715836e4836b,
        0x0836788363b835fb835b78356f83525834d68348583430833d98337e83321832,
        0xc283260831fb831958312c830c28305682fe882f7882f0782e9582e2182dad82,
        0xd3782cc082c4882bcf82b5682adc82a62829e78296b828ef82873827f78277a8,
        0x26fd8268182604825878250a8248d8241082394823188229c82220821a482129,
        0x820ae8203381fb981f3f81ec581e4c81dd481d5c81ce481c6d81bf681b8081b0,
        0xa81a9581a20819ac81939818c681853817e181770816ff8168f8161f815b0815,
        0x42814d481467813fa8138e81322812b78124d811e38117a81111810a98104180,
        0xfda80f7480f0e80ea980e4480de080d7c80d1980cb780c5580bf480b9380b338,
        0x0ad380a7480a15809b780959808fc808a080844807e88078d80733806d98067f,
        0x80626805ce805768051e804c7804708041a803c48036f8031b802c6802728021,
        0xf801cc8017a80128800d680085800347ffe47ff947ff447fef57fea77fe587fe,
        0x0b7fdbd7fd707fd247fcd77fc8c7fc407fbf57fbaa7fb607fb167facd7fa837f,
        0xa3b7f9f27f9aa7f9627f91b7f8d47f88d7f8477f8017f7bb7f7767f7317f6ec7,
        0xf6a87f6647f6207f5dd7f59a7f5577f5157f4d37f4917f4507f40f7f3ce7f38d,
        0x7f34d7f30d7f2cd7f28e7f24f7f2107f1d27f1937f1567f1187f0db7f09d7f06,
        0x17f0247efe87efac7ef707ef357eef97eebe7ee847ee497ee0f7edd57ed9b7ed,
        0x627ed297ecf07ecb77ec7f7ec467ec0e7ebd77eb9f7eb687eb317eafa7eac37e,
        0xa8d7ea577ea217e9eb7e9b67e9817e94c7e9177e8e27e8ae7e87a7e8467e8127,
        0xe7de7e7ab7e7787e7457e7127e6e07e6ad7e67b7e6497e6177e5e67e5b57e583,
        0x7e5527e5227e4f17e4c17e4907e4607e4307e4017e3d17e3a27e3737e3447e31,
        0x57e2e77e2b87e28a7e25c7e22e7e2007e1d37e1a57e1787e14b7e11e7e0f17e0,
        0xc57e0987e06c7e0407e0147dfe87dfbd7df917df667df3b7df107dee57deba7d,
        0xe907de657de3b7de117dde77ddbd7dd947dd6a7dd417dd187dcef7dcc67dc9d7,
        0xdc747dc4c7dc247dbfb7dbd37dbab7db847db5c7db347db0d7dae67dabf7da98,
        0x7da717da4a7da237d9fd7d9d77d9b07d98a7d9647d93e7d9197d8f37d8ce7d8a,
        0x87d8837d85e7d8397d8147d7f07d7cb7d7a67d7827d75e7d73a7d7167d6f27d6,
        0xce7d6aa7d6877d6637d6407d61d7d5fa7d5d77d5b47d5917d56f7d54c7d52a7d,
        0x5077d4e57d4c37d4a17d47f7d45d7d43c7d41a7d3f97d3d77d3b67d3957d3747,
        0xd3537d3327d3117d2f17d2d07d2b07d28f7d26f7d24f7d22f7d20f7d1ef7d1cf,
        0x7d1b07d1907d1717d1517d1327d1137d0f47d0d57d0b67d0977d0787d05a7d03,
        0xb7d01d7cfff7cfe07cfc27cfa47cf867cf687cf4a7cf2d7cf0f7cef27ced47ce,
        0xb77ce997ce7c7ce5f7ce427ce257ce087cdec7cdcf7cdb27cd967cd7a7cd5d7c,
        0xd417cd257cd097cced7ccd17ccb57cc997cc7d7cc627cc467cc2b7cc107cbf47,
        0xcbd97cbbe7cba37cb887cb6d7cb527cb387cb1d7cb027cae87cacd7cab37ca99,
        0x7ca7f7ca647ca4a7ca307ca167c9fd7c9e37c9c97c9b07c9967c97d7c9637c94,
        0xa7c9317c9177c8fe7c8e57c8cc7c8b37c89b7c8827c8697c8517c8387c8207c8,
        0x077c7ef7c7d77c7be7c7a67c78e7c7767c75e7c7467c72f7c7177c6ff7c6e87c,
        0x6d07c6b97c6a17c68a7c6737c65c7c6447c62d7c6167c5ff7c5e97c5d27c5bb7,
        0xc5a47c58e7c5777c5617c54a7c5347c51e7c5077c4f17c4db7c4c57c4af7c499,
        0x7c4837c46d7c4587c4427c42c7c4177c4017c3ec7c3d67c3c17c3ac7c3967c38,
        0x17c36c7c3577c3427c32d7c3187c3047c2ef7c2da7c2c67c2b17c29c7c2887c2,
        0x747c25f7c24b7c2377c2237c20e7c1fa7c1e67c1d27c1bf7c1ab7c1977c1837c,
        0x16f7c15c7c1487c1357c1217c10e7c0fb7c0e77c0d47c0c17c0ae7c09b7c0887,
        0xc0757c0627c04f7c03c7c0297c0177c0047bff17bfdf7bfcc7bfba7bfa77bf95,
        0x7bf837bf707bf5e7bf4c7bf3a7bf287bf167bf047bef27bee07becf7bebd7bea,
        0xb7be9a7be887be767be657be537be427be317be1f7be0e7bdfd7bdec7bddb7bd,
        0xca7bdb97bda87bd977bd867bd757bd657bd547bd437bd337bd227bd117bd017b,
        0xcf17bce07bcd07bcc07bcaf7bc9f7bc8f7bc7f7bc6f7bc5f7bc4f7bc3f7bc2f7,
        0xbc1f7bc107bc007bbf07bbe17bbd17bbc17bbb27bba37bb937bb847bb747bb65,
        0x7bb567bb477bb387bb297bb1a7bb0b7bafc7baed7bade7bacf7bac07bab17baa,
        0x37ba947ba867ba777ba687ba5a7ba4c7ba3d7ba2f7ba217ba127ba047b9f67b9,
        0xe87b9da7b9cc7b9be7b9b07b9a27b9947b9867b9787b96b7b95d7b94f7b9427b,
        0x9347b9277b9197b90c7b8fe7b8f17b8e47b8d67b8c97b8bc7b8af7b8a27b8957,
        0xb8887b87b7b86e7b8617b8547b8477b83a7b82e7b8217b8147b8087b7fb7b7ef,
        0x7b7e27b7d67b7c97b7bd7b7b17b7a47b7987b78c7b7807b7747b7687b75c7b75,
        0x07b7447b7387b72c7b7207b7147b7087b6fd7b6f17b6e57b6da7b6ce7b6c37b6,
        0xb77b6ac7b6a07b6957b68a7b67e7b6737b6687b65d7b6527b6477b63c7b6317b,
        0x6267b61b7b6107b6057b5fa7b5ef7b5e57b5da7b5cf7b5c57b5ba7b5b07b5a57,
        0xb59b7b5907b5867b57b7b5717b5677b55d7b5527b5487b53e7b5347b52a7b520,
        0x7b5167b50c7b5027b4f87b4ef7b4e57b4db7b4d17b4c87b4be7b4b57b4ab7b4a,
        0x27b4987b48f7b4857b47c7b4737b4697b4607b4577b44e7b4457b43b7b4327b4,
        0x297b4207b4177b40f7b4067b3fd7b3f47b3eb7b3e37b3da7b3d17b3c97b3c07b,
        0x3b87b3af7b3a77b39e7b3967b38e7b3857b37d7b3757b36d7b3657b35c7b3547,
        0xb34c7b3447b33c7b3347b32d7b3257b31d7b3157b30d7b3067b2fe7b2f67b2ef,
        0x7b2e77b2e07b2d87b2d17b2c97b2c27b2bb7b2b37b2ac7b2a57b29e7b2977b28,
        0xf7b2887b2817b27a7b2737b26d7b2667b25f7b2587b2517b24b7b2447b23d7b2,
        0x377b2307b2297b2237b21c7b2167b2107b2097b2037b1fd7b1f67b1f07b1ea7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b47b1ae7b1a97b1a37b19d7,
        0xb1987b1927b18c7b1877b1817b17c7b1767b1717b16c7b1667b1617b15c7b157,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b12a7b1257b1207b11b7b11,
        0x77b1127b10d7b1097b1047b1007b0fb7b0f77b0f27b0ee7b0ea7b0e57b0e17b0,
        0xdd7b0d97b0d57b0d07b0cc7b0c87b0c47b0c07b0bd7b0b97b0b57b0b17b0ad7b,
        0x0aa7b0a67b0a27b09f7b09b7b0987b0947b0917b08d7b08a7b0877b0837b0807,
        0xb07d7b07a7b0777b0747b0707b06d7b06b7b0687b0657b0627b05f7b05c7b05a,
        0x7b0577b0547b0527b04f7b04c7b04a7b0487b0457b0437b0407b03e7b03c7b03,
        0xa7b0387b0357b0337b0317b02f7b02d7b02b7b0297b0287b0267b0247b0227b0,
        0x217b01f7b01d7b01c7b01a7b0197b0177b0167b0157b0137b0127b0117b0107b,
        0x00f7b00e7b00c7b00b7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837ff837fa837f0837e2837cf837b78379b8377a837548372b836fc836ca8369,
        0x4836598361b835d9835938354a834fd834ad8345a83404833ab83350832f1832,
        0x908322d831c883160830f78308b8301e82fb082f4082ece82e5b82de782d7182,
        0xcfb82c8482c0b82b9282b1982a9f82a24829a98292d828b182835827b88273c8,
        0x26bf82642825c582548824cb8244f823d282355822d98225d821e282166820eb,
        0x8207081ff681f7c81f0281e8981e1081d9881d2081ca881c3181bbb81b4581ac,
        0xf81a5a819e681972818ff8188c8181a817a881737816c781657815e781579815,
        0x0b8149d81430813c381358812ec8128281217811ae81145810dd810758100e80,
        0xfa780f4180edb80e7680e1280dae80d4b80ce880c8680c2480bc380b6380b038,
        0x0aa380a44809e6809888092b808ce8087280816807bb8076080706806ac80652,
        0x805fa805a18054a804f28049b80445803ef8039a80345802f08029c80249801f,
        0x5801a380151800ff800ad8005c8000c7ffbc7ff6c7ff1d7fece7fe7f7fe317fd,
        0xe47fd977fd4a7fcfd7fcb17fc667fc1a7fbd07fb857fb3b7faf17faa87fa5f7f,
        0xa167f9ce7f9867f93e7f8f77f8b07f86a7f8247f7de7f7987f7537f70f7f6ca7,
        0xf6867f6427f5ff7f5bb7f5797f5367f4f47f4b27f4707f42f7f3ee7f3ad7f36d,
        0x7f32d7f2ed7f2ae7f26e7f22f7f1f17f1b37f1747f1377f0f97f0bc7f07f7f04,
        0x27f0067efca7ef8e7ef527ef177eedc7eea17ee667ee2c7edf27edb87ed7f7ed,
        0x457ed0c7ecd37ec9b7ec637ec2a7ebf37ebbb7eb847eb4c7eb157eadf7eaa87e,
        0xa727ea3c7ea067e9d17e99b7e9667e9317e8fc7e8c87e8947e8607e82c7e7f87,
        0xe7c57e7917e75e7e72b7e6f97e6c67e6947e6627e6307e5ff7e5cd7e59c7e56b,
        0x7e53a7e5097e4d97e4a87e4787e4487e4197e3e97e3ba7e38a7e35b7e32c7e2f,
        0xe7e2cf7e2a17e2737e2457e2177e1e97e1bc7e18f7e1617e1347e1087e0db7e0,
        0xae7e0827e0567e02a7dffe7dfd27dfa77df7c7df507df257defa7ded07dea57d,
        0xe7b7de507de267ddfc7ddd27dda97dd7f7dd567dd2c7dd037dcda7dcb17dc897,
        0xdc607dc387dc0f7dbe77dbbf7db977db707db487db217daf97dad27daab7da84,
        0x7da5d7da377da107d9ea7d9c37d99d7d9777d9517d92c7d9067d8e07d8bb7d89,
        0x67d8717d84c7d8277d8027d7dd7d7b97d7947d7707d74c7d7287d7047d6e07d6,
        0xbc7d6997d6757d6527d62e7d60b7d5e87d5c57d5a37d5807d55d7d53b7d5187d,
        0x4f67d4d47d4b27d4907d46e7d44c7d42b7d4097d3e87d3c77d3a57d3847d3637,
        0xd3427d3227d3017d2e07d2c07d29f7d27f7d25f7d23f7d21f7d1ff7d1df7d1bf,
        0x7d1a07d1807d1617d1427d1227d1037d0e47d0c57d0a67d0887d0697d04b7d02,
        0xc7d00e7cfef7cfd17cfb37cf957cf777cf597cf3c7cf1e7cf007cee37cec57ce,
        0xa87ce8b7ce6e7ce517ce347ce177cdfa7cddd7cdc17cda47cd887cd6b7cd4f7c,
        0xd337cd177ccfb7ccdf7ccc37cca77cc8b7cc707cc547cc397cc1d7cc027cbe77,
        0xcbcb7cbb07cb957cb7a7cb607cb457cb2a7cb107caf57cadb7cac07caa67ca8c,
        0x7ca717ca577ca3d7ca237ca0a7c9f07c9d67c9bc7c9a37c9897c9707c9577c93,
        0xd7c9247c90b7c8f27c8d97c8c07c8a77c88e7c8767c85d7c8447c82c7c8137c7,
        0xfb7c7e37c7cb7c7b27c79a7c7827c76a7c7527c73b7c7237c70b7c6f37c6dc7c,
        0x6c47c6ad7c6967c67e7c6677c6507c6397c6227c60b7c5f47c5dd7c5c67c5b07,
        0xc5997c5827c56c7c5557c53f7c5297c5127c4fc7c4e67c4d07c4ba7c4a47c48e,
        0x7c4787c4627c44d7c4377c4217c40c7c3f67c3e17c3cc7c3b67c3a17c38c7c37,
        0x77c3627c34d7c3387c3237c30e7c2f97c2e57c2d07c2bb7c2a77c2927c27e7c2,
        0x697c2557c2417c22d7c2187c2047c1f07c1dc7c1c87c1b57c1a17c18d7c1797c,
        0x1667c1527c13f7c12b7c1187c1047c0f17c0de7c0ca7c0b77c0a47c0917c07e7,
        0xc06b7c0587c0457c0337c0207c00d7bffb7bfe87bfd57bfc37bfb17bf9e7bf8c,
        0x7bf7a7bf677bf557bf437bf317bf1f7bf0d7befb7bee97bed77bec67beb47bea,
        0x27be917be7f7be6e7be5c7be4b7be397be287be177be067bdf47bde37bdd27bd,
        0xc17bdb07bd9f7bd8e7bd7e7bd6d7bd5c7bd4b7bd3b7bd2a7bd1a7bd097bcf97b,
        0xce87bcd87bcc87bcb77bca77bc977bc877bc777bc677bc577bc477bc377bc277,
        0xbc177bc087bbf87bbe87bbd97bbc97bbba7bbaa7bb9b7bb8b7bb7c7bb6d7bb5e,
        0x7bb4e7bb3f7bb307bb217bb127bb037baf47bae57bad67bac87bab97baaa7ba9,
        0xb7ba8d7ba7e7ba707ba617ba537ba447ba367ba287ba197ba0b7b9fd7b9ef7b9,
        0xe17b9d37b9c57b9b77b9a97b99b7b98d7b97f7b9727b9647b9567b9497b93b7b,
        0x92d7b9207b9127b9057b8f87b8ea7b8dd7b8d07b8c37b8b57b8a87b89b7b88e7,
        0xb8817b8747b8677b85a7b84e7b8417b8347b8277b81b7b80e7b8027b7f57b7e8,
        0x7b7dc7b7d07b7c37b7b77b7ab7b79e7b7927b7867b77a7b76e7b7627b7567b74,
        0xa7b73e7b7327b7267b71a7b70e7b7037b6f77b6eb7b6e07b6d47b6c87b6bd7b6,
        0xb27b6a67b69b7b68f7b6847b6797b66e7b6627b6577b64c7b6417b6367b62b7b,
        0x6207b6157b60a7b6007b5f57b5ea7b5df7b5d57b5ca7b5bf7b5b57b5aa7b5a07,
        0xb5957b58b7b5817b5767b56c7b5627b5587b54d7b5437b5397b52f7b5257b51b,
        0x7b5117b5077b4fd7b4f47b4ea7b4e07b4d67b4cd7b4c37b4b97b4b07b4a67b49,
        0xd7b4937b48a7b4817b4777b46e7b4657b45b7b4527b4497b4407b4377b42e7b4,
        0x257b41c7b4137b40a7b4017b3f97b3f07b3e77b3de7b3d67b3cd7b3c47b3bc7b,
        0x3b37b3ab7b3a37b39a7b3927b3897b3817b3797b3717b3697b3607b3587b3507,
        0xb3487b3407b3387b3307b3297b3217b3197b3117b3097b3027b2fa7b2f37b2eb,
        0x7b2e37b2dc7b2d47b2cd7b2c67b2be7b2b77b2b07b2a97b2a17b29a7b2937b28,
        0xc7b2857b27e7b2777b2707b2697b2627b25b7b2557b24e7b2477b2407b23a7b2,
        0x337b22d7b2267b2207b2197b2137b20c7b2067b2007b1fa7b1f37b1ed7b1e77b,
        0x1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b77b1b17b1ab7b1a67b1a07b19a7,
        0xb1957b18f7b18a7b1847b17f7b1797b1747b16e7b1697b1647b15e7b1597b154,
        0x7b14f7b14a7b1457b1407b13b7b1367b1317b12c7b1277b1227b11e7b1197b11,
        0x47b1107b10b7b1067b1027b0fd7b0f97b0f47b0f07b0ec7b0e77b0e37b0df7b0,
        0xdb7b0d77b0d27b0ce7b0ca7b0c67b0c27b0be7b0bb7b0b77b0b37b0af7b0ab7b,
        0x0a87b0a47b0a07b09d7b0997b0967b0927b08f7b08c7b0887b0857b0827b07e7,
        0xb07b7b0787b0757b0727b06f7b06c7b0697b0667b0637b0607b05e7b05b7b058,
        0x7b0567b0537b0507b04e7b04b7b0497b0467b0447b0427b03f7b03d7b03b7b03,
        0x97b0367b0347b0327b0307b02e7b02c7b02a7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 238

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
        checkHeight grid (reachTick 204 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P238
