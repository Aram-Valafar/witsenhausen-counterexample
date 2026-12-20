import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfc78bf178bde78bc478ba378b7b78b4b78b1578ad878a9578a4b789f,
        0xb789a478948788e67887f78813787a17872b786b178632785af785297849e784,
        0x1078380782ec78255781bc781207808377fe377f4277e9f77dfa77d5477cac77,
        0xc0477b5b77ab177a067795a778af7780277756776a9775fc7754f774a2773f57,
        0x73487729c771f0771447709876fed76f4376e9976def76d4676c9e76bf676b50,
        0x76aa976a047695f768bb7681776775766d37663276592764f376455763b77631,
        0xa7627e761e476149760b07601875f8075eea75e5475dbf75d2b75c9875c0675b,
        0x7575ae475a55759c675938758ab7581f757947570975680755f77556f754e875,
        0x461753dc75357752d375250751ce7514d750cc7504c74fcd74f4e74ed074e547,
        0x4dd774d5c74ce174c6774bee74b7674afe74a8774a107499a74925748b17483d,
        0x747ca74758746e674675746057459574526744b774449743dc7436f743037429,
        0x87422d741c274159740f0740877401f73fb873f5173eea73e8573e1f73dbb73d,
        0x5773cf373c9073c2d73bcb73b6a73b0973aa873a48739e9739897392b738cd73,
        0x86f73812737b573759736fd736a273647735ed7359373539734e073488734307,
        0x33d87338073329732d37327d73227731d27317d73129730d5730817302e72fdb,
        0x72f8872f3672ee472e9372e4272df172da172d5172d0172cb272c6372c1572bc,
        0x772b7972b2b72ade72a9272a45729f9729ad7296272917728cc7288272837727,
        0xee727a47275b72712726c97268172639725f1725aa725637251c724d67249072,
        0x44a72404723bf7237a72335722f0722ac7226872225721e17219e7215b721197,
        0x20d672094720527201171fd071f8e71f4e71f0d71ecd71e8d71e4d71e0e71dce,
        0x71d8f71d5071d1271cd371c9571c5871c1a71bdc71b9f71b6271b2671ae971aa,
        0xd71a7171a35719f9719be71983719487190d718d3718987185e71825717eb717,
        0xb1717787173f71706716ce716957165d71625715ed715b57157e715477151071,
        0x4d9714a27146b71435713ff713c9713937135e71328712f3712be71289712557,
        0x1220711ec711b871184711507111d710e9710b671083710507101d70feb70fb8,
        0x70f8670f5470f2270ef070ebf70e8d70e5c70e2b70dfa70dc970d9970d6870d3,
        0x870d0870cd870ca870c7870c4970c1a70bea70bbb70b8c70b5e70b2f70b0170a,
        0xd270aa470a7670a4870a1a709ed709bf7099270965709387090b708de708b270,
        0x885708597082d70801707d5707a97077d7075270726706fb706d0706a57067a7,
        0x064f70625705fa705d0705a67057c7055270528704fe704d5704ab7048270459,
        0x7042f70407703de703b57038c703647033c70313702eb702c37029b702747024,
        0xc70224701fd701d6701ae70187701607013a70113700ec700c67009f70079700,
        0x537002d700076ffe16ffbb6ff966ff706ff4b6ff266ff006fedb6feb66fe916f,
        0xe6d6fe486fe246fdff6fddb6fdb76fd926fd6e6fd4a6fd276fd036fcdf6fcbc6,
        0xfc986fc756fc526fc2f6fc0c6fbe96fbc66fba36fb816fb5e6fb3c6fb196faf7,
        0x6fad56fab36fa916fa6f6fa4d6fa2c6fa0a6f9e86f9c76f9a66f9856f9636f94,
        0x26f9226f9016f8e06f8bf6f89f6f87e6f85e6f83e6f81d6f7fd6f7dd6f7bd6f7,
        0x9d6f77e6f75e6f73e6f71f6f7006f6e06f6c16f6a26f6836f6646f6456f6266f,
        0x6076f5e96f5ca6f5ac6f58d6f56f6f5516f5336f5156f4f76f4d96f4bb6f49d6,
        0xf47f6f4626f4446f4276f40a6f3ec6f3cf6f3b26f3956f3786f35b6f33f6f322,
        0x6f3056f2e96f2cc6f2b06f2946f2776f25b6f23f6f2236f2076f1eb6f1d06f1b,
        0x46f1986f17d6f1616f1466f12b6f10f6f0f46f0d96f0be6f0a36f0886f06e6f0,
        0x536f0386f01e6f0036efe96efce6efb46ef9a6ef806ef666ef4c6ef326ef186e,
        0xefe6eee46eecb6eeb16ee986ee7e6ee656ee4b6ee326ee196ee006ede76edce6,
        0xedb56ed9c6ed846ed6b6ed526ed3a6ed216ed096ecf06ecd86ecc06eca86ec90,
        0x6ec786ec606ec486ec306ec186ec016ebe96ebd26ebba6eba36eb8b6eb746eb5,
        0xd6eb466eb2f6eb176eb016eaea6ead36eabc6eaa56ea8f6ea786ea626ea4b6ea,
        0x356ea1e6ea086e9f26e9dc6e9c66e9b06e99a6e9846e96e6e9586e9426e92d6e,
        0x9176e9026e8ec6e8d76e8c16e8ac6e8976e8826e86d6e8586e8436e82e6e8196,
        0xe8046e7ef6e7db6e7c66e7b26e79d6e7896e7746e7606e74c6e7376e7236e70f,
        0x6e6fb6e6e76e6d36e6bf6e6ac6e6986e6846e6716e65d6e6496e6366e6236e60,
        0xf6e5fc6e5e96e5d66e5c26e5af6e59c6e5896e5776e5646e5516e53e6e52c6e5,
        0x196e5076e4f46e4e26e4cf6e4bd6e4ab6e4986e4866e4746e4626e4506e43e6e,
        0x42c6e41a6e4096e3f76e3e56e3d46e3c26e3b16e39f6e38e6e37d6e36b6e35a6,
        0xe3496e3386e3276e3166e3056e2f46e2e36e2d26e2c16e2b16e2a06e2906e27f,
        0x6e26f6e25e6e24e6e23d6e22d6e21d6e20d6e1fd6e1ed6e1dd6e1cd6e1bd6e1a,
        0xd6e19d6e18e6e17e6e16e6e15f6e14f6e1406e1306e1216e1126e1026e0f36e0,
        0xe46e0d56e0c66e0b76e0a86e0996e08a6e07b6e06d6e05e6e04f6e0416e0326e,
        0x0246e0156e0076dff86dfea6dfdc6dfce6dfc06dfb26dfa36df956df886df7a6,
        0xdf6c6df5e6df506df436df356df276df1a6df0c6deff6def26dee46ded76deca,
        0x6debd6deb06dea36de966de896de7c6de6f6de626de556de486de3c6de2f6de2,
        0x36de166de0a6ddfd6ddf16dde46ddd86ddcc6ddc06ddb46dda86dd9c6dd906dd,
        0x846dd786dd6c6dd606dd556dd496dd3d6dd326dd266dd1b6dd0f6dd046dcf96d,
        0xced6dce26dcd76dccc6dcc16dcb66dcab6dca06dc956dc8a6dc7f6dc746dc6a6,
        0xdc5f6dc556dc4a6dc3f6dc356dc2b6dc206dc166dc0c6dc026dbf76dbed6dbe3,
        0x6dbd96dbcf6dbc56dbbc6dbb26dba86db9e6db956db8b6db816db786db6f6db6,
        0x56db5c6db526db496db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa36da9a6da926da8a6d,
        0xa826da7a6da726da6a6da626da5a6da526da4a6da426da3b6da336da2c6da246,
        0xda1d6da156da0e6da066d9ff6d9f86d9f16d9e96d9e26d9db6d9d46d9cd6d9c7,
        0x6d9c06d9b96d9b26d9ab6d9a56d99e6d9986d9916d98b6d9846d97e6d9786d97,
        0x16d96b6d9656d95f6d9596d9536d94d6d9476d9416d93c6d9366d9306d92b6d9,
        0x256d91f6d91a6d9156d90f6d90a6d9056d8ff6d8fa6d8f56d8f06d8eb6d8e66d,
        0x8e16d8dc6d8d76d8d36d8ce6d8c96d8c56d8c06d8bb6d8b76d8b36d8ae6d8aa6,
        0xd8a66d8a26d89d6d8996d8956d8916d88d6d8896d8866d8826d87e6d87a6d877,
        0x6d8736d8706d86c6d8696d8666d8626d85f6d85c6d8596d8566d8526d84f6d84,
        0xd6d84a6d8476d8446d8416d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfe78bf778be878bd178bb478b8f78b6378b3078af778ab778a7078a22789c,
        0xf7897678917788b278849787da78766786ee78671785f07856c784e378457783,
        0xc878335782a0782087816e780d17803377f9277ef077e4c77da677d0077c5877,
        0xbaf77b0577a5b779b07790477858777ab776ff77652775a5774f87744b7739e7,
        0x72f27724577199770ee7704276f9876eed76e4476d9a76cf276c4a76ba376afc,
        0x76a56769b17690c76869767c67672476682765e276542764a37640576368762c,
        0xc7623176196760fd7606475fcc75f3575e9f75e0975d7575ce275c4f75bbd75b,
        0x2c75a9c75a0d7597f758f175865757d97574e756c47563b755b37552b754a475,
        0x41e7539975315752927520f7518d7510c7508c7500c74f8d74f0f74e9274e157,
        0x4d9974d1e74ca474c2b74bb274b3974ac274a4b749d574960748eb7487774804,
        0x747917471f746ad7463d745cd7455d744ee7448074412743a574339742cd7426,
        0x2741f77418d74124740bb7405373feb73f8473f1d73eb773e5273ded73d8973d,
        0x2573cc173c5e73bfc73b9a73b3973ad873a7873a18739b97395a738fc7389e73,
        0x840737e4737877372b736d0736757361a735c0735667350d734b47345c734047,
        0x33ac73355732fe732a873252731fc731a773153730fe730ab730577300472fb1,
        0x72f5f72f0d72ebb72e6a72e1972dc972d7972d2972cda72c8b72c3c72bee72ba,
        0x072b5272b0572ab872a6b72a1f729d3729877293c728f1728a77285c72812727,
        0xc97277f72736726ee726a57265d72615725ce7258672540724f9724b37246d72,
        0x427723e17239c7235772313722ce7228a7224672203721c07217d7213a720f77,
        0x20b5720737203271ff071faf71f6e71f2d71eed71ead71e6d71e2d71dee71daf,
        0x71d7071d3171cf371cb471c7671c3971bfb71bbe71b8171b4471b0771acb71a8,
        0xf71a5371a17719dc719a0719657192b718f0718b67187b7184171808717ce717,
        0x957175c71723716ea716b1716797164171609715d17159a715627152b714f471,
        0x4bd71487714507141a713e4713ae71379713437130e712d9712a47126f7123b7,
        0x1206711d27119e7116a7113671103710d07109c71069710377100470fd170f9f,
        0x70f6d70f3b70f0970ed870ea670e7570e4470e1370de270db170d8170d5070d2,
        0x070cf070cc070c9070c6170c3170c0270bd370ba470b7570b4670b1870ae970a,
        0xbb70a8d70a5f70a3170a04709d6709a97097b7094e70921708f5708c87089b70,
        0x86f7084370817707eb707bf70793707677073c70711706e5706ba7068f706657,
        0x063a7060f705e5705bb70591705677053d70513704e9704c0704967046d70444,
        0x7041b703f2703c9703a1703787035070327702ff702d7702af70287702607023,
        0x870211701e9701c27019b701747014d7012670100700d9700b37008c70066700,
        0x407001a6fff46ffce6ffa96ff836ff5e6ff386ff136feee6fec96fea46fe7f6f,
        0xe5a6fe366fe116fded6fdc96fda46fd806fd5c6fd386fd156fcf16fccd6fcaa6,
        0xfc876fc636fc406fc1d6fbfa6fbd76fbb46fb926fb6f6fb4d6fb2a6fb086fae6,
        0x6fac46faa26fa806fa5e6fa3c6fa1b6f9f96f9d86f9b66f9956f9746f9536f93,
        0x26f9116f8f06f8d06f8af6f88e6f86e6f84e6f82d6f80d6f7ed6f7cd6f7ad6f7,
        0x8e6f76e6f74e6f72f6f70f6f6f06f6d16f6b16f6926f6736f6546f6356f6176f,
        0x5f86f5d96f5bb6f59c6f57e6f5606f5426f5246f5066f4e86f4ca6f4ac6f48e6,
        0xf4716f4536f4366f4186f3fb6f3de6f3c16f3a46f3876f36a6f34d6f3306f314,
        0x6f2f76f2db6f2be6f2a26f2866f2696f24d6f2316f2156f1f96f1de6f1c26f1a,
        0x66f18b6f16f6f1546f1386f11d6f1026f0e76f0cc6f0b16f0966f07b6f0606f0,
        0x466f02b6f0106eff66efdb6efc16efa76ef8d6ef736ef596ef3f6ef256ef0b6e,
        0xef16eed76eebe6eea46ee8b6ee716ee586ee3f6ee266ee0d6edf36edda6edc26,
        0xeda96ed906ed776ed5f6ed466ed2d6ed156ecfd6ece46eccc6ecb46ec9c6ec84,
        0x6ec6c6ec546ec3c6ec246ec0d6ebf56ebdd6ebc66ebae6eb976eb806eb686eb5,
        0x16eb3a6eb236eb0c6eaf56eade6eac76eab16ea9a6ea836ea6d6ea566ea406ea,
        0x2a6ea136e9fd6e9e76e9d16e9bb6e9a56e98f6e9796e9636e94d6e9386e9226e,
        0x90c6e8f76e8e26e8cc6e8b76e8a26e88c6e8776e8626e84d6e8386e8236e80f6,
        0xe7fa6e7e56e7d06e7bc6e7a76e7936e77e6e76a6e7566e7416e72d6e7196e705,
        0x6e6f16e6dd6e6c96e6b56e6a26e68e6e67a6e6676e6536e6406e62c6e6196e60,
        0x66e5f26e5df6e5cc6e5b96e5a66e5936e5806e56d6e55a6e5486e5356e5226e5,
        0x106e4fd6e4eb6e4d86e4c66e4b46e4a26e48f6e47d6e46b6e4596e4476e4356e,
        0x4236e4126e4006e3ee6e3dd6e3cb6e3b96e3a86e3976e3856e3746e3636e3516,
        0xe3406e32f6e31e6e30d6e2fc6e2eb6e2db6e2ca6e2b96e2a86e2986e2876e277,
        0x6e2666e2566e2466e2356e2256e2156e2056e1f56e1e56e1d56e1c56e1b56e1a,
        0x56e1956e1866e1766e1666e1576e1476e1386e1296e1196e10a6e0fb6e0ec6e0,
        0xdc6e0cd6e0be6e0af6e0a06e0916e0836e0746e0656e0576e0486e0396e02b6e,
        0x01c6e00e6e0006dff16dfe36dfd56dfc76dfb96dfaa6df9c6df8f6df816df736,
        0xdf656df576df4a6df3c6df2e6df216df136df066def86deeb6dede6ded16dec3,
        0x6deb66dea96de9c6de8f6de826de756de686de5c6de4f6de426de356de296de1,
        0xc6de106de036ddf76ddeb6ddde6ddd26ddc66ddba6ddae6dda26dd966dd8a6dd,
        0x7e6dd726dd666dd5a6dd4f6dd436dd376dd2c6dd206dd156dd0a6dcfe6dcf36d,
        0xce86dcdc6dcd16dcc66dcbb6dcb06dca56dc9a6dc8f6dc856dc7a6dc6f6dc646,
        0xdc5a6dc4f6dc456dc3a6dc306dc256dc1b6dc116dc076dbfc6dbf26dbe86dbde,
        0x6dbd46dbca6dbc06dbb76dbad6dba36db996db906db866db7d6db736db6a6db6,
        0x06db576db4e6db456db3b6db326db296db206db176db0e6db056dafc6daf46da,
        0xeb6dae26dada6dad16dac86dac06dab76daaf6daa76da9e6da966da8e6da866d,
        0xa7e6da766da6e6da666da5e6da566da4e6da466da3f6da376da2f6da286da206,
        0xda196da116da0a6da036d9fb6d9f46d9ed6d9e66d9df6d9d86d9d16d9ca6d9c3,
        0x6d9bc6d9b66d9af6d9a86d9a26d99b6d9946d98e6d9886d9816d97b6d9756d96,
        0xe6d9686d9626d95c6d9566d9506d94a6d9446d93e6d9396d9336d92d6d9286d9,
        0x226d91d6d9176d9126d90c6d9076d9026d8fd6d8f86d8f26d8ed6d8e86d8e36d,
        0x8df6d8da6d8d56d8d06d8cc6d8c76d8c26d8be6d8b96d8b56d8b06d8ac6d8a86,
        0xd8a46d89f6d89b6d8976d8936d88f6d88b6d8886d8846d8806d87c6d8796d875,
        0x6d8716d86e6d86b6d8676d8646d8616d85d6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8456d8436d8406d83d6d83b6d8386d8366d8336d8316d82f6d82c6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 195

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
        checkHeight grid (reachTick 150 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 195 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 195 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 195 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 195 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P195
