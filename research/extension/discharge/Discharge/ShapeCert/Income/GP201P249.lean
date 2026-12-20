import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863ed863b486356862d486231861728609485f9f85e9485d7685c4685b0,
        0xc859c5858758571e855c48546585306851a58504484ee584d8984c2e84ad6849,
        0x8184831846e48459c8445784318841dd840a783f7483e4883d1e83bfb83adb83,
        0x9c0838a983797836888357e8347883376832788317e8308882f9482ea582db98,
        0x2cd182bec82b0b82a2c8295182878827a3826d182601825348246a823a3822de,
        0x8221c8215c8209e81fe381f2a81e7481dc081d0e81c5e81bb081b0481a5a819b,
        0x28190c81868817c58172581686815e98154d814b48141b81385812f08125c811,
        0xca8113a810ab8101d80f9180f0580e7c80df480d6d80ce780c6280bdf80b5d80,
        0xadc80a5c809de80960808e480868807ee80775806fd80686806108059a805268,
        0x04b380441803cf8035f802ef8028180213801a68013a800ce800647fffa7ff91,
        0x7ff297fec27fe5c7fdf67fd917fd2c7fcc97fc667fc047fba27fb417fae17fa8,
        0x27fa237f9c57f9677f90b7f8ae7f8537f7f87f79d7f7437f6ea7f6927f6397f5,
        0xe27f58b7f5357f4df7f4897f4357f3e07f38d7f3397f2e77f2947f2437f1f17f,
        0x1a17f1507f1017f0b17f0627f0147efc67ef797ef2c7eedf7ee937ee477edfc7,
        0xedb17ed667ed1c7ecd37ec897ec417ebf87ebb07eb697eb217eada7ea947ea4e,
        0x7ea087e9c37e97d7e9397e8f47e8b17e86d7e82a7e7e77e7a47e7627e7207e6d,
        0xe7e69d7e65c7e61c7e5db7e59b7e55c7e51c7e4dd7e49e7e4607e4227e3e47e3,
        0xa67e3697e32c7e2f07e2b37e2777e23b7e2007e1c47e1897e14f7e1147e0da7e,
        0x0a07e0667e02d7dff47dfbb7df827df4a7df127deda7dea27de6b7de347ddfd7,
        0xddc67dd907dd597dd247dcee7dcb87dc837dc4e7dc197dbe47dbb07db7c7db48,
        0x7db147dae17daad7da7a7da477da157d9e27d9b07d97e7d94c7d91a7d8e97d8b,
        0x87d8877d8567d8257d7f57d7c47d7947d7647d7357d7057d6d67d6a77d6787d6,
        0x497d61a7d5ec7d5be7d5907d5627d5347d5067d4d97d4ac7d47f7d4527d4257d,
        0x3f97d3cc7d3a07d3747d3487d31d7d2f17d2c67d29a7d26f7d2447d21a7d1ef7,
        0xd1c57d19a7d1707d1467d11c7d0f37d0c97d0a07d0777d04d7d0257cffc7cfd3,
        0x7cfab7cf827cf5a7cf327cf0a7cee27ceba7ce937ce6c7ce447ce1d7cdf67cdc,
        0xf7cda97cd827cd5c7cd357cd0f7cce97ccc37cc9d7cc787cc527cc2d7cc077cb,
        0xe27cbbd7cb987cb737cb4f7cb2a7cb067cae17cabd7ca997ca757ca517ca2e7c,
        0xa0a7c9e77c9c37c9a07c97d7c95a7c9377c9147c8f17c8cf7c8ac7c88a7c8687,
        0xc8467c8247c8027c7e07c7be7c79d7c77b7c75a7c7387c7177c6f67c6d57c6b4,
        0x7c6947c6737c6527c6327c6127c5f17c5d17c5b17c5917c5717c5527c5327c51,
        0x27c4f37c4d47c4b47c4957c4767c4577c4387c41a7c3fb7c3dc7c3be7c39f7c3,
        0x817c3637c3457c3277c3097c2eb7c2cd7c2af7c2927c2747c2577c23a7c21c7c,
        0x1ff7c1e27c1c57c1a87c18b7c16f7c1527c1367c1197c0fd7c0e07c0c47c0a87,
        0xc08c7c0707c0547c0387c01d7c0017bfe57bfca7bfaf7bf937bf787bf5d7bf42,
        0x7bf277bf0c7bef17bed67bebc7bea17be877be6c7be527be377be1d7be037bde,
        0x97bdcf7bdb57bd9b7bd827bd687bd4e7bd357bd1b7bd027bce87bccf7bcb67bc,
        0x9d7bc847bc6b7bc527bc397bc207bc087bbef7bbd77bbbe7bba67bb8d7bb757b,
        0xb5d7bb457bb2d7bb157bafd7bae57bacd7bab67ba9e7ba867ba6f7ba577ba407,
        0xba297ba117b9fa7b9e37b9cc7b9b57b99e7b9877b9717b95a7b9437b92d7b916,
        0x7b9007b8e97b8d37b8bd7b8a67b8907b87a7b8647b84e7b8387b8227b80d7b7f,
        0x77b7e17b7cc7b7b67b7a17b78b7b7767b7617b74b7b7367b7217b70c7b6f77b6,
        0xe27b6cd7b6b87b6a47b68f7b67a7b6667b6517b63d7b6287b6147b5ff7b5eb7b,
        0x5d77b5c37b5af7b59b7b5877b5737b55f7b54b7b5387b5247b5107b4fd7b4e97,
        0xb4d67b4c27b4af7b49c7b4887b4757b4627b44f7b43c7b4297b4167b4037b3f0,
        0x7b3de7b3cb7b3b87b3a67b3937b3817b36e7b35c7b34a7b3377b3257b3137b30,
        0x17b2ef7b2dd7b2cb7b2b97b2a77b2957b2837b2727b2607b24e7b23d7b22b7b2,
        0x1a7b2087b1f77b1e67b1d47b1c37b1b27b1a17b1907b17f7b16e7b15d7b14c7b,
        0x13b7b12a7b11a7b1097b0f87b0e87b0d77b0c77b0b67b0a67b0967b0857b0757,
        0xb0657b0557b0457b0357b0257b0157b0057aff57afe57afd57afc67afb67afa6,
        0x7af977af877af787af687af597af4a7af3a7af2b7af1c7af0d7aefd7aeee7aed,
        0xf7aed07aec17aeb27aea47ae957ae867ae777ae697ae5a7ae4b7ae3d7ae2e7ae,
        0x207ae127ae037adf57ade77add87adca7adbc7adae7ada07ad927ad847ad767a,
        0xd687ad5a7ad4d7ad3f7ad317ad237ad167ad087acfb7aced7ace07acd27acc57,
        0xacb87acaa7ac9d7ac907ac837ac767ac697ac5c7ac4f7ac427ac357ac287ac1b,
        0x7ac0e7ac027abf57abe87abdc7abcf7abc37abb67abaa7ab9d7ab917ab857ab7,
        0x87ab6c7ab607ab547ab487ab3c7ab307ab247ab187ab0c7ab007aaf47aae87aa,
        0xdd7aad17aac57aaba7aaae7aaa37aa977aa8c7aa807aa757aa697aa5e7aa537a,
        0xa487aa3d7aa317aa267aa1b7aa107aa057a9fa7a9ef7a9e57a9da7a9cf7a9c47,
        0xa9ba7a9af7a9a47a99a7a98f7a9857a97a7a9707a9657a95b7a9517a9477a93c,
        0x7a9327a9287a91e7a9147a90a7a9007a8f67a8ec7a8e27a8d87a8ce7a8c57a8b,
        0xb7a8b17a8a87a89e7a8957a88b7a8827a8787a86f7a8657a85c7a8537a8497a8,
        0x407a8377a82e7a8257a81c7a8137a80a7a8017a7f87a7ef7a7e67a7dd7a7d57a,
        0x7cc7a7c37a7bb7a7b27a7aa7a7a17a7997a7907a7887a77f7a7777a76f7a7677,
        0xa75e7a7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70e7a7077a6ff,
        0x7a6f77a6ef7a6e87a6e07a6d97a6d17a6ca7a6c27a6bb7a6b37a6ac7a6a57a69,
        0xd7a6967a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6507a6497a6,
        0x437a63c7a6357a62f7a6287a6217a61b7a6147a60e7a6077a6017a5fb7a5f47a,
        0x5ee7a5e87a5e27a5dc7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b27a5ac7a5a67,
        0xa5a07a59a7a5957a58f7a5897a5847a57e7a5797a5737a56e7a5697a5637a55e,
        0x7a5597a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5187a5137a50e7a50a7a5057a5007a4fc7a4f77a4f37a4ee7a4ea7a4e67a4,
        0xe17a4dd7a4d97a4d57a4d17a4cd7a4c97a4c47a4c07a4bd7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa4807a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4377a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863f6863d0863848631486282861d1861028601885f1885e0385cdc85ba785a6,
        0x68591b857c88566f85512853b385253850f284f9284e3584cd984b8084a29848,
        0xd7847898463e844f8843b684278841408400c83edd83db283c8b83b6983a4c83,
        0x9338381f8370e83602834fa833f6832f6831fa831028300d82f1c82e2e82d448,
        0x2c5e82b7b82a9a829be828e48280d82739826688259a824cf82406823408227c,
        0x821bb820fc8204081f8681ecf81e1981d6681cb581c0681b5981aae81a068195,
        0xf818b98181681775816d5816378159b8150081467813d08133a812a681213811,
        0x82810f28106380fd680f4b80ec080e3780db080d2980ca480c2080b9e80b1c80,
        0xa9c80a1d8099f80922808a68082b807b180739806c18064a805d580560804ec8,
        0x047a804088039780327802b880249801dc8017080104800998002f7ffc67ff5d,
        0x7fef67fe8f7fe287fdc37fd5e7fcfa7fc977fc357fbd37fb727fb117fab27fa5,
        0x27f9f47f9967f9397f8dc7f8807f8257f7ca7f7707f7177f6be7f6657f60e7f5,
        0xb67f5607f50a7f4b47f45f7f40a7f3b67f3637f3107f2bd7f26b7f21a7f1c97f,
        0x1787f1287f0d97f08a7f03b7efed7ef9f7ef527ef057eeb97ee6d7ee217edd67,
        0xed8c7ed417ecf77ecae7ec657ec1c7ebd47eb8c7eb457eafe7eab77ea717ea2b,
        0x7e9e57e9a07e95b7e9177e8d27e88f7e84b7e8087e7c57e7837e7417e6ff7e6b,
        0xe7e67d7e63c7e5fb7e5bb7e57b7e53c7e4fd7e4be7e47f7e4417e4037e3c57e3,
        0x887e34b7e30e7e2d17e2957e2597e21d7e1e27e1a77e16c7e1317e0f77e0bd7e,
        0x0837e04a7e0107dfd77df9f7df667df2e7def67debe7de877de4f7de187dde17,
        0xddab7dd757dd3e7dd097dcd37dc9e7dc687dc337dbff7dbca7db967db627db2e,
        0x7dafa7dac77da947da617da2e7d9fb7d9c97d9977d9657d9337d9027d8d07d89,
        0xf7d86e7d83d7d80d7d7dc7d7ac7d77c7d74c7d71d7d6ed7d6be7d68f7d6607d6,
        0x327d6037d5d57d5a77d5797d54b7d51d7d4f07d4c27d4957d4687d43c7d40f7d,
        0x3e27d3b67d38a7d35e7d3327d3077d2db7d2b07d2857d25a7d22f7d2047d1da7,
        0xd1af7d1857d15b7d1317d1087d0de7d0b47d08b7d0627d0397d0107cfe77cfbf,
        0x7cf967cf6e7cf467cf1e7cef67cece7cea77ce7f7ce587ce317ce0a7cde37cdb,
        0xc7cd957cd6f7cd487cd227ccfc7ccd67ccb07cc8a7cc657cc3f7cc1a7cbf57cb,
        0xd07cbab7cb867cb617cb3c7cb187caf47cacf7caab7ca877ca637ca407ca1c7c,
        0x9f87c9d57c9b27c98e7c96b7c9487c9257c9037c8e07c8be7c89b7c8797c8577,
        0xc8357c8137c7f17c7cf7c7ad7c78c7c76a7c7497c7287c7077c6e67c6c57c6a4,
        0x7c6837c6637c6427c6227c6027c5e17c5c17c5a17c5817c5627c5427c5227c50,
        0x37c4e37c4c47c4a57c4867c4677c4487c4297c40a7c3ec7c3cd7c3af7c3907c3,
        0x727c3547c3367c3187c2fa7c2dc7c2be7c2a17c2837c2667c2487c22b7c20e7c,
        0x1f17c1d47c1b77c19a7c17d7c1607c1447c1277c10b7c0ef7c0d27c0b67c09a7,
        0xc07e7c0627c0467c02b7c00f7bff37bfd87bfbc7bfa17bf867bf6b7bf4f7bf34,
        0x7bf197beff7bee47bec97beae7be947be797be5f7be457be2a7be107bdf67bdd,
        0xc7bdc27bda87bd8e7bd757bd5b7bd417bd287bd0e7bcf57bcdc7bcc37bca97bc,
        0x907bc777bc5f7bc467bc2d7bc147bbfc7bbe37bbca7bbb27bb9a7bb817bb697b,
        0xb517bb397bb217bb097baf17bad97bac17baaa7ba927ba7b7ba637ba4c7ba347,
        0xba1d7ba067b9ef7b9d87b9c17b9aa7b9937b97c7b9657b94f7b9387b9217b90b,
        0x7b8f47b8de7b8c87b8b17b89b7b8857b86f7b8597b8437b82d7b8177b8027b7e,
        0xc7b7d67b7c17b7ab7b7967b7807b76b7b7567b7417b72c7b7167b7017b6ec7b6,
        0xd87b6c37b6ae7b6997b6847b6707b65b7b6477b6327b61e7b60a7b5f57b5e17b,
        0x5cd7b5b97b5a57b5917b57d7b5697b5557b5417b52e7b51a7b5067b4f37b4df7,
        0xb4cc7b4b97b4a57b4927b47f7b46c7b4597b4467b4337b4207b40d7b3fa7b3e7,
        0x7b3d47b3c27b3af7b39c7b38a7b3777b3657b3537b3407b32e7b31c7b30a7b2f,
        0x87b2e67b2d47b2c27b2b07b29e7b28c7b27a7b2697b2577b2457b2347b2227b2,
        0x117b2007b1ee7b1dd7b1cc7b1bb7b1a97b1987b1877b1767b1657b1547b1447b,
        0x1337b1227b1117b1017b0f07b0e07b0cf7b0bf7b0ae7b09e7b08e7b07d7b06d7,
        0xb05d7b04d7b03d7b02d7b01d7b00d7affd7afed7afdd7afcd7afbe7afae7af9f,
        0x7af8f7af7f7af707af617af517af427af337af237af147af057aef67aee77aed,
        0x87aec97aeba7aeab7ae9c7ae8d7ae7f7ae707ae617ae537ae447ae367ae277ae,
        0x197ae0a7adfc7adee7ade07add17adc37adb57ada77ad997ad8b7ad7d7ad6f7a,
        0xd617ad537ad467ad387ad2a7ad1d7ad0f7ad017acf47ace67acd97accc7acbe7,
        0xacb17aca47ac977ac897ac7c7ac6f7ac627ac557ac487ac3b7ac2e7ac227ac15,
        0x7ac087abfb7abef7abe27abd57abc97abbc7abb07aba47ab977ab8b7ab7f7ab7,
        0x27ab667ab5a7ab4e7ab427ab367ab2a7ab1e7ab127ab067aafa7aaee7aae27aa,
        0xd77aacb7aabf7aab47aaa87aa9d7aa917aa867aa7a7aa6f7aa647aa597aa4d7a,
        0xa427aa377aa2c7aa217aa167aa0b7aa007a9f57a9ea7a9df7a9d47a9ca7a9bf7,
        0xa9b47a9aa7a99f7a9947a98a7a97f7a9757a96b7a9607a9567a94c7a9417a937,
        0x7a92d7a9237a9197a90f7a9057a8fb7a8f17a8e77a8dd7a8d37a8ca7a8c07a8b,
        0x67a8ad7a8a37a8997a8907a8867a87d7a8737a86a7a8617a8577a84e7a8457a8,
        0x3c7a8337a8297a8207a8177a80e7a8057a7fc7a7f47a7eb7a7e27a7d97a7d07a,
        0x7c87a7bf7a7b67a7ae7a7a57a79d7a7947a78c7a7847a77b7a7737a76b7a7627,
        0xa75a7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7127a70a7a7037a6fb,
        0x7a6f37a6ec7a6e47a6dc7a6d57a6cd7a6c67a6be7a6b77a6b07a6a87a6a17a69,
        0xa7a6937a68b7a6847a67d7a6767a66f7a6687a6617a65a7a6547a64d7a6467a6,
        0x3f7a6387a6327a62b7a6257a61e7a6187a6117a60b7a6047a5fe7a5f87a5f17a,
        0x5eb7a5e57a5df7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b57a5af7a5a97a5a37,
        0xa59d7a5987a5927a58c7a5877a5817a57c7a5767a5717a56b7a5667a5617a55b,
        0x7a5567a5517a54c7a5467a5417a53c7a5377a5327a52d7a5287a5247a51f7a51,
        0xa7a5157a5117a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4cb7a4c67a4c27a4bf7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a87a4a47a4a07a49d7a4997a4967a4927a48f7a48b7a4887a4847a4817,
        0xa47e7a47b7a4787a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 249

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
        checkHeight grid (reachTick 201 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P249
