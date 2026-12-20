import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3de7d37a7d2d67d1f67d0e07cf9d7ce2b7cc997cae97c9207c7447c55,
        0xe7c36c7c1747bf777bd7c7bb817b98b7b7987b5a97b3c17b1e17b0087ae357ac,
        0x6a7aaa87a8ed7a73b7a5907a3ec7a2517a0be79f3179dad79c2f79ab87994879,
        0x7de7967c7951f793c8792777912d78fe878ea878d6d78c3878b07789dc788b47,
        0x8792786747855b7844678335782287811e7801977f1777e1977d1e77c2777b33,
        0x77a42779557786a777837769e775bd774de7740277329772527717e770ac76fd,
        0xc76f0f76e4576d7c76cb676bf276b3176a71769b3768f87683e76786766d0766,
        0x1c7656a764b97640b7635e762b27620976161760ba7601575f7275ed075e3075,
        0xd9075cf375c5775bbc75b2375a8b759f47595e758ca75837757a575715756857,
        0x55f77556a754de75453753ca75341752b975233751ad75129750a57502374fa1,
        0x74f2074ea174e2274da474d2774cab74c3074bb674b3d74ac474a4c749d57495,
        0xf748ea74875748027478f7471d746ab7463a745ca7455b744ed7447f74412743,
        0xa574339742ce74264741fa7419174129740c17405973ff373f8d73f2773ec373,
        0xe5e73dfb73d9873d3573cd373c7273c1173bb173b5173af273a9373a35739d87,
        0x397b7391e738c2738667380b737b173757736fd736a47364b735f37359b73544,
        0x734ed7349673441733eb7339673341732ed7329973246731f3731a07314e730f,
        0xc730ab7305a7300972fb972f6972f1a72ecb72e7c72e2e72de072d9272d4572c,
        0xf872cac72c6072c1472bc872b7d72b3372ae872a9e72a5472a0b729c27297972,
        0x931728e8728a17285972812727cb727847273e726f8726b37266d72628725e37,
        0x259f7255b72517724d3724907244d7240a723c8723857234372302722c07227f,
        0x7223e721fe721bd7217d7213d720fe720be7207f720417200271fc471f8671f4,
        0x871f0a71ecd71e9071e5371e1671dda71d9d71d6171d2671cea71caf71c7471c,
        0x3971bff71bc471b8a71b5071b1671add71aa371a6a71a31719f9719c07198871,
        0x95071918718e0718a9718727183b71804717cd71797717617172a716f5716bf7,
        0x1689716547161f715ea715b5715817154c71518714e4714b07147d7144971416,
        0x713e3713b07137d7134a71318712e6712b471282712507121e711ed711bc7118,
        0xb7115a71129710f8710c87109871068710387100870fd870fa970f7970f4a70f,
        0x1b70eec70ebe70e8f70e6170e3270e0470dd670da970d7b70d4d70d2070cf370,
        0xcc670c9970c6c70c3f70c1370be670bba70b8e70b6270b3670b0b70adf70ab47,
        0x0a8870a5d70a3270a07709dd709b2709887095d7093370909708df708b57088c,
        0x70862708397080f707e6707bd707947076b707437071a706f2706c9706a17067,
        0x9706517062970602705da705b27058b705647053d70516704ef704c8704a1704,
        0x7b704547042e70408703e2703bc70396703707034b7032570300702da702b570,
        0x2907026b7024670221701fd701d8701b47018f7016b7014770123700ff700db7,
        0x00b870094700707004d7002a700066ffe36ffc06ff9d6ff7b6ff586ff356ff13,
        0x6fef06fece6feac6fe8a6fe686fe466fe246fe026fde16fdbf6fd9e6fd7c6fd5,
        0xb6fd3a6fd196fcf86fcd76fcb66fc956fc756fc546fc346fc146fbf36fbd36fb,
        0xb36fb936fb736fb536fb346fb146faf56fad56fab66fa976fa776fa586fa396f,
        0xa1a6f9fc6f9dd6f9be6f9a06f9816f9636f9446f9266f9086f8ea6f8cc6f8ae6,
        0xf8906f8726f8556f8376f81a6f7fc6f7df6f7c26f7a56f7886f76a6f74e6f731,
        0x6f7146f6f76f6db6f6be6f6a26f6856f6696f64d6f6316f6156f5f96f5dd6f5c,
        0x16f5a56f58a6f56e6f5526f5376f51c6f5006f4e56f4ca6f4af6f4946f4796f4,
        0x5e6f4436f4296f40e6f3f36f3d96f3bf6f3a46f38a6f3706f3566f33c6f3226f,
        0x3086f2ee6f2d46f2bb6f2a16f2876f26e6f2556f23b6f2226f2096f1f06f1d76,
        0xf1be6f1a56f18c6f1736f15a6f1426f1296f1116f0f86f0e06f0c86f0af6f097,
        0x6f07f6f0676f04f6f0376f01f6f0086eff06efd86efc16efa96ef926ef7a6ef6,
        0x36ef4c6ef356ef1e6ef076eef06eed96eec26eeab6ee946ee7e6ee676ee516ee,
        0x3a6ee246ee0d6edf76ede16edcb6edb56ed9f6ed896ed736ed5d6ed476ed326e,
        0xd1c6ed066ecf16ecdb6ecc66ecb16ec9b6ec866ec716ec5c6ec476ec326ec1d6,
        0xec086ebf36ebdf6ebca6ebb56eba16eb8c6eb786eb636eb4f6eb3b6eb276eb12,
        0x6eafe6eaea6ead66eac36eaaf6ea9b6ea876ea746ea606ea4c6ea396ea256ea1,
        0x26e9ff6e9eb6e9d86e9c56e9b26e99f6e98c6e9796e9666e9536e9416e92e6e9,
        0x1b6e9096e8f66e8e46e8d16e8bf6e8ad6e89a6e8886e8766e8646e8526e8406e,
        0x82e6e81c6e80b6e7f96e7e76e7d56e7c46e7b26e7a16e78f6e77e6e76d6e75c6,
        0xe74a6e7396e7286e7176e7066e6f56e6e46e6d46e6c36e6b26e6a16e6916e680,
        0x6e6706e65f6e64f6e63f6e62e6e61e6e60e6e5fe6e5ee6e5de6e5ce6e5be6e5a,
        0xe6e59e6e58e6e57f6e56f6e55f6e5506e5406e5316e5226e5126e5036e4f46e4,
        0xe56e4d66e4c66e4b76e4a86e49a6e48b6e47c6e46d6e45e6e4506e4416e4336e,
        0x4246e4166e4076e3f96e3eb6e3dc6e3ce6e3c06e3b26e3a46e3966e3886e37a6,
        0xe36c6e35e6e3516e3436e3356e3286e31a6e30d6e2ff6e2f26e2e56e2d76e2ca,
        0x6e2bd6e2b06e2a36e2966e2896e27c6e26f6e2626e2556e2496e23c6e22f6e22,
        0x36e2166e20a6e1fd6e1f16e1e56e1d86e1cc6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16c6e1606e1556e1496e13d6e1326e1266e11b6e10f6e1046e0f96e,
        0x0ed6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e07f6e0746e06a6,
        0xe05f6e0546e04a6e03f6e0356e02b6e0206e0166e00c6e0016dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbb6dfb26dfa86df9e6df956df8b6df816df786df6e6df6,
        0x56df5c6df526df496df406df376df2e6df246df1b6df126df0a6df016def86de,
        0xef6dee66dede6ded56decd6dec46debc6deb36deab6dea26de9a6de926de8a6d,
        0xe826de796de716de696de626de5a6de526de4a6de426de3b6de336de2b6de246,
        0xde1c6de156de0e6de066ddff6ddf86ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2a6dd,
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
        0x7d3ef7d3ac7d3287d2657d16a7d03d7cee27cd5f7cbbe7ca017c82f7c64d7c46,
        0x17c26c7c0717be767bc7b7ba827b88d7b69c7b4b17b2ce7b0f17af1b7ad4c7ab,
        0x867a9c87a8117a6627a4bb7a31c7a18579ff579e6d79cec79b71799fe7989179,
        0x72b795cc794727931e791d17908978f4678e0978cd178b9e78a7078947788227,
        0x8702785e7784cf783bc782ad781a27809a77f9777e9777d9b77ca277bac77aba,
        0x779cb778df777f6777107762d7754d7746f77395772bd771e7771147704476f7,
        0x576eaa76de076d1976c5476b9176ad076a12769557689a767e17672b76676765,
        0xc37651176462763b4763087625d761b47610d7606775fc375f2075e7f75de075,
        0xd4175ca575c0975b6f75ad675a3f759a97591475880757ee7575d756cd7563e7,
        0x55b075524754987540e75385752fd75276751f07516b750e77506474fe274f61,
        0x74ee074e6174de374d6674ce974c6e74bf374b7974b0074a8874a117499a7492,
        0x4748b07483b747c874756746e474673746027459374524744b674448743db743,
        0x6f74304742997422f741c57415d740f47408d7402673fc073f5a73ef573e9073,
        0xe2c73dc973d6673d0473ca273c4173be173b8173b2173ac373a6473a06739a97,
        0x394c738f07389473839737de737847372a736d0736777361f735c77356f73518,
        0x734c27346b73416733c07336b73317732c37326f7321c731c97317773125730d,
        0x3730827303172fe172f9172f4172ef272ea372e5572e0772db972d6c72d1f72c,
        0xd272c8672c3a72bee72ba372b5872b0d72ac372a7972a2f729e67299d7295572,
        0x90c728c47287d72835727ee727a8727617271b726d5726907264b72606725c17,
        0x257d72539724f5724b27246e7242b723e9723a67236472323722e1722a07225f,
        0x7221e721dd7219d7215d7211e720de7209f720607202171fe371fa571f6771f2,
        0x971eeb71eae71e7171e3471df871dbc71d7f71d4471d0871ccd71c9171c5671c,
        0x1c71be171ba771b6d71b3371af971ac071a8771a4e71a15719dc719a47196c71,
        0x934718fc718c57188d718567181f717e9717b27177c717457170f716da716a47,
        0x166f7163971604715d07159b7156771532714fe714ca71496714637142f713fc,
        0x713c9713967136471331712ff712cd7129b712697123771206711d4711a37117,
        0x27114171111710e0710b071080710507102070ff070fc070f9170f6270f3370f,
        0x0470ed570ea670e7870e4a70e1b70ded70dbf70d9270d6470d3770d0970cdc70,
        0xcaf70c8270c5670c2970bfd70bd070ba470b7870b4c70b2070af570ac970a9e7,
        0x0a7370a4870a1d709f2709c77099d70972709487091e708f4708ca708a070877,
        0x7084d70824707fb707d2707a970780707577072e70706706dd706b57068d7066,
        0x57063d70615705ee705c67059f70577705507052970502704db704b57048e704,
        0x68704417041b703f5703cf703a9703837035d7033870312702ed702c8702a370,
        0x27e70259702347020f701ea701c6701a27017d701597013570111700ed700c97,
        0x00a6700827005f7003b700186fff56ffd26ffaf6ff8c6ff696ff476ff246ff02,
        0x6fedf6febd6fe9b6fe796fe576fe356fe136fdf16fdd06fdae6fd8d6fd6c6fd4,
        0xa6fd296fd086fce76fcc66fca66fc856fc656fc446fc246fc036fbe36fbc36fb,
        0xa36fb836fb636fb446fb246fb046fae56fac56faa66fa876fa686fa496fa2a6f,
        0xa0b6f9ec6f9cd6f9af6f9906f9726f9536f9356f9176f8f96f8db6f8bd6f89f6,
        0xf8816f8646f8466f8286f80b6f7ee6f7d06f7b36f7966f7796f75c6f73f6f722,
        0x6f7066f6e96f6cc6f6b06f6946f6776f65b6f63f6f6236f6076f5eb6f5cf6f5b,
        0x36f5976f57c6f5606f5456f5296f50e6f4f36f4d76f4bc6f4a16f4866f46c6f4,
        0x516f4366f41b6f4016f3e66f3cc6f3b16f3976f37d6f3636f3496f32f6f3156f,
        0x2fb6f2e16f2c76f2ae6f2946f27b6f2616f2486f22f6f2156f1fc6f1e36f1ca6,
        0xf1b16f1986f17f6f1676f14e6f1356f11d6f1046f0ec6f0d46f0bb6f0a36f08b,
        0x6f0736f05b6f0436f02b6f0136effc6efe46efcc6efb56ef9e6ef866ef6f6ef5,
        0x86ef406ef296ef126eefb6eee46eecd6eeb66eea06ee896ee726ee5c6ee456ee,
        0x2f6ee196ee026edec6edd66edc06edaa6ed946ed7e6ed686ed526ed3c6ed276e,
        0xd116ecfc6ece66ecd16ecbb6eca66ec916ec7b6ec666ec516ec3c6ec276ec126,
        0xebfe6ebe96ebd46ebc06ebab6eb966eb826eb6e6eb596eb456eb316eb1d6eb08,
        0x6eaf46eae06eacc6eab96eaa56ea916ea7d6ea6a6ea566ea436ea2f6ea1c6ea0,
        0x86e9f56e9e26e9cf6e9bc6e9a86e9956e9836e9706e95d6e94a6e9376e9256e9,
        0x126e8ff6e8ed6e8db6e8c86e8b66e8a46e8916e87f6e86d6e85b6e8496e8376e,
        0x8256e8136e8026e7f06e7de6e7cd6e7bb6e7aa6e7986e7876e7756e7646e7536,
        0xe7426e7316e7206e70f6e6fe6e6ed6e6dc6e6cb6e6ba6e6aa6e6996e6896e678,
        0x6e6686e6576e6476e6366e6266e6166e6066e5f66e5e66e5d66e5c66e5b66e5a,
        0x66e5966e5876e5776e5676e5586e5486e5396e5296e51a6e50b6e4fb6e4ec6e4,
        0xdd6e4ce6e4bf6e4b06e4a16e4926e4836e4746e4666e4576e4486e43a6e42b6e,
        0x41d6e40e6e4006e3f26e3e36e3d56e3c76e3b96e3ab6e39d6e38f6e3816e3736,
        0xe3656e3586e34a6e33c6e32f6e3216e3146e3066e2f96e2eb6e2de6e2d16e2c4,
        0x6e2b66e2a96e29c6e28f6e2826e2756e2696e25c6e24f6e2426e2366e2296e21,
        0xc6e2106e2046e1f76e1eb6e1de6e1d26e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1666e15a6e14f6e1436e1376e12c6e1206e1156e10a6e0fe6e0f36e,
        0x0e86e0dc6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0846e07a6e06f6e0646,
        0xe05a6e04f6e0456e03a6e0306e0256e01b6e0116e0076dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb76dfad6dfa36df996df906df866df7d6df736df6a6df6,
        0x06df576df4e6df446df3b6df326df296df206df176df0e6df056defc6def46de,
        0xeb6dee26ded96ded16dec86dec06deb76deaf6dea76de9e6de966de8e6de866d,
        0xe7e6de756de6d6de666de5e6de566de4e6de466de3e6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddaf6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf76dcf26dced6dce86dce36d,
        0xcde6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 213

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
        checkHeight grid (reachTick 151 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 213 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 213 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 213 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P213
