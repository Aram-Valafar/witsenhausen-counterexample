import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P128

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000067fff67ffa67ff367fe967fdc67fcc67fb967fa367f8b67f7067f5267f3,
        0x167f0e67ee867ebf67e9367e6567e3567e0267dcc67d9467d5a67d1d67cde67c,
        0x9c67c5967c1367bcb67b8067b3467ae667a9567a43679ef6799967941678e867,
        0x88c6782f677d1677706770e676ab67647675e06757967510674a66743b673ce6,
        0x7360672f167282672116719f6712c670b86704366fcd66f5766ee066e6866def,
        0x66d7566cfb66c8166c0566b8966b0d66a9066a13669956691766898668196679,
        0x9667196669966619665986651866496664156639466312662906620e6618c661,
        0x0a660886600565f8365f0165e7e65dfc65d7a65cf765c7565bf265b7065aee65,
        0xa6c659ea65968658e665865657e365762656e16565f655de6555e654dd6545d6,
        0x53dd6535c652dd6525d651de6515f650e06506164fe264f6464ee664e6964deb,
        0x64d6e64cf164c7464bf864b7c64b0064a8464a096498e64913648996481f647a,
        0x56472c646b264639645c164548644d064459643e16436a642f46427d64207641,
        0x916411c640a66403263fbd63f4963ed563e6163dee63d7b63d0863c9663c2463,
        0xbb263b4163ad063a5f639ef6397f6390f6389f63830637c263753636e5636776,
        0x360a6359c63530634c363457633eb6337f63314632a96323e631d46316a63100,
        0x630976302d62fc562f5c62ef462e8c62e2462dbd62d5662cf062c8962c2362bb,
        0xd62b5862af362a8e62a29629c562961628fd6289a62837627d4627716270f626,
        0xad6264c625ea6258962528624c86246862408623a862349622e96228b6222c62,
        0x1ce6217062112620b56205761ffa61f9e61f4161ee561e8961e2e61dd361d776,
        0x1d1d61cc261c6861c0e61bb461b5b61b0161aa861a50619f76199f61947618ef,
        0x6189861840617e9617936173c616e6616906163a615e56158f6153a614e66149,
        0x16143d613e96139561341612ee6129b61248611f5611a261150610fe610ac610,
        0x5b6100a60fb860f6860f1760ec660e7660e2660dd660d8760d3760ce860c9960,
        0xc4b60bfc60bae60b6060b1260ac460a7760a2a609dd6099060943608f7608ab6,
        0x085f60813607c76077c60731606e66069b6065160606605bc6057260528604df,
        0x604956044c60403603ba6037260329602e1602996025160209601c26017a6013,
        0x3600ec600a66005f600195ffd35ff8d5ff475ff015febc5fe765fe315fdec5fd,
        0xa75fd635fd1e5fcda5fc965fc525fc0e5fbcb5fb885fb445fb015fabe5fa7c5f,
        0xa395f9f75f9b55f9735f9315f8ef5f8ae5f86c5f82b5f7ea5f7a95f7695f7285,
        0xf6e85f6a85f6675f6285f5e85f5a85f5695f52a5f4eb5f4ac5f46d5f42e5f3f0,
        0x5f3b25f3735f3355f2f85f2ba5f27c5f23f5f2025f1c55f1885f14b5f10e5f0d,
        0x25f0955f0595f01d5efe15efa65ef6a5ef2f5eef35eeb85ee7d5ee425ee085ed,
        0xcd5ed935ed585ed1e5ece45ecaa5ec705ec375ebfd5ebc45eb8b5eb525eb195e,
        0xae05eaa85ea6f5ea375e9ff5e9c75e98f5e9575e91f5e8e85e8b05e8795e8425,
        0xe80b5e7d45e79d5e7675e7305e6fa5e6c45e68e5e6585e6225e5ec5e5b75e581,
        0x5e54c5e5175e4e25e4ad5e4785e4435e40f5e3da5e3a65e3725e33e5e30a5e2d,
        0x65e2a35e26f5e23c5e2085e1d55e1a25e16f5e13d5e10a5e0d75e0a55e0735e0,
        0x405e00e5dfdc5dfab5df795df475df165dee45deb35de825de515de205ddef5d,
        0xdbf5dd8e5dd5e5dd2d5dcfd5dccd5dc9d5dc6d5dc3e5dc0e5dbdf5dbaf5db805,
        0xdb515db225daf35dac45da955da675da385da0a5d9dc5d9ad5d97f5d9515d924,
        0x5d8f65d8c85d89b5d86d5d8405d8135d7e65d7b95d78c5d75f5d7335d7065d6d,
        0xa5d6ad5d6815d6555d6295d5fd5d5d25d5a65d57a5d54f5d5245d4f85d4cd5d4,
        0xa25d4775d44c5d4225d3f75d3cc5d3a25d3785d34e5d3235d2f95d2d05d2a65d,
        0x27c5d2525d2295d2005d1d65d1ad5d1845d15b5d1325d1095d0e15d0b85d0905,
        0xd0675d03f5d0175cfef5cfc75cf9f5cf775cf4f5cf285cf005ced95ceb15ce8a,
        0x5ce635ce3c5ce155cdee5cdc85cda15cd7b5cd545cd2e5cd085cce15ccbb5cc9,
        0x55cc6f5cc4a5cc245cbfe5cbd95cbb45cb8e5cb695cb445cb1f5cafa5cad55ca,
        0xb15ca8c5ca675ca435ca1f5c9fa5c9d65c9b25c98e5c96a5c9465c9235c8ff5c,
        0x8dc5c8b85c8955c8725c84e5c82b5c8085c7e65c7c35c7a05c77e5c75b5c7395,
        0xc7165c6f45c6d25c6b05c68e5c66c5c64a5c6285c6075c5e55c5c45c5a35c581,
        0x5c5605c53f5c51e5c4fd5c4dc5c4bc5c49b5c47a5c45a5c43a5c4195c3f95c3d,
        0x95c3b95c3995c3795c3595c33a5c31a5c2fb5c2db5c2bc5c29d5c27e5c25f5c2,
        0x405c2215c2025c1e35c1c55c1a65c1885c1695c14b5c12d5c10f5c0f15c0d35c,
        0x0b55c0975c0795c05c5c03e5c0215c0045bfe65bfc95bfac5bf8f5bf725bf555,
        0xbf395bf1c5beff5bee35bec65beaa5be8e5be725be565be3a5be1e5be025bde6,
        0x5bdcb5bdaf5bd945bd785bd5d5bd425bd265bd0b5bcf05bcd65bcbb5bca05bc8,
        0x55bc6b5bc505bc365bc1c5bc015bbe75bbcd5bbb35bb995bb805bb665bb4c5bb,
        0x335bb195bb005bae65bacd5bab45ba9b5ba825ba695ba505ba385ba1f5ba065b,
        0x9ee5b9d55b9bd5b9a55b98d5b9755b95d5b9455b92d5b9155b8fe5b8e65b8ce5,
        0xb8b75b8a05b8885b8715b85a5b8435b82c5b8155b7ff5b7e85b7d15b7bb5b7a4,
        0x5b78e5b7785b7625b74b5b7355b7205b70a5b6f45b6de5b6c95b6b35b69e5b68,
        0x85b6735b65e5b6495b6345b61f5b60a5b5f55b5e05b5cc5b5b75b5a25b58e5b5,
        0x7a5b5665b5515b53d5b5295b5155b5025b4ee5b4da5b4c75b4b35b4a05b48c5b,
        0x4795b4665b4535b4405b42d5b41a5b4075b3f55b3e25b3d05b3bd5b3ab5b3995,
        0xb3865b3745b3625b3505b33e5b32d5b31b5b3095b2f85b2e65b2d55b2c45b2b2,
        0x5b2a15b2905b27f5b26e5b25e5b24d5b23c5b22c5b21b5b20b5b1fb5b1ea5b1d,
        0xa5b1ca5b1ba5b1aa5b19b5b18b5b17b5b16c5b15c5b14d5b13d5b12e5b11f5b1,
        0x105b1015b0f25b0e35b0d55b0c65b0b75b0a95b09a5b08c5b07e5b0705b0625b,
        0x0545b0465b0385b02a5b01d5b00f5b0025aff45afe75afda5afcd5afbf5afb35,
        0xafa65af995af8c5af7f5af735af665af5a5af4e5af425af355af295af1d5af12,
        0x5af065aefa5aeee5aee35aed75aecc5aec15aeb65aeaa5ae9f5ae955ae8a5ae7,
        0xf5ae745ae6a5ae5f5ae555ae4a5ae405ae365ae2c5ae225ae185ae0e5ae045ad,
        0xfb5adf15ade85adde5add55adcc5adc35adba5adb15ada85ad9f5ad975ad8e5a,
        0xd855ad7d5ad755ad6c5ad645ad5c5ad545ad4c5ad455ad3d5ad355ad2e5ad265,
        0xad1f5ad185ad105ad095ad025acfc5acf55acee5ace75ace15acda5acd45acce,
        0x5acc85acc25acbc5acb65acb05acaa5aca45ac9f5ac995ac945ac8f5ac8a5ac8,
        0x55ac805ac7b5ac765ac715ac6d5ac685ac645ac5f5ac5b5ac575ac535ac4f5ac,
        0x4b5ac475ac445ac405ac3d5ac395ac365ac335ac305ac2d5ac2a5ac275ac245a,
        0xc225ac1f5ac1d5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67fff67ffc67ff767fee67fe267fd467fc267fae67f9767f7d67f6167f4167f1,
        0xf67efb67ed367ea967e7c67e4d67e1b67de767db067d7767d3b67cfd67cbd67c,
        0x7a67c3667bef67ba567b5a67b0d67abd67a6c67a19679c46796d67914678ba67,
        0x85e67800677a06773f676dd6767967613675ad67544674db6747067404673976,
        0x7329672b967249671d767165670f26707d6700866f9266f1b66ea366e2b66db2,
        0x66d3866cbe66c4366bc766b4b66ace66a51669d466956668d766858667d96675,
        0x9666d966659665d966558664d766456663d466353662d16624f661cd6614b660,
        0xc96604665fc465f4265ebf65e3d65dbb65d3865cb665c3465bb165b2f65aad65,
        0xa2b659a965927658a565824657a265721656a06561f6559e6551d6549d6541c6,
        0x539c6531c6529d6521d6519e6511f650a06502264fa364f2564ea764e2a64dac,
        0x64d2f64cb364c3664bba64b3e64ac264a47649cc64951648d66485c647e26476,
        0x8646ef64676645fd645846450c644946441d643a66432f642b864242641cc641,
        0x56640e16406c63ff763f8363f0f63e9b63e2763db463d4263ccf63c5d63beb63,
        0xb7963b0863a9763a27639b763947638d763868637f96378a6371c636ae636406,
        0x35d363566634f96348d63421633b563349632de63273632096319f63135630cb,
        0x6306262ff962f9062f2862ec062e5862df162d8a62d2362cbc62c5662bf062b8,
        0xb62b2562ac062a5b629f7629936292f628cb6286862805627a362740626de626,
        0x7c6261b625ba62559624f86249862438623d86237862319622ba6225b621fd62,
        0x19f62141620e3620866202961fcc61f7061f1361eb761e5c61e0061da561d4a6,
        0x1cef61c9561c3b61be161b8761b2e61ad561a7c61a23619cb619736191b618c3,
        0x6186c61815617be6176761711616bb616656160f615ba6156561510614bb6146,
        0x761413613bf6136b61317612c4612716121e611cc6117961127610d561084610,
        0x3260fe160f9060f3f60eef60e9e60e4e60dfe60daf60d5f60d1060cc160c7260,
        0xc2360bd560b8760b3960aeb60a9e60a5060a03609b66096a6091d608d1608856,
        0x0839607ed607a2607566070b606c0606766062b605e1605976054d60503604ba,
        0x6047160428603df603966034d60305602bd602756022d601e66019e601576011,
        0x0600c9600826003c5fff65ffaf5ff6a5ff245fede5fe995fe545fe0f5fdca5fd,
        0x855fd415fcfc5fcb85fc745fc305fbed5fba95fb665fb235fae05fa9d5fa5b5f,
        0xa185f9d65f9945f9525f9105f8ce5f88d5f84c5f80b5f7ca5f7895f7485f7085,
        0xf6c85f6875f6485f6085f5c85f5895f5495f50a5f4cb5f48c5f44e5f40f5f3d1,
        0x5f3925f3545f3165f2d95f29b5f25e5f2205f1e35f1a65f1695f12d5f0f05f0b,
        0x45f0775f03b5efff5efc35ef885ef4c5ef115eed65ee9b5ee605ee255edea5ed,
        0xb05ed755ed3b5ed015ecc75ec8d5ec545ec1a5ebe15eba85eb6e5eb355eafd5e,
        0xac45ea8b5ea535ea1b5e9e35e9ab5e9735e93b5e9035e8cc5e8955e85d5e8265,
        0xe7ef5e7b95e7825e74b5e7155e6df5e6a95e6735e63d5e6075e5d15e59c5e567,
        0x5e5315e4fc5e4c75e4925e45e5e4295e3f55e3c05e38c5e3585e3245e2f05e2b,
        0xc5e2895e2555e2225e1ef5e1bc5e1895e1565e1235e0f15e0be5e08c5e0595e0,
        0x275dff55dfc35df925df605df2e5defd5decc5de9b5de6a5de395de085ddd75d,
        0xda65dd765dd465dd155dce55dcb55dc855dc565dc265dbf65dbc75db985db685,
        0xdb395db0a5dadb5daad5da7e5da4f5da215d9f35d9c45d9965d9685d93a5d90d,
        0x5d8df5d8b15d8845d8575d8295d7fc5d7cf5d7a25d7765d7495d71c5d6f05d6c,
        0x45d6975d66b5d63f5d6135d5e75d5bc5d5905d5655d5395d50e5d4e35d4b85d4,
        0x8d5d4625d4375d40c5d3e25d3b75d38d5d3635d3395d30e5d2e45d2bb5d2915d,
        0x2675d23e5d2145d1eb5d1c25d1995d1705d1475d11e5d0f55d0cc5d0a45d07b5,
        0xd0535d02b5d0035cfdb5cfb35cf8b5cf635cf3b5cf145ceec5cec55ce9e5ce77,
        0x5ce505ce295ce025cddb5cdb45cd8e5cd675cd415cd1b5ccf45ccce5cca85cc8,
        0x25cc5d5cc375cc115cbec5cbc65cba15cb7c5cb575cb325cb0d5cae85cac35ca,
        0x9e5ca7a5ca555ca315ca0c5c9e85c9c45c9a05c97c5c9585c9355c9115c8ed5c,
        0x8ca5c8a75c8835c8605c83d5c81a5c7f75c7d45c7b15c78f5c76c5c74a5c7275,
        0xc7055c6e35c6c15c69f5c67d5c65b5c6395c6185c5f65c5d55c5b35c5925c571,
        0x5c5505c52f5c50e5c4ed5c4cc5c4ab5c48b5c46a5c44a5c4295c4095c3e95c3c,
        0x95c3a95c3895c3695c34a5c32a5c30a5c2eb5c2cc5c2ac5c28d5c26e5c24f5c2,
        0x305c2115c1f35c1d45c1b55c1975c1785c15a5c13c5c11e5c1005c0e25c0c45c,
        0x0a65c0885c06b5c04d5c0305c0125bff55bfd85bfbb5bf9e5bf815bf645bf475,
        0xbf2a5bf0e5bef15bed55beb85be9c5be805be645be485be2c5be105bdf45bdd8,
        0x5bdbd5bda15bd865bd6a5bd4f5bd345bd195bcfe5bce35bcc85bcad5bc935bc7,
        0x85bc5e5bc435bc295bc0f5bbf45bbda5bbc05bba65bb8c5bb735bb595bb3f5bb,
        0x265bb0c5baf35bada5bac15baa85ba8f5ba765ba5d5ba445ba2b5ba135b9fa5b,
        0x9e25b9c95b9b15b9995b9815b9695b9515b9395b9215b9095b8f25b8da5b8c35,
        0xb8ab5b8945b87d5b8665b84f5b8385b8215b80a5b7f35b7dd5b7c65b7b05b799,
        0x5b7835b76d5b7575b7405b72a5b7155b6ff5b6e95b6d35b6be5b6a85b6935b67,
        0xe5b6685b6535b63e5b6295b6145b5ff5b5eb5b5d65b5c15b5ad5b5985b5845b5,
        0x705b55b5b5475b5335b51f5b50c5b4f85b4e45b4d05b4bd5b4a95b4965b4835b,
        0x4705b45c5b4495b4365b4245b4115b3fe5b3eb5b3d95b3c65b3b45b3a25b38f5,
        0xb37d5b36b5b3595b3475b3355b3245b3125b3015b2ef5b2de5b2cc5b2bb5b2aa,
        0x5b2995b2885b2775b2665b2555b2455b2345b2245b2135b2035b1f35b1e25b1d,
        0x25b1c25b1b25b1a25b1935b1835b1735b1645b1545b1455b1365b1275b1185b1,
        0x095b0fa5b0eb5b0dc5b0cd5b0bf5b0b05b0a25b0935b0855b0775b0695b05b5b,
        0x04d5b03f5b0315b0235b0165b0085affb5afee5afe05afd35afc65afb95afac5,
        0xaf9f5af925af865af795af6d5af605af545af485af3b5af2f5af235af175af0c,
        0x5af005aef45aee95aedd5aed25aec65aebb5aeb05aea55ae9a5ae8f5ae845ae7,
        0xa5ae6f5ae645ae5a5ae505ae455ae3b5ae315ae275ae1d5ae135ae095ae005ad,
        0xf65aded5ade35adda5add15adc75adbe5adb55adac5ada45ad9b5ad925ad8a5a,
        0xd815ad795ad715ad685ad605ad585ad505ad485ad415ad395ad315ad2a5ad235,
        0xad1b5ad145ad0d5ad065acff5acf85acf15aceb5ace45acde5acd75acd15accb,
        0x5acc55acbf5acb95acb35acad5aca75aca25ac9c5ac975ac915ac8c5ac875ac8,
        0x25ac7d5ac785ac745ac6f5ac6a5ac665ac625ac5d5ac595ac555ac515ac4d5ac,
        0x495ac465ac425ac3e5ac3b5ac385ac345ac315ac2e5ac2b5ac285ac265ac235a,
        0xc205ac1e5ac1c5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 128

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
        checkHeight grid (reachTick 75 128) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 128 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 128 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 128 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 75 128 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P128
