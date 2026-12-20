import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P138

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006a7fd6a7f56a7e86a7d56a7bd6a7a06a77d6a7566a7296a6f86a6c16a68,
        0x66a6456a6006a5b76a5696a5166a4c06a4656a4066a3a36a33c6a2d26a2646a1,
        0xf26a17d6a1056a0896a00b69f8969f0569e7e69df569d6969cda69c4a69bb769,
        0xb2269a8c699f369959698bd6981f69780696e06963e6959b694f769452693ac6,
        0x93056925d691b56910b6906168fb768f0c68e6068db468d0868c5b68baf68b01,
        0x68a54689a7688f96884c6879e686f16864368596684e86843b6838e682e16823,
        0x568188680dc6803167f8567eda67e2f67d8567cdb67c3167b8867adf67a37679,
        0x8f678e8678416779a676f46764f675aa6750567461673be6731b67279671d767,
        0x1366709566ff566f5666eb766e1866d7b66cde66c4166ba566b0966a6f669d46,
        0x693b668a26680966771666da66643665ad6651866483663ee6635b662c766235,
        0x661a3661126608165ff065f6165ed265e4365db565d2865c9b65c0f65b8365af,
        0x865a6e659e46595a658d165849657c16573a656b36562d655a8655236549e654,
        0x1a653976531465292652106518e6510d6508d6500d64f8e64f0f64e9164e1364,
        0xd9664d1964c9d64c2164ba564b2b64ab064a36649bd64944648cb64853647dc6,
        0x4765646ee64678646026458d64518644a464430643bc64349642d764264641f3,
        0x6418164110640a06403063fc063f5163ee263e7463e0663d9863d2b63cbe63c5,
        0x263be663b7a63b0f63aa463a39639cf63966638fc638936382b637c36375b636,
        0xf36368c63626635bf63559634f46348e63429633c563361632fd632996323663,
        0x1d3631716310f630ad6304b62fea62f8962f2962ec862e6962e0962daa62d4b6,
        0x2cec62c8e62c3062bd362b7562b1862abc62a5f62a03629a76294c628f162896,
        0x6283b627e1627876272d626d46267a62622625c96257162519624c1624696241,
        0x2623bb623656230e622b8622636220d621b8621636210e620ba620656201161f,
        0xbe61f6a61f1761ec461e7161e1f61dcd61d7b61d2961cd861c8761c3661be561,
        0xb9561b4461af461aa561a5561a06619b7619686191a618cb6187d6182f617e26,
        0x179461747616fa616ae6166161615615c96157d61531614e66149b6145061405,
        0x613bb6137161326612dd612936124961200611b76116e61126610dd610956104,
        0xd6100560fbe60f7660f2f60ee860ea160e5b60e1460dce60d8860d4260cfd60c,
        0xb760c7260c2d60be860ba460b5f60b1b60ad760a9360a4f60a0b609c86098560,
        0x942608ff608bd6087a60838607f6607b46077260731606ef606ae6066d6062c6,
        0x05eb605ab6056b6052a604ea604ab6046b6042b603ec603ad6036e6032f602f1,
        0x602b26027460236601f8601ba6017c6013f60101600c4600876004a6000e5ffd,
        0x15ff955ff585ff1c5fee05fea55fe695fe2e5fdf25fdb75fd7c5fd415fd075fc,
        0xcc5fc925fc585fc1d5fbe45fbaa5fb705fb375fafd5fac45fa8b5fa525fa195f,
        0x9e15f9a85f9705f9385f9005f8c85f8905f8585f8215f7ea5f7b25f77b5f7445,
        0xf70e5f6d75f6a15f66a5f6345f5fe5f5c85f5925f55c5f5275f4f15f4bc5f487,
        0x5f4525f41d5f3e85f3b45f37f5f34b5f3175f2e35f2af5f27b5f2475f2145f1e,
        0x05f1ad5f17a5f1475f1145f0e15f0ae5f07c5f0495f0175efe55efb35ef815ef,
        0x4f5ef1d5eeec5eeba5ee895ee585ee275edf65edc55ed945ed645ed335ed035e,
        0xcd35eca35ec735ec435ec135ebe45ebb45eb855eb555eb265eaf75eac85ea995,
        0xea6b5ea3c5ea0e5e9df5e9b15e9835e9555e9275e8f95e8cc5e89e5e8715e844,
        0x5e8165e7e95e7bc5e78f5e7635e7365e7095e6dd5e6b15e6845e6585e62c5e60,
        0x15e5d55e5a95e57e5e5525e5275e4fc5e4d05e4a55e47b5e4505e4255e3fa5e3,
        0xd05e3a65e37b5e3515e3275e2fd5e2d35e2aa5e2805e2565e22d5e2045e1da5e,
        0x1b15e1885e15f5e1375e10e5e0e55e0bd5e0945e06c5e0445e01c5dff45dfcc5,
        0xdfa45df7c5df555df2d5df065dede5deb75de905de695de425de1b5ddf55ddce,
        0x5dda85dd815dd5b5dd355dd0f5dce95dcc35dc9d5dc775dc525dc2c5dc075dbe,
        0x15dbbc5db975db725db4d5db285db035dade5daba5da955da715da4d5da285da,
        0x045d9e05d9bc5d9995d9755d9515d92e5d90a5d8e75d8c45d8a05d87d5d85a5d,
        0x8375d8155d7f25d7cf5d7ad5d78a5d7685d7465d7245d7025d6e05d6be5d69c5,
        0xd67a5d6585d6375d6165d5f45d5d35d5b25d5915d5705d54f5d52e5d50d5d4ed,
        0x5d4cc5d4ac5d48b5d46b5d44b5d42b5d40b5d3eb5d3cb5d3ab5d38b5d36c5d34,
        0xc5d32d5d30e5d2ee5d2cf5d2b05d2915d2725d2545d2355d2165d1f85d1d95d1,
        0xbb5d19d5d17e5d1605d1425d1245d1075d0e95d0cb5d0ae5d0905d0735d0555d,
        0x0385d01b5cffe5cfe15cfc45cfa75cf8a5cf6e5cf515cf355cf185cefc5cee05,
        0xcec45cea75ce8c5ce705ce545ce385ce1c5ce015cde55cdca5cdaf5cd935cd78,
        0x5cd5d5cd425cd275cd0d5ccf25ccd75ccbd5cca25cc885cc6d5cc535cc395cc1,
        0xf5cc055cbeb5cbd15cbb85cb9e5cb845cb6b5cb525cb385cb1f5cb065caed5ca,
        0xd45cabb5caa25ca895ca715ca585ca3f5ca275ca0f5c9f65c9de5c9c65c9ae5c,
        0x9965c97e5c9675c94f5c9375c9205c9085c8f15c8da5c8c25c8ab5c8945c87d5,
        0xc8665c8505c8395c8225c80c5c7f55c7df5c7c85c7b25c79c5c7865c7705c75a,
        0x5c7445c72e5c7195c7035c6ee5c6d85c6c35c6ae5c6985c6835c66e5c6595c64,
        0x55c6305c61b5c6065c5f25c5dd5c5c95c5b55c5a05c58c5c5785c5645c5505c5,
        0x3c5c5295c5155c5015c4ee5c4db5c4c75c4b45c4a15c48e5c47b5c4685c4555c,
        0x4425c42f5c41d5c40a5c3f85c3e55c3d35c3c15c3af5c39d5c38b5c3795c3675,
        0xc3555c3435c3325c3205c30f5c2fe5c2ec5c2db5c2ca5c2b95c2a85c2975c286,
        0x5c2765c2655c2555c2445c2345c2235c2135c2035c1f35c1e35c1d35c1c35c1b,
        0x45c1a45c1945c1855c1755c1665c1575c1485c1395c12a5c11b5c10c5c0fd5c0,
        0xee5c0e05c0d15c0c35c0b45c0a65c0985c08a5c07c5c06e5c0605c0525c0455c,
        0x0375c0295c01c5c00f5c0015bff45bfe75bfda5bfcd5bfc05bfb35bfa65bf9a5,
        0xbf8d5bf815bf745bf685bf5c5bf505bf445bf385bf2c5bf205bf145bf095befd,
        0x5bef15bee65bedb5becf5bec45beb95beae5bea35be995be8e5be835be795be6,
        0xe5be645be595be4f5be455be3b5be315be275be1d5be145be0a5be005bdf75bd,
        0xed5bde45bddb5bdd25bdc95bdc05bdb75bdae5bda55bd9d5bd945bd8c5bd835b,
        0xd7b5bd735bd6b5bd635bd5b5bd535bd4b5bd445bd3c5bd345bd2d5bd265bd1e5,
        0xbd175bd105bd095bd025bcfc5bcf55bcee5bce85bce15bcdb5bcd55bcce5bcc8,
        0x5bcc25bcbc5bcb75bcb15bcab5bca65bca05bc9b5bc955bc905bc8b5bc865bc8,
        0x15bc7c5bc775bc735bc6e5bc6a5bc655bc615bc5d5bc595bc555bc515bc4d5bc,
        0x495bc455bc425bc3e5bc3b5bc385bc355bc315bc2e5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc155bc135bc125bc105bc0e5bc0c5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6a7ff6a7f96a7ef6a7de6a7c96a7ae6a78f6a76a6a73f6a7106a6dc6a6a36a66,
        0x56a6236a5dc6a5906a53f6a4eb6a4926a4356a3d46a3706a3076a29b6a22b6a1,
        0xb76a1416a0c76a04a69fca69f4769ec169e3969daf69d2169c9269c0069b6c69,
        0xad769a3f699a66990a6986e697d0697306968f695ec69549694a4693ff693586,
        0x92b16920969160690b66900c68f6168eb668e0a68d5e68cb168c0568b5868aab,
        0x689fd68950688a2687f56874768699685ec6853f68491683e4683376828b681d,
        0xe681326808667fdb67f2f67e8467dda67d3067c8667bdc67b3367a8b679e3679,
        0x3b67894677ed67747676a1675fc67557674b36740f6736c672ca672286718667,
        0x0e56704566fa566f0666e6766dc966d2c66c8f66bf366b5766abc66a21669876,
        0x68ee66855667bd667256668e665f866562664cd66438663a4663116627e661ec,
        0x6615a660c96603865fa865f1965e8a65dfc65d6e65ce165c5565bc965b3e65ab,
        0x365a286599f659166588d658056577e656f765670655ea65565654e06545c653,
        0xd865355652d365250651cf6514e650cd6504d64fce64f4e64ed064e5264dd464,
        0xd5764cdb64c5f64be364b6864aed64a73649f964980649086488f64818647a06,
        0x4729646b36463d645c764552644de6446a643f664383643106429d6422b641ba,
        0x64149640d86406863ff863f8863f1963eab63e3d63dcf63d6163cf463c8863c1,
        0xc63bb063b4463ad963a6f63a046399a63931638c86385f637f76378f63727636,
        0xc063659635f26358c63526634c16345c633f7633936332f632cb632686320563,
        0x1a263140630de6307c6301b62fba62f5962ef962e9862e3962dd962d7a62d1c6,
        0x2cbd62c5f62c0162ba462b4762aea62a8d62a31629d5629796291e628c362868,
        0x6280e627b46275a62700626a76264e625f56259d62545624ed624956243e623e,
        0x7623906233a622e36228d62238621e26218d62138620e46208f6203b61fe761f,
        0x9461f4161eed61e9b61e4861df661da461d5261d0061caf61c5e61c0d61bbd61,
        0xb6c61b1c61acd61a7d61a2e619de6199061941618f2618a46185661809617bb6,
        0x176e61721616d4616876163b615ef615a3615576150c614c1614756142b613e0,
        0x613966134b61301612b86126e61225611dc611936114a61102610b9610716102,
        0x960fe160f9a60f5360f0c60ec560e7e60e3860df160dab60d6560d1f60cda60c,
        0x9560c5060c0b60bc660b8160b3d60af960ab560a7160a2d609ea609a66096360,
        0x921608de6089b6085960817607d5607936075160710606cf6068d6064c6060c6,
        0x05cb6058b6054a6050a604ca6048b6044b6040c603cd6038d6034f60310602d1,
        0x602936025560217601d96019b6015d60120600e3600a6600696002c5ffef5ffb,
        0x35ff765ff3a5fefe5fec35fe875fe4b5fe105fdd55fd9a5fd5f5fd245fce95fc,
        0xaf5fc755fc3a5fc005fbc75fb8d5fb535fb1a5fae15faa85fa6f5fa365f9fd5f,
        0x9c45f98c5f9545f91c5f8e45f8ac5f8745f83d5f8055f7ce5f7975f7605f7295,
        0xf6f25f6bc5f6855f64f5f6195f5e35f5ad5f5775f5425f50c5f4d75f4a25f46d,
        0x5f4385f4035f3ce5f39a5f3655f3315f2fd5f2c95f2955f2615f22d5f1fa5f1c,
        0x75f1935f1605f12d5f0fa5f0c85f0955f0625f0305effe5efcc5ef9a5ef685ef,
        0x365ef055eed35eea25ee715ee3f5ee0e5edde5edad5ed7c5ed4c5ed1b5eceb5e,
        0xcbb5ec8b5ec5b5ec2b5ebfb5ebcc5eb9c5eb6d5eb3e5eb0f5eae05eab15ea825,
        0xea545ea255e9f75e9c85e99a5e96c5e93e5e9105e8e35e8b55e8885e85a5e82d,
        0x5e8005e7d35e7a65e7795e74c5e7205e6f35e6c75e69b5e66e5e6425e6165e5e,
        0xb5e5bf5e5935e5685e53c5e5115e4e65e4bb5e4905e4655e43a5e4105e3e55e3,
        0xbb5e3905e3665e33c5e3125e2e85e2be5e2955e26b5e2425e2185e1ef5e1c65e,
        0x19d5e1745e14b5e1225e0f95e0d15e0a85e0805e0585e0305e0085dfe05dfb85,
        0xdf905df685df415df195def25decb5dea45de7d5de565de2f5de085dde15ddbb,
        0x5dd945dd6e5dd485dd225dcfc5dcd65dcb05dc8a5dc645dc3f5dc195dbf45dbc,
        0xf5dba95db845db5f5db3a5db165daf15dacc5daa85da835da5f5da3b5da165d9,
        0xf25d9ce5d9ab5d9875d9635d93f5d91c5d8f95d8d55d8b25d88f5d86c5d8495d,
        0x8265d8035d7e15d7be5d79c5d7795d7575d7355d7135d6f15d6cf5d6ad5d68b5,
        0xd6695d6485d6265d6055d5e45d5c25d5a15d5805d55f5d53e5d51e5d4fd5d4dc,
        0x5d4bc5d49b5d47b5d45b5d43b5d41b5d3fb5d3db5d3bb5d39b5d37c5d35c5d33,
        0xd5d31d5d2fe5d2df5d2c05d2a15d2825d2635d2445d2265d2075d1e85d1ca5d1,
        0xac5d18e5d16f5d1515d1335d1155d0f85d0da5d0bc5d09f5d0815d0645d0475d,
        0x0295d00c5cfef5cfd25cfb55cf995cf7c5cf5f5cf435cf265cf0a5ceee5ced25,
        0xceb65ce9a5ce7e5ce625ce465ce2a5ce0f5cdf35cdd85cdbc5cda15cd865cd6b,
        0x5cd505cd355cd1a5ccff5cce55ccca5ccaf5cc955cc7b5cc605cc465cc2c5cc1,
        0x25cbf85cbde5cbc45cbab5cb915cb785cb5e5cb455cb2c5cb125caf95cae05ca,
        0xc75caae5ca965ca7d5ca645ca4c5ca335ca1b5ca035c9ea5c9d25c9ba5c9a25c,
        0x98a5c9725c95b5c9435c92b5c9145c8fd5c8e55c8ce5c8b75c8a05c8895c8725,
        0xc85b5c8445c82e5c8175c8005c7ea5c7d45c7bd5c7a75c7915c77b5c7655c74f,
        0x5c7395c7245c70e5c6f85c6e35c6ce5c6b85c6a35c68e5c6795c6645c64f5c63,
        0xa5c6255c6115c5fc5c5e85c5d35c5bf5c5ab5c5965c5825c56e5c55a5c5465c5,
        0x335c51f5c50b5c4f85c4e45c4d15c4be5c4aa5c4975c4845c4715c45e5c44b5c,
        0x4395c4265c4135c4015c3ee5c3dc5c3ca5c3b85c3a65c3945c3825c3705c35e5,
        0xc34c5c33b5c3295c3185c3065c2f55c2e45c2d35c2c25c2b15c2a05c28f5c27e,
        0x5c26d5c25d5c24c5c23c5c22c5c21b5c20b5c1fb5c1eb5c1db5c1cb5c1bb5c1a,
        0xc5c19c5c18d5c17d5c16e5c15f5c14f5c1405c1315c1225c1135c1045c0f65c0,
        0xe75c0d95c0ca5c0bc5c0ad5c09f5c0915c0835c0755c0675c0595c04b5c03e5c,
        0x0305c0235c0155c0085bffb5bfed5bfe05bfd35bfc65bfba5bfad5bfa05bf945,
        0xbf875bf7b5bf6e5bf625bf565bf4a5bf3e5bf325bf265bf1a5bf0e5bf035bef7,
        0x5beec5bee05bed55beca5bebf5beb45bea95be9e5be935be885be7e5be735be6,
        0x95be5f5be545be4a5be405be365be2c5be225be185be0f5be055bdfc5bdf25bd,
        0xe95bde05bdd65bdcd5bdc45bdbb5bdb25bdaa5bda15bd985bd905bd885bd7f5b,
        0xd775bd6f5bd675bd5f5bd575bd4f5bd475bd405bd385bd315bd295bd225bd1b5,
        0xbd145bd0d5bd065bcff5bcf85bcf25bceb5bce45bcde5bcd85bcd15bccb5bcc5,
        0x5bcbf5bcb95bcb45bcae5bca85bca35bc9d5bc985bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc755bc715bc6c5bc685bc635bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x475bc445bc405bc3d5bc395bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc165bc145bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 138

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
        checkHeight grid (reachTick 79 138) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 138 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 138 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 138 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 138 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 138 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 138 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P138
