import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbda7cb687caad7c9af7c8757c70a7c56d7c3ae7c1d07bfd97bdd07bbb,
        0xe7b9a27b7817b55f7b33f7b1227af0c7acfb7aaef7a8ed7a6f47a5037a31a7a1,
        0x3a79f6579d9779bd379a1679863796b9795177937d791ec7906078ede78d6278,
        0xbed78a8078919787b87865e7850b783bc782747813077ff377ebb77d8877c597,
        0x7b3077a0b778eb777cf776b7775a47749477389772817717e7707d76f8076e87,
        0x76d9176c9f76baf76ac3769d9768f37680f7672e76650765757649c763c6762f,
        0x376221761537608675fbc75ef475e2e75d6b75ca975bea75b2c75a71759b7759,
        0x007584a75796756e47563375584754d77542c75382752da752337518e750eb75,
        0x04974fa874f0974e6b74dcf74d3474c9a74c0274b6a74ad574a40749ad7491a7,
        0x4889747fa7476b746dd74651745c67453c744b27442a743a37431d7429874214,
        0x741917410f7408e7400d73f8e73f1073e9273e1673d9a73d1f73ca573c2c73bb,
        0x373b3c73ac573a4f739da73965738f27387f7380d7379b7372b736bb7364b735,
        0xdd7356f735027349573429733be73354732ea7328173218731b073149730e273,
        0x07c7301672fb172f4d72ee972e8672e2372dc172d5f72cfe72c9e72c3e72bde7,
        0x2b7f72b2172ac372a6672a09729ad72951728f57289a72840727e67278d72733,
        0x726db726837262b725d47257d72527724d17247b72426723d27237d7232a722d,
        0x67228372231721df7218d7213b720ea7209a7204971ffa71faa71f5b71f0c71e,
        0xbe71e7071e2271dd571d8871d3b71cef71ca371c5871c0c71bc171b7771b2d71,
        0xae371a9971a5071a07719be719767192e718e67189f7185871811717cb717857,
        0x173f716f9716b47166f7162a715e6715a27155e7151a714d771494714517140f,
        0x713cd7138b7134971308712c6712867124571205711c5711857114571106710c,
        0x771088710497100b70fcd70f8f70f5170f1470ed670e9970e5d70e2070de470d,
        0xa870d6c70d3070cf570cba70c7f70c4470c0a70bd070b9670b5c70b2270ae970,
        0xaaf70a7670a3e70a05709cd709947095c70925708ed708b67087e70847708117,
        0x07da707a47076d7073770701706cc70696706617062c705f7705c27058e70559,
        0x70525704f1704bd7048a7045670423703f0703bd7038a7035770325702f3702c,
        0x07028e7025d7022b701fa701c870197701667013570105700d4700a470074700,
        0x44700146ffe46ffb56ff856ff566ff276fef86fec96fe9b6fe6c6fe3e6fe106f,
        0xde26fdb46fd866fd586fd2b6fcfe6fcd06fca36fc766fc4a6fc1d6fbf16fbc46,
        0xfb986fb6c6fb406fb146fae96fabd6fa926fa666fa3b6fa106f9e66f9bb6f990,
        0x6f9666f93b6f9116f8e76f8bd6f8936f86a6f8406f8176f7ed6f7c46f79b6f77,
        0x26f7496f7216f6f86f6d06f6a76f67f6f6576f62f6f6076f5e06f5b86f5906f5,
        0x696f5426f51b6f4f46f4cd6f4a66f47f6f4596f4326f40c6f3e66f3bf6f3996f,
        0x3736f34e6f3286f3026f2dd6f2b86f2926f26d6f2486f2236f1fe6f1da6f1b56,
        0xf1916f16c6f1486f1246f1006f0dc6f0b86f0946f0706f04d6f0296f0066efe3,
        0x6efbf6ef9c6ef796ef566ef346ef116eeee6eecc6eeaa6ee876ee656ee436ee2,
        0x16edff6eddd6edbc6ed9a6ed786ed576ed366ed156ecf36ecd26ecb16ec906ec,
        0x706ec4f6ec2e6ec0e6ebee6ebcd6ebad6eb8d6eb6d6eb4d6eb2d6eb0d6eaed6e,
        0xace6eaae6ea8f6ea706ea506ea316ea126e9f36e9d46e9b56e9976e9786e9596,
        0xe93b6e91c6e8fe6e8e06e8c26e8a46e8866e8686e84a6e82c6e80f6e7f16e7d3,
        0x6e7b66e7996e77c6e75e6e7416e7246e7076e6ea6e6ce6e6b16e6946e6786e65,
        0xb6e63f6e6236e6076e5ea6e5ce6e5b26e5966e57b6e55f6e5436e5286e50c6e4,
        0xf16e4d56e4ba6e49f6e4836e4686e44d6e4326e4186e3fd6e3e26e3c76e3ad6e,
        0x3926e3786e35e6e3436e3296e30f6e2f56e2db6e2c16e2a76e28e6e2746e25a6,
        0xe2416e2276e20e6e1f46e1db6e1c26e1a96e1906e1776e15e6e1456e12c6e114,
        0x6e0fb6e0e26e0ca6e0b16e0996e0816e0686e0506e0386e0206e0086dff06dfd,
        0x86dfc16dfa96df916df7a6df626df4b6df336df1c6df056deee6ded76dec06de,
        0xa96de926de7b6de646de4d6de376de206de0a6ddf36dddd6ddc66ddb06dd9a6d,
        0xd846dd6e6dd586dd426dd2c6dd166dd006dcea6dcd56dcbf6dcaa6dc946dc7f6,
        0xdc696dc546dc3f6dc2a6dc156dc006dbeb6dbd66dbc16dbac6db976db836db6e,
        0x6db5a6db456db316db1c6db086daf46dae06dacc6dab76daa36da906da7c6da6,
        0x86da546da406da2d6da196da066d9f26d9df6d9cb6d9b86d9a56d9926d97e6d9,
        0x6b6d9586d9456d9326d9206d90d6d8fa6d8e76d8d56d8c26d8b06d89d6d88b6d,
        0x8796d8666d8546d8426d8306d81e6d80c6d7fa6d7e86d7d66d7c46d7b36d7a16,
        0xd78f6d77e6d76c6d75b6d74a6d7386d7276d7166d7056d6f46d6e26d6d16d6c1,
        0x6d6b06d69f6d68e6d67d6d66d6d65c6d64c6d63b6d62b6d61a6d60a6d5fa6d5e,
        0x96d5d96d5c96d5b96d5a96d5996d5896d5796d5696d55a6d54a6d53a6d52b6d5,
        0x1b6d50c6d4fc6d4ed6d4de6d4ce6d4bf6d4b06d4a16d4926d4836d4746d4656d,
        0x4566d4476d4396d42a6d41b6d40d6d3fe6d3f06d3e16d3d36d3c56d3b66d3a86,
        0xd39a6d38c6d37e6d3706d3626d3546d3466d3386d32a6d31d6d30f6d3016d2f4,
        0x6d2e66d2d96d2cc6d2be6d2b16d2a46d2976d2896d27c6d26f6d2626d2556d24,
        0x96d23c6d22f6d2226d2166d2096d1fc6d1f06d1e36d1d76d1cb6d1be6d1b26d1,
        0xa66d19a6d18e6d1816d1756d1696d15e6d1526d1466d13a6d12e6d1236d1176d,
        0x10c6d1006d0f56d0e96d0de6d0d36d0c76d0bc6d0b16d0a66d09b6d0906d0856,
        0xd07a6d06f6d0646d05a6d04f6d0446d03a6d02f6d0256d01a6d0106d0056cffb,
        0x6cff16cfe76cfdd6cfd36cfc86cfbf6cfb56cfab6cfa16cf976cf8d6cf846cf7,
        0xa6cf706cf676cf5d6cf546cf4b6cf416cf386cf2f6cf266cf1c6cf136cf0a6cf,
        0x016cef86ceef6cee76cede6ced56cecc6cec46cebb6ceb36ceaa6cea26ce996c,
        0xe916ce896ce816ce786ce706ce686ce606ce586ce506ce486ce416ce396ce316,
        0xce296ce226ce1a6ce136ce0b6ce046cdfd6cdf56cdee6cde76cde06cdd86cdd1,
        0x6cdca6cdc36cdbd6cdb66cdaf6cda86cda16cd9b6cd946cd8e6cd876cd816cd7,
        0xa6cd746cd6e6cd676cd616cd5b6cd556cd4f6cd496cd436cd3d6cd376cd326cd,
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
        0x7cbed7cba07cb0a7ca2d7c9117c7be7c6397c48a7c2bb7c0d07bed07bcc27baa,
        0xb7b88d7b66b7b44a7b22c7b0137adff7abf17a9ea7a7ed7a5f87a40b7a2277a0,
        0x4c79e7b79cb279af27993a7978b795e579447792b27912478f9d78e1e78ca678,
        0xb35789cb7886778709785b37846278316781d07809077f5677e2077cef77bc37,
        0x7a9c7797a7785c777427762d7751b7740e77304771fe770fd76ffe76f0376e0b,
        0x76d1776c2676b3876a4d76965768807679e766bf765e276508764317635c7628,
        0x9761b9760ec7602075f5775e9175dcc75d0975c4975b8a75ace75a137595b758,
        0xa4757ef7573c7568b755db7552d75481753d77532e75286751e17513c7509974,
        0xff874f5874eba74e1d74d8174ce774c4d74bb674b1f74a8a749f674963748d27,
        0x4841747b274724746977460b74580744f77446e743e774360742da74256741d2,
        0x74150740ce7404d73fce73f4f73ed173e5473dd773d5c73ce273c6873bef73b7,
        0x773b0073a8a73a147399f7392b738b873846737d473763736f27368373614735,
        0xa673538734cb7345f733f4733897331f732b57324c731e47317c73115730af73,
        0x04972fe472f7f72f1b72eb772e5472df272d9072d2f72cce72c6e72c0e72baf7,
        0x2b5072af272a9472a37729db7297f72923728c87286d72813727b97276072707,
        0x726af72657725ff725a872552724fc724a672451723fc723a77235372300722a,
        0xd7225a72208721b67216472113720c2720717202171fd271f8271f3471ee571e,
        0x9771e4971dfb71dae71d6271d1571cc971c7d71c3271be771b9c71b5271b0871,
        0xabe71a7571a2b719e37199a719527190a718c37187c71835717ee717a8717627,
        0x171c716d7716917164d71608715c4715807153c714f9714b67147371430713ee,
        0x713ac7136a71328712e7712a67126571225711e5711a57116571125710e6710a,
        0x7710687102a70fec70fae70f7070f3270ef570eb870e7b70e3e70e0270dc670d,
        0x8a70d4e70d1370cd770c9c70c6270c2770bed70bb270b7970b3f70b0570acc70,
        0xa9370a5a70a21709e9709b0709787094070909708d17089a708637082c707f57,
        0x07bf70788707527071c706e7706b17067c7064670611705dd705a8705747053f,
        0x7050b704d7704a3704707043c70409703d6703a3703717033e7030c702d9702a,
        0x7702767024470212701e1701b07017f7014e7011d700ed700bc7008c7005c700,
        0x2c6fffc6ffcc6ff9d6ff6e6ff3e6ff0f6fee16feb26fe836fe556fe276fdf96f,
        0xdcb6fd9d6fd6f6fd426fd146fce76fcba6fc8d6fc606fc336fc076fbda6fbae6,
        0xfb826fb566fb2a6fafe6fad36faa76fa7c6fa516fa266f9fb6f9d06f9a66f97b,
        0x6f9516f9266f8fc6f8d26f8a86f87f6f8556f82b6f8026f7d96f7b06f7876f75,
        0xe6f7356f70c6f6e46f6bc6f6936f66b6f6436f61b6f5f36f5cc6f5a46f57d6f5,
        0x556f52e6f5076f4e06f4b96f4926f46c6f4456f41f6f3f96f3d26f3ac6f3866f,
        0x3616f33b6f3156f2f06f2ca6f2a56f2806f25b6f2366f2116f1ec6f1c76f1a36,
        0xf17e6f15a6f1366f1126f0ee6f0ca6f0a66f0826f05e6f03b6f0186eff46efd1,
        0x6efae6ef8b6ef686ef456ef226ef006eedd6eebb6ee986ee766ee546ee326ee1,
        0x06edee6edcc6edab6ed896ed686ed466ed256ed046ece36ecc26eca16ec806ec,
        0x5f6ec3f6ec1e6ebfe6ebdd6ebbd6eb9d6eb7d6eb5d6eb3d6eb1d6eafd6eade6e,
        0xabe6ea9f6ea7f6ea606ea416ea226ea036e9e46e9c56e9a66e9876e9696e94a6,
        0xe92c6e90d6e8ef6e8d16e8b36e8956e8776e8596e83b6e81d6e8006e7e26e7c5,
        0x6e7a76e78a6e76d6e7506e7336e7166e6f96e6dc6e6bf6e6a36e6866e66a6e64,
        0xd6e6316e6156e5f86e5dc6e5c06e5a46e5886e56d6e5516e5356e51a6e4fe6e4,
        0xe36e4c86e4ac6e4916e4766e45b6e4406e4256e40a6e3ef6e3d56e3ba6e3a06e,
        0x3856e36b6e3516e3366e31c6e3026e2e86e2ce6e2b46e29a6e2816e2676e24d6,
        0xe2346e21b6e2016e1e86e1cf6e1b56e19c6e1836e16a6e1516e1396e1206e107,
        0x6e0ef6e0d66e0be6e0a56e08d6e0756e05c6e0446e02c6e0146dffc6dfe46dfc,
        0xd6dfb56df9d6df866df6e6df576df3f6df286df116def96dee26decb6deb46de,
        0x9d6de866de6f6de596de426de2b6de156ddfe6dde86ddd16ddbb6dda56dd8f6d,
        0xd796dd636dd4d6dd376dd216dd0b6dcf56dce06dcca6dcb46dc9f6dc8a6dc746,
        0xdc5f6dc4a6dc346dc1f6dc0a6dbf56dbe06dbcb6dbb76dba26db8d6db796db64,
        0x6db4f6db3b6db276db126dafe6daea6dad66dac16daad6da996da866da726da5,
        0xe6da4a6da366da236da0f6d9fc6d9e86d9d56d9c26d9ae6d99b6d9886d9756d9,
        0x626d94f6d93c6d9296d9166d9036d8f16d8de6d8cc6d8b96d8a76d8946d8826d,
        0x86f6d85d6d84b6d8396d8276d8156d8036d7f16d7df6d7cd6d7bc6d7aa6d7986,
        0xd7876d7756d7646d7526d7416d7306d71e6d70d6d6fc6d6eb6d6da6d6c96d6b8,
        0x6d6a76d6966d6866d6756d6646d6546d6436d6336d6226d6126d6026d5f16d5e,
        0x16d5d16d5c16d5b16d5a16d5916d5816d5716d5626d5526d5426d5336d5236d5,
        0x136d5046d4f56d4e56d4d66d4c76d4b86d4a86d4996d48a6d47b6d46c6d45e6d,
        0x44f6d4406d4316d4236d4146d4056d3f76d3e86d3da6d3cc6d3bd6d3af6d3a16,
        0xd3936d3856d3776d3696d35b6d34d6d33f6d3316d3246d3166d3086d2fb6d2ed,
        0x6d2e06d2d26d2c56d2b86d2aa6d29d6d2906d2836d2766d2696d25c6d24f6d24,
        0x26d2356d2296d21c6d20f6d2036d1f66d1ea6d1dd6d1d16d1c46d1b86d1ac6d1,
        0xa06d1946d1876d17b6d16f6d1646d1586d14c6d1406d1346d1296d11d6d1116d,
        0x1066d0fa6d0ef6d0e46d0d86d0cd6d0c26d0b76d0ab6d0a06d0956d08a6d07f6,
        0xd0756d06a6d05f6d0546d04a6d03f6d0346d02a6d01f6d0156d00b6d0006cff6,
        0x6cfec6cfe26cfd86cfce6cfc36cfba6cfb06cfa66cf9c6cf926cf886cf7f6cf7,
        0x56cf6c6cf626cf596cf4f6cf466cf3d6cf336cf2a6cf216cf186cf0f6cf066ce,
        0xfd6cef46ceeb6cee26ced96ced16cec86cec06ceb76ceae6cea66ce9e6ce956c,
        0xe8d6ce856ce7d6ce746ce6c6ce646ce5c6ce546ce4c6ce456ce3d6ce356ce2d6,
        0xce266ce1e6ce176ce0f6ce086ce006cdf96cdf26cdea6cde36cddc6cdd56cdce,
        0x6cdc76cdc06cdb96cdb26cdac6cda56cd9e6cd986cd916cd8a6cd846cd7e6cd7,
        0x76cd716cd6b6cd646cd5e6cd586cd526cd4c6cd466cd406cd3a6cd356cd2f6cd,
        0x296cd236cd1e6cd186cd136cd0d6cd086cd036ccfd6ccf86ccf36ccee6cce96c,
        0xce46ccdf6ccda6ccd56ccd06cccc6ccc76ccc26ccbe6ccb96ccb56ccb06ccac6,
        0xcca86cca36cc9f6cc9b6cc976cc936cc8f6cc8b6cc876cc836cc7f6cc7c6cc78,
        0x6cc746cc716cc6d6cc6a6cc666cc636cc606cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc426cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2e6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 211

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
        checkHeight grid (reachTick 147 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 211 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 211 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 211 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 211 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 211 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 211 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 211 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P211
