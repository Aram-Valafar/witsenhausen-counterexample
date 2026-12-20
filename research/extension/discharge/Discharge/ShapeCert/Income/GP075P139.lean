import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P139

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006abfc6abf16abdf6abc56aba46ab7c6ab4c6ab166aad96aa956aa4a6a9f,
        0xa6a9a26a9456a8e16a8786a8096a7946a71a6a69b6a6176a58f6a5026a4706a3,
        0xda6a3416a2a36a2026a15d6a0b56a00a69f5c69eab69df869d4269c8a69bd169,
        0xb1469a5769997698d6698136974f6968a695c3694fc694346936b692a1691d76,
        0x910c6904168f7568ea968ddd68d1168c4468b7868aab689df68913688476877b,
        0x686af685e4685196844f68385682bb681f2681296806167f9a67ed367e0c67d4,
        0x667c8167bbd67af967a3667973678b2677f16773167671675b2674f467437673,
        0x7b672bf672046714a6709166fd866f2166e6a66db466cff66c4a66b9766ae466,
        0xa3266981668d06682166772666c4666176656b664bf664146636a662c1662196,
        0x6171660ca6602465f7f65edb65e3765d9465cf265c5065bb065b1065a71659d2,
        0x6593565898657fb65760656c56562b65592654f965461653ca653336529e6520,
        0x865174650e06504d64fbb64f2964e9864e0764d7764ce864c5964bcc64b3e64a,
        0xb264a266499a6490f64885647fb64772646ea64662645db64554644ce6444964,
        0x3c464340642bc64239641b664134640b26403163fb163f3163eb163e3363db46,
        0x3d3663cb963c3c63bc063b4463ac963a4e639d46395a638e163868637f063778,
        0x637006368a636136359d63528634b36343e633ca63356632e363270631fe6318,
        0xc6311b630aa6303962fc962f5962eea62e7b62e0c62d9e62d3162cc362c5762b,
        0xea62b7e62b1262aa762a3c629d262968628fe628956282c627c36275b626f362,
        0x68c62625625be62558624f26248c62427623c26235d622f96229562232621cf6,
        0x216c62109620a76204661fe461f8361f2261ec261e6261e0261da261d4361ce4,
        0x61c8661c2761bc961b6c61b0e61ab161a55619f86199c61941618e56188a6182,
        0xf617d46177a61720616c66166d61614615bb615626150a614b26145a61403613,
        0xac61355612fe612a861252611fc611a661151610fc610a76105360ffe60fab60,
        0xf5760f0360eb060e5d60e0a60db860d6660d1460cc260c7160c1f60bce60b7e6,
        0x0b2d60add60a8d60a3d609ee6099e6094f60900608b26086360815607c76077a,
        0x6072c606df6069260645605f8605ac6056060514604c86047d60432603e66039,
        0xc6035160307602bc6027260229601df601966014d60104600bb600726002a5ff,
        0xe25ff9a5ff525ff0b5fec35fe7c5fe355fdee5fda85fd625fd1b5fcd55fc905f,
        0xc4a5fc055fbbf5fb7a5fb365faf15faad5fa685fa245f9e05f99d5f9595f9165,
        0xf8d35f8905f84d5f80a5f7c85f7855f7435f7015f6c05f67e5f63d5f5fb5f5ba,
        0x5f5795f5395f4f85f4b85f4785f4385f3f85f3b85f3795f3395f2fa5f2bb5f27,
        0xc5f23d5f1ff5f1c15f1825f1445f1065f0c95f08b5f04e5f0115efd35ef975ef,
        0x5a5ef1d5eee15eea45ee685ee2c5edf05edb55ed795ed3e5ed035ecc85ec8d5e,
        0xc525ec175ebdd5eba25eb685eb2e5eaf45eabb5ea815ea485ea0e5e9d55e99c5,
        0xe9635e92b5e8f25e8ba5e8815e8495e8115e7d95e7a25e76a5e7335e6fb5e6c4,
        0x5e68d5e6565e61f5e5e95e5b25e57c5e5465e5105e4da5e4a45e46e5e4395e40,
        0x35e3ce5e3995e3645e32f5e2fa5e2c65e2915e25d5e2295e1f55e1c15e18d5e1,
        0x595e1265e0f25e0bf5e08c5e0595e0265dff35dfc05df8e5df5b5df295def75d,
        0xec55de935de615de2f5ddfe5ddcc5dd9b5dd6a5dd395dd085dcd75dca65dc755,
        0xdc455dc155dbe45dbb45db845db545db255daf55dac65da965da675da385da09,
        0x5d9da5d9ab5d97c5d94e5d91f5d8f15d8c25d8945d8665d8385d80b5d7dd5d7a,
        0xf5d7825d7555d7275d6fa5d6cd5d6a05d6745d6475d61a5d5ee5d5c25d5955d5,
        0x695d53d5d5115d4e65d4ba5d48e5d4635d4375d40c5d3e15d3b65d38b5d3605d,
        0x3365d30b5d2e05d2b65d28c5d2625d2385d20e5d1e45d1ba5d1905d1675d13d5,
        0xd1145d0eb5d0c25d0995d0705d0475d01e5cff55cfcd5cfa55cf7c5cf545cf2c,
        0x5cf045cedc5ceb45ce8c5ce655ce3d5ce165cdef5cdc75cda05cd795cd525cd2,
        0xc5cd055ccde5ccb85cc915cc6b5cc455cc1f5cbf95cbd35cbad5cb875cb625cb,
        0x3c5cb175caf25cacc5caa75ca825ca5d5ca385ca145c9ef5c9ca5c9a65c9825c,
        0x95d5c9395c9155c8f15c8cd5c8a95c8865c8625c83f5c81b5c7f85c7d55c7b15,
        0xc78e5c76b5c7495c7265c7035c6e15c6be5c69c5c6795c6575c6355c6135c5f1,
        0x5c5cf5c5ae5c58c5c56a5c5495c5275c5065c4e55c4c45c4a35c4825c4615c44,
        0x05c4205c3ff5c3df5c3be5c39e5c37e5c35e5c33e5c31e5c2fe5c2de5c2bf5c2,
        0x9f5c2805c2605c2415c2225c2025c1e35c1c55c1a65c1875c1685c14a5c12b5c,
        0x10d5c0ee5c0d05c0b25c0945c0765c0585c03a5c01d5bfff5bfe15bfc45bfa75,
        0xbf895bf6c5bf4f5bf325bf155bef85bedb5bebf5bea25be865be695be4d5be31,
        0x5be155bdf95bddd5bdc15bda55bd895bd6e5bd525bd375bd1b5bd005bce55bcc,
        0xa5bcaf5bc945bc795bc5e5bc435bc295bc0e5bbf45bbd95bbbf5bba55bb8b5bb,
        0x715bb575bb3d5bb235bb0a5baf05bad75babd5baa45ba8b5ba715ba585ba3f5b,
        0xa265ba0e5b9f55b9dc5b9c45b9ab5b9935b97a5b9625b94a5b9325b91a5b9025,
        0xb8ea5b8d25b8bb5b8a35b88c5b8745b85d5b8465b82f5b8185b8015b7ea5b7d3,
        0x5b7bc5b7a65b78f5b7795b7625b74c5b7365b71f5b7095b6f35b6de5b6c85b6b,
        0x25b69c5b6875b6715b65c5b6475b6315b61c5b6075b5f25b5dd5b5c95b5b45b5,
        0x9f5b58b5b5765b5625b54d5b5395b5255b5115b4fd5b4e95b4d55b4c25b4ae5b,
        0x49a5b4875b4735b4605b44d5b43a5b4275b4145b4015b3ee5b3db5b3c95b3b65,
        0xb3a45b3915b37f5b36d5b35b5b3485b3375b3255b3135b3015b2ef5b2de5b2cc,
        0x5b2bb5b2aa5b2985b2875b2765b2655b2545b2445b2335b2225b2125b2015b1f,
        0x15b1e15b1d05b1c05b1b05b1a05b1905b1805b1715b1615b1525b1425b1335b1,
        0x235b1145b1055b0f65b0e75b0d85b0c95b0bb5b0ac5b09e5b08f5b0815b0725b,
        0x0645b0565b0485b03a5b02c5b01f5b0115b0035aff65afe85afdb5afce5afc15,
        0xafb45afa65af9a5af8d5af805af735af675af5a5af4e5af425af355af295af1d,
        0x5af115af055aefa5aeee5aee25aed75aecb5aec05aeb55aea95ae9e5ae935ae8,
        0x85ae7d5ae735ae685ae5d5ae535ae495ae3e5ae345ae2a5ae205ae165ae0c5ae,
        0x025adf95adef5ade55addc5add35adc95adc05adb75adae5ada55ad9c5ad945a,
        0xd8b5ad835ad7a5ad725ad695ad615ad595ad515ad495ad415ad3a5ad325ad2b5,
        0xad235ad1c5ad145ad0d5ad065acff5acf85acf15aceb5ace45acde5acd75acd1,
        0x5accb5acc45acbe5acb85acb25acad5aca75aca15ac9c5ac965ac915ac8c5ac8,
        0x75ac825ac7d5ac785ac735ac6e5ac6a5ac655ac615ac5c5ac585ac545ac505ac,
        0x4c5ac485ac455ac415ac3e5ac3a5ac375ac345ac305ac2d5ac2a5ac285ac255a,
        0xc225ac205ac1d5ac1b5ac195ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6abfe6abf76abe86abd26abb46ab906ab646ab316aaf86aab76aa706aa226a9c,
        0xe6a9746a9136a8ac6a8406a7ce6a7576a6db6a6596a5d36a5486a4b96a4256a3,
        0x8d6a2f26a2526a1af6a1096a05f69fb369f0369e5269d9d69ce669c2d69b7269,
        0xab5699f66993669874697b1696ec696266955f69498693cf693066923c691716,
        0x90a668fdb68f0f68e4368d7668caa68bdd68b1168a4568979688ac687e068715,
        0x686496857e684b4683e96831f682566818d680c567ffd67f3667e6f67da967ce,
        0x367c1f67b5b67a97679d4679126785167790676d0676116755367495673d9673,
        0x1d67261671a7670ed6703466f7c66ec566e0f66d5966ca466bf066b3d66a8b66,
        0x9d96692866878667c96671b6666d665c06651566469663bf663156626d661c56,
        0x611e6607765fd265f2d65e8965de565d4365ca165c0065b6065ac065a2165983,
        0x658e665849657ae6571265678655de65545654ad654156537f652e865253651b,
        0xe6512a650966500464f7164ee064e4f64dbf64d2f64ca164c1264b8564af864a,
        0x6b649e064954648ca64840647b76472e646a66461e64598645116448b6440664,
        0x382642fe6427a641f764175640f36407263ff163f7163ef163e7263df363d756,
        0x3cf863c7a63bfe63b8263b0663a8b63a11639976391d638a46382c637b46373c,
        0x636c56364e635d863562634ed6347863404633906331d632aa63237631c56315,
        0x3630e2630716300162f9162f2162eb262e4462dd562d6762cfa62c8d62c2062b,
        0xb462b4862add62a7262a076299d62933628c962860627f86278f62727626c062,
        0x658625f16258b62525624bf62459623f4623906232b622c762264622006219d6,
        0x213b620d8620766201561fb361f5261ef261e9261e3261dd261d7361d1361cb5,
        0x61c5661bf861b9b61b3d61ae061a8361a27619ca6196e61913618b76185c6180,
        0x2617a76174d616f36169a61640615e76158f61536614de614866142f613d7613,
        0x8061329612d36127d61227611d16117c61126610d26107d6102960fd460f8160,
        0xf2d60eda60e8760e3460de160d8f60d3d60ceb60c9960c4860bf760ba660b556,
        0x0b0560ab560a6560a15609c66097760928608d96088a6083c607ee607a060753,
        0x60705606b86066b6061f605d2605866053a604ee604a3604576040c603c16037,
        0x66032c602e1602976024e60204601ba6017160128600df600976004e600065ff,
        0xbe5ff765ff2e5fee75fea05fe595fe125fdcb5fd855fd3e5fcf85fcb35fc6d5f,
        0xc275fbe25fb9d5fb585fb135facf5fa8a5fa465fa025f9be5f97b5f9375f8f45,
        0xf8b15f86e5f82b5f7e95f7a65f7645f7225f6e05f69f5f65d5f61c5f5db5f59a,
        0x5f5595f5185f4d85f4985f4585f4185f3d85f3985f3595f31a5f2db5f29c5f25,
        0xd5f21e5f1e05f1a15f1635f1255f0e85f0aa5f06c5f02f5eff25efb55ef785ef,
        0x3b5eeff5eec35ee865ee4a5ee0e5edd35ed975ed5c5ed205ece55ecaa5ec6f5e,
        0xc355ebfa5ebc05eb855eb4b5eb115ead75ea9e5ea645ea2b5e9f25e9b95e9805,
        0xe9475e90e5e8d65e89d5e8655e82d5e7f55e7bd5e7865e74e5e7175e6e05e6a8,
        0x5e6725e63b5e6045e5cd5e5975e5615e52b5e4f55e4bf5e4895e4535e41e5e3e,
        0x95e3b35e37e5e3495e3155e2e05e2ab5e2775e2435e20f5e1db5e1a75e1735e1,
        0x3f5e10c5e0d85e0a55e0725e03f5e00c5dfd95dfa75df745df425df105dede5d,
        0xeac5de7a5de485de165dde55ddb35dd825dd515dd205dcef5dcbe5dc8e5dc5d5,
        0xdc2d5dbfd5dbcc5db9c5db6c5db3d5db0d5dadd5daae5da7e5da4f5da205d9f1,
        0x5d9c25d9935d9655d9365d9085d8da5d8ab5d87d5d84f5d8225d7f45d7c65d79,
        0x95d76b5d73e5d7115d6e45d6b75d68a5d65d5d6315d6045d5d85d5ab5d57f5d5,
        0x535d5275d4fb5d4d05d4a45d4795d44d5d4225d3f75d3cc5d3a15d3765d34b5d,
        0x3205d2f65d2cb5d2a15d2775d24d5d2235d1f95d1cf5d1a55d17c5d1525d1295,
        0xd0ff5d0d65d0ad5d0845d05b5d0325d00a5cfe15cfb95cf905cf685cf405cf18,
        0x5cef05cec85cea05ce795ce515ce2a5ce025cddb5cdb45cd8d5cd665cd3f5cd1,
        0x85ccf25cccb5cca55cc7e5cc585cc325cc0c5cbe65cbc05cb9a5cb755cb4f5cb,
        0x2a5cb045cadf5caba5ca955ca705ca4b5ca265ca015c9dd5c9b85c9945c96f5c,
        0x94b5c9275c9035c8df5c8bb5c8975c8745c8505c82d5c8095c7e65c7c35c7a05,
        0xc77d5c75a5c7375c7145c6f25c6cf5c6ad5c68b5c6685c6465c6245c6025c5e0,
        0x5c5be5c59d5c57b5c55a5c5385c5175c4f65c4d45c4b35c4925c4725c4515c43,
        0x05c40f5c3ef5c3cf5c3ae5c38e5c36e5c34e5c32e5c30e5c2ee5c2ce5c2af5c2,
        0x8f5c2705c2505c2315c2125c1f35c1d45c1b55c1965c1785c1595c13a5c11c5c,
        0x0fe5c0df5c0c15c0a35c0855c0675c0495c02b5c00e5bff05bfd35bfb55bf985,
        0xbf7b5bf5e5bf405bf245bf075beea5becd5beb15be945be785be5b5be3f5be23,
        0x5be075bdeb5bdcf5bdb35bd975bd7b5bd605bd445bd295bd0e5bcf25bcd75bcb,
        0xc5bca15bc865bc6b5bc515bc365bc1b5bc015bbe75bbcc5bbb25bb985bb7e5bb,
        0x645bb4a5bb305bb165bafd5bae35baca5bab05ba975ba7e5ba655ba4c5ba335b,
        0xa1a5ba015b9e85b9d05b9b75b99f5b9875b96e5b9565b93e5b9265b90e5b8f65,
        0xb8de5b8c75b8af5b8985b8805b8695b8515b83a5b8235b80c5b7f55b7de5b7c8,
        0x5b7b15b79a5b7845b76d5b7575b7415b72b5b7145b6fe5b6e85b6d35b6bd5b6a,
        0x75b6925b67c5b6675b6515b63c5b6275b6125b5fd5b5e85b5d35b5be5b5a95b5,
        0x955b5805b56c5b5585b5435b52f5b51b5b5075b4f35b4df5b4cb5b4b85b4a45b,
        0x4915b47d5b46a5b4575b4435b4305b41d5b40a5b3f75b3e55b3d25b3bf5b3ad5,
        0xb39a5b3885b3765b3645b3525b33f5b32e5b31c5b30a5b2f85b2e75b2d55b2c4,
        0x5b2b25b2a15b2905b27f5b26e5b25d5b24c5b23b5b22b5b21a5b2095b1f95b1e,
        0x95b1d85b1c85b1b85b1a85b1985b1885b1795b1695b1595b14a5b13a5b12b5b1,
        0x1c5b10d5b0fe5b0ef5b0e05b0d15b0c25b0b35b0a55b0965b0885b07a5b06b5b,
        0x05d5b04f5b0415b0335b0255b0185b00a5affd5afef5afe25afd45afc75afba5,
        0xafad5afa05af935af865af7a5af6d5af615af545af485af3b5af2f5af235af17,
        0x5af0b5aeff5aef45aee85aedc5aed15aec65aeba5aeaf5aea45ae995ae8e5ae8,
        0x35ae785ae6d5ae635ae585ae4e5ae435ae395ae2f5ae255ae1b5ae115ae075ad,
        0xfd5adf45adea5ade15add75adce5adc55adbc5adb35adaa5ada15ad985ad8f5a,
        0xd875ad7e5ad765ad6e5ad655ad5d5ad555ad4d5ad455ad3e5ad365ad2e5ad275,
        0xad1f5ad185ad115ad0a5ad035acfc5acf55acee5ace75ace15acda5acd45acce,
        0x5acc75acc15acbb5acb55acaf5acaa5aca45ac9e5ac995ac945ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac715ac6c5ac675ac635ac5f5ac5a5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 139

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
        checkHeight grid (reachTick 75 139) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 139 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 139 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 139 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P139
