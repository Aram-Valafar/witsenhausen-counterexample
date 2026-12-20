import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P216

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dfbc7def57ddb37dc077da027d7be7d53c7d29c7cfe17cd187ca497c77,
        0xf7c4ba7c1fe7bf4c7bcab7ba187b7977b5247b2c07b06e7ae2c7abf87a9d17a7,
        0xba7a5b17a3b57a1c679fe279e0b79c3f79a7f798c87971c79578793df7924e79,
        0x0c678f4678dce78c5d78af47899378837786e2785947844c78309781cd780957,
        0x7f6377e3677d0f77beb77acd779b37789e7778d7767f77577774717737077272,
        0x771787708176f8e76e9e76db176cc776be176afd76a1c7693e768637678a766b,
        0x4765e1765107644276375762ac761e47611f7605c75f9b75edc75e1f75d6475c,
        0xab75bf475b3f75a8c759da7592a7587c757d0757257567d755d57552f7548b75,
        0x3e875347752a7752097516c750d07503674f9d74f0574e6f74dda74d4674cb47,
        0x4c2274b9274b0374a75749e97495d748d374849747c17473a746b37462e745aa,
        0x74527744a574423743a374323742a574227741ab7412f740b47403a73fc173f4,
        0x873ed173e5a73de473d6f73cfa73c8773c1473ba273b3073ac073a50739e1739,
        0x7273904738977382b737bf73754736e97368073617735ae73546734df7347873,
        0x412733ad73348732e4732807321d731ba73158730f7730967303672fd672f777,
        0x2f1872eba72e5c72dff72da272d4672cea72c8f72c3472bda72b8072b2772ace,
        0x72a7672a1e729c67296f72919728c27286d72817727c37276e7271a726c67267,
        0x372621725ce7257c7252b724d97248972438723e87239872349722fa722ac722,
        0x5e72210721c27217572129720dc720907204471ff971fae71f6371f1971ecf71,
        0xe8571e3c71df371daa71d6271d1a71cd271c8b71c4371bfd71bb671b7071b2a7,
        0x1ae471a9f71a5a71a15719d17198d7194971905718c27187f7183c717f9717b7,
        0x7177571733716f2716b1716707162f715ef715af7156f7152f714f0714b17147,
        0x271433713f5713b7713797133b712fd712c071283712477120a711ce71192711,
        0x567111a710df710a4710697102e70ff470fb970f7f70f4670f0c70ed370e9970,
        0xe6070e2870def70db770d7e70d4670d0f70cd770ca070c6970c3270bfb70bc47,
        0x0b8e70b5870b2270aec70ab670a8170a4b70a16709e1709ad709787094470910,
        0x708dc708a870874708417080e707db707a8707757074270710706de706ac7067,
        0xa7064870616705e5705b4705837055270521704f0704c0704907045f7042f704,
        0x00703d0703a1703717034270313702e4702b570287702587022a701fc701ce70,
        0x1a0701727014570117700ea700bd7009070063700377000a6ffde6ffb16ff856,
        0xff596ff2d6ff026fed66feab6fe7f6fe546fe296fdfe6fdd36fda96fd7e6fd54,
        0x6fd296fcff6fcd56fcab6fc826fc586fc2f6fc056fbdc6fbb36fb8a6fb616fb3,
        0x86fb106fae76fabf6fa966fa6e6fa466fa1e6f9f76f9cf6f9a76f9806f9596f9,
        0x316f90a6f8e36f8bc6f8966f86f6f8496f8226f7fc6f7d66f7b06f78a6f7646f,
        0x73e6f7196f6f36f6ce6f6a86f6836f65e6f6396f6146f5f06f5cb6f5a66f5826,
        0xf55e6f5396f5156f4f16f4cd6f4a96f4866f4626f43f6f41b6f3f86f3d56f3b2,
        0x6f38f6f36c6f3496f3266f3046f2e16f2bf6f29c6f27a6f2586f2366f2146f1f,
        0x26f1d16f1af6f18d6f16c6f14b6f1296f1086f0e76f0c66f0a56f0846f0646f0,
        0x436f0236f0026efe26efc26efa16ef816ef616ef416ef226ef026eee26eec36e,
        0xea36ee846ee656ee466ee266ee076ede86edca6edab6ed8c6ed6e6ed4f6ed316,
        0xed126ecf46ecd66ecb86ec9a6ec7c6ec5e6ec406ec236ec056ebe86ebca6ebad,
        0x6eb906eb726eb556eb386eb1b6eafe6eae26eac56eaa86ea8c6ea6f6ea536ea3,
        0x76ea1a6e9fe6e9e26e9c66e9aa6e98e6e9736e9576e93b6e9206e9046e8e96e8,
        0xce6e8b26e8976e87c6e8616e8466e82b6e8116e7f66e7db6e7c16e7a66e78c6e,
        0x7716e7576e73d6e7236e7096e6ef6e6d56e6bb6e6a16e6876e66e6e6546e63b6,
        0xe6216e6086e5ef6e5d66e5bc6e5a36e58a6e5716e5596e5406e5276e50e6e4f6,
        0x6e4dd6e4c56e4ac6e4946e47c6e4646e44c6e4346e41c6e4046e3ec6e3d46e3b,
        0xc6e3a56e38d6e3766e35e6e3476e32f6e3186e3016e2ea6e2d36e2bc6e2a56e2,
        0x8e6e2776e2616e24a6e2336e21d6e2066e1f06e1da6e1c36e1ad6e1976e1816e,
        0x16b6e1556e13f6e1296e1136e0fe6e0e86e0d26e0bd6e0a76e0926e07d6e0676,
        0xe0526e03d6e0286e0136dffe6dfe96dfd46dfbf6dfaa6df966df816df6d6df58,
        0x6df446df2f6df1b6df076def36dede6deca6deb66dea26de8e6de7b6de676de5,
        0x36de3f6de2c6de186de056ddf16ddde6ddcb6ddb76dda46dd916dd7e6dd6b6dd,
        0x586dd456dd326dd1f6dd0d6dcfa6dce76dcd56dcc26dcb06dc9e6dc8b6dc796d,
        0xc676dc546dc426dc306dc1e6dc0c6dbfa6dbe96dbd76dbc56dbb36dba26db906,
        0xdb7f6db6d6db5c6db4b6db396db286db176db066daf56dae46dad36dac26dab1,
        0x6daa06da906da7f6da6e6da5e6da4d6da3d6da2c6da1c6da0c6d9fb6d9eb6d9d,
        0xb6d9cb6d9bb6d9ab6d99b6d98b6d97b6d96c6d95c6d94c6d93d6d92d6d91d6d9,
        0x0e6d8ff6d8ef6d8e06d8d16d8c26d8b26d8a36d8946d8856d8766d8686d8596d,
        0x84a6d83b6d82d6d81e6d80f6d8016d7f36d7e46d7d66d7c76d7b96d7ab6d79d6,
        0xd78f6d7816d7736d7656d7576d7496d73b6d72e6d7206d7126d7056d6f76d6ea,
        0x6d6dc6d6cf6d6c26d6b46d6a76d69a6d68d6d6806d6736d6666d6596d64c6d63,
        0xf6d6336d6266d6196d60d6d6006d5f46d5e76d5db6d5ce6d5c26d5b66d5aa6d5,
        0x9e6d5916d5856d5796d56d6d5626d5566d54a6d53e6d5336d5276d51b6d5106d,
        0x5046d4f96d4ed6d4e26d4d76d4cc6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4696d45e6d4536d4496d43e6d4346d4296d41f6d4146d40a6d4006d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39c6d3926d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2da6d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2966d,
        0x28d6d2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23d6d2366d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1fa6d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17f6d17,
        0x86d1726d16c6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d11a6d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d26d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d0106d00e6d00d6d00c6d00b6d00a6d0096d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dfde7df587de527dcda7db007d8db7d6767d3e47d1367ce747cba87c8dc7c61,
        0x57c3547c09d7bdf57bb5b7b8d17b6577b3ec7b1917af477ad0d7aae07a8c17a6,
        0xb27a4af7a2ba7a0d079ef379d2279b5c799a0797ef79647794a9793147918879,
        0x00478e8878d1478ba778a42788e37878b78639784ee783a9782697812f77ffb7,
        0x7ecb77da177c7c77b5b77a3f779277781477705775fa774f3773f0772f0771f4,
        0x770fc7700776f1576e2776d3b76c5376b6e76a8c769ad768d0767f67671f7664,
        0xa76578764a8763db763107624776181760bd75ffb75f3b75e7d75dc175d0775c,
        0x4f75b9975ae575a3375982758d3758267577a756d17562875582754dd7543975,
        0x397752f775258751ba7511d7508374fe974f5174eba74e2474d9074cfd74c6b7,
        0x4bda74b4a74abc74a2f749a3749187488e748057477d746f674671745ec74568,
        0x744e574464743e374363742e474266741e97416d740f17407773ffd73f8473f0,
        0xc73e9573e1f73da973d3473cc073c4d73bda73b6973af873a8873a18739a9739,
        0x3b738ce73861737f5737897371e736b47364b735e27357a73512734ab7344573,
        0x3df7337a73316732b27324e731eb7318973127730c6730667300672fa672f477,
        0x2ee972e8b72e2d72dd072d7472d1872cbc72c6172c0772bad72b5372afa72aa2,
        0x72a49729f27299b72944728ed7289772842727ed7279872744726f07269d7264,
        0xa725f7725a57255372502724b17246072410723c07237172322722d372285722,
        0x37721e97219c7214f72102720b67206a7201f71fd471f8971f3e71ef471eaa71,
        0xe6171e1771dcf71d8671d3e71cf671cae71c6771c2071bd971b9371b4d71b077,
        0x1ac271a7c71a38719f3719af7196b71927718e3718a07185d7181b717d871796,
        0x7175471713716d1716907164f7160f715cf7158f7154f7150f714d0714917145,
        0x271414713d6713987135a7131c712df712a27126571228711ec711b071174711,
        0x38710fd710c1710867104c7101170fd770f9c70f6270f2970eef70eb670e7d70,
        0xe4470e0b70dd370d9a70d6270d2b70cf370cbb70c8470c4d70c1670bdf70ba97,
        0x0b7370b3d70b0770ad170a9b70a6670a31709fc709c7709927095e7092a708f6,
        0x708c27088e7085b70827707f4707c17078e7075c70729706f7706c5706937066,
        0x17062f705fe705cc7059b7056a7053970509704d8704a8704777044770418703,
        0xe8703b8703897035a7032a702fb702cd7029e702707024170213701e5701b770,
        0x1897015c7012e70101700d4700a77007a7004d700206fff46ffc76ff9b6ff6f6,
        0xff436ff176feec6fec06fe956fe6a6fe3e6fe136fde96fdbe6fd936fd696fd3f,
        0x6fd146fcea6fcc06fc976fc6d6fc436fc1a6fbf16fbc76fb9e6fb756fb4d6fb2,
        0x46fafb6fad36faab6fa826fa5a6fa326fa0a6f9e36f9bb6f9946f96c6f9456f9,
        0x1e6f8f76f8d06f8a96f8826f85c6f8356f80f6f7e96f7c36f79d6f7776f7516f,
        0x72b6f7066f6e06f6bb6f6966f6716f64c6f6276f6026f5dd6f5b96f5946f5706,
        0xf54b6f5276f5036f4df6f4bb6f4986f4746f4506f42d6f40a6f3e66f3c36f3a0,
        0x6f37d6f35a6f3386f3156f2f26f2d06f2ae6f28b6f2696f2476f2256f2036f1e,
        0x16f1c06f19e6f17d6f15b6f13a6f1196f0f86f0d76f0b66f0956f0746f0536f0,
        0x336f0126eff26efd26efb16ef916ef716ef516ef326ef126eef26eed36eeb36e,
        0xe946ee746ee556ee366ee176edf86edd96edba6ed9c6ed7d6ed5e6ed406ed226,
        0xed036ece56ecc76eca96ec8b6ec6d6ec4f6ec326ec146ebf66ebd96ebbb6eb9e,
        0x6eb816eb646eb476eb2a6eb0d6eaf06ead36eab76ea9a6ea7e6ea616ea456ea2,
        0x96ea0c6e9f06e9d46e9b86e99c6e9816e9656e9496e92e6e9126e8f76e8db6e8,
        0xc06e8a56e88a6e86f6e8546e8396e81e6e8036e7e96e7ce6e7b36e7996e77f6e,
        0x7646e74a6e7306e7166e6fc6e6e26e6c86e6ae6e6946e67b6e6616e6486e62e6,
        0xe6156e5fb6e5e26e5c96e5b06e5976e57e6e5656e54c6e5336e51b6e5026e4ea,
        0x6e4d16e4b96e4a06e4886e4706e4586e4406e4286e4106e3f86e3e06e3c86e3b,
        0x16e3996e3816e36a6e3526e33b6e3246e30d6e2f56e2de6e2c76e2b06e29a6e2,
        0x836e26c6e2556e23f6e2286e2126e1fb6e1e56e1ce6e1b86e1a26e18c6e1766e,
        0x1606e14a6e1346e11e6e1086e0f36e0dd6e0c86e0b26e09d6e0876e0726e05d6,
        0xe0476e0326e01d6e0086dff36dfde6dfca6dfb56dfa06df8c6df776df626df4e,
        0x6df3a6df256df116defd6dee96ded46dec06deac6de986de856de716de5d6de4,
        0x96de366de226de0f6ddfb6dde86ddd46ddc16ddae6dd9b6dd886dd756dd626dd,
        0x4f6dd3c6dd296dd166dd036dcf16dcde6dccc6dcb96dca76dc946dc826dc706d,
        0xc5e6dc4b6dc396dc276dc156dc036dbf26dbe06dbce6dbbc6dbab6db996db886,
        0xdb766db656db536db426db316db206db0e6dafd6daec6dadb6daca6dab96daa9,
        0x6da986da876da776da666da556da456da346da246da146da036d9f36d9e36d9d,
        0x36d9c36d9b36d9a36d9936d9836d9736d9646d9546d9446d9356d9256d9166d9,
        0x066d8f76d8e86d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8606d8516d,
        0x8436d8346d8256d8176d8086d7fa6d7eb6d7dd6d7cf6d7c06d7b26d7a46d7966,
        0xd7886d77a6d76c6d75e6d7506d7426d7356d7276d7196d70c6d6fe6d6f16d6e3,
        0x6d6d66d6c86d6bb6d6ae6d6a16d6946d6866d6796d66c6d65f6d6536d6466d63,
        0x96d62c6d6206d6136d6066d5fa6d5ed6d5e16d5d56d5c86d5bc6d5b06d5a46d5,
        0x986d58b6d57f6d5736d5686d55c6d5506d5446d5386d52d6d5216d5166d50a6d,
        0x4ff6d4f36d4e86d4dc6d4d16d4c66d4bb6d4b06d4a56d49a6d48f6d4846d4796,
        0xd46e6d4636d4596d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3976d38d6d3836d37a6d37,
        0x06d3676d35d6d3546d34a6d3416d3386d32f6d3256d31c6d3136d30a6d3016d2,
        0xf86d2f06d2e76d2de6d2d56d2cd6d2c46d2bb6d2b36d2ab6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2056d1fd6d1f66d1ef6d1e86d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b76d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1696d1626d15c6d1566d1506d14a6d1446d13e6d1396d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1076d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07f6d07b6d077,
        0x6d0746d0706d06c6d0696d0666d0626d05f6d05c6d0596d0566d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 216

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
        checkHeight grid (reachTick 148 216) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 216 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 216 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 216 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 216 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 216 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 216 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 216 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 216 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 216 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 216 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 216 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 216 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 216 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P216
