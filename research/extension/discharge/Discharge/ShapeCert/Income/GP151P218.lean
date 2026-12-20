import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P218

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e7be7e6fc7e5c37e4217e2287dff27dd7e7daeb7d83f7d5847d2c17d00,
        0x47cd4b7ca9a7c7f47c55d7c2d47c05c7bdf27bb977b94d7b7127b4e67b2c77b0,
        0xb77aeb57acbf7aad67a8f87a7277a5617a3a67a1f47a04e79eaf79d1b79b9079,
        0xa0c798917971d795b17944c792ef791987904778efc78db978c7a78b4178a0d7,
        0x88df787b6786927857278457783417822e781217801777f1177e0f77d1177c16,
        0x77b1f77a2b7793b7784e777647767d77599774b8773da772ff77227771517707,
        0xd76fac76ede76e1276d4976c8176bbc76afa76a397697a768be768037674b766,
        0x94765e07652d7647c763cc7631f76273761c9761207607a75fd475f3175e8e75,
        0xdee75d4e75cb175c1475b7975ae075a47759b17591b75886757f375762756d17,
        0x5641755b3755267549a7540f75385752fd75275751ef75169750e57506174fdf,
        0x74f5d74edd74e5d74dde74d6174ce474c6874bed74b7374af974a8174a097499,
        0x37491d748a774833747bf7474d746da74669745f9745897451a744ab7443d743,
        0xd174364742f97428e74223741ba74151740e8740817401a73fb373f4d73ee873,
        0xe8373e1f73dbc73d5973cf773c9573c3473bd373b7373b1373ab473a56739f87,
        0x399b7393e738e1738857382a737cf737757371b736c17366873610735b873560,
        0x73509734b27345c73406733b17335c73307732b37325f7320c731b9731677311,
        0x5730c3730727302172fd172f8172f3172ee272e9372e4572df672da972d5b72d,
        0x0e72cc172c7572c2972bde72b9272b4772afd72ab272a6972a1f729d67298d72,
        0x944728fc728b47286c72825727de72797727517270b726c57267f7263a725f57,
        0x25b07256c72528724e4724a17245e7241b723d8723967235472312722d07228f,
        0x7224e7220d721cd7218d7214d7210d720cd7208e7204f7201171fd271f9471f5,
        0x671f1871edb71e9e71e6171e2471de771dab71d6f71d3371cf871cbc71c8171c,
        0x4671c0b71bd171b9771b5d71b2371ae971ab071a7771a3e71a05719cc7199471,
        0x95c71924718ec718b57187d718467180f717d8717a27176c7173571700716ca7,
        0x16947165f7162a715f5715c07158b7155771522714ee714ba714877145371420,
        0x713ed713ba713877135471322712ef712bd7128b7125971228711f6711c57119,
        0x4711637113271101710d1710a071070710407101070fe170fb170f8270f5370f,
        0x2470ef570ec670e9770e6970e3a70e0c70dde70db070d8370d5570d2870cfa70,
        0xccd70ca070c7470c4770c1a70bee70bc270b9570b6970b3e70b1270ae670abb7,
        0x0a9070a6470a3970a0e709e4709b97098e709647093a70910708e6708bc70892,
        0x708697083f70816707ed707c37079a707727074970720706f8706cf706a77067,
        0xf706577062f70608705e0705b8705917056a705437051c704f5704ce704a7704,
        0x817045a704347040d703e7703c17039b70376703507032a70305702e0702ba70,
        0x295702707024b7022770202701dd701b970194701707014c7012870104700e07,
        0x00bc7009970075700527002e7000b6ffe86ffc56ffa26ff7f6ff5c6ff3a6ff17,
        0x6fef56fed36feb06fe8e6fe6c6fe4a6fe286fe076fde56fdc36fda26fd806fd5,
        0xf6fd3e6fd1d6fcfc6fcdb6fcba6fc996fc796fc586fc386fc176fbf76fbd76fb,
        0xb76fb976fb776fb576fb386fb186faf86fad96faba6fa9a6fa7b6fa5c6fa3d6f,
        0xa1e6f9ff6f9e06f9c26f9a36f9856f9666f9486f92a6f90b6f8ed6f8cf6f8b16,
        0xf8946f8766f8586f83a6f81d6f8006f7e26f7c56f7a86f78b6f76e6f7516f734,
        0x6f7176f6fa6f6de6f6c16f6a56f6886f66c6f6506f6346f6186f5fc6f5e06f5c,
        0x46f5a86f58c6f5716f5556f53a6f51e6f5036f4e86f4cd6f4b26f4976f47c6f4,
        0x616f4466f42b6f4116f3f66f3dc6f3c16f3a76f38d6f3726f3586f33e6f3246f,
        0x30a6f2f06f2d76f2bd6f2a36f28a6f2706f2576f23e6f2246f20b6f1f26f1d96,
        0xf1c06f1a76f18e6f1756f15d6f1446f12b6f1136f0fa6f0e26f0ca6f0b26f099,
        0x6f0816f0696f0516f0396f0216f00a6eff26efda6efc36efab6ef946ef7c6ef6,
        0x56ef4e6ef376ef206ef096eef26eedb6eec46eead6ee966ee806ee696ee526ee,
        0x3c6ee266ee0f6edf96ede36edcd6edb66eda06ed8a6ed756ed5f6ed496ed336e,
        0xd1e6ed086ecf26ecdd6ecc86ecb26ec9d6ec886ec736ec5d6ec486ec336ec1e6,
        0xec0a6ebf56ebe06ebcb6ebb76eba26eb8e6eb796eb656eb516eb3c6eb286eb14,
        0x6eb006eaec6ead86eac46eab06ea9c6ea896ea756ea616ea4e6ea3a6ea276ea1,
        0x36ea006e9ed6e9da6e9c66e9b36e9a06e98d6e97a6e9676e9556e9426e92f6e9,
        0x1d6e90a6e8f76e8e56e8d36e8c06e8ae6e89c6e8896e8776e8656e8536e8416e,
        0x82f6e81d6e80c6e7fa6e7e86e7d76e7c56e7b36e7a26e7916e77f6e76e6e75d6,
        0xe74b6e73a6e7296e7186e7076e6f66e6e56e6d56e6c46e6b36e6a26e6926e681,
        0x6e6716e6606e6506e6406e62f6e61f6e60f6e5ff6e5ef6e5df6e5cf6e5bf6e5a,
        0xf6e59f6e58f6e5806e5706e5606e5516e5416e5326e5226e5136e5046e4f56e4,
        0xe56e4d66e4c76e4b86e4a96e49a6e48b6e47d6e46e6e45f6e4506e4426e4336e,
        0x4256e4166e4086e3fa6e3eb6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6,
        0xe36d6e35f6e3516e3446e3366e3286e31b6e30d6e3006e2f36e2e56e2d86e2cb,
        0x6e2be6e2b06e2a36e2966e2896e27c6e2706e2636e2566e2496e23c6e2306e22,
        0x36e2176e20a6e1fe6e1f16e1e56e1d96e1cd6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16d6e1616e1556e1496e13e6e1326e1276e11b6e1106e1046e0f96e,
        0x0ee6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e07f6e0756e06a6,
        0xe05f6e0556e04a6e0406e0356e02b6e0216e0166e00c6e0026dff86dfee6dfe4,
        0x6dfd96dfd06dfc66dfbc6dfb26dfa86df9e6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de426de3b6de336de2c6de246,
        0xde1d6de156de0e6de066ddff6ddf86ddf16ddea6dde26dddb6ddd46ddcd6ddc7,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x26dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc566dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7e7df7e75c7e65e7e4ef7e3207e1087deb17dc2d7d98e7d6d97d41a7d15b7cea,
        0x07cbeb7c9407c6a17c4127c1927bf217bcbf7ba6c7b82a7b5f77b3d27b1ba7af,
        0xb27adb67abc77a9e47a80c7a6417a4807a2ca7a11f79f7c79de379c5379acb79,
        0x94c797d579665794fd7939c79242790ee78fa078e5978d1878bdc78aa6789757,
        0x88497872278601784e3783cb782b6781a67809b77f9377e8f77d8f77c9377b9a,
        0x77aa4779b2778c4777d8776f07760a77528774497736c77292771bb770e67701,
        0x476f4576e7876dad76ce476c1e76b5a76a99769d97691c76860767a7766ef766,
        0x3976586764d47642476375762c87621e76174760cd7602775f8275edf75e3e75,
        0xd9e75cff75c6275bc675b2c75a93759fc75965758d07583d757aa75719756897,
        0x55fa7556c754e075454753ca75341752b975232751ac75127750a37502074f9e,
        0x74f1d74e9d74e1e74d9f74d2274ca674c2a74bb074b3674abd74a45749ce7495,
        0x7748e27486d747f97478674713746a274631745c074551744e27447474407743,
        0x9a7432e742c374258741ee741857411c740b47404d73fe673f8073f1a73eb673,
        0xe5173ded73d8a73d2873cc673c6473c0373ba373b4373ae473a8573a27739c97,
        0x396c7390f738b373857737fc737a273747736ee736957363c735e37358c73534,
        0x734dd7348773431733db7338673331732dd7328973236731e3731907313e730e,
        0xc7309b7304a72ff972fa972f5972f0a72eba72e6c72e1d72dcf72d8272d3572c,
        0xe872c9b72c4f72c0372bb872b6d72b2272ad772a8d72a44729fa729b17296872,
        0x920728d8728907284872801727ba727747272e726e8726a27265d72617725d37,
        0x258e7254a72506724c37247f7243c723f9723b77237572333722f1722b07226e,
        0x7222e721ed721ad7216d7212d720ed720ae7206f7203071ff171fb371f7571f3,
        0x771efa71ebc71e7f71e4271e0671dc971d8d71d5171d1571cda71c9f71c6471c,
        0x2971bee71bb471b7a71b4071b0671acc71a9371a5a71a21719e9719b07197871,
        0x94071908718d071899718627182b717f4717bd71787717507171a716e5716af7,
        0x1679716447160f715da715a5715717153d71508714d4714a17146d7143971406,
        0x713d3713a07136d7133b71308712d6712a471272712407120f711de711ac7117,
        0xb7114a7111a710e9710b971088710587102870ff970fc970f9a70f6a70f3b70f,
        0x0c70edd70eaf70e8070e5270e2370df570dc770d9a70d6c70d3e70d1170ce470,
        0xcb770c8a70c5d70c3170c0470bd870bab70b7f70b5370b2870afc70ad170aa57,
        0x0a7a70a4f70a24709f9709ce709a4709797094f70925708fb708d1708a77087d,
        0x708547082a70801707d8707af707867075d707357070c706e4706bb706937066,
        0xb706437061b705f4705cc705a57057d705567052f70508704e1704ba70494704,
        0x6d7044770421703fa703d4703ae70389703637033d70318702f2702cd702a870,
        0x2837025e7023970214701f0701cb701a7701827015e7013a70116700f2700ce7,
        0x00ab7008770063700407001d6fffa6ffd66ffb36ff916ff6e6ff4b6ff296ff06,
        0x6fee46fec16fe9f6fe7d6fe5b6fe396fe176fdf66fdd46fdb36fd916fd706fd4,
        0xf6fd2d6fd0c6fceb6fccb6fcaa6fc896fc696fc486fc286fc076fbe76fbc76fb,
        0xa76fb876fb676fb476fb286fb086fae96fac96faaa6fa8b6fa6b6fa4c6fa2d6f,
        0xa0f6f9f06f9d16f9b26f9946f9756f9576f9396f91a6f8fc6f8de6f8c06f8a26,
        0xf8856f8676f8496f82c6f80e6f7f16f7d46f7b66f7996f77c6f75f6f7426f725,
        0x6f7096f6ec6f6cf6f6b36f6976f67a6f65e6f6426f6266f60a6f5ee6f5d26f5b,
        0x66f59a6f57f6f5636f5476f52c6f5116f4f56f4da6f4bf6f4a46f4896f46e6f4,
        0x536f4396f41e6f4036f3e96f3ce6f3b46f39a6f37f6f3656f34b6f3316f3176f,
        0x2fd6f2e46f2ca6f2b06f2976f27d6f2646f24a6f2316f2186f1ff6f1e56f1cc6,
        0xf1b36f19b6f1826f1696f1506f1386f11f6f1076f0ee6f0d66f0be6f0a56f08d,
        0x6f0756f05d6f0456f02d6f0166effe6efe66efcf6efb76efa06ef886ef716ef5,
        0xa6ef426ef2b6ef146eefd6eee66eecf6eeb86eea26ee8b6ee746ee5e6ee476ee,
        0x316ee1a6ee046edee6edd86edc26edab6ed956ed806ed6a6ed546ed3e6ed286e,
        0xd136ecfd6ece86ecd26ecbd6eca86ec926ec7d6ec686ec536ec3e6ec296ec146,
        0xebff6ebea6ebd66ebc16ebac6eb986eb836eb6f6eb5b6eb466eb326eb1e6eb0a,
        0x6eaf66eae26eace6eaba6eaa66ea926ea7f6ea6b6ea576ea446ea306ea1d6ea0,
        0xa6e9f66e9e36e9d06e9bd6e9aa6e9976e9846e9716e95e6e94b6e9396e9266e9,
        0x136e9016e8ee6e8dc6e8c96e8b76e8a56e8936e8806e86e6e85c6e84a6e8386e,
        0x8266e8156e8036e7f16e7df6e7ce6e7bc6e7ab6e7996e7886e7776e7656e7546,
        0xe7436e7326e7216e7106e6ff6e6ee6e6dd6e6cc6e6bb6e6ab6e69a6e6896e679,
        0x6e6686e6586e6486e6376e6276e6176e6076e5f76e5e76e5d76e5c76e5b76e5a,
        0x76e5976e5876e5786e5686e5596e5496e53a6e52a6e51b6e50b6e4fc6e4ed6e4,
        0xde6e4cf6e4c06e4b16e4a26e4936e4846e4756e4676e4586e4496e43b6e42c6e,
        0x41e6e40f6e4016e3f26e3e46e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746,
        0xe3666e3586e34b6e33d6e32f6e3226e3146e3076e2f96e2ec6e2df6e2d16e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25c6e2506e2436e2366e22a6e21,
        0xd6e2106e2046e1f86e1eb6e1df6e1d36e1c76e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1676e15b6e14f6e1446e1386e12c6e1216e1156e10a6e0ff6e0f36e,
        0x0e86e0dd6e0d26e0c76e0bb6e0b06e0a56e09b6e0906e0856e07a6e06f6e0656,
        0xe05a6e0506e0456e03b6e0306e0266e01b6e0116e0076dffd6dff36dfe96dfde,
        0x6dfd56dfcb6dfc16dfb76dfad6dfa36df9a6df906df866df7d6df736df6a6df6,
        0x16df576df4e6df456df3c6df326df296df206df176df0e6df056defd6def46de,
        0xeb6dee26deda6ded16dec86dec06deb86deaf6dea76de9e6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb66ddaf6dda86dda26dd9b6dd946dd8e6dd886dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf86dcf26dced6dce86dce36d,
        0xcdf6dcda6dcd56dcd06dccc6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc886dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 218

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
        checkHeight grid (reachTick 151 218) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 218 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 218 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 218 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 218 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 218 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 218 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 218 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 218 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 218 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 218 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P218
