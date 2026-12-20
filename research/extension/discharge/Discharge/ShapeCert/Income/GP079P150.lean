import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P150

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006d7f86d7e06d7b86d7816d73a6d6e56d6816d60f6d58f6d5026d4676d3c,
        0x26d3116d2556d18e6d0be6cfe56cf046ce1b6cd2a6cc336cb376ca346c92d6c8,
        0x216c7116c5fd6c4e66c3cd6c2b06c1936c0736bf526be306bd0d6bbe96bac56b,
        0x9a16b87d6b7596b6356b5126b3f06b2ce6b1ad6b08e6af6f6ae526ad366ac1b6,
        0xab016a9e96a8d36a7be6a6ab6a5996a4896a37b6a26e6a1636a05a69f5269e4d,
        0x69d4969c4769b4669a476994a6984f697566965e69569694756938269291691a,
        0x3690b568fca68ee068df868d1168c2c68b4968a6768987688a8687cb686f0686,
        0x166853e6846768392682be681eb6811a6804b67f7c67eb067de467d1a67c5267,
        0xb8a67ac467a006793c6787a677b9676fa6763b6757e674c2674086734e672966,
        0x71df671296707466fc066f0d66e5c66dab66cfc66c4d66ba066af466a486699e,
        0x668f56684d667a5666ff6665a665b66651266470663ce6632d6628e661ef6615,
        0x1660b46601765f7c65ee265e4865daf65d1765c8065be965b5465abf65a2b659,
        0x986590565873657e265752656c365634655a6655196548c6540065375652ea65,
        0x260651d76514f650c76504064fb964f3464eae64e2a64da664d2264ca064c1e6,
        0x4b9c64b1b64a9b64a1b6499c6491d6489f64822647a564729646ad64632645b7,
        0x6453d644c46444b643d26435a642e36426c641f6641806410a640966402163fa,
        0xd63f3a63ec763e5463de363d7163d0063c8f63c1f63bb063b4163ad263a63639,
        0xf6639886391b638af63843637d76376c63701636976362d635c36355a634f163,
        0x48963421633b963352632eb632856321f631b963154630ef6308b6302762fc36,
        0x2f5f62efc62e9a62e3862dd662d7462d1362cb262c5262bf162b9262b3262ad3,
        0x62a7462a16629b86295a628fc6289f62843627e66278a6272e626d3626776261,
        0xc625c2625686250e624b46245b62402623a962350622f8622a062249621f2621,
        0x9b62144620ee620976204261fec61f9761f4261eed61e9961e4461df161d9d61,
        0xd4a61cf661ca461c5161bff61bad61b5b61b0961ab861a6761a16619c6619766,
        0x1926618d66188761837617e86179a6174b616fd616af6166161613615c661579,
        0x6152c614e06149361447613fb613af6136461319612ce6128361238611ee611a,
        0x46115a61110610c76107e6103460fec60fa360f5b60f1260ecb60e8360e3b60d,
        0xf460dad60d6660d1f60cd960c9260c4c60c0660bc060b7b60b3660af060aac60,
        0xa6760a22609de6099a6095660912608cf6088b6084860805607c26077f6073d6,
        0x06fb606b96067760635605f4605b26057160530604ef604af6046e6042e603ee,
        0x603ae6036e6032e602ef602b06027160232601f3601b56017660138600fa600b,
        0xc6007e60041600035ffc65ff895ff4c5ff105fed35fe975fe5a5fe1e5fde25fd,
        0xa75fd6b5fd305fcf45fcb95fc7e5fc435fc095fbce5fb945fb5a5fb205fae65f,
        0xaac5fa725fa395fa005f9c65f98d5f9555f91c5f8e35f8ab5f8735f83b5f8035,
        0xf7cb5f7935f75c5f7245f6ed5f6b65f67f5f6485f6115f5db5f5a45f56e5f538,
        0x5f5025f4cc5f4975f4615f42c5f3f65f3c15f38c5f3575f3235f2ee5f2b95f28,
        0x55f2515f21d5f1e95f1b55f1815f14e5f11a5f0e75f0b45f0815f04e5f01b5ef,
        0xe95efb65ef845ef525ef205eeed5eebc5ee8a5ee585ee275edf55edc45ed935e,
        0xd625ed315ed005ecd05ec9f5ec6f5ec3f5ec0f5ebdf5ebaf5eb7f5eb4f5eb205,
        0xeaf05eac15ea925ea635ea345ea055e9d65e9a85e9795e94b5e91d5e8ef5e8c1,
        0x5e8935e8655e8375e80a5e7dc5e7af5e7825e7555e7285e6fb5e6ce5e6a25e67,
        0x55e6495e61c5e5f05e5c45e5985e56c5e5415e5155e4e95e4be5e4935e4685e4,
        0x3c5e4125e3e75e3bc5e3915e3675e33c5e3125e2e85e2be5e2945e26a5e2405e,
        0x2165e1ed5e1c35e19a5e1715e1485e11e5e0f65e0cd5e0a45e07b5e0535e02a5,
        0xe0025dfda5dfb25df8a5df625df3a5df125deeb5dec35de9c5de745de4d5de26,
        0x5ddff5ddd85ddb15dd8b5dd645dd3e5dd175dcf15dccb5dca55dc7f5dc595dc3,
        0x35dc0d5dbe85dbc25db9d5db775db525db2d5db085dae35dabe5da995da755da,
        0x505da2c5da075d9e35d9bf5d99b5d9775d9535d92f5d90c5d8e85d8c55d8a15d,
        0x87e5d85b5d8385d8145d7f25d7cf5d7ac5d7895d7675d7445d7225d7005d6dd5,
        0xd6bb5d6995d6775d6565d6345d6125d5f15d5cf5d5ae5d58d5d56b5d54a5d529,
        0x5d5085d4e85d4c75d4a65d4865d4655d4455d4245d4045d3e45d3c45d3a45d38,
        0x45d3655d3455d3255d3065d2e75d2c75d2a85d2895d26a5d24b5d22c5d20d5d1,
        0xef5d1d05d1b25d1935d1755d1575d1385d11a5d0fc5d0de5d0c15d0a35d0855d,
        0x0685d04a5d02d5d0105cff25cfd55cfb85cf9b5cf7e5cf625cf455cf285cf0c5,
        0xceef5ced35ceb75ce9a5ce7e5ce625ce465ce2b5ce0f5cdf35cdd85cdbc5cda1,
        0x5cd855cd6a5cd4f5cd345cd195ccfe5cce35ccc85ccae5cc935cc795cc5e5cc4,
        0x45cc2a5cc105cbf55cbdb5cbc25cba85cb8e5cb745cb5b5cb415cb285cb0f5ca,
        0xf55cadc5cac35caaa5ca915ca785ca605ca475ca2e5ca165c9fd5c9e55c9cd5c,
        0x9b55c99d5c9855c96d5c9555c93d5c9255c90e5c8f65c8df5c8c85c8b05c8995,
        0xc8825c86b5c8545c83d5c8265c8105c7f95c7e35c7cc5c7b65c7a05c7895c773,
        0x5c75d5c7475c7315c71c5c7065c6f05c6db5c6c55c6b05c69b5c6855c6705c65,
        0xb5c6465c6315c61c5c6085c5f35c5de5c5ca5c5b65c5a15c58d5c5795c5655c5,
        0x515c53d5c5295c5155c5015c4ee5c4da5c4c75c4b45c4a05c48d5c47a5c4675c,
        0x4545c4415c42e5c41c5c4095c3f65c3e45c3d25c3bf5c3ad5c39b5c3895c3775,
        0xc3655c3535c3415c3305c31e5c30d5c2fb5c2ea5c2d95c2c75c2b65c2a55c294,
        0x5c2845c2735c2625c2525c2415c2315c2205c2105c2005c1f05c1e05c1d05c1c,
        0x05c1b05c1a05c1915c1815c1725c1625c1535c1445c1355c1265c1175c1085c0,
        0xf95c0ea5c0dc5c0cd5c0be5c0b05c0a25c0945c0855c0775c0695c05b5c04e5c,
        0x0405c0325c0255c0175c00a5bffc5bfef5bfe25bfd55bfc85bfbb5bfae5bfa15,
        0xbf955bf885bf7c5bf6f5bf635bf575bf4a5bf3e5bf325bf265bf1b5bf0f5bf03,
        0x5bef85beec5bee15bed55beca5bebf5beb45bea95be9e5be935be885be7e5be7,
        0x35be695be5e5be545be4a5be405be365be2c5be225be185be0e5be045bdfb5bd,
        0xf15bde85bddf5bdd65bdcc5bdc35bdba5bdb25bda95bda05bd975bd8f5bd875b,
        0xd7e5bd765bd6e5bd665bd5e5bd565bd4e5bd465bd3f5bd375bd2f5bd285bd215,
        0xbd1a5bd125bd0b5bd045bcfe5bcf75bcf05bcea5bce35bcdd5bcd65bcd05bcca,
        0x5bcc45bcbe5bcb85bcb25bcad5bca75bca15bc9c5bc975bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc745bc6f5bc6b5bc665bc625bc5e5bc595bc555bc515bc4e5bc,
        0x4a5bc465bc425bc3f5bc3c5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6d7fc6d7ec6d7cc6d79d6d75d6d7106d6b36d6476d5cf6d5486d4b46d4156d36,
        0x96d2b36d1f16d1256d0516cf746ce8f6cda26ccae6cbb46cab56c9b06c8a66c7,
        0x986c6866c5716c4596c33e6c2216c1026bfe26bec06bd9d6bc7a6bb566ba326b,
        0x90e6b7ea6b6c66b5a36b4806b35e6b23d6b11d6affe6aee06adc36aca76ab8d6,
        0xaa746a95d6a8486a7346a6216a5106a4016a2f36a1e86a0de69fd569ecf69dca,
        0x69cc769bc669ac6699c8698cc697d2696da695e3694ee693fb69309692196912,
        0xb6903f68f5468e6b68d8468c9e68bba68ad7689f668917688396875d68683685,
        0xaa684d2683fc683276825468182680b267fe367f1667e4a67d7f67cb667bee67,
        0xb2767a626799e678db67819677596769a675dd6752067465673ab672f26723a6,
        0x7183670ce6701966f6666eb466e0366d5366ca466bf666b4a66a9e669f366949,
        0x668a1667f966752666ac6660766564664c16641f6637d662dd6623e661a06610,
        0x26606565fca65f2f65e9565dfb65d6365ccb65c3465b9e65b0965a75659e1659,
        0x4e658bc6582b6579a6570a6567b655ed6555f654d265446653ba6532f652a565,
        0x21c651936510b6508364ffc64f7664ef164e6c64de864d6464ce164c5e64bdd6,
        0x4b5b64adb64a5b649db6495d648de64861647e464767646eb64670645f56457a,
        0x64501644876440f643966431f642a764231641bb64145640d06405b63fe763f7,
        0x363f0063e8e63e1b63daa63d3863cc863c5763be763b7863b0963a9b63a2c639,
        0xbf63952638e5638796380d637a163736636cc63661635f86358e63525634bd63,
        0x455633ed633856331e632b863252631ec6318663121630bd6305962ff562f916,
        0x2f2e62ecb62e6962e0762da562d4362ce262c8262c2162bc162b6262b0362aa4,
        0x62a45629e7629896292b628ce6287162814627b86275c62700626a56264a625e,
        0xf625956253b624e1624876242e623d56237d62324622cc622756221d621c6621,
        0x6f62119620c26206c6201761fc161f6c61f1761ec361e6e61e1a61dc761d7361,
        0xd2061ccd61c7a61c2861bd661b8461b3261ae161a9061a3f619ee6199e6194e6,
        0x18fe618ae6185f61810617c16177261724616d6616886163a615ed6159f61552,
        0x61506614b96146d61421613d56138a6133e612f3612a86125e61213611c96117,
        0xf61135610eb610a2610596101060fc760f7f60f3760eee60ea760e5f60e1760d,
        0xd060d8960d4260cfc60cb560c6f60c2960be360b9e60b5860b1360ace60a8960,
        0xa4560a00609bc6097860934608f0608ad6086960826607e3607a16075e6071c6,
        0x06da606986065660614605d3605926055060510604cf6048e6044e6040e603ce,
        0x6038e6034e6030f602cf602906025160212601d4601956015760119600db6009,
        0xd60060600225ffe55ffa85ff6b5ff2e5fef15feb55fe785fe3c5fe005fdc45fd,
        0x895fd4d5fd125fcd75fc9c5fc615fc265fbeb5fbb15fb775fb3d5fb035fac95f,
        0xa8f5fa565fa1c5f9e35f9aa5f9715f9385f9005f8c75f88f5f8575f81f5f7e75,
        0xf7af5f7775f7405f7095f6d15f69a5f6635f62d5f5f65f5c05f5895f5535f51d,
        0x5f4e75f4b15f47c5f4465f4115f3dc5f3a75f3725f33d5f3085f2d45f29f5f26,
        0xb5f2375f2035f1cf5f19b5f1685f1345f1015f0ce5f09b5f0685f0355f0025ef,
        0xcf5ef9d5ef6b5ef395ef065eed55eea35ee715ee405ee0e5eddd5edac5ed7b5e,
        0xd4a5ed195ece85ecb85ec875ec575ec275ebf75ebc75eb975eb675eb375eb085,
        0xead95eaa95ea7a5ea4b5ea1c5e9ee5e9bf5e9905e9625e9345e9065e8d85e8aa,
        0x5e87c5e84e5e8215e7f35e7c65e7985e76b5e73e5e7115e6e55e6b85e68b5e65,
        0xf5e6335e6065e5da5e5ae5e5825e5565e52b5e4ff5e4d45e4a85e47d5e4525e4,
        0x275e3fc5e3d15e3a75e37c5e3525e3275e2fd5e2d35e2a95e27f5e2555e22b5e,
        0x2025e1d85e1af5e1855e15c5e1335e10a5e0e15e0b85e0905e0675e03f5e0165,
        0xdfee5dfc65df9e5df765df4e5df265defe5ded75deaf5de885de615de3a5de13,
        0x5ddec5ddc55dd9e5dd775dd515dd2a5dd045dcde5dcb85dc925dc6c5dc465dc2,
        0x05dbfa5dbd55dbaf5db8a5db655db405db1a5daf55dad15daac5da875da635da,
        0x3e5da1a5d9f55d9d15d9ad5d9895d9655d9415d91e5d8fa5d8d65d8b35d8905d,
        0x86c5d8495d8265d8035d7e05d7bd5d79b5d7785d7565d7335d7115d6ef5d6cc5,
        0xd6aa5d6885d6665d6455d6235d6015d5e05d5bf5d59d5d57c5d55b5d53a5d519,
        0x5d4f85d4d75d4b65d4965d4755d4555d4355d4145d3f45d3d45d3b45d3945d37,
        0x55d3555d3355d3165d2f65d2d75d2b85d2985d2795d25a5d23c5d21d5d1fe5d1,
        0xdf5d1c15d1a25d1845d1665d1475d1295d10b5d0ed5d0cf5d0b25d0945d0765d,
        0x0595d03b5d01e5d0015cfe45cfc75cfaa5cf8d5cf705cf535cf375cf1a5cefe5,
        0xcee15cec55cea95ce8c5ce705ce545ce395ce1d5ce015cde55cdca5cdae5cd93,
        0x5cd785cd5d5cd415cd265cd0b5ccf15ccd65ccbb5cca05cc865cc6b5cc515cc3,
        0x75cc1d5cc035cbe85cbcf5cbb55cb9b5cb815cb685cb4e5cb355cb1b5cb025ca,
        0xe95cad05cab75ca9e5ca855ca6c5ca535ca3b5ca225ca0a5c9f15c9d95c9c15c,
        0x9a95c9915c9795c9615c9495c9315c91a5c9025c8eb5c8d35c8bc5c8a55c88e5,
        0xc8775c8605c8495c8325c81b5c8045c7ee5c7d75c7c15c7ab5c7945c77e5c768,
        0x5c7525c73c5c7265c7115c6fb5c6e55c6d05c6bb5c6a55c6905c67b5c6665c65,
        0x15c63c5c6275c6125c5fd5c5e95c5d45c5c05c5ab5c5975c5835c56f5c55b5c5,
        0x475c5335c51f5c50b5c4f85c4e45c4d15c4bd5c4aa5c4975c4835c4705c45d5c,
        0x44b5c4385c4255c4125c4005c3ed5c3db5c3c85c3b65c3a45c3925c3805c36e5,
        0xc35c5c34a5c3395c3275c3155c3045c2f35c2e15c2d05c2bf5c2ae5c29d5c28c,
        0x5c27b5c26a5c25a5c2495c2395c2285c2185c2085c1f85c1e85c1d85c1c85c1b,
        0x85c1a85c1985c1895c1795c16a5c15b5c14b5c13c5c12d5c11e5c10f5c1005c0,
        0xf25c0e35c0d45c0c65c0b75c0a95c09b5c08c5c07e5c0705c0625c0545c0475c,
        0x0395c02b5c01e5c0105c0035bff65bfe95bfdb5bfce5bfc15bfb55bfa85bf9b5,
        0xbf8e5bf825bf755bf695bf5d5bf515bf445bf385bf2c5bf215bf155bf095befd,
        0x5bef25bee65bedb5bed05bec55beb95beae5bea35be995be8e5be835be785be6,
        0xe5be635be595be4f5be455be3b5be315be275be1d5be135be095be005bdf65bd,
        0xed5bde35bdda5bdd15bdc85bdbf5bdb65bdad5bda45bd9c5bd935bd8b5bd825b,
        0xd7a5bd725bd6a5bd625bd5a5bd525bd4a5bd425bd3b5bd335bd2c5bd245bd1d5,
        0xbd165bd0f5bd085bd015bcfa5bcf35bced5bce65bce05bcd95bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bcaa5bca45bc9f5bc995bc945bc8f5bc8a5bc855bc8,
        0x05bc7b5bc765bc715bc6d5bc685bc645bc605bc5c5bc575bc535bc4f5bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 150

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
        checkHeight grid (reachTick 79 150) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 150 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 150 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 150 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P150
