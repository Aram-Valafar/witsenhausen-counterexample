import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fd757f3757e2757ca757ac757887575d7572c756f5756b7756747562,
        0xb755dd755897552f754d17546d754057539975327752b275239751bc7513c750,
        0xb77503074fa674f1974e8874df674d6174cca74c3174b9674af974a5a749ba74,
        0x91974876747d27472e74688745e27453a74493743ea7434274298741ef741467,
        0x409c73ff273f4973e9f73df673d4c73ca373bfa73b5273aaa73a027395a738b3,
        0x7380d73767736c27361d73578734d5734327338f732ee7324d731ac7310c7306,
        0xe72fcf72f3272e9572df972d5e72cc372c2972b9072af872a61729ca72934728,
        0x9f7280b72778726e572653725c272531724a27241372385722f87226b721df72,
        0x154720ca7204171fb871f3071ea971e2371d9d71d1871c9471c1171b8e71b0c7,
        0x1a8a71a0a7198a7190b7188c7180f7179171715716997161e715a47152a714b1,
        0x71439713c17134a712d37125d711e871173710ff7108c7101970fa770f3670ec,
        0x570e5470de570d7570d0770c9970c2b70bbe70b5270ae670a7b70a10709a6709,
        0x3c708d37086b708037079b70734706cd70667706027059d70538704d47047170,
        0x40e703ab70349702e87028670226701c67016670107700a8700496ffeb6ff8e6,
        0xff316fed46fe786fe1c6fdc16fd666fd0b6fcb16fc576fbfe6fba56fb4c6faf4,
        0x6fa9d6fa456f9ee6f9986f9416f8ec6f8966f8416f7ed6f7986f7446f6f16f69,
        0xd6f64b6f5f86f5a66f5546f5036f4b26f4616f4106f3c06f3716f3216f2d26f2,
        0x836f2356f1e76f1996f14b6f0fe6f0b16f0656f0196efcd6ef816ef366eeeb6e,
        0xea06ee566ee0c6edc26ed786ed2f6ece66ec9d6ec556ec0d6ebc56eb7e6eb366,
        0xeaef6eaa96ea626ea1c6e9d66e9906e94b6e9066e8c16e87d6e8386e7f46e7b0,
        0x6e76d6e7296e6e66e6a46e6616e61f6e5dd6e59b6e5596e5186e4d76e4966e45,
        0x56e4156e3d56e3956e3556e3156e2d66e2976e2586e21a6e1db6e19d6e15f6e1,
        0x226e0e46e0a76e06a6e02d6dff06dfb46df776df3b6df006dec46de896de4d6d,
        0xe126ddd86dd9d6dd636dd286dcee6dcb56dc7b6dc426dc086dbcf6db976db5e6,
        0xdb256daed6dab56da7d6da456da0e6d9d76d99f6d9686d9326d8fb6d8c46d88e,
        0x6d8586d8226d7ec6d7b76d7816d74c6d7176d6e26d6ae6d6796d6456d6106d5d,
        0xc6d5a86d5756d5416d50e6d4da6d4a76d4746d4426d40f6d3dd6d3aa6d3786d3,
        0x466d3146d2e36d2b16d2806d24f6d21e6d1ed6d1bc6d18b6d15b6d12b6d0fa6d,
        0x0ca6d09b6d06b6d03b6d00c6cfdd6cfad6cf7e6cf506cf216cef26cec46ce966,
        0xce676ce396ce0b6cdde6cdb06cd836cd556cd286ccfb6ccce6cca16cc746cc48,
        0x6cc1c6cbef6cbc36cb976cb6b6cb3f6cb146cae86cabd6ca926ca666ca3b6ca1,
        0x06c9e66c9bb6c9916c9666c93c6c9126c8e86c8be6c8946c86a6c8416c8176c7,
        0xee6c7c56c79c6c7736c74a6c7216c6f96c6d06c6a86c67f6c6576c62f6c6076c,
        0x5df6c5b86c5906c5696c5416c51a6c4f36c4cc6c4a56c47e6c4576c4316c40a6,
        0xc3e46c3be6c3976c3716c34b6c3266c3006c2da6c2b56c28f6c26a6c2456c21f,
        0x6c1fa6c1d56c1b16c18c6c1676c1436c11e6c0fa6c0d66c0b26c08e6c06a6c04,
        0x66c0226bfff6bfdb6bfb86bf946bf716bf4e6bf2b6bf086bee56bec26bea06be,
        0x7d6be5b6be386be166bdf46bdd26bdb06bd8e6bd6c6bd4a6bd286bd076bce56b,
        0xcc46bca36bc826bc606bc3f6bc1f6bbfe6bbdd6bbbc6bb9c6bb7b6bb5b6bb3b6,
        0xbb1a6bafa6bada6baba6ba9a6ba7b6ba5b6ba3b6ba1c6b9fc6b9dd6b9be6b99e,
        0x6b97f6b9606b9416b9236b9046b8e56b8c66b8a86b88a6b86b6b84d6b82f6b81,
        0x16b7f36b7d56b7b76b7996b77b6b75e6b7406b7236b7056b6e86b6cb6b6ad6b6,
        0x906b6736b6566b63a6b61d6b6006b5e46b5c76b5ab6b58e6b5726b5566b53a6b,
        0x51d6b5026b4e66b4ca6b4ae6b4926b4776b45b6b4406b4246b4096b3ee6b3d36,
        0xb3b76b39c6b3816b3676b34c6b3316b3166b2fc6b2e16b2c76b2ac6b2926b278,
        0x6b25e6b2446b22a6b2106b1f66b1dc6b1c26b1a96b18f6b1766b15c6b1436b12,
        0x96b1106b0f76b0de6b0c56b0ac6b0936b07a6b0626b0496b0306b0186afff6af,
        0xe76afce6afb66af9e6af866af6e6af566af3e6af266af0e6aef66aedf6aec76a,
        0xeb06ae986ae816ae696ae526ae3b6ae246ae0d6adf66addf6adc86adb16ad9a6,
        0xad846ad6d6ad566ad406ad296ad136acfd6ace76acd06acba6aca46ac8e6ac78,
        0x6ac626ac4d6ac376ac216ac0c6abf66abe16abcb6abb66aba16ab8b6ab766ab6,
        0x16ab4c6ab376ab226ab0d6aaf86aae46aacf6aaba6aaa66aa916aa7d6aa696aa,
        0x546aa406aa2c6aa186aa046a9f06a9dc6a9c86a9b46a9a06a98c6a9796a9656a,
        0x9526a93e6a92b6a9186a9046a8f16a8de6a8cb6a8b86a8a56a8926a87f6a86c6,
        0xa8596a8476a8346a8216a80f6a7fc6a7ea6a7d86a7c56a7b36a7a16a78f6a77d,
        0x6a76b6a7596a7476a7356a7236a7126a7006a6ee6a6dd6a6cb6a6ba6a6a96a69,
        0x76a6866a6756a6646a6536a6426a6316a6206a60f6a5fe6a5ed6a5dd6a5cc6a5,
        0xbb6a5ab6a59b6a58a6a57a6a5696a5596a5496a5396a5296a5196a5096a4f96a,
        0x4e96a4d96a4ca6a4ba6a4aa6a49b6a48b6a47c6a46c6a45d6a44e6a43f6a42f6,
        0xa4206a4116a4026a3f36a3e46a3d66a3c76a3b86a3a96a39b6a38c6a37e6a36f,
        0x6a3616a3526a3446a3366a3286a31a6a30b6a2fd6a2ef6a2e26a2d46a2c66a2b,
        0x86a2aa6a29d6a28f6a2826a2746a2676a2596a24c6a23f6a2326a2246a2176a2,
        0x0a6a1fd6a1f06a1e36a1d76a1ca6a1bd6a1b06a1a46a1976a18b6a17e6a1726a,
        0x1666a1596a14d6a1416a1356a1296a11d6a1116a1056a0f96a0ed6a0e16a0d66,
        0xa0ca6a0be6a0b36a0a76a09c6a0916a0856a07a6a06f6a0646a0586a04d6a042,
        0x6a0376a02d6a0226a0176a00c6a00169ff769fec69fe269fd769fcd69fc369fb,
        0x869fae69fa469f9a69f9069f8669f7c69f7269f6869f5e69f5469f4a69f4169f,
        0x3769f2e69f2469f1b69f1169f0869eff69ef569eec69ee369eda69ed169ec869,
        0xebf69eb669eae69ea569e9c69e9369e8b69e8269e7a69e7169e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1169e0969e0169dfa69df2,
        0x69deb69de369ddc69dd469dcd69dc669dbf69db869db169daa69da369d9c69d9,
        0x569d8e69d8769d8169d7a69d7469d6d69d6769d6069d5a69d5469d4d69d4769d,
        0x4169d3b69d3569d2f69d2969d2369d1e69d1869d1269d0d69d0769d0169cfc69,
        0xcf769cf169cec69ce769ce269cdd69cd769cd269cce69cc969cc469cbf69cba6,
        0x9cb669cb169cad69ca869ca469c9f69c9b69c9769c9269c8e69c8a69c8669c82,
        0x69c7e69c7a69c7769c7369c6f69c6c69c6869c6569c6169c5e69c5a69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3c69c3a69c3769c3469c3269c,
        0x3069c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757fe757f8757ea757d6757bb7579a757737574475710756d675696756507560,
        0x4755b37555c755007549f75439753cf75360752ed75276751fb7517c750f9750,
        0x7474feb74f5f74ed074e3f74dab74d1574c7d74be374b4774aa974a0a7496974,
        0x8c77482474780746da746347458e744e67443e74396742ed742447419a740f07,
        0x404773f9d73ef473e4a73da173cf773c4e73ba673afd73a55739ae7390773860,
        0x737ba737147366f735ca7352673483733e07333e7329d731fc7315c730bd7301,
        0xe72f8072ee372e4772dab72d1072c7672bdd72b4472aac72a157297f728ea728,
        0x55727c17272e7269c7260a72579724e97245a723cc7233e722b1722257219a72,
        0x10f7208571ffc71f7471eec71e6671de071d5a71cd671c5271bcf71b4d71acb7,
        0x1a4a719ca7194a718cb7184d717d071753716d77165c715e171567714ed71475,
        0x713fc713857130e7129871222711ae71139710c67105370fe070f6e70efd70e8,
        0xc70e1c70dad70d3e70cd070c6270bf570b8870b1c70ab070a45709db70971709,
        0x087089f70836707cf70767707017069a70635705cf7056b70506704a37043f70,
        0x3dc7037a70318702b770256701f67019670136700d7700787001a6ffbc6ff5f6,
        0xff026fea66fe4a6fdee6fd936fd386fcde6fc846fc2a6fbd16fb796fb206fac8,
        0x6fa716fa1a6f9c36f96c6f9166f8c16f86c6f8176f7c26f76e6f71a6f6c76f67,
        0x46f6216f5cf6f57d6f52b6f4da6f4896f4386f3e86f3986f3496f2f96f2ab6f2,
        0x5c6f20e6f1c06f1726f1256f0d86f08b6f03f6eff36efa76ef5b6ef106eec56e,
        0xe7b6ee316ede76ed9d6ed546ed0a6ecc26ec796ec316ebe96eba16eb5a6eb136,
        0xeacc6ea856ea3f6e9f96e9b36e96e6e9286e8e46e89f6e85a6e8166e7d26e78e,
        0x6e74b6e7086e6c56e6826e6406e5fe6e5bc6e57a6e5386e4f76e4b66e4756e43,
        0x56e3f56e3b56e3756e3356e2f66e2b76e2786e2396e1fa6e1bc6e17e6e1406e1,
        0x036e0c56e0886e04b6e00e6dfd26df966df596df1e6dee26dea66de6b6de306d,
        0xdf56ddba6dd806dd466dd0b6dcd26dc986dc5e6dc256dbec6dbb36db7a6db426,
        0xdb096dad16da996da616da2a6d9f26d9bb6d9846d94d6d9166d8e06d8a96d873,
        0x6d83d6d8076d7d26d79c6d7676d7326d6fd6d6c86d6936d65f6d62a6d5f66d5c,
        0x26d58f6d55b6d5276d4f46d4c16d48e6d45b6d4286d3f66d3c36d3916d35f6d3,
        0x2d6d2fc6d2ca6d2996d2676d2366d2056d1d46d1a46d1736d1436d1136d0e26d,
        0x0b36d0836d0536d0246cff46cfc56cf966cf676cf386cf0a6cedb6cead6ce7e6,
        0xce506ce226cdf56cdc76cd996cd6c6cd3f6cd116cce46ccb86cc8b6cc5e6cc32,
        0x6cc056cbd96cbad6cb816cb556cb2a6cafe6cad26caa76ca7c6ca516ca266c9f,
        0xb6c9d06c9a66c97b6c9516c9276c8fd6c8d36c8a96c87f6c8566c82c6c8036c7,
        0xd96c7b06c7876c75e6c7366c70d6c6e46c6bc6c6946c66b6c6436c61b6c5f36c,
        0x5cc6c5a46c57c6c5556c52e6c5066c4df6c4b86c4916c46b6c4446c41e6c3f76,
        0xc3d16c3aa6c3846c35e6c3386c3136c2ed6c2c76c2a26c27c6c2576c2326c20d,
        0x6c1e86c1c36c19e6c17a6c1556c1316c10c6c0e86c0c46c0a06c07c6c0586c03,
        0x46c0106bfed6bfc96bfa66bf836bf5f6bf3c6bf196bef66bed46beb16be8e6be,
        0x6c6be496be276be056bde36bdc16bd9f6bd7d6bd5b6bd396bd186bcf66bcd56b,
        0xcb36bc926bc716bc506bc2f6bc0e6bbed6bbcd6bbac6bb8b6bb6b6bb4b6bb2a6,
        0xbb0a6baea6baca6baaa6ba8a6ba6b6ba4b6ba2b6ba0c6b9ed6b9cd6b9ae6b98f,
        0x6b9706b9516b9326b9136b8f46b8d66b8b76b8996b87a6b85c6b83e6b8206b80,
        0x26b7e46b7c66b7a86b78a6b76c6b74f6b7316b7146b6f76b6d96b6bc6b69f6b6,
        0x826b6656b6486b62b6b60f6b5f26b5d56b5b96b59c6b5806b5646b5486b52c6b,
        0x50f6b4f46b4d86b4bc6b4a06b4846b4696b44d6b4326b4176b3fb6b3e06b3c56,
        0xb3aa6b38f6b3746b3596b33e6b3246b3096b2ef6b2d46b2ba6b29f6b2856b26b,
        0x6b2516b2376b21d6b2036b1e96b1cf6b1b66b19c6b1826b1696b14f6b1366b11,
        0xd6b1046b0eb6b0d16b0b86b0a06b0876b06e6b0556b03d6b0246b00b6aff36af,
        0xdb6afc26afaa6af926af7a6af626af4a6af326af1a6af026aeeb6aed36aebb6a,
        0xea46ae8c6ae756ae5e6ae466ae2f6ae186ae016adea6add36adbc6ada66ad8f6,
        0xad786ad626ad4b6ad356ad1e6ad086acf26acdb6acc56acaf6ac996ac836ac6d,
        0x6ac586ac426ac2c6ac166ac016abeb6abd66abc06abab6ab966ab816ab6c6ab5,
        0x66ab416ab2d6ab186ab036aaee6aad96aac56aab06aa9c6aa876aa736aa5e6aa,
        0x4a6aa366aa226aa0e6a9fa6a9e66a9d26a9be6a9aa6a9966a9836a96f6a95b6a,
        0x9486a9356a9216a90e6a8fb6a8e76a8d46a8c16a8ae6a89b6a8886a8756a8636,
        0xa8506a83d6a82b6a8186a8066a7f36a7e16a7cf6a7bc6a7aa6a7986a7866a774,
        0x6a7626a7506a73e6a72c6a71b6a7096a6f76a6e66a6d46a6c36a6b16a6a06a68,
        0xf6a67d6a66c6a65b6a64a6a6396a6286a6176a6076a5f66a5e56a5d46a5c46a5,
        0xb36a5a36a5926a5826a5726a5616a5516a5416a5316a5216a5116a5016a4f16a,
        0x4e16a4d26a4c26a4b26a4a36a4936a4846a4746a4656a4556a4466a4376a4286,
        0xa4196a40a6a3fb6a3ec6a3dd6a3ce6a3bf6a3b16a3a26a3936a3856a3766a368,
        0x6a35a6a34b6a33d6a32f6a3216a3126a3046a2f66a2e86a2db6a2cd6a2bf6a2b,
        0x16a2a46a2966a2886a27b6a26d6a2606a2536a2456a2386a22b6a21e6a2116a2,
        0x046a1f76a1ea6a1dd6a1d06a1c36a1b76a1aa6a19e6a1916a1856a1786a16c6a,
        0x15f6a1536a1476a13b6a12f6a1236a1176a10b6a0ff6a0f36a0e76a0db6a0d06,
        0xa0c46a0b96a0ad6a0a26a0966a08b6a0806a0746a0696a05e6a0536a0486a03d,
        0x6a0326a0276a01c6a0126a00769ffc69ff269fe769fdd69fd269fc869fbd69fb,
        0x369fa969f9f69f9569f8b69f8169f7769f6d69f6369f5969f4f69f4669f3c69f,
        0x3269f2969f1f69f1669f0d69f0369efa69ef169ee869edf69ed669ecd69ec469,
        0xebb69eb269ea969ea069e9869e8f69e8769e7e69e7669e6d69e6569e5d69e546,
        0x9e4c69e4469e3c69e3469e2c69e2469e1c69e1569e0d69e0569dfd69df669dee,
        0x69de769ddf69dd869dd169dca69dc269dbb69db469dad69da669d9f69d9869d9,
        0x269d8b69d8469d7d69d7769d7069d6a69d6369d5d69d5769d5169d4a69d4469d,
        0x3e69d3869d3269d2c69d2669d2069d1b69d1569d0f69d0a69d0469cff69cf969,
        0xcf469cef69ce969ce469cdf69cda69cd569cd069ccb69cc669cc169cbd69cb86,
        0x9cb369caf69caa69ca669ca169c9d69c9969c9569c9069c8c69c8869c8469c80,
        0x69c7c69c7969c7569c7169c6d69c6a69c6669c6369c5f69c5c69c5969c5669c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2769c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1469c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 182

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
        checkHeight grid (reachTick 135 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 182 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 182 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 182 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 182 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 182 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 182 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P182
