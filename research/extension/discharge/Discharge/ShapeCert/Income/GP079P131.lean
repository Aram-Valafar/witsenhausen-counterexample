import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P131

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000068bff68bfa68bf368be868bdb68bcb68bb868ba268b8968b6e68b4f68b2,
        0xe68b0b68ae468abb68a8f68a6068a2f689fb689c56898d6895268914688d4688,
        0x926884e68807687be6877368726686d76868668633685de685876852f684d568,
        0x4786841b683bb6835b682f8682946822f681c868160680f66808c6802067fb36,
        0x7f4467ed567e6567df367d8167d0d67c9967c2467bae67b3767ac067a47679ce,
        0x67955678da67860677e467768676ec6766f675f167573674f567476673f76737,
        0x8672f867279671f867178670f76707766ff666f7466ef366e7266df066d6f66c,
        0xed66c6b66bea66b6866ae666a64669e266961668df6685d667dc6675a666d966,
        0x658665d666555664d566454663d366353662d266252661d266153660d3660546,
        0x5fd565f5665ed765e5865dda65d5c65cde65c6165be465b6765aea65a6d659f1,
        0x65975658fa6587e65803657886570e656946561a655a065527654ae65435653b,
        0xd65345652cd65256651de65168650f16507b6500564f8f64f1a64ea564e3164d,
        0xbc64d4864cd564c6264bef64b7c64b0a64a9864a26649b564944648d36486364,
        0x7f36478364713646a464636645c764559644eb6447e64411643a464338642cc6,
        0x4260641f4641896411e640b46404a63fe063f7663f0d63ea463e3b63dd363d6b,
        0x63d0463c9c63c3563bce63b6863b0263a9c63a37639d16396d63908638a46384,
        0x0637dc6377963716636b363650635ee6358c6352b634ca6346963408633a7633,
        0x47632e76328863229631ca6316b6310d630ae6305162ff362f9662f3962edc62,
        0xe8062e2362dc762d6c62d1062cb562c5b62c0062ba662b4c62af262a9862a3f6,
        0x29e66298e62935628dd628856282d627d66277f62728626d16267b62625625cf,
        0x6257962524624cf6247a62425623d16237c62328622d5622816222e621db6218,
        0x862136620e4620916204061fee61f9d61f4c61efb61eaa61e5a61e0961db961d,
        0x6a61d1a61ccb61c7c61c2d61bde61b9061b4261af461aa661a5861a0b619be61,
        0x97161924618d86188c6183f617f4617a86175d61711616c66167b61631615e66,
        0x159c6155261508614bf614756142c613e36139a6135261309612c16127961231,
        0x611ea611a26115b61114610cd610866104060ff960fb360f6d60f2760ee260e9,
        0xd60e5760e1260dcd60d8960d4460d0060cbc60c7860c3460bf160bad60b6a60b,
        0x2760ae460aa160a5f60a1c609da609986095660915608d360892608516081060,
        0x7cf6078e6074e6070d606cd6068d6064d6060e605ce6058f6055060511604d26,
        0x04936045460416603d86039a6035c6031e602e1602a36026660229601ec601af,
        0x6017260136600f9600bd6008160045600095ffce5ff925ff575ff1c5fee15fea,
        0x65fe6b5fe315fdf65fdbc5fd825fd485fd0e5fcd45fc9b5fc615fc285fbef5fb,
        0xb65fb7d5fb445fb0c5fad35fa9b5fa635fa2b5f9f35f9bb5f9845f94c5f9155f,
        0x8de5f8a75f8705f8395f8025f7cc5f7955f75f5f7295f6f35f6bd5f6875f6525,
        0xf61c5f5e75f5b25f57d5f5485f5135f4de5f4aa5f4755f4415f40d5f3d95f3a5,
        0x5f3715f33d5f30a5f2d65f2a35f2705f23d5f20a5f1d75f1a55f1725f1405f10,
        0xd5f0db5f0a95f0775f0455f0145efe25efb15ef7f5ef4e5ef1d5eeec5eebb5ee,
        0x8a5ee5a5ee295edf95edc95ed985ed685ed385ed095ecd95eca95ec7a5ec4b5e,
        0xc1b5ebec5ebbd5eb8e5eb605eb315eb025ead45eaa65ea775ea495ea1b5e9ed5,
        0xe9c05e9925e9655e9375e90a5e8dd5e8af5e8825e8565e8295e7fc5e7d05e7a3,
        0x5e7775e74b5e71e5e6f25e6c65e69b5e66f5e6435e6185e5ed5e5c15e5965e56,
        0xb5e5405e5155e4ea5e4c05e4955e46b5e4405e4165e3ec5e3c25e3985e36e5e3,
        0x455e31b5e2f15e2c85e29f5e2765e24c5e2235e1fa5e1d25e1a95e1805e1585e,
        0x12f5e1075e0df5e0b75e08f5e0675e03f5e0175dff05dfc85dfa15df795df525,
        0xdf2b5df045dedd5deb65de905de695de425de1c5ddf65ddcf5dda95dd835dd5d,
        0x5dd375dd115dcec5dcc65dca15dc7b5dc565dc315dc0c5dbe75dbc25db9d5db7,
        0x85db535db2f5db0a5dae65dac25da9e5da795da555da315da0e5d9ea5d9c65d9,
        0xa35d97f5d95c5d9395d9155d8f25d8cf5d8ac5d88a5d8675d8445d8225d7ff5d,
        0x7dd5d7bb5d7985d7765d7545d7325d7115d6ef5d6cd5d6ac5d68a5d6695d6475,
        0xd6265d6055d5e45d5c35d5a25d5815d5615d5405d5205d4ff5d4df5d4bf5d49e,
        0x5d47e5d45e5d43e5d41f5d3ff5d3df5d3c05d3a05d3815d3615d3425d3235d30,
        0x45d2e55d2c65d2a75d2895d26a5d24c5d22d5d20f5d1f15d1d25d1b45d1965d1,
        0x785d15a5d13d5d11f5d1015d0e45d0c65d0a95d08c5d06f5d0515d0345d0185c,
        0xffb5cfde5cfc15cfa55cf885cf6c5cf4f5cf335cf175cefb5cedf5cec35cea75,
        0xce8b5ce6f5ce545ce385ce1d5ce025cde65cdcb5cdb05cd955cd7a5cd5f5cd44,
        0x5cd2a5cd0f5ccf45ccda5ccc05cca55cc8b5cc715cc575cc3d5cc235cc095cbe,
        0xf5cbd65cbbc5cba35cb895cb705cb575cb3e5cb255cb0c5caf35cada5cac15ca,
        0xa85ca905ca775ca5f5ca465ca2e5ca165c9fe5c9e65c9ce5c9b65c99e5c9865c,
        0x96f5c9575c9405c9285c9115c8fa5c8e35c8cb5c8b45c89e5c8875c8705c8595,
        0xc8435c82c5c8165c7ff5c7e95c7d35c7bd5c7a75c7915c77b5c7655c74f5c73a,
        0x5c7245c70f5c6f95c6e45c6cf5c6b95c6a45c68f5c67a5c6655c6515c63c5c62,
        0x75c6135c5fe5c5ea5c5d65c5c15c5ad5c5995c5855c5715c55d5c54a5c5365c5,
        0x225c50f5c4fb5c4e85c4d55c4c25c4af5c49b5c4895c4765c4635c4505c43d5c,
        0x42b5c4185c4065c3f45c3e15c3cf5c3bd5c3ab5c3995c3875c3765c3645c3525,
        0xc3415c32f5c31e5c30d5c2fb5c2ea5c2d95c2c85c2b75c2a65c2965c2855c274,
        0x5c2645c2535c2435c2335c2235c2125c2025c1f25c1e35c1d35c1c35c1b35c1a,
        0x45c1945c1855c1765c1665c1575c1485c1395c12a5c11b5c10d5c0fe5c0ef5c0,
        0xe15c0d25c0c45c0b65c0a85c0995c08b5c07d5c0705c0625c0545c0465c0395c,
        0x02b5c01e5c0115c0035bff65bfe95bfdc5bfcf5bfc35bfb65bfa95bf9d5bf905,
        0xbf845bf775bf6b5bf5f5bf535bf475bf3b5bf2f5bf235bf175bf0c5bf005bef5,
        0x5bee95bede5bed35bec85bebd5beb25bea75be9c5be925be875be7c5be725be6,
        0x85be5d5be535be495be3f5be355be2b5be215be185be0e5be045bdfb5bdf25bd,
        0xe85bddf5bdd65bdcd5bdc45bdbb5bdb25bdaa5bda15bd985bd905bd885bd7f5b,
        0xd775bd6f5bd675bd5f5bd575bd4f5bd485bd405bd395bd315bd2a5bd235bd1b5,
        0xbd145bd0d5bd065bd005bcf95bcf25bcec5bce55bcdf5bcd95bcd25bccc5bcc6,
        0x5bcc05bcba5bcb55bcaf5bca95bca45bc9e5bc995bc945bc8f5bc8a5bc855bc8,
        0x05bc7b5bc765bc725bc6d5bc695bc645bc605bc5c5bc585bc545bc505bc4c5bc,
        0x485bc455bc415bc3e5bc3a5bc375bc345bc315bc2e5bc2b5bc285bc265bc235b,
        0xc205bc1e5bc1c5bc195bc175bc155bc135bc115bc105bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x68bff68bfc68bf668bee68be268bd368bc268bad68b9668b7c68b5f68b3f68b1,
        0xd68af768acf68aa568a7768a4868a15689e0689a96896f68933688f4688b3688,
        0x706882a687e3687996874d686ff686af6865d68609685b36855b68502684a668,
        0x44a683eb6838b68329682c668261681fb681946812b680c16805667fe967f7b6,
        0x7f0d67e9d67e2c67dba67d4767cd367c5e67be967b7267afb67a8367a0b67991,
        0x679176789d67822677a66772a676ad67630675b267534674b667437673b86733,
        0x8672b867238671b867138670b76703666fb566f3466eb266e3166daf66d2e66c,
        0xac66c2a66ba966b2766aa566a23669a1669206689e6681c6679b6671a6669866,
        0x6176659666515664946641366393663126629266212661926611366093660146,
        0x5f9565f1665e9765e1965d9b65d1d65ca065c2265ba565b2865aac65a2f659b3,
        0x65937658bc65841657c66574b656d165657655dd65563654ea65471653f96538,
        0x165309652916521a651a36512c650b66504064fca64f5564ee064e6b64df664d,
        0x8264d0f64c9b64c2864bb564b4364ad064a5f649ed6497c6490b6489b6482a64,
        0x7bb6474b646dc6466d645fe6459064522644b564447643db6436e64302642966,
        0x422a641bf64154640e96407f6401563fab63f4263ed863e7063e0763d9f63d37,
        0x63cd063c6963c0263b9b63b3563acf63a6963a046399f6393a638d6638726380,
        0xe637aa63747636e4636826361f635bd6355c634fa6349963438633d863377633,
        0x17632b863258631f96319a6313c630dd6307f6302262fc462f6762f0a62eae62,
        0xe5162df562d9a62d3e62ce362c8862c2d62bd362b7962b1f62ac562a6c62a136,
        0x29ba6296162909628b16285962802627aa62753626fc626a662650625fa625a4,
        0x6254e624f9624a46244f623fb623a662352622fe622ab6225862204621b26215,
        0xf6210d620ba620696201761fc561f7461f2361ed261e8261e3261de161d9261d,
        0x4261cf361ca361c5461c0661bb761b6961b1b61acd61a7f61a32619e46199761,
        0x94b618fe618b2618656181a617ce6178261737616ec616a1616566160c615c16,
        0x15776152d614e46149a6145161408613bf613766132d612e56129d612556120d,
        0x611c66117e61137610f0610a9610636101c60fd660f9060f4a60f0560ebf60e7,
        0xa60e3560df060dab60d6760d2260cde60c9a60c5660c1260bcf60b8c60b4860b,
        0x0560ac360a8060a3e609fb609b96097760935608f4608b26087160830607ef60,
        0x7ae6076e6072d606ed606ad6066d6062d605ee605ae6056f60530604f1604b26,
        0x047460435603f7603b96037b6033d602ff602c260284602476020a601cd60190,
        0x6015460117600db6009f60063600275ffec5ffb05ff755ff395fefe5fec35fe8,
        0x95fe4e5fe135fdd95fd9f5fd655fd2b5fcf15fcb75fc7e5fc455fc0b5fbd25fb,
        0x995fb615fb285faef5fab75fa7f5fa475fa0f5f9d75f99f5f9685f9305f8f95f,
        0x8c25f88b5f8545f81d5f7e75f7b05f77a5f7445f70e5f6d85f6a25f66c5f6375,
        0xf6025f5cc5f5975f5625f52d5f4f95f4c45f48f5f45b5f4275f3f35f3bf5f38b,
        0x5f3575f3245f2f05f2bd5f28a5f2565f2235f1f15f1be5f18b5f1595f1265f0f,
        0x45f0c25f0905f05e5f02c5effb5efc95ef985ef675ef355ef045eed45eea35ee,
        0x725ee415ee115ede15edb15ed805ed505ed215ecf15ecc15ec925ec625ec335e,
        0xc045ebd55eba65eb775eb485eb1a5eaeb5eabd5ea8f5ea605ea325ea045e9d75,
        0xe9a95e97b5e94e5e9205e8f35e8c65e8995e86c5e83f5e8125e7e65e7b95e78d,
        0x5e7615e7345e7085e6dc5e6b15e6855e6595e62e5e6025e5d75e5ac5e5815e55,
        0x65e52b5e5005e4d55e4aa5e4805e4565e42b5e4015e3d75e3ad5e3835e3595e3,
        0x305e3065e2dd5e2b35e28a5e2615e2385e20f5e1e65e1bd5e1955e16c5e1445e,
        0x11b5e0f35e0cb5e0a35e07b5e0535e02b5e0045dfdc5dfb55df8d5df665df3f5,
        0xdf185def15deca5dea35de7c5de565de2f5de095dde25ddbc5dd965dd705dd4a,
        0x5dd245dcff5dcd95dcb35dc8e5dc695dc435dc1e5dbf95dbd45dbaf5db8a5db6,
        0x65db415db1d5daf85dad45dab05da8b5da675da435da205d9fc5d9d85d9b55d9,
        0x915d96e5d94a5d9275d9045d8e15d8be5d89b5d8785d8565d8335d8105d7ee5d,
        0x7cc5d7a95d7875d7655d7435d7215d7005d6de5d6bc5d69b5d6795d6585d6375,
        0xd6165d5f45d5d35d5b35d5925d5715d5505d5305d50f5d4ef5d4cf5d4ae5d48e,
        0x5d46e5d44e5d42f5d40f5d3ef5d3cf5d3b05d3905d3715d3525d3335d3145d2f,
        0x55d2d65d2b75d2985d2795d25b5d23c5d21e5d2005d1e15d1c35d1a55d1875d1,
        0x695d14c5d12e5d1105d0f35d0d55d0b85d09a5d07d5d0605d0435d0265d0095c,
        0xfec5cfd05cfb35cf965cf7a5cf5d5cf415cf255cf095ceed5ced15ceb55ce995,
        0xce7d5ce625ce465ce2b5ce0f5cdf45cdd95cdbe5cda25cd875cd6d5cd525cd37,
        0x5cd1c5cd025cce75cccd5ccb25cc985cc7e5cc645cc4a5cc305cc165cbfc5cbe,
        0x35cbc95cbb05cb965cb7d5cb635cb4a5cb315cb185caff5cae65cacd5cab55ca,
        0x9c5ca835ca6b5ca535ca3a5ca225ca0a5c9f25c9da5c9c25c9aa5c9925c97b5c,
        0x9635c94b5c9345c91d5c9055c8ee5c8d75c8c05c8a95c8925c87b5c8655c84e5,
        0xc8375c8215c80b5c7f45c7de5c7c85c7b25c79c5c7865c7705c75a5c7445c72f,
        0x5c7195c7045c6ee5c6d95c6c45c6af5c69a5c6855c6705c65b5c6465c6325c61,
        0xd5c6095c5f45c5e05c5cc5c5b75c5a35c58f5c57b5c5675c5545c5405c52c5c5,
        0x195c5055c4f25c4de5c4cb5c4b85c4a55c4925c47f5c46c5c4595c4475c4345c,
        0x4225c40f5c3fd5c3eb5c3d85c3c65c3b45c3a25c3905c37e5c36d5c35b5c3495,
        0xc3385c3275c3155c3045c2f35c2e25c2d15c2c05c2af5c29e5c28d5c27d5c26c,
        0x5c25c5c24b5c23b5c22b5c21b5c20a5c1fa5c1eb5c1db5c1cb5c1bb5c1ac5c19,
        0xc5c18d5c17d5c16e5c15f5c1505c1415c1325c1235c1145c1055c0f75c0e85c0,
        0xda5c0cb5c0bd5c0af5c0a15c0925c0845c0775c0695c05b5c04d5c0405c0325c,
        0x0255c0175c00a5bffd5bff05bfe35bfd65bfc95bfbc5bfaf5bfa35bf965bf8a5,
        0xbf7d5bf715bf655bf595bf4d5bf415bf355bf295bf1d5bf125bf065befb5beef,
        0x5bee45bed95becd5bec25beb75beac5bea25be975be8c5be825be775be6d5be6,
        0x25be585be4e5be445be3a5be305be265be1c5be135be095be005bdf65bded5bd,
        0xe45bdda5bdd15bdc85bdbf5bdb75bdae5bda55bd9d5bd945bd8c5bd835bd7b5b,
        0xd735bd6b5bd635bd5b5bd535bd4c5bd445bd3c5bd355bd2e5bd265bd1f5bd185,
        0xbd115bd0a5bd035bcfc5bcf65bcef5bce95bce25bcdc5bcd55bccf5bcc95bcc3,
        0x5bcbd5bcb85bcb25bcac5bca75bca15bc9c5bc965bc915bc8c5bc875bc825bc7,
        0xd5bc795bc745bc6f5bc6b5bc665bc625bc5e5bc5a5bc565bc525bc4e5bc4a5bc,
        0x475bc435bc405bc3c5bc395bc365bc325bc2f5bc2d5bc2a5bc275bc245bc225b,
        0xc1f5bc1d5bc1b5bc185bc165bc145bc125bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 131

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
        checkHeight grid (reachTick 79 131) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 131 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 131 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 131 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 131 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 131 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P131
