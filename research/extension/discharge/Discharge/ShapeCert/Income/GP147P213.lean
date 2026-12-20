import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3ce7d33a7d2497d1047cf767cdb07cbb07c98f7c74f7c4f97c2957c02,
        0xd7bdc27bb567b8ee7b6907b4387b1ec7afaa7ad727ab467a9287a7147a50b7a3,
        0x0e7a11d79f3779d5c79b8a799c37980779655794ab7930b7917278fe378e5c78,
        0xcdc78b64789f37888a78727785cb7847578325781dc7809877f5a77e2177ced7,
        0x7bbe77a957797077850777347761c77509773fa772ef771e8770e576fe576ee9,
        0x76df076cfb76c0876b1a76a2e769457685f7677d7669d765c0764e57640d7633,
        0x87626576194760c675ffb75f3175e6a75da575ce275c2275b6375aa6759ec759,
        0x337587c757c77571475663755b37550575459753ae753057525e751b87511475,
        0x07174fcf74f3074e9174df474d5874cbe74c2574b8d74af774a62749ce7493b7,
        0x48a9748197478a746fc7466f745e374559744cf74446743bf74338742b37422f,
        0x741ab74129740a77402673fa773f2873eaa73e2d73db173d3673cbc73c4273bc,
        0x973b5173ada73a64739ef7397a739067389373821737af7373e736ce7365e735,
        0xef7358173514734a77343b733d073365732fb7329273229731c173159730f273,
        0x08c7302672fc172f5c72ef872e9572e3272dd072d6e72d0d72cac72c4c72bec7,
        0x2b8d72b2f72ad172a7372a16729ba7295e72902728a77284c727f27279972740,
        0x726e77268f72637725e07258972532724dc7248772431723dd7238872334722e,
        0x17228e7223b721e97219772146720f4720a4720537200371fb471f6571f1671e,
        0xc771e7971e2b71dde71d9171d4471cf871cac71c6071c1571bca71b7f71b3571,
        0xaeb71aa271a5871a0f719c77197e71936718ee718a77186071819717d37178c7,
        0x174671701716bb7167671632715ed715a97156571521714de7149b7145871416,
        0x713d371391713507130e712cd7128c7124b7120b711cb7118b7114b7110c710c,
        0xd7108e7104f7101170fd370f9570f5770f1970edc70e9f70e6270e2670dea70d,
        0xad70d7270d3670cfb70cbf70c8470c4a70c0f70bd570b9b70b6170b2770aee70,
        0xab470a7b70a4370a0a709d2709997096170929708f2708ba708837084c708157,
        0x07df707a8707727073c70706706d07069b7066570630705fb705c7705927055e,
        0x70529704f5704c17048e7045a70427703f4703c17038e7035b70329702f7702c,
        0x470292702617022f701fd701cc7019b7016a7013970108700d8700a870077700,
        0x47700186ffe86ffb86ff896ff5a6ff2a6fefb6fecd6fe9e6fe6f6fe416fe136f,
        0xde56fdb76fd896fd5c6fd2e6fd016fcd46fca66fc7a6fc4d6fc206fbf46fbc76,
        0xfb9b6fb6f6fb436fb176faec6fac06fa956fa696fa3e6fa136f9e86f9be6f993,
        0x6f9696f93e6f9146f8ea6f8c06f8966f86c6f8436f8196f7f06f7c76f79e6f77,
        0x56f74c6f7236f6fb6f6d26f6aa6f6826f65a6f6326f60a6f5e26f5ba6f5936f5,
        0x6b6f5446f51d6f4f66f4cf6f4a86f4816f45b6f4346f40e6f3e86f3c26f39c6f,
        0x3766f3506f32a6f3056f2df6f2ba6f2946f26f6f24a6f2256f2016f1dc6f1b76,
        0xf1936f16e6f14a6f1266f1026f0de6f0ba6f0966f0726f04f6f02b6f0086efe5,
        0x6efc16ef9e6ef7b6ef586ef366ef136eef06eece6eeab6ee896ee676ee456ee2,
        0x36ee016eddf6edbd6ed9c6ed7a6ed596ed376ed166ecf56ecd46ecb36ec926ec,
        0x716ec516ec306ec106ebef6ebcf6ebaf6eb8e6eb6e6eb4e6eb2f6eb0f6eaef6e,
        0xacf6eab06ea906ea716ea526ea336ea146e9f56e9d66e9b76e9986e9796e95b6,
        0xe93c6e91e6e9006e8e16e8c36e8a56e8876e8696e84b6e82e6e8106e7f26e7d5,
        0x6e7b76e79a6e77d6e7606e7436e7266e7096e6ec6e6cf6e6b26e6966e6796e65,
        0xd6e6406e6246e6086e5ec6e5d06e5b46e5986e57c6e5606e5446e5296e50d6e4,
        0xf26e4d66e4bb6e4a06e4856e46a6e44f6e4346e4196e3fe6e3e36e3c96e3ae6e,
        0x3946e3796e35f6e3446e32a6e3106e2f66e2dc6e2c26e2a86e28f6e2756e25b6,
        0xe2426e2286e20f6e1f56e1dc6e1c36e1aa6e1916e1786e15f6e1466e12d6e114,
        0x6e0fc6e0e36e0cb6e0b26e09a6e0826e0696e0516e0396e0216e0096dff16dfd,
        0x96dfc26dfaa6df926df7b6df636df4c6df346df1d6df066deef6ded76dec06de,
        0xa96de926de7c6de656de4e6de376de216de0a6ddf46dddd6ddc76ddb16dd9b6d,
        0xd846dd6e6dd586dd426dd2c6dd176dd016dceb6dcd56dcc06dcaa6dc956dc806,
        0xdc6a6dc556dc406dc2b6dc156dc006dbeb6dbd66dbc26dbad6db986db836db6f,
        0x6db5a6db466db316db1d6db096daf46dae06dacc6dab86daa46da906da7c6da6,
        0x86da556da416da2d6da1a6da066d9f36d9df6d9cc6d9b96d9a56d9926d97f6d9,
        0x6c6d9596d9466d9336d9206d90d6d8fb6d8e86d8d56d8c36d8b06d89e6d88b6d,
        0x8796d8676d8556d8426d8306d81e6d80c6d7fa6d7e86d7d76d7c56d7b36d7a16,
        0xd7906d77e6d76d6d75b6d74a6d7396d7276d7166d7056d6f46d6e36d6d26d6c1,
        0x6d6b06d69f6d68e6d67e6d66d6d65c6d64c6d63b6d62b6d61b6d60a6d5fa6d5e,
        0xa6d5da6d5c96d5b96d5a96d5996d5896d57a6d56a6d55a6d54a6d53b6d52b6d5,
        0x1c6d50c6d4fd6d4ed6d4de6d4cf6d4bf6d4b06d4a16d4926d4836d4746d4656d,
        0x4566d4486d4396d42a6d41c6d40d6d3fe6d3f06d3e26d3d36d3c56d3b76d3a86,
        0xd39a6d38c6d37e6d3706d3626d3546d3466d3386d32b6d31d6d30f6d3026d2f4,
        0x6d2e76d2d96d2cc6d2bf6d2b16d2a46d2976d28a6d27d6d2706d2636d2566d24,
        0x96d23c6d22f6d2226d2166d2096d1fd6d1f06d1e46d1d76d1cb6d1be6d1b26d1,
        0xa66d19a6d18e6d1826d1766d16a6d15e6d1526d1466d13a6d12f6d1236d1176d,
        0x10c6d1006d0f56d0e96d0de6d0d36d0c86d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0656d05a6d04f6d0446d03a6d02f6d0256d01a6d0106d0066cffb,
        0x6cff16cfe76cfdd6cfd36cfc96cfbf6cfb56cfab6cfa16cf976cf8d6cf846cf7,
        0xa6cf716cf676cf5d6cf546cf4b6cf416cf386cf2f6cf266cf1c6cf136cf0a6cf,
        0x016cef86cef06cee76cede6ced56cecd6cec46cebb6ceb36ceaa6cea26ce9a6c,
        0xe916ce896ce816ce796ce706ce686ce606ce586ce506ce496ce416ce396ce316,
        0xce2a6ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd96cdd1,
        0x6cdca6cdc46cdbd6cdb66cdaf6cda86cda26cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd686cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf16cceb6c,
        0xce66cce16ccdc6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3e77d3847d2c17d1a57d03b7ce907ccac7ca9b7c86a7c61e7c3c17c15b7bef,
        0x17bc867ba1c7b7b97b55e7b30d7b0c67ae897ac577aa327a8197a60b7a4087a2,
        0x127a02679e4679c7079aa4798e27972b7957d793d87923c790a878f1d78d9978,
        0xc1e78aaa7893d787d6786777851e783cc7827f7813877ff777ebc77d8577c547,
        0x7b2877a01778df777c1776a77759277481773747726b771657706476f6676e6b,
        0x76d7476c8176b9076aa3769b9768d2767ed7670c7662d7655276478763a2762c,
        0xe761fc7612d7606075f9575ecd75e0775d4375c8275bc275b0475a497598f758,
        0xd7758217576d756bb7560a7555c754af7540375359752b17520a75165750c275,
        0x02074f7f74ee074e4274da674d0b74c7174bd974b4274aac74a1774984748f27,
        0x4861747d174743746b5746297459e745147448a744027437b742f574271741ed,
        0x7416a740e87406773fe673f6773ee973e6b73def73d7373cf873c7f73c0573b8,
        0xd73b1673a9f73a29739b473940738cc7385a737e873776737067369673627735,
        0xb87354a734dd73471734057339a73330732c67325d731f47318d73125730bf73,
        0x05972ff372f8e72f2a72ec672e6372e0172d9f72d3d72cdc72c7c72c1c72bbd7,
        0x2b5e72b0072aa272a45729e87298c72930728d47287a7281f727c57276c72713,
        0x726bb726637260b725b47255d72507724b17245c72407723b27235e7230b722b,
        0x77226472212721c07216e7211d720cc7207b7202b71fdc71f8c71f3d71eee71e,
        0xa071e5271e0571db871d6b71d1e71cd271c8671c3b71bf071ba571b5a71b1071,
        0xac671a7d71a34719eb719a27195a71912718cb718837183c717f6717af717697,
        0x1723716de71699716547160f715cb715877154371500714bc7147a71437713f5,
        0x713b2713717132f712ee712ad7126c7122b711eb711ab7116b7112c710ec710a,
        0xd7106e7103070ff270fb470f7670f3870efb70ebe70e8170e4470e0870dcb70d,
        0x9070d5470d1870cdd70ca270c6770c2c70bf270bb870b7e70b4470b0a70ad170,
        0xa9870a5f70a26709ee709b57097d709457090e708d67089f7086870831707fa7,
        0x07c37078d7075770721706eb706b6706807064b70616705e1705ac7057870543,
        0x7050f704db704a870474704417040d703da703a7703757034270310702dd702a,
        0xb702797024870216701e5701b4701827015270121700f0700c07008f7005f700,
        0x2f700006ffd06ffa06ff716ff426ff136fee46feb56fe876fe586fe2a6fdfc6f,
        0xdce6fda06fd726fd456fd176fcea6fcbd6fc906fc636fc366fc0a6fbdd6fbb16,
        0xfb856fb596fb2d6fb016fad66faaa6fa7f6fa546fa296f9fe6f9d36f9a86f97e,
        0x6f9536f9296f8ff6f8d56f8ab6f8816f8586f82e6f8056f7db6f7b26f7896f76,
        0x06f7386f70f6f6e66f6be6f6966f66e6f6466f61e6f5f66f5ce6f5a76f57f6f5,
        0x586f5316f5096f4e26f4bc6f4956f46e6f4486f4216f3fb6f3d56f3af6f3896f,
        0x3636f33d6f3176f2f26f2cc6f2a76f2826f25d6f2386f2136f1ee6f1c96f1a56,
        0xf1806f15c6f1386f1146f0f06f0cc6f0a86f0846f0606f03d6f0196eff66efd3,
        0x6efb06ef8d6ef6a6ef476ef246ef026eedf6eebd6ee9a6ee786ee566ee346ee1,
        0x26edf06edce6edad6ed8b6ed6a6ed486ed276ed066ece56ecc46eca36ec826ec,
        0x616ec406ec206ebff6ebdf6ebbf6eb9f6eb7e6eb5e6eb3e6eb1f6eaff6eadf6e,
        0xac06eaa06ea816ea616ea426ea236ea046e9e56e9c66e9a76e9896e96a6e94c6,
        0xe92d6e90f6e8f06e8d26e8b46e8966e8786e85a6e83c6e81f6e8016e7e46e7c6,
        0x6e7a96e78b6e76e6e7516e7346e7176e6fa6e6dd6e6c16e6a46e6876e66b6e64,
        0xe6e6326e6166e5fa6e5de6e5c26e5a66e58a6e56e6e5526e5376e51b6e4ff6e4,
        0xe46e4c96e4ad6e4926e4776e45c6e4416e4266e40b6e3f16e3d66e3bb6e3a16e,
        0x3866e36c6e3526e3376e31d6e3036e2e96e2cf6e2b56e29b6e2826e2686e24e6,
        0xe2356e21b6e2026e1e96e1d06e1b66e19d6e1846e16b6e1526e13a6e1216e108,
        0x6e0f06e0d76e0be6e0a66e08e6e0756e05d6e0456e02d6e0156dffd6dfe56dfc,
        0xd6dfb66df9e6df866df6f6df576df406df296df116defa6dee36decc6deb56de,
        0x9e6de876de706de596de436de2c6de166ddff6dde96ddd26ddbc6dda66dd906d,
        0xd796dd636dd4d6dd376dd226dd0c6dcf66dce06dccb6dcb56dca06dc8a6dc756,
        0xdc606dc4a6dc356dc206dc0b6dbf66dbe16dbcc6dbb76dba26db8e6db796db65,
        0x6db506db3c6db276db136daff6daea6dad66dac26daae6da9a6da866da726da5,
        0xe6da4b6da376da236da106d9fc6d9e96d9d56d9c26d9af6d99c6d9886d9756d9,
        0x626d94f6d93c6d92a6d9176d9046d8f16d8df6d8cc6d8ba6d8a76d8956d8826d,
        0x8706d85e6d84c6d8396d8276d8156d8036d7f16d7e06d7ce6d7bc6d7aa6d7996,
        0xd7876d7766d7646d7536d7416d7306d71f6d70e6d6fd6d6eb6d6da6d6c96d6b9,
        0x6d6a86d6976d6866d6756d6656d6546d6446d6336d6236d6126d6026d5f26d5e,
        0x26d5d16d5c16d5b16d5a16d5916d5826d5726d5626d5526d5436d5336d5236d5,
        0x146d5046d4f56d4e66d4d66d4c76d4b86d4a96d49a6d48b6d47c6d46d6d45e6d,
        0x44f6d4406d4326d4236d4146d4066d3f76d3e96d3da6d3cc6d3be6d3af6d3a16,
        0xd3936d3856d3776d3696d35b6d34d6d33f6d3326d3246d3166d3096d2fb6d2ed,
        0x6d2e06d2d36d2c56d2b86d2ab6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x26d2366d2296d21c6d20f6d2036d1f66d1ea6d1dd6d1d16d1c56d1b86d1ac6d1,
        0xa06d1946d1886d17c6d1706d1646d1586d14c6d1406d1346d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d86d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d05f6d0546d04a6d03f6d0356d02a6d0206d0156d00b6d0006cff6,
        0x6cfec6cfe26cfd86cfce6cfc46cfba6cfb06cfa66cf9c6cf926cf896cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ceda6ced16cec86cec06ceb76ceaf6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce746ce6c6ce646ce5c6ce546ce4c6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8a6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd246cd1e6cd186cd136cd0d6cd086cd036ccfe6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 213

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
        checkHeight grid (reachTick 147 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 213 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 213 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 213 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 213 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 213 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 213 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 213 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P213
