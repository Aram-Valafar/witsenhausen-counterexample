import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbe67cb997cb1a7ca6d7c9937c8947c76d7c6297c4ca7c3527c1c77c02,
        0xe7be887bcd87bb207b9667b7a87b5ea7b42d7b2707b0b77af027ad517aba47a9,
        0xfc7a85b7a6be7a5287a3977a20d7a08879f0b79d9279c2179ab47994e797ee79,
        0x6927953e793ee792a37915e7901e78ee378dad78c7b78b4f78a2678903787e37,
        0x86c8785b07849e7838e782837817b7807777f7777e7a77d8177c8a77b9777aa7,
        0x779bb778d1777ea7770677625775467746b77391772bb771e7771157704676f7,
        0x976eae76de676d2076c5c76b9a76ada76a1c76960768a6767ee7673876684765,
        0xd17652176472763c4763197626f761c6761207607a75fd775f3475e9475df475,
        0xd5675cba75c1f75b8575aed75a55759c07592b758987580575775756e5756567,
        0x55c97553c754b1754277539e753167528f7520975184751007507d74ffc74f7b,
        0x74efb74e7b74dfd74d8074d0474c8874c0d74b9474b1b74aa374a2b749b57493,
        0xf748ca74856747e374770746ff7468e7461d745ae7453f744d174463743f6743,
        0x8a7431f742b47424a741e0741777410f740a87404173fdb73f7573f1073eab73,
        0xe4773de473d8173d1f73cbd73c5c73bfc73b9b73b3c73add73a7f73a21739c37,
        0x39677390a738ae73853737f87379e73744736ea7369173639735e17358973532,
        0x734db734857342f733da7338573331732dc7328973236731e3731907313e730e,
        0xd7309b7304b72ffa72faa72f5a72f0b72ebc72e6e72e1f72dd272d8472d3772c,
        0xea72c9e72c5272c0672bbb72b7072b2572adb72a9172a48729fe729b57296d72,
        0x924728dc728957284d72806727bf7277972733726ed726a7726627261d725d87,
        0x2594725507250c724c9724857244272400723bd7237b72339722f8722b672275,
        0x72234721f4721b47217472134720f4720b5720767203771ff971fbb71f7c71f3,
        0xf71f0171ec471e8771e4a71e0d71dd171d9571d5971d1d71ce271ca771c6c71c,
        0x3171bf671bbc71b8271b4871b0e71ad571a9c71a6371a2a719f1719b97198171,
        0x94971911718d9718a27186b71834717fd717c6717907175a71724716ee716b87,
        0x16837164d71618715e3715af7157a7154671512714de714aa714767144371410,
        0x713dd713aa713777134471312712e0712ae7127c7124a71219711e7711b67118,
        0x57115471123710f3710c27109271062710327100270fd370fa370f7470f4570f,
        0x1670ee770eb870e8a70e5c70e2d70dff70dd170da470d7670d4870d1b70cee70,
        0xcc170c9470c6770c3b70c0e70be270bb670b8970b5e70b3270b0670adb70aaf7,
        0x0a8470a5970a2e70a03709d8709ae70983709597092f70905708db708b170887,
        0x7085e708357080b707e2707b970790707677073f70716706ee706c57069d7067,
        0x57064d70625705fe705d6705af70587705607053970512704eb704c57049e704,
        0x77704517042b70404703de703b8703937036d7034770322702fc702d7702b270,
        0x28d70268702437021e701fa701d5701b17018c701687014470120700fc700d87,
        0x00b4700917006d7004a70027700046ffe06ffbd6ff9b6ff786ff556ff326ff10,
        0x6feee6fecb6fea96fe876fe656fe436fe216fe006fdde6fdbc6fd9b6fd7a6fd5,
        0x86fd376fd166fcf56fcd46fcb46fc936fc726fc526fc316fc116fbf16fbd16fb,
        0xb16fb916fb716fb516fb316fb126faf26fad36fab36fa946fa756fa566fa376f,
        0xa186f9f96f9db6f9bc6f99d6f97f6f9606f9426f9246f9066f8e86f8ca6f8ac6,
        0xf88e6f8706f8536f8356f8186f7fa6f7dd6f7c06f7a36f7866f7696f74c6f72f,
        0x6f7126f6f56f6d96f6bc6f6a06f6836f6676f64b6f62f6f6136f5f76f5db6f5b,
        0xf6f5a36f5886f56c6f5516f5356f51a6f4ff6f4e36f4c86f4ad6f4926f4776f4,
        0x5c6f4426f4276f40c6f3f26f3d76f3bd6f3a36f3886f36e6f3546f33a6f3206f,
        0x3066f2ec6f2d36f2b96f29f6f2866f26c6f2536f23a6f2206f2076f1ee6f1d56,
        0xf1bc6f1a36f18a6f1726f1596f1406f1286f10f6f0f76f0de6f0c66f0ae6f096,
        0x6f07e6f0666f04e6f0366f01e6f0066efef6efd76efbf6efa86ef916ef796ef6,
        0x26ef4b6ef336ef1c6ef056eeee6eed76eec16eeaa6ee936ee7d6ee666ee4f6ee,
        0x396ee236ee0c6edf66ede06edca6edb46ed9e6ed886ed726ed5c6ed466ed306e,
        0xd1b6ed056ecf06ecda6ecc56ecb06ec9a6ec856ec706ec5b6ec466ec316ec1c6,
        0xec076ebf26ebde6ebc96ebb46eba06eb8b6eb776eb626eb4e6eb3a6eb266eb12,
        0x6eafd6eae96ead66eac26eaae6ea9a6ea866ea736ea5f6ea4b6ea386ea256ea1,
        0x16e9fe6e9eb6e9d76e9c46e9b16e99e6e98b6e9786e9656e9536e9406e92d6e9,
        0x1b6e9086e8f56e8e36e8d16e8be6e8ac6e89a6e8886e8756e8636e8516e83f6e,
        0x82d6e81c6e80a6e7f86e7e66e7d56e7c36e7b26e7a06e78f6e77d6e76c6e75b6,
        0xe74a6e7396e7276e7166e7056e6f56e6e46e6d36e6c26e6b16e6a16e6906e680,
        0x6e66f6e65f6e64e6e63e6e62e6e61e6e60d6e5fd6e5ed6e5dd6e5cd6e5bd6e5a,
        0xd6e59e6e58e6e57e6e56f6e55f6e54f6e5406e5316e5216e5126e5036e4f36e4,
        0xe46e4d56e4c66e4b76e4a86e4996e48a6e47b6e46d6e45e6e44f6e4416e4326e,
        0x4246e4156e4076e3f86e3ea6e3dc6e3ce6e3c06e3b16e3a36e3956e3886e37a6,
        0xe36c6e35e6e3506e3436e3356e3276e31a6e30c6e2ff6e2f26e2e46e2d76e2ca,
        0x6e2bd6e2af6e2a26e2956e2886e27b6e26f6e2626e2556e2486e23c6e22f6e22,
        0x26e2166e2096e1fd6e1f16e1e46e1d86e1cc6e1c06e1b36e1a76e19b6e18f6e1,
        0x836e1786e16c6e1606e1546e1496e13d6e1316e1266e11a6e10f6e1046e0f86e,
        0x0ed6e0e26e0d76e0cb6e0c06e0b56e0aa6e09f6e0946e08a6e07f6e0746e0696,
        0xe05f6e0546e04a6e03f6e0356e02a6e0206e0166e00b6e0016dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbb6dfb16dfa86df9e6df946df8b6df816df786df6e6df6,
        0x56df5b6df526df496df406df366df2d6df246df1b6df126df096df016def86de,
        0xef6dee66dede6ded56decc6dec46debb6deb36deab6dea26de9a6de926de8a6d,
        0xe816de796de716de696de616de5a6de526de4a6de426de3b6de336de2b6de246,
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
        0x7cbf37cbc07cb5a7cac37c9ff7c9127c7ff7c6c97c5787c40c7c28a7c0f87bf5,
        0x87bdad7bbf97ba407b8837b6c67b5087b34b7b1907afda7ae277ac787aacd7a9,
        0x297a78a7a5f17a45d7a2cf7a14879fc779e4c79cd779b68799ff7989c7973e79,
        0x5e67949479347791ff790bc78f7f78e4678d1278be378ab97899378871787547,
        0x863b785267841578308781fe780f877ff677ef877dfc77d0577c1077b1f77a30,
        0x779457785d7777777695775b5774d8773fd77325772507717d770ad76fdf76f1,
        0x376e4976d8276cbd76bfa76b3976a7a769be769037684a76793766de7662a765,
        0x79764c97641b7636e762c37621a76173760cd7602875f8575ee475e4475da575,
        0xd0875c6c75bd275b3975aa175a0a75975758e17584e757bd7572c7569d7560f7,
        0x5582754f67546c753e27535a752d27524c751c675142750bf7503c74fbb74f3a,
        0x74ebb74e3c74dbe74d4274cc674c4b74bd074b5774ade74a67749f07497a7490,
        0x5748907481c747a974737746c674655745e574576745077449a7442c743c0743,
        0x54742e97427f74215741ac74143740db740747400e73fa873f4273edd73e7973,
        0xe1573db273d5073cee73c8c73c2c73bcb73b6c73b0c73aae73a50739f2739957,
        0x3938738dc7388073825737cb7377173717736be736657360d735b57355e73507,
        0x734b07345a73405733af7335b73306732b37325f7320c731b97316773115730c,
        0x4730737302272fd272f8272f3372ee472e9572e4772df972dab72d5e72d1172c,
        0xc472c7872c2c72be172b9672b4b72b0072ab672a6c72a23729da729917294872,
        0x900728b8728717282a727e37279c7275672710726ca726857263f725fb725b67,
        0x25727252e724ea724a77246472421723de7239c7235a72318722d77229672255,
        0x72214721d4721947215472114720d572095720577201871fda71f9b71f5e71f2,
        0x071ee271ea571e6871e2c71def71db371d7771d3b71d0071cc471c8971c4e71c,
        0x1471bd971b9f71b6571b2b71af271ab871a7f71a4671a0d719d57199d7196571,
        0x92d718f5718bd718867184f71818717e1717ab717757173f71709716d37169d7,
        0x166871633715fe715c971594715607152c714f8714c4714907145d71429713f6,
        0x713c3713907135e7132b712f9712c771295712637123171200711cf7119d7116,
        0xc7113c7110b710db710aa7107a7104a7101a70feb70fbb70f8c70f5c70f2d70e,
        0xff70ed070ea170e7370e4470e1670de870dba70d8d70d5f70d3270d0470cd770,
        0xcaa70c7e70c5170c2470bf870bcc70b9f70b7370b4870b1c70af070ac570a9a7,
        0x0a6e70a4370a18709ee709c3709997096e709447091a708f0708c67089c70873,
        0x7084970820707f7707ce707a57077c707537072a70702706da706b1706897066,
        0x17063970612705ea705c27059b705747054d70526704ff704d8704b17048b704,
        0x647043e70418703f1703cb703a6703807035a703347030f702ea702c47029f70,
        0x27a70255702317020c701e7701c37019e7017a70156701327010e700ea700c67,
        0x00a37007f7005c70038700156fff26ffcf6ffac6ff896ff666ff446ff216feff,
        0x6fedc6feba6fe986fe766fe546fe326fe106fdef6fdcd6fdac6fd8a6fd696fd4,
        0x86fd276fd066fce56fcc46fca36fc836fc626fc426fc216fc016fbe16fbc16fb,
        0xa16fb816fb616fb416fb226fb026fae36fac36faa46fa856fa666fa466fa286f,
        0xa096f9ea6f9cb6f9ad6f98e6f9706f9516f9336f9156f8f76f8d96f8bb6f89d6,
        0xf87f6f8626f8446f8266f8096f7ec6f7ce6f7b16f7946f7776f75a6f73d6f720,
        0x6f7046f6e76f6ca6f6ae6f6926f6756f6596f63d6f6216f6056f5e96f5cd6f5b,
        0x16f5966f57a6f55e6f5436f5276f50c6f4f16f4d66f4bb6f4a06f4856f46a6f4,
        0x4f6f4346f41a6f3ff6f3e56f3ca6f3b06f3966f37b6f3616f3476f32d6f3136f,
        0x2f96f2e06f2c66f2ac6f2936f2796f2606f2466f22d6f2146f1fb6f1e26f1c96,
        0xf1b06f1976f17e6f1656f14d6f1346f11b6f1036f0eb6f0d26f0ba6f0a26f08a,
        0x6f0726f05a6f0426f02a6f0126effa6efe36efcb6efb46ef9c6ef856ef6e6ef5,
        0x66ef3f6ef286ef116eefa6eee36eecc6eeb56ee9f6ee886ee716ee5b6ee446ee,
        0x2e6ee176ee016edeb6edd56edbf6eda96ed936ed7d6ed676ed516ed3b6ed266e,
        0xd106ecfa6ece56ecd06ecba6eca56ec906ec7a6ec656ec506ec3b6ec266ec116,
        0xebfd6ebe86ebd36ebbf6ebaa6eb956eb816eb6d6eb586eb446eb306eb1c6eb08,
        0x6eaf36eadf6eacc6eab86eaa46ea906ea7c6ea696ea556ea426ea2e6ea1b6ea0,
        0x86e9f46e9e16e9ce6e9bb6e9a86e9956e9826e96f6e95c6e9496e9376e9246e9,
        0x116e8ff6e8ec6e8da6e8c76e8b56e8a36e8916e87e6e86c6e85a6e8486e8366e,
        0x8256e8136e8016e7ef6e7de6e7cc6e7ba6e7a96e7976e7866e7756e7646e7526,
        0xe7416e7306e71f6e70e6e6fd6e6ec6e6db6e6cb6e6ba6e6a96e6986e6886e677,
        0x6e6676e6576e6466e6366e6266e6156e6056e5f56e5e56e5d56e5c56e5b56e5a,
        0x66e5966e5866e5766e5676e5576e5486e5386e5296e5196e50a6e4fb6e4ec6e4,
        0xdd6e4cd6e4be6e4af6e4a16e4926e4836e4746e4656e4576e4486e4396e42b6e,
        0x41c6e40e6e4006e3f16e3e36e3d56e3c76e3b96e3aa6e39c6e38e6e3816e3736,
        0xe3656e3576e3496e33c6e32e6e3216e3136e3066e2f86e2eb6e2de6e2d06e2c3,
        0x6e2b66e2a96e29c6e28f6e2826e2756e2686e25b6e24f6e2426e2356e2296e21,
        0xc6e2106e2036e1f76e1ea6e1de6e1d26e1c66e1ba6e1ad6e1a16e1956e1896e1,
        0x7e6e1726e1666e15a6e14e6e1436e1376e12c6e1206e1156e1096e0fe6e0f36e,
        0x0e76e0dc6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0846e0796e06f6e0646,
        0xe0596e04f6e0446e03a6e0306e0256e01b6e0116e0066dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb66dfad6dfa36df996df906df866df7c6df736df6a6df6,
        0x06df576df4e6df446df3b6df326df296df206df176df0e6df056defc6def36de,
        0xeb6dee26ded96ded16dec86dec06deb76deaf6dea66de9e6de966de8e6de866d,
        0xe7d6de756de6d6de656de5d6de566de4e6de466de3e6de376de2f6de286de206,
        0xde196de116de0a6de026ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddaf6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd746dd6,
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

private def grid := tile 151 211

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
        checkHeight grid (reachTick 151 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 211 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 211 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 211 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P211
