import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbeb7bbae7bb487babc7ba0b7b93c7b84a7b73e7b6197b4dd7b38e7b23,
        0x17b0c57af4e7adcd7ac467aaba7a92c7a79a7a6087a4767a2e67a15779fc979e,
        0x4079cba79b37799b97983e796c879558793ec792847912278fc478e6b78d1778,
        0xbc878a7e78938787f6786ba785827844e7831f781f4780ce77fab77e8c77d717,
        0x7c5b77b4877a397792d77825777207761f7752177427773307723b7714a7705c,
        0x76f7076e8876da276cc076bdf76b0276a277694e76878767a5766d3766047653,
        0x87646d763a5762df7621b761597609975fdb75f1f75e6475dac75cf675c4175b,
        0x8e75add75a2d75980758d37582975780756d8756327558e754eb75449753a975,
        0x30b7526d751d1751377509d7500574f6f74ed974e4574db274d2074c8f74c007,
        0x4b7174ae474a58749cd74943748ba74832747ab74725746a07461c7459974517,
        0x744967441674396743187429b7421e741a274128740ae7403473fbc73f4473ec,
        0xe73e5873de373d6e73cfb73c8873c1673ba473b3373ac473a54739e673978739,
        0x0b7389e73832737c77375d736f37368973621735b973551734ea734847341f73,
        0x3ba73355732f17328e7322b731c97316873107730a67304672fe772f8872f297,
        0x2ecb72e6e72e1172db572d5972cfd72ca272c4872bee72b9472b3b72ae372a8a,
        0x72a33729db729857292e728d8728837282e727d97278572731726de7268b7263,
        0x8725e67259472542724f1724a17245172401723b17236272313722c572277722,
        0x29721dc7218f72142720f6720aa7205e7201371fc871f7e71f3371ee971ea071,
        0xe5771e0e71dc571d7d71d3571ced71ca671c5f71c1871bd171b8b71b4571b007,
        0x1aba71a7571a31719ec719a87196471921718dd7189a7185871815717d371791,
        0x7174f7170e716cd7168c7164b7160b715cb7158b7154b7150c714cd7148e7144,
        0xf71411713d371395713577131a712dd712a07126371226711ea711ae71172711,
        0x37710fb710c0710857104b7101070fd670f9c70f6270f2870eef70eb670e7d70,
        0xe4470e0b70dd370d9b70d6370d2b70cf370cbc70c8570c4e70c1770be170baa7,
        0x0b7470b3e70b0870ad270a9d70a6870a33709fe709c970994709607092c708f8,
        0x708c4708907085d7082a707f7707c4707917075e7072c706fa706c7706967066,
        0x47063270601705cf7059e7056d7053d7050c704dc704ab7047b7044b7041b703,
        0xec703bc7038d7035e7032e70300702d1702a2702747024570217701e9701bb70,
        0x18e701607013370105700d8700ab7007e70052700256fff96ffcc6ffa06ff746,
        0xff486ff1c6fef16fec56fe9a6fe6f6fe446fe196fdee6fdc36fd996fd6e6fd44,
        0x6fd1a6fcf06fcc66fc9c6fc726fc496fc1f6fbf66fbcd6fba46fb7b6fb526fb2,
        0xa6fb016fad96fab06fa886fa606fa386fa106f9e96f9c16f99a6f9726f94b6f9,
        0x246f8fd6f8d66f8af6f8896f8626f83c6f8156f7ef6f7c96f7a36f77d6f7576f,
        0x7326f70c6f6e76f6c16f69c6f6776f6526f62d6f6086f5e46f5bf6f59b6f5766,
        0xf5526f52e6f50a6f4e66f4c26f49e6f47b6f4576f4346f4106f3ed6f3ca6f3a7,
        0x6f3846f3616f33e6f31c6f2f96f2d76f2b46f2926f2706f24e6f22c6f20a6f1e,
        0x86f1c76f1a56f1846f1626f1416f1206f0ff6f0de6f0bd6f09c6f07b6f05a6f0,
        0x3a6f0196eff96efd96efb86ef986ef786ef586ef396ef196eef96eeda6eeba6e,
        0xe9b6ee7b6ee5c6ee3d6ee1e6edff6ede06edc16eda36ed846ed656ed476ed296,
        0xed0a6ecec6ecce6ecb06ec926ec746ec566ec396ec1b6ebfd6ebe06ebc36eba5,
        0x6eb886eb6b6eb4e6eb316eb146eaf76eada6eabe6eaa16ea856ea686ea4c6ea3,
        0x06ea136e9f76e9db6e9bf6e9a36e9886e96c6e9506e9356e9196e8fe6e8e26e8,
        0xc76e8ac6e8916e8766e85b6e8406e8256e80a6e7f06e7d56e7bb6e7a06e7866e,
        0x76b6e7516e7376e71d6e7036e6e96e6cf6e6b56e69b6e6826e6686e64f6e6356,
        0xe61c6e6026e5e96e5d06e5b76e59e6e5856e56c6e5536e53a6e5226e5096e4f1,
        0x6e4d86e4c06e4a76e48f6e4776e45f6e4476e42f6e4176e3ff6e3e76e3cf6e3b,
        0x86e3a06e3886e3716e3596e3426e32b6e3146e2fc6e2e56e2ce6e2b76e2a06e2,
        0x8a6e2736e25c6e2466e22f6e2186e2026e1ec6e1d56e1bf6e1a96e1936e17d6e,
        0x1676e1516e13b6e1256e10f6e0fa6e0e46e0ce6e0b96e0a36e08e6e0796e0636,
        0xe04e6e0396e0246e00f6dffa6dfe56dfd06dfbc6dfa76df926df7e6df696df55,
        0x6df406df2c6df186df036deef6dedb6dec76deb36de9f6de8b6de776de646de5,
        0x06de3c6de296de156de026ddee6dddb6ddc86ddb46dda16dd8e6dd7b6dd686dd,
        0x556dd426dd2f6dd1d6dd0a6dcf76dce56dcd26dcc06dcad6dc9b6dc886dc766d,
        0xc646dc526dc406dc2e6dc1c6dc0a6dbf86dbe66dbd46dbc36dbb16db9f6db8e6,
        0xdb7c6db6b6db596db486db376db266db146db036daf26dae16dad06dac06daaf,
        0x6da9e6da8d6da7d6da6c6da5b6da4b6da3a6da2a6da1a6da096d9f96d9e96d9d,
        0x96d9c96d9b96d9a96d9996d9896d9796d96a6d95a6d94a6d93b6d92b6d91c6d9,
        0x0c6d8fd6d8ed6d8de6d8cf6d8c06d8b16d8a26d8936d8846d8756d8666d8576d,
        0x8486d83a6d82b6d81c6d80e6d7ff6d7f16d7e26d7d46d7c66d7b86d7a96d79b6,
        0xd78d6d77f6d7716d7636d7556d7486d73a6d72c6d71f6d7116d7036d6f66d6e8,
        0x6d6db6d6ce6d6c06d6b36d6a66d6996d68c6d67f6d6726d6656d6586d64b6d63,
        0xe6d6316d6256d6186d60b6d5ff6d5f26d5e66d5da6d5cd6d5c16d5b56d5a96d5,
        0x9c6d5906d5846d5786d56c6d5606d5556d5496d53d6d5316d5266d51a6d50f6d,
        0x5036d4f86d4ec6d4e16d4d66d4cb6d4bf6d4b46d4a96d49e6d4936d4886d47d6,
        0xd4736d4686d45d6d4526d4486d43d6d4336d4286d41e6d4136d4096d3ff6d3f5,
        0x6d3ea6d3e06d3d66d3cc6d3c26d3b86d3ae6d3a56d39b6d3916d3876d37e6d37,
        0x46d36b6d3616d3586d34e6d3456d33c6d3336d3296d3206d3176d30e6d3056d2,
        0xfc6d2f36d2eb6d2e26d2d96d2d06d2c86d2bf6d2b76d2ae6d2a66d29d6d2956d,
        0x28d6d2856d27c6d2746d26c6d2646d25c6d2546d24c6d2456d23d6d2356d22d6,
        0xd2266d21e6d2176d20f6d2086d2016d1f96d1f26d1eb6d1e46d1dc6d1d56d1ce,
        0x6d1c76d1c16d1ba6d1b36d1ac6d1a56d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf67bbcc7bb7b7bb027ba637b9a37b8c27b7c37b6aa7b57a7b4347b2de7b17,
        0x97b0077ae8b7ad077ab7e7a9f17a8617a6ce7a53c7a3ab7a21c7a08e79f0279d,
        0x7a79bf679a76798f9797817960e794a079336791d17907178f1578dbf78c6e78,
        0xb21789d978895787567861c784e7783b578288781607803b77f1a77dfe77ce57,
        0x7bd077abf779b2778a8777a27769f7759f774a3773aa772b5771c2770d276fe5,
        0x76efb76e1476d3076c4f76b7076a93769ba768e27680e7673b7666b7659d764d,
        0x276408763417627c761b9760f87603975f7c75ec175e0875d5075c9b75be775b,
        0x3575a85759d6759297587e757d47572c75685755e07553c7549a753f97535a75,
        0x2bc7521f75184750ea7505174fba74f2474e8f74dfb74d6874cd774c4774bb87,
        0x4b2a74a9d74a1274987748fe74875747ee74767746e27465e745da74558744d6,
        0x74456743d674357742d97425c741e074165740ea7407173ff873f8073f0973e9,
        0x373e1d73da873d3473cc173c4e73bdd73b6c73afb73a8c73a1d739af73941738,
        0xd473868737fc7379273727736be73655735ed735857351e734b773451733ec73,
        0x38773323732c07325d731fa7319873137730d6730767301672fb772f5872efa7,
        0x2e9c72e3f72de372d8672d2b72cd072c7572c1b72bc172b6872b0f72ab672a5e,
        0x72a07729b07295972903728ad7285872803727af7275b72707726b4726617260,
        0xf725bd7256b7251a724c97247972428723d9723897233a722ec7229e72250722,
        0x02721b5721687211c720d0720847203971fee71fa371f5871f0e71ec571e7b71,
        0xe3271de971da171d5971d1171cc971c8271c3b71bf471bae71b6871b2271add7,
        0x1a9871a5371a0e719ca7198671942718ff718bc7187971836717f4717b271770,
        0x7172f716ed716ac7166c7162b715eb715ab7156b7152c714ec714ad7146f7143,
        0x0713f2713b47137671338712fb712be712817124571208711cc7119071155711,
        0x19710de710a3710687102d70ff370fb970f7f70f4570f0c70ed270e9970e6070,
        0xe2870def70db770d7f70d4770d0f70cd870ca070c6970c3370bfc70bc570b8f7,
        0x0b5970b2370aed70ab870a8270a4d70a18709e3709af7097a7094670912708de,
        0x708aa708777084370810707dd707aa707787074570713706e0706ae7067d7064,
        0xb70619705e8705b7705867055570524704f4704c370493704637043370403703,
        0xd4703a4703757034670317702e8702b97028b7025d7022e70200701d2701a470,
        0x177701497011c700ef700c270095700687003b7000f6ffe26ffb66ff8a6ff5e6,
        0xff326ff076fedb6feb06fe846fe596fe2e6fe036fdd96fdae6fd836fd596fd2f,
        0x6fd056fcdb6fcb16fc876fc5e6fc346fc0b6fbe26fbb86fb8f6fb676fb3e6fb1,
        0x56faed6fac46fa9c6fa746fa4c6fa246f9fc6f9d56f9ad6f9866f95f6f9376f9,
        0x106f8e96f8c36f89c6f8756f84f6f8286f8026f7dc6f7b66f7906f76a6f7446f,
        0x71f6f6f96f6d46f6af6f68a6f6656f6406f61b6f5f66f5d16f5ad6f5886f5646,
        0xf5406f51c6f4f86f4d46f4b06f48c6f4696f4456f4226f3ff6f3db6f3b86f395,
        0x6f3726f3506f32d6f30a6f2e86f2c66f2a36f2816f25f6f23d6f21b6f1f96f1d,
        0x76f1b66f1946f1736f1516f1306f10f6f0ee6f0cd6f0ac6f08b6f06b6f04a6f0,
        0x2a6f0096efe96efc96efa86ef886ef686ef486ef296ef096eee96eeca6eeaa6e,
        0xe8b6ee6c6ee4d6ee2d6ee0e6edf06edd16edb26ed936ed756ed566ed386ed196,
        0xecfb6ecdd6ecbf6eca16ec836ec656ec476ec2a6ec0c6ebef6ebd16ebb46eb97,
        0x6eb7a6eb5c6eb3f6eb226eb066eae96eacc6eab06ea936ea766ea5a6ea3e6ea2,
        0x26ea056e9e96e9cd6e9b16e9966e97a6e95e6e9436e9276e90c6e8f06e8d56e8,
        0xba6e89e6e8836e8686e84d6e8336e8186e7fd6e7e26e7c86e7ad6e7936e7796e,
        0x75e6e7446e72a6e7106e6f66e6dc6e6c26e6a86e68f6e6756e65b6e6426e6286,
        0xe60f6e5f66e5dd6e5c46e5aa6e5916e5786e5606e5476e52e6e5156e4fd6e4e4,
        0x6e4cc6e4b46e49b6e4836e46b6e4536e43b6e4236e40b6e3f36e3db6e3c36e3a,
        0xc6e3946e37d6e3656e34e6e3366e31f6e3086e2f16e2da6e2c36e2ac6e2956e2,
        0x7e6e2686e2516e23a6e2246e20d6e1f76e1e06e1ca6e1b46e19e6e1886e1726e,
        0x15c6e1466e1306e11a6e1046e0ef6e0d96e0c46e0ae6e0996e0836e06e6e0596,
        0xe0446e02f6e01a6e0056dff06dfdb6dfc66dfb16df9d6df886df736df5f6df4a,
        0x6df366df226df0d6def96dee56ded16debd6dea96de956de816de6d6de5a6de4,
        0x66de326de1f6de0b6ddf86dde56ddd16ddbe6ddab6dd986dd856dd726dd5f6dd,
        0x4c6dd396dd266dd136dd006dcee6dcdb6dcc96dcb66dca46dc926dc7f6dc6d6d,
        0xc5b6dc496dc376dc256dc136dc016dbef6dbdd6dbcb6dbba6dba86db976db856,
        0xdb746db626db516db3f6db2e6db1d6db0c6dafb6daea6dad96dac86dab76daa6,
        0x6da966da856da746da646da536da436da326da226da126da016d9f16d9e16d9d,
        0x16d9c16d9b16d9a16d9916d9816d9716d9626d9526d9426d9336d9236d9146d9,
        0x046d8f56d8e66d8d76d8c76d8b86d8a96d89a6d88b6d87c6d86d6d85e6d8506d,
        0x8416d8326d8246d8156d8076d7f86d7ea6d7db6d7cd6d7bf6d7b16d7a26d7946,
        0xd7866d7786d76a6d75c6d74f6d7416d7336d7256d7186d70a6d6fd6d6ef6d6e2,
        0x6d6d46d6c76d6ba6d6ac6d69f6d6926d6856d6786d66b6d65e6d6516d6446d63,
        0x86d62b6d61e6d6126d6056d5f96d5ec6d5e06d5d36d5c76d5bb6d5af6d5a26d5,
        0x966d58a6d57e6d5726d5666d55b6d54f6d5436d5376d52c6d5206d5146d5096d,
        0x4fe6d4f26d4e76d4db6d4d06d4c56d4ba6d4af6d4a46d4996d48e6d4836d4786,
        0xd46d6d4626d4586d44d6d4426d4386d42d6d4236d4196d40e6d4046d3fa6d3ef,
        0x6d3e56d3db6d3d16d3c76d3bd6d3b36d3a96d3a06d3966d38c6d3836d3796d36,
        0xf6d3666d35c6d3536d34a6d3406d3376d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e66d2dd6d2d56d2cc6d2c36d2bb6d2b26d2aa6d2a26d2996d2916d,
        0x2896d2816d2786d2706d2686d2606d2586d2506d2496d2416d2396d2316d22a6,
        0xd2226d21b6d2136d20c6d2046d1fd6d1f66d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1af6d1a96d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x56d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f26d0ec6d0e76d,
        0x0e26d0dd6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 207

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
        checkHeight grid (reachTick 148 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 207 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 207 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 207 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 207 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 207 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 207 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P207
