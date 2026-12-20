import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P216

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dfb57deda7dd797dba67d9747d7027d4517d1837ce9e7cbae7c8ba7c5d,
        0x07c2ed7c0157bd4c7ba957b7ee7b55b7b2d87b0657ae057abb77a9787a7477a5,
        0x267a3157a11079f1a79d2f79b517997f797b9795fd7944c792a47910678f7178,
        0xde478c6178ae57897178805786a078541783ea782987814e7800877ec977d8f7,
        0x7c5b77b2c77a02778dd777bc776a07758977476773677725c771557705276f53,
        0x76e5776d5f76c6a76b7876a8a7699f768b7767d2766f076610765347645a7638,
        0x3762ae761dc7610c7603f75f7475eac75de575d2175c5f75b9f75ae175a25759,
        0x6b758b3757fd7574975696755e67553775489753de753347528c751e57514075,
        0x09c74ffa74f5974eba74e1c74d8074ce574c4b74bb374b1c74a86749f17495e7,
        0x48cc7483b747ab7471d746907460374578744ee74465743dd74356742d07424b,
        0x741c774144740c27404273fc173f4273ec473e4773dca73d4f73cd473c5a73be,
        0x173b6973af273a7b73a05739907391c738a973836737c473753736e273673736,
        0x047359573528734bb7344e733e3733787330d732a47323b731d27316b7310373,
        0x09d7303772fd272f6d72f0972ea572e4272ddf72d7e72d1c72cbb72c5b72bfb7,
        0x2b9c72b3d72adf72a8272a24729c87296c72910728b57285a72800727a67274d,
        0x726f47269c72644725ec725957253f724e8724937243d723e97239472340722e,
        0xd7229972247721f4721a272151720ff720ae7205e7200e71fbe71f6f71f2071e,
        0xd271e8371e3571de871d9b71d4e71d0271cb671c6a71c1f71bd371b8971b3e71,
        0xaf471aab71a6171a18719cf719877193f718f7718af7186871821717db717957,
        0x174f71709716c37167e71639715f5715b17156d71529714e6714a3714607141d,
        0x713db713997135771315712d4712937125271212711d2711927115271113710d,
        0x371094710567101770fd970f9b70f5d70f2070ee270ea570e6970e2c70df070d,
        0xb470d7870d3c70d0170cc570c8a70c4f70c1570bdb70ba070b6670b2d70af370,
        0xaba70a8170a4870a0f709d77099f709677092f708f7708c070888708517081a7,
        0x07e4707ad70777707417070b706d5706a07066a7063570600705cb7059770562,
        0x7052e704fa704c6704927045f7042b703f8703c570392703607032d702fb702c,
        0x970297702657023370202701d07019f7016e7013d7010c700dc700ac7007b700,
        0x4b7001b6ffec6ffbc6ff8d6ff5d6ff2e6feff6fed06fea26fe736fe456fe176f,
        0xde86fdba6fd8d6fd5f6fd326fd046fcd76fcaa6fc7d6fc506fc246fbf76fbcb6,
        0xfb9e6fb726fb466fb1b6faef6fac36fa986fa6d6fa416fa166f9ec6f9c16f996,
        0x6f96c6f9416f9176f8ed6f8c36f8996f86f6f8466f81c6f7f36f7ca6f7a16f77,
        0x86f74f6f7266f6fe6f6d56f6ad6f6846f65c6f6346f60c6f5e56f5bd6f5956f5,
        0x6e6f5476f5206f4f96f4d26f4ab6f4846f45d6f4376f4116f3ea6f3c46f39e6f,
        0x3786f3526f32d6f3076f2e16f2bc6f2976f2726f24d6f2286f2036f1de6f1b96,
        0xf1956f1706f14c6f1286f1046f0e06f0bc6f0986f0746f0516f02d6f00a6efe7,
        0x6efc36efa06ef7d6ef5a6ef386ef156eef26eed06eead6ee8b6ee696ee476ee2,
        0x56ee036ede16edbf6ed9e6ed7c6ed5b6ed396ed186ecf76ecd66ecb56ec946ec,
        0x736ec526ec326ec116ebf16ebd16ebb06eb906eb706eb506eb306eb106eaf16e,
        0xad16eab26ea926ea736ea536ea346ea156e9f66e9d76e9b86e99a6e97b6e95c6,
        0xe93e6e91f6e9016e8e36e8c56e8a76e8896e86b6e84d6e82f6e8116e7f46e7d6,
        0x6e7b96e79c6e77e6e7616e7446e7276e70a6e6ed6e6d06e6b46e6976e67a6e65,
        0xe6e6426e6256e6096e5ed6e5d16e5b56e5996e57d6e5616e5466e52a6e50e6e4,
        0xf36e4d86e4bc6e4a16e4866e46b6e4506e4356e41a6e3ff6e3e46e3ca6e3af6e,
        0x3956e37a6e3606e3466e32b6e3116e2f76e2dd6e2c36e2a96e2906e2766e25c6,
        0xe2436e2296e2106e1f76e1dd6e1c46e1ab6e1926e1796e1606e1476e12e6e115,
        0x6e0fd6e0e46e0cc6e0b36e09b6e0836e06a6e0526e03a6e0226e00a6dff26dfd,
        0xa6dfc26dfab6df936df7c6df646df4d6df356df1e6df076deef6ded86dec16de,
        0xaa6de936de7c6de666de4f6de386de226de0b6ddf56ddde6ddc86ddb26dd9b6d,
        0xd856dd6f6dd596dd436dd2d6dd176dd026dcec6dcd66dcc16dcab6dc966dc806,
        0xdc6b6dc566dc406dc2b6dc166dc016dbec6dbd76dbc26dbae6db996db846db70,
        0x6db5b6db466db326db1e6db096daf56dae16dacd6dab96daa56da916da7d6da6,
        0x96da556da426da2e6da1a6da076d9f36d9e06d9cc6d9b96d9a66d9936d9806d9,
        0x6c6d9596d9466d9346d9216d90e6d8fb6d8e86d8d66d8c36d8b16d89e6d88c6d,
        0x87a6d8676d8556d8436d8316d81f6d80d6d7fb6d7e96d7d76d7c56d7b46d7a26,
        0xd7906d77f6d76d6d75c6d74b6d7396d7286d7176d7066d6f46d6e36d6d26d6c1,
        0x6d6b16d6a06d68f6d67e6d66e6d65d6d64c6d63c6d62b6d61b6d60b6d5fa6d5e,
        0xa6d5da6d5ca6d5ba6d5aa6d59a6d58a6d57a6d56a6d55a6d54b6d53b6d52b6d5,
        0x1c6d50c6d4fd6d4ee6d4de6d4cf6d4c06d4b16d4a26d4926d4836d4756d4666d,
        0x4576d4486d4396d42b6d41c6d40d6d3ff6d3f06d3e26d3d36d3c56d3b76d3a96,
        0xd39a6d38c6d37e6d3706d3626d3546d3476d3396d32b6d31d6d3106d3026d2f4,
        0x6d2e76d2da6d2cc6d2bf6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d22f6d2236d2166d2096d1fd6d1f06d1e46d1d76d1cb6d1bf6d1b26d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13b6d12f6d1236d1186d,
        0x10c6d1016d0f56d0ea6d0de6d0d36d0c86d0bd6d0b16d0a66d09b6d0906d0856,
        0xd07a6d0706d0656d05a6d04f6d0456d03a6d02f6d0256d01b6d0106d0066cffb,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8e6cf846cf7,
        0xa6cf716cf676cf5e6cf546cf4b6cf416cf386cf2f6cf266cf1d6cf146cf0a6cf,
        0x016cef96cef06cee76cede6ced56cecd6cec46cebb6ceb36ceaa6cea26ce9a6c,
        0xe916ce896ce816ce796ce706ce686ce606ce586ce506ce496ce416ce396ce316,
        0xce2a6ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd2,
        0x6cdcb6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3d6cd386cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf16cceb6c,
        0xce66cce16ccdd6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dfdb7df477de277dc8c7da887d8357d5a27d2e27d0087cd1d7ca2b7c73c7c45,
        0x67c1797bea87bbe97b93a7b69e7b4137b1987af2f7acd97aa927a85b7a6327a4,
        0x197a20f7a01179e2179c3d79a6579899796d87952279375791d27903978ea878,
        0xd2178ba178a29788b978750785ef784947833f781f1780a977f6777e2b77cf47,
        0x7bc277a967796e7784b7772d77614774fe773ed772e1771d8770d376fd276ed4,
        0x76dda76ce476bf076b0076a147692a76844767607667f765a1764c6763ee7631,
        0x87624476174760a575fd975f0f75e4875d8275cbf75bfe75b3f75a82759c8759,
        0x0f75858757a2756ef7563d7558e754e07543375389752df7523875192750ee75,
        0x04b74fa974f0974e6b74dce74d3274c9874bff74b6774ad174a3b749a7749157,
        0x4883747f374764746d674649745bd74533744a97442174399743137428d74209,
        0x7418674103740827400173f8273f0373e8573e0873d8c73d1173c9773c1d73ba,
        0x573b2d73ab673a40739cb73956738e27386f737fd7378b7371a736aa7363b735,
        0xcc7355e734f17348473418733ad73342732d87326f732067319e73137730d073,
        0x06a7300472f9f72f3b72ed772e7372e1172dae72d4d72cec72c8b72c2b72bcc7,
        0x2b6d72b0e72ab072a53729f67299a7293e728e2728877282d727d37277972720,
        0x726c87266f72618725c17256a72513724bd7246872413723be7236a72316722c,
        0x3722707221d721cb7217972128720d7720867203671fe671f9771f4771ef971e,
        0xaa71e5c71e0f71dc171d7471d2871cdc71c9071c4471bf971bae71b6371b1971,
        0xacf71a8671a3d719f4719ab719637191b718d37188c71845717fe717b8717717,
        0x172c716e6716a17165c71617715d37158f7154b71507714c4714817143e713fc,
        0x713ba7137871336712f5712b47127371232711f2711b27117271132710f3710b,
        0x4710757103670ff870fba70f7c70f3e70f0170ec470e8770e4a70e0e70dd270d,
        0x9670d5a70d1e70ce370ca870c6d70c3270bf870bbd70b8370b4a70b1070ad770,
        0xa9d70a6470a2c709f3709bb709837094b70913708db708a47086d70836707ff7,
        0x07c8707927075c70726706f0706ba70685706507061b705e6705b17057c70548,
        0x70514704e0704ac704787044570412703df703ac703797034670314702e2702b,
        0x07027e7024c7021a701e9701b8701877015670125700f4700c47009370063700,
        0x33700036ffd46ffa46ff756ff466ff176fee86feb96fe8a6fe5c6fe2e6fdff6f,
        0xdd16fda46fd766fd486fd1b6fcee6fcc06fc936fc676fc3a6fc0d6fbe16fbb46,
        0xfb886fb5c6fb306fb056fad96faae6fa826fa576fa2c6fa016f9d66f9ab6f981,
        0x6f9566f92c6f9026f8d86f8ae6f8846f85b6f8316f8086f7de6f7b56f78c6f76,
        0x36f73a6f7126f6e96f6c16f6996f6706f6486f6206f5f96f5d16f5a96f5826f5,
        0x5a6f5336f50c6f4e56f4be6f4976f4716f44a6f4246f3fd6f3d76f3b16f38b6f,
        0x3656f33f6f31a6f2f46f2cf6f2a96f2846f25f6f23a6f2156f1f06f1cc6f1a76,
        0xf1836f15e6f13a6f1166f0f26f0ce6f0aa6f0866f0636f03f6f01c6eff86efd5,
        0x6efb26ef8f6ef6c6ef496ef266ef046eee16eebf6ee9c6ee7a6ee586ee366ee1,
        0x46edf26edd06edae6ed8d6ed6b6ed4a6ed296ed076ece66ecc56eca46ec846ec,
        0x636ec426ec226ec016ebe16ebc06eba06eb806eb606eb406eb206eb016eae16e,
        0xac16eaa26ea826ea636ea446ea256ea066e9e76e9c86e9a96e98a6e96c6e94d6,
        0xe92f6e9106e8f26e8d46e8b66e8986e87a6e85c6e83e6e8206e8036e7e56e7c8,
        0x6e7aa6e78d6e7706e7536e7356e7186e6fc6e6df6e6c26e6a56e6896e66c6e65,
        0x06e6336e6176e5fb6e5df6e5c36e5a76e58b6e56f6e5536e5386e51c6e5016e4,
        0xe56e4ca6e4af6e4936e4786e45d6e4426e4276e40d6e3f26e3d76e3bc6e3a26e,
        0x3876e36d6e3536e3396e31e6e3046e2ea6e2d06e2b66e29d6e2836e2696e2506,
        0xe2366e21d6e2036e1ea6e1d16e1b76e19e6e1856e16c6e1536e13b6e1226e109,
        0x6e0f16e0d86e0bf6e0a76e08f6e0766e05e6e0466e02e6e0166dffe6dfe66dfc,
        0xe6dfb76df9f6df876df706df586df416df2a6df126defb6dee46decd6deb66de,
        0x9f6de886de716de5a6de446de2d6de166de006dde96ddd36ddbd6dda76dd906d,
        0xd7a6dd646dd4e6dd386dd226dd0d6dcf76dce16dccb6dcb66dca06dc8b6dc766,
        0xdc606dc4b6dc366dc216dc0c6dbf76dbe26dbcd6dbb86dba36db8e6db7a6db65,
        0x6db516db3c6db286db146daff6daeb6dad76dac36daaf6da9b6da876da736da5,
        0xf6da4b6da386da246da106d9fd6d9e96d9d66d9c36d9af6d99c6d9896d9766d9,
        0x636d9506d93d6d92a6d9176d9056d8f26d8df6d8cd6d8ba6d8a86d8956d8836d,
        0x8706d85e6d84c6d83a6d8286d8166d8046d7f26d7e06d7ce6d7bd6d7ab6d7996,
        0xd7886d7766d7656d7536d7426d7316d71f6d70e6d6fd6d6ec6d6db6d6ca6d6b9,
        0x6d6a86d6976d6876d6766d6656d6556d6446d6346d6236d6136d6036d5f26d5e,
        0x26d5d26d5c26d5b26d5a26d5926d5826d5726d5626d5536d5436d5336d5246d5,
        0x146d5056d4f56d4e66d4d76d4c76d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x44f6d4416d4326d4236d4156d4066d3f86d3e96d3db6d3cc6d3be6d3b06d3a26,
        0xd3936d3856d3776d3696d35b6d34d6d3406d3326d3246d3166d3096d2fb6d2ee,
        0x6d2e06d2d36d2c56d2b86d2ab6d29e6d2906d2836d2766d2696d25c6d24f6d24,
        0x36d2366d2296d21c6d2106d2036d1f76d1ea6d1de6d1d16d1c56d1b96d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1406d1356d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf926cf896cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf346cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce756ce6c6ce646ce5c6ce546ce4d6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8b6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd186cd136cd0e6cd086cd036ccfe6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 216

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
        checkHeight grid (reachTick 147 216) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 147 216 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 216 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 216 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 216 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 216 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 216 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 216 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 216 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 216 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 216 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 216 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P216
