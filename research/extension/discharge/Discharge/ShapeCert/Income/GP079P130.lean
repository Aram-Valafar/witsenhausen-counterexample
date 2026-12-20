import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P130

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000687ff687fb687f4687ea687de687cf687be687aa687936877a6875e6873,
        0xf6871e686fb686d4686ac686816865468624685f2685be685876854e68513684,
        0xd6684976845568412683cc683856833c682f1682a36825568204681b26815e68,
        0x108680b16805867ffd67fa167f4467ee567e8567e2467dc167d5d67cf867c926,
        0x7c2b67bc267b5967aee67a8267a16679a86793a678cb6785b677ea6777967706,
        0x6769367620675ab67537674c16744b673d56735e672e66726e671f66717d6710,
        0x46708b6701166f9766f1d66ea266e2766dac66d3166cb566c3966bbd66b4166a,
        0xc566a49669cd66950668d466857667db6675e666e266665665e96656c664f066,
        0x473663f76637a662fe66282662066618a6610e660926601765f9c65f2065ea56,
        0x5e2a65daf65d3565cba65c4065bc665b4c65ad265a59659e065967658ee65875,
        0x657fd657856570d656956561e655a765530654ba65443653cd65357652e26526,
        0xc651f7651836510e6509a6502664fb364f3f64ecc64e5964de764d7564d0364c,
        0x9164c2064baf64b3e64ace64a5e649ee6497e6490f648a064831647c36475564,
        0x6e76467a6460d645a064533644c76445b643f06438464319642af64244641da6,
        0x4170641076409e6403563fcc63f6463efc63e9463e2d63dc563d5f63cf863c92,
        0x63c2c63bc663b6163afc63a9763a33639ce6396b63907638a463841637de6377,
        0xb63719636b763656635f56359363533634d26347263412633b363353632f4632,
        0x9563237631d96317b6311d630bf630626300562fa962f4d62ef062e9562e3962,
        0xdde62d8362d2862ccd62c7362c1962bc062b6662b0d62ab462a5b62a03629ab6,
        0x2953628fb628a46284c627f56279f62748626f26269c62647625f16259c62547,
        0x624f26249e62449623f5623a26234e622fb622a86225562202621b06215e6210,
        0xc620ba620696201761fc661f7661f2561ed561e8561e3561de561d9661d4661c,
        0xf761ca861c5a61c0c61bbd61b6f61b2261ad461a8761a3a619ed619a06195461,
        0x908618bc6187061824617d96178d61742616f8616ad6166361618615ce615856,
        0x153b614f2614a86145f61416613ce613856133d612f5612ad612666121e611d7,
        0x611906114961102610bb610756102f60fe960fa360f5e60f1860ed360e8e60e4,
        0x960e0460dc060d7b60d3760cf360caf60c6c60c2860be560ba260b5f60b1c60a,
        0xd960a9760a5560a13609d16098f6094d6090c608cb6088a6084960808607c760,
        0x7876074760707606c7606876064760608605c9605896054a6050c604cd6048f6,
        0x045060412603d460396603586031b602de602a06026360226601e9601ad60170,
        0x60134600f8600bc6008060044600095ffcd5ff925ff575ff1c5fee15fea65fe6,
        0xc5fe315fdf75fdbd5fd835fd495fd105fcd65fc9d5fc635fc2a5fbf15fbb85fb,
        0x805fb475fb0f5fad65fa9e5fa665fa2e5f9f75f9bf5f9885f9505f9195f8e25f,
        0x8ab5f8745f83e5f8075f7d15f79b5f7645f72e5f6f95f6c35f68d5f6585f6225,
        0xf5ed5f5b85f5835f54e5f51a5f4e55f4b15f47c5f4485f4145f3e05f3ac5f379,
        0x5f3455f3125f2de5f2ab5f2785f2455f2125f1e05f1ad5f17b5f1485f1165f0e,
        0x45f0b25f0805f04f5f01d5efec5efba5ef895ef585ef275eef65eec55ee955ee,
        0x645ee345ee035edd35eda35ed735ed435ed145ece45ecb45ec855ec565ec275e,
        0xbf85ebc95eb9a5eb6b5eb3d5eb0e5eae05eab15ea835ea555ea275e9fa5e9cc5,
        0xe99e5e9715e9435e9165e8e95e8bc5e88f5e8625e8365e8095e7dc5e7b05e784,
        0x5e7585e72c5e7005e6d45e6a85e67c5e6515e6255e5fa5e5cf5e5a45e5795e54,
        0xe5e5235e4f85e4ce5e4a35e4795e44f5e4245e3fa5e3d05e3a65e37d5e3535e3,
        0x295e3005e2d75e2ad5e2845e25b5e2325e2095e1e05e1b85e18f5e1675e13e5e,
        0x1165e0ee5e0c65e09e5e0765e04e5e0275dfff5dfd75dfb05df895df625df3a5,
        0xdf135deed5dec65de9f5de785de525de2b5de055dddf5ddb95dd935dd6d5dd47,
        0x5dd215dcfc5dcd65dcb15dc8b5dc665dc415dc1c5dbf75dbd25dbad5db885db6,
        0x35db3f5db1a5daf65dad25daae5da8a5da665da425da1e5d9fa5d9d75d9b35d9,
        0x905d96c5d9495d9265d9035d8e05d8bd5d89a5d8775d8555d8325d8105d7ed5d,
        0x7cb5d7a95d7875d7655d7435d7215d6ff5d6de5d6bc5d69b5d6795d6585d6375,
        0xd6165d5f55d5d45d5b35d5925d5715d5515d5305d5105d4f05d4cf5d4af5d48f,
        0x5d46f5d44f5d42f5d4105d3f05d3d05d3b15d3925d3725d3535d3345d3155d2f,
        0x65d2d75d2b85d29a5d27b5d25c5d23e5d2205d2015d1e35d1c55d1a75d1895d1,
        0x6b5d14d5d1305d1125d0f55d0d75d0ba5d09d5d07f5d0625d0455d0285d00b5c,
        0xfef5cfd25cfb55cf995cf7c5cf605cf445cf285cf0b5ceef5ced35ceb85ce9c5,
        0xce805ce645ce495ce2e5ce125cdf75cddc5cdc15cda55cd8b5cd705cd555cd3a,
        0x5cd1f5cd055ccea5ccd05ccb65cc9b5cc815cc675cc4d5cc335cc1a5cc005cbe,
        0x65cbcd5cbb35cb9a5cb805cb675cb4e5cb355cb1c5cb035caea5cad15cab85ca,
        0xa05ca875ca6f5ca565ca3e5ca265ca0e5c9f65c9de5c9c65c9ae5c9965c97f5c,
        0x9675c9505c9385c9215c9095c8f25c8db5c8c45c8ad5c8965c8805c8695c8525,
        0xc83c5c8255c80f5c7f85c7e25c7cc5c7b65c7a05c78a5c7745c75f5c7495c733,
        0x5c71e5c7085c6f35c6de5c6c85c6b35c69e5c6895c6745c6605c64b5c6365c62,
        0x25c60d5c5f95c5e45c5d05c5bc5c5a85c5945c5805c56c5c5585c5455c5315c5,
        0x1d5c50a5c4f65c4e35c4d05c4bd5c4aa5c4975c4845c4715c45e5c44b5c4395c,
        0x4265c4145c4025c3ef5c3dd5c3cb5c3b95c3a75c3955c3835c3715c3605c34e5,
        0xc33d5c32b5c31a5c3095c2f75c2e65c2d55c2c45c2b35c2a35c2925c2815c271,
        0x5c2605c2505c2405c22f5c21f5c20f5c1ff5c1ef5c1df5c1d05c1c05c1b05c1a,
        0x15c1915c1825c1735c1635c1545c1455c1365c1275c1195c10a5c0fb5c0ed5c0,
        0xde5c0d05c0c15c0b35c0a55c0975c0895c07b5c06d5c05f5c0525c0445c0375c,
        0x0295c01c5c00f5c0015bff45bfe75bfda5bfcd5bfc05bfb45bfa75bf9b5bf8e5,
        0xbf825bf755bf695bf5d5bf515bf455bf395bf2d5bf215bf165bf0a5beff5bef3,
        0x5bee85bedd5bed15bec65bebb5beb05bea65be9b5be905be865be7b5be715be6,
        0x65be5c5be525be485be3e5be345be2a5be205be165be0d5be035bdfa5bdf15bd,
        0xe75bdde5bdd55bdcc5bdc35bdba5bdb15bda95bda05bd985bd8f5bd875bd7f5b,
        0xd765bd6e5bd665bd5e5bd565bd4f5bd475bd405bd385bd315bd295bd225bd1b5,
        0xbd145bd0d5bd065bcff5bcf85bcf25bceb5bce55bcde5bcd85bcd25bccc5bcc6,
        0x5bcc05bcba5bcb45bcaf5bca95bca35bc9e5bc995bc945bc8e5bc895bc845bc7,
        0xf5bc7b5bc765bc715bc6d5bc685bc645bc605bc5c5bc585bc545bc505bc4c5bc,
        0x485bc455bc415bc3e5bc3a5bc375bc345bc315bc2e5bc2b5bc285bc255bc235b,
        0xc205bc1e5bc1c5bc195bc175bc155bc135bc115bc105bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x687ff687fd687f7687ef687e4687d7687c7687b46879e687866876c6874e6872,
        0xf6870c686e7686c0686966866a6863c6860b685d8685a26856b68531684f5684,
        0xb66847668434683ef683a96836068316682ca6827c6822c681db681876813368,
        0x0dc680846802a67fcf67f7367f1567eb567e5567df367d8f67d2b67cc567c5e6,
        0x7bf667b8d67b2367ab867a4c679df67971679026789367822677b16773f676cd,
        0x67659675e567571674fc67486674106739967322672aa67232671ba67141670c,
        0x76704e66fd466f5a66edf66e6466de966d6e66cf366c7766bfb66b7f66b0366a,
        0x8766a0b6698e6691266895668196679c66720666a366627665aa6652e664b166,
        0x435663b86633c662c066244661c86614c660d06605565fd965f5e65ee365e676,
        0x5ded65d7265cf765c7d65c0365b8965b0f65a9665a1c659a36592a658b265839,
        0x657c165749656d16565a655e26556b654f56547e65408653926531c652a76523,
        0x2651bd65148650d46506064fec64f7964f0564e9364e2064dae64d3c64cca64c,
        0x5864be764b7664b0664a9664a26649b664947648d764869647fa6478c6471e64,
        0x6b164643645d66456a644fd6449164425643ba6434f642e4642796420f641a56,
        0x413b640d2640696400063f9863f3063ec863e6063df963d9263d2b63cc563c5f,
        0x63bf963b9463b2e63ac963a6563a016399c63939638d5638726380f637ad6374,
        0xa636e86368763625635c46356363502634a263442633e26338363324632c5632,
        0x6663208631aa6314c630ee630916303462fd762f7b62f1e62ec262e6762e0b62,
        0xdb062d5562cfb62ca062c4662bec62b9362b3962ae062a8862a2f629d76297f6,
        0x2927628cf6287862821627ca627746271d626c7626716261c625c6625716251c,
        0x624c8624736241f623cb6237862324622d16227e6222b621d96218762135620e,
        0x3620916204061fef61f9e61f4d61efd61ead61e5d61e0d61dbd61d6e61d1f61c,
        0xd061c8161c3361be461b9661b4961afb61aae61a6061a13619c76197a6192e61,
        0x8e2618966184a617fe617b3617686171d616d2616886163d615f3615a9615606,
        0x1516614cd614846143b613f2613aa6136161319612d16128961242611fa611b3,
        0x6116c61125610df61098610526100c60fc660f8060f3b60ef560eb060e6b60e2,
        0x660de260d9d60d5960d1560cd160c8d60c4a60c0660bc360b8060b3d60afb60a,
        0xb860a7660a34609f2609b06096e6092d608eb608aa6086960828607e8607a760,
        0x76760727606e7606a76066760628605e8605a96056a6052b604ec604ae6046f6,
        0x0431603f3603b5603776033a602fc602bf602826024560208601cb6018f60152,
        0x60116600da6009e60062600265ffeb5ffb05ff745ff395fefe5fec45fe895fe4,
        0xf5fe145fdda5fda05fd665fd2c5fcf35fcb95fc805fc475fc0e5fbd55fb9c5fb,
        0x635fb2b5faf35faba5fa825fa4a5fa125f9db5f9a35f96c5f9355f8fe5f8c75f,
        0x8905f8595f8225f7ec5f7b65f77f5f7495f7135f6de5f6a85f6725f63d5f6085,
        0xf5d35f59e5f5695f5345f4ff5f4cb5f4975f4625f42e5f3fa5f3c65f3935f35f,
        0x5f32b5f2f85f2c55f2925f25f5f22c5f1f95f1c65f1945f1625f12f5f0fd5f0c,
        0xb5f0995f0675f0365f0045efd35efa25ef705ef3f5ef0e5eede5eead5ee7c5ee,
        0x4c5ee1b5edeb5edbb5ed8b5ed5b5ed2b5ecfc5eccc5ec9d5ec6d5ec3e5ec0f5e,
        0xbe05ebb15eb825eb545eb255eaf75eac95ea9a5ea6c5ea3e5ea105e9e35e9b55,
        0xe9885e95a5e92d5e9005e8d35e8a65e8795e84c5e81f5e7f35e7c65e79a5e76e,
        0x5e7425e7165e6ea5e6be5e6925e6675e63b5e6105e5e45e5b95e58e5e5635e53,
        0x85e50e5e4e35e4b85e48e5e4645e4395e40f5e3e55e3bb5e3915e3685e33e5e3,
        0x155e2eb5e2c25e2995e2705e2465e21e5e1f55e1cc5e1a35e17b5e1525e12a5e,
        0x1025e0da5e0b25e08a5e0625e03a5e0135dfeb5dfc45df9c5df755df4e5df275,
        0xdf005ded95deb25de8c5de655de3f5de185ddf25ddcc5dda65dd805dd5a5dd34,
        0x5dd0e5dce95dcc35dc9e5dc785dc535dc2e5dc095dbe45dbbf5db9a5db765db5,
        0x15db2d5db085dae45dac05da9c5da785da545da305da0c5d9e85d9c55d9a15d9,
        0x7e5d95b5d9375d9145d8f15d8ce5d8ab5d8895d8665d8435d8215d7ff5d7dc5d,
        0x7ba5d7985d7765d7545d7325d7105d6ef5d6cd5d6ab5d68a5d6695d6475d6265,
        0xd6055d5e45d5c35d5a25d5825d5615d5415d5205d5005d4df5d4bf5d49f5d47f,
        0x5d45f5d43f5d4205d4005d3e05d3c15d3a15d3825d3635d3445d3245d3055d2e,
        0x75d2c85d2a95d28a5d26c5d24d5d22f5d2105d1f25d1d45d1b65d1985d17a5d1,
        0x5c5d13f5d1215d1035d0e65d0c85d0ab5d08e5d0715d0545d0375d01a5cffd5c,
        0xfe05cfc45cfa75cf8b5cf6e5cf525cf365cf195cefd5cee15cec65ceaa5ce8e5,
        0xce725ce575ce3b5ce205ce045cde95cdce5cdb35cd985cd7d5cd625cd475cd2d,
        0x5cd125ccf85ccdd5ccc35cca95cc8e5cc745cc5a5cc405cc265cc0d5cbf35cbd,
        0x95cbc05cba65cb8d5cb745cb5a5cb415cb285cb0f5caf65cade5cac55caac5ca,
        0x945ca7b5ca635ca4a5ca325ca1a5ca025c9ea5c9d25c9ba5c9a25c98a5c9735c,
        0x95b5c9445c92c5c9155c8fe5c8e75c8d05c8b95c8a25c88b5c8745c85e5c8475,
        0xc8305c81a5c8045c7ed5c7d75c7c15c7ab5c7955c77f5c7695c7545c73e5c728,
        0x5c7135c6fe5c6e85c6d35c6be5c6a95c6945c67f5c66a5c6555c6415c62c5c61,
        0x75c6035c5ef5c5da5c5c65c5b25c59e5c58a5c5765c5625c54e5c53b5c5275c5,
        0x145c5005c4ed5c4da5c4c65c4b35c4a05c48d5c47a5c4685c4555c4425c4305c,
        0x41d5c40b5c3f85c3e65c3d45c3c25c3b05c39e5c38c5c37a5c3695c3575c3455,
        0xc3345c3235c3115c3005c2ef5c2de5c2cd5c2bc5c2ab5c29a5c28a5c2795c269,
        0x5c2585c2485c2375c2275c2175c2075c1f75c1e75c1d75c1c85c1b85c1a95c19,
        0x95c18a5c17a5c16b5c15c5c14d5c13e5c12f5c1205c1115c1035c0f45c0e55c0,
        0xd75c0c95c0ba5c0ac5c09e5c0905c0825c0745c0665c0595c04b5c03d5c0305c,
        0x0225c0155c0085bffb5bfee5bfe15bfd45bfc75bfba5bfad5bfa15bf945bf885,
        0xbf7c5bf6f5bf635bf575bf4b5bf3f5bf335bf275bf1c5bf105bf045bef95beee,
        0x5bee25bed75becc5bec15beb65beab5bea05be955be8b5be805be765be6b5be6,
        0x15be575be4d5be435be395be2f5be255be1b5be125be085bdff5bdf55bdec5bd,
        0xe35bdd95bdd05bdc75bdbf5bdb65bdad5bda45bd9c5bd935bd8b5bd835bd7a5b,
        0xd725bd6a5bd625bd5a5bd535bd4b5bd435bd3c5bd345bd2d5bd265bd1e5bd175,
        0xbd105bd095bd035bcfc5bcf55bcef5bce85bce25bcdb5bcd55bccf5bcc95bcc3,
        0x5bcbd5bcb75bcb15bcac5bca65bca15bc9b5bc965bc915bc8c5bc875bc825bc7,
        0xd5bc785bc745bc6f5bc6b5bc665bc625bc5e5bc5a5bc565bc525bc4e5bc4a5bc,
        0x465bc435bc3f5bc3c5bc395bc355bc325bc2f5bc2c5bc2a5bc275bc245bc225b,
        0xc1f5bc1d5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 130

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
        checkHeight grid (reachTick 79 130) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 130 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 130 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 130 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 130 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 130 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P130
