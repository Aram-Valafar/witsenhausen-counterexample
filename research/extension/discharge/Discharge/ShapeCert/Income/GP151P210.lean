import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7e97c7a67c7367c69d7c5dc7c4fb7c3f47c2d37c1977c0437bedd7bd6,
        0x87bbe57ba587b8c17b7277b5877b3e67b2447b0a17af007ad627abc67aa2d7a8,
        0x987a7087a57c7a3f57a2737a0f679f7f79e0d79ca079b39799d6798797972279,
        0x5cf7948279339791f5790b778f7d78e4878d1778beb78ac4789a078881787667,
        0x864f7853b7842c7832178219781147801377f1677e1c77d2577c3277b4177a54,
        0x77969778817779d776bb775db774ff774257734d77278771a6770d67700876f3,
        0xd76e7376dad76ce876c2576b6476aa5769e97692e76875767be7670976656765,
        0xa4764f5764467639a762ef762467619e760f87605475fb175f0f75e6f75dd175,
        0xd3375c9775bfd75b6475acc75a35759a07590c75879757e775757756c87563a7,
        0x55ad75521754967540c75384752fc75275751f07516b750e87506574fe474f63,
        0x74ee374e6574de774d6a74cee74c7374bf874b7f74b0674a8e74a17749a17492,
        0xc748b774843747d07475e746ec7467c7460b7459c7452d744bf74452743e6743,
        0x7a7430e742a47423a741d17416874100740997403273fcc73f6673f0173e9d73,
        0xe3973dd673d7373d1173cb073c4f73bee73b8e73b2f73ad073a7273a14739b77,
        0x395a738fe738a273847737ec7379273738736df736867362e735d67357e73527,
        0x734d17347b73425733d07337b73326732d27327f7322c731d97318773135730e,
        0x3730927304172ff172fa172f5172f0272eb372e6572e1772dc972d7c72d2f72c,
        0xe272c9672c4a72bfe72bb372b6872b1e72ad372a8972a40729f7729ae7296572,
        0x91d728d57288d72846727ff727b8727727272c726e6726a07265b72616725d27,
        0x258d7254972506724c27247f7243c723f9723b77237572333722f1722b07226f,
        0x7222e721ee721ae7216e7212e720ef720af720707203271ff371fb571f7771f3,
        0x971efc71ebe71e8171e4571e0871dcc71d9071d5471d1871cdd71ca271c6771c,
        0x2c71bf171bb771b7d71b4371b0a71ad071a9771a5e71a25719ed719b47197c71,
        0x9447190c718d57189d718667182f717f8717c27178c717557171f716ea716b47,
        0x167f7164971614715df715ab71576715427150e714da714a6714727143f7140c,
        0x713d9713a671373713417130e712dc712aa712787124771215711e4711b27118,
        0x17115171120710ef710bf7108f7105f7102f70fff70fd070fa070f7170f4270f,
        0x1370ee470eb570e8770e5870e2a70dfc70dce70da170d7370d4570d1870ceb70,
        0xcbe70c9170c6470c3870c0b70bdf70bb370b8770b5b70b2f70b0370ad870aac7,
        0x0a8170a5670a2b70a00709d6709ab70981709567092c70902708d8708af70885,
        0x7085b7083270809707e0707b77078e707657073c70714706eb706c37069b7067,
        0x37064b70623705fc705d4705ad705857055e7053770510704e9704c27049c704,
        0x757044f7042970402703dc703b6703917036b7034570320702fa702d5702b070,
        0x28b70266702417021c701f8701d3701af7018a70166701427011e700fa700d67,
        0x00b37008f7006c7004870025700026ffdf6ffbc6ff996ff766ff536ff316ff0e,
        0x6feec6feca6fea76fe856fe636fe416fe206fdfe6fddc6fdbb6fd996fd786fd5,
        0x76fd366fd156fcf46fcd36fcb26fc916fc716fc506fc306fc106fbef6fbcf6fb,
        0xaf6fb8f6fb6f6fb506fb306fb106faf16fad16fab26fa936fa746fa556fa366f,
        0xa176f9f86f9d96f9bb6f99c6f97e6f95f6f9416f9236f9046f8e66f8c86f8ab6,
        0xf88d6f86f6f8516f8346f8166f7f96f7dc6f7bf6f7a16f7846f7676f74a6f72e,
        0x6f7116f6f46f6d86f6bb6f69f6f6826f6666f64a6f62e6f6126f5f66f5da6f5b,
        0xe6f5a26f5876f56b6f5506f5346f5196f4fd6f4e26f4c76f4ac6f4916f4766f4,
        0x5b6f4416f4266f40b6f3f16f3d66f3bc6f3a26f3876f36d6f3536f3396f31f6f,
        0x3056f2eb6f2d26f2b86f29e6f2856f26b6f2526f2396f2206f2066f1ed6f1d46,
        0xf1bb6f1a26f18a6f1716f1586f13f6f1276f10e6f0f66f0de6f0c56f0ad6f095,
        0x6f07d6f0656f04d6f0356f01d6f0056efee6efd66efbf6efa76ef906ef786ef6,
        0x16ef4a6ef336ef1c6ef056eeee6eed76eec06eea96ee926ee7c6ee656ee4f6ee,
        0x386ee226ee0c6edf56eddf6edc96edb36ed9d6ed876ed716ed5b6ed456ed306e,
        0xd1a6ed056ecef6ecda6ecc46ecaf6ec9a6ec846ec6f6ec5a6ec456ec306ec1b6,
        0xec066ebf26ebdd6ebc86ebb46eb9f6eb8b6eb766eb626eb4e6eb396eb256eb11,
        0x6eafd6eae96ead56eac16eaad6ea996ea866ea726ea5e6ea4b6ea376ea246ea1,
        0x16e9fd6e9ea6e9d76e9c46e9b16e99e6e98b6e9786e9656e9526e93f6e92d6e9,
        0x1a6e9086e8f56e8e36e8d06e8be6e8ab6e8996e8876e8756e8636e8516e83f6e,
        0x82d6e81b6e8096e7f86e7e66e7d46e7c36e7b16e7a06e78e6e77d6e76c6e75a6,
        0xe7496e7386e7276e7166e7056e6f46e6e36e6d36e6c26e6b16e6a06e6906e67f,
        0x6e66f6e65e6e64e6e63e6e62d6e61d6e60d6e5fd6e5ed6e5dd6e5cd6e5bd6e5a,
        0xd6e59d6e58e6e57e6e56e6e55f6e54f6e5406e5306e5216e5116e5026e4f36e4,
        0xe46e4d56e4c66e4b76e4a86e4996e48a6e47b6e46c6e45e6e44f6e4406e4326e,
        0x4236e4156e4076e3f86e3ea6e3dc6e3cd6e3bf6e3b16e3a36e3956e3876e3796,
        0xe36c6e35e6e3506e3426e3356e3276e31a6e30c6e2ff6e2f16e2e46e2d76e2ca,
        0x6e2bc6e2af6e2a26e2956e2886e27b6e26e6e2626e2556e2486e23b6e22f6e22,
        0x26e2166e2096e1fd6e1f06e1e46e1d86e1cc6e1bf6e1b36e1a76e19b6e18f6e1,
        0x836e1776e16c6e1606e1546e1486e13d6e1316e1266e11a6e10f6e1036e0f86e,
        0x0ed6e0e26e0d66e0cb6e0c06e0b56e0aa6e09f6e0946e08a6e07f6e0746e0696,
        0xe05f6e0546e04a6e03f6e0356e02a6e0206e0166e00b6e0016dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbb6dfb16dfa86df9e6df946df8b6df816df786df6e6df6,
        0x56df5b6df526df496df406df366df2d6df246df1b6df126df096df006def86de,
        0xef6dee66dedd6ded56decc6dec46debb6deb36deaa6dea26de9a6de926de896d,
        0xe816de796de716de696de616de596de526de4a6de426de3a6de336de2b6de246,
        0xde1c6de156de0d6de066ddff6ddf86ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb96ddb26ddab6dda56dd9e6dd976dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7f57c7c77c76e7c6e97c63c7c56b7c4767c3627c2337c0eb7bf8e7be207bca,
        0x47bb1c7b98a7b7f17b6547b4b47b3127b1707afce7ae2e7ac927aaf77a9607a7,
        0xce7a6407a4b77a3327a1b27a03879ec479d5479bea79a8579926797cc7967679,
        0x527793dc79296791557901978ee178dae78c8078b5678a317890f787f2786d97,
        0x85c4784b3783a57829c781967809377f9477e9877da077cab77bb877ac9779dd,
        0x778f47780e7772b7764a7756c77491773b8772e27720f7713d7706e76fa276ed,
        0x776e0f76d4976c8676bc476b0476a477698b768d17681976763766af765fd765,
        0x4c7649d763f0763447629a761f27614b760a67600275f6075ebf75e2075d8275,
        0xce575c4a75bb075b1875a80759ea75956758c2758307579f7570f75680755f37,
        0x5566754db75451753c875340752b975232751ad75129750a67502474fa374f23,
        0x74ea474e2674da874d2c74cb074c3574bbb74b4274aca74a53749dc74966748f,
        0x17487d7480a7479774725746b474643745d474565744f6744897441c743b0743,
        0x44742d97426f742057419c74134740cc7406573fff73f9973f3473ecf73e6b73,
        0xe0773da473d4273ce073c7f73c1e73bbe73b5f73b0073aa173a43739e6739897,
        0x392c738d0738757381a737bf737657370c736b27365a73602735aa73553734fc,
        0x734a673450733fa733a573351732fc732a97325573202731b07315e7310c730b,
        0xb7306a7301972fc972f7972f2a72edb72e8c72e3e72df072da272d5572d0872c,
        0xbc72c7072c2472bd972b8d72b4372af872aae72a6572a1b729d2729897294172,
        0x8f9728b17286972822727db727957274f72709726c37267e72639725f4725af7,
        0x256b72527724e4724a07245d7241b723d8723967235472312722d1722907224f,
        0x7220e721ce7218e7214e7210e720cf72090720517201271fd471f9671f5871f1,
        0xa71edd71ea071e6371e2671dea71dae71d7271d3671cfb71cbf71c8471c4971c,
        0x0f71bd471b9a71b6071b2671aed71ab471a7a71a4271a09719d0719987196071,
        0x928718f0718b9718827184b71814717dd717a7717707173a71704716cf716997,
        0x16647162f715fa715c5715907155c71528714f4714c07148c7145971425713f2,
        0x713bf7138d7135a71327712f5712c3712917125f7122e711fc711cb7119a7116,
        0x97113871108710d7710a771077710477101770fe770fb870f8870f5970f2a70e,
        0xfb70ecd70e9e70e7070e4170e1370de570db770d8a70d5c70d2f70d0270cd470,
        0xca770c7b70c4e70c2170bf570bc970b9d70b7170b4570b1970aee70ac270a977,
        0x0a6c70a4170a16709eb709c0709967096c7094170917708ed708c37089a70870,
        0x708477081d707f4707cb707a270779707517072870700706d7706af706877065,
        0xf706377060f705e8705c070599705727054a70523704fd704d6704af70488704,
        0x627043c70415703ef703c9703a37037e70358703327030d702e8702c27029d70,
        0x278702537022f7020a701e5701c17019c7017870154701307010c700e8700c47,
        0x00a17007d7005a70037700136fff06ffcd6ffaa6ff876ff656ff426ff1f6fefd,
        0x6fedb6feb86fe966fe746fe526fe306fe0f6fded6fdcc6fdaa6fd896fd676fd4,
        0x66fd256fd046fce36fcc26fca26fc816fc606fc406fc206fbff6fbdf6fbbf6fb,
        0x9f6fb7f6fb5f6fb406fb206fb016fae16fac26faa26fa836fa646fa456fa266f,
        0xa076f9e96f9ca6f9ab6f98d6f96e6f9506f9326f9146f8f56f8d76f8ba6f89c6,
        0xf87e6f8606f8436f8256f8086f7ea6f7cd6f7b06f7936f7766f7596f73c6f71f,
        0x6f7026f6e66f6c96f6ad6f6906f6746f6586f63c6f6206f6046f5e86f5cc6f5b,
        0x06f5946f5796f55d6f5426f5266f50b6f4f06f4d56f4ba6f49f6f4846f4696f4,
        0x4e6f4336f4196f3fe6f3e46f3c96f3af6f3956f37a6f3606f3466f32c6f3126f,
        0x2f86f2df6f2c56f2ab6f2926f2786f25f6f2456f22c6f2136f1fa6f1e16f1c86,
        0xf1af6f1966f17d6f1646f14c6f1336f11b6f1026f0ea6f0d16f0b96f0a16f089,
        0x6f0716f0596f0416f0296f0116effa6efe26efca6efb36ef9b6ef846ef6d6ef5,
        0x56ef3e6ef276ef106eef96eee26eecb6eeb56ee9e6ee876ee716ee5a6ee436ee,
        0x2d6ee176ee006edea6edd46edbe6eda86ed926ed7c6ed666ed506ed3b6ed256e,
        0xd0f6ecfa6ece46eccf6ecba6eca46ec8f6ec7a6ec656ec506ec3b6ec266ec116,
        0xebfc6ebe76ebd36ebbe6eba96eb956eb806eb6c6eb586eb436eb2f6eb1b6eb07,
        0x6eaf36eadf6eacb6eab76eaa36ea906ea7c6ea686ea556ea416ea2e6ea1a6ea0,
        0x76e9f46e9e06e9cd6e9ba6e9a76e9946e9816e96e6e95c6e9496e9366e9236e9,
        0x116e8fe6e8ec6e8d96e8c76e8b56e8a26e8906e87e6e86c6e85a6e8486e8366e,
        0x8246e8126e8016e7ef6e7dd6e7cc6e7ba6e7a96e7976e7866e7746e7636e7526,
        0xe7416e7306e71f6e70e6e6fd6e6ec6e6db6e6ca6e6b96e6a96e6986e6886e677,
        0x6e6676e6566e6466e6366e6256e6156e6056e5f56e5e56e5d56e5c56e5b56e5a,
        0x56e5956e5866e5766e5666e5576e5476e5386e5286e5196e50a6e4fb6e4eb6e4,
        0xdc6e4cd6e4be6e4af6e4a06e4916e4836e4746e4656e4566e4486e4396e42b6e,
        0x41c6e40e6e3ff6e3f16e3e36e3d56e3c66e3b86e3aa6e39c6e38e6e3806e3726,
        0xe3656e3576e3496e33c6e32e6e3206e3136e3056e2f86e2eb6e2dd6e2d06e2c3,
        0x6e2b66e2a96e29c6e28f6e2826e2756e2686e25b6e24e6e2426e2356e2286e21,
        0xc6e20f6e2036e1f76e1ea6e1de6e1d26e1c56e1b96e1ad6e1a16e1956e1896e1,
        0x7d6e1726e1666e15a6e14e6e1436e1376e12b6e1206e1146e1096e0fe6e0f26e,
        0x0e76e0dc6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0846e0796e06f6e0646,
        0xe0596e04f6e0446e03a6e02f6e0256e01b6e0106e0066dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb66dfac6dfa36df996df8f6df866df7c6df736df696df6,
        0x06df576df4d6df446df3b6df326df296df206df176df0e6df056defc6def36de,
        0xeb6dee26ded96ded16dec86dec06deb76deaf6dea66de9e6de966de8e6de856d,
        0xe7d6de756de6d6de656de5d6de566de4e6de466de3e6de376de2f6de276de206,
        0xde186de116de0a6de026ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddaf6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf76dcf26dced6dce86dce36d,
        0xcde6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 210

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
        checkHeight grid (reachTick 151 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 210 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 210 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 210 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P210
