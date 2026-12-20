import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f77a7dc7a7b07a7727a7247a6c67a6577a5da7a54f7a4b57a40f7a35,
        0xe7a2a27a1db7a10b7a03279f5279e6c79d7f79c8c79b9579a9a7999c7989a797,
        0x96796907958879480793767926c791627905978f4f78e4778d3f78c3878b3378,
        0xa2e7892c7882a7872a7862c78530784367833d78247781537806077f7077e817,
        0x7d9577cab77bc377add779f977917778377775a7767e775a5774cd773f877324,
        0x7725377183770b676fea76f2076e5876d9376cce76c0c76b4b76a8d769d07691,
        0x47685a767a3766ec7663876584764d37642376375762c87621c76172760ca760,
        0x2375f7d75ed975e3675d9575cf575c5675bb875b1c75a81759e77594f758b875,
        0x8227578d756f975666755d575545754b5754277539a7530e75283751f9751707,
        0x50e87506174fdb74f5674ed274e4f74dcd74d4c74ccb74c4c74bcd74b5074ad3,
        0x74a57749dc74961748e87486f747f77478074709746947461f745ab74538744c,
        0x574453743e274371743027429374224741b674149740dd740717400673f9c73f,
        0x3273ec973e6073df873d9173d2a73cc473c5f73bfa73b9573b3173ace73a6b73,
        0xa09739a773946738e67388673826737c7737697370b736ad73650735f4735987,
        0x353d734e1734877342d733d37337a73321732c9732717321a731c37316d73117,
        0x730c17306c7301772fc372f6f72f1b72ec872e7572e2372dd172d8072d2f72cd,
        0xe72c8d72c3d72bee72b9f72b5072b0172ab372a6572a18729cb7297e72932728,
        0xe57289a7284e72803727b97276e72724726db726917264872600725b77256f72,
        0x527724e072499724527240b723c57237f72339722f4722af7226a72225721e17,
        0x219d7215972116720d3720907204e7200b71fc971f8771f4671f0571ec471e83,
        0x71e4371e0271dc271d8371d4371d0471cc571c8671c4871c0a71bcc71b8e71b5,
        0x171b1371ad671a9971a5d71a21719e4719a97196d71931718f6718bb71880718,
        0x467180c717d1717987175e71724716eb716b2716797164171608715d07159871,
        0x56071528714f1714ba714837144c71415713df713a8713727133c71307712d17,
        0x129c7126771232711fd711c871194711607112c710f8710c4710917105d7102a,
        0x70ff770fc470f9270f5f70f2d70efb70ec970e9770e6570e3470e0370dd270da,
        0x170d7070d3f70d0f70cde70cae70c7e70c4e70c1e70bef70bc070b9070b6170b,
        0x3270b0470ad570aa670a7870a4a70a1c709ee709c07099370965709387090b70,
        0x8de708b170884708577082b707ff707d2707a67077a7074f70723706f8706cc7,
        0x06a1706767064b70620705f5705cb705a0705767054c70522704f8704ce704a4,
        0x7047b7045170428703ff703d6703ad703847035c703337030b702e2702ba7029,
        0x27026a702427021b701f3701cb701a47017d701567012f70108700e1700ba700,
        0x947006d70047700216fffb6ffd56ffaf6ff896ff636ff3e6ff196fef36fece6f,
        0xea96fe846fe5f6fe3a6fe156fdf16fdcc6fda86fd846fd606fd3c6fd186fcf46,
        0xfcd06fcac6fc896fc656fc426fc1f6fbfc6fbd96fbb66fb936fb706fb4e6fb2b,
        0x6fb096fae66fac46faa26fa806fa5e6fa3c6fa1a6f9f86f9d76f9b56f9946f97,
        0x36f9526f9306f90f6f8ee6f8ce6f8ad6f88c6f86c6f84b6f82b6f80b6f7ea6f7,
        0xca6f7aa6f78a6f76b6f74b6f72b6f70c6f6ec6f6cd6f6ad6f68e6f66f6f6506f,
        0x6316f6126f5f36f5d56f5b66f5976f5796f55b6f53c6f51e6f5006f4e26f4c46,
        0xf4a66f4886f46b6f44d6f42f6f4126f3f56f3d76f3ba6f39d6f3806f3636f346,
        0x6f3296f30d6f2f06f2d36f2b76f29a6f27e6f2626f2466f2296f20d6f1f16f1d,
        0x66f1ba6f19e6f1826f1676f14b6f1306f1156f0f96f0de6f0c36f0a86f08d6f0,
        0x726f0576f03c6f0226f0076efed6efd26efb86ef9d6ef836ef696ef4f6ef356e,
        0xf1b6ef016eee76eece6eeb46ee9a6ee816ee676ee4e6ee356ee1b6ee026ede96,
        0xedd06edb76ed9e6ed856ed6c6ed546ed3b6ed236ed0a6ecf26ecd96ecc16eca9,
        0x6ec916ec796ec616ec496ec316ec196ec016ebe96ebd26ebba6eba36eb8b6eb7,
        0x46eb5d6eb456eb2e6eb176eb006eae96ead26eabb6eaa56ea8e6ea776ea616ea,
        0x4a6ea346ea1d6ea076e9f16e9db6e9c46e9ae6e9986e9826e96c6e9576e9416e,
        0x92b6e9156e9006e8ea6e8d56e8c06e8aa6e8956e8806e86b6e8556e8406e82b6,
        0xe8176e8026e7ed6e7d86e7c36e7af6e79a6e7866e7716e75d6e7496e7346e720,
        0x6e70c6e6f86e6e46e6d06e6bc6e6a86e6946e6816e66d6e6596e6466e6326e61,
        0xf6e60c6e5f86e5e56e5d26e5bf6e5ac6e5996e5866e5736e5606e54d6e53a6e5,
        0x286e5156e5026e4f06e4dd6e4cb6e4b96e4a66e4946e4826e4706e45e6e44c6e,
        0x43a6e4286e4166e4046e3f26e3e16e3cf6e3bd6e3ac6e39a6e3896e3786e3666,
        0xe3556e3446e3336e3226e3116e3006e2ef6e2de6e2cd6e2bc6e2ac6e29b6e28a,
        0x6e27a6e2696e2596e2486e2386e2286e2186e2076e1f76e1e76e1d76e1c76e1b,
        0x76e1a76e1986e1886e1786e1696e1596e1496e13a6e12a6e11b6e10c6e0fc6e0,
        0xed6e0de6e0cf6e0c06e0b16e0a26e0936e0846e0756e0676e0586e0496e03b6e,
        0x02c6e01e6e00f6e0016dff26dfe46dfd66dfc86dfb96dfab6df9d6df8f6df816,
        0xdf746df666df586df4a6df3c6df2f6df216df146df066def96deeb6dede6ded1,
        0x6dec46deb66dea96de9c6de8f6de826de756de686de5c6de4f6de426de356de2,
        0x96de1c6de106de036ddf76ddea6ddde6ddd26ddc66ddb96ddad6dda16dd956dd,
        0x896dd7d6dd716dd666dd5a6dd4e6dd426dd376dd2b6dd206dd146dd096dcfd6d,
        0xcf26dce76dcdc6dcd06dcc56dcba6dcaf6dca46dc996dc8e6dc846dc796dc6e6,
        0xdc636dc596dc4e6dc446dc396dc2f6dc246dc1a6dc106dc066dbfb6dbf16dbe7,
        0x6dbdd6dbd36dbc96dbbf6dbb56dbac6dba26db986db8f6db856db7b6db726db6,
        0x86db5f6db566db4c6db436db3a6db316db286db1f6db166db0d6db046dafb6da,
        0xf26dae96dae16dad86dacf6dac76dabe6dab66daad6daa56da9d6da956da8c6d,
        0xa846da7c6da746da6c6da646da5c6da546da4c6da456da3d6da356da2e6da266,
        0xda1f6da176da106da086da016d9fa6d9f26d9eb6d9e46d9dd6d9d66d9cf6d9c8,
        0x6d9c16d9bb6d9b46d9ad6d9a66d9a06d9996d9936d98c6d9866d97f6d9796d97,
        0x36d96d6d9666d9606d95a6d9546d94e6d9486d9436d93d6d9376d9316d92c6d9,
        0x266d9206d91b6d9166d9106d90b6d9056d9006d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d36d8cf6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8ab6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7fc7a7ea7a7c67a7917a74b7a6f57a68e7a6187a5947a5027a4627a3b67a30,
        0x07a23e7a1727a09e79fc179ede79df479d0479c0f79b1779a1a7991a79817797,
        0x127960b79503793fa792f0791e6790dd78fd378eca78dc278cbb78bb478aaf78,
        0x9ac788aa787a9786aa785ad784b2783b9782c1781cc780d877fe777ef777e0a7,
        0x7d1f77c3677b4f77a6a77987778a6777c8776eb7761177538774627738d772bb,
        0x771eb7711c7704f76f8576ebc76df576d3076c6d76bab76aec76a2e76971768b,
        0x7767fe7674776691765de7652b7647b763cb7631e76272761c77611e7607675f,
        0xd075f2b75e8775de575d4475ca575c0775b6a75ace75a347599b759037586c75,
        0x7d775743756af7561d7558d754fd7546e753e075354752c87523e751b47512c7,
        0x50a57501e74f9974f1474e9174e0e74d8c74d0b74c8b74c0c74b8e74b1174a95,
        0x74a197499e74924748ab74833747bb74744746ce74659745e574571744fe7448,
        0xc7441a743aa74339742ca7425b741ed7418074113740a77403c73fd173f6773e,
        0xfd73e9473e2c73dc573d5d73cf773c9173c2c73bc773b6373aff73a9c73a3a73,
        0x9d87397773916738b673856737f7737987373a736dc7367f73622735c67356a7,
        0x350f734b47345a73400733a77334e732f57329d73246731ef7319873142730ec,
        0x730967304172fed72f9972f4572ef272e9f72e4c72dfa72da872d5772d0672cb,
        0x672c6572c1672bc672b7772b2872ada72a8c72a3e729f1729a4729587290b728,
        0xc07287472829727de7279372749726ff726b67266d72624725db725937254b72,
        0x503724bc724757242e723e8723a27235c72316722d17228c7224872203721bf7,
        0x217b72138720f4720b17206f7202c71fea71fa871f6771f2571ee471ea371e63,
        0x71e2271de271da371d6371d2471ce571ca671c6771c2971beb71bad71b6f71b3,
        0x271af571ab871a7b71a3f71a02719c67198b7194f71914718d97189e71863718,
        0x29717ee717b47177b7174171708716cf716967165d71624715ec715b47157c71,
        0x5447150d714d57149e7146771430713fa713c37138d7135771322712ec712b77,
        0x12817124c71217711e3711ae7117a7114671112710de710aa710777104471011,
        0x70fde70fab70f7970f4670f1470ee270eb070e7e70e4d70e1b70dea70db970d8,
        0x870d5770d2770cf670cc670c9670c6670c3670c0770bd770ba870b7970b4a70b,
        0x1b70aec70abe70a8f70a6170a3370a05709d7709a97097c7094e70921708f470,
        0x8c77089a7086e7084170815707e8707bc7079070765707397070d706e2706b77,
        0x068b70660706357060b705e0705b67058b70561705377050d704e3704b970490,
        0x704667043d70414703ea703c17039970370703477031f702f6702ce702a67027,
        0xe702567022e70207701df701b87019070169701427011b700f4700ce700a7700,
        0x817005a700347000e6ffe86ffc26ff9c6ff766ff516ff2b6ff066fee16febb6f,
        0xe966fe716fe4d6fe286fe036fddf6fdba6fd966fd726fd4e6fd2a6fd066fce26,
        0xfcbe6fc9b6fc776fc546fc306fc0d6fbea6fbc76fba46fb826fb5f6fb3c6fb1a,
        0x6faf76fad56fab36fa916fa6f6fa4d6fa2b6fa096f9e86f9c66f9a56f9836f96,
        0x26f9416f9206f8ff6f8de6f8bd6f89d6f87c6f85b6f83b6f81b6f7fa6f7da6f7,
        0xba6f79a6f77a6f75b6f73b6f71b6f6fc6f6dc6f6bd6f69e6f67f6f65f6f6406f,
        0x6226f6036f5e46f5c56f5a76f5886f56a6f54b6f52d6f50f6f4f16f4d36f4b56,
        0xf4976f4796f45c6f43e6f4216f4036f3e66f3c96f3ac6f38e6f3716f3556f338,
        0x6f31b6f2fe6f2e26f2c56f2a96f28c6f2706f2546f2376f21b6f1ff6f1e46f1c,
        0x86f1ac6f1906f1756f1596f13e6f1226f1076f0ec6f0d06f0b56f09a6f07f6f0,
        0x656f04a6f02f6f0146effa6efdf6efc56efab6ef906ef766ef5c6ef426ef286e,
        0xf0e6eef46eeda6eec16eea76ee8d6ee746ee5b6ee416ee286ee0f6edf66eddc6,
        0xedc36edab6ed926ed796ed606ed476ed2f6ed166ecfe6ece56eccd6ecb56ec9d,
        0x6ec856ec6d6ec556ec3d6ec256ec0d6ebf56ebde6ebc66ebaf6eb976eb806eb6,
        0x86eb516eb3a6eb236eb0c6eaf56eade6eac76eab06ea996ea836ea6c6ea556ea,
        0x3f6ea296ea126e9fc6e9e66e9cf6e9b96e9a36e98d6e9776e9626e94c6e9366e,
        0x9206e90b6e8f56e8e06e8ca6e8b56e8a06e88a6e8756e8606e84b6e8366e8216,
        0xe80c6e7f76e7e26e7ce6e7b96e7a56e7906e77c6e7676e7536e73f6e72a6e716,
        0x6e7026e6ee6e6da6e6c66e6b26e69e6e68b6e6776e6636e6506e63c6e6296e61,
        0x56e6026e5ef6e5db6e5c86e5b56e5a26e58f6e57c6e5696e5566e5446e5316e5,
        0x1e6e50c6e4f96e4e76e4d46e4c26e4af6e49d6e48b6e4796e4676e4556e4436e,
        0x4316e41f6e40d6e3fb6e3e96e3d86e3c66e3b56e3a36e3926e3806e36f6e35e6,
        0xe34c6e33b6e32a6e3196e3086e2f76e2e66e2d56e2c56e2b46e2a36e2936e282,
        0x6e2716e2616e2516e2406e2306e2206e20f6e1ff6e1ef6e1df6e1cf6e1bf6e1a,
        0xf6e1a06e1906e1806e1706e1616e1516e1426e1326e1236e1136e1046e0f56e0,
        0xe66e0d76e0c76e0b86e0a96e09a6e08c6e07d6e06e6e05f6e0516e0426e0336e,
        0x0256e0166e0086dff96dfeb6dfdd6dfcf6dfc16dfb26dfa46df966df886df7a6,
        0xdf6d6df5f6df516df436df366df286df1a6df0d6df006def26dee56ded76deca,
        0x6debd6deb06dea36de966de896de7c6de6f6de626de556de486de3c6de2f6de2,
        0x36de166de096ddfd6ddf16dde46ddd86ddcc6ddc06ddb36dda76dd9b6dd8f6dd,
        0x836dd776dd6c6dd606dd546dd486dd3d6dd316dd266dd1a6dd0f6dd036dcf86d,
        0xced6dce16dcd66dccb6dcc06dcb56dcaa6dc9f6dc946dc896dc7e6dc736dc696,
        0xdc5e6dc546dc496dc3e6dc346dc2a6dc1f6dc156dc0b6dc006dbf66dbec6dbe2,
        0x6dbd86dbce6dbc46dbba6dbb06dba76db9d6db936db8a6db806db776db6d6db6,
        0x46db5a6db516db486db3f6db356db2c6db236db1a6db116db086daff6daf76da,
        0xee6dae56dadc6dad46dacb6dac36daba6dab26daa96daa16da996da906da886d,
        0xa806da786da706da686da606da586da506da496da416da396da316da2a6da226,
        0xda1b6da136da0c6da056d9fd6d9f66d9ef6d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9be6d9b76d9b06d9aa6d9a36d99c6d9966d98f6d9896d9836d97c6d9766d97,
        0x06d96a6d9636d95d6d9576d9516d94b6d9466d9406d93a6d9346d92e6d9296d9,
        0x236d91e6d9186d9136d90d6d9086d9036d8fe6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8db6d8d66d8d16d8cc6d8c86d8c36d8be6d8ba6d8b66d8b16d8ad6d8a86,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8806d87d6d8796d875,
        0x6d8726d86e6d86b6d8686d8646d8616d85e6d85b6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 202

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
        checkHeight grid (reachTick 150 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 202 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 202 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 202 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 202 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P202
