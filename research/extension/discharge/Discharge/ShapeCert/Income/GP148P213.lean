import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3d37d34c7d2717d1497cfdc7ce3a7cc617ca657c84b7c61b7c3da7c19,
        0x37bf467bcf77baaa7b8637b6227b3eb7b1bb7af957ad797ab6a7a9637a7677a5,
        0x767a3907a1b479fe279e1979c5b79aa6798fb79757795be7942b792a27912078,
        0xfa578e3278cc678b6178a02788aa787587860c784c6783867824a7811577fe47,
        0x7eb877d9177c6f77b5177a38779237781277705775fc774f7773f6772f8771fe,
        0x771077701376f2376e3676d4c76c6576b8176aa0769c1768e67680c767367666,
        0x276590764c2763f57632a762627619d760d97601775f5875e9a75ddf75d2575c,
        0x6e75bb875b0475a52759a2758f3758467579b756f175649755a3754fe7545b75,
        0x3b97531875279751dc7513f750a57500b74f7374edc74e4674db274d1f74c8d7,
        0x4bfc74b6d74ade74a51749c57493a748b0748277479f74719746937460e7458a,
        0x7450874486744057438574306742887420b7418f74113740997401f73fa673f2,
        0xe73eb773e4073dcb73d5673ce273c6e73bfc73b8a73b1973aa973a39739ca739,
        0x5c738ee7388273815737aa7373f736d57366b736027359a73533734cc7346573,
        0x3ff7339a73335732d17326e7320b731a973147730e6730857302572fc572f667,
        0x2f0872ea972e4c72def72d9272d3672cdb72c8072c2572bcb72b7172b1872ac0,
        0x72a6772a0f729b8729617290b728b57285f7280a727b5727617270d726ba7266,
        0x772614725c2725707251e724cd7247d7242c723dc7238d7233e722ef722a0722,
        0x5272205721b77216a7211e720d1720867203a71fef71fa471f5971f0f71ec571,
        0xe7b71e3271de971da171d5871d1071cc971c8171c3a71bf371bad71b6771b217,
        0x1adb71a9671a5171a0c719c87198471940718fd718b97187671834717f1717af,
        0x7176d7172b716ea716a97166871627715e7715a77156771528714e8714a97146,
        0xa7142c713ed713af7137171334712f6712b97127c7124071203711c77118b711,
        0x4f71114710d87109d710627102870fed70fb370f7970f3f70f0670ecc70e9370,
        0xe5a70e2270de970db170d7970d4170d0970cd170c9a70c6370c2c70bf570bbf7,
        0x0b8870b5270b1c70ae670ab170a7b70a4670a11709dc709a8709737093f7090b,
        0x708d7708a37086f7083c70809707d6707a3707707073d7070b706d9706a77067,
        0x57064370612705e0705af7057e7054d7051c704ec704bb7048b7045b7042b703,
        0xfb703cc7039c7036d7033e7030f702e0702b1702837025470226701f8701ca70,
        0x19c7016e7014170114700e6700b97008c7005f70033700066ffda6ffae6ff826,
        0xff566ff2a6fefe6fed26fea76fe7c6fe516fe266fdfb6fdd06fda56fd7b6fd50,
        0x6fd266fcfc6fcd26fca86fc7e6fc556fc2b6fc026fbd96fbb06fb876fb5e6fb3,
        0x56fb0c6fae46fabc6fa936fa6b6fa436fa1b6f9f46f9cc6f9a46f97d6f9566f9,
        0x2f6f9076f8e06f8ba6f8936f86c6f8466f81f6f7f96f7d36f7ad6f7876f7616f,
        0x73c6f7166f6f06f6cb6f6a66f6816f65c6f6376f6126f5ed6f5c86f5a46f57f6,
        0xf55b6f5376f5136f4ef6f4cb6f4a76f4836f4606f43c6f4196f3f66f3d26f3af,
        0x6f38c6f3696f3476f3246f3016f2df6f2bd6f29a6f2786f2566f2346f2126f1f,
        0x06f1ce6f1ad6f18b6f16a6f1496f1276f1066f0e56f0c46f0a36f0826f0626f0,
        0x416f0216f0006efe06efc06ef9f6ef7f6ef5f6ef406ef206ef006eee06eec16e,
        0xea26ee826ee636ee446ee256ee066ede76edc86eda96ed8a6ed6c6ed4d6ed2f6,
        0xed116ecf26ecd46ecb66ec986ec7a6ec5c6ec3f6ec216ec036ebe66ebc96ebab,
        0x6eb8e6eb716eb546eb376eb1a6eafd6eae06eac36eaa76ea8a6ea6e6ea516ea3,
        0x56ea196e9fd6e9e16e9c56e9a96e98d6e9716e9566e93a6e91e6e9036e8e86e8,
        0xcc6e8b16e8966e87b6e8606e8456e82a6e80f6e7f56e7da6e7bf6e7a56e78a6e,
        0x7706e7566e73c6e7216e7076e6ed6e6d46e6ba6e6a06e6866e66d6e6536e63a6,
        0xe6206e6076e5ee6e5d46e5bb6e5a26e5896e5706e5576e53f6e5266e50d6e4f5,
        0x6e4dc6e4c46e4ab6e4936e47b6e4636e44b6e4326e41b6e4036e3eb6e3d36e3b,
        0xb6e3a46e38c6e3756e35d6e3466e32e6e3176e3006e2e96e2d26e2bb6e2a46e2,
        0x8d6e2766e2606e2496e2326e21c6e2056e1ef6e1d96e1c26e1ac6e1966e1806e,
        0x16a6e1546e13e6e1286e1126e0fd6e0e76e0d16e0bc6e0a76e0916e07c6e0666,
        0xe0516e03c6e0276e0126dffd6dfe86dfd36dfbe6dfaa6df956df806df6c6df57,
        0x6df436df2f6df1a6df066def26dede6deca6deb66dea26de8e6de7a6de666de5,
        0x26de3f6de2b6de186de046ddf16dddd6ddca6ddb76dda46dd906dd7d6dd6a6dd,
        0x576dd456dd326dd1f6dd0c6dcf96dce76dcd46dcc26dcaf6dc9d6dc8b6dc786d,
        0xc666dc546dc426dc306dc1e6dc0c6dbfa6dbe86dbd66dbc56dbb36dba16db906,
        0xdb7e6db6d6db5b6db4a6db396db286db166db056daf46dae36dad26dac16dab1,
        0x6daa06da8f6da7e6da6e6da5d6da4d6da3c6da2c6da1b6da0b6d9fb6d9eb6d9d,
        0xb6d9ca6d9ba6d9aa6d99b6d98b6d97b6d96b6d95b6d94c6d93c6d92d6d91d6d9,
        0x0e6d8fe6d8ef6d8e06d8d06d8c16d8b26d8a36d8946d8856d8766d8676d8586d,
        0x84a6d83b6d82c6d81e6d80f6d8016d7f26d7e46d7d56d7c76d7b96d7ab6d79d6,
        0xd78e6d7806d7726d7656d7576d7496d73b6d72d6d7206d7126d7046d6f76d6ea,
        0x6d6dc6d6cf6d6c16d6b46d6a76d69a6d68d6d6806d6736d6666d6596d64c6d63,
        0xf6d6326d6266d6196d60c6d6006d5f36d5e76d5db6d5ce6d5c26d5b66d5a96d5,
        0x9d6d5916d5856d5796d56d6d5616d5566d54a6d53e6d5326d5276d51b6d5106d,
        0x5046d4f96d4ed6d4e26d4d76d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4696d45e6d4536d4486d43e6d4336d4296d41e6d4146d40a6d3ff6d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39b6d3926d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2da6d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2956d,
        0x28d6d2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23d6d2356d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1fa6d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16c6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d1196d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d26d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3e97d38f7d2de7d1dc7d0907cf087cd4a7cb5f7c9547c72e7c4f57c2b17c06,
        0x77be197bbcb7b9817b73d7b5027b2ce7b0a37ae837ac6d7aa627a8617a66b7a4,
        0x7f7a29e7a0c879efa79d3779b7d799ce7982679688794f279364791df7906078,
        0xeea78d7a78c1278ab07895478800786b17856778424782e6781ae7807b77f4c7,
        0x7e2377cff77bdf77ac3779ac778997778a776807757977476773767727a77181,
        0x7708c76f9a76eac76dc076cd876bf276b0f76a307695376878767a0766cb765f,
        0x9765287645b7638f762c6761ff7613a7607875fb775ef975e3c75d8275cc975c,
        0x1275b5e75aab759f97594a7589c757f0757467569d755f675550754ac7540975,
        0x368752c87522a7518d750f27505774fbf74f2774e9174dfc74d6874cd674c447,
        0x4bb474b2574a9874a0b7497f748f57486b747e37475c746d674650745cc74549,
        0x744c774445743c574345742c774249741cd74151740d67405c73fe273f6a73ef,
        0x273e7b73e0573d9073d1c73ca873c3573bc373b5173ae173a7173a0173993739,
        0x25738b87384b737e0737747370a736a073637735ce73566734ff734987343273,
        0x3cd7336873303732a07323c731da7317873116730b57305572ff572f9572f377,
        0x2ed872e7b72e1d72dc072d6472d0872cad72c5272bf872b9e72b4572aec72a93,
        0x72a3b729e47298d72936728e07288a72835727e07278b72737726e3726907263,
        0xd725eb7259972547724f6724a57245472404723b57236572316722c872279722,
        0x2b721de7219172144720f8720ab720607201471fc971f7e71f3471eea71ea071,
        0xe5771e0e71dc571d7c71d3471cec71ca571c5e71c1771bd071b8a71b4471afe7,
        0x1ab971a7471a2f719ea719a6719627191e718db718987185571812717d07178e,
        0x7174c7170b716c9716887164871607715c7715877154771508714c97148a7144,
        0xb7140d713ce713907135371315712d87129b7125e71221711e5711a97116d711,
        0x31710f6710bb71080710457100b70fd070f9670f5c70f2370ee970eb070e7770,
        0xe3e70e0570dcd70d9570d5d70d2570ced70cb670c7e70c4770c1170bda70ba37,
        0x0b6d70b3770b0170acc70a9670a6170a2c709f7709c27098d7095970925708f1,
        0x708bd708897085670822707ef707bc707897075770724706f2706c07068e7065,
        0xc7062a705f9705c870597705667053570504704d4704a3704737044370413703,
        0xe4703b4703857035570326702f7702c97029a7026b7023d7020f701e1701b370,
        0x185701587012a700fd700d0700a370076700497001d6fff06ffc46ff986ff6c6,
        0xff406ff146fee86febd6fe916fe666fe3b6fe106fde56fdbb6fd906fd656fd3b,
        0x6fd116fce76fcbd6fc936fc6a6fc406fc176fbed6fbc46fb9b6fb726fb496fb2,
        0x16faf86fad06faa76fa7f6fa576fa2f6fa076f9e06f9b86f9916f9696f9426f9,
        0x1b6f8f46f8cd6f8a66f8806f8596f8336f80c6f7e66f7c06f79a6f7746f74e6f,
        0x7296f7036f6de6f6b86f6936f66e6f6496f6246f5ff6f5db6f5b66f5926f56d6,
        0xf5496f5256f5016f4dd6f4b96f4956f4726f44e6f42b6f4076f3e46f3c16f39e,
        0x6f37b6f3586f3356f3136f2f06f2ce6f2ab6f2896f2676f2456f2236f2016f1d,
        0xf6f1be6f19c6f17b6f1596f1386f1176f0f66f0d56f0b46f0936f0726f0516f0,
        0x316f0106eff06efd06efb06ef8f6ef6f6ef506ef306ef106eef06eed16eeb16e,
        0xe926ee736ee536ee346ee156edf66edd76edb86ed9a6ed7b6ed5d6ed3e6ed206,
        0xed026ece36ecc56eca76ec896ec6b6ec4e6ec306ec126ebf56ebd76ebba6eb9d,
        0x6eb7f6eb626eb456eb286eb0b6eaef6ead26eab56ea996ea7c6ea606ea436ea2,
        0x76ea0b6e9ef6e9d36e9b76e99b6e97f6e9636e9486e92c6e9116e8f56e8da6e8,
        0xbf6e8a36e8886e86d6e8526e8376e81d6e8026e7e76e7cd6e7b26e7986e77d6e,
        0x7636e7496e72f6e7146e6fa6e6e16e6c76e6ad6e6936e6796e6606e6466e62d6,
        0xe6146e5fa6e5e16e5c86e5af6e5966e57d6e5646e54b6e5326e51a6e5016e4e8,
        0x6e4d06e4b86e49f6e4876e46f6e4576e43f6e4276e40f6e3f76e3df6e3c76e3a,
        0xf6e3986e3806e3696e3516e33a6e3236e30c6e2f56e2dd6e2c66e2af6e2996e2,
        0x826e26b6e2546e23e6e2276e2116e1fa6e1e46e1ce6e1b76e1a16e18b6e1756e,
        0x15f6e1496e1336e11d6e1086e0f26e0dc6e0c76e0b16e09c6e0866e0716e05c6,
        0xe0476e0326e01c6e0076dff36dfde6dfc96dfb46df9f6df8b6df766df626df4d,
        0x6df396df246df106defc6dee86ded46dec06deac6de986de846de706de5c6de4,
        0x96de356de216de0e6ddfa6dde76ddd46ddc06ddad6dd9a6dd876dd746dd616dd,
        0x4e6dd3b6dd286dd156dd036dcf06dcde6dccb6dcb96dca66dc946dc816dc6f6d,
        0xc5d6dc4b6dc396dc276dc156dc036dbf16dbdf6dbcd6dbbc6dbaa6db996db876,
        0xdb766db646db536db416db306db1f6db0e6dafd6daec6dadb6daca6dab96daa8,
        0x6da976da876da766da656da556da446da346da246da136da036d9f36d9e36d9d,
        0x36d9c26d9b26d9a26d9936d9836d9736d9636d9546d9446d9346d9256d9156d9,
        0x066d8f76d8e76d8d86d8c96d8ba6d8ab6d89b6d88c6d87e6d86f6d8606d8516d,
        0x8426d8346d8256d8166d8086d7f96d7eb6d7dd6d7ce6d7c06d7b26d7a46d7966,
        0xd7876d7796d76c6d75e6d7506d7426d7346d7276d7196d70b6d6fe6d6f06d6e3,
        0x6d6d56d6c86d6bb6d6ae6d6a06d6936d6866d6796d66c6d65f6d6526d6466d63,
        0x96d62c6d61f6d6136d6066d5fa6d5ed6d5e16d5d46d5c86d5bc6d5b06d5a36d5,
        0x976d58b6d57f6d5736d5676d55b6d5506d5446d5386d52c6d5216d5156d50a6d,
        0x4fe6d4f36d4e86d4dc6d4d16d4c66d4bb6d4b06d4a46d4996d48e6d4846d4796,
        0xd46e6d4636d4586d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3976d38d6d3836d37a6d37,
        0x06d3666d35d6d3546d34a6d3416d3386d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e76d2de6d2d56d2cd6d2c46d2bb6d2b36d2aa6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2056d1fd6d1f66d1ef6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b76d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1396d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1076d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0746d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 213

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
        checkHeight grid (reachTick 148 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 213 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 213 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 213 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 213 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 213 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 213 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 213 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P213
