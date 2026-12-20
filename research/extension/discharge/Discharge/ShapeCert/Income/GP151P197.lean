import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793fc793ef793d9793bb793957936779330792f1792ab7925d79208791a,
        0xc7914a790e07907078ffb78f8078eff78e7a78def78d6078ccd78c3678b9b78a,
        0xfc78a5b789b67890f78865787b97870b7865b785a9784f7784427838d782d678,
        0x21f78167780af77ff677f3c77e8377dca77d1077c5677b9d77ae477a2c779737,
        0x78bb778047774d77697775e17752c77478773c57731277260771af770ff77050,
        0x76fa276ef476e4876d9d76cf276c4976ba076af976a52769ad7690876865767c,
        0x27672176680765e176543764a5764097636e762d37623a761a27610a7607475f,
        0xde75f4a75eb775e2475d9275d0275c7275be475b5675ac975a3d759b27592875,
        0x89f758167578f7570875683755fe7557a754f775474753f375372752f2752737,
        0x51f575177750fb7507f7500474f8974f1074e9774e1f74da774d3074cba74c45,
        0x74bd174b5d74ae974a7774a057499474924748b474844747d674768746fb7468,
        0xe74622745b77454c744e2744787440f743a77433f742d8742717420b741a5741,
        0x40740dc740787401573fb273f4f73eee73e8c73e2c73dcb73d6c73d0c73cae73,
        0xc4f73bf273b9473b3873adb73a7f73a24739c97396f73915738bb73862738097,
        0x37b17375973702736ab73654735fe735a973553734ff734aa7345673402733af,
        0x7335c7330a732b87326673215731c47317373123730d3730847303572fe672f9,
        0x872f4a72efc72eae72e6172e1572dc972d7d72d3172ce672c9b72c5072c0672b,
        0xbc72b7272b2972ae072a9772a4e72a06729bf7297772930728e9728a27285c72,
        0x816727d07278b7274672701726bc7267872634725f0725ad7256a72527724e47,
        0x24a27245f7241e723dc7239b7235a72319722d8722987225872218721d872199,
        0x7215a7211b720dd7209e720607202271fe571fa771f6a71f2d71ef071eb471e7,
        0x871e3c71e0071dc471d8971d4e71d1371cd871c9e71c6371c2971bef71bb671b,
        0x7c71b4371b0a71ad171a9971a6071a28719f0719b8719817194971912718db71,
        0x8a47186e7183771801717cb717957175f7172a716f4716bf7168a71656716217,
        0x15ed715b871584715507151d714e9714b671483714507141d713ea713b871385,
        0x7135371321712ef712be7128c7125b7122a711f9711c87119771167711367110,
        0x6710d6710a671076710477101770fe870fb970f8a70f5b70f2d70efe70ed070e,
        0xa170e7370e4570e1870dea70dbc70d8f70d6270d3570d0870cdb70cae70c8270,
        0xc5670c2970bfd70bd170ba570b7a70b4e70b2370af770acc70aa170a7670a4c7,
        0x0a21709f7709cc709a2709787094e70924708fa708d1708a77087e708557082c,
        0x70803707da707b17078870760707377070f706e7706bf706977066f706487062,
        0x0705f9705d2705aa705837055c705357050f704e8704c27049b704757044f704,
        0x2970403703dd703b7703927036c7034770321702fc702d7702b27028d7026970,
        0x2447021f701fb701d7701b27018e7016a7014670123700ff700db700b8700947,
        0x00717004e7002b700086ffe56ffc26ff9f6ff7d6ff5a6ff386ff156fef36fed1,
        0x6feaf6fe8d6fe6b6fe496fe286fe066fde56fdc36fda26fd816fd606fd3f6fd1,
        0xe6fcfd6fcdc6fcbc6fc9b6fc7b6fc5a6fc3a6fc1a6fbfa6fbda6fbba6fb9a6fb,
        0x7a6fb5b6fb3b6fb1c6fafc6fadd6fabe6fa9f6fa806fa616fa426fa236fa046f,
        0x9e66f9c76f9a96f98a6f96c6f94e6f9306f9126f8f46f8d66f8b86f89a6f87d6,
        0xf85f6f8426f8246f8076f7ea6f7cd6f7b06f7936f7766f7596f73c6f7206f703,
        0x6f6e76f6ca6f6ae6f6916f6756f6596f63d6f6216f6056f5e96f5ce6f5b26f59,
        0x76f57b6f5606f5446f5296f50e6f4f36f4d86f4bd6f4a26f4876f46c6f4516f4,
        0x376f41c6f4026f3e76f3cd6f3b36f3996f37e6f3646f34a6f3306f3176f2fd6f,
        0x2e36f2ca6f2b06f2976f27d6f2646f24b6f2316f2186f1ff6f1e66f1cd6f1b46,
        0xf19c6f1836f16a6f1526f1396f1216f1086f0f06f0d86f0c06f0a86f08f6f078,
        0x6f0606f0486f0306f0186f0016efe96efd26efba6efa36ef8b6ef746ef5d6ef4,
        0x66ef2f6ef186ef016eeea6eed36eebc6eea66ee8f6ee796ee626ee4c6ee356ee,
        0x1f6ee096edf36eddc6edc66edb06ed9a6ed856ed6f6ed596ed436ed2e6ed186e,
        0xd036eced6ecd86ecc36ecad6ec986ec836ec6e6ec596ec446ec2f6ec1a6ec066,
        0xebf16ebdc6ebc86ebb36eb9f6eb8a6eb766eb626eb4d6eb396eb256eb116eafd,
        0x6eae96ead56eac16eaad6ea9a6ea866ea736ea5f6ea4c6ea386ea256ea116e9f,
        0xe6e9eb6e9d86e9c56e9b26e99f6e98c6e9796e9666e9536e9416e92e6e91c6e9,
        0x096e8f76e8e46e8d26e8c06e8ad6e89b6e8896e8776e8656e8536e8416e82f6e,
        0x81d6e80c6e7fa6e7e86e7d76e7c56e7b46e7a26e7916e7806e76e6e75d6e74c6,
        0xe73b6e72a6e7196e7086e6f76e6e66e6d66e6c56e6b46e6a46e6936e6836e672,
        0x6e6626e6516e6416e6316e6216e6106e6006e5f06e5e06e5d06e5c16e5b16e5a,
        0x16e5916e5826e5726e5636e5536e5446e5346e5256e5166e5066e4f76e4e86e4,
        0xd96e4ca6e4bb6e4ac6e49d6e48e6e47f6e4716e4626e4536e4456e4366e4286e,
        0x4196e40b6e3fd6e3ee6e3e06e3d26e3c46e3b66e3a86e39a6e38c6e37e6e3706,
        0xe3636e3556e3476e33a6e32c6e31f6e3116e3046e2f66e2e96e2dc6e2cf6e2c1,
        0x6e2b46e2a76e29a6e28d6e2806e2736e2676e25a6e24d6e2416e2346e2276e21,
        0xb6e20e6e2026e1f66e1e96e1dd6e1d16e1c56e1b96e1ad6e1a16e1956e1896e1,
        0x7d6e1716e1656e1596e14e6e1426e1376e12b6e1206e1146e1096e0fe6e0f26e,
        0x0e76e0dc6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0846e0796e06f6e0646,
        0xe05a6e04f6e0456e03a6e0306e0256e01b6e0116e0076dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc16dfb76dfad6dfa36df9a6df906df876df7d6df746df6a6df6,
        0x16df576df4e6df456df3c6df336df2a6df216df186df0f6df066defd6def46de,
        0xec6dee36deda6ded26dec96dec16deb86deb06dea76de9f6de976de8f6de876d,
        0xe7e6de766de6e6de676de5f6de576de4f6de476de406de386de306de296de216,
        0xde1a6de126de0b6de046ddfc6ddf56ddee6dde76dde06ddd96ddd26ddcb6ddc4,
        0x6ddbd6ddb76ddb06dda96dda36dd9c6dd966dd8f6dd896dd826dd7c6dd766dd7,
        0x06dd696dd636dd5d6dd576dd516dd4b6dd466dd406dd3a6dd346dd2f6dd296dd,
        0x236dd1e6dd196dd136dd0e6dd086dd036dcfe6dcf96dcf46dcef6dcea6dce56d,
        0xce06dcdb6dcd66dcd16dccd6dcc86dcc46dcbf6dcbb6dcb66dcb26dcad6dca96,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc816dc7d6dc7a6dc76,
        0x6dc736dc6f6dc6c6dc686dc656dc626dc5e6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc476dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fe793f5793e4793ca793a87937e7934b79310792ce7928479233791da7917,
        0xb79115790a87903578fbd78f3f78ebc78e3478da778d1678c8178be878b4b78a,
        0xab78a0878962788ba7880e78761786b378602785507849c783e7783317827a78,
        0x1c37810a7805277f9877edf77e2677d6c77cb377bf977b4077a87779cf779177,
        0x785f777a8776f17763b77586774d27741e7736b772b97720777157770a776ff8,
        0x76f4b76e9e76df276d4776c9d76bf476b4c76aa5769ff7695a768b6768137677,
        0x1766d07663076591764f476457763bb7632076286761ed76155760bf7602975f,
        0x9475f0075e6d75ddb75d4a75cba75c2b75b9c75b0f75a83759f77596d758e375,
        0x85a757d27574b756c575640755bc75538754b575433753b275332752b2752347,
        0x51b675139750bc7504174fc674f4c74ed374e5a74de374d6c74cf574c8074c0b,
        0x74b9674b2374ab074a3e749cc7495c748eb7487c7480d7479f74731746c47465,
        0x8745ec7458174517744ad74444743db743737430b742a47423e741d874173741,
        0x0e740aa7404673fe373f8073f1e73ebd73e5c73dfb73d9b73d3c73cdd73c7e73,
        0xc2073bc373b6673b0973aad73a52739f67399c73942738e87388e73836737dd7,
        0x37857372e736d67368073629735d37357e73529734d4734807342c733d973386,
        0x73333732e17328f7323d731ec7319b7314b730fb730ab7305c7300d72fbf72f7,
        0x072f2372ed572e8872e3b72def72da272d5772d0b72cc072c7572c2b72be172b,
        0x9772b4d72b0472abb72a7372a2a729e27299b729537290c728c67287f7283972,
        0x7f3727ae7276872723726df7269a7265672612725ce7258b7254872505724c37,
        0x24807243f723fd723bb7237a72339722f8722b87227872238721f8721b97217a,
        0x7213b720fc720bd7207f720417200371fc671f8971f4c71f0f71ed271e9671e5,
        0xa71e1e71de271da771d6b71d3071cf571cbb71c8071c4671c0c71bd371b9971b,
        0x6071b2771aee71ab571a7c71a4471a0c719d47199c719657192e718f6718c071,
        0x889718527181c717e6717b07177a717447170f716da716a5716707163b716077,
        0x15d27159e7156a7153671503714cf7149c714697143671403713d17139e7136c,
        0x7133a71308712d7712a5712747124271211711e0711b07117f7114e7111e710e,
        0xe710be7108e7105f7102f7100070fd170fa170f7370f4470f1570ee770eb870e,
        0x8a70e5c70e2e70e0170dd370da670d7870d4b70d1e70cf170cc570c9870c6c70,
        0xc3f70c1370be770bbb70b9070b6470b3870b0d70ae270ab770a8c70a6170a367,
        0x0a0c709e1709b77098d70963709397090f708e5708bc70892708697084070817,
        0x707ee707c57079d707747074c70723706fb706d3706ab706837065c706347060,
        0xd705e5705be70597705707054970522704fb704d5704ae70488704627043c704,
        0x16703f0703ca703a47037f70359703347030f702ea702c5702a07027b7025670,
        0x2327020d701e9701c4701a07017c701587013470111700ed700c9700a6700837,
        0x005f7003c700196fff66ffd36ffb16ff8e6ff6b6ff496ff266ff046fee26fec0,
        0x6fe9e6fe7c6fe5a6fe396fe176fdf56fdd46fdb36fd916fd706fd4f6fd2e6fd0,
        0xd6fced6fccc6fcab6fc8b6fc6b6fc4a6fc2a6fc0a6fbea6fbca6fbaa6fb8a6fb,
        0x6b6fb4b6fb2b6fb0c6faed6facd6faae6fa8f6fa706fa516fa326fa146f9f56f,
        0x9d66f9b86f99a6f97b6f95d6f93f6f9216f9036f8e56f8c76f8a96f88c6f86e6,
        0xf8516f8336f8166f7f96f7db6f7be6f7a16f7846f7676f74b6f72e6f7116f6f5,
        0x6f6d86f6bc6f6a06f6836f6676f64b6f62f6f6136f5f76f5dc6f5c06f5a46f58,
        0x96f56d6f5526f5376f51b6f5006f4e56f4ca6f4af6f4946f4796f45f6f4446f4,
        0x296f40f6f3f46f3da6f3c06f3a66f38b6f3716f3576f33d6f3246f30a6f2f06f,
        0x2d66f2bd6f2a36f28a6f2716f2576f23e6f2256f20c6f1f36f1da6f1c16f1a86,
        0xf18f6f1776f15e6f1456f12d6f1156f0fc6f0e46f0cc6f0b46f09c6f0836f06c,
        0x6f0546f03c6f0246f00c6eff56efdd6efc66efae6ef976ef806ef696ef516ef3,
        0xa6ef236ef0c6eef56eedf6eec86eeb16ee9a6ee846ee6d6ee576ee406ee2a6ee,
        0x146edfe6ede86edd16edbb6eda56ed906ed7a6ed646ed4e6ed396ed236ed0d6e,
        0xcf86ece36eccd6ecb86eca36ec8e6ec796ec636ec4e6ec3a6ec256ec106ebfb6,
        0xebe66ebd26ebbd6eba96eb946eb806eb6c6eb576eb436eb2f6eb1b6eb076eaf3,
        0x6eadf6eacb6eab76eaa46ea906ea7c6ea696ea556ea426ea2e6ea1b6ea086e9f,
        0x56e9e16e9ce6e9bb6e9a86e9956e9826e9706e95d6e94a6e9376e9256e9126e9,
        0x006e8ed6e8db6e8c96e8b66e8a46e8926e8806e86e6e85c6e84a6e8386e8266e,
        0x8146e8036e7f16e7e06e7ce6e7bc6e7ab6e79a6e7886e7776e7666e7556e7446,
        0xe7326e7216e7106e7006e6ef6e6de6e6cd6e6bd6e6ac6e69b6e68b6e67a6e66a,
        0x6e6596e6496e6396e6296e6196e6086e5f86e5e86e5d86e5c96e5b96e5a96e59,
        0x96e58a6e57a6e56a6e55b6e54b6e53c6e52c6e51d6e50e6e4ff6e4f06e4e06e4,
        0xd16e4c26e4b36e4a46e4966e4876e4786e4696e45b6e44c6e43e6e42f6e4216e,
        0x4126e4046e3f66e3e76e3d96e3cb6e3bd6e3af6e3a16e3936e3856e3776e3696,
        0xe35c6e34e6e3406e3336e3256e3186e30a6e2fd6e2f06e2e26e2d56e2c86e2bb,
        0x6e2ae6e2a16e2946e2876e27a6e26d6e2606e2546e2476e23a6e22e6e2216e21,
        0x56e2086e1fc6e1ef6e1e36e1d76e1cb6e1bf6e1b36e1a76e19b6e18f6e1836e1,
        0x776e16b6e15f6e1546e1486e13c6e1316e1256e11a6e10f6e1036e0f86e0ed6e,
        0x0e16e0d66e0cb6e0c06e0b56e0aa6e09f6e0946e08a6e07f6e0746e0696e05f6,
        0xe0546e04a6e03f6e0356e02b6e0206e0166e00c6e0026dff76dfed6dfe36dfd9,
        0x6dfcf6dfc66dfbc6dfb26dfa86df9f6df956df8b6df826df786df6f6df656df5,
        0xc6df536df4a6df406df376df2e6df256df1c6df136df0a6df016def96def06de,
        0xe76dedf6ded66decd6dec56debc6deb46deac6dea36de9b6de936de8b6de836d,
        0xe7a6de726de6a6de636de5b6de536de4b6de436de3c6de346de2d6de256de1e6,
        0xde166de0f6de076de006ddf96ddf26ddeb6dde46dddc6ddd56ddcf6ddc86ddc1,
        0x6ddba6ddb36ddad6dda66dd9f6dd996dd926dd8c6dd866dd7f6dd796dd736dd6,
        0xd6dd666dd606dd5a6dd546dd4e6dd496dd436dd3d6dd376dd316dd2c6dd266dd,
        0x216dd1b6dd166dd106dd0b6dd066dd016dcfb6dcf66dcf16dcec6dce76dce26d,
        0xcdd6dcd96dcd46dccf6dcca6dcc66dcc16dcbd6dcb86dcb46dcb06dcab6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc7f6dc7c6dc786dc74,
        0x6dc716dc6d6dc6a6dc676dc636dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc426dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 197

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
        checkHeight grid (reachTick 151 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 197 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 197 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 197 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 197 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P197
