import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867f1867c4867798671286690865f7865448647d863a3862b7861bb860b,
        0x485fa185e8485d5e85c3485b04859d28589c857648562c854f5853be85287851,
        0x538502184ef184dc484c9984b7284a4e8492e84811846f8845e2844d0843c184,
        0x2b6841af840ab83fab83eaf83db683cc083bce83adf839f38390b83826837438,
        0x366483588834af833d98330683235831678309c82fd382f0d82e4982d8882cca,
        0x82c0d82b5382a9b829e58293282881827d18272482679825cf8252882482823d,
        0xf8233d8229d821fe82161820c68202d81f9581eff81e6a81dd781d4581cb581c,
        0x2681b9981b0d81a82819f881970818ea81864817e08175d816db8165a815db81,
        0x55c814df81463813e88136e812f58127d81206811908111b810a78103480fc28,
        0x0f5180ee080e7180e0380d9580d2880cbc80c5180be780b7e80b1580aad80a46,
        0x809e08097a80915808b18084e807eb8078980728806c78066780608805aa8054,
        0xc804ee8049280436803da8038080325802cc802738021a801c38016b80115800,
        0xbe80069800147ffbf7ff6b7ff187fec57fe727fe207fdcf7fd7e7fd2d7fcdd7f,
        0xc8e7fc3f7fbf07fba27fb547fb077faba7fa6e7fa227f9d77f98c7f9417f8f77,
        0xf8ad7f8647f81b7f7d27f78a7f7427f6fb7f6b47f66d7f6277f5e17f59c7f556,
        0x7f5127f4cd7f4897f4467f4027f3bf7f37d7f33a7f2f87f2b77f2757f2347f1f,
        0x47f1b37f1737f1347f0f47f0b57f0767f0387effa7efbc7ef7e7ef417ef047ee,
        0xc87ee8b7ee4f7ee137edd87ed9c7ed617ed277ecec7ecb27ec787ec3e7ec057e,
        0xbcc7eb937eb5b7eb227eaea7eab27ea7b7ea437ea0c7e9d57e99f7e9687e9327,
        0xe8fc7e8c67e8917e85c7e8277e7f27e7bd7e7897e7557e7217e6ed7e6ba7e687,
        0x7e6547e6217e5ee7e5bc7e58a7e5587e5267e4f47e4c37e4927e4617e4307e40,
        0x07e3cf7e39f7e36f7e33f7e30f7e2e07e2b17e2827e2537e2247e1f67e1c77e1,
        0x997e16b7e13d7e1107e0e27e0b57e0887e05b7e02e7e0027dfd57dfa97df7d7d,
        0xf517df257defa7dece7dea37de787de4d7de227ddf87ddcd7dda37dd797dd4f7,
        0xdd257dcfb7dcd17dca87dc7f7dc567dc2d7dc047dbdb7dbb37db8a7db627db3a,
        0x7db127daea7dac27da9b7da737da4c7da257d9fe7d9d77d9b17d98a7d9637d93,
        0xd7d9177d8f17d8cb7d8a57d87f7d85a7d8357d80f7d7ea7d7c57d7a07d77b7d7,
        0x577d7327d70e7d6e97d6c57d6a17d67d7d6597d6367d6127d5ef7d5cb7d5a87d,
        0x5857d5627d53f7d51c7d4fa7d4d77d4b57d4927d4707d44e7d42c7d40a7d3e87,
        0xd3c77d3a57d3847d3627d3417d3207d2ff7d2de7d2bd7d29c7d27c7d25b7d23b,
        0x7d21a7d1fa7d1da7d1ba7d19a7d17a7d15b7d13b7d11c7d0fc7d0dd7d0be7d09,
        0xe7d07f7d0617d0427d0237d0047cfe67cfc77cfa97cf8b7cf6c7cf4e7cf307cf,
        0x127cef57ced77ceb97ce9c7ce7e7ce617ce447ce267ce097cdec7cdcf7cdb37c,
        0xd967cd797cd5d7cd407cd247cd077cceb7cccf7ccb37cc977cc7b7cc5f7cc437,
        0xcc287cc0c7cbf17cbd57cbba7cb9f7cb837cb687cb4d7cb327cb187cafd7cae2,
        0x7cac77caad7ca927ca787ca5e7ca437ca297ca0f7c9f57c9db7c9c17c9a87c98,
        0xe7c9747c95b7c9417c9287c90e7c8f57c8dc7c8c37c8aa7c8917c8787c85f7c8,
        0x467c82e7c8157c7fc7c7e47c7cc7c7b37c79b7c7837c76b7c7527c73a7c7237c,
        0x70b7c6f37c6db7c6c47c6ac7c6947c67d7c6667c64e7c6377c6207c6097c5f27,
        0xc5db7c5c47c5ad7c5967c57f7c5697c5527c53b7c5257c50f7c4f87c4e27c4cc,
        0x7c4b67c49f7c4897c4737c45d7c4487c4327c41c7c4067c3f17c3db7c3c67c3b,
        0x07c39b7c3867c3707c35b7c3467c3317c31c7c3077c2f27c2dd7c2c97c2b47c2,
        0x9f7c28b7c2767c2627c24d7c2397c2257c2107c1fc7c1e87c1d47c1c07c1ac7c,
        0x1987c1847c1707c15d7c1497c1357c1227c10e7c0fb7c0e77c0d47c0c17c0ad7,
        0xc09a7c0877c0747c0617c04e7c03b7c0287c0157c0037bff07bfdd7bfcb7bfb8,
        0x7bfa67bf937bf817bf6e7bf5c7bf4a7bf387bf257bf137bf017beef7bedd7bec,
        0xc7beba7bea87be967be857be737be617be507be3e7be2d7be1c7be0a7bdf97bd,
        0xe87bdd77bdc57bdb47bda37bd927bd817bd717bd607bd4f7bd3e7bd2e7bd1d7b,
        0xd0c7bcfc7bceb7bcdb7bcca7bcba7bcaa7bc9a7bc897bc797bc697bc597bc497,
        0xbc397bc297bc197bc097bbfa7bbea7bbda7bbca7bbbb7bbab7bb9c7bb8c7bb7d,
        0x7bb6e7bb5e7bb4f7bb407bb317bb217bb127bb037baf47bae57bad67bac87bab,
        0x97baaa7ba9b7ba8c7ba7e7ba6f7ba617ba527ba447ba357ba277ba197ba0a7b9,
        0xfc7b9ee7b9e07b9d27b9c37b9b57b9a77b9997b98c7b97e7b9707b9627b9547b,
        0x9477b9397b92b7b91e7b9107b9037b8f57b8e87b8db7b8cd7b8c07b8b37b8a67,
        0xb8997b88c7b87f7b8727b8657b8587b84b7b83e7b8317b8247b8187b80b7b7fe,
        0x7b7f27b7e57b7d97b7cc7b7c07b7b37b7a77b79b7b78e7b7827b7767b76a7b75,
        0xe7b7527b7467b73a7b72e7b7227b7167b70a7b6fe7b6f37b6e77b6db7b6d07b6,
        0xc47b6b97b6ad7b6a27b6967b68b7b6807b6747b6697b65e7b6537b6477b63c7b,
        0x6317b6267b61b7b6107b6057b5fb7b5f07b5e57b5da7b5d07b5c57b5ba7b5b07,
        0xb5a57b59b7b5907b5867b57b7b5717b5677b55c7b5527b5487b53e7b5347b52a,
        0x7b5207b5167b50c7b5027b4f87b4ee7b4e47b4da7b4d17b4c77b4bd7b4b47b4a,
        0xa7b4a17b4977b48e7b4847b47b7b4717b4687b45f7b4567b44c7b4437b43a7b4,
        0x317b4287b41f7b4167b40d7b4047b3fb7b3f37b3ea7b3e17b3d87b3d07b3c77b,
        0x3be7b3b67b3ad7b3a57b39d7b3947b38c7b3837b37b7b3737b36b7b3637b35a7,
        0xb3527b34a7b3427b33a7b3327b32a7b3227b31b7b3137b30b7b3037b2fc7b2f4,
        0x7b2ec7b2e57b2dd7b2d67b2ce7b2c77b2c07b2b87b2b17b2aa7b2a27b29b7b29,
        0x47b28d7b2867b27f7b2787b2717b26a7b2637b25c7b2557b24f7b2487b2417b2,
        0x3a7b2347b22d7b2277b2207b21a7b2137b20d7b2067b2007b1fa7b1f47b1ed7b,
        0x1e77b1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b77b1b17b1ac7b1a67b1a07,
        0xb19a7b1957b18f7b1897b1847b17e7b1797b1747b16e7b1697b1647b15e7b159,
        0x7b1547b14f7b14a7b1447b13f7b13a7b1357b1317b12c7b1277b1227b11d7b11,
        0x87b1147b10f7b10a7b1067b1017b0fd7b0f87b0f47b0f07b0eb7b0e77b0e37b0,
        0xde7b0da7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b27b0ae7b,
        0x0ab7b0a77b0a37b0a07b09c7b0997b0957b0927b08e7b08b7b0887b0847b0817,
        0xb07e7b07b7b0777b0747b0717b06e7b06b7b0687b0657b0637b0607b05d7b05a,
        0x7b0577b0557b0527b0507b04d7b04b7b0487b0467b0437b0417b03f7b03c7b03,
        0xa7b0387b0367b0347b0327b0307b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867f8867da8679e86746866d1866438659d864e08640f8632c86238861368602,
        0x985f1185df085cc885b9a85a6985935857fe856c68558f8545785320851eb850,
        0xb884f8784e5884d2d84c0484ade849bd8489e847838466b84557844478433a84,
        0x2318412c8402a83f2c83e3183d3a83c4683b5583a688397e83897837b4836d38,
        0x35f58351b834438336e8329c831cd831008303782f6f82eab82de882d2882c6b,
        0x82baf82af682a408298b828d9828288277a826ce826248257b824d5824308238,
        0xd822ec8224d821af821138207981fe181f4a81eb481e2081d8e81cfd81c6d81b,
        0xdf81b5281ac781a3d819b48192d818a7818228179e8171c8169a8161a8159b81,
        0x51d814a181425813aa81331812b881241811cb81155810e18106d80ffb80f898,
        0x0f1880ea880e3a80dcc80d5e80cf280c8780c1c80bb280b4980ae180a7980a13,
        0x809ad80947808e38087f8081c807ba80758806f78069780638805d98057b8051,
        0xd804c08046480408803ad80352802f98029f80247801ee8019780140800e9800,
        0x948003e7ffe97ff957ff417feee7fe9b7fe497fdf77fda67fd557fd057fcb57f,
        0xc667fc177fbc97fb7b7fb2e7fae17fa947fa487f9fc7f9b17f9667f91c7f8d27,
        0xf8887f83f7f7f67f7ae7f7667f71e7f6d77f6907f64a7f6047f5be7f5797f534,
        0x7f4ef7f4ab7f4677f4247f3e17f39e7f35b7f3197f2d77f2967f2557f2147f1d,
        0x37f1937f1537f1147f0d57f0967f0577f0197efdb7ef9d7ef607ef237eee67ee,
        0xa97ee6d7ee317edf57edba7ed7f7ed447ed097eccf7ec957ec5b7ec227ebe87e,
        0xbaf7eb777eb3e7eb067eace7ea967ea5f7ea287e9f17e9ba7e9837e94d7e9177,
        0xe8e17e8ac7e8767e8417e80c7e7d87e7a37e76f7e73b7e7077e6d47e6a07e66d,
        0x7e63a7e6087e5d57e5a37e5717e53f7e50d7e4dc7e4aa7e4797e4487e4187e3e,
        0x77e3b77e3877e3577e3277e2f87e2c87e2997e26a7e23c7e20d7e1de7e1b07e1,
        0x827e1547e1277e0f97e0cc7e09f7e0717e0457e0187dfeb7dfbf7df937df677d,
        0xf3b7df0f7dee47deb97de8d7de627de387de0d7dde27ddb87dd8e7dd637dd3a7,
        0xdd107dce67dcbd7dc937dc6a7dc417dc187dbef7dbc77db9e7db767db4e7db26,
        0x7dafe7dad67daaf7da877da607da397da127d9eb7d9c47d99d7d9777d9507d92,
        0xa7d9047d8de7d8b87d8927d86d7d8477d8227d7fd7d7d87d7b37d78e7d7697d7,
        0x447d7207d6fb7d6d77d6b37d68f7d66b7d6477d6247d6007d5dd7d5ba7d5967d,
        0x5737d5507d52e7d50b7d4e87d4c67d4a37d4817d45f7d43d7d41b7d3f97d3d77,
        0xd3b67d3947d3737d3527d3307d30f7d2ee7d2cd7d2ad7d28c7d26b7d24b7d22b,
        0x7d20a7d1ea7d1ca7d1aa7d18a7d16b7d14b7d12b7d10c7d0ec7d0cd7d0ae7d08,
        0xf7d0707d0517d0327d0147cff57cfd77cfb87cf9a7cf7c7cf5d7cf3f7cf217cf,
        0x047cee67cec87ceab7ce8d7ce707ce527ce357ce187cdfb7cdde7cdc17cda47c,
        0xd877cd6b7cd4e7cd327cd157ccf97ccdd7ccc17cca57cc897cc6d7cc517cc367,
        0xcc1a7cbfe7cbe37cbc87cbac7cb917cb767cb5b7cb407cb257cb0a7caef7cad5,
        0x7caba7caa07ca857ca6b7ca517ca367ca1c7ca027c9e87c9ce7c9b47c99b7c98,
        0x17c9677c94e7c9347c91b7c9027c8e97c8cf7c8b67c89d7c8847c86b7c8537c8,
        0x3a7c8217c8097c7f07c7d87c7bf7c7a77c78f7c7777c75f7c7467c72f7c7177c,
        0x6ff7c6e77c6cf7c6b87c6a07c6897c6717c65a7c6437c62b7c6147c5fd7c5e67,
        0xc5cf7c5b87c5a17c58b7c5747c55d7c5477c5307c51a7c5037c4ed7c4d77c4c1,
        0x7c4aa7c4947c47e7c4687c4537c43d7c4277c4117c3fc7c3e67c3d17c3bb7c3a,
        0x67c3907c37b7c3667c3517c33c7c3277c3127c2fd7c2e87c2d37c2be7c2aa7c2,
        0x957c2807c26c7c2577c2437c22f7c21a7c2067c1f27c1de7c1ca7c1b67c1a27c,
        0x18e7c17a7c1667c1537c13f7c12b7c1187c1047c0f17c0de7c0ca7c0b77c0a47,
        0xc0917c07d7c06a7c0577c0447c0327c01f7c00c7bff97bfe77bfd47bfc17bfaf,
        0x7bf9c7bf8a7bf787bf657bf537bf417bf2f7bf1c7bf0a7bef87bee67bed57bec,
        0x37beb17be9f7be8d7be7c7be6a7be597be477be367be247be137be027bdf07bd,
        0xdf7bdce7bdbd7bdac7bd9b7bd8a7bd797bd687bd577bd477bd367bd257bd157b,
        0xd047bcf47bce37bcd37bcc27bcb27bca27bc917bc817bc717bc617bc517bc417,
        0xbc317bc217bc117bc017bbf27bbe27bbd27bbc37bbb37bba47bb947bb857bb75,
        0x7bb667bb577bb477bb387bb297bb1a7bb0b7bafc7baed7bade7bacf7bac07bab,
        0x17baa37ba947ba857ba777ba687ba597ba4b7ba3c7ba2e7ba207ba117ba037b9,
        0xf57b9e77b9d97b9ca7b9bc7b9ae7b9a07b9937b9857b9777b9697b95b7b94e7b,
        0x9407b9327b9257b9177b90a7b8fc7b8ef7b8e17b8d47b8c77b8ba7b8ac7b89f7,
        0xb8927b8857b8787b86b7b85e7b8517b8447b8377b82b7b81e7b8117b8057b7f8,
        0x7b7eb7b7df7b7d27b7c67b7ba7b7ad7b7a17b7957b7887b77c7b7707b7647b75,
        0x87b74c7b7407b7347b7287b71c7b7107b7047b6f97b6ed7b6e17b6d67b6ca7b6,
        0xbe7b6b37b6a77b69c7b6917b6857b67a7b66f7b6637b6587b64d7b6427b6377b,
        0x62c7b6217b6167b60b7b6007b5f57b5ea7b5e07b5d57b5ca7b5c07b5b57b5aa7,
        0xb5a07b5957b58b7b5817b5767b56c7b5627b5577b54d7b5437b5397b52f7b525,
        0x7b51b7b5117b5077b4fd7b4f37b4e97b4df7b4d67b4cc7b4c27b4b97b4af7b4a,
        0x57b49c7b4927b4897b47f7b4767b46d7b4647b45a7b4517b4487b43f7b4367b4,
        0x2d7b4247b41b7b4127b4097b4007b3f77b3ee7b3e57b3dd7b3d47b3cb7b3c37b,
        0x3ba7b3b27b3a97b3a17b3987b3907b3887b37f7b3777b36f7b3677b35e7b3567,
        0xb34e7b3467b33e7b3367b32e7b3267b31f7b3177b30f7b3077b3007b2f87b2f0,
        0x7b2e97b2e17b2da7b2d27b2cb7b2c37b2bc7b2b57b2ad7b2a67b29f7b2987b29,
        0x17b2897b2827b27b7b2747b26d7b2677b2607b2597b2527b24b7b2457b23e7b2,
        0x377b2317b22a7b2237b21d7b2167b2107b20a7b2037b1fd7b1f77b1f17b1ea7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b47b1ae7b1a97b1a37b19d7,
        0xb1977b1927b18c7b1877b1817b17c7b1767b1717b16c7b1667b1617b15c7b156,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b1297b1247b1207b11b7b11,
        0x67b1117b10d7b1087b1047b0ff7b0fb7b0f67b0f27b0ed7b0e97b0e57b0e07b0,
        0xdc7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b47b0b07b0ad7b,
        0x0a97b0a57b0a27b09e7b09a7b0977b0937b0907b08d7b0897b0867b0837b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05c7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 250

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
        checkHeight grid (reachTick 204 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P250
