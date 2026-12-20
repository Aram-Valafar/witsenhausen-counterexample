import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbcd7cb357ca3e7c8f17c7597c5887c37d7c14f7bf037bca17ba317b7b,
        0xe7b5477b2d17b05e7adf67ab957a93f7a6f47a4b37a2807a05979e3e79c2d79a,
        0x2a7983279645794637928c790bf78efd78d4578b95789f078852786bd7853178,
        0x3ad78230780bb77f4c77de577c8577b2b779d77788977742775ff774c27738b7,
        0x72587712b7700376ede76dbf76ca476b8e76a7b7696d768627675c7665976559,
        0x7645d76365762707617e7608f75fa475ebb75dd575cf375c1375b3575a5b7598,
        0x3758ad757da757097563b7556f754a6753de753197525675195750d57501874f,
        0x5d74ea474ded74d3774c8374bd174b2174a73749c67491b74871747c97472374,
        0x67e745da7453874498743f87435b742be742237418a740f17405a73fc473f2f7,
        0x3e9c73e0a73d7973ce973c5a73bcc73b4073ab473a2a739a173918738917380b,
        0x73786737017367e735fc7357a734fa7347a733fc7337e73301732857320a7318,
        0xf731167309d7302572fae72f3872ec272e4e72dda72d6672cf472c8272c1172b,
        0xa172b3172ac272a54729e77297a7290d728a272837727cd72763726fa7269272,
        0x62a725c37255c724f6724917242c723c872364723017229e7223c721db7217a7,
        0x2119720b97205a71ffb71f9d71f3f71ee271e8571e2971dcd71d7171d1671cbc,
        0x71c6271c0871baf71b5771aff71aa771a50719f9719a27194c718f7718a27184,
        0xd717f9717a571751716fe716ac7165971607715b67156571514714c471474714,
        0x24713d57138671337712e97129b7124e71201711b4711687111c710d07108471,
        0x03970fef70fa470f5a70f1070ec770e7e70e3570ded70da470d5c70d1570cce7,
        0x0c8770c4070bfa70bb470b6e70b2870ae370a9e70a5970a15709d17098d7094a,
        0x70906708c3708817083e707fc707ba7077970737706f6706b57067470634705f,
        0x4705b47057470535704f6704b7704787043a703fc703be703807034370306702,
        0xc97028c7024f70213701d77019b7015f70124700e9700ae70073700386fffe6f,
        0xfc46ff8a6ff506ff176fedd6fea46fe6b6fe336fdfa6fdc26fd8a6fd526fd1a6,
        0xfce36fcab6fc746fc3d6fc076fbd06fb9a6fb646fb2e6faf86fac26fa8d6fa58,
        0x6fa236f9ee6f9b96f9856f9506f91c6f8e86f8b46f8816f84d6f81a6f7e76f7b,
        0x46f7816f74e6f71c6f6ea6f6b86f6866f6546f6226f5f16f5c06f58f6f55e6f5,
        0x2d6f4fc6f4cc6f49b6f46b6f43b6f40b6f3dc6f3ac6f37d6f34d6f31e6f2ef6f,
        0x2c06f2926f2636f2356f2076f1d96f1ab6f17d6f14f6f1226f0f56f0c76f09a6,
        0xf06d6f0416f0146efe76efbb6ef8f6ef636ef376ef0b6eedf6eeb46ee886ee5d,
        0x6ee326ee076eddc6edb16ed866ed5c6ed326ed076ecdd6ecb36ec896ec606ec3,
        0x66ec0c6ebe36ebba6eb916eb686eb3f6eb166eaed6eac56ea9c6ea746ea4c6ea,
        0x246e9fc6e9d46e9ad6e9856e95d6e9366e90f6e8e86e8c16e89a6e8736e84c6e,
        0x8266e8006e7d96e7b36e78d6e7676e7416e71b6e6f66e6d06e6ab6e6856e6606,
        0xe63b6e6166e5f16e5cc6e5a76e5836e55e6e53a6e5166e4f26e4cd6e4a96e486,
        0x6e4626e43e6e41b6e3f76e3d46e3b16e38d6e36a6e3476e3246e3026e2df6e2b,
        0xc6e29a6e2786e2556e2336e2116e1ef6e1cd6e1ab6e18a6e1686e1466e1256e1,
        0x046e0e26e0c16e0a06e07f6e05e6e03e6e01d6dffc6dfdc6dfbb6df9b6df7b6d,
        0xf5b6df3b6df1b6defb6dedb6debb6de9c6de7c6de5d6de3d6de1e6ddff6dde06,
        0xddc16dda26dd836dd646dd466dd276dd086dcea6dccc6dcad6dc8f6dc716dc53,
        0x6dc356dc176dbfa6dbdc6dbbe6dba16db836db666db496db2c6db0f6daf26dad,
        0x56dab86da9b6da7e6da626da456da296da0c6d9f06d9d46d9b76d99b6d97f6d9,
        0x636d9486d92c6d9106d8f46d8d96d8bd6d8a26d8876d86b6d8506d8356d81a6d,
        0x7ff6d7e46d7ca6d7af6d7946d77a6d75f6d7456d72a6d7106d6f66d6dc6d6c26,
        0xd6a86d68e6d6746d65a6d6406d6276d60d6d5f46d5da6d5c16d5a76d58e6d575,
        0x6d55c6d5436d52a6d5116d4f86d4e06d4c76d4ae6d4966d47d6d4656d44d6d43,
        0x46d41c6d4046d3ec6d3d46d3bc6d3a46d38d6d3756d35d6d3466d32e6d3176d2,
        0xff6d2e86d2d16d2b96d2a26d28b6d2746d25d6d2466d2306d2196d2026d1ec6d,
        0x1d56d1bf6d1a86d1926d17c6d1656d14f6d1396d1236d10d6d0f76d0e16d0cc6,
        0xd0b66d0a06d08b6d0756d0606d04a6d0356d0206d00a6cff56cfe06cfcb6cfb6,
        0x6cfa16cf8c6cf786cf636cf4e6cf3a6cf256cf116cefc6cee86ced36cebf6cea,
        0xb6ce976ce836ce6f6ce5b6ce476ce336ce1f6ce0c6cdf86cde46cdd16cdbd6cd,
        0xaa6cd976cd836cd706cd5d6cd4a6cd376cd246cd116ccfe6cceb6ccd86ccc66c,
        0xcb36cca06cc8e6cc7b6cc696cc576cc446cc326cc206cc0e6cbfc6cbea6cbd86,
        0xcbc66cbb46cba26cb906cb7f6cb6d6cb5b6cb4a6cb386cb276cb166cb046caf3,
        0x6cae26cad16cac06caaf6ca9e6ca8d6ca7c6ca6b6ca5a6ca4a6ca396ca286ca1,
        0x86ca076c9f76c9e76c9d66c9c66c9b66c9a66c9966c9866c9766c9666c9566c9,
        0x466c9366c9276c9176c9076c8f86c8e86c8d96c8c96c8ba6c8ab6c89c6c88c6c,
        0x87d6c86e6c85f6c8506c8416c8336c8246c8156c8066c7f86c7e96c7db6c7cc6,
        0xc7be6c7af6c7a16c7936c7856c7766c7686c75a6c74c6c73e6c7306c7236c715,
        0x6c7076c6f96c6ec6c6de6c6d16c6c36c6b66c6a86c69b6c68e6c6806c6736c66,
        0x66c6596c64c6c63f6c6326c6256c6196c60c6c5ff6c5f36c5e66c5d96c5cd6c5,
        0xc06c5b46c5a86c59b6c58f6c5836c5776c56b6c55f6c5536c5476c53b6c52f6c,
        0x5236c5186c50c6c5006c4f56c4e96c4de6c4d36c4c76c4bc6c4b16c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44e6c4436c4386c42e6c4236c4196c40e,
        0x6c4046c3f96c3ef6c3e56c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3816c3776c36d6c3646c35a6c3516c3476c33e6c3346c32b6c3226c3196c3,
        0x106c3066c2fd6c2f46c2eb6c2e36c2da6c2d16c2c86c2bf6c2b76c2ae6c2a66c,
        0x29d6c2956c28c6c2846c27c6c2746c26b6c2636c25b6c2536c24b6c2436c23c6,
        0xc2346c22c6c2246c21d6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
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
        0x7cbe67cb807cab87c9967c8227c66d7c47e7c2617c0247bdcc7bb637b8f17b67,
        0xc7b4067b1917af247acbf7aa647a8147a5cf7a3957a16879f4779d3179b27799,
        0x2a797387955179374791a278fdb78e1e78c6a78ac07891e78785785f57846d78,
        0x2ec781747800277e9777d3377bd677a7f7792e777e47769f7755f77425772f07,
        0x71c07709576f6f76e4e76d3176c1876b03769f3768e7767de766d9765d8764da,
        0x763e0762ea761f6761067601975f2f75e4875d6375c8275ba375ac7759ee7591,
        0x77584375771756a2755d57550a754417537b752b7751f5751347507674fba74f,
        0x0074e4874d9174cdd74c2a74b7974aca74a1c74970748c67481d74776746d074,
        0x62c74589744e874448743a97430c74271741d67413d740a57400f73f7973ee57,
        0x3e5373dc173d3073ca173c1373b8673afa73a6f739e57395c738d47384e737c8,
        0x73743736bf7363d735bb7353a734ba7343b733bc7333f732c373247731cc7315,
        0x2730d97306172fea72f7372efd72e8872e1372da072d2d72cbb72c4a72bd972b,
        0x6972afa72a8b72a1d729b072943728d77286c72802727987272e726c67265e72,
        0x5f67258f72529724c37245e723fa7239672332722cf7226d7220b721aa721497,
        0x20e97208a7202a71fcc71f6e71f1071eb371e5771dfa71d9f71d4471ce971c8f,
        0x71c3571bdc71b8371b2b71ad371a7b71a24719ce7197771922718cc718777182,
        0x3717cf7177b71728716d57168271630715df7158d7153c714ec7149c7144c713,
        0xfc713ad7135f71310712c27127571227711da7118e71142710f6710aa7105f71,
        0x01470fc970f7f70f3570eec70ea270e5970e1170dc870d8070d3970cf170caa7,
        0x0c6370c1d70bd670b9170b4b70b0670ac170a7c70a37709f3709af7096b70928,
        0x708e5708a27085f7081d707db707997075870716706d5706957065470614705d,
        0x4705947055570515704d670498704597041b703dd7039f7036170324702e7702,
        0xaa7026d70231701f5701b97017d7014170106700cb70090700557001b6ffe16f,
        0xfa76ff6d6ff336fefa6fec16fe886fe4f6fe166fdde6fda66fd6e6fd366fcfe6,
        0xfcc76fc906fc596fc226fbeb6fbb56fb7f6fb496fb136fadd6faa86fa726fa3d,
        0x6fa086f9d36f99f6f96a6f9366f9026f8ce6f89a6f8676f8346f8006f7cd6f79,
        0xa6f7686f7356f7036f6d16f69f6f66d6f63b6f60a6f5d86f5a76f5766f5456f5,
        0x146f4e46f4b36f4836f4536f4236f3f36f3c46f3946f3656f3366f3076f2d86f,
        0x2a96f27b6f24c6f21e6f1f06f1c26f1946f1666f1396f10b6f0de6f0b16f0846,
        0xf0576f02a6effe6efd16efa56ef796ef4d6ef216eef56eec96ee9e6ee736ee47,
        0x6ee1c6edf16edc66ed9c6ed716ed476ed1c6ecf26ecc86ec9e6ec746ec4b6ec2,
        0x16ebf86ebce6eba56eb7c6eb536eb2a6eb026ead96eab16ea886ea606ea386ea,
        0x106e9e86e9c06e9996e9716e94a6e9236e8fb6e8d46e8ad6e8876e8606e8396e,
        0x8136e7ec6e7c66e7a06e77a6e7546e72e6e7086e6e36e6bd6e6986e6736e64d6,
        0xe6286e6036e5df6e5ba6e5956e5716e54c6e5286e5046e4df6e4bb6e4986e474,
        0x6e4506e42c6e4096e3e56e3c26e39f6e37c6e3596e3366e3136e2f06e2ce6e2a,
        0xb6e2896e2666e2446e2226e2006e1de6e1bc6e19a6e1796e1576e1366e1146e0,
        0xf36e0d26e0b16e0906e06f6e04e6e02d6e00d6dfec6dfcc6dfab6df8b6df6b6d,
        0xf4b6df2b6df0b6deeb6decb6deab6de8c6de6c6de4d6de2e6de0e6ddef6ddd06,
        0xddb16dd926dd746dd556dd366dd186dcf96dcdb6dcbd6dc9e6dc806dc626dc44,
        0x6dc266dc096dbeb6dbcd6dbb06db926db756db576db3a6db1d6db006dae36dac,
        0x66daa96da8d6da706da536da376da1a6d9fe6d9e26d9c66d9a96d98d6d9716d9,
        0x556d93a6d91e6d9026d8e76d8cb6d8b06d8946d8796d85e6d8436d8286d80d6d,
        0x7f26d7d76d7bc6d7a16d7876d76c6d7526d7376d71d6d7036d6e96d6cf6d6b56,
        0xd69b6d6816d6676d64d6d6336d61a6d6006d5e76d5cd6d5b46d59b6d5826d569,
        0x6d54f6d5376d51e6d5056d4ec6d4d36d4bb6d4a26d48a6d4716d4596d4416d42,
        0x86d4106d3f86d3e06d3c86d3b06d3986d3816d3696d3516d33a6d3226d30b6d2,
        0xf46d2dc6d2c56d2ae6d2976d2806d2696d2526d23b6d2246d20e6d1f76d1e06d,
        0x1ca6d1b36d19d6d1876d1706d15a6d1446d12e6d1186d1026d0ec6d0d66d0c16,
        0xd0ab6d0956d0806d06a6d0556d0406d02a6d0156d0006cfeb6cfd66cfc16cfac,
        0x6cf976cf826cf6d6cf596cf446cf2f6cf1b6cf066cef26cede6cec96ceb56cea,
        0x16ce8d6ce796ce656ce516ce3d6ce296ce166ce026cdee6cddb6cdc76cdb46cd,
        0xa06cd8d6cd7a6cd676cd536cd406cd2d6cd1a6cd076ccf56cce26cccf6ccbc6c,
        0xcaa6cc976cc856cc726cc606cc4d6cc3b6cc296cc176cc056cbf36cbe16cbcf6,
        0xcbbd6cbab6cb996cb876cb766cb646cb536cb416cb306cb1e6cb0d6cafc6caea,
        0x6cad96cac86cab76caa66ca956ca846ca736ca636ca526ca416ca316ca206ca1,
        0x06c9ff6c9ef6c9de6c9ce6c9be6c9ae6c99e6c98e6c97e6c96e6c95e6c94e6c9,
        0x3e6c92e6c91f6c90f6c9006c8f06c8e16c8d16c8c26c8b26c8a36c8946c8856c,
        0x8766c8676c8586c8496c83a6c82b6c81c6c80e6c7ff6c7f06c7e26c7d36c7c56,
        0xc7b76c7a86c79a6c78c6c77d6c76f6c7616c7536c7456c7376c7296c71c6c70e,
        0x6c7006c6f26c6e56c6d76c6ca6c6bc6c6af6c6a26c6946c6876c67a6c66d6c66,
        0x06c6536c6466c6396c62c6c61f6c6126c6066c5f96c5ec6c5e06c5d36c5c76c5,
        0xba6c5ae6c5a26c5956c5896c57d6c5716c5656c5596c54d6c5416c5356c5296c,
        0x51e6c5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c26c4b66c4ab6c4a06c4956,
        0xc48a6c47f6c4746c4696c45e6c4536c4486c43e6c4336c4286c41e6c4136c409,
        0x6c3fe6c3f46c3ea6c3e06c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x66c37c6c3726c3696c35f6c3556c34c6c3426c3396c3306c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cd6c2c46c2bb6c2b36c2aa6c2a26c,
        0x2996c2916c2886c2806c2786c2706c2676c25f6c2576c24f6c2476c23f6c2386,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1de6c1d6,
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

private def grid := tile 144 211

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
        checkHeight grid (reachTick 144 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 211 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 211 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 211 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 211 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 211 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 211 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 211 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P211
