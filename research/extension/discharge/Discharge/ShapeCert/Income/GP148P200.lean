import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff879fde79fb479f7a79f2f79ed679e6c79df579d7179cdf79c4079b9,
        0x779ae379a247995c7988d797b5796d7795f3795087941a793277923079136790,
        0x3978f3b78e3a78d3978c3578b3278a2e7892a78826787237861f7851d7841c78,
        0x31c7821d7811f7802377f2877e3077d3877c4377b4f77a5d7796d7787f777927,
        0x76a8775c0774da773f57731377232771547707876f9d76ec576dee76d1a76c47,
        0x76b7676aa7769da7690f768467677e766b9765f57653376472763b4762f77623,
        0xb76182760ca7601475f5f75eac75dfa75d4a75c9b75bee75b4375a98759f0759,
        0x48758a2757fe7575b756b97561875579754db7543e753a37530975270751d875,
        0x142750ac7501874f8574ef374e6274dd274d4374cb674c2974b9d74b1374a897,
        0x4a0174979748f37486d747e874765746e274660745df7455f744df74461743e3,
        0x74367742eb74270741f67417c741047408c7401573f9e73f2973eb473e4073dc,
        0xd73d5a73ce873c7773c0773b9773b2873ab973a4c739df73972739067389b738,
        0x31737c77375e736f57368d73626735bf73558734f37348e73429733c57336273,
        0x2ff7329d7323b731da7317973119730b97305a72ffb72f9d72f3f72ee272e857,
        0x2e2972dce72d7272d1872cbd72c6472c0a72bb172b5972b0172aa972a52729fb,
        0x729a57294f728fa728a572850727fc727a87275572702726af7265d7260b725b,
        0xa7256972518724c87247872429723d97238b7233c722ee722a07225372206721,
        0xb97216d72121720d57208a7203f71ff471faa71f6071f1671ecd71e8471e3b71,
        0xdf371dab71d6371d1c71cd471c8e71c4771c0171bbb71b7571b3071aea71aa67,
        0x1a6171a1d719d971995719527190f718cc718897184771805717c37178171740,
        0x716ff716be7167e7163d715fd715be7157e7153f71500714c171482714447140,
        0x6713c87138b7134d71310712d3712977125a7121e711e2711a67116b7112f710,
        0xf4710b97107f710447100a70fd070f9670f5d70f2370eea70eb170e7870e4070,
        0xe0770dcf70d9770d6070d2870cf170cba70c8370c4c70c1570bdf70ba970b737,
        0x0b3d70b0770ad270a9c70a6770a32709fe709c970995709617092d708f9708c5,
        0x708927085e7082b707f8707c570793707607072e706fc706ca70698706677063,
        0x570604705d3705a2705717054070510704e0704af7047f7044f70420703f0703,
        0xc170392703627033370305702d6702a8702797024b7021d701ef701c17019470,
        0x166701397010c700df700b270085700587002c6ffff6ffd36ffa76ff7b6ff4f6,
        0xff246fef86fecd6fea26fe766fe4b6fe216fdf66fdcb6fda16fd766fd4c6fd22,
        0x6fcf86fcce6fca56fc7b6fc526fc286fbff6fbd66fbad6fb846fb5b6fb336fb0,
        0xa6fae26faba6fa926fa6a6fa426fa1a6f9f26f9cb6f9a36f97c6f9556f92e6f9,
        0x076f8e06f8b96f8936f86c6f8466f8206f7fa6f7d36f7ae6f7886f7626f73c6f,
        0x7176f6f26f6cc6f6a76f6826f65d6f6386f6136f5ef6f5ca6f5a66f5826f55d6,
        0xf5396f5156f4f16f4cd6f4aa6f4866f4636f43f6f41c6f3f96f3d66f3b36f390,
        0x6f36d6f34a6f3286f3056f2e36f2c06f29e6f27c6f25a6f2386f2166f1f46f1d,
        0x36f1b16f1906f16e6f14d6f12c6f10b6f0ea6f0c96f0a86f0876f0676f0466f0,
        0x266f0066efe56efc56efa56ef856ef656ef456ef266ef066eee66eec76eea76e,
        0xe886ee696ee4a6ee2b6ee0c6eded6edce6edb06ed916ed726ed546ed366ed176,
        0xecf96ecdb6ecbd6ec9f6ec816ec636ec466ec286ec0b6ebed6ebd06ebb26eb95,
        0x6eb786eb5b6eb3e6eb216eb046eae86eacb6eaae6ea926ea766ea596ea3d6ea2,
        0x16ea056e9e96e9cd6e9b16e9956e9796e95e6e9426e9276e90b6e8f06e8d56e8,
        0xb96e89e6e8836e8686e84d6e8326e8186e7fd6e7e26e7c86e7ad6e7936e7796e,
        0x75f6e7446e72a6e7106e6f66e6dc6e6c36e6a96e68f6e6766e65c6e6436e6296,
        0xe6106e5f76e5dd6e5c46e5ab6e5926e5796e5616e5486e52f6e5176e4fe6e4e5,
        0x6e4cd6e4b56e49c6e4846e46c6e4546e43c6e4246e40c6e3f46e3dd6e3c56e3a,
        0xd6e3966e37e6e3676e34f6e3386e3216e30a6e2f36e2dc6e2c56e2ae6e2976e2,
        0x806e2696e2536e23c6e2266e20f6e1f96e1e26e1cc6e1b66e1a06e18a6e1746e,
        0x15e6e1486e1326e11c6e1076e0f16e0db6e0c66e0b06e09b6e0866e0706e05b6,
        0xe0466e0316e01c6e0076dff26dfdd6dfc86dfb46df9f6df8b6df766df616df4d,
        0x6df396df246df106defc6dee86ded46dec06deac6de986de846de706de5d6de4,
        0x96de356de226de0e6ddfb6dde76ddd46ddc16ddae6dd9b6dd886dd756dd626dd,
        0x4f6dd3c6dd296dd166dd046dcf16dcde6dccc6dcb96dca76dc956dc826dc706d,
        0xc5e6dc4c6dc3a6dc286dc166dc046dbf26dbe06dbcf6dbbd6dbab6db9a6db886,
        0xdb776db656db546db436db326db206db0f6dafe6daed6dadc6dacb6dabb6daaa,
        0x6da996da886da786da676da576da466da366da256da156da056d9f56d9e46d9d,
        0x46d9c46d9b46d9a46d9946d9856d9756d9656d9566d9466d9366d9276d9176d9,
        0x086d8f96d8e96d8da6d8cb6d8bc6d8ad6d89e6d88f6d8806d8716d8626d8536d,
        0x8456d8366d8276d8196d80a6d7fc6d7ed6d7df6d7d16d7c26d7b46d7a66d7986,
        0xd78a6d77c6d76e6d7606d7526d7446d7376d7296d71b6d70e6d7006d6f36d6e5,
        0x6d6d86d6cb6d6bd6d6b06d6a36d6966d6896d67c6d66f6d6626d6556d6486d63,
        0xb6d62f6d6226d6156d6096d5fc6d5f06d5e36d5d76d5cb6d5be6d5b26d5a66d5,
        0x9a6d58e6d5826d5766d56a6d55e6d5526d5476d53b6d52f6d5246d5186d50d6d,
        0x5016d4f66d4ea6d4df6d4d46d4c96d4bd6d4b26d4a76d49c6d4916d4866d47b6,
        0xd4716d4666d45b6d4516d4466d43b6d4316d4266d41c6d4126d4076d3fd6d3f3,
        0x6d3e96d3df6d3d56d3cb6d3c16d3b76d3ad6d3a36d3996d3906d3866d37c6d37,
        0x36d3696d3606d3566d34d6d3446d33a6d3316d3286d31f6d3166d30d6d3046d2,
        0xfb6d2f26d2e96d2e16d2d86d2cf6d2c76d2be6d2b66d2ad6d2a56d29c6d2946d,
        0x28c6d2846d27b6d2736d26b6d2636d25b6d2536d24b6d2446d23c6d2346d22d6,
        0xd2256d21d6d2166d20e6d2076d2006d1f86d1f16d1ea6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1b96d1b26d1ab6d1a56d19e6d1976d1916d18a6d1846d17e6d17,
        0x76d1716d16b6d1656d15e6d1586d1526d14c6d1466d1416d13b6d1356d12f6d1,
        0x2a6d1246d11e6d1196d1136d10e6d1096d1036d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cc6d0c86d0c36d0be6d0ba6d0b56d0b16d0ad6,
        0xd0a86d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07c6d079,
        0x6d0756d0716d06e6d06a6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffc79feb79fc979f9779f5479f0279ea179e3179db379d2779c8f79beb79b3,
        0xc79a83799c0798f47982079745796647957d794907939f792ab791b2790b778f,
        0xb978eba78db878cb678bb278aaf789ab788a7787a3786a07859d7849c7839b78,
        0x29c7819d780a077fa577eab77db377cbd77bc877ad5779e4778f5778087771c7,
        0x76337754c7746777383772a2771c2770e57700a76f3076e5976d8376cb076bde,
        0x76b0e76a4076974768aa767e17671b7665676593764d2764137635576299761d,
        0xe761257606e75fb975f0575e5275da275cf275c4475b9875aed75a447599c758,
        0xf575850757ac7570975668755c87552a7548c753f075356752bc752247518d75,
        0x0f77506274fce74f3b74eaa74e1a74d8a74cfc74c6f74be374b5874ace74a457,
        0x49bd74936748b07482a747a674723746a17461f7459f7451f744a074422743a5,
        0x74329742ad74233741b974140740c87405073fd973f6473eee73e7a73e0673d9,
        0x373d2173cb073c3f73bcf73b5f73af173a8273a15739a87393c738d173866737,
        0xfc7379273729736c173659735f27358b73525734c07345b733f7733937333073,
        0x2ce7326c7320a731a973149730e9730897302a72fcc72f6e72f1172eb472e577,
        0x2dfb72da072d4572cea72c9072c3772bde72b8572b2d72ad572a7e72a27729d0,
        0x7297a72924728cf7287a72826727d27277e7272b726d97268672634725e37259,
        0x172541724f0724a07245072401723b27236372315722c77227a7222c721e0721,
        0x9372147720fb720b0720657201a71fcf71f8571f3b71ef271ea971e6071e1771,
        0xdcf71d8771d3f71cf871cb171c6a71c2471bde71b9871b5271b0d71ac871a837,
        0x1a3f719fb719b77197371930718ed718aa7186871826717e4717a2717617171f,
        0x716de7169e7165d7161d715dd7159e7155e7151f714e0714a27146371425713e,
        0x7713a97136c7132f712f2712b5712787123c71200711c4711887114d71112710,
        0xd77109c710627102770fed70fb370f7970f4070f0770ece70e9570e5c70e2470,
        0xdeb70db370d7b70d4470d0c70cd570c9e70c6770c3070bfa70bc470b8e70b587,
        0x0b2270aec70ab770a8270a4d70a18709e3709af7097b7094770913708df708ab,
        0x708787084570812707df707ac7077a7074770715706e3706b17067f7064e7061,
        0xc705eb705ba705897055970528704f8704c770497704677043870408703d8703,
        0xa97037a7034b7031c702ed702bf70290702627023470206701d8701aa7017d70,
        0x14f70122700f5700c87009b7006f70042700166ffe96ffbd6ff916ff656ff3a6,
        0xff0e6fee36feb76fe8c6fe616fe366fe0b6fde16fdb66fd8c6fd616fd376fd0d,
        0x6fce36fcb96fc906fc666fc3d6fc146fbea6fbc16fb996fb706fb476fb1f6faf,
        0x66face6faa66fa7e6fa566fa2e6fa066f9df6f9b76f9906f9696f9416f91a6f8,
        0xf46f8cd6f8a66f8806f8596f8336f80d6f7e76f7c16f79b6f7756f74f6f72a6f,
        0x7046f6df6f6ba6f6956f6706f64b6f6266f6016f5dd6f5b86f5946f56f6f54b6,
        0xf5276f5036f4df6f4bc6f4986f4746f4516f42e6f40a6f3e76f3c46f3a16f37e,
        0x6f35c6f3396f3166f2f46f2d26f2af6f28d6f26b6f2496f2276f2056f1e46f1c,
        0x26f1a16f17f6f15e6f13d6f11b6f0fa6f0d96f0b96f0986f0776f0576f0366f0,
        0x166eff56efd56efb56ef956ef756ef556ef356ef166eef66eed76eeb76ee986e,
        0xe796ee596ee3a6ee1b6edfc6edde6edbf6eda06ed826ed636ed456ed266ed086,
        0xecea6eccc6ecae6ec906ec726ec556ec376ec196ebfc6ebde6ebc16eba46eb87,
        0x6eb6a6eb4d6eb306eb136eaf66ead96eabd6eaa06ea846ea676ea4b6ea2f6ea1,
        0x36e9f76e9db6e9bf6e9a36e9876e96b6e9506e9346e9196e8fd6e8e26e8c76e8,
        0xac6e8916e8766e85b6e8406e8256e80a6e7f06e7d56e7bb6e7a06e7866e76c6e,
        0x7516e7376e71d6e7036e6e96e6cf6e6b66e69c6e6826e6696e64f6e6366e61d6,
        0xe6036e5ea6e5d16e5b86e59f6e5866e56d6e5546e53b6e5236e50a6e4f26e4d9,
        0x6e4c16e4a96e4906e4786e4606e4486e4306e4186e4006e3e86e3d16e3b96e3a,
        0x16e38a6e3726e35b6e3446e32c6e3156e2fe6e2e76e2d06e2b96e2a26e28b6e2,
        0x756e25e6e2476e2316e21a6e2046e1ee6e1d76e1c16e1ab6e1956e17f6e1696e,
        0x1536e13d6e1276e1116e0fc6e0e66e0d16e0bb6e0a66e0906e07b6e0666e0516,
        0xe03c6e0276e0126dffd6dfe86dfd36dfbe6dfa96df956df806df6c6df576df43,
        0x6df2f6df1a6df066def26dede6deca6deb66dea26de8e6de7a6de666de536de3,
        0xf6de2c6de186de056ddf16ddde6ddcb6ddb76dda46dd916dd7e6dd6b6dd586dd,
        0x456dd326dd206dd0d6dcfa6dce86dcd56dcc36dcb06dc9e6dc8c6dc796dc676d,
        0xc556dc436dc316dc1f6dc0d6dbfb6dbe96dbd76dbc66dbb46dba36db916db806,
        0xdb6e6db5d6db4b6db3a6db296db186db076daf66dae56dad46dac36dab26daa1,
        0x6da916da806da6f6da5f6da4e6da3e6da2e6da1d6da0d6d9fd6d9ec6d9dc6d9c,
        0xc6d9bc6d9ac6d99c6d98d6d97d6d96d6d95d6d94e6d93e6d92f6d91f6d9106d9,
        0x006d8f16d8e26d8d26d8c36d8b46d8a56d8966d8876d8786d8696d85b6d84c6d,
        0x83d6d82f6d8206d8116d8036d7f46d7e66d7d86d7c96d7bb6d7ad6d79f6d7916,
        0xd7836d7756d7676d7596d74b6d73e6d7306d7226d7156d7076d6f96d6ec6d6df,
        0x6d6d16d6c46d6b76d6a96d69c6d68f6d6826d6756d6686d65b6d64f6d6426d63,
        0x56d6286d61c6d60f6d6036d5f66d5ea6d5dd6d5d16d5c56d5b86d5ac6d5a06d5,
        0x946d5886d57c6d5706d5646d5586d54c6d5416d5356d5296d51e6d5126d5076d,
        0x4fb6d4f06d4e56d4d96d4ce6d4c36d4b86d4ad6d4a26d4976d48c6d4816d4766,
        0xd46b6d4616d4566d44b6d4416d4366d42c6d4216d4176d40c6d4026d3f86d3ee,
        0x6d3e46d3da6d3d06d3c66d3bc6d3b26d3a86d39e6d3946d38b6d3816d3786d36,
        0xe6d3646d35b6d3526d3486d33f6d3366d32d6d3236d31a6d3116d3086d2ff6d2,
        0xf76d2ee6d2e56d2dc6d2d46d2cb6d2c26d2ba6d2b16d2a96d2a06d2986d2906d,
        0x2886d27f6d2776d26f6d2676d25f6d2576d24f6d2486d2406d2386d2306d2296,
        0xd2216d21a6d2126d20b6d2036d1fc6d1f56d1ee6d1e66d1df6d1d86d1d16d1ca,
        0x6d1c36d1bc6d1b66d1af6d1a86d1a16d19b6d1946d18e6d1876d1816d17a6d17,
        0x46d16e6d1686d1616d15b6d1556d14f6d1496d1436d13e6d1386d1326d12c6d1,
        0x276d1216d11c6d1166d1116d10b6d1066d1016d0fb6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d36d0cf6d0ca6d0c56d0c16d0bc6d0b86d0b36d0af6d0aa6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05c6d0586d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 200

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
        checkHeight grid (reachTick 148 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 200 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 200 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 200 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 200 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 200 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 200 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P200
