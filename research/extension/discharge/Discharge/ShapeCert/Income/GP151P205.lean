import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3f47b3d17b3967b3457b2dd7b2627b1d17b12f7b07b7afb67aee17ae0,
        0x07ad127ac197ab157aa097a8f67a7dc7a6bd7a5987a4707a3467a2197a0e979f,
        0xb979e8979d5879c2879af7799c97989b79770796457951e793f7792d3791b279,
        0x09378f7778e5d78d4578c3178b1f78a1078904787fa786f4785f0784ef783f07,
        0x82f5781fc781067801277f2177e3377d4777c5e77b7877a94779b2778d3777f6,
        0x7771b776437756d77499773c7772f87722b7715f7709676fcf76f0a76e4776d8,
        0x676cc676c0976b4e76a94769dc7692676871767be7670d7665d765af76503764,
        0x58763af7630776261761bc761197607775fd775f3775e9a75dfd75d6275cc875,
        0xc3075b9875b0275a6d759da75947758b67582675797757097567c755f0755667,
        0x54dc75453753cc75345752c07523b751b775135750b37503274fb274f3474eb5,
        0x74e3874dbc74d4074cc674c4c74bd374b5b74ae474a6d749f7749827490e7489,
        0xb74828747b674745746d474665745f67458774519744ac74440743d474369742,
        0xff742957422c741c47415c740f57408e7402873fc273f5e73ef973e9673e3373,
        0xdd073d6e73d0d73cac73c4b73beb73b8c73b2d73acf73a7173a14739b77395b7,
        0x38ff738a473849737ef737957373c736e37368a73632735db735847352d734d7,
        0x734817342c733d7733827332e732db7328873235731e2731907313f730ed7309,
        0xc7304c72ffc72fac72f5d72f0e72ebf72e7172e2372dd672d8972d3c72cef72c,
        0xa372c5872c0c72bc172b7772b2c72ae272a9872a4f72a06729bd729757292d72,
        0x8e57289d728567280f727c9727837273d726f7726b27266d72628725e37259f7,
        0x255b72518724d4724917244e7240c723ca723887234672305722c37228272242,
        0x72201721c1721817214272102720c372084720467200771fc971f8b71f4e71f1,
        0x071ed371e9671e5971e1d71de171da571d6971d2d71cf271cb771c7c71c4171c,
        0x0771bcd71b9371b5971b1f71ae671aad71a7471a3b71a02719ca719927195a71,
        0x922718eb718b37187c718457180f717d8717a27176c7173671700716ca716957,
        0x16607162b715f6715c17158d7155871524714f0714bd714897145671422713ef,
        0x713bd7138a7135771325712f3712c17128f7125d7122c711fa711c9711987116,
        0x77113771106710d6710a671076710467101670fe670fb770f8870f5970f2a70e,
        0xfb70ecc70e9e70e6f70e4170e1370de570db770d8a70d5c70d2f70d0270cd570,
        0xca870c7b70c4f70c2270bf670bca70b9d70b7270b4670b1a70aef70ac370a987,
        0x0a6d70a4270a17709ec709c2709977096d7094370919708ef708c57089c70872,
        0x708497081f707f6707cd707a47077c707537072a70702706da706b1706897066,
        0x17063a70612705ea705c37059c705747054d70526704ff704d9704b27048b704,
        0x657043f70419703f3703cd703a7703817035b7033670310702eb702c6702a170,
        0x27c70257702327020e701e9701c5701a07017c701587013470110700ec700c87,
        0x00a5700817005e7003b700176fff46ffd16ffae6ff8c6ff696ff466ff246ff01,
        0x6fedf6febd6fe9b6fe796fe576fe356fe136fdf26fdd06fdaf6fd8d6fd6c6fd4,
        0xb6fd2a6fd096fce86fcc76fca66fc866fc656fc456fc246fc046fbe46fbc46fb,
        0xa46fb846fb646fb456fb256fb056fae66fac76faa76fa886fa696fa4a6fa2b6f,
        0xa0c6f9ee6f9cf6f9b06f9926f9736f9556f9376f9196f8fb6f8dd6f8bf6f8a16,
        0xf8836f8666f8486f82a6f80d6f7f06f7d26f7b56f7986f77b6f75e6f7416f725,
        0x6f7086f6eb6f6cf6f6b26f6966f67a6f65d6f6416f6256f6096f5ed6f5d16f5b,
        0x66f59a6f57e6f5636f5476f52c6f5116f4f56f4da6f4bf6f4a46f4896f46e6f4,
        0x546f4396f41e6f4046f3e96f3cf6f3b56f39a6f3806f3666f34c6f3326f3186f,
        0x2fe6f2e46f2cb6f2b16f2976f27e6f2656f24b6f2326f2196f2006f1e76f1ce6,
        0xf1b56f19c6f1836f16a6f1526f1396f1206f1086f0f06f0d76f0bf6f0a76f08f,
        0x6f0776f05f6f0476f02f6f0176f0006efe86efd06efb96efa16ef8a6ef736ef5,
        0xb6ef446ef2d6ef166eeff6eee86eed16eeba6eea46ee8d6ee766ee606ee496ee,
        0x336ee1d6ee066edf06edda6edc46edae6ed986ed826ed6c6ed566ed406ed2b6e,
        0xd156ed006ecea6ecd56ecbf6ecaa6ec956ec806ec6b6ec566ec416ec2c6ec176,
        0xec026ebed6ebd86ebc46ebaf6eb9b6eb866eb726eb5e6eb496eb356eb216eb0d,
        0x6eaf96eae56ead16eabd6eaa96ea956ea826ea6e6ea5a6ea476ea346ea206ea0,
        0xd6e9f96e9e66e9d36e9c06e9ad6e99a6e9876e9746e9616e94e6e93c6e9296e9,
        0x166e9046e8f16e8df6e8cd6e8ba6e8a86e8966e8846e8726e8606e84e6e83c6e,
        0x82a6e8186e8066e7f46e7e36e7d16e7c06e7ae6e79d6e78b6e77a6e7696e7576,
        0xe7466e7356e7246e7136e7026e6f16e6e06e6d06e6bf6e6ae6e69e6e68d6e67c,
        0x6e66c6e65c6e64b6e63b6e62b6e61a6e60a6e5fa6e5ea6e5da6e5ca6e5ba6e5a,
        0xb6e59b6e58b6e57b6e56c6e55c6e54d6e53d6e52e6e51e6e50f6e5006e4f16e4,
        0xe26e4d26e4c36e4b46e4a56e4976e4886e4796e46a6e45b6e44d6e43e6e4306e,
        0x4216e4136e4046e3f66e3e86e3da6e3cb6e3bd6e3af6e3a16e3936e3856e3776,
        0xe36a6e35c6e34e6e3416e3336e3256e3186e30a6e2fd6e2f06e2e26e2d56e2c8,
        0x6e2bb6e2ae6e2a06e2936e2876e27a6e26d6e2606e2536e2466e23a6e22d6e22,
        0x16e2146e2086e1fb6e1ef6e1e36e1d66e1ca6e1be6e1b26e1a66e19a6e18e6e1,
        0x826e1766e16a6e15e6e1536e1476e13b6e1306e1246e1196e10e6e1026e0f76e,
        0x0ec6e0e06e0d56e0ca6e0bf6e0b46e0a96e09e6e0936e0886e07e6e0736e0686,
        0xe05e6e0536e0486e03e6e0346e0296e01f6e0156e00a6e0006dff66dfec6dfe2,
        0x6dfd86dfce6dfc46dfba6dfb06dfa76df9d6df936df8a6df806df776df6d6df6,
        0x46df5b6df516df486df3f6df366df2d6df236df1a6df116df096df006def76de,
        0xee6dee56dedd6ded46decc6dec36debb6deb26deaa6dea26de996de916de896d,
        0xe816de796de716de696de616de596de516de496de426de3a6de326de2b6de236,
        0xde1c6de146de0d6de066ddfe6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb86ddb16ddab6dda46dd9e6dd976dd916dd8a6dd846dd7d6dd776dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd356dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd096dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc586dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc396dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3fa7b3e27b3b37b36d7b3117b29f7b2197b1807b0d47b0187af4b7ae707ad8,
        0x87ac957ab967aa8e7a97e7a8687a74b7a6297a5037a3da7a2ae7a17f7a05079f,
        0x2079def79cbe79b8e79a5f7993179804796d9795b07948979364792417912179,
        0x00378ee878dd078cba78ba778a97789897887e78776786717856f7846f783727,
        0x8277781807808b77f9977ea977dbc77cd277bea77b0577a22779427786377788,
        0x776ae775d7775027742f7735f77291771c4770fa7703276f6c76ea876de676d2,
        0x676c6776bab76af076a3776980768cb7681776765766b57660676559764ad764,
        0x037635b762b47620e7616a760c87602675f8775ee875e4b75daf75d1575c7c75,
        0xbe475b4d75ab875a2375990758fe7586e757de7574f756c275636755ab755207,
        0x54977540f75388753027527d751f975176750f47507374ff274f7374ef474e77,
        0x74dfa74d7e74d0374c8974c0f74b9774b1f74aa874a32749bd74948748d47486,
        0x1747ef7477d7470d7469c7462d745be74550744e3744767440a7439f74334742,
        0xca74261741f87419074128740c17405b73ff573f9073f2b73ec773e6473e0173,
        0xd9f73d3d73cdc73c7b73c1b73bbc73b5d73afe73aa073a43739e6739897392d7,
        0x38d2738777381c737c2737687370f736b77365e73607735af7355873502734ac,
        0x7345673401733ad7335873304732b17325e7320b731b97316773116730c57307,
        0x47302472fd472f8472f3572ee772e9872e4a72dfc72daf72d6272d1672cc972c,
        0x7d72c3272be772b9c72b5172b0772abd72a7472a2a729e272999729517290972,
        0x8c17287a72833727ec727a6727607271a726d47268f7264a72606725c17257d7,
        0x2539724f6724b3724707242d723eb723a97236772325722e4722a37226272222,
        0x721e1721a17216172122720e3720a4720657202671fe871faa71f6c71f2f71ef,
        0x271eb571e7871e3b71dff71dc371d8771d4b71d1071cd471c9971c5f71c2471b,
        0xea71baf71b7671b3c71b0271ac971a9071a5771a1f719e6719ae719767193e71,
        0x906718cf71898718617182a717f3717bd71787717517171b716e5716af7167a7,
        0x164571610715db715a7715727153e7150a714d6714a37146f7143c71409713d6,
        0x713a3713717133e7130c712da712a8712767124471213711e2711b1711807114,
        0xf7111e710ee710be7108e7105e7102e70ffe70fcf70f9f70f7070f4170f1270e,
        0xe370eb570e8670e5870e2a70dfc70dce70da170d7370d4670d1870ceb70cbe70,
        0xc9170c6570c3870c0c70be070bb370b8770b5c70b3070b0470ad970aae70a827,
        0x0a5770a2d70a02709d7709ad70982709587092e70904708da708b0708877085d,
        0x708347080b707e2707b970790707677073f70716706ee706c67069d706757064,
        0xe70626705fe705d7705af70588705617053a70513704ec704c57049f70478704,
        0x527042c70406703e0703ba703947036e7034970323702fe702d8702b37028e70,
        0x2697024570220701fb701d7701b27018e7016a7014670122700fe700da700b77,
        0x0093700707004c70029700066ffe36ffc06ff9d6ff7a6ff586ff356ff136fef0,
        0x6fece6feac6fe8a6fe686fe466fe246fe026fde16fdbf6fd9e6fd7d6fd5b6fd3,
        0xa6fd196fcf86fcd76fcb76fc966fc756fc556fc356fc146fbf46fbd46fbb46fb,
        0x946fb746fb546fb356fb156faf66fad66fab76fa986fa796fa5a6fa3b6fa1c6f,
        0x9fd6f9de6f9c06f9a16f9836f9646f9466f9286f90a6f8ec6f8ce6f8b06f8926,
        0xf8746f8576f8396f81c6f7fe6f7e16f7c46f7a76f78a6f76d6f7506f7336f716,
        0x6f6fa6f6dd6f6c16f6a46f6886f66c6f64f6f6336f6176f5fb6f5df6f5c46f5a,
        0x86f58c6f5716f5556f53a6f51e6f5036f4e86f4cd6f4b26f4976f47c6f4616f4,
        0x466f42c6f4116f3f76f3dc6f3c26f3a76f38d6f3736f3596f33f6f3256f30b6f,
        0x2f16f2d76f2be6f2a46f28b6f2716f2586f23f6f2256f20c6f1f36f1da6f1c16,
        0xf1a86f18f6f1776f15e6f1456f12d6f1146f0fc6f0e36f0cb6f0b36f09b6f083,
        0x6f06b6f0536f03b6f0236f00b6eff46efdc6efc56efad6ef966ef7e6ef676ef5,
        0x06ef396ef226ef0a6eef46eedd6eec66eeaf6ee986ee826ee6b6ee556ee3e6ee,
        0x286ee116edfb6ede56edcf6edb96eda36ed8d6ed776ed616ed4b6ed366ed206e,
        0xd0a6ecf56ecdf6ecca6ecb56ec9f6ec8a6ec756ec606ec4b6ec366ec216ec0c6,
        0xebf86ebe36ebce6ebba6eba56eb906eb7c6eb686eb536eb3f6eb2b6eb176eb03,
        0x6eaef6eadb6eac76eab36ea9f6ea8c6ea786ea646ea516ea3d6ea2a6ea166ea0,
        0x36e9f06e9dd6e9ca6e9b66e9a36e9906e97e6e96b6e9586e9456e9326e9206e9,
        0x0d6e8fb6e8e86e8d66e8c36e8b16e89f6e88d6e87b6e8696e8576e8456e8336e,
        0x8216e80f6e7fd6e7ec6e7da6e7c86e7b76e7a56e7946e7836e7716e7606e74f6,
        0xe73e6e72d6e71c6e70b6e6fa6e6e96e6d86e6c76e6b76e6a66e6956e6856e674,
        0x6e6646e6536e6436e6336e6236e6126e6026e5f26e5e26e5d26e5c26e5b26e5a,
        0x36e5936e5836e5746e5646e5546e5456e5366e5266e5176e5086e4f86e4e96e4,
        0xda6e4cb6e4bc6e4ad6e49e6e48f6e4806e4726e4636e4546e4466e4376e4286e,
        0x41a6e40c6e3fd6e3ef6e3e16e3d36e3c46e3b66e3a86e39a6e38c6e37e6e3716,
        0xe3636e3556e3476e33a6e32c6e31f6e3116e3046e2f66e2e96e2dc6e2ce6e2c1,
        0x6e2b46e2a76e29a6e28d6e2806e2736e2666e25a6e24d6e2406e2346e2276e21,
        0xa6e20e6e2016e1f56e1e96e1dc6e1d06e1c46e1b86e1ac6e1a06e1946e1886e1,
        0x7c6e1706e1646e1596e14d6e1416e1366e12a6e11f6e1136e1086e0fd6e0f16e,
        0x0e66e0db6e0d06e0c56e0b96e0ae6e0a46e0996e08e6e0836e0786e06e6e0636,
        0xe0586e04e6e0436e0396e02e6e0246e01a6e00f6e0056dffb6dff16dfe76dfdd,
        0x6dfd36dfc96dfbf6dfb56dfac6dfa26df986df8f6df856df7b6df726df696df5,
        0xf6df566df4d6df436df3a6df316df286df1f6df166df0d6df046defb6def36de,
        0xea6dee16ded86ded06dec76debf6deb66deae6dea66de9d6de956de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4d6de456de3e6de366de2e6de276de1f6,
        0xde186de116de096de026ddfb6ddf36ddec6dde56ddde6ddd76ddd06ddc96ddc2,
        0x6ddbc6ddb56ddae6dda76dda16dd9a6dd946dd8d6dd876dd816dd7a6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd386dd336dd2d6dd276dd,
        0x226dd1c6dd176dd116dd0c6dd076dd026dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd56dcd06dccb6dcc76dcc26dcbd6dcb96dcb56dcb06dcac6dca86,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 205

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
        checkHeight grid (reachTick 151 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 205 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 205 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 205 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 205 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P205
