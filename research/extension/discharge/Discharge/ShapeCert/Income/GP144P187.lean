import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfd76bf676be976bd776bc076ba476b8376b5d76b3376b0376acf76a9,
        0x776a5a76a19769d37698a7693c768eb768957683c767e0767817671e766b7766,
        0x4e765e276573765027648e764187639f76325762a87622a761a976127760a476,
        0x01e75f9875f1075e8775dfd75d7375ce775c5a75bcc75b3e75aaf75a20759907,
        0x58ff7586f757de7574d756bb7562a755987550675474753e375351752c07522e,
        0x7519d7510c7507b74feb74f5a74eca74e3b74dac74d1d74c8e74c0074b7374ae,
        0x574a59749cc74941748b57482b747a0747177468d746057457d744f57446e743,
        0xe874362742dd74258741d474151740ce7404c73fca73f4973ec973e4973dca73,
        0xd4b73ccd73c5073bd373b5773adb73a60739e67396c738f37387a738027378b7,
        0x37147369e73628735b37353f734cb73458733e573373733017329073220731b0,
        0x73141730d27306472ff672f8972f1c72eb072e4572dda72d6f72d0572c9c72c3,
        0x372bca72b6372afb72a9472a2e729c872963728fe7289972835727d27276f727,
        0x0d726ab72649725e87258772527724c77246872409723ab7234d722f07229272,
        0x236721da7217e72123720c87206d7201371fb971f6071f0771eaf71e5771dff7,
        0x1da871d5171cfa71ca471c4f71bf971ba471b5071afc71aa871a5471a01719ae,
        0x7195c7190a718b87186771816717c57177571725716d67168671637715e97159,
        0xa7154d714ff714b27146571418713cc7138071334712e97129d7125371208711,
        0xbe711747112b710e171098710507100770fbf70f7770f3070ee970ea270e5b70,
        0xe1470dce70d8870d4370cfd70cb870c7470c2f70beb70ba770b6370b2070adc7,
        0x0a9970a5770a14709d2709907094e7090d708cc7088b7084a7080a707c970789,
        0x707497070a706cb7068c7064d7060e705d0705927055470516704d87049b7045,
        0xe70421703e5703a87036c70330702f4702b97027d7024270207701cd70192701,
        0x587011e700e4700aa70070700376fffe6ffc56ff8c6ff546ff1c6fee36feab6f,
        0xe746fe3c6fe056fdce6fd976fd606fd296fcf36fcbc6fc866fc506fc1b6fbe56,
        0xfbb06fb7a6fb456fb116fadc6faa76fa736fa3f6fa0b6f9d76f9a36f9706f93c,
        0x6f9096f8d66f8a36f8716f83e6f80c6f7da6f7a86f7766f7446f7136f6e16f6b,
        0x06f67f6f64e6f61d6f5ed6f5bc6f58c6f55c6f52c6f4fc6f4cc6f49d6f46d6f4,
        0x3e6f40f6f3e06f3b16f3826f3546f3256f2f76f2c96f29b6f26d6f23f6f2126f,
        0x1e46f1b76f18a6f15d6f1306f1036f0d76f0aa6f07e6f0526f0266effa6efce6,
        0xefa26ef776ef4b6ef206eef56eeca6ee9f6ee746ee496ee1f6edf56edca6eda0,
        0x6ed766ed4c6ed226ecf96eccf6eca66ec7d6ec536ec2a6ec016ebd96ebb06eb8,
        0x76eb5f6eb366eb0e6eae66eabe6ea966ea6f6ea476ea1f6e9f86e9d16e9a96e9,
        0x826e95b6e9346e90e6e8e76e8c16e89a6e8746e84e6e8276e8016e7dc6e7b66e,
        0x7906e76b6e7456e7206e6fb6e6d56e6b06e68b6e6676e6426e61d6e5f96e5d46,
        0xe5b06e58c6e5686e5446e5206e4fc6e4d86e4b56e4916e46e6e44a6e4276e404,
        0x6e3e16e3be6e39b6e3786e3566e3336e3116e2ee6e2cc6e2aa6e2886e2666e24,
        0x46e2226e2016e1df6e1bd6e19c6e17b6e1596e1386e1176e0f66e0d56e0b56e0,
        0x946e0736e0536e0326e0126dff26dfd26dfb26df926df726df526df326df126d,
        0xef36ded36deb46de956de756de566de376de186ddf96dddb6ddbc6dd9d6dd7f6,
        0xdd606dd426dd246dd056dce76dcc96dcab6dc8d6dc706dc526dc346dc176dbf9,
        0x6dbdc6dbbe6dba16db846db676db4a6db2d6db106daf36dad66daba6da9d6da8,
        0x16da646da486da2c6da106d9f46d9d86d9bc6d9a06d9846d9686d94d6d9316d9,
        0x166d8fa6d8df6d8c46d8a86d88d6d8726d8576d83c6d8226d8076d7ec6d7d26d,
        0x7b76d79d6d7826d7686d74e6d7336d7196d6ff6d6e56d6cb6d6b26d6986d67e6,
        0xd6656d64b6d6326d6186d5ff6d5e56d5cc6d5b36d59a6d5816d5686d54f6d537,
        0x6d51e6d5056d4ed6d4d46d4bc6d4a36d48b6d4736d45b6d4426d42a6d4126d3f,
        0xa6d3e36d3cb6d3b36d39b6d3846d36c6d3556d33e6d3266d30f6d2f86d2e16d2,
        0xca6d2b36d29c6d2856d26e6d2576d2406d22a6d2136d1fd6d1e66d1d06d1ba6d,
        0x1a36d18d6d1776d1616d14b6d1356d11f6d10a6d0f46d0de6d0c86d0b36d09d6,
        0xd0886d0736d05d6d0486d0336d01e6d0096cff46cfdf6cfca6cfb56cfa06cf8c,
        0x6cf776cf626cf4e6cf396cf256cf116cefc6cee86ced46cec06ceac6ce986ce8,
        0x46ce706ce5c6ce486ce356ce216ce0d6cdfa6cde66cdd36cdc06cdac6cd996cd,
        0x866cd736cd606cd4d6cd3a6cd276cd146cd016ccee6ccdc6ccc96ccb76cca46c,
        0xc926cc7f6cc6d6cc5b6cc496cc366cc246cc126cc006cbee6cbdc6cbcb6cbb96,
        0xcba76cb956cb846cb726cb616cb4f6cb3e6cb2d6cb1b6cb0a6caf96cae86cad7,
        0x6cac66cab56caa46ca936ca836ca726ca616ca516ca406ca2f6ca1f6ca0f6c9f,
        0xe6c9ee6c9de6c9ce6c9bd6c9ad6c99d6c98d6c97d6c96e6c95e6c94e6c93e6c9,
        0x2f6c91f6c9106c9006c8f16c8e16c8d26c8c36c8b46c8a46c8956c8866c8776c,
        0x8686c8596c84a6c83c6c82d6c81e6c8106c8016c7f26c7e46c7d66c7c76c7b96,
        0xc7ab6c79c6c78e6c7806c7726c7646c7566c7486c73a6c72c6c71f6c7116c703,
        0x6c6f66c6e86c6db6c6cd6c6c06c6b36c6a56c6986c68b6c67e6c6716c6646c65,
        0x76c64a6c63d6c6306c6236c6176c60a6c5fd6c5f16c5e46c5d86c5cb6c5bf6c5,
        0xb36c5a66c59a6c58e6c5826c5766c56a6c55e6c5526c5466c53a6c52f6c5236c,
        0x5176c50c6c5006c4f56c4e96c4de6c4d26c4c76c4bc6c4b16c4a56c49a6c48f6,
        0xc4846c4796c46f6c4646c4596c44e6c4436c4396c42e6c4246c4196c40f6c404,
        0x6c3fa6c3f06c3e66c3db6c3d16c3c76c3bd6c3b36c3a96c39f6c3966c38c6c38,
        0x26c3786c36f6c3656c35c6c3526c3496c3406c3366c32d6c3246c31b6c3116c3,
        0x086c2ff6c2f66c2ed6c2e56c2dc6c2d36c2ca6c2c26c2b96c2b16c2a86c2a06c,
        0x2976c28f6c2876c27e6c2766c26e6c2666c25e6c2566c24e6c2466c23e6c2366,
        0xc22f6c2276c21f6c2186c2106c2096c2016c1fa6c1f36c1eb6c1e46c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a56c19f6c1986c1916c18b6c1846c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1356c1,
        0x2f6c1296c1236c11e6c1186c1136c10d6c1086c1036c0fd6c0f86c0f36c0ee6c,
        0x0e96c0e46c0df6c0da6c0d56c0d06c0cb6c0c66c0c26c0bd6c0b96c0b46c0b06,
        0xc0ab6c0a76c0a36c09e6c09a6c0966c0926c08e6c08a6c0866c0826c07f6c07b,
        0x6c0776c0736c0706c06c6c0696c0666c0626c05f6c05c6c0586c0556c0526c04,
        0xf6c04c6c0496c0466c0446c0416c03e6c03b6c0396c0366c0346c0326c02f6c0,
        0x2d6c02b6c0286c0266c0246c0226c0206c01e6c01c6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bff76bfa76bef76be076bcb76bb276b9376b7076b4876b1b76ae976ab376a7,
        0x976a3a769f6769ae7696376913768c0768697680e767b07674f766ea76682766,
        0x18765ab7653a764c876453763db76362762e676269761e976168760e57606175,
        0xfdb75f5475ecc75e4275db875d2c75ca075c1375b8575af675a67759d8759477,
        0x58b775826757957570475672755e07554f754bd7542b7539a7530875277751e5,
        0x75154750c37503374fa274f1274e8274df374d6474cd574c4774bb974b2c74a9,
        0xf74a1274986748fb74870747e57475b746d274649745c174539744b27442b743,
        0xa57431f7429b74216741927410f7408d7400b73f8a73f0973e8973e0973d8a73,
        0xd0c73c8e73c1173b9573b1973a9e73a23739a97392f738b77383e737c77374f7,
        0x36d973663735ee7357973505734917341e733ac7333a732c973258731e873178,
        0x731097309b7302d72fbf72f5272ee672e7a72e0f72da472d3a72cd072c6772bf,
        0xe72b9672b2f72ac872a61729fb7299572930728cb7286772804727a07273e726,
        0xdb7267a72618725b772557724f77249872439723da7237c7231e722c17226472,
        0x208721ac72150720f57209a7204071fe671f8d71f3471edb71e8371e2b71dd37,
        0x1d7c71d2671ccf71c7971c2471bcf71b7a71b2671ad271a7e71a2b719d871985,
        0x71933718e1718907183e717ee7179d7174d716fd716ae7165f71610715c17157,
        0x371526714d87148b7143e713f2713a67135a7130e712c3712787122d711e3711,
        0x997114f71106710bd710747102b70fe370f9b70f5370f0c70ec570e7e70e3870,
        0xdf170dab70d6670d2070cdb70c9670c5170c0d70bc970b8570b4170afe70abb7,
        0x0a7870a35709f3709b17096f7092e708ec708ab7086a7082a707e9707a970769,
        0x7072a706ea706ab7066c7062d705ef705b17057270535704f7704ba7047d7044,
        0x070403703c67038a7034e70312702d67029b7026070225701ea701af70175701,
        0x3b70101700c77008d700547001b6ffe26ffa96ff706ff386feff6fec76fe906f,
        0xe586fe206fde96fdb26fd7b6fd446fd0e6fcd76fca16fc6b6fc356fc006fbca6,
        0xfb956fb606fb2b6faf66fac26fa8d6fa596fa256f9f16f9bd6f98a6f9566f923,
        0x6f8f06f8bd6f88a6f8586f8256f7f36f7c16f78f6f75d6f72b6f6fa6f6c96f69,
        0x76f6666f6366f6056f5d46f5a46f5746f5446f5146f4e46f4b46f4856f4556f4,
        0x266f3f76f3c86f39a6f36b6f33c6f30e6f2e06f2b26f2846f2566f2296f1fb6f,
        0x1ce6f1a16f1736f1466f11a6f0ed6f0c06f0946f0686f03c6f0106efe46efb86,
        0xef8c6ef616ef366ef0a6eedf6eeb46ee896ee5f6ee346ee0a6eddf6edb56ed8b,
        0x6ed616ed376ed0e6ece46ecbb6ec916ec686ec3f6ec166ebed6ebc46eb9c6eb7,
        0x36eb4b6eb226eafa6ead26eaaa6ea826ea5b6ea336ea0c6e9e46e9bd6e9966e9,
        0x6f6e9486e9216e8fa6e8d46e8ad6e8876e8616e83b6e8146e7ef6e7c96e7a36e,
        0x77d6e7586e7326e70d6e6e86e6c36e69e6e6796e6546e6306e60b6e5e66e5c26,
        0xe59e6e57a6e5566e5326e50e6e4ea6e4c66e4a36e47f6e45c6e4396e4166e3f2,
        0x6e3cf6e3ad6e38a6e3676e3456e3226e3006e2dd6e2bb6e2996e2776e2556e23,
        0x36e2116e1f06e1ce6e1ad6e18b6e16a6e1496e1286e1076e0e66e0c56e0a46e0,
        0x846e0636e0436e0226e0026dfe26dfc26dfa26df826df626df426df226df036d,
        0xee36dec46dea46de856de666de476de286de096ddea6ddcb6ddad6dd8e6dd6f6,
        0xdd516dd336dd146dcf66dcd86dcba6dc9c6dc7e6dc616dc436dc256dc086dbea,
        0x6dbcd6dbb06db926db756db586db3b6db1e6db026dae56dac86daac6da8f6da7,
        0x36da566da3a6da1e6da026d9e66d9ca6d9ae6d9926d9766d95a6d93f6d9236d9,
        0x086d8ed6d8d16d8b66d89b6d8806d8656d84a6d82f6d8146d7f96d7df6d7c46d,
        0x7aa6d78f6d7756d75b6d7406d7266d70c6d6f26d6d86d6be6d6a56d68b6d6716,
        0xd6586d63e6d6256d60b6d5f26d5d96d5c06d5a76d58e6d5756d55c6d5436d52a,
        0x6d5126d4f96d4e06d4c86d4af6d4976d47f6d4676d44e6d4366d41e6d4066d3e,
        0xf6d3d76d3bf6d3a76d3906d3786d3616d3496d3326d31b6d3036d2ec6d2d56d2,
        0xbe6d2a76d2906d2796d2636d24c6d2356d21f6d2086d1f26d1db6d1c56d1af6d,
        0x1986d1826d16c6d1566d1406d12a6d1146d0ff6d0e96d0d36d0be6d0a86d0936,
        0xd07d6d0686d0536d03d6d0286d0136cffe6cfe96cfd46cfbf6cfab6cf966cf81,
        0x6cf6d6cf586cf446cf2f6cf1b6cf066cef26cede6ceca6ceb66cea26ce8e6ce7,
        0xa6ce666ce526ce3e6ce2b6ce176ce046cdf06cddd6cdc96cdb66cda36cd8f6cd,
        0x7c6cd696cd566cd436cd306cd1d6cd0b6ccf86cce56ccd36ccc06ccad6cc9b6c,
        0xc896cc766cc646cc526cc3f6cc2d6cc1b6cc096cbf76cbe56cbd46cbc26cbb06,
        0xcb9e6cb8d6cb7b6cb6a6cb586cb476cb356cb246cb136cb026caf16cadf6cace,
        0x6cabd6caad6ca9c6ca8b6ca7a6ca696ca596ca486ca386ca276ca176ca066c9f,
        0x66c9e66c9d66c9c66c9b56c9a56c9956c9856c9766c9666c9566c9466c9376c9,
        0x276c9176c9086c8f86c8e96c8da6c8ca6c8bb6c8ac6c89d6c88e6c87f6c8706c,
        0x8616c8526c8436c8346c8266c8176c8086c7fa6c7eb6c7dd6c7ce6c7c06c7b26,
        0xc7a36c7956c7876c7796c76b6c75d6c74f6c7416c7336c7266c7186c70a6c6fd,
        0x6c6ef6c6e16c6d46c6c76c6b96c6ac6c69f6c6916c6846c6776c66a6c65d6c65,
        0x06c6436c6366c62a6c61d6c6106c6046c5f76c5ea6c5de6c5d16c5c56c5b96c5,
        0xac6c5a06c5946c5886c57c6c5706c5646c5586c54c6c5406c5346c5296c51d6c,
        0x5116c5066c4fa6c4ef6c4e36c4d86c4cd6c4c16c4b66c4ab6c4a06c4956c48a6,
        0xc47f6c4746c4696c45e6c4546c4496c43e6c4346c4296c41f6c4146c40a6c3ff,
        0x6c3f56c3eb6c3e16c3d66c3cc6c3c26c3b86c3ae6c3a46c39b6c3916c3876c37,
        0xd6c3746c36a6c3616c3576c34e6c3446c33b6c3326c3286c31f6c3166c30d6c3,
        0x046c2fb6c2f26c2e96c2e06c2d76c2cf6c2c66c2bd6c2b56c2ac6c2a46c29b6c,
        0x2936c28b6c2826c27a6c2726c26a6c2626c25a6c2526c24a6c2426c23a6c2326,
        0xc22b6c2236c21c6c2146c20c6c2056c1fe6c1f66c1ef6c1e86c1e06c1d96c1d2,
        0x6c1cb6c1c46c1bd6c1b66c1b06c1a96c1a26c19b6c1956c18e6c1886c1816c17,
        0xb6c1746c16e6c1686c1626c15b6c1556c14f6c1496c1436c13d6c1376c1326c1,
        0x2c6c1266c1216c11b6c1156c1106c10b6c1056c1006c0fb6c0f56c0f06c0eb6c,
        0x0e66c0e16c0dc6c0d76c0d26c0ce6c0c96c0c46c0bf6c0bb6c0b66c0b26c0ae6,
        0xc0a96c0a56c0a16c09c6c0986c0946c0906c08c6c0886c0846c0806c07d6c079,
        0x6c0756c0726c06e6c06b6c0676c0646c0606c05d6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c03f6c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c02a6c0276c0256c0236c0216c01f6c01d6c01c6c01a6c0186c0166c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 187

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
        checkHeight grid (reachTick 144 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 187 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 187 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 187 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 187 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 187 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 187 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P187
