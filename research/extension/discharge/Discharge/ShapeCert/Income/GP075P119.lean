import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P119

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000065bff65bfd65bfa65bf565bee65be765bdd65bd365bc765bba65bab65b9,
        0xb65b8a65b7765b6365b4d65b3765b1f65b0565aeb65acf65ab165a9365a7365a,
        0x5265a3065a0d659e8659c26599b659736594a6591f658f4658c7658996586b65,
        0x83b6580a657d8657a5657716573c65706656cf656976565e65624655e9655ad6,
        0x557165533654f5654b66547665436653f4653b26536f6532b652e6652a16525b,
        0x65215651cd651856513d650f3650aa6505f6501464fc864f7c64f2f64ee264e9,
        0x464e4664df764da764d5864d0764cb764c6564c1464bc264b6f64b1c64ac964a,
        0x7664a22649cd6497964924648ce6487964823647cd6477664720646c96467164,
        0x61a645c26456a64512644ba6446164408643af64356642fd642a46424a641f06,
        0x41966413c640e2640886402e63fd363f7963f1e63ec463e6963e0e63db363d58,
        0x63cfd63ca263c4763bec63b9163b3563ada63a7f63a24639c86396d63912638b,
        0x76385c63800637a56374a636ef6369463639635de6358363528634cd63472634,
        0x17633bc6336263307632ad63252631f86319d63143630e96308f6303562fdb62,
        0xf8162f2862ece62e7462e1b62dc262d6962d0f62cb662c5e62c0562bac62b546,
        0x2afb62aa362a4b629f36299b62943628eb628946283c627e56278e62737626e0,
        0x6268962633625dc6258662530624da624846242e623d8623836232e622d86228,
        0x36222e621da6218562131620dc620886203461fe061f8d61f3961ee661e9361e,
        0x4061ded61d9a61d4761cf561ca361c5161bff61bad61b5b61b0a61ab861a6761,
        0xa16619c56197561924618d46188461833617e46179461744616f5616a6616576,
        0x1608615b96156a6151c614ce6148061432613e46139661349612fb612ae61261,
        0x61214611c86117b6112f610e3610976104b60fff60fb460f6860f1d60ed260e8,
        0x760e3d60df260da860d5d60d1360cc960c8060c3660bec60ba360b5a60b1160a,
        0xc860a8060a37609ef609a76095f60917608cf6088760840607f9607b26076b60,
        0x724606dd60697606506060a605c46057e60539604f3604ae6046960423603de6,
        0x039a6035560311602cc602886024460200601bc6017960135600f2600af6006c,
        0x600295ffe65ffa45ff615ff1f5fedd5fe9b5fe595fe185fdd65fd955fd535fd1,
        0x25fcd15fc915fc505fc0f5fbcf5fb8f5fb4f5fb0f5facf5fa8f5fa505fa105f9,
        0xd15f9925f9535f9145f8d55f8975f8585f81a5f7dc5f79e5f7605f7225f6e55f,
        0x6a75f66a5f62d5f5f05f5b35f5765f53a5f4fd5f4c15f4845f4485f40c5f3d15,
        0xf3955f3595f31e5f2e35f2a75f26c5f2315f1f75f1bc5f1815f1475f10d5f0d3,
        0x5f0995f05f5f0255efeb5efb25ef785ef3f5ef065eecd5ee945ee5c5ee235ede,
        0xa5edb25ed7a5ed425ed0a5ecd25ec9a5ec635ec2b5ebf45ebbc5eb855eb4e5eb,
        0x175eae15eaaa5ea735ea3d5ea075e9d15e99b5e9655e92f5e8f95e8c45e88e5e,
        0x8595e8245e7ef5e7ba5e7855e7505e71b5e6e75e6b35e67e5e64a5e6165e5e25,
        0xe5ae5e57b5e5475e5145e4e05e4ad5e47a5e4475e4145e3e15e3af5e37c5e34a,
        0x5e3175e2e55e2b35e2815e24f5e21d5e1ec5e1ba5e1895e1575e1265e0f55e0c,
        0x45e0935e0625e0325e0015dfd15dfa05df705df405df105dee05deb05de815de,
        0x515de225ddf25ddc35dd945dd655dd365dd075dcd85dcaa5dc7b5dc4d5dc1e5d,
        0xbf05dbc25db945db665db385db0a5dadd5daaf5da825da555da275d9fa5d9cd5,
        0xd9a05d9745d9475d91a5d8ee5d8c25d8955d8695d83d5d8115d7e55d7b95d78e,
        0x5d7625d7375d70b5d6e05d6b55d68a5d65f5d6345d6095d5de5d5b45d5895d55,
        0xf5d5355d50a5d4e05d4b65d48c5d4635d4395d40f5d3e65d3bc5d3935d36a5d3,
        0x415d3175d2ef5d2c65d29d5d2745d24c5d2235d1fb5d1d25d1aa5d1825d15a5d,
        0x1325d10a5d0e35d0bb5d0945d06c5d0455d01d5cff65cfcf5cfa85cf815cf5a5,
        0xcf345cf0d5cee75cec05ce9a5ce745ce4d5ce275ce015cddb5cdb65cd905cd6a,
        0x5cd455cd1f5ccfa5ccd55ccb05cc8a5cc655cc415cc1c5cbf75cbd25cbae5cb8,
        0x95cb655cb415cb1d5caf85cad45cab05ca8d5ca695ca455ca225c9fe5c9db5c9,
        0xb75c9945c9715c94e5c92b5c9085c8e55c8c35c8a05c87e5c85b5c8395c8165c,
        0x7f45c7d25c7b05c78e5c76c5c74b5c7295c7075c6e65c6c45c6a35c6825c6615,
        0xc6405c61f5c5fe5c5dd5c5bc5c59b5c57b5c55a5c53a5c51a5c4f95c4d95c4b9,
        0x5c4995c4795c45a5c43a5c41a5c3fb5c3db5c3bc5c39c5c37d5c35e5c33f5c32,
        0x05c3015c2e25c2c45c2a55c2865c2685c2495c22b5c20d5c1ef5c1d15c1b35c1,
        0x955c1775c1595c13c5c11e5c1005c0e35c0c65c0a85c08b5c06e5c0515c0345c,
        0x0175bffb5bfde5bfc15bfa55bf885bf6c5bf505bf345bf185befb5bee05bec45,
        0xbea85be8c5be715be555be395be1e5be035bde85bdcc5bdb15bd965bd7b5bd61,
        0x5bd465bd2b5bd115bcf65bcdc5bcc15bca75bc8d5bc735bc595bc3f5bc255bc0,
        0xb5bbf15bbd85bbbe5bba55bb8b5bb725bb595bb405bb275bb0e5baf55badc5ba,
        0xc35baaa5ba925ba795ba615ba485ba305ba185ba005b9e85b9d05b9b85b9a05b,
        0x9885b9715b9595b9425b92a5b9135b8fc5b8e55b8cd5b8b65b89f5b8895b8725,
        0xb85b5b8455b82e5b8175b8015b7eb5b7d55b7be5b7a85b7925b77c5b7675b751,
        0x5b73b5b7265b7105b6fb5b6e55b6d05b6bb5b6a65b6915b67c5b6675b6525b63,
        0xd5b6285b6145b5ff5b5eb5b5d75b5c25b5ae5b59a5b5865b5725b55e5b54a5b5,
        0x375b5235b50f5b4fc5b4e95b4d55b4c25b4af5b49c5b4895b4765b4635b4505b,
        0x43d5b42b5b4185b4065b3f35b3e15b3cf5b3bd5b3ab5b3995b3875b3755b3635,
        0xb3525b3405b32f5b31d5b30c5b2fa5b2e95b2d85b2c75b2b65b2a55b2945b284,
        0x5b2735b2635b2525b2425b2315b2215b2115b2015b1f15b1e15b1d15b1c15b1b,
        0x25b1a25b1935b1835b1745b1645b1555b1465b1375b1285b1195b10a5b0fc5b0,
        0xed5b0df5b0d05b0c25b0b35b0a55b0975b0895b07b5b06d5b05f5b0515b0445b,
        0x0365b0295b01b5b00e5b0005aff35afe65afd95afcc5afbf5afb35afa65af995,
        0xaf8d5af805af745af685af5b5af4f5af435af375af2b5af205af145af085aefd,
        0x5aef15aee65aeda5aecf5aec45aeb95aeae5aea35ae985ae8e5ae835ae785ae6,
        0xe5ae645ae595ae4f5ae455ae3b5ae315ae275ae1d5ae135ae0a5ae005adf75ad,
        0xed5ade45addb5add25adc95adc05adb75adae5ada55ad9d5ad945ad8c5ad835a,
        0xd7b5ad735ad6b5ad635ad5b5ad535ad4b5ad445ad3c5ad355ad2d5ad265ad1f5,
        0xad175ad105ad095ad025acfc5acf55acee5ace85ace15acdb5acd55acce5acc8,
        0x5acc25acbc5acb75acb15acab5aca65aca05ac9b5ac955ac905ac8b5ac865ac8,
        0x15ac7c5ac785ac735ac6e5ac6a5ac655ac615ac5d5ac595ac555ac515ac4d5ac,
        0x495ac465ac425ac3e5ac3b5ac385ac355ac315ac2e5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac185ac155ac135ac125ac105ac0e5ac0c5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x65c0065bfe65bfb65bf765bf165bea65be265bd865bcd65bc065bb265ba365b9,
        0x265b8065b6d65b5865b4265b2b65b1265af865add65ac065aa265a8365a6365a,
        0x4165a1e659fa659d5659af659876595f659356590a658de658b0658826585365,
        0x822657f1657be6578b6575665721656ea656b26567a6564165606655cb6558f6,
        0x555265514654d6654966545665415653d3653906534d65309652c46527e65238,
        0x651f1651a96516165118650ce650846503964fee64fa264f5664f0964ebb64e6,
        0xd64e1e64dcf64d8064d2f64cdf64c8e64c3d64beb64b9864b4664af364a9f64a,
        0x4c649f7649a36494e648f9648a46484e647f8647a16474b646f46469d6464664,
        0x5ee645966453e644e66448d64435643dc643836432a642d0642776421d641c36,
        0x41696410f640b56405b6400163fa663f4c63ef163e9663e3b63de063d8663d2b,
        0x63cd063c7463c1963bbe63b6363b0863aad63a51639f66399b63940638e46388,
        0x96382e637d3637786371c636c1636666360b635b063555634fa6349f63444633,
        0xea6338f63334632da6327f63225631cb6317063116630bc630626300862fae62,
        0xf5462efb62ea162e4862dee62d9562d3c62ce362c8a62c3162bd862b8062b276,
        0x2acf62a7762a1f629c76296f62917628c06286862811627b9627626270b626b5,
        0x6265e62607625b16255b62505624af6245962403623ae6235862303622ae6225,
        0x962204621af6215b62107620b26205e6200a61fb761f6361f1061ebc61e6961e,
        0x1661dc361d7161d1e61ccc61c7a61c2861bd661b8461b3261ae161a9061a3f61,
        0x9ee6199d6194c618fc618ac6185b6180b617bc6176c6171d616cd6167e6162f6,
        0x15e06159261543614f5614a7614586140b613bd6136f61322612d5612886123b,
        0x611ee611a26115561109610bd610716102560fd960f8e60f4360ef860ead60e6,
        0x260e1760dcd60d8260d3860cee60ca460c5b60c1160bc860b7f60b3660aed60a,
        0xa460a5b60a13609cb609826093b608f3608ab608646081c607d56078e6074760,
        0x701606ba606746062d605e7605a16055c60516604d06048b6044660401603bc6,
        0x037760333602ee602aa6026660222601de6019b6015760114600d06008d6004a,
        0x600085ffc55ff835ff405fefe5febc5fe7a5fe385fdf75fdb55fd745fd335fcf,
        0x25fcb15fc705fc305fbef5fbaf5fb6f5fb2f5faef5faaf5fa6f5fa305f9f15f9,
        0xb15f9725f9345f8f55f8b65f8785f8395f7fb5f7bd5f77f5f7415f7045f6c65f,
        0x6895f64c5f60e5f5d15f5955f5585f51b5f4df5f4a35f4665f42a5f3ee5f3b35,
        0xf3775f33c5f3005f2c55f28a5f24f5f2145f1d95f19f5f1645f12a5f0f05f0b6,
        0x5f07c5f0425f0085efcf5ef955ef5c5ef235eeea5eeb15ee785ee3f5ee075edc,
        0xe5ed965ed5e5ed265ecee5ecb65ec7e5ec475ec0f5ebd85eba15eb6a5eb335ea,
        0xfc5eac55ea8f5ea585ea225e9ec5e9b65e9805e94a5e9145e8de5e8a95e8745e,
        0x83e5e8095e7d45e79f5e76a5e7365e7015e6cd5e6985e6645e6305e5fc5e5c85,
        0xe5955e5615e52d5e4fa5e4c75e4945e4605e42e5e3fb5e3c85e3955e3635e331,
        0x5e2fe5e2cc5e29a5e2685e2365e2055e1d35e1a15e1705e13f5e10e5e0dd5e0a,
        0xc5e07b5e04a5e01a5dfe95dfb95df885df585df285def85dec85de985de695de,
        0x395de0a5dddb5ddab5dd7c5dd4d5dd1e5dcef5dcc15dc925dc645dc355dc075d,
        0xbd95dbab5db7d5db4f5db215daf45dac65da995da6b5da3e5da115d9e45d9b75,
        0xd98a5d95d5d9315d9045d8d85d8ab5d87f5d8535d8275d7fb5d7cf5d7a45d778,
        0x5d74c5d7215d6f65d6ca5d69f5d6745d6495d61e5d5f45d5c95d59f5d5745d54,
        0xa5d51f5d4f55d4cb5d4a15d4775d44e5d4245d3fa5d3d15d3a85d37e5d3555d3,
        0x2c5d3035d2da5d2b15d2895d2605d2375d20f5d1e75d1be5d1965d16e5d1465d,
        0x11e5d0f75d0cf5d0a75d0805d0585d0315d00a5cfe35cfbc5cf955cf6e5cf475,
        0xcf205cefa5ced35cead5ce875ce605ce3a5ce145cdee5cdc95cda35cd7d5cd58,
        0x5cd325cd0d5cce75ccc25cc9d5cc785cc535cc2e5cc095cbe55cbc05cb9c5cb7,
        0x75cb535cb2f5cb0a5cae65cac25ca9f5ca7b5ca575ca335ca105c9ec5c9c95c9,
        0xa65c9835c9605c93d5c91a5c8f75c8d45c8b15c88f5c86c5c84a5c8285c8055c,
        0x7e35c7c15c79f5c77d5c75b5c73a5c7185c6f75c6d55c6b45c6925c6715c6505,
        0xc62f5c60e5c5ed5c5cc5c5ac5c58b5c56b5c54a5c52a5c50a5c4e95c4c95c4a9,
        0x5c4895c4695c44a5c42a5c40a5c3eb5c3cb5c3ac5c38d5c36e5c34f5c3305c31,
        0x15c2f25c2d35c2b45c2965c2775c2595c23a5c21c5c1fe5c1e05c1c25c1a45c1,
        0x865c1685c14a5c12d5c10f5c0f25c0d45c0b75c09a5c07d5c0605c0435c0265c,
        0x0095bfec5bfd05bfb35bf975bf7a5bf5e5bf425bf265bf095beed5bed25beb65,
        0xbe9a5be7e5be635be475be2c5be105bdf55bdda5bdbf5bda45bd895bd6e5bd53,
        0x5bd395bd1e5bd035bce95bcce5bcb45bc9a5bc805bc665bc4c5bc325bc185bbf,
        0xe5bbe55bbcb5bbb15bb985bb7f5bb655bb4c5bb335bb1a5bb015bae85bacf5ba,
        0xb75ba9e5ba865ba6d5ba555ba3c5ba245ba0c5b9f45b9dc5b9c45b9ac5b9945b,
        0x97d5b9655b94d5b9365b91f5b9075b8f05b8d95b8c25b8ab5b8945b87d5b8665,
        0xb8505b8395b8235b80c5b7f65b7e05b7c95b7b35b79d5b7875b7715b75c5b746,
        0x5b7305b71b5b7055b6f05b6db5b6c55b6b05b69b5b6865b6715b65c5b6475b63,
        0x35b61e5b60a5b5f55b5e15b5cc5b5b85b5a45b5905b57c5b5685b5545b5405b5,
        0x2d5b5195b5065b4f25b4df5b4cc5b4b85b4a55b4925b47f5b46c5b45a5b4475b,
        0x4345b4225b40f5b3fd5b3ea5b3d85b3c65b3b45b3a25b3905b37e5b36c5b35a5,
        0xb3495b3375b3265b3145b3035b2f25b2e15b2d05b2bf5b2ae5b29d5b28c5b27b,
        0x5b26b5b25a5b24a5b23a5b2295b2195b2095b1f95b1e95b1d95b1c95b1ba5b1a,
        0xa5b19a5b18b5b17b5b16c5b15d5b14e5b13f5b1305b1215b1125b1035b0f45b0,
        0xe65b0d75b0c95b0ba5b0ac5b09e5b0905b0825b0745b0665b0585b04a5b03d5b,
        0x02f5b0225b0145b0075affa5afed5afe05afd35afc65afb95afac5afa05af935,
        0xaf865af7a5af6e5af615af555af495af3d5af315af255af1a5af0e5af025aef7,
        0x5aeeb5aee05aed55aeca5aebf5aeb45aea95ae9e5ae935ae885ae7e5ae735ae6,
        0x95ae5e5ae545ae4a5ae405ae365ae2c5ae225ae185ae0f5ae055adfc5adf25ad,
        0xe95addf5add65adcd5adc45adbb5adb25adaa5ada15ad985ad905ad885ad7f5a,
        0xd775ad6f5ad675ad5f5ad575ad4f5ad475ad405ad385ad315ad295ad225ad1b5,
        0xad145ad0d5ad065acff5acf85acf25aceb5ace55acde5acd85acd25accb5acc5,
        0x5acbf5acb95acb45acae5aca85aca35ac9d5ac985ac935ac8e5ac895ac845ac7,
        0xf5ac7a5ac755ac715ac6c5ac685ac635ac5f5ac5b5ac575ac535ac4f5ac4b5ac,
        0x475ac445ac405ac3d5ac395ac365ac335ac305ac2d5ac2a5ac275ac255ac225a,
        0xc205ac1d5ac1b5ac195ac165ac145ac135ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac065ac055ac045ac045ac035ac025ac015ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 119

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
        checkHeight grid (reachTick 75 119) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 119 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 119 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 119 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P119
