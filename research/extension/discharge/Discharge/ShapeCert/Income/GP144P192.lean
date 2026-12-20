import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffb77fed77fd677fb577f8c77f5a77f1e77edb77e8f77e3b77ddf77d7,
        0xc77d1177ca077c2777ba977b2477a9a77a0b77976778dc7783f7779d776f7776,
        0x4d775a1774f17743f77389772d2772197715e770a176fe376f2376e6376da276,
        0xcdf76c1d76b5976a96769d27690e7684b76787766c3766007653d7647b763b87,
        0x62f77623676176760b775ff875f3a75e7d75dc175d0675c4c75b9275ada75a22,
        0x7596c758b7758027574f7569d755ec7553c7548d753df7533275287751dc7513,
        0x27508a74fe374f3d74e9774df374d5174caf74c0e74b6e74ad074a3274995748,
        0xfa7485f747c67472e74696746007456a744d674443743b07431f7428e741ff74,
        0x170740e27405673fca73f3f73eb573e2c73da473d1c73c9673c1073b8b73b077,
        0x3a8473a02739807390073880738017378373705736897360d73591735177349d,
        0x73424733ac73335732be73248731d27315e730ea730767300472f9272f2072eb,
        0x072e4072dd072d6272cf472c8672c1972bad72b4172ad672a6c72a0272999729,
        0x30728c872860727f9727937272d726c772662725fe7259a72537724d47247272,
        0x410723af7234f722ee7228f7222f721d17217272115720b77205b71ffe71fa27,
        0x1f4771eec71e9171e3771ddd71d8471d2b71cd371c7b71c2371bcc71b7671b1f,
        0x71ac971a7471a1f719ca7197671922718ce7187b71829717d67178471733716e,
        0x17169071640715f0715a07155071501714b37146471416713c87137b7132e712,
        0xe17129571249711fd711b2711677111c710d1710877103d70ff470fab70f6270,
        0xf1970ed170e8970e4170dfa70db370d6c70d2570cdf70c9970c5470c0e70bc97,
        0x0b8470b4070afb70ab770a7470a30709ed709aa7096770925708e3708a17085f,
        0x7081e707dc7079b7075b7071a706da7069a7065b7061b705dc7059d7055e7052,
        0x0704e1704a37046670428703eb703ae7037170334702f7702bb7027f70243702,
        0x08701cc70191701567011c700e1700a77006d700336fff96ffc06ff866ff4d6f,
        0xf146fedc6fea36fe6b6fe336fdfb6fdc36fd8c6fd546fd1d6fce66fcaf6fc796,
        0xfc426fc0c6fbd66fba06fb6b6fb356fb006facb6fa966fa616fa2d6f9f86f9c4,
        0x6f9906f95c6f9286f8f56f8c16f88e6f85b6f8286f7f66f7c36f7916f75e6f72,
        0xc6f6fb6f6c96f6976f6666f6356f6046f5d36f5a26f5716f5416f5106f4e06f4,
        0xb06f4806f4516f4216f3f26f3c36f3936f3656f3366f3076f2d96f2aa6f27c6f,
        0x24e6f2206f1f26f1c56f1976f16a6f13c6f10f6f0e26f0b66f0896f05c6f0306,
        0xf0046efd86efab6ef806ef546ef286eefd6eed16eea66ee7b6ee506ee256edfb,
        0x6edd06eda66ed7b6ed516ed276ecfd6ecd36ecaa6ec806ec576ec2d6ec046ebd,
        0xb6ebb26eb896eb616eb386eb106eae76eabf6ea976ea6f6ea476ea1f6e9f76e9,
        0xd06e9a86e9816e95a6e9336e90c6e8e56e8be6e8986e8716e84b6e8246e7fe6e,
        0x7d86e7b26e78c6e7666e7416e71b6e6f66e6d06e6ab6e6866e6616e63c6e6176,
        0xe5f36e5ce6e5aa6e5856e5616e53d6e5196e4f56e4d16e4ad6e4896e4666e442,
        0x6e41f6e3fc6e3d86e3b56e3926e36f6e34d6e32a6e3076e2e56e2c26e2a06e27,
        0xe6e25c6e23a6e2186e1f66e1d46e1b36e1916e1706e14e6e12d6e10c6e0eb6e0,
        0xca6e0a96e0886e0676e0476e0266e0066dfe56dfc56dfa56df856df656df456d,
        0xf256df056dee56dec66dea66de876de686de486de296de0a6ddeb6ddcc6ddad6,
        0xdd8f6dd706dd516dd336dd156dcf66dcd86dcba6dc9c6dc7e6dc606dc426dc24,
        0x6dc076dbe96dbcc6dbae6db916db746db576db396db1c6daff6dae36dac66daa,
        0x96da8d6da706da536da376da1b6d9ff6d9e26d9c66d9aa6d98e6d9736d9576d9,
        0x3b6d91f6d9046d8e86d8cd6d8b26d8966d87b6d8606d8456d82a6d80f6d7f46d,
        0x7da6d7bf6d7a46d78a6d7706d7556d73b6d7216d7066d6ec6d6d26d6b86d69f6,
        0xd6856d66b6d6516d6386d61e6d6056d5eb6d5d26d5b96d5a06d5876d56e6d555,
        0x6d53c6d5236d50a6d4f16d4d96d4c06d4a86d48f6d4776d45f6d4476d42e6d41,
        0x66d3fe6d3e66d3cf6d3b76d39f6d3876d3706d3586d3416d3296d3126d2fb6d2,
        0xe36d2cc6d2b56d29e6d2876d2706d2596d2436d22c6d2156d1ff6d1e86d1d26d,
        0x1bb6d1a56d18f6d1796d1626d14c6d1366d1206d10b6d0f56d0df6d0c96d0b46,
        0xd09e6d0896d0736d05e6d0486d0336d01e6d0096cff46cfdf6cfca6cfb56cfa0,
        0x6cf8b6cf776cf626cf4d6cf396cf246cf106cefc6cee76ced36cebf6ceab6ce9,
        0x76ce836ce6f6ce5b6ce476ce336ce206ce0c6cdf86cde56cdd16cdbe6cdab6cd,
        0x976cd846cd716cd5e6cd4b6cd386cd256cd126ccff6ccec6ccda6ccc76ccb46c,
        0xca26cc8f6cc7d6cc6a6cc586cc466cc346cc226cc0f6cbfd6cbeb6cbd96cbc86,
        0xcbb66cba46cb926cb816cb6f6cb5e6cb4c6cb3b6cb296cb186cb076caf66cae4,
        0x6cad36cac26cab16caa06ca906ca7f6ca6e6ca5d6ca4d6ca3c6ca2c6ca1b6ca0,
        0xb6c9fa6c9ea6c9da6c9c96c9b96c9a96c9996c9896c9796c9696c9596c94a6c9,
        0x3a6c92a6c91b6c90b6c8fc6c8ec6c8dd6c8cd6c8be6c8af6c8a06c8916c8816c,
        0x8726c8636c8546c8466c8376c8286c8196c80b6c7fc6c7ed6c7df6c7d16c7c26,
        0xc7b46c7a56c7976c7896c77b6c76d6c75f6c7516c7436c7356c7276c7196c70c,
        0x6c6fe6c6f06c6e36c6d56c6c86c6bb6c6ad6c6a06c6936c6856c6786c66b6c65,
        0xe6c6516c6446c6376c62a6c61e6c6116c6046c5f86c5eb6c5df6c5d26c5c66c5,
        0xb96c5ad6c5a16c5946c5886c57c6c5706c5646c5586c54c6c5406c5356c5296c,
        0x51d6c5116c5066c4fa6c4ef6c4e36c4d86c4cd6c4c16c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43e6c4336c4296c41e6c4146c409,
        0x6c3ff6c3f46c3ea6c3e06c3d66c3cc6c3c26c3b76c3ae6c3a46c39a6c3906c38,
        0x66c37c6c3736c3696c3606c3566c34d6c3436c33a6c3316c3276c31e6c3156c3,
        0x0c6c3036c2fa6c2f16c2e86c2df6c2d66c2ce6c2c56c2bc6c2b46c2ab6c2a36c,
        0x29a6c2926c2896c2816c2796c2716c2696c2606c2586c2506c2496c2416c2396,
        0xc2316c2296c2226c21a6c2136c20b6c2046c1fc6c1f56c1ed6c1e66c1df6c1d8,
        0x6c1d16c1ca6c1c36c1bc6c1b56c1ae6c1a76c1a06c19a6c1936c18d6c1866c18,
        0x06c1796c1736c16c6c1666c1606c15a6c1546c14e6c1486c1426c13c6c1366c1,
        0x306c12a6c1256c11f6c1196c1146c10e6c1096c1046c0fe6c0f96c0f46c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cc6c0c76c0c36c0be6c0b96c0b56c0b06,
        0xc0ac6c0a86c0a36c09f6c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07b,
        0x6c0786c0746c0706c06d6c0696c0666c0636c05f6c05c6c0596c0566c0536c04,
        0xf6c04d6c04a6c0476c0446c0416c03e6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffe77ff477fe277fc677fa177f7377f3c77efd77eb577e6577e0d77dad77d4,
        0x777cd877c6377be877b6677adf77a52779c0779297788d777ee7774a776a2775,
        0xf77754977497773e47732d77275771bb770ff7704176f8376ec376e0276d4076,
        0xc7d76bbb76af776a3376970768ac767e876724766617659e764db76419763577,
        0x6296761d6761167605775f9975edb75e1f75d6375ca875bee75b3675a7e759c7,
        0x759117585c757a8756f67564475593754e47543575388752dc7523175187750d,
        0xe7503674f8f74eea74e4574da274cff74c5e74bbe74b1f74a80749e374947748,
        0xac7481274779746e27464b745b5745207448c743f974367742d674246741b774,
        0x1297409c7400f73f8473efa73e7073de773d6073cd973c5373bcd73b4973ac57,
        0x3a43739c173940738c073840737c273744736c77364a735cf73554734da73461,
        0x733e873370732f9732837320d7319873124730b07303d72fcb72f5972ee872e7,
        0x872e0872d9972d2a72cbd72c4f72be372b7772b0c72aa172a37729cd72964728,
        0xfc728947282c727c67275f726fa7269572630725cc7256972506724a37244172,
        0x3e07237f7231e722be7225f72200721a172143720e6720897202c71fd071f747,
        0x1f1971ebe71e6471e0a71db171d5871cff71ca771c4f71bf871ba171b4a71af4,
        0x71a9f71a49719f4719a07194c718f8718a571852717ff717ad7175b7170a716b,
        0x97166871618715c87157871529714da7148b7143d713ef713a27135471308712,
        0xbb7126f71223711d77118c71141710f7710ac710627101970fcf70f8670f3d70,
        0xef570ead70e6570e1e70dd670d8f70d4970d0270cbc70c7670c3170bec70ba77,
        0x0b6270b1d70ad970a9570a5270a0e709cb709887094670904708c2708807083e,
        0x707fd707bc7077b7073a706fa706ba7067a7063b705fb705bc7057d7053f7050,
        0x0704c2704847044770409703cc7038f7035270316702d97029d7026170226701,
        0xea701af7017470139700fe700c47008a70050700166ffdc6ffa36ff6a6ff316f,
        0xef86febf6fe876fe4f6fe176fddf6fda76fd706fd396fd026fccb6fc946fc5e6,
        0xfc276fbf16fbbb6fb866fb506fb1b6fae56fab06fa7c6fa476fa126f9de6f9aa,
        0x6f9766f9426f90f6f8db6f8a86f8756f8426f80f6f7dc6f7aa6f7786f7456f71,
        0x36f6e26f6b06f67f6f64d6f61c6f5eb6f5ba6f58a6f5596f5296f4f86f4c86f4,
        0x986f4696f4396f40a6f3da6f3ab6f37c6f34d6f31e6f2f06f2c16f2936f2656f,
        0x2376f2096f1db6f1ae6f1806f1536f1266f0f96f0cc6f09f6f0736f0466f01a6,
        0xefee6efc16ef966ef6a6ef3e6ef136eee76eebc6ee916ee666ee3b6ee106ede5,
        0x6edbb6ed916ed666ed3c6ed126ece86ecbf6ec956ec6b6ec426ec196ebf06ebc,
        0x76eb9e6eb756eb4c6eb246eafb6ead36eaab6ea836ea5b6ea336ea0b6e9e46e9,
        0xbc6e9956e96e6e9466e91f6e8f86e8d26e8ab6e8846e85e6e8386e8116e7eb6e,
        0x7c56e79f6e7796e7546e72e6e7096e6e36e6be6e6996e6746e64f6e62a6e6056,
        0xe5e06e5bc6e5976e5736e54f6e52b6e5076e4e36e4bf6e49b6e4786e4546e431,
        0x6e40d6e3ea6e3c76e3a46e3816e35e6e33b6e3196e2f66e2d46e2b16e28f6e26,
        0xd6e24b6e2296e2076e1e56e1c36e1a26e1806e15f6e13e6e11c6e0fb6e0da6e0,
        0xb96e0986e0786e0576e0366e0166dff56dfd56dfb56df956df756df556df356d,
        0xf156def56ded66deb66de976de776de586de396de1a6ddfb6dddc6ddbd6dd9e6,
        0xdd7f6dd616dd426dd246dd056dce76dcc96dcab6dc8d6dc6f6dc516dc336dc16,
        0x6dbf86dbda6dbbd6dba06db826db656db486db2b6db0e6daf16dad46dab76da9,
        0xb6da7e6da626da456da296da0d6d9f06d9d46d9b86d99c6d9806d9656d9496d9,
        0x2d6d9126d8f66d8db6d8bf6d8a46d8896d86e6d8536d8386d81d6d8026d7e76d,
        0x7cc6d7b26d7976d77d6d7626d7486d72e6d7146d6f96d6df6d6c56d6ab6d6926,
        0xd6786d65e6d6456d62b6d6126d5f86d5df6d5c66d5ac6d5936d57a6d5616d548,
        0x6d52f6d5176d4fe6d4e56d4cd6d4b46d49c6d4836d46b6d4536d43b6d4226d40,
        0xa6d3f26d3da6d3c36d3ab6d3936d37b6d3646d34c6d3356d31e6d3066d2ef6d2,
        0xd86d2c16d2aa6d2936d27c6d2656d24e6d2376d2216d20a6d1f36d1dd6d1c76d,
        0x1b06d19a6d1846d16e6d1576d1416d12b6d1166d1006d0ea6d0d46d0be6d0a96,
        0xd0936d07e6d0686d0536d03e6d0296d0136cffe6cfe96cfd46cfbf6cfaa6cf96,
        0x6cf816cf6c6cf586cf436cf2f6cf1a6cf066cef16cedd6cec96ceb56cea16ce8,
        0xd6ce796ce656ce516ce3d6ce296ce166ce026cdef6cddb6cdc86cdb46cda16cd,
        0x8e6cd7a6cd676cd546cd416cd2e6cd1b6cd086ccf66cce36ccd06ccbe6ccab6c,
        0xc986cc866cc746cc616cc4f6cc3d6cc2b6cc186cc066cbf46cbe26cbd16cbbf6,
        0xcbad6cb9b6cb8a6cb786cb666cb556cb436cb326cb216cb0f6cafe6caed6cadc,
        0x6cacb6caba6caa96ca986ca876ca766ca666ca556ca446ca346ca236ca136ca0,
        0x26c9f26c9e26c9d26c9c16c9b16c9a16c9916c9816c9716c9616c9526c9426c9,
        0x326c9226c9136c9036c8f46c8e46c8d56c8c66c8b66c8a76c8986c8896c87a6c,
        0x86b6c85c6c84d6c83e6c82f6c8216c8126c8036c7f56c7e66c7d86c7c96c7bb6,
        0xc7ad6c79e6c7906c7826c7746c7666c7586c74a6c73c6c72e6c7206c7136c705,
        0x6c6f76c6ea6c6dc6c6cf6c6c16c6b46c6a76c6996c68c6c67f6c6726c6656c65,
        0x86c64b6c63e6c6316c6246c6176c60b6c5fe6c5f16c5e56c5d86c5cc6c5bf6c5,
        0xb36c5a76c59b6c58e6c5826c5766c56a6c55e6c5526c5466c53a6c52f6c5236c,
        0x5176c50c6c5006c4f56c4e96c4de6c4d26c4c76c4bc6c4b06c4a56c49a6c48f6,
        0xc4846c4796c46e6c4636c4596c44e6c4436c4386c42e6c4236c4196c40e6c404,
        0x6c3fa6c3ef6c3e56c3db6c3d16c3c76c3bc6c3b26c3a96c39f6c3956c38b6c38,
        0x16c3786c36e6c3646c35b6c3516c3486c33f6c3356c32c6c3236c3196c3106c3,
        0x076c2fe6c2f56c2ec6c2e36c2db6c2d26c2c96c2c16c2b86c2af6c2a76c29e6c,
        0x2966c28e6c2856c27d6c2756c26d6c2656c25c6c2546c24d6c2456c23d6c2356,
        0xc22d6c2266c21e6c2166c20f6c2076c2006c1f86c1f16c1ea6c1e36c1db6c1d4,
        0x6c1cd6c1c66c1bf6c1b86c1b16c1ab6c1a46c19d6c1966c1906c1896c1836c17,
        0xc6c1766c1706c1696c1636c15d6c1576c1516c14b6c1456c13f6c1396c1336c1,
        0x2d6c1286c1226c11c6c1176c1116c10c6c1066c1016c0fc6c0f66c0f16c0ec6c,
        0x0e76c0e26c0dd6c0d86c0d36c0ce6c0ca6c0c56c0c06c0bc6c0b76c0b36c0ae6,
        0xc0aa6c0a66c0a16c09d6c0996c0956c0916c08d6c0896c0856c0816c07d6c079,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c0406c03d6c03a6c0386c0356c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 192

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
        checkHeight grid (reachTick 144 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 192 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 192 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 192 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 192 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 192 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 192 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P192
