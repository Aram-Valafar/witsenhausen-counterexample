import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffd77ff377fe477fce77fb177f8f77f6777f3977f0577ecb77e8c77e4,
        0x777dfe77dae77d5a77d0177ca477c4277bdc77b7177b0377a9177a1c779a3779,
        0x26778a777825777a0777187768e7760277574774e377451773bd773287729177,
        0x1f977160770c67702a76f8e76ef276e5476db676d1776c7876bd976b3976a997,
        0x69f976959768ba768197677a766da7663a7659b764fc7645e763c07632276284,
        0x761e77614b760af7601375f7875ede75e4475dab75d1375c7b75be475b4d75ab,
        0x775a227598d758f975866757d475742756b175621755927550375475753e8753,
        0x5b752cf75244751ba75130750a77501f74f9874f1274e8c74e0774d8274cff74,
        0xc7c74bf974b7874af774a77749f874979748fb7487e74801747867470a746907,
        0x46167459d74525744ad74436743bf7434a742d574260741ec741797410674094,
        0x7402373fb273f4273ed373e6473df573d8873d1b73cae73c4273bd773b6c73b0,
        0x273a9873a2f739c67395e738f77389073829737c37375e736f97369573631735,
        0xce7356b73508734a773445733e47338473324732c57326673208731aa7314c73,
        0x0ef730927303672fdb72f7f72f2572eca72e7072e1772dbe72d6572d0d72cb57,
        0x2c5d72c0672bb072b5a72b0472aae72a5972a05729b17295d72909728b672864,
        0x72811727bf7276e7271c726cc7267b7262b725db7258c7253d724ee724a07245,
        0x272404723b6723697231d722d07228472239721ed721a2721577210d720c3720,
        0x797202f71fe671f9d71f5571f0c71ec471e7d71e3571dee71da771d6171d1a71,
        0xcd471c8f71c4971c0471bbf71b7b71b3671af271aaf71a6b71a28719e5719a27,
        0x19607191e718dc7189a7185871817717d6717967175571715716d57169571656,
        0x71617715d8715997155b7151c714de714a07146371425713e8713ab7136f7133,
        0x2712f6712ba7127e7124371207711cc71191711567111c710e2710a87106e710,
        0x3470ffa70fc170f8870f4f70f1770ede70ea670e6e70e3670dfe70dc770d8f70,
        0xd5870d2170ceb70cb470c7e70c4770c1170bdc70ba670b7170b3b70b0670ad17,
        0x0a9d70a6870a34709ff709cb709987096470930708fd708ca708977086470831,
        0x707ff707cd7079a707687073770705706d3706a270671706407060f705de705a,
        0xe7057d7054d7051d704ed704bd7048d7045e7042f703ff703d0703a270373703,
        0x4470316702e7702b97028b7025d7023070202701d5701a77017a7014d7012070,
        0x0f3700c77009a7006e70042700166ffea6ffbe6ff926ff676ff3b6ff106fee56,
        0xfeba6fe8f6fe646fe3a6fe0f6fde56fdbb6fd906fd666fd3d6fd136fce96fcc0,
        0x6fc966fc6d6fc446fc1b6fbf26fbc96fba16fb786fb506fb276faff6fad76faa,
        0xf6fa886fa606fa386fa116f9e96f9c26f99b6f9746f94d6f9266f9006f8d96f8,
        0xb36f88c6f8666f8406f81a6f7f46f7ce6f7a96f7836f75e6f7386f7136f6ee6f,
        0x6c96f6a46f67f6f65a6f6366f6116f5ed6f5c96f5a46f5806f55c6f5386f5146,
        0xf4f16f4cd6f4aa6f4866f4636f4406f41d6f3fa6f3d76f3b46f3916f36f6f34c,
        0x6f32a6f3076f2e56f2c36f2a16f27f6f25d6f23b6f21a6f1f86f1d76f1b56f19,
        0x46f1736f1526f1316f1106f0ef6f0ce6f0ae6f08d6f06d6f04c6f02c6f00c6ef,
        0xec6efcc6efac6ef8c6ef6c6ef4c6ef2d6ef0d6eeee6eecf6eeaf6ee906ee716e,
        0xe526ee336ee146edf66edd76edb86ed9a6ed7c6ed5d6ed3f6ed216ed036ece56,
        0xecc76eca96ec8b6ec6e6ec506ec336ec156ebf86ebdb6ebbd6eba06eb836eb66,
        0x6eb496eb2d6eb106eaf36ead76eaba6ea9e6ea826ea656ea496ea2d6ea116e9f,
        0x56e9d96e9be6e9a26e9866e96b6e94f6e9346e9186e8fd6e8e26e8c76e8ac6e8,
        0x916e8766e85b6e8406e8266e80b6e7f16e7d66e7bc6e7a16e7876e76d6e7536e,
        0x7396e71f6e7056e6eb6e6d26e6b86e69e6e6856e66b6e6526e6396e61f6e6066,
        0xe5ed6e5d46e5bb6e5a26e5896e5706e5586e53f6e5276e50e6e4f66e4dd6e4c5,
        0x6e4ad6e4956e47c6e4646e44c6e4356e41d6e4056e3ed6e3d66e3be6e3a66e38,
        0xf6e3786e3606e3496e3326e31b6e3046e2ed6e2d66e2bf6e2a86e2916e27b6e2,
        0x646e24e6e2376e2216e20a6e1f46e1de6e1c86e1b26e19c6e1866e1706e15a6e,
        0x1446e12e6e1196e1036e0ed6e0d86e0c26e0ad6e0986e0836e06d6e0586e0436,
        0xe02e6e0196e0046dff06dfdb6dfc66dfb16df9d6df886df746df5f6df4b6df37,
        0x6df236df0e6defa6dee66ded26debe6deaa6de976de836de6f6de5c6de486de3,
        0x46de216de0e6ddfa6dde76ddd46ddc06ddad6dd9a6dd876dd746dd616dd4f6dd,
        0x3c6dd296dd166dd046dcf16dcdf6dccc6dcba6dca86dc956dc836dc716dc5f6d,
        0xc4d6dc3b6dc296dc176dc056dbf36dbe26dbd06dbbe6dbad6db9b6db8a6db786,
        0xdb676db566db446db336db226db116db006daef6dade6dacd6dabd6daac6da9b,
        0x6da8a6da7a6da696da596da486da386da286da186da076d9f76d9e76d9d76d9c,
        0x76d9b76d9a76d9976d9886d9786d9686d9596d9496d9396d92a6d91b6d90b6d8,
        0xfc6d8ed6d8dd6d8ce6d8bf6d8b06d8a16d8926d8836d8746d8666d8576d8486d,
        0x83a6d82b6d81c6d80e6d7ff6d7f16d7e36d7d56d7c66d7b86d7aa6d79c6d78e6,
        0xd7806d7726d7646d7566d7496d73b6d72d6d7206d7126d7056d6f76d6ea6d6dc,
        0x6d6cf6d6c26d6b56d6a76d69a6d68d6d6806d6736d6666d65a6d64d6d6406d63,
        0x36d6276d61a6d60d6d6016d5f56d5e86d5dc6d5cf6d5c36d5b76d5ab6d59f6d5,
        0x936d5876d57b6d56f6d5636d5576d54b6d5406d5346d5296d51d6d5126d5066d,
        0x4fb6d4ef6d4e46d4d96d4ce6d4c26d4b76d4ac6d4a16d4966d48b6d4816d4766,
        0xd46b6d4606d4566d44b6d4416d4366d42c6d4216d4176d40d6d4026d3f86d3ee,
        0x6d3e46d3da6d3d06d3c66d3bc6d3b26d3a86d39e6d3956d38b6d3816d3786d36,
        0xe6d3656d35c6d3526d3496d3406d3366d32d6d3246d31b6d3126d3096d3006d2,
        0xf76d2ee6d2e66d2dd6d2d46d2cc6d2c36d2bb6d2b26d2aa6d2a16d2996d2916d,
        0x2896d2806d2786d2706d2686d2606d2586d2506d2496d2416d2396d2316d22a6,
        0xd2226d21b6d2136d20c6d2056d1fd6d1f66d1ef6d1e86d1e06d1d96d1d26d1cb,
        0x6d1c46d1be6d1b76d1b06d1a96d1a36d19c6d1966d18f6d1896d1826d17c6d17,
        0x56d16f6d1696d1636d15d6d1576d1516d14b6d1456d13f6d1396d1336d12e6d1,
        0x286d1236d11d6d1176d1126d10d6d1076d1026d0fd6d0f86d0f36d0ed6d0e86d,
        0x0e36d0df6d0da6d0d56d0d06d0cb6d0c76d0c26d0be6d0b96d0b56d0b06d0ac6,
        0xd0a86d0a36d09f6d09b6d0976d0936d08f6d08b6d0876d0836d07f6d07c6d078,
        0x6d0746d0716d06d6d06a6d0676d0636d0606d05d6d05a6d0566d0536d0506d04,
        0xd6d04a6d0486d0456d0426d03f6d03d6d03a6d0386d0356d0336d0306d02e6d0,
        0x2c6d02a6d0286d0256d0236d0216d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0076d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffe77ff877feb77fd977fbf77fa077f7b77f5077f1f77ee877eab77e6a77e2,
        0x277dd677d8477d2e77cd377c7377c0f77ba777b3a77aca77a56779df77964778,
        0xe677866777e27775c776d377648775ba7752b7749a7740777372772dc7724577,
        0x1ac771137707876fdc76f3f76ea276e0476d6676cc776c2876b8976ae976a497,
        0x69a97690976869767c97672a7668a765eb7654b764ad7640e76370762d376235,
        0x76199760fc7606175fc675f2b75e9175df775d5f75cc675c2f75b9875b0275a6,
        0xc759d775943758b07581d7578b756fa75669755d97554a754bc7542e753a1753,
        0x1575289751ff75175750ec7506374fdc74f5574ece74e4974dc474d4074cbd74,
        0xc3a74bb874b3774ab774a37749b87493a748bc74840747c374748746cd746537,
        0x45da74561744e974471743fa743847430f7429a74226741b27413f740cd7405b,
        0x73feb73f7a73f0a73e9b73e2c73dbe73d5173ce473c7873c0c73ba173b3773ac,
        0xd73a63739fa739927392a738c37385c737f6737907372b736c773663735ff735,
        0x9c73539734d77347673415733b473354732f57329573237731d87317b7311d73,
        0x0c1730647300872fad72f5272ef772e9d72e4372dea72d9172d3972ce172c897,
        0x2c3272bdb72b8572b2f72ad972a8472a2f729db7298772933728e07288d7283a,
        0x727e87279672745726f4726a37265372603725b37256472515724c7724787242,
        0xb723dd7239072343722f6722aa7225e72213721c87217d72132720e87209e720,
        0x547200b71fc271f7971f3071ee871ea071e5971e1271dcb71d8471d3d71cf771,
        0xcb271c6c71c2771be271b9d71b5971b1471ad071a8d71a4971a06719c3719817,
        0x193f718fd718bb7187971838717f7717b67177571735716f5716b57167671636,
        0x715f7715b87157a7153b714fd714bf714827144471407713ca7138d713507131,
        0x4712d87129c7126071225711ea711af7117471139710ff710c57108b71051710,
        0x1770fde70fa570f6c70f3370efa70ec270e8a70e5270e1a70de270dab70d7470,
        0xd3d70d0670ccf70c9970c6270c2c70bf670bc170b8b70b5670b2170aec70ab77,
        0x0a8270a4e70a1a709e5709b17097e7094a70917708e3708b07087d7084b70818,
        0x707e6707b3707817074f7071e706ec706bb706897065870627705f7705c67059,
        0x5705657053570505704d5704a5704767044670417703e8703b97038a7035b703,
        0x2d702ff702d0702a2702747024670219701eb701be7019170164701377010a70,
        0x0dd700b170084700587002c700006ffd46ffa86ff7c6ff516ff266fefa6fecf6,
        0xfea46fe7a6fe4f6fe246fdfa6fdd06fda56fd7b6fd516fd286fcfe6fcd46fcab,
        0x6fc826fc596fc2f6fc076fbde6fbb56fb8c6fb646fb3c6fb136faeb6fac36fa9,
        0xb6fa746fa4c6fa256f9fd6f9d66f9af6f9886f9616f93a6f9136f8ec6f8c66f8,
        0xa06f8796f8536f82d6f8076f7e16f7bc6f7966f7706f74b6f7266f7006f6db6f,
        0x6b66f6916f66d6f6486f6236f5ff6f5db6f5b66f5926f56e6f54a6f5266f5036,
        0xf4df6f4bb6f4986f4756f4516f42e6f40b6f3e86f3c56f3a36f3806f35d6f33b,
        0x6f3196f2f66f2d46f2b26f2906f26e6f24c6f22b6f2096f1e86f1c66f1a56f18,
        0x46f1626f1416f1206f0ff6f0df6f0be6f09d6f07d6f05c6f03c6f01c6effc6ef,
        0xdc6efbc6ef9c6ef7c6ef5c6ef3d6ef1d6eefe6eede6eebf6eea06ee816ee626e,
        0xe436ee246ee056ede66edc86eda96ed8b6ed6c6ed4e6ed306ed126ecf46ecd66,
        0xecb86ec9a6ec7c6ec5f6ec416ec246ec066ebe96ebcc6ebaf6eb926eb756eb58,
        0x6eb3b6eb1e6eb026eae56eac96eaac6ea906ea736ea576ea3b6ea1f6ea036e9e,
        0x76e9cb6e9b06e9946e9786e95d6e9416e9266e90b6e8f06e8d46e8b96e89e6e8,
        0x836e8696e84e6e8336e8186e7fe6e7e36e7c96e7af6e7946e77a6e7606e7466e,
        0x72c6e7126e6f86e6de6e6c56e6ab6e6916e6786e65f6e6456e62c6e6136e5fa6,
        0xe5e06e5c76e5ae6e5966e57d6e5646e54b6e5336e51a6e5026e4e96e4d16e4b9,
        0x6e4a16e4886e4706e4586e4406e4296e4116e3f96e3e16e3ca6e3b26e39b6e38,
        0x36e36c6e3556e33e6e3266e30f6e2f86e2e16e2ca6e2b46e29d6e2866e26f6e2,
        0x596e2426e22c6e2166e1ff6e1e96e1d36e1bd6e1a76e1916e17b6e1656e14f6e,
        0x1396e1236e10e6e0f86e0e36e0cd6e0b86e0a26e08d6e0786e0636e04e6e0396,
        0xe0246e00f6dffa6dfe56dfd06dfbc6dfa76df936df7e6df6a6df556df416df2d,
        0x6df196df046def06dedc6dec86deb46dea16de8d6de796de656de526de3e6de2,
        0xb6de176de046ddf16dddd6ddca6ddb76dda46dd916dd7e6dd6b6dd586dd456dd,
        0x326dd206dd0d6dcfb6dce86dcd56dcc36dcb16dc9e6dc8c6dc7a6dc686dc566d,
        0xc446dc326dc206dc0e6dbfc6dbea6dbd96dbc76dbb56dba46db926db816db706,
        0xdb5e6db4d6db3c6db2b6db1a6db096daf86dae76dad66dac56dab46daa36da93,
        0x6da826da726da616da516da406da306da206da0f6d9ff6d9ef6d9df6d9cf6d9b,
        0xf6d9af6d99f6d98f6d9806d9706d9606d9516d9416d9326d9226d9136d9046d8,
        0xf46d8e56d8d66d8c76d8b86d8a96d89a6d88b6d87c6d86d6d85e6d84f6d8416d,
        0x8326d8246d8156d8076d7f86d7ea6d7dc6d7cd6d7bf6d7b16d7a36d7956d7876,
        0xd7796d76b6d75d6d74f6d7426d7346d7266d7196d70b6d6fe6d6f06d6e36d6d6,
        0x6d6c86d6bb6d6ae6d6a16d6946d6876d67a6d66d6d6606d6536d6466d63a6d62,
        0xd6d6206d6146d6076d5fb6d5ee6d5e26d5d66d5c96d5bd6d5b16d5a56d5996d5,
        0x8d6d5816d5756d5696d55d6d5516d5466d53a6d52e6d5236d5176d50c6d5006d,
        0x4f56d4ea6d4de6d4d36d4c86d4bd6d4b26d4a76d49c6d4916d4866d47b6d4706,
        0xd4666d45b6d4506d4466d43b6d4316d4266d41c6d4126d4076d3fd6d3f36d3e9,
        0x6d3df6d3d56d3cb6d3c16d3b76d3ad6d3a36d39a6d3906d3866d37d6d3736d36,
        0xa6d3606d3576d34e6d3446d33b6d3326d3296d3206d3176d30e6d3056d2fc6d2,
        0xf36d2ea6d2e16d2d96d2d06d2c76d2bf6d2b66d2ae6d2a66d29d6d2956d28d6d,
        0x2846d27c6d2746d26c6d2646d25c6d2546d24d6d2456d23d6d2356d22e6d2266,
        0xd21f6d2176d2106d2086d2016d1fa6d1f26d1eb6d1e46d1dd6d1d66d1cf6d1c8,
        0x6d1c16d1ba6d1b36d1ad6d1a66d19f6d1996d1926d18c6d1856d17f6d1796d17,
        0x26d16c6d1666d1606d15a6d1546d14e6d1486d1426d13c6d1366d1316d12b6d1,
        0x256d1206d11a6d1156d10f6d10a6d1056d0ff6d0fa6d0f56d0f06d0eb6d0e66d,
        0x0e16d0dc6d0d76d0d26d0ce6d0c96d0c46d0c06d0bb6d0b76d0b26d0ae6d0aa6,
        0xd0a56d0a16d09d6d0996d0956d0916d08d6d0896d0856d0816d07e6d07a6d076,
        0x6d0736d06f6d06c6d0686d0656d0626d05e6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0436d0416d03e6d03b6d0396d0366d0346d0326d02f6d02d6d0,
        0x2b6d0296d0266d0246d0226d0206d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0116d0106d00f6d00d6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 192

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
        checkHeight grid (reachTick 148 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 192 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 192 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 192 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 192 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 192 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 192 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P192
