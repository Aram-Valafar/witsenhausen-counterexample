import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ffb78feb78fd278fae78f8078f4978f0878ebe78e6b78e0f78daa78d3,
        0xe78cca78c4e78bcb78b4278ab278a1d78982788e17883c78793786e578633785,
        0x7e784c67840b7834d7828d781cb781077804177f7a77eb277de977d1f77c5477,
        0xb8977abe779f2779267785b7778f776c4775f97752f774657739c772d37720b7,
        0x71447707e76fb976ef476e3176d6f76cad76bed76b2e76a70769b3768f77683c,
        0x76783766cb766137655e764a9763f57634376292761e2761337608675fda75f2,
        0xf75e8575ddc75d3575c8e75be975b4575aa275a0175960758c17582275785756,
        0xe97564e755b57551c75484753ed75358752c3752307519e7510c7507c74fec74,
        0xf5e74ed074e4474db874d2d74ca474c1b74b9374b0c74a8674a017497d748f97,
        0x4877747f574774746f474675745f774579744fc74481744057438b7431174298,
        0x74220741a974132740bc7404773fd373f5f73eec73e7973e0873d9773d2673cb,
        0x773c4873bd973b6b73afe73a9273a26739bb73950738e67387d73814737ac737,
        0x44736dd7367673610735ab73546734e27347e7341b733b873356732f47329373,
        0x233731d37317373114730b67305772ffa72f9d72f4072ee472e8872e2d72dd27,
        0x2d7872d1e72cc572c6c72c1372bbb72b6372b0c72ab572a5f72a09729b47295e,
        0x7290a728b5728617280e727bb7276872716726c47267272621725d07257f7252,
        0xf724e07249072441723f3723a47235672309722bc7226f72222721d67218a721,
        0x3e720f3720a87205e7201371fc971f8071f3671eed71ea571e5c71e1471dcd71,
        0xd8571d3e71cf771cb071c6a71c2471bdf71b9971b5471b0f71acb71a8671a427,
        0x19fe719bb7197871935718f2718b07186e7182c717ea717a97176871727716e6,
        0x716a67166671626715e7715a77156871529714eb714ac7146e71430713f2713b,
        0x5713787133b712fe712c271285712497120d711d2711967115b71120710e5710,
        0xab710707103670ffc70fc370f8970f5070f1770ede70ea570e6d70e3470dfc70,
        0xdc570d8d70d5570d1e70ce770cb070c7970c4370c0c70bd670ba070b6b70b357,
        0x0b0070aca70a9570a6070a2c709f7709c37098f7095b70927708f3708c07088d,
        0x7085a70827707f4707c17078f7075d7072b706f9706c77069570664706337060,
        0x1705d0705a07056f7053f7050e704de704ae7047e7044f7041f703f0703c0703,
        0x91703627033470305702d6702a87027a7024c7021e701f0701c2701957016870,
        0x13a7010d700e0700b4700877005b7002e700026ffd66ffaa6ff7e6ff526ff276,
        0xfefb6fed06fea56fe7a6fe4f6fe246fdfa6fdcf6fda56fd7b6fd506fd266fcfd,
        0x6fcd36fca96fc806fc566fc2d6fc046fbdb6fbb26fb896fb616fb386fb106fae,
        0x86fac06fa986fa706fa486fa206f9f96f9d16f9aa6f9836f95c6f9356f90e6f8,
        0xe76f8c06f89a6f8736f84d6f8276f8016f7db6f7b56f78f6f7696f7446f71f6f,
        0x6f96f6d46f6af6f68a6f6656f6406f61c6f5f76f5d26f5ae6f58a6f5666f5426,
        0xf51e6f4fa6f4d66f4b26f48f6f46b6f4486f4256f4026f3df6f3bc6f3996f376,
        0x6f3536f3316f30e6f2ec6f2ca6f2a86f2856f2636f2426f2206f1fe6f1dc6f1b,
        0xb6f19a6f1786f1576f1366f1156f0f46f0d36f0b26f0926f0716f0506f0306f0,
        0x106efef6efcf6efaf6ef8f6ef6f6ef506ef306ef106eef16eed16eeb26ee936e,
        0xe746ee556ee366ee176edf86edd96edba6ed9c6ed7d6ed5f6ed416ed226ed046,
        0xece66ecc86ecaa6ec8c6ec6f6ec516ec336ec166ebf86ebdb6ebbe6eba16eb83,
        0x6eb666eb496eb2d6eb106eaf36ead66eaba6ea9d6ea816ea656ea486ea2c6ea1,
        0x06e9f46e9d86e9bc6e9a16e9856e9696e94e6e9326e9176e8fb6e8e06e8c56e8,
        0xaa6e88f6e8746e8596e83e6e8236e8096e7ee6e7d46e7b96e79f6e7856e76a6e,
        0x7506e7366e71c6e7026e6e86e6ce6e6b56e69b6e6826e6686e64f6e6356e61c6,
        0xe6036e5e96e5d06e5b76e59e6e5856e56d6e5546e53b6e5236e50a6e4f26e4d9,
        0x6e4c16e4a86e4906e4786e4606e4486e4306e4186e4006e3e96e3d16e3b96e3a,
        0x26e38a6e3736e35b6e3446e32d6e3166e2ff6e2e86e2d16e2ba6e2a36e28c6e2,
        0x756e25f6e2486e2326e21b6e2056e1ef6e1d86e1c26e1ac6e1966e1806e16a6e,
        0x1546e13e6e1286e1136e0fd6e0e76e0d26e0bc6e0a76e0926e07c6e0676e0526,
        0xe03d6e0286e0136dffe6dfe96dfd46dfc06dfab6df966df826df6d6df596df45,
        0x6df306df1c6df086def46dee06decc6deb86dea46de906de7c6de686de556de4,
        0x16de2e6de1a6de076ddf36dde06ddcd6ddb96dda66dd936dd806dd6d6dd5a6dd,
        0x476dd356dd226dd0f6dcfd6dcea6dcd76dcc56dcb36dca06dc8e6dc7c6dc6a6d,
        0xc576dc456dc336dc216dc0f6dbfe6dbec6dbda6dbc86dbb76dba56db946db826,
        0xdb716db5f6db4e6db3d6db2c6db1b6db0a6daf86dae86dad76dac66dab56daa4,
        0x6da936da836da726da626da516da416da306da206da106da006d9ef6d9df6d9c,
        0xf6d9bf6d9af6d99f6d9906d9806d9706d9606d9516d9416d9326d9226d9136d9,
        0x036d8f46d8e56d8d66d8c66d8b76d8a86d8996d88a6d87b6d86d6d85e6d84f6d,
        0x8406d8326d8236d8156d8066d7f86d7e96d7db6d7cd6d7be6d7b06d7a26d7946,
        0xd7866d7786d76a6d75c6d74f6d7416d7336d7256d7186d70a6d6fd6d6ef6d6e2,
        0x6d6d56d6c76d6ba6d6ad6d6a06d6936d6856d6786d66c6d65f6d6526d6456d63,
        0x86d62c6d61f6d6126d6066d5f96d5ed6d5e06d5d46d5c86d5bc6d5af6d5a36d5,
        0x976d58b6d57f6d5736d5676d55c6d5506d5446d5386d52d6d5216d5166d50a6d,
        0x4ff6d4f36d4e86d4dd6d4d16d4c66d4bb6d4b06d4a56d49a6d48f6d4846d4796,
        0xd46f6d4646d4596d44e6d4446d4396d42f6d4246d41a6d4106d4056d3fb6d3f1,
        0x6d3e76d3dd6d3d36d3c96d3bf6d3b56d3ab6d3a16d3986d38e6d3846d37b6d37,
        0x16d3686d35e6d3556d34b6d3426d3396d3306d3276d31d6d3146d30b6d3026d2,
        0xfa6d2f16d2e86d2df6d2d76d2ce6d2c56d2bd6d2b46d2ac6d2a36d29b6d2936d,
        0x28b6d2826d27a6d2726d26a6d2626d25a6d2526d24a6d2436d23b6d2336d22c6,
        0xd2246d21c6d2156d20d6d2066d1ff6d1f76d1f06d1e96d1e26d1db6d1d46d1cd,
        0x6d1c66d1bf6d1b86d1b16d1ab6d1a46d19d6d1976d1906d18a6d1836d17d6d17,
        0x76d1706d16a6d1646d15e6d1586d1526d14c6d1466d1406d13a6d1346d12f6d1,
        0x296d1236d11e6d1186d1136d10d6d1086d1036d0fe6d0f86d0f36d0ee6d0e96d,
        0x0e46d0df6d0da6d0d56d0d16d0cc6d0c76d0c36d0be6d0ba6d0b56d0b16d0ac6,
        0xd0a86d0a46d0a06d09b6d0976d0936d08f6d08b6d0876d0846d0806d07c6d078,
        0x6d0756d0716d06e6d06a6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffd78ff378fdf78fc078f9778f6578f2978ee378e9478e3d78ddc78d7478d0,
        0x478c8c78c0c78b8678afa78a67789cf789317888e787e77873c7868c785d8785,
        0x2278468783ac782ed7822b78168780a377fdd77f1677e4d77d8377cb977bee77,
        0xb2377a577798c778c0777f4777297765e77593774c977400773377726f771a77,
        0x70e17701b76f5676e9276dcf76d0d76c4d76b8d76ace76a117695476899767df,
        0x767267666f765b8765037644f7639c762ea762397618a760dc7602f75f8475ed,
        0x975e3075d8875ce175c3b75b9775af375a51759b07591075871757d475737756,
        0x9c7560175568754d075439753a27530d75279751e675155750c47503474fa574,
        0xf1774e8a74dfe74d7374ce874c5f74bd774b5074ac974a43749bf7493b748b87,
        0x4836747b574734746b574636745b87453b744be74443743c87434e742d57425c,
        0x741e47416d740f7740827400d73f9973f2573eb273e4073dcf73d5e73cee73c7,
        0xf73c1073ba273b3573ac873a5c739f0739857391b738b173848737e073778737,
        0x10736a973643735de7357873514734b07344c733e97338773325732c47326373,
        0x203731a373144730e5730867302972fcb72f6e72f1272eb672e5b72e0072da57,
        0x2d4b72cf172c9872c3f72be772b8f72b3872ae172a8a72a34729de7298972934,
        0x728df7288b72838727e4727917273f726ed7269b72649725f8725a8725577250,
        0x7724b8724697241a723cb7237d72330722e27229572248721fc721b072164721,
        0x19720ce720837203871fee71fa571f5b71f1271ec971e8171e3871df071da971,
        0xd6171d1a71cd471c8d71c4771c0171bbc71b7671b3171aed71aa871a6471a207,
        0x19dd719997195671914718d17188f7184d7180b717ca717887174771707716c6,
        0x716867164671606715c771588715497150a714cb7148d7144f71411713d47139,
        0x6713597131c712e0712a3712677122b711ef711b4711797113e71103710c8710,
        0x8e710537101970fe070fa670f6c70f3370efa70ec270e8970e5170e1870de070,
        0xda970d7170d3a70d0270ccb70c9570c5e70c2870bf170bbb70b8570b5070b1a7,
        0x0ae570ab070a7b70a4670a12709dd709a970975709417090d708da708a670873,
        0x708407080d707db707a8707767074470712706e0706ae7067d7064b7061a705e,
        0x9705b8705877055770526704f6704c670496704667043770407703d8703a9703,
        0x7a7034b7031c702ee702bf70291702637023570207701d9701ac7017e7015170,
        0x124700f7700ca7009d7007170044700186ffec6ffc06ff946ff686ff3d6ff116,
        0xfee66febb6fe8f6fe656fe3a6fe0f6fde46fdba6fd906fd666fd3b6fd126fce8,
        0x6fcbe6fc956fc6b6fc426fc196fbf06fbc76fb9e6fb756fb4d6fb246fafc6fad,
        0x46faac6fa846fa5c6fa346fa0c6f9e56f9bd6f9966f96f6f9486f9216f8fa6f8,
        0xd46f8ad6f8866f8606f83a6f8146f7ee6f7c86f7a26f77c6f7576f7316f70c6f,
        0x6e76f6c16f69c6f6776f6536f62e6f6096f5e56f5c06f59c6f5786f5546f5306,
        0xf50c6f4e86f4c46f4a16f47d6f45a6f4366f4136f3f06f3cd6f3aa6f3876f365,
        0x6f3426f3206f2fd6f2db6f2b96f2966f2746f2526f2316f20f6f1ed6f1cc6f1a,
        0xa6f1896f1686f1466f1256f1046f0e36f0c36f0a26f0816f0616f0406f0206f0,
        0x006efdf6efbf6ef9f6ef7f6ef606ef406ef206ef016eee16eec26eea26ee836e,
        0xe646ee456ee266ee076ede86edca6edab6ed8c6ed6e6ed506ed316ed136ecf56,
        0xecd76ecb96ec9b6ec7d6ec606ec426ec246ec076ebea6ebcc6ebaf6eb926eb75,
        0x6eb586eb3b6eb1e6eb016eae56eac86eaac6ea8f6ea736ea576ea3a6ea1e6ea0,
        0x26e9e66e9ca6e9ae6e9936e9776e95b6e9406e9246e9096e8ee6e8d36e8b76e8,
        0x9c6e8816e8666e84c6e8316e8166e7fc6e7e16e7c66e7ac6e7926e7776e75d6e,
        0x7436e7296e70f6e6f56e6db6e6c26e6a86e68e6e6756e65b6e6426e6286e60f6,
        0xe5f66e5dd6e5c46e5ab6e5926e5796e5606e5486e52f6e5166e4fe6e4e56e4cd,
        0x6e4b56e49c6e4846e46c6e4546e43c6e4246e40c6e3f46e3dd6e3c56e3ae6e39,
        0x66e37f6e3676e3506e3396e3216e30a6e2f36e2dc6e2c56e2ae6e2986e2816e2,
        0x6a6e2546e23d6e2266e2106e1fa6e1e36e1cd6e1b76e1a16e18b6e1756e15f6e,
        0x1496e1336e11e6e1086e0f26e0dd6e0c76e0b26e09c6e0876e0726e05d6e0486,
        0xe0326e01d6e0096dff46dfdf6dfca6dfb56dfa16df8c6df786df636df4f6df3a,
        0x6df266df126defe6deea6ded66dec26deae6de9a6de866de726de5f6de4b6de3,
        0x76de246de106ddfd6ddea6ddd66ddc36ddb06dd9d6dd8a6dd776dd646dd516dd,
        0x3e6dd2b6dd196dd066dcf36dce16dcce6dcbc6dca96dc976dc856dc736dc606d,
        0xc4e6dc3c6dc2a6dc186dc076dbf56dbe36dbd16dbc06dbae6db9c6db8b6db7a6,
        0xdb686db576db466db346db236db126db016daf06dadf6dace6dabd6daad6da9c,
        0x6da8b6da7b6da6a6da596da496da396da286da186da086d9f86d9e76d9d76d9c,
        0x76d9b76d9a76d9976d9886d9786d9686d9596d9496d9396d92a6d91a6d90b6d8,
        0xfc6d8ec6d8dd6d8ce6d8bf6d8b06d8a16d8926d8836d8746d8656d8566d8486d,
        0x8396d82a6d81c6d80d6d7ff6d7f06d7e26d7d46d7c66d7b76d7a96d79b6d78d6,
        0xd77f6d7716d7636d7556d7486d73a6d72c6d71f6d7116d7036d6f66d6e96d6db,
        0x6d6ce6d6c16d6b36d6a66d6996d68c6d67f6d6726d6656d6586d64b6d63f6d63,
        0x26d6256d6196d60c6d6006d5f36d5e76d5da6d5ce6d5c26d5b66d5a96d59d6d5,
        0x916d5856d5796d56d6d5616d5566d54a6d53e6d5326d5276d51b6d5106d5046d,
        0x4f96d4ee6d4e26d4d76d4cc6d4c16d4b66d4aa6d49f6d4946d48a6d47f6d4746,
        0xd4696d45e6d4546d4496d43f6d4346d42a6d41f6d4156d40b6d4006d3f66d3ec,
        0x6d3e26d3d86d3ce6d3c46d3ba6d3b06d3a66d39c6d3936d3896d37f6d3766d36,
        0xc6d3636d3596d3506d3476d33e6d3346d32b6d3226d3196d3106d3076d2fe6d2,
        0xf56d2ec6d2e46d2db6d2d26d2ca6d2c16d2b86d2b06d2a86d29f6d2976d28f6d,
        0x2866d27e6d2766d26e6d2666d25e6d2566d24e6d2476d23f6d2376d22f6d2286,
        0xd2206d2196d2116d20a6d2026d1fb6d1f46d1ed6d1e56d1de6d1d76d1d06d1c9,
        0x6d1c26d1bc6d1b56d1ae6d1a76d1a16d19a6d1936d18d6d1866d1806d17a6d17,
        0x36d16d6d1676d1616d15b6d1556d14f6d1496d1436d13d6d1376d1326d12c6d1,
        0x266d1216d11b6d1166d1106d10b6d1056d1006d0fb6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d36d0ce6d0ca6d0c56d0c06d0bc6d0b76d0b36d0ae6d0aa6,
        0xd0a66d0a26d09d6d0996d0956d0916d08d6d0896d0866d0826d07e6d07a6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 196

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
        checkHeight grid (reachTick 148 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 196 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 196 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 196 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 196 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 196 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 196 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P196
