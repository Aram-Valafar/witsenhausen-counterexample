import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3ec7c3b17c34f7c2c87c21e7c1557c06c7bf697be4e7bd1d7bbd87ba8,
        0x57b9247b7b87b6427b4c67b3447b1c07b0397aeb07ad277aba07aa1a7a8967a7,
        0x147a5977a41c7a2a57a13279fc479e5a79cf579b9379a38798e07978d7963f79,
        0x4f5793b1792707913478ffc78eca78d9b78c7178b4a78a287890a787f0786d97,
        0x85c7784b8783ad782a5781a1780a077fa377ea977db277cbe77bcd77ae0779f5,
        0x7790d77828777457766677589774ae773d6773017722e7715d7708f76fc376ef,
        0x976e3176d6c76ca876be776b2776a6a769af768f57683e76788766d476622765,
        0x71764c2764157636a762c07621876171760cc7602875f8675ee575e4675da875,
        0xd0b75c7075bd775b3e75aa775a117597c758e975856757c575735756a7756197,
        0x558d7550175477753ee75366752df75258751d37514f750cc7504a74fc974f49,
        0x74ec974e4b74dcd74d5174cd574c5a74be074b6774aef74a7774a017498b7491,
        0x6748a17482e747bb74749746d874667745f7745887451a744ac7443f743d3743,
        0x67742fc7429274228741bf74156740ef740877402173fbb73f5673ef173e8d73,
        0xe2973dc673d6473d0273ca073c4073bdf73b8073b2173ac273a6473a06739a97,
        0x394c738f0738957383a737df737857372b736d27367973621735c9735727351b,
        0x734c57346f73419733c47336f7331b732c77327473221731ce7317c7312a730d,
        0x8730877303772fe772f9772f4772ef872ea972e5b72e0d72dbf72d7272d2572c,
        0xd972c8c72c4072bf572baa72b5f72b1572aca72a8172a37729ee729a57295d72,
        0x914728cc728857283e727f7727b07276a72724726de72699726537260f725ca7,
        0x258672542724fe724bb7247772435723f2723b07236e7232c722ea722a972268,
        0x72228721e7721a77216772127720e8720a97206a7202b71fed71faf71f7171f3,
        0x371ef671eb871e7b71e3f71e0271dc671d8a71d4e71d1271cd771c9c71c6171c,
        0x2671bec71bb271b7871b3e71b0471acb71a9271a5971a20719e7719af7197771,
        0x93f71907718d071898718617182a717f4717bd71787717517171b716e5716af7,
        0x167a7164571610715db715a6715727153d71509714d5714a27146e7143b71408,
        0x713d5713a27136f7133c7130a712d8712a6712747124271211711e0711af7117,
        0xe7114d7111c710ec710bb7108b7105b7102b70ffb70fcc70f9c70f6d70f3e70f,
        0x0f70ee070eb270e8370e5570e2770df970dcb70d9d70d6f70d4270d1570ce870,
        0xcbb70c8e70c6170c3470c0870bdc70baf70b8370b5870b2c70b0070ad570aa97,
        0x0a7e70a5370a28709fd709d3709a87097e7095370929708ff708d5708ac70882,
        0x708597082f70806707dd707b47078b707627073a70711706e9706c0706987067,
        0x07064870621705f9705d1705aa705837055b705347050d704e7704c070499704,
        0x737044c7042670400703da703b47038e70368703437031d702f8702d3702ae70,
        0x289702647023f7021a701f5701d1701ac7018870164701407011c700f8700d47,
        0x00b17008d700697004670023700006ffdd6ffba6ff976ff746ff516ff2f6ff0c,
        0x6feea6fec86fea56fe836fe616fe406fe1e6fdfc6fdda6fdb96fd976fd766fd5,
        0x56fd346fd136fcf26fcd16fcb06fc906fc6f6fc4f6fc2e6fc0e6fbee6fbce6fb,
        0xad6fb8e6fb6e6fb4e6fb2e6fb0f6faef6fad06fab06fa916fa726fa536fa346f,
        0xa156f9f66f9d86f9b96f99a6f97c6f95e6f93f6f9216f9036f8e56f8c76f8a96,
        0xf88b6f86e6f8506f8326f8156f7f86f7da6f7bd6f7a06f7836f7666f7496f72c,
        0x6f70f6f6f36f6d66f6ba6f69d6f6816f6656f6496f62c6f6106f5f46f5d96f5b,
        0xd6f5a16f5856f56a6f54e6f5336f5186f4fc6f4e16f4c66f4ab6f4906f4756f4,
        0x5a6f43f6f4256f40a6f3f06f3d56f3bb6f3a16f3866f36c6f3526f3386f31e6f,
        0x3046f2ea6f2d16f2b76f29d6f2846f26a6f2516f2386f21f6f2056f1ec6f1d36,
        0xf1ba6f1a16f1896f1706f1576f13e6f1266f10d6f0f56f0dd6f0c46f0ac6f094,
        0x6f07c6f0646f04c6f0346f01c6f0056efed6efd56efbe6efa66ef8f6ef786ef6,
        0x06ef496ef326ef1b6ef046eeed6eed66eebf6eea86ee926ee7b6ee646ee4e6ee,
        0x376ee216ee0b6edf56edde6edc86edb26ed9c6ed866ed706ed5a6ed456ed2f6e,
        0xd196ed046ecee6ecd96ecc36ecae6ec996ec846ec6f6ec596ec446ec2f6ec1b6,
        0xec066ebf16ebdc6ebc86ebb36eb9e6eb8a6eb766eb616eb4d6eb396eb246eb10,
        0x6eafc6eae86ead46eac06eaad6ea996ea856ea716ea5e6ea4a6ea376ea236ea1,
        0x06e9fd6e9ea6e9d66e9c36e9b06e99d6e98a6e9776e9646e9526e93f6e92c6e9,
        0x1a6e9076e8f46e8e26e8d06e8bd6e8ab6e8996e8876e8746e8626e8506e83e6e,
        0x82d6e81b6e8096e7f76e7e56e7d46e7c26e7b16e79f6e78e6e77d6e76b6e75a6,
        0xe7496e7386e7276e7166e7056e6f46e6e36e6d26e6c16e6b16e6a06e68f6e67f,
        0x6e66e6e65e6e64e6e63d6e62d6e61d6e60d6e5fc6e5ec6e5dc6e5cc6e5bd6e5a,
        0xd6e59d6e58d6e57d6e56e6e55e6e54f6e53f6e5306e5206e5116e5026e4f36e4,
        0xe36e4d46e4c56e4b66e4a76e4986e48a6e47b6e46c6e45d6e44f6e4406e4326e,
        0x4236e4156e4066e3f86e3ea6e3db6e3cd6e3bf6e3b16e3a36e3956e3876e3796,
        0xe36b6e35d6e3506e3426e3346e3276e3196e30c6e2fe6e2f16e2e46e2d66e2c9,
        0x6e2bc6e2af6e2a26e2956e2886e27b6e26e6e2616e2556e2486e23b6e22f6e22,
        0x26e2156e2096e1fd6e1f06e1e46e1d86e1cb6e1bf6e1b36e1a76e19b6e18f6e1,
        0x836e1776e16b6e1606e1546e1486e13d6e1316e1256e11a6e10f6e1036e0f86e,
        0x0ed6e0e16e0d66e0cb6e0c06e0b56e0aa6e09f6e0946e0896e07f6e0746e0696,
        0xe05e6e0546e0496e03f6e0346e02a6e0206e0156e00b6e0016dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbb6dfb16dfa76df9e6df946df8a6df816df776df6e6df6,
        0x56df5b6df526df496df3f6df366df2d6df246df1b6df126df096df006def86de,
        0xef6dee66dedd6ded56decc6dec46debb6deb36deaa6dea26de9a6de926de896d,
        0xe816de796de716de696de616de596de526de4a6de426de3a6de336de2b6de246,
        0xde1c6de156de0d6de066ddff6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb96ddb26ddab6dda56dd9e6dd976dd916dd8a6dd846dd7e6dd776dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3f67c3ce7c3807c30b7c2727c1b97c0e07bfea7beda7bdb47bc797bb2d7b9d,
        0x37b86c7b6fb7b5827b4037b2807b0fa7af727ade97ac617aadb7a9567a7d37a6,
        0x537a4d77a35e7a1ea7a07979f0d79da579c4279ae47998a79834796e47959879,
        0x4517930f791d17909778f6278e3178d0578bdc78ab8789987887c787647864f7,
        0x853e784317832878222781207802177f2577e2c77d3777c4577b5677a6977980,
        0x7789a777b6776d5775f67751b774417736b77297771c5770f57702876f5d76e9,
        0x476dce76d0976c4776b8776ac876a0c7695276899767e27672d7667a765c9765,
        0x197646b763bf763157626b761c47611e7607a75fd775f3575e9575df775d5975,
        0xcbe75c2375b8a75af275a5b759c6759327589f7580e7577d756ee75660755d37,
        0x5547754bc75432753a9753227529b75216751917510d7508b7500974f8874f09,
        0x74e8a74e0c74d8f74d1374c9774c1d74ba474b2b74ab374a3c749c674950748d,
        0xb74867747f474782747107469f7462f745c074551744e374475744097439d743,
        0x31742c77425d741f37418b74122740bb7405473fee73f8873f2373ebf73e5b73,
        0xdf773d9573d3373cd173c7073c0f73baf73b5073af173a9373a35739d77397b7,
        0x391e738c2738677380c737b273758736ff736a67364d735f57359e73546734f0,
        0x7349a73444733ee7339973345732f17329d7324a731f7731a57315373101730b,
        0x07305f7300f72fbe72f6f72f2072ed172e8272e3472de672d9972d4c72cff72c,
        0xb272c6672c1b72bcf72b8472b3a72aef72aa572a5c72a12729c9729817293872,
        0x8f0728a9728617281a727d37278d7274772701726bb7267672631725ec725a87,
        0x256472520724dc724997245672413723d17238f7234d7230b722ca7228972248,
        0x72207721c7721877214772108720c8720897204a7200c71fce71f9071f5271f1,
        0x471ed771e9a71e5d71e2071de471da871d6c71d3071cf571cb971c7e71c4471c,
        0x0971bcf71b9571b5b71b2171ae771aae71a7571a3c71a04719cb719937195b71,
        0x923718eb718b47187d718467180f717d8717a27176c7173571700716ca716947,
        0x165f7162a715f5715c07158c7155871523714ef714bb714887145471421713ee,
        0x713bb713887135671323712f1712bf7128d7125b7122a711f8711c7711967116,
        0x57113471104710d3710a371073710437101370fe470fb470f8570f5670f2770e,
        0xf870ec970e9a70e6c70e3e70e1070de270db470d8670d5970d2b70cfe70cd170,
        0xca470c7770c4b70c1e70bf270bc670b9970b6d70b4270b1670aea70abf70a947,
        0x0a6970a3e70a13709e8709bd70993709697093e70914708ea708c1708977086d,
        0x708447081b707f1707c87079f707777074e70725706fd706d5706ac706847065,
        0xc706347060d705e5705be705967056f7054870521704fa704d3704ad70486704,
        0x607043970413703ed703c7703a17037b70356703307030b702e5702c07029b70,
        0x276702517022c70208701e3701bf7019a70176701527012e7010a700e6700c27,
        0x009f7007b7005870034700116ffee6ffcb6ffa86ff856ff636ff406ff1e6fefb,
        0x6fed96feb76fe946fe726fe506fe2f6fe0d6fdeb6fdca6fda86fd876fd666fd4,
        0x46fd236fd026fce16fcc16fca06fc7f6fc5f6fc3e6fc1e6fbfe6fbde6fbbd6fb,
        0x9d6fb7e6fb5e6fb3e6fb1e6faff6fadf6fac06faa16fa826fa636fa446fa256f,
        0xa066f9e76f9c86f9aa6f98b6f96d6f94e6f9306f9126f8f46f8d66f8b86f89a6,
        0xf87c6f85f6f8416f8246f8066f7e96f7cc6f7af6f7916f7746f7576f73b6f71e,
        0x6f7016f6e56f6c86f6ac6f68f6f6736f6576f63a6f61e6f6026f5e66f5cb6f5a,
        0xf6f5936f5786f55c6f5416f5256f50a6f4ef6f4d46f4b86f49d6f4826f4686f4,
        0x4d6f4326f4176f3fd6f3e26f3c86f3ae6f3936f3796f35f6f3456f32b6f3116f,
        0x2f76f2de6f2c46f2aa6f2916f2776f25e6f2446f22b6f2126f1f96f1e06f1c76,
        0xf1ae6f1956f17c6f1636f14b6f1326f11a6f1016f0e96f0d16f0b86f0a06f088,
        0x6f0706f0586f0406f0286f0106eff96efe16efca6efb26ef9b6ef836ef6c6ef5,
        0x56ef3d6ef266ef0f6eef86eee16eeca6eeb46ee9d6ee866ee706ee596ee436ee,
        0x2c6ee166ee006ede96edd36edbd6eda76ed916ed7b6ed656ed506ed3a6ed246e,
        0xd0f6ecf96ece46ecce6ecb96eca46ec8e6ec796ec646ec4f6ec3a6ec256ec106,
        0xebfb6ebe76ebd26ebbd6eba96eb946eb806eb6b6eb576eb436eb2f6eb1a6eb06,
        0x6eaf26eade6eaca6eab76eaa36ea8f6ea7b6ea686ea546ea416ea2d6ea1a6ea0,
        0x66e9f36e9e06e9cd6e9ba6e9a76e9946e9816e96e6e95b6e9486e9356e9236e9,
        0x106e8fe6e8eb6e8d96e8c66e8b46e8a26e8906e87d6e86b6e8596e8476e8356e,
        0x8246e8126e8006e7ee6e7dd6e7cb6e7ba6e7a86e7976e7856e7746e7636e7516,
        0xe7406e72f6e71e6e70d6e6fc6e6eb6e6da6e6ca6e6b96e6a86e6986e6876e677,
        0x6e6666e6566e6456e6356e6256e6156e6056e5f46e5e46e5d46e5c56e5b56e5a,
        0x56e5956e5856e5766e5666e5566e5476e5386e5286e5196e5096e4fa6e4eb6e4,
        0xdc6e4cd6e4be6e4af6e4a06e4916e4826e4736e4656e4566e4476e4396e42a6e,
        0x41c6e40d6e3ff6e3f16e3e26e3d46e3c66e3b86e3aa6e39c6e38e6e3806e3726,
        0xe3646e3576e3496e33b6e32e6e3206e3136e3056e2f86e2ea6e2dd6e2d06e2c3,
        0x6e2b66e2a86e29b6e28e6e2816e2756e2686e25b6e24e6e2416e2356e2286e21,
        0xc6e20f6e2036e1f66e1ea6e1de6e1d16e1c56e1b96e1ad6e1a16e1956e1896e1,
        0x7d6e1716e1666e15a6e14e6e1426e1376e12b6e1206e1146e1096e0fe6e0f26e,
        0x0e76e0dc6e0d16e0c66e0ba6e0af6e0a56e09a6e08f6e0846e0796e06e6e0646,
        0xe0596e04f6e0446e03a6e02f6e0256e01b6e0106e0066dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb66dfac6dfa36df996df8f6df866df7c6df736df696df6,
        0x06df576df4d6df446df3b6df326df296df206df176df0e6df056defc6def36de,
        0xea6dee26ded96ded06dec86debf6deb76deaf6dea66de9e6de966de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4e6de466de3e6de376de2f6de276de206,
        0xde186de116de0a6de026ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddae6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd386dd336dd2d6dd286dd,
        0x226dd1c6dd176dd126dd0c6dd076dd026dcfd6dcf76dcf26dced6dce86dce36d,
        0xcde6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 209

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
        checkHeight grid (reachTick 151 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 209 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 209 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 209 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P209
