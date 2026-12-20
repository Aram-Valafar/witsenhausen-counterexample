import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bfa79bea79bce79ba879b7779b3c79af679aa679a4d799eb7997f7990,
        0xc798907980c79781796ef79656795b8795147946a793bc7930a7925379198790,
        0xda7901978f5578e8e78dc578cfb78c2f78b6278a93789c3788f3788227875078,
        0x67e785ad784db78409783387826778197780c777ff777f2977e5b77d8e77cc27,
        0x7bf777b2d77a657799d778d6778117774c77689775c7775077744777389772cc,
        0x77211771567709d76fe676f2f76e7a76dc676d1476c6376bb376b0476a57769a,
        0xb7690076857767af7670776662765bd7651a76478763d77633776298761fb761,
        0x5f760c47602a75f9175ef975e6375dcd75d3975ca575c1375b8175af175a6275,
        0x9d475947758ba7582f757a57571b756937560c75585754ff7547b753f7753747,
        0x52f275271751f175171750f37507574ff874f7c74f0074e8674e0c74d9374d1b,
        0x74ca374c2d74bb774b4274acd74a59749e674974749027489174821747b17474,
        0x2746d474667745fa7458d74522744b77444c743e27437974311742a874241741,
        0xda741747410e740a97404573fe173f7d73f1a73eb873e5673df573d9473d3473,
        0xcd473c7573c1673bb873b5a73afd73aa173a44739e97398d73932738d87387e7,
        0x3825737cc737737371b736c37366c73615735bf7356973514734bf7346a73416,
        0x733c27336e7331b732c97327673225731d37318273131730e1730917304172ff,
        0x272fa372f5572f0772eb972e6b72e1e72dd172d8572d3972ced72ca272c5772c,
        0x0c72bc272b7872b2e72ae572a9c72a5372a0a729c27297a72933728ec728a572,
        0x85e72818727d27278c7274672701726bc7267872634725f0725ac72568725257,
        0x24e2724a07245d7241b723d9723987235672315722d4722947225472214721d4,
        0x721947215572116720d7720997205a7201c71fde71fa171f6371f2671ee971ea,
        0xd71e7071e3471df871dbc71d8171d4671d0b71cd071c9571c5b71c2071be671b,
        0xad71b7371b3a71b0071ac771a8f71a5671a1e719e6719ae719767193f7190771,
        0x8d071899718627182c717f5717bf71789717547171e716e8716b37167e716497,
        0x1615715e0715ac715787154471510714dc714a9714767144371410713dd713aa,
        0x713787134671314712e2712b07127e7124d7121c711eb711ba71189711587112,
        0x8710f8710c87109871068710387100970fd970faa70f7b70f4c70f1e70eef70e,
        0xc170e9270e6470e3670e0870ddb70dad70d8070d5270d2570cf870ccc70c9f70,
        0xc7270c4670c1a70bed70bc170b9670b6a70b3e70b1370ae770abc70a9170a667,
        0x0a3c70a11709e6709bc70992709687093e70914708ea708c0708977086d70844,
        0x7081b707f2707c9707a0707787074f70727706ff706d6706ae706867065f7063,
        0x77060f705e8705c170599705727054b70525704fe704d7704b17048a70464704,
        0x3e70418703f2703cc703a6703817035b7033670310702eb702c6702a17027c70,
        0x257702337020e701ea701c5701a17017d701597013570111700ee700ca700a67,
        0x0083700607003d700196fff66ffd46ffb16ff8e6ff6b6ff496ff266ff046fee2,
        0x6fec06fe9e6fe7c6fe5a6fe386fe176fdf56fdd46fdb26fd916fd706fd4f6fd2,
        0xe6fd0d6fcec6fccb6fcab6fc8a6fc6a6fc496fc296fc096fbe96fbc96fba96fb,
        0x896fb696fb4a6fb2a6fb0b6faeb6facc6faad6fa8e6fa6e6fa506fa316fa126f,
        0x9f36f9d56f9b66f9986f9796f95b6f93d6f91f6f9016f8e36f8c56f8a76f8896,
        0xf86c6f84e6f8316f8136f7f66f7d96f7bc6f79f6f7826f7656f7486f72b6f70f,
        0x6f6f26f6d66f6b96f69d6f6816f6656f6486f62c6f6106f5f56f5d96f5bd6f5a,
        0x16f5866f56a6f54f6f5346f5186f4fd6f4e26f4c76f4ac6f4916f4766f45c6f4,
        0x416f4266f40c6f3f16f3d76f3bd6f3a26f3886f36e6f3546f33a6f3206f3066f,
        0x2ed6f2d36f2b96f2a06f2866f26d6f2546f23a6f2216f2086f1ef6f1d66f1bd6,
        0xf1a46f18c6f1736f15a6f1426f1296f1116f0f86f0e06f0c86f0b06f0986f080,
        0x6f0686f0506f0386f0206f0096eff16efd96efc26efaa6ef936ef7c6ef656ef4,
        0xd6ef366ef1f6ef086eef16eeda6eec46eead6ee966ee806ee696ee536ee3c6ee,
        0x266ee106edf96ede36edcd6edb76eda16ed8b6ed756ed606ed4a6ed346ed1f6e,
        0xd096ecf46ecde6ecc96ecb46ec9e6ec896ec746ec5f6ec4a6ec356ec206ec0c6,
        0xebf76ebe26ebcd6ebb96eba46eb906eb7c6eb676eb536eb3f6eb2b6eb176eb02,
        0x6eaee6eadb6eac76eab36ea9f6ea8b6ea786ea646ea516ea3d6ea2a6ea176ea0,
        0x36e9f06e9dd6e9ca6e9b76e9a46e9916e97e6e96b6e9586e9466e9336e9206e9,
        0x0e6e8fb6e8e96e8d66e8c46e8b26e8a06e88d6e87b6e8696e8576e8456e8346e,
        0x8226e8106e7fe6e7ed6e7db6e7c96e7b86e7a66e7956e7846e7726e7616e7506,
        0xe73f6e72e6e71d6e70c6e6fb6e6ea6e6d96e6c96e6b86e6a76e6976e6866e676,
        0x6e6656e6556e6456e6346e6246e6146e6046e5f46e5e46e5d46e5c46e5b46e5a,
        0x46e5956e5856e5756e5666e5566e5476e5376e5286e5196e5096e4fa6e4eb6e4,
        0xdc6e4cd6e4be6e4af6e4a06e4916e4826e4746e4656e4566e4486e4396e42b6e,
        0x41c6e40e6e3ff6e3f16e3e36e3d56e3c76e3b86e3aa6e39c6e38f6e3816e3736,
        0xe3656e3576e34a6e33c6e32e6e3216e3136e3066e2f96e2eb6e2de6e2d16e2c4,
        0x6e2b76e2a96e29c6e28f6e2836e2766e2696e25c6e24f6e2436e2366e2296e21,
        0xd6e2106e2046e1f86e1eb6e1df6e1d36e1c76e1ba6e1ae6e1a26e1966e18a6e1,
        0x7f6e1736e1676e15b6e1506e1446e1386e12d6e1216e1166e10a6e0ff6e0f46e,
        0x0e96e0dd6e0d26e0c76e0bc6e0b16e0a66e09b6e0906e0866e07b6e0706e0666,
        0xe05b6e0506e0466e03b6e0316e0276e01c6e0126e0086dffe6dff46dfea6dfe0,
        0x6dfd66dfcc6dfc26dfb86dfae6dfa56df9b6df916df886df7e6df756df6b6df6,
        0x26df596df4f6df466df3d6df346df2b6df226df196df106df076defe6def56de,
        0xec6dee46dedb6ded36deca6dec16deb96deb16dea86dea06de986de906de876d,
        0xe7f6de776de6f6de676de5f6de586de506de486de406de396de316de296de226,
        0xde1a6de136de0c6de046ddfd6ddf66ddef6dde86dde16ddda6ddd36ddcc6ddc5,
        0x6ddbe6ddb76ddb16ddaa6dda36dd9d6dd966dd906dd896dd836dd7d6dd766dd7,
        0x06dd6a6dd646dd5e6dd586dd526dd4c6dd466dd406dd3a6dd356dd2f6dd296dd,
        0x246dd1e6dd196dd136dd0e6dd096dd046dcfe6dcf96dcf46dcef6dcea6dce56d,
        0xce06dcdb6dcd66dcd26dccd6dcc86dcc46dcbf6dcbb6dcb66dcb26dcae6dca96,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc816dc7e6dc7a6dc76,
        0x6dc736dc6f6dc6c6dc686dc656dc626dc5f6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc476dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfd79bf279bdc79bbb79b8f79b5979b1979ace79a7a79a1c799b579945798c,
        0xe7984e797c679738796a27960779566794bf7941379362792ae791f579138790,
        0x7978fb678ef178e2978d6078c9478bc878af978a2a7895a78889787b8786e778,
        0x6157854378472783a0782cf781fe7812e7805e77f9077ec277df477d2877c5c7,
        0x7b9277ac877a007793977873777ae776ea7762877566774a6773e87732a7726e,
        0x771b3770f97704176f8a76ed476e2076d6d76cbb76c0a76b5b76aad76a017695,
        0x5768ab768027675b766b47660f7656b764c87642776387762e776249761ad761,
        0x117607675fdd75f4575eae75e1775d8275cef75c5c75bca75b3975aa975a1b75,
        0x98d7590075874757ea75760756d77564f755c875542754bd75439753b5753337,
        0x52b175231751b175132750b37503674fba74f3e74ec374e4974dcf74d5774cdf,
        0x74c6874bf274b7c74b0774a9374a20749ad7493b748ca74859747e97477a7470,
        0xb7469d74630745c374557744ec7448174417743ae74345742dc742757420e741,
        0xa774141740dc740777401373faf73f4c73ee973e8773e2573dc473d6473d0473,
        0xca573c4673be773b8973b2c73acf73a7273a16739bb7396073905738ab738517,
        0x37f87379f73747736ef7369873641735ea735947353e734e97349473440733ec,
        0x7339873345732f27329f7324d731fc731aa7315973109730b9730697301a72fc,
        0xb72f7c72f2e72ee072e9272e4572df872dab72d5f72d1372cc872c7c72c3172b,
        0xe772b9d72b5372b0972ac072a7772a2e729e67299e729567290f728c87288172,
        0x83b727f5727af7276972724726df7269a7265672611725ce7258a72547725047,
        0x24c17247e7243c723fa723b87237772336722f5722b47227472234721f4721b4,
        0x7217572135720f7720b8720797203b71ffd71fc071f8271f4571f0871ecb71e8,
        0xf71e5271e1671dda71d9f71d6371d2871ced71cb271c7871c3d71c0371bc971b,
        0x9071b5671b1d71ae471aab71a7271a3a71a02719ca719927195a71923718ec71,
        0x8b57187e7184771811717da717a47176e7173971703716ce71699716647162f7,
        0x15fa715c6715927155e7152a714f6714c37148f7145c71429713f6713c471391,
        0x7135f7132d712fb712c971297712667123471203711d2711a171171711407111,
        0x0710e0710b071080710507102070ff170fc270f9370f6470f3570f0670ed870e,
        0xa970e7b70e4d70e1f70df170dc470d9670d6970d3c70d0f70ce270cb570c8970,
        0xc5c70c3070c0370bd770bab70b8070b5470b2970afd70ad270aa770a7c70a517,
        0x0a26709fc709d1709a77097d7095370929708ff708d5708ac708827085970830,
        0x70806707de707b57078c707637073b70713706ea706c27069a706737064b7062,
        0x3705fc705d4705ad705867055f7053870511704ea704c47049d7047770451704,
        0x2b70405703df703b9703937036e7034870323702fe702d9702b47028f7026a70,
        0x24570221701fc701d8701b37018f7016b7014770123700ff700dc700b8700957,
        0x00717004e7002b700086ffe56ffc26ff9f6ff7d6ff5a6ff386ff156fef36fed1,
        0x6feaf6fe8d6fe6b6fe496fe276fe066fde46fdc36fda16fd806fd5f6fd3e6fd1,
        0xd6fcfc6fcdc6fcbb6fc9a6fc7a6fc596fc396fc196fbf96fbd96fbb96fb996fb,
        0x796fb596fb3a6fb1a6fafb6fadb6fabc6fa9d6fa7e6fa5f6fa406fa216fa036f,
        0x9e46f9c56f9a76f9886f96a6f94c6f92e6f9106f8f26f8d46f8b66f8986f87b6,
        0xf85d6f8406f8226f8056f7e86f7ca6f7ad6f7906f7736f7576f73a6f71d6f700,
        0x6f6e46f6c76f6ab6f68f6f6736f6566f63a6f61e6f6026f5e76f5cb6f5af6f59,
        0x46f5786f55d6f5416f5266f50b6f4f06f4d46f4b96f49f6f4846f4696f44e6f4,
        0x346f4196f3fe6f3e46f3ca6f3af6f3956f37b6f3616f3476f32d6f3136f2f96f,
        0x2e06f2c66f2ad6f2936f27a6f2606f2476f22e6f2156f1fc6f1e36f1ca6f1b16,
        0xf1986f17f6f1676f14e6f1356f11d6f1056f0ec6f0d46f0bc6f0a46f08c6f074,
        0x6f05c6f0446f02c6f0146effd6efe56efce6efb66ef9f6ef876ef706ef596ef4,
        0x26ef2b6ef146eefd6eee66eecf6eeb86eea26ee8b6ee746ee5e6ee476ee316ee,
        0x1b6ee056edee6edd86edc26edac6ed966ed806ed6b6ed556ed3f6ed2a6ed146e,
        0xcfe6ece96ecd46ecbe6eca96ec946ec7f6ec6a6ec556ec406ec2b6ec166ec016,
        0xebec6ebd86ebc36ebaf6eb9a6eb866eb716eb5d6eb496eb356eb216eb0c6eaf8,
        0x6eae56ead16eabd6eaa96ea956ea826ea6e6ea5b6ea476ea346ea206ea0d6e9f,
        0xa6e9e66e9d36e9c06e9ad6e99a6e9876e9746e9626e94f6e93c6e92a6e9176e9,
        0x046e8f26e8e06e8cd6e8bb6e8a96e8976e8846e8726e8606e84e6e83c6e82b6e,
        0x8196e8076e7f56e7e46e7d26e7c16e7af6e79e6e78c6e77b6e76a6e7596e7476,
        0xe7366e7256e7146e7036e6f36e6e26e6d16e6c06e6b06e69f6e68e6e67e6e66e,
        0x6e65d6e64d6e63c6e62c6e61c6e60c6e5fc6e5ec6e5dc6e5cc6e5bc6e5ac6e59,
        0xd6e58d6e57d6e56e6e55e6e54e6e53f6e5306e5206e5116e5026e4f36e4e36e4,
        0xd46e4c56e4b66e4a76e4996e48a6e47b6e46c6e45e6e44f6e4406e4326e4236e,
        0x4156e4076e3f86e3ea6e3dc6e3ce6e3c06e3b16e3a36e3966e3886e37a6e36c6,
        0xe35e6e3506e3436e3356e3286e31a6e30d6e2ff6e2f26e2e56e2d76e2ca6e2bd,
        0x6e2b06e2a36e2966e2896e27c6e26f6e2626e2566e2496e23c6e2306e2236e21,
        0x76e20a6e1fe6e1f16e1e56e1d96e1cd6e1c16e1b46e1a86e19c6e1906e1856e1,
        0x796e16d6e1616e1556e14a6e13e6e1336e1276e11c6e1106e1056e0f96e0ee6e,
        0x0e36e0d86e0cd6e0c26e0b76e0ac6e0a16e0966e08b6e0806e0766e06b6e0606,
        0xe0566e04b6e0416e0366e02c6e0226e0176e00d6e0036dff96dfef6dfe56dfdb,
        0x6dfd16dfc76dfbd6dfb36dfa96dfa06df966df8c6df836df796df706df676df5,
        0xd6df546df4b6df416df386df2f6df266df1d6df146df0b6df026defa6def16de,
        0xe86dedf6ded76dece6dec66debd6deb56deac6dea46de9c6de946de8b6de836d,
        0xe7b6de736de6b6de636de5b6de546de4c6de446de3c6de356de2d6de266de1e6,
        0xde176de0f6de086de016ddfa6ddf26ddeb6dde46dddd6ddd66ddcf6ddc86ddc1,
        0x6ddbb6ddb46ddad6dda76dda06dd996dd936dd8c6dd866dd806dd796dd736dd6,
        0xd6dd676dd616dd5b6dd556dd4f6dd496dd436dd3d6dd386dd326dd2c6dd276dd,
        0x216dd1c6dd166dd116dd0b6dd066dd016dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd46dccf6dccb6dcc66dcc26dcbd6dcb96dcb46dcb06dcab6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc7f6dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc636dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc426dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 199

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
        checkHeight grid (reachTick 151 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 199 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 199 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 199 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 199 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P199
