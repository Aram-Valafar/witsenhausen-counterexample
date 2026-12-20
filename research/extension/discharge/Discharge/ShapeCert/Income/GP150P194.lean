import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fd787f3787e2787cb787ae7878a7876078730786fa786be7867c7863,
        0x5785e8785957853e784e1784807841b783b178342782d07825a781e078163780,
        0xe27805f77fd877f4f77ec377e3477da477d1277c7d77be777b4f77ab677a1b77,
        0x97f778e277844777a57770577665775c47752377481773df7733c77299771f77,
        0x7154770b17700e76f6c76ec976e2776d8576ce476c4376ba276b0276a62769c2,
        0x7692476885767e77674a766ae7661276577764dc76442763a97631076278761e,
        0x17614b760b57602175f8c75ef975e6775dd575d4475cb375c2475b9575b0775a,
        0x7a759ee75962758d77584d757c47573b756b47562d755a7755217549c7541875,
        0x3957531375291752107519075110750927501474f9674f1a74e9e74e2374da87,
        0x4d2e74cb574c3d74bc574b4e74ad874a62749ed7497974905748927481f747ae,
        0x7473c746cc7465c745ed7457e74510744a274436743c97435d742f2742887421,
        0xe741b47414c740e37407c7401473fae73f4873ee273e7d73e1973db573d5173c,
        0xee73c8c73c2a73bc873b6773b0773aa773a48739e97398a7392c738ce7387173,
        0x815737b87375d73702736a77364c735f27359973540734e77348f73437733e07,
        0x338973332732dc7328673231731dc7318773133730e07308c7303972fe772f94,
        0x72f4372ef172ea072e4f72dff72daf72d5f72d1072cc172c7272c2472bd672b8,
        0x972b3b72aee72aa272a5672a0a729be7297372928728dd728937284972800727,
        0xb67276d72724726dc726947264c72605725bd7257672530724e9724a37245e72,
        0x418723d37238e7234972305722c17227d72239721f6721b3721707212e720ec7,
        0x20aa720687202771fe571fa471f6471f2371ee371ea371e6371e2471de571da6,
        0x71d6771d2871cea71cac71c6e71c3171bf371bb671b7a71b3d71b0071ac471a8,
        0x871a4c71a11719d67199a7196071925718ea718b0718767183c71803717c9717,
        0x90717577171e716e6716ad716757163d71605715cd715967155f71528714f171,
        0x4ba714847144d71417713e1713ac71376713417130c712d7712a27126d712397,
        0x1205711d07119d711697113571102710cf7109b71069710367100370fd170f9f,
        0x70f6d70f3b70f0970ed770ea670e7570e4470e1370de270db170d8170d5170d2,
        0x170cf170cc170c9170c6270c3270c0370bd470ba570b7670b4870b1970aeb70a,
        0xbd70a8f70a6170a3370a05709d8709aa7097d7095070923708f7708ca7089e70,
        0x8717084570819707ed707c1707957076a7073f70713706e8706bd70692706687,
        0x063d70612705e8705be705947056a7054070516704ed704c37049a7047170447,
        0x7041e703f6703cd703a47037c703537032b70303702db702b37028b702647023,
        0xc70215701ed701c67019f70178701517012a70104700dd700b7700917006a700,
        0x447001e6fff86ffd36ffad6ff886ff626ff3d6ff186fef36fece6fea96fe846f,
        0xe5f6fe3b6fe166fdf26fdcd6fda96fd856fd616fd3d6fd1a6fcf66fcd26fcaf6,
        0xfc8c6fc686fc456fc226fbff6fbdc6fbba6fb976fb746fb526fb306fb0d6faeb,
        0x6fac96faa76fa856fa636fa426fa206f9ff6f9dd6f9bc6f99b6f97a6f9586f93,
        0x86f9176f8f66f8d56f8b56f8946f8746f8536f8336f8136f7f36f7d36f7b36f7,
        0x936f7746f7546f7346f7156f6f66f6d66f6b76f6986f6796f65a6f63b6f61d6f,
        0x5fe6f5df6f5c16f5a26f5846f5666f5486f52a6f50c6f4ee6f4d06f4b26f4946,
        0xf4776f4596f43c6f41e6f4016f3e46f3c76f3aa6f38d6f3706f3536f3366f31a,
        0x6f2fd6f2e16f2c46f2a86f28c6f2706f2536f2376f21b6f2006f1e46f1c86f1a,
        0xc6f1916f1756f15a6f13f6f1236f1086f0ed6f0d26f0b76f09c6f0816f0666f0,
        0x4c6f0316f0176effc6efe26efc76efad6ef936ef796ef5f6ef456ef2b6ef116e,
        0xef76eede6eec46eeab6ee916ee786ee5e6ee456ee2c6ee136edfa6ede16edc86,
        0xedaf6ed966ed7e6ed656ed4c6ed346ed1b6ed036eceb6ecd26ecba6eca26ec8a,
        0x6ec726ec5a6ec426ec2b6ec136ebfb6ebe46ebcc6ebb56eb9d6eb866eb6f6eb5,
        0x86eb406eb296eb126eafb6eae56eace6eab76eaa06ea8a6ea736ea5d6ea466ea,
        0x306ea1a6ea036e9ed6e9d76e9c16e9ab6e9956e97f6e9696e9546e93e6e9286e,
        0x9136e8fd6e8e86e8d26e8bd6e8a86e8936e87e6e8686e8536e83e6e82a6e8156,
        0xe8006e7eb6e7d76e7c26e7ad6e7996e7856e7706e75c6e7486e7336e71f6e70b,
        0x6e6f76e6e36e6cf6e6bc6e6a86e6946e6806e66d6e6596e6466e6326e61f6e60,
        0xc6e5f86e5e56e5d26e5bf6e5ac6e5996e5866e5736e5606e54e6e53b6e5286e5,
        0x166e5036e4f16e4de6e4cc6e4ba6e4a76e4956e4836e4716e45f6e44d6e43b6e,
        0x4296e4176e4066e3f46e3e26e3d16e3bf6e3ae6e39c6e38b6e37a6e3686e3576,
        0xe3466e3356e3246e3136e3026e2f16e2e06e2d06e2bf6e2ae6e29e6e28d6e27c,
        0x6e26c6e25c6e24b6e23b6e22b6e21b6e20a6e1fa6e1ea6e1da6e1ca6e1bb6e1a,
        0xb6e19b6e18b6e17c6e16c6e15c6e14d6e13d6e12e6e11f6e10f6e1006e0f16e0,
        0xe26e0d36e0c46e0b56e0a66e0976e0886e0796e06b6e05c6e04d6e03f6e0306e,
        0x0226e0136e0056dff76dfe86dfda6dfcc6dfbe6dfb06dfa26df946df866df786,
        0xdf6a6df5c6df4f6df416df336df266df186df0b6defd6def06dee36ded66dec8,
        0x6debb6deae6dea16de946de876de7a6de6d6de606de546de476de3a6de2e6de2,
        0x16de156de086ddfc6ddef6dde36ddd76ddcb6ddbf6ddb26dda66dd9a6dd8e6dd,
        0x826dd776dd6b6dd5f6dd536dd486dd3c6dd306dd256dd196dd0e6dd036dcf76d,
        0xcec6dce16dcd66dccb6dcc06dcb56dcaa6dc9f6dc946dc896dc7e6dc736dc696,
        0xdc5e6dc546dc496dc3f6dc346dc2a6dc1f6dc156dc0b6dc016dbf76dbec6dbe2,
        0x6dbd86dbce6dbc56dbbb6dbb16dba76db9d6db946db8a6db816db776db6e6db6,
        0x46db5b6db526db486db3f6db366db2d6db246db1b6db126db096db006daf76da,
        0xef6dae66dadd6dad56dacc6dac46dabb6dab36daaa6daa26da9a6da916da896d,
        0xa816da796da716da696da616da596da516da4a6da426da3a6da336da2b6da246,
        0xda1c6da156da0d6da066d9ff6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b96d9b26d9ab6d9a46d99e6d9976d9916d98a6d9846d97e6d9776d97,
        0x16d96b6d9656d95f6d9596d9536d94d6d9476d9416d93b6d9366d9306d92a6d9,
        0x256d91f6d91a6d9146d90f6d90a6d9046d8ff6d8fa6d8f56d8f06d8eb6d8e66d,
        0x8e16d8dc6d8d76d8d26d8ce6d8c96d8c46d8c06d8bb6d8b76d8b26d8ae6d8aa6,
        0xd8a66d8a16d89d6d8996d8956d8916d88d6d8896d8866d8826d87e6d87a6d877,
        0x6d8736d8706d86c6d8696d8656d8626d85f6d85c6d8596d8556d8526d84f6d84,
        0xd6d84a6d8476d8446d8416d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8166d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fe787f8787eb787d7787bc7879c787757874878715786dc7869d786587860,
        0xe785be785697850f784b17844d783e57837978309782957821d781a178122780,
        0xa07801b77f9377f0877e7b77dec77d5b77cc777c3277b9b77b0277a68779cd77,
        0x93077893777f477755776b57761477573774d17742f7738d772ea77248771a57,
        0x71027705f76fbd76f1a76e7876dd676d3476c9376bf276b5276ab176a1276973,
        0x768d47683676799766fc7665f765c4765297648f763f57635c762c47622d7619,
        0x6761007606b75fd675f4375eb075e1d75d8c75cfb75c6b75bdc75b4e75ac075a,
        0x34759a87591c75892758087577f756f775670755e975564754de7545a753d775,
        0x354752d275250751d075150750d17505374fd574f5874edc74e6074de574d6b7,
        0x4cf274c7974c0174b8a74b1374a9d74a27749b37493f748cb74858747e674775,
        0x747047469474624745b574547744d97446c743ff7439374328742bd74253741e,
        0x97418074117740af7404873fe173f7b73f1573eaf73e4b73de673d8373d1f73c,
        0xbd73c5b73bf973b9873b3773ad773a7773a18739b97395b738fd738a07384373,
        0x7e67378b7372f736d4736797361f735c57356c73513734bb734637340b733b47,
        0x335d73307732b17325c73206731b27315d73109730b6730637301072fbd72f6b,
        0x72f1a72ec872e7772e2772dd772d8772d3772ce872c9972c4b72bfd72baf72b6,
        0x272b1572ac872a7c72a30729e4729987294d72903728b87286e72824727db727,
        0x927274972700726b87267072628725e17259a725537250d724c6724807243b72,
        0x3f5723b07236c72327722e37229f7225b72218721d5721927214f7210d720cb7,
        0x2089720477200671fc571f8471f4371f0371ec371e8371e4471e0471dc571d86,
        0x71d4871d0971ccb71c8d71c5071c1271bd571b9871b5b71b1f71ae271aa671a6,
        0xa71a2f719f3719b87197d7194271908718cd71893718597181f717e6717ad717,
        0x737173b71702716c9716917165971621715e9715b27157a715437150c714d671,
        0x49f7146971432713fc713c7713917135c71326712f1712bc71288712537121f7,
        0x11ea711b6711837114f7111b710e8710b5710827104f7101d70fea70fb870f86,
        0x70f5470f2270ef070ebf70e8d70e5c70e2b70dfa70dca70d9970d6970d3970d0,
        0x870cd970ca970c7970c4a70c1b70beb70bbc70b8e70b5f70b3070b0270ad470a,
        0xa670a7870a4a70a1c709ef709c170994709677093a7090d708e0708b47088770,
        0x85b7082f70803707d7707ab707807075470729706fe706d3706a87067d706527,
        0x0628705fd705d3705a97057f705557052b70501704d8704ae704857045c70433,
        0x7040a703e1703b970390703687033f70317702ef702c77029f70277702507022,
        0x870201701da701b37018c701657013e70117700f1700ca700a47007d70057700,
        0x317000b6ffe66ffc06ff9a6ff756ff4f6ff2a6ff056fee06febb6fe966fe716f,
        0xe4d6fe286fe046fde06fdbb6fd976fd736fd4f6fd2c6fd086fce46fcc16fc9d6,
        0xfc7a6fc576fc346fc116fbee6fbcb6fba86fb866fb636fb416fb1e6fafc6fada,
        0x6fab86fa966fa746fa536fa316fa0f6f9ee6f9cd6f9ab6f98a6f9696f9486f92,
        0x76f9066f8e66f8c56f8a46f8846f8646f8436f8236f8036f7e36f7c36f7a36f7,
        0x836f7646f7446f7256f7056f6e66f6c76f6a86f6896f66a6f64b6f62c6f60d6f,
        0x5ef6f5d06f5b26f5936f5756f5576f5396f51b6f4fd6f4df6f4c16f4a36f4866,
        0xf4686f44a6f42d6f4106f3f36f3d56f3b86f39b6f37e6f3626f3456f3286f30b,
        0x6f2ef6f2d26f2b66f29a6f27e6f2616f2456f2296f20e6f1f26f1d66f1ba6f19,
        0xf6f1836f1686f14c6f1316f1166f0fb6f0df6f0c46f0aa6f08f6f0746f0596f0,
        0x3e6f0246f0096efef6efd56efba6efa06ef866ef6c6ef526ef386ef1e6ef046e,
        0xeeb6eed16eeb76ee9e6ee846ee6b6ee526ee396ee1f6ee066eded6edd46edbb6,
        0xeda36ed8a6ed716ed596ed406ed286ed0f6ecf76ecdf6ecc66ecae6ec966ec7e,
        0x6ec666ec4e6ec366ec1f6ec076ebef6ebd86ebc06eba96eb926eb7a6eb636eb4,
        0xc6eb356eb1e6eb076eaf06ead96eac26eaac6ea956ea7e6ea686ea516ea3b6ea,
        0x256ea0e6e9f86e9e26e9cc6e9b66e9a06e98a6e9746e95e6e9496e9336e91e6e,
        0x9086e8f36e8dd6e8c86e8b26e89d6e8886e8736e85e6e8496e8346e81f6e80a6,
        0xe7f66e7e16e7cc6e7b86e7a36e78f6e77a6e7666e7526e73e6e7296e7156e701,
        0x6e6ed6e6d96e6c66e6b26e69e6e68a6e6776e6636e6506e63c6e6296e6156e60,
        0x26e5ef6e5dc6e5c96e5b56e5a26e5906e57d6e56a6e5576e5446e5326e51f6e5,
        0x0d6e4fa6e4e86e4d56e4c36e4b16e49e6e48c6e47a6e4686e4566e4446e4326e,
        0x4206e40f6e3fd6e3eb6e3da6e3c86e3b76e3a56e3946e3826e3716e3606e34f6,
        0xe33e6e32c6e31b6e30b6e2fa6e2e96e2d86e2c76e2b76e2a66e2956e2856e274,
        0x6e2646e2536e2436e2336e2236e2126e2026e1f26e1e26e1d26e1c26e1b36e1a,
        0x36e1936e1836e1746e1646e1556e1456e1366e1266e1176e1086e0f96e0e96e0,
        0xda6e0cb6e0bc6e0ad6e09e6e08f6e0816e0726e0636e0556e0466e0376e0296e,
        0x01a6e00c6dffe6dfef6dfe16dfd36dfc56dfb76dfa96df9b6df8d6df7f6df716,
        0xdf636df566df486df3a6df2d6df1f6df126df046def76dee96dedc6decf6dec2,
        0x6deb56dea86de9a6de8e6de816de746de676de5a6de4d6de416de346de276de1,
        0xb6de0e6de026ddf66dde96dddd6ddd16ddc56ddb86ddac6dda06dd946dd886dd,
        0x7d6dd716dd656dd596dd4d6dd426dd366dd2b6dd1f6dd146dd086dcfd6dcf26d,
        0xce76dcdb6dcd06dcc56dcba6dcaf6dca46dc996dc8e6dc846dc796dc6e6dc636,
        0xdc596dc4e6dc446dc396dc2f6dc256dc1a6dc106dc066dbfc6dbf16dbe76dbdd,
        0x6dbd36dbca6dbc06dbb66dbac6dba26db996db8f6db856db7c6db726db696db6,
        0x06db566db4d6db446db3b6db326db286db1f6db166db0d6db056dafc6daf36da,
        0xea6dae26dad96dad06dac86dabf6dab76daae6daa66da9e6da966da8d6da856d,
        0xa7d6da756da6d6da656da5d6da556da4e6da466da3e6da366da2f6da276da206,
        0xda186da116da0a6da026d9fb6d9f46d9ed6d9e66d9de6d9d76d9d06d9ca6d9c3,
        0x6d9bc6d9b56d9ae6d9a86d9a16d99b6d9946d98e6d9876d9816d97b6d9746d96,
        0xe6d9686d9626d95c6d9566d9506d94a6d9446d93e6d9386d9336d92d6d9286d9,
        0x226d91c6d9176d9126d90c6d9076d9026d8fc6d8f76d8f26d8ed6d8e86d8e36d,
        0x8de6d8da6d8d56d8d06d8cb6d8c76d8c26d8be6d8b96d8b56d8b06d8ac6d8a86,
        0xd8a36d89f6d89b6d8976d8936d88f6d88b6d8876d8846d8806d87c6d8796d875,
        0x6d8716d86e6d86a6d8676d8646d8606d85d6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8456d8436d8406d83d6d83b6d8386d8366d8336d8316d82f6d82c6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 194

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
        checkHeight grid (reachTick 150 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 194 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 194 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 194 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 194 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P194
