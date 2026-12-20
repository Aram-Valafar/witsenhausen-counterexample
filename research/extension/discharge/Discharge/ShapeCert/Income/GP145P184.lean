import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffe75ff975ff175fe675fd775fc575fb075f9875f7d75f5e75f3c75f1,
        0x875ef175ec675e9975e6975e3675e0075dc875d8d75d5075d1075cce75c8975c,
        0x4275bf975bad75b6075b1075abf75a6b75a16759bf759677590c758b07585375,
        0x7f47579475732756cf7566b756057559f75537754cf75465753fb75390753237,
        0x52b775249751db7516c750fd7508d7501c74fab74f3a74ec874e5674de374d71,
        0x74cfe74c8b74c1774ba474b3074abc74a48749d474960748ec74878748047479,
        0x07471c746a874634745c07454d744d974466743f3743807430d7429b74228741,
        0xb674144740d37406173ff073f8073f0f73e9f73e2f73dbf73d5073ce173c7373,
        0xc0473b9673b2973abb73a4e739e2739767390a7389e73833737c87375e736f47,
        0x368a73621735b87354f734e77348073418733b17334b732e47327f73219731b4,
        0x7314f730eb730877302472fc172f5e72efc72e9a72e3872dd772d7672d1672cb,
        0x672c5672bf772b9872b3a72adc72a7e72a20729c3729677290b728af72853727,
        0xf87279d72743726e97268f72636725dd725857252c724d57247d72426723cf72,
        0x37972323722cd7227772222721ce7217972125720d27207e7202b71fd871f867,
        0x1f3471ee271e9171e4071def71d9f71d4e71cff71caf71c6071c1171bc371b74,
        0x71b2671ad971a8b71a3e719f2719a5719597190d718c2718767182b717e17179,
        0x67174c71702716b97167071627715de715957154d71505714be714767142f713,
        0xe8713a27135c71316712d07128a7124571200711bb7117771133710ef710ab71,
        0x0677102470fe170f9e70f5c70f1a70ed870e9670e5470e1370dd270d9170d517,
        0x0d1070cd070c9070c5070c1170bd270b9370b5470b1570ad770a9970a5b70a1d,
        0x709e0709a27096570928708ec708af7087370837707fb707c070784707497070,
        0xe706d3706997065e70624705ea705b0705767053d70504704cb7049270459704,
        0x21703e9703b0703787034170309702d27029b702647022d701f6701c07018970,
        0x1537011d700e8700b27007d70047700126ffdd6ffa96ff746ff406ff0c6fed86,
        0xfea46fe706fe3c6fe096fdd66fda36fd706fd3d6fd0a6fcd86fca66fc746fc42,
        0x6fc106fbde6fbad6fb7b6fb4a6fb196fae86fab86fa876fa576fa266f9f66f9c,
        0x66f9966f9676f9376f9086f8d86f8a96f87a6f84b6f81d6f7ee6f7c06f7926f7,
        0x636f7356f7086f6da6f6ac6f67f6f6526f6246f5f76f5cb6f59e6f5716f5456f,
        0x5186f4ec6f4c06f4946f4686f43c6f4116f3e56f3ba6f38f6f3646f3396f30e6,
        0xf2e36f2b96f28e6f2646f23a6f2106f1e66f1bc6f1926f1686f13f6f1166f0ec,
        0x6f0c36f09a6f0716f0486f0206eff76efcf6efa76ef7e6ef566ef2e6ef066eed,
        0xf6eeb76ee906ee686ee416ee1a6edf36edcc6eda56ed7e6ed576ed316ed0a6ec,
        0xe46ecbe6ec986ec726ec4c6ec266ec016ebdb6ebb66eb906eb6b6eb466eb216e,
        0xafc6ead76eab26ea8e6ea696ea456ea206e9fc6e9d86e9b46e9906e96c6e9486,
        0xe9256e9016e8de6e8ba6e8976e8746e8516e82e6e80b6e7e86e7c66e7a36e781,
        0x6e75e6e73c6e71a6e6f86e6d56e6b46e6926e6706e64e6e62d6e60b6e5ea6e5c,
        0x96e5a76e5866e5656e5446e5246e5036e4e26e4c26e4a16e4816e4606e4406e4,
        0x206e4006e3e06e3c06e3a06e3816e3616e3416e3226e3036e2e36e2c46e2a56e,
        0x2866e2676e2486e2296e20b6e1ec6e1ce6e1af6e1916e1726e1546e1366e1186,
        0xe0fa6e0dc6e0be6e0a16e0836e0656e0486e02b6e00d6dff06dfd36dfb66df99,
        0x6df7c6df5f6df426df256df096deec6ded06deb36de976de7b6de5f6de426de2,
        0x66de0a6ddef6ddd36ddb76dd9b6dd806dd646dd496dd2e6dd126dcf76dcdc6dc,
        0xc16dca66dc8b6dc706dc556dc3b6dc206dc056dbeb6dbd16dbb66db9c6db826d,
        0xb686db4d6db336db1a6db006dae66dacc6dab36da996da7f6da666da4d6da336,
        0xda1a6da016d9e86d9cf6d9b66d99d6d9846d96b6d9536d93a6d9226d9096d8f1,
        0x6d8d86d8c06d8a86d8906d8776d85f6d8476d8306d8186d8006d7e86d7d16d7b,
        0x96d7a26d78a6d7736d75b6d7446d72d6d7166d6ff6d6e86d6d16d6ba6d6a36d6,
        0x8c6d6766d65f6d6496d6326d61c6d6056d5ef6d5d96d5c36d5ad6d5966d5806d,
        0x56b6d5556d53f6d5296d5136d4fe6d4e86d4d36d4bd6d4a86d4936d47d6d4686,
        0xd4536d43e6d4296d4146d3ff6d3ea6d3d56d3c16d3ac6d3976d3836d36e6d35a,
        0x6d3466d3316d31d6d3096d2f56d2e16d2cd6d2b96d2a56d2916d27d6d2696d25,
        0x66d2426d22f6d21b6d2086d1f46d1e16d1ce6d1ba6d1a76d1946d1816d16e6d1,
        0x5b6d1486d1366d1236d1106d0fd6d0eb6d0d86d0c66d0b36d0a16d08f6d07d6d,
        0x06a6d0586d0466d0346d0226d0106cffe6cfec6cfdb6cfc96cfb76cfa66cf946,
        0xcf836cf716cf606cf4f6cf3d6cf2c6cf1b6cf0a6cef96cee86ced76cec66ceb5,
        0x6cea46ce946ce836ce726ce626ce516ce416ce316ce206ce106ce006cdf06cdd,
        0xf6cdcf6cdbf6cdaf6cd9f6cd906cd806cd706cd606cd516cd416cd316cd226cd,
        0x126cd036ccf46cce46ccd56ccc66ccb76cca86cc996cc8a6cc7b6cc6c6cc5d6c,
        0xc4e6cc406cc316cc226cc146cc056cbf76cbe96cbda6cbcc6cbbe6cbaf6cba16,
        0xcb936cb856cb776cb696cb5b6cb4d6cb406cb326cb246cb176cb096cafb6caee,
        0x6cae16cad36cac66cab96caab6ca9e6ca916ca846ca776ca6a6ca5d6ca506ca4,
        0x36ca376ca2a6ca1d6ca116ca046c9f86c9eb6c9df6c9d26c9c66c9ba6c9ae6c9,
        0xa16c9956c9896c97d6c9716c9656c9596c94e6c9426c9366c92a6c91f6c9136c,
        0x9086c8fc6c8f16c8e66c8da6c8cf6c8c46c8b96c8ae6c8a36c8976c88d6c8826,
        0xc8776c86c6c8616c8576c84c6c8416c8376c82c6c8226c8176c80d6c8036c7f8,
        0x6c7ee6c7e46c7da6c7d06c7c66c7bc6c7b26c7a86c79e6c7956c78b6c7816c77,
        0x86c76e6c7656c75b6c7526c7486c73f6c7366c72d6c7236c71a6c7116c7086c6,
        0xff6c6f66c6ee6c6e56c6dc6c6d36c6cb6c6c26c6b96c6b16c6a96c6a06c6986c,
        0x68f6c6876c67f6c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6376c6306,
        0xc6286c6216c6196c6116c60a6c6036c5fb6c5f46c5ed6c5e66c5de6c5d76c5d0,
        0x6c5c96c5c26c5bc6c5b56c5ae6c5a76c5a06c59a6c5936c58d6c5866c5806c57,
        0x96c5736c56d6c5676c5606c55a6c5546c54e6c5486c5426c53d6c5376c5316c5,
        0x2b6c5266c5206c51b6c5156c5106c50a6c5056c5006c4fa6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4ce6c4c96c4c46c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4986c4946c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46f6c46b6c4686c4646c4616c45e6c45b6c4576c4546c4516c44,
        0xe6c44b6c4486c4466c4436c4406c43d6c43b6c4386c4366c4336c4316c42f6c4,
        0x2c6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41a6c4196c4176c4156c,
        0x4146c4126c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ffc75ff575feb75fde75fce75fbb75fa475f8a75f6d75f4d75f2a75f0,
        0x475edb75eaf75e8175e4f75e1b75de475daa75d6e75d3075cef75cab75c6575c,
        0x1d75bd375b8775b3875ae775a9575a41759eb7599375939758de758817582375,
        0x7c475763757007569d75638755d27556b755037549a75430753c575359752ed7,
        0x528075212751a375134750c47505474fe374f7274f0174e8f74e1d74daa74d37,
        0x74cc474c5174bdd74b6974af674a8274a0e7499a74926748b27483d747c97475,
        0x5746e17466e745fa74586745137449f7442c743b974346742d474261741ef741,
        0x7d7410b7409a7402973fb873f4773ed773e6773df773d8873d1873caa73c3b73,
        0xbcd73b5f73af273a8573a18739ab7393f738d473868737fd7379373729736bf7,
        0x3655735ec735837351b734b37344c733e57337e73317732b17324c731e673182,
        0x7311d730b97305572ff272f8f72f2d72ecb72e6972e0772da672d4672ce672c8,
        0x672c2672bc772b6972b0a72aad72a4f729f27299572939728dd7288172826727,
        0xcb7277072716726bc726637260a725b17255872500724a972451723fa723a472,
        0x34e722f8722a27224d721f8721a37214f720fb720a8720557200271faf71f5d7,
        0x1f0b71eb971e6871e1771dc771d7671d2671cd771c8771c3871bea71b9b71b4d,
        0x71aff71ab271a6571a18719cb7197f71933718e77189c7185171806717bb7177,
        0x171727716de716947164b71602715ba7157171529714e27149a714537140c713,
        0xc57137f71339712f3712ad7126871223711de711997115571111710cd7108971,
        0x0467100370fc070f7d70f3b70ef970eb770e7570e3470df270db170d7170d307,
        0x0cf070cb070c7070c3170bf170bb270b7370b3470af670ab870a7a70a3c709fe,
        0x709c170984709477090a708cd708917085570819707dd707a2707677072b706f,
        0x1706b67067b7064170607705cd705937055a70520704e7704ae704767043d704,
        0x05703cc703947035d70325702ed702b67027f7024870211701db701a57016e70,
        0x13870103700cd70097700627002d6fff86ffc36ff8e6ff5a6ff266fef26febe6,
        0xfe8a6fe566fe236fdef6fdbc6fd896fd566fd246fcf16fcbf6fc8d6fc5b6fc29,
        0x6fbf76fbc56fb946fb636fb326fb016fad06fa9f6fa6f6fa3e6fa0e6f9de6f9a,
        0xe6f97e6f94f6f91f6f8f06f8c16f8926f8636f8346f8066f7d76f7a96f77a6f7,
        0x4c6f71f6f6f16f6c36f6966f6686f63b6f60e6f5e16f5b46f5876f55b6f52e6f,
        0x5026f4d66f4aa6f47e6f4526f4276f3fb6f3d06f3a46f3796f34e6f3236f2f96,
        0xf2ce6f2a36f2796f24f6f2256f1fa6f1d16f1a76f17d6f1546f12a6f1016f0d8,
        0x6f0af6f0866f05d6f0346f00c6efe36efbb6ef926ef6a6ef426ef1a6eef36eec,
        0xb6eea36ee7c6ee546ee2d6ee066eddf6edb86ed916ed6b6ed446ed1e6ecf76ec,
        0xd16ecab6ec856ec5f6ec396ec136ebee6ebc86eba36eb7e6eb586eb336eb0e6e,
        0xae96eac56eaa06ea7b6ea576ea326ea0e6e9ea6e9c66e9a26e97e6e95a6e9366,
        0xe9136e8ef6e8cc6e8a96e8856e8626e83f6e81c6e7fa6e7d76e7b46e7926e76f,
        0x6e74d6e72b6e7096e6e66e6c56e6a36e6816e65f6e63e6e61c6e5fb6e5d96e5b,
        0x86e5976e5766e5556e5346e5136e4f26e4d26e4b16e4916e4716e4506e4306e4,
        0x106e3f06e3d06e3b06e3906e3716e3516e3326e3126e2f36e2d46e2b56e2966e,
        0x2776e2586e2396e21a6e1fb6e1dd6e1be6e1a06e1826e1636e1456e1276e1096,
        0xe0eb6e0cd6e0b06e0926e0746e0576e0396e01c6dfff6dfe16dfc46dfa76df8a,
        0x6df6d6df506df346df176defa6dede6dec16dea56de896de6d6de506de346de1,
        0x86ddfd6dde16ddc56dda96dd8e6dd726dd576dd3b6dd206dd056dce96dcce6dc,
        0xb36dc986dc7e6dc636dc486dc2d6dc136dbf86dbde6dbc36dba96db8f6db756d,
        0xb5b6db406db276db0d6daf36dad96dabf6daa66da8c6da736da596da406da276,
        0xda0e6d9f46d9db6d9c26d9a96d9916d9786d95f6d9466d92e6d9156d8fd6d8e4,
        0x6d8cc6d8b46d89c6d8846d86b6d8536d83c6d8246d80c6d7f46d7dc6d7c56d7a,
        0xd6d7966d77e6d7676d7506d7396d7216d70a6d6f36d6dc6d6c56d6af6d6986d6,
        0x816d66a6d6546d63d6d6276d6116d5fa6d5e46d5ce6d5b86d5a16d58b6d5766d,
        0x5606d54a6d5346d51e6d5096d4f36d4dd6d4c86d4b36d49d6d4886d4736d45e6,
        0xd4486d4336d41e6d4096d3f56d3e06d3cb6d3b66d3a26d38d6d3796d3646d350,
        0x6d33b6d3276d3136d2ff6d2eb6d2d76d2c36d2af6d29b6d2876d2736d2606d24,
        0xc6d2386d2256d2116d1fe6d1eb6d1d76d1c46d1b16d19e6d18b6d1786d1656d1,
        0x526d13f6d12c6d1196d1076d0f46d0e26d0cf6d0bd6d0aa6d0986d0866d0736d,
        0x0616d04f6d03d6d02b6d0196d0076cff56cfe46cfd26cfc06cfaf6cf9d6cf8c6,
        0xcf7a6cf696cf576cf466cf356cf246cf126cf016cef06cedf6cecf6cebe6cead,
        0x6ce9c6ce8b6ce7b6ce6a6ce5a6ce496ce396ce286ce186ce086cdf86cde76cdd,
        0x76cdc76cdb76cda76cd976cd886cd786cd686cd586cd496cd396cd2a6cd1a6cd,
        0x0b6ccfb6ccec6ccdd6ccce6ccbe6ccaf6cca06cc916cc826cc736cc656cc566c,
        0xc476cc386cc2a6cc1b6cc0d6cbfe6cbf06cbe16cbd36cbc56cbb66cba86cb9a6,
        0xcb8c6cb7e6cb706cb626cb546cb476cb396cb2b6cb1d6cb106cb026caf56cae7,
        0x6cada6cacd6cabf6cab26caa56ca986ca8b6ca7d6ca706ca646ca576ca4a6ca3,
        0xd6ca306ca246ca176ca0a6c9fe6c9f16c9e56c9d86c9cc6c9c06c9b46c9a76c9,
        0x9b6c98f6c9836c9776c96b6c95f6c9546c9486c93c6c9306c9256c9196c90e6c,
        0x9026c8f76c8eb6c8e06c8d56c8c96c8be6c8b36c8a86c89d6c8926c8876c87c6,
        0xc8716c8676c85c6c8516c8476c83c6c8316c8276c81d6c8126c8086c7fe6c7f3,
        0x6c7e96c7df6c7d56c7cb6c7c16c7b76c7ad6c7a36c7996c7906c7866c77c6c77,
        0x36c7696c7606c7566c74d6c7446c73a6c7316c7286c71f6c7166c70d6c7046c6,
        0xfb6c6f26c6e96c6e06c6d86c6cf6c6c66c6be6c6b56c6ad6c6a46c69c6c6946c,
        0x68b6c6836c67b6c6736c66b6c6636c65b6c6536c64b6c6436c63b6c6346c62c6,
        0xc6246c61d6c6156c60e6c6066c5ff6c5f86c5f06c5e96c5e26c5db6c5d46c5cd,
        0x6c5c66c5bf6c5b86c5b16c5ab6c5a46c59d6c5976c5906c58a6c5836c57d6c57,
        0x66c5706c56a6c5646c55d6c5576c5516c54b6c5456c53f6c53a6c5346c52e6c5,
        0x286c5236c51d6c5186c5126c50d6c5076c5026c4fd6c4f86c4f36c4ed6c4e86c,
        0x4e36c4de6c4da6c4d56c4d06c4cb6c4c66c4c26c4bd6c4b96c4b46c4b06c4ab6,
        0xc4a76c4a36c49f6c49b6c4966c4926c48e6c48a6c4876c4836c47f6c47b6c478,
        0x6c4746c4706c46d6c4696c4666c4636c45f6c45c6c4596c4566c4536c4506c44,
        0xd6c44a6c4476c4446c4416c43f6c43c6c43a6c4376c4356c4326c4306c42d6c4,
        0x2b6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 184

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
        checkHeight grid (reachTick 145 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 145 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 145 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 145 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 184 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 184 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P184
