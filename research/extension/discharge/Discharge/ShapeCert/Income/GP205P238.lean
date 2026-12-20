import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fe837f8837ed837de837cb837b58379a8377b837588373283707836d,
        0x9836a78367283639835fd835be8357c83536834ee834a38345583404833b1833,
        0x5c83304832aa8324e831f0831908312e830cb830668300082f9882f2f82ec582,
        0xe5982ded82d7f82d1182ca282c3282bc182b5082ade82a6c829f982986829128,
        0x289e8282a827b682742826cd82659825e482570824fb82487824138239e8232a,
        0x822b782243821d08215d820ea820778200581f9381f2281eb181e4081dcf81d5,
        0xf81cf081c8181c1281ba381b3681ac881a5b819ef8198381917818ac81842817,
        0xd88176e817058169d81635815cd81566814ff8149981434813cf8136a8130781,
        0x2a381240811de8117c8111a810b98105980ff980f9980f3b80edc80e7e80e218,
        0x0dc480d6780d0b80cb080c5580bfa80ba080b4780aee80a9580a3d809e58098e,
        0x80937808e18088b80835807e08078c80738806e4806918063e805ec8059a8054,
        0x8804f7804a68045680406803b78036880319802cb8027d80230801e380196801,
        0x4a800fe800b2800678001c7ffd27ff887ff3e7fef57feac7fe637fe1b7fdd37f,
        0xd8c7fd457fcfe7fcb77fc717fc2b7fbe67fba17fb5c7fb187fad37fa907fa4c7,
        0xfa097f9c67f9837f9417f8ff7f8bd7f87c7f83b7f7fa7f7ba7f77a7f73a7f6fa,
        0x7f6bb7f67c7f63d7f5ff7f5c17f5837f5457f5087f4cb7f48e7f4527f4157f3d,
        0x97f39e7f3627f3277f2ec7f2b17f2777f23d7f2037f1c97f1907f1577f11e7f0,
        0xe57f0ad7f0747f03c7f0057efcd7ef967ef5f7ef287eef17eebb7ee857ee4f7e,
        0xe197ede47edae7ed797ed447ed107ecdb7eca77ec737ec3f7ec0c7ebd87eba57,
        0xeb727eb407eb0d7eadb7eaa87ea767ea457ea137e9e27e9b17e97f7e94f7e91e,
        0x7e8ee7e8bd7e88d7e85d7e82e7e7fe7e7cf7e7a07e7717e7427e7137e6e57e6b,
        0x67e6887e65a7e62d7e5ff7e5d17e5a47e5777e54a7e51d7e4f17e4c47e4987e4,
        0x6c7e4407e4147e3e87e3bd7e3927e3667e33b7e3107e2e67e2bb7e2917e2667e,
        0x23c7e2127e1e97e1bf7e1957e16c7e1437e11a7e0f17e0c87e09f7e0777e04e7,
        0xe0267dffe7dfd67dfae7df867df5f7df377df107dee97dec27de9b7de747de4d,
        0x7de277de007ddda7ddb47dd8e7dd687dd427dd1d7dcf77dcd27dcad7dc887dc6,
        0x27dc3e7dc197dbf47dbd07dbab7db877db637db3f7db1b7daf77dad37dab07da,
        0x8c7da697da467da227d9ff7d9dc7d9ba7d9977d9747d9527d92f7d90d7d8eb7d,
        0x8c97d8a77d8857d8647d8427d8207d7ff7d7de7d7bc7d79b7d77a7d75a7d7397,
        0xd7187d6f77d6d77d6b77d6967d6767d6567d6367d6167d5f67d5d77d5b77d598,
        0x7d5787d5597d53a7d51a7d4fb7d4dd7d4be7d49f7d4807d4627d4437d4257d40,
        0x77d3e87d3ca7d3ac7d38e7d3707d3537d3357d3177d2fa7d2dd7d2bf7d2a27d2,
        0x857d2687d24b7d22e7d2117d1f47d1d87d1bb7d19f7d1827d1667d14a7d12e7d,
        0x1127d0f67d0da7d0be7d0a27d0877d06b7d0507d0347d0197cffe7cfe37cfc87,
        0xcfad7cf927cf777cf5c7cf417cf277cf0c7cef27ced77cebd7cea37ce887ce6e,
        0x7ce547ce3a7ce217ce077cded7cdd37cdba7cda07cd877cd6e7cd547cd3b7cd2,
        0x27cd097ccf07ccd77ccbe7cca57cc8d7cc747cc5b7cc437cc2a7cc127cbfa7cb,
        0xe17cbc97cbb17cb997cb817cb697cb517cb3a7cb227cb0a7caf37cadb7cac47c,
        0xaac7ca957ca7e7ca677ca507ca397ca227ca0b7c9f47c9dd7c9c67c9b07c9997,
        0xc9837c96c7c9567c93f7c9297c9137c8fd7c8e77c8d17c8bb7c8a57c88f7c879,
        0x7c8637c84e7c8387c8227c80d7c7f87c7e27c7cd7c7b87c7a27c78d7c7787c76,
        0x37c74e7c7397c7257c7107c6fb7c6e67c6d27c6bd7c6a97c6947c6807c66c7c6,
        0x577c6437c62f7c61b7c6077c5f37c5df7c5cb7c5b77c5a37c5907c57c7c5687c,
        0x5557c5417c52e7c51a7c5077c4f47c4e17c4cd7c4ba7c4a77c4947c4817c46e7,
        0xc45c7c4497c4367c4237c4117c3fe7c3eb7c3d97c3c77c3b47c3a27c3907c37d,
        0x7c36b7c3597c3477c3357c3237c3117c2ff7c2ed7c2dc7c2ca7c2b87c2a67c29,
        0x57c2837c2727c2607c24f7c23e7c22d7c21b7c20a7c1f97c1e87c1d77c1c67c1,
        0xb57c1a47c1937c1827c1727c1617c1507c1407c12f7c11f7c10e7c0fe7c0ed7c,
        0x0dd7c0cd7c0bd7c0ac7c09c7c08c7c07c7c06c7c05c7c04c7c03c7c02d7c01d7,
        0xc00d7bffd7bfee7bfde7bfcf7bfbf7bfb07bfa07bf917bf827bf727bf637bf54,
        0x7bf457bf367bf277bf187bf097befa7beeb7bedc7bece7bebf7beb07bea17be9,
        0x37be847be767be677be597be4b7be3c7be2e7be207be117be037bdf57bde77bd,
        0xd97bdcb7bdbd7bdaf7bda17bd947bd867bd787bd6a7bd5d7bd4f7bd427bd347b,
        0xd267bd197bd0c7bcfe7bcf17bce47bcd67bcc97bcbc7bcaf7bca27bc957bc887,
        0xbc7b7bc6e7bc617bc547bc487bc3b7bc2e7bc227bc157bc087bbfc7bbef7bbe3,
        0x7bbd77bbca7bbbe7bbb27bba57bb997bb8d7bb817bb757bb697bb5d7bb517bb4,
        0x57bb397bb2d7bb217bb157bb0a7bafe7baf27bae77badb7bad07bac47bab97ba,
        0xad7baa27ba977ba8b7ba807ba757ba6a7ba5f7ba537ba487ba3d7ba327ba277b,
        0xa1d7ba127ba077b9fc7b9f17b9e77b9dc7b9d17b9c77b9bc7b9b27b9a77b99d7,
        0xb9927b9887b97e7b9737b9697b95f7b9557b94b7b9407b9367b92c7b9227b918,
        0x7b90f7b9057b8fb7b8f17b8e77b8de7b8d47b8ca7b8c17b8b77b8ae7b8a47b89,
        0xb7b8917b8887b87f7b8757b86c7b8637b85a7b8507b8477b83e7b8357b82c7b8,
        0x237b81a7b8117b8097b8007b7f77b7ee7b7e67b7dd7b7d47b7cc7b7c37b7bb7b,
        0x7b27b7aa7b7a17b7997b7917b7887b7807b7787b7707b7687b7607b7577b74f7,
        0xb7477b73f7b7387b7307b7287b7207b7187b7117b7097b7017b6fa7b6f27b6ea,
        0x7b6e37b6db7b6d47b6cd7b6c57b6be7b6b77b6af7b6a87b6a17b69a7b6937b68,
        0xc7b6857b67e7b6777b6707b6697b6627b65b7b6557b64e7b6477b6407b63a7b6,
        0x337b62d7b6267b6207b6197b6137b60d7b6067b6007b5fa7b5f47b5ed7b5e77b,
        0x5e17b5db7b5d57b5cf7b5c97b5c37b5bd7b5b77b5b27b5ac7b5a67b5a07b59b7,
        0xb5957b5907b58a7b5857b57f7b57a7b5747b56f7b56a7b5647b55f7b55a7b555,
        0x7b5507b54a7b5457b5407b53b7b5367b5327b52d7b5287b5237b51e7b51a7b51,
        0x57b5107b50c7b5077b5037b4fe7b4fa7b4f57b4f17b4ed7b4e87b4e47b4e07b4,
        0xdc7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b87b4b47b4b07b4ac7b,
        0x4a97b4a57b4a17b49e7b49a7b4977b4937b4907b48c7b4897b4867b4837b47f7,
        0xb47c7b4797b4767b4737b4707b46d7b46a7b4677b4647b4617b45e7b45c7b459,
        0x7b4567b4547b4517b44f7b44c7b44a7b4477b4457b4427b4407b43e7b43c7b43,
        0x97b4377b4357b4337b4317b42f7b42d7b42b7b4297b4277b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40d7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837ff837fb837f2837e6837d5837c0837a78378a8376a837458371c836f0836c,
        0x08368d836568361b835de8359d8355983512834c88347c8342d833db83386833,
        0x30832d78327c8321f831c08315f830fd830998303382fcc82f6382efa82e8f82,
        0xe2382db682d4882cd982c6982bf982b8882b1782aa582a32829bf8294c828d88,
        0x2864827f08277c82707826938261e825aa82535824c18244d823d882364822f0,
        0x8227d822098219682123820b08203e81fcc81f5a81ee981e7881e0781d9781d2,
        0x781cb881c4981bda81b6c81aff81a9281a25819b98194d818e2818778180d817,
        0xa38173a816d181668816018159981533814cc81467814018139d81338812d581,
        0x2718120f811ac8114b810ea810898102980fc980f6a80f0b80ead80e4f80df28,
        0x0d9580d3980cdd80c8280c2780bcd80b7380b1a80ac180a6980a11809b980962,
        0x8090c808b6808608080b807b6807628070e806ba8066780615805c3805718052,
        0x0804cf8047e8042e803df8038f80340802f2802a48025680209801bc80170801,
        0x24800d88008d800427fff77ffad7ff637ff1a7fed07fe887fe3f7fdf77fdb07f,
        0xd687fd217fcdb7fc947fc4e7fc097fbc37fb7e7fb3a7faf57fab17fa6e7fa2a7,
        0xf9e77f9a57f9627f9207f8de7f89d7f85c7f81b7f7da7f79a7f75a7f71a7f6db,
        0x7f69b7f65d7f61e7f5e07f5a27f5647f5277f4e97f4ac7f4707f4337f3f77f3b,
        0xc7f3807f3457f30a7f2cf7f2947f25a7f2207f1e67f1ac7f1737f13a7f1017f0,
        0xc97f0907f0587f0207efe97efb17ef7a7ef437ef0d7eed67eea07ee6a7ee347e,
        0xdfe7edc97ed947ed5f7ed2a7ecf67ecc17ec8d7ec597ec267ebf27ebbf7eb8c7,
        0xeb597eb267eaf47eac17ea8f7ea5e7ea2c7e9fa7e9c97e9987e9677e9367e906,
        0x7e8d57e8a57e8757e8457e8167e7e67e7b77e7887e7597e72a7e6fc7e6cd7e69,
        0xf7e6717e6437e6167e5e87e5bb7e58e7e5617e5347e5077e4da7e4ae7e4827e4,
        0x567e42a7e3fe7e3d37e3a77e37c7e3517e3267e2fb7e2d07e2a67e27c7e2517e,
        0x2277e1fd7e1d47e1aa7e1817e1577e12e7e1057e0dc7e0b37e08b7e0627e03a7,
        0xe0127dfea7dfc27df9a7df727df4b7df247defc7ded57deae7de877de617de3a,
        0x7de147dded7ddc77dda17dd7b7dd557dd307dd0a7dce57dcbf7dc9a7dc757dc5,
        0x07dc2b7dc067dbe27dbbd7db997db757db517db2d7db097dae57dac17da9e7da,
        0x7a7da577da347da117d9ee7d9cb7d9a87d9867d9637d9417d91e7d8fc7d8da7d,
        0x8b87d8967d8747d8537d8317d8107d7ee7d7cd7d7ac7d78b7d76a7d7497d7287,
        0xd7087d6e77d6c77d6a67d6867d6667d6467d6267d6067d5e67d5c77d5a77d588,
        0x7d5687d5497d52a7d50b7d4ec7d4cd7d4ae7d4907d4717d4527d4347d4167d3f,
        0x77d3d97d3bb7d39d7d37f7d3627d3447d3267d3097d2eb7d2ce7d2b17d2937d2,
        0x767d2597d23c7d2207d2037d1e67d1ca7d1ad7d1917d1747d1587d13c7d1207d,
        0x1047d0e87d0cc7d0b07d0957d0797d05d7d0427d0277d00b7cff07cfd57cfba7,
        0xcf9f7cf847cf697cf4f7cf347cf197ceff7cee47ceca7ceb07ce967ce7b7ce61,
        0x7ce477ce2d7ce147cdfa7cde07cdc77cdad7cd947cd7a7cd617cd487cd2e7cd1,
        0x57ccfc7cce37ccca7ccb27cc997cc807cc687cc4f7cc377cc1e7cc067cbee7cb,
        0xd57cbbd7cba57cb8d7cb757cb5d7cb467cb2e7cb167caff7cae77cad07cab87c,
        0xaa17ca8a7ca727ca5b7ca447ca2d7ca167c9ff7c9e87c9d27c9bb7c9a47c98e7,
        0xc9777c9617c94b7c9347c91e7c9087c8f27c8dc7c8c67c8b07c89a7c8847c86e,
        0x7c8587c8437c82d7c8187c8027c7ed7c7d87c7c27c7ad7c7987c7837c76e7c75,
        0x97c7447c72f7c71a7c7057c6f17c6dc7c6c77c6b37c69e7c68a7c6767c6617c6,
        0x4d7c6397c6257c6117c5fd7c5e97c5d57c5c17c5ad7c5997c5867c5727c55f7c,
        0x54b7c5387c5247c5117c4fd7c4ea7c4d77c4c47c4b17c49e7c48b7c4787c4657,
        0xc4527c43f7c42d7c41a7c4077c3f57c3e27c3d07c3bd7c3ab7c3997c3867c374,
        0x7c3627c3507c33e7c32c7c31a7c3087c2f67c2e47c2d37c2c17c2af7c29e7c28,
        0xc7c27b7c2697c2587c2467c2357c2247c2137c2027c1f07c1df7c1ce7c1bd7c1,
        0xac7c19c7c18b7c17a7c1697c1597c1487c1377c1277c1167c1067c0f67c0e57c,
        0x0d57c0c57c0b47c0a47c0947c0847c0747c0647c0547c0447c0357c0257c0157,
        0xc0057bff67bfe67bfd67bfc77bfb87bfa87bf997bf897bf7a7bf6b7bf5c7bf4d,
        0x7bf3d7bf2e7bf1f7bf107bf017bef37bee47bed57bec67beb77bea97be9a7be8,
        0xc7be7d7be6f7be607be527be437be357be277be197be0a7bdfc7bdee7bde07bd,
        0xd27bdc47bdb67bda87bd9a7bd8d7bd7f7bd717bd647bd567bd487bd3b7bd2d7b,
        0xd207bd127bd057bcf87bcea7bcdd7bcd07bcc37bcb67bca97bc9b7bc8e7bc817,
        0xbc757bc687bc5b7bc4e7bc417bc357bc287bc1b7bc0f7bc027bbf67bbe97bbdd,
        0x7bbd07bbc47bbb87bbab7bb9f7bb937bb877bb7b7bb6f7bb637bb577bb4b7bb3,
        0xf7bb337bb277bb1b7bb107bb047baf87baed7bae17bad57baca7babe7bab37ba,
        0xa87ba9c7ba917ba867ba7a7ba6f7ba647ba597ba4e7ba437ba387ba2d7ba227b,
        0xa177ba0c7ba017b9f77b9ec7b9e17b9d77b9cc7b9c17b9b77b9ac7b9a27b9977,
        0xb98d7b9837b9787b96e7b9647b95a7b9507b9467b93b7b9317b9277b91d7b914,
        0x7b90a7b9007b8f67b8ec7b8e27b8d97b8cf7b8c67b8bc7b8b27b8a97b89f7b89,
        0x67b88d7b8837b87a7b8717b8677b85e7b8557b84c7b8437b83a7b8317b8287b8,
        0x1f7b8167b80d7b8047b7fb7b7f37b7ea7b7e17b7d97b7d07b7c77b7bf7b7b67b,
        0x7ae7b7a67b79d7b7957b78d7b7847b77c7b7747b76c7b7647b75b7b7537b74b7,
        0xb7437b73c7b7347b72c7b7247b71c7b7147b70d7b7057b6fd7b6f67b6ee7b6e7,
        0x7b6df7b6d87b6d07b6c97b6c27b6ba7b6b37b6ac7b6a57b69d7b6967b68f7b68,
        0x87b6817b67a7b6737b66c7b6667b65f7b6587b6517b64a7b6447b63d7b6377b6,
        0x307b6297b6237b61d7b6167b6107b6097b6037b5fd7b5f77b5f07b5ea7b5e47b,
        0x5de7b5d87b5d27b5cc7b5c67b5c07b5ba7b5b57b5af7b5a97b5a37b59e7b5987,
        0xb5927b58d7b5877b5827b57c7b5777b5727b56c7b5677b5627b55c7b5577b552,
        0x7b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5217b51c7b5177b51,
        0x37b50e7b5097b5057b5007b4fc7b4f77b4f37b4ef7b4ea7b4e67b4e27b4de7b4,
        0xd97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4ba7b4b67b4b27b4ae7b4aa7b,
        0x4a77b4a37b4a07b49c7b4987b4957b4927b48e7b48b7b4887b4847b4817b47e7,
        0xb47b7b4777b4747b4717b46e7b46b7b4687b4667b4637b4607b45d7b45a7b458,
        0x7b4557b4527b4507b44d7b44b7b4487b4467b4447b4417b43f7b43d7b43a7b43,
        0x87b4367b4347b4327b4307b42e7b42c7b42a7b4287b4277b4257b4237b4217b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4117b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 238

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
        checkHeight grid (reachTick 205 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P238
