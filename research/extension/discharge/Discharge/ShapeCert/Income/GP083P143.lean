import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P143

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006bbfd6bbf36bbe26bbcb6bbae6bb8b6bb606bb306bafa6babd6ba7b6ba3,
        0x36b9e56b9916b9386b8da6b8776b80f6b7a26b7306b6b96b63f6b5c06b53d6b4,
        0xb66b42c6b39d6b30c6b2776b1df6b1446b0a76b0076af646aebf6ae186ad6e6a,
        0xcc36ac166ab676aab66aa046a9516a89c6a7e66a72f6a6786a5bf6a5066a44b6,
        0xa3906a2d56a2196a15d6a0a069fe369f2669e6969dab69cee69c3169b7369ab6,
        0x699f96993c6987f697c2697066964a6958f694d4694196935f692a5691eb6913,
        0x26907a68fc268f0b68e5468d9e68ce868c3368b7f68acb68a1868966688b4688,
        0x0368753686a3685f46854668498683ec6833f68294681e96813f6809667fee67,
        0xf4667e9f67df867d5367cae67c0a67b6667ac367a2167980678e067840677a16,
        0x770267665675c86752b67490673f56735b672c26722967191670f96706366fcd,
        0x66f3866ea366e0f66d7c66ce966c5766bc666b3666aa666a1666988668fa6686,
        0xc667df66753666c86663d665b366529664a066418663906630966282661fc661,
        0x77660f26606e65fea65f6765ee465e6265de165d6065ce065c6065be165b6265,
        0xae465a67659ea6596d658f165876657fb65780657066568d656146559c655246,
        0x54ac65435653bf65349652d36525f651ea65176651026508f6501d64faa64f39,
        0x64ec764e5764de664d7664d0764c9864c2964bbb64b4d64ae064a7364a066499,
        0xa6492f648c364858647ee647846471a646b164648645e06457864510644a9644,
        0x42643db6437564310642aa64245641e16417c64118640b56405263fef63f8c63,
        0xf2a63ec963e6763e0663da563d4563ce563c8563c2663bc763b6863b0a63aac6,
        0x3a4e639f16399463937638db6387f63823637c76376c63711636b76365d63603,
        0x635a963550634f76349e63446633ed633966333e632e76329063239631e36318,
        0xd63137630e16308c6303762fe262f8e62f3a62ee662e9262e3f62dec62d9962d,
        0x4662cf462ca262c5062bff62bae62b5d62b0c62abb62a6b62a1b629cb6297c62,
        0x92d628de6288f62840627f2627a46275662709626bb6266e62621625d5625886,
        0x253c624f0624a5624596240e623c3623786232e622e3622996224f62205621bc,
        0x621736212a620e162098620506200861fc061f7861f3061ee961ea261e5b61e1,
        0x461dce61d8861d4161cfc61cb661c7061c2b61be661ba161b5c61b1861ad361a,
        0x8f61a4b61a08619c4619816193d618fa618b86187561833617f0617ae6176c61,
        0x72b616e9616a86166761626615e5615a46156461524614e4614a461464614256,
        0x13e5613a66136761328612e9612ab6126d6122e611f0611b36117561137610fa,
        0x610bd61080610436100660fca60f8d60f5160f1560ed960e9e60e6260e2760de,
        0xb60db060d7560d3b60d0060cc660c8b60c5160c1760bdd60ba460b6a60b3160a,
        0xf860abe60a8560a4d60a14609dc609a36096b60933608fb608c36088c6085460,
        0x81d607e6607af60778607416070a606d46069e6066760631605fb605c6605906,
        0x055b60525604f0604bb60486604516041c603e8603b36037f6034b60317602e3,
        0x602af6027c6024860215601e2601af6017c6014960116600e4600b16007f6004,
        0xd6001b5ffe95ffb75ff855ff545ff225fef15fec05fe8f5fe5e5fe2d5fdfc5fd,
        0xcc5fd9b5fd6b5fd3b5fd0b5fcdb5fcab5fc7b5fc4c5fc1c5fbed5fbbe5fb8e5f,
        0xb5f5fb315fb025fad35faa55fa765fa485fa1a5f9ec5f9be5f9905f9625f9355,
        0xf9075f8da5f8ad5f87f5f8525f8255f7f95f7cc5f79f5f7735f7475f71a5f6ee,
        0x5f6c25f6965f66a5f63f5f6135f5e85f5bc5f5915f5665f53b5f5105f4e55f4b,
        0xa5f4905f4655f43b5f4115f3e75f3bc5f3925f3695f33f5f3155f2ec5f2c25f2,
        0x995f2705f2475f21e5f1f55f1cc5f1a35f17a5f1525f12a5f1015f0d95f0b15f,
        0x0895f0615f0395f0125efea5efc25ef9b5ef745ef4d5ef265eeff5eed85eeb15,
        0xee8a5ee645ee3d5ee175edf05edca5eda45ed7e5ed585ed325ed0d5ece75ecc1,
        0x5ec9c5ec775ec515ec2c5ec075ebe25ebbd5eb995eb745eb505eb2b5eb075eae,
        0x25eabe5ea9a5ea765ea525ea2e5ea0b5e9e75e9c35e9a05e97d5e9595e9365e9,
        0x135e8f05e8cd5e8ab5e8885e8655e8435e8205e7fe5e7dc5e7ba5e7975e7755e,
        0x7545e7325e7105e6ee5e6cd5e6ac5e68a5e6695e6485e6275e6065e5e55e5c45,
        0xe5a35e5835e5625e5425e5215e5015e4e15e4c15e4a15e4815e4615e4415e421,
        0x5e4025e3e25e3c35e3a45e3845e3655e3465e3275e3085e2ea5e2cb5e2ac5e28,
        0xe5e26f5e2515e2335e2145e1f65e1d85e1ba5e19c5e17f5e1615e1435e1265e1,
        0x085e0eb5e0ce5e0b05e0935e0765e0595e03d5e0205e0035dfe65dfca5dfad5d,
        0xf915df755df595df3d5df215df055dee95decd5deb15de965de7a5de5f5de435,
        0xde285de0d5ddf25ddd75ddbc5dda15dd865dd6b5dd515dd365dd1c5dd015dce7,
        0x5dccd5dcb35dc995dc7f5dc655dc4b5dc315dc185dbfe5dbe45dbcb5dbb25db9,
        0x85db7f5db665db4d5db345db1b5db035daea5dad15dab95daa05da885da705da,
        0x585da3f5da275da0f5d9f75d9e05d9c85d9b05d9995d9815d96a5d9525d93b5d,
        0x9245d90d5d8f65d8df5d8c85d8b15d89b5d8845d86d5d8575d8415d82a5d8145,
        0xd7fe5d7e85d7d25d7bc5d7a65d7905d77b5d7655d74f5d73a5d7255d70f5d6fa,
        0x5d6e55d6d05d6bb5d6a65d6915d67c5d6685d6535d63f5d62a5d6165d6025d5e,
        0xd5d5d95d5c55d5b15d59d5d58a5d5765d5625d54f5d53b5d5285d5145d5015d4,
        0xee5d4db5d4c85d4b55d4a25d48f5d47c5d46a5d4575d4455d4325d4205d40e5d,
        0x3fc5d3ea5d3d85d3c65d3b45d3a25d3905d37f5d36d5d35c5d34a5d3395d3285,
        0xd3165d3055d2f45d2e35d2d35d2c25d2b15d2a05d2905d27f5d26f5d25f5d24f,
        0x5d23e5d22e5d21e5d20e5d1ff5d1ef5d1df5d1d05d1c05d1b15d1a15d1925d18,
        0x35d1745d1645d1555d1475d1385d1295d11a5d10c5d0fd5d0ef5d0e05d0d25d0,
        0xc45d0b65d0a85d09a5d08c5d07e5d0705d0635d0555d0485d03a5d02d5d0205d,
        0x0135d0065cff95cfec5cfdf5cfd25cfc55cfb95cfac5cfa05cf935cf875cf7b5,
        0xcf6f5cf635cf575cf4b5cf3f5cf335cf275cf1c5cf105cf055cefa5ceee5cee3,
        0x5ced85cecd5cec25ceb75ceac5cea25ce975ce8d5ce825ce785ce6d5ce635ce5,
        0x95ce4f5ce455ce3b5ce315ce285ce1e5ce145ce0b5ce025cdf85cdef5cde65cd,
        0xdd5cdd45cdcb5cdc25cdb95cdb15cda85cda05cd975cd8f5cd875cd7e5cd765c,
        0xd6e5cd665cd5f5cd575cd4f5cd485cd405cd395cd315cd2a5cd235cd1c5cd155,
        0xcd0e5cd075cd005ccfa5ccf35cced5cce65cce05ccda5ccd35cccd5ccc75ccc1,
        0x5ccbc5ccb65ccb05ccab5cca55cca05cc9b5cc955cc905cc8b5cc865cc815cc7,
        0xd5cc785cc735cc6f5cc6b5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4a5cc,
        0x475cc435cc405cc3c5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6bbfe6bbf86bbeb6bbd76bbbd6bb9c6bb756bb486bb156badc6ba9c6ba576ba0,
        0xc6b9bb6b9656b9096b8a86b8436b7d86b7696b6f46b67c6b5ff6b57e6b4f96b4,
        0x716b3e46b3556b2c16b22b6b1926b0f56b0576afb56af116ae6b6adc36ad186a,
        0xc6c6abbe6ab0e6aa5d6a9aa6a8f66a8416a78b6a6d36a61b6a5626a4a86a3ed6,
        0xa3326a2776a1bb6a0fe6a04169f8469ec769e0a69d4c69c8f69bd169b1469a57,
        0x6999a698dd6982069764696a8695ec6953169476693bb69301692486918e690d,
        0x66901e68f6668eaf68df968d4368c8e68bd968b2568a72689bf6890d6885b687,
        0xab686fb6864c6859d684ef6844268395682e96823e68194680ea6804267f9967,
        0xef267e4b67da567d0067c5b67bb867b1567a72679d1679306788f677f0677516,
        0x76b36761667579674dd67442673a86730e67275671dd67145670ae6701866f82,
        0x66eed66e5966dc566d3266ca066c0f66b7e66aed66a5e669cf66940668b36682,
        0x6667996670e66682665f86656e664e56645c663d46634c662c56623f661b9661,
        0x34660b06602c65fa865f2665ea365e2265da065d2065ca065c2065ba265b2365,
        0xaa565a28659ab6592f658b365838657bd65743656ca65650655d865560654e86,
        0x5471653fa653846530e6529965224651b06513c650c96505664fe364f7164f00,
        0x64e8f64e1e64dae64d3e64ccf64c6064bf264b8464b1664aa964a3c649d06496,
        0x4648f96488e64823647b96474f646e66467d64614645ac64544644dc64475644,
        0x0f643a864342642dd6427864213641ae6414a640e7640836402063fbe63f5b63,
        0xef963e9863e3763dd663d7563d1563cb563c5663bf663b9763b3963adb63a7d6,
        0x3a1f639c26396563909638ac63851637f56379a6373f636e46368a63630635d6,
        0x6357c63523634ca6347263419633c16336a63312632bb632646320e631b86316,
        0x26310c630b7630626300d62fb862f6462f1062ebc62e6962e1562dc262d7062d,
        0x1d62ccb62c7962c2862bd662b8562b3462ae362a9362a43629f3629a46295462,
        0x905628b66286762819627cb6277d6272f626e26269562648625fb625af625626,
        0x2516624ca6247f62433623e86239d6235362308622be622746222a621e162197,
        0x6214e62105620bd620746202c61fe461f9c61f5461f0d61ec661e7e61e3861df,
        0x161dab61d6461d1e61cd961c9361c4e61c0861bc361b7f61b3a61af661ab161a,
        0x6d61a29619e6619a26195f6191c618d9618966185461811617cf6178d6174c61,
        0x70a616c9616876164661605615c5615846154461504614c46148461444614056,
        0x13c6613866134861309612ca6128c6124d6120f611d1611946115661119610db,
        0x6109e610616102560fe860fac60f6f60f3360ef760ebb60e8060e4460e0960dc,
        0xe60d9360d5860d1d60ce360ca860c6e60c3460bfa60bc060b8760b4d60b1460a,
        0xdb60aa260a6960a30609f8609bf609876094f60917608df608a7608706083960,
        0x801607ca607936075c60726606ef606b9606826064c60616605e1605ab605756,
        0x05406050b604d5604a06046b6043760402603ce603996036560331602fd602c9,
        0x60296602626022f601fb601c8601956016260130600fd600ca60098600666003,
        0x4600025ffd05ff9e5ff6c5ff3b5ff0a5fed85fea75fe765fe455fe155fde45fd,
        0xb35fd835fd535fd235fcf35fcc35fc935fc635fc345fc045fbd55fba65fb775f,
        0xb485fb195faea5fabc5fa8d5fa5f5fa315fa035f9d55f9a75f9795f94b5f91e5,
        0xf8f05f8c35f8965f8695f83c5f80f5f7e25f7b65f7895f75d5f7305f7045f6d8,
        0x5f6ac5f6805f6555f6295f5fd5f5d25f5a75f57c5f5505f5255f4fb5f4d05f4a,
        0x55f47b5f4505f4265f3fc5f3d15f3a75f37e5f3545f32a5f3005f2d75f2ae5f2,
        0x845f25b5f2325f2095f1e05f1b75f18f5f1665f13e5f1155f0ed5f0c55f09d5f,
        0x0755f04d5f0255effe5efd65efaf5ef875ef605ef395ef125eeeb5eec45ee9d5,
        0xee775ee505ee2a5ee035eddd5edb75ed915ed6b5ed455ed1f5ecfa5ecd45ecaf,
        0x5ec895ec645ec3f5ec1a5ebf55ebd05ebab5eb865eb625eb3d5eb195eaf55ead,
        0x05eaac5ea885ea645ea405ea1c5e9f95e9d55e9b25e98e5e96b5e9485e9255e9,
        0x025e8df5e8bc5e8995e8775e8545e8315e80f5e7ed5e7cb5e7a85e7865e7655e,
        0x7435e7215e6ff5e6de5e6bc5e69b5e67a5e6585e6375e6165e5f55e5d45e5b45,
        0xe5935e5725e5525e5315e5115e4f15e4d15e4b15e4915e4715e4515e4315e412,
        0x5e3f25e3d35e3b35e3945e3755e3565e3375e3185e2f95e2da5e2bb5e29d5e27,
        0xe5e2605e2425e2235e2055e1e75e1c95e1ab5e18d5e1705e1525e1345e1175e0,
        0xfa5e0dc5e0bf5e0a25e0855e0685e04b5e02e5e0115dff55dfd85dfbc5df9f5d,
        0xf835df675df4b5df2f5df135def75dedb5debf5dea35de885de6c5de515de365,
        0xde1a5ddff5dde45ddc95ddae5dd935dd795dd5e5dd435dd295dd0f5dcf45dcda,
        0x5dcc05dca65dc8c5dc725dc585dc3e5dc245dc0b5dbf15dbd85dbbe5dba55db8,
        0xc5db735db5a5db415db285db0f5daf65dade5dac55daad5da945da7c5da645da,
        0x4b5da335da1b5da035d9ec5d9d45d9bc5d9a45d98d5d9755d95e5d9475d9305d,
        0x9185d9015d8ea5d8d35d8bd5d8a65d88f5d8795d8625d84c5d8355d81f5d8095,
        0xd7f35d7dd5d7c75d7b15d79b5d7855d7705d75a5d7455d72f5d71a5d7055d6f0,
        0x5d6da5d6c55d6b05d69c5d6875d6725d65e5d6495d6345d6205d60c5d5f85d5e,
        0x35d5cf5d5bb5d5a75d5945d5805d56c5d5585d5455d5315d51e5d50b5d4f85d4,
        0xe45d4d15d4be5d4ab5d4995d4865d4735d4615d44e5d43c5d4295d4175d4055d,
        0x3f35d3e15d3cf5d3bd5d3ab5d3995d3875d3765d3645d3535d3425d3305d31f5,
        0xd30e5d2fd5d2ec5d2db5d2ca5d2b95d2a95d2985d2885d2775d2675d2575d246,
        0x5d2365d2265d2165d2065d1f75d1e75d1d75d1c85d1b85d1a95d19a5d18a5d17,
        0xb5d16c5d15d5d14e5d13f5d1305d1225d1135d1055d0f65d0e85d0d95d0cb5d0,
        0xbd5d0af5d0a15d0935d0855d0775d06a5d05c5d04f5d0415d0345d0265d0195d,
        0x00c5cfff5cff25cfe55cfd85cfcc5cfbf5cfb25cfa65cf995cf8d5cf815cf755,
        0xcf695cf5d5cf515cf455cf395cf2d5cf225cf165cf0b5ceff5cef45cee95cede,
        0x5ced35cec85cebd5ceb25cea75ce9c5ce925ce875ce7d5ce735ce685ce5e5ce5,
        0x45ce4a5ce405ce365ce2c5ce235ce195ce105ce065cdfd5cdf45cdea5cde15cd,
        0xd85cdcf5cdc65cdbe5cdb55cdac5cda45cd9b5cd935cd8b5cd825cd7a5cd725c,
        0xd6a5cd625cd5b5cd535cd4b5cd445cd3c5cd355cd2e5cd265cd1f5cd185cd115,
        0xcd0a5cd045ccfd5ccf65ccf05cce95cce35ccdd5ccd75ccd05ccca5ccc45ccbf,
        0x5ccb95ccb35ccae5cca85cca35cc9d5cc985cc935cc8e5cc895cc845cc7f5cc7,
        0xa5cc765cc715cc6d5cc685cc645cc605cc5c5cc585cc545cc505cc4c5cc485cc,
        0x455cc415cc3e5cc3b5cc375cc345cc315cc2e5cc2b5cc295cc265cc235cc215c,
        0xc1e5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 143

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
        checkHeight grid (reachTick 83 143) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 143 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 143 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 143 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 143 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 143 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P143
