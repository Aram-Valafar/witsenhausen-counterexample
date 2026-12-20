import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7cc7d7337d63a7d4eb7d3507d17d7cf6f7cd407caf37c8917c6217c3a,
        0xf7c13a7bec67bc567b9f17b7937b5427b2fb7b0bf7ae907ac6e7aa577a84c7a6,
        0x4d7a45a7a2727a09679ec379cfc79b3f7998c797e179641794a8793187919179,
        0x01178e9a78d2978bc078a5d78902787ac7865d78513783d0782927815a780267,
        0x7ef877dcf77cab77b8b77a707795977846777387762e7752777424773257722a,
        0x771317703d76f4b76e5d76d7276c8a76ba576ac3769e4769077682d767567668,
        0x1765af764df76412763477627e761b8760f37603175f7175eb375df775d3d75c,
        0x8575bcf75b1a75a68759b7759087585b757af757057565d755b6755117546d75,
        0x3cb7532a7528b751ed75150750b57501b74f8374eec74e5674dc174d2e74c9c7,
        0x4c0b74b7b74aec74a5f749d374947748bd74834747ac747257469f7461a74596,
        0x74513744927441074390743117429374216741997411e740a37402973fb073f3,
        0x873ec073e4a73dd473d5f73ceb73c7873c0573b9373b2273ab173a42739d3739,
        0x64738f77388a7381d737b273747736dd736737360a735a27353a734d37346c73,
        0x406733a17333c732d87327573212731af7314d730ec7308b7302b72fcb72f6c7,
        0x2f0e72eb072e5272df572d9872d3c72ce172c8572c2b72bd172b7772b1e72ac5,
        0x72a6d72a15729bd7296772910728ba728647280f727ba7276672712726bf7266,
        0xb72619725c67257472523724d27248172431723e17239172342722f3722a5722,
        0x5772209721bc7216f72122720d57208a7203e71ff371fa871f5d71f1371ec971,
        0xe7f71e3671ded71da471d5c71d1471ccc71c8571c3e71bf771bb071b6a71b247,
        0x1adf71a9971a5471a10719cb719877194371900718bc7187971837717f4717b2,
        0x717707172e716ed716ac7166b7162a715ea715aa7156a7152a714eb714ac7146,
        0xd7142f713f0713b27137471337712f9712bc7127f7124271206711ca7118e711,
        0x5271116710db710a0710657102a70ff070fb670f7c70f4270f0870ecf70e9670,
        0xe5d70e2470deb70db370d7b70d4370d0b70cd470c9c70c6570c2e70bf770bc17,
        0x0b8a70b5470b1e70ae870ab370a7d70a4870a13709de709aa70975709417090d,
        0x708d9708a5708717083e7080b707d7707a5707727073f7070d706db706a97067,
        0x77064570613705e2705b1705807054f7051e704ee704bd7048d7045d7042d703,
        0xfd703cd7039e7036f7033f70310702e2702b3702847025670228701f9701cb70,
        0x19e701707014270115700e8700bb7008e7006170034700086ffdb6ffaf6ff836,
        0xff576ff2b6feff6fed46fea86fe7d6fe526fe276fdfc6fdd16fda66fd7c6fd52,
        0x6fd276fcfd6fcd36fca96fc806fc566fc2d6fc036fbda6fbb16fb886fb5f6fb3,
        0x66fb0e6fae56fabd6fa956fa6c6fa446fa1c6f9f56f9cd6f9a66f97e6f9576f9,
        0x306f9096f8e26f8bb6f8946f86d6f8476f8206f7fa6f7d46f7ae6f7886f7626f,
        0x73d6f7176f6f16f6cc6f6a76f6826f65d6f6386f6136f5ee6f5c96f5a56f5806,
        0xf55c6f5386f5146f4f06f4cc6f4a86f4846f4616f43d6f41a6f3f76f3d36f3b0,
        0x6f38d6f36a6f3486f3256f3026f2e06f2bd6f29b6f2796f2576f2356f2136f1f,
        0x16f1cf6f1ae6f18c6f16b6f1496f1286f1076f0e66f0c56f0a46f0836f0626f0,
        0x426f0216f0016efe16efc06efa06ef806ef606ef406ef216ef016eee16eec26e,
        0xea26ee836ee646ee446ee256ee066ede76edc96edaa6ed8b6ed6d6ed4e6ed306,
        0xed116ecf36ecd56ecb76ec996ec7b6ec5d6ec3f6ec226ec046ebe76ebc96ebac,
        0x6eb8f6eb716eb546eb376eb1a6eafd6eae16eac46eaa76ea8b6ea6e6ea526ea3,
        0x66ea1a6e9fd6e9e16e9c56e9a96e98e6e9726e9566e93a6e91f6e9036e8e86e8,
        0xcd6e8b26e8966e87b6e8606e8456e82b6e8106e7f56e7da6e7c06e7a56e78b6e,
        0x7716e7566e73c6e7226e7086e6ee6e6d46e6ba6e6a06e6876e66d6e6546e63a6,
        0xe6216e6076e5ee6e5d56e5bc6e5a36e58a6e5716e5586e53f6e5266e50e6e4f5,
        0x6e4dd6e4c46e4ac6e4936e47b6e4636e44b6e4336e41b6e4036e3eb6e3d36e3b,
        0xc6e3a46e38c6e3756e35e6e3466e32f6e3186e3006e2e96e2d26e2bb6e2a46e2,
        0x8e6e2776e2606e2496e2336e21c6e2066e1ef6e1d96e1c36e1ad6e1966e1806e,
        0x16a6e1546e13e6e1296e1136e0fd6e0e76e0d26e0bc6e0a76e0916e07c6e0676,
        0xe0526e03c6e0276e0126dffd6dfe86dfd46dfbf6dfaa6df956df816df6c6df58,
        0x6df436df2f6df1b6df066def26dede6deca6deb66dea26de8e6de7a6de666de5,
        0x36de3f6de2b6de186de046ddf16ddde6ddca6ddb76dda46dd916dd7e6dd6b6dd,
        0x586dd456dd326dd1f6dd0c6dcfa6dce76dcd46dcc26dcb06dc9d6dc8b6dc796d,
        0xc666dc546dc426dc306dc1e6dc0c6dbfa6dbe86dbd76dbc56dbb36dba26db906,
        0xdb7e6db6d6db5c6db4a6db396db286db176db056daf46dae36dad26dac26dab1,
        0x6daa06da8f6da7f6da6e6da5d6da4d6da3c6da2c6da1c6da0b6d9fb6d9eb6d9d,
        0xb6d9cb6d9bb6d9ab6d99b6d98b6d97b6d96b6d95c6d94c6d93c6d92d6d91d6d9,
        0x0e6d8fe6d8ef6d8e06d8d16d8c16d8b26d8a36d8946d8856d8766d8676d8596d,
        0x84a6d83b6d82c6d81e6d80f6d8016d7f26d7e46d7d66d7c76d7b96d7ab6d79d6,
        0xd78f6d7816d7736d7656d7576d7496d73b6d72d6d7206d7126d7056d6f76d6ea,
        0x6d6dc6d6cf6d6c26d6b46d6a76d69a6d68d6d6806d6736d6666d6596d64c6d63,
        0xf6d6326d6266d6196d60d6d6006d5f36d5e76d5db6d5ce6d5c26d5b66d5aa6d5,
        0x9d6d5916d5856d5796d56d6d5616d5566d54a6d53e6d5326d5276d51b6d5106d,
        0x5046d4f96d4ed6d4e26d4d76d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4696d45e6d4536d4496d43e6d4336d4296d41e6d4146d40a6d4006d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39b6d3926d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2da6d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2966d,
        0x28d6d2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23d6d2366d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1fa6d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16c6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d1196d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d26d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0096d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7e67d77f7d6b57d5917d41b7d2637d0727ce537cc147c9bc7c7537c4e27c26,
        0xe7bffa7bd887bb1e7b8bc7b6657b4197b1d87afa27ad7a7ab5e7a94d7a7487a5,
        0x507a3637a18179fa979ddc79c1a79a62798b37970e79572793de79253790cf78,
        0xf5478de078c7278b0c789ad7885578703785b67847078330781f5780bf77f8e7,
        0x7e6277d3c77c1a77afc779e4778cf777be776b2775a9774a5773a4772a6771ad,
        0x770b676fc376ed376de776cfd76c1776b3376a527697576899767c1766eb7661,
        0x77654676478763ac762e27621a761557609275fd175f1275e5575d9a75ce175c,
        0x2975b7475ac175a0f7595f758b1758047575a756b07560975563754be7541b75,
        0x37a752da7523b7519e751027506874fcf74f3774ea074e0b74d7774ce474c537,
        0x4bc374b3374aa574a187498d7490274878747f074768746e27465d745d874555,
        0x744d274451743d074351742d274254741d77415b740e07406673fec73f7473ef,
        0xc73e8573e0f73d9a73d2573cb173c3e73bcc73b5a73ae973a7973a0a7399b739,
        0x2d738c073853737e87377c73712736a87363e735d67356e735067349f7343973,
        0x3d47336f7330a732a673243731e07317e7311d730bc7305b72ffb72f9c72f3d7,
        0x2edf72e8172e2372dc672d6a72d0e72cb372c5872bfe72ba472b4a72af172a99,
        0x72a41729e9729927293b728e57288f7283a727e5727907273c726e8726957264,
        0x2725ef7259d7254c724fa724a97245972409723b97236a7231b722cc7227e722,
        0x30721e27219572148720fc720af720647201871fcd71f8271f3871eee71ea471,
        0xe5a71e1171dc971d8071d3871cf071ca871c6171c1a71bd471b8d71b4771b017,
        0x1abc71a7771a32719ed719a97196571921718de7189b7185871815717d371791,
        0x7174f7170e716cc7168b7164b7160a715ca7158a7154a7150b714cc7148d7144,
        0xe7140f713d1713937135571318712db7129d7126171224711e8711ac71170711,
        0x34710f9710bd71082710487100d70fd370f9870f5f70f2570eeb70eb270e7970,
        0xe4070e0770dcf70d9770d5f70d2770cef70cb870c8170c4a70c1370bdc70ba67,
        0x0b6f70b3970b0370ace70a9870a6370a2e709f9709c47098f7095b70927708f3,
        0x708bf7088b7085870824707f1707be7078b7075970726706f4706c2706907065,
        0xe7062c705fb705c970598705677053670506704d5704a5704757044570415703,
        0xe5703b6703867035770328702f9702ca7029b7026d7023f70210701e2701b570,
        0x187701597012c700fe700d1700a4700777004b7001e6fff16ffc56ff996ff6d6,
        0xff416ff156feea6febe6fe936fe676fe3c6fe116fde76fdbc6fd916fd676fd3c,
        0x6fd126fce86fcbe6fc946fc6b6fc416fc186fbef6fbc56fb9c6fb736fb4b6fb2,
        0x26faf96fad16faa96fa806fa586fa306fa096f9e16f9b96f9926f96a6f9436f9,
        0x1c6f8f56f8ce6f8a76f8816f85a6f8346f80d6f7e76f7c16f79b6f7756f74f6f,
        0x72a6f7046f6df6f6b96f6946f66f6f64a6f6256f6006f5dc6f5b76f5936f56e6,
        0xf54a6f5266f5026f4de6f4ba6f4966f4726f44f6f42b6f4086f3e56f3c26f39f,
        0x6f37c6f3596f3366f3146f2f16f2cf6f2ac6f28a6f2686f2466f2246f2026f1e,
        0x06f1be6f19d6f17b6f15a6f1396f1176f0f66f0d56f0b46f0946f0736f0526f0,
        0x326f0116eff16efd06efb06ef906ef706ef506ef306ef116eef16eed16eeb26e,
        0xe936ee736ee546ee356ee166edf76edd86edb96ed9a6ed7c6ed5d6ed3f6ed206,
        0xed026ece46ecc66eca86ec8a6ec6c6ec4e6ec306ec136ebf56ebd86ebba6eb9d,
        0x6eb806eb636eb466eb296eb0c6eaef6ead26eab66ea996ea7d6ea606ea446ea2,
        0x86ea0b6e9ef6e9d36e9b76e99b6e9806e9646e9486e92d6e9116e8f66e8da6e8,
        0xbf6e8a46e8896e86e6e8536e8386e81d6e8026e7e86e7cd6e7b36e7986e77e6e,
        0x7636e7496e72f6e7156e6fb6e6e16e6c76e6ad6e6946e67a6e6606e6476e62d6,
        0xe6146e5fb6e5e16e5c86e5af6e5966e57d6e5646e54b6e5336e51a6e5016e4e9,
        0x6e4d06e4b86e4a06e4876e46f6e4576e43f6e4276e40f6e3f76e3df6e3c86e3b,
        0x06e3986e3816e3696e3526e33b6e3236e30c6e2f56e2de6e2c76e2b06e2996e2,
        0x826e26b6e2556e23e6e2276e2116e1fb6e1e46e1ce6e1b86e1a16e18b6e1756e,
        0x15f6e1496e1336e11e6e1086e0f26e0dd6e0c76e0b26e09c6e0876e0716e05c6,
        0xe0476e0326e01d6e0086dff36dfde6dfc96dfb46dfa06df8b6df766df626df4d,
        0x6df396df256df106defc6dee86ded46dec06deac6de986de846de706de5d6de4,
        0x96de356de226de0e6ddfb6dde76ddd46ddc16ddad6dd9a6dd876dd746dd616dd,
        0x4e6dd3b6dd286dd166dd036dcf06dcde6dccb6dcb96dca66dc946dc826dc6f6d,
        0xc5d6dc4b6dc396dc276dc156dc036dbf16dbdf6dbce6dbbc6dbaa6db996db876,
        0xdb766db646db536db426db306db1f6db0e6dafd6daec6dadb6daca6dab96daa8,
        0x6da986da876da766da666da556da456da346da246da136da036d9f36d9e36d9d,
        0x36d9c36d9b36d9a36d9936d9836d9736d9636d9546d9446d9356d9256d9166d9,
        0x066d8f76d8e76d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8606d8516d,
        0x8426d8346d8256d8176d8086d7fa6d7eb6d7dd6d7ce6d7c06d7b26d7a46d7966,
        0xd7886d77a6d76c6d75e6d7506d7426d7346d7276d7196d70b6d6fe6d6f06d6e3,
        0x6d6d66d6c86d6bb6d6ae6d6a06d6936d6866d6796d66c6d65f6d6526d6466d63,
        0x96d62c6d61f6d6136d6066d5fa6d5ed6d5e16d5d46d5c86d5bc6d5b06d5a36d5,
        0x976d58b6d57f6d5736d5676d55c6d5506d5446d5386d52d6d5216d5156d50a6d,
        0x4fe6d4f36d4e86d4dc6d4d16d4c66d4bb6d4b06d4a56d49a6d48f6d4846d4796,
        0xd46e6d4636d4596d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3976d38d6d3836d37a6d37,
        0x06d3676d35d6d3546d34a6d3416d3386d32f6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e76d2de6d2d56d2cd6d2c46d2bb6d2b36d2aa6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2056d1fd6d1f66d1ef6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b76d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1396d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1076d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0746d0706d06c6d0696d0666d0626d05f6d05c6d0596d0566d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 214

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
        checkHeight grid (reachTick 148 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 214 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 214 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 214 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 214 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 214 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 214 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 214 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P214
