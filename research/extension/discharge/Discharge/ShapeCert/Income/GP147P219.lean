import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P219

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007eb907ea4a7e8487e5af7e2a67df5d7dbda7d84b7d4b67d1267cda57ca3,
        0xf7c6ee7c3b67c0987bd967baad7b7e07b5297b2887afff7ad8c7ab2b7a8dd7a6,
        0xa17a4777a25c7a05279e5479c6679a84798b0796e67952a79376791ce7903078,
        0xe9a78d0e78b8b78a0f7889c78731785cc7846f78318781c97807f77f3b77dfd7,
        0x7cc577b9277a657793c77819776fa775df774c9773b8772ab771a27709c76f9b,
        0x76e9d76da276cac76bb876ac8769db768f27680b7672876647765697648e763b,
        0x5762df7620c7613b7606d75fa175ed775e1075d4b75c8875bc775b0875a4b759,
        0x91758d8758217576c756b97560775558754aa753fe75353752aa752037515d75,
        0x0b97501774f7574ed674e3774d9a74cff74c6574bcc74b3474a9e74a09749767,
        0x48e374852747c274733746a5746197458d7450374479743f17436a742e47425e,
        0x741da74157740d57405473fd373f5473ed573e5873ddb73d5f73ce473c6a73bf,
        0x173b7973b0173a8a73a147399f7392b738b773844737d273761736f073680736,
        0x11735a373535734c87345b733ef733847331a732b073247731de731767310f73,
        0x0a87304272fdd72f7872f1472eb072e4d72dea72d8872d2772cc672c6572c057,
        0x2ba672b4772ae972a8b72a2e729d17297572919728be7286372809727af72755,
        0x726fd726a47264c725f57259d72547724f17249b72445723f07239c72348722f,
        0x4722a17224e721fc721aa7215872107720b6720657201571fc571f7671f2771e,
        0xd871e8a71e3c71def71da171d5571d0871cbc71c7071c2571bda71b8f71b4571,
        0xafa71ab171a6771a1e719d57198d71945718fd718b57186e71827717e07179a7,
        0x17547170e716c9716847163f715fa715b6715727152e714eb714a87146571422,
        0x713e07139e7135c7131a712d9712987125771217711d6711967115771117710d,
        0x8710997105a7101c70fdd70f9f70f6270f2470ee770eaa70e6d70e3070df470d,
        0xb870d7c70d4070d0470cc970c8e70c5370c1970bde70ba470b6a70b3070af770,
        0xabe70a8570a4c70a13709da709a27096a70932708fa708c37088c708557081e7,
        0x07e7707b17077a707447070e706d8706a37066d7063870603705ce7059a70565,
        0x70531704fd704c970495704627042e703fb703c8703957036370330702fe702c,
        0xb70299702687023670204701d3701a270171701407010f700df700ae7007e700,
        0x4e7001e6ffee6ffbf6ff8f6ff606ff316ff026fed36fea46fe766fe476fe196f,
        0xdeb6fdbd6fd8f6fd616fd346fd076fcd96fcac6fc7f6fc526fc266fbf96fbcd6,
        0xfba16fb746fb496fb1d6faf16fac56fa9a6fa6f6fa446fa186f9ee6f9c36f998,
        0x6f96e6f9436f9196f8ef6f8c56f89b6f8716f8486f81e6f7f56f7cc6f7a36f77,
        0xa6f7516f7286f6ff6f6d76f6af6f6866f65e6f6366f60e6f5e66f5bf6f5976f5,
        0x706f5496f5216f4fa6f4d36f4ac6f4866f45f6f4396f4126f3ec6f3c66f3a06f,
        0x37a6f3546f32e6f3096f2e36f2be6f2986f2736f24e6f2296f2046f1e06f1bb6,
        0xf1966f1726f14e6f1296f1056f0e16f0bd6f09a6f0766f0526f02f6f00b6efe8,
        0x6efc56efa26ef7f6ef5c6ef396ef166eef46eed16eeaf6ee8c6ee6a6ee486ee2,
        0x66ee046ede26edc16ed9f6ed7d6ed5c6ed3b6ed196ecf86ecd76ecb66ec956ec,
        0x746ec546ec336ec136ebf26ebd26ebb26eb916eb716eb516eb316eb126eaf26e,
        0xad26eab36ea936ea746ea556ea356ea166e9f76e9d86e9b96e99b6e97c6e95d6,
        0xe93f6e9206e9026e8e46e8c66e8a86e88a6e86c6e84e6e8306e8126e7f56e7d7,
        0x6e7ba6e79c6e77f6e7626e7456e7286e70b6e6ee6e6d16e6b56e6986e67b6e65,
        0xf6e6436e6266e60a6e5ee6e5d26e5b66e59a6e57e6e5626e5466e52b6e50f6e4,
        0xf46e4d86e4bd6e4a26e4876e46c6e4516e4366e41b6e4006e3e56e3cb6e3b06e,
        0x3956e37b6e3616e3466e32c6e3126e2f86e2de6e2c46e2aa6e2906e2776e25d6,
        0xe2436e22a6e2116e1f76e1de6e1c56e1ac6e1926e1796e1616e1486e12f6e116,
        0x6e0fd6e0e56e0cc6e0b46e09c6e0836e06b6e0536e03b6e0236e00b6dff36dfd,
        0xb6dfc36dfab6df946df7c6df656df4d6df366df1e6df076def06ded96dec26de,
        0xab6de946de7d6de666de506de396de226de0c6ddf56dddf6ddc86ddb26dd9c6d,
        0xd866dd706dd5a6dd446dd2e6dd186dd026dcec6dcd76dcc16dcac6dc966dc816,
        0xdc6b6dc566dc416dc2c6dc176dc026dbed6dbd86dbc36dbae6db996db856db70,
        0x6db5b6db476db336db1e6db0a6daf66dae16dacd6dab96daa56da916da7d6da6,
        0x96da566da426da2e6da1b6da076d9f46d9e06d9cd6d9b96d9a66d9936d9806d9,
        0x6d6d95a6d9476d9346d9216d90e6d8fc6d8e96d8d66d8c46d8b16d89f6d88c6d,
        0x87a6d8686d8556d8436d8316d81f6d80d6d7fb6d7e96d7d76d7c66d7b46d7a26,
        0xd7916d77f6d76e6d75c6d74b6d7396d7286d7176d7066d6f56d6e46d6d36d6c2,
        0x6d6b16d6a06d68f6d67e6d66e6d65d6d64d6d63c6d62c6d61b6d60b6d5fb6d5e,
        0xa6d5da6d5ca6d5ba6d5aa6d59a6d58a6d57a6d56a6d55b6d54b6d53b6d52c6d5,
        0x1c6d50d6d4fd6d4ee6d4df6d4cf6d4c06d4b16d4a26d4936d4846d4756d4666d,
        0x4576d4486d4396d42b6d41c6d40e6d3ff6d3f06d3e26d3d46d3c56d3b76d3a96,
        0xd39b6d38d6d37e6d3706d3636d3556d3476d3396d32b6d31d6d3106d3026d2f5,
        0x6d2e76d2da6d2cc6d2bf6d2b26d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d2306d2236d2166d20a6d1fd6d1f06d1e46d1d86d1cb6d1bf6d1b36d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13b6d12f6d1236d1186d,
        0x10c6d1016d0f56d0ea6d0de6d0d36d0c86d0bd6d0b16d0a66d09b6d0906d0856,
        0xd07a6d0706d0656d05a6d04f6d0456d03a6d0306d0256d01b6d0106d0066cffc,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8e6cf846cf7,
        0xa6cf716cf676cf5e6cf546cf4b6cf426cf386cf2f6cf266cf1d6cf146cf0b6cf,
        0x026cef96cef06cee76cede6ced56cecd6cec46cebb6ceb36ceaa6cea26ce9a6c,
        0xe916ce896ce816ce796ce716ce686ce606ce586ce516ce496ce416ce396ce316,
        0xce2a6ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd2,
        0x6cdcb6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3d6cd386cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd066cd006ccfb6ccf66ccf16ccec6c,
        0xce66cce16ccdd6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb36ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7ebc87eaeb7e9457e6f47e4207e0f67dd8f7da057d6737d2e07cf597cbe67c88,
        0xb7c5487c21d7bf0d7bc197b93e7b67d7b3d17b13d7aebf7ac567a9ff7a7ba7a5,
        0x877a3657a15379f4f79d5979b7179997797c8796057944d7929f790fc78f6278,
        0xdd278c4a78acb78954787e47867d7851c783c27826f7812277fdb77e9b77d5f7,
        0x7c2a77afa779cf778a9777887766b775537744077330772257711e7701a76f1b,
        0x76e1f76d2676c3176b3f76a51769667687e76799766b7765d7764fb764217634,
        0xa76275761a3760d37600675f3c75e7375dad75ce975c2775b6775aa9759ee759,
        0x347587c757c67571275660755af7550175454753a8752fe75256751b07510b75,
        0x06774fc674f2574e8674de974d4c74cb274c1874b8074ae974a54749bf7492c7,
        0x489a7480a7477a746ec7465f745d374548744be74435743ad74326742a17421c,
        0x7419874116740947401373f9373f1473e9673e1973d9d73d2273ca773c2e73bb,
        0x573b3d73ac673a4f739da73965738f17387e7380b7379973728736b873648735,
        0xda7356b734fe7349173425733ba7334f732e57327b73212731aa73143730dc73,
        0x0757300f72faa72f4672ee272e7e72e1b72db972d5772cf672c9572c3572bd67,
        0x2b7772b1872aba72a5c729ff729a372947728eb7289072836727dc7278272729,
        0x726d07267872620725c9725727251c724c6724707241b723c6723727231e722c,
        0xa7227772225721d2721817212f720de7208d7203d71fed71f9e71f4e71f0071e,
        0xb171e6371e1571dc871d7b71d2e71ce271c9671c4a71bff71bb471b6a71b1f71,
        0xad571a8c71a43719fa719b17196971921718d9718917184a71804717bd717777,
        0x1731716eb716a6716617161c715d871594715507150c714c9714867144371401,
        0x713bf7137d7133b712fa712b87127771237711f6711b67117671137710f7710b,
        0x8710797103b70ffc70fbe70f8070f4370f0570ec870e8b70e4e70e1270dd670d,
        0x9a70d5e70d2270ce770cac70c7170c3670bfb70bc170b8770b4d70b1470ada70,
        0xaa170a6870a2f709f7709be709867094e70916708df708a77087070839708027,
        0x07cc707957075f70729706f3706be70688706537061e705e9705b4705807054b,
        0x70517704e3704af7047b7044870415703e2703af7037c7034970317702e4702b,
        0x2702807024f7021d701ec701ba701897015870127700f7700c67009670066700,
        0x36700066ffd66ffa76ff776ff486ff196feea6febb6fe8d6fe5e6fe306fe026f,
        0xdd46fda66fd786fd4b6fd1d6fcf06fcc36fc966fc696fc3c6fc0f6fbe36fbb76,
        0xfb8b6fb5e6fb336fb076fadb6fab06fa846fa596fa2e6fa036f9d86f9ad6f983,
        0x6f9586f92e6f9046f8da6f8b06f8866f85d6f8336f80a6f7e06f7b76f78e6f76,
        0x56f73c6f7146f6eb6f6c36f69a6f6726f64a6f6226f5fa6f5d36f5ab6f5846f5,
        0x5c6f5356f50e6f4e76f4c06f4996f4726f44c6f4256f3ff6f3d96f3b36f38d6f,
        0x3676f3416f31b6f2f66f2d06f2ab6f2866f2616f23c6f2176f1f26f1cd6f1a96,
        0xf1846f1606f13c6f1176f0f36f0cf6f0ab6f0886f0646f0406f01d6effa6efd6,
        0x6efb36ef906ef6d6ef4a6ef286ef056eee26eec06ee9e6ee7b6ee596ee376ee1,
        0x56edf36edd16edb06ed8e6ed6d6ed4b6ed2a6ed096ece86ecc76eca66ec856ec,
        0x646ec436ec236ec026ebe26ebc26eba16eb816eb616eb416eb216eb026eae26e,
        0xac26eaa36ea846ea646ea456ea266ea076e9e86e9c96e9aa6e98b6e96d6e94e6,
        0xe9306e9116e8f36e8d56e8b76e8996e87b6e85d6e83f6e8216e8046e7e66e7c9,
        0x6e7ab6e78e6e7716e7536e7366e7196e6fc6e6e06e6c36e6a66e68a6e66d6e65,
        0x16e6346e6186e5fc6e5e06e5c46e5a86e58c6e5706e5546e5396e51d6e5026e4,
        0xe66e4cb6e4af6e4946e4796e45e6e4436e4286e40d6e3f36e3d86e3bd6e3a36e,
        0x3886e36e6e3546e3396e31f6e3056e2eb6e2d16e2b76e29d6e2846e26a6e2506,
        0xe2376e21d6e2046e1eb6e1d16e1b86e19f6e1866e16d6e1546e13b6e1236e10a,
        0x6e0f16e0d96e0c06e0a86e08f6e0776e05f6e0476e02f6e0176dfff6dfe76dfc,
        0xf6dfb76dfa06df886df706df596df416df2a6df136defc6dee46decd6deb66de,
        0x9f6de886de726de5b6de446de2e6de176de006ddea6ddd46ddbd6dda76dd916d,
        0xd7b6dd656dd4f6dd396dd236dd0d6dcf76dce26dccc6dcb66dca16dc8b6dc766,
        0xdc616dc4b6dc366dc216dc0c6dbf76dbe26dbcd6dbb86dba46db8f6db7a6db66,
        0x6db516db3d6db286db146db006daeb6dad76dac36daaf6da9b6da876da736da6,
        0x06da4c6da386da246da116d9fd6d9ea6d9d66d9c36d9b06d99d6d9896d9766d9,
        0x636d9506d93d6d92a6d9186d9056d8f26d8e06d8cd6d8ba6d8a86d8966d8836d,
        0x8716d85f6d84c6d83a6d8286d8166d8046d7f26d7e06d7cf6d7bd6d7ab6d79a6,
        0xd7886d7766d7656d7546d7426d7316d7206d70e6d6fd6d6ec6d6db6d6ca6d6b9,
        0x6d6a86d6986d6876d6766d6666d6556d6446d6346d6236d6136d6036d5f36d5e,
        0x26d5d26d5c26d5b26d5a26d5926d5826d5726d5636d5536d5436d5346d5246d5,
        0x146d5056d4f66d4e66d4d76d4c86d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x4506d4416d4326d4236d4156d4066d3f86d3e96d3db6d3cd6d3be6d3b06d3a26,
        0xd3946d3866d3776d3696d35c6d34e6d3406d3326d3246d3176d3096d2fb6d2ee,
        0x6d2e06d2d36d2c66d2b86d2ab6d29e6d2916d2846d2776d2696d25d6d2506d24,
        0x36d2366d2296d21d6d2106d2036d1f76d1ea6d1de6d1d16d1c56d1b96d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1416d1356d1296d11e6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf936cf896cf7f6cf7,
        0x66cf6c6cf626cf596cf506cf466cf3d6cf346cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee36ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce966c,
        0xe8d6ce856ce7d6ce756ce6c6ce646ce5c6ce546ce4d6ce456ce3d6ce356ce2e6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdeb6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8b6cd846cd7e6cd7,
        0x76cd716cd6b6cd656cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd186cd136cd0e6cd086cd036ccfe6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 219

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
        checkHeight grid (reachTick 147 219) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 219 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 219 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 219 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 219 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P219
