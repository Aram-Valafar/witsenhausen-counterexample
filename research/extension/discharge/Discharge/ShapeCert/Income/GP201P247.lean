import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf285bc885b8385b2385aa985a1a85972858b8857ea8570c8561e8552,
        0x48541f8530f851f7850d984fb684e8f84d6484c3784b09849db848ad8477e846,
        0x5184527843fd842d6841b18408f83f7183e5583d3c83c2783b1483a05838fa83,
        0x7f1836ec835eb834ec833f1832fa83206831158302782f3c82e5482d7082c8e8,
        0x2bb082ad4829fb829258285282781826b3825e88251f8245982395822d382214,
        0x821578209d81fe481f2e81e7a81dc881d1881c6a81bbe81b1481a6c819c68192,
        0x18187f817de8173e816a1816058156b814d28143b813a5813118127e811ed811,
        0x5e810cf8104280fb780f2c80ea380e1c80d9580d1080c8c80c0980b8780b0780,
        0xa8780a098098c80910808958081b807a28072a806b38063d805c980555804e28,
        0x046f803fe8038e8031e802b080242801d580169800fe800948002a7ffc17ff59,
        0x7fef27fe8c7fe267fdc17fd5d7fcf97fc967fc347fbd37fb727fb127fab27fa5,
        0x37f9f57f9987f93b7f8de7f8837f8287f7cd7f7737f71a7f6c17f6697f6127f5,
        0xbb7f5647f50e7f4b97f4647f4107f3bc7f3687f3167f2c37f2727f2207f1cf7f,
        0x17f7f12f7f0e07f0917f0427eff47efa77ef5a7ef0d7eec17ee757ee297edde7,
        0xed947ed4a7ed007ecb77ec6e7ec257ebdd7eb957eb4e7eb077eac07ea7a7ea34,
        0x7e9ef7e9a97e9657e9207e8dc7e8987e8557e8127e7cf7e78d7e74b7e7097e6c,
        0x87e6877e6467e6067e5c67e5867e5467e5077e4c87e48a7e44c7e40e7e3d07e3,
        0x937e3567e3197e2dc7e2a07e2647e2287e1ed7e1b27e1777e13d7e1027e0c87e,
        0x08e7e0557e01c7dfe37dfaa7df717df397df017dec97de927de5b7de247dded7,
        0xddb67dd807dd4a7dd147dcde7dca97dc747dc3f7dc0a7dbd67dba27db6d7db3a,
        0x7db067dad37da9f7da6c7da3a7da077d9d57d9a37d9717d93f7d90d7d8dc7d8a,
        0xb7d87a7d8497d8197d7e87d7b87d7887d7587d7297d6f97d6ca7d69b7d66c7d6,
        0x3d7d60f7d5e07d5b27d5847d5567d5297d4fb7d4ce7d4a17d4747d4477d41b7d,
        0x3ee7d3c27d3967d36a7d33e7d3127d2e77d2bc7d2907d2657d23b7d2107d1e57,
        0xd1bb7d1917d1677d13d7d1137d0e97d0c07d0977d06d7d0447d01c7cff37cfca,
        0x7cfa27cf797cf517cf297cf017ceda7ceb27ce8b7ce637ce3c7ce157cdee7cdc,
        0x77cda17cd7a7cd547cd2d7cd077cce17ccbb7cc967cc707cc4a7cc257cc007cb,
        0xdb7cbb67cb917cb6c7cb477cb237caff7cada7cab67ca927ca6e7ca4a7ca277c,
        0xa037c9e07c9bc7c9997c9767c9537c9307c90e7c8eb7c8c87c8a67c8847c8617,
        0xc83f7c81d7c7fb7c7da7c7b87c7967c7757c7547c7327c7117c6f07c6cf7c6af,
        0x7c68e7c66d7c64d7c62c7c60c7c5ec7c5cc7c5ac7c58c7c56c7c54c7c52d7c50,
        0xd7c4ee7c4ce7c4af7c4907c4717c4527c4337c4147c3f67c3d77c3b97c39a7c3,
        0x7c7c35e7c3407c3227c3047c2e67c2c87c2ab7c28d7c2707c2527c2357c2187c,
        0x1fb7c1de7c1c17c1a47c1877c16a7c14e7c1317c1157c0f87c0dc7c0c07c0a47,
        0xc0887c06c7c0507c0347c0187bffd7bfe17bfc67bfab7bf8f7bf747bf597bf3e,
        0x7bf237bf087beed7bed27beb87be9d7be837be687be4e7be347be1a7bdff7bde,
        0x57bdcb7bdb17bd987bd7e7bd647bd4b7bd317bd187bcfe7bce57bccc7bcb37bc,
        0x9a7bc817bc687bc4f7bc367bc1d7bc057bbec7bbd37bbbb7bba37bb8a7bb727b,
        0xb5a7bb427bb2a7bb127bafa7bae27baca7bab37ba9b7ba837ba6c7ba547ba3d7,
        0xba267ba0f7b9f77b9e07b9c97b9b27b99b7b9857b96e7b9577b9407b92a7b913,
        0x7b8fd7b8e67b8d07b8ba7b8a47b88e7b8777b8617b84c7b8367b8207b80a7b7f,
        0x47b7df7b7c97b7b47b79e7b7897b7737b75e7b7497b7347b71f7b70a7b6f57b6,
        0xe07b6cb7b6b67b6a17b68c7b6787b6637b64f7b63a7b6267b6127b5fd7b5e97b,
        0x5d57b5c17b5ad7b5997b5857b5717b55d7b5497b5357b5227b50e7b4fb7b4e77,
        0xb4d47b4c07b4ad7b49a7b4867b4737b4607b44d7b43a7b4277b4147b4017b3ef,
        0x7b3dc7b3c97b3b67b3a47b3917b37f7b36c7b35a7b3487b3357b3237b3117b2f,
        0xf7b2ed7b2db7b2c97b2b77b2a57b2937b2827b2707b25e7b24d7b23b7b22a7b2,
        0x187b2077b1f57b1e47b1d37b1c27b1b07b19f7b18e7b17d7b16c7b15b7b14b7b,
        0x13a7b1297b1187b1087b0f77b0e67b0d67b0c57b0b57b0a57b0947b0847b0747,
        0xb0647b0537b0437b0337b0237b0137b0037aff47afe47afd47afc47afb57afa5,
        0x7af957af867af767af677af587af487af397af2a7af1b7af0b7aefc7aeed7aed,
        0xe7aecf7aec07aeb17aea27ae947ae857ae767ae687ae597ae4a7ae3c7ae2d7ae,
        0x1f7ae117ae027adf47ade67add77adc97adbb7adad7ad9f7ad917ad837ad757a,
        0xd677ad597ad4c7ad3e7ad307ad227ad157ad077acfa7acec7acdf7acd17acc47,
        0xacb77aca97ac9c7ac8f7ac827ac757ac687ac5b7ac4e7ac417ac347ac277ac1a,
        0x7ac0e7ac017abf47abe77abdb7abce7abc27abb57aba97ab9d7ab907ab847ab7,
        0x87ab6b7ab5f7ab537ab477ab3b7ab2f7ab237ab177ab0b7aaff7aaf37aae87aa,
        0xdc7aad07aac57aab97aaad7aaa27aa967aa8b7aa807aa747aa697aa5e7aa527a,
        0xa477aa3c7aa317aa267aa1b7aa107aa057a9fa7a9ef7a9e47a9d97a9ce7a9c47,
        0xa9b97a9ae7a9a47a9997a98f7a9847a97a7a96f7a9657a95b7a9507a9467a93c,
        0x7a9327a9277a91d7a9137a9097a8ff7a8f57a8eb7a8e27a8d87a8ce7a8c47a8b,
        0xb7a8b17a8a77a89e7a8947a88b7a8817a8787a86e7a8657a85c7a8527a8497a8,
        0x407a8377a82e7a8247a81b7a8127a8097a8007a7f87a7ef7a7e67a7dd7a7d47a,
        0x7cc7a7c37a7ba7a7b27a7a97a7a17a7987a7907a7877a77f7a7777a76e7a7667,
        0xa75e7a7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70e7a7067a6fe,
        0x7a6f77a6ef7a6e77a6e07a6d87a6d17a6c97a6c27a6ba7a6b37a6ac7a6a47a69,
        0xd7a6967a68f7a6887a6817a6797a6727a66b7a6657a65e7a6577a6507a6497a6,
        0x427a63c7a6357a62e7a6287a6217a61b7a6147a60e7a6077a6017a5fb7a5f47a,
        0x5ee7a5e87a5e27a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ac7a5a67,
        0xa5a07a59a7a5957a58f7a5897a5847a57e7a5797a5737a56e7a5687a5637a55e,
        0x7a5597a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5187a5137a50e7a5097a5057a5007a4fc7a4f77a4f37a4ee7a4ea7a4e67a4,
        0xe17a4dd7a4d97a4d57a4d17a4cc7a4c87a4c47a4c07a4bc7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa47f7a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4377a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bf985bdd85ba585b5285ae685a61859c685914858508577a85694855a0854a,
        0x08539685282851678504684f2184df884ccc84b9e84a708494284814846e6845,
        0xba8449084368842428411f83fff83ee183dc783cb083b9c83a8b8397e8387483,
        0x76d8366a8356a8346e833758327f8318c8309d82fb082ec782de182cfe82c1e8,
        0x2b4182a678298f828bb827e9827198264d82583824bb823f68233382273821b5,
        0x820f98204081f8981ed481e2081d7081cc181c1481b6981ac081a1881973818d,
        0x08182e8178e816ef81653815b78151e81486813f08135b812c781236811a5811,
        0x168108880ffc80f7180ee780e5f80dd880d5280cce80c4a80bc880b4780ac780,
        0xa48809ca8094e808d280858807de80766806ef80678806038058e8051b804a88,
        0x0437803c680356802e7802798020c8019f80134800c98005f7fff67ff8d7ff26,
        0x7febf7fe597fdf37fd8f7fd2b7fcc77fc657fc037fba27fb427fae27fa837fa2,
        0x47f9c67f9697f90c7f8b07f8557f7fa7f7a07f7477f6ee7f6957f63d7f5e67f5,
        0x8f7f5397f4e37f48e7f43a7f3e67f3927f33f7f2ec7f29a7f2497f1f87f1a77f,
        0x1577f1077f0b87f06a7f01b7efcd7ef807ef337eee77ee9b7ee4f7ee047edb97,
        0xed6f7ed257ecdb7ec927ec497ec017ebb97eb717eb2a7eae37ea9d7ea577ea11,
        0x7e9cc7e9877e9427e8fe7e8ba7e8777e8337e7f17e7ae7e76c7e72a7e6e97e6a,
        0x77e6667e6267e5e67e5a67e5667e5277e4e87e4a97e46b7e42d7e3ef7e3b17e3,
        0x747e3377e2fa7e2be7e2827e2467e20b7e1cf7e1957e15a7e11f7e0e57e0ab7e,
        0x0727e0387dfff7dfc67df8e7df557df1d7dee57deae7de767de3f7de087ddd27,
        0xdd9b7dd657dd2f7dcf97dcc47dc8e7dc597dc257dbf07dbbc7db877db547db20,
        0x7daec7dab97da867da537da207d9ee7d9bc7d98a7d9587d9267d8f57d8c37d89,
        0x27d8617d8317d8007d7d07d7a07d7707d7407d7117d6e17d6b27d6837d6557d6,
        0x267d5f77d5c97d59b7d56d7d5407d5127d4e57d4b77d48a7d45d7d4317d4047d,
        0x3d87d3ac7d3807d3547d3287d2fd7d2d17d2a67d27b7d2507d2257d1fb7d1d07,
        0xd1a67d17c7d1527d1287d0fe7d0d57d0ab7d0827d0597d0307d0077cfde7cfb6,
        0x7cf8e7cf657cf3d7cf157ceed7cec67ce9e7ce777ce507ce287ce017cddb7cdb,
        0x47cd8d7cd677cd407cd1a7ccf47ccce7cca87cc837cc5d7cc387cc127cbed7cb,
        0xc87cba37cb7e7cb5a7cb357cb117caec7cac87caa47ca807ca5c7ca397ca157c,
        0x9f17c9ce7c9ab7c9887c9657c9427c91f7c8fc7c8da7c8b77c8957c8727c8507,
        0xc82e7c80c7c7eb7c7c97c7a77c7867c7647c7437c7227c7017c6e07c6bf7c69e,
        0x7c67d7c65d7c63c7c61c7c5fc7c5dc7c5bc7c59c7c57c7c55c7c53c7c51d7c4f,
        0xd7c4de7c4bf7c4a07c4807c4617c4437c4247c4057c3e67c3c87c3aa7c38b7c3,
        0x6d7c34f7c3317c3137c2f57c2d77c2b97c29c7c27e7c2617c2447c2267c2097c,
        0x1ec7c1cf7c1b27c1957c1797c15c7c13f7c1237c1067c0ea7c0ce7c0b27c0967,
        0xc07a7c05e7c0427c0267c00b7bfef7bfd47bfb87bf9d7bf827bf667bf4b7bf30,
        0x7bf157befb7bee07bec57beab7be907be767be5b7be417be277be0c7bdf27bdd,
        0x87bdbe7bda57bd8b7bd717bd577bd3e7bd247bd0b7bcf27bcd87bcbf7bca67bc,
        0x8d7bc747bc5b7bc427bc2a7bc117bbf87bbe07bbc77bbaf7bb967bb7e7bb667b,
        0xb4e7bb367bb1e7bb067baee7bad67babe7baa77ba8f7ba787ba607ba497ba317,
        0xba1a7ba037b9ec7b9d57b9be7b9a77b9907b9797b9627b94c7b9357b91f7b908,
        0x7b8f27b8db7b8c57b8af7b8997b8837b86c7b8567b8417b82b7b8157b7ff7b7e,
        0x97b7d47b7be7b7a97b7937b77e7b7697b7537b73e7b7297b7147b6ff7b6ea7b6,
        0xd57b6c07b6ac7b6977b6827b66e7b6597b6457b6307b61c7b6077b5f37b5df7b,
        0x5cb7b5b77b5a37b58f7b57b7b5677b5537b53f7b52c7b5187b5047b4f17b4dd7,
        0xb4ca7b4b77b4a37b4907b47d7b46a7b4577b4447b4317b41e7b40b7b3f87b3e5,
        0x7b3d27b3c07b3ad7b39b7b3887b3767b3637b3517b33f7b32c7b31a7b3087b2f,
        0x67b2e47b2d27b2c07b2ae7b29c7b28a7b2797b2677b2557b2447b2327b2217b2,
        0x0f7b1fe7b1ed7b1db7b1ca7b1b97b1a87b1977b1867b1757b1647b1537b1427b,
        0x1317b1217b1107b0ff7b0ef7b0de7b0ce7b0bd7b0ad7b09c7b08c7b07c7b06c7,
        0xb05b7b04b7b03b7b02b7b01b7b00b7affc7afec7afdc7afcc7afbc7afad7af9d,
        0x7af8e7af7e7af6f7af5f7af507af417af317af227af137af047aef57aee67aed,
        0x77aec87aeb97aeaa7ae9b7ae8c7ae7e7ae6f7ae607ae527ae437ae357ae267ae,
        0x187ae097adfb7aded7adde7add07adc27adb47ada67ad987ad8a7ad7c7ad6e7a,
        0xd607ad527ad457ad377ad297ad1c7ad0e7ad007acf37ace67acd87accb7acbd7,
        0xacb07aca37ac967ac887ac7b7ac6e7ac617ac547ac477ac3a7ac2e7ac217ac14,
        0x7ac077abfa7abee7abe17abd57abc87abbc7abaf7aba37ab967ab8a7ab7e7ab7,
        0x27ab657ab597ab4d7ab417ab357ab297ab1d7ab117ab057aaf97aaee7aae27aa,
        0xd67aaca7aabf7aab37aaa87aa9c7aa917aa857aa7a7aa6e7aa637aa587aa4d7a,
        0xa417aa367aa2b7aa207aa157aa0a7a9ff7a9f47a9e97a9df7a9d47a9c97a9be7,
        0xa9b47a9a97a99e7a9947a9897a97f7a9747a96a7a9607a9557a94b7a9417a937,
        0x7a92d7a9227a9187a90e7a9047a8fa7a8f07a8e77a8dd7a8d37a8c97a8bf7a8b,
        0x67a8ac7a8a27a8997a88f7a8867a87c7a8737a86a7a8607a8577a84e7a8447a8,
        0x3b7a8327a8297a8207a8177a80e7a8057a7fc7a7f37a7ea7a7e27a7d97a7d07a,
        0x7c77a7bf7a7b67a7ae7a7a57a79c7a7947a78c7a7837a77b7a7737a76a7a7627,
        0xa75a7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7127a70a7a7027a6fb,
        0x7a6f37a6eb7a6e47a6dc7a6d57a6cd7a6c67a6be7a6b77a6af7a6a87a6a17a69,
        0xa7a6927a68b7a6847a67d7a6767a66f7a6687a6617a65a7a6537a64d7a6467a6,
        0x3f7a6387a6327a62b7a6247a61e7a6177a6117a60a7a6047a5fe7a5f77a5f17a,
        0x5eb7a5e57a5de7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5ae7a5a97a5a37,
        0xa59d7a5977a5927a58c7a5877a5817a57b7a5767a5717a56b7a5667a5607a55b,
        0x7a5567a5517a54c7a5467a5417a53c7a5377a5327a52d7a5287a5247a51f7a51,
        0xa7a5157a5107a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4ca7a4c67a4c27a4be7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49d7a4997a4957a4927a48f7a48b7a4887a4847a4817,
        0xa47e7a47b7a4777a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 247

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
        checkHeight grid (reachTick 201 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P247
