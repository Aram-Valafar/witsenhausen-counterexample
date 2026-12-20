import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P221

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007f39d7f27b7f0af7ee587eb977e8957e5577e2077deac7db527d8017d4c,
        0x57d19b7ce857cb867c8a07c5d17c31b7c07a7bded7bb777b9157b6c47b4857b2,
        0x577b03b7ae2d7ac2e7aa3c7a8587a6817a4b77a2f77a14379f9879df979c6379,
        0xad579951797d579660794f47939079232790db78f8b78e4178cfd78bc078a877,
        0x895578827786ff785dc784be783a47828e7817d7807177f6877e6477d6377c66,
        0x77b6c77a777798477895777a9776c0775db774f8774187733c772627718a770b,
        0x576fe376f1476e4676d7c76cb376bed76b2976a67769a8768ea7682f76775766,
        0xbe7660876555764a3763f37634476298761ed761447609c75ff675f5275eaf75,
        0xe0e75d6e75cd075c3375b9775afd75a64759cd75937758a27580e7577c756eb7,
        0x565b755cc7553f754b3754277539d753147528c7520575180750fb7507774ff4,
        0x74f7274ef174e7174df374d7474cf774c7b74c0074b8574b0c74a9374a1b749a,
        0x47492e748b974844747d07475d746eb74679746087459874529744ba7444d743,
        0xdf74373743077429c74232741c87415f740f67408e7402773fc073f5a73ef573,
        0xe9073e2c73dc873d6573d0373ca173c4073bdf73b7f73b1f73ac073a6173a037,
        0x39a673949738ec7389073834737d97377f73725736cb736727361a735c17356a,
        0x73512734bc734657340f733ba7336573310732bc7326873215731c2731707311,
        0xe730cc7307b7302a72fd972f8972f3972eea72e9b72e4c72dfe72db072d6372d,
        0x1672cc972c7d72c3172be572b9972b4e72b0472ab972a6f72a26729dc7299372,
        0x94b72902728ba728737282b727e47279d7275772711726cb7268572640725fb7,
        0x25b6725727252e724ea724a77246372421723de7239b7235972317722d672295,
        0x7225372213721d2721927215272112720d372093720547201671fd771f9971f5,
        0xb71f1d71ee071ea271e6571e2971dec71db071d7471d3871cfc71cc171c8671c,
        0x4b71c1071bd571b9b71b6171b2771aed71ab471a7b71a4271a09719d07199871,
        0x96071928718f0718b9718817184a71813717dc717a67176f7173971703716cd7,
        0x1698716627162d715f8715c37158f7155a71526714f2714be7148a7145771423,
        0x713f0713bd7138a7135771325712f3712c07128e7125d7122b711f9711c87119,
        0x7711667113571104710d4710a471073710437101370fe470fb470f8570f5670f,
        0x2670ef870ec970e9a70e6c70e3d70e0f70de170db370d8570d5870d2a70cfd70,
        0xcd070ca370c7670c4970c1d70bf070bc470b9870b6c70b4070b1470ae970abd7,
        0x0a9270a6770a3c70a11709e6709bb70991709667093c70912708e8708be70894,
        0x7086b7084170818707ef707c67079d707747074b70722706fa706d2706a97068,
        0x170659706317060a705e2705ba705937056c705457051e704f7704d0704a9704,
        0x827045c704367040f703e9703c37039d70378703527032c70307702e1702bc70,
        0x297702727024d7022870204701df701bb70196701727014e7012a70106700e27,
        0x00be7009a7007770053700307000d6ffea6ffc76ffa46ff816ff5e6ff3b6ff19,
        0x6fef66fed46feb26fe906fe6e6fe4c6fe2a6fe086fde66fdc56fda36fd826fd6,
        0x16fd3f6fd1e6fcfd6fcdc6fcbc6fc9b6fc7a6fc5a6fc396fc196fbf96fbd86fb,
        0xb86fb986fb786fb596fb396fb196fafa6fada6fabb6fa9b6fa7c6fa5d6fa3e6f,
        0xa1f6fa006f9e26f9c36f9a46f9866f9676f9496f92b6f90d6f8ee6f8d06f8b36,
        0xf8956f8776f8596f83c6f81e6f8016f7e36f7c66f7a96f78c6f76f6f7526f735,
        0x6f7186f6fb6f6df6f6c26f6a66f6896f66d6f6516f6356f6196f5fd6f5e16f5c,
        0x56f5a96f58d6f5726f5566f53b6f51f6f5046f4e96f4ce6f4b36f4986f47d6f4,
        0x626f4476f42c6f4126f3f76f3dd6f3c26f3a86f38d6f3736f3596f33f6f3256f,
        0x30b6f2f16f2d86f2be6f2a46f28b6f2716f2586f23e6f2256f20c6f1f36f1da6,
        0xf1c16f1a86f18f6f1766f15d6f1456f12c6f1146f0fb6f0e36f0cb6f0b26f09a,
        0x6f0826f06a6f0526f03a6f0226f00a6eff36efdb6efc36efac6ef956ef7d6ef6,
        0x66ef4f6ef376ef206ef096eef26eedb6eec46eeae6ee976ee806ee6a6ee536ee,
        0x3d6ee266ee106edfa6ede36edcd6edb76eda16ed8b6ed756ed5f6ed4a6ed346e,
        0xd1e6ed096ecf36ecde6ecc86ecb36ec9e6ec886ec736ec5e6ec496ec346ec1f6,
        0xec0a6ebf56ebe16ebcc6ebb76eba36eb8e6eb7a6eb656eb516eb3d6eb296eb14,
        0x6eb006eaec6ead86eac46eab16ea9d6ea896ea756ea626ea4e6ea3b6ea276ea1,
        0x46ea016e9ed6e9da6e9c76e9b46e9a16e98e6e97b6e9686e9556e9426e9306e9,
        0x1d6e90a6e8f86e8e56e8d36e8c16e8ae6e89c6e88a6e8786e8666e8546e8426e,
        0x8306e81e6e80c6e7fa6e7e96e7d76e7c56e7b46e7a26e7916e7806e76e6e75d6,
        0xe74c6e73b6e72a6e7186e7076e6f76e6e66e6d56e6c46e6b36e6a36e6926e682,
        0x6e6716e6616e6506e6406e6306e61f6e60f6e5ff6e5ef6e5df6e5cf6e5bf6e5a,
        0xf6e59f6e5906e5806e5706e5616e5516e5426e5326e5236e5136e5046e4f56e4,
        0xe66e4d76e4c86e4b86e4aa6e49b6e48c6e47d6e46e6e45f6e4516e4426e4346e,
        0x4256e4176e4086e3fa6e3ec6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6,
        0xe36d6e35f6e3526e3446e3366e3296e31b6e30e6e3006e2f36e2e56e2d86e2cb,
        0x6e2be6e2b16e2a46e2966e28a6e27d6e2706e2636e2566e2496e23d6e2306e22,
        0x36e2176e20a6e1fe6e1f26e1e56e1d96e1cd6e1c16e1b46e1a86e19c6e1906e1,
        0x846e1796e16d6e1616e1556e1496e13e6e1326e1276e11b6e1106e1046e0f96e,
        0x0ee6e0e36e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e0806e0756e06a6,
        0xe0606e0556e04a6e0406e0356e02b6e0216e0166e00c6e0026dff86dfee6dfe4,
        0x6dfda6dfd06dfc66dfbc6dfb26dfa86df9f6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de436de3b6de336de2c6de246,
        0xde1d6de156de0e6de066ddff6ddf86ddf16ddea6dde26dddb6ddd46ddcd6ddc7,
        0x6ddc06ddb96ddb26ddac6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x26dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbc6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc666dc626dc5f6dc5c6dc596dc566dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc176dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7f3ce7f30a7f1927ef7e7ecef7ea0c7e6eb7e3a37e04e7dcf37d99d7d6577d32,
        0x57d0067ccfc7ca0a7c7317c46f7c1c47bf2d7bcac7ba407b7e77b59f7b3697b1,
        0x457af2f7ad297ab317a9467a7697a5997a3d47a21a7a06b79ec679d2b79b9979,
        0xa117989179718795a879440792df791857903178ee478d9e78c5d78b22789ec7,
        0x88bd787927866c7854c7842f7831878205780f677fec77ee577de277ce377be8,
        0x77af1779fc7790c7781e777347764d7756977488773a9772ce771f57711f7704,
        0xc76f7b76eac76de076d1776c5076b8b76ac876a07769497688c767d276719766,
        0x63765ae764fb7644a7639b762ee7624276198760f07604975fa475f0075e5e75,
        0xdbe75d1f75c8175be575b4a75ab075a1875982758ec75858757c575733756a37,
        0x561475585754f87546d753e275358752d075249751c27513d750b87503574fb3,
        0x74f3274eb174e3274db374d3674cb974c3d74bc274b4874acf74a57749e07496,
        0x9748f37487e7480a7479674724746b274641745d074561744f27448374416743,
        0xa97433d742d174267741fc741937412a740c27405a73ff473f8d73f2773ec273,
        0xe5e73dfa73d9773d3473cd273c7073c0f73baf73b4f73aef73a9073a32739d47,
        0x39777391a738be7386273807737ac73752736f87369f73646735ed735957353e,
        0x734e7734907343a733e57338f7333b732e6732927323f731ec7319973146730f,
        0x5730a3730527300172fb172f6172f1272ec272e7472e2572dd772d8a72d3c72c,
        0xef72ca372c5672c0b72bbf72b7472b2972adf72a9472a4b72a01729b87296f72,
        0x927728de728967284f72808727c17277a72734726ee726a8726637261e725d97,
        0x2594725507250c724c87248572442723ff723bd7237a72338722f7722b572274,
        0x72233721f2721b27217272132720f2720b3720747203571ff671fb871f7a71f3,
        0xc71efe71ec171e8471e4771e0a71dce71d9271d5671d1a71cde71ca371c6871c,
        0x2d71bf371bb871b7e71b4471b0a71ad171a9771a5e71a25719ed719b47197c71,
        0x9447190c718d47189d718667182f717f8717c17178b717547171e716e8716b37,
        0x167d7164871613715de715a971574715407150c714d8714a4714707143d7140a,
        0x713d6713a3713717133e7130c712d9712a7712757124471212711e1711af7117,
        0xe7114d7111d710ec710bc7108b7105b7102b70ffc70fcc70f9c70f6d70f3e70f,
        0x0f70ee070eb170e8370e5470e2670df870dca70d9c70d6f70d4170d1470ce770,
        0xcb970c8d70c6070c3370c0770bda70bae70b8270b5670b2a70aff70ad370aa87,
        0x0a7c70a5170a26709fb709d1709a67097c7095170927708fd708d3708a970880,
        0x708567082d70803707da707b1707887075f707377070e706e6706bd706957066,
        0xd706457061d705f6705ce705a77057f70558705317050a704e3704bc70496704,
        0x6f7044970422703fc703d6703b07038a703657033f7031a702f4702cf702aa70,
        0x285702607023b70216701f1701cd701a870184701607013c70118700f4700d07,
        0x00ac7008970065700427001e6fffb6ffd86ffb56ff926ff6f6ff4d6ff2a6ff08,
        0x6fee56fec36fea16fe7f6fe5d6fe3b6fe196fdf76fdd66fdb46fd936fd716fd5,
        0x06fd2f6fd0e6fced6fccc6fcab6fc8b6fc6a6fc496fc296fc096fbe86fbc86fb,
        0xa86fb886fb686fb496fb296fb096faea6faca6faab6fa8c6fa6d6fa4e6fa2f6f,
        0xa106f9f16f9d26f9b46f9956f9776f9586f93a6f91c6f8fd6f8df6f8c16f8a46,
        0xf8866f8686f84a6f82d6f80f6f7f26f7d56f7b76f79a6f77d6f7606f7436f727,
        0x6f70a6f6ed6f6d16f6b46f6986f67b6f65f6f6436f6276f60b6f5ef6f5d36f5b,
        0x76f59b6f5806f5646f5486f52d6f5126f4f66f4db6f4c06f4a56f48a6f46f6f4,
        0x546f43a6f41f6f4046f3ea6f3cf6f3b56f39b6f3806f3666f34c6f3326f3186f,
        0x2fe6f2e46f2cb6f2b16f2976f27e6f2646f24b6f2326f2196f1ff6f1e66f1cd6,
        0xf1b46f19b6f1836f16a6f1516f1386f1206f1076f0ef6f0d76f0be6f0a66f08e,
        0x6f0766f05e6f0466f02e6f0166efff6efe76efcf6efb86efa06ef896ef716ef5,
        0xa6ef436ef2c6ef156eefe6eee76eed06eeb96eea26ee8c6ee756ee5e6ee486ee,
        0x316ee1b6ee056edee6edd86edc26edac6ed966ed806ed6a6ed546ed3f6ed296e,
        0xd136ecfe6ece86ecd36ecbd6eca86ec936ec7e6ec696ec536ec3e6ec296ec156,
        0xec006ebeb6ebd66ebc26ebad6eb986eb846eb706eb5b6eb476eb336eb1f6eb0a,
        0x6eaf66eae26eace6eabb6eaa76ea936ea7f6ea6c6ea586ea446ea316ea1e6ea0,
        0xa6e9f76e9e46e9d06e9bd6e9aa6e9976e9846e9716e95f6e94c6e9396e9266e9,
        0x146e9016e8ef6e8dc6e8ca6e8b76e8a56e8936e8816e86f6e85d6e84b6e8396e,
        0x8276e8156e8036e7f16e7e06e7ce6e7bd6e7ab6e79a6e7886e7776e7666e7546,
        0xe7436e7326e7216e7106e6ff6e6ee6e6dd6e6cc6e6bc6e6ab6e69a6e68a6e679,
        0x6e6696e6586e6486e6386e6276e6176e6076e5f76e5e76e5d76e5c76e5b76e5a,
        0x76e5976e5886e5786e5686e5596e5496e53a6e52a6e51b6e50c6e4fd6e4ed6e4,
        0xde6e4cf6e4c06e4b16e4a26e4936e4846e4766e4676e4586e4496e43b6e42c6e,
        0x41e6e40f6e4016e3f36e3e46e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746,
        0xe3666e3586e34b6e33d6e32f6e3226e3146e3076e2f96e2ec6e2df6e2d26e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25c6e2506e2436e2366e22a6e21,
        0xd6e2116e2046e1f86e1eb6e1df6e1d36e1c76e1bb6e1ae6e1a26e1966e18a6e1,
        0x7e6e1736e1676e15b6e14f6e1446e1386e12c6e1216e1166e10a6e0ff6e0f36e,
        0x0e86e0dd6e0d26e0c76e0bc6e0b16e0a66e09b6e0906e0856e07a6e0706e0656,
        0xe05a6e0506e0456e03b6e0306e0266e01c6e0116e0076dffd6dff36dfe96dfdf,
        0x6dfd56dfcb6dfc16dfb76dfad6dfa36df9a6df906df876df7d6df746df6a6df6,
        0x16df576df4e6df456df3c6df326df296df206df176df0e6df056defd6def46de,
        0xeb6dee26deda6ded16dec96dec06deb86deaf6dea76de9f6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfc6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb66ddaf6dda86dda26dd9b6dd956dd8e6dd886dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3f6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf86dcf26dced6dce86dce36d,
        0xcdf6dcda6dcd56dcd06dccc6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc886dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 221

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
        checkHeight grid (reachTick 151 221) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 221 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 221 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 221 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 221 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 221 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 221 :=
    (Slice.join 155071
        range331_0
        range331_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P221
