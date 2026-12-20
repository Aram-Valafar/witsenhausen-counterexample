import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fa843ea843ce843a78437584339842f3842a38424a841e78417c8410,
        0x98408e8400b83f8283ef283e5d83dc283d2383c7e83bd683b2a83a7b839c8839,
        0x138385c837a2836e78362b8356d834af833f08333083271831b0830f08303182,
        0xf7182eb282df382d3582c7882bbc82b0182a468298c828d48281d82767826b18,
        0x25fe8254b8249a823ea8233b8228e821e2821378208e81fe681f3f81e9a81df6,
        0x81d5381cb281c1281b7381ad681a3a8199f819068186e817d781742816ad8161,
        0xa81588814f881468813da8134d812c181237811ad811258109d8101780f9280f,
        0x0e80e8b80e0980d8880d0980c8a80c0c80b8f80b1380a9980a1f809a68092e80,
        0x8b680840807cb80757806e380670805fe8058e8051d804ae8043f803d2803658,
        0x02f98028d80223801b980150800e780080800197ffb37ff4d7fee87fe847fe21,
        0x7fdbe7fd5c7fcfb7fc9a7fc3a7fbda7fb7b7fb1d7fabf7fa627fa067f9aa7f94,
        0xf7f8f47f89a7f8407f7e77f78f7f7377f6df7f6887f6327f5dc7f5877f5327f4,
        0xde7f48a7f4377f3e47f3927f3407f2ee7f29e7f24d7f1fd7f1ae7f15f7f1107f,
        0x0c27f0747f0277efda7ef8e7ef427eef67eeab7ee607ee167edcc7ed827ed397,
        0xecf07eca87ec607ec187ebd17eb8a7eb437eafd7eab77ea727ea2d7e9e87e9a4,
        0x7e9607e91c7e8d97e8967e8537e8107e7ce7e78d7e74b7e70a7e6c97e6897e64,
        0x97e6097e5ca7e58a7e54b7e50d7e4ce7e4907e4537e4157e3d87e39b7e35f7e3,
        0x227e2e67e2aa7e26f7e2347e1f97e1be7e1847e1497e10f7e0d67e09c7e0637e,
        0x02a7dff27dfb97df817df497df127deda7dea37de6c7de357ddff7ddc97dd937,
        0xdd5d7dd277dcf27dcbd7dc887dc537dc1f7dbea7dbb67db837db4f7db1c7dae8,
        0x7dab57da837da507da1e7d9ec7d9ba7d9887d9567d9257d8f47d8c37d8927d86,
        0x27d8317d8017d7d17d7a17d7717d7427d7137d6e47d6b57d6867d6577d6297d5,
        0xfb7d5cd7d59f7d5717d5447d5167d4e97d4bc7d48f7d4637d4367d40a7d3de7d,
        0x3b27d3867d35a7d32f7d3037d2d87d2ad7d2827d2577d22d7d2027d1d87d1ae7,
        0xd1847d15a7d1307d1077d0dd7d0b47d08b7d0627d0397d0117cfe87cfc07cf98,
        0x7cf6f7cf487cf207cef87ced07cea97ce827ce5b7ce347ce0d7cde67cdbf7cd9,
        0x97cd737cd4c7cd267cd007ccda7ccb57cc8f7cc6a7cc447cc1f7cbfa7cbd57cb,
        0xb07cb8b7cb677cb427cb1e7cafa7cad67cab27ca8e7ca6a7ca467ca237c9ff7c,
        0x9dc7c9b97c9967c9737c9507c92d7c90b7c8e87c8c67c8a37c8817c85f7c83d7,
        0xc81b7c7fa7c7d87c7b67c7957c7747c7527c7317c7107c6ef7c6ce7c6ae7c68d,
        0x7c66d7c64c7c62c7c60c7c5ec7c5cc7c5ac7c58c7c56c7c54c7c52d7c50e7c4e,
        0xe7c4cf7c4b07c4917c4727c4537c4347c4167c3f77c3d97c3ba7c39c7c37e7c3,
        0x607c3417c3247c3067c2e87c2ca7c2ad7c28f7c2727c2557c2377c21a7c1fd7c,
        0x1e07c1c37c1a67c18a7c16d7c1517c1347c1187c0fb7c0df7c0c37c0a77c08b7,
        0xc06f7c0547c0387c01c7c0017bfe57bfca7bfae7bf937bf787bf5d7bf427bf27,
        0x7bf0c7bef27bed77bebc7bea27be877be6d7be537be387be1e7be047bdea7bdd,
        0x07bdb67bd9d7bd837bd697bd507bd367bd1d7bd047bcea7bcd17bcb87bc9f7bc,
        0x867bc6d7bc547bc3b7bc237bc0a7bbf27bbd97bbc17bba87bb907bb787bb607b,
        0xb487bb307bb187bb007bae87bad07bab97baa17ba8a7ba727ba5b7ba437ba2c7,
        0xba157b9fe7b9e77b9d07b9b97b9a27b98b7b9747b95e7b9477b9317b91a7b904,
        0x7b8ed7b8d77b8c17b8ab7b8947b87e7b8687b8527b83d7b8277b8117b7fb7b7e,
        0x67b7d07b7bb7b7a57b7907b77a7b7657b7507b73b7b7267b7117b6fc7b6e77b6,
        0xd27b6bd7b6a97b6947b67f7b66b7b6567b6427b62d7b6197b6057b5f17b5dc7b,
        0x5c87b5b47b5a07b58c7b5787b5657b5517b53d7b5297b5167b5027b4ef7b4db7,
        0xb4c87b4b57b4a17b48e7b47b7b4687b4557b4427b42f7b41c7b4097b3f67b3e4,
        0x7b3d17b3be7b3ac7b3997b3877b3747b3627b3507b33d7b32b7b3197b3077b2f,
        0x57b2e37b2d17b2bf7b2ad7b29b7b28a7b2787b2667b2557b2437b2327b2207b2,
        0x0f7b1fd7b1ec7b1db7b1ca7b1b97b1a77b1967b1857b1747b1647b1537b1427b,
        0x1317b1207b1107b0ff7b0ef7b0de7b0ce7b0bd7b0ad7b09c7b08c7b07c7b06c7,
        0xb05c7b04c7b03b7b02b7b01c7b00c7affc7afec7afdc7afcd7afbd7afad7af9e,
        0x7af8e7af7f7af6f7af607af507af417af327af237af147af047aef57aee67aed,
        0x77aec87aeba7aeab7ae9c7ae8d7ae7e7ae707ae617ae537ae447ae357ae277ae,
        0x197ae0a7adfc7adee7addf7add17adc37adb57ada77ad997ad8b7ad7d7ad6f7a,
        0xd617ad547ad467ad387ad2b7ad1d7ad0f7ad027acf47ace77acd97accc7acbf7,
        0xacb17aca47ac977ac8a7ac7d7ac707ac637ac567ac497ac3c7ac2f7ac227ac15,
        0x7ac097abfc7abef7abe37abd67abca7abbd7abb17aba47ab987ab8c7ab7f7ab7,
        0x37ab677ab5b7ab4f7ab437ab377ab2b7ab1f7ab137ab077aafb7aaef7aae47aa,
        0xd87aacc7aac17aab57aaa97aa9e7aa937aa877aa7c7aa707aa657aa5a7aa4f7a,
        0xa437aa387aa2d7aa227aa177aa0c7aa017a9f67a9eb7a9e17a9d67a9cb7a9c07,
        0xa9b67a9ab7a9a07a9967a98b7a9817a9777a96c7a9627a9587a94d7a9437a939,
        0x7a92f7a9257a91a7a9107a9067a8fc7a8f37a8e97a8df7a8d57a8cb7a8c27a8b,
        0x87a8ae7a8a57a89b7a8927a8887a87f7a8757a86c7a8627a8597a8507a8477a8,
        0x3d7a8347a82b7a8227a8197a8107a8077a7fe7a7f57a7ed7a7e47a7db7a7d27a,
        0x7ca7a7c17a7b87a7b07a7a77a79f7a7967a78e7a7857a77d7a7757a76d7a7647,
        0xa75c7a7547a74c7a7447a73c7a7347a72c7a7247a71c7a7147a70c7a7057a6fd,
        0x7a6f57a6ed7a6e67a6de7a6d77a6cf7a6c87a6c07a6b97a6b27a6aa7a6a37a69,
        0xc7a6957a68d7a6867a67f7a6787a6717a66a7a6637a65c7a6557a64f7a6487a6,
        0x417a63a7a6347a62d7a6277a6207a6197a6137a60d7a6067a6007a5f97a5f37a,
        0x5ed7a5e77a5e17a5da7a5d47a5ce7a5c87a5c27a5bc7a5b67a5b07a5ab7a5a57,
        0xa59f7a5997a5947a58e7a5887a5837a57d7a5787a5727a56d7a5687a5627a55d,
        0x7a5587a5537a54d7a5487a5437a53e7a5397a5347a52f7a52a7a5257a5217a51,
        0xc7a5177a5127a50e7a5097a5047a5007a4fb7a4f77a4f27a4ee7a4ea7a4e57a4,
        0xe17a4dd7a4d87a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b17a,
        0x4ad7a4a97a4a57a4a27a49e7a49a7a4977a4937a4907a48d7a4897a4867a4827,
        0xa47f7a47c7a4797a4767a4737a4707a46c7a46a7a4677a4647a4617a45e7a45b,
        0x7a4587a4567a4537a4507a44e7a44b7a4497a4467a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fd843f2843dc843ba8438e8435784316842cb8427684218841b184142840c,
        0xb8404c83fc683f3a83ea783e0f83d7283cd083c2983b7f83ad283a218396d838,
        0xb7837fe8374483688835cb8350d8344f8338f832d083210831508309082fd082,
        0xf1182e5282d9482cd682c1a82b5e82aa3829e98293082878827c18270b826578,
        0x25a4824f28244182392822e4822378218c820e28203981f9281eec81e4781da4,
        0x81d0281c6181bc281b2481a87819ec81952818b9818228178c816f781663815d,
        0x181540814b08142181393813078127c811f281169810e18105a80fd480f5080e,
        0xcc80e4a80dc980d4880cc980c4b80bcd80b5180ad680a5b809e280969808f280,
        0x87b80805807908071c806a980637805c680555804e580477804088039b8032f8,
        0x02c380258801ee801848011c800b38004c7ffe67ff807ff1b7feb67fe527fdef,
        0x7fd8d7fd2b7fcca7fc6a7fc0a7fbab7fb4c7faee7fa917fa347f9d87f97c7f92,
        0x17f8c77f86d7f8137f7bb7f7627f70b7f6b47f65d7f6077f5b17f55c7f5087f4,
        0xb47f4607f40d7f3bb7f3697f3177f2c67f2757f2257f1d57f1867f1377f0e97f,
        0x09b7f04d7f0007efb47ef677ef1c7eed07ee857ee3b7edf17eda77ed5d7ed147,
        0xeccc7ec847ec3c7ebf47ebad7eb677eb207eada7ea957ea4f7ea0a7e9c67e982,
        0x7e93e7e8fa7e8b77e8747e8327e7ef7e7ae7e76c7e72b7e6ea7e6a97e6697e62,
        0x97e5e97e5aa7e56b7e52c7e4ee7e4af7e4717e4347e3f77e3ba7e37d7e3407e3,
        0x047e2c87e28d7e2517e2167e1db7e1a17e1667e12c7e0f37e0b97e0807e0477e,
        0x00e7dfd57df9d7df657df2d7def67debf7de877de517de1a7dde47ddad7dd787,
        0xdd427dd0c7dcd77dca27dc6d7dc397dc057dbd07db9c7db697db357db027dacf,
        0x7da9c7da697da377da057d9d37d9a17d96f7d93e7d90c7d8db7d8aa7d87a7d84,
        0x97d8197d7e97d7b97d7897d75a7d72a7d6fb7d6cc7d69d7d66f7d6407d6127d5,
        0xe47d5b67d5887d55a7d52d7d5007d4d37d4a67d4797d44c7d4207d3f47d3c87d,
        0x39c7d3707d3447d3197d2ee7d2c37d2987d26d7d2427d2187d1ed7d1c37d1997,
        0xd16f7d1457d11c7d0f27d0c97d0a07d0777d04e7d0257cffc7cfd47cfac7cf83,
        0x7cf5b7cf347cf0c7cee47cebd7ce957ce6e7ce477ce207cdf97cdd37cdac7cd8,
        0x67cd5f7cd397cd137cced7ccc87cca27cc7c7cc577cc327cc0d7cbe77cbc37cb,
        0x9e7cb797cb557cb307cb0c7cae87cac47caa07ca7c7ca587ca357ca117c9ee7c,
        0x9ca7c9a77c9847c9617c93f7c91c7c8f97c8d77c8b57c8927c8707c84e7c82c7,
        0xc80a7c7e97c7c77c7a67c7847c7637c7427c7217c7007c6df7c6be7c69d7c67d,
        0x7c65c7c63c7c61c7c5fc7c5dc7c5bc7c59c7c57c7c55c7c53d7c51d7c4fe7c4d,
        0xf7c4bf7c4a07c4817c4627c4447c4257c4067c3e87c3c97c3ab7c38d7c36f7c3,
        0x507c3337c3157c2f77c2d97c2bb7c29e7c2817c2637c2467c2297c20c7c1ef7c,
        0x1d27c1b57c1987c17b7c15f7c1427c1267c10a7c0ed7c0d17c0b57c0997c07d7,
        0xc0617c0467c02a7c00e7bff37bfd77bfbc7bfa17bf867bf6b7bf4f7bf357bf1a,
        0x7beff7bee47beca7beaf7be947be7a7be607be457be2b7be117bdf77bddd7bdc,
        0x37bda97bd907bd767bd5c7bd437bd2a7bd107bcf77bcde7bcc47bcab7bc927bc,
        0x797bc617bc487bc2f7bc167bbfe7bbe57bbcd7bbb57bb9c7bb847bb6c7bb547b,
        0xb3c7bb247bb0c7baf47badc7bac57baad7ba957ba7e7ba667ba4f7ba387ba217,
        0xba097b9f27b9db7b9c47b9ad7b9967b9807b9697b9527b93c7b9257b90f7b8f8,
        0x7b8e27b8cc7b8b67b89f7b8897b8737b85d7b8477b8327b81c7b8067b7f07b7d,
        0xb7b7c57b7b07b79a7b7857b7707b75b7b7457b7307b71b7b7067b6f17b6dc7b6,
        0xc87b6b37b69e7b68a7b6757b6607b64c7b6387b6237b60f7b5fb7b5e67b5d27b,
        0x5be7b5aa7b5967b5827b56f7b55b7b5477b5337b5207b50c7b4f97b4e57b4d27,
        0xb4be7b4ab7b4987b4857b4717b45e7b44b7b4387b4257b4137b4007b3ed7b3da,
        0x7b3c87b3b57b3a37b3907b37e7b36b7b3597b3477b3347b3227b3107b2fe7b2e,
        0xc7b2da7b2c87b2b67b2a47b2937b2817b26f7b25d7b24c7b23a7b2297b2177b2,
        0x067b1f57b1e47b1d27b1c17b1b07b19f7b18e7b17d7b16c7b15b7b14a7b1397b,
        0x1297b1187b1077b0f77b0e67b0d67b0c57b0b57b0a57b0947b0847b0747b0647,
        0xb0547b0447b0337b0247b0147b0047aff47afe47afd47afc57afb57afa57af96,
        0x7af867af777af677af587af497af3a7af2a7af1b7af0c7aefd7aeee7aedf7aed,
        0x07aec17aeb27aea37ae947ae867ae777ae687ae5a7ae4b7ae3d7ae2e7ae207ae,
        0x117ae037adf57ade77add87adca7adbc7adae7ada07ad927ad847ad767ad687a,
        0xd5b7ad4d7ad3f7ad317ad247ad167ad097acfb7acee7ace07acd37acc57acb87,
        0xacab7ac9e7ac907ac837ac767ac697ac5c7ac4f7ac427ac357ac297ac1c7ac0f,
        0x7ac027abf67abe97abdd7abd07abc37abb77abab7ab9e7ab927ab867ab797ab6,
        0xd7ab617ab557ab497ab3d7ab317ab257ab197ab0d7ab017aaf57aae97aade7aa,
        0xd27aac67aabb7aaaf7aaa47aa987aa8d7aa817aa767aa6b7aa5f7aa547aa497a,
        0xa3e7aa337aa287aa1d7aa127aa077a9fc7a9f17a9e67a9db7a9d07a9c67a9bb7,
        0xa9b07a9a67a99b7a9917a9867a97c7a9717a9677a95d7a9527a9487a93e7a934,
        0x7a92a7a9207a9157a90b7a9017a8f87a8ee7a8e47a8da7a8d07a8c67a8bd7a8b,
        0x37a8a97a8a07a8967a88d7a8837a87a7a8707a8677a85e7a8547a84b7a8427a8,
        0x397a8307a8277a81e7a8157a80c7a8037a7fa7a7f17a7e87a7df7a7d77a7ce7a,
        0x7c57a7bd7a7b47a7ab7a7a37a79a7a7927a78a7a7817a7797a7717a7687a7607,
        0xa7587a7507a7487a7407a7387a7307a7287a7207a7187a7107a7087a7017a6f9,
        0x7a6f17a6ea7a6e27a6db7a6d37a6cb7a6c47a6bd7a6b57a6ae7a6a77a69f7a69,
        0x87a6917a68a7a6837a67c7a6757a66e7a6677a6607a6597a6527a64b7a6447a6,
        0x3e7a6377a6307a62a7a6237a61d7a6167a6107a6097a6037a5fd7a5f67a5f07a,
        0x5ea7a5e47a5dd7a5d77a5d17a5cb7a5c57a5bf7a5b97a5b37a5ae7a5a87a5a27,
        0xa59c7a5977a5917a58b7a5867a5807a57b7a5757a5707a56a7a5657a5607a55a,
        0x7a5557a5507a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51e7a51,
        0x97a5157a5107a50b7a5077a5027a4fe7a4f97a4f57a4f07a4ec7a4e77a4e37a4,
        0xdf7a4db7a4d67a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b27a4af7a,
        0x4ab7a4a77a4a37a4a07a49c7a4997a4957a4927a48e7a48b7a4877a4847a4817,
        0xa47e7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45d7a45a,
        0x7a4577a4547a4527a44f7a44d7a44a7a4487a4457a4437a4407a43e7a43c7a43,
        0xa7a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 241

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
        checkHeight grid (reachTick 201 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P241
