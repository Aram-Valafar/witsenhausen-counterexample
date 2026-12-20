import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff779fdb79fac79f6c79f1979eb879e4479dc179d3079c9079be379b2,
        0xa79a6679998798bf797de796f679607795117941679316792137910c7900178e,
        0xf578de778cd778bc778ab5789a47889278782786717856278452783457823978,
        0x12e7802577f1d77e1777d1377c1177b1177a13779177781d77726776307753d7,
        0x744b7735c77270771857709d76fb776ed276df076d1176c3376b5876a7e769a7,
        0x768d1767fe7672d7665e76590764c5763fb763347626e761aa760e87602875f6,
        0x975eac75df175d3875c8075bca75b1575a63759b17590275853757a7756fb756,
        0x52755a9755037545d753b97531675275751d5751367509974ffd74f6274ec874,
        0xe3074d9874d0274c6e74bda74b4774ab674a2574996749087487b747ef747647,
        0x46da74651745c974542744bc74436743b27432f742ad7422b741ab7412b740ac,
        0x7402e73fb173f3573eba73e3f73dc573d4c73cd473c5d73be673b7073afb73a8,
        0x773a13739a17392e738bd7384c737dc7376d736fe7369073623735b67354a734,
        0xdf734747340a733a073337732cf73267732007319a73134730ce7306a7300572,
        0xfa272f3f72edc72e7a72e1972db872d5772cf772c9872c3972bdb72b7d72b1f7,
        0x2ac372a6672a0a729af72954728f97289f72846727ed727947273c726e47268d,
        0x72636725df7258972534724de7248a72435723e17238e7233b722e8722957224,
        0x3721f2721a172150720ff720af720607201071fc171f7371f2471ed771e8971e,
        0x3c71def71da271d5671d0a71cbf71c7471c2971bde71b9471b4a71b0171ab871,
        0xa6f71a26719de719967194e71907718c07187971833717ed717a7717617171c7,
        0x16d7716927164e7160a715c6715827153f714fc714b97147671434713f2713b1,
        0x7136f7132e712ed712ac7126c7122c711ec711ac7116d7112d710ee710b07107,
        0x17103370ff570fb770f7a70f3d70f0070ec370e8670e4a70e0e70dd270d9670d,
        0x5b70d1f70ce470ca970c6f70c3470bfa70bc070b8770b4d70b1470adb70aa270,
        0xa6970a30709f8709c0709887095070919708e2708ab708747083d70806707d07,
        0x079a707647072e706f8706c37068e7065970624705ef705bb70586705527051e,
        0x704ea704b770483704507041d703ea703b7703857035270320702ee702bc7028,
        0xa7025970227701f6701c570194701637013270102700d2700a27007170042700,
        0x126ffe26ffb36ff846ff556ff266fef76fec86fe9a6fe6c6fe3d6fe0f6fde16f,
        0xdb46fd866fd596fd2b6fcfe6fcd16fca46fc776fc4b6fc1e6fbf26fbc66fb9a6,
        0xfb6e6fb426fb166faeb6fabf6fa946fa696fa3e6fa136f9e86f9be6f9936f969,
        0x6f93f6f9156f8eb6f8c16f8976f86e6f8446f81b6f7f26f7c86f7a06f7776f74,
        0xe6f7256f6fd6f6d56f6ac6f6846f65c6f6346f60d6f5e56f5bd6f5966f56f6f5,
        0x476f5206f4f96f4d36f4ac6f4856f45f6f4386f4126f3ec6f3c66f3a06f37a6f,
        0x3546f32f6f3096f2e46f2bf6f2996f2746f24f6f22a6f2066f1e16f1bd6f1986,
        0xf1746f14f6f12b6f1076f0e36f0c06f09c6f0786f0556f0316f00e6efeb6efc8,
        0x6efa56ef826ef5f6ef3c6ef1a6eef76eed56eeb26ee906ee6e6ee4c6ee2a6ee0,
        0x86ede66edc56eda36ed826ed606ed3f6ed1e6ecfd6ecdc6ecbb6ec9a6ec796ec,
        0x596ec386ec186ebf76ebd76ebb76eb976eb776eb576eb376eb176eaf76ead86e,
        0xab86ea996ea7a6ea5a6ea3b6ea1c6e9fd6e9de6e9c06e9a16e9826e9646e9456,
        0xe9276e9096e8ea6e8cc6e8ae6e8906e8726e8556e8376e8196e7fc6e7de6e7c1,
        0x6e7a46e7866e7696e74c6e72f6e7126e6f56e6d96e6bc6e69f6e6836e6666e64,
        0xa6e62e6e6126e5f56e5d96e5bd6e5a26e5866e56a6e54e6e5336e5176e4fc6e4,
        0xe06e4c56e4aa6e48f6e4746e4596e43e6e4236e4086e3ee6e3d36e3b86e39e6e,
        0x3846e3696e34f6e3356e31b6e3016e2e76e2cd6e2b36e2996e27f6e2666e24c6,
        0xe2336e2196e2006e1e76e1ce6e1b56e19b6e1826e16a6e1516e1386e11f6e107,
        0x6e0ee6e0d66e0bd6e0a56e08c6e0746e05c6e0446e02c6e0146dffc6dfe46dfc,
        0xc6dfb56df9d6df866df6e6df576df3f6df286df116defa6dee26decb6deb46de,
        0x9d6de876de706de596de426de2c6de156ddff6dde86ddd26ddbc6dda66dd906d,
        0xd796dd636dd4d6dd386dd226dd0c6dcf66dce16dccb6dcb56dca06dc8b6dc756,
        0xdc606dc4b6dc366dc216dc0b6dbf76dbe26dbcd6dbb86dba36db8f6db7a6db65,
        0x6db516db3c6db286db146db006daeb6dad76dac36daaf6da9b6da876da736da6,
        0x06da4c6da386da256da116d9fe6d9ea6d9d76d9c46d9b06d99d6d98a6d9776d9,
        0x646d9516d93e6d92b6d9186d9066d8f36d8e06d8ce6d8bb6d8a96d8966d8846d,
        0x8726d85f6d84d6d83b6d8296d8176d8056d7f36d7e16d7d06d7be6d7ac6d79b6,
        0xd7896d7786d7666d7556d7436d7326d7216d7106d6ff6d6ee6d6dd6d6cc6d6bb,
        0x6d6aa6d6996d6886d6786d6676d6576d6466d6366d6256d6156d6046d5f46d5e,
        0x46d5d46d5c46d5b46d5a46d5946d5846d5746d5646d5556d5456d5356d5266d5,
        0x166d5076d4f86d4e86d4d96d4ca6d4bb6d4ab6d49c6d48d6d47e6d46f6d4616d,
        0x4526d4436d4346d4266d4176d4086d3fa6d3ec6d3dd6d3cf6d3c06d3b26d3a46,
        0xd3966d3886d37a6d36c6d35e6d3506d3426d3346d3276d3196d30b6d2fe6d2f0,
        0x6d2e36d2d56d2c86d2bb6d2ae6d2a06d2936d2866d2796d26c6d25f6d2526d24,
        0x56d2396d22c6d21f6d2126d2066d1f96d1ed6d1e06d1d46d1c86d1bb6d1af6d1,
        0xa36d1976d18b6d17f6d1736d1676d15b6d14f6d1436d1386d12c6d1206d1156d,
        0x1096d0fe6d0f26d0e76d0db6d0d06d0c56d0ba6d0af6d0a46d0996d08e6d0836,
        0xd0786d06d6d0626d0576d04d6d0426d0386d02d6d0236d0186d00e6d0036cff9,
        0x6cfef6cfe56cfdb6cfd16cfc76cfbd6cfb36cfa96cf9f6cf956cf8c6cf826cf7,
        0x86cf6f6cf656cf5c6cf526cf496cf406cf366cf2d6cf246cf1b6cf126cf096cf,
        0x006cef76ceee6cee56cedc6ced46cecb6cec26ceba6ceb16cea96cea16ce986c,
        0xe906ce886ce7f6ce776ce6f6ce676ce5f6ce576ce4f6ce476ce406ce386ce306,
        0xce286ce216ce196ce126ce0a6ce036cdfc6cdf46cded6cde66cddf6cdd86cdd1,
        0x6cdca6cdc36cdbc6cdb56cdae6cda76cda16cd9a6cd936cd8d6cd866cd806cd7,
        0xa6cd736cd6d6cd676cd616cd5b6cd546cd4e6cd486cd436cd3d6cd376cd316cd,
        0x2b6cd266cd206cd1b6cd156cd106cd0a6cd056cd006ccfa6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26ccce6ccc96ccc46ccc06ccbb6ccb76ccb26ccae6,
        0xcca96cca56cca16cc9d6cc996cc946cc906cc8c6cc896cc856cc816cc7d6cc79,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffb79fe979fc379f8c79f4379ee879e7d79e0279d7879ce079c3979b8679ac,
        0x8799fe7992a7984e797697967d7958b7949279395792937918e7908578f7a78e,
        0x6d78d5e78c4e78b3d78a2b7891a78809786f8785e8784d9783ca782be781b278,
        0x0a877fa077e9977d9477c9177b9077a917799477899777a1776aa775b6774c37,
        0x73d3772e5771fa771107702976f4476e6176d8076ca176bc576aea76a127693b,
        0x7686776795766c5765f67652a7645f76397762d07620b761487608775fc875f0,
        0xa75e4e75d9475cdb75c2475b6f75abc75a0975959758aa757fd75751756a6755,
        0xfd75556754b07540b75367752c57522575185750e77504a74faf74f1574e7c74,
        0xde474d4d74cb874c2374b9074afe74a6d749de7494f748c174835747a97471e7,
        0x46957460c74585744fe74479743f474370742ee7426c741eb7416b740eb7406d,
        0x73ff073f7373ef773e7c73e0273d8973d1073c9873c2173bab73b3673ac173a4,
        0xd739da73967738f57388473814737a473735736c773659735ec7358073514734,
        0xa97343f733d57336c733037329b73234731cd73167731017309c7303772fd372,
        0xf7072f0d72eab72e4972de872d8772d2772cc872c6872c0a72bac72b4e72af17,
        0x2a9472a38729dc7298172927728cc7287372819727c07276872710726b872661,
        0x7260a725b47255e72509724b47245f7240b723b77236472311722bf7226c7221,
        0xb721c97217872128720d7720877203871fe971f9a71f4b71efd71eb071e6271e,
        0x1571dc971d7c71d3071ce571c9971c4e71c0471bb971b6f71b2671adc71a9371,
        0xa4a71a02719ba719727192b718e37189d7185671810717ca717847173e716f97,
        0x16b4716707162c715e8715a4715607151d714da714987145571413713d171390,
        0x7134e7130d712cd7128c7124c7120c711cc7118c7114d7110e710cf710907105,
        0x27101470fd670f9970f5b70f1e70ee170ea470e6870e2c70df070db470d7870d,
        0x3d70d0270cc770c8c70c5270c1770bdd70ba370b6a70b3070af770abe70a8570,
        0xa4d70a14709dc709a47096c70935708fd708c67088f7085870822707eb707b57,
        0x077f7074970713706de706a8706737063e70609705d5705a07056c7053870504,
        0x704d17049d7046a7043670403703d17039e7036b7033970307702d5702a37027,
        0x1702407020f701dd701ac7017b7014b7011a700ea700ba700897005a7002a6ff,
        0xfa6ffcb6ff9b6ff6c6ff3d6ff0e6fee06feb16fe836fe546fe266fdf86fdcb6f,
        0xd9d6fd6f6fd426fd156fce86fcbb6fc8e6fc616fc356fc086fbdc6fbb06fb846,
        0xfb586fb2c6fb016fad56faaa6fa7f6fa536fa296f9fe6f9d36f9a96f97e6f954,
        0x6f92a6f9006f8d66f8ac6f8826f8596f82f6f8066f7dd6f7b46f78b6f7626f73,
        0xa6f7116f6e96f6c06f6986f6706f6486f6206f5f96f5d16f5aa6f5826f55b6f5,
        0x346f50d6f4e66f4bf6f4996f4726f44c6f4256f3ff6f3d96f3b36f38d6f3676f,
        0x3426f31c6f2f76f2d16f2ac6f2876f2626f23d6f2186f1f36f1cf6f1aa6f1866,
        0xf1626f13d6f1196f0f56f0d16f0ae6f08a6f0666f0436f0206effc6efd96efb6,
        0x6ef936ef706ef4e6ef2b6ef086eee66eec36eea16ee7f6ee5d6ee3b6ee196edf,
        0x76edd56edb46ed926ed716ed506ed2e6ed0d6ecec6eccb6ecaa6ec8a6ec696ec,
        0x486ec286ec076ebe76ebc76eba76eb876eb676eb476eb276eb076eae86eac86e,
        0xaa96ea896ea6a6ea4b6ea2c6ea0d6e9ee6e9cf6e9b06e9926e9736e9546e9366,
        0xe9186e8f96e8db6e8bd6e89f6e8816e8636e8466e8286e80a6e7ed6e7d06e7b2,
        0x6e7956e7786e75b6e73e6e7216e7046e6e76e6ca6e6ae6e6916e6756e6586e63,
        0xc6e6206e6046e5e76e5cb6e5af6e5946e5786e55c6e5416e5256e50a6e4ee6e4,
        0xd36e4b86e49c6e4816e4666e44b6e4306e4166e3fb6e3e06e3c66e3ab6e3916e,
        0x3766e35c6e3426e3286e30e6e2f46e2da6e2c06e2a66e28c6e2736e2596e2406,
        0xe2266e20d6e1f36e1da6e1c16e1a86e18f6e1766e15d6e1446e12c6e1136e0fa,
        0x6e0e26e0c96e0b16e0996e0806e0686e0506e0386e0206e0086dff06dfd86dfc,
        0x16dfa96df916df7a6df626df4b6df346df1c6df056deee6ded76dec06dea96de,
        0x926de7b6de646de4e6de376de216de0a6ddf46dddd6ddc76ddb16dd9b6dd846d,
        0xd6e6dd586dd426dd2d6dd176dd016dceb6dcd66dcc06dcab6dc956dc806dc6b6,
        0xdc556dc406dc2b6dc166dc016dbec6dbd76dbc26dbae6db996db846db706db5b,
        0x6db476db326db1e6db0a6daf56dae16dacd6dab96daa56da916da7d6da6a6da5,
        0x66da426da2e6da1b6da076d9f46d9e16d9cd6d9ba6d9a76d9946d9806d96d6d9,
        0x5a6d9476d9356d9226d90f6d8fc6d8ea6d8d76d8c46d8b26d8a06d88d6d87b6d,
        0x8696d8566d8446d8326d8206d80e6d7fc6d7ea6d7d96d7c76d7b56d7a46d7926,
        0xd7806d76f6d75d6d74c6d73b6d72a6d7186d7076d6f66d6e56d6d46d6c36d6b2,
        0x6d6a26d6916d6806d66f6d65f6d64e6d63e6d62d6d61d6d60d6d5fc6d5ec6d5d,
        0xc6d5cc6d5bc6d5ac6d59c6d58c6d57c6d56c6d55d6d54d6d53d6d52e6d51e6d5,
        0x0f6d4ff6d4f06d4e16d4d16d4c26d4b36d4a46d4956d4866d4776d4686d4596d,
        0x44a6d43c6d42d6d41e6d4106d4016d3f36d3e46d3d66d3c86d3b96d3ab6d39d6,
        0xd38f6d3816d3736d3656d3576d3496d33b6d32e6d3206d3126d3056d2f76d2ea,
        0x6d2dc6d2cf6d2c16d2b46d2a76d29a6d28d6d2806d2736d2666d2596d24c6d23,
        0xf6d2326d2256d2196d20c6d2006d1f36d1e76d1da6d1ce6d1c16d1b56d1a96d1,
        0x9d6d1916d1856d1796d16d6d1616d1556d1496d13d6d1326d1266d11a6d10f6d,
        0x1036d0f86d0ec6d0e16d0d66d0cb6d0bf6d0b46d0a96d09e6d0936d0886d07d6,
        0xd0726d0686d05d6d0526d0476d03d6d0326d0286d01d6d0136d0096cffe6cff4,
        0x6cfea6cfe06cfd66cfcc6cfc26cfb86cfae6cfa46cf9a6cf906cf876cf7d6cf7,
        0x36cf6a6cf606cf576cf4e6cf446cf3b6cf326cf296cf1f6cf166cf0d6cf046ce,
        0xfb6cef26ceea6cee16ced86cecf6cec76cebe6ceb66cead6cea56ce9c6ce946c,
        0xe8c6ce836ce7b6ce736ce6b6ce636ce5b6ce536ce4b6ce436ce3c6ce346ce2c6,
        0xce256ce1d6ce156ce0e6ce076cdff6cdf86cdf16cde96cde26cddb6cdd46cdcd,
        0x6cdc66cdbf6cdb86cdb16cdab6cda46cd9d6cd976cd906cd8a6cd836cd7d6cd7,
        0x66cd706cd6a6cd646cd5e6cd576cd516cd4b6cd456cd406cd3a6cd346cd2e6cd,
        0x296cd236cd1d6cd186cd126cd0d6cd086cd026ccfd6ccf86ccf36ccee6cce86c,
        0xce36ccdf6ccda6ccd56ccd06cccb6ccc76ccc26ccbd6ccb96ccb46ccb06ccac6,
        0xcca76cca36cc9f6cc9b6cc966cc926cc8e6cc8b6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc706cc6d6cc696cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 200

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
        checkHeight grid (reachTick 147 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 200 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 200 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 200 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 200 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 200 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 200 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P200
