import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P151

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006dbf76dbdd6dbb16db746db276daca6da5b6d9df6d9536d8b96d8116d75,
        0xd6d69c6d5d06d4f86d4176d32d6d23a6d13f6d03c6cf346ce256cd116cbf76ca,
        0xda6c9b96c8946c76c6c6426c5166c3e86c2b96c1896c0586bf266bdf56bcc46b,
        0xb926ba616b9316b8016b6d26b5a46b4786b34c6b2226b0fa6afd26aead6ad886,
        0xac666ab466aa276a90a6a7ef6a6d66a5be6a4a96a3956a2846a1746a06669f5b,
        0x69e5169d4969c4369b3f69a3d6993c6983e69742696476954f69458693636927,
        0x06917f6908f68fa168eb668dcb68ce368bfc68b1768a34689526887268794686,
        0xb7685dc685026842a683546827f681ab680d96800967f3a67e6c67da067cd567,
        0xc0c67b4367a7d679b8678f3678316776f676af675f06753367476673bb673016,
        0x724967191670db6702566f7166ebe66e0c66d5c66cac66bfd66b5066aa3669f8,
        0x6694d668a4667fc66754666ae6660866564664c06641e6637c662db6623c6619,
        0xd660ff6606265fc565f2a65e8f65df665d5d65cc565c2e65b9765b0165a6d659,
        0xd965945658b365821657906570065671655e265554654c76543a653ae6532365,
        0x2996520f65186650fe6507664fef64f6864ee364e5d64dd964d5564cd264c4f6,
        0x4bcd64b4c64acb64a4b649cb6494c648ce64850647d364756646da6465e645e3,
        0x64569644ef64475643fd643846430c642956421e641a864132640bd6404863fd,
        0x463f6063eed63e7a63e0863d9663d2563cb463c4463bd463b6463af563a8663a,
        0x18639ab6393d638d163864637f86378d63722636b76364d635e3635796351063,
        0x4a863440633d86337063309632a36323c631d7631716310c630a76304362fdf6,
        0x2f7c62f1862eb562e5362df162d8f62d2e62ccd62c6c62c0c62bac62b4c62aed,
        0x62a8e62a2f629d16297362915628b86285b627fe627a262746626ea6268f6263,
        0x4625d96257f62524624cb6247162418623bf623666230e622b66225e62207621,
        0xb06215962102620ac620566200161fab61f5661f0161ead61e5861e0461db061,
        0xd5d61d0a61cb761c6461c1261bc061b6e61b1c61acb61a7a61a29619d8619886,
        0x1938618e86189861849617fa617ab6175c6170e616c06167261624615d761589,
        0x6153d614f0614a3614576140b613bf6137461328612dd6129261248611fd611b,
        0x3611696111f610d66108c6104360ffa60fb260f6960f2160ed960e9160e4960e,
        0x0260dbb60d7460d2d60ce660ca060c5a60c1460bce60b8860b4360afe60ab960,
        0xa7460a2f609eb609a7609626091f608db608986085460811607ce6078c607496,
        0x0707606c56068360641605ff605be6057d6053c604fb604ba6047960439603f9,
        0x603b96037960339602fa602bb6027c6023d601fe601bf601816014360104600c,
        0x6600896004b6000e5ffd05ff935ff565ff1a5fedd5fea05fe645fe285fdec5fd,
        0xb05fd755fd395fcfe5fcc35fc885fc4d5fc125fbd75fb9d5fb635fb295faef5f,
        0xab55fa7b5fa425fa085f9cf5f9965f95d5f9255f8ec5f8b35f87b5f8435f80b5,
        0xf7d35f79b5f7645f72c5f6f55f6be5f6875f6505f6195f5e35f5ac5f5765f540,
        0x5f50a5f4d45f49e5f4695f4335f3fe5f3c95f3945f35f5f32a5f2f55f2c15f28,
        0xc5f2585f2245f1f05f1bc5f1895f1555f1215f0ee5f0bb5f0885f0555f0225ef,
        0xf05efbd5ef8b5ef585ef265eef45eec25ee905ee5f5ee2d5edfc5edcb5ed995e,
        0xd685ed375ed075ecd65eca55ec755ec455ec155ebe55ebb55eb855eb555eb265,
        0xeaf65eac75ea985ea695ea3a5ea0b5e9dc5e9ad5e97f5e9515e9225e8f45e8c6,
        0x5e8985e86a5e83d5e80f5e7e25e7b45e7875e75a5e72d5e7005e6d35e6a75e67,
        0xa5e64e5e6215e5f55e5c95e59d5e5715e5465e51a5e4ee5e4c35e4985e46c5e4,
        0x415e4165e3eb5e3c15e3965e36b5e3415e3175e2ec5e2c25e2985e26e5e2445e,
        0x21b5e1f15e1c85e19e5e1755e14c5e1235e0fa5e0d15e0a85e0805e0575e02f5,
        0xe0065dfde5dfb65df8e5df665df3e5df165deef5dec75dea05de785de515de2a,
        0x5de035dddc5ddb55dd8f5dd685dd415dd1b5dcf55dcce5dca85dc825dc5c5dc3,
        0x75dc115dbeb5dbc65dba05db7b5db565db305db0b5dae65dac25da9d5da785da,
        0x545da2f5da0b5d9e75d9c25d99e5d97a5d9565d9335d90f5d8eb5d8c85d8a45d,
        0x8815d85e5d83b5d8185d7f55d7d25d7af5d78c5d76a5d7475d7255d7035d6e05,
        0xd6be5d69c5d67a5d6585d6375d6155d5f35d5d25d5b15d58f5d56e5d54d5d52c,
        0x5d50b5d4ea5d4c95d4a95d4885d4685d4475d4275d4075d3e75d3c75d3a75d38,
        0x75d3675d3475d3285d3085d2e95d2ca5d2aa5d28b5d26c5d24d5d22e5d2105d1,
        0xf15d1d25d1b45d1955d1775d1595d13b5d11c5d0fe5d0e15d0c35d0a55d0875d,
        0x06a5d04c5d02f5d0125cff45cfd75cfba5cf9d5cf805cf645cf475cf2a5cf0e5,
        0xcef15ced55ceb95ce9c5ce805ce645ce485ce2c5ce115cdf55cdd95cdbe5cda2,
        0x5cd875cd6c5cd515cd365cd1b5cd005cce55ccca5ccaf5cc955cc7a5cc605cc4,
        0x65cc2b5cc115cbf75cbdd5cbc35cba95cb905cb765cb5c5cb435cb295cb105ca,
        0xf75cade5cac55caac5ca935ca7a5ca615ca485ca305ca175c9ff5c9e75c9ce5c,
        0x9b65c99e5c9865c96e5c9565c93e5c9275c90f5c8f85c8e05c8c95c8b25c89a5,
        0xc8835c86c5c8555c83e5c8285c8115c7fa5c7e45c7cd5c7b75c7a15c78a5c774,
        0x5c75e5c7485c7325c71d5c7075c6f15c6dc5c6c65c6b15c69c5c6865c6715c65,
        0xc5c6475c6325c61d5c6095c5f45c5df5c5cb5c5b65c5a25c58e5c57a5c5665c5,
        0x525c53e5c52a5c5165c5025c4ef5c4db5c4c85c4b45c4a15c48e5c47b5c4685c,
        0x4555c4425c42f5c41c5c40a5c3f75c3e55c3d25c3c05c3ae5c39c5c38a5c3785,
        0xc3665c3545c3425c3305c31f5c30d5c2fc5c2eb5c2d95c2c85c2b75c2a65c295,
        0x5c2845c2735c2635c2525c2425c2315c2215c2115c2005c1f05c1e05c1d05c1c,
        0x05c1b15c1a15c1915c1825c1725c1635c1535c1445c1355c1265c1175c1085c0,
        0xf95c0eb5c0dc5c0cd5c0bf5c0b15c0a25c0945c0865c0785c06a5c05c5c04e5c,
        0x0405c0335c0255c0175c00a5bffd5bfef5bfe25bfd55bfc85bfbb5bfae5bfa25,
        0xbf955bf885bf7c5bf705bf635bf575bf4b5bf3f5bf335bf275bf1b5bf0f5bf03,
        0x5bef85beec5bee15bed65beca5bebf5beb45bea95be9e5be935be895be7e5be7,
        0x35be695be5f5be545be4a5be405be365be2c5be225be185be0e5be055bdfb5bd,
        0xf25bde85bddf5bdd65bdcd5bdc45bdbb5bdb25bda95bda05bd985bd8f5bd875b,
        0xd7e5bd765bd6e5bd665bd5e5bd565bd4e5bd465bd3f5bd375bd305bd285bd215,
        0xbd1a5bd135bd0c5bd055bcfe5bcf75bcf05bcea5bce35bcdd5bcd65bcd05bcca,
        0x5bcc45bcbe5bcb85bcb25bcad5bca75bca15bc9c5bc975bc915bc8c5bc875bc8,
        0x25bc7d5bc795bc745bc6f5bc6b5bc665bc625bc5e5bc595bc555bc515bc4e5bc,
        0x4a5bc465bc425bc3f5bc3c5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6dbfc6dbea6dbc76db936db4d6daf86da926da1d6d9996d9066d8646d7b66d6f,
        0xc6d6356d5636d4876d3a16d2b36d1bc6d0bd6cfb76ceac6cd9a6cc836cb686ca,
        0x486c9256c7ff6c6d66c5ab6c47e6c3506c2206c0f06bfbe6be8d6bd5b6bc2a6b,
        0xaf86b9c86b8986b7686b63a6b50d6b3e16b2b66b18d6b0656af3f6ae1a6acf66,
        0xabd56aab66a9986a87c6a7616a6496a5336a41e6a30c6a1fb6a0ec69fe069ed5,
        0x69dcc69cc569bc069abd699bc698bd697bf696c4695ca694d3693dd692e9691f,
        0x7691066901868f2b68e4068d5768c6f68b8968aa5689c3688e26880268725686,
        0x496856f68496683be682e968214681426807167fa167ed267e0567d3a67c7067,
        0xba767ae067a1a6795567892677d06770f6765067591674d4674196735e672a56,
        0x71ec671356708066fcb66f1766e6566db466d0366c5466ba666af966a4d669a2,
        0x668f866850667a8667016665b665b6665126646f663cd6632b6628b661ec6614,
        0xd660b06601365f7765edc65e4265da965d1065c7965be265b4c65ab765a23659,
        0x8f658fc6586a657d965748656b8656296559b6550d65480653f465369652de65,
        0x254651ca65142650ba6503264fab64f2564ea064e1b64d9764d1364c9064c0e6,
        0x4b8c64b0b64a8b64a0b6498c6490d6488f6481164794647186469c64621645a6,
        0x6452c644b264439643c064348642d16425a641e36416d640f8640836400e63f9,
        0xa63f2763eb463e4163dcf63d5d63cec63c7c63c0b63b9c63b2d63abe63a4f639,
        0xe163974639076389a6382e637c263757636ec6368263618635ae63545634dc63,
        0x4746340c633a46333d632d66327063209631a46313f630da630756301162fad6,
        0x2f4a62ee762e8462e2262dc062d5e62cfd62c9c62c3c62bdc62b7c62b1c62abd,
        0x62a5e62a00629a262944628e6628896282c627d06277462718626bc626616260,
        0x6625ac62551624f76249e62444623eb623936233a622e26228a62233621db621,
        0x846212e620d7620816202b61fd661f8061f2c61ed761e8261e2e61dda61d8761,
        0xd3361ce061c8d61c3b61be961b9761b4561af361aa261a5161a00619b0619606,
        0x1910618c06187061821617d26178361735616e7616996164b615fd615b061563,
        0x61516614ca6147d61431613e5613996134e61303612b86126d61222611d86118,
        0xe61144610fa610b1610686101f60fd660f8d60f4560efd60eb560e6d60e2660d,
        0xde60d9760d5060d0960cc360c7d60c3760bf160bab60b6560b2060adb60a9660,
        0xa5160a0d609c96098460941608fd608b96087660833607f0607ad6076a607286,
        0x06e6606a46066260620605de6059d6055c6051b604da6049a6045960419603d9,
        0x60399603596031a602da6029b6025c6021d601de601a06016260123600e5600a,
        0x86006a6002c5ffef5ffb25ff755ff385fefb5febf5fe825fe465fe0a5fdce5fd,
        0x925fd575fd1b5fce05fca55fc6a5fc2f5fbf55fbba5fb805fb465fb0c5fad25f,
        0xa985fa5e5fa255f9ec5f9b35f97a5f9415f9085f8d05f8975f85f5f8275f7ef5,
        0xf7b75f7805f7485f7115f6da5f6a25f66c5f6355f5fe5f5c85f5915f55b5f525,
        0x5f4ef5f4b95f4835f44e5f4195f3e35f3ae5f3795f3445f3105f2db5f2a75f27,
        0x25f23e5f20a5f1d65f1a25f16f5f13b5f1085f0d55f0a15f06e5f03c5f0095ef,
        0xd65efa45ef715ef3f5ef0d5eedb5eea95ee785ee465ee155ede35edb25ed815e,
        0xd505ed1f5ecee5ecbe5ec8d5ec5d5ec2d5ebfd5ebcd5eb9d5eb6d5eb3d5eb0e5,
        0xeade5eaaf5ea805ea515ea225e9f35e9c55e9965e9685e9395e90b5e8dd5e8af,
        0x5e8815e8545e8265e7f85e7cb5e79e5e7715e7445e7175e6ea5e6bd5e6905e66,
        0x45e6385e60b5e5df5e5b35e5875e55b5e5305e5045e4d95e4ad5e4825e4575e4,
        0x2c5e4015e3d65e3ab5e3815e3565e32c5e3015e2d75e2ad5e2835e2595e2305e,
        0x2065e1dc5e1b35e18a5e1605e1375e10e5e0e55e0bd5e0945e06b5e0435e01a5,
        0xdff25dfca5dfa25df7a5df525df2a5df025dedb5deb35de8c5de655de3e5de16,
        0x5ddf05ddc95dda25dd7b5dd555dd2e5dd085dce25dcbb5dc955dc6f5dc495dc2,
        0x45dbfe5dbd85dbb35db8d5db685db435db1e5daf95dad45daaf5da8b5da665da,
        0x415da1d5d9f95d9d45d9b05d98c5d9685d9445d9215d8fd5d8d95d8b65d8935d,
        0x86f5d84c5d8295d8065d7e35d7c05d79e5d77b5d7585d7365d7145d6f15d6cf5,
        0xd6ad5d68b5d6695d6485d6265d6045d5e35d5c15d5a05d57f5d55e5d53c5d51b,
        0x5d4fb5d4da5d4b95d4985d4785d4585d4375d4175d3f75d3d75d3b75d3975d37,
        0x75d3575d3385d3185d2f95d2d95d2ba5d29b5d27c5d25d5d23e5d21f5d2005d1,
        0xe25d1c35d1a55d1865d1685d14a5d12b5d10d5d0ef5d0d25d0b45d0965d0795d,
        0x05b5d03e5d0205d0035cfe65cfc95cfac5cf8f5cf725cf555cf395cf1c5ceff5,
        0xcee35cec75ceaa5ce8e5ce725ce565ce3a5ce1f5ce035cde75cdcc5cdb05cd95,
        0x5cd795cd5e5cd435cd285cd0d5ccf25ccd75ccbd5cca25cc885cc6d5cc535cc3,
        0x85cc1e5cc045cbea5cbd05cbb65cb9c5cb835cb695cb505cb365cb1d5cb035ca,
        0xea5cad15cab85ca9f5ca865ca6d5ca555ca3c5ca245ca0b5c9f35c9da5c9c25c,
        0x9aa5c9925c97a5c9625c94a5c9335c91b5c9035c8ec5c8d55c8bd5c8a65c88f5,
        0xc8785c8615c84a5c8335c81c5c8065c7ef5c7d95c7c25c7ac5c7965c77f5c769,
        0x5c7535c73d5c7285c7125c6fc5c6e65c6d15c6bc5c6a65c6915c67c5c6675c65,
        0x25c63d5c6285c6135c5fe5c5ea5c5d55c5c15c5ac5c5985c5845c5705c55c5c5,
        0x485c5345c5205c50c5c4f85c4e55c4d15c4be5c4ab5c4975c4845c4715c45e5c,
        0x44b5c4385c4265c4135c4005c3ee5c3db5c3c95c3b75c3a55c3935c3815c36f5,
        0xc35d5c34b5c3395c3285c3165c3055c2f35c2e25c2d15c2c05c2ae5c29e5c28d,
        0x5c27c5c26b5c25a5c24a5c2395c2295c2195c2085c1f85c1e85c1d85c1c85c1b,
        0x85c1a95c1995c1895c17a5c16a5c15b5c14c5c13d5c12e5c11f5c1105c1015c0,
        0xf25c0e35c0d55c0c65c0b85c0a95c09b5c08d5c07f5c0715c0635c0555c0475c,
        0x0395c02c5c01e5c0115c0035bff65bfe95bfdc5bfcf5bfc25bfb55bfa85bf9b5,
        0xbf8f5bf825bf765bf695bf5d5bf515bf455bf395bf2d5bf215bf155bf095befe,
        0x5bef25bee75bedb5bed05bec55beba5beaf5bea45be995be8e5be835be795be6,
        0xe5be645be595be4f5be455be3b5be315be275be1d5be135be095be005bdf65bd,
        0xed5bde45bdda5bdd15bdc85bdbf5bdb65bdad5bda55bd9c5bd935bd8b5bd825b,
        0xd7a5bd725bd6a5bd625bd5a5bd525bd4a5bd425bd3b5bd335bd2c5bd255bd1d5,
        0xbd165bd0f5bd085bd015bcfa5bcf45bced5bce65bce05bcda5bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bcaa5bca45bc9f5bc995bc945bc8f5bc8a5bc855bc8,
        0x05bc7b5bc765bc715bc6d5bc685bc645bc605bc5c5bc575bc535bc505bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 151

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
        checkHeight grid (reachTick 79 151) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 151 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 151 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 151 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P151
