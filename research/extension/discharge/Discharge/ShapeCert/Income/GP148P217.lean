import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P217

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e3b37e2cf7e1627df7f7dd3c7dab97d7f67d5197d2257cf277cc287c93,
        0x37c6477c3687c0977bddb7bb2f7b8987b6117b39c7b1397aee97aca87aa767a8,
        0x547a6417a43c7a2457a05a79e7c79caa79ae47992779777795cf794317929d79,
        0x11178f8e78e1278c9f78b33789cf788717871a785c97847f7833a781fc780c27,
        0x7f8f77e6177d3877c1377af3779d8778c1777af776a177597774917738e77290,
        0x771957709d76fa976eb876dcb76ce076bf976b1576a337695576879767a0766c,
        0x9765f5765247645576388762be761f6761317606d75fac75eed75e2f75d7475c,
        0xbb75c0375b4e75a9a759e9759387588a757de757337568a755e27553c7549775,
        0x3f475353752b37521475177750db7504174fa874f1074e7974de474d5074cbd7,
        0x4c2c74b9c74b0d74a7f749f274966748db74852747c974742746bc74636745b2,
        0x7452f744ac7442b743aa7432b742ac7422f741b274136740bb7404173fc773f4,
        0xf73ed773e6073dea73d7573d0073c8d73c1a73ba873b3673ac573a55739e6739,
        0x787390a7389d73830737c473759736ef736857361c735b37354b734e47347d73,
        0x417733b17334d732e87328573221731bf7315d730fb7309a7303a72fda72f7b7,
        0x2f1c72ebe72e6072e0372da672d4a72cee72c9372c3872bde72b8472b2a72ad2,
        0x72a7972a21729ca729737291c728c6728707281b727c6727717271d726ca7267,
        0x772624725d17257f7252e724dc7248c7243b723eb7239b7234c722fd722af722,
        0x6072213721c5721787212b720df720937204771ffc71fb171f6671f1c71ed271,
        0xe8871e3f71df671dad71d6471d1c71cd571c8d71c4671bff71bb871b7271b2c7,
        0x1ae771aa171a5c71a17719d37198f7194b71907718c4718817183e717fb717b9,
        0x7177771735716f4716b37167271631715f1715b17157171531714f2714b27147,
        0x471435713f7713b87137a7133d712ff712c271285712487120c711d071193711,
        0x587111c710e1710a57106b7103070ff570fbb70f8170f4770f0d70ed470e9b70,
        0xe6270e2970df070db870d8070d4870d1070cd970ca170c6a70c3370bfc70bc67,
        0x0b8f70b5970b2370aed70ab870a8270a4d70a18709e3709ae7097a7094570911,
        0x708dd708a970876708427080f707dc707a9707767074370711706df706ad7067,
        0xb7064970617705e6705b5705847055370522704f1704c1704917046170431704,
        0x01703d1703a2703727034370314702e5702b670288702597022b701fd701cf70,
        0x1a1701737014670118700eb700be7009170064700377000b6ffdf6ffb26ff866,
        0xff5a6ff2e6ff026fed76feab6fe806fe556fe2a6fdff6fdd46fda96fd7f6fd55,
        0x6fd2a6fd006fcd66fcac6fc826fc596fc2f6fc066fbdd6fbb46fb8b6fb626fb3,
        0x96fb106fae86fabf6fa976fa6f6fa476fa1f6f9f76f9d06f9a86f9816f9596f9,
        0x326f90b6f8e46f8bd6f8966f8706f8496f8236f7fd6f7d66f7b06f78a6f7656f,
        0x73f6f7196f6f46f6ce6f6a96f6846f65f6f63a6f6156f5f06f5cc6f5a76f5836,
        0xf55e6f53a6f5166f4f26f4ce6f4aa6f4866f4636f43f6f41c6f3f96f3d56f3b2,
        0x6f38f6f36c6f34a6f3276f3046f2e26f2bf6f29d6f27b6f2596f2376f2156f1f,
        0x36f1d16f1af6f18e6f16c6f14b6f12a6f1096f0e86f0c76f0a66f0856f0646f0,
        0x446f0236f0036efe26efc26efa26ef826ef626ef426ef226ef026eee36eec36e,
        0xea46ee846ee656ee466ee276ee086ede96edca6edab6ed8d6ed6e6ed506ed316,
        0xed136ecf56ecd66ecb86ec9a6ec7c6ec5f6ec416ec236ec066ebe86ebcb6ebad,
        0x6eb906eb736eb566eb396eb1c6eaff6eae26eac56eaa96ea8c6ea706ea536ea3,
        0x76ea1b6e9ff6e9e36e9c76e9ab6e98f6e9736e9576e93c6e9206e9056e8e96e8,
        0xce6e8b36e8986e87d6e8616e8476e82c6e8116e7f66e7dc6e7c16e7a66e78c6e,
        0x7726e7576e73d6e7236e7096e6ef6e6d56e6bb6e6a16e6886e66e6e6556e63b6,
        0xe6226e6086e5ef6e5d66e5bd6e5a46e58b6e5726e5596e5406e5276e50f6e4f6,
        0x6e4de6e4c56e4ad6e4946e47c6e4646e44c6e4346e41c6e4046e3ec6e3d46e3b,
        0xd6e3a56e38d6e3766e35e6e3476e3306e3186e3016e2ea6e2d36e2bc6e2a56e2,
        0x8e6e2786e2616e24a6e2346e21d6e2076e1f06e1da6e1c46e1ad6e1976e1816e,
        0x16b6e1556e13f6e1296e1146e0fe6e0e86e0d36e0bd6e0a86e0926e07d6e0686,
        0xe0526e03d6e0286e0136dffe6dfe96dfd46dfbf6dfab6df966df816df6d6df58,
        0x6df446df306df1b6df076def36dedf6decb6deb76dea36de8f6de7b6de676de5,
        0x36de406de2c6de196de056ddf26ddde6ddcb6ddb86dda46dd916dd7e6dd6b6dd,
        0x586dd456dd326dd206dd0d6dcfa6dce86dcd56dcc36dcb06dc9e6dc8b6dc796d,
        0xc676dc556dc436dc306dc1e6dc0d6dbfb6dbe96dbd76dbc56dbb46dba26db906,
        0xdb7f6db6d6db5c6db4b6db396db286db176db066daf56dae46dad36dac26dab1,
        0x6daa06da906da7f6da6e6da5e6da4d6da3d6da2c6da1c6da0c6d9fb6d9eb6d9d,
        0xb6d9cb6d9bb6d9ab6d99b6d98b6d97b6d96c6d95c6d94c6d93d6d92d6d91e6d9,
        0x0e6d8ff6d8ef6d8e06d8d16d8c26d8b36d8a36d8946d8856d8776d8686d8596d,
        0x84a6d83b6d82d6d81e6d8106d8016d7f36d7e46d7d66d7c86d7b96d7ab6d79d6,
        0xd78f6d7816d7736d7656d7576d7496d73b6d72e6d7206d7126d7056d6f76d6ea,
        0x6d6dc6d6cf6d6c26d6b56d6a76d69a6d68d6d6806d6736d6666d6596d64c6d63,
        0xf6d6336d6266d6196d60d6d6006d5f46d5e76d5db6d5ce6d5c26d5b66d5aa6d5,
        0x9e6d5926d5856d5796d56e6d5626d5566d54a6d53e6d5336d5276d51b6d5106d,
        0x5046d4f96d4ed6d4e26d4d76d4cc6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4746d4696d45e6d4536d4496d43e6d4346d4296d41f6d4146d40a6d4006d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39c6d3926d3886d37f6d37,
        0x56d36b6d3626d3586d34f6d3466d33c6d3336d32a6d3216d3186d30f6d3066d2,
        0xfd6d2f46d2eb6d2e26d2da6d2d16d2c86d2c06d2b76d2af6d2a66d29e6d2966d,
        0x28d6d2856d27d6d2756d26d6d2656d25d6d2556d24d6d2456d23d6d2366d22e6,
        0xd2266d21f6d2176d2106d2086d2016d1fa6d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17f6d17,
        0x86d1726d16c6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1256d11f6d11a6d1146d10f6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d26d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d0106d00e6d00d6d00c6d00b6d00a6d0096d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7e3d97e3407e2167e06d7de587dbf47d94f7d67f7d3967d09d7cd9e7caa47c7b,
        0x47c4cf7c1f77bf317bc7e7b9dc7b74e7b4d07b2647b00b7adc37ab8a7a9607a7,
        0x467a53b7a33d7a14c79f6779d9079bc479a037984c796a0794fd79364791d479,
        0x04d78ece78d5678be778a7f7891e787c37866f78522783db7829a7815e780277,
        0x7ef677dcb77ca477b8277a657794c77837777277761b775137740f7730e77211,
        0x771187702276f3076e4176d5576c6c76b8676aa3769c3768e67680c767347665,
        0xf7658c764bc763ee763237625a76193760ce7600c75f4c75e8d75dd175d1775c,
        0x5f75ba875af475a4175990758e17583475788756de756357558e754e97544575,
        0x3a37530275263751c5751297508e74ff474f5b74ec474e2e74d9a74d0774c747,
        0x4be474b5474ac574a38749ac74920748967480d74785746ff74679745f474570,
        0x744ed7446b743ea7436a742eb7426d741f074174740f87407d7400473f8b73f1,
        0x373e9b73e2573daf73d3a73cc673c5373be073b6f73afe73a8d73a1e739af739,
        0x41738d373866737fa7378f73724736ba73650735e77357f73517734b07344a73,
        0x3e47337f7331a732b673253731f07318e7312c730cb7306a7300a72faa72f4b7,
        0x2eed72e8f72e3172dd472d7872d1c72cc072c6572c0b72bb172b5772afe72aa5,
        0x72a4d729f57299e72947728f17289b72845727f07279c72747726f3726a07264,
        0xd725fa725a87255672505724b47246372413723c37237472325722d672287722,
        0x39721ec7219f7215272105720b97206d7202171fd671f8b71f4171ef771ead71,
        0xe6371e1a71dd171d8871d4071cf871cb171c6971c2271bdc71b9571b4f71b097,
        0x1ac471a7f71a3a719f5719b17196d71929718e5718a27185f7181d717da71798,
        0x7175671715716d3716927165171611715d1715917155171511714d2714937145,
        0x471416713d7713997135c7131e712e1712a4712677122a711ee711b171176711,
        0x3a710fe710c3710887104d7101370fd870f9e70f6470f2a70ef170eb770e7e70,
        0xe4570e0d70dd470d9c70d6470d2c70cf470cbd70c8670c4e70c1870be170baa7,
        0x0b7470b3e70b0870ad270a9d70a6770a32709fd709c8709947095f7092b708f7,
        0x708c37088f7085c70828707f5707c27078f7075d7072a706f8706c6706947066,
        0x270630705ff705cd7059c7056b7053a7050a704d9704a9704797044970419703,
        0xe9703b97038a7035b7032b702fd702ce7029f702717024270214701e6701b870,
        0x18a7015d7012f70102700d5700a77007b7004e700216fff56ffc86ff9c6ff706,
        0xff446ff186feed6fec16fe966fe6a6fe3f6fe146fdea6fdbf6fd946fd6a6fd3f,
        0x6fd156fceb6fcc16fc976fc6e6fc446fc1b6fbf16fbc86fb9f6fb766fb4d6fb2,
        0x56fafc6fad46faab6fa836fa5b6fa336fa0b6f9e36f9bc6f9946f96d6f9466f9,
        0x1f6f8f86f8d16f8aa6f8836f85d6f8366f8106f7ea6f7c36f79d6f7776f7526f,
        0x72c6f7066f6e16f6bc6f6966f6716f64c6f6276f6036f5de6f5b96f5956f5706,
        0xf54c6f5286f5046f4e06f4bc6f4986f4756f4516f42e6f40a6f3e76f3c46f3a1,
        0x6f37e6f35b6f3386f3166f2f36f2d06f2ae6f28c6f26a6f2486f2266f2046f1e,
        0x26f1c06f19f6f17d6f15c6f13a6f1196f0f86f0d76f0b66f0956f0756f0546f0,
        0x336f0136eff26efd26efb26ef926ef726ef526ef326ef126eef36eed36eeb46e,
        0xe946ee756ee566ee366ee176edf86edd96edbb6ed9c6ed7d6ed5f6ed406ed226,
        0xed046ece56ecc76eca96ec8b6ec6d6ec506ec326ec146ebf76ebd96ebbc6eb9f,
        0x6eb816eb646eb476eb2a6eb0d6eaf06ead46eab76ea9a6ea7e6ea626ea456ea2,
        0x96ea0d6e9f16e9d56e9b96e99d6e9816e9656e94a6e92e6e9126e8f76e8dc6e8,
        0xc06e8a56e88a6e86f6e8546e8396e81e6e8046e7e96e7ce6e7b46e7996e77f6e,
        0x7656e74a6e7306e7166e6fc6e6e26e6c86e6ae6e6956e67b6e6616e6486e62e6,
        0xe6156e5fc6e5e26e5c96e5b06e5976e57e6e5656e54c6e5346e51b6e5026e4ea,
        0x6e4d16e4b96e4a16e4886e4706e4586e4406e4286e4106e3f86e3e06e3c86e3b,
        0x16e3996e3826e36a6e3536e33b6e3246e30d6e2f66e2df6e2c86e2b16e29a6e2,
        0x836e26c6e2556e23f6e2286e2126e1fb6e1e56e1cf6e1b86e1a26e18c6e1766e,
        0x1606e14a6e1346e11e6e1096e0f36e0dd6e0c86e0b26e09d6e0876e0726e05d6,
        0xe0486e0336e01d6e0086dff46dfdf6dfca6dfb56dfa06df8c6df776df636df4e,
        0x6df3a6df256df116defd6dee96ded56dec16dead6de996de856de716de5d6de4,
        0x96de366de226de0f6ddfb6dde86ddd56ddc16ddae6dd9b6dd886dd756dd626dd,
        0x4f6dd3c6dd296dd166dd046dcf16dcde6dccc6dcb96dca76dc946dc826dc706d,
        0xc5e6dc4c6dc396dc276dc156dc046dbf26dbe06dbce6dbbc6dbab6db996db886,
        0xdb766db656db536db426db316db206db0e6dafd6daec6dadb6daca6daba6daa9,
        0x6da986da876da776da666da556da456da356da246da146da046d9f36d9e36d9d,
        0x36d9c36d9b36d9a36d9936d9836d9746d9646d9546d9446d9356d9256d9166d9,
        0x066d8f76d8e86d8d86d8c96d8ba6d8ab6d89c6d88d6d87e6d86f6d8606d8516d,
        0x8436d8346d8256d8176d8086d7fa6d7eb6d7dd6d7cf6d7c06d7b26d7a46d7966,
        0xd7886d77a6d76c6d75e6d7506d7426d7356d7276d7196d70c6d6fe6d6f16d6e3,
        0x6d6d66d6c86d6bb6d6ae6d6a16d6946d6876d6796d66c6d6606d6536d6466d63,
        0x96d62c6d6206d6136d6066d5fa6d5ed6d5e16d5d56d5c86d5bc6d5b06d5a46d5,
        0x986d58b6d57f6d5746d5686d55c6d5506d5446d5386d52d6d5216d5166d50a6d,
        0x4ff6d4f36d4e86d4dd6d4d16d4c66d4bb6d4b06d4a56d49a6d48f6d4846d4796,
        0xd46e6d4636d4596d44e6d4436d4396d42e6d4246d4196d40f6d4056d3fb6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3976d38d6d3836d37a6d37,
        0x06d3676d35d6d3546d34a6d3416d3386d32f6d3256d31c6d3136d30a6d3016d2,
        0xf86d2f06d2e76d2de6d2d56d2cd6d2c46d2bc6d2b36d2ab6d2a26d29a6d2916d,
        0x2896d2816d2796d2716d2696d2616d2596d2516d2496d2416d2396d2326d22a6,
        0xd2236d21b6d2136d20c6d2056d1fd6d1f66d1ef6d1e86d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b76d1b06d1a96d1a26d19c6d1956d18f6d1886d1826d17b6d17,
        0x56d16f6d1696d1626d15c6d1566d1506d14a6d1446d13e6d1396d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1076d1016d0fc6d0f76d0f26d0ed6d0e86d,
        0x0e36d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07f6d07b6d077,
        0x6d0746d0706d06c6d0696d0666d0626d05f6d05c6d0596d0566d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03f6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 217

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
        checkHeight grid (reachTick 148 217) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 217 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 217 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 217 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 217 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 217 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 217 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 217 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 217 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 217 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 217 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 217 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P217
