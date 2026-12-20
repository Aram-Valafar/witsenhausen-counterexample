import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3ed7a3b57a3587a2d77a2357a1767a09679f9e79e8d79d6679c2c79ae,
        0x37998c79828796ba79545793ca7924b790c878f4278dbc78c3778ab27892e787,
        0xac7862d784b078337781c17804f77ee277d7877c1277ab277954777fc776a977,
        0x5597740e772c7771847704676f0d76dd776ca676b7876a4f7692976808766ea7,
        0x65d0764ba763a7762987618c7608475f7f75e7d75d7f75c8375b8b75a96759a3,
        0x758b4757c7756dd755f6755127543075351752747519a750c274fec74f1974e4,
        0x874d7974cac74be274b1974a537498f748cd7480c7474e74691745d67451d744,
        0x66743b1742fd7424b7419a740eb7403e73f9373ee873e4073d9973cf373c4f73,
        0xbac73b0b73a6b739cc7392f73893737f87375e736c67362f7359973504734717,
        0x33df7334e732bd7322f731a1731147308872ffd72f7472eeb72e6372ddd72d57,
        0x72cd272c4e72bcb72b4a72ac872a48729c97294b728cd72850727d472759726d,
        0xf72666725ed72575724fe72488724127239d72329722b672243721d172160720,
        0xf0720807201171fa271f3471ec771e5b71def71d8471d1971caf71c4671bdd71,
        0xb7571b0d71aa671a40719da7197571910718ac71848717e57178371721716c07,
        0x165f715fe7159e7153f714e07148271424713c77136a7130d712b171256711fb,
        0x711a071146710ed710937103b70fe270f8a70f3370edc70e8570e2f70dd970d8,
        0x470d2f70cdb70c8770c3370bdf70b8d70b3a70ae870a9670a45709f4709a3709,
        0x5370903708b37086470815707c7707797072b706dd7069070644705f7705ab70,
        0x55f70514704c97047e70433703e9703a0703567030d702c47027b70233701eb7,
        0x01a37015c70115700ce70088700426fffc6ffb66ff716ff2c6fee76fea26fe5e,
        0x6fe1a6fdd66fd936fd506fd0d6fcca6fc886fc466fc046fbc26fb816fb406faf,
        0xf6fabf6fa7e6fa3e6f9fe6f9bf6f9806f9406f9026f8c36f8846f8466f8086f7,
        0xcb6f78d6f7506f7136f6d66f69a6f65d6f6216f5e56f5aa6f56e6f5336f4f86f,
        0x4bd6f4826f4486f40e6f3d46f39a6f3606f3276f2ee6f2b56f27c6f2436f20b6,
        0xf1d36f19b6f1636f12c6f0f46f0bd6f0866f04f6f0186efe26efac6ef766ef40,
        0x6ef0a6eed56ee9f6ee6a6ee356ee006edcc6ed976ed636ed2f6ecfb6ecc76ec9,
        0x36ec606ec2d6ebfa6ebc76eb946eb616eb2f6eafd6eacb6ea996ea676ea356ea,
        0x046e9d36e9a16e9706e9406e90f6e8de6e8ae6e87e6e84e6e81e6e7ee6e7bf6e,
        0x78f6e7606e7316e7026e6d36e6a46e6766e6476e6196e5eb6e5bd6e58f6e5616,
        0xe5346e5076e4d96e4ac6e47f6e4526e4266e3f96e3cd6e3a06e3746e3486e31c,
        0x6e2f06e2c56e2996e26e6e2436e2186e1ed6e1c26e1976e16c6e1426e1186e0e,
        0xd6e0c36e0996e06f6e0466e01c6dff36dfc96dfa06df776df4e6df256defc6de,
        0xd46deab6de836de5b6de336de0a6dde36ddbb6dd936dd6c6dd446dd1d6dcf66d,
        0xcce6dca76dc816dc5a6dc336dc0d6dbe66dbc06db9a6db736db4d6db286db026,
        0xdadc6dab76da916da6c6da466da216d9fc6d9d76d9b36d98e6d9696d9456d920,
        0x6d8fc6d8d86d8b46d8906d86c6d8486d8246d8016d7dd6d7ba6d7976d7736d75,
        0x06d72d6d70a6d6e86d6c56d6a26d6806d65d6d63b6d6196d5f76d5d56d5b36d5,
        0x916d56f6d54d6d52c6d50a6d4e96d4c86d4a66d4856d4646d4436d4236d4026d,
        0x3e16d3c16d3a06d3806d3606d33f6d31f6d2ff6d2df6d2bf6d2a06d2806d2606,
        0xd2416d2226d2026d1e36d1c46d1a56d1866d1676d1486d1296d10b6d0ec6d0ce,
        0x6d0af6d0916d0736d0556d0376d0196cffb6cfdd6cfbf6cfa16cf846cf666cf4,
        0x96cf2c6cf0e6cef16ced46ceb76ce9a6ce7d6ce616ce446ce276ce0b6cdee6cd,
        0xd26cdb66cd996cd7d6cd616cd456cd296cd0d6ccf26ccd66ccba6cc9f6cc836c,
        0xc686cc4d6cc316cc166cbfb6cbe06cbc56cbaa6cb906cb756cb5a6cb406cb256,
        0xcb0b6caf06cad66cabc6caa26ca886ca6e6ca546ca3a6ca206ca076c9ed6c9d3,
        0x6c9ba6c9a06c9876c96e6c9556c93b6c9226c9096c8f06c8d86c8bf6c8a66c88,
        0xd6c8756c85c6c8446c82c6c8136c7fb6c7e36c7cb6c7b36c79b6c7836c76b6c7,
        0x536c73b6c7246c70c6c6f56c6dd6c6c66c6af6c6976c6806c6696c6526c63b6c,
        0x6246c60d6c5f66c5e06c5c96c5b36c59c6c5866c56f6c5596c5436c52c6c5166,
        0xc5006c4ea6c4d46c4be6c4a86c4936c47d6c4676c4526c43c6c4276c4116c3fc,
        0x6c3e76c3d26c3bc6c3a76c3926c37d6c3696c3546c33f6c32a6c3166c3016c2e,
        0xc6c2d86c2c46c2af6c29b6c2876c2736c25e6c24a6c2366c2236c20f6c1fb6c1,
        0xe76c1d36c1c06c1ac6c1996c1856c1726c15f6c14b6c1386c1256c1126c0ff6c,
        0x0ec6c0d96c0c66c0b36c0a16c08e6c07b6c0696c0566c0446c0316c01f6c00d6,
        0xbffa6bfe86bfd66bfc46bfb26bfa06bf8e6bf7d6bf6b6bf596bf476bf366bf24,
        0x6bf136bf016bef06bedf6becd6bebc6beab6be9a6be896be786be676be566be4,
        0x56be356be246be136be036bdf26bde26bdd16bdc16bdb16bda06bd906bd806bd,
        0x706bd606bd506bd406bd306bd206bd116bd016bcf16bce26bcd26bcc36bcb36b,
        0xca46bc946bc856bc766bc676bc586bc496bc3a6bc2b6bc1c6bc0d6bbfe6bbef6,
        0xbbe16bbd26bbc46bbb56bba76bb986bb8a6bb7c6bb6d6bb5f6bb516bb436bb35,
        0x6bb276bb196bb0b6bafd6baef6bae26bad46bac66bab96baab6ba9e6ba916ba8,
        0x36ba766ba696ba5c6ba4e6ba416ba346ba276ba1a6ba0e6ba016b9f46b9e76b9,
        0xdb6b9ce6b9c16b9b56b9a96b99c6b9906b9846b9776b96b6b95f6b9536b9476b,
        0x93b6b92f6b9236b9176b90c6b9006b8f46b8e96b8dd6b8d16b8c66b8bb6b8af6,
        0xb8a46b8996b88e6b8826b8776b86c6b8616b8566b84c6b8416b8366b82b6b821,
        0x6b8166b80b6b8016b7f66b7ec6b7e26b7d76b7cd6b7c36b7b96b7af6b7a56b79,
        0xb6b7916b7876b77d6b7736b7696b7606b7566b74d6b7436b73a6b7306b7276b7,
        0x1e6b7146b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c36b6bb6b6b26b,
        0x6a96b6a16b6986b6906b6876b67f6b6776b66e6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6266b61f6b6176b60f6b6086b6006b5f96b5f16b5ea6b5e3,
        0x6b5db6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5966b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f77a3d17a3867a3177a2867a1d57a1057a01979f1479df879cc879b8679a3,
        0x6798d87976f795fe7948579308791877900378e7d78cf878b72789ee7886a786,
        0xea7856d783f27827a7810677f9677e2b77cc377b6077a01778a777751775ff77,
        0x4b27736977224770e476fa876e7176d3d76c0d76ae2769bb76897767787665c7,
        0x65447642f7631e76211761077600075efd75dfd75d0075c0675b1075a1c7592b,
        0x7583d757527566975583754a0753c0752e2752067512d7505674f8274eb074de,
        0x074d1274c4774b7d74ab6749f07492d7486c747ac746ef7463374579744c1744,
        0x0b74356742a3741f2741427409473fe873f3d73e9473dec73d4673ca173bfd73,
        0xb5b73aba73a1b7397d738e073845737ab737127367a735e47354f734ba734287,
        0x33967330573276731e77315a730ce7304272fb872f2f72ea772e2072d9a72d14,
        0x72c9072c0d72b8a72b0972a8872a087298a7290c7288e72812727977271c726a,
        0x272629725b172539724c37244d723d872363722ef7227c7220a7219972128720,
        0xb87204871fd971f6b71efe71e9171e2571db971d4e71ce471c7a71c1171ba971,
        0xb4171ada71a7371a0d719a771942718de7187a71817717b471752716f07168f7,
        0x162e715ce7156f7150f714b171453713f5713987133b712df7128371228711cd,
        0x7117371119710c0710677100e70fb670f5f70f0770eb170e5a70e0470daf70d5,
        0xa70d0570cb170c5d70c0970bb670b6370b1170abf70a6d70a1c709cb7097b709,
        0x2b708db7088c7083d707ee707a07075270704706b77066a7061d705d17058570,
        0x539704ee704a3704597040e703c47037b70331702e8702a0702577020f701c77,
        0x018070138700f2700ab700657001f6ffd96ff936ff4e6ff096fec56fe806fe3c,
        0x6fdf86fdb56fd716fd2e6fcec6fca96fc676fc256fbe36fba26fb616fb206fad,
        0xf6fa9e6fa5e6fa1e6f9df6f99f6f9606f9216f8e26f8a46f8656f8276f7e96f7,
        0xac6f76f6f7316f6f56f6b86f67b6f63f6f6036f5c76f58c6f5506f5156f4da6f,
        0x4a06f4656f42b6f3f16f3b76f37d6f3446f30a6f2d16f2986f2606f2276f1ef6,
        0xf1b76f17f6f1476f1106f0d96f0a16f06a6f0346effd6efc76ef916ef5b6ef25,
        0x6eeef6eeba6ee856ee4f6ee1b6ede66edb16ed7d6ed496ed156ece16ecad6ec7,
        0xa6ec466ec136ebe06ebad6eb7b6eb486eb166eae46eab26ea806ea4e6ea1d6e9,
        0xeb6e9ba6e9896e9586e9276e8f76e8c66e8966e8666e8366e8066e7d66e7a76e,
        0x7786e7486e7196e6ea6e6bc6e68d6e65f6e6306e6026e5d46e5a66e5786e54b6,
        0xe51d6e4f06e4c36e4966e4696e43c6e40f6e3e36e3b66e38a6e35e6e3326e306,
        0x6e2db6e2af6e2846e2586e22d6e2026e1d76e1ac6e1826e1576e12d6e1026e0d,
        0x86e0ae6e0846e05b6e0316e0076dfde6dfb56df8c6df636df3a6df116dee86de,
        0xc06de976de6f6de476de1e6ddf76ddcf6dda76dd7f6dd586dd306dd096dce26d,
        0xcbb6dc946dc6d6dc466dc206dbf96dbd36dbad6db866db606db3b6db156daef6,
        0xdac96daa46da7e6da596da346da0f6d9ea6d9c56d9a06d97c6d9576d9336d90e,
        0x6d8ea6d8c66d8a26d87e6d85a6d8366d8136d7ef6d7cc6d7a86d7856d7626d73,
        0xf6d71c6d6f96d6d66d6b46d6916d66e6d64c6d62a6d6086d5e66d5c46d5a26d5,
        0x806d55e6d53d6d51b6d4fa6d4d86d4b76d4966d4756d4546d4336d4126d3f26d,
        0x3d16d3b06d3906d3706d34f6d32f6d30f6d2ef6d2cf6d2b06d2906d2706d2516,
        0xd2316d2126d1f36d1d36d1b46d1956d1766d1576d1396d11a6d0fb6d0dd6d0be,
        0x6d0a06d0826d0646d0466d0286d00a6cfec6cfce6cfb06cf936cf756cf586cf3,
        0xa6cf1d6cf006cee36cec66cea96ce8c6ce6f6ce526ce366ce196cdfd6cde06cd,
        0xc46cda86cd8b6cd6f6cd536cd376cd1b6cd006cce46ccc86ccad6cc916cc766c,
        0xc5a6cc3f6cc246cc096cbee6cbd36cbb86cb9d6cb826cb686cb4d6cb326cb186,
        0xcafe6cae36cac96caaf6ca956ca7b6ca616ca476ca2d6ca136c9fa6c9e06c9c7,
        0x6c9ad6c9946c97a6c9616c9486c92f6c9166c8fd6c8e46c8cb6c8b26c89a6c88,
        0x16c8696c8506c8386c81f6c8076c7ef6c7d76c7bf6c7a76c78f6c7776c75f6c7,
        0x476c7306c7186c7006c6e96c6d26c6ba6c6a36c68c6c6756c65e6c6476c6306c,
        0x6196c6026c5eb6c5d46c5be6c5a76c5916c57a6c5646c54e6c5376c5216c50b6,
        0xc4f56c4df6c4c96c4b36c49e6c4886c4726c45d6c4476c4326c41c6c4076c3f1,
        0x6c3dc6c3c76c3b26c39d6c3886c3736c35e6c3496c3356c3206c30b6c2f76c2e,
        0x26c2ce6c2b96c2a56c2916c27d6c2696c2546c2406c22d6c2196c2056c1f16c1,
        0xdd6c1ca6c1b66c1a36c18f6c17c6c1686c1556c1426c12f6c11b6c1086c0f56c,
        0x0e26c0d06c0bd6c0aa6c0976c0856c0726c05f6c04d6c03a6c0286c0166c0046,
        0xbff16bfdf6bfcd6bfbb6bfa96bf976bf856bf746bf626bf506bf3f6bf2d6bf1c,
        0x6bf0a6bef96bee76bed66bec56beb46bea36be916be806be6f6be5f6be4e6be3,
        0xd6be2c6be1c6be0b6bdfa6bdea6bdd96bdc96bdb96bda86bd986bd886bd786bd,
        0x686bd586bd486bd386bd286bd186bd096bcf96bce96bcda6bcca6bcbb6bcab6b,
        0xc9c6bc8d6bc7e6bc6e6bc5f6bc506bc416bc326bc236bc146bc066bbf76bbe86,
        0xbbd96bbcb6bbbc6bbae6bb9f6bb916bb836bb746bb666bb586bb4a6bb3c6bb2e,
        0x6bb206bb126bb046baf66bae96badb6bacd6bac06bab26baa56ba976ba8a6ba7,
        0xd6ba6f6ba626ba556ba486ba3b6ba2e6ba216ba146ba076b9fa6b9ee6b9e16b9,
        0xd46b9c86b9bb6b9af6b9a26b9966b98a6b97d6b9716b9656b9596b94d6b9416b,
        0x9356b9296b91d6b9116b9066b8fa6b8ee6b8e36b8d76b8cc6b8c06b8b56b8aa6,
        0xb89e6b8936b8886b87d6b8726b8676b85c6b8516b8466b83b6b8316b8266b81b,
        0x6b8116b8066b7fc6b7f16b7e76b7dc6b7d26b7c86b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7786b76e6b7656b75b6b7516b7486b73e6b7356b72c6b7226b7,
        0x196b7106b7066b6fd6b6f46b6eb6b6e26b6d96b6d06b6c86b6bf6b6b66b6ae6b,
        0x6a56b69c6b6946b68b6b6836b67b6b6726b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6226b61b6b6136b60b6b6046b5fc6b5f56b5ee6b5e66b5df,
        0x6b5d86b5d06b5c96b5c26b5bb6b5b46b5ad6b5a76b5a06b5996b5926b58c6b58,
        0x56b57e6b5786b5726b56b6b5656b55f6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 201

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
        checkHeight grid (reachTick 141 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 201 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 201 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 201 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 201 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 201 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 201 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P201
