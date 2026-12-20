import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bfe85bf885bed85bde85bcb85bb485b9985b7a85b5785b3085b0585ad,
        0x785aa585a7085a37859fa859bb8597885933858ea8589f8585185800857ad857,
        0x5785700856a68564a855ec8558c8552b854c885463853fe853968532e852c485,
        0x259851ed8518185113850a58503684fc684f5684ee584e7484e0284d9184d1e8,
        0x4cac84c3984bc784b5484ae184a6e849fb8498984916848a384831847bf8474d,
        0x846db84669845f88458784516844a684436843c684357842e8842798420b8419,
        0xd84130840c38405783feb83f8083f1583eaa83e4083dd783d6e83d0583c9d83c,
        0x3683bcf83b6883b0283a9d83a38839d38396f8390c838a983847837e58378383,
        0x723836c28366283603835a483546834e88348b8342e833d2833768331b832c08,
        0x32668320c831b28315983101830a98305282ffb82fa482f4e82ef982ea482e4f,
        0x82dfb82da782d5482d0182cae82c5c82c0b82bba82b6982b1982ac982a7a82a2,
        0xb829dc8298e82940828f3828a6828598280d827c2827768272b826e182696826,
        0x4d82603825ba8257182529824e182499824528240b823c58237f82339822f382,
        0x2ae8226982225821e18219d8215982116820d3820918204f8200d81fcb81f8a8,
        0x1f4981f0981ec881e8881e4981e0981dca81d8b81d4d81d0f81cd181c9381c56,
        0x81c1881bdc81b9f81b6381b2781aeb81ab081a7581a3a819ff819c58198b8195,
        0x181917818de818a58186c81833817fb817c38178b817538171c816e5816ae816,
        0x77816418160a815d48159f8156981534814ff814ca81495814618142d813f981,
        0x3c5813918135e8132b812f8812c581293812608122e811fd811cb81199811688,
        0x113781106810d5810a581074810448101480fe580fb580f8680f5680f2780ef9,
        0x80eca80e9c80e6d80e3f80e1180de380db680d8880d5b80d2e80d0180cd480ca,
        0x880c7c80c4f80c2380bf780bcc80ba080b7580b4980b1e80af380ac980a9e80a,
        0x7380a4980a1f809f5809cb809a1809788094e80925808fc808d3808aa8088280,
        0x8598083180809807e0807b88079180769807418071a806f3806cc806a58067e8,
        0x0657806318060a805e4805be80598805728054c8052680501804db804b680491,
        0x8046c8044780422803fd803d9803b4803908036c803488032480300802dc802b,
        0x980295802728024f8022c80209801e6801c3801a08017e8015b8013980117800,
        0xf5800d3800b18008f8006e8004c8002b800097ffe87ffc77ffa67ff857ff647f,
        0xf437ff237ff027fee27fec27fea17fe817fe617fe417fe227fe027fde27fdc37,
        0xfda37fd847fd657fd467fd277fd087fce97fcca7fcac7fc8d7fc6f7fc507fc32,
        0x7fc147fbf67fbd87fbba7fb9c7fb7f7fb617fb437fb267fb097faeb7face7fab,
        0x17fa947fa777fa5a7fa3e7fa217fa047f9e87f9cc7f9af7f9937f9777f95b7f9,
        0x3f7f9237f9077f8eb7f8d07f8b47f8997f87d7f8627f8477f82c7f8117f7f67f,
        0x7db7f7c07f7a57f78a7f7707f7557f73b7f7207f7067f6ec7f6d27f6b87f69e7,
        0xf6847f66a7f6507f6377f61d7f6037f5ea7f5d07f5b77f59e7f5857f56c7f553,
        0x7f53a7f5217f5087f4ef7f4d67f4be7f4a57f48d7f4747f45c7f4447f42c7f41,
        0x47f3fc7f3e47f3cc7f3b47f39c7f3847f36d7f3557f33e7f3267f30f7f2f77f2,
        0xe07f2c97f2b27f29b7f2847f26d7f2567f23f7f2297f2127f1fb7f1e57f1ce7f,
        0x1b87f1a27f18b7f1757f15f7f1497f1337f11d7f1077f0f17f0db7f0c57f0b07,
        0xf09a7f0857f06f7f05a7f0447f02f7f01a7f0057efef7efda7efc57efb07ef9c,
        0x7ef877ef727ef5d7ef497ef347ef1f7ef0b7eef67eee27eece7eeba7eea57ee9,
        0x17ee7d7ee697ee557ee417ee2d7ee197ee067edf27edde7edcb7edb77eda47ed,
        0x907ed7d7ed6a7ed567ed437ed307ed1d7ed0a7ecf77ece47ecd17ecbe7ecab7e,
        0xc997ec867ec737ec617ec4e7ec3c7ec297ec177ec047ebf27ebe07ebce7ebbc7,
        0xebaa7eb987eb867eb747eb627eb507eb3e7eb2d7eb1b7eb097eaf87eae67ead5,
        0x7eac37eab27eaa17ea8f7ea7e7ea6d7ea5c7ea4b7ea3a7ea297ea187ea077e9f,
        0x67e9e57e9d47e9c47e9b37e9a37e9927e9817e9717e9617e9507e9407e9307e9,
        0x1f7e90f7e8ff7e8ef7e8df7e8cf7e8bf7e8af7e89f7e88f7e8807e8707e8607e,
        0x8517e8417e8317e8227e8127e8037e7f47e7e47e7d57e7c67e7b77e7a87e7987,
        0xe7897e77a7e76b7e75c7e74e7e73f7e7307e7217e7137e7047e6f57e6e77e6d8,
        0x7e6ca7e6bb7e6ad7e69e7e6907e6827e6747e6657e6577e6497e63b7e62d7e61,
        0xf7e6117e6037e5f57e5e87e5da7e5cc7e5be7e5b17e5a37e5967e5887e57b7e5,
        0x6d7e5607e5527e5457e5387e52b7e51d7e5107e5037e4f67e4e97e4dc7e4cf7e,
        0x4c27e4b57e4a87e49c7e48f7e4827e4757e4697e45c7e4507e4437e4377e42a7,
        0xe41e7e4127e4057e3f97e3ed7e3e17e3d47e3c87e3bc7e3b07e3a47e3987e38c,
        0x7e3807e3757e3697e35d7e3517e3467e33a7e32e7e3237e3177e30c7e3007e2f,
        0x57e2e97e2de7e2d37e2c87e2bc7e2b17e2a67e29b7e2907e2857e27a7e26f7e2,
        0x647e2597e24e7e2437e2397e22e7e2237e2187e20e7e2037e1f97e1ee7e1e47e,
        0x1d97e1cf7e1c47e1ba7e1b07e1a67e19b7e1917e1877e17d7e1737e1697e15f7,
        0xe1557e14b7e1417e1377e12d7e1247e11a7e1107e1077e0fd7e0f37e0ea7e0e0,
        0x7e0d77e0cd7e0c47e0bb7e0b17e0a87e09f7e0957e08c7e0837e07a7e0717e06,
        0x87e05f7e0567e04d7e0447e03b7e0327e02a7e0217e0187e00f7e0077dffe7df,
        0xf67dfed7dfe57dfdc7dfd47dfcb7dfc37dfbb7dfb27dfaa7dfa27df9a7df927d,
        0xf897df817df797df717df697df617df597df527df4a7df427df3a7df337df2b7,
        0xdf237df1c7df147df0c7df057defe7def67deef7dee77dee07ded97ded17deca,
        0x7dec37debc7deb57deae7dea77dea07de997de927de8b7de847de7d7de767de7,
        0x07de697de627de5c7de557de4e7de487de417de3b7de347de2e7de287de217de,
        0x1b7de157de0e7de087de027ddfc7ddf67ddf07ddea7dde47ddde7ddd87ddd27d,
        0xdcc7ddc67ddc17ddbb7ddb57ddb07ddaa7dda47dd9f7dd997dd947dd8e7dd897,
        0xdd847dd7e7dd797dd747dd6f7dd697dd647dd5f7dd5a7dd557dd507dd4b7dd46,
        0x7dd417dd3c7dd377dd337dd2e7dd297dd247dd207dd1b7dd167dd127dd0d7dd0,
        0x97dd057dd007dcfc7dcf77dcf37dcef7dceb7dce67dce27dcde7dcda7dcd67dc,
        0xd27dcce7dcca7dcc67dcc27dcbf7dcbb7dcb77dcb37dcb07dcac7dca87dca57d,
        0xca17dc9e7dc9a7dc977dc947dc907dc8d7dc8a7dc867dc837dc807dc7d7dc7a7,
        0xdc777dc747dc717dc6e7dc6b7dc687dc657dc637dc607dc5d7dc5a7dc587dc55,
        0x7dc537dc507dc4e7dc4b7dc497dc467dc447dc427dc407dc3d7dc3b7dc397dc3,
        0x77dc357dc337dc317dc2f7dc2d7dc2b7dc297dc277dc267dc247dc227dc217dc,
        0x1f7dc1e7dc1c7dc1b7dc197dc187dc167dc157dc147dc127dc117dc107dc0f7d,
        0xc0e7dc0d7dc0c7dc0b7dc0a7dc097dc087dc077dc077dc067dc057dc057dc047,
        0xdc047dc037dc037dc027dc027dc017dc017dc017dc017dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bff85bfb85bf285be585bd585bc085ba785b8a85b6985b4485b1b85aee85ab,
        0xe85a8b85a5385a19859db8599a859568590e858c48587885828857d685782857,
        0x2c856d3856788561b855bc8555c854f98549685430853ca85362852f98528e85,
        0x223851b78514a850dc8506d84ffe84f8e84f1d84eac84e3b84dc984d5784ce58,
        0x4c7284c0084b8d84b1a84aa784a34849c28494f848dc8486a847f78478584713,
        0x846a284630845bf8454e844de8446d843fe8438e8431f842b084242841d48416,
        0x7840fa8408d8402183fb583f4a83edf83e7583e0b83da283d3983cd183c6983c,
        0x0283b9b83b3583acf83a6a83a05839a18393d838da8387883816837b48375383,
        0x6f28369283633835d38357583517834b98345c83400833a483348832ed832938,
        0x3238831df831868312d830d58307d8302682fcf82f7982f2382ece82e7982e25,
        0x82dd182d7d82d2a82cd882c8582c3482be282b9182b4182af182aa182a5282a0,
        0x3829b58296782919828cc8288082833827e78279c8275182706826bb82671826,
        0x28825df825968254d82505824bd824768242f823e8823a28235c82316822d182,
        0x28c8224782203821bf8217b82138820f5820b2820708202e81fec81fab81f6a8,
        0x1f2981ee881ea881e6881e2981dea81dab81d6c81d2e81cf081cb281c7481c37,
        0x81bfa81bbd81b8181b4581b0981acd81a9281a5781a1c819e2819a88196e8193,
        0x4818fa818c1818888184f81817817df817a78176f8173781700816c981692816,
        0x5c81625815ef815ba815848154e81519814e4814b08147b8144781413813df81,
        0x3ab813788134481311812df812ac8127a8124781215811e4811b2811818114f8,
        0x111e810ee810bd8108d8105c8102c80ffc80fcd80f9d80f6e80f3f80f1080ee1,
        0x80eb380e8480e5680e2880dfa80dcd80d9f80d7280d4580d1880ceb80cbe80c9,
        0x280c6580c3980c0d80be180bb680b8a80b5f80b3480b0980ade80ab380a8980a,
        0x5e80a3480a0a809e0809b68098d809638093a80911808e8808bf808968086d80,
        0x8458081d807f4807cc807a58077d807558072e80706806df806b8806918066a8,
        0x06448061d805f7805d1805ab805858055f8053980513804ee804c9804a38047e,
        0x804598043480410803eb803c7803a28037e8035a8033680312802ee802cb802a,
        0x780284802608023d8021a801f7801d4801b28018f8016d8014a8012880106800,
        0xe4800c2800a08007e8005d8003b8001a7fff97ffd77ffb67ff957ff747ff547f,
        0xf337ff137fef27fed27feb17fe917fe717fe517fe327fe127fdf27fdd37fdb37,
        0xfd947fd757fd557fd367fd177fcf97fcda7fcbb7fc9c7fc7e7fc607fc417fc23,
        0x7fc057fbe77fbc97fbab7fb8d7fb707fb527fb357fb177fafa7fadd7fac07faa,
        0x37fa867fa697fa4c7fa2f7fa137f9f67f9da7f9bd7f9a17f9857f9697f94d7f9,
        0x317f9157f8f97f8de7f8c27f8a77f88b7f8707f8547f8397f81e7f8037f7e87f,
        0x7cd7f7b27f7987f77d7f7637f7487f72e7f7137f6f97f6df7f6c57f6ab7f6917,
        0xf6777f65d7f6437f62a7f6107f5f77f5dd7f5c47f5ab7f5917f5787f55f7f546,
        0x7f52d7f5147f4fc7f4e37f4ca7f4b27f4997f4817f4687f4507f4387f4207f40,
        0x87f3f07f3d87f3c07f3a87f3907f3787f3617f3497f3327f31a7f3037f2ec7f2,
        0xd57f2bd7f2a67f28f7f2787f2617f24b7f2347f21d7f2077f1f07f1d97f1c37f,
        0x1ad7f1967f1807f16a7f1547f13e7f1287f1127f0fc7f0e67f0d07f0bb7f0a57,
        0xf08f7f07a7f0647f04f7f03a7f0247f00f7effa7efe57efd07efbb7efa67ef91,
        0x7ef7c7ef687ef537ef3e7ef2a7ef157ef017eeec7eed87eec47eeaf7ee9b7ee8,
        0x77ee737ee5f7ee4b7ee377ee237ee107edfc7ede87edd57edc17edad7ed9a7ed,
        0x877ed737ed607ed4d7ed397ed267ed137ed007eced7ecda7ecc77ecb57eca27e,
        0xc8f7ec7d7ec6a7ec577ec457ec327ec207ec0e7ebfb7ebe97ebd77ebc57ebb37,
        0xeba17eb8f7eb7d7eb6b7eb597eb477eb357eb247eb127eb007eaef7eadd7eacc,
        0x7eabb7eaa97ea987ea877ea757ea647ea537ea427ea317ea207ea0f7e9fe7e9e,
        0xe7e9dd7e9cc7e9bb7e9ab7e99a7e98a7e9797e9697e9587e9487e9387e9277e9,
        0x177e9077e8f77e8e77e8d77e8c77e8b77e8a77e8977e8877e8787e8687e8587e,
        0x8497e8397e82a7e81a7e80b7e7fb7e7ec7e7dd7e7cd7e7be7e7af7e7a07e7917,
        0xe7827e7737e7647e7557e7467e7377e7297e71a7e70b7e6fd7e6ee7e6df7e6d1,
        0x7e6c27e6b47e6a67e6977e6897e67b7e66c7e65e7e6507e6427e6347e6267e61,
        0x87e60a7e5fc7e5ee7e5e17e5d37e5c57e5b87e5aa7e59c7e58f7e5817e5747e5,
        0x667e5597e54c7e53e7e5317e5247e5177e50a7e4fd7e4ef7e4e27e4d57e4c97e,
        0x4bc7e4af7e4a27e4957e4897e47c7e46f7e4637e4567e4497e43d7e4317e4247,
        0xe4187e40b7e3ff7e3f37e3e77e3da7e3ce7e3c27e3b67e3aa7e39e7e3927e386,
        0x7e37a7e36f7e3637e3577e34b7e3407e3347e3297e31d7e3117e3067e2fb7e2e,
        0xf7e2e47e2d87e2cd7e2c27e2b77e2ac7e2a07e2957e28a7e27f7e2747e2697e2,
        0x5e7e2547e2497e23e7e2337e2287e21e7e2137e2087e1fe7e1f37e1e97e1de7e,
        0x1d47e1ca7e1bf7e1b57e1ab7e1a07e1967e18c7e1827e1787e16e7e1647e15a7,
        0xe1507e1467e13c7e1327e1297e11f7e1157e10b7e1027e0f87e0ef7e0e57e0dc,
        0x7e0d27e0c97e0bf7e0b67e0ad7e0a37e09a7e0917e0887e07f7e0757e06c7e06,
        0x37e05a7e0517e0497e0407e0377e02e7e0257e01c7e0147e00b7e0027dffa7df,
        0xf17dfe97dfe07dfd87dfcf7dfc77dfbf7dfb67dfae7dfa67df9e7df967df8d7d,
        0xf857df7d7df757df6d7df657df5d7df567df4e7df467df3e7df367df2f7df277,
        0xdf1f7df187df107df097df017defa7def27deeb7dee47dedc7ded57dece7dec7,
        0x7debf7deb87deb17deaa7dea37de9c7de957de8e7de877de817de7a7de737de6,
        0xc7de667de5f7de587de527de4b7de457de3e7de387de317de2b7de247de1e7de,
        0x187de127de0b7de057ddff7ddf97ddf37dded7dde77dde17dddb7ddd57ddcf7d,
        0xdc97ddc47ddbe7ddb87ddb27ddad7dda77dda27dd9c7dd977dd917dd8c7dd867,
        0xdd817dd7c7dd767dd717dd6c7dd677dd627dd5c7dd577dd527dd4d7dd487dd44,
        0x7dd3f7dd3a7dd357dd307dd2b7dd277dd227dd1d7dd197dd147dd107dd0b7dd0,
        0x77dd027dcfe7dcfa7dcf57dcf17dced7dce97dce47dce07dcdc7dcd87dcd47dc,
        0xd07dccc7dcc87dcc47dcc07dcbd7dcb97dcb57dcb17dcae7dcaa7dca77dca37d,
        0xca07dc9c7dc997dc957dc927dc8f7dc8b7dc887dc857dc827dc7f7dc7b7dc787,
        0xdc757dc727dc6f7dc6c7dc6a7dc677dc647dc617dc5e7dc5c7dc597dc567dc54,
        0x7dc517dc4f7dc4c7dc4a7dc487dc457dc437dc417dc3e7dc3c7dc3a7dc387dc3,
        0x67dc347dc327dc307dc2e7dc2c7dc2a7dc287dc277dc257dc237dc227dc207dc,
        0x1e7dc1d7dc1b7dc1a7dc187dc177dc167dc147dc137dc127dc117dc107dc0e7d,
        0xc0d7dc0c7dc0b7dc0a7dc0a7dc097dc087dc077dc067dc067dc057dc047dc047,
        0xdc037dc037dc027dc027dc027dc017dc017dc017dc007dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 215 247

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
        checkHeight grid (reachTick 215 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 215 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 215 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P247
