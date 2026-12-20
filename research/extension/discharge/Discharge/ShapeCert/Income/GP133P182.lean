import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fc757f0757dc757c07579c757707573d75702756c17567775627755d,
        0x17557475510754a675437753c275347752c875243751ba7512d7509c7500774f,
        0x6e74ed274e3274d9074cea74c4274b9874aec74a3e7498e748dc748297477574,
        0x6bf746097455274499743e0743277426e741b4740f97403f73f8473eca73e107,
        0x3d5673c9c73be273b2973a70739b8739007384973792736dc7362773572734bf,
        0x7340b73359732a7731f6731467309772fe972f3b72e8f72de372d3972c8f72be,
        0x672b3e72a97729f17294b728a77280472761726c07261f72580724e172443723,
        0xa77230b72270721d67213d720a57200d71f7771ee271e4d71db971d2771c9571,
        0xc0471b7471ae471a56719c87193c718b0718257179b7171171689716017157a7,
        0x14f47146e713ea71366712e371260711df7115e710de7105f70fe070f6270ee5,
        0x70e6970ded70d7270cf870c7e70c0570b8d70b1570a9e70a28709b27093d708c,
        0x970855707e270770706fe7068d7061c705ac7053d704ce70460703f270385703,
        0x18702ad70241701d67016c7010270099700306ffc86ff616fefa6fe936fe2d6f,
        0xdc86fd636fcfe6fc9a6fc376fbd46fb716fb0f6faad6fa4c6f9ec6f98b6f92c6,
        0xf8cc6f86e6f80f6f7b16f7546f6f76f69a6f63e6f5e26f5876f52c6f4d26f478,
        0x6f41e6f3c56f36c6f3136f2bb6f2646f20d6f1b66f15f6f1096f0b36f05e6f00,
        0x96efb56ef606ef0d6eeb96ee666ee136edc16ed6f6ed1d6eccc6ec7b6ec2a6eb,
        0xda6eb8a6eb3a6eaeb6ea9c6ea4d6e9ff6e9b16e9636e9166e8c96e87c6e82f6e,
        0x7e36e7986e74c6e7016e6b66e66b6e6216e5d76e58d6e5446e4fb6e4b26e4696,
        0xe4216e3d96e3916e34a6e3036e2bc6e2756e22f6e1e96e1a36e15d6e1186e0d3,
        0x6e08e6e04a6e0066dfc26df7e6df3a6def76deb46de716de2f6dded6ddab6dd6,
        0x96dd276dce66dca56dc646dc246dbe36dba36db636db246dae46daa56da666da,
        0x276d9e96d9ab6d96c6d92f6d8f16d8b36d8766d8396d7fc6d7c06d7836d7476d,
        0x70b6d6d06d6946d6596d61d6d5e36d5a86d56d6d5336d4f96d4bf6d4856d44b6,
        0xd4126d3d96d3a06d3676d32e6d2f66d2be6d2866d24e6d2166d1df6d1a76d170,
        0x6d1396d1036d0cc6d0956d05f6d0296cff36cfbe6cf886cf536cf1d6cee86ceb,
        0x36ce7f6ce4a6ce166cde26cdae6cd7a6cd466cd126ccdf6ccac6cc796cc466cc,
        0x136cbe16cbae6cb7c6cb4a6cb186cae66cab46ca836ca516ca206c9ef6c9be6c,
        0x98e6c95d6c92d6c8fc6c8cc6c89c6c86c6c83d6c80d6c7dd6c7ae6c77f6c7506,
        0xc7216c6f26c6c46c6956c6676c6396c60b6c5dd6c5af6c5826c5546c5276c4fa,
        0x6c4cd6c4a06c4736c4466c4196c3ed6c3c16c3956c3696c33d6c3116c2e56c2b,
        0xa6c28e6c2636c2386c20d6c1e26c1b76c18c6c1626c1386c10d6c0e36c0b96c0,
        0x8f6c0656c03c6c0126bfe96bfbf6bf966bf6d6bf446bf1b6bef26beca6bea16b,
        0xe796be516be286be006bdd86bdb16bd896bd616bd3a6bd126bceb6bcc46bc9d6,
        0xbc766bc4f6bc286bc026bbdb6bbb56bb8e6bb686bb426bb1c6baf66bad06baab,
        0x6ba856ba606ba3a6ba156b9f06b9cb6b9a66b9816b95c6b9386b9136b8ef6b8c,
        0xa6b8a66b8826b85e6b83a6b8166b7f26b7cf6b7ab6b7886b7646b7416b71e6b6,
        0xfb6b6d86b6b56b6926b6706b64d6b62a6b6086b5e66b5c46b5a16b57f6b55d6b,
        0x53c6b51a6b4f86b4d76b4b56b4946b4726b4516b4306b40f6b3ee6b3cd6b3ac6,
        0xb38c6b36b6b34b6b32a6b30a6b2ea6b2ca6b2a96b2896b26a6b24a6b22a6b20a,
        0x6b1eb6b1cb6b1ac6b18d6b16e6b14e6b12f6b1106b0f26b0d36b0b46b0956b07,
        0x76b0586b03a6b01c6affd6afdf6afc16afa36af856af686af4a6af2c6af0f6ae,
        0xf16aed46aeb66ae996ae7c6ae5f6ae426ae256ae086adeb6adcf6adb26ad956a,
        0xd796ad5d6ad406ad246ad086acec6acd06acb46ac986ac7c6ac606ac456ac296,
        0xac0e6abf26abd76abbc6aba16ab866ab6a6ab506ab356ab1a6aaff6aae46aaca,
        0x6aaaf6aa956aa7a6aa606aa466aa2c6aa126a9f86a9de6a9c46a9aa6a9906a97,
        0x76a95d6a9436a92a6a9116a8f76a8de6a8c56a8ac6a8936a87a6a8616a8486a8,
        0x2f6a8176a7fe6a7e56a7cd6a7b56a79c6a7846a76c6a7546a73b6a7236a70c6a,
        0x6f46a6dc6a6c46a6ac6a6956a67d6a6666a64e6a6376a6206a6096a5f16a5da6,
        0xa5c36a5ac6a5966a57f6a5686a5516a53b6a5246a50e6a4f76a4e16a4cb6a4b4,
        0x6a49e6a4886a4726a45c6a4466a4306a41a6a4056a3ef6a3d96a3c46a3ae6a39,
        0x96a3846a36e6a3596a3446a32f6a31a6a3056a2f06a2db6a2c66a2b26a29d6a2,
        0x886a2746a25f6a24b6a2376a2226a20e6a1fa6a1e66a1d26a1be6a1aa6a1966a,
        0x1826a16f6a15b6a1476a1346a1206a10d6a0f96a0e66a0d36a0c06a0ac6a0996,
        0xa0866a0736a0606a04e6a03b6a0286a0156a00369ff069fde69fcb69fb969fa7,
        0x69f9469f8269f7069f5e69f4c69f3a69f2869f1669f0569ef369ee169ed069eb,
        0xe69eac69e9b69e8a69e7869e6769e5669e4569e3469e2369e1269e0169df069d,
        0xdf69dce69dbe69dad69d9c69d8c69d7b69d6b69d5b69d4a69d3a69d2a69d1a69,
        0xd0a69cfa69cea69cda69cca69cba69cab69c9b69c8b69c7c69c6c69c5d69c4d6,
        0x9c3e69c2f69c1f69c1069c0169bf269be369bd469bc569bb669ba869b9969b8a,
        0x69b7c69b6d69b5f69b5069b4269b3369b2569b1769b0969afb69aed69adf69ad,
        0x169ac369ab569aa769a9969a8c69a7e69a7169a6369a5669a4869a3b69a2e69a,
        0x2069a1369a06699f9699ec699df699d2699c5699b8699ac6999f699926998669,
        0x9796996d6996069954699486993b6992f69923699176990b698ff698f3698e76,
        0x98db698d0698c4698b8698ad698a1698966988a6987f69874698686985d69852,
        0x698476983c69831698266981b6981069805697fb697f0697e5697db697d0697c,
        0x6697bb697b1697a76979d69792697886977e697746976a69760697566974d697,
        0x436973969730697266971d697136970a69700696f7696ee696e4696db696d269,
        0x6c9696c0696b7696ae696a66969d696946968c696836967a6967269669696616,
        0x96596965169648696406963869630696286962069618696106960969601695f9,
        0x695f2695ea695e3695db695d4695cc695c5695be695b7695b0695a9695a26959,
        0xb695946958d695866958069579695726956c695656955f69558695526954c695,
        0x466954069539695336952d69528695226951c69516695106950b695056950069,
        0x4fa694f5694ef694ea694e5694e0694db694d5694d0694cc694c7694c2694bd6,
        0x94b8694b4694af694aa694a6694a26949d6949969495694906948c6948869484,
        0x694806947c6947869475694716946d6946a69466694636945f6945c694586945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942b69429694276942569423694216941f6941d6941b694196941769,
        0x4166941469412694116940f6940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757fe757f6757e6757ce757ae757867575775720756e17569c7564f755fc755a,
        0x275542754db7546e753fc753847530775285751ff75174750e47505174fba74f,
        0x1f74e8174de074d3c74c9674bed74b4274a95749e67493574882747cf7471a74,
        0x664745ad744f57443c74383742ca74210741567409c73fe173f2773e6c73db27,
        0x3cf873c3f73b8573acc73a147395c738a4737ed7373773681735cc7351873464,
        0x733b2733007324e7319e730ee7304072f9272ee572e3972d8e72ce372c3a72b9,
        0x172aea72a437299e728f972855727b2727107266f725cf7253072492723f5723,
        0x58722bd7222372189720f07205971fc271f2c71e9771e0371d7071cdd71c4c71,
        0xbbb71b2c71a9d71a0f71982718f57186a717df71756716cd71644715bd715367,
        0x14b17142c713a771324712a17121f7119e7111e7109e7101f70fa170f2470ea7,
        0x70e2b70daf70d3570cbb70c4170bc970b5170ada70a63709ed70978709037088,
        0xf7081c707a970737706c570654705e470574705057049770429703bb7034f702,
        0xe2702777020c701a170137700ce700656fffc6ff946ff2d6fec66fe606fdfa6f,
        0xd956fd306fccc6fc686fc056fba26fb406fade6fa7d6fa1c6f9bb6f95b6f8fc6,
        0xf89d6f83e6f7e06f7826f7256f6c86f66c6f6106f5b56f5596f4ff6f4a56f44b,
        0x6f3f16f3986f3406f2e76f2906f2386f1e16f18a6f1346f0de6f0896f0346efd,
        0xf6ef8a6ef366eee36ee8f6ee3c6edea6ed986ed466ecf46eca36ec526ec026eb,
        0xb26eb626eb126eac36ea746ea266e9d86e98a6e93c6e8ef6e8a26e8566e8096e,
        0x7bd6e7726e7266e6db6e6916e6466e5fc6e5b26e5686e51f6e4d66e48e6e4456,
        0xe3fd6e3b56e36e6e3266e2df6e2986e2526e20c6e1c66e1806e13b6e0f66e0b1,
        0x6e06c6e0286dfe46dfa06df5c6df196ded66de936de506de0e6ddcc6dd8a6dd4,
        0x86dd076dcc66dc856dc446dc036dbc36db836db436db046dac56da866da476da,
        0x086d9ca6d98b6d94d6d9106d8d26d8956d8586d81b6d7de6d7a26d7656d7296d,
        0x6ed6d6b26d6766d63b6d6006d5c56d58a6d5506d5166d4dc6d4a26d4686d42f6,
        0xd3f56d3bc6d3836d34b6d3126d2da6d2a26d26a6d2326d1fa6d1c36d18c6d155,
        0x6d11e6d0e76d0b16d07a6d0446d00e6cfd86cfa36cf6d6cf386cf036cece6ce9,
        0x96ce646ce306cdfc6cdc86cd946cd606cd2c6ccf96ccc56cc926cc5f6cc2d6cb,
        0xfa6cbc76cb956cb636cb316caff6cacd6ca9c6ca6a6ca396ca086c9d76c9a66c,
        0x9756c9456c9146c8e46c8b46c8846c8546c8256c7f56c7c66c7976c7686c7396,
        0xc70a6c6db6c6ad6c67e6c6506c6226c5f46c5c66c5986c56b6c53d6c5106c4e3,
        0x6c4b66c4896c45c6c4306c4036c3d76c3ab6c37f6c3536c3276c2fb6c2cf6c2a,
        0x46c2796c24d6c2226c1f76c1cd6c1a26c1776c14d6c1226c0f86c0ce6c0a46c0,
        0x7a6c0506c0276bffd6bfd46bfab6bf816bf586bf306bf076bede6beb56be8d6b,
        0xe656be3c6be146bdec6bdc46bd9d6bd756bd4d6bd266bcff6bcd76bcb06bc896,
        0xbc626bc3c6bc156bbee6bbc86bba26bb7b6bb556bb2f6bb096bae36babe6ba98,
        0x6ba726ba4d6ba286ba036b9dd6b9b86b9946b96f6b94a6b9256b9016b8dd6b8b,
        0x86b8946b8706b84c6b8286b8046b7e16b7bd6b7996b7766b7536b7306b70c6b6,
        0xe96b6c66b6a46b6816b65e6b63c6b6196b5f76b5d56b5b26b5906b56e6b54c6b,
        0x52b6b5096b4e76b4c66b4a46b4836b4626b4416b41f6b3ff6b3de6b3bd6b39c6,
        0xb37b6b35b6b33a6b31a6b2fa6b2da6b2b96b2996b27a6b25a6b23a6b21a6b1fb,
        0x6b1db6b1bc6b19c6b17d6b15e6b13f6b1206b1016b0e26b0c36b0a56b0866b06,
        0x86b0496b02b6b00d6afee6afd06afb26af946af776af596af3b6af1d6af006ae,
        0xe26aec56aea86ae8b6ae6d6ae506ae336ae176adfa6addd6adc06ada46ad876a,
        0xd6b6ad4e6ad326ad166acfa6acde6acc26aca66ac8a6ac6e6ac536ac376ac1c6,
        0xac006abe56abc96abae6ab936ab786ab5d6ab426ab276ab0c6aaf26aad76aabd,
        0x6aaa26aa886aa6d6aa536aa396aa1f6aa056a9eb6a9d16a9b76a99d6a9836a96,
        0xa6a9506a9376a91d6a9046a8eb6a8d16a8b86a89f6a8866a86d6a8546a83c6a8,
        0x236a80a6a7f26a7d96a7c16a7a86a7906a7786a7606a7486a72f6a7176a7006a,
        0x6e86a6d06a6b86a6a16a6896a6726a65a6a6436a62b6a6146a5fd6a5e66a5cf6,
        0xa5b86a5a16a58a6a5736a55d6a5466a52f6a5196a5026a4ec6a4d66a4bf6a4a9,
        0x6a4936a47d6a4676a4516a43b6a4256a4106a3fa6a3e46a3cf6a3b96a3a46a38,
        0xe6a3796a3646a34f6a33a6a3246a30f6a2fb6a2e66a2d16a2bc6a2a76a2936a2,
        0x7e6a26a6a2556a2416a22d6a2186a2046a1f06a1dc6a1c86a1b46a1a06a18c6a,
        0x1786a1656a1516a13d6a12a6a1166a1036a0f06a0dc6a0c96a0b66a0a36a0906,
        0xa07d6a06a6a0576a0446a0316a01f6a00c69ffa69fe769fd569fc269fb069f9e,
        0x69f8b69f7969f6769f5569f4369f3169f1f69f0d69efc69eea69ed869ec769eb,
        0x569ea469e9269e8169e7069e5e69e4d69e3c69e2b69e1a69e0969df869de769d,
        0xd769dc669db569da569d9469d8469d7369d6369d5269d4269d3269d2269d1269,
        0xd0269cf269ce269cd269cc269cb269ca369c9369c8369c7469c6469c5569c466,
        0x9c3669c2769c1869c0969bfa69beb69bdc69bcd69bbe69baf69ba069b9269b83,
        0x69b7469b6669b5769b4969b3b69b2c69b1e69b1069b0269af469ae669ad869ac,
        0xa69abc69aae69aa069a9369a8569a7769a6a69a5c69a4f69a4269a3469a2769a,
        0x1a69a0d699ff699f2699e5699d9699cc699bf699b2699a5699996998c6998069,
        0x973699676995a6994e6994269935699296991d6991169905698f9698ed698e16,
        0x98d6698ca698be698b3698a76989b6989069885698796986e69863698586984c,
        0x69841698366982b69820698166980b69800697f5697eb697e0697d6697cb697c,
        0x1697b6697ac697a2697976978d69783697796976f697656975b6975269748697,
        0x3e697346972b69721697186970e69705696fc696f2696e9696e0696d7696ce69,
        0x6c5696bc696b3696aa696a16969969690696876967f696766966e696656965d6,
        0x96556964c696446963c696346962c696246961c696146960d69605695fd695f5,
        0x695ee695e6695df695d7695d0695c9695c2695ba695b3695ac695a56959e6959,
        0x7695906958a695836957c695766956f69569695626955c695556954f69549695,
        0x436953c69536695306952a695256951f69519695136950e6950869502694fd69,
        0x4f7694f2694ed694e7694e2694dd694d8694d3694ce694c9694c4694bf694bb6,
        0x94b6694b1694ad694a8694a46949f6949b69497694926948e6948a6948669482,
        0x6947e6947a69476694736946f6946b6946869464694616945d6945a694576945,
        0x4694506944d6944a6944769444694416943f6943c69439694376943469431694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941669,
        0x4156941369412694106940f6940d6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 182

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
        checkHeight grid (reachTick 133 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 133 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 133 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 182 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 182 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 182 :=
    (Slice.join 136639
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 182 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 182 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 182 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P182
