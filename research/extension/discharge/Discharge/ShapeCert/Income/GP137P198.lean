import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797ed797b579758796d77963579576794967939e7928d791667902b78ee,
        0x278d8978c2478ab47893e787c17863f784ba78332781aa7802277e9a77d1277b,
        0x8d77a0b7788b7770f775957741f772ae7714176fd776e7376d1276bb676a5e76,
        0x90a767bc766717652a763e8762ab761717603c75f0a75ddd75cb475b8f75a6d7,
        0x594f758357571f7560b754fc753f0752e7751e2750e074fe174ee574dec74cf6,
        0x74c0374b1374a267493b748537476e7468b745ab744cd743f274319742437416,
        0xe7409c73fcd73eff73e3373d6a73ca273bdd73b1973a5873998738da7381f737,
        0x64736ac735f5735407348d733db7332b7327d731d0731247307a72fd272f2b72,
        0xe8572de172d3f72c9d72bfd72b5e72ac172a257298a728f072858727c17272b7,
        0x26967260272570724de7244e723bf72330722a3722177218c721027207971ff1,
        0x71f6a71ee471e5e71dda71d5771cd471c5371bd271b5271ad371a55719d87195,
        0xb718e071865717eb71772716f9716817160a715947151f714aa71436713c3713,
        0x50712de7126d711fd7118d7111d710af7104170fd470f6770efb70e9070e2570,
        0xdbb70d5270ce970c8070c1970bb270b4b70ae570a7f70a1b709b670952708ef7,
        0x088c7082a707c87076770707706a670647705e8705897052b704cd7047070413,
        0x703b77035b702ff702a47024a701f0701967013d700e57008c700346ffdd6ff8,
        0x66ff2f6fed96fe836fe2e6fdd96fd856fd306fcdd6fc896fc366fbe46fb916fb,
        0x3f6faee6fa9d6fa4c6f9fc6f9ac6f95c6f90d6f8be6f86f6f8216f7d36f7856f,
        0x7386f6eb6f69e6f6526f6066f5ba6f56f6f5246f4d96f48f6f4456f3fb6f3b26,
        0xf3696f3206f2d76f28f6f2476f2006f1b86f1716f12b6f0e46f09e6f0586f012,
        0x6efcd6ef886ef436eeff6eeba6ee766ee336edef6edac6ed696ed266ece46eca,
        0x26ec606ec1e6ebdd6eb9c6eb5b6eb1a6eada6ea996ea5a6ea1a6e9da6e99b6e9,
        0x5c6e91d6e8df6e8a16e8626e8256e7e76e7aa6e76c6e7306e6f36e6b66e67a6e,
        0x63e6e6026e5c66e58b6e5506e5156e4da6e49f6e4656e42b6e3f16e3b76e37e6,
        0xe3446e30b6e2d26e2996e2616e2286e1f06e1b86e1806e1496e1116e0da6e0a3,
        0x6e06c6e0356dfff6dfc96df926df5d6df276def16debc6de876de516de1d6dde,
        0x86ddb36dd7f6dd4b6dd176dce36dcaf6dc7c6dc486dc156dbe26dbaf6db7d6db,
        0x4a6db186dae66dab46da826da506da1e6d9ed6d9bc6d98b6d95a6d9296d8f86d,
        0x8c86d8986d8676d8376d8076d7d86d7a86d7796d7496d71a6d6eb6d6bd6d68e6,
        0xd65f6d6316d6036d5d46d5a66d5796d54b6d51d6d4f06d4c36d4966d4696d43c,
        0x6d40f6d3e26d3b66d3896d35d6d3316d3056d2d96d2ae6d2826d2576d22c6d20,
        0x06d1d56d1aa6d1806d1556d12b6d1006d0d66d0ac6d0826d0586d02e6d0046cf,
        0xdb6cfb16cf886cf5f6cf366cf0d6cee46cebb6ce936ce6a6ce426ce1a6cdf26c,
        0xdca6cda26cd7a6cd526cd2b6cd036ccdc6ccb56cc8e6cc676cc406cc196cbf36,
        0xcbcc6cba66cb7f6cb596cb336cb0d6cae76cac16ca9c6ca766ca516ca2b6ca06,
        0x6c9e16c9bc6c9976c9726c94e6c9296c9046c8e06c8bc6c8986c8736c84f6c82,
        0xc6c8086c7e46c7c06c79d6c7796c7566c7336c7106c6ed6c6ca6c6a76c6846c6,
        0x626c63f6c61d6c5fa6c5d86c5b66c5946c5726c5506c52e6c50d6c4eb6c4ca6c,
        0x4a86c4876c4666c4456c4236c4036c3e26c3c16c3a06c3806c35f6c33f6c31e6,
        0xc2fe6c2de6c2be6c29e6c27e6c25e6c23f6c21f6c2006c1e06c1c16c1a16c182,
        0x6c1636c1446c1256c1066c0e86c0c96c0aa6c08c6c06d6c04f6c0316c0136bff,
        0x46bfd66bfb86bf9b6bf7d6bf5f6bf426bf246bf076bee96becc6beaf6be926be,
        0x756be586be3b6be1e6be016bde46bdc86bdab6bd8f6bd736bd566bd3a6bd1e6b,
        0xd026bce66bcca6bcae6bc936bc776bc5b6bc406bc256bc096bbee6bbd36bbb86,
        0xbb9d6bb826bb676bb4c6bb316bb166bafc6bae16bac76baac6ba926ba786ba5e,
        0x6ba446ba2a6ba106b9f66b9dc6b9c26b9a86b98f6b9756b95c6b9426b9296b91,
        0x06b8f76b8de6b8c56b8ac6b8936b87a6b8616b8486b8306b8176b7ff6b7e66b7,
        0xce6b7b66b79e6b7856b76d6b7556b73d6b7266b70e6b6f66b6de6b6c76b6af6b,
        0x6986b6806b6696b6526b63a6b6236b60c6b5f56b5de6b5c76b5b16b59a6b5836,
        0xb56d6b5566b5406b5296b5136b4fd6b4e66b4d06b4ba6b4a46b48e6b4786b462,
        0x6b44c6b4376b4216b40c6b3f66b3e16b3cb6b3b66b3a16b38b6b3766b3616b34,
        0xc6b3376b3226b30d6b2f96b2e46b2cf6b2bb6b2a66b2926b27d6b2696b2556b2,
        0x406b22c6b2186b2046b1f06b1dc6b1c86b1b46b1a16b18d6b1796b1666b1526b,
        0x13f6b12b6b1186b1056b0f26b0df6b0cb6b0b86b0a56b0936b0806b06d6b05a6,
        0xb0476b0356b0226b0106affd6afeb6afd96afc66afb46afa26af906af7e6af6c,
        0x6af5a6af486af366af256af136af016aef06aede6aecd6aebb6aeaa6ae996ae8,
        0x86ae766ae656ae546ae436ae326ae216ae116ae006adef6adde6adce6adbd6ad,
        0xad6ad9c6ad8c6ad7c6ad6b6ad5b6ad4b6ad3b6ad2b6ad1b6ad0b6acfb6aceb6a,
        0xcdc6accc6acbc6acad6ac9d6ac8e6ac7e6ac6f6ac5f6ac506ac416ac326ac236,
        0xac146ac056abf66abe76abd86abc96abbb6abac6ab9d6ab8f6ab806ab726ab64,
        0x6ab556ab476ab396ab2b6ab1c6ab0e6ab006aaf26aae56aad76aac96aabb6aaa,
        0xd6aaa06aa926aa856aa776aa6a6aa5d6aa4f6aa426aa356aa286aa1b6aa0e6aa,
        0x016a9f46a9e76a9da6a9cd6a9c16a9b46a9a76a99b6a98e6a9826a9756a9696a,
        0x95d6a9516a9446a9386a92c6a9206a9146a9086a8fd6a8f16a8e56a8d96a8ce6,
        0xa8c26a8b76a8ab6a8a06a8946a8896a87e6a8736a8676a85c6a8516a8466a83b,
        0x6a8316a8266a81b6a8106a8066a7fb6a7f06a7e66a7db6a7d16a7c76a7bc6a7b,
        0x26a7a86a79e6a7946a78a6a7806a7766a76c6a7626a7586a74f6a7456a73b6a7,
        0x326a7286a71f6a7166a70c6a7036a6fa6a6f06a6e76a6de6a6d56a6cc6a6c36a,
        0x6bb6a6b26a6a96a6a06a6986a68f6a6876a67e6a6766a66d6a6656a65d6a6556,
        0xa64c6a6446a63c6a6346a62c6a6246a61d6a6156a60d6a6066a5fe6a5f66a5ef,
        0x6a5e76a5e06a5d96a5d16a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x26a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5516a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5216a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4be6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4916a48d6a4896a4856a481,
        0x6a47d6a47a6a4766a4726a46f6a46b6a4676a4646a4606a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797f7797d1797867971779686795d5795057941979314791f8790c778f8578e3,
        0x478cd578b6a789f77887d786fe7857b783f47826c780e377f5b77dd477c4d77a,
        0xca77949777cb77650774d877365771f57708a76f2376dc076c6276b08769b276,
        0x86176715765cc76488763487620d760d575fa275e7275d4775c2075afc759dd7,
        0x58c1757a97569475583754757536b75264751607505f74f6274e6874d7074c7c,
        0x74b8a74a9c749b0748c7747e0746fc7461b7453c7445f74385742ad741d87410,
        0x57403473f6573e9973dce73d0673c3f73b7b73ab8739f8739397387c737c1737,
        0x08736507359a734e67343473383732d3732267317a730cf7302672f7e72ed872,
        0xe3372d9072cee72c4d72bad72b0f72a73729d77293d728a47280c72775726e07,
        0x264c725b972527724967240672377722ea7225d721d172147720bd7203571fad,
        0x71f2671ea171e1c71d9871d1571c9371c1271b9271b1271a9471a16719997191,
        0xd718a271828717ae71735716bd71646715cf71559714e471470713fc71389713,
        0x17712a571235711c471155710e6710787100a70f9d70f3170ec670e5a70df070,
        0xd8670d1d70cb470c4c70be570b7e70b1870ab270a4d709e87098470921708be7,
        0x085b707f97079870737706d67067670617705b87055a704fc7049e70441703e5,
        0x703897032d702d2702777021d701c37016a70111700b870060700096ffb16ff5,
        0xb6ff046feae6fe596fe046fdaf6fd5a6fd066fcb36fc606fc0d6fbba6fb686fb,
        0x176fac56fa746fa246f9d46f9846f9346f8e56f8966f8486f7fa6f7ac6f75e6f,
        0x7116f6c56f6786f62c6f5e06f5956f54a6f4ff6f4b46f46a6f4206f3d76f38d6,
        0xf3446f2fc6f2b36f26b6f2236f1dc6f1956f14e6f1076f0c16f07b6f0356eff0,
        0x6efaa6ef656ef216eedc6ee986ee546ee116edce6ed8a6ed486ed056ecc36ec8,
        0x16ec3f6ebfd6ebbc6eb7b6eb3a6eafa6eab96ea796ea3a6e9fa6e9bb6e97c6e9,
        0x3d6e8fe6e8c06e8816e8446e8066e7c86e78b6e74e6e7116e6d56e6986e65c6e,
        0x6206e5e46e5a96e56d6e5326e4f76e4bd6e4826e4486e40e6e3d46e39a6e3616,
        0xe3286e2ee6e2b66e27d6e2446e20c6e1d46e19c6e1646e12d6e0f66e0be6e088,
        0x6e0516e01a6dfe46dfae6df776df426df0c6ded66dea16de6c6de376de026ddc,
        0xe6dd996dd656dd316dcfd6dcc96dc956dc626dc2f6dbfc6dbc96db966db636db,
        0x316daff6dacd6da9b6da696da376da066d9d46d9a36d9726d9416d9116d8e06d,
        0x8b06d87f6d84f6d81f6d7f06d7c06d7906d7616d7326d7036d6d46d6a56d6776,
        0xd6486d61a6d5ec6d5bd6d5906d5626d5346d5076d4d96d4ac6d47f6d4526d425,
        0x6d3f96d3cc6d3a06d3736d3476d31b6d2ef6d2c46d2986d26d6d2416d2166d1e,
        0xb6d1c06d1956d16a6d1406d1156d0eb6d0c16d0976d06d6d0436d0196cff06cf,
        0xc66cf9d6cf736cf4a6cf216cef96ced06cea76ce7f6ce566ce2e6ce066cdde6c,
        0xdb66cd8e6cd666cd3f6cd176ccf06ccc96cca16cc7a6cc536cc2d6cc066cbdf6,
        0xcbb96cb936cb6c6cb466cb206cafa6cad46caaf6ca896ca646ca3e6ca196c9f4,
        0x6c9cf6c9aa6c9856c9606c93b6c9176c8f26c8ce6c8aa6c8856c8616c83d6c81,
        0xa6c7f66c7d26c7af6c78b6c7686c7456c7216c6fe6c6db6c6b96c6966c6736c6,
        0x506c62e6c60c6c5e96c5c76c5a56c5836c5616c53f6c51e6c4fc6c4da6c4b96c,
        0x4986c4766c4556c4346c4136c3f26c3d16c3b16c3906c36f6c34f6c32f6c30e6,
        0xc2ee6c2ce6c2ae6c28e6c26e6c24e6c22f6c20f6c1f06c1d06c1b16c1926c173,
        0x6c1546c1356c1166c0f76c0d86c0ba6c09b6c07d6c05e6c0406c0226c0036bfe,
        0x56bfc76bfaa6bf8c6bf6e6bf506bf336bf156bef86bedb6bebd6bea06be836be,
        0x666be496be2c6be0f6bdf36bdd66bdba6bd9d6bd816bd656bd486bd2c6bd106b,
        0xcf46bcd86bcbc6bca16bc856bc696bc4e6bc326bc176bbfc6bbe06bbc56bbaa6,
        0xbb8f6bb746bb596bb3e6bb246bb096baee6bad46baba6ba9f6ba856ba6b6ba51,
        0x6ba376ba1d6ba036b9e96b9cf6b9b56b99c6b9826b9696b94f6b9366b91d6b90,
        0x36b8ea6b8d16b8b86b89f6b8866b86e6b8556b83c6b8246b80b6b7f36b7da6b7,
        0xc26b7aa6b7916b7796b7616b7496b7316b71a6b7026b6ea6b6d36b6bb6b6a36b,
        0x68c6b6756b65d6b6466b62f6b6186b6016b5ea6b5d36b5bc6b5a56b58f6b5786,
        0xb5616b54b6b5346b51e6b5086b4f16b4db6b4c56b4af6b4996b4836b46d6b457,
        0x6b4426b42c6b4166b4016b3eb6b3d66b3c06b3ab6b3966b3816b36c6b3576b34,
        0x26b32d6b3186b3036b2ee6b2d96b2c56b2b06b29c6b2876b2736b25f6b24a6b2,
        0x366b2226b20e6b1fa6b1e66b1d26b1be6b1ab6b1976b1836b1706b15c6b1496b,
        0x1356b1226b10e6b0fb6b0e86b0d56b0c26b0af6b09c6b0896b0766b0646b0516,
        0xb03e6b02c6b0196b0076aff46afe26afd06afbd6afab6af996af876af756af63,
        0x6af516af3f6af2e6af1c6af0a6aef96aee76aed66aec46aeb36aea16ae906ae7,
        0xf6ae6e6ae5d6ae4c6ae3b6ae2a6ae196ae086adf76ade76add66adc66adb56ad,
        0xa56ad946ad846ad746ad636ad536ad436ad336ad236ad136ad036acf36ace36a,
        0xcd46acc46acb46aca56ac956ac866ac766ac676ac586ac496ac396ac2a6ac1b6,
        0xac0c6abfd6abee6abe06abd16abc26abb36aba56ab966ab886ab796ab6b6ab5c,
        0x6ab4e6ab406ab326ab236ab156ab076aaf96aaeb6aade6aad06aac26aab46aaa,
        0x76aa996aa8c6aa7e6aa716aa636aa566aa496aa3b6aa2e6aa216aa146aa076a9,
        0xfa6a9ed6a9e06a9d46a9c76a9ba6a9ae6a9a16a9956a9886a97c6a96f6a9636a,
        0x9576a94b6a93e6a9326a9266a91a6a90e6a9036a8f76a8eb6a8df6a8d46a8c86,
        0xa8bc6a8b16a8a56a89a6a88f6a8836a8786a86d6a8626a8576a84c6a8416a836,
        0x6a82b6a8206a8166a80b6a8006a7f66a7eb6a7e16a7d66a7cc6a7c16a7b76a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75d6a7536a74a6a7406a7376a7,
        0x2d6a7246a71a6a7116a7086a6fe6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b66a6ad6a6a56a69c6a6936a68b6a6826a67a6a6726a6696a6616a6596a6516,
        0xa6486a6406a6386a6306a6286a6216a6196a6116a6096a6026a5fa6a5f36a5eb,
        0x6a5e46a5dc6a5d56a5ce6a5c76a5bf6a5b86a5b16a5aa6a5a36a59c6a5966a58,
        0xf6a5886a5826a57b6a5746a56e6a5676a5616a55b6a5546a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5026a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bb6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 198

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
        checkHeight grid (reachTick 137 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 198 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 198 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 198 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 198 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 198 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 198 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P198
