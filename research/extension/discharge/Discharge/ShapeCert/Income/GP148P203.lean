import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abf47abcf7ab917ab3c7aad07aa507a9b97a9107a8557a7887a6ab7a5c,
        0x17a4ca7a3c87a2ba7a1a57a08879f6579e3c79d0e79bdd79aaa799747983c797,
        0x03795ca794917935979221790ea78fb578e8278d5178c2278af5789ca788a378,
        0x77d7865b7853b7841e78304781ed780d877fc777eb877dac77ca377b9e77a9a7,
        0x799a7789c777a2776aa775b5774c2773d2772e5771fb771137702d76f4a76e69,
        0x76d8b76caf76bd676aff76a297695776886767b8766eb766217655976493763c,
        0xe7630c7624c7618d760d07601675f5d75ea575df075d3c75c8a75bd975b2a75a,
        0x7d759d1759277587e757d7757317568c755e975548754a8754097536c752cf75,
        0x2357519b751037506c74fd674f4174eae74e1b74d8a74cfa74c6b74bdd74b517,
        0x4ac574a3b749b174928748a17481a74795747107468d7460a745887450774488,
        0x744097438a7430d74291742157419b74121740a87402f73fb873f4173ecb73e5,
        0x673de273d6e73cfb73c8973c1873ba773b3773ac873a59739eb7397e73911738,
        0xa57383a737cf73765736fc736937362b735c47355d734f6734917342b733c773,
        0x363732ff7329d7323a731d87317773117730b67305772ff872f9972f3b72edd7,
        0x2e8072e2372dc772d6c72d1172cb672c5c72c0272ba972b5072af772aa072a48,
        0x729f17299a72944728ee7289972844727f07279c72748726f5726a272650725f,
        0xe725ac7255b7250a724b97246972419723ca7237b7232c722de7229072242721,
        0xf5721a87215c72110720c4720787202d71fe271f9871f4e71f0471eba71e7171,
        0xe2871de071d9871d5071d0871cc171c7a71c3371bed71ba771b6171b1b71ad67,
        0x1a9171a4c71a08719c4719807193d718f9718b67187471831717ef717ad7176b,
        0x7172a716e9716a87166871627715e7715a77156871528714e9714aa7146c7142,
        0xd713ef713b17137471336712f9712bc712807124371207711cb7118f71153711,
        0x18710dd710a2710677102d70ff370fb870f7f70f4570f0c70ed270e9970e6170,
        0xe2870df070db770d7f70d4870d1070cd970ca170c6a70c3470bfd70bc770b907,
        0x0b5a70b2570aef70ab970a8470a4f70a1a709e5709b17097c7094870914708e0,
        0x708ad708797084670813707e0707ad7077a7074870716706e4706b2706807064,
        0xe7061d705eb705ba705897055970528704f7704c770497704677043770407703,
        0xd8703a8703797034a7031b702ec702be7028f702617023370205701d7701a970,
        0x17b7014e70121700f3700c6700997006d70040700146ffe76ffbb6ff8f6ff636,
        0xff376ff0c6fee06feb56fe8a6fe5e6fe336fe096fdde6fdb36fd896fd5e6fd34,
        0x6fd0a6fce06fcb66fc8d6fc636fc3a6fc106fbe76fbbe6fb956fb6c6fb446fb1,
        0xb6faf36faca6faa26fa7a6fa526fa2a6fa026f9db6f9b36f98c6f9656f93e6f9,
        0x176f8f06f8c96f8a26f87c6f8556f82f6f8086f7e26f7bc6f7966f7716f74b6f,
        0x7256f7006f6da6f6b56f6906f66b6f6466f6216f5fd6f5d86f5b36f58f6f56b6,
        0xf5476f5226f4fe6f4db6f4b76f4936f4706f44c6f4296f4056f3e26f3bf6f39c,
        0x6f3796f3566f3346f3116f2ef6f2cc6f2aa6f2886f2666f2446f2226f2006f1d,
        0xe6f1bd6f19b6f17a6f1586f1376f1166f0f56f0d46f0b36f0926f0726f0516f0,
        0x316f0106eff06efd06efaf6ef8f6ef6f6ef506ef306ef106eef06eed16eeb16e,
        0xe926ee736ee546ee356ee166edf76edd86edb96ed9a6ed7c6ed5d6ed3f6ed216,
        0xed026ece46ecc66eca86ec8a6ec6c6ec4f6ec316ec136ebf66ebd96ebbb6eb9e,
        0x6eb816eb646eb476eb2a6eb0d6eaf06ead36eab76ea9a6ea7e6ea616ea456ea2,
        0x96ea0d6e9f16e9d56e9b96e99d6e9816e9656e94a6e92e6e9136e8f76e8dc6e8,
        0xc16e8a66e88b6e8706e8556e83a6e81f6e8046e7ea6e7cf6e7b46e79a6e7806e,
        0x7656e74b6e7316e7176e6fd6e6e36e6c96e6af6e6966e67c6e6636e6496e6306,
        0xe6166e5fd6e5e46e5cb6e5b26e5996e5806e5676e54e6e5356e51d6e5046e4eb,
        0x6e4d36e4bb6e4a26e48a6e4726e45a6e4426e42a6e4126e3fa6e3e26e3ca6e3b,
        0x36e39b6e3846e36c6e3556e33d6e3266e30f6e2f86e2e16e2ca6e2b36e29c6e2,
        0x856e26f6e2586e2416e22b6e2146e1fe6e1e76e1d16e1bb6e1a56e18f6e1796e,
        0x1636e14d6e1376e1216e10b6e0f66e0e06e0ca6e0b56e0a06e08a6e0756e0606,
        0xe04a6e0356e0206e00b6dff66dfe26dfcd6dfb86dfa36df8f6df7a6df666df51,
        0x6df3d6df286df146df006deec6ded86dec46deb06de9c6de886de746de606de4,
        0xd6de396de256de126ddff6ddeb6ddd86ddc56ddb16dd9e6dd8b6dd786dd656dd,
        0x526dd3f6dd2c6dd1a6dd076dcf46dce26dccf6dcbd6dcaa6dc986dc866dc736d,
        0xc616dc4f6dc3d6dc2b6dc196dc076dbf56dbe36dbd26dbc06dbae6db9d6db8b6,
        0xdb7a6db686db576db466db346db236db126db016daf06dadf6dace6dabd6daac,
        0x6da9c6da8b6da7a6da6a6da596da496da386da286da186da076d9f76d9e76d9d,
        0x76d9c76d9b76d9a76d9976d9876d9776d9686d9586d9486d9396d9296d91a6d9,
        0x0a6d8fb6d8ec6d8dc6d8cd6d8be6d8af6d8a06d8916d8826d8736d8646d8556d,
        0x8476d8386d8296d81b6d80c6d7fe6d7ef6d7e16d7d36d7c46d7b66d7a86d79a6,
        0xd78c6d77e6d7706d7626d7546d7466d7386d72b6d71d6d70f6d7026d6f46d6e7,
        0x6d6da6d6cc6d6bf6d6b26d6a56d6976d68a6d67d6d6706d6636d6566d64a6d63,
        0xd6d6306d6236d6176d60a6d5fe6d5f16d5e56d5d86d5cc6d5c06d5b46d5a76d5,
        0x9b6d58f6d5836d5776d56b6d55f6d5546d5486d53c6d5306d5256d5196d50e6d,
        0x5026d4f76d4eb6d4e06d4d56d4ca6d4be6d4b36d4a86d49d6d4926d4876d47d6,
        0xd4726d4676d45c6d4526d4476d43c6d4326d4276d41d6d4136d4086d3fe6d3f4,
        0x6d3ea6d3e06d3d56d3cb6d3c16d3b86d3ae6d3a46d39a6d3906d3876d37d6d37,
        0x46d36a6d3616d3576d34e6d3446d33b6d3326d3296d3206d3176d30e6d3056d2,
        0xfc6d2f36d2ea6d2e16d2d96d2d06d2c76d2bf6d2b66d2ae6d2a56d29d6d2956d,
        0x28c6d2846d27c6d2746d26c6d2646d25c6d2546d24c6d2446d23c6d2356d22d6,
        0xd2256d21e6d2166d20f6d2076d2006d1f96d1f26d1ea6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1b96d1b36d1ac6d1a56d19e6d1986d1916d18b6d1846d17e6d17,
        0x86d1716d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d12f6d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cc6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a86d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07c6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03b6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abfa7abe17abb07ab677ab067aa907aa047a9647a8b27a7ed7a7187a6357a54,
        0x57a4487a3407a22f7a11679ff679ed079da479c7479b4279a0d798d67979e796,
        0x657952c793f3792bb791847904e78f1a78de878cb878b8a78a5e789357880f78,
        0x6eb785ca784ab7839078277781617804e77f3e77e3177d2777c1f77b1b77a197,
        0x791a7781e777257762f7753b7744a7735b7726f771867709f76fbb76ed976dfa,
        0x76d1d76c4276b6976a93769bf768ee7681e7675176686765bc764f5764307636,
        0xd762ab761ec7612e7607375fb975f0075e4a75d9575ce275c3175b8175ad375a,
        0x267597b758d27582a75783756de7563b75598754f875458753ba7531d7528275,
        0x1e77514f750b77502074f8b74ef774e6474dd374d4274cb274c2474b9774b0b7,
        0x4a80749f57496c748e47485d747d774752746ce7464b745c974548744c774448,
        0x743c97434c742cf74253741d87415d740e47406b73ff373f7c73f0673e9173e1,
        0xc73da873d3573cc273c5073bdf73b6f73aff73a9073a22739b473947738db738,
        0x70738057379a73731736c87365f735f77359073529734c37345e733f97339573,
        0x331732ce7326b73209731a873147730e6730867302772fc872f6a72f0c72eaf7,
        0x2e5272df572d9972d3e72ce372c8972c2f72bd572b7c72b2472acb72a7472a1c,
        0x729c67296f72919728c47286f7281a727c6727727271e726cb7267972626725d,
        0x57258372532724e17249172441723f2723a27235372305722b7722697221c721,
        0xcf7218272136720ea7209e720537200871fbd71f7371f2971edf71e9671e4d71,
        0xe0471dbc71d7471d2c71ce471c9d71c5671c1071bca71b8471b3e71af971ab37,
        0x1a6f71a2a719e6719a27195e7191b718d8718957185271810717ce7178c7174b,
        0x71709716c8716887164771607715c7715877154871509714ca7148b7144d7140,
        0xe713d0713937135571318712db7129e7126171225711e9711ad7117171136710,
        0xfa710bf710857104a7101070fd570f9c70f6270f2870eef70eb670e7d70e4470,
        0xe0c70dd370d9b70d6370d2c70cf470cbd70c8670c4f70c1870be270bac70b757,
        0x0b3f70b0a70ad470a9f70a6a70a3570a00709cb70997709627092e708fa708c7,
        0x70893708607082c707f9707c670794707617072f706fd706cb70699706677063,
        0x570604705d3705a2705717054070510704df704af7047f7044f7041f703f0703,
        0xc070391703627033370304702d5702a6702787024a7021c701ee701c07019270,
        0x165701377010a700dd700b070083700567002a6fffd6ffd16ffa56ff796ff4d6,
        0xff216fef66feca6fe9f6fe746fe496fe1e6fdf36fdc96fd9e6fd746fd496fd1f,
        0x6fcf56fccb6fca26fc786fc4e6fc256fbfc6fbd36fbaa6fb816fb586fb2f6fb0,
        0x76fadf6fab66fa8e6fa666fa3e6fa166f9ef6f9c76f9a06f9786f9516f92a6f9,
        0x036f8dc6f8b56f88f6f8686f8426f81c6f7f56f7cf6f7a96f7836f75e6f7386f,
        0x7136f6ed6f6c86f6a36f67e6f6596f6346f60f6f5ea6f5c66f5a16f57d6f5596,
        0xf5346f5106f4ec6f4c96f4a56f4816f45e6f43a6f4176f3f46f3d16f3ae6f38b,
        0x6f3686f3456f3236f3006f2de6f2bb6f2996f2776f2556f2336f2116f1ef6f1c,
        0xe6f1ac6f18a6f1696f1486f1276f1066f0e56f0c46f0a36f0826f0616f0416f0,
        0x206f0006efe06efc06ef9f6ef7f6ef5f6ef406ef206ef006eee16eec16eea26e,
        0xe826ee636ee446ee256ee066ede76edc86edaa6ed8b6ed6d6ed4e6ed306ed116,
        0xecf36ecd56ecb76ec996ec7b6ec5e6ec406ec226ec056ebe76ebca6ebad6eb8f,
        0x6eb726eb556eb386eb1b6eafe6eae26eac56eaa86ea8c6ea706ea536ea376ea1,
        0xb6e9ff6e9e36e9c76e9ab6e98f6e9736e9586e93c6e9206e9056e8ea6e8ce6e8,
        0xb36e8986e87d6e8626e8476e82c6e8126e7f76e7dc6e7c26e7a76e78d6e7736e,
        0x7586e73e6e7246e70a6e6f06e6d66e6bc6e6a36e6896e66f6e6566e63c6e6236,
        0xe60a6e5f06e5d76e5be6e5a56e58c6e5736e55a6e5426e5296e5106e4f86e4df,
        0x6e4c76e4ae6e4966e47e6e4666e44e6e4366e41e6e4066e3ee6e3d66e3bf6e3a,
        0x76e38f6e3786e3606e3496e3326e31b6e3036e2ec6e2d56e2be6e2a76e2916e2,
        0x7a6e2636e24d6e2366e21f6e2096e1f36e1dc6e1c66e1b06e19a6e1846e16e6e,
        0x1586e1426e12c6e1166e1006e0eb6e0d56e0c06e0aa6e0956e0806e06a6e0556,
        0xe0406e02b6e0166e0016dfec6dfd76dfc26dfae6df996df846df706df5b6df47,
        0x6df336df1e6df0a6def66dee26dece6deba6dea66de926de7e6de6a6de576de4,
        0x36de2f6de1c6de086ddf56dde16ddce6ddbb6dda86dd956dd826dd6f6dd5c6dd,
        0x496dd366dd236dd106dcfe6dceb6dcd86dcc66dcb36dca16dc8f6dc7c6dc6a6d,
        0xc586dc466dc346dc226dc106dbfe6dbec6dbdb6dbc96dbb76dba66db946db826,
        0xdb716db606db4e6db3d6db2c6db1b6db0a6daf86dae76dad76dac66dab56daa4,
        0x6da936da836da726da616da516da406da306da206da0f6d9ff6d9ef6d9df6d9c,
        0xf6d9bf6d9af6d99f6d98f6d97f6d96f6d9606d9506d9406d9316d9216d9126d9,
        0x036d8f36d8e46d8d56d8c56d8b66d8a76d8986d8896d87a6d86b6d85d6d84e6d,
        0x83f6d8316d8226d8136d8056d7f66d7e86d7da6d7cb6d7bd6d7af6d7a16d7936,
        0xd7856d7776d7696d75b6d74d6d73f6d7326d7246d7166d7096d6fb6d6ee6d6e0,
        0x6d6d36d6c66d6b86d6ab6d69e6d6916d6846d6776d66a6d65d6d6506d6436d63,
        0x66d62a6d61d6d6106d6046d5f76d5eb6d5df6d5d26d5c66d5ba6d5ad6d5a16d5,
        0x956d5896d57d6d5716d5656d5596d54e6d5426d5366d52b6d51f6d5136d5086d,
        0x4fd6d4f16d4e66d4da6d4cf6d4c46d4b96d4ae6d4a36d4986d48d6d4826d4776,
        0xd46c6d4626d4576d44c6d4426d4376d42d6d4226d4186d40d6d4036d3f96d3ef,
        0x6d3e56d3da6d3d06d3c66d3bc6d3b36d3a96d39f6d3956d38c6d3826d3786d36,
        0xf6d3656d35c6d3526d3496d3406d3376d32d6d3246d31b6d3126d3096d3006d2,
        0xf76d2ee6d2e66d2dd6d2d46d2cc6d2c36d2ba6d2b26d2a96d2a16d2996d2906d,
        0x2886d2806d2786d2706d2686d2606d2586d2506d2486d2406d2396d2316d2296,
        0xd2226d21a6d2136d20b6d2046d1fc6d1f56d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1af6d1a86d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x46d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1326d12d6d1,
        0x276d1216d11c6d1166d1116d10c6d1066d1016d0fc6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d46d0cf6d0ca6d0c56d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05c6d0586d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 203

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
        checkHeight grid (reachTick 148 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 203 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 203 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 203 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 203 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 203 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 203 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P203
