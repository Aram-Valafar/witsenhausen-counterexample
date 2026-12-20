import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fe777f6777ea777d8777c2777a777787777637773a7770c776da776a,
        0x4776697762a775e7775a07755577506774b47745e77404773a877348772e5772,
        0x8077217771ac7713e770ce7705b76fe776f7076ef776e7d76e0076d8276d0276,
        0xc8176bff76b7b76af676a70769e976962768d97684f767c57673a766af766237,
        0x65977650a7647d763f076362762d476246761b97612b7609d7600f75f8175ef4,
        0x75e6675dd975d4c75cbf75c3275ba675b1a75a8e75a0375978758ed75863757d,
        0x975750756c77563f755b77552f754a8754227539c75317752927520d7518a751,
        0x06750847500174f8074eff74e7e74dff74d7f74d0174c8374c0574b8874b0c74,
        0xa9074a157499a74920748a77482e747b67473e746c774650745da74565744f07,
        0x447c744087439574323742b174240741cf7415e740ef740807401173fa373f35,
        0x73ec973e5c73df073d8573d1a73cb073c4673bdd73b7473b0c73aa473a3d739d,
        0x6739707390a738a573840737dc7377973715736b273650735ee7358d7352c734,
        0xcc7346c7340c733ad7334f732f07329373235731d97317c73120730c57306a73,
        0x00f72fb572f5b72f0172ea872e5072df872da072d4872cf172c9b72c4472bef7,
        0x2b9972b4472aef72a9b72a47729f4729a07294e728fb728a97285772806727b5,
        0x7276472714726c47267472625725d67258772539724eb7249d7245072403723b,
        0x77236a7231e722d3722877223c721f1721a77215d72113720c9720807203771f,
        0xef71fa671f5e71f1771ecf71e8871e4171dfa71db471d6e71d2871ce371c9e71,
        0xc5971c1471bcf71b8b71b4771b0471ac071a7d71a3b719f8719b671974719327,
        0x18f0718af7186e7182d717ec717ac7176c7172c716ed716ad7166e7162f715f0,
        0x715b27157471536714f8714ba7147d7144071403713c77138a7134e71312712d,
        0x67129b7125f71224711e9711ae711747113a71100710c67108c710527101970f,
        0xe070fa770f6f70f3670efe70ec670e8e70e5670e1e70de770db070d7970d4270,
        0xd0c70cd570c9f70c6970c3370bfe70bc870b9370b5e70b2970af470abf70a8b7,
        0x0a5770a23709ef709bb709877095470921708ee708bb708887085670823707f1,
        0x707bf7078d7075b7072a706f8706c770696706657063470603705d3705a37057,
        0x27054270512704e3704b3704847045470425703f6703c7703997036a7033c703,
        0x0e702e0702b2702847025670228701fb701ce701a170174701477011a700ee70,
        0x0c170095700697003d700116ffe56ffb96ff8e6ff626ff376ff0c6fee16feb66,
        0xfe8b6fe616fe366fe0c6fde26fdb86fd8e6fd646fd3a6fd116fce76fcbe6fc95,
        0x6fc6b6fc426fc1a6fbf16fbc86fba06fb776fb4f6fb276faff6fad76faaf6fa8,
        0x76fa606fa386fa116f9ea6f9c36f99c6f9756f94e6f9276f9016f8da6f8b46f8,
        0x8e6f8686f8426f81c6f7f66f7d06f7ab6f7856f7606f73b6f7156f6f06f6cb6f,
        0x6a76f6826f65d6f6396f6146f5f06f5cc6f5a86f5846f5606f53c6f5186f4f46,
        0xf4d16f4ae6f48a6f4676f4446f4216f3fe6f3db6f3b86f3966f3736f3516f32e,
        0x6f30c6f2ea6f2c86f2a66f2846f2626f2416f21f6f1fe6f1dc6f1bb6f19a6f17,
        0x96f1576f1376f1166f0f56f0d46f0b46f0936f0736f0526f0326f0126eff26ef,
        0xd26efb26ef926ef736ef536ef336ef146eef56eed56eeb66ee976ee786ee596e,
        0xe3a6ee1c6edfd6edde6edc06eda16ed836ed656ed466ed286ed0a6ecec6eccf6,
        0xecb16ec936ec756ec586ec3a6ec1d6ec006ebe36ebc56eba86eb8b6eb6e6eb52,
        0x6eb356eb186eafc6eadf6eac36eaa66ea8a6ea6e6ea526ea366ea1a6e9fe6e9e,
        0x26e9c66e9ab6e98f6e9736e9586e93d6e9216e9066e8eb6e8d06e8b56e89a6e8,
        0x7f6e8646e8496e82f6e8146e7fa6e7df6e7c56e7ab6e7906e7766e75c6e7426e,
        0x7286e70e6e6f56e6db6e6c16e6a86e68e6e6756e65b6e6426e6296e6106e5f76,
        0xe5de6e5c56e5ac6e5936e57a6e5616e5496e5306e5186e4ff6e4e76e4cf6e4b7,
        0x6e49e6e4866e46e6e4566e43e6e4276e40f6e3f76e3e06e3c86e3b16e3996e38,
        0x26e36a6e3536e33c6e3256e30e6e2f76e2e06e2c96e2b26e29c6e2856e26e6e2,
        0x586e2416e22b6e2156e1fe6e1e86e1d26e1bc6e1a66e1906e17a6e1646e14e6e,
        0x1396e1236e10d6e0f86e0e26e0cd6e0b86e0a26e08d6e0786e0636e04e6e0396,
        0xe0246e00f6dffa6dfe56dfd16dfbc6dfa76df936df7e6df6a6df566df416df2d,
        0x6df196df056def16dedd6dec96deb56dea16de8d6de7a6de666de526de3f6de2,
        0xb6de186de056ddf16ddde6ddcb6ddb86dda56dd926dd7f6dd6c6dd596dd466dd,
        0x346dd216dd0e6dcfc6dce96dcd76dcc46dcb26dca06dc8d6dc7b6dc696dc576d,
        0xc456dc336dc216dc0f6dbfe6dbec6dbda6dbc96dbb76dba56db946db836db716,
        0xdb606db4f6db3e6db2c6db1b6db0a6daf96dae86dad86dac76dab66daa56da95,
        0x6da846da746da636da536da426da326da226da116da016d9f16d9e16d9d16d9c,
        0x16d9b16d9a16d9926d9826d9726d9636d9536d9436d9346d9246d9156d9066d8,
        0xf66d8e76d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8616d8526d8436d,
        0x8356d8266d8186d8096d7fb6d7ec6d7de6d7d06d7c26d7b46d7a56d7976d7896,
        0xd77c6d76e6d7606d7526d7446d7376d7296d71b6d70e6d7006d6f36d6e66d6d8,
        0x6d6cb6d6be6d6b16d6a46d6966d6896d67c6d6706d6636d6566d6496d63c6d63,
        0x06d6236d6166d60a6d5fe6d5f16d5e56d5d86d5cc6d5c06d5b46d5a86d59c6d5,
        0x906d5846d5786d56c6d5606d5546d5486d53d6d5316d5266d51a6d50f6d5036d,
        0x4f86d4ed6d4e16d4d66d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6d4736,
        0xd4696d45e6d4536d4496d43e6d4346d4296d41f6d4156d40a6d4006d3f66d3ec,
        0x6d3e26d3d86d3ce6d3c46d3ba6d3b06d3a66d39c6d3936d3896d3806d3766d36,
        0xc6d3636d35a6d3506d3476d33e6d3356d32b6d3226d3196d3106d3076d2fe6d2,
        0xf66d2ed6d2e46d2db6d2d36d2ca6d2c26d2b96d2b16d2a86d2a06d2986d28f6d,
        0x2876d27f6d2776d26f6d2676d25f6d2576d24f6d2476d2406d2386d2306d2296,
        0xd2216d21a6d2126d20b6d2036d1fc6d1f56d1ee6d1e76d1df6d1d86d1d16d1ca,
        0x6d1c46d1bd6d1b66d1af6d1a86d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x56d16e6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1396d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1076d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0d06d0cb6d0c66d0c26d0bd6d0b96d0b46d0b06d0ab6,
        0xd0a76d0a36d09f6d09b6d0976d0936d08f6d08b6d0876d0836d07f6d07b6d078,
        0x6d0746d0716d06d6d06a6d0666d0636d0606d05d6d0596d0566d0536d0506d04,
        0xd6d04a6d0476d0456d0426d03f6d03d6d03a6d0386d0356d0336d0306d02e6d0,
        0x2c6d02a6d0276d0256d0236d0216d01f6d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0076d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777ff777fa777f0777e1777cd777b577797777757774e77723776f3776bf7768,
        0x67764977608775c37757a7752d774dd7748977431773d67737877317772b2772,
        0x4b771e17717577106770947702176fab76f3376eba76e3e76dc176d4276cc276,
        0xc4076bbd76b3876ab376a2d769a57691d768947680a7677f766f476669765dc7,
        0x6550764c376436763a97631b7628d761ff76171760e47605675fc875f3a75ead,
        0x75e1f75d9275d0575c7875bec75b6075ad475a48759bd75932758a87581e7579,
        0x47570b75683755fa75573754ec75465753df75359752d47524f751cb75148750,
        0xc57504274fc074f3f74ebe74e3e74dbf74d4074cc174c4474bc674b4a74ace74,
        0xa52749d77495d748e37486a747f27477a747027468b74615745a07452a744b67,
        0x4442743cf7435c742ea74278742077419674126740b77404873fda73f6c73eff,
        0x73e9273e2673dba73d4f73ce573c7b73c1173ba873b4073ad873a7073a09739a,
        0x37393d738d8738737380e737aa73747736e4736817361f735be7355c734fc734,
        0x9c7343c733dd7337e7331f732c17326473207731aa7314e730f2730977303c72,
        0xfe272f8872f2e72ed572e7c72e2472dcc72d7472d1d72cc672c7072c1972bc47,
        0x2b6f72b1a72ac572a7172a1d729ca7297772924728d2728807282e727dd7278c,
        0x7273c726ec7269c7264c725fd725af7256072512724c4724777242a723dd7239,
        0x072344722f8722ad7226272217721cc7218272138720ee720a57205c7201371f,
        0xca71f8271f3a71ef371eab71e6471e1e71dd771d9171d4b71d0571cc071c7b71,
        0xc3671bf271bad71b6971b2671ae271a9f71a5c71a19719d77199571953719117,
        0x18cf7188e7184d7180d717cc7178c7174c7170c716cd7168d7164e71610715d1,
        0x715937155571517714d97149c7145f71422713e5713a87136c71330712f4712b,
        0x87127d7124271207711cc71191711577111d710e3710a97106f7103670ffd70f,
        0xc470f8b70f5270f1a70ee270eaa70e7270e3a70e0370dcc70d9570d5e70d2770,
        0xcf070cba70c8470c4e70c1870be370bad70b7870b4370b0e70ada70aa570a717,
        0x0a3d70a09709d5709a17096e7093a70907708d4708a17086f7083c7080a707d8,
        0x707a6707747074270711706df706ae7067d7064c7061c705eb705bb7058a7055,
        0xa7052a704fb704cb7049b7046c7043d7040e703df703b0703827035370325702,
        0xf7702c87029b7026d7023f70212701e4701b77018a7015d7013070104700d770,
        0x0ab7007f70053700276fffb6ffcf6ffa46ff786ff4d6ff226fef76fecc6fea16,
        0xfe766fe4c6fe216fdf76fdcd6fda36fd796fd4f6fd256fcfc6fcd26fca96fc80,
        0x6fc576fc2e6fc056fbdd6fbb46fb8b6fb636fb3b6fb136faeb6fac36fa9b6fa7,
        0x46fa4c6fa256f9fd6f9d66f9af6f9886f9616f93b6f9146f8ee6f8c76f8a16f8,
        0x7b6f8556f82f6f8096f7e36f7bd6f7986f7726f74d6f7286f7036f6de6f6b96f,
        0x6946f66f6f64b6f6266f6026f5de6f5ba6f5966f5726f54e6f52a6f5066f4e36,
        0xf4bf6f49c6f4796f4556f4326f40f6f3ed6f3ca6f3a76f3856f3626f3406f31d,
        0x6f2fb6f2d96f2b76f2956f2736f2526f2306f20e6f1ed6f1cc6f1aa6f1896f16,
        0x86f1476f1266f1056f0e56f0c46f0a36f0836f0636f0426f0226f0026efe26ef,
        0xc26efa26ef826ef636ef436ef246ef046eee56eec66eea76ee886ee696ee4a6e,
        0xe2b6ee0c6edee6edcf6edb06ed926ed746ed566ed376ed196ecfb6ecdd6ecc06,
        0xeca26ec846ec676ec496ec2c6ec0e6ebf16ebd46ebb76eb9a6eb7d6eb606eb43,
        0x6eb276eb0a6eaed6ead16eab46ea986ea7c6ea606ea446ea286ea0c6e9f06e9d,
        0x46e9b86e99d6e9816e9666e94a6e92f6e9146e8f86e8dd6e8c26e8a76e88c6e8,
        0x726e8576e83c6e8226e8076e7ed6e7d26e7b86e79e6e7836e7696e74f6e7356e,
        0x71b6e7026e6e86e6ce6e6b56e69b6e6826e6686e64f6e6356e61c6e6036e5ea6,
        0xe5d16e5b86e59f6e5876e56e6e5556e53d6e5246e50c6e4f36e4db6e4c36e4aa,
        0x6e4926e47a6e4626e44a6e4336e41b6e4036e3eb6e3d46e3bc6e3a56e38d6e37,
        0x66e35f6e3486e3306e3196e3026e2eb6e2d56e2be6e2a76e2906e27a6e2636e2,
        0x4d6e2366e2206e2096e1f36e1dd6e1c76e1b16e19b6e1856e16f6e1596e1436e,
        0x12e6e1186e1036e0ed6e0d86e0c26e0ad6e0986e0826e06d6e0586e0436e02e6,
        0xe0196e0046dff06dfdb6dfc66dfb26df9d6df896df746df606df4b6df376df23,
        0x6df0f6defb6dee76ded36debf6deab6de976de846de706de5c6de496de356de2,
        0x26de0e6ddfb6dde86ddd56ddc16ddae6dd9b6dd886dd756dd626dd506dd3d6dd,
        0x2a6dd186dd056dcf26dce06dccd6dcbb6dca96dc976dc846dc726dc606dc4e6d,
        0xc3c6dc2a6dc186dc066dbf56dbe36dbd16dbc06dbae6db9d6db8b6db7a6db696,
        0xdb576db466db356db246db136db026daf16dae06dacf6dabe6daae6da9d6da8c,
        0x6da7c6da6b6da5b6da4a6da3a6da2a6da1a6da096d9f96d9e96d9d96d9c96d9b,
        0x96d9a96d9996d98a6d97a6d96a6d95b6d94b6d93c6d92c6d91d6d90d6d8fe6d8,
        0xef6d8e06d8d16d8c16d8b26d8a36d8946d8866d8776d8686d8596d84b6d83c6d,
        0x82d6d81f6d8106d8026d7f46d7e56d7d76d7c96d7bb6d7ad6d79e6d7906d7836,
        0xd7756d7676d7596d74b6d73d6d7306d7226d7156d7076d6fa6d6ec6d6df6d6d2,
        0x6d6c46d6b76d6aa6d69d6d6906d6836d6766d6696d65c6d64f6d6436d6366d62,
        0x96d61d6d6106d6046d5f76d5eb6d5df6d5d26d5c66d5ba6d5ae6d5a26d5966d5,
        0x8a6d57e6d5726d5666d55a6d54e6d5436d5376d52b6d5206d5146d5096d4fe6d,
        0x4f26d4e76d4dc6d4d06d4c56d4ba6d4af6d4a46d4996d48e6d4836d4796d46e6,
        0xd4636d4596d44e6d4436d4396d42e6d4246d41a6d40f6d4056d3fb6d3f16d3e7,
        0x6d3dd6d3d36d3c96d3bf6d3b56d3ab6d3a16d3986d38e6d3846d37b6d3716d36,
        0x86d35e6d3556d34c6d3426d3396d3306d3276d31e6d3156d30c6d3036d2fa6d2,
        0xf16d2e86d2e06d2d76d2ce6d2c66d2bd6d2b56d2ac6d2a46d29c6d2946d28b6d,
        0x2836d27b6d2736d26b6d2636d25b6d2536d24b6d2446d23c6d2346d22c6d2256,
        0xd21d6d2166d20e6d2076d2006d1f96d1f16d1ea6d1e36d1dc6d1d56d1ce6d1c7,
        0x6d1c06d1b96d1b36d1ac6d1a56d19e6d1986d1916d18b6d1856d17e6d1786d17,
        0x26d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d12a6d1,
        0x256d11f6d11a6d1146d10f6d1096d1046d0ff6d0fa6d0f56d0ef6d0ea6d0e56d,
        0x0e06d0dc6d0d76d0d26d0cd6d0c96d0c46d0bf6d0bb6d0b66d0b26d0ae6d0a96,
        0xd0a56d0a16d09d6d0996d0956d0916d08d6d0896d0856d0816d07d6d07a6d076,
        0x6d0726d06f6d06b6d0686d0656d0616d05e6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0436d0416d03e6d03b6d0396d0366d0346d0316d02f6d02d6d0,
        0x2b6d0286d0266d0246d0226d0206d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0116d0106d00f6d00d6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 190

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
        checkHeight grid (reachTick 148 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 190 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 190 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 190 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 190 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 190 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 190 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P190
