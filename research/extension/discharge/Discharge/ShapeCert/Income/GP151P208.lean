import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfef7bfba7bf647beed7be577bda67bcd67bbf07baf27b9e07b8bb7b78,
        0x87b6477b4fa7b3a27b2457b0e07af787ae0b7ac9c7ab2c7a9bd7a84d7a6dd7a5,
        0x707a4057a29c7a13679fd379e7479d1879bc079a6c7991d797d0796887954479,
        0x404792c9791917905d78f2d78e0278cda78bb678a967897b788627874e7863c7,
        0x852f784257831e7821b7811b7801e77f2477e2e77d3b77c4a77b5d77a727798a,
        0x778a5777c3776e3776067752b774537737d772aa771d97710b7703e76f7476ea,
        0xc76de676d2276c6076ba176ae376a277696d768b5767ff7674a76697765e7765,
        0x377648a763de763337628a761e37613e7609975ff775f5575eb575e1775d7a75,
        0xcde75c4475bab75b1375a7d759e775953758c17582f7579f7570f75681755f47,
        0x5568754de75454753cb75344752bd75237751b37512f750ad7502b74faa74f2a,
        0x74eac74e2e74db174d3474cb974c3f74bc574b4c74ad474a5d749e774971748f,
        0xd7488874815747a374731746c074650745e074571745037449674429743bd743,
        0x52742e77427d74213741ab74142740db740747400e73fa873f4373ede73e7a73,
        0xe1773db473d5273cf073c8f73c2e73bce73b6f73b1073ab173a53739f6739997,
        0x393d738e1738857382a737d0737767371d736c37366b73613735bb735647350d,
        0x734b7734617340c733b7733627330e732ba7326773214731c17316f7311d730c,
        0xc7307b7302b72fdb72f8b72f3b72eec72e9e72e5072e0272db472d6772d1a72c,
        0xce72c8272c3672bea72b9f72b5572b0a72ac072a7672a2d729e47299b7295372,
        0x90b728c37287b72834727ed727a7727617271b726d5726907264a72606725c17,
        0x257d72539724f6724b27246f7242c723ea723a87236672324722e2722a172260,
        0x72220721df7219f7215f72120720e0720a1720627202471fe671fa771f6a71f2,
        0xc71eef71eb171e7471e3871dfb71dbf71d8371d4771d0c71cd071c9571c5b71c,
        0x2071be571bab71b7171b3871afe71ac571a8b71a5371a1a719e1719a97197171,
        0x93971901718ca718937185b71825717ee717b7717817174b71715716df716aa7,
        0x16747163f7160a715d6715a17156d7153871504714d07149d714697143671403,
        0x713d07139d7136a7133871305712d3712a17126f7123e7120c711db711aa7117,
        0x97114871118710e7710b771087710577102770ff770fc870f9870f6970f3a70f,
        0x0b70edc70eae70e7f70e5170e2370df570dc770d9970d6c70d3e70d1170ce470,
        0xcb770c8a70c5d70c3170c0470bd870bac70b8070b5470b2870afd70ad170aa67,
        0x0a7b70a5070a25709fa709cf709a57097a7095070926708fc708d2708a87087f,
        0x708557082c70803707da707b1707887075f707367070e706e6706bd706957066,
        0xd706457061e705f6705ce705a77058070559705327050b704e4704bd70496704,
        0x707044a70423703fd703d7703b17038b70366703407031b702f5702d0702ab70,
        0x286702617023c70217701f3701ce701aa70186701627013d70119700f6700d27,
        0x00ae7008b7006770044700216fffd6ffda6ffb76ff946ff726ff4f6ff2d6ff0a,
        0x6fee86fec56fea36fe816fe5f6fe3d6fe1c6fdfa6fdd86fdb76fd956fd746fd5,
        0x36fd326fd116fcf06fccf6fcae6fc8e6fc6d6fc4d6fc2c6fc0c6fbec6fbcc6fb,
        0xac6fb8c6fb6c6fb4c6fb2c6fb0d6faed6face6faaf6fa8f6fa706fa516fa326f,
        0xa136f9f56f9d66f9b76f9996f97a6f95c6f93e6f91f6f9016f8e36f8c56f8a76,
        0xf88a6f86c6f84e6f8316f8136f7f66f7d96f7bc6f79e6f7816f7646f7476f72b,
        0x6f70e6f6f16f6d56f6b86f69c6f67f6f6636f6476f62b6f60f6f5f36f5d76f5b,
        0xb6f5a06f5846f5686f54d6f5316f5166f4fb6f4e06f4c56f4aa6f48f6f4746f4,
        0x596f43e6f4236f4096f3ee6f3d46f3ba6f39f6f3856f36b6f3516f3376f31d6f,
        0x3036f2e96f2cf6f2b66f29c6f2836f2696f2506f2376f21d6f2046f1eb6f1d26,
        0xf1b96f1a06f1876f16f6f1566f13d6f1256f10c6f0f46f0dc6f0c36f0ab6f093,
        0x6f07b6f0636f04b6f0336f01b6f0046efec6efd46efbd6efa56ef8e6ef776ef5,
        0xf6ef486ef316ef1a6ef036eeec6eed56eebe6eea76ee916ee7a6ee636ee4d6ee,
        0x376ee206ee0a6edf46eddd6edc76edb16ed9b6ed856ed6f6ed5a6ed446ed2e6e,
        0xd196ed036eced6ecd86ecc36ecad6ec986ec836ec6e6ec596ec446ec2f6ec1a6,
        0xec056ebf06ebdb6ebc76ebb26eb9e6eb896eb756eb606eb4c6eb386eb246eb10,
        0x6eafc6eae86ead46eac06eaac6ea986ea846ea716ea5d6ea4a6ea366ea236ea0,
        0xf6e9fc6e9e96e9d66e9c36e9af6e99c6e9896e9776e9646e9516e93e6e92c6e9,
        0x196e9066e8f46e8e16e8cf6e8bd6e8aa6e8986e8866e8746e8626e8506e83e6e,
        0x82c6e81a6e8086e7f76e7e56e7d36e7c26e7b06e79f6e78d6e77c6e76b6e75a6,
        0xe7486e7376e7266e7156e7046e6f36e6e26e6d26e6c16e6b06e69f6e68f6e67e,
        0x6e66e6e65d6e64d6e63d6e62c6e61c6e60c6e5fc6e5ec6e5dc6e5cc6e5bc6e5a,
        0xc6e59c6e58d6e57d6e56d6e55e6e54e6e53f6e52f6e5206e5116e5016e4f26e4,
        0xe36e4d46e4c56e4b66e4a76e4986e4896e47a6e46c6e45d6e44e6e4406e4316e,
        0x4236e4146e4066e3f86e3e96e3db6e3cd6e3bf6e3b16e3a36e3956e3876e3796,
        0xe36b6e35d6e34f6e3426e3346e3276e3196e30c6e2fe6e2f16e2e36e2d66e2c9,
        0x6e2bc6e2af6e2a26e2956e2886e27b6e26e6e2616e2546e2486e23b6e22e6e22,
        0x26e2156e2096e1fc6e1f06e1e46e1d76e1cb6e1bf6e1b36e1a76e19b6e18f6e1,
        0x836e1776e16b6e15f6e1546e1486e13c6e1316e1256e11a6e10e6e1036e0f86e,
        0x0ec6e0e16e0d66e0cb6e0c06e0b56e0aa6e09f6e0946e0896e07e6e0746e0696,
        0xe05e6e0546e0496e03f6e0346e02a6e0206e0156e00b6e0016dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbb6dfb16dfa76df9e6df946df8a6df816df776df6e6df6,
        0x46df5b6df526df496df3f6df366df2d6df246df1b6df126df096df006def76de,
        0xef6dee66dedd6ded56decc6dec46debb6deb36deaa6dea26de9a6de916de896d,
        0xe816de796de716de696de616de596de516de4a6de426de3a6de336de2b6de246,
        0xde1c6de156de0d6de066ddff6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb96ddb26ddab6dda46dd9e6dd976dd916dd8a6dd846dd7e6dd776dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bff77bfd47bf8f7bf297bea27bdfe7bd3d7bc627bb707ba687b94c7b8207b6e,
        0x67b59e7b44c7b2f27b1907b02a7aebf7ad527abe27aa727a9037a7937a6247a4,
        0xb87a34f7a1e77a08379f2279dc479c6a79b14799c3798747972a795e4794a279,
        0x3657922b790f578fc478e9678d6d78c4778b2578a07788ed787d7786c4785b47,
        0x84a9783a07829c7819a7809c77fa077ea877db377cc277bd377ae7779fd77917,
        0x77833777527767477598774be773e8773137724177171770a476fd876f0f76e4,
        0x876d8476cc176c0076b4176a84769ca7691176859767a4766f07663f7658e764,
        0xe07643376388762de7623676190760eb7604875fa675f0575e6675dc875d2c75,
        0xc9175bf775b5f75ac875a327599d7590a75878757e675757756c87563a755ae7,
        0x5523754987540f75387753007527a751f575171750ee7506c74fea74f6a74eeb,
        0x74e6c74def74d7274cf774c7c74c0274b8874b1074a9874a22749ac74937748c,
        0x27484f747dc7476a746f87468874618745a97453a744cd7445f743f374387743,
        0x1c742b274248741df741767410e740a77404173fdb73f7573f1073eac73e4873,
        0xde573d8373d2173cbf73c5f73bfe73b9e73b3f73ae173a8273a25739c77396b7,
        0x390f738b373858737fd737a373749736f0736977363f735e77358f73538734e2,
        0x7348c73436733e17338c73338732e4732907323d731ea7319873146730f5730a,
        0x4730537300372fb372f6372f1472ec572e7772e2972ddb72d8e72d4172cf472c,
        0xa872c5c72c1072bc572b7a72b2f72ae572a9b72a5272a08729c0729777292f72,
        0x8e77289f7285872811727ca727847273d726f8726b27266d72628725e37259f7,
        0x255b72517724d4724917244e7240b723c9723877234572303722c27228172240,
        0x72200721bf7217f7214072100720c172082720437200571fc671f8871f4b71f0,
        0xd71ed071e9371e5671e1971ddd71da171d6571d2a71cee71cb371c7871c3d71c,
        0x0371bc871b8e71b5471b1b71ae171aa871a6f71a36719fe719c57198d7195571,
        0x91d718e6718ae718777184071809717d37179c7176671730716fa716c57168f7,
        0x165a71625715f0715bb71587715527151e714ea714b6714837144f7141c713e9,
        0x713b671383713517131e712ec712ba712887125771225711f4711c3711917116,
        0x171130710ff710cf7109f7106f7103f7100f70fdf70fb070f8170f5170f2270e,
        0xf470ec570e9670e6870e3a70e0c70dde70db070d8270d5570d2770cfa70ccd70,
        0xca070c7470c4770c1a70bee70bc270b9670b6a70b3e70b1270ae770abb70a907,
        0x0a6570a3a70a0f709e5709ba70990709657093b70911708e7708bd708947086a,
        0x7084170817707ee707c57079c707737074b70722706fa706d1706a9706817065,
        0x9706317060a705e2705bb705937056c705457051e704f7704d0704aa70483704,
        0x5d7043670410703ea703c47039e70379703537032d70308702e3702be7029870,
        0x2737024f7022a70205701e1701bc70198701747014f7012b70108700e4700c07,
        0x009c7007970055700327000f6ffec6ffc96ffa66ff836ff606ff3e6ff1b6fef9,
        0x6fed76feb46fe926fe706fe4e6fe2c6fe0b6fde96fdc86fda66fd856fd636fd4,
        0x26fd216fd006fcdf6fcbf6fc9e6fc7d6fc5d6fc3c6fc1c6fbfc6fbdc6fbbc6fb,
        0x9c6fb7c6fb5c6fb3c6fb1d6fafd6fade6fabe6fa9f6fa806fa616fa426fa236f,
        0xa046f9e56f9c76f9a86f9896f96b6f94d6f92f6f9106f8f26f8d46f8b66f8996,
        0xf87b6f85d6f8406f8226f8056f7e76f7ca6f7ad6f7906f7736f7566f7396f71c,
        0x6f7006f6e36f6c66f6aa6f68e6f6716f6556f6396f61d6f6016f5e56f5c96f5a,
        0xd6f5926f5766f55b6f53f6f5246f5096f4ed6f4d26f4b76f49c6f4816f4666f4,
        0x4c6f4316f4166f3fc6f3e16f3c76f3ac6f3926f3786f35e6f3446f32a6f3106f,
        0x2f66f2dc6f2c36f2a96f28f6f2766f25d6f2436f22a6f2116f1f86f1df6f1c66,
        0xf1ad6f1946f17b6f1626f14a6f1316f1196f1006f0e86f0cf6f0b76f09f6f087,
        0x6f06f6f0576f03f6f0276f00f6eff86efe06efc96efb16ef9a6ef826ef6b6ef5,
        0x46ef3c6ef256ef0e6eef76eee06eeca6eeb36ee9c6ee856ee6f6ee586ee426ee,
        0x2b6ee156edff6ede86edd26edbc6eda66ed906ed7a6ed656ed4f6ed396ed236e,
        0xd0e6ecf86ece36eccd6ecb86eca36ec8d6ec786ec636ec4e6ec396ec246ec0f6,
        0xebfb6ebe66ebd16ebbd6eba86eb936eb7f6eb6b6eb566eb426eb2e6eb1a6eb06,
        0x6eaf26eade6eaca6eab66eaa26ea8e6ea7b6ea676ea536ea406ea2c6ea196ea0,
        0x66e9f26e9df6e9cc6e9b96e9a66e9936e9806e96d6e95a6e9486e9356e9226e9,
        0x106e8fd6e8eb6e8d86e8c66e8b46e8a16e88f6e87d6e86b6e8596e8476e8356e,
        0x8236e8116e7ff6e7ee6e7dc6e7cb6e7b96e7a76e7966e7856e7736e7626e7516,
        0xe7406e72f6e71e6e70d6e6fc6e6eb6e6da6e6c96e6b86e6a86e6976e6876e676,
        0x6e6666e6556e6456e6356e6246e6146e6046e5f46e5e46e5d46e5c46e5b46e5a,
        0x46e5956e5856e5756e5666e5566e5476e5376e5286e5186e5096e4fa6e4eb6e4,
        0xdc6e4cc6e4bd6e4ae6e49f6e4916e4826e4736e4646e4566e4476e4386e42a6e,
        0x41b6e40d6e3ff6e3f06e3e26e3d46e3c66e3b86e3aa6e39c6e38e6e3806e3726,
        0xe3646e3566e3496e33b6e32d6e3206e3126e3056e2f76e2ea6e2dd6e2d06e2c2,
        0x6e2b56e2a86e29b6e28e6e2816e2746e2676e25b6e24e6e2416e2356e2286e21,
        0xb6e20f6e2026e1f66e1ea6e1dd6e1d16e1c56e1b96e1ad6e1a16e1956e1896e1,
        0x7d6e1716e1656e15a6e14e6e1426e1376e12b6e1206e1146e1096e0fd6e0f26e,
        0x0e76e0dc6e0d06e0c56e0ba6e0af6e0a46e0996e08f6e0846e0796e06e6e0646,
        0xe0596e04e6e0446e0396e02f6e0256e01a6e0106e0066dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb66dfac6dfa26df996df8f6df866df7c6df736df696df6,
        0x06df566df4d6df446df3b6df326df296df1f6df166df0e6df056defc6def36de,
        0xea6dee26ded96ded06dec86debf6deb76deae6dea66de9e6de966de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4e6de466de3e6de366de2f6de276de206,
        0xde186de116de0a6de026ddfb6ddf46dded6dde66ddde6ddd76ddd06ddca6ddc3,
        0x6ddbc6ddb56ddae6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd386dd336dd2d6dd276dd,
        0x226dd1c6dd176dd126dd0c6dd076dd026dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 208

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
        checkHeight grid (reachTick 151 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 208 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 208 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 208 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P208
