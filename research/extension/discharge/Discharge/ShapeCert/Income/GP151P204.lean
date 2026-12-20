import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007aff67afd67afa37af5b7aeff7ae937ae127ad827ace27ac327ab747aaa,
        0xa7a9d37a8f27a8067a7137a6187a5167a40e7a3017a1f07a0dc79fc479eaa79d,
        0x8e79c7279b5479a3679917797f9796dc795c0794a47938b792727915c7904778,
        0xf3478e2378d1478c0778afd789f6788f0787ec786eb785ed784f1783f8783007,
        0x820c7811a7802a77f3d77e5277d6977c8377b9f77abd779de77901778267774e,
        0x77677775a3774d17740177333772677719d770d67701076f4c76e8976dc976d0,
        0xb76c4e76b9376ada76a237696d768b97680776756766a7765fa7654e764a3763,
        0xfb76353762ad7620976165760c47602375f8475ee775e4b75daf75d1675c7d75,
        0xbe675b5075abb75a27759957590375873757e475756756c97563e755b3755297,
        0x54a075419753927530c752887520475181750ff7507e74ffe74f7f74f0174e84,
        0x74e0774d8c74d1174c9774c1e74ba574b2e74ab774a41749cc74958748e47487,
        0x1747ff7478e7471d746ad7463e745cf74561744f4744877441c743b074346742,
        0xdc742727420a741a27413a740d37406d7400873fa273f3e73eda73e7773e1473,
        0xdb273d5073cef73c8e73c2e73bcf73b7073b1173ab373a56739f97399d739417,
        0x38e57388a73830737d67377c73723736ca736727361a735c37356c73516734c0,
        0x7346a73415733c07336c73318732c5732727321f731cd7317b7312a730d97308,
        0x87303872fe872f9872f4972efa72eac72e5e72e1072dc372d7672d2a72cdd72c,
        0x9172c4672bfb72bb072b6572b1b72ad172a8772a3e729f5729ad729647291c72,
        0x8d57288d7284672800727b9727737272d726e8726a37265e72619725d5725917,
        0x254d72509724c67248372440723fe723bc7237a72338722f7722b67227572235,
        0x721f4721b47217572135720f6720b7720787203971ffb71fbd71f7f71f4271f0,
        0x471ec771e8a71e4e71e1171dd571d9971d5e71d2271ce771cac71c7171c3671b,
        0xfc71bc271b8871b4e71b1571adb71aa271a6971a31719f8719c0719887195071,
        0x918718e1718aa718737183c71805717cf71798717627172c716f7716c17168c7,
        0x165771622715ed715b871584715507151c714e8714b4714817144d7141a713e7,
        0x713b4713827134f7131d712eb712b9712877125571224711f3711c2711917116,
        0x07112f710ff710ce7109e7106e7103e7100f70fdf70fb070f8170f5270f2370e,
        0xf470ec570e9770e6970e3a70e0c70dde70db170d8370d5670d2870cfb70cce70,
        0xca170c7570c4870c1c70bef70bc370b9770b6b70b4070b1470ae970abd70a927,
        0x0a6770a3c70a11709e7709bc70992709677093d70913708e9708c0708967086d,
        0x708437081a707f1707c87079f707767074e70725706fd706d4706ac706847065,
        0xc706357060d705e5705be70597705707054870521704fb704d4704ad70487704,
        0x607043a70414703ee703c8703a27037c70357703317030c702e7702c27029c70,
        0x278702537022e70209701e5701c07019c7017870154701307010c700e8700c47,
        0x00a17007d7005a70037700136fff06ffcd6ffab6ff886ff656ff426ff206fefe,
        0x6fedb6feb96fe976fe756fe536fe316fe106fdee6fdcc6fdab6fd8a6fd686fd4,
        0x76fd266fd056fce46fcc46fca36fc826fc626fc416fc216fc016fbe16fbc16fb,
        0xa16fb816fb616fb416fb226fb026fae36fac46faa46fa856fa666fa476fa286f,
        0xa096f9eb6f9cc6f9ad6f98f6f9716f9526f9346f9166f8f86f8da6f8bc6f89e6,
        0xf8806f8636f8456f8286f80a6f7ed6f7d06f7b36f7966f7796f75c6f73f6f722,
        0x6f7056f6e96f6cc6f6b06f6936f6776f65b6f63f6f6236f6076f5eb6f5cf6f5b,
        0x36f5986f57c6f5606f5456f52a6f50e6f4f36f4d86f4bd6f4a26f4876f46c6f4,
        0x516f4376f41c6f4026f3e76f3cd6f3b26f3986f37e6f3646f34a6f3306f3166f,
        0x2fc6f2e26f2c96f2af6f2956f27c6f2636f2496f2306f2176f1fe6f1e56f1cc6,
        0xf1b36f19a6f1816f1686f1506f1376f11f6f1066f0ee6f0d56f0bd6f0a56f08d,
        0x6f0756f05d6f0456f02d6f0156effe6efe66efcf6efb76efa06ef886ef716ef5,
        0xa6ef436ef2b6ef146eefd6eee66eed06eeb96eea26ee8b6ee756ee5e6ee486ee,
        0x316ee1b6ee056edef6edd86edc26edac6ed966ed806ed6b6ed556ed3f6ed296e,
        0xd146ecfe6ece96ecd36ecbe6eca96ec936ec7e6ec696ec546ec3f6ec2a6ec156,
        0xec016ebec6ebd76ebc36ebae6eb996eb856eb716eb5c6eb486eb346eb206eb0c,
        0x6eaf86eae46ead06eabc6eaa86ea946ea816ea6d6ea596ea466ea326ea1f6ea0,
        0xc6e9f86e9e56e9d26e9bf6e9ac6e9996e9866e9736e9606e94d6e93b6e9286e9,
        0x156e9036e8f06e8de6e8cc6e8b96e8a76e8956e8836e8716e85f6e84d6e83b6e,
        0x8296e8176e8056e7f36e7e26e7d06e7bf6e7ad6e79c6e78a6e7796e7686e7576,
        0xe7456e7346e7236e7126e7016e6f06e6e06e6cf6e6be6e6ad6e69d6e68c6e67c,
        0x6e66b6e65b6e64a6e63a6e62a6e61a6e60a6e5f96e5e96e5d96e5ca6e5ba6e5a,
        0xa6e59a6e58a6e57b6e56b6e55b6e54c6e53d6e52d6e51e6e50e6e4ff6e4f06e4,
        0xe16e4d26e4c36e4b46e4a56e4966e4876e4786e46a6e45b6e44c6e43e6e42f6e,
        0x4216e4126e4046e3f66e3e76e3d96e3cb6e3bd6e3af6e3a16e3936e3856e3776,
        0xe3696e35b6e34e6e3406e3326e3256e3176e30a6e2fc6e2ef6e2e26e2d56e2c7,
        0x6e2ba6e2ad6e2a06e2936e2866e2796e26c6e25f6e2536e2466e2396e22d6e22,
        0x06e2146e2076e1fb6e1ee6e1e26e1d66e1ca6e1be6e1b16e1a56e1996e18d6e1,
        0x826e1766e16a6e15e6e1526e1476e13b6e1306e1246e1196e10d6e1026e0f66e,
        0x0eb6e0e06e0d56e0ca6e0bf6e0b46e0a96e09e6e0936e0886e07d6e0736e0686,
        0xe05d6e0536e0486e03e6e0336e0296e01f6e0146e00a6e0006dff66dfec6dfe2,
        0x6dfd86dfce6dfc46dfba6dfb06dfa66df9d6df936df8a6df806df766df6d6df6,
        0x46df5a6df516df486df3f6df356df2c6df236df1a6df116df086df006def76de,
        0xee6dee56dedd6ded46decb6dec36deba6deb26deaa6dea16de996de916de896d,
        0xe816de796de706de696de616de596de516de496de416de3a6de326de2b6de236,
        0xde1c6de146de0d6de056ddfe6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb86ddb16ddab6dda46dd9d6dd976dd906dd8a6dd846dd7d6dd776dd7,
        0x16dd6b6dd656dd5e6dd586dd526dd4d6dd476dd416dd3b6dd356dd306dd2a6dd,
        0x246dd1f6dd196dd146dd0f6dd096dd046dcff6dcfa6dcf56dcef6dcea6dce66d,
        0xce16dcdc6dcd76dcd26dccd6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc586dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc396dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7affb7afe67afbd7af7f7af2d7aec97ae527adca7ad317ac897abd27ab0e7aa3,
        0xe7a9627a87b7a78c7a6947a5967a4917a3877a2777a1657a04f79f3679e1b79c,
        0xff79be179ac3799a579887797697964d7953179417792fd791e6790d078fbc78,
        0xeaa78d9b78c8d78b8178a78789727886d7876b7866b7856e784747837b782857,
        0x8192780a177fb277ec677ddd77cf577c1077b2d77a4d7796f77893777b9776e2,
        0x7760d7753a774697739a772cd77202771397707276fad76eea76e2976d6976ca,
        0xc76bf076b3676a7e769c87691376860767ae766fe76650765a3764f87644f763,
        0xa6763007625b761b7761147607375fd475f3575e9875dfd75d6275cc975c3175,
        0xb9a75b0575a71759de7594c758bb7582c7579d7570f75683755f87556e754e47,
        0x545c753d57534f752ca75246751c275140750bf7503e74fbf74f4074ec274e45,
        0x74dc974d4e74cd474c5a74be174b6a74af274a7c74a07749927491e748ab7483,
        0x8747c674755746e57467574606745987452a744be74451743e67437b74311742,
        0xa77423e741d67416e74107740a07403a73fd573f7073f0c73ea873e4573de373,
        0xd8173d1f73cbf73c5e73bfe73b9f73b4073ae273a8573a27739cb7396e739137,
        0x38b77385d73802737a97374f736f67369e73646735ef7359873541734eb73495,
        0x73440733eb7339673342732ef7329b73249731f6731a47315273101730b07306,
        0x07301072fc072f7172f2272ed372e8572e3772dea72d9d72d5072d0372cb772c,
        0x6b72c2072bd572b8a72b4072af672aac72a6372a1a729d17298972940728f972,
        0x8b17286a72823727dc72796727507270b726c5726807263b725f7725b37256f7,
        0x252b724e8724a5724627241f723dd7239b7235972318722d6722967225572214,
        0x721d4721947215572115720d672097720597201a71fdc71f9e71f6071f2371ee,
        0x671ea971e6c71e3071df371db771d7b71d4071d0471cc971c8e71c5471c1971b,
        0xdf71ba571b6b71b3171af871abf71a8671a4d71a14719dc719a47196c7193471,
        0x8fd718c57188e7185771820717ea717b37177d7174771712716dc716a6716717,
        0x163c71607715d37159e7156a7153671502714ce7149a714677143471401713ce,
        0x7139b713687133671304712d2712a07126e7123d7120b711da711a9711787114,
        0x871117710e7710b671086710567102770ff770fc870f9870f6970f3a70f0b70e,
        0xdd70eae70e8070e5170e2370df570dc870d9a70d6c70d3f70d1270ce570cb870,
        0xc8b70c5e70c3270c0670bd970bad70b8170b5670b2a70afe70ad370aa870a7d7,
        0x0a5270a27709fc709d1709a77097d7095270928708fe708d5708ab7088170858,
        0x7082f70805707dc707b37078b707627073970711706e9706c070698706707064,
        0x970621705f9705d2705aa705837055c705357050e704e7704c17049a70474704,
        0x4d7042770401703db703b57038f7036a703447031f702f9702d4702af7028a70,
        0x265702407021c701f7701d3701ae7018a70166701427011e700fa700d6700b37,
        0x008f7006c7004870025700026ffdf6ffbc6ff996ff766ff546ff316ff0f6feec,
        0x6feca6fea86fe866fe646fe426fe206fdff6fddd6fdbc6fd9a6fd796fd586fd3,
        0x76fd166fcf56fcd46fcb36fc936fc726fc526fc316fc116fbf16fbd16fbb16fb,
        0x916fb716fb516fb326fb126faf36fad36fab46fa956fa766fa576fa386fa196f,
        0x9fa6f9db6f9bd6f99e6f9806f9616f9436f9256f9076f8e96f8cb6f8ad6f88f6,
        0xf8726f8546f8366f8196f7fc6f7de6f7c16f7a46f7876f76a6f74d6f7306f714,
        0x6f6f76f6da6f6be6f6a26f6856f6696f64d6f6316f6156f5f96f5dd6f5c16f5a,
        0x56f58a6f56e6f5536f5376f51c6f5016f4e66f4ca6f4af6f4956f47a6f45f6f4,
        0x446f4296f40f6f3f46f3da6f3bf6f3a56f38b6f3716f3576f33d6f3236f3096f,
        0x2ef6f2d56f2bc6f2a26f2896f26f6f2566f23d6f2236f20a6f1f16f1d86f1bf6,
        0xf1a66f18d6f1756f15c6f1436f12b6f1126f0fa6f0e26f0c96f0b16f0996f081,
        0x6f0696f0516f0396f0216f00a6eff26efda6efc36efab6ef946ef7d6ef656ef4,
        0xe6ef376ef206ef096eef26eedb6eec46eead6ee976ee806ee6a6ee536ee3d6ee,
        0x266ee106edfa6ede36edcd6edb76eda16ed8b6ed756ed606ed4a6ed346ed1f6e,
        0xd096ecf46ecde6ecc96ecb36ec9e6ec896ec746ec5f6ec4a6ec356ec206ec0b6,
        0xebf66ebe16ebcd6ebb86eba46eb8f6eb7b6eb666eb526eb3e6eb2a6eb166eb02,
        0x6eaee6eada6eac66eab26ea9e6ea8a6ea776ea636ea506ea3c6ea296ea156ea0,
        0x26e9ef6e9dc6e9c86e9b56e9a26e98f6e97c6e96a6e9576e9446e9316e91f6e9,
        0x0c6e8fa6e8e76e8d56e8c26e8b06e89e6e88c6e87a6e8686e8566e8446e8326e,
        0x8206e80e6e7fc6e7eb6e7d96e7c76e7b66e7a46e7936e7826e7706e75f6e74e6,
        0xe73d6e72c6e71b6e70a6e6f96e6e86e6d76e6c66e6b66e6a56e6946e6846e673,
        0x6e6636e6536e6426e6326e6226e6126e6026e5f16e5e16e5d16e5c26e5b26e5a,
        0x26e5926e5826e5736e5636e5546e5446e5356e5256e5166e5076e4f86e4e86e4,
        0xd96e4ca6e4bb6e4ac6e49d6e48e6e4806e4716e4626e4546e4456e4366e4286e,
        0x4196e40b6e3fd6e3ee6e3e06e3d26e3c46e3b66e3a86e39a6e38c6e37e6e3706,
        0xe3626e3556e3476e3396e32c6e31e6e3116e3036e2f66e2e86e2db6e2ce6e2c1,
        0x6e2b46e2a76e2996e28d6e2806e2736e2666e2596e24c6e2406e2336e2266e21,
        0xa6e20d6e2016e1f56e1e86e1dc6e1d06e1c46e1b86e1ab6e19f6e1936e1876e1,
        0x7c6e1706e1646e1586e14d6e1416e1356e12a6e11e6e1136e1076e0fc6e0f16e,
        0x0e66e0da6e0cf6e0c46e0b96e0ae6e0a36e0986e08d6e0836e0786e06d6e0636,
        0xe0586e04d6e0436e0386e02e6e0246e0196e00f6e0056dffb6dff16dfe76dfdd,
        0x6dfd36dfc96dfbf6dfb56dfab6dfa26df986df8e6df856df7b6df726df686df5,
        0xf6df566df4c6df436df3a6df316df286df1f6df166df0d6df046defb6def26de,
        0xea6dee16ded86ded06dec76debf6deb66deae6dea66de9d6de956de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4d6de456de3e6de366de2e6de276de1f6,
        0xde186de106de096de026ddfb6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc2,
        0x6ddbb6ddb56ddae6dda76dda16dd9a6dd946dd8d6dd876dd806dd7a6dd746dd6,
        0xe6dd686dd616dd5b6dd556dd4f6dd4a6dd446dd3e6dd386dd326dd2d6dd276dd,
        0x226dd1c6dd176dd116dd0c6dd076dd016dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd56dcd06dccb6dcc76dcc26dcbd6dcb96dcb56dcb06dcac6dca86,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 204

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
        checkHeight grid (reachTick 151 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 204 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 204 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 204 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 204 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P204
