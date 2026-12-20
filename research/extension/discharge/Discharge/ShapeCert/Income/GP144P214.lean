import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7b47d6d37d56b7d38e7d1507ced27cc147c93a7c6487c34b7c04b7bd5,
        0x57ba677b7857b4b17b1f17af417aca57aa1a7a79f7a5377a2e17a09b79e6379c,
        0x3c79a24798197961d7942c792487907178ea578ce378b2e78980787dd7864478,
        0x4b27832a781aa7803177ec077d5777bf577a9977943777f5776ab775697742b7,
        0x72f3771c07709376f6a76e4676d2776c0c76af5769e3768d5767cb766c5765c2,
        0x764c3763c8762d0761dc760ea75ffc75f1275e2a75d4575c6375b8375aa7759c,
        0xd758f5758217574e7567f755b1754e67541d7535675292751d07510f7505174f,
        0x9574eda74e2274d6b74cb674c0374b5274aa3749f5749497489e747f67474e74,
        0x6a97460474562744c07442074382742e574249741af741167407e73fe773f527,
        0x3ebe73e2b73d9a73d0973c7a73bec73b5f73ad373a48739be73936738ae73827,
        0x737a27371d73699736177359573514734947341573397733197329d73222731a,
        0x77312d730b47303c72fc572f4e72ed872e6372def72d7b72d0972c9772c2572b,
        0xb572b4572ad672a67729f97298c72920728b472849727df727757270b726a372,
        0x63b725d37256d72506724a17243c723d77237472310722ae7224b721ea721897,
        0x2128720c8720687200971fab71f4d71ef071e9371e3671dda71d7e71d2371cc9,
        0x71c6f71c1571bbc71b6371b0b71ab371a5c71a05719ae7195871903718ad7185,
        0x871804717b07175c71709716b77166471612715c17156f7151e714ce7147e714,
        0x2e713df7139071341712f3712a5712587120a711be7117171125710d97108e71,
        0x04270ff870fad70f6370f1970ed070e8670e3e70df570dad70d6570d1d70cd67,
        0x0c8f70c4870c0270bbb70b7670b3070aeb70aa670a6170a1d709d87099570951,
        0x7090e708cb708887084570803707c17077f7073e706fd706bc7067b7063b705f,
        0xb705bb7057b7053c704fc704bd7047f7044070402703c470386703497030c702,
        0xce702927025570219701dd701a17016570129700ee700b3700787003e700036f,
        0xfc96ff8f6ff556ff1c6fee36fea96fe716fe386fdff6fdc76fd8f6fd576fd1f6,
        0xfce86fcb06fc796fc426fc0b6fbd56fb9f6fb686fb326fafd6fac76fa916fa5c,
        0x6fa276f9f26f9be6f9896f9556f9206f8ec6f8b96f8856f8516f81e6f7eb6f7b,
        0x86f7856f7536f7206f6ee6f6bc6f68a6f6586f6266f5f56f5c46f5926f5616f5,
        0x316f5006f4cf6f49f6f46f6f43f6f40f6f3df6f3b06f3806f3516f3226f2f36f,
        0x2c46f2956f2676f2386f20a6f1dc6f1ae6f1806f1536f1256f0f86f0cb6f09e6,
        0xf0716f0446f0176efeb6efbe6ef926ef666ef3a6ef0e6eee26eeb76ee8b6ee60,
        0x6ee356ee0a6eddf6edb46ed896ed5f6ed346ed0a6ece06ecb66ec8c6ec626ec3,
        0x96ec0f6ebe66ebbd6eb936eb6a6eb416eb196eaf06eac76ea9f6ea776ea4f6ea,
        0x276e9ff6e9d76e9af6e9876e9606e9396e9116e8ea6e8c36e89c6e8766e84f6e,
        0x8286e8026e7dc6e7b56e78f6e7696e7436e71e6e6f86e6d26e6ad6e6876e6626,
        0xe63d6e6186e5f36e5ce6e5aa6e5856e5616e53c6e5186e4f46e4d06e4ac6e488,
        0x6e4646e4406e41d6e3f96e3d66e3b36e38f6e36c6e3496e3266e3046e2e16e2b,
        0xe6e29c6e2796e2576e2356e2136e1f16e1cf6e1ad6e18b6e16a6e1486e1276e1,
        0x056e0e46e0c36e0a26e0816e0606e03f6e01f6dffe6dfde6dfbd6df9d6df7d6d,
        0xf5c6df3c6df1c6defc6dedd6debd6de9d6de7e6de5e6de3f6de206de006dde16,
        0xddc26dda36dd856dd666dd476dd286dd0a6dcec6dccd6dcaf6dc916dc736dc55,
        0x6dc376dc196dbfb6dbdd6dbc06dba26db856db676db4a6db2d6db106daf36dad,
        0x66dab96da9c6da806da636da466da2a6da0d6d9f16d9d56d9b96d99d6d9816d9,
        0x656d9496d92d6d9116d8f66d8da6d8bf6d8a36d8886d86d6d8516d8366d81b6d,
        0x8006d7e56d7cb6d7b06d7956d77b6d7606d7466d72b6d7116d6f76d6dd6d6c36,
        0xd6a96d68f6d6756d65b6d6416d6286d60e6d5f56d5db6d5c26d5a86d58f6d576,
        0x6d55d6d5446d52b6d5126d4f96d4e16d4c86d4af6d4976d47e6d4666d44e6d43,
        0x56d41d6d4056d3ed6d3d56d3bd6d3a56d38d6d3766d35e6d3466d32f6d3176d3,
        0x006d2e96d2d16d2ba6d2a36d28c6d2756d25e6d2476d2316d21a6d2036d1ec6d,
        0x1d66d1bf6d1a96d1936d17c6d1666d1506d13a6d1246d10e6d0f86d0e26d0cc6,
        0xd0b76d0a16d08b6d0766d0606d04b6d0366d0206d00b6cff66cfe16cfcc6cfb7,
        0x6cfa26cf8d6cf786cf646cf4f6cf3a6cf266cf116cefd6cee86ced46cec06cea,
        0xc6ce986ce836ce6f6ce5c6ce486ce346ce206ce0c6cdf96cde56cdd26cdbe6cd,
        0xab6cd976cd846cd716cd5e6cd4a6cd376cd246cd116ccfe6ccec6ccd96ccc66c,
        0xcb36cca16cc8e6cc7c6cc696cc576cc456cc326cc206cc0e6cbfc6cbea6cbd86,
        0xcbc66cbb46cba26cb916cb7f6cb6d6cb5c6cb4a6cb396cb276cb166cb056caf3,
        0x6cae26cad16cac06caaf6ca9e6ca8d6ca7c6ca6b6ca5b6ca4a6ca396ca296ca1,
        0x86ca086c9f76c9e76c9d76c9c66c9b66c9a66c9966c9866c9766c9666c9566c9,
        0x466c9376c9276c9176c9086c8f86c8e96c8d96c8ca6c8ba6c8ab6c89c6c88d6c,
        0x87e6c86f6c8606c8516c8426c8336c8246c8156c8076c7f86c7e96c7db6c7cc6,
        0xc7be6c7b06c7a16c7936c7856c7776c7696c75a6c74c6c73f6c7316c7236c715,
        0x6c7076c6fa6c6ec6c6de6c6d16c6c36c6b66c6a96c69b6c68e6c6816c6746c66,
        0x66c6596c64c6c63f6c6336c6266c6196c60c6c5ff6c5f36c5e66c5da6c5cd6c5,
        0xc16c5b46c5a86c59c6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5246c5186c50c6c5016c4f56c4ea6c4de6c4d36c4c76c4bc6c4b16c4a66c49a6,
        0xc48f6c4846c4796c46e6c4646c4596c44e6c4436c4386c42e6c4236c4196c40e,
        0x6c4046c3f96c3ef6c3e56c3db6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xb6c3816c3776c36d6c3646c35a6c3516c3476c33e6c3356c32b6c3226c3196c3,
        0x106c3076c2fd6c2f46c2ec6c2e36c2da6c2d16c2c86c2c06c2b76c2ae6c2a66c,
        0x29d6c2956c28d6c2846c27c6c2746c26c6c2636c25b6c2536c24b6c2436c23c6,
        0xc2346c22c6c2246c21d6c2156c20e6c2066c1ff6c1f76c1f06c1e96c1e16c1da,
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
        0x7d7da7d7437d61d7d4797d26a7d00b7cd6b7ca9e7c7b87c4c07c1c27bec77bbd,
        0x57b8ee7b6137b34a7b0927adec7ab597a8d67a6657a4077a1b979f7a79d4b79b,
        0x2c7991b7971779520793367915978f8878dc178c0678a54788ac7870e7857978,
        0x3ec78268780eb77f7777e0a77ca477b45779ec7789a7774f77609774c87738d7,
        0x72587712876ffd76ed776db576c9876b7f76a6b7695b7684f767477664376542,
        0x764457634b76255761627607375f8675e9d75db675cd375bf275b1475a397596,
        0x07588a757b7756e6756177554b75481753b9752f4752307516f750af74ff274f,
        0x3774e7e74dc674d1074c5c74baa74afa74a4c7499f748f37484a747a2746fb74,
        0x656745b37451174470743d17433374297741fc74162740ca7403273f9d73f087,
        0x3e7573de273d5173cc173c3373ba573b1973a8d73a037397a738f27386a737e4,
        0x7375f736db73658735d573554734d473454733d673358732db7325f731e47316,
        0xa730f0730787300072f8972f1372e9e72e2972db572d4272ccf72c5e72bed72b,
        0x7d72b0d72a9e72a30729c372956728ea7287e72814727a972740726d77266f72,
        0x607725a072539724d47246e7240a723a572342722df7227c7221a721b9721587,
        0x20f8720987203971fda71f7c71f1e71ec171e6471e0871dac71d5171cf671c9c,
        0x71c4271be871b8f71b3771adf71a8771a30719d9719837192d718d8718837182,
        0xe717da7178671733716e07168d7163b715e97159871547714f6714a671456714,
        0x06713b7713687131a712cc7127e71231711e4711977114b710ff710b37106871,
        0x01d70fd270f8870f3e70ef470eab70e6270e1970dd170d8970d4170cf970cb27,
        0x0c6b70c2570bde70b9870b5370b0d70ac870a8370a3f709fa709b6709737092f,
        0x708ec708a97086770824707e2707a07075f7071d706dc7069b7065b7061b705d,
        0xb7059b7055b7051c704dd7049e7045f70421703e3703a5703687032a702ed702,
        0xb07027370237701fb701bf70183701477010c700d1700967005b700216ffe66f,
        0xfac6ff726ff396feff6fec66fe8d6fe546fe1b6fde36fdab6fd736fd3b6fd036,
        0xfccc6fc956fc5e6fc276fbf06fbba6fb836fb4d6fb176fae26faac6fa776fa42,
        0x6fa0d6f9d86f9a36f96f6f93a6f9066f8d26f89f6f86b6f8386f8056f7d26f79,
        0xf6f76c6f7396f7076f6d56f6a36f6716f63f6f60e6f5dc6f5ab6f57a6f5496f5,
        0x186f4e86f4b76f4876f4576f4276f3f76f3c76f3986f3696f3396f30a6f2db6f,
        0x2ad6f27e6f2506f2216f1f36f1c56f1976f16a6f13c6f10f6f0e16f0b46f0876,
        0xf05a6f02d6f0016efd46efa86ef7c6ef506ef246eef86eecc6eea16ee766ee4a,
        0x6ee1f6edf46edc96ed9f6ed746ed4a6ed1f6ecf56eccb6eca16ec776ec4d6ec2,
        0x46ebfa6ebd16eba86eb7f6eb566eb2d6eb046eadc6eab36ea8b6ea636ea3b6ea,
        0x136e9eb6e9c36e99b6e9746e94c6e9256e8fe6e8d76e8b06e8896e8626e83c6e,
        0x8156e7ef6e7c86e7a26e77c6e7566e7306e70b6e6e56e6c06e69a6e6756e6506,
        0xe62b6e6066e5e16e5bc6e5976e5736e54e6e52a6e5066e4e26e4be6e49a6e476,
        0x6e4526e42e6e40b6e3e76e3c46e3a16e37e6e35b6e3386e3156e2f26e2d06e2a,
        0xd6e28b6e2686e2466e2246e2026e1e06e1be6e19c6e17b6e1596e1386e1166e0,
        0xf56e0d46e0b36e0926e0716e0506e02f6e00e6dfee6dfcd6dfad6df8d6df6c6d,
        0xf4c6df2c6df0c6deec6decd6dead6de8d6de6e6de4f6de2f6de106ddf16ddd26,
        0xddb36dd946dd756dd566dd386dd196dcfb6dcdc6dcbe6dca06dc826dc646dc46,
        0x6dc286dc0a6dbec6dbcf6dbb16db946db766db596db3c6db1e6db016dae46dac,
        0x76daab6da8e6da716da556da386da1c6d9ff6d9e36d9c76d9ab6d98f6d9736d9,
        0x576d93b6d91f6d9036d8e86d8cc6d8b16d8966d87a6d85f6d8446d8296d80e6d,
        0x7f36d7d86d7bd6d7a36d7886d76d6d7536d7396d71e6d7046d6ea6d6d06d6b66,
        0xd69c6d6826d6686d64e6d6346d61b6d6016d5e86d5ce6d5b56d59c6d5836d56a,
        0x6d5506d5386d51f6d5066d4ed6d4d46d4bc6d4a36d48b6d4726d45a6d4416d42,
        0x96d4116d3f96d3e16d3c96d3b16d3996d3826d36a6d3526d33b6d3236d30c6d2,
        0xf46d2dd6d2c66d2af6d2986d2816d26a6d2536d23c6d2256d20e6d1f86d1e16d,
        0x1cb6d1b46d19e6d1886d1716d15b6d1456d12f6d1196d1036d0ed6d0d76d0c16,
        0xd0ac6d0966d0816d06b6d0566d0406d02b6d0166d0016cfeb6cfd66cfc16cfac,
        0x6cf976cf836cf6e6cf596cf456cf306cf1b6cf076cef36cede6ceca6ceb66cea,
        0x26ce8d6ce796ce656ce526ce3e6ce2a6ce166ce026cdef6cddb6cdc86cdb46cd,
        0xa16cd8e6cd7a6cd676cd546cd416cd2e6cd1b6cd086ccf56cce26ccd06ccbd6c,
        0xcaa6cc986cc856cc736cc606cc4e6cc3c6cc296cc176cc056cbf36cbe16cbcf6,
        0xcbbd6cbab6cb9a6cb886cb766cb656cb536cb426cb306cb1f6cb0d6cafc6caeb,
        0x6cada6cac96cab86caa76ca966ca856ca746ca636ca526ca426ca316ca216ca1,
        0x06ca006c9ef6c9df6c9cf6c9be6c9ae6c99e6c98e6c97e6c96e6c95e6c94e6c9,
        0x3f6c92f6c91f6c90f6c9006c8f06c8e16c8d26c8c26c8b36c8a46c8946c8856c,
        0x8766c8676c8586c8496c83a6c82b6c81d6c80e6c7ff6c7f16c7e26c7d46c7c56,
        0xc7b76c7a86c79a6c78c6c77e6c7706c7626c7536c7466c7386c72a6c71c6c70e,
        0x6c7006c6f36c6e56c6d86c6ca6c6bd6c6af6c6a26c6956c6876c67a6c66d6c66,
        0x06c6536c6466c6396c62c6c61f6c6126c6066c5f96c5ec6c5e06c5d36c5c76c5,
        0xba6c5ae6c5a26c5966c5896c57d6c5716c5656c5596c54d6c5416c5356c52a6c,
        0x51e6c5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c26c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43e6c4336c4296c41e6c4136c409,
        0x6c3ff6c3f46c3ea6c3e06c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x66c37c6c3726c3696c35f6c3566c34c6c3436c3396c3306c3276c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cd6c2c46c2bb6c2b36c2aa6c2a26c,
        0x2996c2916c2886c2806c2786c2706c2676c25f6c2576c24f6c2476c2406c2386,
        0xc2306c2286c2216c2196c2116c20a6c2026c1fb6c1f46c1ec6c1e56c1de6c1d7,
        0x6c1cf6c1c86c1c16c1ba6c1b46c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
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

private def grid := tile 144 214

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
        checkHeight grid (reachTick 144 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 214 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 214 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 214 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P214
