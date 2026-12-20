import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7de7c77a7c6d67c5f67c4df7c39c7c2297c0967bee57bd1a7bb3c7b95,
        0x37b75f7b5637b3637b1647af667ad6b7ab747a9807a7947a5b07a3d27a1fa7a0,
        0x2b79e6479ca479aec7993c79794795f47945c792cb7914278fbe78e4378cce78,
        0xb60789f9788977873c785e6784987834e78209780ca77f9177e5c77d2c77c017,
        0x7ada779b87789b777827766d7755b7744e773457723f7713d7703f76f4476e4c,
        0x76d5876c6776b7976a8e769a6768c1767df766ff7662276548764707639b762c,
        0x9761f87612b7605f75f9675ecf75e0a75d4775c8675bc875b0b75a5075997758,
        0xe07582b75778756c67561675568754bc7541175368752c07521a75175750d275,
        0x03074f9074ef274e5474db874d1d74c8474bec74b5574ac074a2c74999749077,
        0x4876747e774758746cb7463f745b47452a744a174419743927430d7428874204,
        0x74181740ff7407e73ffe73f7f73f0173e8473e0773d8c73d1173c9773c1e73ba,
        0x673b2e73ab873a42739cd73959738e573873738017378f7371f736af73640735,
        0xd273564734f77348a7341f733b473349732df732767320e731a67313f730d873,
        0x0727300d72fa872f4372ee072e7d72e1a72db872d5672cf672c9572c3572bd67,
        0x2b7772b1972abb72a5e72a01729a572949728ee7289372838727de727857272c,
        0x726d47267c72624725cd7257672520724ca7247572420723cb7237772323722d,
        0x07227d7222a721d87218672135720e4720947204371ff471fa471f5571f0671e,
        0xb871e6a71e1d71dcf71d8271d3671cea71c9e71c5271c0771bbc71b7271b2871,
        0xade71a9471a4b71a02719b97197171929718e27189a718537180d717c6717807,
        0x173a716f5716af7166b71626715e17159d7155a71516714d3714907144d7140b,
        0x713c9713877134571304712c2712827124171201711c1711817114171102710c,
        0x371084710457100770fc970f8b70f4d70f1070ed370e9670e5970e1d70de070d,
        0xa470d6970d2d70cf270cb770c7c70c4170c0770bcc70b9270b5870b1f70ae570,
        0xaac70a7370a3a70a02709ca709917095970922708ea708b37087c708457080e7,
        0x07d7707a17076b70735706ff706c9706947065e70629705f4705c07058b70557,
        0x70523704ef704bb704877045470420703ed703ba703877035570322702f0702b,
        0xe7028c7025a70229701f7701c670195701647013370103700d2700a270072700,
        0x42700126ffe26ffb36ff836ff546ff256fef66fec76fe996fe6a6fe3c6fe0e6f,
        0xde06fdb26fd846fd566fd296fcfc6fcce6fca16fc746fc486fc1b6fbef6fbc26,
        0xfb966fb6a6fb3e6fb126fae76fabb6fa906fa656fa3a6fa0f6f9e46f9b96f98f,
        0x6f9646f93a6f9106f8e66f8bc6f8926f8686f83f6f8156f7ec6f7c36f79a6f77,
        0x16f7486f71f6f6f76f6ce6f6a66f67e6f6566f62e6f6066f5de6f5b66f58f6f5,
        0x686f5406f5196f4f26f4cb6f4a46f47e6f4576f4316f40a6f3e46f3be6f3986f,
        0x3726f34c6f3276f3016f2dc6f2b66f2916f26c6f2476f2226f1fd6f1d86f1b46,
        0xf18f6f16b6f1476f1226f0fe6f0da6f0b66f0936f06f6f04b6f0286f0056efe1,
        0x6efbe6ef9b6ef786ef556ef336ef106eeed6eecb6eea86ee866ee646ee426ee2,
        0x06edfe6eddc6edbb6ed996ed776ed566ed356ed136ecf26ecd16ecb06ec8f6ec,
        0x6f6ec4e6ec2d6ec0d6ebed6ebcc6ebac6eb8c6eb6c6eb4c6eb2c6eb0c6eaed6e,
        0xacd6eaad6ea8e6ea6f6ea4f6ea306ea116e9f26e9d36e9b46e9966e9776e9586,
        0xe93a6e91c6e8fd6e8df6e8c16e8a36e8856e8676e8496e82b6e80e6e7f06e7d3,
        0x6e7b56e7986e77b6e75e6e7406e7236e7076e6ea6e6cd6e6b06e6946e6776e65,
        0xb6e63e6e6226e6066e5ea6e5ce6e5b26e5966e57a6e55e6e5426e5276e50b6e4,
        0xf06e4d46e4b96e49e6e4836e4686e44d6e4326e4176e3fc6e3e16e3c76e3ac6e,
        0x3926e3776e35d6e3436e3296e30e6e2f46e2da6e2c16e2a76e28d6e2736e25a6,
        0xe2406e2276e20d6e1f46e1db6e1c16e1a86e18f6e1766e15d6e1446e12c6e113,
        0x6e0fa6e0e26e0c96e0b16e0986e0806e0686e0506e0386e0206e0086dff06dfd,
        0x86dfc06dfa86df916df796df626df4a6df336df1c6df046deed6ded66debf6de,
        0xa86de916de7a6de646de4d6de366de206de096ddf36dddc6ddc66ddb06dd996d,
        0xd836dd6d6dd576dd416dd2b6dd156dd006dcea6dcd46dcbf6dca96dc946dc7e6,
        0xdc696dc546dc3f6dc296dc146dbff6dbea6dbd56dbc16dbac6db976db826db6e,
        0x6db596db456db306db1c6db086daf36dadf6dacb6dab76daa36da8f6da7b6da6,
        0x76da546da406da2c6da196da056d9f26d9de6d9cb6d9b86d9a46d9916d97e6d9,
        0x6b6d9586d9456d9326d91f6d90c6d8fa6d8e76d8d46d8c26d8af6d89d6d88b6d,
        0x8786d8666d8546d8426d8306d81e6d80c6d7fa6d7e86d7d66d7c46d7b26d7a16,
        0xd78f6d77e6d76c6d75b6d7496d7386d7276d7166d7046d6f36d6e26d6d16d6c0,
        0x6d6af6d69f6d68e6d67d6d66c6d65c6d64b6d63b6d62a6d61a6d60a6d5f96d5e,
        0x96d5d96d5c96d5b96d5a96d5996d5896d5796d5696d5596d54a6d53a6d52b6d5,
        0x1b6d50c6d4fc6d4ed6d4dd6d4ce6d4bf6d4b06d4a16d4926d4836d4746d4656d,
        0x4566d4476d4386d42a6d41b6d40c6d3fe6d3ef6d3e16d3d36d3c46d3b66d3a86,
        0xd39a6d38c6d37e6d3706d3626d3546d3466d3386d32a6d31d6d30f6d3016d2f4,
        0x6d2e66d2d96d2cb6d2be6d2b16d2a46d2966d2896d27c6d26f6d2626d2556d24,
        0x86d23c6d22f6d2226d2156d2096d1fc6d1f06d1e36d1d76d1ca6d1be6d1b26d1,
        0xa66d19a6d18d6d1816d1756d1696d15d6d1526d1466d13a6d12e6d1236d1176d,
        0x10c6d1006d0f56d0e96d0de6d0d36d0c76d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0646d05a6d04f6d0446d03a6d02f6d0256d01a6d0106d0056cffb,
        0x6cff16cfe76cfdd6cfd26cfc86cfbe6cfb46cfab6cfa16cf976cf8d6cf846cf7,
        0xa6cf706cf676cf5d6cf546cf4a6cf416cf386cf2f6cf256cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee76cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce996c,
        0xe916ce896ce816ce786ce706ce686ce606ce586ce506ce486ce416ce396ce316,
        0xce296ce226ce1a6ce136ce0b6ce046cdfc6cdf56cdee6cde76cde06cdd86cdd1,
        0x6cdca6cdc36cdbd6cdb66cdaf6cda86cda16cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
        0x2c6cd266cd216cd1b6cd166cd106cd0b6cd056cd006ccfb6ccf66ccf06cceb6c,
        0xce66cce16ccdc6ccd86ccd36ccce6ccc96ccc56ccc06ccbb6ccb76ccb26ccae6,
        0xccaa6cca56cca16cc9d6cc996cc956cc916cc8d6cc896cc856cc816cc7d6cc7a,
        0x6cc766cc726cc6f6cc6b6cc686cc656cc616cc5e6cc5b6cc586cc546cc516cc4,
        0xe6cc4b6cc496cc466cc436cc406cc3e6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7ef7c7ac7c7287c6657c5697c43c7c2e07c15d7bfba7bdfc7bc287ba447b85,
        0x57b65d7b45f7b2607b0617ae647ac6b7aa767a8877a69f7a4bd7a2e27a10f79f,
        0x4479d8179bc579a1179865796c17952679391792047907e78efe78d8678c1578,
        0xaaa78946787e87868f7853d783f1782aa781687802c77ef577dc377c9577b6c7,
        0x7a48779297780d776f6775e3774d4773c8772c1771bd770bd76fc176ec776dd1,
        0x76cdf76bef76b0376a19769337684f7676e76690765b5764dc76405763317626,
        0x076191760c475ffa75f3275e6c75da875ce675c2675b6975aad759f37593b758,
        0x85757d17571f7566e755bf7551275466753bc753137526d751c7751237508174,
        0xfe074f4174ea374e0674d6a74cd174c3874ba074b0a74a75749e27494f748be7,
        0x482e7479f7471174685745f97456f744e57445d743d67434f742ca74246741c2,
        0x74140740bf7403e73fbe73f4073ec273e4573dc973d4e73cd473c5a73be273b6,
        0xa73af373a7d73a07739937391f738ac73839737c873757736e77367773609735,
        0x9b7352d734c073454733e97337e73314732ab73242731da731727310b730a573,
        0x03f72fda72f7572f1172eae72e4b72de972d8772d2672cc572c6572c0572ba67,
        0x2b4872aea72a8c72a2f729d3729777291b728c0728657280b727b27275872700,
        0x726a772650725f8725a17254b724f57249f7244a723f5723a17234d722f9722a,
        0x67225472201721af7215e7210d720bc7206b7201b71fcc71f7d71f2e71edf71e,
        0x9171e4371df671da971d5c71d1071cc471c7871c2d71be271b9771b4d71b0371,
        0xab971a6f71a26719de719957194d71905718be7187771830717e9717a37175d7,
        0x1717716d27168d7164871604715bf7157b71538714f4714b17146e7142c713ea,
        0x713a87136671324712e3712a27126171221711e1711a17116171121710e2710a,
        0x3710657102670fe870faa70f6c70f2f70ef170eb470e7870e3b70dff70dc270d,
        0x8770d4b70d0f70cd470c9970c5e70c2470be970baf70b7570b3c70b0270ac970,
        0xa9070a5770a1e709e6709ad709757093d70906708ce708977086070829707f27,
        0x07bc70786707507071a706e4706ae70679706447060f705da705a5705717053d,
        0x70509704d5704a17046d7043a70407703d4703a17036e7033c70309702d7702a,
        0x5702737024270210701df701ad7017c7014c7011b700ea700ba7008a7005a700,
        0x2a6fffa6ffca6ff9b6ff6c6ff3c6ff0d6fedf6feb06fe816fe536fe256fdf76f,
        0xdc96fd9b6fd6d6fd406fd126fce56fcb86fc8b6fc5e6fc316fc056fbd86fbac6,
        0xfb806fb546fb286fafd6fad16faa66fa7a6fa4f6fa246f9f96f9ce6f9a46f979,
        0x6f94f6f9256f8fb6f8d16f8a76f87d6f8536f82a6f8006f7d76f7ae6f7856f75,
        0xc6f7336f70b6f6e26f6ba6f6926f66a6f6426f61a6f5f26f5ca6f5a36f57b6f5,
        0x546f52d6f5066f4df6f4b86f4916f46a6f4446f41e6f3f76f3d16f3ab6f3856f,
        0x35f6f3396f3146f2ee6f2c96f2a46f27e6f2596f2346f20f6f1eb6f1c66f1a26,
        0xf17d6f1596f1356f1106f0ec6f0c86f0a56f0816f05d6f03a6f0166eff36efd0,
        0x6efad6ef8a6ef676ef446ef216eeff6eedc6eeba6ee976ee756ee536ee316ee0,
        0xf6eded6edcb6edaa6ed886ed676ed456ed246ed036ece26ecc16eca06ec7f6ec,
        0x5e6ec3e6ec1d6ebfd6ebdc6ebbc6eb9c6eb7c6eb5c6eb3c6eb1c6eafc6eadd6e,
        0xabd6ea9e6ea7e6ea5f6ea406ea216ea026e9e36e9c46e9a56e9866e9686e9496,
        0xe92b6e90c6e8ee6e8d06e8b26e8946e8766e8586e83a6e81d6e7ff6e7e16e7c4,
        0x6e7a76e7896e76c6e74f6e7326e7156e6f86e6db6e6bf6e6a26e6856e6696e64,
        0xc6e6306e6146e5f86e5dc6e5c06e5a46e5886e56c6e5506e5356e5196e4fe6e4,
        0xe26e4c76e4ac6e4906e4756e45a6e43f6e4246e40a6e3ef6e3d46e3ba6e39f6e,
        0x3856e36a6e3506e3366e31c6e3016e2e76e2cd6e2b46e29a6e2806e2666e24d6,
        0xe2336e21a6e2016e1e76e1ce6e1b56e19c6e1836e16a6e1516e1386e11f6e107,
        0x6e0ee6e0d56e0bd6e0a56e08c6e0746e05c6e0446e02c6e0146dffc6dfe46dfc,
        0xc6dfb46df9d6df856df6d6df566df3f6df276df106def96dee26decb6deb46de,
        0x9d6de866de6f6de586de426de2b6de146ddfe6dde76ddd16ddbb6dda46dd8e6d,
        0xd786dd626dd4c6dd366dd206dd0b6dcf56dcdf6dcca6dcb46dc9f6dc896dc746,
        0xdc5e6dc496dc346dc1f6dc0a6dbf56dbe06dbcb6dbb66dba16db8d6db786db64,
        0x6db4f6db3b6db266db126dafe6dae96dad56dac16daad6da996da856da716da5,
        0xe6da4a6da366da226da0f6d9fb6d9e86d9d56d9c16d9ae6d99b6d9886d9756d9,
        0x616d94e6d93c6d9296d9166d9036d8f06d8de6d8cb6d8b96d8a66d8946d8816d,
        0x86f6d85d6d84b6d8396d8276d8156d8036d7f16d7df6d7cd6d7bb6d7aa6d7986,
        0xd7866d7756d7636d7526d7416d72f6d71e6d70d6d6fc6d6eb6d6da6d6c96d6b8,
        0x6d6a76d6966d6856d6756d6646d6546d6436d6336d6226d6126d6016d5f16d5e,
        0x16d5d16d5c16d5b16d5a16d5916d5816d5716d5616d5526d5426d5326d5236d5,
        0x136d5046d4f46d4e56d4d66d4c76d4b76d4a86d4996d48a6d47b6d46c6d45d6d,
        0x44f6d4406d4316d4226d4146d4056d3f76d3e86d3da6d3cc6d3bd6d3af6d3a16,
        0xd3936d3856d3776d3696d35b6d34d6d33f6d3316d3236d3166d3086d2fb6d2ed,
        0x6d2e06d2d26d2c56d2b76d2aa6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x26d2356d2286d21c6d20f6d2026d1f66d1e96d1dd6d1d16d1c46d1b86d1ac6d1,
        0xa06d1936d1876d17b6d16f6d1636d1586d14c6d1406d1346d1296d11d6d1116d,
        0x1066d0fa6d0ef6d0e36d0d86d0cd6d0c26d0b66d0ab6d0a06d0956d08a6d07f6,
        0xd0756d06a6d05f6d0546d04a6d03f6d0346d02a6d01f6d0156d00b6d0006cff6,
        0x6cfec6cfe26cfd76cfcd6cfc36cfb96cfb06cfa66cf9c6cf926cf886cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ced96ced16cec86cebf6ceb76ceae6cea66ce9e6ce956c,
        0xe8d6ce856ce7c6ce746ce6c6ce646ce5c6ce546ce4c6ce446ce3d6ce356ce2d6,
        0xce266ce1e6ce166ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdab6cda56cd9e6cd976cd916cd8a6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 210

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
        checkHeight grid (reachTick 147 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 210 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 210 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 210 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 210 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 210 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 210 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P210
