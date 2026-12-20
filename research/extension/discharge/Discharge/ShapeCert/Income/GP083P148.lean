import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P148

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006cffb6cfeb6cfd16cfad6cf7f6cf476cf046ceb96ce646ce066cd9f6cd3,
        0x06ccb86cc386cbb06cb216ca8b6c9ee6c94a6c8a16c7f16c73d6c6836c5c46c5,
        0x006c4396c36d6c29e6c1cb6c0f56c01d6bf426be646bd846bca26bbbf6bada6b,
        0x9f36b90b6b8236b7396b64e6b5646b4786b38c6b2a06b1b56b0c86afdc6aef06,
        0xae056ad1a6ac2f6ab456aa5b6a9726a8896a7a16a6ba6a5d46a4ef6a40a6a327,
        0x6a2446a1626a08269fa269ec369de669d0969c2e69b5369a7a699a2698cb697f,
        0x5697206964d6957a694a9693d96930a6923c6916f690a468fda68f1068e4868d,
        0x8168cbc68bf768b3368a71689b0688ef6883068772686b6685fa6853f6848568,
        0x3cd683156825f681aa680f56804267f9067ede67e2e67d7f67cd067c2367b776,
        0x7acb67a2167977678cf6782867781676db6763667592674ef6744d673ac6730c,
        0x6726c671ce671306709366ff766f5b66ec166e2766d8f66cf666c5f66bc966b3,
        0x366a9e66a0a66977668e466852667c166731666a16661266584664f66646a663,
        0xdd66352662c76623d661b46612b660a36601b65f9565f0f65e8965e0465d8065,
        0xcfc65c7965bf765b7565af465a73659f365974658f565877657f96577c657006,
        0x5684656086558d655136549965420653a76532f652b765240651ca65153650de,
        0x6506964ff464f8064f0c64e9964e2764db464d4364cd164c6164bf064b8164b1,
        0x164aa264a34649c664958648eb6487f64812647a66473b646d064666645fb645,
        0x9264529644c064457643ef6438764320642b964253641ed6418764122640bd64,
        0x05863ff463f9163f2d63eca63e6863e0563da363d4263ce163c8063c1f63bbf6,
        0x3b5f63b0063aa163a42639e46398563928638ca6386d63811637b463758636fc,
        0x636a163646635eb6359063536634dc634836342a633d16337863320632c86327,
        0x063219631c16316b63114630be630686301262fbd62f6862f1362ebe62e6a62e,
        0x1662dc262d6f62d1c62cc962c7662c2462bd262b8062b2e62add62a8c62a3b62,
        0x9eb6299a6294a628fb628ab6285c6280d627be6276f62721626d362685626386,
        0x25eb6259e6255162504624b86246c62420623d4623896233e622f3622a86225d,
        0x62213621c96217f62136620ec620a36205a6201261fc961f8161f3961ef161ea,
        0x961e6261e1b61dd461d8d61d4661d0061cba61c7461c2e61be861ba361b5e61b,
        0x1961ad461a8f61a4b61a07619c36197f6193b618f8618b5618726182f617ec61,
        0x7aa6176861726616e4616a2616606161f615de6159d6155c6151c614db6149b6,
        0x145b6141b613db6139c6135c6131d612de6129f6126161222611e4611a661168,
        0x6112a610ec610af610726103460ff860fbb60f7e60f4260f0560ec960e8d60e5,
        0x160e1660dda60d9f60d6460d2960cee60cb360c7960c3e60c0460bca60b9060b,
        0x5660b1d60ae360aaa60a7160a38609ff609c66098d609556091d608e5608ad60,
        0x8756083d60806607ce607976076060729606f2606bc606856064f60618605e26,
        0x05ac60577605416050b604d6604a16046c6043760402603cd603996036460330,
        0x602fc602c860294602606022c601f9601c5601926015f6012c600f9600c76009,
        0x4600626002f5fffd5ffcb5ff995ff675ff365ff045fed35fea15fe705fe3f5fe,
        0x0e5fddd5fdad5fd7c5fd4c5fd1b5fceb5fcbb5fc8b5fc5b5fc2c5fbfc5fbcd5f,
        0xb9d5fb6e5fb3f5fb105fae15fab35fa845fa555fa275f9f95f9cb5f99d5f96f5,
        0xf9415f9135f8e65f8b85f88b5f85e5f8305f8035f7d75f7aa5f77d5f7515f724,
        0x5f6f85f6cc5f6a05f6745f6485f61c5f5f05f5c55f5995f56e5f5435f5185f4e,
        0xd5f4c25f4975f46c5f4425f4175f3ed5f3c35f3995f36f5f3455f31b5f2f15f2,
        0xc85f29e5f2755f24c5f2225f1f95f1d05f1a85f17f5f1565f12e5f1055f0dd5f,
        0x0b55f08c5f0645f03c5f0155efed5efc55ef9e5ef765ef4f5ef285ef015eeda5,
        0xeeb35ee8c5ee655ee3f5ee185edf25edcb5eda55ed7f5ed595ed335ed0d5ece7,
        0x5ecc25ec9c5ec775ec515ec2c5ec075ebe25ebbd5eb985eb735eb4f5eb2a5eb0,
        0x65eae15eabd5ea995ea755ea515ea2d5ea095e9e55e9c25e99e5e97b5e9575e9,
        0x345e9115e8ee5e8cb5e8a85e8855e8625e8405e81d5e7fb5e7d85e7b65e7945e,
        0x7725e7505e72e5e70c5e6eb5e6c95e6a85e6865e6655e6435e6225e6015e5e05,
        0xe5bf5e59f5e57e5e55d5e53d5e51c5e4fc5e4dc5e4bb5e49b5e47b5e45b5e43c,
        0x5e41c5e3fc5e3dd5e3bd5e39e5e37e5e35f5e3405e3215e3025e2e35e2c45e2a,
        0x65e2875e2695e24a5e22c5e20e5e1ef5e1d15e1b35e1955e1785e15a5e13c5e1,
        0x1f5e1015e0e45e0c65e0a95e08c5e06f5e0525e0355e0185dffb5dfdf5dfc25d,
        0xfa65df895df6d5df515df355df185defc5dee15dec55dea95de8d5de725de565,
        0xde3b5de205de045dde95ddce5ddb35dd985dd7d5dd635dd485dd2d5dd135dcf8,
        0x5dcde5dcc45dcaa5dc905dc765dc5c5dc425dc285dc0e5dbf55dbdb5dbc25dba,
        0x85db8f5db765db5d5db445db2b5db125daf95dae05dac85daaf5da975da7e5da,
        0x665da4e5da365da1e5da065d9ee5d9d65d9be5d9a65d98f5d9775d9605d9485d,
        0x9315d91a5d9035d8ec5d8d55d8be5d8a75d8905d87a5d8635d84d5d8365d8205,
        0xd80a5d7f45d7dd5d7c75d7b25d79c5d7865d7705d75b5d7455d7305d71a5d705,
        0x5d6f05d6db5d6c55d6b15d69c5d6875d6725d65d5d6495d6345d6205d60b5d5f,
        0x75d5e35d5cf5d5bb5d5a75d5935d57f5d56b5d5585d5445d5315d51d5d50a5d4,
        0xf75d4e35d4d05d4bd5d4aa5d4975d4855d4725d45f5d44d5d43a5d4285d4165d,
        0x4035d3f15d3df5d3cd5d3bb5d3a95d3985d3865d3745d3635d3515d3405d32e5,
        0xd31d5d30c5d2fb5d2ea5d2d95d2c85d2b75d2a75d2965d2865d2755d2655d255,
        0x5d2445d2345d2245d2145d2045d1f45d1e55d1d55d1c55d1b65d1a75d1975d18,
        0x85d1795d16a5d15b5d14c5d13d5d12e5d11f5d1115d1025d0f45d0e55d0d75d0,
        0xc95d0ba5d0ac5d09e5d0905d0825d0755d0675d0595d04c5d03e5d0315d0245d,
        0x0165d0095cffc5cfef5cfe25cfd65cfc95cfbc5cfb05cfa35cf975cf8a5cf7e5,
        0xcf725cf665cf5a5cf4e5cf425cf365cf2a5cf1f5cf135cf085cefc5cef15cee6,
        0x5cedb5ced05cec55ceba5ceaf5cea45ce9a5ce8f5ce845ce7a5ce705ce655ce5,
        0xb5ce515ce475ce3d5ce335ce2a5ce205ce165ce0d5ce035cdfa5cdf15cde85cd,
        0xde5cdd55cdcc5cdc45cdbb5cdb25cdaa5cda15cd995cd905cd885cd805cd785c,
        0xd705cd685cd605cd585cd505cd495cd415cd3a5cd325cd2b5cd245cd1d5cd165,
        0xcd0f5cd085cd015ccfb5ccf45cced5cce75cce15ccda5ccd45ccce5ccc85ccc2,
        0x5ccbc5ccb75ccb15ccab5cca65cca15cc9b5cc965cc915cc8c5cc875cc825cc7,
        0xd5cc785cc745cc6f5cc6b5cc675cc625cc5e5cc5a5cc565cc525cc4e5cc4b5cc,
        0x475cc435cc405cc3d5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6cffd6cff36cfde6cfbf6cf966cf636cf266cedf6ce8f6ce356cdd26cd676ccf,
        0x46cc786cbf46cb686cad56ca3c6c99c6c8f56c8496c7976c6e06c6236c5626c4,
        0x9c6c3d36c3056c2346c1606c0896bfaf6bed26bdf46bd136bc306bb4c6ba666b,
        0x97f6b8966b7ad6b6c36b5d86b4ed6b4026b3166b22a6b13e6b0526af666ae7a6,
        0xad8f6aca46abb96aacf6a9e66a8fd6a8156a72d6a6476a5616a47c6a3986a2b5,
        0x6a1d36a0f26a01169f3269e5469d7769c9b69bc069ae669a0e69936698606978,
        0xa696b6695e3695116944169371692a3691d5691096903e68f7568eac68de468d,
        0x1e68c5968b9568ad268a106894f68890687d168714686576859c684e26842968,
        0x371682ba682046814f6809b67fe867f3767e8667dd667d2767c7967bcd67b216,
        0x7a76679cc679236787b677d46772e67688675e4675416749e673fc6735c672bc,
        0x6721d6717e670e16704566fa966f0e66e7466ddb66d4266cab66c1466b7e66ae,
        0x966a54669c06692d6689b6680a66779666e966659665cb6653d664b066423663,
        0x986630c66282661f86616f660e76605f65fd865f5165ecc65e4665dc265d3e65,
        0xcbb65c3865bb665b3465ab465a33659b465934658b665838657bb6573e656c26,
        0x5646655cb65550654d66545c653e36536b652f36527c652056518e65119650a3,
        0x6502e64fba64f4664ed364e6064ded64d7b64d0a64c9964c2864bb864b4964ad,
        0xa64a6b649fd6498f64922648b564848647dc64771647066469b64630645c7645,
        0x5d644f46448b64423643bb64354642ed6428664220641ba64154640ef6408b64,
        0x02663fc263f5f63efc63e9963e3663dd463d7263d1163cb063c4f63bef63b8f6,
        0x3b2f63ad063a7163a13639b463957638f96389c6383f637e2637866372a636ce,
        0x6367363618635be6356363509634b063456633fd633a46334c632f46329c6324,
        0x4631ed631966313f630e9630936303d62fe762f9262f3d62ee862e9462e4062d,
        0xec62d9862d4562cf262c9f62c4d62bfb62ba962b5762b0562ab462a6362a1362,
        0x9c26297262922628d36288362834627e56279762748626fa626ac6265f626116,
        0x25c4625776252a624de6249262446623fa623ae6236362318622cd6228362238,
        0x621ee621a46215a62111620c86207f6203661fed61fa561f5d61f1561ecd61e8,
        0x561e3e61df761db061d6961d2361cdd61c9661c5161c0b61bc561b8061b3b61a,
        0xf661ab261a6d61a29619e5619a16195d6191a618d661893618506180e617cb61,
        0x7896174761705616c36168161640615ff615bd6157d6153c614fb614bb6147b6,
        0x143b613fb613bc6137c6133d612fe612bf612806124161203611c56118761149,
        0x6110b610ce61090610536101660fd960f9c60f6060f2360ee760eab60e6f60e3,
        0x460df860dbd60d8160d4660d0b60cd060c9660c5b60c2160be760bad60b7360b,
        0x3960b0060ac660a8d60a5460a1b609e2609aa609716093960901608c96089160,
        0x85960821607ea607b36077c607456070e606d7606a06066a60634605fd605c76,
        0x05916055c60526604f1604bb60486604516041c603e7603b36037e6034a60316,
        0x602e2602ae6027a6024660213601df601ac601796014660113600e0600ad6007,
        0xb60048600165ffe45ffb25ff805ff4e5ff1d5feeb5feba5fe895fe585fe275fd,
        0xf65fdc55fd945fd645fd345fd035fcd35fca35fc735fc445fc145fbe45fbb55f,
        0xb865fb575fb285faf95faca5fa9b5fa6d5fa3e5fa105f9e25f9b45f9865f9585,
        0xf92a5f8fc5f8cf5f8a15f8745f8475f81a5f7ed5f7c05f7945f7675f73a5f70e,
        0x5f6e25f6b65f68a5f65e5f6325f6065f5db5f5af5f5845f5585f52d5f5025f4d,
        0x75f4ad5f4825f4575f42d5f4025f3d85f3ae5f3845f35a5f3305f3065f2dd5f2,
        0xb35f28a5f2605f2375f20e5f1e55f1bc5f1935f16a5f1425f1195f0f15f0c95f,
        0x0a15f0785f0505f0295f0015efd95efb25ef8a5ef635ef3b5ef145eeed5eec65,
        0xee9f5ee795ee525ee2b5ee055edde5edb85ed925ed6c5ed465ed205ecfa5ecd5,
        0x5ecaf5ec8a5ec645ec3f5ec1a5ebf45ebcf5ebab5eb865eb615eb3c5eb185eaf,
        0x35eacf5eaab5ea875ea635ea3f5ea1b5e9f75e9d35e9b05e98c5e9695e9465e9,
        0x225e8ff5e8dc5e8b95e8965e8745e8515e82e5e80c5e7ea5e7c75e7a55e7835e,
        0x7615e73f5e71d5e6fb5e6da5e6b85e6975e6755e6545e6335e6125e5f15e5d05,
        0xe5af5e58e5e56e5e54d5e52c5e50c5e4ec5e4cc5e4ab5e48b5e46b5e44c5e42c,
        0x5e40c5e3ec5e3cd5e3ad5e38e5e36f5e3505e3315e3125e2f35e2d45e2b55e29,
        0x65e2785e2595e23b5e21d5e1ff5e1e05e1c25e1a45e1865e1695e14b5e12d5e1,
        0x105e0f25e0d55e0b85e09a5e07d5e0605e0435e0275e00a5dfed5dfd05dfb45d,
        0xf975df7b5df5f5df435df265df0a5deef5ded35deb75de9b5de805de645de495,
        0xde2d5de125ddf75dddc5ddc15dda65dd8b5dd705dd555dd3b5dd205dd065dceb,
        0x5dcd15dcb75dc9d5dc835dc695dc4f5dc355dc1b5dc025dbe85dbce5dbb55db9,
        0xc5db825db695db505db375db1e5db055daed5dad45dabb5daa35da8a5da725da,
        0x5a5da425da2a5da125d9fa5d9e25d9ca5d9b25d99b5d9835d96b5d9545d93d5d,
        0x9265d90e5d8f75d8e05d8c95d8b35d89c5d8855d86e5d8585d8425d82b5d8155,
        0xd7ff5d7e95d7d25d7bd5d7a75d7915d77b5d7655d7505d73a5d7255d7105d6fa,
        0x5d6e55d6d05d6bb5d6a65d6915d67c5d6685d6535d63e5d62a5d6165d6015d5e,
        0xd5d5d95d5c55d5b15d59d5d5895d5755d5625d54e5d53a5d5275d5145d5005d4,
        0xed5d4da5d4c75d4b45d4a15d48e5d47b5d4695d4565d4445d4315d41f5d40c5d,
        0x3fa5d3e85d3d65d3c45d3b25d3a05d38f5d37d5d36b5d35a5d3485d3375d3265,
        0xd3155d3045d2f35d2e25d2d15d2c05d2af5d29f5d28e5d27d5d26d5d25d5d24c,
        0x5d23c5d22c5d21c5d20c5d1fc5d1ed5d1dd5d1cd5d1be5d1ae5d19f5d1905d18,
        0x05d1715d1625d1535d1445d1355d1275d1185d1095d0fb5d0ec5d0de5d0d05d0,
        0xc15d0b35d0a55d0975d0895d07c5d06e5d0605d0535d0455d0385d02a5d01d5d,
        0x0105d0035cff65cfe95cfdc5cfcf5cfc25cfb65cfa95cf9d5cf905cf845cf785,
        0xcf6c5cf605cf545cf485cf3c5cf305cf255cf195cf0d5cf025cef75ceeb5cee0,
        0x5ced55ceca5cebf5ceb45ceaa5ce9f5ce945ce8a5ce7f5ce755ce6b5ce605ce5,
        0x65ce4c5ce425ce385ce2f5ce255ce1b5ce125ce085cdff5cdf55cdec5cde35cd,
        0xda5cdd15cdc85cdbf5cdb75cdae5cda55cd9d5cd945cd8c5cd845cd7c5cd745c,
        0xd6c5cd645cd5c5cd545cd4c5cd455cd3d5cd365cd2f5cd275cd205cd195cd125,
        0xcd0b5cd055ccfe5ccf75ccf15ccea5cce45ccdd5ccd75ccd15cccb5ccc55ccbf,
        0x5ccb95ccb45ccae5cca95cca35cc9e5cc995cc935cc8e5cc895cc845cc805cc7,
        0xb5cc765cc725cc6d5cc695cc645cc605cc5c5cc585cc545cc505cc4c5cc495cc,
        0x455cc425cc3e5cc3b5cc385cc355cc315cc2e5cc2c5cc295cc265cc245cc215c,
        0xc1f5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 148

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
        checkHeight grid (reachTick 83 148) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 148 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 148 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 148 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 148 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 148 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P148
