import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbe27bb877baf27ba267b9277b7ff7b6aa7b5367b3a37b1f77b0377ae6,
        0xb7ac927aab07a8c87a6e07a4f57a30e7a12779f4479d6679b8f799bc797ef796,
        0x297946b792b27910278f5878db578c1a78a86788f878773785f2784797830778,
        0x19a7803577ed477d7a77c2577ad77798e778497770a775d17749c7736c772407,
        0x711976ff676ed876dbe76ca876b9676a877697d768767677376674765777647e,
        0x7638876296761a6760ba75fd075eea75e0675d2575c4775b6b75a92759bb758e,
        0x7758157574675678755ad754e57541e7535a75297751d7751187505c74fa174e,
        0xe974e3274d7d74cca74c1874b6874aba74a0e74963748b9748127476b746c774,
        0x62374581744e174442743a4743087426d741d37413b740a47400e73f7973ee67,
        0x3e5473dc373d3373ca473c1673b8a73afe73a74739ea73962738db73854737cf,
        0x7374b736c773645735c373542734c373444733c673349732cd73252731d77315,
        0xd730e57306d72ff572f7f72f0972e9472e2072dad72d3a72cc872c5772be672b,
        0x7772b0872a9972a2b729be72952728e67287b72811727a77273e726d57266d72,
        0x6067259f72539724d37246e7240a723a672342722e07227e7221c721bb7215a7,
        0x20fa7209a7203b71fdd71f7f71f2171ec471e6871e0c71db071d5571cfb71ca0,
        0x71c4771bed71b9571b3c71ae471a8d71a36719df7198971934718de718897183,
        0x5717e17178d7173a716e77169571642715f17159f7154f714fe714ae7145e714,
        0x0f713c07137171323712d5712877123a711ed711a07115471108710bc7107171,
        0x02670fdc70f9170f4870efe70eb570e6c70e2370ddb70d9370d4b70d0370cbc7,
        0x0c7670c2f70be970ba370b5d70b1870ad370a8e70a4970a05709c17097e7093a,
        0x708f7708b4708727082f707ed707ab7076a70729706e8706a77066670626705e,
        0x6705a67056770527704e8704aa7046b7042d703ef703b17037370336702f9702,
        0xbc7027f7024370206701ca7018f7015370118700dd700a2700677002c6fff26f,
        0xfb86ff7e6ff456ff0b6fed26fe996fe606fe286fdef6fdb76fd7f6fd476fd106,
        0xfcd86fca16fc6a6fc336fbfc6fbc66fb906fb5a6fb246faee6fab86fa836fa4e,
        0x6fa196f9e46f9af6f97b6f9476f9136f8df6f8ab6f8776f8446f8116f7de6f7a,
        0xb6f7786f7466f7136f6e16f6af6f67d6f64b6f61a6f5e96f5b76f5866f5556f5,
        0x256f4f46f4c46f4936f4636f4336f4036f3d46f3a46f3756f3466f3176f2e86f,
        0x2b96f28a6f25c6f22e6f1ff6f1d16f1a46f1766f1486f11b6f0ed6f0c06f0936,
        0xf0666f03a6f00d6efe16efb46ef886ef5c6ef306ef046eed96eead6ee826ee56,
        0x6ee2b6ee006edd56edab6ed806ed566ed2b6ed016ecd76ecad6ec836ec596ec3,
        0x06ec066ebdd6ebb46eb8b6eb626eb396eb106eae86eabf6ea976ea6f6ea466ea,
        0x1e6e9f76e9cf6e9a76e9806e9586e9316e90a6e8e36e8bc6e8956e86e6e8476e,
        0x8216e7fa6e7d46e7ae6e7886e7626e73c6e7166e6f16e6cb6e6a66e6806e65b6,
        0xe6366e6116e5ec6e5c86e5a36e57e6e55a6e5356e5116e4ed6e4c96e4a56e481,
        0x6e45d6e43a6e4166e3f36e3cf6e3ac6e3896e3666e3436e3206e2fe6e2db6e2b,
        0x86e2966e2746e2516e22f6e20d6e1eb6e1c96e1a76e1866e1646e1436e1216e1,
        0x006e0df6e0be6e09d6e07c6e05b6e03a6e0196dff96dfd86dfb86df976df776d,
        0xf576df376df176def76ded86deb86de986de796de596de3a6de1b6ddfc6dddc6,
        0xddbd6dd9f6dd806dd616dd426dd246dd056dce76dcc96dcaa6dc8c6dc6e6dc50,
        0x6dc326dc146dbf76dbd96dbbb6db9e6db816db636db466db296db0c6daef6dad,
        0x26dab56da986da7b6da5f6da426da266da096d9ed6d9d16d9b56d9996d97d6d9,
        0x616d9456d9296d90d6d8f26d8d66d8bb6d89f6d8846d8696d84e6d8336d8186d,
        0x7fd6d7e26d7c76d7ac6d7926d7776d75d6d7426d7286d70e6d6f36d6d96d6bf6,
        0xd6a56d68b6d6726d6586d63e6d6246d60b6d5f16d5d86d5bf6d5a56d58c6d573,
        0x6d55a6d5416d5286d50f6d4f66d4de6d4c56d4ac6d4946d47b6d4636d44b6d43,
        0x26d41a6d4026d3ea6d3d26d3ba6d3a26d38b6d3736d35b6d3446d32c6d3156d2,
        0xfd6d2e66d2cf6d2b86d2a16d2896d2736d25c6d2456d22e6d2176d2016d1ea6d,
        0x1d36d1bd6d1a76d1906d17a6d1646d14e6d1386d1226d10c6d0f66d0e06d0ca6,
        0xd0b46d09f6d0896d0746d05e6d0496d0336d01e6d0096cff46cfdf6cfca6cfb5,
        0x6cfa06cf8b6cf766cf616cf4d6cf386cf246cf0f6cefb6cee66ced26cebe6cea,
        0xa6ce966ce826ce6e6ce5a6ce466ce326ce1e6ce0a6cdf76cde36cdd06cdbc6cd,
        0xa96cd956cd826cd6f6cd5c6cd496cd366cd236cd106ccfd6ccea6ccd76ccc46c,
        0xcb26cc9f6cc8d6cc7a6cc686cc556cc436cc316cc1f6cc0d6cbfa6cbe86cbd66,
        0xcbc56cbb36cba16cb8f6cb7e6cb6c6cb5a6cb496cb376cb266cb156cb036caf2,
        0x6cae16cad06cabf6caae6ca9d6ca8c6ca7b6ca6a6ca596ca496ca386ca286ca1,
        0x76ca076c9f66c9e66c9d56c9c56c9b56c9a56c9956c9856c9756c9656c9556c9,
        0x456c9356c9266c9166c9076c8f76c8e86c8d86c8c96c8b96c8aa6c89b6c88c6c,
        0x87d6c86e6c85f6c8506c8416c8326c8236c8146c8066c7f76c7e86c7da6c7cb6,
        0xc7bd6c7af6c7a06c7926c7846c7766c7686c75a6c74c6c73e6c7306c7226c714,
        0x6c7066c6f96c6eb6c6de6c6d06c6c36c6b56c6a86c69a6c68d6c6806c6736c66,
        0x66c6596c64c6c63f6c6326c6256c6186c60b6c5ff6c5f26c5e56c5d96c5cc6c5,
        0xc06c5b46c5a76c59b6c58f6c5836c5766c56a6c55e6c5526c5476c53b6c52f6c,
        0x5236c5176c50c6c5006c4f56c4e96c4de6c4d26c4c76c4bc6c4b06c4a56c49a6,
        0xc48f6c4846c4796c46e6c4636c4586c44d6c4436c4386c42d6c4236c4186c40e,
        0x6c4036c3f96c3ef6c3e46c3da6c3d06c3c66c3bc6c3b26c3a86c39e6c3946c38,
        0xa6c3806c3776c36d6c3636c35a6c3506c3476c33e6c3346c32b6c3226c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2d96c2d16c2c86c2bf6c2b76c2ae6c2a66c,
        0x29d6c2956c28c6c2846c27c6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2346c22c6c2246c21c6c2156c20d6c2066c1fe6c1f76c1f06c1e86c1e16c1da,
        0x6c1d36c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c1106c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0eb6c0e66c0e06c0dc6c0d76c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0256c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf17bbb47bb3c7ba8b7b9a67b8927b7537b5ee7b46a7b2ca7b1147af4e7ad7,
        0xb7ab9d7a9b97a7d07a5e77a3fe7a2177a03279e5179c7779aa2798d279709795,
        0x477938c791d77902a78e8478ce578b4d789bd78833786b078534783be7824f78,
        0x0e677f8377e2577cce77b7d77a31778ea777a87766c7753577402772d4771ab7,
        0x708676f6676e4a76d3276c1e76b0d76a01768f9767f4766f2765f4764fa76403,
        0x7630e7621d7612f7604575f5c75e7775d9575cb575bd875afe75a26759507587,
        0xd757ad756de756127554875481753bb752f87523675177750ba74ffe74f4574e,
        0x8d74dd774d2374c7074bc074b1174a63749b87490e74865747be747197467574,
        0x5d27453174491743f374356742ba7422074187740ef7405973fc373f2f73e9d7,
        0x3e0b73d7a73ceb73c5d73bd073b4473ab973a2f739a67391e73897738117378c,
        0x73709736867360473583735027348373405733877330b7328f732147319a7312,
        0x1730a87303172fba72f4472ecf72e5a72de672d7372d0172c8f72c1f72bae72b,
        0x3f72ad072a62729f5729887291c728b072846727dc7277272709726a17263972,
        0x5d27256c72506724a07243c723d87237472311722af7224d721eb7218a7212a7,
        0x20ca7206b7200c71fae71f5071ef371e9671e3a71dde71d8371d2871ccd71c73,
        0x71c1a71bc171b6871b1071ab971a6171a0b719b47195e71909718b47185f7180,
        0xb717b77176371710716be7166b7161a715c87157771526714d67148671436713,
        0xe7713987134a712fb712ae7126071213711c67117a7112e710e2710977104c71,
        0x00170fb770f6c70f2370ed970e9070e4770dff70db770d6f70d2770ce070c997,
        0x0c5270c0c70bc670b8070b3a70af570ab070a6c70a27709e37099f7095c70919,
        0x708d670893708507080e707cc7078b7074970708706c7706867064670606705c,
        0x6705867054770508704c97048a7044c7040e703d0703927035470317702da702,
        0x9d7026170224701e8701ac7017170135700fa700bf700847004a7000f6ffd56f,
        0xf9b6ff616ff286feef6feb56fe7d6fe446fe0b6fdd36fd9b6fd636fd2b6fcf46,
        0xfcbc6fc856fc4e6fc186fbe16fbab6fb756fb3f6fb096fad36fa9e6fa686fa33,
        0x6f9fe6f9ca6f9956f9616f92d6f8f96f8c56f8916f85e6f82a6f7f76f7c46f79,
        0x26f75f6f72c6f6fa6f6c86f6966f6646f6336f6016f5d06f59f6f56e6f53d6f5,
        0x0c6f4dc6f4ab6f47b6f44b6f41b6f3ec6f3bc6f38d6f35d6f32e6f2ff6f2d06f,
        0x2a26f2736f2456f2166f1e86f1ba6f18d6f15f6f1316f1046f0d76f0aa6f07d6,
        0xf0506f0236eff76efca6ef9e6ef726ef466ef1a6eeee6eec36ee976ee6c6ee41,
        0x6ee166edeb6edc06ed956ed6b6ed406ed166ecec6ecc26ec986ec6e6ec456ec1,
        0xb6ebf26ebc86eb9f6eb766eb4d6eb256eafc6ead36eaab6ea836ea5a6ea326ea,
        0x0a6e9e36e9bb6e9936e96c6e9446e91d6e8f66e8cf6e8a86e8816e85b6e8346e,
        0x80e6e7e76e7c16e79b6e7756e74f6e7296e7036e6de6e6b86e6936e66e6e6496,
        0xe6246e5ff6e5da6e5b56e5916e56c6e5486e5236e4ff6e4db6e4b76e4936e46f,
        0x6e44c6e4286e4056e3e16e3be6e39b6e3786e3556e3326e30f6e2ec6e2ca6e2a,
        0x76e2856e2626e2406e21e6e1fc6e1da6e1b86e1976e1756e1536e1326e1116e0,
        0xef6e0ce6e0ad6e08c6e06b6e04a6e02a6e0096dfe86dfc86dfa86df876df676d,
        0xf476df276df076dee76dec86dea86de886de696de4a6de2a6de0b6ddec6ddcd6,
        0xddae6dd8f6dd706dd526dd336dd156dcf66dcd86dcb96dc9b6dc7d6dc5f6dc41,
        0x6dc236dc066dbe86dbca6dbad6db8f6db726db556db376db1a6dafd6dae06dac,
        0x36daa66da8a6da6d6da516da346da186d9fb6d9df6d9c36d9a76d98b6d96f6d9,
        0x536d9376d91b6d9006d8e46d8c96d8ad6d8926d8776d85b6d8406d8256d80a6d,
        0x7ef6d7d46d7ba6d79f6d7846d76a6d74f6d7356d71b6d7016d6e66d6cc6d6b26,
        0xd6986d67e6d6656d64b6d6316d6186d5fe6d5e56d5cb6d5b26d5996d5806d566,
        0x6d54d6d5346d51c6d5036d4ea6d4d16d4b96d4a06d4886d46f6d4576d43f6d42,
        0x66d40e6d3f66d3de6d3c66d3ae6d3976d37f6d3676d34f6d3386d3206d3096d2,
        0xf26d2da6d2c36d2ac6d2956d27e6d2676d2506d2396d2236d20c6d1f56d1df6d,
        0x1c86d1b26d19b6d1856d16f6d1596d1436d12d6d1176d1016d0eb6d0d56d0bf6,
        0xd0aa6d0946d07e6d0696d0536d03e6d0296d0146cffe6cfe96cfd46cfbf6cfaa,
        0x6cf956cf816cf6c6cf576cf426cf2e6cf196cf056cef16cedc6cec86ceb46cea,
        0x06ce8c6ce786ce646ce506ce3c6ce286ce146ce016cded6cdd96cdc66cdb36cd,
        0x9f6cd8c6cd796cd656cd526cd3f6cd2c6cd196cd066ccf36cce16ccce6ccbb6c,
        0xca96cc966cc836cc716cc5f6cc4c6cc3a6cc286cc166cc046cbf16cbdf6cbce6,
        0xcbbc6cbaa6cb986cb866cb756cb636cb526cb406cb2f6cb1d6cb0c6cafb6cae9,
        0x6cad86cac76cab66caa56ca946ca836ca736ca626ca516ca406ca306ca1f6ca0,
        0xf6c9fe6c9ee6c9de6c9cd6c9bd6c9ad6c99d6c98d6c97d6c96d6c95d6c94d6c9,
        0x3d6c92e6c91e6c90e6c8ff6c8ef6c8e06c8d06c8c16c8b26c8a36c8936c8846c,
        0x8756c8666c8576c8486c8396c82a6c81c6c80d6c7fe6c7f06c7e16c7d36c7c46,
        0xc7b66c7a86c7996c78b6c77d6c76f6c7616c7536c7456c7376c7296c71b6c70d,
        0x6c7006c6f26c6e46c6d76c6c96c6bc6c6ae6c6a16c6946c6876c6796c66c6c65,
        0xf6c6526c6456c6386c62b6c61f6c6126c6056c5f86c5ec6c5df6c5d36c5c66c5,
        0xba6c5ad6c5a16c5956c5896c57d6c5706c5646c5586c54c6c5416c5356c5296c,
        0x51d6c5126c5066c4fa6c4ef6c4e36c4d86c4cc6c4c16c4b66c4ab6c4a06c4946,
        0xc4896c47e6c4736c4686c45e6c4536c4486c43d6c4336c4286c41d6c4136c409,
        0x6c3fe6c3f46c3e96c3df6c3d56c3cb6c3c16c3b76c3ad6c3a36c3996c38f6c38,
        0x56c37c6c3726c3686c35f6c3556c34c6c3426c3396c3306c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cc6c2c46c2bb6c2b26c2aa6c2a16c,
        0x2996c2906c2886c2806c2786c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc2306c2286c2206c2196c2116c20a6c2026c1fb6c1f36c1ec6c1e56c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a66c19f6c1986c1926c18b6c1846c17,
        0xe6c1786c1716c16b6c1656c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2f6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f86c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0cb6c0c66c0c16c0bd6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 207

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
        checkHeight grid (reachTick 144 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 207 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 207 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 207 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 207 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 207 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 207 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P207
