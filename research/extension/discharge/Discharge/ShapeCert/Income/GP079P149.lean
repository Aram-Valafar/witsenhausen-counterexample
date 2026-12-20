import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P149

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006d3f96d3e36d3bf6d38c6d34c6d2fe6d2a26d23a6d1c56d1446d0b76d01,
        0xf6cf7c6cecf6ce176cd576cc8f6cbbe6cae66ca066c9206c8356c7446c64d6c5,
        0x526c4536c3506c2496c13f6c0336bf256be156bd026bbef6bada6b9c46b8ae6b,
        0x7976b6806b5686b4516b3396b2236b10c6aff66aee16adcd6acb96aba76aa956,
        0xa9856a8766a7686a65c6a5516a4476a33e6a2376a1326a02e69f2b69e2a69d2b,
        0x69c2d69b3169a376993e69846697506965c6956a69479693896929c691af690c,
        0x568fdc68ef468e0f68d2a68c4768b6668a87689a8688cc687f1687176863f685,
        0x6868492683bf682ec6821b6814b6807d67fb067ee467e1a67d5167c8967bc367,
        0xafe67a3a67978678b6677f6677376767a675bd67502674486738f672d7672216,
        0x716b670b76700366f5166ea066df066d4166c9366be666b3a66a8f669e56693c,
        0x66894667ee66747666a2665fe6655b664b96641766377662d7662396619b660f,
        0xe6606265fc765f2c65e9365dfa65d6265ccb65c3565b9f65b0a65a76659e3659,
        0x51658bf6582e6579e6570e65680655f265564654d86544c653c065336652ac65,
        0x2236519a651136508b6500564f7f64efa64e7564df164d6e64ceb64c6964be76,
        0x4b6664ae664a66649e764968648ea6486d647f064773646f86467c6460264588,
        0x6450e644956441c643a46432d642b66423f641c964154640df6406a63ff663f8,
        0x363f1063e9d63e2b63db963d4863cd863c6763bf863b8863b1a63aab63a3d639,
        0xd063963638f66388a6381e637b263748636dd6367363609635a063537634cf63,
        0x466633ff6339863331632ca63264631fe6319963134630cf6306b6300762fa46,
        0x2f4162ede62e7c62e1962db862d5662cf662c9562c3562bd562b7562b1662ab7,
        0x62a58629fa6299c6293f628e16288462828627cc6277062714626b96265e6260,
        0x3625a96254e624f56249b62442623e96239162338622e06228962231621da621,
        0x836212d620d7620816202b61fd561f8061f2c61ed761e8361e2f61ddb61d8761,
        0xd3461ce161c8f61c3c61bea61b9861b4661af561aa461a5361a03619b2619626,
        0x1912618c36187361824617d56178761738616ea6169c6164e61601615b461567,
        0x6151a614ce6148161435613ea6139e6135361307612bd6127261227611dd6119,
        0x36114961100610b66106d6102460fdc60f9360f4b60f0360ebb60e7360e2c60d,
        0xe460d9d60d5760d1060cca60c8360c3d60bf760bb260b6c60b2760ae260a9d60,
        0xa5960a14609d06098c6094860904608c16087d6083a607f7607b560772607306,
        0x06ee606ac6066a60628605e7605a56056460523604e3604a26046260421603e1,
        0x603a26036260322602e3602a46026560226601e7601a96016b6012c600ee600b,
        0x160073600365fff85ffbb5ff7e5ff415ff055fec85fe8c5fe505fe145fdd85fd,
        0x9c5fd605fd255fcea5fcaf5fc745fc395fbfe5fbc45fb8a5fb505fb165fadc5f,
        0xaa25fa695fa2f5f9f65f9bd5f9845f94b5f9125f8da5f8a25f8695f8315f7f95,
        0xf7c25f78a5f7535f71b5f6e45f6ad5f6765f63f5f6095f5d25f59c5f5665f530,
        0x5f4fa5f4c45f48e5f4595f4235f3ee5f3b95f3845f34f5f31a5f2e65f2b15f27,
        0xd5f2495f2155f1e15f1ad5f17a5f1465f1135f0e05f0ac5f0795f0475f0145ef,
        0xe15efaf5ef7d5ef4a5ef185eee65eeb45ee835ee515ee205edee5edbd5ed8c5e,
        0xd5b5ed2a5ecfa5ecc95ec995ec685ec385ec085ebd85eba85eb785eb495eb195,
        0xeaea5eabb5ea8b5ea5c5ea2e5e9ff5e9d05e9a25e9735e9455e9175e8e95e8bb,
        0x5e88d5e85f5e8315e8045e7d65e7a95e77c5e74f5e7225e6f55e6c95e69c5e66,
        0xf5e6435e6175e5eb5e5bf5e5935e5675e53b5e5105e4e45e4b95e48d5e4625e4,
        0x375e40c5e3e15e3b75e38c5e3625e3375e30d5e2e35e2b95e28f5e2655e23b5e,
        0x2115e1e85e1be5e1955e16c5e1435e11a5e0f15e0c85e09f5e0775e04e5e0265,
        0xdffd5dfd55dfad5df855df5d5df365df0e5dee65debf5de975de705de495de22,
        0x5ddfb5ddd45ddad5dd875dd605dd3a5dd135dced5dcc75dca15dc7b5dc555dc2,
        0xf5dc095dbe45dbbe5db995db745db4e5db295db045dadf5daba5da965da715da,
        0x4d5da285da045d9e05d9bb5d9975d9735d9505d92c5d9085d8e55d8c15d89e5d,
        0x87a5d8575d8345d8115d7ee5d7cb5d7a95d7865d7645d7415d71f5d6fc5d6da5,
        0xd6b85d6965d6745d6525d6315d60f5d5ee5d5cc5d5ab5d58a5d5685d5475d526,
        0x5d5055d4e55d4c45d4a35d4835d4625d4425d4225d4025d3e15d3c15d3a25d38,
        0x25d3625d3425d3235d3035d2e45d2c55d2a55d2865d2675d2485d22a5d20b5d1,
        0xec5d1ce5d1af5d1915d1725d1545d1365d1185d0fa5d0dc5d0be5d0a15d0835d,
        0x0655d0485d02b5d00d5cff05cfd35cfb65cf995cf7c5cf5f5cf435cf265cf0a5,
        0xceed5ced15ceb55ce985ce7c5ce605ce445ce295ce0d5cdf15cdd65cdba5cd9f,
        0x5cd835cd685cd4d5cd325cd175ccfc5cce15ccc75ccac5cc915cc775cc5c5cc4,
        0x25cc285cc0e5cbf45cbda5cbc05cba65cb8c5cb735cb595cb405cb265cb0d5ca,
        0xf45cadb5cac25caa95ca905ca775ca5e5ca455ca2d5ca145c9fc5c9e45c9cb5c,
        0x9b35c99b5c9835c96b5c9535c93c5c9245c90c5c8f55c8de5c8c65c8af5c8985,
        0xc8815c86a5c8535c83c5c8255c80f5c7f85c7e15c7cb5c7b55c79e5c7885c772,
        0x5c75c5c7465c7305c71a5c7055c6ef5c6da5c6c45c6af5c6995c6845c66f5c65,
        0xa5c6455c6305c61b5c6075c5f25c5dd5c5c95c5b45c5a05c58c5c5785c5645c5,
        0x505c53c5c5285c5145c5015c4ed5c4d95c4c65c4b35c49f5c48c5c4795c4665c,
        0x4535c4405c42d5c41b5c4085c3f65c3e35c3d15c3be5c3ac5c39a5c3885c3765,
        0xc3645c3525c3415c32f5c31d5c30c5c2fa5c2e95c2d85c2c75c2b65c2a55c294,
        0x5c2835c2725c2615c2515c2405c2305c2205c20f5c1ff5c1ef5c1df5c1cf5c1b,
        0xf5c1af5c1a05c1905c1815c1715c1625c1525c1435c1345c1255c1165c1075c0,
        0xf85c0ea5c0db5c0cc5c0be5c0b05c0a15c0935c0855c0775c0695c05b5c04d5c,
        0x03f5c0325c0245c0175c0095bffc5bfef5bfe25bfd45bfc85bfbb5bfae5bfa15,
        0xbf945bf885bf7b5bf6f5bf635bf565bf4a5bf3e5bf325bf265bf1a5bf0f5bf03,
        0x5bef75beec5bee05bed55beca5bebf5beb45bea95be9e5be935be885be7e5be7,
        0x35be685be5e5be545be4a5be3f5be355be2b5be215be185be0e5be045bdfb5bd,
        0xf15bde85bddf5bdd55bdcc5bdc35bdba5bdb15bda95bda05bd975bd8f5bd865b,
        0xd7e5bd765bd6e5bd665bd5e5bd565bd4e5bd465bd3e5bd375bd2f5bd285bd215,
        0xbd195bd125bd0b5bd045bcfe5bcf75bcf05bce95bce35bcdd5bcd65bcd05bcca,
        0x5bcc45bcbe5bcb85bcb25bcac5bca75bca15bc9c5bc975bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc745bc6f5bc6b5bc665bc625bc5e5bc595bc555bc515bc4e5bc,
        0x4a5bc465bc425bc3f5bc3c5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6d3fc6d3ee6d3d16d3a56d36c6d3256d2d06d26e6d2006d1846d0fd6d06a6cfc,
        0xd6cf256ce736cdb76ccf36cc266cb526ca756c9936c8aa6c7bc6c6c86c5cf6c4,
        0xd26c3d06c2cc6c1c46c0b86bfab6be9c6bd8b6bc786bb646ba4e6b9386b8216b,
        0x70a6b5f36b4db6b3c46b2ad6b1976b0816af6b6ae566ad426ac306ab1e6aa0d6,
        0xa8fd6a7ef6a6e16a5d56a4cb6a3c26a2ba6a1b46a0af69fac69eaa69daa69cac,
        0x69baf69ab3699b9698c1697cb696d6695e2694f16940069312692256913a6905,
        0x068f6868e8168d9c68cb868bd668af668a176893a6885e68783686aa685d3684,
        0xfd684286835568283681b3680e36801667f4a67e7f67db567ced67c2667b6067,
        0xa9c679d8679176785667796676d86761b6755f674a5673eb673336727c671c66,
        0x71116705d66faa66ef866e4866d9866cea66c3c66b9066ae466a3a66991668e8,
        0x668416679a666f566650665ac6650a66468663c76632766288661ea6614c660b,
        0x06601465f7965edf65e4665dae65d1665c7f65bea65b5465ac065a2c6599a659,
        0x0865876657e665756656c765638655ab6551e65492654066537b652f16526765,
        0x1de65156650cf6504864fc264f3c64eb764e3364daf64d2c64caa64c2864ba66,
        0x4b2664aa664a26649a764929648ab6482e647b164735646ba6463f645c46454b,
        0x644d164458643e064368642f16427a642046418e64119640a46403063fbc63f4,
        0x963ed663e6463df263d8163d1063c9f63c2f63bc063b5163ae263a7463a06639,
        0x996392c638c063854637e86377d63712636a86363e635d56356b635036349a63,
        0x433633cb63364632fd6329763231631cc63166631026309d6303962fd562f726,
        0x2f0f62ead62e4a62de962d8762d2662cc562c6562c0562ba562b4562ae662a88,
        0x62a29629cb6296d62910628b362856627fa6279d62742626e66268b62630625d,
        0x66257b62521624c86246f62416623bd623646230c622b46225d62206621af621,
        0x5862102620ac620566200061fab61f5661f0161ead61e5961e0561db161d5e61,
        0xd0b61cb861c6561c1361bc161b6f61b1e61acc61a7c61a2b619da6198a6193a6,
        0x18ea6189b6184c617fd617ae6175f61711616c36167561628615da6158d61540,
        0x614f4614a76145b6140f613c4613786132d612e2612976124d61202611b86116,
        0xe61125610db61092610496100060fb760f6f60f2760edf60e9760e4f60e0860d,
        0xc160d7a60d3360ced60ca660c6060c1a60bd560b8f60b4a60b0560ac060a7b60,
        0xa36609f2609ae6096a60926608e26089f6085c60819607d660793607516070f6,
        0x06cd6068b6064960607605c6605856054460503604c2604826044260401603c1,
        0x603826034260303602c3602846024560207601c86018a6014c6010d600d06009,
        0x260054600175ffda5ff9d5ff605ff235fee65feaa5fe6e5fe325fdf65fdba5fd,
        0x7e5fd435fd075fccc5fc915fc565fc1c5fbe15fba75fb6d5fb335faf95fabf5f,
        0xa855fa4c5fa125f9d95f9a05f9675f92f5f8f65f8be5f8855f84d5f8155f7de5,
        0xf7a65f76e5f7375f7005f6c85f6915f65b5f6245f5ed5f5b75f5815f54b5f515,
        0x5f4df5f4a95f4735f43e5f4095f3d35f39e5f36a5f3355f3005f2cc5f2975f26,
        0x35f22f5f1fb5f1c75f1935f1605f12c5f0f95f0c65f0935f0605f02d5effb5ef,
        0xc85ef965ef635ef315eeff5eecd5ee9c5ee6a5ee385ee075edd65eda55ed745e,
        0xd435ed125ece15ecb15ec805ec505ec205ebf05ebc05eb905eb605eb315eb025,
        0xead25eaa35ea745ea455ea165e9e75e9b95e98a5e95c5e92e5e9005e8d25e8a4,
        0x5e8765e8485e81b5e7ed5e7c05e7935e7655e7385e70c5e6df5e6b25e6865e65,
        0x95e62d5e6015e5d55e5a95e57d5e5515e5255e4fa5e4ce5e4a35e4785e44d5e4,
        0x225e3f75e3cc5e3a15e3775e34c5e3225e2f85e2ce5e2a45e27a5e2505e2265e,
        0x1fd5e1d35e1aa5e1805e1575e12e5e1055e0dc5e0b45e08b5e0625e03a5e0125,
        0xdfe95dfc15df995df715df495df225defa5ded35deab5de845de5d5de355de0e,
        0x5dde75ddc15dd9a5dd735dd4d5dd265dd005dcda5dcb45dc8e5dc685dc425dc1,
        0xc5dbf65dbd15dbab5db865db615db3c5db175daf25dacd5daa85da835da5f5da,
        0x3a5da165d9f25d9ce5d9a95d9855d9625d93e5d91a5d8f65d8d35d8af5d88c5d,
        0x8695d8465d8235d8005d7dd5d7ba5d7975d7755d7525d7305d70e5d6eb5d6c95,
        0xd6a75d6855d6635d6425d6205d5fe5d5dd5d5bb5d59a5d5795d5585d5375d516,
        0x5d4f55d4d45d4b45d4935d4735d4525d4325d4125d3f15d3d15d3b15d3925d37,
        0x25d3525d3335d3135d2f45d2d45d2b55d2965d2775d2585d2395d21a5d1fb5d1,
        0xdd5d1be5d1a05d1815d1635d1455d1275d1095d0eb5d0cd5d0af5d0925d0745d,
        0x0575d0395d01c5cfff5cfe25cfc45cfa75cf8b5cf6e5cf515cf345cf185cefb5,
        0xcedf5cec35cea75ce8a5ce6e5ce525ce375ce1b5cdff5cde35cdc85cdac5cd91,
        0x5cd765cd5b5cd405cd245cd0a5ccef5ccd45ccb95cc9f5cc845cc6a5cc4f5cc3,
        0x55cc1b5cc015cbe75cbcd5cbb35cb995cb805cb665cb4c5cb335cb1a5cb005ca,
        0xe75cace5cab55ca9c5ca835ca6a5ca525ca395ca215ca085c9f05c9d85c9bf5c,
        0x9a75c98f5c9775c95f5c9485c9305c9185c9015c8e95c8d25c8bb5c8a35c88c5,
        0xc8755c85e5c8475c8315c81a5c8035c7ed5c7d65c7c05c7a95c7935c77d5c767,
        0x5c7515c73b5c7255c7105c6fa5c6e45c6cf5c6b95c6a45c68f5c67a5c6655c65,
        0x05c63b5c6265c6115c5fc5c5e85c5d35c5bf5c5aa5c5965c5825c56e5c55a5c5,
        0x465c5325c51e5c50a5c4f75c4e35c4d05c4bc5c4a95c4965c4835c4705c45d5c,
        0x44a5c4375c4245c4115c3ff5c3ec5c3da5c3c85c3b55c3a35c3915c37f5c36d5,
        0xc35b5c3495c3385c3265c3155c3035c2f25c2e15c2cf5c2be5c2ad5c29c5c28b,
        0x5c27b5c26a5c2595c2495c2385c2285c2175c2075c1f75c1e75c1d75c1c75c1b,
        0x75c1a85c1985c1885c1795c1695c15a5c14b5c13c5c12d5c11e5c10f5c1005c0,
        0xf15c0e25c0d45c0c55c0b75c0a85c09a5c08c5c07e5c0705c0625c0545c0465c,
        0x0395c02b5c01d5c0105c0035bff55bfe85bfdb5bfce5bfc15bfb45bfa75bf9b5,
        0xbf8e5bf825bf755bf695bf5c5bf505bf445bf385bf2c5bf205bf145bf095befd,
        0x5bef25bee65bedb5becf5bec45beb95beae5bea35be985be8e5be835be785be6,
        0xe5be635be595be4f5be445be3a5be305be265be1d5be135be095be005bdf65bd,
        0xed5bde35bdda5bdd15bdc85bdbf5bdb65bdad5bda45bd9c5bd935bd8b5bd825b,
        0xd7a5bd725bd6a5bd625bd5a5bd525bd4a5bd425bd3b5bd335bd2c5bd245bd1d5,
        0xbd165bd0f5bd085bd015bcfa5bcf35bced5bce65bce05bcd95bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bcaa5bca45bc9f5bc995bc945bc8f5bc8a5bc855bc8,
        0x05bc7b5bc765bc715bc6d5bc685bc645bc605bc5b5bc575bc535bc4f5bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 149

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
        checkHeight grid (reachTick 79 149) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 149 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 149 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 149 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P149
