import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3bd7d2f87d1ba7d0137ce127cbd27c9547c6b67c3fd7c1357be657bb9,
        0xb7b8d47b6157b3607b0bc7ae257ab9f7a9287a6bf7a4677a22079fe779dbb79b,
        0x9f799907978f7959a793b1791d47900378e3d78c8178ad07892778789785f378,
        0x465782e17816477fee77e8077d1a77bba77a607790d777c07767977538773fc7,
        0x72c6771947706976f4176e1f76d0176be776ad2769c1768b4767ab766a5765a4,
        0x764a6763ab762b4761c1760d075fe375ef875e1175d2d75c4b75b6d75a91759b,
        0x7758e07580c7573a7566b7559e754d37540b7534475280751be750fe7504074f,
        0x8474eca74e1274d5c74ca874bf574b4474a95749e77493c74891747e97474274,
        0x69c745f874556744b47441574377742da7423e741a47410b7407473fdd73f487,
        0x3eb473e2273d9073d0073c7173be373b5673aca73a3f739b67392d738a67381f,
        0x7379973715736917360f7358d7350c7348c7340e7339073312732967321b731a,
        0x073126730ad7303572fbe72f4872ed272e5d72de972d7572d0372c9172c1f72b,
        0xaf72b3f72ad072a62729f4729877291b728af72844727d972770727067269e72,
        0x636725cf72568725027249c72437723d37236f7230c722a972247721e5721847,
        0x2124720c4720647200571fa771f4971eeb71e8f71e3271dd671d7b71d2071cc5,
        0x71c6b71c1171bb871b6071b0771ab071a5871a01719ab71955718ff718aa7185,
        0x571801717ad7175971706716b3716617160f715bd7156c7151b714cb7147b714,
        0x2b713dc7138d7133e712f0712a27125571208711bb7116e71122710d67108b71,
        0x04070ff570fab70f6070f1770ecd70e8470e3b70df270daa70d6270d1b70cd37,
        0x0c8c70c4670bff70bb970b7370b2e70ae870aa370a5f70a1a709d6709927094f,
        0x7090c708c9708867084370801707bf7077d7073c706fb706ba7067970639705f,
        0x9705b9705797053a704fb704bc7047d7043e70400703c270385703477030a702,
        0xcd702907025370217701db7019f7016370128700ed700b2700777003c700026f,
        0xfc86ff8e6ff546ff1a6fee16fea86fe6f6fe366fdfe6fdc56fd8d6fd556fd1e6,
        0xfce66fcaf6fc786fc416fc0a6fbd36fb9d6fb676fb316fafb6fac66fa906fa5b,
        0x6fa266f9f16f9bc6f9886f9536f91f6f8eb6f8b76f8846f8506f81d6f7ea6f7b,
        0x76f7846f7516f71f6f6ed6f6bb6f6896f6576f6256f5f46f5c26f5916f5606f5,
        0x306f4ff6f4ce6f49e6f46e6f43e6f40e6f3de6f3af6f37f6f3506f3216f2f26f,
        0x2c36f2946f2666f2376f2096f1db6f1ad6f17f6f1526f1246f0f76f0ca6f09d6,
        0xf0706f0436f0166efea6efbd6ef916ef656ef396ef0d6eee16eeb66ee8a6ee5f,
        0x6ee346ee096edde6edb36ed886ed5e6ed346ed096ecdf6ecb56ec8b6ec626ec3,
        0x86ec0e6ebe56ebbc6eb936eb6a6eb416eb186eaef6eac76ea9e6ea766ea4e6ea,
        0x266e9fe6e9d66e9ae6e9876e95f6e9386e9116e8ea6e8c36e89c6e8756e84e6e,
        0x8286e8016e7db6e7b56e78f6e7696e7436e71d6e6f76e6d26e6ac6e6876e6626,
        0xe63c6e6176e5f36e5ce6e5a96e5846e5606e53c6e5176e4f36e4cf6e4ab6e487,
        0x6e4636e4406e41c6e3f96e3d56e3b26e38f6e36c6e3496e3266e3036e2e06e2b,
        0xe6e29b6e2796e2576e2346e2126e1f06e1ce6e1ad6e18b6e1696e1486e1266e1,
        0x056e0e46e0c36e0a26e0816e0606e03f6e01e6dffe6dfdd6dfbd6df9c6df7c6d,
        0xf5c6df3c6df1c6defc6dedc6debc6de9d6de7d6de5e6de3e6de1f6de006dde16,
        0xddc26dda36dd846dd656dd476dd286dd0a6dceb6dccd6dcae6dc906dc726dc54,
        0x6dc366dc186dbfb6dbdd6dbbf6dba26db846db676db4a6db2d6db106daf26dad,
        0x66dab96da9c6da7f6da636da466da296da0d6d9f16d9d46d9b86d99c6d9806d9,
        0x646d9486d92d6d9116d8f56d8da6d8be6d8a36d8886d86c6d8516d8366d81b6d,
        0x8006d7e56d7ca6d7b06d7956d77a6d7606d7456d72b6d7116d6f76d6dc6d6c26,
        0xd6a86d68e6d6756d65b6d6416d6276d60e6d5f46d5db6d5c16d5a86d58f6d576,
        0x6d55d6d5446d52b6d5126d4f96d4e06d4c86d4af6d4976d47e6d4666d44d6d43,
        0x56d41d6d4056d3ed6d3d56d3bd6d3a56d38d6d3756d35e6d3466d32f6d3176d3,
        0x006d2e96d2d16d2ba6d2a36d28c6d2756d25e6d2476d2306d21a6d2036d1ec6d,
        0x1d66d1bf6d1a96d1926d17c6d1666d1506d13a6d1246d10e6d0f86d0e26d0cc6,
        0xd0b66d0a16d08b6d0766d0606d04b6d0356d0206d00b6cff66cfe16cfcc6cfb7,
        0x6cfa26cf8d6cf786cf636cf4f6cf3a6cf266cf116cefd6cee86ced46cec06cea,
        0xb6ce976ce836ce6f6ce5b6ce476ce346ce206ce0c6cdf86cde56cdd16cdbe6cd,
        0xaa6cd976cd846cd716cd5d6cd4a6cd376cd246cd116ccfe6cceb6ccd96ccc66c,
        0xcb36cca16cc8e6cc7c6cc696cc576cc456cc326cc206cc0e6cbfc6cbea6cbd86,
        0xcbc66cbb46cba26cb916cb7f6cb6d6cb5c6cb4a6cb396cb276cb166cb056caf3,
        0x6cae26cad16cac06caaf6ca9e6ca8d6ca7c6ca6b6ca5b6ca4a6ca396ca296ca1,
        0x86ca086c9f76c9e76c9d76c9c66c9b66c9a66c9966c9866c9766c9666c9566c9,
        0x466c9376c9276c9176c9086c8f86c8e96c8d96c8ca6c8ba6c8ab6c89c6c88d6c,
        0x87e6c86f6c8606c8516c8426c8336c8246c8156c8076c7f86c7e96c7db6c7cc6,
        0xc7be6c7b06c7a16c7936c7856c7776c7686c75a6c74c6c73e6c7316c7236c715,
        0x6c7076c6f96c6ec6c6de6c6d16c6c36c6b66c6a86c69b6c68e6c6816c6736c66,
        0x66c6596c64c6c63f6c6326c6266c6196c60c6c5ff6c5f36c5e66c5da6c5cd6c5,
        0xc16c5b46c5a86c59c6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5246c5186c50c6c5016c4f56c4ea6c4de6c4d36c4c76c4bc6c4b16c4a66c49a6,
        0xc48f6c4846c4796c46e6c4636c4596c44e6c4436c4386c42e6c4236c4196c40e,
        0x6c4046c3f96c3ef6c3e56c3db6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xb6c3816c3776c36d6c3646c35a6c3516c3476c33e6c3356c32b6c3226c3196c3,
        0x106c3076c2fd6c2f46c2ec6c2e36c2da6c2d16c2c86c2c06c2b76c2ae6c2a66c,
        0x29d6c2956c28d6c2846c27c6c2746c26c6c2636c25b6c2536c24b6c2436c23c6,
        0xc2346c22c6c2246c21d6c2156c20d6c2066c1ff6c1f76c1f06c1e96c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1756c16e6c1686c1626c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x326c12c6c1266c1206c11b6c1156c1106c10a6c1056c1006c0fa6c0f56c0f06c,
        0x0eb6c0e66c0e16c0dc6c0d76c0d26c0cd6c0c86c0c46c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0986c0936c08f6c08b6c0876c0846c0806c07c,
        0x6c0786c0756c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0216c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3df7d35a7d2587d0e47cf0e7cced7ca8c7c7fe7c5527c2917bfc57bcf87ba2,
        0xf7b76c7b4b37b2077af697acdb7aa5d7a7ed7a58e7a33e7a0ff79ecc79ca879a,
        0x937988c79691794a2792bf790e878f1d78d5c78ba6789f978855786bb7852a78,
        0x3a178220780a777f3577dcb77c6877b0b779b5778657771b775d7774997735f7,
        0x722c770fd76fd476eaf76d8f76c7376b5b76a48769397682e767277662476524,
        0x764287632f7623a761477605875f6d75e8475d9e75cbb75bdb75afe75a237594,
        0xb75876757a3756d275604755387546e753a7752e27521f7515e7509f74fe274f,
        0x2774e6e74db774d0174c4e74b9c74aec74a3e74991748e67483d74795746ef74,
        0x64a745a67450574464743c5743287428c741f174157740bf7402873f9273efe7,
        0x3e6b73dd973d4873cb873c2a73b9c73b1073a84739fa73971738e973862737dc,
        0x73757736d373650735ce7354c734cc7344d733ce73351732d473258731dd7316,
        0x3730ea7307172ffa72f8372f0d72e9772e2372daf72d3c72cca72c5872be772b,
        0x7772b0772a9972a2b729bd72951728e5728797280e727a47273b726d27266a72,
        0x6027259b72535724cf7246a72405723a17233d722da7227872216721b5721547,
        0x20f4720947203571fd671f7871f1a71ebd71e6071e0471da871d4d71cf271c98,
        0x71c3e71be571b8c71b3371adb71a8471a2d719d6719807192a718d47187f7182,
        0xb717d77178371730716dd7168a71638715e67159571544714f3714a371453714,
        0x04713b47136671317712c97127b7122e711e17119471148710fc710b17106571,
        0x01a70fd070f8570f3b70ef270ea870e5f70e1770dce70d8670d3e70cf770cb07,
        0x0c6970c2270bdc70b9670b5070b0b70ac670a8170a3d709f8709b4709717092d,
        0x708ea708a77086470822707e07079e7075d7071b706da7069a7065970619705d,
        0x970599705597051a704db7049c7045e7041f703e1703a37036670328702eb702,
        0xae7027270235701f9701bd70181701467010a700cf70094700597001f6ffe56f,
        0xfab6ff716ff376fefe6fec46fe8b6fe536fe1a6fde26fda96fd716fd3a6fd026,
        0xfcca6fc936fc5c6fc256fbef6fbb86fb826fb4c6fb166fae06faab6fa756fa40,
        0x6fa0b6f9d76f9a26f96d6f9396f9056f8d16f89d6f86a6f8376f8036f7d06f79,
        0xd6f76b6f7386f7066f6d46f6a26f6706f63e6f60c6f5db6f5aa6f5796f5486f5,
        0x176f4e76f4b66f4866f4566f4266f3f66f3c66f3976f3686f3386f3096f2da6f,
        0x2ac6f27d6f24f6f2206f1f26f1c46f1966f1696f13b6f10e6f0e06f0b36f0866,
        0xf0596f02c6f0006efd36efa76ef7b6ef4f6ef236eef76eecc6eea06ee756ee49,
        0x6ee1e6edf36edc96ed9e6ed736ed496ed1e6ecf46ecca6eca06ec766ec4d6ec2,
        0x36ebfa6ebd06eba76eb7e6eb556eb2c6eb046eadb6eab26ea8a6ea626ea3a6ea,
        0x126e9ea6e9c26e99b6e9736e94c6e9246e8fd6e8d66e8af6e8886e8626e83b6e,
        0x8146e7ee6e7c86e7a26e77c6e7566e7306e70a6e6e46e6bf6e6996e6746e64f6,
        0xe62a6e6056e5e06e5bb6e5976e5726e54e6e5296e5056e4e16e4bd6e4996e475,
        0x6e4516e42e6e40a6e3e76e3c46e3a06e37d6e35a6e3376e3146e2f26e2cf6e2a,
        0xd6e28a6e2686e2466e2236e2016e1df6e1be6e19c6e17a6e1596e1376e1166e0,
        0xf46e0d36e0b26e0916e0706e04f6e02e6e00e6dfed6dfcd6dfac6df8c6df6c6d,
        0xf4c6df2c6df0c6deec6decc6dead6de8d6de6e6de4e6de2f6de106ddf06ddd16,
        0xddb26dd936dd756dd566dd376dd196dcfa6dcdc6dcbe6dc9f6dc816dc636dc45,
        0x6dc276dc0a6dbec6dbce6dbb16db936db766db586db3b6db1e6db016dae46dac,
        0x76daaa6da8d6da716da546da386da1b6d9ff6d9e36d9c66d9aa6d98e6d9726d9,
        0x566d93b6d91f6d9036d8e86d8cc6d8b16d8956d87a6d85f6d8446d8286d80d6d,
        0x7f36d7d86d7bd6d7a26d7886d76d6d7536d7386d71e6d7046d6e96d6cf6d6b56,
        0xd69b6d6816d6686d64e6d6346d61b6d6016d5e86d5ce6d5b56d59c6d5826d569,
        0x6d5506d5376d51e6d5056d4ed6d4d46d4bb6d4a36d48a6d4726d4596d4416d42,
        0x96d4116d3f96d3e16d3c96d3b16d3996d3816d36a6d3526d33a6d3236d30c6d2,
        0xf46d2dd6d2c66d2ae6d2976d2806d2696d2526d23c6d2256d20e6d1f86d1e16d,
        0x1ca6d1b46d19e6d1876d1716d15b6d1456d12f6d1196d1036d0ed6d0d76d0c16,
        0xd0ac6d0966d0806d06b6d0556d0406d02b6d0166d0006cfeb6cfd66cfc16cfac,
        0x6cf976cf826cf6e6cf596cf446cf306cf1b6cf076cef26cede6ceca6ceb66cea,
        0x16ce8d6ce796ce656ce516ce3e6ce2a6ce166ce026cdef6cddb6cdc86cdb46cd,
        0xa16cd8d6cd7a6cd676cd546cd416cd2e6cd1b6cd086ccf56cce26cccf6ccbd6c,
        0xcaa6cc976cc856cc726cc606cc4e6cc3b6cc296cc176cc056cbf36cbe16cbcf6,
        0xcbbd6cbab6cb996cb886cb766cb646cb536cb416cb306cb1f6cb0d6cafc6caeb,
        0x6cada6cac86cab76caa66ca956ca856ca746ca636ca526ca426ca316ca206ca1,
        0x06c9ff6c9ef6c9df6c9ce6c9be6c9ae6c99e6c98e6c97e6c96e6c95e6c94e6c9,
        0x3e6c92f6c91f6c90f6c9006c8f06c8e16c8d16c8c26c8b36c8a36c8946c8856c,
        0x8766c8676c8586c8496c83a6c82b6c81d6c80e6c7ff6c7f16c7e26c7d46c7c56,
        0xc7b76c7a86c79a6c78c6c77e6c7706c7616c7536c7456c7386c72a6c71c6c70e,
        0x6c7006c6f36c6e56c6d76c6ca6c6bd6c6af6c6a26c6946c6876c67a6c66d6c66,
        0x06c6536c6466c6396c62c6c61f6c6126c6066c5f96c5ec6c5e06c5d36c5c76c5,
        0xba6c5ae6c5a26c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c52a6c,
        0x51e6c5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c26c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43e6c4336c4286c41e6c4136c409,
        0x6c3ff6c3f46c3ea6c3e06c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x66c37c6c3726c3696c35f6c3556c34c6c3436c3396c3306c3276c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cd6c2c46c2bb6c2b36c2aa6c2a26c,
        0x2996c2916c2886c2806c2786c2706c2676c25f6c2576c24f6c2476c2406c2386,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1de6c1d7,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
        0xe6c1786c1716c16b6c1656c15f6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11e6c1186c1126c10d6c1086c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b46c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0246c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0146c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 213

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
        checkHeight grid (reachTick 144 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 213 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 213 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 213 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 213 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P213
