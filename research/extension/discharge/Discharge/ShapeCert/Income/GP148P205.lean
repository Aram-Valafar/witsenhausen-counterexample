import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3f07b3c07b3717b3047b27a7b1d77b1187b0427af577ae587ad477ac2,
        0x87aafb7a9c17a87d7a7327a5e07a4897a32d7a1cd7a06c79f0b79da879c4579a,
        0xe47998479825796c97956f79417792c3791737902578edc78d9478c5278b1378,
        0x9d77889f7876b7863b7850e783e6782c07819f7808177f6777e5077d3d77c2c7,
        0x7b2077a17779117780f7770f776137751977423773307723f771527706776f7f,
        0x76e9976db776cd676bf976b1d76a457696f7689a767c9766f97662c765617649,
        0x8763d17630d7624a76189760ca7600d75f5275e9975de275d2c75c7875bc675b,
        0x1675a67759ba7590e75864757bc757157566f755cb7552975488753e87534a75,
        0x2ad7521175177750de7504674faf74f1a74e8674df374d6174cd174c4174bb37,
        0x4b2674a9a74a0f74985748fc74874747ed74767746e27465e745db74559744d8,
        0x74458743d97435a742dd74260741e47416a740ef7407673ffe73f8673f0f73e9,
        0x973e2473db073d3c73cc973c5773be573b7473b0473a9573a26739b87394b738,
        0xde73872738077379c73732736c973660735f8735907352a734c37345d733f873,
        0x39473330732cc7326973207731a573144730e3730837302472fc572f6672f087,
        0x2eaa72e4d72df172d9572d3972cde72c8372c2972bd072b7672b1e72ac572a6d,
        0x72a16729bf7296872912728bd7286772813727be7276a72717726c4726717261,
        0xe725cc7257b7252a724d97248872438723e9723997234a722fc722ae72260722,
        0x12721c5721797212c720e0720947204971ffe71fb371f6971f1f71ed571e8b71,
        0xe4271dfa71db171d6971d2171cda71c9271c4c71c0571bbf71b7971b3371aed7,
        0x1aa871a6371a1f719db71997719537190f718cc718897184771804717c271781,
        0x7173f716fe716bd7167c7163b715fb715bb7157c7153c714fd714be7147f7144,
        0x171402713c471386713497130c712ce712927125571219711dc711a171165711,
        0x29710ee710b3710787103e7100370fc970f8f70f5570f1c70ee270ea970e7070,
        0xe3870dff70dc770d8f70d5770d1f70ce870cb070c7970c4270c0c70bd570b9f7,
        0x0b6970b3370afd70ac870a9270a5d70a28709f3709be7098a7095670922708ee,
        0x708ba708867085370820707ed707ba707877075570722706f0706be7068c7065,
        0xa70629705f7705c670595705647053470503704d3704a2704727044270413703,
        0xe3703b3703847035570326702f7702c87029a7026b7023d7020f701e1701b370,
        0x186701587012b700fd700d0700a3700777004a7001d6fff16ffc56ff996ff6d6,
        0xff416ff156feea6febe6fe936fe686fe3d6fe126fde76fdbc6fd926fd676fd3d,
        0x6fd136fce96fcbf6fc956fc6c6fc426fc196fbf06fbc76fb9e6fb756fb4c6fb2,
        0x36fafb6fad26faaa6fa826fa5a6fa326fa0a6f9e36f9bb6f9946f96c6f9456f9,
        0x1e6f8f76f8d06f8a96f8836f85c6f8366f8106f7e96f7c36f79d6f7786f7526f,
        0x72c6f7076f6e16f6bc6f6976f6726f64d6f6286f6036f5df6f5ba6f5966f5716,
        0xf54d6f5296f5056f4e16f4bd6f4996f4766f4526f42f6f40c6f3e86f3c56f3a2,
        0x6f37f6f35c6f33a6f3176f2f56f2d26f2b06f28e6f26c6f2496f2286f2066f1e,
        0x46f1c26f1a16f17f6f15e6f13d6f11b6f0fa6f0d96f0b86f0986f0776f0566f0,
        0x366f0156eff56efd56efb56ef946ef746ef556ef356ef156eef56eed66eeb66e,
        0xe976ee786ee586ee396ee1a6edfb6eddd6edbe6ed9f6ed806ed626ed436ed256,
        0xed076ece96eccb6ecad6ec8f6ec716ec536ec356ec186ebfa6ebdd6ebbf6eba2,
        0x6eb856eb686eb4b6eb2e6eb116eaf46ead76eabb6ea9e6ea826ea656ea496ea2,
        0xd6ea116e9f46e9d86e9bc6e9a16e9856e9696e94d6e9326e9166e8fb6e8e06e8,
        0xc46e8a96e88e6e8736e8586e83d6e8226e8086e7ed6e7d26e7b86e79d6e7836e,
        0x7696e74f6e7346e71a6e7006e6e66e6cc6e6b36e6996e67f6e6666e64c6e6336,
        0xe6196e6006e5e76e5ce6e5b56e59c6e5836e56a6e5516e5386e5206e5076e4ee,
        0x6e4d66e4bd6e4a56e48d6e4756e45d6e4446e42c6e4156e3fd6e3e56e3cd6e3b,
        0x56e39e6e3866e36f6e3576e3406e3296e3126e2fa6e2e36e2cc6e2b56e29f6e2,
        0x886e2716e25a6e2446e22d6e2176e2006e1ea6e1d36e1bd6e1a76e1916e17b6e,
        0x1656e14f6e1396e1236e10e6e0f86e0e26e0cd6e0b76e0a26e08c6e0776e0626,
        0xe04d6e0376e0226e00d6dff86dfe46dfcf6dfba6dfa56df916df7c6df686df53,
        0x6df3f6df2a6df166df026deee6deda6dec66deb26de9e6de8a6de766de626de4,
        0xe6de3b6de276de146de006dded6ddda6ddc66ddb36dda06dd8d6dd7a6dd676dd,
        0x546dd416dd2e6dd1b6dd096dcf66dce36dcd16dcbe6dcac6dc996dc876dc756d,
        0xc636dc516dc3e6dc2c6dc1a6dc096dbf76dbe56dbd36dbc16dbb06db9e6db8d6,
        0xdb7b6db6a6db586db476db366db256db136db026daf16dae06dacf6dabf6daae,
        0x6da9d6da8c6da7c6da6b6da5a6da4a6da396da296da196da086d9f86d9e86d9d,
        0x86d9c86d9b86d9a86d9986d9886d9786d9696d9596d9496d93a6d92a6d91b6d9,
        0x0b6d8fc6d8ed6d8dd6d8ce6d8bf6d8b06d8a16d8926d8836d8746d8656d8566d,
        0x8486d8396d82a6d81c6d80d6d7ff6d7f06d7e26d7d36d7c56d7b76d7a96d79b6,
        0xd78d6d77f6d7716d7636d7556d7476d7396d72c6d71e6d7106d7036d6f56d6e8,
        0x6d6da6d6cd6d6c06d6b26d6a56d6986d68b6d67e6d6716d6646d6576d64a6d63,
        0xe6d6316d6246d6176d60b6d5fe6d5f26d5e56d5d96d5cd6d5c06d5b46d5a86d5,
        0x9c6d5906d5846d5786d56c6d5606d5546d5486d53d6d5316d5256d51a6d50e6d,
        0x5036d4f76d4ec6d4e16d4d56d4ca6d4bf6d4b46d4a96d49e6d4936d4886d47d6,
        0xd4726d4676d45d6d4526d4476d43d6d4326d4286d41d6d4136d4096d3fe6d3f4,
        0x6d3ea6d3e06d3d66d3cc6d3c26d3b86d3ae6d3a46d39a6d3916d3876d37d6d37,
        0x46d36a6d3616d3576d34e6d3456d33c6d3326d3296d3206d3176d30e6d3056d2,
        0xfc6d2f36d2ea6d2e26d2d96d2d06d2c86d2bf6d2b66d2ae6d2a66d29d6d2956d,
        0x28d6d2846d27c6d2746d26c6d2646d25c6d2546d24c6d2446d23d6d2356d22d6,
        0xd2266d21e6d2176d20f6d2086d2006d1f96d1f26d1eb6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1ba6d1b36d1ac6d1a56d19f6d1986d1916d18b6d1846d17e6d17,
        0x86d1716d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f87b3d87b3997b33b7b2bf7b2287b1777b0ac7afcc7aed77adce7acb67ab9,
        0x07aa5c7a91d7a7d67a6877a5327a3d97a27b7a11b79fba79e5879cf579b9379a,
        0x32798d3797757961a794c17936c79219790ca78f7f78e3678cf178bb178a7378,
        0x93a78804786d1785a378479783527822e7810f77ff377eda77dc577cb477ba57,
        0x7a9a779937788f7778e77690775957749d773a9772b7771c8770dc76ff276f0b,
        0x76e2776d4676c6776b8a76ab0769d976904768317676176692765c6764fc7643,
        0x47636e762ab761e9761297606b75faf75ef575e3d75d8775cd275c1f75b6e75a,
        0xbe75a1075964758b97580f75768756c27561d7557a754d87543775398752fb75,
        0x25e751c37512a7509174ffa74f6474ed074e3c74daa74d1974c8974bfa74b6c7,
        0x4adf74a54749c974940748b774830747aa74724746a07461c7459a7451874498,
        0x74418743997431b7429e74222741a77412c740b37403a73fc273f4b73ed473e5,
        0xf73dea73d7673d0273c9073c1e73bad73b3c73acc73a5d739ef7398173914738,
        0xa87383c737d273767736fd736947362c735c47355d734f6734907342b733c673,
        0x362732fe7329b73238731d67317573114730b37305372ff472f9572f3772ed97,
        0x2e7c72e1f72dc372d6772d0b72cb172c5672bfc72ba372b4a72af172a9972a42,
        0x729ea729947293d728e7728927283d727e87279472740726ed7269a72647725f,
        0x5725a47255272501724b17246072410723c17237272323722d57228772239721,
        0xec7219f7215272106720ba7206f7202371fd871f8e71f4471efa71eb071e6771,
        0xe1e71dd571d8d71d4571cfd71cb671c6f71c2871be271b9c71b5671b1071acb7,
        0x1a8671a41719fd719b97197571931718ee718ab7186871826717e3717a171760,
        0x7171e716dd7169c7165c7161b715db7159b7155c7151c714dd7149e714607142,
        0x1713e3713a5713687132a712ed712b07127371237711fb711be7118371147711,
        0x0c710d1710967105b7102070fe670fac70f7270f3970eff70ec670e8d70e5470,
        0xe1b70de370dab70d7370d3b70d0470ccc70c9570c5e70c2770bf070bba70b847,
        0x0b4e70b1870ae270aad70a7870a4270a0d709d9709a4709707093c70908708d4,
        0x708a07086d7083970806707d3707a07076e7073b70709706d7706a5706737064,
        0x270610705df705ae7057d7054c7051b704eb704ba7048a7045a7042a703fb703,
        0xcb7039c7036d7033d7030f702e0702b1702837025470226701f8701ca7019c70,
        0x16f7014170114700e7700ba7008d7006070034700076ffdb6ffaf6ff836ff576,
        0xff2b6feff6fed46fea86fe7d6fe526fe276fdfc6fdd26fda76fd7d6fd526fd28,
        0x6fcfe6fcd46fcaa6fc816fc576fc2e6fc046fbdb6fbb26fb896fb606fb386fb0,
        0xf6fae76fabe6fa966fa6e6fa466fa1e6f9f66f9cf6f9a76f9806f9596f9326f9,
        0x0b6f8e46f8bd6f8966f8706f8496f8236f7fd6f7d66f7b06f78b6f7656f73f6f,
        0x7196f6f46f6cf6f6a96f6846f65f6f63a6f6166f5f16f5cc6f5a86f5836f55f6,
        0xf53b6f5176f4f36f4cf6f4ab6f4886f4646f4416f41d6f3fa6f3d76f3b46f391,
        0x6f36e6f34b6f3286f3066f2e36f2c16f29f6f27d6f25a6f2386f2176f1f56f1d,
        0x36f1b26f1906f16f6f14d6f12c6f10b6f0ea6f0c96f0a86f0876f0676f0466f0,
        0x266f0056efe56efc56efa46ef846ef646ef456ef256ef056eee66eec66eea76e,
        0xe876ee686ee496ee2a6ee0b6edec6edcd6edae6ed906ed716ed536ed346ed166,
        0xecf86ecda6ecbc6ec9e6ec806ec626ec446ec266ec096ebeb6ebce6ebb16eb93,
        0x6eb766eb596eb3c6eb1f6eb026eae66eac96eaac6ea906ea736ea576ea3b6ea1,
        0xf6ea026e9e66e9ca6e9ae6e9936e9776e95b6e9406e9246e9096e8ed6e8d26e8,
        0xb76e89c6e8816e8666e84b6e8306e8156e7fa6e7e06e7c56e7ab6e7906e7766e,
        0x75c6e7416e7276e70d6e6f36e6d96e6c06e6a66e68c6e6736e6596e63f6e6266,
        0xe60d6e5f36e5da6e5c16e5a86e58f6e5766e55d6e5456e52c6e5136e4fb6e4e2,
        0x6e4ca6e4b16e4996e4816e4696e4506e4386e4206e4096e3f16e3d96e3c16e3a,
        0xa6e3926e37b6e3636e34c6e3346e31d6e3066e2ef6e2d86e2c16e2aa6e2936e2,
        0x7c6e2666e24f6e2386e2226e20b6e1f56e1df6e1c86e1b26e19c6e1866e1706e,
        0x15a6e1446e12e6e1186e1036e0ed6e0d76e0c26e0ac6e0976e0826e06c6e0576,
        0xe0426e02d6e0186e0036dfee6dfd96dfc46dfb06df9b6df866df726df5d6df49,
        0x6df356df206df0c6def86dee46ded06debc6dea86de946de806de6c6de586de4,
        0x56de316de1e6de0a6ddf76dde36ddd06ddbd6dda96dd966dd836dd706dd5d6dd,
        0x4a6dd376dd256dd126dcff6dced6dcda6dcc86dcb56dca36dc906dc7e6dc6c6d,
        0xc5a6dc486dc356dc236dc116dc006dbee6dbdc6dbca6dbb96dba76db956db846,
        0xdb726db616db506db3e6db2d6db1c6db0b6dafa6dae96dad86dac76dab66daa5,
        0x6da956da846da736da636da526da426da316da216da116da006d9f06d9e06d9d,
        0x06d9c06d9b06d9a06d9906d9806d9716d9616d9516d9426d9326d9226d9136d9,
        0x046d8f46d8e56d8d66d8c76d8b76d8a86d8996d88a6d87b6d86c6d85e6d84f6d,
        0x8406d8316d8236d8146d8066d7f76d7e96d7db6d7cc6d7be6d7b06d7a26d7946,
        0xd7866d7786d76a6d75c6d74e6d7406d7326d7256d7176d7096d6fc6d6ee6d6e1,
        0x6d6d46d6c66d6b96d6ac6d69f6d6926d6856d6776d66b6d65e6d6516d6446d63,
        0x76d62a6d61e6d6116d6056d5f86d5ec6d5df6d5d36d5c76d5ba6d5ae6d5a26d5,
        0x966d58a6d57e6d5726d5666d55a6d54e6d5436d5376d52b6d5206d5146d5096d,
        0x4fd6d4f26d4e66d4db6d4d06d4c56d4b96d4ae6d4a36d4986d48d6d4826d4786,
        0xd46d6d4626d4576d44d6d4426d4386d42d6d4236d4186d40e6d4046d3f96d3ef,
        0x6d3e56d3db6d3d16d3c76d3bd6d3b36d3a96d39f6d3966d38c6d3826d3796d36,
        0xf6d3666d35c6d3536d3496d3406d3376d32e6d3256d31b6d3126d3096d3006d2,
        0xf86d2ef6d2e66d2dd6d2d46d2cc6d2c36d2bb6d2b26d2aa6d2a16d2996d2916d,
        0x2886d2806d2786d2706d2686d2606d2586d2506d2486d2416d2396d2316d2296,
        0xd2226d21a6d2136d20b6d2046d1fd6d1f56d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1af6d1a96d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x56d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1326d12d6d1,
        0x276d1226d11c6d1166d1116d10c6d1066d1016d0fc6d0f76d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 205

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
        checkHeight grid (reachTick 148 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 205 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 205 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 205 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 205 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 205 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 205 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P205
