import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P114

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000064800647fe647fc647f8647f4647ef647e9647e1647d9647d0647c6647b,
        0xb647b0647a3647956478764777647676475664743647306471c64708646f2646,
        0xdb646c4646ac64692646786465e646426462664608645ea645cb645ac6458b64,
        0x56a645486452564502644dd644b8644936446c644456441d643f4643cb643a16,
        0x43766434b6431f642f2642c56429764269642396420a641d9641a86417664144,
        0x64111640de640aa64076640416400b63fd563f9f63f6863f3063ef863ebf63e8,
        0x663e4d63e1363dd863d9d63d6263d2663cea63cae63c7163c3363bf563bb763b,
        0x7963b3a63afb63abb63a7b63a3b639fa639b96397863936638f4638b26386f63,
        0x82c637e9637a6637626371e636da63696636516360c635c7635826353c634f66,
        0x34b06346a63423633dd633966334f63308632c06327963231631e9631a163159,
        0x63111630c9630806303762fef62fa662f5d62f1362eca62e8162e3762dee62da,
        0x462d5a62d1162cc762c7d62c3362be962b9e62b5462b0a62abf62a7562a2b629,
        0xe0629966294b62900628b66286b62820627d66278b62740626f5626ab6266062,
        0x615625ca6257f62535624ea6249f624546240a623bf6237462329622df622946,
        0x2249621ff621b46216a6211f620d56208a6204061ff561fab61f6161f1661ecc,
        0x61e8261e3861dee61da461d5a61d1061cc661c7d61c3361be961ba061b5661b0,
        0xd61ac361a7a61a31619e86199f619566190d618c46187b61832617ea617a1617,
        0x5961710616c86168061638615ef615a86156061518614d06148961441613fa61,
        0x3b26136b61324612dd612966124f61208611c26117b61135610ee610a8610626,
        0x101c60fd660f9060f4a60f0460ebf60e7960e3460def60daa60d6460d2060cdb,
        0x60c9660c5160c0d60bc860b8460b4060afc60ab860a7460a30609ed609a96096,
        0x660922608df6089c6085960816607d3607916074e6070c606c96068760645606,
        0x03605c16057f6053e604fc604bb6047a60438603f7603b66037660335602f460,
        0x2b46027360233601f3601b36017360133600f3600b460074600355fff65ffb75,
        0xff775ff395fefa5febb5fe7d5fe3e5fe005fdc25fd835fd465fd085fcca5fc8c,
        0x5fc4f5fc115fbd45fb975fb5a5fb1d5fae05faa35fa675fa2a5f9ee5f9b15f97,
        0x55f9395f8fd5f8c25f8865f84a5f80f5f7d35f7985f75d5f7225f6e75f6ac5f6,
        0x725f6375f5fd5f5c25f5885f54e5f5145f4da5f4a05f4675f42d5f3f45f3ba5f,
        0x3815f3485f30f5f2d65f29d5f2655f22c5f1f45f1bb5f1835f14b5f1135f0db5,
        0xf0a35f06b5f0345effc5efc55ef8e5ef575ef205eee95eeb25ee7b5ee455ee0e,
        0x5edd85eda25ed6b5ed355ecff5ecca5ec945ec5e5ec295ebf35ebbe5eb895eb5,
        0x45eb1f5eaea5eab55ea815ea4c5ea185e9e35e9af5e97b5e9475e9135e8df5e8,
        0xab5e8785e8445e8115e7de5e7aa5e7775e7445e7125e6df5e6ac5e67a5e6475e,
        0x6155e5e25e5b05e57e5e54c5e51a5e4e95e4b75e4865e4545e4235e3f25e3c05,
        0xe38f5e35e5e32e5e2fd5e2cc5e29c5e26b5e23b5e20b5e1db5e1aa5e17b5e14b,
        0x5e11b5e0eb5e0bc5e08c5e05d5e02e5dfff5dfd05dfa15df725df435df145dee,
        0x65deb75de895de5b5de2d5ddfe5ddd05dda35dd755dd475dd1a5dcec5dcbf5dc,
        0x915dc645dc375dc0a5dbdd5dbb05db835db575db2a5dafe5dad15daa55da795d,
        0xa4d5da215d9f55d9c95d99e5d9725d9465d91b5d8f05d8c45d8995d86e5d8435,
        0xd8185d7ee5d7c35d7985d76e5d7435d7195d6ef5d6c55d69b5d6715d6475d61d,
        0x5d5f35d5ca5d5a05d5775d54e5d5245d4fb5d4d25d4a95d4805d4585d42f5d40,
        0x65d3de5d3b55d38d5d3655d33d5d3145d2ec5d2c55d29d5d2755d24d5d2265d1,
        0xfe5d1d75d1b05d1895d1615d13a5d1145d0ed5d0c65d09f5d0795d0525d02c5d,
        0x0055cfdf5cfb95cf935cf6d5cf475cf215cefc5ced65ceb05ce8b5ce665ce405,
        0xce1b5cdf65cdd15cdac5cd875cd625cd3e5cd195ccf45ccd05ccac5cc875cc63,
        0x5cc3f5cc1b5cbf75cbd35cbaf5cb8c5cb685cb455cb215cafe5cada5cab75ca9,
        0x45ca715ca4e5ca2b5ca095c9e65c9c35c9a15c97e5c95c5c93a5c9175c8f55c8,
        0xd35c8b15c88f5c86e5c84c5c82a5c8095c7e75c7c65c7a55c7835c7625c7415c,
        0x7205c6ff5c6de5c6be5c69d5c67c5c65c5c63b5c61b5c5fb5c5db5c5bb5c59b5,
        0xc57b5c55b5c53b5c51b5c4fc5c4dc5c4bd5c49d5c47e5c45f5c4405c4215c402,
        0x5c3e35c3c45c3a55c3865c3685c3495c32b5c30d5c2ee5c2d05c2b25c2945c27,
        0x65c2585c23a5c21d5c1ff5c1e15c1c45c1a75c1895c16c5c14f5c1325c1155c0,
        0xf85c0db5c0be5c0a15c0855c0685c04c5c02f5c0135bff75bfdb5bfbf5bfa35b,
        0xf875bf6b5bf4f5bf335bf185befc5bee15bec55beaa5be8f5be745be595be3e5,
        0xbe235be085bded5bdd25bdb85bd9d5bd835bd685bd4e5bd345bd1a5bd005bce6,
        0x5bccc5bcb25bc985bc7e5bc655bc4b5bc325bc185bbff5bbe65bbcd5bbb35bb9,
        0xa5bb815bb695bb505bb375bb1f5bb065baed5bad55babd5baa55ba8c5ba745ba,
        0x5c5ba445ba2c5ba155b9fd5b9e55b9ce5b9b65b99f5b9875b9705b9595b9425b,
        0x92b5b9145b8fd5b8e65b8cf5b8b95b8a25b88c5b8755b85f5b8495b8325b81c5,
        0xb8065b7f05b7da5b7c55b7af5b7995b7845b76e5b7595b7435b72e5b7195b704,
        0x5b6ef5b6da5b6c55b6b05b69b5b6865b6725b65d5b6495b6345b6205b60c5b5f,
        0x85b5e45b5d05b5bc5b5a85b5945b5805b56d5b5595b5465b5325b51f5b50c5b4,
        0xf95b4e55b4d25b4c05b4ad5b49a5b4875b4755b4625b44f5b43d5b42b5b4185b,
        0x4065b3f45b3e25b3d05b3be5b3ad5b39b5b3895b3785b3665b3555b3435b3325,
        0xb3215b3105b2ff5b2ee5b2dd5b2cc5b2bb5b2ab5b29a5b28a5b2795b2695b259,
        0x5b2485b2385b2285b2185b2085b1f95b1e95b1d95b1ca5b1ba5b1ab5b19b5b18,
        0xc5b17d5b16e5b15f5b1505b1415b1325b1235b1155b1065b0f85b0e95b0db5b0,
        0xcd5b0bf5b0b05b0a25b0945b0875b0795b06b5b05d5b0505b0425b0355b0285b,
        0x01a5b00d5b0005aff35afe65afd95afcd5afc05afb35afa75af9a5af8e5af825,
        0xaf765af695af5d5af515af465af3a5af2e5af225af175af0b5af005aef45aee9,
        0x5aede5aed35aec85aebd5aeb25aea75ae9d5ae925ae885ae7d5ae735ae685ae5,
        0xe5ae545ae4a5ae405ae365ae2c5ae235ae195ae0f5ae065adfd5adf35adea5ad,
        0xe15add85adcf5adc65adbd5adb45adac5ada35ad9b5ad925ad8a5ad825ad7a5a,
        0xd725ad6a5ad625ad5a5ad525ad4b5ad435ad3b5ad345ad2d5ad265ad1e5ad175,
        0xad105ad095ad035acfc5acf55acef5ace85ace25acdc5acd55accf5acc95acc3,
        0x5acbd5acb85acb25acac5aca75aca15ac9c5ac975ac925ac8d5ac885ac835ac7,
        0xe5ac795ac755ac705ac6c5ac675ac635ac5f5ac5b5ac575ac535ac4f5ac4b5ac,
        0x475ac445ac405ac3d5ac3a5ac365ac335ac305ac2d5ac2a5ac285ac255ac225a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x64800647ff647fd647fa647f6647f1647ec647e5647dd647d5647cb647c1647b,
        0x6647a96479c6478e6477f6476f6475e6474c6473a6472664712646fd646e7646,
        0xd0646b86469f646856466b646506463464617645f9645db645bc6459b6457b64,
        0x5596453764513644f0644cb644a66447f644596443164409643e0643b66438c6,
        0x43616433564309642dc642ae642806425164221641f1641c16418f6415d6412b,
        0x640f8640c4640906405b6402663ff063fba63f8363f4c63f1463edc63ea363e6,
        0x963e3063df663dbb63d8063d4463d0863ccc63c8f63c5263c1463bd663b9863b,
        0x5963b1a63adb63a9b63a5b63a1a639d9639986395763915638d3638916384e63,
        0x80b637c86378463740636fc636b8636736362f635e9635a46355f63519634d36,
        0x348d6344763400633b9633726332b632e46329d632556320d631c56317d63135,
        0x630ed630a46305c6301362fca62f8162f3862eef62ea562e5c62e1362dc962d7,
        0xf62d3562cec62ca262c5862c0e62bc362b7962b2f62ae562a9a62a5062a05629,
        0xbb6297062926628db6289062846627fb627b0627656271b626d0626856263a62,
        0x5f0625a56255a6250f624c46247a6242f623e4623996234f62304622b96226f6,
        0x2224621d96218f62144620fa620af620656201a61fd061f8661f3c61ef161ea7,
        0x61e5d61e1361dc961d7f61d3561ceb61ca161c5861c0e61bc461b7b61b3161ae,
        0x861a9f61a5561a0c619c36197a61931618e86189f618576180e617c56177d617,
        0x34616ec616a46165c61613615cb615846153c614f4614ac614656141d613d661,
        0x38f6134761300612b9612726122c611e56119e6115861111610cb610856103f6,
        0x0ff960fb360f6d60f2760ee160e9c60e5760e1160dcc60d8760d4260cfd60cb8,
        0x60c7460c2f60beb60ba660b6260b1e60ada60a9660a5260a0e609cb609876094,
        0x460901608bd6087a60837607f5607b26076f6072d606eb606a86066660624605,
        0xe2605a06055f6051d604dc6049a6045960418603d7603966035560314602d460,
        0x2936025360213601d3601936015360113600d36009460055600155ffd65ff975,
        0xff585ff195feda5fe9c5fe5d5fe1f5fde15fda35fd645fd275fce95fcab5fc6d,
        0x5fc305fbf35fbb55fb785fb3b5fafe5fac25fa855fa485fa0c5f9d05f9935f95,
        0x75f91b5f8df5f8a45f8685f82c5f7f15f7b65f77b5f73f5f7055f6ca5f68f5f6,
        0x545f61a5f5df5f5a55f56b5f5315f4f75f4bd5f4835f44a5f4105f3d75f39e5f,
        0x3645f32b5f2f25f2ba5f2815f2485f2105f1d75f19f5f1675f12f5f0f75f0bf5,
        0xf0875f0505f0185efe15efa95ef725ef3b5ef045eecd5ee975ee605ee295edf3,
        0x5edbd5ed875ed505ed1a5ece55ecaf5ec795ec445ec0e5ebd95eba45eb6e5eb3,
        0x95eb045ead05ea9b5ea665ea325e9fd5e9c95e9955e9615e92d5e8f95e8c55e8,
        0x925e85e5e82b5e7f75e7c45e7915e75e5e72b5e6f85e6c55e6935e6605e62e5e,
        0x5fc5e5c95e5975e5655e5335e5025e4d05e49e5e46d5e43b5e40a5e3d95e3a85,
        0xe3775e3465e3155e2e55e2b45e2835e2535e2235e1f35e1c35e1935e1635e133,
        0x5e1035e0d45e0a45e0755e0455e0165dfe75dfb85df895df5a5df2c5defd5dec,
        0xf5dea05de725de445de155dde75ddba5dd8c5dd5e5dd305dd035dcd55dca85dc,
        0x7b5dc4e5dc205dbf35dbc75db9a5db6d5db415db145dae85dabb5da8f5da635d,
        0xa375da0b5d9df5d9b35d9885d95c5d9315d9055d8da5d8af5d8845d8595d82e5,
        0xd8035d7d85d7ae5d7835d7595d72e5d7045d6da5d6b05d6865d65c5d6325d608,
        0x5d5df5d5b55d58c5d5625d5395d5105d4e75d4be5d4955d46c5d4435d41b5d3f,
        0x25d3c95d3a15d3795d3515d3285d3005d2d95d2b15d2895d2615d23a5d2125d1,
        0xeb5d1c35d19c5d1755d14e5d1275d1005d0d95d0b35d08c5d0655d03f5d0195c,
        0xff25cfcc5cfa65cf805cf5a5cf345cf0e5cee95cec35ce9e5ce785ce535ce2e5,
        0xce085cde35cdbe5cd995cd755cd505cd2b5cd075cce25ccbe5cc995cc755cc51,
        0x5cc2d5cc095cbe55cbc15cb9e5cb7a5cb565cb335cb0f5caec5cac95caa65ca8,
        0x35ca605ca3d5ca1a5c9f75c9d55c9b25c98f5c96d5c94b5c9285c9065c8e45c8,
        0xc25c8a05c87e5c85d5c83b5c8195c7f85c7d75c7b55c7945c7735c7525c7315c,
        0x7105c6ef5c6ce5c6ad5c68d5c66c5c64c5c62b5c60b5c5eb5c5cb5c5ab5c58b5,
        0xc56b5c54b5c52b5c50b5c4ec5c4cc5c4ad5c48e5c46e5c44f5c4305c4115c3f2,
        0x5c3d35c3b55c3965c3775c3595c33a5c31c5c2fd5c2df5c2c15c2a35c2855c26,
        0x75c2495c22c5c20e5c1f05c1d35c1b55c1985c17b5c15d5c1405c1235c1065c0,
        0xe95c0cd5c0b05c0935c0775c05a5c03e5c0215c0055bfe95bfcd5bfb15bf955b,
        0xf795bf5d5bf415bf265bf0a5beee5bed35beb85be9c5be815be665be4b5be305,
        0xbe155bdfa5bde05bdc55bdaa5bd905bd755bd5b5bd415bd275bd0d5bcf35bcd9,
        0x5bcbf5bca55bc8b5bc715bc585bc3e5bc255bc0c5bbf25bbd95bbc05bba75bb8,
        0xe5bb755bb5c5bb435bb2b5bb125bafa5bae15bac95bab15ba985ba805ba685ba,
        0x505ba385ba215ba095b9f15b9d95b9c25b9aa5b9935b97c5b9655b94d5b9365b,
        0x91f5b9085b8f25b8db5b8c45b8ae5b8975b8815b86a5b8545b83e5b8275b8115,
        0xb7fb5b7e55b7d05b7ba5b7a45b78e5b7795b7635b74e5b7395b7235b70e5b6f9,
        0x5b6e45b6cf5b6ba5b6a55b6915b67c5b6685b6535b63f5b62a5b6165b6025b5e,
        0xe5b5da5b5c65b5b25b59e5b58a5b5775b5635b54f5b53c5b5295b5155b5025b4,
        0xef5b4dc5b4c95b4b65b4a35b4915b47e5b46b5b4595b4465b4345b4225b40f5b,
        0x3fd5b3eb5b3d95b3c75b3b55b3a45b3925b3805b36f5b35d5b34c5b33b5b3295,
        0xb3185b3075b2f65b2e55b2d55b2c45b2b35b2a25b2925b2815b2715b2615b251,
        0x5b2405b2305b2205b2105b2015b1f15b1e15b1d15b1c25b1b25b1a35b1945b18,
        0x55b1755b1665b1575b1485b13a5b12b5b11c5b10e5b0ff5b0f15b0e25b0d45b0,
        0xc65b0b75b0a95b09b5b08e5b0805b0725b0645b0575b0495b03c5b02e5b0215b,
        0x0145b0075affa5afed5afe05afd35afc65afba5afad5afa15af945af885af7c5,
        0xaf6f5af635af575af4b5af405af345af285af1d5af115af065aefa5aeef5aee4,
        0x5aed85aecd5aec25aeb85aead5aea25ae975ae8d5ae825ae785ae6e5ae635ae5,
        0x95ae4f5ae455ae3b5ae315ae285ae1e5ae145ae0b5ae015adf85adef5ade65ad,
        0xdc5add35adca5adc25adb95adb05ada85ad9f5ad975ad8e5ad865ad7e5ad765a,
        0xd6e5ad665ad5e5ad565ad4e5ad475ad3f5ad385ad305ad295ad225ad1b5ad145,
        0xad0d5ad065acff5acf95acf25acec5ace55acdf5acd95acd25accc5acc65acc0,
        0x5acbb5acb55acaf5acaa5aca45ac9f5ac9a5ac945ac8f5ac8a5ac855ac805ac7,
        0xc5ac775ac725ac6e5ac695ac655ac615ac5d5ac595ac555ac515ac4d5ac495ac,
        0x465ac425ac3f5ac3b5ac385ac355ac325ac2f5ac2c5ac295ac265ac245ac215a,
        0xc1f5ac1c5ac1a5ac185ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5ac095,
        0xac075ac065ac055ac045ac035ac035ac025ac015ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 114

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
        checkHeight grid (reachTick 75 114) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 114 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 114 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 114 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P114
