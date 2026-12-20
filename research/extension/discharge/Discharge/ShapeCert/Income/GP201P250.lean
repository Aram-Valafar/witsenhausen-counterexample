import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867ea867a786739866a3865e68650a8640b862f4861c58608185f2d85dc,
        0xe85c6485af185979857fe8568185505853898520e8509784f2484db484c4884a,
        0xe08497f84821846ca845778442a842e2841a08406383f2c83df883ccb83ba383,
        0xa7f83961838478373283621835158340d8330a8320a8310f8301782f2382e338,
        0x2d4782c5e82b7982a97829b8828dd828048272f8265c8258d824c0823f68232f,
        0x8226b821a9820e98202c81f7181eb981e0381d4f81c9e81bee81b4181a95819e,
        0xc819458189f817fb8175a816ba8161b8157f814e48144b813b38131d81289811,
        0xf681164810d48104680fb880f2d80ea280e1980d9280d0b80c8680c0280b7f80,
        0xafe80a7d809fe8098080903808878080c807938071a806a28062c805b6805418,
        0x04ce8045b803e98037880308802998022b801be80151800e68007b800117ffa8,
        0x7ff3f7fed87fe717fe0b7fda57fd417fcdd7fc7a7fc177fbb67fb547faf47fa9,
        0x47fa357f9d77f9797f91c7f8c07f8647f8097f7ae7f7547f6fa7f6a27f6497f5,
        0xf27f59a7f5447f4ee7f4987f4437f3ef7f39b7f3477f2f57f2a27f2507f1ff7f,
        0x1ae7f15e7f10e7f0be7f06f7f0217efd37ef857ef387eeeb7ee9f7ee537ee077,
        0xedbc7ed727ed287ecde7ec947ec4c7ec037ebbb7eb737eb2c7eae57ea9e7ea58,
        0x7ea127e9cc7e9877e9427e8fe7e8ba7e8767e8337e7f07e7ad7e76b7e7297e6e,
        0x77e6a67e6657e6247e5e47e5a47e5647e5257e4e57e4a77e4687e42a7e3ec7e3,
        0xae7e3717e3347e2f77e2bb7e27f7e2437e2077e1cc7e1917e1567e11b7e0e17e,
        0x0a77e06d7e0347dffb7dfc27df897df517df187dee07dea97de717de3a7de037,
        0xddcc7dd967dd607dd2a7dcf47dcbe7dc897dc547dc1f7dbea7dbb67db827db4e,
        0x7db1a7dae67dab37da807da4d7da1a7d9e87d9b57d9837d9517d9207d8ee7d8b,
        0xd7d88c7d85b7d82a7d7fa7d7c97d7997d7697d7397d70a7d6db7d6ab7d67c7d6,
        0x4e7d61f7d5f07d5c27d5947d5667d5387d50b7d4dd7d4b07d4837d4567d4297d,
        0x3fd7d3d07d3a47d3787d34c7d3217d2f57d2ca7d29e7d2737d2487d21e7d1f37,
        0xd1c87d19e7d1747d14a7d1207d0f67d0cd7d0a37d07a7d0517d0287cfff7cfd7,
        0x7cfae7cf867cf5d7cf357cf0d7cee67cebe7ce967ce6f7ce487ce207cdf97cdd,
        0x37cdac7cd857cd5f7cd387cd127ccec7ccc67cca07cc7b7cc557cc307cc0a7cb,
        0xe57cbc07cb9b7cb767cb527cb2d7cb097cae47cac07ca9c7ca787ca547ca307c,
        0xa0d7c9e97c9c67c9a37c97f7c95c7c9397c9177c8f47c8d17c8af7c88d7c86a7,
        0xc8487c8267c8047c7e27c7c17c79f7c77d7c75c7c73b7c71a7c6f97c6d87c6b7,
        0x7c6967c6757c6557c6347c6147c5f47c5d37c5b37c5937c5747c5547c5347c51,
        0x57c4f57c4d67c4b77c4977c4787c4597c43a7c41c7c3fd7c3de7c3c07c3a17c3,
        0x837c3657c3477c3297c30b7c2ed7c2cf7c2b17c2947c2767c2597c23b7c21e7c,
        0x2017c1e47c1c77c1aa7c18d7c1707c1547c1377c11b7c0fe7c0e27c0c67c0aa7,
        0xc08e7c0727c0567c03a7c01e7c0037bfe77bfcc7bfb07bf957bf7a7bf5f7bf43,
        0x7bf287bf0e7bef37bed87bebd7bea37be887be6e7be537be397be1f7be057bde,
        0xb7bdd17bdb77bd9d7bd837bd697bd507bd367bd1d7bd037bcea7bcd17bcb77bc,
        0x9e7bc857bc6c7bc537bc3b7bc227bc097bbf17bbd87bbbf7bba77bb8f7bb767b,
        0xb5e7bb467bb2e7bb167bafe7bae67bacf7bab77ba9f7ba887ba707ba597ba417,
        0xba2a7ba137b9fb7b9e47b9cd7b9b67b99f7b9897b9727b95b7b9447b92e7b917,
        0x7b9017b8ea7b8d47b8be7b8a77b8917b87b7b8657b84f7b8397b8237b80e7b7f,
        0x87b7e27b7cd7b7b77b7a27b78c7b7777b7617b74c7b7377b7227b70d7b6f87b6,
        0xe37b6ce7b6b97b6a47b6907b67b7b6667b6527b63d7b6297b6157b6007b5ec7b,
        0x5d87b5c47b5b07b59c7b5887b5747b5607b54c7b5387b5257b5117b4fe7b4ea7,
        0xb4d77b4c37b4b07b49c7b4897b4767b4637b4507b43d7b42a7b4177b4047b3f1,
        0x7b3de7b3cc7b3b97b3a67b3947b3817b36f7b35d7b34a7b3387b3267b3147b30,
        0x17b2ef7b2dd7b2cb7b2b97b2a87b2967b2847b2727b2617b24f7b23d7b22c7b2,
        0x1a7b2097b1f87b1e67b1d57b1c47b1b37b1a27b1907b17f7b16e7b15e7b14d7b,
        0x13c7b12b7b11a7b10a7b0f97b0e87b0d87b0c77b0b77b0a77b0967b0867b0767,
        0xb0667b0557b0457b0357b0257b0157b0057aff57afe67afd67afc67afb67afa7,
        0x7af977af887af787af697af597af4a7af3b7af2b7af1c7af0d7aefe7aeef7aee,
        0x07aed17aec27aeb37aea47ae957ae877ae787ae697ae5b7ae4c7ae3d7ae2f7ae,
        0x207ae127ae047adf57ade77add97adcb7adbc7adae7ada07ad927ad847ad767a,
        0xd697ad5b7ad4d7ad3f7ad317ad247ad167ad097acfb7acee7ace07acd37acc57,
        0xacb87acab7ac9e7ac907ac837ac767ac697ac5c7ac4f7ac427ac357ac287ac1b,
        0x7ac0f7ac027abf57abe97abdc7abcf7abc37abb67abaa7ab9e7ab917ab857ab7,
        0x97ab6c7ab607ab547ab487ab3c7ab307ab247ab187ab0c7ab007aaf47aae97aa,
        0xdd7aad17aac67aaba7aaae7aaa37aa977aa8c7aa807aa757aa6a7aa5e7aa537a,
        0xa487aa3d7aa327aa277aa1b7aa107aa067a9fb7a9f07a9e57a9da7a9cf7a9c47,
        0xa9ba7a9af7a9a57a99a7a98f7a9857a97a7a9707a9667a95b7a9517a9477a93d,
        0x7a9327a9287a91e7a9147a90a7a9007a8f67a8ec7a8e27a8d87a8cf7a8c57a8b,
        0xb7a8b27a8a87a89e7a8957a88b7a8827a8787a86f7a8657a85c7a8537a84a7a8,
        0x407a8377a82e7a8257a81c7a8137a80a7a8017a7f87a7ef7a7e67a7de7a7d57a,
        0x7cc7a7c47a7bb7a7b27a7aa7a7a17a7997a7907a7887a7807a7777a76f7a7677,
        0xa75e7a7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70e7a7077a6ff,
        0x7a6f77a6ef7a6e87a6e07a6d97a6d17a6ca7a6c27a6bb7a6b37a6ac7a6a57a69,
        0xe7a6967a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6507a6497a6,
        0x437a63c7a6357a62f7a6287a6217a61b7a6147a60e7a6077a6017a5fb7a5f47a,
        0x5ee7a5e87a5e27a5dc7a5d67a5cf7a5c97a5c37a5bd7a5b87a5b27a5ac7a5a67,
        0xa5a07a59a7a5957a58f7a58a7a5847a57e7a5797a5737a56e7a5697a5637a55e,
        0x7a5597a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5187a5137a50e7a50a7a5057a5007a4fc7a4f77a4f37a4ef7a4ea7a4e67a4,
        0xe27a4dd7a4d97a4d57a4d17a4cd7a4c97a4c57a4c17a4bd7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa4807a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4377a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867f5867c886770866ed8664486577864898637e8625b8612185fd585e7b85d1,
        0x685ba885a32858b98573d855c185444852c98515084fdb84e6984cfb84b9284a,
        0x2d848ce847738461e844ce843848423f840ff83fc583e9083d6083c3583b1083,
        0x9ef838d3837bb836a88359a834908338a832898318b8309282f9c82eaa82dbc8,
        0x2cd182beb82b0782a26829498286f82799826c5825f4825268245b82392822cc,
        0x82209821488208a81fce81f1581e5e81da981cf681c4581b9781aeb81a408199,
        0x8818f18184d817aa817098166a815cd8153181497813fe81368812d28123f811,
        0xad8111c8108d80fff80f7280ee780e5d80dd580d4e80cc880c4480bc080b3e80,
        0xabd80a3d809bf80941808c58084a807cf80756806de80667805f18057c805078,
        0x049480422803b180340802d180262801f4801878011b800b0800467ffdc7ff73,
        0x7ff0b7fea47fe3e7fdd87fd737fd0f7fcab7fc487fbe67fb857fb247fac47fa6,
        0x57fa067f9a87f94b7f8ee7f8927f8367f7db7f7817f7277f6ce7f6757f61d7f5,
        0xc67f56f7f5197f4c37f46e7f4197f3c57f3717f31e7f2cb7f2797f2277f1d67f,
        0x1867f1357f0e67f0977f0487eff97efac7ef5e7ef117eec57ee797ee2d7ede27,
        0xed977ed4d7ed037ecb97ec707ec277ebdf7eb977eb4f7eb087eac17ea7b7ea35,
        0x7e9ef7e9aa7e9657e9207e8dc7e8987e8557e8117e7cf7e78c7e74a7e7087e6c,
        0x67e6857e6447e6047e5c47e5847e5447e5057e4c67e4877e4497e40b7e3cd7e3,
        0x907e3527e3167e2d97e29d7e2617e2257e1e97e1ae7e1737e1397e0fe7e0c47e,
        0x08a7e0517e0177dfde7dfa57df6d7df347defc7dec57de8d7de567de1f7dde87,
        0xddb17dd7b7dd457dd0f7dcd97dca47dc6e7dc397dc057dbd07db9c7db687db34,
        0x7db007dacd7da997da667da337da017d9ce7d99c7d96a7d9387d9077d8d57d8a,
        0x47d8737d8427d8127d7e17d7b17d7817d7517d7227d6f27d6c37d6947d6657d6,
        0x367d6087d5d97d5ab7d57d7d54f7d5227d4f47d4c77d49a7d46d7d4407d4137d,
        0x3e77d3ba7d38e7d3627d3367d30b7d2df7d2b47d2897d25e7d2337d2087d1de7,
        0xd1b37d1897d15f7d1357d10b7d0e27d0b87d08f7d0667d03d7d0147cfeb7cfc2,
        0x7cf9a7cf727cf497cf217cef97ced27ceaa7ce837ce5b7ce347ce0d7cde67cdb,
        0xf7cd997cd727cd4c7cd257ccff7ccd97ccb37cc8d7cc687cc427cc1d7cbf87cb,
        0xd37cbae7cb897cb647cb3f7cb1b7caf67cad27caae7ca8a7ca667ca427ca1f7c,
        0x9fb7c9d87c9b47c9917c96e7c94b7c9287c9057c8e37c8c07c89e7c87b7c8597,
        0xc8377c8157c7f37c7d17c7b07c78e7c76d7c74b7c72a7c7097c6e87c6c77c6a6,
        0x7c6867c6657c6447c6247c6047c5e47c5c37c5a37c5847c5647c5447c5247c50,
        0x57c4e57c4c67c4a77c4887c4697c44a7c42b7c40c7c3ee7c3cf7c3b17c3927c3,
        0x747c3567c3387c31a7c2fc7c2de7c2c07c2a27c2857c2677c24a7c22d7c2107c,
        0x1f27c1d57c1b87c19c7c17f7c1627c1467c1297c10d7c0f07c0d47c0b87c09c7,
        0xc0807c0647c0487c02c7c0107bff57bfd97bfbe7bfa37bf877bf6c7bf517bf36,
        0x7bf1b7bf007bee57becb7beb07be957be7b7be607be467be2c7be127bdf87bdd,
        0xd7bdc47bdaa7bd907bd767bd5c7bd437bd297bd107bcf77bcdd7bcc47bcab7bc,
        0x927bc797bc607bc477bc2e7bc157bbfd7bbe47bbcc7bbb37bb9b7bb837bb6a7b,
        0xb527bb3a7bb227bb0a7baf27bada7bac37baab7ba937ba7c7ba647ba4d7ba367,
        0xba1e7ba077b9f07b9d97b9c27b9ab7b9947b97d7b9667b9507b9397b9227b90c,
        0x7b8f57b8df7b8c97b8b37b89c7b8867b8707b85a7b8447b82e7b8187b8037b7e,
        0xd7b7d77b7c27b7ac7b7977b7817b76c7b7577b7427b72c7b7177b7027b6ed7b6,
        0xd87b6c47b6af7b69a7b6857b6717b65c7b6487b6337b61f7b60b7b5f67b5e27b,
        0x5ce7b5ba7b5a67b5927b57e7b56a7b5567b5427b52f7b51b7b5077b4f47b4e07,
        0xb4cd7b4b97b4a67b4937b4807b46c7b4597b4467b4337b4207b40d7b3fb7b3e8,
        0x7b3d57b3c27b3b07b39d7b38b7b3787b3667b3537b3417b32f7b31d7b30a7b2f,
        0x87b2e67b2d47b2c27b2b07b29f7b28d7b27b7b2697b2587b2467b2357b2237b2,
        0x127b2007b1ef7b1de7b1cc7b1bb7b1aa7b1997b1887b1777b1667b1557b1447b,
        0x1337b1237b1127b1017b0f17b0e07b0d07b0bf7b0af7b09e7b08e7b07e7b06e7,
        0xb05d7b04d7b03d7b02d7b01d7b00d7affd7afee7afde7afce7afbe7afaf7af9f,
        0x7af8f7af807af707af617af527af427af337af247af157af057aef67aee77aed,
        0x87aec97aeba7aeac7ae9d7ae8e7ae7f7ae707ae627ae537ae457ae367ae287ae,
        0x197ae0b7adfc7adee7ade07add27adc47adb57ada77ad997ad8b7ad7d7ad6f7a,
        0xd627ad547ad467ad387ad2b7ad1d7ad0f7ad027acf47ace77acd97accc7acbf7,
        0xacb17aca47ac977ac8a7ac7d7ac707ac627ac557ac497ac3c7ac2f7ac227ac15,
        0x7ac087abfc7abef7abe27abd67abc97abbd7abb07aba47ab977ab8b7ab7f7ab7,
        0x37ab667ab5a7ab4e7ab427ab367ab2a7ab1e7ab127ab067aafa7aaef7aae37aa,
        0xd77aacb7aac07aab47aaa97aa9d7aa927aa867aa7b7aa6f7aa647aa597aa4e7a,
        0xa427aa377aa2c7aa217aa167aa0b7aa007a9f57a9ea7a9df7a9d57a9ca7a9bf7,
        0xa9b47a9aa7a99f7a9957a98a7a9807a9757a96b7a9607a9567a94c7a9427a937,
        0x7a92d7a9237a9197a90f7a9057a8fb7a8f17a8e77a8dd7a8d47a8ca7a8c07a8b,
        0x67a8ad7a8a37a8997a8907a8867a87d7a8747a86a7a8617a8587a84e7a8457a8,
        0x3c7a8337a82a7a8207a8177a80e7a8057a7fd7a7f47a7eb7a7e27a7d97a7d17a,
        0x7c87a7bf7a7b77a7ae7a7a57a79d7a7957a78c7a7847a77b7a7737a76b7a7637,
        0xa75a7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7127a70b7a7037a6fb,
        0x7a6f37a6ec7a6e47a6dc7a6d57a6cd7a6c67a6bf7a6b77a6b07a6a87a6a17a69,
        0xa7a6937a68c7a6847a67d7a6767a66f7a6687a6617a65a7a6547a64d7a6467a6,
        0x3f7a6397a6327a62b7a6257a61e7a6187a6117a60b7a6047a5fe7a5f87a5f17a,
        0x5eb7a5e57a5df7a5d97a5d27a5cc7a5c67a5c07a5ba7a5b57a5af7a5a97a5a37,
        0xa59d7a5987a5927a58c7a5877a5817a57c7a5767a5717a56b7a5667a5617a55b,
        0x7a5567a5517a54c7a5477a5417a53c7a5377a5327a52d7a5297a5247a51f7a51,
        0xa7a5157a5117a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4cb7a4c77a4c37a4bf7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a87a4a47a4a07a49d7a4997a4967a4927a48f7a48b7a4887a4847a4817,
        0xa47e7a47b7a4787a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 250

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
        checkHeight grid (reachTick 201 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P250
