import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3ea7c3a97c33c7c2a87c1ed7c1117c0117bef77bdc37bc787bb197b9a,
        0xc7b8317b6ab7b51c7b3887b1ef7b0547aeb87ad1a7ab7e7a9e57a84d7a6b87a5,
        0x267a39a7a2117a08d79f0d79d9279c1d79aad79942797dc7967b7951f793c979,
        0x2777912b78fe378ea078d6278c2a78af5789c578899787727864e7852f784147,
        0x82fd781ea780db77fcf77ec777dc277cc177bc477aca779d3778df777ee77700,
        0x776157752e774487736677287771aa770cf76ff776f2276e4f76d7f76cb176be,
        0x576b1b76a547698e768cb7680a7674b7668e765d37651976462763ac762f9762,
        0x4776196760e87603b75f9075ee675e3e75d9775cf275c4f75bad75b0c75a6d75,
        0x9cf7593375898757fe75766756cf75639755a5755117547f753ee7535e752d07,
        0x5242751b67512b750a17501874f8f74f0874e8274dfd74d7a74cf674c7474bf3,
        0x74b7374af474a76749f87497c74900748857480b747927471a746a27462c745b,
        0x674541744cd74459743e674374743037429374223741b474145740d87406b73f,
        0xfe73f9373f2873ebd73e5473dea73d8273d1a73cb373c4d73be773b8173b1c73,
        0xab873a55739f27398f7392d738cc7386b7380b737ab7374c736ed7368f736317,
        0x35d4735787351c734c0734657340a733b073356732fd732a47324c731f47319d,
        0x73146730ef730997304472fee72f9a72f4572ef172e9e72e4b72df872da672d5,
        0x472d0272cb172c6072c1072bc072b7172b2172ad372a8472a36729e87299b729,
        0x4e72901728b5728697281e727d2727887273d726f3726a97265f72616725cd72,
        0x5847253c724f4724ad724657241e723d7723917234b72305722c07227a722357,
        0x21f1721ac7216872125720e17209e7205b7201871fd671f9471f5271f1071ecf,
        0x71e8e71e4d71e0c71dcc71d8c71d4c71d0d71cce71c8f71c5071c1171bd371b9,
        0x571b5771b1a71adc71a9f71a6371a26719ea719ad7197171936718fa718bf718,
        0x84718497180f717d47179a7176071727716ed716b47167b7164271609715d171,
        0x5997156171529714f1714ba714827144b71415713de713a7713717133b713057,
        0x12d07129a7126571230711fb711c6711917115d71129710f5710c17108d7105a,
        0x7102670ff370fc070f8e70f5b70f2970ef670ec470e9270e6070e2f70dfd70dc,
        0xc70d9b70d6a70d3970d0970cd870ca870c7870c4870c1870be870bb970b8a70b,
        0x5a70b2b70afc70ace70a9f70a7170a4270a14709e6709b87098b7095d7093070,
        0x902708d5708a87087c7084f70822707f6707ca7079d70771707467071a706ee7,
        0x06c3706987066c7064170616705ec705c1705977056c7054270518704ee704c4,
        0x7049a70471704477041e703f5703cb703a27037a703517032870300702d7702a,
        0xf702877025f702377020f701e8701c070199701727014a70123700fc700d6700,
        0xaf70088700627003b700156ffef6ffc96ffa36ff7d6ff586ff326ff0c6fee76f,
        0xec26fe9d6fe786fe536fe2e6fe096fde56fdc06fd9c6fd776fd536fd2f6fd0b6,
        0xfce76fcc36fca06fc7c6fc596fc356fc126fbef6fbcc6fba96fb866fb636fb41,
        0x6fb1e6fafc6fad96fab76fa956fa736fa516fa2f6fa0d6f9eb6f9ca6f9a86f98,
        0x76f9656f9446f9236f9026f8e16f8c06f8a06f87f6f85e6f83e6f81d6f7fd6f7,
        0xdd6f7bd6f79d6f77d6f75d6f73d6f71e6f6fe6f6de6f6bf6f6a06f6806f6616f,
        0x6426f6236f6046f5e66f5c76f5a86f58a6f56b6f54d6f52f6f5106f4f26f4d46,
        0xf4b66f4986f47b6f45d6f43f6f4226f4046f3e76f3c96f3ac6f38f6f3726f355,
        0x6f3386f31b6f2ff6f2e26f2c56f2a96f28c6f2706f2546f2386f21c6f1ff6f1e,
        0x46f1c86f1ac6f1906f1746f1596f13d6f1226f1076f0eb6f0d06f0b56f09a6f0,
        0x7f6f0646f0496f02e6f0146eff96efdf6efc46efaa6ef8f6ef756ef5b6ef416e,
        0xf276ef0d6eef36eed96eec06eea66ee8c6ee736ee596ee406ee276ee0d6edf46,
        0xeddb6edc26eda96ed906ed776ed5f6ed466ed2d6ed156ecfc6ece46eccb6ecb3,
        0x6ec9b6ec836ec6b6ec536ec3b6ec236ec0b6ebf36ebdc6ebc46ebad6eb956eb7,
        0xe6eb666eb4f6eb386eb216eb0a6eaf26eadc6eac56eaae6ea976ea806ea6a6ea,
        0x536ea3d6ea266ea106e9f96e9e36e9cd6e9b76e9a16e98b6e9756e95f6e9496e,
        0x9336e91e6e9086e8f26e8dd6e8c86e8b26e89d6e8886e8726e85d6e8486e8336,
        0xe81e6e8096e7f46e7e06e7cb6e7b66e7a26e78d6e7796e7646e7506e73c6e727,
        0x6e7136e6ff6e6eb6e6d76e6c36e6af6e69b6e6876e6746e6606e64d6e6396e62,
        0x66e6126e5ff6e5eb6e5d86e5c56e5b26e59f6e58c6e5796e5666e5536e5406e5,
        0x2e6e51b6e5086e4f66e4e36e4d16e4be6e4ac6e49a6e4876e4756e4636e4516e,
        0x43f6e42d6e41b6e4096e3f86e3e66e3d46e3c36e3b16e3a06e38e6e37d6e36b6,
        0xe35a6e3496e3386e3276e3166e3046e2f46e2e36e2d26e2c16e2b06e2a06e28f,
        0x6e27e6e26e6e25d6e24d6e23d6e22c6e21c6e20c6e1fc6e1ec6e1db6e1cb6e1b,
        0xc6e1ac6e19c6e18c6e17c6e16d6e15d6e14d6e13e6e12e6e11f6e1106e1006e0,
        0xf16e0e26e0d36e0c46e0b56e0a66e0976e0886e0796e06a6e05b6e04d6e03e6e,
        0x0306e0216e0136e0046dff66dfe76dfd96dfcb6dfbd6dfaf6dfa16df936df856,
        0xdf776df696df5b6df4d6df406df326df246df176df096defc6deee6dee16ded4,
        0x6dec66deb96deac6de9f6de926de856de786de6b6de5e6de516de456de386de2,
        0xb6de1f6de126de066ddf96dded6dde16ddd46ddc86ddbc6ddb06dda46dd986dd,
        0x8c6dd806dd746dd686dd5c6dd506dd456dd396dd2d6dd226dd166dd0b6dd006d,
        0xcf46dce96dcde6dcd26dcc76dcbc6dcb16dca66dc9b6dc906dc856dc7b6dc706,
        0xdc656dc5b6dc506dc456dc3b6dc306dc266dc1c6dc116dc076dbfd6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbad6dba36db9a6db906db866db7d6db736db6,
        0xa6db606db576db4e6db446db3b6db326db296db206db176db0e6db056dafc6da,
        0xf36daeb6dae26dad96dad16dac86dabf6dab76daaf6daa66da9e6da966da8d6d,
        0xa856da7d6da756da6d6da656da5d6da556da4d6da466da3e6da366da2e6da276,
        0xda1f6da186da106da096da026d9fa6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b46d9ae6d9a76d9a06d99a6d9936d98d6d9866d9806d97a6d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9376d9326d92c6d9,
        0x276d9216d91b6d9166d9116d90b6d9066d9016d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c66d8c16d8bc6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3f57c3c97c3727c2f27c24a7c17e7c0907bf837be5c7bd1c7bbc77ba617b8e,
        0xd7b76c7b5e17b44f7b2b97b11f7af837ade67ac497aaaf7a9167a7807a5ed7a4,
        0x5e7a2d37a14d79fcb79e4d79cd579b63799f57988d7972a795cb794727931e79,
        0x1d07908678f4078e0078cc578b8e78a5b7892d78804786df785bd784a0783877,
        0x8272781617805477f4a77e4477d4177c4277b4677a4d7795877866777767768a,
        0x775a1774ba773d7772f6772177713c7706376f8c76eb876de776d1776c4a76b7,
        0xf76ab7769f17692c7686a767aa766ec7663076575764bd76407763527629f761,
        0xee7613f7609175fe575f3a75e9175dea75d4475ca075bfe75b5c75abc75a1e75,
        0x981758e57584b757b27571a75684755ef7555b754c875436753a675317752897,
        0x51fc75170750e57505c74fd374f4c74ec574e4074dbb74d3874cb574c3474bb3,
        0x74b3374ab574a37749ba7493e748c274848747cf74756746de74667745f17457,
        0xb745077449374420743ad7433c742cb7425b741eb7417c7410e740a17403473f,
        0xc873f5d73ef273e8873e1f73db673d4e73ce773c8073c1973bb473b4f73aea73,
        0xa8673a23739c07395e738fc7389b7383b737db7377b7371c736be73660736037,
        0x35a673549734ee7349273437733dd733837332a732d17327873220731c873171,
        0x7311a730c47306e7301972fc472f6f72f1b72ec772e7472e2172dcf72d7d72d2,
        0xb72cda72c8972c3872be872b9872b4972afa72aab72a5d72a0f729c272975729,
        0x28728db7288f72843727f8727ad7276272718726ce726847263b725f1725a972,
        0x56072518724d07248972442723fb723b47236e72328722e27229d72258722137,
        0x21ce7218a7214672103720bf7207c7203971ff771fb571f7371f3171eef71eae,
        0x71e6d71e2d71dec71dac71d6c71d2d71ced71cae71c6f71c3171bf271bb471b7,
        0x671b3871afb71abe71a8171a4471a08719cb7198f7195471918718dd718a2718,
        0x677182c717f1717b77177d717437170a716d0716977165e71626715ed715b571,
        0x57c715457150d714d57149e7146771430713f9713c37138c7135671320712ea7,
        0x12b57127f7124a71215711e0711ac71177711437110f710db710a77107371040,
        0x7100d70fda70fa770f7470f4270f0f70edd70eab70e7970e4870e1670de570db,
        0x470d8370d5270d2170cf070cc070c9070c6070c3070c0070bd170ba170b7270b,
        0x4370b1470ae570ab670a8870a5970a2b709fd709cf709a270974709467091970,
        0x8ec708bf7089270865708397080c707e0707b4707877075c7073070704706d97,
        0x06ad70682706577062c70601705d6705ac70581705577052d70503704d9704af,
        0x704857045c7043270409703e0703b77038e703657033d70314702ec702c37029,
        0xb702737024b70223701fc701d4701ad701857015e7013770110700e9700c2700,
        0x9c700757004f70028700026ffdc6ffb66ff906ff6a6ff456ff1f6fefa6fed46f,
        0xeaf6fe8a6fe656fe406fe1c6fdf76fdd26fdae6fd896fd656fd416fd1d6fcf96,
        0xfcd56fcb26fc8e6fc6a6fc476fc246fc006fbdd6fbba6fb976fb756fb526fb2f,
        0x6fb0d6faea6fac86faa66fa846fa626fa406fa1e6f9fc6f9da6f9b96f9976f97,
        0x66f9556f9346f9136f8f26f8d16f8b06f88f6f86f6f84e6f82e6f80d6f7ed6f7,
        0xcd6f7ad6f78d6f76d6f74d6f72d6f70e6f6ee6f6cf6f6af6f6906f6716f6526f,
        0x6336f6146f5f56f5d66f5b86f5996f57a6f55c6f53e6f51f6f5016f4e36f4c56,
        0xf4a76f4896f46c6f44e6f4306f4136f3f56f3d86f3bb6f39e6f3816f3646f347,
        0x6f32a6f30d6f2f06f2d46f2b76f29b6f27e6f2626f2466f22a6f20d6f1f16f1d,
        0x66f1ba6f19e6f1826f1676f14b6f1306f1146f0f96f0de6f0c36f0a76f08c6f0,
        0x716f0576f03c6f0216f0066efec6efd16efb76ef9d6ef826ef686ef4e6ef346e,
        0xf1a6ef006eee66eecc6eeb36ee996ee806ee666ee4d6ee336ee1a6ee016ede86,
        0xedcf6edb66ed9d6ed846ed6b6ed526ed3a6ed216ed086ecf06ecd86ecbf6eca7,
        0x6ec8f6ec776ec5f6ec476ec2f6ec176ebff6ebe86ebd06ebb86eba16eb896eb7,
        0x26eb5b6eb436eb2c6eb156eafe6eae76ead06eab96eaa26ea8c6ea756ea5e6ea,
        0x486ea316ea1b6ea056e9ee6e9d86e9c26e9ac6e9966e9806e96a6e9546e93e6e,
        0x9296e9136e8fd6e8e86e8d26e8bd6e8a76e8926e87d6e8686e8536e83e6e8296,
        0xe8146e7ff6e7ea6e7d56e7c16e7ac6e7976e7836e76e6e75a6e7466e7316e71d,
        0x6e7096e6f56e6e16e6cd6e6b96e6a56e6916e67e6e66a6e6566e6436e62f6e61,
        0xc6e6086e5f56e5e26e5cf6e5bb6e5a86e5956e5826e56f6e55c6e54a6e5376e5,
        0x246e5126e4ff6e4ec6e4da6e4c76e4b56e4a36e4916e47e6e46c6e45a6e4486e,
        0x4366e4246e4126e4016e3ef6e3dd6e3cb6e3ba6e3a86e3976e3856e3746e3636,
        0xe3516e3406e32f6e31e6e30d6e2fc6e2eb6e2da6e2c96e2b96e2a86e2976e287,
        0x6e2766e2666e2556e2456e2346e2246e2146e2046e1f46e1e36e1d36e1c36e1b,
        0x46e1a46e1946e1846e1746e1656e1556e1466e1366e1276e1176e1086e0f96e0,
        0xea6e0da6e0cb6e0bc6e0ad6e09e6e08f6e0806e0726e0636e0546e0456e0376e,
        0x0286e01a6e00b6dffd6dfef6dfe06dfd26dfc46dfb66dfa86df9a6df8c6df7e6,
        0xdf706df626df546df466df396df2b6df1d6df106df026def56dee86deda6decd,
        0x6dec06deb36dea66de986de8b6de7e6de726de656de586de4b6de3e6de326de2,
        0x56de196de0c6de006ddf36dde76ddda6ddce6ddc26ddb66ddaa6dd9e6dd926dd,
        0x866dd7a6dd6e6dd626dd566dd4b6dd3f6dd336dd286dd1c6dd116dd056dcfa6d,
        0xcef6dce36dcd86dccd6dcc26dcb76dcac6dca16dc966dc8b6dc806dc756dc6b6,
        0xdc606dc556dc4b6dc406dc366dc2b6dc216dc176dc0c6dc026dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba86db9e6db956db8b6db826db786db6f6db6,
        0x56db5c6db526db496db406db376db2e6db246db1b6db126db096db016daf86da,
        0xef6dae66dadd6dad56dacc6dac46dabb6dab36daaa6daa26da9a6da916da896d,
        0xa816da796da716da696da616da596da516da496da426da3a6da326da2b6da236,
        0xda1c6da146da0d6da056d9fe6d9f76d9f06d9e96d9e16d9da6d9d36d9cc6d9c5,
        0x6d9bf6d9b86d9b16d9aa6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 209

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
        checkHeight grid (reachTick 150 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 209 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 209 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 209 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P209
