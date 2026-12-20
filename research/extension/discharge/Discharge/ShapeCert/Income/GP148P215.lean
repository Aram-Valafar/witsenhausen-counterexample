import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbc57db167d9fb7d8807d6b37d4aa7d2647cffe7cd7b7cae67c8477c5a,
        0x97c30b7c0737bde27bb5e7b8e57b67b7b41d7b1cd7af8b7ad597ab337a9197a7,
        0x0e7a5107a31d7a13779f5b79d8b79bc679a0c7985b796b57951679382791f679,
        0x07178ef678d8178c1378aad7894f787f6786a47855878412782d178197780617,
        0x7f3177e0677ce077bbe77aa277989778757776577659775517744d7734d77250,
        0x771577706176f6f76e8076d9476cab76bc576ae276a02769247684a767727669,
        0xc765c9764f97642b7636076296761cf7610b7604875f8775ec975e0c75d5275c,
        0x9975be375b2e75a7b759ca7591a7586d757c1757167566e755c6755217547d75,
        0x3da753397529a751fc7515f750c37502974f9174ef974e6374dce74d3b74ca87,
        0x4c1774b8774af974a6b749de74953748c97483f747b774730746aa74625745a1,
        0x7451e7449c7441a7439a7431b7429d7421f741a374127740ac7403273fb973f4,
        0x173ec973e5273ddd73d6773cf373c8073c0d73b9b73b2a73ab973a49739da739,
        0x6c738fe7389173825737b97374e736e37367a73611735a873540734d97347373,
        0x40d733a773343732de7327b73218731b573153730f2730917303172fd172f727,
        0x2f1372eb572e5772dfa72d9d72d4172ce672c8a72c3072bd672b7c72b2372aca,
        0x72a7172a1a729c27296b72915728be7286972814727bf7276a72716726c37267,
        0x07261d725cb7257972527724d67248572435723e57239572346722f7722a9722,
        0x5a7220d721bf7217272125720d97208d7204171ff671fab71f6071f1671ecc71,
        0xe8271e3971df071da771d5f71d1771ccf71c8871c4171bfa71bb371b6d71b277,
        0x1ae271a9c71a5771a13719ce7198a7194671903718bf7187c71839717f7717b5,
        0x7177371731716f0716ae7166e7162d715ed715ac7156d7152d714ee714ae7147,
        0x071431713f3713b47137771339712fb712be712817124571208711cc71190711,
        0x5471118710dd710a2710677102c70ff270fb870f7e70f4470f0a70ed170e9870,
        0xe5f70e2670ded70db570d7d70d4570d0d70cd570c9e70c6770c3070bf970bc37,
        0x0b8c70b5670b2070aea70ab570a7f70a4a70a15709e0709ab70977709427090e,
        0x708da708a7708737083f7080c707d9707a670773707417070e706dc706aa7067,
        0x87064770615705e4705b2705817055070520704ef704bf7048e7045e7042e703,
        0xfe703cf7039f703707034170312702e3702b4702867025770229701fb701cd70,
        0x19f701717014470116700e9700bc7008f7006270035700096ffdc6ffb06ff846,
        0xff586ff2c6ff016fed56feaa6fe7e6fe536fe286fdfd6fdd26fda86fd7d6fd53,
        0x6fd286fcfe6fcd46fcaa6fc816fc576fc2e6fc046fbdb6fbb26fb896fb606fb3,
        0x76fb0f6fae66fabe6fa966fa6d6fa456fa1d6f9f66f9ce6f9a66f97f6f9586f9,
        0x316f9096f8e36f8bc6f8956f86e6f8486f8216f7fb6f7d56f7af6f7896f7636f,
        0x73d6f7186f6f26f6cd6f6a86f6826f65d6f6386f6146f5ef6f5ca6f5a66f5816,
        0xf55d6f5396f5156f4f16f4cd6f4a96f4856f4616f43e6f41b6f3f76f3d46f3b1,
        0x6f38e6f36b6f3486f3266f3036f2e16f2be6f29c6f27a6f2576f2356f2146f1f,
        0x26f1d06f1ae6f18d6f16b6f14a6f1296f1086f0e76f0c66f0a56f0846f0636f0,
        0x436f0226f0026efe16efc16efa16ef816ef616ef416ef216ef016eee26eec26e,
        0xea36ee836ee646ee456ee266ee076ede86edc96edaa6ed8c6ed6d6ed4f6ed306,
        0xed126ecf46ecd56ecb76ec996ec7b6ec5e6ec406ec226ec056ebe76ebca6ebac,
        0x6eb8f6eb726eb556eb386eb1b6eafe6eae16eac56eaa86ea8b6ea6f6ea536ea3,
        0x66ea1a6e9fe6e9e26e9c66e9aa6e98e6e9726e9576e93b6e91f6e9046e8e96e8,
        0xcd6e8b26e8976e87c6e8616e8466e82b6e8106e7f56e7db6e7c06e7a66e78b6e,
        0x7716e7576e73d6e7226e7086e6ee6e6d46e6bb6e6a16e6876e66d6e6546e63a6,
        0xe6216e6086e5ee6e5d56e5bc6e5a36e58a6e5716e5586e53f6e5276e50e6e4f5,
        0x6e4dd6e4c56e4ac6e4946e47c6e4636e44b6e4336e41b6e4036e3ec6e3d46e3b,
        0xc6e3a46e38d6e3756e35e6e3466e32f6e3186e3016e2ea6e2d36e2bc6e2a56e2,
        0x8e6e2776e2606e24a6e2336e21d6e2066e1f06e1d96e1c36e1ad6e1976e1816e,
        0x16b6e1556e13f6e1296e1136e0fd6e0e86e0d26e0bd6e0a76e0926e07c6e0676,
        0xe0526e03d6e0286e0136dffe6dfe96dfd46dfbf6dfaa6df966df816df6c6df58,
        0x6df446df2f6df1b6df076def26dede6deca6deb66dea26de8e6de7a6de676de5,
        0x36de3f6de2c6de186de056ddf16ddde6ddcb6ddb76dda46dd916dd7e6dd6b6dd,
        0x586dd456dd326dd1f6dd0d6dcfa6dce76dcd56dcc26dcb06dc9d6dc8b6dc796d,
        0xc666dc546dc426dc306dc1e6dc0c6dbfa6dbe86dbd76dbc56dbb36dba26db906,
        0xdb7f6db6d6db5c6db4a6db396db286db176db066daf56dae46dad36dac26dab1,
        0x6daa06da8f6da7f6da6e6da5d6da4d6da3d6da2c6da1c6da0b6d9fb6d9eb6d9d,
        0xb6d9cb6d9bb6d9ab6d99b6d98b6d97b6d96b6d95c6d94c6d93c6d92d6d91d6d9,
        0x0e6d8ff6d8ef6d8e06d8d16d8c16d8b26d8a36d8946d8856d8766d8676d8596d,
        0x84a6d83b6d82d6d81e6d80f6d8016d7f26d7e46d7d66d7c76d7b96d7ab6d79d6,
        0xd78f6d7816d7736d7656d7576d7496d73b6d72e6d7206d7126d7056d6f76d6ea,
        0x6d6dc6d6cf6d6c26d6b46d6a76d69a6d68d6d6806d6736d6666d6596d64c6d63,
        0xf6d6336d6266d6196d60d6d6006d5f46d5e76d5db6d5ce6d5c26d5b66d5aa6d5,
        0x9d6d5916d5856d5796d56d6d5626d5566d54a6d53e6d5326d5276d51b6d5106d,
        0x5046d4f96d4ed6d4e26d4d76d4cc6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4696d45e6d4536d4496d43e6d4336d4296d41f6d4146d40a6d4006d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39b6d3926d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2da6d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2966d,
        0x28d6d2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23d6d2366d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1fa6d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17f6d17,
        0x86d1726d16c6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d1196d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d26d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0096d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dbe27db6d7da877d93b7d7967d5aa7d3817d12b7ceb67cc297c98f7c6f17c45,
        0x37c1b87bf237bc997ba1b7b7aa7b5467b2f07b0a77ae6d7ac417aa227a80f7a6,
        0x0b7a4127a2267a04579e7079ca679ae67993179785795e37944a792b97913178,
        0xfb178e3978cc878b5e789fc788a17874b785fc784b37837078233780fb77fc87,
        0x7e9a77d7277c4e77b2f77a14778fe777ec776de775d4774ce773cc772ce771d3,
        0x770db76fe776ef676e0976d1e76c3776b5376a7176992768b6767dd767067663,
        0x27656176492763c5762fa762327616c760a975fe775f2875e6a75daf75cf575c,
        0x3e75b8875ad475a2275972758c3758167576b756c27561a75573754cf7542b75,
        0x389752e97524a751ad751117507674fdd74f4574eae74e1974d8474cf174c607,
        0x4bcf74b4074ab174a24749987490e74884747fb74773746ed74667745e37455f,
        0x744dc7445b743da7435a742dc7425e741e174164740e97406f73ff573f7d73f0,
        0x573e8e73e1773da273d2d73cb973c4673bd473b6273af173a8173a11739a3739,
        0x35738c77385b737ef7378373718736ae73645735dc735747350d734a67344073,
        0x3da7337573310732ac73249731e67318473122730c1730617300172fa172f427,
        0x2ee472e8672e2972dcc72d6f72d1372cb872c5d72c0372ba972b4f72af672a9d,
        0x72a45729ee7299672940728e9728947283e727e97279472740726ec726997264,
        0x6725f4725a172550724fe724ad7245d7240d723bd7236d7231e722d072281722,
        0x33721e6721997214c720ff720b3720677201c71fd171f8671f3b71ef171ea771,
        0xe5e71e1571dcc71d8371d3b71cf371cac71c6471c1d71bd771b9071b4a71b047,
        0x1abf71a7a71a35719f0719ac7196871924718e17189e7185b71818717d671794,
        0x7175271710716cf7168e7164d7160d715cc7158c7154d7150d714ce7148f7145,
        0x071412713d371395713587131a712dd712a07126371226711ea711ae71172711,
        0x36710fb710bf710847104a7100f70fd570f9b70f6170f2770eed70eb470e7b70,
        0xe4270e0970dd170d9970d6170d2970cf170cba70c8270c4b70c1570bde70ba77,
        0x0b7170b3b70b0570acf70a9a70a6570a2f709fa709c6709917095d70928708f4,
        0x708c07088d7085970826707f3707c07078d7075a70728706f5706c3706917065,
        0xf7062e705fc705cb7059a705697053870507704d7704a6704767044670416703,
        0xe7703b7703887035870329702fa702cb7029d7026e7024070212701e4701b670,
        0x1887015a7012d70100700d2700a5700797004c7001f6fff36ffc66ff9a6ff6e6,
        0xff426ff166feeb6febf6fe946fe696fe3d6fe126fde86fdbd6fd926fd686fd3e,
        0x6fd136fce96fcbf6fc966fc6c6fc426fc196fbf06fbc66fb9d6fb746fb4c6fb2,
        0x36fafa6fad26faaa6fa816fa596fa316fa0a6f9e26f9ba6f9936f96b6f9446f9,
        0x1d6f8f66f8cf6f8a86f8826f85b6f8356f80e6f7e86f7c26f79c6f7766f7506f,
        0x72b6f7056f6e06f6ba6f6956f6706f64b6f6266f6016f5dc6f5b86f5936f56f6,
        0xf54b6f5276f5036f4df6f4bb6f4976f4736f4506f42c6f4096f3e66f3c36f39f,
        0x6f37d6f35a6f3376f3146f2f26f2cf6f2ad6f28b6f2696f2466f2246f2036f1e,
        0x16f1bf6f19e6f17c6f15b6f1396f1186f0f76f0d66f0b56f0946f0736f0536f0,
        0x326f0126eff16efd16efb16ef916ef716ef516ef316ef116eef26eed26eeb36e,
        0xe936ee746ee556ee356ee166edf76edd96edba6ed9b6ed7c6ed5e6ed3f6ed216,
        0xed036ece56ecc66eca86ec8a6ec6d6ec4f6ec316ec136ebf66ebd86ebbb6eb9e,
        0x6eb816eb636eb466eb296eb0c6eaf06ead36eab66ea9a6ea7d6ea616ea446ea2,
        0x86ea0c6e9f06e9d46e9b86e99c6e9806e9646e9496e92d6e9126e8f66e8db6e8,
        0xc06e8a46e8896e86e6e8536e8386e81e6e8036e7e86e7ce6e7b36e7996e77e6e,
        0x7646e74a6e72f6e7156e6fb6e6e16e6c86e6ae6e6946e67a6e6616e6476e62e6,
        0xe6146e5fb6e5e26e5c96e5b06e5966e57e6e5656e54c6e5336e51a6e5026e4e9,
        0x6e4d16e4b86e4a06e4886e46f6e4576e43f6e4276e40f6e3f76e3e06e3c86e3b,
        0x06e3996e3816e36a6e3526e33b6e3246e30c6e2f56e2de6e2c76e2b06e2996e2,
        0x826e26c6e2556e23e6e2286e2116e1fb6e1e46e1ce6e1b86e1a26e18c6e1766e,
        0x1606e14a6e1346e11e6e1086e0f26e0dd6e0c76e0b26e09c6e0876e0726e05c6,
        0xe0476e0326e01d6e0086dff36dfde6dfc96dfb56dfa06df8b6df776df626df4e,
        0x6df396df256df116defc6dee86ded46dec06deac6de986de846de716de5d6de4,
        0x96de356de226de0e6ddfb6dde86ddd46ddc16ddae6dd9b6dd876dd746dd616dd,
        0x4e6dd3c6dd296dd166dd036dcf16dcde6dccb6dcb96dca76dc946dc826dc706d,
        0xc5d6dc4b6dc396dc276dc156dc036dbf16dbe06dbce6dbbc6dbaa6db996db876,
        0xdb766db646db536db426db316db1f6db0e6dafd6daec6dadb6daca6dab96daa8,
        0x6da986da876da766da666da556da456da346da246da146da036d9f36d9e36d9d,
        0x36d9c36d9b36d9a36d9936d9836d9736d9646d9546d9446d9356d9256d9166d9,
        0x066d8f76d8e86d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8606d8516d,
        0x8436d8346d8256d8176d8086d7fa6d7eb6d7dd6d7cf6d7c06d7b26d7a46d7966,
        0xd7886d77a6d76c6d75e6d7506d7426d7346d7276d7196d70c6d6fe6d6f06d6e3,
        0x6d6d66d6c86d6bb6d6ae6d6a16d6936d6866d6796d66c6d65f6d6536d6466d63,
        0x96d62c6d6206d6136d6066d5fa6d5ed6d5e16d5d56d5c86d5bc6d5b06d5a46d5,
        0x976d58b6d57f6d5736d5676d55c6d5506d5446d5386d52d6d5216d5156d50a6d,
        0x4fe6d4f36d4e86d4dc6d4d16d4c66d4bb6d4b06d4a56d49a6d48f6d4846d4796,
        0xd46e6d4636d4596d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3976d38d6d3836d37a6d37,
        0x06d3676d35d6d3546d34a6d3416d3386d32f6d3256d31c6d3136d30a6d3016d2,
        0xf86d2f06d2e76d2de6d2d56d2cd6d2c46d2bb6d2b36d2aa6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2056d1fd6d1f66d1ef6d1e86d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b76d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1396d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1076d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07f6d07b6d077,
        0x6d0746d0706d06c6d0696d0666d0626d05f6d05c6d0596d0566d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 215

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
        checkHeight grid (reachTick 148 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 215 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 215 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 215 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 215 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 215 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 215 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 215 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 215 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 215 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 215 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P215
