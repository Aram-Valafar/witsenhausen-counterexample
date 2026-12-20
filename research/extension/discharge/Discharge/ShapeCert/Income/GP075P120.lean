import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P120

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000065fff65ffd65ff965ff465fed65fe565fdb65fcf65fc265fb465fa465f9,
        0x365f8065f6c65f5665f3f65f2665f0c65ef165ed465eb665e9665e7665e5365e,
        0x3065e0b65de565dbd65d9465d6a65d3f65d1365ce565cb665c8665c5565c2365,
        0xbef65bba65b8565b4e65b1665add65aa365a6865a2c659ef659b165972659326,
        0x58f1658af6586d65829657e5657a06575a65713656cb656836563a655f0655a5,
        0x6555a6550e654c16547465426653d76538865338652e86529765245651f3651a,
        0x16514d650fa650a66505164ffc64fa764f5164efa64ea464e4c64df564d9d64d,
        0x4564cec64c9364c3a64be064b8664b2c64ad164a7764a1c649c0649656490964,
        0x8ad64851647f5647986473b646de6468164624645c7645696450b644ad644506,
        0x43f16439364335642d7642786421a641bb6415d640fe6409f6404063fe263f83,
        0x63f2463ec563e6663e0763da863d4963cea63c8b63c2d63bce63b6f63b1063ab,
        0x163a52639f46399563936638d8638796381b637bc6375e63700636a263644635,
        0xe6635886352a634cc6346e63411633b363356632f96329c6323f631e26318563,
        0x128630cb6306f6301362fb662f5a62efe62ea262e4762deb62d9062d3462cd96,
        0x2c7e62c2362bc862b6e62b1362ab962a5f62a05629ab62951628f86289e62845,
        0x627ec627936273a626e16268962631625d86258062529624d16247962422623c,
        0xb623746231d622c66227062219621c36216d62117620c26206c6201761fc261f,
        0x6d61f1861ec361e6f61e1a61dc661d7261d1e61ccb61c7761c2461bd161b7e61,
        0xb2b61ad961a8661a34619e2619906193e618ed6189b6184a617f9617a8617586,
        0x1707616b76166761617615c76157761528614d9614896143b613ec6139d6134f,
        0x61301612b26126561217611c96117c6112f610e2610956104860ffb60faf60f6,
        0x360f1760ecb60e7f60e3460de860d9d60d5260d0760cbd60c7260c2860bde60b,
        0x9460b4a60b0060ab760a6d60a24609db609926094a60901608b9608706082860,
        0x7e160799607516070a606c36067c60635605ee605a7605616051b604d56048f6,
        0x044960403603be6037860333602ee602a96026560220601dc601986015460110,
        0x600cc6008860045600015ffbe5ff7b5ff395fef65feb35fe715fe2f5fded5fda,
        0xb5fd695fd275fce65fca45fc635fc225fbe15fba05fb605fb1f5fadf5fa9f5fa,
        0x5f5fa1f5f9df5f9a05f9605f9215f8e25f8a35f8645f8255f7e75f7a85f76a5f,
        0x72c5f6ee5f6b05f6725f6345f5f75f5ba5f57c5f53f5f5025f4c65f4895f44c5,
        0xf4105f3d45f3985f35c5f3205f2e45f2a95f26d5f2325f1f75f1bc5f1815f146,
        0x5f10c5f0d15f0975f05d5f0235efe95efaf5ef755ef3b5ef025eec95ee905ee5,
        0x65ee1e5ede55edac5ed745ed3b5ed035eccb5ec935ec5b5ec235ebeb5ebb45eb,
        0x7c5eb455eb0e5ead75eaa05ea695ea325e9fc5e9c65e98f5e9595e9235e8ed5e,
        0x8b75e8825e84c5e8175e7e15e7ac5e7775e7425e70d5e6d85e6a45e66f5e63b5,
        0xe6075e5d25e59e5e56b5e5375e5035e4cf5e49c5e4695e4365e4025e3cf5e39d,
        0x5e36a5e3375e3055e2d25e2a05e26e5e23c5e20a5e1d85e1a65e1755e1435e11,
        0x25e0e05e0af5e07e5e04d5e01c5dfec5dfbb5df8a5df5a5df2a5defa5dec95de,
        0x995de6a5de3a5de0a5dddb5ddab5dd7c5dd4d5dd1e5dcef5dcc05dc915dc625d,
        0xc345dc055dbd75dba95db7a5db4c5db1e5daf15dac35da955da685da3a5da0d5,
        0xd9e05d9b35d9865d9595d92c5d8ff5d8d35d8a65d87a5d84d5d8215d7f55d7c9,
        0x5d79d5d7725d7465d71a5d6ef5d6c35d6985d66d5d6425d6175d5ec5d5c15d59,
        0x65d56c5d5415d5175d4ed5d4c25d4985d46e5d4445d41b5d3f15d3c75d39e5d3,
        0x745d34b5d3225d2f95d2d05d2a75d27e5d2555d22d5d2045d1db5d1b35d18b5d,
        0x1635d13b5d1135d0eb5d0c35d09b5d0745d04c5d0255cffd5cfd65cfaf5cf885,
        0xcf615cf3a5cf135ceed5cec65cea05ce795ce535ce2d5ce065cde05cdba5cd95,
        0x5cd6f5cd495cd245ccfe5ccd95ccb35cc8e5cc695cc445cc1f5cbfa5cbd55cbb,
        0x15cb8c5cb685cb435cb1f5cafb5cad75cab35ca8f5ca6b5ca475ca235ca005c9,
        0xdc5c9b95c9955c9725c94f5c92c5c9095c8e65c8c35c8a05c87e5c85b5c8395c,
        0x8165c7f45c7d25c7b05c78e5c76c5c74a5c7285c7065c6e55c6c35c6a25c6805,
        0xc65f5c63e5c61d5c5fc5c5db5c5ba5c5995c5795c5585c5385c5175c4f75c4d7,
        0x5c4b75c4965c4775c4575c4375c4175c3f75c3d85c3b85c3995c37a5c35a5c33,
        0xb5c31c5c2fd5c2de5c2c05c2a15c2825c2645c2455c2275c2085c1ea5c1cc5c1,
        0xae5c1905c1725c1545c1375c1195c0fb5c0de5c0c05c0a35c0865c0695c04c5c,
        0x02f5c0125bff55bfd85bfbb5bf9f5bf825bf665bf4a5bf2d5bf115bef55bed95,
        0xbebd5bea15be865be6a5be4e5be335be175bdfc5bde15bdc55bdaa5bd8f5bd74,
        0x5bd595bd3f5bd245bd095bcef5bcd45bcba5bca05bc855bc6b5bc515bc375bc1,
        0xd5bc035bbea5bbd05bbb65bb9d5bb835bb6a5bb515bb385bb1e5bb055baec5ba,
        0xd45babb5baa25ba895ba715ba585ba405ba285ba0f5b9f75b9df5b9c75b9af5b,
        0x9975b9805b9685b9505b9395b9215b90a5b8f35b8dc5b8c45b8ad5b8965b8805,
        0xb8695b8525b83b5b8255b80e5b7f85b7e25b7cb5b7b55b79f5b7895b7735b75d,
        0x5b7475b7325b71c5b7075b6f15b6dc5b6c65b6b15b69c5b6875b6725b65d5b64,
        0x85b6335b61f5b60a5b5f65b5e15b5cd5b5b95b5a45b5905b57c5b5685b5545b5,
        0x415b52d5b5195b5065b4f25b4df5b4cb5b4b85b4a55b4925b47f5b46c5b4595b,
        0x4465b4345b4215b40e5b3fc5b3ea5b3d75b3c55b3b35b3a15b38f5b37d5b36b5,
        0xb3595b3485b3365b3255b3135b3025b2f15b2df5b2ce5b2bd5b2ac5b29b5b28b,
        0x5b27a5b2695b2595b2485b2385b2285b2175b2075b1f75b1e75b1d75b1c75b1b,
        0x85b1a85b1985b1895b1795b16a5b15b5b14c5b13d5b12e5b11f5b1105b1015b0,
        0xf25b0e45b0d55b0c75b0b85b0aa5b09c5b08e5b07f5b0725b0645b0565b0485b,
        0x03a5b02d5b01f5b0125b0055aff75afea5afdd5afd05afc35afb65afaa5af9d5,
        0xaf905af845af775af6b5af5f5af535af475af3b5af2f5af235af175af0b5af00,
        0x5aef45aee95aedd5aed25aec75aebc5aeb15aea65ae9b5ae905ae865ae7b5ae7,
        0x05ae665ae5c5ae515ae475ae3d5ae335ae295ae1f5ae165ae0c5ae025adf95ad,
        0xef5ade65addd5add45adcb5adc25adb95adb05ada75ad9e5ad965ad8d5ad855a,
        0xd7d5ad745ad6c5ad645ad5c5ad545ad4d5ad455ad3d5ad365ad2e5ad275ad205,
        0xad185ad115ad0a5ad035acfd5acf65acef5ace95ace25acdc5acd55accf5acc9,
        0x5acc35acbd5acb75acb25acac5aca65aca15ac9b5ac965ac915ac8c5ac875ac8,
        0x25ac7d5ac785ac735ac6f5ac6a5ac665ac615ac5d5ac595ac555ac515ac4d5ac,
        0x495ac465ac425ac3f5ac3b5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6600065ffe65ffb65ff665ff065fe965fe065fd565fc965fbb65fac65f9b65f8,
        0x965f7665f6165f4a65f3265f1965eff65ee265ec565ea665e8665e6465e4265e,
        0x1d65df865dd165da965d7f65d5565d2965cfc65cce65c9e65c6d65c3c65c0965,
        0xbd565b9f65b6965b3265af965ac065a8565a4a65a0d659d06599165952659116,
        0x58d06588e6584b65807657c26577d65736656ef656a76565e65615655cb65580,
        0x65534654e86549b6544d653ff653b06536065310652bf6526e6521c651ca6517,
        0x765124650d06507b6502764fd164f7c64f2564ecf64e7864e2064dc964d7164d,
        0x1864cbf64c6664c0d64bb364b5964aff64aa464a49649ee6499364937648db64,
        0x87f64823647c66476a6470d646b064653645f5645986453a644dc6447e644206,
        0x43c26436464306642a764249641ea6418c6412d640cf640706401163fb263f53,
        0x63ef463e9563e3763dd863d7963d1a63cbb63c5c63bfd63b9e63b3f63ae163a8,
        0x263a23639c46396663907638a96384a637ec6378d6372f636d16367363615635,
        0xb763559634fb6349d63440633e26338563327632ca6326d63210631b36315663,
        0x0fa6309d6304162fe462f8862f2c62ed062e7462e1962dbd62d6262d0762cac6,
        0x2c5162bf662b9b62b4162ae662a8c62a32629d86297e62924628cb6287262818,
        0x627bf627666270e626b56265d62604625ac62554624fd624a56244e623f66239,
        0xf62348622f26229b62245621ee6219862142620ec620976204161fec61f9761f,
        0x4261eed61e9961e4561df061d9c61d4861cf561ca161c4e61bfb61ba761b5561,
        0xb0261aaf61a5d61a0b619b96196761916618c46187361822617d1617806172f6,
        0x16df6168f6163f615ef6159f6155061500614b16146261413613c46137661328,
        0x612d96128b6123e611f0611a26115561108610bb6106e6102260fd560f8960f3,
        0xd60ef160ea560e5960e0e60dc360d7860d2d60ce260c9760c4d60c0360bb960b,
        0x6f60b2560adb60a9260a4960a00609b76096e60925608dd608946084c6080460,
        0x7bd607756072e606e66069f6065860611605cb605846053e604f8604b26046c6,
        0x0426603e06039b6035660311602cc6028760242601fe601ba6017660132600ee,
        0x600aa60066600235ffe05ff9d5ff5a5ff175fed55fe925fe505fe0e5fdcc5fd8,
        0xa5fd485fd065fcc55fc845fc435fc025fbc15fb805fb405faff5fabf5fa7f5fa,
        0x3f5f9ff5f9bf5f9805f9415f9015f8c25f8835f8445f8065f7c75f7895f74b5f,
        0x70d5f6cf5f6915f6535f6165f5d85f59b5f55e5f5215f4e45f4a75f46b5f42e5,
        0xf3f25f3b65f37a5f33e5f3025f2c75f28b5f2505f2145f1d95f19e5f1645f129,
        0x5f0ee5f0b45f07a5f0405f0065efcc5ef925ef585ef1f5eee55eeac5ee735ee3,
        0xa5ee015edc85ed905ed575ed1f5ece75ecaf5ec775ec3f5ec075ebcf5eb985eb,
        0x615eb295eaf25eabb5ea855ea4e5ea175e9e15e9aa5e9745e93e5e9085e8d25e,
        0x89c5e8675e8315e7fc5e7c75e7915e75c5e7275e6f35e6be5e6895e6555e6215,
        0xe5ec5e5b85e5845e5515e51d5e4e95e4b65e4825e44f5e41c5e3e95e3b65e383,
        0x5e3505e31e5e2eb5e2b95e2875e2555e2235e1f15e1bf5e18d5e15c5e12a5e0f,
        0x95e0c85e0975e0665e0355e0045dfd35dfa35df725df425df125dee15deb15de,
        0x825de525de225ddf25ddc35dd945dd645dd355dd065dcd75dca85dc7a5dc4b5d,
        0xc1c5dbee5dbc05db925db635db355db085dada5daac5da7f5da515da245d9f65,
        0xd9c95d99c5d96f5d9425d9165d8e95d8bc5d8905d8645d8375d80b5d7df5d7b3,
        0x5d7875d75c5d7305d7055d6d95d6ae5d6835d6575d62c5d6015d5d75d5ac5d58,
        0x15d5575d52c5d5025d4d85d4ad5d4835d4595d4305d4065d3dc5d3b35d3895d3,
        0x605d3365d30d5d2e45d2bb5d2925d26a5d2415d2185d1f05d1c75d19f5d1775d,
        0x14f5d1275d0ff5d0d75d0af5d0875d0605d0385d0115cfea5cfc35cf9b5cf745,
        0xcf4d5cf275cf005ced95ceb35ce8c5ce665ce405ce1a5cdf35cdcd5cda85cd82,
        0x5cd5c5cd365cd115cceb5ccc65cca15cc7c5cc575cc325cc0d5cbe85cbc35cb9,
        0xe5cb7a5cb555cb315cb0d5cae95cac55caa15ca7d5ca595ca355ca115c9ee5c9,
        0xca5c9a75c9845c9605c93d5c91a5c8f75c8d45c8b25c88f5c86c5c84a5c8275c,
        0x8055c7e35c7c15c79f5c77d5c75b5c7395c7175c6f65c6d45c6b35c6915c6705,
        0xc64f5c62d5c60c5c5eb5c5cb5c5aa5c5895c5685c5485c5275c5075c4e75c4c7,
        0x5c4a75c4865c4675c4475c4275c4075c3e85c3c85c3a95c3895c36a5c34b5c32,
        0xc5c30d5c2ee5c2cf5c2b05c2915c2735c2545c2365c2185c1f95c1db5c1bd5c1,
        0x9f5c1815c1635c1455c1285c10a5c0ed5c0cf5c0b25c0945c0775c05a5c03d5c,
        0x0205c0035bfe75bfca5bfad5bf915bf745bf585bf3c5bf1f5bf035bee75becb5,
        0xbeaf5be935be785be5c5be405be255be0a5bdee5bdd35bdb85bd9d5bd825bd67,
        0x5bd4c5bd315bd175bcfc5bce15bcc75bcad5bc925bc785bc5e5bc445bc2a5bc1,
        0x05bbf65bbdd5bbc35bbaa5bb905bb775bb5d5bb445bb2b5bb125baf95bae05ba,
        0xc75baae5ba965ba7d5ba655ba4c5ba345ba1c5ba035b9eb5b9d35b9bb5b9a35b,
        0x98c5b9745b95c5b9455b92d5b9165b8fe5b8e75b8d05b8b95b8a25b88b5b8745,
        0xb85d5b8475b8305b8195b8035b7ed5b7d65b7c05b7aa5b7945b77e5b7685b752,
        0x5b73d5b7275b7115b6fc5b6e65b6d15b6bc5b6a75b6915b67c5b6675b6535b63,
        0xe5b6295b6145b6005b5eb5b5d75b5c35b5ae5b59a5b5865b5725b55e5b54a5b5,
        0x375b5235b50f5b4fc5b4e85b4d55b4c25b4af5b49b5b4885b4755b4625b4505b,
        0x43d5b42a5b4185b4055b3f35b3e05b3ce5b3bc5b3aa5b3985b3865b3745b3625,
        0xb3515b33f5b32d5b31c5b30b5b2f95b2e85b2d75b2c65b2b55b2a45b2935b282,
        0x5b2725b2615b2515b2405b2305b21f5b20f5b1ff5b1ef5b1df5b1cf5b1c05b1b,
        0x05b1a05b1915b1815b1725b1625b1535b1445b1355b1265b1175b1085b0fa5b0,
        0xeb5b0dc5b0ce5b0bf5b0b15b0a35b0955b0875b0795b06b5b05d5b04f5b0415b,
        0x0345b0265b0195b00b5affe5aff15afe45afd75afca5afbd5afb05afa35af975,
        0xaf8a5af7e5af715af655af595af4d5af415af355af295af1d5af115af055aefa,
        0x5aeee5aee35aed85aecd5aec15aeb65aeab5aea05ae965ae8b5ae805ae765ae6,
        0xb5ae615ae575ae4c5ae425ae385ae2e5ae245ae1a5ae115ae075adfe5adf45ad,
        0xeb5ade15add85adcf5adc65adbd5adb45adab5ada35ad9a5ad925ad895ad815a,
        0xd795ad705ad685ad605ad585ad505ad495ad415ad3a5ad325ad2b5ad235ad1c5,
        0xad155ad0e5ad075ad005acf95acf35acec5ace55acdf5acd95acd25accc5acc6,
        0x5acc05acba5acb45acaf5aca95aca45ac9e5ac995ac935ac8e5ac895ac845ac7,
        0xf5ac7a5ac765ac715ac6c5ac685ac645ac5f5ac5b5ac575ac535ac4f5ac4b5ac,
        0x485ac445ac405ac3d5ac3a5ac365ac335ac305ac2d5ac2a5ac275ac255ac225a,
        0xc205ac1d5ac1b5ac195ac175ac155ac135ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac075ac055ac045ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 120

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
        checkHeight grid (reachTick 75 120) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 120 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 120 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 120 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P120
