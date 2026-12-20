import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfd87cf627cea27cd9c7cc587cae37c9397c76f7c5857c3837c1707bf5,
        0x37bd2e7bb057b8da7b6b47b4907b2747b05d7ae4d7ac477aa4a7a8567a6697a4,
        0x877a2af7a0df79f1979d5b79ba7799fb79858796bd7952b7939f7921c790a078,
        0xf2b78dbe78c5678af67899b78848786f9785b17846e78331781f9780c677f987,
        0x7e6f77d4a77c2b77b0f779f8778e5777d6776cb775c4774c1773c1772c5771cc,
        0x770d676fe476ef576e0976d2076c3a76b5876a777699a768bf767e7767127663,
        0xf7656e764a0763d47630a762437617e760bb75ffa75f3b75e7e75dc375d0a75c,
        0x5375b9e75aeb75a3975989758db7582f75784756db756337558d754e97544675,
        0x3a47530475265751c87512c7509274ff974f6174eca74e3574da174d0e74c7c7,
        0x4bec74b5d74acf74a42749b67492b748a174819747917470b74685746007457d,
        0x744fa74479743f874378742f97427c741ff74182741077408d7401373f9b73f2,
        0x373eac73e3573dc073d4b73cd773c6473bf273b8073b0f73a9f73a2f739c0739,
        0x52738e5738787380c737a173736736cc73663735fa735927352a734c37345d73,
        0x3f7733927332d732c97326673203731a17313f730de7307e7301d72fbe72f5f7,
        0x2f0072ea272e4572de872d8c72d3072cd472c7972c1f72bc572b6b72b1272ab9,
        0x72a6172a09729b27295b72905728af7285972804727b07275b72708726b47266,
        0x17260f725bc7256b72519724c87247772427723d77238872339722ea7229c722,
        0x4e72200721b37216672119720cd720817203571fea71f9f71f5571f0b71ec171,
        0xe7771e2e71de571d9c71d5471d0c71cc571c7d71c3671bef71ba971b6371b1d7,
        0x1ad871a9271a4d71a09719c4719807193c718f9718b67187371830717ee717ab,
        0x7176a71728716e7716a57166571624715e4715a47156471524714e5714a67146,
        0x771429713ea713ac7136e71331712f3712b6712797123d71200711c471188711,
        0x4c71111710d67109b710607102570feb70fb070f7670f3d70f0370eca70e9170,
        0xe5870e1f70de670dae70d7670d3e70d0670ccf70c9870c6070c2a70bf370bbc7,
        0x0b8670b5070b1a70ae470aae70a7970a4470a0f709da709a5709717093d70908,
        0x708d5708a17086d7083a70807707d4707a17076e7073b70709706d7706a57067,
        0x37064170610705de705ad7057c7054b7051b704ea704ba704897045970429703,
        0xfa703ca7039a7036b7033c7030d702de702af702817025370224701f6701c870,
        0x19a7016d7013f70112700e5700b87008b7005e70031700056ffd86ffac6ff806,
        0xff546ff286fefc6fed16fea56fe7a6fe4f6fe246fdf96fdce6fda46fd796fd4f,
        0x6fd256fcfb6fcd16fca76fc7d6fc536fc2a6fc016fbd76fbae6fb856fb5c6fb3,
        0x46fb0b6fae36faba6fa926fa6a6fa426fa1a6f9f26f9cb6f9a36f97c6f9546f9,
        0x2d6f9066f8df6f8b86f8926f86b6f8456f81e6f7f86f7d26f7ac6f7866f7606f,
        0x73a6f7156f6ef6f6ca6f6a56f67f6f65a6f6356f6116f5ec6f5c76f5a36f57e6,
        0xf55a6f5366f5126f4ee6f4ca6f4a66f4826f45f6f43b6f4186f3f56f3d16f3ae,
        0x6f38b6f3686f3466f3236f3006f2de6f2bc6f2996f2776f2556f2336f2116f1e,
        0xf6f1ce6f1ac6f18a6f1696f1486f1266f1056f0e46f0c36f0a26f0826f0616f0,
        0x406f0206efff6efdf6efbf6ef9f6ef7f6ef5f6ef3f6ef1f6eeff6eee06eec06e,
        0xea16ee816ee626ee436ee246ee056ede66edc76eda86ed8a6ed6b6ed4d6ed2e6,
        0xed106ecf26ecd46ecb56ec976ec7a6ec5c6ec3e6ec206ec036ebe56ebc86ebab,
        0x6eb8d6eb706eb536eb366eb196eafc6eadf6eac36eaa66ea8a6ea6d6ea516ea3,
        0x56ea186e9fc6e9e06e9c46e9a86e98c6e9716e9556e9396e91e6e9026e8e76e8,
        0xcc6e8b06e8956e87a6e85f6e8446e8296e80f6e7f46e7d96e7bf6e7a46e78a6e,
        0x7706e7556e73b6e7216e7076e6ed6e6d36e6b96e69f6e6866e66c6e6536e6396,
        0xe6206e6066e5ed6e5d46e5bb6e5a26e5896e5706e5576e53e6e5256e50d6e4f4,
        0x6e4dc6e4c36e4ab6e4936e47a6e4626e44a6e4326e41a6e4026e3ea6e3d36e3b,
        0xb6e3a36e38c6e3746e35d6e3456e32e6e3176e3006e2e96e2d16e2bb6e2a46e2,
        0x8d6e2766e25f6e2496e2326e21b6e2056e1ef6e1d86e1c26e1ac6e1966e1806e,
        0x16a6e1546e13e6e1286e1126e0fc6e0e76e0d16e0bc6e0a66e0916e07b6e0666,
        0xe0516e03c6e0276e0126dffd6dfe86dfd36dfbe6dfa96df956df806df6c6df57,
        0x6df436df2e6df1a6df066def26dedd6dec96deb56dea16de8d6de7a6de666de5,
        0x26de3f6de2b6de176de046ddf06dddd6ddca6ddb76dda36dd906dd7d6dd6a6dd,
        0x576dd446dd316dd1f6dd0c6dcf96dce76dcd46dcc16dcaf6dc9d6dc8a6dc786d,
        0xc666dc546dc426dc2f6dc1d6dc0c6dbfa6dbe86dbd66dbc46dbb36dba16db906,
        0xdb7e6db6d6db5b6db4a6db396db276db166db056daf46dae36dad26dac16dab0,
        0x6daa06da8f6da7e6da6e6da5d6da4c6da3c6da2c6da1b6da0b6d9fb6d9ea6d9d,
        0xa6d9ca6d9ba6d9aa6d99a6d98a6d97b6d96b6d95b6d94c6d93c6d92c6d91d6d9,
        0x0d6d8fe6d8ef6d8df6d8d06d8c16d8b26d8a36d8946d8856d8766d8676d8586d,
        0x8496d83b6d82c6d81e6d80f6d8006d7f26d7e46d7d56d7c76d7b96d7ab6d79c6,
        0xd78e6d7806d7726d7646d7576d7496d73b6d72d6d7206d7126d7046d6f76d6e9,
        0x6d6dc6d6cf6d6c16d6b46d6a76d69a6d68d6d6806d6726d6666d6596d64c6d63,
        0xf6d6326d6266d6196d60c6d6006d5f36d5e76d5da6d5ce6d5c26d5b66d5a96d5,
        0x9d6d5916d5856d5796d56d6d5616d5556d54a6d53e6d5326d5276d51b6d50f6d,
        0x5046d4f96d4ed6d4e26d4d76d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4686d45e6d4536d4486d43e6d4336d4296d41e6d4146d40a6d3ff6d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39b6d3926d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2d96d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2956d,
        0x28d6d2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23d6d2356d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1f96d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16c6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d1196d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfec7cf9d7cf017ce1e7ccf87cb9b7ca0b7c8517c6767c4807c2757c05d7be3,
        0xc7bc157b9eb7b7c27b59d7b37e7b1647af517ad467ab457a94c7a75c7a5757a3,
        0x987a1c479ff979e3779c7e79ace7992779788795f279463792db7915c78fe478,
        0xe7278d0878ba478a47788f07879f786547850e783ce782947815e7802e77f027,
        0x7ddb77cb977b9c77a827796d7785c7774f776467754177440773427724777150,
        0x7705c76f6c76e7e76d9476cad76bc876ae776a087692c768537677c766a7765d,
        0x676506764397636e762a6761e07611c7605a75f9a75edc75e2075d6675cae75b,
        0xf875b4475a92759e17593275884757d97572f75687755e07553a75497753f475,
        0x354752b4752167517a750df7504574fac74f1574e7f74deb74d5774cc574c347,
        0x4ba474b1574a88749fb74970748e67485d747d57474e746c774642745be7453b,
        0x744b974438743b874339742ba7423d741c074145740ca7405073fd773f5e73ee,
        0x773e7073dfa73d8573d1173c9d73c2b73bb973b4773ad773a67739f873989739,
        0x1c738ae73842737d67376b73701736977362e735c67355e734f6734907342a73,
        0x3c473360732fb7329873235731d2731707310f730ae7304d72fee72f8e72f307,
        0x2ed172e7472e1672dba72d5d72d0272ca772c4c72bf272b9872b3e72ae672a8d,
        0x72a35729de7298772930728da728847282f727da7278572731726de7268b7263,
        0x8725e57259372542724f1724a07244f723ff723af7236072311722c372274722,
        0x27721d97218c7213f720f3720a77205b7201071fc571f7a71f3071ee671e9c71,
        0xe5271e0971dc171d7871d3071ce871ca171c5a71c1371bcc71b8671b4071afa7,
        0x1ab571a7071a2b719e6719a27195e7191b718d771894718517180f717cc7178a,
        0x7174971707716c6716857164471604715c4715847154471505714c5714877144,
        0x871409713cb7138d7135071312712d5712987125b7121f711e2711a67116a711,
        0x2f710f3710b87107d710427100870fcd70f9370f5a70f2070ee670ead70e7470,
        0xe3b70e0370dca70d9270d5a70d2270ceb70cb370c7c70c4570c0e70bd770ba17,
        0x0b6b70b3570aff70ac970a9470a5e70a29709f4709c07098b7095770923708ee,
        0x708bb708877085370820707ed707ba707877075570722706f0706be7068c7065,
        0xa70628705f7705c670595705647053370502704d2704a1704717044170411703,
        0xe2703b2703837035470324702f6702c7702987026a7023b7020d701df701b170,
        0x1847015670129700fb700ce700a170074700477001b6ffee6ffc26ff966ff6a6,
        0xff3e6ff126fee76febb6fe906fe656fe396fe0f6fde46fdb96fd8e6fd646fd3a,
        0x6fd106fce66fcbc6fc926fc686fc3f6fc156fbec6fbc36fb9a6fb716fb486fb1,
        0xf6faf76face6faa66fa7e6fa566fa2e6fa066f9de6f9b76f98f6f9686f9416f9,
        0x1a6f8f36f8cc6f8a56f87e6f8586f8316f80b6f7e56f7bf6f7996f7736f74d6f,
        0x7286f7026f6dd6f6b76f6926f66d6f6486f6236f5fe6f5da6f5b56f5916f56c6,
        0xf5486f5246f5006f4dc6f4b86f4946f4716f44d6f42a6f4066f3e36f3c06f39d,
        0x6f37a6f3576f3346f3126f2ef6f2cd6f2aa6f2886f2666f2446f2226f2006f1d,
        0xe6f1bd6f19b6f17a6f1586f1376f1166f0f56f0d46f0b36f0926f0716f0516f0,
        0x306f0106efef6efcf6efaf6ef8f6ef6f6ef4f6ef2f6ef0f6eeef6eed06eeb06e,
        0xe916ee726ee536ee336ee146edf56edd76edb86ed996ed7a6ed5c6ed3d6ed1f6,
        0xed016ece36ecc46eca66ec896ec6b6ec4d6ec2f6ec126ebf46ebd76ebb96eb9c,
        0x6eb7f6eb626eb456eb286eb0b6eaee6ead16eab46ea986ea7b6ea5f6ea436ea2,
        0x66ea0a6e9ee6e9d26e9b66e99a6e97e6e9636e9476e92c6e9106e8f56e8d96e8,
        0xbe6e8a36e8886e86d6e8526e8376e81c6e8016e7e76e7cc6e7b26e7976e77d6e,
        0x7626e7486e72e6e7146e6fa6e6e06e6c66e6ac6e6936e6796e65f6e6466e62c6,
        0xe6136e5fa6e5e06e5c76e5ae6e5956e57c6e5636e54b6e5326e5196e5006e4e8,
        0x6e4cf6e4b76e49f6e4866e46e6e4566e43e6e4266e40e6e3f66e3de6e3c76e3a,
        0xf6e3976e3806e3686e3516e33a6e3226e30b6e2f46e2dd6e2c66e2af6e2986e2,
        0x816e26b6e2546e23d6e2276e2106e1fa6e1e36e1cd6e1b76e1a16e18b6e1756e,
        0x15f6e1496e1336e11d6e1076e0f26e0dc6e0c66e0b16e09b6e0866e0716e05c6,
        0xe0466e0316e01c6e0076dff26dfdd6dfc96dfb46df9f6df8a6df766df616df4d,
        0x6df386df246df106defc6dee76ded36debf6deab6de976de846de706de5c6de4,
        0x86de356de216de0e6ddfa6dde76ddd36ddc06ddad6dd9a6dd876dd746dd616dd,
        0x4e6dd3b6dd286dd156dd036dcf06dcdd6dccb6dcb86dca66dc936dc816dc6f6d,
        0xc5d6dc4b6dc396dc266dc156dc036dbf16dbdf6dbcd6dbbb6dbaa6db986db876,
        0xdb756db646db536db416db306db1f6db0e6dafd6daec6dadb6daca6dab96daa8,
        0x6da976da866da766da656da556da446da346da236da136da036d9f36d9e26d9d,
        0x26d9c26d9b26d9a26d9926d9836d9736d9636d9536d9446d9346d9256d9156d9,
        0x066d8f66d8e76d8d86d8c96d8b96d8aa6d89b6d88c6d87d6d86e6d8606d8516d,
        0x8426d8336d8256d8166d8086d7f96d7eb6d7dc6d7ce6d7c06d7b26d7a46d7956,
        0xd7876d7796d76b6d75d6d7506d7426d7346d7266d7196d70b6d6fe6d6f06d6e3,
        0x6d6d56d6c86d6bb6d6ad6d6a06d6936d6866d6796d66c6d65f6d6526d6456d63,
        0x96d62c6d61f6d6136d6066d5f96d5ed6d5e16d5d46d5c86d5bc6d5af6d5a36d5,
        0x976d58b6d57f6d5736d5676d55b6d5506d5446d5386d52c6d5216d5156d50a6d,
        0x4fe6d4f36d4e76d4dc6d4d16d4c66d4bb6d4af6d4a46d4996d48e6d4836d4796,
        0xd46e6d4636d4586d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3966d38d6d3836d3796d37,
        0x06d3666d35d6d3546d34a6d3416d3386d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e76d2de6d2d56d2cc6d2c46d2bb6d2b36d2aa6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2046d1fd6d1f66d1ef6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0746d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 212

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
        checkHeight grid (reachTick 148 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 212 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 212 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 212 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 212 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 212 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 212 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 212 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P212
