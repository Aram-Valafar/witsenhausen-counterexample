import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f67a3da7a3aa7a3687a3137a2af7a2387a1b27a11d7a07979fc879f0,
        0xb79e4379d6f79c9279bad79ac0799cc798d2797d2796ce795c7794bc793ad792,
        0x9d7918c7907878f6478e4f78d3b78c2678b13789ff788ed787dc786cc785be78,
        0x4b0783a57829c781947808e77f8b77e8a77d8a77c8d77b9277a99779a3778ae7,
        0x77bc776cc775df774f37740a773237723f7715c7707c76f9e76ec276de876d10,
        0x76c3b76b6776a96769c6768f97682d767637669c765d676512764507638f762d,
        0x17621476159760a075fe875f3275e7e75dcb75d1a75c6a75bbc75b1075a65759,
        0xbb759137586c757c77572375681755e075540754a17540475368752ce7523475,
        0x19c751057506f74fdb74f4774eb574e2474d9474d0574c7774bea74b5f74ad47,
        0x4a4a749c17493a748b37482d747a974725746a2746207459f7451f7449f74421,
        0x743a374327742ab74230741b57413c740c47404c73fd573f5e73ee973e7473e0,
        0x073d8d73d1a73ca973c3873bc773b5873ae873a7a73a0d739a073933738c8738,
        0x5d737f2737887371f736b77364f735e7735817351a734b573450733eb7338873,
        0x324732c27325f731fe7319d7313c730dc7307c7301d72fbf72f6172f0372ea67,
        0x2e4a72dee72d9272d3772cdd72c8272c2972bd072b7772b1e72ac772a6f72a18,
        0x729c27296b72916728c07286c72817727c37276f7271c726c97267772625725d,
        0x37258272531724e17249172441723f1723a27235472305722b87226a7221d721,
        0xd07218372137720eb720a0720557200a71fbf71f7571f2b71ee271e9871e5071,
        0xe0771dbf71d7771d2f71ce871ca171c5a71c1471bcd71b8871b4271afd71ab87,
        0x1a7371a2f719eb719a77196371920718dd7189a7185871815717d37179271750,
        0x7170f716ce7168e7164d7160d715cd7158e7154e7150f714d071491714537141,
        0x5713d7713997135c7131f712e2712a5712687122c711f0711b4711787113d711,
        0x02710c77108c710517101770fdd70fa370f6970f3070ef770ebe70e8570e4c70,
        0xe1470ddb70da370d6c70d3470cfc70cc570c8e70c5770c2170bea70bb470b7e7,
        0x0b4870b1270add70aa770a7270a3d70a08709d47099f7096b7093770903708cf,
        0x7089c708687083570802707cf7079d7076a7073870706706d4706a2706707063,
        0xf7060d705dc705ab7057a7054970519704e8704b8704887045870428703f9703,
        0xc97039a7036b7033c7030d702de702b0702817025370225701f7701c97019c70,
        0x16e7014170114700e6700b97008d7006070033700076ffdb6ffaf6ff836ff576,
        0xff2b6ff006fed46fea96fe7e6fe536fe286fdfd6fdd26fda86fd7d6fd536fd29,
        0x6fcff6fcd56fcab6fc826fc586fc2f6fc066fbdc6fbb36fb8b6fb626fb396fb1,
        0x16fae86fac06fa986fa706fa486fa206f9f86f9d16f9a96f9826f95b6f9346f9,
        0x0d6f8e66f8bf6f8996f8726f84c6f8256f7ff6f7d96f7b36f78d6f7676f7426f,
        0x71c6f6f76f6d26f6ac6f6876f6626f63d6f6196f5f46f5cf6f5ab6f5876f5626,
        0xf53e6f51a6f4f66f4d26f4af6f48b6f4676f4446f4216f3fd6f3da6f3b76f394,
        0x6f3726f34f6f32c6f30a6f2e76f2c56f2a36f2806f25e6f23c6f21b6f1f96f1d,
        0x76f1b66f1946f1736f1516f1306f10f6f0ee6f0cd6f0ac6f08c6f06b6f04a6f0,
        0x2a6f00a6efe96efc96efa96ef896ef696ef496ef296ef0a6eeea6eecb6eeab6e,
        0xe8c6ee6d6ee4e6ee2f6ee106edf16edd26edb36ed956ed766ed576ed396ed1b6,
        0xecfd6ecde6ecc06eca26ec856ec676ec496ec2b6ec0e6ebf06ebd36ebb66eb99,
        0x6eb7b6eb5e6eb416eb246eb086eaeb6eace6eab26ea956ea796ea5c6ea406ea2,
        0x46ea086e9ec6e9d06e9b46e9986e97c6e9616e9456e9296e90e6e8f36e8d76e8,
        0xbc6e8a16e8866e86b6e8506e8356e81a6e8006e7e56e7cb6e7b06e7966e77b6e,
        0x7616e7476e72d6e7136e6f96e6df6e6c56e6ab6e6926e6786e65e6e6456e62c6,
        0xe6126e5f96e5e06e5c76e5ae6e5956e57c6e5636e54a6e5316e5196e5006e4e8,
        0x6e4cf6e4b76e49f6e4866e46e6e4566e43e6e4266e40e6e3f66e3df6e3c76e3a,
        0xf6e3986e3806e3696e3516e33a6e3236e30c6e2f56e2de6e2c76e2b06e2996e2,
        0x826e26b6e2556e23e6e2286e2116e1fb6e1e46e1ce6e1b86e1a26e18c6e1766e,
        0x1606e14a6e1346e11e6e1086e0f36e0dd6e0c86e0b26e09d6e0876e0726e05d6,
        0xe0486e0336e01e6e0096dff46dfdf6dfca6dfb56dfa16df8c6df786df636df4f,
        0x6df3a6df266df126defd6dee96ded56dec16dead6de996de856de726de5e6de4,
        0xa6de376de236de106ddfc6dde96ddd66ddc26ddaf6dd9c6dd896dd766dd636dd,
        0x506dd3d6dd2a6dd186dd056dcf26dce06dccd6dcbb6dca86dc966dc846dc716d,
        0xc5f6dc4d6dc3b6dc296dc176dc056dbf36dbe26dbd06dbbe6dbac6db9b6db896,
        0xdb786db676db556db446db336db216db106daff6daee6dadd6dacc6dabc6daab,
        0x6da9a6da896da796da686da586da476da376da266da166da066d9f66d9e56d9d,
        0x56d9c56d9b56d9a56d9956d9866d9766d9666d9566d9476d9376d9286d9186d9,
        0x096d8f96d8ea6d8db6d8cc6d8bd6d8ad6d89e6d88f6d8806d8726d8636d8546d,
        0x8456d8376d8286d8196d80b6d7fc6d7ee6d7e06d7d16d7c36d7b56d7a76d7996,
        0xd78b6d77d6d76f6d7616d7536d7456d7376d72a6d71c6d70e6d7016d6f36d6e6,
        0x6d6d96d6cb6d6be6d6b16d6a46d6966d6896d67c6d66f6d6626d6556d6496d63,
        0xc6d62f6d6236d6166d6096d5fd6d5f06d5e46d5d86d5cb6d5bf6d5b36d5a76d5,
        0x9a6d58e6d5826d5766d56a6d55f6d5536d5476d53b6d5306d5246d5186d50d6d,
        0x5026d4f66d4eb6d4df6d4d46d4c96d4be6d4b36d4a86d49d6d4926d4876d47c6,
        0xd4716d4666d45c6d4516d4466d43c6d4316d4276d41c6d4126d4086d3fd6d3f3,
        0x6d3e96d3df6d3d56d3cb6d3c16d3b76d3ad6d3a36d39a6d3906d3866d37d6d37,
        0x36d36a6d3606d3576d34d6d3446d33b6d3316d3286d31f6d3166d30d6d3046d2,
        0xfb6d2f26d2ea6d2e16d2d86d2cf6d2c76d2be6d2b66d2ad6d2a56d29d6d2946d,
        0x28c6d2846d27c6d2736d26b6d2636d25b6d2546d24c6d2446d23c6d2346d22d6,
        0xd2256d21e6d2166d20f6d2076d2006d1f96d1f16d1ea6d1e36d1dc6d1d56d1ce,
        0x6d1c76d1c06d1b96d1b26d1ac6d1a56d19e6d1986d1916d18b6d1846d17e6d17,
        0x76d1716d16b6d1656d15f6d1586d1526d14c6d1476d1416d13b6d1356d12f6d1,
        0x2a6d1246d11e6d1196d1136d10e6d1096d1036d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cc6d0c86d0c36d0be6d0ba6d0b56d0b16d0ad6,
        0xd0a86d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07c6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fb7a3e87a3c27a3897a33d7a2e17a2737a1f57a1677a0cb7a02079f6979ea,
        0x679dd879d0079c1f79b3679a457994e798517974f7964a795407943379324792,
        0x137910178fed78ed978dc478caf78b9b78a88789757886378753786447853678,
        0x42a7832078217781107800c77f0977e0977d0b77c0e77b1577a1d77927778347,
        0x774377655775687747e77396772b0771cd770eb7700c76f2f76e5476d7c76ca5,
        0x76bd076afe76a2d7695f76892767c8766ff7663876573764b0763ef763307627,
        0x2761b6760fc7604375f8d75ed775e2475d7275cc175c1375b6575aba75a0f759,
        0x67758bf7581975775756d2756307558f754f075453753b67531b75281751e875,
        0x150750ba7502574f9174efe74e6c74ddc74d4c74cbe74c3074ba474b1974a8f7,
        0x4a067497d748f674870747eb74766746e374661745df7455e744df74460743e2,
        0x74365742e87426d741f27417974100740877401073f9973f2473eae73e3a73dc,
        0x673d5473ce173c7073bff73b8f73b2073ab173a43739d673969738fd73892738,
        0x27737bd73754736eb736827361b735b47354d734e8734827341e733b97335673,
        0x2f3732907322e731cd7316c7310c730ac7304d72fee72f9072f3272ed572e787,
        0x2e1c72dc072d6572d0a72caf72c5572bfc72ba372b4b72af272a9b72a44729ed,
        0x7299672940728eb7289672841727ed7279972746726f3726a07264e725fc725a,
        0xb7255a72509724b87246972419723ca7237b7232c722de7229172243721f6721,
        0xaa7215d72111720c57207a7202f71fe471f9a71f5071f0671ebd71e7471e2b71,
        0xde371d9b71d5371d0b71cc471c7d71c3771bf071baa71b6571b1f71ada71a957,
        0x1a5171a0d719c97198571941718fe718bb7187971836717f4717b37177171730,
        0x716ef716ae7166d7162d715ed715ad7156e7152f714ef714b17147271434713f,
        0x6713b87137a7133d71300712c3712867124a7120e711d2711967115b7111f710,
        0xe4710a97106f7103470ffa70fc070f8670f4d70f1370eda70ea170e6870e3070,
        0xdf870dbf70d8770d5070d1870ce170caa70c7370c3c70c0570bcf70b9970b637,
        0x0b2d70af770ac270a8d70a5870a23709ee709b970985709517091d708e9708b6,
        0x708827084f7081c707e9707b670783707517071f706ed706bb70689706577062,
        0x6705f5705c370593705627053170501704d0704a0704707044070411703e1703,
        0xb2703837035370325702f6702c7702997026a7023c7020e701e0701b27018570,
        0x1577012a700fd700d0700a3700767004a7001d6fff16ffc56ff996ff6d6ff416,
        0xff156feea6febe6fe936fe686fe3d6fe126fde86fdbd6fd936fd686fd3e6fd14,
        0x6fcea6fcc06fc966fc6d6fc436fc1a6fbf16fbc86fb9f6fb766fb4d6fb256faf,
        0xc6fad46faac6fa846fa5c6fa346fa0c6f9e56f9bd6f9966f96e6f9476f9206f8,
        0xf96f8d36f8ac6f8856f85f6f8386f8126f7ec6f7c66f7a06f77a6f7556f72f6f,
        0x70a6f6e46f6bf6f69a6f6756f6506f62b6f6066f5e26f5bd6f5996f5746f5506,
        0xf52c6f5086f4e46f4c06f49d6f4796f4566f4326f40f6f3ec6f3c96f3a66f383,
        0x6f3606f33d6f31b6f2f86f2d66f2b46f2926f26f6f24d6f22c6f20a6f1e86f1c,
        0x66f1a56f1836f1626f1416f1206f0ff6f0de6f0bd6f09c6f07b6f05b6f03a6f0,
        0x1a6eff96efd96efb96ef996ef796ef596ef396ef1a6eefa6eeda6eebb6ee9c6e,
        0xe7c6ee5d6ee3e6ee1f6ee006ede16edc26eda46ed856ed676ed486ed2a6ed0c6,
        0xecee6eccf6ecb16ec946ec766ec586ec3a6ec1d6ebff6ebe26ebc46eba76eb8a,
        0x6eb6d6eb506eb336eb166eaf96eadc6eac06eaa36ea876ea6a6ea4e6ea326ea1,
        0x66e9fa6e9de6e9c26e9a66e98a6e96e6e9536e9376e91c6e9006e8e56e8ca6e8,
        0xaf6e8936e8786e85d6e8436e8286e80d6e7f26e7d86e7bd6e7a36e7896e76e6e,
        0x7546e73a6e7206e7066e6ec6e6d26e6b86e69e6e6856e66b6e6526e6386e61f6,
        0xe6066e5ec6e5d36e5ba6e5a16e5886e56f6e5576e53e6e5256e50d6e4f46e4db,
        0x6e4c36e4ab6e4926e47a6e4626e44a6e4326e41a6e4026e3eb6e3d36e3bb6e3a,
        0x46e38c6e3756e35d6e3466e32f6e3176e3006e2e96e2d26e2bb6e2a46e28d6e2,
        0x776e2606e2496e2336e21c6e2066e1ef6e1d96e1c36e1ad6e1976e1816e16b6e,
        0x1556e13f6e1296e1136e0fe6e0e86e0d26e0bd6e0a76e0926e07d6e0686e0526,
        0xe03d6e0286e0136dffe6dfe96dfd46dfc06dfab6df966df826df6d6df596df44,
        0x6df306df1c6df086def36dedf6decb6deb76dea36de8f6de7c6de686de546de4,
        0x16de2d6de196de066ddf36dddf6ddcc6ddb96dda66dd926dd7f6dd6c6dd596dd,
        0x466dd346dd216dd0e6dcfc6dce96dcd66dcc46dcb16dc9f6dc8d6dc7a6dc686d,
        0xc566dc446dc326dc206dc0e6dbfc6dbea6dbd96dbc76dbb56dba46db926db816,
        0xdb6f6db5e6db4d6db3b6db2a6db196db086daf76dae66dad56dac46dab36daa2,
        0x6da926da816da706da606da4f6da3f6da2e6da1e6da0e6d9fe6d9ed6d9dd6d9c,
        0xd6d9bd6d9ad6d99d6d98d6d97e6d96e6d95e6d94f6d93f6d92f6d9206d9116d9,
        0x016d8f26d8e36d8d36d8c46d8b56d8a66d8976d8886d8796d86a6d85b6d84d6d,
        0x83e6d82f6d8216d8126d8046d7f56d7e76d7d86d7ca6d7bc6d7ae6d7a06d7926,
        0xd7846d7766d7686d75a6d74c6d73e6d7306d7236d7156d7086d6fa6d6ed6d6df,
        0x6d6d26d6c56d6b76d6aa6d69d6d6906d6836d6766d6696d65c6d64f6d6426d63,
        0x66d6296d61c6d6106d6036d5f76d5ea6d5de6d5d16d5c56d5b96d5ad6d5a06d5,
        0x946d5886d57c6d5706d5656d5596d54d6d5416d5356d52a6d51e6d5136d5076d,
        0x4fc6d4f06d4e56d4da6d4cf6d4c36d4b86d4ad6d4a26d4976d48c6d4816d4766,
        0xd46c6d4616d4566d44c6d4416d4366d42c6d4226d4176d40d6d4036d3f86d3ee,
        0x6d3e46d3da6d3d06d3c66d3bc6d3b26d3a86d39e6d3956d38b6d3816d3786d36,
        0xe6d3656d35b6d3526d3496d33f6d3366d32d6d3246d31b6d3126d3096d3006d2,
        0xf76d2ee6d2e56d2dc6d2d46d2cb6d2c36d2ba6d2b26d2a96d2a16d2986d2906d,
        0x2886d2806d2786d26f6d2676d25f6d2576d2506d2486d2406d2386d2316d2296,
        0xd2216d21a6d2126d20b6d2046d1fc6d1f56d1ee6d1e76d1df6d1d86d1d16d1ca,
        0x6d1c36d1bd6d1b66d1af6d1a86d1a26d19b6d1946d18e6d1876d1816d17b6d17,
        0x46d16e6d1686d1626d15b6d1556d14f6d1496d1446d13e6d1386d1326d12c6d1,
        0x276d1216d11c6d1166d1116d10b6d1066d1016d0fc6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d46d0cf6d0ca6d0c56d0c16d0bc6d0b86d0b36d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05c6d0586d0556d0526d04f6d04,
        0xc6d0496d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 201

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
        checkHeight grid (reachTick 148 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 201 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 201 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 201 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 201 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 201 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 201 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P201
