import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbef7bbbc7bb697baf57ba637b9b77b8ed7b80c7b7157b6097b4ea7b3b,
        0xe7b2847b13d7afed7ae957ad377abd47aa6d7a9037a7987a62d7a4c27a3567a1,
        0xed7a08679f2079dbe79c5d79b00799a77985279700795b27946779321791df79,
        0x0a078f6678e2f78cfc78bce78aa37897c788597873a7861f78507783f3782e27,
        0x81d4780cb77fc477ec177dc177cc577bcb77ad5779e1778f1778037771877631,
        0x7754b7746977389772ac771d1770f87702276f4f76e7e76daf76ce276c1876b4,
        0xf76a89769c5769037684376785766c87660e765557649f763ea7633776286761,
        0xd6761287607c75fd175f2775e8075dda75d3575c9275bf075b5075ab175a1475,
        0x977758dd75843757ab757147567e755ea75557754c575434753a475316752887,
        0x51fc75171750e67505d74fd574f4e74ec874e4374dbf74d3c74cba74c3974bb9,
        0x74b3974abb74a3d749c174945748ca74850747d77475f746e774670745fa7458,
        0x5745117449d7442a743b874347742d674266741f7741887411a740ad7404173f,
        0xd573f6a73eff73e9573e2c73dc473d5c73cf473c8e73c2773bc273b5d73af973,
        0xa9573a32739cf7396d7390b738aa7384a737ea7378b7372c736ce73670736127,
        0x35b673559734fe734a273447733ed733937333a732e17328873230731d973182,
        0x7312b730d57307f7302a72fd572f8072f2c72ed872e8572e3272de072d8e72d3,
        0xc72ceb72c9a72c4972bf972ba972b5a72b0b72abd72a6e72a20729d372986729,
        0x39728ed728a07285572809727be7277472729726df726957264c72603725ba72,
        0x5727252a724e27249a724537240c723c67237f72339722f4722ae72269722247,
        0x21e07219c7215872114720d17208e7204b7200871fc671f8471f4271f0171ec0,
        0x71e7f71e3e71dfe71dbd71d7e71d3e71cfe71cbf71c8071c4271c0371bc571b8,
        0x771b4a71b0c71acf71a9271a5571a19719dc719a07196571929718ee718b2718,
        0x787183d71802717c87178e717547171b716e1716a87166f71636715fe715c571,
        0x58d715557151d714e6714af71477714407140a713d37139d7136771331712fb7,
        0x12c5712907125b71225711f1711bc71187711537111f710eb710b77108471050,
        0x7101d70fea70fb770f8470f5270f1f70eed70ebb70e8970e5870e2670df570dc,
        0x370d9270d6170d3170d0070cd070ca070c6f70c4070c1070be070bb170b8170b,
        0x5270b2370af470ac670a9770a6970a3b70a0d709df709b170983709567092870,
        0x8fb708ce708a170874708487081b707ef707c3707967076a7073f70713706e77,
        0x06bc70691706667063b70610705e5705ba70590705667053b70511704e7704be,
        0x704947046a7044170418703ee703c57039c703747034b70322702fa702d2702a,
        0x97028170259702317020a701e2701bb701937016c701457011e700f7700d0700,
        0xa9700837005c70036700106ffea6ffc46ff9e6ff786ff526ff2d6ff076fee26f,
        0xebd6fe986fe736fe4e6fe296fe046fde06fdbb6fd976fd736fd4e6fd2a6fd066,
        0xfce36fcbf6fc9b6fc786fc546fc316fc0e6fbea6fbc76fba46fb826fb5f6fb3c,
        0x6fb1a6faf76fad56fab36fa916fa6e6fa4d6fa2b6fa096f9e76f9c66f9a46f98,
        0x36f9616f9406f91f6f8fe6f8dd6f8bc6f89c6f87b6f85a6f83a6f81a6f7f96f7,
        0xd96f7b96f7996f7796f7596f73a6f71a6f6fa6f6db6f6bb6f69c6f67d6f65e6f,
        0x63f6f6206f6016f5e26f5c36f5a56f5866f5686f54a6f52b6f50d6f4ef6f4d16,
        0xf4b36f4956f4776f45a6f43c6f41f6f4016f3e46f3c66f3a96f38c6f36f6f352,
        0x6f3356f3186f2fc6f2df6f2c26f2a66f28a6f26d6f2516f2356f2196f1fd6f1e,
        0x16f1c56f1a96f18d6f1726f1566f13b6f11f6f1046f0e96f0cd6f0b26f0976f0,
        0x7c6f0616f0476f02c6f0116eff76efdc6efc26efa76ef8d6ef736ef596ef3f6e,
        0xf256ef0b6eef16eed76eebd6eea46ee8a6ee706ee576ee3e6ee246ee0b6edf26,
        0xedd96edc06eda76ed8e6ed756ed5c6ed446ed2b6ed136ecfa6ece26ecc96ecb1,
        0x6ec996ec816ec696ec516ec396ec216ec096ebf16ebda6ebc26ebab6eb936eb7,
        0xc6eb646eb4d6eb366eb1f6eb086eaf16eada6eac36eaac6ea956ea7f6ea686ea,
        0x516ea3b6ea246ea0e6e9f86e9e16e9cb6e9b56e99f6e9896e9736e95d6e9476e,
        0x9326e91c6e9066e8f16e8db6e8c66e8b16e89b6e8866e8716e85c6e8476e8326,
        0xe81d6e8086e7f36e7de6e7c96e7b56e7a06e78c6e7776e7636e74e6e73a6e726,
        0x6e7126e6fe6e6ea6e6d66e6c26e6ae6e69a6e6866e6726e65f6e64b6e6386e62,
        0x46e6116e5fd6e5ea6e5d76e5c46e5b16e59e6e58b6e5786e5656e5526e53f6e5,
        0x2c6e51a6e5076e4f46e4e26e4d06e4bd6e4ab6e4996e4866e4746e4626e4506e,
        0x43e6e42c6e41a6e4086e3f76e3e56e3d36e3c26e3b06e39f6e38d6e37c6e36a6,
        0xe3596e3486e3376e3266e3156e3046e2f36e2e26e2d16e2c06e2af6e29f6e28e,
        0x6e27d6e26d6e25c6e24c6e23c6e22b6e21b6e20b6e1fb6e1eb6e1db6e1cb6e1b,
        0xb6e1ab6e19b6e18b6e17b6e16c6e15c6e14d6e13d6e12e6e11e6e10f6e1006e0,
        0xf06e0e16e0d26e0c36e0b46e0a56e0966e0876e0786e0696e05b6e04c6e03d6e,
        0x02f6e0206e0126e0036dff56dfe76dfd86dfca6dfbc6dfae6dfa06df926df846,
        0xdf766df686df5a6df4d6df3f6df316df246df166df096defb6deee6dee06ded3,
        0x6dec66deb96deac6de9e6de916de846de776de6b6de5e6de516de446de386de2,
        0xb6de1e6de126de056ddf96ddec6dde06ddd46ddc86ddbb6ddaf6dda36dd976dd,
        0x8b6dd7f6dd736dd676dd5c6dd506dd446dd396dd2d6dd216dd166dd0b6dcff6d,
        0xcf46dce86dcdd6dcd26dcc76dcbc6dcb16dca66dc9b6dc906dc856dc7a6dc706,
        0xdc656dc5a6dc506dc456dc3b6dc306dc266dc1b6dc116dc076dbfd6dbf26dbe8,
        0x6dbde6dbd46dbca6dbc06dbb76dbad6dba36db996db906db866db7c6db736db6,
        0xa6db606db576db4d6db446db3b6db326db296db206db176db0e6db056dafc6da,
        0xf36daea6dae26dad96dad06dac86dabf6dab76daae6daa66da9e6da956da8d6d,
        0xa856da7d6da756da6d6da656da5d6da556da4d6da456da3e6da366da2e6da276,
        0xda1f6da186da106da096da026d9fa6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b46d9ae6d9a76d9a06d99a6d9936d98d6d9866d9806d97a6d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9376d9326d92c6d9,
        0x266d9216d91b6d9166d9106d90b6d9066d9016d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c66d8c16d8bc6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf87bbd67bb937bb2f7baac7ba0c7b9517b87b7b78f7b68e7b5787b4537b32,
        0x07b1df7b0937af3f7ade47ac837ab1f7a9b67a84c7a6e17a5767a40a7a2a07a1,
        0x3779fd179e6d79d0c79bad79a52798fb797a7796577950b793c27927e7913e79,
        0x00178ec978d9478c6478b3778a0f788ea787c8786ab785927847b783697825a7,
        0x814e7804677f4277e4077d4277c4777b4f77a5a77968778797778d776a4775bd,
        0x774d9773f8773197723d771647708d76fb876ee676e1676d4876c7c76bb376ae,
        0xc76a2676963768a2767e3767267666b765b1764fa7644476390762de7622d761,
        0x7e760d17602675f7c75ed375e2c75d8775ce375c4175ba075b0075a62759c575,
        0x92a75890757f77575f756c975634755a07550d7547c753ec7535d752cf752427,
        0x51b67512b750a27501974f9274f0b74e8574e0174d7d74cfb74c7974bf974b79,
        0x74afa74a7c749ff74983749077488d748137479b74723746ab74635745c07454,
        0xb744d774463743f17437f7430e7429e7422e741bf74151740e4740777400b73f,
        0x9f73f3473eca73e6173df873d8f73d2873cc173c5a73bf573b8f73b2b73ac773,
        0xa6373a007399e7393c738db7387a7381a737ba7375b736fd7369e73641735e47,
        0x35877352b734d0734757341a733c0733667330d732b47325c73204731ad73156,
        0x73100730aa7305472fff72faa72f5672f0272eaf72e5b72e0972db772d6572d1,
        0x372cc272c7172c2172bd172b8272b3372ae472a9572a47729fa729ac7295f729,
        0x13728c67287b7282f727e4727997274e72704726ba7267172627725de7259672,
        0x54e72506724be7247772430723e9723a27235c72316722d17228c72247722027,
        0x21be7217a72136720f2720af7206c7202971fe771fa571f6371f2171ee071e9f,
        0x71e5e71e1e71ddd71d9d71d5e71d1e71cdf71ca071c6171c2371be471ba671b6,
        0x871b2b71aed71ab071a7471a37719fb719be71982719477190b718d071895718,
        0x5a71820717e5717ab7177171737716fe716c57168b716537161a715e1715a971,
        0x5717153971502714ca714937145c71425713ee713b8713827134c71316712e07,
        0x12aa71275712407120b711d6711a27116d7113971105710d17109d7106a71037,
        0x7100370fd070f9e70f6b70f3970f0670ed470ea270e7070e3f70e0d70ddc70da,
        0xb70d7a70d4970d1870ce870cb870c8770c5770c2870bf870bc870b9970b6a70b,
        0x3b70b0c70add70aae70a8070a5270a24709f6709c87099a7096c7093f7091270,
        0x8e4708b77088b7085e7083170805707d9707ac707807075570729706fd706d27,
        0x06a67067b7065070625705fa705d0705a57057b7055170526704fc704d2704a9,
        0x7047f704567042c70403703da703b1703887035f703377030e702e6702bd7029,
        0x57026d702457021e701f6701ce701a77018070158701317010a700e3700bd700,
        0x967007070049700236fffd6ffd76ffb16ff8b6ff656ff406ff1a6fef56fecf6f,
        0xeaa6fe856fe606fe3b6fe176fdf26fdcd6fda96fd856fd606fd3c6fd186fcf46,
        0xfcd16fcad6fc896fc666fc426fc1f6fbfc6fbd96fbb66fb936fb706fb4e6fb2b,
        0x6fb086fae66fac46faa26fa7f6fa5d6fa3c6fa1a6f9f86f9d66f9b56f9936f97,
        0x26f9516f9306f90f6f8ee6f8cd6f8ac6f88b6f86b6f84a6f82a6f8096f7e96f7,
        0xc96f7a96f7896f7696f7496f72a6f70a6f6eb6f6cb6f6ac6f68d6f66d6f64e6f,
        0x62f6f6106f5f26f5d36f5b46f5966f5776f5596f53a6f51c6f4fe6f4e06f4c26,
        0xf4a46f4866f4686f44b6f42d6f4106f3f26f3d56f3b86f39b6f37e6f3616f344,
        0x6f3276f30a6f2ed6f2d16f2b46f2986f27b6f25f6f2436f2276f20b6f1ef6f1d,
        0x36f1b76f19b6f1806f1646f1486f12d6f1126f0f66f0db6f0c06f0a56f08a6f0,
        0x6f6f0546f0396f01f6f0046efe96efcf6efb46ef9a6ef806ef666ef4c6ef326e,
        0xf186eefe6eee46eeca6eeb06ee976ee7d6ee646ee4a6ee316ee186edff6ede56,
        0xedcc6edb36ed9a6ed826ed696ed506ed376ed1f6ed066ecee6ecd66ecbd6eca5,
        0x6ec8d6ec756ec5d6ec456ec2d6ec156ebfd6ebe66ebce6ebb66eb9f6eb876eb7,
        0x06eb596eb416eb2a6eb136eafc6eae56eace6eab76eaa16ea8a6ea736ea5d6ea,
        0x466ea306ea196ea036e9ed6e9d66e9c06e9aa6e9946e97e6e9686e9526e93d6e,
        0x9276e9116e8fc6e8e66e8d16e8bb6e8a66e8916e87b6e8666e8516e83c6e8276,
        0xe8126e7fd6e7e86e7d46e7bf6e7aa6e7966e7816e76d6e7596e7446e7306e71c,
        0x6e7086e6f46e6e06e6cc6e6b86e6a46e6906e67c6e6696e6556e6416e62e6e61,
        0xa6e6076e5f46e5e16e5cd6e5ba6e5a76e5946e5816e56e6e55b6e5486e5366e5,
        0x236e5106e4fe6e4eb6e4d96e4c66e4b46e4a26e48f6e47d6e46b6e4596e4476e,
        0x4356e4236e4116e3ff6e3ee6e3dc6e3ca6e3b96e3a76e3966e3846e3736e3626,
        0xe3506e33f6e32e6e31d6e30c6e2fb6e2ea6e2d96e2c86e2b86e2a76e2966e286,
        0x6e2756e2656e2546e2446e2336e2236e2136e2036e1f36e1e36e1d36e1c36e1b,
        0x36e1a36e1936e1836e1746e1646e1546e1456e1356e1266e1176e1076e0f86e0,
        0xe96e0da6e0ca6e0bb6e0ac6e09d6e08e6e0806e0716e0626e0536e0456e0366e,
        0x0286e0196e00b6dffc6dfee6dfe06dfd16dfc36dfb56dfa76df996df8b6df7d6,
        0xdf6f6df616df536df466df386df2a6df1d6df0f6df026def46dee76deda6decd,
        0x6debf6deb26dea56de986de8b6de7e6de716de646de576de4b6de3e6de316de2,
        0x56de186de0b6ddff6ddf36dde66ddda6ddce6ddc16ddb56dda96dd9d6dd916dd,
        0x856dd796dd6d6dd626dd566dd4a6dd3e6dd336dd276dd1c6dd106dd056dcf96d,
        0xcee6dce36dcd86dccc6dcc16dcb66dcab6dca06dc956dc8b6dc806dc756dc6a6,
        0xdc606dc556dc4a6dc406dc356dc2b6dc216dc166dc0c6dc026dbf86dbed6dbe3,
        0x6dbd96dbcf6dbc56dbbc6dbb26dba86db9e6db946db8b6db816db786db6e6db6,
        0x56db5b6db526db496db406db366db2d6db246db1b6db126db096db006daf76da,
        0xef6dae66dadd6dad56dacc6dac36dabb6dab36daaa6daa26da996da916da896d,
        0xa816da796da716da696da616da596da516da496da416da3a6da326da2b6da236,
        0xda1b6da146da0d6da056d9fe6d9f76d9f06d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9bf6d9b86d9b16d9aa6d9a46d99d6d9966d9906d98a6d9836d97d6d9766d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9086d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 207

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
        checkHeight grid (reachTick 150 207) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 150 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 207 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 207 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 207 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P207
