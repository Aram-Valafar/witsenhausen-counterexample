import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbdd7cb767cacc7c9e57c8c67c7797c5fc7c45e7c2a27c0cd7bee57bcf,
        0x27baf57b8f17b6e97b4e37b2dd7b0dd7aee07ace77aaf77a90e7a72c7a5517a3,
        0x7f7a1b579ff379e3a79c8779ade7993c797a3796107948679302791867901178,
        0xea278d3a78bd978a7d78927787d97868f7854a7840b782d27819d7806e77f427,
        0x7e1c77cfb77bde77ac4779b07789f77792776897758477483773857728a77193,
        0x7709f76faf76ec176dd776cef76c0a76b2976a4a7696e76894767bd766e87661,
        0x67654776479763ae762e67621f7615b7609975fd875f1a75e5e75da475cec75c,
        0x3575b8175ace75a1d7596d758c0758147576a756c17561a75574754d07542e75,
        0x38d752ed7524f751b2751167507c74fe474f4c74eb674e2174d8d74cfb74c697,
        0x4bd974b4a74abc74a30749a47491a748907480874781746fa74675745f17456d,
        0x744eb7446a743e97436a742eb7426d741f174175740fa7407f7400673f8d73f1,
        0x673e9f73e2973db373d3f73ccb73c5873be673b7473b0473a9373a24739b5739,
        0x48738da7386e73802737967372c736c273659735f07358873520734ba7345373,
        0x3ee7338973324732c07325d731fa7319873137730d6730757301572fb672f577,
        0x2ef872e9a72e3d72de072d8472d2872ccd72c7272c1772bbd72b6472b0b72ab2,
        0x72a5a72a02729ab72954728fe728a872853727fe727a97275572701726ae7265,
        0xb72608725b67256472513724c27247272421723d27238272333722e472296722,
        0x48721fa721ad7216072114720c87207c7203071fe571f9a71f5071f0671ebc71,
        0xe7271e2971de071d9871d4f71d0771cc071c7971c3271beb71ba471b5e71b197,
        0x1ad371a8e71a4971a04719c07197c71938718f5718b27186f7182c717ea717a7,
        0x7176671724716e3716a27166171620715e0715a07156071521714e1714a27146,
        0x471425713e7713a97136b7132d712f0712b37127671239711fd711c171185711,
        0x497110e710d2710977105c7102270fe770fad70f7370f3a70f0070ec770e8e70,
        0xe5570e1c70de370dab70d7370d3b70d0470ccc70c9570c5e70c2770bf070bba7,
        0x0b8370b4d70b1770ae170aac70a7670a4170a0c709d7709a37096e7093a70906,
        0x708d27089e7086b7083770804707d17079e7076c7073970707706d5706a27067,
        0x17063f7060d705dc705ab7057a7054970518704e8704b7704877045770427703,
        0xf7703c870398703697033a7030b702dc702ad7027f7025170222701f4701c670,
        0x1987016b7013d70110700e3700b6700897005c7002f700036ffd66ffaa6ff7e6,
        0xff526ff266fefb6fecf6fea46fe786fe4d6fe226fdf76fdcd6fda26fd786fd4d,
        0x6fd236fcf96fccf6fca56fc7b6fc526fc286fbff6fbd66fbad6fb846fb5b6fb3,
        0x26fb0a6fae16fab96fa916fa686fa406fa196f9f16f9c96f9a26f97a6f9536f9,
        0x2c6f9056f8de6f8b76f8906f86a6f8436f81d6f7f76f7d16f7aa6f7856f75f6f,
        0x7396f7136f6ee6f6c96f6a36f67e6f6596f6346f60f6f5eb6f5c66f5a26f57d6,
        0xf5596f5356f5116f4ed6f4c96f4a56f4816f45e6f43a6f4176f3f36f3d06f3ad,
        0x6f38a6f3676f3456f3226f2ff6f2dd6f2ba6f2986f2766f2546f2326f2106f1e,
        0xe6f1cc6f1ab6f1896f1686f1476f1256f1046f0e36f0c26f0a16f0816f0606f0,
        0x3f6f01f6effe6efde6efbe6ef9e6ef7e6ef5e6ef3e6ef1e6eefe6eedf6eebf6e,
        0xea06ee806ee616ee426ee236ee046ede56edc66eda76ed896ed6a6ed4c6ed2d6,
        0xed0f6ecf16ecd36ecb56ec976ec796ec5b6ec3d6ec206ec026ebe46ebc76ebaa,
        0x6eb8d6eb6f6eb526eb356eb186eafb6eadf6eac26eaa56ea896ea6c6ea506ea3,
        0x46ea186e9fb6e9df6e9c36e9a76e98c6e9706e9546e9396e91d6e9026e8e66e8,
        0xcb6e8b06e8956e87a6e85f6e8446e8296e80e6e7f36e7d96e7be6e7a46e7896e,
        0x76f6e7556e73a6e7206e7066e6ec6e6d26e6b96e69f6e6856e66c6e6526e6386,
        0xe61f6e6066e5ec6e5d36e5ba6e5a16e5886e56f6e5566e53e6e5256e50c6e4f4,
        0x6e4db6e4c36e4aa6e4926e47a6e4626e44a6e4326e41a6e4026e3ea6e3d26e3b,
        0xa6e3a36e38b6e3746e35c6e3456e32e6e3166e2ff6e2e86e2d16e2ba6e2a36e2,
        0x8c6e2766e25f6e2486e2326e21b6e2056e1ee6e1d86e1c26e1ab6e1956e17f6e,
        0x1696e1536e13d6e1276e1126e0fc6e0e66e0d16e0bb6e0a66e0906e07b6e0666,
        0xe0516e03b6e0266e0116dffc6dfe76dfd36dfbe6dfa96df946df806df6b6df57,
        0x6df426df2e6df1a6df056def16dedd6dec96deb56dea16de8d6de796de666de5,
        0x26de3e6de2b6de176de046ddf06dddd6ddc96ddb66dda36dd906dd7d6dd6a6dd,
        0x576dd446dd316dd1e6dd0c6dcf96dce66dcd46dcc16dcaf6dc9c6dc8a6dc786d,
        0xc666dc536dc416dc2f6dc1d6dc0b6dbf96dbe86dbd66dbc46dbb26dba16db8f6,
        0xdb7e6db6c6db5b6db4a6db386db276db166db056daf46dae36dad26dac16dab0,
        0x6da9f6da8f6da7e6da6d6da5d6da4c6da3c6da2b6da1b6da0b6d9fa6d9ea6d9d,
        0xa6d9ca6d9ba6d9aa6d99a6d98a6d97a6d96b6d95b6d94b6d93c6d92c6d91d6d9,
        0x0d6d8fe6d8ef6d8df6d8d06d8c16d8b26d8a36d8946d8856d8766d8676d8586d,
        0x8496d83b6d82c6d81d6d80f6d8006d7f26d7e36d7d56d7c76d7b96d7aa6d79c6,
        0xd78e6d7806d7726d7646d7566d7496d73b6d72d6d71f6d7126d7046d6f76d6e9,
        0x6d6dc6d6ce6d6c16d6b46d6a76d69a6d68c6d67f6d6726d6656d6596d64c6d63,
        0xf6d6326d6256d6196d60c6d6006d5f36d5e76d5da6d5ce6d5c26d5b56d5a96d5,
        0x9d6d5916d5856d5796d56d6d5616d5556d54a6d53e6d5326d5266d51b6d50f6d,
        0x5046d4f86d4ed6d4e26d4d66d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4686d45e6d4536d4486d43e6d4336d4296d41e6d4146d40a6d3ff6d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39b6d3916d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3456d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2d96d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2956d,
        0x28d6d2856d27d6d2756d26d6d2646d25d6d2556d24d6d2456d23d6d2356d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1f96d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d1196d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbef7cba97cb217ca587c9547c81d7c6b87c52a7c37d7c1b47bfd57bde87bbe,
        0xf7b9ee7b7e87b5e17b3dc7b1d97afda7addf7abeb7a9ff7a81a7a63b7a4657a2,
        0x977a0d179f1379d5e79bb079a0a7986d796d779549793c279242790c978f5878,
        0xdec78c8878b29789d17887e78732785eb784a97836d782367810477fd777eae7,
        0x7d8a77c6b77b5077a3977926778177770d776067750277403773077720e77118,
        0x7702676f3776e4b76d6276c7c76b9976ab9769db7690076828767527667f765a,
        0xe764df764137634976282761bc760f97603875f7975ebc75e0075d4775c9075b,
        0xda75b2775a75759c57591675869757be757157566d755c7755227547f753dd75,
        0x33c7529e7520075164750c97503074f9874f0174e6b74dd774d4474cb274c217,
        0x4b9274b0374a76749ea7495f748d57484c747c47473d746b774633745af7452c,
        0x744aa74429743a97432a742ac7422f741b274137740bc7404273fca73f5173ed,
        0xa73e6473dee73d7973d0573c9173c1f73bad73b3c73acb73a5c739ed7397e739,
        0x11738a473838737cc73761736f77368d73624735bc73554734ed734867342073,
        0x3bb73356732f27328f7322c731c97316773106730a57304572fe572f8672f277,
        0x2ec972e6c72e0f72db272d5672cfa72c9f72c4472bea72b9072b3772ade72a86,
        0x72a2e729d77298072929728d37287d72828727d37277f7272b726d7726847263,
        0x2725df7258d7253c724eb7249a72449723f9723aa7235a7230c722bd7226f722,
        0x21721d4721877213a720ee720a2720567200b71fc071f7571f2b71ee171e9771,
        0xe4d71e0471dbc71d7371d2b71ce471c9c71c5571c0e71bc871b8171b3b71af67,
        0x1ab071a6b71a27719e27199e7195a71916718d3718907184d7180b717c871786,
        0x7174571703716c2716817164071600715c0715807154071501714c2714837144,
        0x471406713c87138a7134c7130f712d171294712587121b711df711a371167711,
        0x2b710f0710b57107a7103f7100570fca70f9070f5670f1d70ee370eaa70e7170,
        0xe3870e0070dc770d8f70d5770d1f70ce870cb070c7970c4270c0b70bd570b9e7,
        0x0b6870b3270afc70ac770a9170a5c70a27709f2709bd709897095470920708ec,
        0x708b870885708517081e707eb707b8707857075270720706ee706bb7068a7065,
        0x870626705f5705c370592705617053170500704d07049f7046f7043f7040f703,
        0xe0703b0703817035270322702f4702c57029670268702397020b701dd701af70,
        0x1827015470127700f9700cc7009f7007270046700196ffed6ffc06ff946ff686,
        0xff3c6ff106fee56feb96fe8e6fe636fe386fe0d6fde26fdb76fd8d6fd626fd38,
        0x6fd0e6fce46fcba6fc906fc676fc3d6fc146fbea6fbc16fb986fb6f6fb476fb1,
        0xe6faf56facd6faa56fa7c6fa546fa2c6fa056f9dd6f9b56f98e6f9676f93f6f9,
        0x186f8f16f8ca6f8a46f87d6f8566f8306f80a6f7e46f7bd6f7976f7726f74c6f,
        0x7266f7016f6db6f6b66f6916f66c6f6476f6226f5fd6f5d86f5b46f58f6f56b6,
        0xf5476f5236f4ff6f4db6f4b76f4936f46f6f44c6f4286f4056f3e26f3bf6f39c,
        0x6f3796f3566f3336f3116f2ee6f2cc6f2a96f2876f2656f2436f2216f1ff6f1d,
        0xd6f1bc6f19a6f1796f1576f1366f1156f0f46f0d36f0b26f0916f0706f0506f0,
        0x2f6f00f6efee6efce6efae6ef8e6ef6e6ef4e6ef2e6ef0e6eeef6eecf6eeaf6e,
        0xe906ee716ee526ee326ee136edf46edd66edb76ed986ed7a6ed5b6ed3d6ed1e6,
        0xed006ece26ecc46eca66ec886ec6a6ec4c6ec2e6ec116ebf36ebd66ebb86eb9b,
        0x6eb7e6eb616eb446eb276eb0a6eaed6ead06eab46ea976ea7b6ea5e6ea426ea2,
        0x66ea0a6e9ed6e9d16e9b56e99a6e97e6e9626e9466e92b6e90f6e8f46e8d96e8,
        0xbd6e8a26e8876e86c6e8516e8366e81b6e8016e7e66e7cb6e7b16e7966e77c6e,
        0x7626e7486e72d6e7136e6f96e6df6e6c56e6ac6e6926e6786e65f6e6456e62c6,
        0xe6126e5f96e5e06e5c76e5ae6e5956e57c6e5636e54a6e5316e5196e5006e4e7,
        0x6e4cf6e4b76e49e6e4866e46e6e4566e43e6e4266e40e6e3f66e3de6e3c66e3a,
        0xf6e3976e37f6e3686e3516e3396e3226e30b6e2f46e2dd6e2c66e2af6e2986e2,
        0x816e26a6e2536e23d6e2266e2106e1f96e1e36e1cd6e1b66e1a06e18a6e1746e,
        0x15e6e1486e1326e11d6e1076e0f16e0db6e0c66e0b06e09b6e0866e0706e05b6,
        0xe0466e0316e01c6e0076dff26dfdd6dfc86dfb36df9f6df8a6df756df616df4c,
        0x6df386df246df0f6defb6dee76ded36debf6deab6de976de836de6f6de5c6de4,
        0x86de346de216de0d6ddfa6dde66ddd36ddc06ddad6dd996dd866dd736dd606dd,
        0x4d6dd3a6dd286dd156dd026dcf06dcdd6dcca6dcb86dca66dc936dc816dc6f6d,
        0xc5c6dc4a6dc386dc266dc146dc026dbf06dbdf6dbcd6dbbb6dbaa6db986db866,
        0xdb756db646db526db416db306db1f6db0d6dafc6daeb6dada6dac96dab96daa8,
        0x6da976da866da766da656da546da446da346da236da136da036d9f26d9e26d9d,
        0x26d9c26d9b26d9a26d9926d9826d9736d9636d9536d9446d9346d9246d9156d9,
        0x066d8f66d8e76d8d86d8c86d8b96d8aa6d89b6d88c6d87d6d86e6d85f6d8516d,
        0x8426d8336d8256d8166d8086d7f96d7eb6d7dc6d7ce6d7c06d7b16d7a36d7956,
        0xd7876d7796d76b6d75d6d74f6d7426d7346d7266d7196d70b6d6fd6d6f06d6e3,
        0x6d6d56d6c86d6bb6d6ad6d6a06d6936d6866d6796d66c6d65f6d6526d6456d63,
        0x86d62c6d61f6d6126d6066d5f96d5ed6d5e06d5d46d5c86d5bc6d5af6d5a36d5,
        0x976d58b6d57f6d5736d5676d55b6d54f6d5446d5386d52c6d5216d5156d50a6d,
        0x4fe6d4f36d4e76d4dc6d4d16d4c66d4ba6d4af6d4a46d4996d48e6d4836d4796,
        0xd46e6d4636d4586d44e6d4436d4386d42e6d4236d4196d40f6d4046d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3966d38d6d3836d3796d37,
        0x06d3666d35d6d3536d34a6d3416d3386d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e76d2de6d2d56d2cc6d2c46d2bb6d2b36d2aa6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2046d1fd6d1f66d1ef6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f26d0ed6d0e76d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 211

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
        checkHeight grid (reachTick 148 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 211 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 211 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 211 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 211 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 211 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 211 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 211 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P211
