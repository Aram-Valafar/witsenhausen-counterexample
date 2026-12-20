import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P147

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006cbfb6cbed6cbd56cbb46cb8a6cb576cb1a6cad66ca886ca326c9d46c96,
        0xe6c9006c88a6c80d6c78a6c6ff6c66f6c5d86c53b6c4986c3f16c3456c2936c1,
        0xdd6c1246c0666bfa46bedf6be176bd4c6bc7e6bbad6badb6ba066b92f6b8576b,
        0x77d6b6a26b5c56b4e76b4086b3296b2496b1686b0876afa66aec46ade26ad006,
        0xac1f6ab3d6aa5c6a97a6a89a6a7b96a6d96a5fa6a51b6a43d6a35f6a2826a1a6,
        0x6a0ca69ff069f1669e3d69d6569c8e69bb769ae269a0e6993a6986869796696c,
        0x6695f6695286945a6938e692c3691f86912f6906768fa068eda68e1568d5168c,
        0x8e68bcc68b0b68a4b6898c688cf68812687566869c685e26852a68472683bb68,
        0x306682516819e680eb6803967f8967ed967e2b67d7d67cd067c2467b7967acf6,
        0x7a266797e678d7678306778b676e667643675a0674fe6745d673bd6731d6727f,
        0x671e167144670a86700d66f7266ed966e4066da866d1166c7a66be466b4f66ab,
        0xb66a28669956690366872667e166751666c266634665a6665196648d66401663,
        0x76662ec66262661d966151660c96604265fbc65f3665eb165e2c65da865d2565,
        0xca265c2065b9f65b1e65a9e65a1e6599f65920658a265825657a86572c656b06,
        0x5635655ba65540654c66544d653d56535d652e56526e651f8651826510c65097,
        0x6502364faf64f3b64ec864e5664de464d7264d0164c9164c2064bb164b4164ad,
        0x364a64649f6649896491c648af64843647d76476c64701646976462d645c3645,
        0x5a644f16448964421643b964352642eb642856421e641b964154640ef6408a64,
        0x02663fc263f5f63efc63e9963e3763dd563d7463d1263cb263c5163bf163b916,
        0x3b3263ad363a7463a16639b76395a638fc6389f63842637e66378a6372e636d3,
        0x636786361d635c2635686350e634b56345b63402633aa63351632f9632a26324,
        0xa631f36319c63146630ef630996304462fee62f9962f4462ef062e9b62e4762d,
        0xf362da062d4d62cfa62ca762c5562c0362bb162b5f62b0e62abd62a6c62a1b62,
        0x9cb6297b6292b628dc6288c6283d627ee627a06275262704626b6626686261b6,
        0x25ce6258162534624e86249c6245062404623b96236d62322622d86228d62243,
        0x621f9621af621656211c620d2620896204161ff861fb061f6861f2061ed861e9,
        0x061e4961e0261dbb61d7561d2e61ce861ca261c5c61c1661bd161b8c61b4761b,
        0x0261abd61a7961a35619f1619ad6196961926618e26189f6185c6181a617d761,
        0x7956175361711616cf6168d6164c6160b615ca615896154861508614c7614876,
        0x144761408613c861389613496130a612cb6128d6124e61210611d26119461156,
        0x61118610da6109d610606102360fe660fa960f6d60f3060ef460eb860e7c60e4,
        0x060e0560dca60d8e60d5360d1860cde60ca360c6860c2e60bf460bba60b8060b,
        0x4660b0d60ad460a9a60a6160a28609f0609b76097e609466090e608d66089e60,
        0x8666082f607f7607c060789607526071b606e4606ae60677606416060b605d56,
        0x059f6056960534604fe604c9604946045f6042a603f5603c06038c6035760323,
        0x602ef602bb602876025460220601ed601b9601866015360120600ed600bb6008,
        0x860056600245fff15ffbf5ff8e5ff5c5ff2a5fef95fec75fe965fe655fe345fe,
        0x035fdd25fda25fd715fd415fd115fce15fcb15fc815fc515fc215fbf25fbc25f,
        0xb935fb645fb355fb065fad75faa95fa7a5fa4c5fa1d5f9ef5f9c15f9935f9655,
        0xf9375f90a5f8dc5f8af5f8815f8545f8275f7fa5f7cd5f7a15f7745f7485f71b,
        0x5f6ef5f6c35f6975f66b5f63f5f6135f5e85f5bc5f5915f5665f53a5f50f5f4e,
        0x45f4ba5f48f5f4645f43a5f40f5f3e55f3bb5f3915f3675f33d5f3135f2ea5f2,
        0xc05f2975f26d5f2445f21b5f1f25f1c95f1a05f1775f14f5f1265f0fe5f0d65f,
        0x0ad5f0855f05d5f0355f00e5efe65efbe5ef975ef6f5ef485ef215eefa5eed35,
        0xeeac5ee855ee5f5ee385ee115edeb5edc55ed9f5ed795ed535ed2d5ed075ece1,
        0x5ecbc5ec965ec715ec4b5ec265ec015ebdc5ebb75eb925eb6d5eb495eb245eb0,
        0x05eadb5eab75ea935ea6f5ea4b5ea275ea035e9e05e9bc5e9995e9755e9525e9,
        0x2f5e90b5e8e85e8c55e8a35e8805e85d5e83b5e8185e7f65e7d35e7b15e78f5e,
        0x76d5e74b5e7295e7075e6e65e6c45e6a35e6815e6605e63f5e61e5e5fd5e5dc5,
        0xe5bb5e59a5e5795e5595e5385e5185e4f75e4d75e4b75e4975e4775e4575e437,
        0x5e4185e3f85e3d85e3b95e39a5e37a5e35b5e33c5e31d5e2fe5e2df5e2c05e2a,
        0x25e2835e2655e2465e2285e20a5e1ec5e1cd5e1b05e1925e1745e1565e1385e1,
        0x1b5e0fd5e0e05e0c35e0a55e0885e06b5e04e5e0315e0155dff85dfdb5dfbf5d,
        0xfa25df865df6a5df4d5df315df155def95dedd5dec25dea65de8a5de6f5de535,
        0xde385de1c5de015dde65ddcb5ddb05dd955dd7a5dd605dd455dd2a5dd105dcf6,
        0x5dcdb5dcc15dca75dc8d5dc735dc595dc3f5dc255dc0c5dbf25dbd95dbbf5dba,
        0x65db8c5db735db5a5db415db285db0f5daf75dade5dac55daad5da945da7c5da,
        0x645da4b5da335da1b5da035d9eb5d9d35d9bc5d9a45d98d5d9755d95e5d9465d,
        0x92f5d9185d9015d8ea5d8d35d8bc5d8a55d88e5d8785d8615d84b5d8345d81e5,
        0xd8085d7f25d7dc5d7c65d7b05d79a5d7845d76e5d7595d7435d72e5d7185d703,
        0x5d6ee5d6d95d6c45d6af5d69a5d6855d6705d65c5d6475d6335d61e5d60a5d5f,
        0x65d5e15d5cd5d5b95d5a55d5915d57e5d56a5d5565d5435d52f5d51c5d5085d4,
        0xf55d4e25d4cf5d4bc5d4a95d4965d4835d4715d45e5d44b5d4395d4275d4145d,
        0x4025d3f05d3de5d3cc5d3ba5d3a85d3965d3855d3735d3615d3505d33f5d32d5,
        0xd31c5d30b5d2fa5d2e95d2d85d2c75d2b65d2a65d2955d2855d2745d2645d254,
        0x5d2435d2335d2235d2135d2035d1f45d1e45d1d45d1c55d1b55d1a65d1965d18,
        0x75d1785d1695d15a5d14b5d13c5d12d5d11e5d1105d1015d0f35d0e45d0d65d0,
        0xc85d0ba5d0ac5d09e5d0905d0825d0745d0665d0595d04b5d03e5d0305d0235d,
        0x0165d0095cffc5cfef5cfe25cfd55cfc85cfbc5cfaf5cfa25cf965cf8a5cf7d5,
        0xcf715cf655cf595cf4d5cf415cf365cf2a5cf1e5cf135cf075cefc5cef15cee5,
        0x5ceda5cecf5cec45ceb95ceae5cea45ce995ce8f5ce845ce7a5ce6f5ce655ce5,
        0xb5ce515ce475ce3d5ce335ce295ce205ce165ce0d5ce035cdfa5cdf05cde75cd,
        0xde5cdd55cdcc5cdc35cdbb5cdb25cda95cda15cd985cd905cd885cd7f5cd775c,
        0xd6f5cd675cd605cd585cd505cd485cd415cd3a5cd325cd2b5cd245cd1d5cd165,
        0xcd0f5cd085cd015ccfa5ccf45cced5cce75cce05ccda5ccd45ccce5ccc85ccc2,
        0x5ccbc5ccb75ccb15ccab5cca65cca05cc9b5cc965cc915cc8c5cc875cc825cc7,
        0xd5cc785cc745cc6f5cc6b5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4b5cc,
        0x475cc435cc405cc3d5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6cbfe6cbf46cbe16cbc56cb9f6cb706cb396caf86caaf6ca5d6ca036c9a06c93,
        0x66c8c56c84b6c7cb6c7446c6b76c6236c5896c4e96c4446c39b6c2ec6c2386c1,
        0x806c0c46c0046bf416be7a6bdb16bce46bc156bb446ba706b99a6b8c36b7e96b,
        0x70f6b6336b5556b4776b3986b2b96b1d86b0f76b0166af346ae536ad716ac8f6,
        0xabad6aacc6a9eb6a9096a8296a7496a6696a58a6a4ab6a3cd6a2f06a2136a138,
        0x6a05d69f8269ea969dd069cf969c2269b4c69a77699a3698d0697fe6972e6965,
        0xe6958f694c1693f4693286925d69193690cb6900368f3c68e7768db268cef68c,
        0x2c68b6b68aab689eb6892d68870687b4686f96863f68586684cd684166836068,
        0x2ab681f7681446809267fe167f3167e8267dd367d2667c7a67bce67b2467a7a6,
        0x79d26792a67883677dd6773867694675f16754f674ad6740c6736d672ce67230,
        0x67192670f66705a66fbf66f2566e8c66df466d5c66cc566c2f66b9a66b0566a7,
        0x1669de6694c668ba6682966799667096667b665ed6655f664d366447663bb663,
        0x31662a76621d661956610d6608565fff65f7965ef365e6e65dea65d6665ce365,
        0xc6165bdf65b5e65ade65a5e659de6595f658e165863657e66576a656ee656726,
        0x55f76557d655036548a654116539965321652aa65233651bd65147650d26505d,
        0x64fe964f7564f0264e8f64e1d64dab64d3a64cc964c5864be864b7964b0a64a9,
        0xb64a2d649bf64952648e5648796480d647a264736646cc64662645f86458e645,
        0x25644bd64454643ed643856431e642b864251641ec6418664121640bc6405863,
        0xff463f9163f2d63ecb63e6863e0663da463d4363ce263c8163c2163bc163b616,
        0x3b0263aa363a45639e6639886392b638ce6387163814637b86375c63700636a5,
        0x6364a635ef635956353b634e1634886342f633d66337e63325632cd632766321,
        0xf631c7631716311a630c46306e6301962fc362f6e62f1a62ec562e7162e1d62d,
        0xca62d7662d2362cd062c7e62c2c62bda62b8862b3662ae562a9462a44629f362,
        0x9a36295362903628b46286562816627c7627796272a626dd6268f62641625f46,
        0x25a76255a6250e624c2624766242a623de6239362348622fd622b2622686221e,
        0x621d46218a62140620f7620ae620656201c61fd461f8c61f4461efc61eb461e6,
        0xd61e2661ddf61d9861d5161d0b61cc561c7f61c3961bf461bae61b6961b2461a,
        0xe061a9b61a5761a13619cf6198b6194761904618c16187e6183b617f8617b661,
        0x77461732616f0616ae6166d6162b615ea615a96156961528614e8614a7614676,
        0x1427613e8613a8613696132a612eb612ac6126d6122f611f1611b26117561137,
        0x610f9610bc6107e610416100460fc860f8b60f4f60f1260ed660e9a60e5e60e2,
        0x360de760dac60d7160d3660cfb60cc060c8660c4b60c1160bd760b9d60b6360b,
        0x2a60af060ab760a7e60a4560a0c609d36099b609626092a608f2608ba6088260,
        0x84a60813607dc607a46076d6073660700606c9606926065c60626605f0605ba6,
        0x05846054e60519604e3604ae60479604446040f603db603a6603726033d60309,
        0x602d5602a16026d6023a60206601d3601a06016d6013a60107600d4600a16006,
        0xf6003d6000b5ffd85ffa75ff755ff435ff115fee05feaf5fe7e5fe4d5fe1c5fd,
        0xeb5fdba5fd8a5fd595fd295fcf95fcc95fc995fc695fc395fc0a5fbda5fbab5f,
        0xb7c5fb4c5fb1d5faef5fac05fa915fa635fa345fa065f9d85f9aa5f97c5f94e5,
        0xf9205f8f35f8c55f8985f86b5f83e5f8115f7e45f7b75f78a5f75e5f7315f705,
        0x5f6d95f6ad5f6815f6555f6295f5fe5f5d25f5a75f57b5f5505f5255f4fa5f4c,
        0xf5f4a45f47a5f44f5f4255f3fa5f3d05f3a65f37c5f3525f3285f2fe5f2d55f2,
        0xab5f2825f2595f22f5f2065f1dd5f1b55f18c5f1635f13b5f1125f0ea5f0c15f,
        0x0995f0715f0495f0215effa5efd25efab5ef835ef5c5ef355ef0d5eee65eebf5,
        0xee995ee725ee4b5ee255edfe5edd85edb25ed8c5ed665ed405ed1a5ecf45ecce,
        0x5eca95ec835ec5e5ec395ec145ebee5ebc95eba55eb805eb5b5eb375eb125eae,
        0xe5eac95eaa55ea815ea5d5ea395ea155e9f15e9ce5e9aa5e9875e9635e9405e9,
        0x1d5e8fa5e8d75e8b45e8915e86e5e84c5e8295e8075e7e45e7c25e7a05e77e5e,
        0x75c5e73a5e7185e6f75e6d55e6b35e6925e6715e64f5e62e5e60d5e5ec5e5cb5,
        0xe5aa5e58a5e5695e5485e5285e5085e4e75e4c75e4a75e4875e4675e4475e427,
        0x5e4085e3e85e3c95e3a95e38a5e36b5e34c5e32d5e30e5e2ef5e2d05e2b15e29,
        0x35e2745e2565e2375e2195e1fb5e1dd5e1be5e1a15e1835e1655e1475e12a5e1,
        0x0c5e0ef5e0d15e0b45e0975e07a5e05d5e0405e0235e0065dfea5dfcd5dfb05d,
        0xf945df785df5b5df3f5df235df075deeb5decf5deb45de985de7c5de615de455,
        0xde2a5de0f5ddf45ddd95ddbe5dda35dd885dd6d5dd525dd385dd1d5dd035dce8,
        0x5dcce5dcb45dc9a5dc805dc665dc4c5dc325dc185dbff5dbe55dbcc5dbb25db9,
        0x95db805db675db4e5db355db1c5db035daea5dad25dab95daa15da885da705da,
        0x575da3f5da275da0f5d9f75d9df5d9c85d9b05d9985d9815d9695d9525d93b5d,
        0x9235d90c5d8f55d8de5d8c75d8b05d89a5d8835d86c5d8565d8405d8295d8135,
        0xd7fd5d7e75d7d15d7bb5d7a55d78f5d7795d7645d74e5d7395d7235d70e5d6f9,
        0x5d6e35d6ce5d6b95d6a45d68f5d67b5d6665d6515d63d5d6285d6145d6005d5e,
        0xb5d5d75d5c35d5af5d59b5d5875d5745d5605d54c5d5395d5255d5125d4ff5d4,
        0xec5d4d85d4c55d4b25d4a05d48d5d47a5d4675d4555d4425d4305d41d5d40b5d,
        0x3f95d3e75d3d55d3c35d3b15d39f5d38d5d37c5d36a5d3595d3475d3365d3255,
        0xd3145d3025d2f15d2e05d2d05d2bf5d2ae5d29d5d28d5d27c5d26c5d25c5d24b,
        0x5d23b5d22b5d21b5d20b5d1fb5d1ec5d1dc5d1cc5d1bd5d1ad5d19e5d18f5d17,
        0xf5d1705d1615d1525d1435d1355d1265d1175d1085d0fa5d0ec5d0dd5d0cf5d0,
        0xc15d0b35d0a55d0975d0895d07b5d06d5d05f5d0525d0445d0375d02a5d01c5d,
        0x00f5d0025cff55cfe85cfdb5cfcf5cfc25cfb55cfa95cf9c5cf905cf845cf775,
        0xcf6b5cf5f5cf535cf475cf3b5cf305cf245cf185cf0d5cf025cef65ceeb5cee0,
        0x5ced55ceca5cebf5ceb45cea95ce9e5ce945ce895ce7f5ce745ce6a5ce605ce5,
        0x65ce4c5ce425ce385ce2e5ce245ce1b5ce115ce085cdfe5cdf55cdec5cde35cd,
        0xda5cdd15cdc85cdbf5cdb65cdae5cda55cd9d5cd945cd8c5cd845cd7b5cd735c,
        0xd6b5cd635cd5c5cd545cd4c5cd455cd3d5cd365cd2f5cd275cd205cd195cd125,
        0xcd0b5cd045ccfe5ccf75ccf15ccea5cce45ccdd5ccd75ccd15cccb5ccc55ccbf,
        0x5ccb95ccb45ccae5cca95cca35cc9e5cc995cc935cc8e5cc895cc845cc7f5cc7,
        0xb5cc765cc725cc6d5cc695cc645cc605cc5c5cc585cc545cc505cc4c5cc495cc,
        0x455cc425cc3e5cc3b5cc385cc345cc315cc2e5cc2c5cc295cc265cc235cc215c,
        0xc1f5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 147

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
        checkHeight grid (reachTick 83 147) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 147 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 147 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 147 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 147 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 147 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P147
