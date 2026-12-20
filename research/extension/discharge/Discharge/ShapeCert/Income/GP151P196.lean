import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ffc78ff178fde78fc378fa178f7878f4778f1078ed278e8d78e4178de,
        0xf78d9778d3978cd578c6c78bfd78b8a78b1278a9578a147898f7890678879787,
        0xe978756786c0786277858b784ed7844d783ab7830778262781bb781137806a77,
        0xfbf77f1477e6877dbb77d0e77c6077bb277b0477a55779a7778f87784a7779c7,
        0x76ee7764077592774e5774397738c772e0772357718b770e17703876f8f76ee7,
        0x76e4076d9a76cf476c4f76bab76b0876a66769c47692376884767e576747766a,
        0x97660d76572764d77643d763a57630d76276761e07614b760b77602375f9175e,
        0xff75e6f75ddf75d5075cc275c3575ba875b1d75a9275a0975980758f87587075,
        0x7ea75764756e07565c755d975556754d575454753d475355752d775259751dc7,
        0x5160750e57506a74ff074f7774eff74e8774e1074d9a74d2474caf74c3b74bc7,
        0x74b5474ae274a7074a007498f74920748b174842747d474767746fb7468f7462,
        0x4745b97454f744e57447c74414743ac74345742de7427874213741ae74149740,
        0xe5740827401f73fbd73f5b73ef973e9973e3873dd873d7973d1a73cbc73c5e73,
        0xc0173ba473b4773aeb73a9073a35739da7398073926738cd738747381c737c47,
        0x376c73715736bf7366873612735bd7356873513734bf7346b73418733c573372,
        0x73320732ce7327d7322b731db7318a7313a730eb7309b7304c72ffe72faf72f6,
        0x272f1472ec772e7a72e2d72de172d9572d4a72cff72cb472c6972c1f72bd572b,
        0x8c72b4272afa72ab172a6972a21729d9729917294a72904728bd728777283172,
        0x7eb727a6727617271c726d7726937264f7260c725c87258572542724ff724bd7,
        0x247b72439723f8723b67237572335722f4722b47227472234721f4721b572176,
        0x72137720f9720ba7207c7203e7200171fc371f8671f4971f0d71ed071e9471e5,
        0x871e1c71de171da571d6a71d2f71cf471cba71c8071c4671c0c71bd271b9971b,
        0x5f71b2671aee71ab571a7d71a4471a0c719d57199d719667192e718f7718c071,
        0x88a718537181d717e7717b17177b7174671711716db716a7716727163d716097,
        0x15d4715a07156d7153971505714d27149f7146c7143971406713d4713a17136f,
        0x7133d7130b712da712a8712777124671215711e4711b3711827115271122710f,
        0x2710c27109271062710337100470fd570fa670f7770f4870f1970eeb70ebd70e,
        0x8f70e6170e3370e0570dd870daa70d7d70d5070d2370cf670cca70c9d70c7170,
        0xc4470c1870bec70bc070b9570b6970b3e70b1270ae770abc70a9170a6670a3c7,
        0x0a11709e7709bc70992709687093e70915708eb708c2708987086f708467081d,
        0x707f4707cb707a27077a707527072970701706d9706b170689706627063a7061,
        0x3705eb705c47059d705767054f7052870502704db704b57048e7046870442704,
        0x1c703f6703d0703ab70385703607033b70315702f0702cb702a6702817025d70,
        0x23870214701ef701cb701a7701837015f7013b70117700f4700d0700ad700897,
        0x006670043700206fffd6ffda6ffb76ff956ff726ff506ff2d6ff0b6fee96fec7,
        0x6fea56fe836fe616fe3f6fe1e6fdfc6fddb6fdba6fd986fd776fd566fd356fd1,
        0x56fcf46fcd36fcb26fc926fc726fc516fc316fc116fbf16fbd16fbb16fb916fb,
        0x726fb526fb336fb136faf46fad46fab56fa966fa776fa586fa3a6fa1b6f9fc6f,
        0x9de6f9bf6f9a16f9826f9646f9466f9286f90a6f8ec6f8ce6f8b06f8936f8756,
        0xf8586f83a6f81d6f8006f7e36f7c56f7a86f78b6f76f6f7526f7356f7196f6fc,
        0x6f6e06f6c36f6a76f68b6f66e6f6526f6366f61a6f5ff6f5e36f5c76f5ac6f59,
        0x06f5746f5596f53e6f5236f5076f4ec6f4d16f4b66f49b6f4816f4666f44b6f4,
        0x316f4166f3fc6f3e16f3c76f3ad6f3936f3796f35f6f3456f32b6f3116f2f76f,
        0x2de6f2c46f2aa6f2916f2786f25e6f2456f22c6f2136f1fa6f1e16f1c86f1af6,
        0xf1966f17e6f1656f14d6f1346f11c6f1036f0eb6f0d36f0bb6f0a36f08b6f073,
        0x6f05b6f0436f02b6f0136effc6efe46efcd6efb56ef9e6ef876ef706ef586ef4,
        0x16ef2a6ef136eefc6eee66eecf6eeb86eea16ee8b6ee746ee5e6ee476ee316ee,
        0x1b6ee056edee6edd86edc26edac6ed966ed816ed6b6ed556ed3f6ed2a6ed146e,
        0xcff6ece96ecd46ecbf6ecaa6ec946ec7f6ec6a6ec556ec406ec2b6ec176ec026,
        0xebed6ebd96ebc46ebb06eb9b6eb876eb726eb5e6eb4a6eb366eb226eb0e6eafa,
        0x6eae66ead26eabe6eaaa6ea976ea836ea6f6ea5c6ea486ea356ea226ea0e6e9f,
        0xb6e9e86e9d56e9c26e9af6e99c6e9896e9766e9636e9516e93e6e92b6e9196e9,
        0x066e8f46e8e16e8cf6e8bd6e8ab6e8986e8866e8746e8626e8506e83e6e82d6e,
        0x81b6e8096e7f76e7e66e7d46e7c36e7b16e7a06e78e6e77d6e76c6e75b6e74a6,
        0xe7396e7286e7176e7066e6f56e6e46e6d36e6c36e6b26e6a16e6916e6806e670,
        0x6e65f6e64f6e63f6e62f6e61f6e60e6e5fe6e5ee6e5de6e5ce6e5bf6e5af6e59,
        0xf6e58f6e5806e5706e5616e5516e5426e5326e5236e5146e5046e4f56e4e66e4,
        0xd76e4c86e4b96e4aa6e49b6e48c6e47e6e46f6e4606e4526e4436e4356e4266e,
        0x4186e4096e3fb6e3ed6e3df6e3d06e3c26e3b46e3a66e3986e38a6e37d6e36f6,
        0xe3616e3536e3466e3386e32b6e31d6e3106e3026e2f56e2e86e2da6e2cd6e2c0,
        0x6e2b36e2a66e2996e28c6e27f6e2726e2656e2596e24c6e23f6e2336e2266e21,
        0xa6e20d6e2016e1f46e1e86e1dc6e1d06e1c46e1b76e1ab6e19f6e1936e1886e1,
        0x7c6e1706e1646e1586e14d6e1416e1366e12a6e11f6e1136e1086e0fd6e0f16e,
        0x0e66e0db6e0d06e0c56e0ba6e0af6e0a46e0996e08e6e0836e0796e06e6e0636,
        0xe0596e04e6e0446e0396e02f6e0256e01a6e0106e0066dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb66dfac6dfa36df996df8f6df866df7c6df736df696df6,
        0x06df576df4e6df446df3b6df326df296df206df176df0e6df056defc6def46de,
        0xeb6dee26deda6ded16dec96dec06deb86deaf6dea76de9f6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4f6de476de3f6de376de306de286de216,
        0xde196de126de0b6de036ddfc6ddf56ddee6dde76dde06ddd96ddd26ddcb6ddc4,
        0x6ddbd6ddb66ddb06dda96dda26dd9c6dd956dd8f6dd886dd826dd7c6dd766dd6,
        0xf6dd696dd636dd5d6dd576dd516dd4b6dd456dd406dd3a6dd346dd2e6dd296dd,
        0x236dd1e6dd186dd136dd0e6dd086dd036dcfe6dcf96dcf46dcef6dcea6dce56d,
        0xce06dcdb6dcd66dcd16dccd6dcc86dcc36dcbf6dcba6dcb66dcb26dcad6dca96,
        0xdca56dca16dc9c6dc986dc946dc906dc8d6dc896dc856dc816dc7d6dc7a6dc76,
        0x6dc736dc6f6dc6c6dc686dc656dc626dc5e6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc466dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffe78ff678fe778fd078fb278f8d78f6078f2c78ef178eaf78e6778e1878dc,
        0x378d6878d0778ca078c3578bc478b4e78ad378a54789d17894a788bf78831787,
        0x9f7870a78673785d87853c7849d783fc78359782b57820e78167780be7801477,
        0xf6977ebe77e1177d6477cb777c0977b5b77aac779fe7794f778a1777f2777447,
        0x7696775e97753b7748e773e2773367728b771e0771367708c76fe376f3b76e93,
        0x76ded76d4776ca176bfd76b5976ab676a1476973768d37683476795766f87665,
        0xb765bf765247648a763f176359762c17622b76195761007606d75fda75f4875e,
        0xb775e2675d9775d0975c7b75bee75b6275ad775a4d759c47593b758b47582d75,
        0x7a7757227569e7561a755977551575494754147539475316752987521a7519e7,
        0x5122750a77502d74fb374f3b74ec374e4b74dd574d5f74ce974c7574c0174b8d,
        0x74b1b74aa974a38749c774957748e8748797480b7479e74731746c574659745e,
        0xe745847451a744b174448743e07437874311742ab74245741e07417b74117740,
        0xb37405073fee73f8b73f2a73ec973e6873e0873da973d4a73ceb73c8d73c2f73,
        0xbd273b7573b1973abd73a6273a07739ad73953738fa738a173848737f0737987,
        0x3741736ea736937363d735e8735927353e734e97349573442733ee7339b73349,
        0x732f7732a57325473203731b27316273112730c3730747302572fd672f8872f3,
        0xb72eed72ea072e5472e0772dbb72d7072d2472cd972c8f72c4472bfa72bb072b,
        0x6772b1e72ad572a8d72a45729fd729b57296e72927728e07289a728547280e72,
        0x7c8727837273e726fa726b5726717262d725ea725a67256372521724de7249c7,
        0x245a72418723d7723967235572314722d4722947225472214721d57219672157,
        0x72118720d97209b7205d7202071fe271fa571f6871f2b71eee71eb271e7671e3,
        0xa71dfe71dc371d8871d4d71d1271cd771c9d71c6371c2971bef71bb571b7c71b,
        0x4371b0a71ad171a9971a6071a28719f0719b9719817194a71913718dc718a571,
        0x86f7183871802717cc71796717617172b716f6716c17168c7165771623715ef7,
        0x15ba71586715537151f714ec714b8714857145271420713ed713ba7138871356,
        0x71324712f2712c17128f7125e7122d711fc711cb7119b7116a7113a7110a710d,
        0xa710aa7107a7104b7101b70fec70fbd70f8e70f5f70f3170f0270ed470ea670e,
        0x7870e4a70e1c70dee70dc170d9470d6670d3970d0d70ce070cb370c8770c5a70,
        0xc2e70c0270bd670baa70b7f70b5370b2870afd70ad270aa770a7c70a5170a267,
        0x09fc709d2709a77097d709537092a70900708d6708ad708837085a7083170808,
        0x707df707b77078e707667073d70715706ed706c57069d706757064e70626705f,
        0xf705d8705b070589705627053c70515704ee704c8704a17047b704557042f704,
        0x09703e3703be70398703737034d7032870303702de702b9702947026f7024a70,
        0x22670202701dd701b970195701717014d7012970105700e2700be7009b700787,
        0x0055700317000e6ffec6ffc96ffa66ff836ff616ff3f6ff1c6fefa6fed86feb6,
        0x6fe946fe726fe506fe2f6fe0d6fdec6fdca6fda96fd886fd676fd466fd256fd0,
        0x46fce36fcc36fca26fc826fc616fc416fc216fc016fbe16fbc16fba16fb816fb,
        0x626fb426fb236fb036fae46fac56faa66fa876fa686fa496fa2a6fa0b6f9ed6f,
        0x9ce6f9b06f9926f9736f9556f9376f9196f8fb6f8dd6f8bf6f8a26f8846f8666,
        0xf8496f82c6f80e6f7f16f7d46f7b76f79a6f77d6f7606f7436f7276f70a6f6ee,
        0x6f6d16f6b56f6996f67d6f6606f6446f6286f60d6f5f16f5d56f5b96f59e6f58,
        0x26f5676f54b6f5306f5156f4fa6f4df6f4c46f4a96f48e6f4736f4596f43e6f4,
        0x236f4096f3ee6f3d46f3ba6f3a06f3866f36c6f3526f3386f31e6f3046f2ea6f,
        0x2d16f2b76f29e6f2846f26b6f2526f2396f21f6f2066f1ed6f1d46f1bc6f1a36,
        0xf18a6f1716f1596f1406f1286f10f6f0f76f0df6f0c76f0af6f0976f07f6f067,
        0x6f04f6f0376f01f6f0086eff06efd96efc16efaa6ef926ef7b6ef646ef4d6ef3,
        0x66ef1f6ef086eef16eeda6eec36eead6ee966ee806ee696ee536ee3c6ee266ee,
        0x106edf96ede36edcd6edb76eda16ed8c6ed766ed606ed4a6ed356ed1f6ed0a6e,
        0xcf46ecdf6ecc96ecb46ec9f6ec8a6ec756ec606ec4b6ec366ec216ec0c6ebf86,
        0xebe36ebce6ebba6eba56eb916eb7d6eb686eb546eb406eb2c6eb186eb046eaf0,
        0x6eadc6eac86eab46eaa06ea8d6ea796ea666ea526ea3f6ea2b6ea186ea056e9f,
        0x26e9de6e9cb6e9b86e9a56e9926e97f6e96d6e95a6e9476e9356e9226e90f6e8,
        0xfd6e8eb6e8d86e8c66e8b46e8a16e88f6e87d6e86b6e8596e8476e8356e8246e,
        0x8126e8006e7ef6e7dd6e7cb6e7ba6e7a96e7976e7866e7756e7636e7526e7416,
        0xe7306e71f6e70e6e6fd6e6ec6e6dc6e6cb6e6ba6e6aa6e6996e6896e6786e668,
        0x6e6576e6476e6376e6276e6166e6066e5f66e5e66e5d66e5c76e5b76e5a76e59,
        0x76e5886e5786e5686e5596e5496e53a6e52b6e51b6e50c6e4fd6e4ee6e4df6e4,
        0xd06e4c16e4b26e4a36e4946e4856e4766e4686e4596e44a6e43c6e42d6e41f6e,
        0x4116e4026e3f46e3e66e3d86e3c96e3bb6e3ad6e39f6e3916e3846e3766e3686,
        0xe35a6e34d6e33f6e3316e3246e3166e3096e2fc6e2ee6e2e16e2d46e2c76e2b9,
        0x6e2ac6e29f6e2926e2856e2796e26c6e25f6e2526e2466e2396e22c6e2206e21,
        0x36e2076e1fb6e1ee6e1e26e1d66e1ca6e1be6e1b16e1a56e1996e18d6e1826e1,
        0x766e16a6e15e6e1536e1476e13b6e1306e1246e1196e10e6e1026e0f76e0ec6e,
        0x0e06e0d56e0ca6e0bf6e0b46e0a96e09e6e0946e0896e07e6e0736e0696e05e6,
        0xe0536e0496e03e6e0346e02a6e01f6e0156e00b6e0016dff76dfed6dfe36dfd9,
        0x6dfcf6dfc56dfbb6dfb16dfa86df9e6df946df8b6df816df786df6e6df656df5,
        0xb6df526df496df406df376df2e6df256df1c6df136df0a6df016def86deef6de,
        0xe76dede6ded56decd6dec46debc6deb36deab6dea36de9b6de926de8a6de826d,
        0xe7a6de726de6a6de626de5a6de526de4b6de436de3b6de346de2c6de256de1d6,
        0xde166de0e6de076de006ddf96ddf16ddea6dde36dddc6ddd56ddce6ddc76ddc1,
        0x6ddba6ddb36ddac6dda66dd9f6dd996dd926dd8c6dd856dd7f6dd796dd726dd6,
        0xc6dd666dd606dd5a6dd546dd4e6dd486dd426dd3d6dd376dd316dd2c6dd266dd,
        0x216dd1b6dd166dd106dd0b6dd066dd006dcfb6dcf66dcf16dcec6dce76dce26d,
        0xcdd6dcd86dcd46dccf6dcca6dcc66dcc16dcbd6dcb86dcb46dcaf6dcab6dca76,
        0xdca36dc9f6dc9a6dc966dc926dc8e6dc8b6dc876dc836dc7f6dc7c6dc786dc74,
        0x6dc716dc6d6dc6a6dc676dc636dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc426dc406dc3d6dc3a6dc386dc366dc336dc316dc2e6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0e6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 196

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
        checkHeight grid (reachTick 151 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 196 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 196 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 196 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 196 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P196
