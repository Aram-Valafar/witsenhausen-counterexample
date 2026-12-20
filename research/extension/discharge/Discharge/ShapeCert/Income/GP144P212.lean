import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfc57cf187ce007cc897cabf7c8b97c6767c4127c1917befc7bc5d7b9b,
        0xe7b71e7b4837b1ef7af687acec7aa7e7a81c7a5c67a3807a14979f1e79cff79a,
        0xee798eb796f379508793277915278f8878dc878c1278a67788c3787297859878,
        0x40f7828e7811477fa277e3777cd477b7777a20778cf777857764077501773c77,
        0x7292771637703976f1376df276cd576bbd76aa9769997688e767867668176581,
        0x764847638a76294761a1760b275fc575edc75df575d1275c3175b5375a777599,
        0xf758c8757f5757237565575588754be753f6753307526c751ab750eb7502e74f,
        0x7274eb974e0174d4b74c9774be474b3474a85749d87492c74882747da7473374,
        0x68e745ea74548744a7744087436a742cd7423274198740ff7406873fd173f3d7,
        0x3ea973e1673d8573cf573c6673bd873b4c73ac073a35739ac739237389c73816,
        0x737907370c736887360673584735047348473405733877330a7328e732137319,
        0x87311f730a67302e72fb772f4072ecb72e5672de272d6e72cfc72c8a72c1972b,
        0xa872b3972aca72a5b729ee7298172914728a97283e727d37276a727017269872,
        0x630725c972562724fc7249772432723ce7236a72307722a472242721e07217f7,
        0x211f720bf7205f7200171fa271f4471ee771e8a71e2e71dd271d7671d1b71cc1,
        0x71c6771c0d71bb471b5b71b0371aac71a54719fd719a771951718fb718a67185,
        0x1717fd717a97175671702716b07165d7160b715ba7156971518714c871478714,
        0x28713d97138a7133b712ed7129f7125271204711b87116b7111f710d37108871,
        0x03d70ff270fa870f5d70f1470eca70e8170e3870df070da870d6070d1870cd17,
        0x0c8a70c4370bfd70bb670b7170b2b70ae670aa170a5c70a18709d4709907094c,
        0x70909708c67088370841707ff707bd7077b7073a706f9706b87067770637705f,
        0x6705b77057770538704f8704b97047b7043c703fe703c0703837034570308702,
        0xcb7028e7025170215701d97019d7016170126700eb700b0700757003a700006f,
        0xfc66ff8c6ff526ff196fedf6fea66fe6d6fe356fdfc6fdc46fd8c6fd546fd1c6,
        0xfce56fcad6fc766fc3f6fc086fbd26fb9c6fb656fb2f6fafa6fac46fa8f6fa59,
        0x6fa246f9ef6f9bb6f9866f9526f91e6f8ea6f8b66f8826f84f6f81c6f7e86f7b,
        0x56f7836f7506f71e6f6eb6f6b96f6876f6566f6246f5f26f5c16f5906f55f6f5,
        0x2e6f4fe6f4cd6f49d6f46d6f43d6f40d6f3dd6f3ad6f37e6f34f6f3206f2f16f,
        0x2c26f2936f2656f2366f2086f1da6f1ac6f17e6f1516f1236f0f66f0c96f09b6,
        0xf06f6f0426f0156efe96efbc6ef906ef646ef386ef0c6eee06eeb56ee896ee5e,
        0x6ee336ee086eddd6edb26ed886ed5d6ed336ed086ecde6ecb46ec8a6ec616ec3,
        0x76ec0d6ebe46ebbb6eb926eb696eb406eb176eaee6eac66ea9d6ea756ea4d6ea,
        0x256e9fd6e9d56e9ad6e9866e95e6e9376e9106e8e96e8c26e89b6e8746e84d6e,
        0x8276e8006e7da6e7b46e78e6e7686e7426e71c6e6f66e6d16e6ab6e6866e6616,
        0xe63c6e6176e5f26e5cd6e5a86e5846e55f6e53b6e5176e4f26e4ce6e4aa6e486,
        0x6e4636e43f6e41b6e3f86e3d56e3b16e38e6e36b6e3486e3256e3026e2e06e2b,
        0xd6e29b6e2786e2566e2346e2126e1f06e1ce6e1ac6e18a6e1696e1476e1266e1,
        0x046e0e36e0c26e0a16e0806e05f6e03e6e01e6dffd6dfdc6dfbc6df9c6df7b6d,
        0xf5b6df3b6df1b6defb6dedc6debc6de9c6de7d6de5d6de3e6de1f6ddff6dde06,
        0xddc16dda26dd846dd656dd466dd286dd096dceb6dccc6dcae6dc906dc726dc54,
        0x6dc366dc186dbfa6dbdd6dbbf6dba16db846db676db496db2c6db0f6daf26dad,
        0x56dab86da9b6da7f6da626da466da296da0d6d9f06d9d46d9b86d99c6d9806d9,
        0x646d9486d92c6d9116d8f56d8d96d8be6d8a26d8876d86c6d8516d8366d81b6d,
        0x8006d7e56d7ca6d7af6d7956d77a6d75f6d7456d72b6d7106d6f66d6dc6d6c26,
        0xd6a86d68e6d6746d65a6d6416d6276d60d6d5f46d5da6d5c16d5a86d58f6d575,
        0x6d55c6d5436d52a6d5126d4f96d4e06d4c76d4af6d4966d47e6d4656d44d6d43,
        0x56d41d6d4046d3ec6d3d46d3bd6d3a56d38d6d3756d35d6d3466d32e6d3176d3,
        0x006d2e86d2d16d2ba6d2a36d28c6d2756d25e6d2476d2306d2196d2036d1ec6d,
        0x1d56d1bf6d1a96d1926d17c6d1666d1506d1396d1236d10d6d0f86d0e26d0cc6,
        0xd0b66d0a16d08b6d0756d0606d04b6d0356d0206d00b6cff66cfe06cfcb6cfb6,
        0x6cfa16cf8d6cf786cf636cf4e6cf3a6cf256cf116cefc6cee86ced46cebf6cea,
        0xb6ce976ce836ce6f6ce5b6ce476ce336ce206ce0c6cdf86cde56cdd16cdbe6cd,
        0xaa6cd976cd846cd706cd5d6cd4a6cd376cd246cd116ccfe6cceb6ccd96ccc66c,
        0xcb36cca16cc8e6cc7c6cc696cc576cc446cc326cc206cc0e6cbfc6cbea6cbd86,
        0xcbc66cbb46cba26cb906cb7f6cb6d6cb5b6cb4a6cb386cb276cb166cb046caf3,
        0x6cae26cad16cac06caaf6ca9e6ca8d6ca7c6ca6b6ca5a6ca4a6ca396ca296ca1,
        0x86ca086c9f76c9e76c9d66c9c66c9b66c9a66c9966c9866c9766c9666c9566c9,
        0x466c9366c9276c9176c9076c8f86c8e86c8d96c8ca6c8ba6c8ab6c89c6c88d6c,
        0x87d6c86e6c85f6c8506c8426c8336c8246c8156c8066c7f86c7e96c7db6c7cc6,
        0xc7be6c7af6c7a16c7936c7856c7766c7686c75a6c74c6c73e6c7306c7236c715,
        0x6c7076c6f96c6ec6c6de6c6d16c6c36c6b66c6a86c69b6c68e6c6816c6736c66,
        0x66c6596c64c6c63f6c6326c6266c6196c60c6c5ff6c5f36c5e66c5d96c5cd6c5,
        0xc16c5b46c5a86c59c6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5246c5186c50c6c5016c4f56c4ea6c4de6c4d36c4c76c4bc6c4b16c4a66c49a6,
        0xc48f6c4846c4796c46e6c4636c4596c44e6c4436c4386c42e6c4236c4196c40e,
        0x6c4046c3f96c3ef6c3e56c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xb6c3816c3776c36d6c3646c35a6c3516c3476c33e6c3346c32b6c3226c3196c3,
        0x106c3066c2fd6c2f46c2eb6c2e36c2da6c2d16c2c86c2c06c2b76c2ae6c2a66c,
        0x29d6c2956c28c6c2846c27c6c2746c26c6c2636c25b6c2536c24b6c2436c23c6,
        0xc2346c22c6c2246c21d6c2156c20d6c2066c1ff6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1756c16e6c1686c1626c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x326c12c6c1266c1206c11b6c1156c1106c10a6c1056c1006c0fa6c0f56c0f06c,
        0x0eb6c0e66c0e16c0dc6c0d76c0d26c0cd6c0c86c0c46c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0986c0936c08f6c08b6c0876c0846c0806c07c,
        0x6c0786c0756c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0216c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfe37cf6e7ce8b7cd427cba07c9b77c7927c53e7c2cb7c03f7bda57bb067b86,
        0x77b5ca7b3337b0a57ae247abaf7a9477a6eb7a49e7a25f7a02e79e0a79bf2799,
        0xe9797eb795fa79414792397906978ea578cea78b3a78992787f47865e784d178,
        0x34c781cf7805977eeb77d8477c2477aca7797677828776e17759f774627732b7,
        0x71f9770cd76fa576e8176d6376c4876b3276a207691276809767037660076502,
        0x764067630e7621a761297603b75f5075e6875d8375ca075bc175ae475a0a7593,
        0x37585e7578b756bb755ee755227545975392752ce7520b7514a7508c74fcf74f,
        0x1574e5c74da574cf074c3d74b8c74adc74a2e74982748d77482e74786746e074,
        0x63c74599744f774457743b87431b7427f741e47414b740b37401c73f8773ef27,
        0x3e5f73dce73d3d73cad73c1f73b9273b0573a7a739f073967738df73859737d3,
        0x7374e736ca73647735c573544734c473444733c673349732cc73250731d57315,
        0xb730e27306a72ff272f7b72f0572e9072e1c72da872d3572cc372c5172be072b,
        0x7072b0172a9272a24729b77294a728de72873728087279e72735726cc7266472,
        0x5fc725957252f724c972464724007239c72338722d57227372211721b07214f7,
        0x20ef7208f7203071fd171f7371f1571eb871e5c71e0071da471d4971cee71c94,
        0x71c3a71be171b8871b2f71ad771a8071a29719d27197c71926718d17187c7182,
        0x7717d37177f7172c716d97168671634715e37159171540714f0714a071450714,
        0x00713b17136271314712c6712787122b711de7119171145710f9710ae7106271,
        0x01770fcd70f8270f3970eef70ea670e5d70e1470dcc70d8370d3c70cf470cad7,
        0x0c6670c2070bd970b9470b4e70b0870ac370a7f70a3a709f6709b27096e7092b,
        0x708e8708a57086270820707de7079c7075a70719706d8706977065770617705d,
        0x6705977055770518704d97049a7045c7041d703df703a17036470326702e9702,
        0xac7027070233701f7701bb7017f7014470108700cd70092700587001d6ffe36f,
        0xfa96ff6f6ff356fefc6fec36fe8a6fe516fe186fde06fda86fd706fd386fd006,
        0xfcc96fc926fc5b6fc246fbed6fbb76fb806fb4a6fb146fadf6faa96fa746fa3f,
        0x6fa0a6f9d56f9a06f96c6f9386f9046f8d06f89c6f8696f8356f8026f7cf6f79,
        0xc6f7696f7376f7046f6d26f6a06f66e6f63d6f60b6f5da6f5a96f5786f5476f5,
        0x166f4e56f4b56f4856f4556f4256f3f56f3c56f3966f3666f3376f3086f2d96f,
        0x2aa6f27c6f24d6f21f6f1f16f1c36f1956f1676f13a6f10c6f0df6f0b26f0856,
        0xf0586f02b6efff6efd26efa66ef7a6ef4e6ef226eef66eecb6ee9f6ee746ee48,
        0x6ee1d6edf26edc86ed9d6ed726ed486ed1d6ecf36ecc96ec9f6ec756ec4c6ec2,
        0x26ebf96ebcf6eba66eb7d6eb546eb2b6eb036eada6eab26ea896ea616ea396ea,
        0x116e9e96e9c16e99a6e9726e94b6e9236e8fc6e8d56e8ae6e8876e8616e83a6e,
        0x8146e7ed6e7c76e7a16e77b6e7556e72f6e7096e6e46e6be6e6996e6736e64e6,
        0xe6296e6046e5df6e5bb6e5966e5716e54d6e5296e5046e4e06e4bc6e4986e474,
        0x6e4516e42d6e40a6e3e66e3c36e3a06e37d6e35a6e3376e3146e2f16e2ce6e2a,
        0xc6e2896e2676e2456e2236e2016e1df6e1bd6e19b6e1796e1586e1366e1156e0,
        0xf46e0d36e0b16e0906e06f6e04f6e02e6e00d6dfed6dfcc6dfac6df8c6df6b6d,
        0xf4b6df2b6df0b6deeb6decc6deac6de8c6de6d6de4e6de2e6de0f6ddf06ddd16,
        0xddb26dd936dd746dd556dd376dd186dcfa6dcdb6dcbd6dc9f6dc816dc636dc45,
        0x6dc276dc096dbeb6dbce6dbb06db936db756db586db3b6db1e6db016dae46dac,
        0x76daaa6da8d6da706da546da376da1b6d9fe6d9e26d9c66d9aa6d98e6d9726d9,
        0x566d93a6d91e6d9036d8e76d8cc6d8b06d8956d87a6d85e6d8436d8286d80d6d,
        0x7f26d7d76d7bd6d7a26d7876d76d6d7526d7386d71e6d7036d6e96d6cf6d6b56,
        0xd69b6d6816d6676d64d6d6346d61a6d6016d5e76d5ce6d5b46d59b6d5826d569,
        0x6d5506d5376d51e6d5056d4ec6d4d46d4bb6d4a26d48a6d4726d4596d4416d42,
        0x96d4116d3f86d3e06d3c86d3b16d3996d3816d3696d3526d33a6d3236d30b6d2,
        0xf46d2dd6d2c56d2ae6d2976d2806d2696d2526d23b6d2256d20e6d1f76d1e16d,
        0x1ca6d1b46d19d6d1876d1716d15b6d1446d12e6d1186d1026d0ed6d0d76d0c16,
        0xd0ab6d0966d0806d06b6d0556d0406d02b6d0156d0006cfeb6cfd66cfc16cfac,
        0x6cf976cf826cf6d6cf596cf446cf306cf1b6cf076cef26cede6ceca6ceb56cea,
        0x16ce8d6ce796ce656ce516ce3d6ce2a6ce166ce026cdee6cddb6cdc76cdb46cd,
        0xa16cd8d6cd7a6cd676cd546cd416cd2d6cd1b6cd086ccf56cce26cccf6ccbc6c,
        0xcaa6cc976cc856cc726cc606cc4e6cc3b6cc296cc176cc056cbf36cbe16cbcf6,
        0xcbbd6cbab6cb996cb886cb766cb646cb536cb416cb306cb1e6cb0d6cafc6caeb,
        0x6cad96cac86cab76caa66ca956ca846ca746ca636ca526ca416ca316ca206ca1,
        0x06c9ff6c9ef6c9df6c9ce6c9be6c9ae6c99e6c98e6c97e6c96e6c95e6c94e6c9,
        0x3e6c92f6c91f6c90f6c9006c8f06c8e16c8d16c8c26c8b36c8a36c8946c8856c,
        0x8766c8676c8586c8496c83a6c82b6c81d6c80e6c7ff6c7f16c7e26c7d36c7c56,
        0xc7b76c7a86c79a6c78c6c77e6c76f6c7616c7536c7456c7376c72a6c71c6c70e,
        0x6c7006c6f36c6e56c6d76c6ca6c6bc6c6af6c6a26c6946c6876c67a6c66d6c66,
        0x06c6536c6466c6396c62c6c61f6c6126c6066c5f96c5ec6c5e06c5d36c5c76c5,
        0xba6c5ae6c5a26c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c5296c,
        0x51e6c5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c26c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43e6c4336c4286c41e6c4136c409,
        0x6c3fe6c3f46c3ea6c3e06c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x66c37c6c3726c3696c35f6c3556c34c6c3436c3396c3306c3276c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cd6c2c46c2bb6c2b36c2aa6c2a26c,
        0x2996c2916c2886c2806c2786c2706c2676c25f6c2576c24f6c2476c23f6c2386,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1de6c1d7,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
        0xe6c1786c1716c16b6c1656c15f6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11e6c1186c1126c10d6c1086c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b46c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0246c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0146c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 212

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
        checkHeight grid (reachTick 144 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 212 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 212 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 212 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 212 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 212 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 212 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 212 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P212
