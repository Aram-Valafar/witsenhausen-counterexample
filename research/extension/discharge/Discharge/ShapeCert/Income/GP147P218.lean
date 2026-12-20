import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P218

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e79e7e6807e4bb7e26a7dfaf7dcb37d9797d62c7d2d17cf767cc247c8e,
        0x57c5b87c29e7bf9a7bcb07b9dc7b7207b4797b1e67af697ad017aaab7a8657a6,
        0x327a40f7a1fb79ff679dff79c1579a3879868796a2794e9793397919378ff878,
        0xe6578cdc78b5a789e17887078707785a478448782f3781a57805c77f1a77ddd7,
        0x7ca677b7477a4877920777fe776e0775c6774b1773a0772947718b7708776f86,
        0x76e8876d8f76c9976ba676ab6769ca768e1767fb76717766377655a7647f763a,
        0x7762d1761fe7612e7606075f9475ecb75e0475d3f75c7c75bbb75afd75a40759,
        0x86758cd7581775762756af755fe7554e754a1753f57534a752a1751fa7515575,
        0x0b17500e74f6d74ece74e3074d9374cf774c5d74bc574b2d74a9774a027496f7,
        0x48dd7484b747bb7472d7469f7461274587744fd74473743eb74364742de74259,
        0x741d574152740d07404e73fce73f4f73ed073e5373dd673d5b73ce073c6673be,
        0xd73b7473afd73a8673a107399b73927738b373840737ce7375d736ec7367c736,
        0x0d7359f73531734c473457733ec7338173316732ac73243731db731737310c73,
        0x0a57303f72fda72f7572f1072ead72e4a72de772d8572d2472cc372c6272c027,
        0x2ba372b4472ae672a8872a2b729ce7297272916728bb7286072806727ac72753,
        0x726fa726a27264a725f27259b72544724ee7249872443723ee7239a72346722f,
        0x27229f7224c721f9721a77215672104720b4720637201371fc371f7471f2571e,
        0xd671e8871e3a71ded71da071d5371d0671cba71c6e71c2371bd871b8d71b4371,
        0xaf971aaf71a6571a1c719d47198b71943718fb718b47186c71825717df717987,
        0x17527170d716c7716827163d715f9715b4715707152d714e9714a67146371421,
        0x713de7139c7135a71319712d8712977125671215711d5711957115571116710d,
        0x771098710597101a70fdc70f9e70f6070f2370ee570ea870e6c70e2f70df370d,
        0xb670d7a70d3f70d0370cc870c8d70c5270c1870bdd70ba370b6970b2f70af670,
        0xabd70a8370a4b70a12709d9709a17096970931708f9708c27088b708547081d7,
        0x07e6707b070779707437070d706d7706a27066d7063770602705ce7059970564,
        0x70530704fc704c870494704617042d703fa703c770394703627032f702fd702c,
        0xb70299702677023570204701d2701a1701707013f7010e700de700ad7007d700,
        0x4d7001d6ffed6ffbe6ff8e6ff5f6ff306ff016fed26fea36fe756fe466fe186f,
        0xdea6fdbc6fd8e6fd616fd336fd066fcd96fcac6fc7f6fc526fc256fbf96fbcc6,
        0xfba06fb746fb486fb1c6faf06fac56fa996fa6e6fa436fa186f9ed6f9c26f998,
        0x6f96d6f9436f9186f8ee6f8c46f89b6f8716f8476f81e6f7f46f7cb6f7a26f77,
        0x96f7506f7276f6ff6f6d66f6ae6f6866f65e6f6366f60e6f5e66f5be6f5976f5,
        0x6f6f5486f5216f4fa6f4d36f4ac6f4856f45f6f4386f4126f3eb6f3c56f39f6f,
        0x3796f3536f32e6f3086f2e36f2bd6f2986f2736f24e6f2296f2046f1df6f1ba6,
        0xf1966f1726f14d6f1296f1056f0e16f0bd6f0996f0756f0526f02e6f00b6efe8,
        0x6efc46efa16ef7e6ef5b6ef396ef166eef36eed16eeae6ee8c6ee6a6ee486ee2,
        0x66ee046ede26edc06ed9f6ed7d6ed5c6ed3a6ed196ecf86ecd76ecb66ec956ec,
        0x746ec536ec336ec126ebf26ebd16ebb16eb916eb716eb516eb316eb116eaf26e,
        0xad26eab26ea936ea746ea546ea356ea166e9f76e9d86e9b96e99a6e97c6e95d6,
        0xe93f6e9206e9026e8e46e8c56e8a76e8896e86b6e84e6e8306e8126e7f56e7d7,
        0x6e7ba6e79c6e77f6e7626e7456e7286e70b6e6ee6e6d16e6b46e6986e67b6e65,
        0xf6e6426e6266e60a6e5ee6e5d16e5b56e59a6e57e6e5626e5466e52b6e50f6e4,
        0xf46e4d86e4bd6e4a26e4866e46b6e4506e4356e41a6e4006e3e56e3ca6e3b06e,
        0x3956e37b6e3606e3466e32c6e3126e2f86e2de6e2c46e2aa6e2906e2776e25d6,
        0xe2436e22a6e2106e1f76e1de6e1c56e1ab6e1926e1796e1606e1476e12f6e116,
        0x6e0fd6e0e56e0cc6e0b46e09b6e0836e06b6e0536e03a6e0226e00a6dff36dfd,
        0xb6dfc36dfab6df946df7c6df646df4d6df366df1e6df076def06ded96dec26de,
        0xab6de946de7d6de666de4f6de396de226de0c6ddf56dddf6ddc86ddb26dd9c6d,
        0xd866dd706dd596dd446dd2e6dd186dd026dcec6dcd76dcc16dcab6dc966dc816,
        0xdc6b6dc566dc416dc2c6dc166dc016dbec6dbd86dbc36dbae6db996db846db70,
        0x6db5b6db476db326db1e6db0a6daf56dae16dacd6dab96daa56da916da7d6da6,
        0x96da566da426da2e6da1b6da076d9f36d9e06d9cd6d9b96d9a66d9936d9806d9,
        0x6d6d95a6d9476d9346d9216d90e6d8fb6d8e96d8d66d8c46d8b16d89f6d88c6d,
        0x87a6d8686d8556d8436d8316d81f6d80d6d7fb6d7e96d7d76d7c66d7b46d7a26,
        0xd7916d77f6d76e6d75c6d74b6d7396d7286d7176d7066d6f56d6e46d6d36d6c2,
        0x6d6b16d6a06d68f6d67e6d66e6d65d6d64d6d63c6d62c6d61b6d60b6d5fb6d5e,
        0xa6d5da6d5ca6d5ba6d5aa6d59a6d58a6d57a6d56a6d55b6d54b6d53b6d52c6d5,
        0x1c6d50d6d4fd6d4ee6d4de6d4cf6d4c06d4b16d4a26d4936d4846d4756d4666d,
        0x4576d4486d4396d42b6d41c6d40d6d3ff6d3f06d3e26d3d46d3c56d3b76d3a96,
        0xd39b6d38c6d37e6d3706d3626d3556d3476d3396d32b6d31d6d3106d3026d2f5,
        0x6d2e76d2da6d2cc6d2bf6d2b26d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d2306d2236d2166d2096d1fd6d1f06d1e46d1d76d1cb6d1bf6d1b36d1,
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
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf16ccec6c,
        0xce66cce16ccdd6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb36ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7e7cf7e70e7e59a7e38d7e1057de277db0b7d7c67d4737d1187cdc17ca797c74,
        0x47c4217c1137be1c7bb3d7b8767b5c57b3297b0a17ae2f7abd17a9837a7477a5,
        0x1c7a3017a0f579ef779d0679b237994d79782795c37940e79263790c378f2c78,
        0xd9e78c1978a9c78926787b978653784f47839c7824a780ff77fba77e7a77d407,
        0x7c0c77add779b37788e7776e776527753b77428773197720f771087700576f06,
        0x76e0b76d1376c1e76b2d76a3f769557686d76788766a7765c8764eb764127633,
        0xb7626776195760c675ff975f2f75e6775da175cdd75c1b75b5c75a9e759e3759,
        0x2975872757bc7570875656755a5754f77544a7539f752f67524e751a77510275,
        0x05f74fbd74f1d74e7e74de174d4574caa74c1174b7974ae274a4d749b8749257,
        0x48947480374774746e674658745cc74542744b87442f743a7743217429b74217,
        0x74193741107408f7400e73f8e73f0f73e9173e1473d9873d1d73ca273c2973bb,
        0x073b3873ac173a4b739d573961738ed73879738077379573724736b473645735,
        0xd673568734fa7348d73421733b67334b732e1732787320f731a77313f730d873,
        0x0727300c72fa772f4272ede72e7b72e1872db672d5472cf372c9272c3272bd37,
        0x2b7472b1572ab772a5a729fd729a072944728e97288e72833727d97278072726,
        0x726ce726767261e725c67257072519724c37246e72419723c4723707231c722c,
        0x87227572223721d07217e7212d720dc7208b7203b71feb71f9c71f4c71efe71e,
        0xaf71e6171e1371dc671d7971d2c71ce071c9471c4971bfd71bb271b6871b1e71,
        0xad471a8a71a41719f8719af719677191f718d7718907184971802717bc717757,
        0x172f716ea716a5716607161b715d6715927154e7150b714c87148571442713ff,
        0x713bd7137b7133a712f8712b77127671235711f5711b57117571136710f6710b,
        0x7710787103a70ffb70fbd70f7f70f4170f0470ec770e8a70e4d70e1170dd470d,
        0x9870d5d70d2170ce670caa70c7070c3570bfa70bc070b8670b4c70b1370ad970,
        0xaa070a6770a2e709f6709bd709857094d70915708de708a67086f70838708017,
        0x07cb707947075e70728706f2706bd70687706527061d705e8705b37057f7054a,
        0x70516704e2704ae7047b7044770414703e1703ae7037b7034870316702e4702b,
        0x2702807024e7021c701eb701ba701887015770127700f6700c67009570065700,
        0x35700056ffd66ffa66ff776ff476ff186feea6febb6fe8c6fe5e6fe2f6fe016f,
        0xdd36fda56fd786fd4a6fd1c6fcef6fcc26fc956fc686fc3b6fc0f6fbe26fbb66,
        0xfb8a6fb5e6fb326fb066fadb6faaf6fa846fa586fa2d6fa026f9d86f9ad6f982,
        0x6f9586f92e6f9036f8d96f8af6f8866f85c6f8326f8096f7e06f7b76f78e6f76,
        0x56f73c6f7136f6eb6f6c26f69a6f6726f64a6f6226f5fa6f5d26f5aa6f5836f5,
        0x5c6f5346f50d6f4e66f4bf6f4996f4726f44b6f4256f3ff6f3d86f3b26f38c6f,
        0x3666f3416f31b6f2f56f2d06f2ab6f2856f2606f23b6f2166f1f26f1cd6f1a86,
        0xf1846f15f6f13b6f1176f0f36f0cf6f0ab6f0876f0646f0406f01d6eff96efd6,
        0x6efb36ef906ef6d6ef4a6ef276ef056eee26eec06ee9d6ee7b6ee596ee376ee1,
        0x56edf36edd16edaf6ed8e6ed6c6ed4b6ed2a6ed086ece76ecc66eca56ec846ec,
        0x646ec436ec226ec026ebe26ebc16eba16eb816eb616eb416eb216eb016eae26e,
        0xac26eaa36ea836ea646ea456ea256ea066e9e76e9c96e9aa6e98b6e96c6e94e6,
        0xe92f6e9116e8f36e8d46e8b66e8986e87a6e85c6e83f6e8216e8036e7e66e7c8,
        0x6e7ab6e78e6e7706e7536e7366e7196e6fc6e6df6e6c36e6a66e6896e66d6e65,
        0x06e6346e6186e5fc6e5df6e5c36e5a76e58c6e5706e5546e5386e51d6e5016e4,
        0xe66e4ca6e4af6e4946e4796e45e6e4436e4286e40d6e3f26e3d86e3bd6e3a26e,
        0x3886e36e6e3536e3396e31f6e3056e2eb6e2d16e2b76e29d6e2836e26a6e2506,
        0xe2376e21d6e2046e1ea6e1d16e1b86e19f6e1866e16d6e1546e13b6e1226e10a,
        0x6e0f16e0d86e0c06e0a86e08f6e0776e05f6e0476e02e6e0166dffe6dfe76dfc,
        0xf6dfb76df9f6df886df706df596df416df2a6df136defb6dee46decd6deb66de,
        0x9f6de886de716de5b6de446de2d6de176de006ddea6ddd36ddbd6dda76dd916d,
        0xd7b6dd646dd4e6dd396dd236dd0d6dcf76dce16dccc6dcb66dca16dc8b6dc766,
        0xdc616dc4b6dc366dc216dc0c6dbf76dbe26dbcd6dbb86dba46db8f6db7a6db66,
        0x6db516db3d6db286db146db006daeb6dad76dac36daaf6da9b6da876da736da5,
        0xf6da4c6da386da246da116d9fd6d9ea6d9d66d9c36d9b06d99d6d9896d9766d9,
        0x636d9506d93d6d92a6d9186d9056d8f26d8df6d8cd6d8ba6d8a86d8956d8836d,
        0x8716d85e6d84c6d83a6d8286d8166d8046d7f26d7e06d7ce6d7bd6d7ab6d7996,
        0xd7886d7766d7656d7536d7426d7316d7206d70e6d6fd6d6ec6d6db6d6ca6d6b9,
        0x6d6a86d6986d6876d6766d6656d6556d6446d6346d6236d6136d6036d5f26d5e,
        0x26d5d26d5c26d5b26d5a26d5926d5826d5726d5626d5536d5436d5336d5246d5,
        0x146d5056d4f66d4e66d4d76d4c86d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x4506d4416d4326d4236d4156d4066d3f86d3e96d3db6d3cc6d3be6d3b06d3a26,
        0xd3946d3856d3776d3696d35b6d34e6d3406d3326d3246d3176d3096d2fb6d2ee,
        0x6d2e06d2d36d2c66d2b86d2ab6d29e6d2916d2846d2766d2696d25c6d2506d24,
        0x36d2366d2296d21c6d2106d2036d1f76d1ea6d1de6d1d16d1c56d1b96d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1416d1356d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0556d04a6d03f6d0356d02a6d0206d0156d00b6d0016cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf936cf896cf7f6cf7,
        0x66cf6c6cf626cf596cf506cf466cf3d6cf346cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee36ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce756ce6c6ce646ce5c6ce546ce4d6ce456ce3d6ce356ce2d6,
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

private def grid := tile 147 218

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
        checkHeight grid (reachTick 147 218) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 218 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 218 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 218 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 218 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P218
