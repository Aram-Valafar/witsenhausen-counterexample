import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857f4857d08579485742856d98565d855cc8552985476853b2852e18520,
        0x48511b8502984f2e84e2c84d2484c1884b08849f4848df847c8846b084597844,
        0x7f84368842518413c8402783f1583e0683cf983bed83ae5839df838dc837db83,
        0x6dd835e3834eb833f68330383214831288303e82f5782e7482d9382cb482bd88,
        0x2b0082a298295682885827b6826ea826208255982494823d2823128225482198,
        0x820df8202781f7281ebf81e0d81d5e81cb181c0581b5c81ab481a0e8196a818c,
        0x88182781788816eb8164f815b58151d81486813f08135c812c981238811a8811,
        0x1a8108d8100180f7780eee80e6680de080d5a80cd680c5380bd180b5180ad180,
        0xa53809d680959808de80864807eb80773806fc80686806108059c80529804b78,
        0x0445803d580365802f6802888021b801af80144800d98006f800067ff9e7ff36,
        0x7fed07fe6a7fe047fda07fd3c7fcd97fc777fc157fbb47fb537faf47fa957fa3,
        0x67f9d87f97b7f91f7f8c37f8687f80d7f7b37f7597f7007f6a87f6507f5f97f5,
        0xa27f54c7f4f67f4a17f44d7f3f87f3a57f3527f2ff7f2ad7f25c7f20b7f1ba7f,
        0x16a7f11a7f0cb7f07d7f02e7efe07ef937ef467eefa7eeae7ee627ee177edcc7,
        0xed827ed387ecee7eca57ec5c7ec147ebcc7eb847eb3d7eaf67eab07ea6a7ea24,
        0x7e9df7e99a7e9557e9117e8cd7e8897e8467e8037e7c17e77e7e73d7e6fb7e6b,
        0xa7e6797e6387e5f87e5b87e5787e5397e4fa7e4bb7e47d7e43f7e4017e3c37e3,
        0x867e3497e30d7e2d07e2947e2587e21d7e1e17e1a67e16c7e1317e0f77e0bd7e,
        0x0837e04a7e0117dfd87df9f7df677df2f7def77debf7de887de517de1a7dde37,
        0xddac7dd767dd407dd0a7dcd57dca07dc6b7dc367dc017dbcd7db987db647db31,
        0x7dafd7daca7da977da647da317d9ff7d9cc7d99a7d9687d9377d9057d8d47d8a,
        0x37d8727d8417d8117d7e07d7b07d7807d7507d7217d6f27d6c27d6937d6657d6,
        0x367d6077d5d97d5ab7d57d7d54f7d5227d4f47d4c77d49a7d46d7d4407d4147d,
        0x3e77d3bb7d38f7d3637d3377d30c7d2e07d2b57d28a7d25f7d2347d20a7d1df7,
        0xd1b57d18b7d1617d1377d10d7d0e47d0ba7d0917d0687d03f7d0167cfed7cfc5,
        0x7cf9c7cf747cf4c7cf247cefc7ced47cead7ce857ce5e7ce377ce107cde97cdc,
        0x27cd9b7cd757cd4f7cd287cd027ccdc7ccb67cc917cc6b7cc467cc207cbfb7cb,
        0xd67cbb17cb8c7cb687cb437cb1e7cafa7cad67cab27ca8e7ca6a7ca467ca227c,
        0x9ff7c9db7c9b87c9957c9727c94f7c92c7c9097c8e77c8c47c8a27c8807c85d7,
        0xc83b7c8197c7f87c7d67c7b47c7937c7717c7507c72f7c70e7c6ed7c6cc7c6ab,
        0x7c68a7c66a7c6497c6297c6087c5e87c5c87c5a87c5887c5687c5497c5297c50,
        0xa7c4ea7c4cb7c4ac7c48d7c46e7c44f7c4307c4117c3f37c3d47c3b67c3977c3,
        0x797c35b7c33d7c31f7c3017c2e37c2c57c2a87c28a7c26d7c24f7c2327c2157c,
        0x1f87c1db7c1be7c1a17c1847c1677c14b7c12e7c1127c0f67c0d97c0bd7c0a17,
        0xc0857c0697c04d7c0327c0167bffa7bfdf7bfc37bfa87bf8d7bf727bf567bf3b,
        0x7bf207bf067beeb7bed07beb57be9b7be807be667be4c7be317be177bdfd7bde,
        0x37bdc97bdaf7bd957bd7c7bd627bd487bd2f7bd157bcfc7bce37bcca7bcb07bc,
        0x977bc7e7bc657bc4d7bc347bc1b7bc027bbea7bbd17bbb97bba17bb887bb707b,
        0xb587bb407bb287bb107baf87bae07bac87bab17ba997ba817ba6a7ba537ba3b7,
        0xba247ba0d7b9f67b9de7b9c77b9b07b99a7b9837b96c7b9557b93f7b9287b912,
        0x7b8fb7b8e57b8ce7b8b87b8a27b88c7b8767b8607b84a7b8347b81e7b8087b7f,
        0x37b7dd7b7c77b7b27b79d7b7877b7727b75d7b7477b7327b71d7b7087b6f37b6,
        0xde7b6c97b6b47b6a07b68b7b6767b6627b64d7b6397b6247b6107b5fc7b5e87b,
        0x5d37b5bf7b5ab7b5977b5837b56f7b55c7b5487b5347b5217b50d7b4f97b4e67,
        0xb4d27b4bf7b4ac7b4987b4857b4727b45f7b44c7b4397b4267b4137b4007b3ed,
        0x7b3db7b3c87b3b57b3a37b3907b37e7b36b7b3597b3477b3347b3227b3107b2f,
        0xe7b2ec7b2da7b2c87b2b67b2a47b2927b2817b26f7b25d7b24c7b23a7b2297b2,
        0x177b2067b1f47b1e37b1d27b1c17b1af7b19e7b18d7b17c7b16b7b15a7b14a7b,
        0x1397b1287b1177b1077b0f67b0e57b0d57b0c47b0b47b0a47b0937b0837b0737,
        0xb0637b0537b0427b0327b0227b0137b0037aff37afe37afd37afc37afb47afa4,
        0x7af957af857af767af667af577af477af387af297af1a7af0b7aefb7aeec7aed,
        0xd7aece7aebf7aeb17aea27ae937ae847ae767ae677ae587ae4a7ae3b7ae2d7ae,
        0x1e7ae107ae017adf37ade57add77adc97adba7adac7ad9e7ad907ad827ad747a,
        0xd677ad597ad4b7ad3d7ad2f7ad227ad147ad077acf97acec7acde7acd17acc37,
        0xacb67aca97ac9c7ac8e7ac817ac747ac677ac5a7ac4d7ac407ac337ac277ac1a,
        0x7ac0d7ac007abf47abe77abda7abce7abc17abb57aba87ab9c7ab907ab837ab7,
        0x77ab6b7ab5f7ab537ab477ab3a7ab2e7ab227ab177ab0b7aaff7aaf37aae77aa,
        0xdb7aad07aac47aab97aaad7aaa17aa967aa8b7aa7f7aa747aa687aa5d7aa527a,
        0xa477aa3c7aa307aa257aa1a7aa0f7aa047a9f97a9ee7a9e47a9d97a9ce7a9c37,
        0xa9b97a9ae7a9a37a9997a98e7a9847a9797a96f7a9657a95a7a9507a9467a93b,
        0x7a9317a9277a91d7a9137a9097a8ff7a8f57a8eb7a8e17a8d77a8ce7a8c47a8b,
        0xa7a8b17a8a77a89d7a8947a88a7a8817a8777a86e7a8657a85b7a8527a8497a8,
        0x407a8367a82d7a8247a81b7a8127a8097a8007a7f77a7ee7a7e67a7dd7a7d47a,
        0x7cb7a7c37a7ba7a7b27a7a97a7a17a7987a7907a7877a77f7a7777a76e7a7667,
        0xa75e7a7567a74d7a7457a73d7a7357a72d7a7257a71e7a7167a70e7a7067a6fe,
        0x7a6f77a6ef7a6e77a6e07a6d87a6d17a6c97a6c27a6ba7a6b37a6ac7a6a47a69,
        0xd7a6967a68f7a6887a6807a6797a6727a66b7a6647a65d7a6577a6507a6497a6,
        0x427a63b7a6357a62e7a6287a6217a61a7a6147a60e7a6077a6017a5fa7a5f47a,
        0x5ee7a5e87a5e17a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ab7a5a67,
        0xa5a07a59a7a5947a58f7a5897a5847a57e7a5797a5737a56e7a5687a5637a55e,
        0x7a5587a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5177a5137a50e7a5097a5057a5007a4fc7a4f77a4f37a4ee7a4ea7a4e67a4,
        0xe17a4dd7a4d97a4d57a4d17a4cc7a4c87a4c47a4c07a4bc7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa47f7a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fa857e2857b28576b8570d8569b856148557a854cf8541385349852718518,
        0xf850a184faa84eac84da784c9d84b8f84a7d84968848528473b8462284509843,
        0xf2842db841c5840b083f9d83e8c83d7e83c7283b6883a618395c8385a8375b83,
        0x65f835668346f8337b8328b8319d830b282fca82ee582e0282d2382c4682b6b8,
        0x2a94829bf828ec8281d8274f82684825bc824f68243382371822b2821f58213b,
        0x8208281fcc81f1881e6581db581d0781c5b81bb081b0881a61819bc819198187,
        0x7817d7817398169d8160281568814d18143a813a68131281280811f081161810,
        0xd38104780fbc80f3280eaa80e2380d9d80d1880c9480c1280b9180b1180a9280,
        0xa14809978091b808a180827807af80737806c08064b805d680562804f08047e8,
        0x040d8039d8032d802bf80252801e5801798010e800a48003a7ffd27ff6a7ff03,
        0x7fe9c7fe377fdd27fd6e7fd0a7fca87fc467fbe47fb837fb237fac47fa657fa0,
        0x77f9aa7f94d7f8f17f8957f83a7f7e07f7867f72d7f6d47f67c7f6247f5cd7f5,
        0x777f5217f4cc7f4777f4227f3cf7f37b7f3297f2d67f2847f2337f1e27f1927f,
        0x1427f0f37f0a47f0557f0077efba7ef6d7ef207eed47ee887ee3c7edf17eda77,
        0xed5d7ed137ecca7ec817ec387ebf07eba87eb617eb1a7ead37ea8d7ea477ea01,
        0x7e9bc7e9777e9337e8ef7e8ab7e8687e8257e7e27e7a07e75d7e71c7e6da7e69,
        0x97e6597e6187e5d87e5987e5597e51a7e4db7e49c7e45e7e4207e3e27e3a57e3,
        0x687e32b7e2ee7e2b27e2767e23a7e1ff7e1c47e1897e14e7e1147e0da7e0a07e,
        0x0677e02d7dff47dfbc7df837df4b7df137dedb7dea37de6c7de357ddfe7ddc87,
        0xdd917dd5b7dd257dcf07dcba7dc857dc507dc1b7dbe77dbb27db7e7db4b7db17,
        0x7dae37dab07da7d7da4a7da187d9e57d9b37d9817d94f7d91e7d8ec7d8bb7d88,
        0xa7d8597d8297d7f87d7c87d7987d7687d7397d7097d6da7d6ab7d67c7d64d7d6,
        0x1f7d5f07d5c27d5947d5667d5387d50b7d4de7d4b17d4847d4577d42a7d3fe7d,
        0x3d17d3a57d3797d34d7d3227d2f67d2cb7d2a07d2757d24a7d21f7d1f47d1ca7,
        0xd1a07d1767d14c7d1227d0f87d0cf7d0a57d07c7d0537d02a7d0017cfd97cfb0,
        0x7cf887cf607cf387cf107cee87cec07ce997ce727ce4a7ce237cdfc7cdd57cda,
        0xf7cd887cd627cd3b7cd157ccef7ccc97cca47cc7e7cc587cc337cc0e7cbe97cb,
        0xc47cb9f7cb7a7cb557cb317cb0c7cae87cac47caa07ca7c7ca587ca347ca117c,
        0x9ed7c9ca7c9a77c9837c9607c93e7c91b7c8f87c8d57c8b37c8917c86e7c84c7,
        0xc82a7c8087c7e77c7c57c7a37c7827c7617c73f7c71e7c6fd7c6dc7c6bb7c69a,
        0x7c67a7c6597c6397c6197c5f87c5d87c5b87c5987c5787c5597c5397c5197c4f,
        0xa7c4db7c4bb7c49c7c47d7c45e7c43f7c4217c4027c3e37c3c57c3a67c3887c3,
        0x6a7c34c7c32e7c3107c2f27c2d47c2b67c2997c27b7c25e7c2417c2237c2067c,
        0x1e97c1cc7c1af7c1927c1767c1597c13d7c1207c1047c0e77c0cb7c0af7c0937,
        0xc0777c05b7c03f7c0247c0087bfed7bfd17bfb67bf9a7bf7f7bf647bf497bf2e,
        0x7bf137bef87bedd7bec37bea87be8e7be737be597be3e7be247be0a7bdf07bdd,
        0x67bdbc7bda27bd887bd6f7bd557bd3c7bd227bd097bcef7bcd67bcbd7bca47bc,
        0x8b7bc727bc597bc407bc277bc0f7bbf67bbde7bbc57bbad7bb947bb7c7bb647b,
        0xb4c7bb347bb1c7bb047baec7bad47babc7baa57ba8d7ba767ba5e7ba477ba307,
        0xba187ba017b9ea7b9d37b9bc7b9a57b98e7b9777b9617b94a7b9337b91d7b906,
        0x7b8f07b8da7b8c37b8ad7b8977b8817b86b7b8557b83f7b8297b8137b7fe7b7e,
        0x87b7d27b7bd7b7a77b7927b77c7b7677b7527b73d7b7287b7137b6fe7b6e97b6,
        0xd47b6bf7b6aa7b6957b6817b66c7b6587b6437b62f7b61a7b6067b5f27b5de7b,
        0x5c97b5b57b5a17b58d7b5797b5667b5527b53e7b52a7b5177b5037b4f07b4dc7,
        0xb4c97b4b57b4a27b48f7b47c7b4687b4557b4427b42f7b41c7b40a7b3f77b3e4,
        0x7b3d17b3bf7b3ac7b3997b3877b3757b3627b3507b33d7b32b7b3197b3077b2f,
        0x57b2e37b2d17b2bf7b2ad7b29b7b2897b2787b2667b2547b2437b2317b2207b2,
        0x0e7b1fd7b1ec7b1da7b1c97b1b87b1a77b1967b1857b1747b1637b1527b1417b,
        0x1307b1207b10f7b0fe7b0ee7b0dd7b0cd7b0bc7b0ac7b09c7b08b7b07b7b06b7,
        0xb05b7b04b7b03a7b02a7b01a7b00b7affb7afeb7afdb7afcb7afbc7afac7af9c,
        0x7af8d7af7d7af6e7af5f7af4f7af407af317af217af127af037aef47aee57aed,
        0x67aec77aeb87aea97ae9a7ae8c7ae7d7ae6e7ae607ae517ae427ae347ae257ae,
        0x177ae097adfa7adec7adde7add07adc17adb37ada57ad977ad897ad7b7ad6d7a,
        0xd607ad527ad447ad367ad297ad1b7ad0d7ad007acf27ace57acd87acca7acbd7,
        0xacb07aca27ac957ac887ac7b7ac6e7ac617ac547ac477ac3a7ac2d7ac207ac13,
        0x7ac077abfa7abed7abe17abd47abc87abbb7abaf7aba27ab967ab8a7ab7d7ab7,
        0x17ab657ab597ab4d7ab407ab347ab287ab1c7ab117ab057aaf97aaed7aae17aa,
        0xd67aaca7aabe7aab37aaa77aa9c7aa907aa857aa797aa6e7aa637aa577aa4c7a,
        0xa417aa367aa2b7aa207aa157aa0a7a9ff7a9f47a9e97a9de7a9d37a9c97a9be7,
        0xa9b37a9a97a99e7a9947a9897a97f7a9747a96a7a95f7a9557a94b7a9417a936,
        0x7a92c7a9227a9187a90e7a9047a8fa7a8f07a8e67a8dc7a8d37a8c97a8bf7a8b,
        0x57a8ac7a8a27a8997a88f7a8867a87c7a8737a8697a8607a8577a84d7a8447a8,
        0x3b7a8327a8297a8207a8177a80e7a8057a7fc7a7f37a7ea7a7e17a7d97a7d07a,
        0x7c77a7be7a7b67a7ad7a7a57a79c7a7947a78b7a7837a77b7a7727a76a7a7627,
        0xa75a7a7527a7497a7417a7397a7317a7297a7217a71a7a7127a70a7a7027a6fa,
        0x7a6f37a6eb7a6e37a6dc7a6d47a6cd7a6c57a6be7a6b77a6af7a6a87a6a17a69,
        0x97a6927a68b7a6847a67d7a6767a66f7a6687a6617a65a7a6537a64c7a6467a6,
        0x3f7a6387a6317a62b7a6247a61e7a6177a6117a60a7a6047a5fe7a5f77a5f17a,
        0x5eb7a5e57a5de7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5ae7a5a97a5a37,
        0xa59d7a5977a5927a58c7a5867a5817a57b7a5767a5707a56b7a5667a5607a55b,
        0x7a5567a5517a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51f7a51,
        0xa7a5157a5107a50c7a5077a5037a4fe7a4f97a4f57a4f17a4ec7a4e87a4e37a4,
        0xdf7a4db7a4d77a4d37a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b77a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49d7a4997a4957a4927a48e7a48b7a4887a4847a4817,
        0xa47e7a47b7a4777a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 246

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
        checkHeight grid (reachTick 201 246) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 201 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P246
