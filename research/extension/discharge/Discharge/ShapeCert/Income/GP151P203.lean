import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abf77abdb7abae7ab6e7ab1e7aabe7aa4c7a9cc7a93d7a8a07a7f67a74,
        0x17a6807a5b57a4e07a4047a31f7a2347a1437a04c79f5179e5279d5079c4a79b,
        0x4279a397992e798227971579608794fb793ef792e3791d8790cd78fc478ebd78,
        0xdb678cb278bae78aad789ad788b0787b4786ba785c2784cc783d9782e7781f87,
        0x810b7802077f3777e5077d6c77c8977ba977acb779ee779157783d7776777693,
        0x775c1774f277424773587728e771c6771007703b76f7976eb876df976d3c76c8,
        0x176bc776b0f76a59769a5768f27684076790766e2766357658a764e076438763,
        0x91762ec76248761a5761047606475fc575f2875e8c75df175d5875cc075c2975,
        0xb9375afe75a6b759d875947758b7758287579a7570e75682755f77556d754e57,
        0x545d753d775351752cc75249751c675144750c37504374fc474f4574ec874e4c,
        0x74dd074d5574cdb74c6274be974b7274afb74a8574a107499b74928748b57484,
        0x2747d174760746f07468074612745a474536744ca7445e743f2743877431d742,
        0xb47424b741e37417b74114740ae7404873fe373f7e73f1a73eb773e5473df173,
        0xd9073d2e73cce73c6d73c0e73bae73b5073af273a9473a37739da7397e739237,
        0x38c77386d73813737b97376073707736ae73656735ff735a873551734fb734a6,
        0x73450733fb733a773353732ff732ac7325973207731b57316373112730c17307,
        0x17302172fd172f8272f3372ee472e9672e4872dfb72dae72d6172d1572cc972c,
        0x7d72c3172be672b9c72b5172b0772abe72a7472a2b729e27299a729527290a72,
        0x8c37287b72835727ee727a8727627271c726d7726927264d72608725c4725807,
        0x253c724f9724b67247372431723ee723ac7236b72329722e8722a77226672226,
        0x721e6721a67216672127720e7720a97206a7202b71fed71faf71f7271f3471ef,
        0x771eba71e7d71e4171e0471dc871d8c71d5171d1571cda71c9f71c6571c2a71b,
        0xf071bb671b7c71b4271b0971ad071a9771a5e71a25719ed719b57197d7194571,
        0x90d718d67189f7186871831717fa717c47178e7175871722716ec716b7716827,
        0x164d71618715e3715ae7157a7154671512714de714ab714777144471411713de,
        0x713ab713797134671314712e2712b07127e7124d7121b711ea711b9711887115,
        0x771127710f6710c67109671066710367100770fd770fa870f7970f4a70f1b70e,
        0xec70ebd70e8f70e6170e3370e0570dd770da970d7c70d4e70d2170cf470cc770,
        0xc9a70c6e70c4170c1570be870bbc70b9070b6570b3970b0d70ae270ab770a8b7,
        0x0a6070a3670a0b709e0709b67098b70961709377090d708e3708b97089070866,
        0x7083d70814707eb707c27079970770707487071f706f7706cf706a77067f7065,
        0x77062f70607705e0705b8705917056a705437051c704f5704cf704a870481704,
        0x5b704357040f703e9703c37039d70377703527032c70307702e2702bd7029870,
        0x2737024e7022970204701e0701bc70197701737014f7012b70107700e3700c07,
        0x009c7007970055700327000f6ffec6ffc96ffa66ff836ff616ff3e6ff1c6fef9,
        0x6fed76feb56fe936fe716fe4f6fe2d6fe0c6fdea6fdc86fda76fd866fd646fd4,
        0x36fd226fd016fce16fcc06fc9f6fc7f6fc5e6fc3e6fc1d6fbfd6fbdd6fbbd6fb,
        0x9d6fb7d6fb5e6fb3e6fb1e6faff6fadf6fac06faa16fa826fa636fa446fa256f,
        0xa066f9e76f9c96f9aa6f98c6f96d6f94f6f9316f9136f8f56f8d76f8b96f89b6,
        0xf87d6f8606f8426f8256f8076f7ea6f7cd6f7b06f7936f7766f7596f73c6f71f,
        0x6f7026f6e66f6c96f6ad6f6916f6746f6586f63c6f6206f6046f5e86f5cc6f5b,
        0x16f5956f5796f55e6f5426f5276f50c6f4f16f4d56f4ba6f49f6f4846f46a6f4,
        0x4f6f4346f41a6f3ff6f3e56f3ca6f3b06f3966f37b6f3616f3476f32d6f3136f,
        0x2fa6f2e06f2c66f2ad6f2936f27a6f2606f2476f22e6f2156f1fb6f1e26f1c96,
        0xf1b06f1986f17f6f1666f14e6f1356f11c6f1046f0ec6f0d36f0bb6f0a36f08b,
        0x6f0736f05b6f0436f02b6f0136effc6efe46efcd6efb56ef9e6ef866ef6f6ef5,
        0x86ef416ef2a6ef136eefc6eee56eece6eeb76eea06ee8a6ee736ee5d6ee466ee,
        0x306ee196ee036eded6edd76edc16edab6ed956ed7f6ed696ed536ed3d6ed286e,
        0xd126ecfd6ece76ecd26ecbc6eca76ec926ec7d6ec686ec536ec3e6ec296ec146,
        0xebff6ebea6ebd66ebc16ebac6eb986eb846eb6f6eb5b6eb476eb326eb1e6eb0a,
        0x6eaf66eae26eace6eaba6eaa76ea936ea7f6ea6c6ea586ea456ea316ea1e6ea0,
        0xa6e9f76e9e46e9d16e9be6e9ab6e9986e9856e9726e95f6e94c6e93a6e9276e9,
        0x146e9026e8ef6e8dd6e8ca6e8b86e8a66e8946e8826e86f6e85d6e84b6e83a6e,
        0x8286e8166e8046e7f26e7e16e7cf6e7be6e7ac6e79b6e7896e7786e7676e7566,
        0xe7446e7336e7226e7116e7006e6ef6e6df6e6ce6e6bd6e6ac6e69c6e68b6e67b,
        0x6e66a6e65a6e64a6e6396e6296e6196e6096e5f96e5e96e5d96e5c96e5b96e5a,
        0x96e5996e58a6e57a6e56a6e55b6e54b6e53c6e52c6e51d6e50e6e4fe6e4ef6e4,
        0xe06e4d16e4c26e4b36e4a46e4956e4866e4786e4696e45a6e44c6e43d6e42e6e,
        0x4206e4126e4036e3f56e3e76e3d86e3ca6e3bc6e3ae6e3a06e3926e3846e3766,
        0xe3686e35b6e34d6e33f6e3326e3246e3176e3096e2fc6e2ef6e2e16e2d46e2c7,
        0x6e2ba6e2ad6e29f6e2926e2856e2796e26c6e25f6e2526e2466e2396e22c6e22,
        0x06e2136e2076e1fa6e1ee6e1e26e1d56e1c96e1bd6e1b16e1a56e1996e18d6e1,
        0x816e1756e1696e15e6e1526e1466e13b6e12f6e1246e1186e10d6e1016e0f66e,
        0x0eb6e0e06e0d46e0c96e0be6e0b36e0a86e09d6e0936e0886e07d6e0726e0686,
        0xe05d6e0526e0486e03d6e0336e0296e01e6e0146e00a6e0006dff56dfeb6dfe1,
        0x6dfd76dfcd6dfc46dfba6dfb06dfa66df9c6df936df896df806df766df6d6df6,
        0x36df5a6df516df476df3e6df356df2c6df236df1a6df116df086deff6def66de,
        0xee6dee56dedc6ded46decb6dec36deba6deb26dea96dea16de996de916de896d,
        0xe806de786de706de686de606de596de516de496de416de3a6de326de2a6de236,
        0xde1b6de146de0d6de056ddfe6ddf76ddf06dde86dde16ddda6ddd36ddcc6ddc6,
        0x6ddbf6ddb86ddb16ddab6dda46dd9d6dd976dd906dd8a6dd846dd7d6dd776dd7,
        0x16dd6b6dd646dd5e6dd586dd526dd4c6dd476dd416dd3b6dd356dd306dd2a6dd,
        0x246dd1f6dd196dd146dd0f6dd096dd046dcff6dcfa6dcf46dcef6dcea6dce56d,
        0xce16dcdc6dcd76dcd26dccd6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc6f6dc6c6dc696dc656dc626dc5f6dc5c6dc586dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc396dc376dc346dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abfb7abe97abc57ab8e7ab467aaee7aa847aa0c7a9847a8ee7a84b7a79b7a6e,
        0x07a61a7a54a7a4717a3917a2a97a1bb7a0c779fce79ed179dd079ccc79bc579a,
        0xbc799b2798a77979a7968d7958179474793687925c791527904878f4078e3878,
        0xd3378c2f78b2c78a2c7892d78831787367863d78546784527835f7826f781807,
        0x809477faa77ec377ddd77cfa77c1877b3977a5c77981778a8777d1776fc7762a,
        0x775597748a773bd772f277229771627709d76fda76f1876e5876d9a76cde76c2,
        0x476b6b76ab4769fe7694b76898767e8767397668b765df765357648c763e4763,
        0x3e76299761f676154760b37601475f7675eda75e3e75da475d0b75c7475bdd75,
        0xb4875ab475a217598f758ff7586f757e175754756c77563c755b275529754a17,
        0x541a753947530e7528a752077518575103750837500374f8474f0774e8a74e0e,
        0x74d9274d1874c9e74c2574bad74b3674ac074a4a749d574961748ee7487b7480,
        0x97479874728746b874649745db7456d745007449374428743bd74352742e9742,
        0x7f74217741af74148740e17407b7401573fb073f4c73ee873e8573e2273dc073,
        0xd5f73cfe73c9d73c3d73bde73b7f73b2173ac373a6573a09739ac73950738f57,
        0x389a73840737e67378c73733736da736827362b735d37357d73526734d07347b,
        0x73426733d17337d73329732d67328373230731de7318c7313b730ea730997304,
        0x972ff972faa72f5a72f0c72ebd72e6f72e2272dd472d8772d3b72cef72ca372c,
        0x5772c0c72bc172b7672b2c72ae272a9972a5072a07729be729767292e728e672,
        0x89f7285872811727cb727857273f726f9726b47266f7262a725e6725a27255e7,
        0x251b724d772494724527240f723cd7238b7234a72308722c7722877224672206,
        0x721c6721867214672107720c8720897204b7200c71fce71f9071f5371f1571ed,
        0x871e9c71e5f71e2271de671daa71d6f71d3371cf871cbd71c8271c4771c0d71b,
        0xd371b9971b5f71b2671aec71ab371a7a71a4171a09719d171999719617192971,
        0x8f2718ba718837184c71816717df717a9717737173d71707716d27169c716677,
        0x1632715fd715c971594715607152c714f8714c4714917145d7142a713f7713c4,
        0x713927135f7132d712fb712c971297712657123471203711d1711a0711707113,
        0xf7110e710de710ae7107e7104e7101e70fef70fbf70f9070f6170f3270f0370e,
        0xd570ea670e7870e4a70e1c70dee70dc070d9270d6570d3870d0b70cde70cb170,
        0xc8470c5770c2b70bff70bd270ba670b7a70b4f70b2370af870acc70aa170a767,
        0x0a4b70a20709f5709cb709a0709767094c70922708f8708ce708a57087b70852,
        0x70828707ff707d6707ad707857075c707337070b706e3706bb706937066b7064,
        0x37061b705f4705cc705a57057e705567052f70509704e2704bb704957046e704,
        0x4870422703fc703d6703b07038a703657033f7031a702f4702cf702aa7028570,
        0x2607023b70217701f2701ce701a970185701617013d70119700f5700d2700ae7,
        0x008a7006770044700216fffd6ffda6ffb86ff956ff726ff4f6ff2d6ff0b6fee8,
        0x6fec66fea46fe826fe606fe3e6fe1c6fdfb6fdd96fdb86fd966fd756fd546fd3,
        0x36fd126fcf16fcd06fcaf6fc8f6fc6e6fc4e6fc2e6fc0d6fbed6fbcd6fbad6fb,
        0x8d6fb6d6fb4e6fb2e6fb0f6faef6fad06fab06fa916fa726fa536fa346fa156f,
        0x9f76f9d86f9b96f99b6f97c6f95e6f9406f9226f9046f8e66f8c86f8aa6f88c6,
        0xf86e6f8516f8336f8166f7f96f7db6f7be6f7a16f7846f7676f74a6f72d6f711,
        0x6f6f46f6d86f6bb6f69f6f6826f6666f64a6f62e6f6126f5f66f5da6f5be6f5a,
        0x36f5876f56c6f5506f5356f5196f4fe6f4e36f4c86f4ad6f4926f4776f45c6f4,
        0x426f4276f40c6f3f26f3d76f3bd6f3a36f3896f36e6f3546f33a6f3206f3076f,
        0x2ed6f2d36f2b96f2a06f2866f26d6f2546f23a6f2216f2086f1ef6f1d66f1bd6,
        0xf1a46f18b6f1736f15a6f1416f1296f1106f0f86f0e06f0c76f0af6f0976f07f,
        0x6f0676f04f6f0376f01f6f0086eff06efd86efc16efa96ef926ef7b6ef636ef4,
        0xc6ef356ef1e6ef076eef06eed96eec26eeac6ee956ee7e6ee686ee516ee3b6ee,
        0x246ee0e6edf86ede26edcc6edb66eda06ed8a6ed746ed5e6ed486ed336ed1d6e,
        0xd076ecf26ecdc6ecc76ecb26ec9d6ec876ec726ec5d6ec486ec336ec1e6ec096,
        0xebf56ebe06ebcb6ebb76eba26eb8e6eb796eb656eb516eb3c6eb286eb146eb00,
        0x6eaec6ead86eac46eab16ea9d6ea896ea756ea626ea4e6ea3b6ea276ea146ea0,
        0x16e9ed6e9da6e9c76e9b46e9a16e98e6e97b6e9686e9566e9436e9306e91e6e9,
        0x0b6e8f86e8e66e8d46e8c16e8af6e89d6e88b6e8796e8666e8546e8436e8316e,
        0x81f6e80d6e7fb6e7ea6e7d86e7c66e7b56e7a36e7926e7816e76f6e75e6e74d6,
        0xe73c6e72b6e71a6e7096e6f86e6e76e6d66e6c56e6b56e6a46e6946e6836e673,
        0x6e6626e6526e6416e6316e6216e6116e6016e5f16e5e16e5d16e5c16e5b16e5a,
        0x16e5916e5826e5726e5626e5536e5436e5346e5256e5156e5066e4f76e4e86e4,
        0xd96e4c96e4ba6e4ac6e49d6e48e6e47f6e4706e4616e4536e4446e4366e4276e,
        0x4196e40a6e3fc6e3ee6e3df6e3d16e3c36e3b56e3a76e3996e38b6e37d6e36f6,
        0xe3626e3546e3466e3396e32b6e31d6e3106e3036e2f56e2e86e2db6e2cd6e2c0,
        0x6e2b36e2a66e2996e28c6e27f6e2726e2656e2596e24c6e23f6e2336e2266e21,
        0x96e20d6e2016e1f46e1e86e1dc6e1cf6e1c36e1b76e1ab6e19f6e1936e1876e1,
        0x7b6e16f6e1646e1586e14c6e1406e1356e1296e11e6e1126e1076e0fc6e0f06e,
        0x0e56e0da6e0cf6e0c46e0b96e0ae6e0a36e0986e08d6e0826e0786e06d6e0626,
        0xe0586e04d6e0436e0386e02e6e0236e0196e00f6e0056dffa6dff06dfe66dfdc,
        0x6dfd26dfc86dfbf6dfb56dfab6dfa16df986df8e6df846df7b6df716df686df5,
        0xf6df556df4c6df436df3a6df316df286df1e6df166df0d6df046defb6def26de,
        0xe96dee16ded86decf6dec76debe6deb66deae6dea56de9d6de956de8d6de846d,
        0xe7c6de746de6c6de646de5c6de556de4d6de456de3d6de366de2e6de276de1f6,
        0xde186de106de096de026ddfa6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc2,
        0x6ddbb6ddb56ddae6dda76dda16dd9a6dd946dd8d6dd876dd806dd7a6dd746dd6,
        0xe6dd676dd616dd5b6dd556dd4f6dd496dd446dd3e6dd386dd326dd2d6dd276dd,
        0x226dd1c6dd176dd116dd0c6dd076dd016dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd46dcd06dccb6dcc66dcc26dcbd6dcb96dcb46dcb06dcac6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 203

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
        checkHeight grid (reachTick 151 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 203 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 203 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 203 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 203 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P203
