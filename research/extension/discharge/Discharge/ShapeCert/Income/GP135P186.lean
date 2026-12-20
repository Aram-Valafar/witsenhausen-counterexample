import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fb767eb767d0767ab7677b76742766ff766b27665b765fc765937652,
        0x3764aa7642a763a2763137627e761e2761417609a75fee75f3e75e8975dcf75d,
        0x1375c5375b9075aca75a01759367586a7579c756cc755fb75528754557538275,
        0x2ad751d9751047502e74f5974e8574db074cdb74c0774b3474a617498f748bd7,
        0x47ec7471d7464e74580744b3743e77431b7425274189740c173ffb73f3573e71,
        0x73dae73cec73c2c73b6d73aae739f2739367387c737c37370b736547359f734e,
        0xb7343873386732d57322673178730cb7302072f7572ecc72e2472d7d72cd772c,
        0x3372b8f72aed72a4c729ac7290d7286f727d2727367269c726027256a724d272,
        0x43c723a6723127227e721ec7215a720ca7203a71fab71f1d71e9171e0571d7a7,
        0x1cf071c6771bde71b5771ad071a4a719c671941718be7183c717ba71739716b9,
        0x7163a715bc7153e714c171445713ca7134f712d57125c711e37116b710f47107,
        0xe7100870f9370f1f70eab70e3870dc570d5470ce370c7270c0270b9370b2470a,
        0xb670a49709dc7097070904708997082f707c57075c706f37068b70623705bc70,
        0x555704ef7048a70425703c07035c702f97029670233701d1701707010f700ae7,
        0x004e6ffef6ff906ff316fed36fe756fe186fdbb6fd5f6fd036fca86fc4d6fbf2,
        0x6fb986fb3e6fae56fa8c6fa346f9dc6f9846f92d6f8d66f87f6f8296f7d46f77,
        0xe6f7296f6d56f6816f62d6f5d96f5866f5346f4e16f4906f43e6f3ed6f39c6f3,
        0x4b6f2fb6f2ab6f25c6f20d6f1be6f16f6f1216f0d36f0866f0396efec6ef9f6e,
        0xf536ef076eebc6ee716ee266eddb6ed916ed476ecfd6ecb36ec6a6ec216ebd96,
        0xeb906eb486eb016eab96ea726ea2b6e9e56e99e6e9586e9136e8cd6e8886e843,
        0x6e7fe6e7ba6e7766e7326e6ee6e6ab6e6686e6256e5e26e5a06e55e6e51c6e4d,
        0xa6e4996e4586e4176e3d66e3956e3556e3156e2d66e2966e2576e2186e1d96e1,
        0x9a6e15c6e11e6e0e06e0a26e0656e0276dfea6dfae6df716df356def86debc6d,
        0xe816de456de0a6ddcf6dd946dd596dd1e6dce46dcaa6dc706dc366dbfd6dbc36,
        0xdb8a6db516db196dae06daa86da6f6da376da006d9c86d9906d9596d9226d8eb,
        0x6d8b46d87e6d8486d8116d7db6d7a66d7706d73a6d7056d6d06d69b6d6666d63,
        0x26d5fd6d5c96d5956d5616d52d6d4fa6d4c66d4936d4606d42d6d3fa6d3c76d3,
        0x956d3636d3306d2fe6d2cd6d29b6d2696d2386d2076d1d66d1a56d1746d1436d,
        0x1136d0e36d0b26d0826d0536d0236cff36cfc46cf946cf656cf366cf076ced96,
        0xceaa6ce7c6ce4d6ce1f6cdf16cdc36cd966cd686cd3b6cd0d6cce06ccb36cc86,
        0x6cc596cc2d6cc006cbd46cba76cb7b6cb4f6cb236caf86cacc6caa16ca756ca4,
        0xa6ca1f6c9f46c9c96c99e6c9746c9496c91f6c8f56c8cb6c8a16c8776c84d6c8,
        0x236c7fa6c7d06c7a76c77e6c7556c72c6c7036c6db6c6b26c68a6c6616c6396c,
        0x6116c5e96c5c16c5996c5726c54a6c5236c4fb6c4d46c4ad6c4866c45f6c4386,
        0xc4126c3eb6c3c56c39e6c3786c3526c32c6c3066c2e06c2bb6c2956c2706c24a,
        0x6c2256c2006c1db6c1b66c1916c16c6c1476c1236c0fe6c0da6c0b66c0926c06,
        0xe6c04a6c0266c0026bfde6bfbb6bf976bf746bf516bf2e6bf0b6bee86bec56be,
        0xa26be7f6be5d6be3a6be186bdf56bdd36bdb16bd8f6bd6d6bd4b6bd2a6bd086b,
        0xce66bcc56bca36bc826bc616bc406bc1f6bbfe6bbdd6bbbc6bb9c6bb7b6bb5b6,
        0xbb3a6bb1a6bafa6bada6baba6ba9a6ba7a6ba5a6ba3a6ba1b6b9fb6b9dc6b9bc,
        0x6b99d6b97e6b95f6b9406b9216b9026b8e36b8c46b8a66b8876b8696b84b6b82,
        0xc6b80e6b7f06b7d26b7b46b7966b7786b75b6b73d6b71f6b7026b6e56b6c76b6,
        0xaa6b68d6b6706b6536b6366b6196b5fc6b5e06b5c36b5a76b58a6b56e6b5526b,
        0x5356b5196b4fd6b4e16b4c56b4aa6b48e6b4726b4566b43b6b4206b4046b3e96,
        0xb3ce6b3b26b3976b37c6b3616b3476b32c6b3116b2f66b2dc6b2c16b2a76b28d,
        0x6b2726b2586b23e6b2246b20a6b1f06b1d66b1bc6b1a36b1896b1706b1566b13,
        0xd6b1236b10a6b0f16b0d86b0bf6b0a66b08d6b0746b05b6b0426b02a6b0116af,
        0xf96afe06afc86afaf6af976af7f6af676af4f6af376af1f6af076aeef6aed86a,
        0xec06aea86ae916ae7a6ae626ae4b6ae346ae1c6ae056adee6add76adc06adaa6,
        0xad936ad7c6ad656ad4f6ad386ad226ad0b6acf56acdf6acc96acb26ac9c6ac86,
        0x6ac706ac5b6ac456ac2f6ac196ac046abee6abd96abc36abae6ab986ab836ab6,
        0xe6ab596ab446ab2f6ab1a6ab056aaf06aadb6aac76aab26aa9e6aa896aa756aa,
        0x606aa4c6aa386aa236aa0f6a9fb6a9e76a9d36a9bf6a9ac6a9986a9846a9706a,
        0x95d6a9496a9366a9226a90f6a8fc6a8e86a8d56a8c26a8af6a89c6a8896a8766,
        0xa8636a8516a83e6a82b6a8196a8066a7f46a7e16a7cf6a7bd6a7aa6a7986a786,
        0x6a7746a7626a7506a73e6a72c6a71b6a7096a6f76a6e66a6d46a6c36a6b16a6a,
        0x06a68f6a67d6a66c6a65b6a64a6a6396a6286a6176a6066a5f56a5e56a5d46a5,
        0xc36a5b36a5a26a5926a5816a5716a5616a5506a5406a5306a5206a5106a5006a,
        0x4f06a4e06a4d16a4c16a4b16a4a26a4926a4826a4736a4646a4546a4456a4366,
        0xa4276a4186a4086a3f96a3ea6a3dc6a3cd6a3be6a3af6a3a16a3926a3836a375,
        0x6a3666a3586a34a6a33b6a32d6a31f6a3116a3036a2f56a2e76a2d96a2cb6a2b,
        0xd6a2b06a2a26a2946a2876a2796a26c6a25e6a2516a2446a2366a2296a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c16a1b56a1a86a19c6a18f6a1826a1766a,
        0x16a6a15d6a1516a1456a1396a12d6a1206a1146a1096a0fd6a0f16a0e56a0d96,
        0xa0ce6a0c26a0b66a0ab6a09f6a0946a0896a07d6a0726a0676a05c6a0516a046,
        0x6a03b6a0306a0256a01a6a00f6a00469ffa69fef69fe569fda69fd069fc569fb,
        0xb69fb169fa669f9c69f9269f8869f7e69f7469f6a69f6069f5769f4d69f4369f,
        0x3a69f3069f2669f1d69f1469f0a69f0169ef869eee69ee569edc69ed369eca69,
        0xec169eb869eaf69ea769e9e69e9569e8d69e8469e7c69e7369e6b69e6369e5a6,
        0x9e5269e4a69e4269e3a69e3269e2a69e2269e1a69e1269e0a69e0369dfb69df4,
        0x69dec69de569ddd69dd669dcf69dc769dc069db969db269dab69da469d9d69d9,
        0x669d8f69d8969d8269d7b69d7569d6e69d6869d6169d5b69d5569d4e69d4869d,
        0x4269d3c69d3669d3069d2a69d2469d1e69d1969d1369d0d69d0869d0269cfd69,
        0xcf769cf269ced69ce769ce269cdd69cd869cd369cce69cc969cc469cc069cbb6,
        0x9cb669cb269cad69ca969ca469ca069c9b69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7369c7069c6c69c6869c6569c6169c5e69c5b69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fd767f3767dd767bd767937675f76720766d8766877662c765c87655b764e,
        0x77646a763e57635a762c87623076191760ed7604375f9575ee375e2c75d7175c,
        0xb275bf175b2c75a657599b758d075802757337566375591754be753eb7531775,
        0x2427516e7509874fc374eee74e1a74d4574c7174b9d74aca749f774925748547,
        0x4784746b5745e6745197444c74380742b6741ed741247405d73f9773ed373e0f,
        0x73d4d73c8c73bcc73b0d73a4f73993738d87381f73766736af735f9735447349,
        0x1733de7332d7327d731cf731217307572fca72f2072e7872dd072d2a72c8572b,
        0xe172b3e72a9c729fc7295c728be7282072784726e97264f725b67251e7248772,
        0x3f17235c722c872235721a3721127208271ff271f6471ed771e4b71dbf71d357,
        0x1cab71c2271b9a71b1371a8d71a0871983719007187d717fb7177a716f97167a,
        0x715fb7157d714ff71483714077138c71312712987121f711a771130710b97104,
        0x370fcd70f5970ee570e7170dfe70d8c70d1b70caa70c3a70bca70b5c70aed70a,
        0x8070a12709a67093a708cf70864707fa7079070727706bf70657705ef7058870,
        0x522704bc70457703f27038e7032a702c77026470202701a17013f700df7007e7,
        0x001f6ffbf6ff606ff026fea46fe476fdea6fd8d6fd316fcd56fc7a6fc1f6fbc5,
        0x6fb6b6fb126fab86fa606fa076f9b06f9586f9016f8aa6f8546f7fe6f7a96f75,
        0x46f6ff6f6ab6f6576f6036f5b06f55d6f50b6f4b86f4676f4156f3c46f3746f3,
        0x236f2d36f2846f2346f1e56f1976f1486f0fa6f0ad6f05f6f0126efc66ef796e,
        0xf2d6eee26ee966ee4b6ee006edb66ed6b6ed226ecd86ec8f6ec466ebfd6ebb56,
        0xeb6c6eb256eadd6ea966ea4f6ea086e9c26e97b6e9366e8f06e8ab6e8656e821,
        0x6e7dc6e7986e7546e7106e6cc6e6896e6466e6036e5c16e57f6e53d6e4fb6e4b,
        0x96e4786e4376e3f66e3b66e3756e3356e2f56e2b66e2766e2376e1f86e1ba6e1,
        0x7b6e13d6e0ff6e0c16e0836e0466e0096dfcc6df8f6df536df166deda6de9f6d,
        0xe636de276ddec6ddb16dd766dd3c6dd016dcc76dc8d6dc536dc196dbe06dba76,
        0xdb6e6db356dafc6dac46da8b6da536da1b6d9e46d9ac6d9756d93e6d9076d8d0,
        0x6d8996d8636d82c6d7f66d7c06d78b6d7556d7206d6eb6d6b66d6816d64c6d61,
        0x76d5e36d5af6d57b6d5476d5136d4e06d4ac6d4796d4466d4136d3e16d3ae6d3,
        0x7c6d3496d3176d2e56d2b46d2826d2516d21f6d1ee6d1bd6d18c6d15c6d12b6d,
        0x0fb6d0ca6d09a6d06a6d03b6d00b6cfdb6cfac6cf7d6cf4e6cf1f6cef06cec16,
        0xce936ce656ce366ce086cdda6cdad6cd7f6cd516cd246ccf76ccca6cc9d6cc70,
        0x6cc436cc166cbea6cbbe6cb916cb656cb396cb0e6cae26cab66ca8b6ca606ca3,
        0x46ca096c9de6c9b46c9896c95e6c9346c90a6c8e06c8b66c88c6c8626c8386c8,
        0x0f6c7e56c7bc6c7936c7696c7406c7186c6ef6c6c66c69e6c6756c64d6c6256c,
        0x5fd6c5d56c5ad6c5856c55e6c5366c50f6c4e86c4c16c4996c4736c44c6c4256,
        0xc3fe6c3d86c3b26c38b6c3656c33f6c3196c2f36c2cd6c2a86c2826c25d6c238,
        0x6c2126c1ed6c1c86c1a36c17e6c15a6c1356c1116c0ec6c0c86c0a46c0806c05,
        0xc6c0386c0146bff06bfcd6bfa96bf866bf626bf3f6bf1c6bef96bed66beb36be,
        0x916be6e6be4b6be296be076bde46bdc26bda06bd7e6bd5c6bd3a6bd196bcf76b,
        0xcd66bcb46bc936bc726bc506bc2f6bc0e6bbed6bbcd6bbac6bb8b6bb6b6bb4a6,
        0xbb2a6bb0a6baea6baca6baaa6ba8a6ba6a6ba4a6ba2a6ba0b6b9eb6b9cc6b9ad,
        0x6b98d6b96e6b94f6b9306b9116b8f26b8d46b8b56b8976b8786b85a6b83b6b81,
        0xd6b7ff6b7e16b7c36b7a56b7876b7696b74c6b72e6b7116b6f36b6d66b6b96b6,
        0x9c6b67e6b6616b6446b6286b60b6b5ee6b5d16b5b56b5986b57c6b5606b5436b,
        0x5276b50b6b4ef6b4d36b4b76b49c6b4806b4646b4496b42d6b4126b3f66b3db6,
        0xb3c06b3a56b38a6b36f6b3546b3396b31e6b3046b2e96b2cf6b2b46b29a6b27f,
        0x6b2656b24b6b2316b2176b1fd6b1e36b1c96b1b06b1966b17c6b1636b1496b13,
        0x06b1176b0fd6b0e46b0cb6b0b26b0996b0806b0676b04f6b0366b01d6b0056af,
        0xec6afd46afbc6afa36af8b6af736af5b6af436af2b6af136aefb6aee46aecc6a,
        0xeb46ae9d6ae856ae6e6ae566ae3f6ae286ae116adfa6ade36adcc6adb56ad9e6,
        0xad876ad716ad5a6ad446ad2d6ad176ad006acea6acd46acbe6aca76ac916ac7b,
        0x6ac666ac506ac3a6ac246ac0e6abf96abe36abce6abb86aba36ab8e6ab796ab6,
        0x36ab4e6ab396ab246ab0f6aafb6aae66aad16aabc6aaa86aa936aa7f6aa6a6aa,
        0x566aa426aa2e6aa196aa056a9f16a9dd6a9c96a9b56a9a26a98e6a97a6a9676a,
        0x9536a93f6a92c6a9196a9056a8f26a8df6a8cc6a8b96a8a66a8936a8806a86d6,
        0xa85a6a8476a8356a8226a80f6a7fd6a7eb6a7d86a7c66a7b46a7a16a78f6a77d,
        0x6a76b6a7596a7476a7356a7236a7126a7006a6ee6a6dd6a6cb6a6ba6a6a96a69,
        0x76a6866a6756a6636a6526a6416a6306a61f6a60f6a5fe6a5ed6a5dc6a5cc6a5,
        0xbb6a5aa6a59a6a5896a5796a5696a5596a5486a5386a5286a5186a5086a4f86a,
        0x4e86a4d86a4c96a4b96a4a96a49a6a48a6a47b6a46b6a45c6a44d6a43d6a42e6,
        0xa41f6a4106a4016a3f26a3e36a3d46a3c56a3b76a3a86a3996a38b6a37c6a36e,
        0x6a35f6a3516a3436a3346a3266a3186a30a6a2fc6a2ee6a2e06a2d26a2c46a2b,
        0x66a2a96a29b6a28d6a2806a2726a2656a2586a24a6a23d6a2306a2236a2156a2,
        0x086a1fb6a1ee6a1e16a1d56a1c86a1bb6a1ae6a1a26a1956a1896a17c6a1706a,
        0x1636a1576a14b6a13f6a1336a1266a11a6a10e6a1036a0f76a0eb6a0df6a0d36,
        0xa0c86a0bc6a0b16a0a56a09a6a08e6a0836a0786a06c6a0616a0566a04b6a040,
        0x6a0356a02a6a01f6a0156a00a69fff69ff569fea69fdf69fd569fcb69fc069fb,
        0x669fac69fa169f9769f8d69f8369f7969f6f69f6569f5c69f5269f4869f3e69f,
        0x3569f2b69f2269f1869f0f69f0669efc69ef369eea69ee169ed869ecf69ec669,
        0xebd69eb469eab69ea269e9a69e9169e8869e8069e7769e6f69e6769e5e69e566,
        0x9e4e69e4669e3e69e3669e2e69e2669e1e69e1669e0e69e0769dff69df769df0,
        0x69de869de169dd969dd269dcb69dc469dbd69db569dae69da769da069d9a69d9,
        0x369d8c69d8569d7f69d7869d7169d6b69d6469d5e69d5869d5169d4b69d4569d,
        0x3f69d3969d3369d2d69d2769d2169d1b69d1669d1069d0b69d0569cff69cfa69,
        0xcf569cef69cea69ce569ce069cdb69cd669cd169ccc69cc769cc269cbd69cb96,
        0x9cb469caf69cab69ca669ca269c9e69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7169c6e69c6a69c6769c6369c6069c5c69c5969c5669c5,
        0x369c4f69c4c69c4969c4669c4469c4169c3e69c3b69c3969c3669c3369c3169c,
        0x2e69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 186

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
        checkHeight grid (reachTick 135 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 186 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 186 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 186 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 186 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 186 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 186 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P186
