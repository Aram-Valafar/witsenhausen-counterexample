import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffd76ff576fe876fd676fbe76fa276f8076f5a76f2e76efe76ec976e9,
        0x076e5276e0f76dc876d7d76d2e76cdb76c8476c2976bcb76b6a76b0576a9d76a,
        0x32769c576954768e17686b767f376778766fc7667d765fd7657b764f77647276,
        0x3eb76363762d97624e761c376136760a87601a75f8b75efb75e6b75dda75d487,
        0x5cb775c2475b9275b0075a6d759da75947758b4758217578e756fc75669755d6,
        0x75544754b2754207538f752fe7526d751dc7514c750bd7502d74f9f74f1074e8,
        0x274df574d6874cdb74c5074bc474b3974aaf74a257499c749147488c74804747,
        0x7e746f874672745ed74569744e574462743df7435d742dc7425b741db7415c74,
        0x0dd7405e73fe173f6473ee873e6c73df173d7673cfc73c8373c0a73b9273b1b7,
        0x3aa473a2d739b873943738ce7385a737e77377473702736907361f735af7353f,
        0x734d073461733f37338573318732ab7323f731d473169730ff730957302b72fc,
        0x372f5a72ef272e8b72e2472dbe72d5872cf372c8e72c2a72bc672b6372b0072a,
        0x9e72a3c729da7297972919728b972859727fa7279c7273d726e0726827262572,
        0x5c97256d72511724b67245b72401723a77234e722f57229c72244721ec721947,
        0x213d720e7720907203a71fe571f9071f3b71ee771e9371e3f71dec71d9971d46,
        0x71cf471ca271c5171c0071baf71b5e71b0e71abf71a6f71a20719d1719837193,
        0x5718e77189a7184d71800717b4717687171c716d0716857163a715f0715a5715,
        0x5c71512714c97147f71437713ee713a67135e71317712cf7128871242711fb71,
        0x1b57116f71129710e47109f7105a7101670fd170f8d70f4970f0670ec370e807,
        0x0e3d70dfa70db870d7670d3570cf370cb270c7170c3070bf070baf70b6f70b30,
        0x70af070ab170a7270a33709f4709b6709787093a708fc708be70881708447080,
        0x7707cb7078e7075270716706da7069f7066470628705ee705b3705787053e705,
        0x04704ca70490704577041e703e5703ac703737033a70302702ca702927025a70,
        0x223701ec701b47017d7014770110700da700a37006d70037700026ffcc6ff976,
        0xff626ff2d6fef86fec36fe8f6fe5b6fe266fdf26fdbf6fd8b6fd586fd246fcf1,
        0x6fcbe6fc8c6fc596fc266fbf46fbc26fb906fb5e6fb2d6fafb6faca6fa996fa6,
        0x86fa376fa066f9d56f9a56f9756f9456f9156f8e56f8b56f8866f8566f8276f7,
        0xf86f7c96f79a6f76c6f73d6f70f6f6e16f6b36f6856f6576f6296f5fc6f5cf6f,
        0x5a16f5746f5476f51b6f4ee6f4c16f4956f4696f43d6f4116f3e56f3b96f38d6,
        0xf3626f3376f30b6f2e06f2b56f28a6f2606f2356f20b6f1e06f1b66f18c6f162,
        0x6f1386f10f6f0e56f0bc6f0926f0696f0406f0176efee6efc56ef9d6ef746ef4,
        0xc6ef246eefb6eed36eeab6ee846ee5c6ee346ee0d6ede66edbe6ed976ed706ed,
        0x496ed236ecfc6ecd56ecaf6ec886ec626ec3c6ec166ebf06ebca6eba56eb7f6e,
        0xb5a6eb346eb0f6eaea6eac56eaa06ea7b6ea566ea316ea0d6e9e86e9c46e9a06,
        0xe97c6e9586e9346e9106e8ec6e8c96e8a56e8826e85e6e83b6e8186e7f56e7d2,
        0x6e7af6e78c6e76a6e7476e7256e7026e6e06e6be6e69c6e67a6e6586e6366e61,
        0x46e5f36e5d16e5b06e58e6e56d6e54c6e52b6e50a6e4e96e4c86e4a76e4876e4,
        0x666e4466e4256e4056e3e56e3c56e3a56e3856e3656e3456e3266e3066e2e76e,
        0x2c76e2a86e2896e26a6e24b6e22c6e20d6e1ee6e1cf6e1b06e1926e1736e1556,
        0xe1376e1196e0fa6e0dc6e0be6e0a06e0836e0656e0476e02a6e00c6dfef6dfd1,
        0x6dfb46df976df7a6df5d6df406df236df066deea6decd6deb06de946de776de5,
        0xb6de3f6de236de076ddeb6ddcf6ddb36dd976dd7b6dd606dd446dd296dd0d6dc,
        0xf26dcd76dcbb6dca06dc856dc6a6dc4f6dc346dc1a6dbff6dbe46dbca6dbaf6d,
        0xb956db7b6db606db466db2c6db126daf86dade6dac46daab6da916da776da5e6,
        0xda446da2b6da126d9f86d9df6d9c66d9ad6d9946d97b6d9626d9496d9316d918,
        0x6d8ff6d8e76d8ce6d8b66d89e6d8866d86d6d8556d83d6d8256d80d6d7f56d7d,
        0xe6d7c66d7ae6d7976d77f6d7686d7506d7396d7226d70a6d6f36d6dc6d6c56d6,
        0xae6d6976d6816d66a6d6536d63d6d6266d6106d5f96d5e36d5cc6d5b66d5a06d,
        0x58a6d5746d55e6d5486d5326d51c6d5066d4f16d4db6d4c66d4b06d49b6d4856,
        0xd4706d45b6d4466d4306d41b6d4066d3f16d3dc6d3c86d3b36d39e6d3896d375,
        0x6d3606d34c6d3376d3236d30f6d2fb6d2e66d2d26d2be6d2aa6d2966d2826d26,
        0xf6d25b6d2476d2336d2206d20c6d1f96d1e56d1d26d1bf6d1ab6d1986d1856d1,
        0x726d15f6d14c6d1396d1266d1146d1016d0ee6d0dc6d0c96d0b66d0a46d0926d,
        0x07f6d06d6d05b6d0496d0376d0246d0126d0016cfef6cfdd6cfcb6cfb96cfa86,
        0xcf966cf846cf736cf626cf506cf3f6cf2e6cf1c6cf0b6cefa6cee96ced86cec7,
        0x6ceb66cea56ce946ce846ce736ce626ce526ce416ce316ce206ce106ce006cdf,
        0x06cddf6cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd606cd506cd406cd316cd,
        0x216cd126cd026ccf36cce46ccd46ccc56ccb66cca76cc986cc896cc7a6cc6b6c,
        0xc5c6cc4d6cc3e6cc2f6cc216cc126cc046cbf56cbe76cbd86cbca6cbbc6cbad6,
        0xcb9f6cb916cb836cb756cb676cb596cb4b6cb3d6cb306cb226cb146cb076caf9,
        0x6caeb6cade6cad16cac36cab66caa96ca9b6ca8e6ca816ca746ca676ca5a6ca4,
        0xd6ca406ca346ca276ca1a6ca0d6ca016c9f46c9e86c9db6c9cf6c9c36c9b66c9,
        0xaa6c99e6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9326c9276c91b6c,
        0x9106c9046c8f96c8ed6c8e26c8d66c8cb6c8c06c8b56c8aa6c89f6c8946c8896,
        0xc87e6c8736c8686c85d6c8526c8486c83d6c8336c8286c81e6c8136c8096c7fe,
        0x6c7f46c7ea6c7e06c7d66c7cc6c7c26c7b86c7ae6c7a46c79a6c7906c7876c77,
        0xd6c7736c76a6c7606c7576c74d6c7446c73b6c7316c7286c71f6c7166c70d6c7,
        0x046c6fb6c6f26c6e96c6e06c6d86c6cf6c6c66c6be6c6b56c6ad6c6a46c69c6c,
        0x6936c68b6c6836c67b6c6726c66a6c6626c65a6c6526c64a6c6436c63b6c6336,
        0xc62b6c6246c61c6c6156c60d6c6066c5fe6c5f76c5f06c5e86c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5aa6c5a36c59c6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5396c5336c5,
        0x2d6c5276c5226c51c6c5176c5116c50c6c5066c5016c4fc6c4f76c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d46c4cf6c4ca6c4c56c4c16c4bc6c4b86c4b36c4af6,
        0xc4aa6c4a66c4a26c49e6c4996c4956c4916c48d6c4896c4856c4826c47e6c47a,
        0x6c4766c4736c46f6c46c6c4686c4656c4626c45e6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4406c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4126c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76fff76ff976fef76fdf76fca76fb076f9176f6d76f4476f1676ee476eac76e7,
        0x176e3076deb76da276d5576d0476caf76c5776bfa76b9b76b3876ad176a68769,
        0xfb7698c7691a768a67682e767b57673a766bc7663d765bc76539764b47642e76,
        0x3a67631e76293762087617c760ef7606175fd275f4375eb375e2275d9175cff7,
        0x5c6d75bdb75b4975ab675a2375990758fd7586a757d775745756b27561f7558d,
        0x754fb75469753d775346752b57522475194751047507574fe674f5774ec974e3,
        0xb74dae74d2174c9574c0a74b7f74af474a6a749e174958748d074848747c1747,
        0x3a746b57462f745ab74526744a3744207439e7431c7429b7421b7419b7411c74,
        0x09d7402073fa273f2673ea973e2e73db373d3973cbf73c4673bce73b5673adf7,
        0x3a68739f27397d739087389473820737ad7373b736c973658735e77357773507,
        0x734987342a733bc7334e732e2732757320a7319e73134730c97306072ff772f8,
        0xe72f2672ebf72e5872df172d8b72d2672cc072c5c72bf872b9472b3172acf72a,
        0x6d72a0b729aa72949728e9728897282a727cb7276c7270e726b172654725f772,
        0x59b7253f724e4724897242e723d47237a72321722c87227072218721c0721697,
        0x2112720bb720657201071fba71f6571f1171ebc71e6971e1571dc271d6f71d1d,
        0x71ccb71c7971c2871bd771b8771b3671ae671a9771a48719f9719aa7195c7190,
        0xe718c17187371826717da7178e71742716f6716ab7166071615715cb71580715,
        0x37714ed714a47145b71412713ca713827133a712f3712ac712657121e711d871,
        0x1927114c71107710c17107c7103870ff370faf70f6b70f2870ee470ea170e5e7,
        0x0e1c70dd970d9770d5570d1470cd270c9170c5070c1070bcf70b8f70b4f70b10,
        0x70ad070a9170a5270a13709d570997709597091b708dd708a07086370826707e,
        0x9707ac7077070734706f8706bd70681706467060b705d0705967055b70521704,
        0xe7704ad704747043a70401703c87038f703577031e702e6702ae702767023f70,
        0x207701d070199701627012b700f5700be70088700527001d6ffe76ffb26ff7c6,
        0xff476ff126fede6fea96fe756fe406fe0c6fdd96fda56fd716fd3e6fd0b6fcd8,
        0x6fca56fc726fc406fc0d6fbdb6fba96fb776fb456fb146fae26fab16fa806fa4,
        0xf6fa1e6f9ee6f9bd6f98d6f95d6f92d6f8fd6f8cd6f89d6f86e6f83f6f8106f7,
        0xe16f7b26f7836f7556f7266f6f86f6ca6f69c6f66e6f6406f6136f5e56f5b86f,
        0x58b6f55e6f5316f5046f4d86f4ab6f47f6f4536f4276f3fb6f3cf6f3a36f3786,
        0xf34c6f3216f2f66f2cb6f2a06f2756f24a6f2206f1f66f1cb6f1a16f1776f14d,
        0x6f1236f0fa6f0d06f0a76f07e6f0546f02b6f0036efda6efb16ef886ef606ef3,
        0x86ef0f6eee76eebf6ee986ee706ee486ee216edf96edd26edab6ed846ed5d6ed,
        0x366ed0f6ece96ecc26ec9c6ec756ec4f6ec296ec036ebdd6ebb76eb926eb6c6e,
        0xb476eb226eafc6ead76eab26ea8d6ea686ea446ea1f6e9fb6e9d66e9b26e98e6,
        0xe96a6e9466e9226e8fe6e8da6e8b76e8936e8706e84d6e8296e8066e7e36e7c0,
        0x6e79e6e77b6e7586e7366e7136e6f16e6cf6e6ad6e68b6e6696e6476e6256e60,
        0x36e5e26e5c06e59f6e57e6e55c6e53b6e51a6e4f96e4d86e4b86e4976e4766e4,
        0x566e4366e4156e3f56e3d56e3b56e3956e3756e3556e3366e3166e2f66e2d76e,
        0x2b86e2986e2796e25a6e23b6e21c6e1fd6e1de6e1c06e1a16e1836e1646e1466,
        0xe1286e1096e0eb6e0cd6e0af6e0926e0746e0566e0386e01b6dffd6dfe06dfc3,
        0x6dfa66df886df6b6df4e6df316df156def86dedb6debf6dea26de866de696de4,
        0xd6de316de156ddf96dddd6ddc16dda56dd896dd6d6dd526dd366dd1b6dcff6dc,
        0xe46dcc96dcae6dc936dc786dc5d6dc426dc276dc0c6dbf26dbd76dbbd6dba26d,
        0xb886db6e6db536db396db1f6db056daeb6dad16dab86da9e6da846da6b6da516,
        0xda386da1e6da056d9ec6d9d36d9b96d9a06d9876d96f6d9566d93d6d9246d90c,
        0x6d8f36d8db6d8c26d8aa6d8926d8796d8616d8496d8316d8196d8016d7ea6d7d,
        0x26d7ba6d7a26d78b6d7736d75c6d7456d72d6d7166d6ff6d6e86d6d16d6ba6d6,
        0xa36d68c6d6756d65f6d6486d6316d61b6d6046d5ee6d5d86d5c16d5ab6d5956d,
        0x57f6d5696d5536d53d6d5276d5116d4fc6d4e66d4d06d4bb6d4a56d4906d47b6,
        0xd4656d4506d43b6d4266d4116d3fc6d3e76d3d26d3bd6d3a86d3946d37f6d36b,
        0x6d3566d3426d32d6d3196d3056d2f06d2dc6d2c86d2b46d2a06d28c6d2786d26,
        0x56d2516d23d6d22a6d2166d2036d1ef6d1dc6d1c86d1b56d1a26d18f6d17c6d1,
        0x696d1566d1436d1306d11d6d10a6d0f86d0e56d0d26d0c06d0ad6d09b6d0886d,
        0x0766d0646d0526d0406d02d6d01b6d0096cff86cfe66cfd46cfc26cfb06cf9f6,
        0xcf8d6cf7c6cf6a6cf596cf476cf366cf256cf146cf036cef16cee06cecf6cebf,
        0x6ceae6ce9d6ce8c6ce7b6ce6b6ce5a6ce4a6ce396ce296ce186ce086cdf86cde,
        0x76cdd76cdc76cdb76cda76cd976cd876cd776cd686cd586cd486cd396cd296cd,
        0x196cd0a6ccfb6cceb6ccdc6cccd6ccbd6ccae6cc9f6cc906cc816cc726cc636c,
        0xc546cc466cc376cc286cc1a6cc0b6cbfc6cbee6cbe06cbd16cbc36cbb56cba66,
        0xcb986cb8a6cb7c6cb6e6cb606cb526cb446cb366cb296cb1b6cb0d6cb006caf2,
        0x6cae56cad76caca6cabd6caaf6caa26ca956ca886ca7b6ca6e6ca616ca546ca4,
        0x76ca3a6ca2d6ca206ca146ca076c9fb6c9ee6c9e26c9d56c9c96c9bd6c9b06c9,
        0xa46c9986c98c6c9806c9746c9686c95c6c9506c9446c9386c92d6c9216c9156c,
        0x90a6c8fe6c8f36c8e76c8dc6c8d16c8c66c8ba6c8af6c8a46c8996c88e6c8836,
        0xc8786c86d6c8636c8586c84d6c8426c8386c82d6c8236c8186c80e6c8046c7f9,
        0x6c7ef6c7e56c7db6c7d16c7c76c7bd6c7b36c7a96c79f6c7956c78b6c7826c77,
        0x86c76e6c7656c75b6c7526c7496c73f6c7366c72d6c7246c71a6c7116c7086c6,
        0xff6c6f66c6ee6c6e56c6dc6c6d36c6cb6c6c26c6b96c6b16c6a86c6a06c6976c,
        0x68f6c6876c67f6c6766c66e6c6666c65e6c6566c64e6c6466c63f6c6376c62f6,
        0xc6286c6206c6186c6116c6096c6026c5fb6c5f36c5ec6c5e56c5de6c5d76c5d0,
        0x6c5c96c5c26c5bb6c5b46c5ad6c5a66c5a06c5996c5926c58c6c5856c57f6c57,
        0x86c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5366c5306c5,
        0x2a6c5256c51f6c5196c5146c50e6c5096c5046c4fe6c4f96c4f46c4ef6c4ea6c,
        0x4e56c4e06c4db6c4d66c4d16c4cc6c4c86c4c36c4be6c4ba6c4b56c4b16c4ac6,
        0xc4a86c4a46c4a06c49b6c4976c4936c48f6c48b6c4876c4846c4806c47c6c478,
        0x6c4756c4716c46e6c46a6c4676c4636c4606c45d6c4596c4566c4536c4506c44,
        0xd6c44a6c4476c4456c4426c43f6c43c6c43a6c4376c4356c4326c4306c42e6c4,
        0x2b6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 188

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
        checkHeight grid (reachTick 145 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 188 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 188 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 188 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 188 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 188 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 188 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P188
