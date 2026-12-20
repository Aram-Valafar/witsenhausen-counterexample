import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fa767e6767c67679a767617671d766cc766717660a765997651d7649,
        0x87640a76373762d37622d7617e760ca7600e75f4d75e8775dbc75ced75c1975b,
        0x4275a687598b758ab757c9756e5756007551a754327534a75260751767508d74,
        0xfa374eb974dcf74ce674bfd74b1574a2e74947748617477d74699745b7744d57,
        0x43f574315742387415b7408073fa773ece73df773d2273c4e73b7c73aab739db,
        0x7390d7384073775736ac735e47351d7345873394732d273211731527309472fd,
        0x872f1d72e6372dab72cf472c3f72b8b72ad872a2772977728c87281b7276f726,
        0xc47261b72573724cc7242672381722de7223c7219b720fb7205c71fbf71f2271,
        0xe8771ded71d5471cbc71c2571b8f71afa71a66719d371941718b071821717927,
        0x170471677715eb71560714d67144c713c47133c712b671230711ab71127710a4,
        0x7102270fa070f1f70e9f70e2070da270d2470ca770c2b70bb070b3670abc70a4,
        0x3709ca70953708dc70865707f07077b707077069370620705ae7053d704cc704,
        0x5b703ec7037d7030e702a070233701c77015b700ef700847001a6ffb06ff476f,
        0xedf6fe776fe0f6fda86fd426fcdc6fc776fc126fbae6fb4a6fae76fa846fa216,
        0xf9c06f95e6f8fe6f89d6f83d6f7de6f77f6f7216f6c36f6656f6086f5ac6f550,
        0x6f4f46f4986f43e6f3e36f3896f3306f2d66f27e6f2256f1cd6f1766f11f6f0c,
        0x86f0726f01c6efc66ef716ef1c6eec86ee746ee206edcd6ed7a6ed286ecd56ec,
        0x846ec326ebe16eb906eb406eaf06eaa06ea516ea026e9b36e9656e9166e8c96e,
        0x87b6e82e6e7e26e7956e7496e6fd6e6b26e6666e61c6e5d16e5876e53d6e4f36,
        0xe4aa6e4616e4186e3cf6e3876e33f6e2f76e2b06e2696e2226e1dc6e1956e14f,
        0x6e10a6e0c46e07f6e03a6dff66dfb16df6d6df296dee56dea26de5f6de1c6ddd,
        0xa6dd976dd556dd136dcd26dc906dc4f6dc0e6dbce6db8d6db4d6db0d6dacd6da,
        0x8e6da4e6da0f6d9d16d9926d9546d9166d8d86d89a6d85c6d81f6d7e26d7a56d,
        0x7696d72c6d6f06d6b46d6786d63d6d6016d5c66d58b6d5506d5166d4dc6d4a16,
        0xd4676d42e6d3f46d3bb6d3826d3496d3106d2d76d29f6d2676d22e6d1f76d1bf,
        0x6d1876d1506d1196d0e26d0ab6d0756d03e6d0086cfd26cf9c6cf676cf316cef,
        0xc6cec76ce926ce5d6ce286cdf46cdbf6cd8b6cd576cd236ccf06ccbc6cc896cc,
        0x566cc236cbf06cbbd6cb8b6cb586cb266caf46cac26ca906ca5f6ca2d6c9fc6c,
        0x9cb6c99a6c9696c9386c9086c8d76c8a76c8776c8476c8176c7e86c7b86c7896,
        0xc75a6c72b6c6fc6c6cd6c69e6c6706c6416c6136c5e56c5b76c5896c55c6c52e,
        0x6c5016c4d46c4a66c4796c44d6c4206c3f36c3c76c39a6c36e6c3426c3166c2e,
        0xa6c2bf6c2936c2686c23c6c2116c1e66c1bb6c1906c1666c13b6c1116c0e66c0,
        0xbc6c0926c0686c03e6c0156bfeb6bfc26bf986bf6f6bf466bf1d6bef46becb6b,
        0xea36be7a6be526be296be016bdd96bdb16bd896bd626bd3a6bd126bceb6bcc46,
        0xbc9d6bc756bc4f6bc286bc016bbda6bbb46bb8d6bb676bb416bb1b6baf56bacf,
        0x6baa96ba836ba5e6ba386ba136b9ee6b9c96b9a46b97f6b95a6b9356b9116b8e,
        0xc6b8c86b8a36b87f6b85b6b8376b8136b7ef6b7cb6b7a86b7846b7616b73d6b7,
        0x1a6b6f76b6d46b6b16b68e6b66b6b6496b6266b6046b5e16b5bf6b59d6b57b6b,
        0x5596b5376b5156b4f36b4d16b4b06b48e6b46d6b44c6b42b6b4096b3e86b3c86,
        0xb3a76b3866b3656b3456b3246b3046b2e46b2c36b2a36b2836b2636b2436b224,
        0x6b2046b1e46b1c56b1a56b1866b1676b1486b1286b1096b0eb6b0cc6b0ad6b08,
        0xe6b0706b0516b0336b0146aff66afd86afba6af9c6af7e6af606af426af256af,
        0x076aee96aecc6aeaf6ae916ae746ae576ae3a6ae1d6ae006ade36adc66adaa6a,
        0xd8d6ad716ad546ad386ad1c6acff6ace36acc76acab6ac8f6ac746ac586ac3c6,
        0xac216ac056abea6abce6abb36ab986ab7d6ab626ab476ab2c6ab116aaf66aadb,
        0x6aac16aaa66aa8c6aa716aa576aa3d6aa226aa086a9ee6a9d46a9ba6a9a16a98,
        0x76a96d6a9536a93a6a9206a9076a8ee6a8d46a8bb6a8a26a8896a8706a8576a8,
        0x3e6a8266a80d6a7f46a7dc6a7c36a7ab6a7926a77a6a7626a74a6a7326a71a6a,
        0x7026a6ea6a6d26a6ba6a6a26a68b6a6736a65c6a6446a62d6a6166a5fe6a5e76,
        0xa5d06a5b96a5a26a58b6a5756a55e6a5476a5306a51a6a5036a4ed6a4d76a4c0,
        0x6a4aa6a4946a47e6a4686a4526a43c6a4266a4106a3fa6a3e56a3cf6a3ba6a3a,
        0x46a38f6a3796a3646a34f6a33a6a3256a3106a2fb6a2e66a2d16a2bc6a2a76a2,
        0x936a27e6a2696a2556a2416a22c6a2186a2046a1f06a1db6a1c76a1b36a19f6a,
        0x18c6a1786a1646a1506a13d6a1296a1166a1026a0ef6a0dc6a0c86a0b56a0a26,
        0xa08f6a07c6a0696a0566a0436a0306a01e6a00b69ff869fe669fd369fc169faf,
        0x69f9c69f8a69f7869f6669f5469f4269f3069f1e69f0c69efa69ee869ed769ec,
        0x569eb469ea269e9169e7f69e6e69e5d69e4c69e3a69e2969e1869e0769df669d,
        0xe669dd569dc469db369da369d9269d8269d7169d6169d5069d4069d3069d2069,
        0xd1069d0069cf069ce069cd069cc069cb069ca069c9169c8169c7269c6269c536,
        0x9c4369c3469c2569c1669c0669bf769be869bd969bca69bbb69bad69b9e69b8f,
        0x69b8169b7269b6369b5569b4669b3869b2a69b1b69b0d69aff69af169ae369ad,
        0x569ac769ab969aab69a9e69a9069a8269a7569a6769a5a69a4c69a3f69a3169a,
        0x2469a1769a0a699fd699f0699e3699d6699c9699bc699af699a3699966998969,
        0x97d6997069964699576994b6993f69933699266991a6990e69902698f6698ea6,
        0x98df698d3698c7698bb698b0698a4698996988d69882698766986b6986069855,
        0x6984a6983e69833698286981e6981369808697fd697f2697e8697dd697d3697c,
        0x8697be697b3697a96979f697956978a69780697766976c69762697596974f697,
        0x456973b69732697286971e697156970b69702696f9696ef696e6696dd696d469,
        0x6cb696c2696b9696b0696a76969e696966968d696846967c696736966b696636,
        0x965a696526964a696426963969631696296962169619696126960a69602695fa,
        0x695f3695eb695e4695dc695d5695ce695c6695bf695b8695b1695aa695a36959,
        0xc695956958e69587695806957a695736956d695666956069559695536954d695,
        0x46695406953a695346952e69528695226951c69517695116950b695066950069,
        0x4fb694f5694f0694eb694e5694e0694db694d6694d1694cc694c7694c2694bd6,
        0x94b9694b4694af694ab694a6694a26949e6949969495694916948d6948869484,
        0x694806947d6947969475694716946d6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fd767f0767d6767b07677d7673f766f57669e7663d765d17655b764db7645,
        0x1763be7632376280761d5761237606b75fad75ee975e2175d5475c8275bad75a,
        0xd4759f97591a7583975756756727558c754a5753bd752d4751ea751017501774,
        0xf2d74e4474d5a74c7174b8974aa1749ba748d4747ee7470a7462774545744647,
        0x4384742a6741c9740ed7401373f3a73e6273d8c73cb773be473b1373a4273973,
        0x738a6737da737107364773580734ba733f67333373271731b1730f37303672f7,
        0xa72ec072e0772d4f72c9972be572b3172a7f729cf7291f72871727c572719726,
        0x6f725c67251f72478723d37232f7228c721eb7214a720ab7200d71f7071ed471,
        0xe3971da071d0771c7071bd971b4471ab071a1c7198a718f971868717d97174b7,
        0x16bd71631715a57151a714917140871380712f971273711ed71169710e571062,
        0x70fe170f5f70edf70e6070de170d6370ce670c6970bee70b7370af870a7f70a0,
        0x67098e70917708a07082a707b570741706cd7065a705e7705757050470493704,
        0x23703b470345702d77026a701fd7019070125700ba7004f6ffe56ff7c6ff136f,
        0xeab6fe436fddc6fd756fd0f6fca96fc446fbe06fb7c6fb186fab56fa536f9f06,
        0xf98f6f92e6f8cd6f86d6f80e6f7af6f7506f6f26f6946f6376f5da6f57d6f522,
        0x6f4c66f46b6f4106f3b66f35c6f3036f2aa6f2516f1f96f1a26f14a6f0f36f09,
        0xd6f0476eff16ef9c6ef476eef26ee9e6ee4a6edf76eda46ed516ecfe6ecac6ec,
        0x5b6ec0a6ebb96eb686eb186eac86ea786ea296e9da6e98c6e93d6e8f06e8a26e,
        0x8556e8086e7bb6e76f6e7236e6d76e68c6e6416e5f66e5ac6e5626e5186e4ce6,
        0xe4856e43c6e3f36e3ab6e3636e31b6e2d46e28d6e2466e1ff6e1b86e1726e12d,
        0x6e0e76e0a26e05d6e0186dfd36df8f6df4b6df076dec46de816de3e6ddfb6ddb,
        0x86dd766dd346dcf26dcb16dc706dc2f6dbee6dbad6db6d6db2d6daed6daad6da,
        0x6e6da2f6d9f06d9b16d9736d9356d8f76d8b96d87b6d83e6d8016d7c46d7876d,
        0x74a6d70e6d6d26d6966d65a6d61f6d5e46d5a96d56e6d5336d4f96d4be6d4846,
        0xd44a6d4116d3d76d39e6d3656d32c6d2f36d2bb6d2836d24a6d2136d1db6d1a3,
        0x6d16c6d1356d0fe6d0c76d0906d05a6d0236cfed6cfb76cf816cf4c6cf166cee,
        0x16ceac6ce776ce426ce0e6cdd96cda56cd716cd3d6cd096ccd66cca26cc6f6cc,
        0x3c6cc096cbd66cba46cb716cb3f6cb0d6cadb6caa96ca776ca466ca156c9e36c,
        0x9b26c9816c9516c9206c8f06c8bf6c88f6c85f6c82f6c8006c7d06c7a16c7716,
        0xc7426c7136c6e46c6b66c6876c6596c62a6c5fc6c5ce6c5a06c5736c5456c517,
        0x6c4ea6c4bd6c4906c4636c4366c4096c3dd6c3b16c3846c3586c32c6c3006c2d,
        0x46c2a96c27d6c2526c2276c1fc6c1d16c1a66c17b6c1506c1266c0fc6c0d16c0,
        0xa76c07d6c0536c0296c0006bfd66bfad6bf846bf5a6bf316bf086bee06beb76b,
        0xe8e6be666be3d6be156bded6bdc56bd9d6bd756bd4e6bd266bcff6bcd76bcb06,
        0xbc896bc626bc3b6bc146bbee6bbc76bba16bb7a6bb546bb2e6bb086bae26babc,
        0x6ba966ba716ba4b6ba266ba006b9db6b9b66b9916b96c6b9486b9236b8fe6b8d,
        0xa6b8b56b8916b86d6b8496b8256b8016b7dd6b7b96b7966b7726b74f6b72c6b7,
        0x096b6e56b6c26b69f6b67d6b65a6b6376b6156b5f26b5d06b5ae6b58c6b56a6b,
        0x5486b5266b5046b4e26b4c16b49f6b47e6b45c6b43b6b41a6b3f96b3d86b3b76,
        0xb3966b3766b3556b3346b3146b2f46b2d36b2b36b2936b2736b2536b2336b214,
        0x6b1f46b1d56b1b56b1966b1766b1576b1386b1196b0fa6b0db6b0bc6b09e6b07,
        0xf6b0606b0426b0246b0056afe76afc96afab6af8d6af6f6af516af336af166ae,
        0xf86aedb6aebd6aea06ae836ae656ae486ae2b6ae0e6adf26add56adb86ad9b6a,
        0xd7f6ad626ad466ad2a6ad0e6acf16acd56acb96ac9d6ac816ac666ac4a6ac2e6,
        0xac136abf76abdc6abc16aba56ab8a6ab6f6ab546ab396ab1e6ab036aae96aace,
        0x6aab36aa996aa7e6aa646aa4a6aa306aa156a9fb6a9e16a9c76a9ad6a9946a97,
        0xa6a9606a9476a92d6a9146a8fa6a8e16a8c86a8af6a8966a87d6a8646a84b6a8,
        0x326a8196a8016a7e86a7cf6a7b76a79f6a7866a76e6a7566a73e6a7266a70e6a,
        0x6f66a6de6a6c66a6ae6a6976a67f6a6676a6506a6396a6216a60a6a5f36a5dc6,
        0xa5c56a5ae6a5976a5806a5696a5526a53c6a5256a50f6a4f86a4e26a4cb6a4b5,
        0x6a49f6a4896a4736a45d6a4476a4316a41b6a4056a3f06a3da6a3c46a3af6a39,
        0x96a3846a36f6a3596a3446a32f6a31a6a3056a2f06a2db6a2c66a2b26a29d6a2,
        0x886a2746a25f6a24b6a2366a2226a20e6a1fa6a1e56a1d16a1bd6a1a96a1966a,
        0x1826a16e6a15a6a1476a1336a11f6a10c6a0f96a0e56a0d26a0bf6a0ac6a0986,
        0xa0856a0726a05f6a04d6a03a6a0276a0146a00269fef69fdd69fca69fb869fa5,
        0x69f9369f8169f6f69f5d69f4b69f3969f2769f1569f0369ef169ee069ece69eb,
        0xc69eab69e9969e8869e7769e6569e5469e4369e3269e2169e1069dff69dee69d,
        0xdd69dcc69dbc69dab69d9a69d8a69d7969d6969d5969d4869d3869d2869d1869,
        0xd0869cf869ce869cd869cc869cb869ca869c9969c8969c7969c6a69c5a69c4b6,
        0x9c3c69c2c69c1d69c0e69bff69bf069be169bd269bc369bb469ba569b9769b88,
        0x69b7969b6b69b5c69b4e69b3f69b3169b2369b1469b0669af869aea69adc69ac,
        0xe69ac069ab269aa569a9769a8969a7b69a6e69a6069a5369a4669a3869a2b69a,
        0x1e69a1069a03699f6699e9699dc699cf699c2699b6699a96999c699906998369,
        0x9766996a6995e6995169945699396992c699206991469908698fc698f0698e46,
        0x98d9698cd698c1698b5698aa6989e69893698876987c69871698656985a6984f,
        0x69844698396982e69823698186980d69802697f8697ed697e2697d8697cd697c,
        0x3697b9697ae697a46979a69790697856977b69771697676975d697546974a697,
        0x40697366972d697236971a6971069707696fd696f4696eb696e2696d9696cf69,
        0x6c6696bd696b5696ac696a36969a696916968969680696786966f696676965e6,
        0x96566964e696466963d696356962d696256961d696166960e69606695fe695f7,
        0x695ef695e8695e0695d9695d1695ca695c3695bb695b4695ad695a66959f6959,
        0x8695916958b695846957d695766957069569695636955c69556695506954a695,
        0x436953d69537695316952b695256951f6951a695146950e6950969503694fd69,
        0x4f8694f3694ed694e8694e3694de694d9694d3694ce694ca694c5694c0694bb6,
        0x94b6694b2694ad694a9694a4694a06949b69497694936948f6948a6948669482,
        0x6947e6947b69477694736946f6946c6946869465694616945e6945a694576945,
        0x4694516944d6944a6944769444694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941669,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 186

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
        checkHeight grid (reachTick 133 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 186 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 186 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 186 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 186 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 186 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 186 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P186
