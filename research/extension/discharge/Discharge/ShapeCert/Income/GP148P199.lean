import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf979be279bbd79b8979b4779af879a9b79a31799bb79939798ab7981,
        0x479772796c6796127955679493793c9792f979223791497906a78f8778ea078d,
        0xb778ccb78bdc78aec789fa7890878814787207862b78537784427834e7825b78,
        0x1687807677f8477e9477da477cb777bca77ade779f47790c77825777407765c7,
        0x757a7749a773bb772de77203771297705176f7c76ea776dd576d0476c3576b68,
        0x76a9c769d37690b768447677f766bc765fb7653b7647d763c1763067624d7619,
        0x5760df7602a75f7775ec675e1675d6775cba75c0e75b6475abb75a137596d758,
        0xc87582575782756e275642755a3755067546a753d0753367529e752077517175,
        0x0dc7504874fb674f2474e9474e0474d7674ce974c5d74bd174b4774abe74a367,
        0x49ae74928748a37481e7479b7471874696746167459674517744987441b7439e,
        0x74323742a87422e741b47413c740c47404d73fd773f6173eed73e7973e0673d9,
        0x373d2173cb073c4073bd073b6173af273a8573a17739ab7393f738d47386a738,
        0x00737967372e736c67365e735f7735917352b734c673461733fd7339a7333773,
        0x2d57327373211731b173150730f1730917303372fd472f7772f1972ebd72e607,
        0x2e0572da972d4e72cf472c9a72c4172be872b8f72b3772adf72a8872a31729db,
        0x729857292f728da7288672831727dd7278a72737726e47269272640725ee7259,
        0xd7254d724fc724ac7245d7240d723be7237072322722d47228672239721ec721,
        0xa07215472108720bd720727202771fdc71f9271f4871eff71eb671e6d71e2471,
        0xddc71d9471d4d71d0571cbe71c7871c3171beb71ba571b6071b1b71ad671a917,
        0x1a4d71a09719c5719817193e718fb718b87187671834717f2717b07176f7172d,
        0x716ed716ac7166c7162b715ec715ac7156d7152d714ef714b07147171433713f,
        0x5713b87137a7133d71300712c3712877124a7120e711d2711977115b71120710,
        0xe5710aa710707103670ffb70fc170f8870f4e70f1570edc70ea370e6a70e3270,
        0xdfa70dc270d8a70d5270d1b70ce370cac70c7570c3f70c0870bd270b9c70b667,
        0x0b3070afb70ac570a9070a5b70a26709f2709bd709897095570921708ed708b9,
        0x708867085370820707ed707ba707887075570723706f1706bf7068d7065c7062,
        0xb705f9705c870597705677053670506704d5704a5704757044570416703e6703,
        0xb770388703597032a702fb702cd7029e702707024270214701e6701b87018b70,
        0x15d7013070103700d6700a97007c70050700236fff76ffcb6ff9f6ff736ff476,
        0xff1b6fef06fec56fe996fe6e6fe436fe196fdee6fdc36fd996fd6f6fd446fd1a,
        0x6fcf06fcc76fc9d6fc746fc4a6fc216fbf86fbcf6fba66fb7d6fb546fb2c6fb0,
        0x36fadb6fab36fa8b6fa636fa3b6fa136f9ec6f9c46f99d6f9756f94e6f9276f9,
        0x006f8da6f8b36f88c6f8666f8406f8196f7f36f7cd6f7a76f7826f75c6f7366f,
        0x7116f6eb6f6c66f6a16f67c6f6576f6326f60e6f5e96f5c46f5a06f57c6f5586,
        0xf5346f5106f4ec6f4c86f4a46f4816f45d6f43a6f4176f3f36f3d06f3ad6f38a,
        0x6f3686f3456f3226f3006f2de6f2bb6f2996f2776f2556f2336f2116f1f06f1c,
        0xe6f1ac6f18b6f16a6f1486f1276f1066f0e56f0c46f0a46f0836f0626f0426f0,
        0x216f0016efe16efc16efa16ef816ef616ef416ef216ef026eee26eec36eea36e,
        0xe846ee656ee466ee276ee086ede96edca6edab6ed8d6ed6e6ed506ed326ed136,
        0xecf56ecd76ecb96ec9b6ec7d6ec606ec426ec246ec076ebe96ebcc6ebaf6eb92,
        0x6eb746eb576eb3b6eb1e6eb016eae46eac86eaab6ea8e6ea726ea566ea3a6ea1,
        0xd6ea016e9e56e9c96e9ad6e9926e9766e95a6e93f6e9236e9086e8ed6e8d16e8,
        0xb66e89b6e8806e8656e84a6e82f6e8156e7fa6e7df6e7c56e7aa6e7906e7766e,
        0x75c6e7416e7276e70d6e6f36e6da6e6c06e6a66e68c6e6736e6596e6406e6266,
        0xe60d6e5f46e5db6e5c26e5a96e5906e5776e55e6e5456e52d6e5146e4fb6e4e3,
        0x6e4cb6e4b26e49a6e4826e46a6e4516e4396e4226e40a6e3f26e3da6e3c26e3a,
        0xb6e3936e37c6e3646e34d6e3366e31f6e3076e2f06e2d96e2c26e2ac6e2956e2,
        0x7e6e2676e2516e23a6e2246e20d6e1f76e1e06e1ca6e1b46e19e6e1886e1726e,
        0x15c6e1466e1306e11a6e1056e0ef6e0d96e0c46e0af6e0996e0846e06f6e0596,
        0xe0446e02f6e01a6e0056dff06dfdb6dfc76dfb26df9d6df896df746df606df4b,
        0x6df376df236df0e6defa6dee66ded26debe6deaa6de966de826de6f6de5b6de4,
        0x76de346de206de0d6ddf96dde66ddd36ddbf6ddac6dd996dd866dd736dd606dd,
        0x4d6dd3a6dd286dd156dd026dcf06dcdd6dcca6dcb86dca66dc936dc816dc6f6d,
        0xc5d6dc4b6dc386dc266dc156dc036dbf16dbdf6dbcd6dbbc6dbaa6db996db876,
        0xdb766db646db536db426db306db1f6db0e6dafd6daec6dadb6daca6dab96daa9,
        0x6da986da876da776da666da556da456da356da246da146da046d9f46d9e36d9d,
        0x36d9c36d9b36d9a36d9936d9846d9746d9646d9556d9456d9356d9266d9166d9,
        0x076d8f86d8e86d8d96d8ca6d8bb6d8ac6d89d6d88e6d87f6d8706d8616d8526d,
        0x8446d8356d8266d8186d8096d7fb6d7ec6d7de6d7d06d7c26d7b36d7a56d7976,
        0xd7896d77b6d76d6d75f6d7516d7446d7366d7286d71b6d70d6d7006d6f26d6e5,
        0x6d6d76d6ca6d6bd6d6af6d6a26d6956d6886d67b6d66e6d6616d6546d6476d63,
        0xb6d62e6d6216d6156d6086d5fc6d5ef6d5e36d5d66d5ca6d5be6d5b26d5a56d5,
        0x996d58d6d5816d5756d5696d55e6d5526d5466d53a6d52f6d5236d5186d50c6d,
        0x5016d4f56d4ea6d4df6d4d36d4c86d4bd6d4b26d4a76d49c6d4916d4866d47b6,
        0xd4706d4656d45b6d4506d4466d43b6d4306d4266d41c6d4116d4076d3fd6d3f2,
        0x6d3e86d3de6d3d46d3ca6d3c06d3b66d3ac6d3a36d3996d38f6d3866d37c6d37,
        0x26d3696d35f6d3566d34d6d3436d33a6d3316d3286d31f6d3166d30d6d3046d2,
        0xfb6d2f26d2e96d2e06d2d86d2cf6d2c66d2be6d2b56d2ad6d2a46d29c6d2946d,
        0x28b6d2836d27b6d2736d26b6d2636d25b6d2536d24b6d2436d23c6d2346d22c6,
        0xd2256d21d6d2166d20e6d2076d1ff6d1f86d1f16d1ea6d1e36d1db6d1d46d1cd,
        0x6d1c76d1c06d1b96d1b26d1ab6d1a56d19e6d1976d1916d18a6d1846d17d6d17,
        0x76d1716d16b6d1646d15e6d1586d1526d14c6d1466d1406d13b6d1356d12f6d1,
        0x296d1246d11e6d1196d1136d10e6d1086d1036d0fe6d0f96d0f46d0ee6d0e96d,
        0x0e46d0df6d0db6d0d66d0d16d0cc6d0c86d0c36d0be6d0ba6d0b56d0b16d0ad6,
        0xd0a86d0a46d0a06d09c6d0986d0936d08f6d08c6d0886d0846d0806d07c6d079,
        0x6d0756d0716d06e6d06a6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfc79bed79bd079ba379b6879b2079ac979a66799f67997a798f27985f797c,
        0x27971c7966c795b4794f47942e793617928e791b5790d978ff878f1378e2b78d,
        0x4078c5378b6378a72789807888d78799786a5785b1784bc783c7782d4781e078,
        0x0ee77ffc77f0b77e1b77d2d77c3f77b5377a697797f77898777b2776cd775ea7,
        0x75097742a7734c7727077195770bd76fe676f1176e3d76d6c76c9c76bce76b02,
        0x76a377696e768a7767e17671d7665b7659b764dc7641f76363762a9761f17613,
        0xa7608475fd075f1e75e6d75dbe75d1075c6475bb875b0f75a67759c07591a758,
        0x76757d37573275691755f275554754b87541d75383752ea75252751bb7512675,
        0x09274fff74f6d74edc74e4c74dbd74d2f74ca274c1774b8c74b0274a7a749f27,
        0x496b748e574860747dc74759746d774656745d574556744d774459743dc74360,
        0x742e57426b741f17417874100740887401273f9c73f2773eb373e3f73dcc73d5,
        0xa73ce873c7873c0773b9873b2973abb73a4e739e1739757390a7389f73834737,
        0xcb73762736f9736927362a735c47355e734f8734947342f733cb733687330673,
        0x2a373242731e17318073120730c1730627300372fa572f4872eeb72e8e72e327,
        0x2dd772d7c72d2172cc772c6d72c1472bbb72b6372b0b72ab472a5d72a06729b0,
        0x7295a72905728b07285b72807727b4727607270d726bb7266972617725c67257,
        0x572524724d47248472435723e67239772349722fb722ad7226072213721c6721,
        0x7a7212e720e2720977204c7200171fb771f6d71f2471eda71e9171e4971e0071,
        0xdb871d7071d2971ce271c9b71c5571c0e71bc871b8371b3d71af871ab371a6f7,
        0x1a2b719e7719a3719607191c718da718977185571813717d17178f7174e7170d,
        0x716cc7168c7164b7160b715cc7158c7154d7150e714cf714917145271414713d,
        0x6713997135c7131e712e2712a5712687122c711f0711b5711797113e71103710,
        0xc87108d710537101870fde70fa570f6b70f3270ef870ebf70e8770e4e70e1670,
        0xdde70da670d6e70d3670cff70cc870c9170c5a70c2370bed70bb770b8170b4b7,
        0x0b1570ae070aab70a7670a4170a0c709d7709a37096f7093b70907708d3708a0,
        0x7086c7083970806707d4707a17076e7073c7070a706d8706a670675706437061,
        0x2705e1705b07057f7054e7051e704ed704bd7048d7045d7042e703fe703cf703,
        0x9f703707034170312702e4702b570287702597022b701fd701cf701a17017470,
        0x14770119700ec700bf7009370066700397000d6ffe16ffb56ff896ff5d6ff316,
        0xff066feda6feaf6fe846fe596fe2e6fe036fdd96fdae6fd846fd5a6fd2f6fd05,
        0x6fcdc6fcb26fc886fc5f6fc356fc0c6fbe36fbba6fb916fb696fb406fb176fae,
        0xf6fac76fa9f6fa776fa4f6fa276f9ff6f9d86f9b06f9896f9626f93b6f9146f8,
        0xed6f8c66f8a06f8796f8536f82c6f8066f7e06f7ba6f7946f76f6f7496f7246f,
        0x6fe6f6d96f6b46f68f6f66a6f6456f6206f5fb6f5d76f5b26f58e6f56a6f5466,
        0xf5226f4fe6f4da6f4b66f4926f46f6f44b6f4286f4056f3e26f3bf6f39c6f379,
        0x6f3566f3346f3116f2ef6f2cc6f2aa6f2886f2666f2446f2226f2006f1df6f1b,
        0xd6f19c6f17a6f1596f1386f1176f0f66f0d56f0b46f0936f0736f0526f0326f0,
        0x116eff16efd16efb16ef916ef716ef516ef316ef116eef26eed26eeb36ee946e,
        0xe746ee556ee366ee176edf86edda6edbb6ed9c6ed7e6ed5f6ed416ed226ed046,
        0xece66ecc86ecaa6ec8c6ec6e6ec516ec336ec166ebf86ebdb6ebbd6eba06eb83,
        0x6eb666eb496eb2c6eb0f6eaf26ead66eab96ea9d6ea806ea646ea486ea2b6ea0,
        0xf6e9f36e9d76e9bb6e9a06e9846e9686e94d6e9316e9166e8fa6e8df6e8c46e8,
        0xa96e88e6e8736e8586e83d6e8226e8076e7ed6e7d26e7b86e79d6e7836e7696e,
        0x74e6e7346e71a6e7006e6e66e6cd6e6b36e6996e6806e6666e64d6e6336e61a6,
        0xe6016e5e76e5ce6e5b56e59c6e5836e56a6e5526e5396e5206e5086e4ef6e4d7,
        0x6e4be6e4a66e48e6e4766e45e6e4456e42e6e4166e3fe6e3e66e3ce6e3b76e39,
        0xf6e3886e3706e3596e3416e32a6e3136e2fc6e2e56e2ce6e2b76e2a06e2896e2,
        0x736e25c6e2456e22f6e2186e2026e1ec6e1d56e1bf6e1a96e1936e17d6e1676e,
        0x1516e13b6e1256e1106e0fa6e0e46e0cf6e0b96e0a46e08e6e0796e0646e04f6,
        0xe03a6e0256e0106dffb6dfe66dfd16dfbc6dfa86df936df7e6df6a6df566df41,
        0x6df2d6df196df046def06dedc6dec86deb46dea06de8c6de796de656de516de3,
        0xe6de2a6de166de036ddf06dddc6ddc96ddb66dda36dd906dd7d6dd6a6dd576dd,
        0x446dd316dd1e6dd0b6dcf96dce66dcd46dcc16dcaf6dc9c6dc8a6dc786dc666d,
        0xc546dc426dc2f6dc1e6dc0c6dbfa6dbe86dbd66dbc56dbb36dba16db906db7e6,
        0xdb6d6db5c6db4a6db396db286db176db066daf56dae46dad36dac26dab16daa0,
        0x6da906da7f6da6e6da5e6da4d6da3d6da2c6da1c6da0c6d9fc6d9eb6d9db6d9c,
        0xb6d9bb6d9ab6d99b6d98c6d97c6d96c6d95c6d94d6d93d6d92e6d91e6d90f6d8,
        0xff6d8f06d8e16d8d26d8c26d8b36d8a46d8956d8866d8776d8696d85a6d84b6d,
        0x83c6d82e6d81f6d8116d8026d7f46d7e56d7d76d7c96d7ba6d7ac6d79e6d7906,
        0xd7826d7746d7666d7586d74b6d73d6d72f6d7216d7146d7066d6f96d6eb6d6de,
        0x6d6d16d6c36d6b66d6a96d69c6d68f6d6826d6756d6686d65b6d64e6d6416d63,
        0x46d6286d61b6d60e6d6026d5f56d5e96d5dd6d5d06d5c46d5b86d5ac6d59f6d5,
        0x936d5876d57b6d56f6d5646d5586d54c6d5406d5356d5296d51d6d5126d5066d,
        0x4fb6d4ef6d4e46d4d96d4ce6d4c26d4b76d4ac6d4a16d4966d48b6d4806d4766,
        0xd46b6d4606d4556d44b6d4406d4366d42b6d4216d4166d40c6d4026d3f86d3ed,
        0x6d3e36d3d96d3cf6d3c56d3bb6d3b16d3a86d39e6d3946d38a6d3816d3776d36,
        0xe6d3646d35b6d3516d3486d33f6d3366d32c6d3236d31a6d3116d3086d2ff6d2,
        0xf66d2ed6d2e56d2dc6d2d36d2cb6d2c26d2ba6d2b16d2a96d2a06d2986d2906d,
        0x2876d27f6d2776d26f6d2676d25f6d2576d24f6d2476d2406d2386d2306d2296,
        0xd2216d2196d2126d20b6d2036d1fc6d1f56d1ed6d1e66d1df6d1d86d1d16d1ca,
        0x6d1c36d1bc6d1b56d1af6d1a86d1a16d19b6d1946d18e6d1876d1816d17a6d17,
        0x46d16e6d1686d1616d15b6d1556d14f6d1496d1436d13d6d1386d1326d12c6d1,
        0x276d1216d11b6d1166d1116d10b6d1066d1016d0fb6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d36d0cf6d0ca6d0c56d0c16d0bc6d0b86d0b36d0af6d0aa6,
        0xd0a66d0a26d09e6d09a6d0966d0916d08e6d08a6d0866d0826d07e6d07a6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05c6d0586d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 199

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
        checkHeight grid (reachTick 148 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 199 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 199 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 199 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 199 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 199 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 199 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P199
