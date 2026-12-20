import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fc763f0763dc763c17639d763737634176307762c77627f76230761d,
        0xb761807611e760b67604975fd675f5e75ee175e5f75dd975d4e75cc075c2d75b,
        0x9775afe75a61759c27591f7587b757d47572b75680755d37552475475753c475,
        0x3117525e751aa750f57504074f8a74ed474e1d74d6674caf74bf874b4174a8a7,
        0x49d37491d74867747b1746fb7464674592744de7442b74378742c67421474164,
        0x740b47400473f5673ea873dfb73d4f73ca473bfa73b5073aa873a0073959738b,
        0x47380f7376b736c77362573584734e373444733a5733087326b731cf73134730,
        0x9b7300272f6972ed272e3c72da672d1272c7e72bec72b5a72ac972a39729aa72,
        0x91b7288e7280172775726ea72660725d77254e724c772440723ba72334722b07,
        0x222c721a972127720a67202571fa571f2671ea871e2a71dad71d3171cb571c3b,
        0x71bc171b4771ace71a56719df71968718f27187d718087179471721716ae7163,
        0xc715ca71559714e9714797140a7139c7132e712c171254711e87117c71111710,
        0xa77103d70fd470f6b70f0370e9b70e3470dcd70d6770d0170c9c70c3870bd470,
        0xb7070b0d70aaa70a48709e77098670925708c57086570806707a770749706eb7,
        0x068e70631705d4705787051c704c1704667040c703b27035970300702a77024f,
        0x701f77019f70148700f17009b700456fff06ff9b6ff466fef16fe9d6fe4a6fdf,
        0x76fda46fd516fcff6fcad6fc5c6fc0b6fbba6fb696fb196faca6fa7a6fa2b6f9,
        0xdd6f98e6f9406f8f26f8a56f8586f80b6f7bf6f7736f7276f6db6f6906f6456f,
        0x5fb6f5b06f5666f51d6f4d36f48a6f4426f3f96f3b16f3696f3216f2da6f2936,
        0xf24c6f2056f1bf6f1796f1346f0ee6f0a96f0646f01f6efdb6ef976ef536ef0f,
        0x6eecc6ee896ee466ee046edc16ed7f6ed3d6ecfc6ecba6ec796ec386ebf86ebb,
        0x76eb776eb376eaf86eab86ea796ea3a6e9fb6e9bd6e97e6e9406e9026e8c56e8,
        0x876e84a6e80d6e7d06e7946e7576e71b6e6df6e6a46e6686e62d6e5f26e5b76e,
        0x57c6e5426e5076e4cd6e4936e45a6e4206e3e76e3ae6e3756e33c6e3046e2cb6,
        0xe2936e25b6e2236e1ec6e1b46e17d6e1466e10f6e0d96e0a26e06c6e0366e000,
        0x6dfca6df946df5f6df2a6def46dec06de8b6de566de226ddee6ddba6dd866dd5,
        0x26dd1e6dceb6dcb86dc856dc526dc1f6dbec6dbba6db886db566db246daf26da,
        0xc06da8f6da5d6da2c6d9fb6d9ca6d99a6d9696d9396d9086d8d86d8a86d8796d,
        0x8496d8196d7ea6d7bb6d78c6d75d6d72e6d6ff6d6d16d6a26d6746d6466d6186,
        0xd5ea6d5bc6d58f6d5616d5346d5076d4da6d4ad6d4806d4546d4276d3fb6d3cf,
        0x6d3a36d3776d34b6d31f6d2f46d2c86d29d6d2726d2476d21c6d1f16d1c66d19,
        0xc6d1716d1476d11d6d0f36d0c96d09f6d0756d04c6d0226cff96cfd06cfa76cf,
        0x7e6cf556cf2c6cf036cedb6ceb26ce8a6ce626ce3a6ce126cdea6cdc26cd9b6c,
        0xd736cd4c6cd256ccfe6ccd66ccb06cc896cc626cc3b6cc156cbef6cbc86cba26,
        0xcb7c6cb566cb306cb0a6cae56cabf6ca9a6ca746ca4f6ca2a6ca056c9e06c9bb,
        0x6c9976c9726c94e6c9296c9056c8e16c8bd6c8996c8756c8516c82d6c80a6c7e,
        0x66c7c36c79f6c77c6c7596c7366c7136c6f06c6cd6c6ab6c6886c6666c6436c6,
        0x216c5ff6c5dd6c5bb6c5996c5776c5566c5346c5136c4f16c4d06c4ae6c48d6c,
        0x46c6c44b6c42a6c40a6c3e96c3c86c3a86c3876c3676c3476c3276c3066c2e66,
        0xc2c76c2a76c2876c2676c2486c2286c2096c1e96c1ca6c1ab6c18c6c16d6c14e,
        0x6c12f6c1116c0f26c0d36c0b56c0976c0786c05a6c03c6c01e6c0006bfe26bfc,
        0x46bfa66bf896bf6b6bf4e6bf306bf136bef66bed86bebb6be9e6be816be646be,
        0x486be2b6be0e6bdf26bdd56bdb96bd9c6bd806bd646bd486bd2c6bd106bcf46b,
        0xcd86bcbd6bca16bc856bc6a6bc4e6bc336bc186bbfd6bbe26bbc76bbac6bb916,
        0xbb766bb5b6bb406bb266bb0b6baf16bad66babc6baa26ba886ba6e6ba536ba3a,
        0x6ba206ba066b9ec6b9d26b9b96b99f6b9866b96c6b9536b93a6b9216b9076b8e,
        0xe6b8d56b8bd6b8a46b88b6b8726b85a6b8416b8296b8106b7f86b7df6b7c76b7,
        0xaf6b7976b77f6b7676b74f6b7376b71f6b7086b6f06b6d96b6c16b6aa6b6926b,
        0x67b6b6646b64d6b6366b61e6b6086b5f16b5da6b5c36b5ac6b5966b57f6b5696,
        0xb5526b53c6b5256b50f6b4f96b4e36b4cd6b4b76b4a16b48b6b4756b45f6b44a,
        0x6b4346b41e6b4096b3f36b3de6b3c96b3b46b39e6b3896b3746b35f6b34a6b33,
        0x56b3206b30c6b2f76b2e26b2ce6b2b96b2a56b2906b27c6b2686b2546b23f6b2,
        0x2b6b2176b2036b1ef6b1dc6b1c86b1b46b1a06b18d6b1796b1666b1526b13f6b,
        0x12c6b1186b1056b0f26b0df6b0cc6b0b96b0a66b0936b0806b06e6b05b6b0486,
        0xb0366b0236b0116afff6afec6afda6afc86afb66afa46af926af806af6e6af5c,
        0x6af4a6af386af276af156af036aef26aee06aecf6aebe6aeac6ae9b6ae8a6ae7,
        0x96ae686ae576ae466ae356ae246ae136ae036adf26ade16add16adc06adb06ad,
        0x9f6ad8f6ad7f6ad6f6ad5e6ad4e6ad3e6ad2e6ad1e6ad0e6acff6acef6acdf6a,
        0xccf6acc06acb06aca16ac916ac826ac736ac636ac546ac456ac366ac276ac186,
        0xac096abfa6abeb6abdc6abcd6abbf6abb06aba26ab936ab856ab766ab686ab59,
        0x6ab4b6ab3d6ab2f6ab216ab136ab056aaf76aae96aadb6aacd6aac06aab26aaa,
        0x46aa976aa896aa7c6aa6f6aa616aa546aa476aa3a6aa2d6aa1f6aa126aa066a9,
        0xf96a9ec6a9df6a9d26a9c66a9b96a9ac6a9a06a9936a9876a97b6a96e6a9626a,
        0x9566a94a6a93d6a9316a9256a91a6a90e6a9026a8f66a8ea6a8df6a8d36a8c76,
        0xa8bc6a8b06a8a56a89a6a88e6a8836a8786a86d6a8626a8576a84c6a8416a836,
        0x6a82b6a8206a8166a80b6a8006a7f66a7eb6a7e16a7d66a7cc6a7c26a7b76a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75e6a7546a74a6a7416a7376a7,
        0x2e6a7246a71b6a7126a7086a6ff6a6f66a6ed6a6e46a6db6a6d26a6c96a6c06a,
        0x6b76a6ae6a6a66a69d6a6946a68c6a6836a67b6a6736a66a6a6626a65a6a6526,
        0xa6496a6416a6396a6316a62a6a6226a61a6a6126a60b6a6036a5fb6a5f46a5ec,
        0x6a5e56a5de6a5d66a5cf6a5c86a5c16a5ba6a5b36a5ac6a5a56a59e6a5976a59,
        0x06a58a6a5836a57c6a5766a56f6a5696a5626a55c6a5566a5506a54a6a5436a5,
        0x3d6a5376a5316a52c6a5266a5206a51a6a5156a50f6a5096a5046a4fe6a4f96a,
        0x4f46a4ee6a4e96a4e46a4df6a4da6a4d56a4d06a4cb6a4c66a4c26a4bd6a4b86,
        0xa4b46a4af6a4ab6a4a66a4a26a49d6a4996a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4756a4726a46e6a46a6a4676a4636a4606a45d6a4596a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43c6a4396a4366a4346a4316a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fe763f6763e6763cf763af763887635a76324762e7762a37625776206761a,
        0xe7614f760ea760807600f75f9a75f2075ea075e1c75d9375d0775c7675be275b,
        0x4a75aaf75a1175970758cd758277577f756d5756297557b754cc7541c7536a75,
        0x2b8752047514f7509a74fe574f2f74e7874dc174d0a74c5374b9c74ae574a2e7,
        0x4978748c17480b74756746a0745ec7453774484743d17431e7426d741bc7410b,
        0x7405c73fad73eff73e5173da573cf973c4f73ba573afc73a54739ac739067386,
        0x1737bc7371973676735d47353373493733f473356732b97321d73182730e7730,
        0x4e72fb572f1e72e8772df172d5c72cc872c3572ba272b1172a81729f17296272,
        0x8d472847727bb7272f726a57261b725927250a72483723fc72377722f27226e7,
        0x21eb72168720e67206571fe571f6571ee771e6971deb71d6f71cf371c7871bfd,
        0x71b8471b0b71a9271a1a719a37192d718b771842717ce7175a716e7716757160,
        0x37159271521714b171442713d371365712f77128a7121e711b271147710dc710,
        0x727100870f9f70f3770ecf70e6770e0070d9a70d3470ccf70c6a70c0670ba270,
        0xb3e70adc70a7970a17709b670955708f57089570835707d6707787071a706bc7,
        0x065f70602705a67054a704ef7049470439703df703857032c702d37027b70223,
        0x701cb701747011d700c6700707001a6ffc56ff706ff1c6fec76fe746fe206fdc,
        0xd6fd7a6fd286fcd66fc846fc336fbe26fb926fb416faf16faa26fa536fa046f9,
        0xb56f9676f9196f8cc6f87e6f8316f7e56f7996f74d6f7016f6b66f66b6f6206f,
        0x5d56f58b6f5426f4f86f4af6f4666f41d6f3d56f38d6f3456f2fd6f2b66f26f6,
        0xf2296f1e26f19c6f1566f1116f0cb6f0866f0426effd6efb96ef756ef316eeee,
        0x6eeab6ee686ee256ede26eda06ed5e6ed1d6ecdb6ec9a6ec596ec186ebd86eb9,
        0x76eb576eb176ead86ea996ea596ea1b6e9dc6e99d6e95f6e9216e8e46e8a66e8,
        0x696e82c6e7ef6e7b26e7766e7396e6fd6e6c16e6866e64a6e60f6e5d46e5996e,
        0x55f6e5246e4ea6e4b06e4766e43d6e4036e3ca6e3916e3586e3206e2e76e2af6,
        0xe2776e23f6e2076e1d06e1996e1626e12b6e0f46e0bd6e0876e0516e01b6dfe5,
        0x6dfaf6df7a6df446df0f6deda6dea56de716de3c6de086ddd46dda06dd6c6dd3,
        0x86dd056dcd16dc9e6dc6b6dc386dc066dbd36dba16db6f6db3d6db0b6dad96da,
        0xa86da766da456da146d9e36d9b26d9816d9516d9216d8f06d8c06d8906d8616d,
        0x8316d8026d7d26d7a36d7746d7456d7166d6e86d6b96d68b6d65d6d62f6d6016,
        0xd5d36d5a66d5786d54b6d51e6d4f06d4c46d4976d46a6d43e6d4116d3e56d3b9,
        0x6d38d6d3616d3356d3096d2de6d2b36d2876d25c6d2316d2066d1dc6d1b16d18,
        0x66d15c6d1326d1086d0de6d0b46d08a6d0606d0376d00e6cfe46cfbb6cf926cf,
        0x696cf406cf186ceef6cec76ce9e6ce766ce4e6ce266cdfe6cdd66cdaf6cd876c,
        0xd606cd386cd116ccea6ccc36cc9c6cc756cc4f6cc286cc026cbdb6cbb56cb8f6,
        0xcb696cb436cb1d6caf86cad26caad6ca876ca626ca3d6ca186c9f36c9ce6c9a9,
        0x6c9846c9606c93b6c9176c8f36c8cf6c8ab6c8876c8636c83f6c81b6c7f86c7d,
        0x46c7b16c78e6c76b6c7476c7256c7026c6df6c6bc6c69a6c6776c6556c6326c6,
        0x106c5ee6c5cc6c5aa6c5886c5666c5456c5236c5026c4e06c4bf6c49e6c47d6c,
        0x45c6c43b6c41a6c3f96c3d96c3b86c3986c3776c3576c3376c3166c2f66c2d66,
        0xc2b76c2976c2776c2576c2386c2196c1f96c1da6c1bb6c19c6c17d6c15e6c13f,
        0x6c1206c1016c0e36c0c46c0a66c0876c0696c04b6c02d6c00f6bff16bfd36bfb,
        0x56bf986bf7a6bf5c6bf3f6bf216bf046bee76beca6bead6be906be736be566be,
        0x396be1d6be006bde36bdc76bdab6bd8e6bd726bd566bd3a6bd1e6bd026bce66b,
        0xcca6bcaf6bc936bc786bc5c6bc416bc266bc0a6bbef6bbd46bbb96bb9e6bb836,
        0xbb686bb4e6bb336bb186bafe6bae46bac96baaf6ba956ba7b6ba606ba466ba2d,
        0x6ba136b9f96b9df6b9c66b9ac6b9926b9796b9606b9466b92d6b9146b8fb6b8e,
        0x26b8c96b8b06b8976b87f6b8666b84d6b8356b81c6b8046b7ec6b7d36b7bb6b7,
        0xa36b78b6b7736b75b6b7436b72b6b7146b6fc6b6e46b6cd6b6b56b69e6b6876b,
        0x66f6b6586b6416b62a6b6136b5fc6b5e56b5ce6b5b86b5a16b58a6b5746b55d6,
        0xb5476b5316b51a6b5046b4ee6b4d86b4c26b4ac6b4966b4806b46a6b4546b43f,
        0x6b4296b4146b3fe6b3e96b3d36b3be6b3a96b3946b37f6b36a6b3556b3406b32,
        0xb6b3166b3016b2ed6b2d86b2c46b2af6b29b6b2866b2726b25e6b24a6b2356b2,
        0x216b20d6b1f96b1e66b1d26b1be6b1aa6b1976b1836b1706b15c6b1496b1356b,
        0x1226b10f6b0fc6b0e86b0d56b0c26b0b06b09d6b08a6b0776b0646b0526b03f6,
        0xb02d6b01a6b0086aff56afe36afd16afbf6afad6af9b6af896af776af656af53,
        0x6af416af2f6af1e6af0c6aefb6aee96aed86aec66aeb56aea46ae926ae816ae7,
        0x06ae5f6ae4e6ae3d6ae2c6ae1c6ae0b6adfa6adea6add96adc86adb86ada86ad,
        0x976ad876ad776ad666ad566ad466ad366ad266ad166ad066acf76ace76acd76a,
        0xcc86acb86aca86ac996ac8a6ac7a6ac6b6ac5c6ac4c6ac3d6ac2e6ac1f6ac106,
        0xac016abf26abe46abd56abc66abb76aba96ab9a6ab8c6ab7d6ab6f6ab616ab52,
        0x6ab446ab366ab286ab1a6ab0c6aafe6aaf06aae26aad46aac76aab96aaab6aa9,
        0xe6aa906aa836aa756aa686aa5b6aa4d6aa406aa336aa266aa196aa0c6a9ff6a9,
        0xf26a9e56a9d96a9cc6a9bf6a9b36a9a66a99a6a98d6a9816a9746a9686a95c6a,
        0x9506a9446a9376a92b6a91f6a9146a9086a8fc6a8f06a8e46a8d96a8cd6a8c26,
        0xa8b66a8ab6a89f6a8946a8896a87e6a8726a8676a85c6a8516a8466a83b6a830,
        0x6a8266a81b6a8106a8066a7fb6a7f06a7e66a7dc6a7d16a7c76a7bd6a7b26a7a,
        0x86a79e6a7946a78a6a7806a7766a76c6a7636a7596a74f6a7466a73c6a7326a7,
        0x296a7206a7166a70d6a7046a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a6bb6a,
        0x6b36a6aa6a6a16a6996a6906a6886a67f6a6776a66e6a6666a65e6a6566a64e6,
        0xa6456a63d6a6356a62e6a6266a61e6a6166a60e6a6076a5ff6a5f86a5f06a5e9,
        0x6a5e16a5da6a5d36a5cb6a5c46a5bd6a5b66a5af6a5a86a5a16a59a6a5946a58,
        0xd6a5866a5806a5796a5736a56c6a5666a55f6a5596a5536a54d6a5466a5406a5,
        0x3a6a5346a52f6a5296a5236a51d6a5176a5126a50c6a5076a5016a4fc6a4f66a,
        0x4f16a4ec6a4e76a4e26a4dc6a4d76a4d26a4ce6a4c96a4c46a4bf6a4ba6a4b66,
        0xa4b16a4ad6a4a86a4a46a4a06a49b6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4776a4736a4706a46c6a4696a4656a4626a45e6a45b6a4586a4556a45,
        0x16a44e6a44b6a4486a4456a4436a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 185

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
        checkHeight grid (reachTick 137 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 185 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 185 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 185 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 185 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 185 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 185 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P185
