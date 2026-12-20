import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f57a7d57a79e7a7537a6f47a6827a5fc7a5667a4bf7a4077a3417a26,
        0xf7a1917a0a779fb279eb679db179ca779b9679a7f79965798487972879605794,
        0xe0793bb792957916f7904978f2378dfe78cdb78bb878a98789787885b7873f78,
        0x6267850f783fa782e7781d7780ca77fbe77eb677daf77cac77bab77aac779b07,
        0x78b7777c0776cc775da774ea773fd773137722b771457706276f8176ea276dc6,
        0x76cec76c1476b3e76a6b76999768ca767fd7673176668765a1764dc764187635,
        0x776297761d97611d7606375faa75ef375e3e75d8b75cd975c2975b7a75acd75a,
        0x2175977758cf7582875782756de7563b7559a754fa7545b753bd753217528675,
        0x1ed75154750bd7502874f9374eff74e6d74ddc74d4c74cbd74c2f74ba274b167,
        0x4a8b74a0274979748f17486b747e574760746dc7465a745d874557744d774457,
        0x743d97435c742df74263741e87416e740f57407c7400573f8e73f1873ea273e2,
        0xe73dba73d4773cd573c6373bf273b8273b1273aa373a35739c87395b738ef738,
        0x8373818737ae73744736db736737360b735a47353e734d8734727340d733a973,
        0x346732e2732807321e731bc7315b730fb7309b7303c72fdd72f7f72f2172ec37,
        0x2e6772e0a72dae72d5372cf872c9e72c4472bea72b9172b3972ae172a8972a32,
        0x729db729847292e728d9728847282f727db7278772734726e07268e7263c725e,
        0xa7259872547724f6724a67245672407723b7723697231a722cc7227e72231721,
        0xe4721977214b720ff720b3720687201d71fd271f8871f3e71ef471eab71e6171,
        0xe1971dd071d8871d4071cf971cb271c6b71c2471bde71b9871b5271b0d71ac87,
        0x1a8371a3e719fa719b6719737192f718ec718a97186671824717e2717a07175f,
        0x7171d716dc7169c7165b7161b715db7159b7155c7151c714dd7149f714607142,
        0x2713e4713a6713697132b712ee712b17127571238711fc711c07118471149711,
        0x0e710d3710987105d7102370fe870fae70f7570f3b70f0270ec970e9070e5770,
        0xe1e70de670dae70d7670d3e70d0770cd070c9870c6270c2b70bf470bbe70b887,
        0x0b5270b1c70ae670ab170a7c70a4770a12709dd709a970974709407090c708d8,
        0x708a5708717083e7080b707d8707a570773707407070e706dc706aa706787064,
        0x770615705e4705b3705827055170521704f0704c070490704607043070401703,
        0xd1703a2703737034370315702e6702b7702897025a7022c701fe701d0701a370,
        0x175701487011a700ed700c070093700677003a7000e6ffe16ffb56ff896ff5d6,
        0xff326ff066fedb6feaf6fe846fe596fe2e6fe036fdd86fdae6fd836fd596fd2f,
        0x6fd056fcdb6fcb16fc886fc5e6fc356fc0b6fbe26fbb96fb906fb676fb3f6fb1,
        0x66faee6fac66fa9d6fa756fa4d6fa256f9fe6f9d66f9af6f9876f9606f9396f9,
        0x126f8eb6f8c46f89e6f8776f8516f82a6f8046f7de6f7b86f7926f76c6f7476f,
        0x7216f6fc6f6d66f6b16f68c6f6676f6426f61d6f5f96f5d46f5af6f58b6f5676,
        0xf5436f51f6f4fb6f4d76f4b36f48f6f46c6f4486f4256f4026f3df6f3bb6f399,
        0x6f3766f3536f3306f30e6f2eb6f2c96f2a76f2846f2626f2406f21e6f1fd6f1d,
        0xb6f1b96f1986f1766f1556f1346f1136f0f26f0d16f0b06f08f6f06f6f04e6f0,
        0x2d6f00d6efed6efcd6efac6ef8c6ef6c6ef4d6ef2d6ef0d6eeee6eece6eeaf6e,
        0xe8f6ee706ee516ee326ee136edf46edd56edb66ed986ed796ed5b6ed3c6ed1e6,
        0xed006ece26ecc36eca56ec886ec6a6ec4c6ec2e6ec116ebf36ebd66ebb96eb9b,
        0x6eb7e6eb616eb446eb276eb0a6eaee6ead16eab46ea986ea7b6ea5f6ea436ea2,
        0x66ea0a6e9ee6e9d26e9b66e99b6e97f6e9636e9476e92c6e9116e8f56e8da6e8,
        0xbf6e8a36e8886e86d6e8526e8386e81d6e8026e7e76e7cd6e7b26e7986e77e6e,
        0x7636e7496e72f6e7156e6fb6e6e16e6c76e6ae6e6946e67a6e6616e6476e62e6,
        0xe6146e5fb6e5e26e5c96e5b06e5976e57e6e5656e54c6e5336e51b6e5026e4ea,
        0x6e4d16e4b96e4a16e4886e4706e4586e4406e4286e4106e3f86e3e06e3c96e3b,
        0x16e39a6e3826e36b6e3536e33c6e3256e30d6e2f66e2df6e2c86e2b16e29b6e2,
        0x846e26d6e2566e2406e2296e2136e1fc6e1e66e1d06e1b96e1a36e18d6e1776e,
        0x1616e14b6e1356e1206e10a6e0f46e0df6e0c96e0b46e09e6e0896e0746e05e6,
        0xe0496e0346e01f6e00a6dff56dfe06dfcb6dfb76dfa26df8d6df796df646df50,
        0x6df3c6df276df136deff6deeb6ded76dec26deaf6de9b6de876de736de5f6de4,
        0xc6de386de246de116ddfd6ddea6ddd76ddc36ddb06dd9d6dd8a6dd776dd646dd,
        0x516dd3e6dd2b6dd196dd066dcf36dce16dcce6dcbc6dca96dc976dc856dc726d,
        0xc606dc4e6dc3c6dc2a6dc186dc066dbf46dbe36dbd16dbbf6dbad6db9c6db8a6,
        0xdb796db676db566db456db346db226db116db006daef6dade6dacd6dabc6daac,
        0x6da9b6da8a6da7a6da696da586da486da386da276da176da076d9f66d9e66d9d,
        0x66d9c66d9b66d9a66d9966d9866d9776d9676d9576d9486d9386d9286d9196d9,
        0x0a6d8fa6d8eb6d8dc6d8cc6d8bd6d8ae6d89f6d8906d8816d8726d8636d8556d,
        0x8466d8376d8296d81a6d80c6d7fd6d7ef6d7e06d7d26d7c46d7b56d7a76d7996,
        0xd78b6d77d6d76f6d7616d7536d7466d7386d72a6d71d6d70f6d7016d6f46d6e6,
        0x6d6d96d6cc6d6be6d6b16d6a46d6976d68a6d67d6d6706d6636d6566d6496d63,
        0xc6d6306d6236d6166d60a6d5fd6d5f16d5e46d5d86d5cc6d5bf6d5b36d5a76d5,
        0x9b6d58f6d5836d5776d56b6d55f6d5536d5476d53c6d5306d5246d5196d50d6d,
        0x5026d4f66d4eb6d4e06d4d56d4c96d4be6d4b36d4a86d49d6d4926d4876d47c6,
        0xd4716d4676d45c6d4516d4476d43c6d4326d4276d41d6d4126d4086d3fe6d3f4,
        0x6d3e96d3df6d3d56d3cb6d3c16d3b76d3ad6d3a46d39a6d3906d3866d37d6d37,
        0x36d36a6d3606d3576d34e6d3446d33b6d3326d3296d31f6d3166d30d6d3046d2,
        0xfb6d2f36d2ea6d2e16d2d86d2d06d2c76d2be6d2b66d2ae6d2a56d29d6d2946d,
        0x28c6d2846d27c6d2746d26c6d2646d25c6d2546d24c6d2446d23c6d2356d22d6,
        0xd2256d21e6d2166d20f6d2076d2006d1f96d1f16d1ea6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1b96d1b26d1ac6d1a56d19e6d1986d1916d18b6d1846d17e6d17,
        0x76d1716d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d12f6d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1036d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cc6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a86d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07c6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7fb7a7e57a7b97a7797a7247a6bb7a63f7a5b17a5127a4637a3a47a2d87a1f,
        0xf7a11b7a02b79f3379e3379d2b79c1d79b09799f1798d6797b77969579571794,
        0x4d7932779201790db78fb478e8f78d6b78c4878b2778a07788e8787cc786b178,
        0x599784837836f7825e7814f7804377f3977e3177d2d77c2a77b2b77a2d779327,
        0x783a77745776527756177473773877729e771b7770d376ff176f1176e3476d58,
        0x76c7f76ba976ad476a01769317686376797766cc766047653e76479763b7762f,
        0x6762387617b760bf7600675f4e75e9875de475d3175c8075bd175b2375a77759,
        0xcc759237587b757d5757307568c755ea75549754aa7540c7536f752d47523975,
        0x1a0751097507274fdd74f4974eb674e2474d9374d0474c7574be874b5c74ad07,
        0x4a46749bd74935748ae74828747a27471e7469b7461874597745167449774418,
        0x7439a7431d742a174226741ab74131740b87404073fc973f5373edd73e6873df,
        0x473d8073d0e73c9c73c2a73bba73b4a73adb73a6c739fe7399173925738b9738,
        0x4e737e37377973710736a77363f735d8735717350b734a573440733db7337773,
        0x314732b17324f731ed7318c7312b730cb7306b7300c72fae72f5072ef272e957,
        0x2e3872ddc72d8172d2672ccb72c7172c1772bbe72b6572b0c72ab572a5d72a06,
        0x729af7295972904728ae7285972805727b17275d7270a726b77266572613725c,
        0x1725707251f724ce7247e7242e723df7239072341722f3722a5722577220a721,
        0xbd7217172125720d97208d7204271ff771fad71f6371f1971ecf71e8671e3d71,
        0xdf471dac71d6471d1d71cd571c8e71c4871c0171bbb71b7571b3071aea71aa57,
        0x1a6171a1c719d871994719517190d718ca718887184571803717c17177f7173e,
        0x716fd716bc7167b7163b715fb715bb7157b7153c714fd714be7147f714417140,
        0x3713c5713877134a7130d712d071293712567121a711de711a2711677112b710,
        0xf0710b57107a710407100570fcb70f9270f5870f1e70ee570eac70e7370e3b70,
        0xe0270dca70d9270d5a70d2370ceb70cb470c7d70c4670c0f70bd970ba370b6d7,
        0x0b3770b0170acc70a9670a6170a2c709f7709c37098e7095a70926708f2708bf,
        0x7088b7085870825707f2707bf7078c7075a70727706f5706c370691706607062,
        0xe705fd705cc7059b7056a7053970509704d8704a8704787044870418703e9703,
        0xb97038a7035b7032c702fd702ce702a0702727024370215701e7701ba7018c70,
        0x15e7013170104700d7700aa7007d70050700246fff86ffcb6ff9f6ff736ff476,
        0xff1c6fef06fec56fe9a6fe6e6fe436fe186fdee6fdc36fd996fd6e6fd446fd1a,
        0x6fcf06fcc66fc9c6fc736fc496fc206fbf76fbce6fba56fb7c6fb536fb2a6fb0,
        0x26fada6fab16fa896fa616fa396fa126f9ea6f9c26f99b6f9746f94d6f9256f8,
        0xff6f8d86f8b16f88a6f8646f83d6f8176f7f16f7cb6f7a56f77f6f7596f7346f,
        0x70e6f6e96f6c46f69f6f6796f6546f6306f60b6f5e66f5c26f59d6f5796f5556,
        0xf5316f50d6f4e96f4c56f4a16f47e6f45a6f4376f4136f3f06f3cd6f3aa6f387,
        0x6f3646f3426f31f6f2fc6f2da6f2b86f2956f2736f2516f22f6f20e6f1ec6f1c,
        0xa6f1a96f1876f1666f1456f1236f1026f0e16f0c06f0a06f07f6f05e6f03e6f0,
        0x1d6effd6efdd6efbc6ef9c6ef7c6ef5c6ef3d6ef1d6eefd6eede6eebe6ee9f6e,
        0xe806ee606ee416ee226ee036ede46edc66eda76ed886ed6a6ed4b6ed2d6ed0f6,
        0xecf16ecd26ecb46ec976ec796ec5b6ec3d6ec206ec026ebe56ebc76ebaa6eb8d,
        0x6eb706eb536eb366eb196eafc6eadf6eac36eaa66ea8a6ea6d6ea516ea356ea1,
        0x86e9fc6e9e06e9c46e9a86e98d6e9716e9556e93a6e91e6e9036e8e76e8cc6e8,
        0xb16e8966e87b6e8606e8456e82a6e80f6e7f56e7da6e7c06e7a56e78b6e7716e,
        0x7566e73c6e7226e7086e6ee6e6d46e6ba6e6a16e6876e66d6e6546e63a6e6216,
        0xe6086e5ef6e5d56e5bc6e5a36e58a6e5716e5596e5406e5276e50f6e4f66e4dd,
        0x6e4c56e4ad6e4946e47c6e4646e44c6e4346e41c6e4046e3ec6e3d56e3bd6e3a,
        0x56e38e6e3766e35f6e3486e3306e3196e3026e2eb6e2d46e2bd6e2a66e28f6e2,
        0x786e2626e24b6e2346e21e6e2086e1f16e1db6e1c56e1ae6e1986e1826e16c6e,
        0x1566e1406e12b6e1156e0ff6e0e96e0d46e0be6e0a96e0946e07e6e0696e0546,
        0xe03f6e02a6e0156e0006dfeb6dfd66dfc16dfac6df986df836df6f6df5a6df46,
        0x6df316df1d6df096def56dee16decd6deb96dea56de916de7d6de696de556de4,
        0x26de2e6de1b6de076ddf46dde06ddcd6ddba6dda76dd946dd806dd6d6dd5b6dd,
        0x486dd356dd226dd0f6dcfd6dcea6dcd76dcc56dcb36dca06dc8e6dc7c6dc696d,
        0xc576dc456dc336dc216dc0f6dbfd6dbeb6dbda6dbc86dbb66dba56db936db826,
        0xdb706db5f6db4d6db3c6db2b6db1a6db096daf86dae76dad66dac56dab46daa3,
        0x6da936da826da716da616da506da406da2f6da1f6da0f6d9fe6d9ee6d9de6d9c,
        0xe6d9be6d9ae6d99e6d98e6d97e6d96f6d95f6d94f6d9406d9306d9216d9116d9,
        0x026d8f36d8e36d8d46d8c56d8b66d8a76d8986d8896d87a6d86b6d85c6d84d6d,
        0x83f6d8306d8216d8136d8046d7f66d7e76d7d96d7cb6d7bd6d7ae6d7a06d7926,
        0xd7846d7766d7686d75a6d74d6d73f6d7316d7236d7166d7086d6fb6d6ed6d6e0,
        0x6d6d26d6c56d6b86d6ab6d69d6d6906d6836d6766d6696d65c6d6506d6436d63,
        0x66d6296d61d6d6106d6046d5f76d5eb6d5de6d5d26d5c66d5b96d5ad6d5a16d5,
        0x956d5896d57d6d5716d5656d5596d54d6d5426d5366d52a6d51f6d5136d5086d,
        0x4fc6d4f16d4e56d4da6d4cf6d4c46d4b96d4ae6d4a26d4976d48d6d4826d4776,
        0xd46c6d4616d4576d44c6d4416d4376d42c6d4226d4176d40d6d4036d3f96d3ee,
        0x6d3e46d3da6d3d06d3c66d3bc6d3b26d3a96d39f6d3956d38b6d3826d3786d36,
        0xf6d3656d35c6d3526d3496d3406d3366d32d6d3246d31b6d3126d3096d3006d2,
        0xf76d2ee6d2e56d2dd6d2d46d2cb6d2c36d2ba6d2b26d2a96d2a16d2996d2906d,
        0x2886d2806d2786d2706d2686d2606d2586d2506d2486d2406d2386d2316d2296,
        0xd2226d21a6d2126d20b6d2046d1fc6d1f56d1ee6d1e76d1e06d1d86d1d16d1ca,
        0x6d1c46d1bd6d1b66d1af6d1a86d1a26d19b6d1946d18e6d1876d1816d17b6d17,
        0x46d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1326d12d6d1,
        0x276d1216d11c6d1166d1116d10b6d1066d1016d0fc6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d46d0cf6d0ca6d0c56d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05c6d0586d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 202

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
        checkHeight grid (reachTick 148 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 202 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 202 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 202 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 202 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 202 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 202 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P202
