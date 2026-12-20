import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P121

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000663ff663fd663fa663f6663f0663e9663e0663d7663cc663bf663b2663a,
        0x366393663826636f6635c66347663316631966301662e7662cc662b066293662,
        0x75662556623466213661f0661cc661a7661816615a6613266108660de660b366,
        0x0876605a6602b65ffc65fcc65f9b65f6965f3665f0265ece65e9865e6265e2b6,
        0x5df365dba65d8065d4665d0a65cce65c9265c5465c1665bd765b9765b5765b16,
        0x65ad565a9265a4f65a0c659c8659836593e658f8658b16586a65823657db6579,
        0x265749656ff656b56566b65620655d5655896553c654f0654a36545565407653,
        0xb96536b6531c652cd6527d6522d651dd6518c6513c650eb650996504864ff664,
        0xfa464f5164eff64eac64e5964e0664db264d5f64d0b64cb764c6364c0e64bba6,
        0x4b6564b1064abc64a6764a12649bc6496764911648bc6486664810647bb64765,
        0x6470f646b9646636460d645b7645606450a644b46445e64407643b16435a6430,
        0x4642ae6425764201641ab64154640fe640a86405163ffb63fa563f4f63ef863e,
        0xa263e4c63df663da063d4a63cf463c9e63c4863bf363b9d63b4763af263a9c63,
        0xa47639f26399d63947638f26389d63849637f46379f6374a636f6636a16364d6,
        0x35f9635a563551634fd634a96345563402633ae6335b63308632b5632626320f,
        0x631bc6316963117630c4630726302062fce62f7c62f2a62ed962e8762e3662de,
        0x562d9362d4362cf262ca162c5062c0062bb062b6062b1062ac062a7062a20629,
        0xd16298262932628e36289562846627f7627a96275a6270c626be626706262362,
        0x5d5625886253a624ed624a06245362407623ba6236e62322622d66228a6223e6,
        0x21f2621a76215b62110620c56207a6203061fe561f9b61f5061f0661ebc61e72,
        0x61e2961ddf61d9661d4c61d0361cba61c7261c2961be161b9861b5061b0861ac,
        0x061a7861a31619e9619a26195b61914618cd6188761840617fa617b36176d617,
        0x27616e26169c6165761611615cc6158761542614fd614b96147461430613ec61,
        0x3a86136461320612dd612996125661213611d06118d6114a61108610c5610836,
        0x104160fff60fbd60f7b60f3a60ef860eb760e7660e3560df460db360d7360d32,
        0x60cf260cb260c7260c3260bf260bb360b7360b3460af560ab660a7760a38609f,
        0xa609bb6097d6093f60901608c360885608476080a607cc6078f6075260715606,
        0xd86069b6065f60622605e6605aa6056e60532604f6604ba6047f604436040860,
        0x3cd60392603576031c602e2602a76026d60233601f9601bf601856014b601116,
        0x00d86009f600656002c5fff35ffbb5ff825ff495ff115fed85fea05fe685fe30,
        0x5fdf85fdc15fd895fd525fd1a5fce35fcac5fc755fc3e5fc075fbd15fb9a5fb6,
        0x45fb2e5faf75fac15fa8c5fa565fa205f9eb5f9b55f9805f94b5f9165f8e15f8,
        0xac5f8775f8425f80e5f7da5f7a55f7715f73d5f7095f6d65f6a25f66e5f63b5f,
        0x6075f5d45f5a15f56e5f53b5f5095f4d65f4a35f4715f43f5f40c5f3da5f3a85,
        0xf3765f3455f3135f2e15f2b05f27f5f24d5f21c5f1eb5f1ba5f18a5f1595f128,
        0x5f0f85f0c85f0975f0675f0375f0075efd85efa85ef785ef495ef195eeea5eeb,
        0xb5ee8c5ee5d5ee2e5edff5edd15eda25ed745ed455ed175ece95ecbb5ec8d5ec,
        0x5f5ec325ec045ebd65eba95eb7c5eb4e5eb215eaf45eac75ea9b5ea6e5ea415e,
        0xa155e9e85e9bc5e9905e9645e9385e90c5e8e05e8b45e8895e85d5e8325e8075,
        0xe7db5e7b05e7855e75a5e7305e7055e6da5e6b05e6855e65b5e6315e6075e5dd,
        0x5e5b35e5895e55f5e5355e50c5e4e25e4b95e4905e4675e43d5e4145e3ec5e3c,
        0x35e39a5e3715e3495e3205e2f85e2d05e2a85e2805e2585e2305e2085e1e05e1,
        0xb95e1915e16a5e1425e11b5e0f45e0cd5e0a65e07f5e0585e0325e00b5dfe55d,
        0xfbe5df985df725df4c5df265df005deda5deb45de8e5de695de435de1e5ddf85,
        0xddd35ddae5dd895dd645dd3f5dd1a5dcf55dcd15dcac5dc885dc635dc3f5dc1b,
        0x5dbf75dbd35dbaf5db8b5db675db445db205dafc5dad95dab65da925da6f5da4,
        0xc5da295da065d9e45d9c15d99e5d97c5d9595d9375d9145d8f25d8d05d8ae5d8,
        0x8c5d86a5d8485d8275d8055d7e35d7c25d7a15d77f5d75e5d73d5d71c5d6fb5d,
        0x6da5d6b95d6995d6785d6575d6375d6175d5f65d5d65d5b65d5965d5765d5565,
        0xd5365d5165d4f75d4d75d4b85d4985d4795d45a5d43b5d41c5d3fd5d3de5d3bf,
        0x5d3a05d3815d3635d3445d3265d3085d2e95d2cb5d2ad5d28f5d2715d2535d23,
        0x55d2185d1fa5d1dd5d1bf5d1a25d1845d1675d14a5d12d5d1105d0f35d0d65d0,
        0xb95d09d5d0805d0645d0475d02b5d00f5cff25cfd65cfba5cf9e5cf825cf675c,
        0xf4b5cf2f5cf145cef85cedd5cec15cea65ce8b5ce705ce555ce3a5ce1f5ce045,
        0xcdea5cdcf5cdb45cd9a5cd7f5cd655cd4b5cd315cd175ccfd5cce35ccc95ccaf,
        0x5cc955cc7c5cc625cc495cc2f5cc165cbfd5cbe45cbcb5cbb25cb995cb805cb6,
        0x75cb4e5cb365cb1d5cb055caec5cad45cabc5caa35ca8b5ca735ca5b5ca445ca,
        0x2c5ca145c9fc5c9e55c9cd5c9b65c99f5c9875c9705c9595c9425c92b5c9145c,
        0x8fe5c8e75c8d05c8ba5c8a35c88d5c8765c8605c84a5c8345c81e5c8085c7f25,
        0xc7dc5c7c65c7b15c79b5c7865c7705c75b5c7465c7305c71b5c7065c6f15c6dc,
        0x5c6c85c6b35c69e5c68a5c6755c6615c64c5c6385c6245c6105c5fb5c5e75c5d,
        0x45c5c05c5ac5c5985c5855c5715c55e5c54a5c5375c5245c5115c4fd5c4ea5c4,
        0xd85c4c55c4b25c49f5c48d5c47a5c4685c4555c4435c4315c41e5c40c5c3fa5c,
        0x3e85c3d65c3c55c3b35c3a15c3905c37e5c36d5c35b5c34a5c3395c3285c3175,
        0xc3065c2f55c2e45c2d35c2c35c2b25c2a25c2915c2815c2715c2605c2505c240,
        0x5c2305c2205c2115c2015c1f15c1e25c1d25c1c35c1b35c1a45c1955c1865c17,
        0x75c1685c1595c14a5c13b5c12d5c11e5c10f5c1015c0f35c0e45c0d65c0c85c0,
        0xba5c0ac5c09e5c0905c0825c0755c0675c05a5c04c5c03f5c0325c0245c0175c,
        0x00a5bffd5bff05bfe45bfd75bfca5bfbe5bfb15bfa55bf985bf8c5bf805bf745,
        0xbf685bf5c5bf505bf445bf385bf2d5bf215bf165bf0a5beff5bef45bee95bede,
        0x5bed35bec85bebd5beb25bea75be9d5be925be885be7d5be735be695be5f5be5,
        0x55be4b5be415be375be2d5be245be1a5be115be075bdfe5bdf55bdeb5bde25bd,
        0xd95bdd05bdc85bdbf5bdb65bdad5bda55bd9d5bd945bd8c5bd845bd7c5bd745b,
        0xd6c5bd645bd5c5bd545bd4d5bd455bd3e5bd365bd2f5bd285bd215bd1a5bd135,
        0xbd0c5bd055bcff5bcf85bcf15bceb5bce55bcde5bcd85bcd25bccc5bcc65bcc0,
        0x5bcba5bcb55bcaf5bcaa5bca45bc9f5bc9a5bc945bc8f5bc8a5bc855bc815bc7,
        0xc5bc775bc735bc6e5bc6a5bc655bc615bc5d5bc595bc555bc515bc4d5bc4a5bc,
        0x465bc435bc3f5bc3c5bc395bc365bc325bc2f5bc2d5bc2a5bc275bc245bc225b,
        0xc1f5bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66400663fe663fc663f8663f3663ec663e4663db663d1663c5663b9663aa6639,
        0xb6638a6637966366663516633c663256630d662f4662da662be662a266284662,
        0x65662456622466201661de661b9661946616d661466611d660f3660c96609d66,
        0x070660426601465fe465fb365f8265f5065f1c65ee865eb365e7d65e4665e0f6,
        0x5dd665d9d65d6365d2865cec65cb065c7365c3565bf665bb765b7765b3765af5,
        0x65ab365a7165a2e659ea659a5659606591b658d46588e65846657ff657b66576,
        0xd65724656da6569065645655fa655af6556365516654c96547c6542e653e0653,
        0x9265343652f4652a56525565205651b56516465113650c2650706501f64fcd64,
        0xf7a64f2864ed564e8264e2f64ddc64d8864d3564ce164c8d64c3864be464b8f6,
        0x4b3b64ae664a9164a3c649e7649916493c648e7648916483b647e6647906473a,
        0x646e46468e64638645e26458b64535644df6448964432643dc643866432f642d,
        0x9642826422c641d66417f64129640d36407c6402663fd063f7a63f2363ecd63e,
        0x7763e2163dcb63d7563d1f63cc963c7363c1e63bc863b7263b1d63ac763a7263,
        0xa1c639c7639726391d638c8638736381e637c96377563720636cc63677636236,
        0x35cf6357b63527634d36347f6342c633d86338563331632de6328b63238631e5,
        0x6319363140630ee6309b6304962ff762fa562f5362f0162eb062e5e62e0d62db,
        0xc62d6b62d1a62cc962c7962c2862bd862b8862b3762ae862a9862a48629f9629,
        0xa96295a6290b628bc6286d6281e627d06278262733626e56269762649625fc62,
        0x5ae6256162514624c76247a6242d623e06239462348622fc622b062264622186,
        0x21cc6218162136620eb620a0620556200a61fc061f7561f2b61ee161e9761e4d,
        0x61e0461dba61d7161d2861cdf61c9661c4d61c0561bbc61b7461b2c61ae461a9,
        0xc61a5561a0d619c66197f61938618f1618aa618636181d617d7617906174a617,
        0x04616bf6167961634615ef615a96156461520614db61496614526140e613ca61,
        0x38661342612fe612bb6127861234611f1611ae6116c61129610e6610a4610626,
        0x102060fde60f9c60f5b60f1960ed860e9660e5560e1560dd460d9360d5360d12,
        0x60cd260c9260c5260c1260bd360b9360b5460b1460ad560a9660a5860a19609d,
        0xa6099c6095e60920608e2608a46086660828607eb607ae6077060733606f6606,
        0xba6067d6064060604605c86058c6055060514604d86049d6046160426603eb60,
        0x3af603756033a602ff602c46028a6025060216601dc601a2601686012e600f56,
        0x00bb6008260049600105ffd75ff9e5ff665ff2d5fef55febc5fe845fe4c5fe14,
        0x5fddd5fda55fd6d5fd365fcff5fcc75fc905fc595fc235fbec5fbb55fb7f5fb4,
        0x95fb135fadc5faa65fa715fa3b5fa055f9d05f99a5f9655f9305f8fb5f8c65f8,
        0x915f85d5f8285f7f45f7bf5f78b5f7575f7235f6ef5f6bc5f6885f6555f6215f,
        0x5ee5f5bb5f5885f5555f5225f4ef5f4bd5f48a5f4585f4255f3f35f3c15f38f5,
        0xf35d5f32c5f2fa5f2c95f2975f2665f2355f2045f1d35f1a25f1715f1415f110,
        0x5f0e05f0b05f07f5f04f5f01f5efef5efc05ef905ef615ef315ef025eed35eea,
        0x35ee745ee455ee175ede85edb95ed8b5ed5c5ed2e5ed005ecd25eca45ec765ec,
        0x485ec1b5ebed5ebc05eb925eb655eb385eb0b5eade5eab15ea845ea585ea2b5e,
        0x9ff5e9d25e9a65e97a5e94e5e9225e8f65e8ca5e89f5e8735e8485e81c5e7f15,
        0xe7c65e79b5e7705e7455e71a5e6f05e6c55e69b5e6705e6465e61c5e5f25e5c8,
        0x5e59e5e5745e54a5e5215e4f75e4ce5e4a45e47b5e4525e4295e4005e3d75e3a,
        0xe5e3865e35d5e3355e30c5e2e45e2bc5e2945e26c5e2445e21c5e1f45e1cd5e1,
        0xa55e17d5e1565e12f5e1085e0e15e0ba5e0935e06c5e0455e01e5dff85dfd15d,
        0xfab5df855df5f5df395df135deed5dec75dea15de7b5de565de305de0b5dde65,
        0xddc05dd9b5dd765dd515dd2d5dd085dce35dcbe5dc9a5dc765dc515dc2d5dc09,
        0x5dbe55dbc15db9d5db795db555db325db0e5daeb5dac75daa45da815da5e5da3,
        0xb5da185d9f55d9d25d9af5d98d5d96a5d9485d9265d9035d8e15d8bf5d89d5d8,
        0x7b5d8595d8385d8165d7f45d7d35d7b15d7905d76f5d74e5d72c5d70b5d6eb5d,
        0x6ca5d6a95d6885d6685d6475d6275d6065d5e65d5c65d5a65d5865d5665d5465,
        0xd5265d5075d4e75d4c75d4a85d4895d4695d44a5d42b5d40c5d3ed5d3ce5d3af,
        0x5d3915d3725d3545d3355d3175d2f85d2da5d2bc5d29e5d2805d2625d2445d22,
        0x75d2095d1eb5d1ce5d1b05d1935d1765d1595d13b5d11e5d1015d0e55d0c85d0,
        0xab5d08e5d0725d0555d0395d01d5d0005cfe45cfc85cfac5cf905cf745cf595c,
        0xf3d5cf215cf065ceea5cecf5ceb45ce995ce7d5ce625ce475ce2c5ce125cdf75,
        0xcddc5cdc25cda75cd8d5cd725cd585cd3e5cd245cd0a5ccf05ccd65ccbc5cca2,
        0x5cc895cc6f5cc555cc3c5cc235cc095cbf05cbd75cbbe5cba55cb8c5cb735cb5,
        0xb5cb425cb295cb115caf85cae05cac85cab05ca975ca7f5ca675ca505ca385ca,
        0x205ca085c9f15c9d95c9c25c9aa5c9935c97c5c9655c94e5c9375c9205c9095c,
        0x8f25c8db5c8c55c8ae5c8985c8825c86b5c8555c83f5c8295c8135c7fd5c7e75,
        0xc7d15c7bc5c7a65c7905c77b5c7665c7505c73b5c7265c7115c6fc5c6e75c6d2,
        0x5c6bd5c6a85c6945c67f5c66b5c6565c6425c62e5c61a5c6055c5f15c5de5c5c,
        0xa5c5b65c5a25c58e5c57b5c5675c5545c5415c52d5c51a5c5075c4f45c4e15c4,
        0xce5c4bb5c4a95c4965c4835c4715c45e5c44c5c43a5c4275c4155c4035c3f15c,
        0x3df5c3ce5c3bc5c3aa5c3985c3875c3765c3645c3535c3425c3305c31f5c30e5,
        0xc2fd5c2ed5c2dc5c2cb5c2bb5c2aa5c29a5c2895c2795c2695c2585c2485c238,
        0x5c2285c2195c2095c1f95c1e95c1da5c1ca5c1bb5c1ac5c19c5c18d5c17e5c16,
        0xf5c1605c1515c1435c1345c1255c1175c1085c0fa5c0eb5c0dd5c0cf5c0c15c0,
        0xb35c0a55c0975c0895c07c5c06e5c0605c0535c0465c0385c02b5c01e5c0115c,
        0x0045bff75bfea5bfdd5bfd15bfc45bfb75bfab5bf9f5bf925bf865bf7a5bf6e5,
        0xbf625bf565bf4a5bf3e5bf335bf275bf1b5bf105bf055bef95beee5bee35bed8,
        0x5becd5bec25beb75bead5bea25be975be8d5be825be785be6e5be645be5a5be5,
        0x05be465be3c5be325be285be1f5be155be0c5be025bdf95bdf05bde75bdde5bd,
        0xd55bdcc5bdc35bdba5bdb25bda95bda15bd985bd905bd885bd805bd785bd705b,
        0xd685bd605bd585bd515bd495bd415bd3a5bd335bd2c5bd245bd1d5bd165bd0f5,
        0xbd095bd025bcfb5bcf55bcee5bce85bce15bcdb5bcd55bccf5bcc95bcc35bcbd,
        0x5bcb85bcb25bcac5bca75bca25bc9c5bc975bc925bc8d5bc885bc835bc7e5bc7,
        0xa5bc755bc705bc6c5bc685bc635bc5f5bc5b5bc575bc535bc4f5bc4c5bc485bc,
        0x445bc415bc3e5bc3a5bc375bc345bc315bc2e5bc2b5bc285bc265bc235bc215b,
        0xc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 121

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
        checkHeight grid (reachTick 79 121) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 121 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 121 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 121 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 121 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 121 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P121
