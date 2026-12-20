import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f07a7c07a7707a7027a6777a5d37a5117a43b7a34d7a24c7a1387a01,
        0x779ee679daa79c6379b14799be7986479704795a17943c792d7791707900978e,
        0xa378d3f78bdc78a7c7891d787c27866978514783c2782747812977fe277e9f77,
        0xd5e77c2377aea779b677885777587762f77509773e7772c9771ae7709776f837,
        0x6e7376d6676c5c76b5676a5276952768557675b76664765707647f76390762a5,
        0x761bc760d675ff275f1175e3275d5675c7c75ba575ad0759fd7592d7585e7579,
        0x2756c8756007553a75477753b5752f5752377517a750c07500874f5174e9c74d,
        0xe874d3774c8774bd874b2b74a80749d67492e74887747e27473e7469c745fb74,
        0x55b744bd7442074384742ea74251741b9741227408d73ff973f6673ed473e437,
        0x3db373d2573c9773c0b73b8073af573a6c739e47395d738d673851737cd73749,
        0x736c773645735c573545734c673448733cb7334f732d473259731df73166730e,
        0xe730777300072f8a72f1572ea172e2e72dbb72d4972cd772c6672bf672b8772b,
        0x1972aab72a3d729d172965728f97288f72825727bb72752726ea726827261b72,
        0x5b57254f724ea7248572421723bd7235a722f87229672235721d472173721147,
        0x20b47205571ff771f9971f3c71edf71e8371e2771dcc71d7171d1671cbc71c63,
        0x71c0a71bb171b5971b0171aaa71a53719fc719a671951718fc718a771853717f,
        0xf717ab7175871705716b3716617160f715be7156d7151d714cd7147d7142e713,
        0xdf7139071342712f4712a6712597120c711c07117371128710dc710917104670,
        0xffb70fb170f6770f1e70ed570e8c70e4370dfb70db370d6b70d2470cdc70c967,
        0x0c4f70c0970bc370b7d70b3870af370aae70a6a70a25709e27099e7095a70917,
        0x708d470892708507080d707cc7078a7074970708706c7706877064670606705c,
        0x6705877054870509704ca7048b7044d7040f703d1703937035670319702dc702,
        0x9f7026370227701ea701af7017370138700fd700c2700877004c700126ffd86f,
        0xf9e6ff656ff2b6fef26feb96fe806fe476fe0f6fdd76fd9f6fd676fd2f6fcf86,
        0xfcc06fc896fc526fc1c6fbe56fbaf6fb796fb436fb0d6fad86faa26fa6d6fa38,
        0x6fa036f9cf6f99a6f9666f9326f8fe6f8ca6f8966f8636f8306f7fd6f7ca6f79,
        0x76f7646f7326f7006f6ce6f69c6f66a6f6386f6076f5d66f5a56f5746f5436f5,
        0x126f4e26f4b16f4816f4516f4216f3f26f3c26f3936f3646f3346f3056f2d76f,
        0x2a86f27a6f24b6f21d6f1ef6f1c16f1936f1666f1386f10b6f0de6f0b06f0846,
        0xf0576f02a6effe6efd16efa56ef796ef4d6ef216eef56eeca6ee9e6ee736ee48,
        0x6ee1d6edf26edc76ed9d6ed726ed486ed1d6ecf36ecc96ec9f6ec766ec4c6ec2,
        0x36ebf96ebd06eba76eb7e6eb556eb2c6eb036eadb6eab26ea8a6ea626ea3a6ea,
        0x126e9ea6e9c26e99b6e9736e94c6e9256e8fe6e8d76e8b06e8896e8626e83c6e,
        0x8156e7ef6e7c96e7a36e77d6e7576e7316e70b6e6e66e6c06e69b6e6766e6516,
        0xe62c6e6076e5e26e5bd6e5986e5746e5506e52b6e5076e4e36e4bf6e49b6e477,
        0x6e4546e4306e40d6e3e96e3c66e3a36e3806e35d6e33a6e3176e2f46e2d26e2a,
        0xf6e28d6e26a6e2486e2266e2046e1e26e1c06e19f6e17d6e15b6e13a6e1196e0,
        0xf76e0d66e0b56e0946e0736e0526e0326e0116dff16dfd06dfb06df8f6df6f6d,
        0xf4f6df2f6df0f6deef6ded06deb06de916de716de526de326de136ddf46ddd56,
        0xddb66dd976dd786dd5a6dd3b6dd1d6dcfe6dce06dcc26dca36dc856dc676dc49,
        0x6dc2b6dc0e6dbf06dbd26dbb56db976db7a6db5d6db3f6db226db056dae86dac,
        0xb6daaf6da926da756da596da3c6da206da036d9e76d9cb6d9af6d9936d9776d9,
        0x5b6d93f6d9236d9086d8ec6d8d16d8b56d89a6d87e6d8636d8486d82d6d8126d,
        0x7f76d7dc6d7c26d7a76d78c6d7726d7576d73d6d7236d7086d6ee6d6d46d6ba6,
        0xd6a06d6866d66c6d6536d6396d61f6d6066d5ec6d5d36d5ba6d5a06d5876d56e,
        0x6d5556d53c6d5236d50a6d4f26d4d96d4c06d4a86d48f6d4776d45f6d4466d42,
        0xe6d4166d3fe6d3e66d3ce6d3b66d39e6d3866d36f6d3576d3406d3286d3116d2,
        0xf96d2e26d2cb6d2b46d29d6d2866d26f6d2586d2416d22a6d2136d1fd6d1e66d,
        0x1d06d1b96d1a36d18d6d1766d1606d14a6d1346d11e6d1086d0f26d0dc6d0c76,
        0xd0b16d09b6d0866d0706d05b6d0456d0306d01b6d0066cff06cfdb6cfc66cfb1,
        0x6cf9d6cf886cf736cf5e6cf4a6cf356cf216cf0c6cef86cee36cecf6cebb6cea,
        0x76ce936ce7f6ce6b6ce576ce436ce2f6ce1b6ce086cdf46cde06cdcd6cdb96cd,
        0xa66cd936cd7f6cd6c6cd596cd466cd336cd206cd0d6ccfa6cce76ccd56ccc26c,
        0xcaf6cc9d6cc8a6cc786cc656cc536cc416cc2e6cc1c6cc0a6cbf86cbe66cbd46,
        0xcbc26cbb06cb9f6cb8d6cb7b6cb6a6cb586cb476cb356cb246cb126cb016caf0,
        0x6cadf6cace6cabd6caac6ca9b6ca8a6ca796ca686ca576ca476ca366ca266ca1,
        0x56ca056c9f46c9e46c9d46c9c36c9b36c9a36c9936c9836c9736c9636c9536c9,
        0x436c9346c9246c9146c9056c8f56c8e66c8d66c8c76c8b86c8a86c8996c88a6c,
        0x87b6c86c6c85d6c84e6c83f6c8306c8226c8136c8046c7f66c7e76c7d86c7ca6,
        0xc7bc6c7ad6c79f6c7916c7826c7746c7666c7586c74a6c73c6c72e6c7216c713,
        0x6c7056c6f76c6ea6c6dc6c6cf6c6c16c6b46c6a66c6996c68c6c67f6c6726c66,
        0x46c6576c64a6c63d6c6316c6246c6176c60a6c5fe6c5f16c5e46c5d86c5cb6c5,
        0xbf6c5b36c5a66c59a6c58e6c5826c5756c5696c55d6c5516c5466c53a6c52e6c,
        0x5226c5166c50b6c4ff6c4f46c4e86c4dd6c4d16c4c66c4bb6c4af6c4a46c4996,
        0xc48e6c4836c4786c46d6c4626c4576c44d6c4426c4376c42d6c4226c4176c40d,
        0x6c4036c3f86c3ee6c3e46c3d96c3cf6c3c56c3bb6c3b16c3a76c39d6c3936c38,
        0xa6c3806c3766c36c6c3636c3596c3506c3466c33d6c3346c32a6c3216c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2d96c2d06c2c76c2bf6c2b66c2ae6c2a56c,
        0x29d6c2946c28c6c2836c27b6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2336c22b6c2246c21c6c2146c20d6c2056c1fe6c1f76c1ef6c1e86c1e16c1da,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1b06c1a96c1a26c19b6c1956c18e6c1876c18,
        0x16c17b6c1746c16e6c1676c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12b6c1266c1206c11a6c1156c10f6c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0ea6c0e56c0e06c0db6c0d66c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f87a7d87a7987a7397a6bc7a6247a5717a4a57a3c37a2cc7a1c17a0a679f7,
        0xd79e4779d0579bba79a687990f797b279651794ed7938779221790bb78f5478d,
        0xef78c8c78b2a789cb7886d78714785bd7846a7831a781cd7808477f3f77dfd77,
        0xcbf77b8577a4f7791c777ed776c27759b77477773577723b771227700c76efa7,
        0x6deb76ce076bd876ad3769d1768d3767d7766df765e9764f7764077631a7622f,
        0x761487606375f8175ea175dc375ce875c1075b3a75a6675994758c5757f87572,
        0xd756647559d754d8754157535475295751d87511d7506374fac74ef674e4274d,
        0x8f74cde74c2f74b8174ad574a2b74982748da7483474790746ed7464b745ab74,
        0x50c7446e743d2743377429d742057416d740d77404273faf73f1c73e8b73dfb7,
        0x3d6c73cde73c5173bc573b3a73ab073a28739a073919738937380f7378b73708,
        0x73686736057358573505734877340a7338d73311732967321c731a37312a730b,
        0x27303b72fc572f5072edb72e6772df472d8172d1072c9f72c2e72bbf72b5072a,
        0xe172a7472a077299b7292f728c472859727f0727877271e726b67264f725e872,
        0x5827251c724b772453723ef7238c72329722c77226572204721a372143720e47,
        0x20857202671fc871f6b71f0d71eb171e5571df971d9e71d4371ce971c8f71c36,
        0x71bdd71b8571b2d71ad571a7e71a28719d17197c71926718d17187d71828717d,
        0x5717817172e716dc7168a71638715e77159571545714f5714a57145571406713,
        0xb7713697131b712cd7128071232711e6711997114d71102710b67106b7102170,
        0xfd670f8c70f4370ef970eb070e6770e1f70dd770d8f70d4770d0070cb970c727,
        0x0c2c70be670ba070b5b70b1570ad170a8c70a4870a03709c07097c70939708f6,
        0x708b3708717082e707ed707ab7076970728706e7706a77066670626705e6705a,
        0x77056770528704e9704ab7046c7042e703f0703b27037570337702fa702be702,
        0x817024570208701cd70191701557011a700df700a47006a7002f6fff56ffbb6f,
        0xf816ff486ff0e6fed56fe9c6fe646fe2b6fdf36fdbb6fd836fd4b6fd136fcdc6,
        0xfca56fc6e6fc376fc006fbca6fb946fb5e6fb286faf26fabd6fa886fa536fa1e,
        0x6f9e96f9b46f9806f94c6f9186f8e46f8b06f87d6f8496f8166f7e36f7b06f77,
        0xe6f74b6f7196f6e76f6b56f6836f6516f6206f5ee6f5bd6f58c6f55b6f52a6f4,
        0xfa6f4ca6f4996f4696f4396f40a6f3da6f3aa6f37b6f34c6f31d6f2ee6f2bf6f,
        0x2916f2626f2346f2066f1d86f1aa6f17c6f14f6f1216f0f46f0c76f09a6f06d6,
        0xf0406f0146efe76efbb6ef8f6ef636ef376ef0b6eee06eeb46ee896ee5e6ee32,
        0x6ee076eddd6edb26ed876ed5d6ed336ed086ecde6ecb46ec8b6ec616ec376ec0,
        0xe6ebe46ebbb6eb926eb696eb406eb186eaef6eac76ea9e6ea766ea4e6ea266e9,
        0xfe6e9d66e9af6e9876e9606e9386e9116e8ea6e8c36e89c6e8766e84f6e8296e,
        0x8026e7dc6e7b66e7906e76a6e7446e71e6e6f96e6d36e6ae6e6886e6636e63e6,
        0xe6196e5f46e5cf6e5ab6e5866e5626e53d6e5196e4f56e4d16e4ad6e4896e465,
        0x6e4426e41e6e3fb6e3d76e3b46e3916e36e6e34b6e3286e3066e2e36e2c06e29,
        0xe6e27c6e2596e2376e2156e1f36e1d16e1af6e18e6e16c6e14b6e1296e1086e0,
        0xe76e0c66e0a56e0846e0636e0426e0216e0016dfe06dfc06dfa06df7f6df5f6d,
        0xf3f6df1f6deff6dee06dec06dea06de816de616de426de236de046dde56ddc66,
        0xdda76dd886dd696dd4a6dd2c6dd0d6dcef6dcd16dcb26dc946dc766dc586dc3a,
        0x6dc1c6dbff6dbe16dbc36dba66db896db6b6db4e6db316db146daf76dada6dab,
        0xd6daa06da836da676da4a6da2e6da116d9f56d9d96d9bd6d9a16d9856d9696d9,
        0x4d6d9316d9156d8fa6d8de6d8c36d8a76d88c6d8716d8566d83b6d8206d8056d,
        0x7ea6d7cf6d7b46d79a6d77f6d7656d74a6d7306d7166d6fb6d6e16d6c76d6ad6,
        0xd6936d6796d6606d6466d62c6d6136d5f96d5e06d5c66d5ad6d5946d57b6d562,
        0x6d5496d5306d5176d4fe6d4e56d4cd6d4b46d49c6d4836d46b6d4526d43a6d42,
        0x26d40a6d3f26d3da6d3c26d3aa6d3926d37b6d3636d34b6d3346d31c6d3056d2,
        0xee6d2d66d2bf6d2a86d2916d27a6d2636d24c6d2356d21f6d2086d1f16d1db6d,
        0x1c46d1ae6d1986d1816d16b6d1556d13f6d1296d1136d0fd6d0e76d0d16d0bc6,
        0xd0a66d0906d07b6d0656d0506d03b6d0256d0106cffb6cfe66cfd16cfbc6cfa7,
        0x6cf926cf7d6cf696cf546cf3f6cf2b6cf166cf026ceee6ced96cec56ceb16ce9,
        0xd6ce896ce756ce616ce4d6ce396ce256ce116cdfe6cdea6cdd76cdc36cdb06cd,
        0x9c6cd896cd766cd636cd506cd3c6cd296cd176cd046ccf16ccde6cccb6ccb96c,
        0xca66cc936cc816cc6f6cc5c6cc4a6cc386cc256cc136cc016cbef6cbdd6cbcb6,
        0xcbb96cba86cb966cb846cb726cb616cb4f6cb3e6cb2c6cb1b6cb0a6caf96cae7,
        0x6cad66cac56cab46caa36ca926ca816ca716ca606ca4f6ca3e6ca2e6ca1d6ca0,
        0xd6c9fc6c9ec6c9dc6c9cb6c9bb6c9ab6c99b6c98b6c97b6c96b6c95b6c94b6c9,
        0x3c6c92c6c91c6c90d6c8fd6c8ee6c8de6c8cf6c8bf6c8b06c8a16c8926c8836c,
        0x8736c8646c8566c8476c8386c8296c81a6c80b6c7fd6c7ee6c7e06c7d16c7c36,
        0xc7b46c7a66c7986c78a6c77b6c76d6c75f6c7516c7436c7356c7276c71a6c70c,
        0x6c6fe6c6f16c6e36c6d56c6c86c6bb6c6ad6c6a06c6936c6856c6786c66b6c65,
        0xe6c6516c6446c6376c62a6c61d6c6116c6046c5f76c5eb6c5de6c5d26c5c56c5,
        0xb96c5ac6c5a06c5946c5886c57c6c56f6c5636c5576c54b6c5406c5346c5286c,
        0x51c6c5116c5056c4f96c4ee6c4e26c4d76c4cc6c4c06c4b56c4aa6c49f6c4946,
        0xc4886c47d6c4736c4686c45d6c4526c4476c43d6c4326c4276c41d6c4126c408,
        0x6c3fd6c3f36c3e96c3df6c3d46c3ca6c3c06c3b66c3ac6c3a26c3986c38e6c38,
        0x56c37b6c3716c3686c35e6c3556c34b6c3426c3386c32f6c3266c31c6c3136c3,
        0x0a6c3016c2f86c2ef6c2e66c2dd6c2d56c2cc6c2c36c2ba6c2b26c2a96c2a16c,
        0x2986c2906c2886c27f6c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc22f6c2286c2206c2186c2116c2096c2026c1fa6c1f36c1ec6c1e46c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a56c19f6c1986c1916c18b6c1846c17,
        0xe6c1776c1716c16b6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0816c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 202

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
        checkHeight grid (reachTick 144 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 202 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 202 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 202 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 202 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 202 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 202 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P202
