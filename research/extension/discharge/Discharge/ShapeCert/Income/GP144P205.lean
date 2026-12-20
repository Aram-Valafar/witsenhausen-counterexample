import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3e87b3a27b32e7b28f7b1c77b0dc7afcc7ae9f7ad587abf87aa847a90,
        0x27a7727a5d77a4327a28a7a0dc79f2e79d7e79bcd79a1f79874796cb79525793,
        0x84791e87904f78ebd78d2f78ba678a24788a77872f785bd78450782e97818778,
        0x02a77ed377d8177c3477aec779aa7786b77732775fd774cd773a077279771557,
        0x703676f1b76e0476cf076be176ad5769cc768c8767c6766c8765cd764d6763e1,
        0x762f076202761167602d75f4775e6475d8475ca675bcb75af275a1c759487587,
        0x7757a7756da756107554775481753bc752fa752397517b750bf7500474f4b74e,
        0x9474ddf74d2c74c7a74bca74b1c74a6f749c47491b74873747cc747277468474,
        0x5e274541744a27440474367742cc7423274199741027406c73fd773f4373eb17,
        0x3e1f73d8f73d0073c7273be573b5973ace73a45739bc73934738ae73828737a3,
        0x7371f7369d7361b7359a7351a7349b7341d7339f73323732a77322c731b27313,
        0x9730c17304972fd272f5c72ee772e7372dff72d8c72d1a72ca872c3772bc772b,
        0x5872ae972a7b72a0e729a172935728ca7285f727f57278b72722726ba7265272,
        0x5eb725857251f724ba72455723f17238d7232a722c87226672204721a3721437,
        0x20e3720847202571fc771f6971f0c71eaf71e5371df771d9c71d4171ce671c8c,
        0x71c3371bda71b8171b2971ad171a7a71a23719cd7197771921718cc718777182,
        0x3717cf7177c71729716d67168471632715e07158f7153e714ee7149e7144e713,
        0xff713b07136171313712c5712787122b711de7119271145710fa710ae7106371,
        0x01870fce70f8470f3a70ef070ea770e5e70e1670dce70d8670d3e70cf770cb07,
        0x0c6970c2370bdc70b9770b5170b0c70ac770a8270a3e709fa709b6709727092f,
        0x708ec708a97086670824707e2707a17075f7071e706dd7069c7065c7061c705d,
        0xc7059c7055d7051d704de704a07046170423703e5703a77036a7032c702ef702,
        0xb27027670239701fd701c1701867014a7010f700d4700997005e700246ffea6f,
        0xfb06ff766ff3c6ff036feca6fe916fe586fe206fde76fdaf6fd776fd3f6fd086,
        0xfcd06fc996fc626fc2b6fbf56fbbe6fb886fb526fb1c6fae76fab16fa7c6fa47,
        0x6fa126f9dd6f9a96f9746f9406f90c6f8d86f8a46f8716f83d6f80a6f7d76f7a,
        0x46f7726f73f6f70d6f6db6f6a96f6776f6456f6146f5e26f5b16f5806f54f6f5,
        0x1f6f4ee6f4be6f48d6f45d6f42d6f3fe6f3ce6f39f6f36f6f3406f3116f2e26f,
        0x2b36f2856f2566f2286f1fa6f1cc6f19e6f1716f1436f1166f0e86f0bb6f08e6,
        0xf0616f0356f0086efdc6efaf6ef836ef576ef2b6eeff6eed46eea86ee7d6ee52,
        0x6ee276edfc6edd16eda66ed7c6ed516ed276ecfd6ecd36eca96ec7f6ec556ec2,
        0xc6ec026ebd96ebb06eb876eb5e6eb356eb0c6eae36eabb6ea936ea6a6ea426ea,
        0x1a6e9f36e9cb6e9a36e97c6e9546e92d6e9066e8df6e8b86e8916e86a6e8446e,
        0x81d6e7f76e7d06e7aa6e7846e75e6e7386e7136e6ed6e6c86e6a26e67d6e6586,
        0xe6336e60e6e5e96e5c46e59f6e57b6e5566e5326e50e6e4ea6e4c66e4a26e47e,
        0x6e45a6e4376e4136e3f06e3cc6e3a96e3866e3636e3406e31d6e2fa6e2d86e2b,
        0x56e2936e2716e24e6e22c6e20a6e1e86e1c66e1a56e1836e1616e1406e11e6e0,
        0xfd6e0dc6e0bb6e09a6e0796e0586e0376e0176dff66dfd66dfb56df956df756d,
        0xf556df356df156def56ded56deb56de966de766de576de376de186ddf96ddda6,
        0xddbb6dd9c6dd7d6dd5f6dd406dd216dd036dce56dcc66dca86dc8a6dc6c6dc4e,
        0x6dc306dc126dbf46dbd76dbb96db9c6db7e6db616db446db276db0a6daed6dad,
        0x06dab36da966da796da5d6da406da246da076d9eb6d9cf6d9b36d9976d97b6d9,
        0x5f6d9436d9276d90c6d8f06d8d46d8b96d89e6d8826d8676d84c6d8316d8166d,
        0x7fb6d7e06d7c56d7ab6d7906d7756d75b6d7416d7266d70c6d6f26d6d86d6be6,
        0xd6a46d68a6d6706d6566d63c6d6236d6096d5f06d5d66d5bd6d5a46d58b6d571,
        0x6d5586d53f6d5266d50e6d4f56d4dc6d4c36d4ab6d4926d47a6d4626d4496d43,
        0x16d4196d4016d3e96d3d16d3b96d3a16d3896d3726d35a6d3426d32b6d3136d2,
        0xfc6d2e56d2ce6d2b66d29f6d2886d2716d25a6d2436d22d6d2166d1ff6d1e96d,
        0x1d26d1bc6d1a56d18f6d1796d1636d14c6d1366d1206d10a6d0f46d0df6d0c96,
        0xd0b36d09e6d0886d0726d05d6d0486d0326d01d6d0086cff36cfde6cfc96cfb4,
        0x6cf9f6cf8a6cf756cf606cf4c6cf376cf236cf0e6cefa6cee56ced16cebd6cea,
        0x96ce956ce816ce6d6ce596ce456ce316ce1d6ce0a6cdf66cde26cdcf6cdbb6cd,
        0xa86cd956cd816cd6e6cd5b6cd486cd356cd226cd0f6ccfc6cce96ccd66ccc46c,
        0xcb16cc9e6cc8c6cc796cc676cc556cc426cc306cc1e6cc0c6cbfa6cbe86cbd66,
        0xcbc46cbb26cba06cb8e6cb7d6cb6b6cb5a6cb486cb376cb256cb146cb036caf1,
        0x6cae06cacf6cabe6caad6ca9c6ca8b6ca7a6ca6a6ca596ca486ca376ca276ca1,
        0x66ca066c9f66c9e56c9d56c9c56c9b46c9a46c9946c9846c9746c9646c9546c9,
        0x456c9356c9256c9166c9066c8f66c8e76c8d86c8c86c8b96c8aa6c89a6c88b6c,
        0x87c6c86d6c85e6c84f6c8406c8316c8236c8146c8056c7f76c7e86c7d96c7cb6,
        0xc7bd6c7ae6c7a06c7926c7836c7756c7676c7596c74b6c73d6c72f6c7216c714,
        0x6c7066c6f86c6eb6c6dd6c6d06c6c26c6b56c6a76c69a6c68d6c6806c6726c66,
        0x56c6586c64b6c63e6c6316c6256c6186c60b6c5fe6c5f26c5e56c5d96c5cc6c5,
        0xc06c5b36c5a76c59b6c58e6c5826c5766c56a6c55e6c5526c5466c53a6c52f6c,
        0x5236c5176c50b6c5006c4f46c4e96c4dd6c4d26c4c76c4bb6c4b06c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44d6c4426c4386c42d6c4226c4186c40d,
        0x6c4036c3f96c3ee6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3806c3766c36d6c3636c35a6c3506c3476c33d6c3346c32b6c3216c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2d96c2d16c2c86c2bf6c2b66c2ae6c2a56c,
        0x29d6c2946c28c6c2846c27c6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2336c22c6c2246c21c6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19b6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e56c0e06c0db6c0d76c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f47b3c57b3687b2de7b22a7b1517b0537af347adfa7aca67ab3c7a9c17a83,
        0x87a6a27a5027a35b7a1b07a00279e5379ca379af3799477979d795f579452792,
        0xb37911978f8478df378c6878ae378963787e978674785047839a78236780d777,
        0xf7d77e2977cd977b8e77a4977909777cd7769677563774357730c771e6770c57,
        0x6fa776e8e76d7976c6876b5a76a507694976846767467664a765517645b76368,
        0x762787618b760a175fba75ed575df375d1475c3875b5e75a86759b1758df7580,
        0xe7574075674755ab754e37541e7535b75299751da7511c7506174fa774eef74e,
        0x3974d8574cd374c2274b7374ac574a197496f748c67481f74779746d57463274,
        0x591744f174452743b5743197427f741e57414d740b77402173f8d73efa73e687,
        0x3dd773d4773cb973c2b73b9f73b1373a8973a0073978738f17386a737e573761,
        0x736de7365c735da7355a734da7345b733de73361732e573269731ef73175730f,
        0xd730857300e72f9772f2272ead72e3972dc572d5372ce172c7072bff72b8f72b,
        0x2072ab272a44729d77296b728ff728947282a727c072757726ee726867261f72,
        0x5b872552724ec7248772423723bf7235c722f97229772235721d472173721137,
        0x20b47205471ff671f9871f3a71edd71e8171e2571dc971d6e71d1371cb971c5f,
        0x71c0671bad71b5571afd71aa671a4f719f8719a27194c718f7718a27184d717f,
        0x9717a571752716ff716ad7165b71609715b87156771516714c67147671427713,
        0xd7713897133a712ec7129f7125171204711b87116b7111f710d4710897103e70,
        0xff370fa970f5f70f1570ecc70e8370e3a70df270daa70d6270d1a70cd370c8c7,
        0x0c4670bff70bb970b7470b2e70ae970aa470a6070a1c709d870994709507090d,
        0x708ca708887084570803707c1707807073e706fd706bd7067c7063c705fc705b,
        0xc7057c7053d704fe704bf704807044270404703c6703887034b7030e702d1702,
        0x94702587021b701df701a3701687012c700f1700b67007c70041700076ffcd6f,
        0xf936ff596ff206fee66fead6fe746fe3c6fe036fdcb6fd936fd5b6fd236fcec6,
        0xfcb56fc7e6fc476fc106fbda6fba36fb6d6fb376fb016facc6fa976fa616fa2c,
        0x6f9f76f9c36f98e6f95a6f9266f8f26f8be6f88b6f8576f8246f7f16f7be6f78,
        0xb6f7586f7266f6f46f6c26f6906f65e6f62c6f5fb6f5ca6f5996f5686f5376f5,
        0x066f4d66f4a66f4756f4456f4156f3e66f3b66f3876f3586f3296f2fa6f2cb6f,
        0x29c6f26e6f23f6f2116f1e36f1b56f1876f15a6f12c6f0ff6f0d26f0a56f0786,
        0xf04b6f01e6eff26efc56ef996ef6d6ef416ef156eeea6eebe6ee936ee676ee3c,
        0x6ee116ede66edbb6ed916ed666ed3c6ed126ece86ecbe6ec946ec6a6ec406ec1,
        0x76ebed6ebc46eb9b6eb726eb496eb206eaf86eacf6eaa76ea7f6ea566ea2e6ea,
        0x066e9df6e9b76e98f6e9686e9416e9196e8f26e8cb6e8a46e87e6e8576e8306e,
        0x80a6e7e46e7bd6e7976e7716e74b6e7266e7006e6da6e6b56e6906e66a6e6456,
        0xe6206e5fb6e5d66e5b26e58d6e5696e5446e5206e4fc6e4d86e4b46e4906e46c,
        0x6e4486e4256e4016e3de6e3bb6e3986e3746e3526e32f6e30c6e2e96e2c76e2a,
        0x46e2826e25f6e23d6e21b6e1f96e1d76e1b56e1946e1726e1516e12f6e10e6e0,
        0xec6e0cb6e0aa6e0896e0686e0486e0276e0066dfe66dfc56dfa56df856df656d,
        0xf456df256df056dee56dec56dea66de866de676de476de286de096ddea6ddcb6,
        0xddac6dd8d6dd6e6dd4f6dd316dd126dcf46dcd56dcb76dc996dc7b6dc5d6dc3f,
        0x6dc216dc036dbe66dbc86dbaa6db8d6db706db526db356db186dafb6dade6dac,
        0x16daa46da886da6b6da4e6da326da166d9f96d9dd6d9c16d9a56d9896d96d6d9,
        0x516d9356d9196d8fe6d8e26d8c76d8ab6d8906d8756d85a6d83e6d8236d8086d,
        0x7ee6d7d36d7b86d79d6d7836d7686d74e6d7336d7196d6ff6d6e56d6cb6d6b16,
        0xd6976d67d6d6636d6496d6306d6166d5fc6d5e36d5ca6d5b06d5976d57e6d565,
        0x6d54c6d5336d51a6d5016d4e86d4d06d4b76d49f6d4866d46e6d4556d43d6d42,
        0x56d40d6d3f56d3dd6d3c56d3ad6d3956d37d6d3666d34e6d3376d31f6d3086d2,
        0xf06d2d96d2c26d2ab6d2946d27d6d2666d24f6d2386d2216d20b6d1f46d1dd6d,
        0x1c76d1b16d19a6d1846d16e6d1576d1416d12b6d1156d0ff6d0ea6d0d46d0be6,
        0xd0a86d0936d07d6d0686d0526d03d6d0286d0126cffd6cfe86cfd36cfbe6cfa9,
        0x6cf946cf806cf6b6cf566cf416cf2d6cf186cf046cef06cedb6cec76ceb36ce9,
        0xf6ce8b6ce776ce636ce4f6ce3b6ce276ce136ce006cdec6cdd96cdc56cdb26cd,
        0x9e6cd8b6cd786cd646cd516cd3e6cd2b6cd186cd056ccf36cce06cccd6ccba6c,
        0xca86cc956cc836cc706cc5e6cc4b6cc396cc276cc156cc036cbf16cbdf6cbcd6,
        0xcbbb6cba96cb976cb866cb746cb626cb516cb3f6cb2e6cb1d6cb0b6cafa6cae9,
        0x6cad86cac76cab56caa46ca946ca836ca726ca616ca506ca406ca2f6ca1f6ca0,
        0xe6c9fe6c9ed6c9dd6c9cd6c9bd6c9ac6c99c6c98c6c97c6c96c6c95c6c94d6c9,
        0x3d6c92d6c91d6c90e6c8fe6c8ef6c8df6c8d06c8c16c8b16c8a26c8936c8846c,
        0x8756c8666c8576c8486c8396c82a6c81b6c80d6c7fe6c7ef6c7e16c7d26c7c46,
        0xc7b56c7a76c7996c78b6c77c6c76e6c7606c7526c7446c7366c7286c71b6c70d,
        0x6c6ff6c6f16c6e46c6d66c6c96c6bb6c6ae6c6a16c6936c6866c6796c66c6c65,
        0xf6c6526c6456c6386c62b6c61e6c6116c6056c5f86c5eb6c5df6c5d26c5c66c5,
        0xb96c5ad6c5a16c5956c5886c57c6c5706c5646c5586c54c6c5406c5346c5296c,
        0x51d6c5116c5066c4fa6c4ee6c4e36c4d86c4cc6c4c16c4b66c4aa6c49f6c4946,
        0xc4896c47e6c4736c4686c45d6c4526c4486c43d6c4326c4286c41d6c4136c408,
        0x6c3fe6c3f46c3e96c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x56c37b6c3726c3686c35e6c3556c34b6c3426c3396c32f6c3266c31d6c3146c3,
        0x0b6c3016c2f86c2f06c2e76c2de6c2d56c2cc6c2c36c2bb6c2b26c2aa6c2a16c,
        0x2996c2906c2886c2806c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc2306c2286c2206c2196c2116c2096c2026c1fb6c1f36c1ec6c1e56c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a66c19f6c1986c1926c18b6c1846c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 205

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
        checkHeight grid (reachTick 144 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 205 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 205 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 205 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 205 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 205 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 205 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P205
