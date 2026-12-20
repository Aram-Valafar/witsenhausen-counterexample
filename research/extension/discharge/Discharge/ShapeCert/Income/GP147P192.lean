import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffd77ff277fe177fc877fa977f8477f5777f2477eeb77eac77e6677e1,
        0xb77dca77d7377d1777cb677c4f77be577b7577b0177a8977a0d7798d7790a778,
        0x83777f97776c776dd7764a775b67751f77486773eb7734f772b0772107716f77,
        0x0cd7702a76f8576ee076e3a76d9476ced76c4576b9e76af676a4d769a5768fc7,
        0x6854767ac767047665c765b47650d76466763bf7631976273761ce7612976085,
        0x75fe275f3f75e9c75dfb75d5a75cb975c1a75b7b75add75a40759a3759077586,
        0xc757d275738756a07560875571754da75445753b07531d7528a751f775166750,
        0xd67504674fb774f2974e9c74e0f74d8474cf974c6f74be674b5d74ad574a4f74,
        0x9c874943748bf7483b747b874736746b474634745b474535744b674438743bb7,
        0x433f742c374249741cf74155740dc7406473fed73f7673f0073e8b73e1673da2,
        0x73d2f73cbc73c4a73bd873b6773af773a8873a19739aa7393c738cf73863737f,
        0x77378b73721736b67364d735e47357b73513734ab73445733de7337873313732,
        0xae7324a731e67318373120730be7305d72ffb72f9b72f3a72edb72e7b72e1d72,
        0xdbe72d6172d0372ca672c4a72bee72b9272b3772add72a8272a29729cf729767,
        0x291e728c67286e72817727c07276a72714726be7266972614725bf7256b72518,
        0x724c4724727241f723cd7237b7232a722d97228872238721e87219872149720f,
        0xa720ab7205d7200f71fc271f7571f2871edb71e8f71e4371df871dac71d6271d,
        0x1771ccd71c8371c3971bf071ba771b5e71b1571acd71a8671a3e719f7719b071,
        0x96971923718dd71897718517180c717c7717827173e716fa716b6716727162f7,
        0x15ec715a97156671524714e2714a07145f7141e713dd7139c7135b7131b712db,
        0x7129b7125c7121c711dd7119e7116071121710e3710a5710687102a70fed70fb,
        0x070f7370f3770efa70ebe70e8270e4770e0b70dd070d9570d5a70d2070ce570c,
        0xab70c7170c3770bfe70bc470b8b70b5270b1970ae170aa870a7070a3870a0170,
        0x9c9709927095a70923708ed708b6708807084970813707dd707a8707727073d7,
        0x0708706d37069e706697063570601705cc705987056570531704fe704cb70497,
        0x7046570432703ff703cd7039b703697033770305702d3702a270271702407020,
        0xf701de701ad7017d7014c7011c700ec700bc7008d7005d7002e6fffe6ffcf6ff,
        0xa06ff716ff436ff146fee66feb86fe8a6fe5c6fe2e6fe006fdd36fda56fd786f,
        0xd4b6fd1e6fcf16fcc56fc986fc6c6fc3f6fc136fbe76fbbb6fb906fb646fb386,
        0xfb0d6fae26fab76fa8c6fa616fa366fa0c6f9e16f9b76f98d6f9636f9396f90f,
        0x6f8e66f8bc6f8936f8696f8406f8176f7ee6f7c56f79d6f7746f74b6f7236f6f,
        0xb6f6d36f6ab6f6836f65b6f6346f60c6f5e56f5bd6f5966f56f6f5486f5216f4,
        0xfb6f4d46f4ad6f4876f4616f43b6f4156f3ef6f3c96f3a36f37d6f3586f3326f,
        0x30d6f2e86f2c36f29e6f2796f2546f2306f20b6f1e66f1c26f19e6f17a6f1566,
        0xf1326f10e6f0ea6f0c66f0a36f07f6f05c6f0396f0166eff36efd06efad6ef8a,
        0x6ef676ef456ef226ef006eede6eebc6ee996ee776ee566ee346ee126edf06edc,
        0xf6edad6ed8c6ed6b6ed4a6ed296ed086ece76ecc66eca56ec856ec646ec446ec,
        0x236ec036ebe36ebc36eba36eb836eb636eb446eb246eb046eae56eac56eaa66e,
        0xa876ea686ea496ea2a6ea0b6e9ec6e9ce6e9af6e9906e9726e9546e9356e9176,
        0xe8f96e8db6e8bd6e89f6e8816e8646e8466e8296e80b6e7ee6e7d06e7b36e796,
        0x6e7796e75c6e73f6e7226e7056e6e96e6cc6e6b06e6936e6776e65b6e63e6e62,
        0x26e6066e5ea6e5ce6e5b36e5976e57b6e5606e5446e5296e50d6e4f26e4d76e4,
        0xbc6e4a06e4856e46a6e4506e4356e41a6e4006e3e56e3ca6e3b06e3966e37b6e,
        0x3616e3476e32d6e3136e2f96e2df6e2c56e2ac6e2926e2796e25f6e2466e22c6,
        0xe2136e1fa6e1e16e1c86e1af6e1966e17d6e1646e14b6e1336e11a6e1016e0e9,
        0x6e0d16e0b86e0a06e0886e0706e0586e0406e0286e0106dff86dfe06dfc96dfb,
        0x16df996df826df6b6df536df3c6df256df0e6def66dedf6dec86deb26de9b6de,
        0x846de6d6de576de406de2a6de136ddfd6dde66ddd06ddba6dda46dd8e6dd786d,
        0xd626dd4c6dd366dd206dd0b6dcf56dcdf6dcca6dcb56dc9f6dc8a6dc756dc5f6,
        0xdc4a6dc356dc206dc0b6dbf66dbe16dbcd6dbb86dba36db8f6db7a6db666db51,
        0x6db3d6db286db146db006daec6dad86dac46dab06da9c6da886da746da616da4,
        0xd6da396da266da126d9ff6d9ec6d9d86d9c56d9b26d99f6d98c6d9796d9666d9,
        0x536d9406d92d6d91a6d9086d8f56d8e26d8d06d8bd6d8ab6d8996d8866d8746d,
        0x8626d8506d83e6d82c6d81a6d8086d7f66d7e46d7d36d7c16d7af6d79e6d78c6,
        0xd77b6d7696d7586d7476d7356d7246d7136d7026d6f16d6e06d6cf6d6be6d6ad,
        0x6d69d6d68c6d67b6d66b6d65a6d64a6d6396d6296d6196d6086d5f86d5e86d5d,
        0x86d5c86d5b86d5a86d5986d5886d5786d5696d5596d5496d53a6d52a6d51b6d5,
        0x0b6d4fc6d4ed6d4dd6d4ce6d4bf6d4b06d4a16d4926d4836d4746d4656d4566d,
        0x4486d4396d42a6d41c6d40d6d3ff6d3f06d3e26d3d46d3c56d3b76d3a96d39b6,
        0xd38d6d37f6d3716d3636d3556d3476d33a6d32c6d31e6d3116d3036d2f66d2e8,
        0x6d2db6d2cd6d2c06d2b36d2a66d2996d28b6d27e6d2716d2646d2586d24b6d23,
        0xe6d2316d2256d2186d20b6d1ff6d1f26d1e66d1d96d1cd6d1c16d1b56d1a86d1,
        0x9c6d1906d1846d1786d16c6d1606d1556d1496d13d6d1316d1266d11a6d10f6d,
        0x1036d0f86d0ec6d0e16d0d66d0cb6d0bf6d0b46d0a96d09e6d0936d0886d07d6,
        0xd0736d0686d05d6d0526d0486d03d6d0336d0286d01e6d0136d0096cfff6cff5,
        0x6cfea6cfe06cfd66cfcc6cfc26cfb86cfaf6cfa56cf9b6cf916cf886cf7e6cf7,
        0x46cf6b6cf616cf586cf4f6cf456cf3c6cf336cf2a6cf206cf176cf0e6cf056ce,
        0xfc6cef46ceeb6cee26ced96ced16cec86cebf6ceb76ceae6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce746ce6c6ce646ce5c6ce546ce4d6ce456ce3d6ce356ce2e6,
        0xce266ce1e6ce176ce0f6ce086ce016cdf96cdf26cdeb6cde46cddd6cdd66cdcf,
        0x6cdc86cdc16cdba6cdb36cdac6cda66cd9f6cd986cd926cd8b6cd856cd7e6cd7,
        0x86cd726cd6b6cd656cd5f6cd596cd536cd4d6cd476cd416cd3b6cd366cd306cd,
        0x2a6cd246cd1f6cd196cd146cd0e6cd096cd046ccff6ccf96ccf46ccef6ccea6c,
        0xce56cce06ccdb6ccd66ccd16cccd6ccc86ccc36ccbf6ccba6ccb66ccb16ccad6,
        0xcca96cca46cca06cc9c6cc986cc946cc906cc8c6cc886cc846cc806cc7d6cc79,
        0x6cc756cc726cc6e6cc6b6cc676cc646cc616cc5d6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2e6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc0f6cc0e6cc0d6cc0c6cc0b6cc0a6cc086cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffe77ff777fe977fd477fb977f9677f6d77f3e77f0877ecb77e8977e4077df,
        0x277d9e77d4577ce677c8277c1a77bad77b3b77ac577a4b779cd7794b778c6778,
        0x3e777b27772477693776007756a774d2774387739c772ff77260771bf7711e77,
        0x07b76fd776f3276e8d76de776d4076c9976bf176b4976aa1769f976950768a87,
        0x680076757766af7660876560764b9764127636c762c6762207617b760d776033,
        0x75f9075eed75e4b75daa75d0975c6975bca75b2c75a8e759f175955758b97581,
        0xf75785756ec75653755bc755257548f753fa75366752d375240751ae7511e750,
        0x8d74ffe74f7074ee274e5574dc974d3e74cb374c2a74ba174b1974a9274a0b74,
        0x986749017487d747f974777746f574674745f474574744f574477743fa7437d7,
        0x4301742867420b7419274119740a07402873fb173f3b73ec573e5073ddc73d68,
        0x73cf573c8373c1173ba073b2f73abf73a50739e17397373906738997382d737c,
        0x173756736eb7368173618735af73547734df7347873411733ab73346732e1732,
        0x7c73218731b573152730ef7308d7302c72fcb72f6a72f0a72eab72e4c72ded72,
        0xd8f72d3272cd572c7872c1c72bc072b6572b0a72aaf72a55729fc729a37294a7,
        0x28f27289a72842727eb727957273e726e9726937263e725ea7259572542724ee,
        0x7249b72448723f6723a47235272301722b07226072210721c07217072121720d,
        0x3720847203671fe971f9b71f4e71f0171eb571e6971e1d71dd271d8771d3c71c,
        0xf271ca871c5e71c1471bcb71b8271b3a71af171aa971a6271a1a719d37198c71,
        0x94671900718ba718747182f717e9717a5717607171c716d871694716517160d7,
        0x15ca715887154571503714c1714807143e713fd713bc7137b7133b712fb712bb,
        0x7127b7123c711fd711be7117f7114071102710c471086710497100b70fce70f9,
        0x270f5570f1870edc70ea070e6470e2970dee70db270d7770d3d70d0270cc870c,
        0x8e70c5470c1a70be170ba870b6f70b3670afd70ac570a8c70a5470a1c709e570,
        0x9ad709767093f70908708d17089b708647082e707f8707c27078d70757707227,
        0x06ed706b8706837064f7061b705e6705b27057f7054b70517704e4704b17047e,
        0x7044b70418703e6703b470382703507031e702ec702bb702897025870227701f,
        0x6701c570195701647013470104700d4700a47007570045700166ffe76ffb86ff,
        0x896ff5a6ff2c6fefd6fecf6fea16fe736fe456fe176fde96fdbc6fd8f6fd616f,
        0xd346fd086fcdb6fcae6fc826fc556fc296fbfd6fbd16fba56fb7a6fb4e6fb236,
        0xfaf86facc6faa16fa776fa4c6fa216f9f76f9cc6f9a26f9786f94e6f9246f8fa,
        0x6f8d16f8a76f87e6f8556f82b6f8036f7da6f7b16f7886f7606f7376f70f6f6e,
        0x76f6bf6f6976f66f6f6476f6206f5f86f5d16f5aa6f5836f55c6f5356f50e6f4,
        0xe76f4c16f49a6f4746f44e6f4286f4026f3dc6f3b66f3906f36b6f3456f3206f,
        0x2fb6f2d56f2b06f28b6f2676f2426f21d6f1f96f1d46f1b06f18c6f1686f1446,
        0xf1206f0fc6f0d86f0b56f0916f06e6f04a6f0276f0046efe16efbe6ef9b6ef79,
        0x6ef566ef346ef116eeef6eecd6eeaa6ee886ee666ee456ee236ee016ede06edb,
        0xe6ed9d6ed7b6ed5a6ed396ed186ecf76ecd66ecb66ec956ec746ec546ec346ec,
        0x136ebf36ebd36ebb36eb936eb736eb536eb346eb146eaf56ead56eab66ea976e,
        0xa776ea586ea396ea1a6e9fc6e9dd6e9be6e9a06e9816e9636e9446e9266e9086,
        0xe8ea6e8cc6e8ae6e8906e8736e8556e8376e81a6e7fc6e7df6e7c26e7a56e787,
        0x6e76a6e74d6e7316e7146e6f76e6db6e6be6e6a16e6856e6696e64d6e6306e61,
        0x46e5f86e5dc6e5c06e5a56e5896e56d6e5526e5366e51b6e5006e4e46e4c96e4,
        0xae6e4936e4786e45d6e4426e4276e40d6e3f26e3d86e3bd6e3a36e3896e36e6e,
        0x3546e33a6e3206e3066e2ec6e2d26e2b96e29f6e2856e26c6e2526e2396e2206,
        0xe2066e1ed6e1d46e1bb6e1a26e1896e1706e1586e13f6e1266e10e6e0f56e0dd,
        0x6e0c46e0ac6e0946e07c6e0646e04c6e0346e01c6e0046dfec6dfd46dfbd6dfa,
        0x56df8e6df766df5f6df486df306df196df026deeb6ded46debd6dea66de8f6de,
        0x796de626de4b6de356de1e6de086ddf26dddb6ddc56ddaf6dd996dd836dd6d6d,
        0xd576dd416dd2b6dd166dd006dcea6dcd56dcbf6dcaa6dc946dc7f6dc6a6dc556,
        0xdc406dc2b6dc166dc016dbec6dbd76dbc26dbae6db996db846db706db5b6db47,
        0x6db336db1e6db0a6daf66dae26dace6daba6daa66da926da7e6da6b6da576da4,
        0x36da306da1c6da096d9f56d9e26d9cf6d9bb6d9a86d9956d9826d96f6d95c6d9,
        0x496d9366d9246d9116d8fe6d8ec6d8d96d8c76d8b46d8a26d8906d87d6d86b6d,
        0x8596d8476d8356d8236d8116d7ff6d7ed6d7db6d7ca6d7b86d7a66d7956d7836,
        0xd7726d7616d74f6d73e6d72d6d71c6d70b6d6f96d6e96d6d86d6c76d6b66d6a5,
        0x6d6946d6846d6736d6636d6526d6426d6316d6216d6116d6006d5f06d5e06d5d,
        0x06d5c06d5b06d5a06d5906d5806d5716d5616d5516d5426d5326d5236d5136d5,
        0x046d4f46d4e56d4d66d4c76d4b86d4a86d4996d48a6d47c6d46d6d45e6d44f6d,
        0x4406d4326d4236d4156d4066d3f86d3e96d3db6d3cd6d3be6d3b06d3a26d3946,
        0xd3866d3786d36a6d35c6d34e6d3406d3336d3256d3176d30a6d2fc6d2ef6d2e1,
        0x6d2d46d2c76d2b96d2ac6d29f6d2926d2856d2786d26b6d25e6d2516d2446d23,
        0x86d22b6d21e6d2126d2056d1f96d1ec6d1e06d1d36d1c76d1bb6d1af6d1a26d1,
        0x966d18a6d17e6d1726d1666d15b6d14f6d1436d1376d12c6d1206d1146d1096d,
        0x0fe6d0f26d0e76d0db6d0d06d0c56d0ba6d0af6d0a46d0996d08e6d0836d0786,
        0xd06d6d0636d0586d04d6d0436d0386d02e6d0236d0196d00e6d0046cffa6cff0,
        0x6cfe56cfdb6cfd16cfc76cfbd6cfb36cfaa6cfa06cf966cf8c6cf836cf796cf7,
        0x06cf666cf5d6cf536cf4a6cf416cf376cf2e6cf256cf1c6cf136cf0a6cf016ce,
        0xf86ceef6cee66cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce996ce916c,
        0xe896ce816ce786ce706ce686ce606ce586ce516ce496ce416ce396ce316ce2a6,
        0xce226ce1b6ce136ce0c6ce046cdfd6cdf66cdee6cde76cde06cdd96cdd26cdcb,
        0x6cdc46cdbd6cdb66cdb06cda96cda26cd9c6cd956cd8e6cd886cd826cd7b6cd7,
        0x56cd6f6cd686cd626cd5c6cd566cd506cd4a6cd446cd3e6cd386cd336cd2d6cd,
        0x276cd226cd1c6cd176cd116cd0c6cd066cd016ccfc6ccf76ccf26ccec6cce76c,
        0xce26ccde6ccd96ccd46cccf6ccca6ccc66ccc16ccbd6ccb86ccb46ccaf6ccab6,
        0xcca76cca26cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc826cc7e6cc7b6cc77,
        0x6cc736cc706cc6c6cc696cc666cc626cc5f6cc5c6cc596cc556cc526cc4f6cc4,
        0xc6cc4a6cc476cc446cc416cc3e6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 192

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
        checkHeight grid (reachTick 147 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 192 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 192 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 192 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 192 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 192 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 192 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P192
