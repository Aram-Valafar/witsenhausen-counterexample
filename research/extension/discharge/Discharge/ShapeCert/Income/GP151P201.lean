import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f97a3e47a3c07a38f7a3507a3057a2ab7a2477a1d67a1597a0d27a04,
        0x179fa679f0279e5579da179ce579c2479b5c79a8e799bb798e57980a7972b796,
        0x4a795667948079398792ad791c2790d678fea78efd78e1078d2278c3578b4878,
        0xa5b78970788857879b786b2785ca784e3783fe7831978237781557807577f977,
        0x7eba77dde77d0577c2d77b5677a81779ae778dd7780d7773f77673775a8774df,
        0x77417773527728d771cb7710a7704b76f8d76ed176e1676d5e76ca676bf076b3,
        0xc76a89769d8769287687a767cd7672176677765ce7652776481763dc76339762,
        0x97761f676157760b87601b75f8075ee575e4c75db475d1d75c8775bf275b5f75,
        0xacc75a3b759ab7591c7588e7580175775756ea75660755d77554f754c8754427,
        0x53bd75338752b575233751b175131750b17503274fb474f3774ebb74e4074dc5,
        0x74d4b74cd274c5a74be374b6c74af674a8174a0d7499974926748b474842747d,
        0x174761746f27468374615745a87453b744cf74464743f97438f74325742bc742,
        0x54741ec741857411f740b97405473fef73f8b73f2773ec473e6173dff73d9e73,
        0xd3d73cdd73c7d73c1e73bbf73b6173b0373aa573a49739ec7399073935738da7,
        0x388073826737cc737737371b736c37366b73614735bd7356773511734bb73466,
        0x73412733bd7336a73316732c3732717321e731cd7317b7312a730d9730897303,
        0x972fea72f9b72f4c72efd72eaf72e6272e1472dc772d7b72d2e72ce272c9772c,
        0x4b72c0072bb672b6c72b2272ad872a8f72a46729fd729b57296d72925728de72,
        0x8967285072809727c37277d72737726f2726ad7266872624725e07259c725587,
        0x2515724d27248f7244c7240a723c8723877234572304722c3722827224272202,
        0x721c2721827214372104720c572086720487200a71fcc71f8e71f5171f1371ed,
        0x671e9a71e5d71e2171de571da971d6d71d3271cf771cbc71c8171c4771c0c71b,
        0xd271b9871b5f71b2571aec71ab371a7a71a4271a09719d171999719617192a71,
        0x8f2718bb718847184e71817717e1717aa717747173e71709716d37169e716697,
        0x1634715ff715cb71596715627152e714fa714c771493714607142d713fa713c7,
        0x713957136271330712fe712cc7129a712697123771206711d5711a4711737114,
        0x371112710e2710b271082710527102270ff370fc370f9470f6570f3670f0870e,
        0xd970eab70e7c70e4e70e2070df270dc570d9770d6a70d3c70d0f70ce270cb570,
        0xc8970c5c70c3070c0370bd770bab70b8070b5470b2870afd70ad170aa670a7b7,
        0x0a5070a25709fb709d0709a67097c7095270928708fe708d4708aa7088170857,
        0x7082e70805707dc707b37078a707627073970711706e9706c170699706717064,
        0x970621705fa705d2705ab705847055d705367050f704e8704c17049b70475704,
        0x4e7042870402703dc703b6703917036b7034570320702fb702d6702b17028c70,
        0x267702427021d701f9701d4701b07018c701687014470120700fc700d8700b57,
        0x00917006e7004b70027700046ffe16ffbe6ff9c6ff796ff566ff346ff116feef,
        0x6fecd6feab6fe896fe676fe456fe236fe026fde06fdbf6fd9d6fd7c6fd5b6fd3,
        0xa6fd196fcf86fcd76fcb76fc966fc756fc556fc356fc146fbf46fbd46fbb46fb,
        0x946fb756fb556fb356fb166faf66fad76fab86fa986fa796fa5a6fa3b6fa1d6f,
        0x9fe6f9df6f9c16f9a26f9846f9656f9476f9296f90b6f8ed6f8cf6f8b16f8936,
        0xf8766f8586f83b6f81d6f8006f7e36f7c56f7a86f78b6f76e6f7516f7356f718,
        0x6f6fb6f6df6f6c26f6a66f68a6f66d6f6516f6356f6196f5fd6f5e16f5c66f5a,
        0xa6f58e6f5736f5576f53c6f5216f5056f4ea6f4cf6f4b46f4996f47e6f4636f4,
        0x496f42e6f4146f3f96f3df6f3c46f3aa6f3906f3766f35c6f3426f3286f30e6f,
        0x2f46f2da6f2c16f2a76f28e6f2746f25b6f2416f2286f20f6f1f66f1dd6f1c46,
        0xf1ab6f1926f17a6f1616f1486f1306f1176f0ff6f0e76f0ce6f0b66f09e6f086,
        0x6f06e6f0566f03e6f0266f00f6eff76efdf6efc86efb06ef996ef826ef6a6ef5,
        0x36ef3c6ef256ef0e6eef76eee06eec96eeb36ee9c6ee856ee6f6ee586ee426ee,
        0x2b6ee156edff6ede96edd36edbc6eda66ed916ed7b6ed656ed4f6ed396ed246e,
        0xd0e6ecf96ece36ecce6ecb96eca36ec8e6ec796ec646ec4f6ec3a6ec256ec106,
        0xebfb6ebe76ebd26ebbd6eba96eb946eb806eb6c6eb576eb436eb2f6eb1b6eb07,
        0x6eaf36eadf6eacb6eab76eaa36ea906ea7c6ea686ea556ea416ea2e6ea1b6ea0,
        0x76e9f46e9e16e9ce6e9bb6e9a86e9956e9826e96f6e95c6e9496e9376e9246e9,
        0x116e8ff6e8ec6e8da6e8c86e8b56e8a36e8916e87f6e86d6e85b6e8496e8376e,
        0x8256e8136e8026e7f06e7de6e7cd6e7bb6e7aa6e7986e7876e7766e7646e7536,
        0xe7426e7316e7206e70f6e6fe6e6ed6e6dc6e6cc6e6bb6e6aa6e69a6e6896e679,
        0x6e6686e6586e6476e6376e6276e6176e6076e5f76e5e76e5d76e5c76e5b76e5a,
        0x76e5976e5886e5786e5686e5596e5496e53a6e52a6e51b6e50c6e4fd6e4ed6e4,
        0xde6e4cf6e4c06e4b16e4a26e4936e4856e4766e4676e4586e44a6e43b6e42d6e,
        0x41e6e4106e4026e3f36e3e56e3d76e3c96e3bb6e3ac6e39e6e3916e3836e3756,
        0xe3676e3596e34c6e33e6e3306e3236e3156e3086e2fa6e2ed6e2e06e2d36e2c5,
        0x6e2b86e2ab6e29e6e2916e2846e2776e26a6e25e6e2516e2446e2386e22b6e21,
        0xe6e2126e2066e1f96e1ed6e1e16e1d46e1c86e1bc6e1b06e1a46e1986e18c6e1,
        0x806e1746e1686e15d6e1516e1456e13a6e12e6e1236e1176e10c6e1006e0f56e,
        0x0ea6e0df6e0d46e0c86e0bd6e0b26e0a76e09c6e0926e0876e07c6e0716e0676,
        0xe05c6e0516e0476e03d6e0326e0286e01d6e0136e0096dfff6dff56dfeb6dfe1,
        0x6dfd76dfcd6dfc36dfb96dfaf6dfa56df9c6df926df896df7f6df766df6c6df6,
        0x36df596df506df476df3e6df356df2b6df226df196df106df086deff6def66de,
        0xed6dee46dedc6ded36decb6dec26deba6deb16dea96dea16de986de906de886d,
        0xe806de786de706de686de606de586de506de496de416de396de326de2a6de226,
        0xde1b6de146de0c6de056ddfe6ddf66ddef6dde86dde16ddda6ddd36ddcc6ddc5,
        0x6ddbe6ddb86ddb16ddaa6dda46dd9d6dd976dd906dd8a6dd836dd7d6dd776dd7,
        0x06dd6a6dd646dd5e6dd586dd526dd4c6dd466dd406dd3b6dd356dd2f6dd2a6dd,
        0x246dd1f6dd196dd146dd0e6dd096dd046dcff6dcf96dcf46dcef6dcea6dce56d,
        0xce06dcdc6dcd76dcd26dccd6dcc96dcc46dcbf6dcbb6dcb76dcb26dcae6dca96,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc816dc7e6dc7a6dc76,
        0x6dc736dc6f6dc6c6dc696dc656dc626dc5f6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc476dc446dc416dc3f6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fc7a3ee7a3d27a3a77a36f7a32a7a2d87a2797a20e7a1977a1157a08979ff,
        0x379f5479eab79dfb79d4379c8479bbf79af479a2479950798777979a796ba795,
        0xd7794f27940b79322792377914c7905f78f7278e8578d9878caa78bbe78ad178,
        0x9e5788fa7880f787257863d78556784707838b782a7781c5780e47800577f277,
        0x7e4b77d7177c9877bc177aeb77a177794577874777a5776d87760d775437747a,
        0x773b4772ef7722c7716a770aa76feb76f2e76e7376dba76d0176c4b76b9676ae,
        0x276a307697f768d07682376776766cc766227657a764d37642e7638a762e7762,
        0x46761a6761077606975fcd75f3275e9875dff75d6875cd275c3c75ba875b1575,
        0xa83759f375963758d475847757ba7572f756a47561b755927550b75484753ff7,
        0x537a752f675274751f275171750f17507174ff374f7674ef974e7d74e0274d88,
        0x74d0f74c9674c1e74ba774b3174abb74a47749d37495f748ed7487b7480a7479,
        0x97472a746ba7464c745de7457174505744997442e743c47435a742f174288742,
        0x20741b974152740ec740867402173fbd73f5973ef573e9373e3073dcf73d6d73,
        0xd0d73cad73c4d73bee73b9073b3273ad473a7773a1a739be7396373908738ad7,
        0x3853737f9737a073747736ef736977363f735e8735927353c734e6734917343c,
        0x733e77339373340732ed7329a73247731f5731a47315373102730b1730617301,
        0x172fc272f7372f2472ed672e8872e3b72dee72da172d5472d0872cbc72c7172c,
        0x2672bdb72b9172b4772afd72ab372a6a72a21729d9729917294972901728ba72,
        0x8737282c727e6727a07275a72715726cf7268b7264672602725be7257a725367,
        0x24f3724b07246e7242b723e9723a77236672324722e3722a37226272222721e2,
        0x721a27216372123720e4720a5720677202971feb71fad71f6f71f3271ef571eb,
        0x871e7b71e3f71e0371dc771d8b71d5071d1471cd971c9f71c6471c2a71bef71b,
        0xb571b7c71b4271b0971ad071a9771a5e71a26719ed719b57197d719467190e71,
        0x8d7718a07186971832717fc717c57178f7175971724716ee716b9716837164e7,
        0x161a715e5715b17157c7154871514714e1714ad7147a7144771413713e1713ae,
        0x7137b7134971317712e5712b371281712507121f711ed711bc7118c7115b7112,
        0xa710fa710ca7109a7106a7103a7100b70fdb70fac70f7d70f4e70f1f70ef070e,
        0xc270e9370e6570e3770e0970ddb70dae70d8070d5370d2670cf970ccc70c9f70,
        0xc7270c4670c1a70bed70bc170b9570b6a70b3e70b1270ae770abc70a9170a667,
        0x0a3b70a10709e6709bb70991709677093c70913708e9708bf708957086c70843,
        0x7081a707f1707c87079f707767074e70725706fd706d5706ac706857065d7063,
        0x57060d705e6705bf70597705707054970522704fb704d5704ae7048870461704,
        0x3b70415703ef703c9703a37037e70358703337030d702e8702c37029e7027970,
        0x254702307020b701e7701c27019e7017a70156701327010e700ea700c6700a37,
        0x00807005c70039700166fff36ffd06ffad6ff8a6ff686ff456ff236ff006fede,
        0x6febc6fe9a6fe786fe566fe346fe126fdf16fdcf6fdae6fd8d6fd6b6fd4a6fd2,
        0x96fd086fce86fcc76fca66fc866fc656fc456fc246fc046fbe46fbc46fba46fb,
        0x846fb656fb456fb256fb066fae76fac76faa86fa896fa6a6fa4b6fa2c6fa0d6f,
        0x9ee6f9d06f9b16f9936f9746f9566f9386f91a6f8fc6f8de6f8c06f8a26f8846,
        0xf8676f8496f82c6f80e6f7f16f7d46f7b76f79a6f77d6f7606f7436f7266f70a,
        0x6f6ed6f6d16f6b46f6986f67b6f65f6f6436f6276f60b6f5ef6f5d36f5b86f59,
        0xc6f5816f5656f54a6f52e6f5136f4f86f4dd6f4c26f4a76f48c6f4716f4566f4,
        0x3b6f4216f4066f3ec6f3d16f3b76f39d6f3836f3696f34f6f3356f31b6f3016f,
        0x2e76f2cd6f2b46f29a6f2816f2676f24e6f2356f21c6f2036f1ea6f1d16f1b86,
        0xf19f6f1866f16d6f1556f13c6f1246f10b6f0f36f0db6f0c26f0aa6f0926f07a,
        0x6f0626f04a6f0326f01b6f0036efeb6efd46efbc6efa56ef8d6ef766ef5f6ef4,
        0x86ef316ef1a6ef036eeec6eed56eebe6eea76ee916ee7a6ee636ee4d6ee376ee,
        0x206ee0a6edf46edde6edc86edb16ed9c6ed866ed706ed5a6ed446ed2f6ed196e,
        0xd036ecee6ecd96ecc36ecae6ec996ec846ec6e6ec596ec446ec306ec1b6ec066,
        0xebf16ebdc6ebc86ebb36eb9f6eb8a6eb766eb626eb4d6eb396eb256eb116eafd,
        0x6eae96ead56eac16eaad6ea996ea866ea726ea5f6ea4b6ea386ea246ea116e9f,
        0xe6e9ea6e9d76e9c46e9b16e99e6e98b6e9786e9656e9536e9406e92d6e91b6e9,
        0x086e8f66e8e36e8d16e8bf6e8ac6e89a6e8886e8766e8646e8526e8406e82e6e,
        0x81c6e80a6e7f96e7e76e7d56e7c46e7b26e7a16e7906e77e6e76d6e75c6e74b6,
        0xe7396e7286e7176e7066e6f66e6e56e6d46e6c36e6b36e6a26e6916e6816e670,
        0x6e6606e6506e63f6e62f6e61f6e60f6e5ff6e5ef6e5df6e5cf6e5bf6e5af6e59,
        0xf6e58f6e5806e5706e5606e5516e5426e5326e5236e5136e5046e4f56e4e66e4,
        0xd76e4c86e4b96e4aa6e49b6e48c6e47d6e46e6e4606e4516e4436e4346e4266e,
        0x4176e4096e3fa6e3ec6e3de6e3d06e3c26e3b46e3a56e3986e38a6e37c6e36e6,
        0xe3606e3526e3456e3376e32a6e31c6e30f6e3016e2f46e2e66e2d96e2cc6e2bf,
        0x6e2b26e2a56e2986e28b6e27e6e2716e2646e2576e24b6e23e6e2316e2256e21,
        0x86e20c6e1ff6e1f36e1e76e1da6e1ce6e1c26e1b66e1aa6e19e6e1926e1866e1,
        0x7a6e16e6e1626e1576e14b6e13f6e1346e1286e11d6e1116e1066e0fb6e0ef6e,
        0x0e46e0d96e0ce6e0c36e0b86e0ad6e0a26e0976e08c6e0816e0776e06c6e0616,
        0xe0576e04c6e0426e0376e02d6e0236e0186e00e6e0046dffa6dff06dfe66dfdc,
        0x6dfd26dfc86dfbe6dfb46dfaa6dfa16df976df8d6df846df7a6df716df676df5,
        0xe6df556df4b6df426df396df306df276df1e6df156df0c6df036defa6def26de,
        0xe96dee06ded86decf6dec66debe6deb56dead6dea56de9d6de946de8c6de846d,
        0xe7c6de746de6c6de646de5c6de546de4c6de456de3d6de356de2e6de266de1f6,
        0xde176de106de096de016ddfa6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc2,
        0x6ddbb6ddb46ddae6dda76dda06dd9a6dd936dd8d6dd866dd806dd7a6dd746dd6,
        0xd6dd676dd616dd5b6dd556dd4f6dd496dd436dd3e6dd386dd326dd2c6dd276dd,
        0x216dd1c6dd166dd116dd0c6dd066dd016dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd46dcd06dccb6dcc66dcc26dcbd6dcb96dcb46dcb06dcac6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 201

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
        checkHeight grid (reachTick 151 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 201 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 201 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 201 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 201 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P201
