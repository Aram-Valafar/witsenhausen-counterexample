import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ffa79fe779fc879f9c79f6479f2279ed379e7979e1579da679d2e79ca,
        0xc79c2279b8f79af379a51799a8798f87984379788796c8796047953c79470793,
        0xa0792ce791f9791227904978f6e78e9378db678cd878bfa78b1b78a3c7895d78,
        0x87d7879f786c0785e278505784297834d7827278198780bf77fe777f1177e3b7,
        0x7d6777c9477bc377af377a24779577788b777c0776f7776307756a774a5773e2,
        0x7732077260771a1770e47702876f6e76eb576dfe76d4876c9376be076b2e76a7,
        0xe769cf7692176875767ca7672176678765d27652c76488763e576343762a2762,
        0x0376165760c87602d75f9275ef975e6175dca75d3475c9f75c0b75b7975ae775,
        0xa57759c875939758ac75820757947570a75681755f975571754eb75465753e17,
        0x535d752da75258751d775157750d87505a74fdc74f6074ee474e6974dee74d75,
        0x74cfc74c8474c0d74b9774b2174aac74a38749c574952748e07486f747fe7478,
        0xe7471f746b074643745d574569744fd7449174427743bd74353742eb74282742,
        0x1b741b47414d740e8740827401e73fb973f5673ef373e9073e2e73dcd73d6c73,
        0xd0c73cac73c4d73bee73b9073b3273ad573a7873a1b739c07396473909738af7,
        0x3855737fc737a37374a736f27369a73643735ec7359673540734ea7349573440,
        0x733ec7339873345732f27329f7324d731fb731aa7315873108730b7730677301,
        0x872fc972f7a72f2b72edd72e8f72e4272df572da872d5c72d1072cc472c7972c,
        0x2e72be372b9972b4f72b0572abc72a7372a2a729e172999729517290a728c372,
        0x87c72835727ef727a9727637271e726d972694726507260b725c772584725407,
        0x24fd724ba7247872435723f3723b1723707232f722ee722ad7226c7222c721ec,
        0x721ad7216d7212e720ef720b0720727203371ff571fb871f7a71f3d71f0071ec,
        0x371e8671e4a71e0e71dd271d9671d5b71d1f71ce471caa71c6f71c3571bfb71b,
        0xc171b8771b4d71b1471adb71aa271a6971a31719f9719c171989719517191a71,
        0x8e2718ab718747183e71807717d17179b717657172f716fa716c47168f7165a7,
        0x1625715f1715bc715887155471520714ec714b971485714527141f713ec713ba,
        0x713877135571323712f1712bf7128d7125c7122a711f9711c871197711677113,
        0x671106710d6710a671076710467101670fe770fb870f8970f5a70f2b70efc70e,
        0xce70e9f70e7170e4370e1570de770dba70d8c70d5f70d3270d0570cd870cab70,
        0xc7e70c5270c2570bf970bcd70ba170b7570b4a70b1e70af370ac870a9c70a717,
        0x0a4770a1c709f1709c77099c70972709487091e708f4708cb708a1708787084e,
        0x70825707fc707d3707aa70782707597073170708706e0706b870690706687064,
        0x070619705f1705ca705a37057c705557052e70507704e0704ba704937046d704,
        0x4770420703fa703d5703af70389703647033e70319702f3702ce702a97028470,
        0x2607023b70216701f2701cd701a970185701617013d70119700f5700d2700ae7,
        0x008b7006770044700216fffe6ffdb6ffb86ff956ff736ff506ff2e6ff0b6fee9,
        0x6fec76fea56fe836fe616fe3f6fe1d6fdfc6fdda6fdb96fd976fd766fd556fd3,
        0x46fd136fcf26fcd26fcb16fc906fc706fc4f6fc2f6fc0f6fbef6fbcf6fbaf6fb,
        0x8f6fb6f6fb506fb306fb106faf16fad26fab26fa936fa746fa556fa366fa186f,
        0x9f96f9da6f9bc6f99d6f97f6f9606f9426f9246f9066f8e86f8ca6f8ac6f88f6,
        0xf8716f8536f8366f8196f7fb6f7de6f7c16f7a46f7876f76a6f74d6f7306f714,
        0x6f6f76f6db6f6be6f6a26f6856f6696f64d6f6316f6156f5f96f5dd6f5c26f5a,
        0x66f58a6f56f6f5536f5386f51d6f5016f4e66f4cb6f4b06f4956f47b6f4606f4,
        0x456f42a6f4106f3f56f3db6f3c16f3a66f38c6f3726f3586f33e6f3246f30a6f,
        0x2f16f2d76f2bd6f2a46f28a6f2716f2576f23e6f2256f20c6f1f36f1da6f1c16,
        0xf1a86f18f6f1766f15e6f1456f12d6f1146f0fc6f0e46f0cb6f0b36f09b6f083,
        0x6f06b6f0536f03b6f0246f00c6eff46efdd6efc56efae6ef966ef7f6ef686ef5,
        0x06ef396ef226ef0b6eef46eedd6eec76eeb06ee996ee836ee6c6ee566ee3f6ee,
        0x296ee136edfc6ede66edd06edba6eda46ed8e6ed786ed626ed4d6ed376ed216e,
        0xd0c6ecf66ece16eccc6ecb66eca16ec8c6ec776ec626ec4d6ec386ec236ec0e6,
        0xebf96ebe56ebd06ebbb6eba76eb926eb7e6eb6a6eb556eb416eb2d6eb196eb05,
        0x6eaf16eadd6eac96eab56eaa16ea8e6ea7a6ea666ea536ea3f6ea2c6ea196ea0,
        0x56e9f26e9df6e9cc6e9b96e9a66e9936e9806e96d6e95a6e9486e9356e9226e9,
        0x106e8fd6e8eb6e8d86e8c66e8b46e8a26e88f6e87d6e86b6e8596e8476e8356e,
        0x8236e8126e8006e7ee6e7dd6e7cb6e7ba6e7a86e7976e7856e7746e7636e7526,
        0xe7416e72f6e71e6e70e6e6fd6e6ec6e6db6e6ca6e6b96e6a96e6986e6886e677,
        0x6e6676e6566e6466e6366e6266e6156e6056e5f56e5e56e5d56e5c56e5b66e5a,
        0x66e5966e5866e5776e5676e5586e5486e5396e5296e51a6e50b6e4fb6e4ec6e4,
        0xdd6e4ce6e4bf6e4b06e4a16e4926e4846e4756e4666e4576e4496e43a6e42c6e,
        0x41d6e40f6e4016e3f26e3e46e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746,
        0xe3666e3586e34b6e33d6e32f6e3226e3146e3076e2fa6e2ec6e2df6e2d26e2c5,
        0x6e2b76e2aa6e29d6e2906e2836e2776e26a6e25d6e2506e2436e2376e22a6e21,
        0xe6e2116e2056e1f86e1ec6e1e06e1d46e1c76e1bb6e1af6e1a36e1976e18b6e1,
        0x7f6e1736e1686e15c6e1506e1456e1396e12d6e1226e1176e10b6e1006e0f56e,
        0x0e96e0de6e0d36e0c86e0bd6e0b26e0a76e09c6e0916e0866e07c6e0716e0666,
        0xe05c6e0516e0466e03c6e0326e0276e01d6e0136e0086dffe6dff46dfea6dfe0,
        0x6dfd66dfcc6dfc26dfb96dfaf6dfa56df9b6df926df886df7f6df756df6c6df6,
        0x26df596df506df466df3d6df346df2b6df226df196df106df076defe6def66de,
        0xed6dee46dedb6ded36deca6dec26deb96deb16dea96dea06de986de906de886d,
        0xe806de786de706de686de606de586de506de486de416de396de316de2a6de226,
        0xde1b6de136de0c6de056ddfd6ddf66ddef6dde86dde16ddda6ddd36ddcc6ddc5,
        0x6ddbe6ddb76ddb16ddaa6dda36dd9d6dd966dd906dd896dd836dd7d6dd766dd7,
        0x06dd6a6dd646dd5e6dd586dd526dd4c6dd466dd406dd3b6dd356dd2f6dd2a6dd,
        0x246dd1e6dd196dd146dd0e6dd096dd046dcfe6dcf96dcf46dcef6dcea6dce56d,
        0xce06dcdb6dcd76dcd26dccd6dcc96dcc46dcbf6dcbb6dcb66dcb26dcae6dca96,
        0xdca56dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc816dc7e6dc7a6dc76,
        0x6dc736dc6f6dc6c6dc696dc656dc626dc5f6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc476dc446dc416dc3f6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffd79ff079fd779fb279f8079f4379efa79ea679e4779dde79d6a79ced79c6,
        0x779bd879b4079aa2799fc799507989d797e579727796667959f794d579407793,
        0x37792637918d790b578fdb78f0078e2478d4678c6878b8a78aaa789cb788ec78,
        0x80d7872f786517857378496783ba782df782047812b7805377f7c77ea677dd17,
        0x7cfd77c2b77b5a77a8b779bd778f0778257775b77693775cc775077744377381,
        0x772c077200771427708676fca76f1176e5976da276ced76c3976b8676ad576a2,
        0x676978768cb7681f76775766cc766257657e764d97643676393762f276252761,
        0xb4761167607a75fdf75f4575eac75e1575d7e75ce975c5575bc275b3075a9f75,
        0xa0f75980758f275866757da7574f756c57563c755b57552e754a8754237539f7,
        0x531b75299752187519775118750997501b74f9e74f2174ea674e2b74db174d38,
        0x74cc074c4874bd274b5c74ae674a72749fe7498b74919748a774836747c67475,
        0x6746e7746797460c7459f74533744c77445c743f2743887431f742b67424e741,
        0xe7741807411a740b57405073feb73f8773f2473ec173e5f73dfe73d9c73d3c73,
        0xcdc73c7c73c1d73bbf73b6173b0373aa673a49739ed7399273937738dc738827,
        0x3828737cf737767371e736c67366e73617735c17356b73515734c07346b73416,
        0x733c27336e7331b732c87327673224731d27318173130730df7308f7304072ff,
        0x072fa172f5272f0472eb672e6972e1b72dce72d8272d3672cea72c9e72c5372c,
        0x0872bbe72b7472b2a72ae072a9772a4e72a06729bd729757292e728e67289f72,
        0x85972812727cc7278672741726fb726b6726727262d725e9725a5725627251f7,
        0x24dc724997245672414723d2723917234f7230e722cd7228d7224c7220c721cc,
        0x7218d7214d7210e720cf72091720527201471fd671f9971f5b71f1e71ee171ea,
        0x571e6871e2c71df071db471d7871d3d71d0271cc771c8c71c5271c1871bde71b,
        0xa471b6a71b3171af771abe71a8671a4d71a15719dd719a57196d71935718fe71,
        0x8c7718907185971822717ec717b6717807174a71714716df716aa71675716407,
        0x160b715d6715a27156e7153a71506714d37149f7146c7143971406713d3713a0,
        0x7136e7133c7130a712d8712a6712747124371212711e1711b07117f7114e7111,
        0xe710ee710be7108e7105e7102e70fff70fcf70fa070f7170f4270f1370ee570e,
        0xb670e8870e5a70e2c70dfe70dd070da370d7570d4870d1b70cee70cc170c9470,
        0xc6870c3c70c0f70be370bb770b8b70b5f70b3470b0870add70ab270a8770a5c7,
        0x0a3170a06709dc709b2709877095d7093370909708e0708b67088c708637083a,
        0x70811707e8707bf707967076d707457071c706f4706cc706a47067c706547062,
        0xd70605705de705b67058f70568705417051a704f3704cd704a6704807045a704,
        0x337040d703e7703c27039c70376703517032b70306702e1702bc702977027270,
        0x24d7022970204701e0701bb70197701737014f7012b70107700e3700c07009c7,
        0x007970056700327000f6ffec6ffc96ffa76ff846ff616ff3f6ff1c6fefa6fed8,
        0x6feb66fe946fe726fe506fe2e6fe0c6fdeb6fdc96fda86fd876fd666fd456fd2,
        0x46fd036fce26fcc16fca16fc806fc606fc3f6fc1f6fbff6fbdf6fbbf6fb9f6fb,
        0x7f6fb5f6fb406fb206fb016fae16fac26faa36fa846fa656fa466fa276fa086f,
        0x9e96f9cb6f9ac6f98e6f9706f9516f9336f9156f8f76f8d96f8bb6f89e6f8806,
        0xf8626f8456f8276f80a6f7ed6f7cf6f7b26f7956f7786f75b6f73f6f7226f705,
        0x6f6e96f6cc6f6b06f6946f6776f65b6f63f6f6236f6076f5eb6f5cf6f5b46f59,
        0x86f57d6f5616f5466f52a6f50f6f4f46f4d96f4be6f4a36f4886f46d6f4526f4,
        0x386f41d6f4036f3e86f3ce6f3b36f3996f37f6f3656f34b6f3316f3176f2fd6f,
        0x2e46f2ca6f2b06f2976f27d6f2646f24b6f2326f2186f1ff6f1e66f1cd6f1b46,
        0xf19c6f1836f16a6f1526f1396f1216f1086f0f06f0d76f0bf6f0a76f08f6f077,
        0x6f05f6f0476f02f6f0186f0006efe86efd16efb96efa26ef8b6ef736ef5c6ef4,
        0x56ef2e6ef176ef006eee96eed26eebb6eea56ee8e6ee776ee616ee4a6ee346ee,
        0x1e6ee076edf16eddb6edc56edaf6ed996ed836ed6d6ed586ed426ed2c6ed176e,
        0xd016ecec6ecd66ecc16ecac6ec966ec816ec6c6ec576ec426ec2d6ec186ec046,
        0xebef6ebda6ebc66ebb16eb9d6eb886eb746eb5f6eb4b6eb376eb236eb0f6eafb,
        0x6eae76ead36eabf6eaab6ea986ea846ea706ea5d6ea496ea366ea226ea0f6e9f,
        0xc6e9e96e9d56e9c26e9af6e99c6e9896e9766e9646e9516e93e6e92c6e9196e9,
        0x066e8f46e8e26e8cf6e8bd6e8ab6e8986e8866e8746e8626e8506e83e6e82c6e,
        0x81b6e8096e7f76e7e56e7d46e7c26e7b16e79f6e78e6e77d6e76b6e75a6e7496,
        0xe7386e7276e7166e7056e6f46e6e36e6d36e6c26e6b16e6a16e6906e67f6e66f,
        0x6e65f6e64e6e63e6e62e6e61e6e60d6e5fd6e5ed6e5dd6e5cd6e5bd6e5ae6e59,
        0xe6e58e6e57e6e56f6e55f6e5506e5406e5316e5226e5126e5036e4f46e4e56e4,
        0xd66e4c76e4b86e4a96e49a6e48b6e47c6e46d6e45f6e4506e4426e4336e4256e,
        0x4166e4086e3f96e3eb6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6e36d6,
        0xe35f6e3526e3446e3366e3296e31b6e30e6e3006e2f36e2e66e2d86e2cb6e2be,
        0x6e2b16e2a46e2976e28a6e27d6e2706e2636e2576e24a6e23d6e2316e2246e21,
        0x76e20b6e1ff6e1f26e1e66e1da6e1cd6e1c16e1b56e1a96e19d6e1916e1856e1,
        0x796e16e6e1626e1566e14a6e13f6e1336e1286e11c6e1116e1056e0fa6e0ef6e,
        0x0e46e0d96e0cd6e0c26e0b76e0ac6e0a16e0966e08c6e0816e0766e06b6e0616,
        0xe0566e04c6e0416e0376e02c6e0226e0186e00e6e0036dff96dfef6dfe56dfdb,
        0x6dfd16dfc76dfbd6dfb46dfaa6dfa06df976df8d6df836df7a6df706df676df5,
        0xe6df546df4b6df426df396df306df276df1e6df156df0c6df036defa6def16de,
        0xe86dee06ded76decf6dec66debe6deb56dead6dea46de9c6de946de8c6de846d,
        0xe7c6de746de6c6de646de5c6de546de4c6de446de3d6de356de2d6de266de1e6,
        0xde176de106de086de016ddfa6ddf36ddeb6dde46dddd6ddd66ddcf6ddc86ddc2,
        0x6ddbb6ddb46ddad6dda76dda06dd9a6dd936dd8d6dd866dd806dd7a6dd736dd6,
        0xd6dd676dd616dd5b6dd556dd4f6dd496dd436dd3d6dd386dd326dd2c6dd276dd,
        0x216dd1c6dd166dd116dd0c6dd066dd016dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd46dcd06dccb6dcc66dcc26dcbd6dcb96dcb46dcb06dcac6dca76,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc836dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 200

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
        checkHeight grid (reachTick 151 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 200 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 200 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 200 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 200 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P200
