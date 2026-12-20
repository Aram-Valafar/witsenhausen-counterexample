import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff085fbf85f6e85efe85e7285dcc85d0b85c3585b4a85a4e859408582,
        0x885703855d48549d8536285221850de84f9984e5284d0b84bc684a818493d847,
        0xfd846bf845838444b84316841e5840b883f8e83e6883d4783c2883b0f839f983,
        0x8e6837d8836ce835c7834c4833c5832ca831d2830dd82fed82eff82e1582d2e8,
        0x2c4a82b6982a8c829b1828da82805827338266482598824ce824078234282280,
        0x821c0821038204881f8f81ed981e2481d7281cc281c1481b6881abd81a158196,
        0xf818ca8182881787816e88164a815ae815148147c813e58134f812bb81229811,
        0x98811088107a80fee80f6280ed880e4f80dc880d4280cbd80c3980bb680b3580,
        0xab580a36809b88093b808bf80845807cb80752806db80664805ef8057a805068,
        0x049480422803b180341802d280264801f68018a8011e800b3800497ffe07ff77,
        0x7ff107fea97fe437fddd7fd797fd157fcb17fc4f7fbed7fb8c7fb2b7facc7fa6,
        0xc7fa0e7f9b07f9537f8f67f89a7f83f7f7e47f78a7f7307f6d77f67f7f6277f5,
        0xd07f5797f5237f4cd7f4787f4237f3cf7f37c7f3297f2d67f2847f2337f1e27f,
        0x1917f1417f0f17f0a27f0547f0057efb87ef6a7ef1d7eed17ee857ee397edee7,
        0xeda47ed597ed0f7ecc67ec7d7ec347ebec7eba47eb5c7eb157eace7ea887ea42,
        0x7e9fc7e9b77e9727e92d7e8e97e8a57e8627e81f7e7dc7e7997e7577e7157e6d,
        0x47e6937e6527e6117e5d17e5917e5527e5137e4d47e4957e4577e4197e3db7e3,
        0x9d7e3607e3237e2e77e2aa7e26e7e2337e1f77e1bc7e1817e1467e10c7e0d27e,
        0x0987e05e7e0257dfec7dfb37df7b7df427df0a7ded27de9b7de637de2c7ddf57,
        0xddbf7dd887dd527dd1c7dce77dcb17dc7c7dc477dc127dbde7dba97db757db41,
        0x7db0e7dada7daa77da747da417da0e7d9dc7d9aa7d9787d9467d9147d8e37d8b,
        0x27d8817d8507d81f7d7ef7d7bf7d78f7d75f7d72f7d7007d6d07d6a17d6727d6,
        0x447d6157d5e77d5b87d58a7d55c7d52f7d5017d4d47d4a77d47a7d44d7d4207d,
        0x3f47d3c77d39b7d36f7d3437d3187d2ec7d2c17d2967d26b7d2407d2157d1eb7,
        0xd1c07d1967d16c7d1427d1187d0ee7d0c57d09c7d0727d0497d0207cff87cfcf,
        0x7cfa77cf7e7cf567cf2e7cf067cede7ceb77ce8f7ce687ce407ce197cdf27cdc,
        0xc7cda57cd7e7cd587cd327cd0b7cce57ccc07cc9a7cc747cc4f7cc297cc047cb,
        0xdf7cbba7cb957cb707cb4b7cb277cb027cade7caba7ca967ca727ca4e7ca2a7c,
        0xa077c9e37c9c07c99d7c97a7c9577c9347c9117c8ee7c8cc7c8a97c8877c8657,
        0xc8437c8217c7ff7c7dd7c7bb7c79a7c7787c7577c7367c7157c6f37c6d37c6b2,
        0x7c6917c6707c6507c62f7c60f7c5ef7c5cf7c5af7c58f7c56f7c54f7c5307c51,
        0x07c4f17c4d17c4b27c4937c4747c4557c4367c4177c3f97c3da7c3bb7c39d7c3,
        0x7f7c3617c3427c3247c3067c2e97c2cb7c2ad7c2907c2727c2557c2377c21a7c,
        0x1fd7c1e07c1c37c1a67c1897c16d7c1507c1337c1177c0fb7c0de7c0c27c0a67,
        0xc08a7c06e7c0527c0367c01b7bfff7bfe47bfc87bfad7bf917bf767bf5b7bf40,
        0x7bf257bf0a7beef7bed57beba7be9f7be857be6a7be507be367be1c7be017bde,
        0x77bdcd7bdb37bd9a7bd807bd667bd4d7bd337bd1a7bd007bce77bcce7bcb47bc,
        0x9b7bc827bc697bc517bc387bc1f7bc067bbee7bbd57bbbd7bba47bb8c7bb747b,
        0xb5c7bb437bb2b7bb137bafc7bae47bacc7bab47ba9d7ba857ba6d7ba567ba3f7,
        0xba277ba107b9f97b9e27b9cb7b9b47b99d7b9867b96f7b9597b9427b92b7b915,
        0x7b8fe7b8e87b8d27b8bb7b8a57b88f7b8797b8637b84d7b8377b8217b80b7b7f,
        0x67b7e07b7ca7b7b57b79f7b78a7b7757b75f7b74a7b7357b7207b70b7b6f67b6,
        0xe17b6cc7b6b77b6a27b68e7b6797b6657b6507b63c7b6277b6137b5fe7b5ea7b,
        0x5d67b5c27b5ae7b59a7b5867b5727b55e7b54a7b5377b5237b50f7b4fc7b4e87,
        0xb4d57b4c17b4ae7b49b7b4887b4747b4617b44e7b43b7b4287b4157b4027b3f0,
        0x7b3dd7b3ca7b3b77b3a57b3927b3807b36d7b35b7b3497b3367b3247b3127b30,
        0x07b2ee7b2dc7b2ca7b2b87b2a67b2947b2837b2717b25f7b24e7b23c7b22a7b2,
        0x197b2087b1f67b1e57b1d47b1c27b1b17b1a07b18f7b17e7b16d7b15c7b14b7b,
        0x13b7b12a7b1197b1087b0f87b0e77b0d77b0c67b0b67b0a57b0957b0857b0757,
        0xb0647b0547b0447b0347b0247b0147b0047aff47afe57afd57afc57afb57afa6,
        0x7af967af877af777af687af587af497af3a7af2a7af1b7af0c7aefd7aeee7aed,
        0xf7aed07aec17aeb27aea37ae947ae867ae777ae687ae5a7ae4b7ae3c7ae2e7ae,
        0x1f7ae117ae037adf47ade67add87adca7adbc7adae7ad9f7ad917ad837ad767a,
        0xd687ad5a7ad4c7ad3e7ad317ad237ad157ad087acfa7aced7acdf7acd27acc57,
        0xacb77acaa7ac9d7ac907ac827ac757ac687ac5b7ac4e7ac417ac347ac287ac1b,
        0x7ac0e7ac017abf57abe87abdb7abcf7abc27abb67aba97ab9d7ab917ab847ab7,
        0x87ab6c7ab607ab537ab477ab3b7ab2f7ab237ab177ab0b7ab007aaf47aae87aa,
        0xdc7aad17aac57aab97aaae7aaa27aa977aa8b7aa807aa747aa697aa5e7aa537a,
        0xa477aa3c7aa317aa267aa1b7aa107aa057a9fa7a9ef7a9e47a9da7a9cf7a9c47,
        0xa9b97a9af7a9a47a9997a98f7a9847a97a7a9707a9657a95b7a9517a9467a93c,
        0x7a9327a9287a91e7a9147a90a7a9007a8f67a8ec7a8e27a8d87a8ce7a8c47a8b,
        0xb7a8b17a8a77a89e7a8947a88b7a8817a8787a86e7a8657a85c7a8537a8497a8,
        0x407a8377a82e7a8257a81c7a8137a80a7a8017a7f87a7ef7a7e67a7dd7a7d57a,
        0x7cc7a7c37a7bb7a7b27a7a97a7a17a7987a7907a7887a77f7a7777a76f7a7667,
        0xa75e7a7567a74e7a7467a73e7a7367a72e7a7267a71e7a7167a70e7a7067a6ff,
        0x7a6f77a6ef7a6e87a6e07a6d87a6d17a6c97a6c27a6bb7a6b37a6ac7a6a57a69,
        0xd7a6967a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6507a6497a6,
        0x427a63c7a6357a62e7a6287a6217a61b7a6147a60e7a6077a6017a5fb7a5f47a,
        0x5ee7a5e87a5e27a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ac7a5a67,
        0xa5a07a59a7a5957a58f7a5897a5847a57e7a5797a5737a56e7a5687a5637a55e,
        0x7a5597a5537a54e7a5497a5447a53f7a53a7a5357a5307a52b7a5267a5217a51,
        0xc7a5187a5137a50e7a50a7a5057a5007a4fc7a4f77a4f37a4ee7a4ea7a4e67a4,
        0xe17a4dd7a4d97a4d57a4d17a4cd7a4c87a4c47a4c07a4bd7a4b97a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa4807a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44c7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4377a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ff885fd785f9685f3685eb885e1e85d6b85c9f85bbf85acb859c6858b28579,
        0x48566a85537853fe852c08517e8503a84ef384dac84c6784b21849dd8489b847,
        0x5c8461f844e6843af8427c8414d8402183efa83dd683cb683b9a83a828396e83,
        0x85e83752836498354483444833478324d831578306482f7582e8982da082cbb8,
        0x2bd982afa82a1e829458286f8279b826cb825fd825328246a823a4822e182220,
        0x82161820a581feb81f3381e7e81dcb81d1981c6a81bbd81b1281a69819c28191,
        0xc81879817d78173781698815fc81561814c8814308139a8130581272811e0811,
        0x50810c18103480fa780f1d80e9380e0b80d8480cff80c7b80bf780b7580af580,
        0xa75809f780979808fd80882808088078f807168069f80629805b480540804cd8,
        0x045b803e980379803098029b8022d801c080154800e98007e800147ffac7ff43,
        0x7fedc7fe767fe107fdab7fd467fce37fc807fc1e7fbbc7fb5b7fafb7fa9c7fa3,
        0xd7f9df7f9817f9247f8c87f86c7f8117f7b77f75d7f7047f6ab7f6537f5fb7f5,
        0xa47f54e7f4f87f4a37f44e7f3f97f3a67f3527f3007f2ad7f25b7f20a7f1b97f,
        0x1697f1197f0ca7f07b7f02c7efde7ef917ef447eef77eeab7ee5f7ee147edc97,
        0xed7e7ed347ecea7eca17ec587ec107ebc87eb807eb397eaf27eaab7ea657ea1f,
        0x7e9da7e9947e9507e90b7e8c77e8847e8407e7fd7e7bb7e7787e7367e6f57e6b,
        0x37e6727e6327e5f17e5b17e5727e5327e4f37e4b47e4767e4387e3fa7e3bc7e3,
        0x7f7e3427e3057e2c87e28c7e2507e2157e1d97e19e7e1647e1297e0ef7e0b57e,
        0x07b7e0427e0087dfcf7df977df5e7df267deee7deb67de7f7de487de117ddda7,
        0xdda47dd6d7dd377dd027dccc7dc977dc617dc2d7dbf87dbc37db8f7db5b7db27,
        0x7daf47dac17da8d7da5a7da287d9f57d9c37d9917d95f7d92d7d8fc7d8ca7d89,
        0x97d8687d8387d8077d7d77d7a77d7777d7477d7177d6e87d6b97d68a7d65b7d6,
        0x2c7d5fe7d5cf7d5a17d5737d5467d5187d4eb7d4bd7d4907d4637d4377d40a7d,
        0x3de7d3b17d3857d3597d32e7d3027d2d77d2ab7d2807d2557d22a7d2007d1d57,
        0xd1ab7d1817d1577d12d7d1037d0da7d0b07d0877d05e7d0357d00c7cfe37cfbb,
        0x7cf927cf6a7cf427cf1a7cef27ceca7cea37ce7b7ce547ce2d7ce067cddf7cdb,
        0x87cd927cd6b7cd457cd1f7ccf87ccd27ccad7cc877cc617cc3c7cc177cbf17cb,
        0xcc7cba77cb827cb5e7cb397cb157caf07cacc7caa87ca847ca607ca3c7ca197c,
        0x9f57c9d27c9ae7c98b7c9687c9457c9227c9007c8dd7c8bb7c8987c8767c8547,
        0xc8327c8107c7ee7c7cc7c7ab7c7897c7687c7467c7257c7047c6e37c6c27c6a1,
        0x7c6817c6607c6407c61f7c5ff7c5df7c5bf7c59f7c57f7c55f7c53f7c5207c50,
        0x07c4e17c4c27c4a27c4837c4647c4457c4277c4087c3e97c3cb7c3ac7c38e7c3,
        0x707c3517c3337c3157c2f87c2da7c2bc7c29e7c2817c2637c2467c2297c20c7c,
        0x1ee7c1d17c1b57c1987c17b7c15e7c1427c1257c1097c0ed7c0d07c0b47c0987,
        0xc07c7c0607c0447c0297c00d7bff17bfd67bfba7bf9f7bf847bf697bf4e7bf33,
        0x7bf187befd7bee27bec77bead7be927be787be5d7be437be297be0e7bdf47bdd,
        0xa7bdc07bda77bd8d7bd737bd597bd407bd267bd0d7bcf47bcda7bcc17bca87bc,
        0x8f7bc767bc5d7bc447bc2b7bc137bbfa7bbe17bbc97bbb07bb987bb807bb687b,
        0xb4f7bb377bb1f7bb077baf07bad87bac07baa87ba917ba797ba627ba4a7ba337,
        0xba1c7ba057b9ed7b9d67b9bf7b9a87b9927b97b7b9647b94d7b9377b9207b90a,
        0x7b8f37b8dd7b8c67b8b07b89a7b8847b86e7b8587b8427b82c7b8167b8017b7e,
        0xb7b7d57b7c07b7aa7b7957b77f7b76a7b7557b7407b72a7b7157b7007b6eb7b6,
        0xd67b6c27b6ad7b6987b6837b66f7b65a7b6467b6317b61d7b6097b5f47b5e07b,
        0x5cc7b5b87b5a47b5907b57c7b5687b5547b5407b52d7b5197b5067b4f27b4df7,
        0xb4cb7b4b87b4a47b4917b47e7b46b7b4587b4457b4327b41f7b40c7b3f97b3e6,
        0x7b3d37b3c17b3ae7b39c7b3897b3777b3647b3527b3407b32d7b31b7b3097b2f,
        0x77b2e57b2d37b2c17b2af7b29d7b28b7b27a7b2687b2567b2457b2337b2227b2,
        0x107b1ff7b1ee7b1dc7b1cb7b1ba7b1a97b1987b1877b1767b1657b1547b1437b,
        0x1327b1217b1117b1007b0ef7b0df7b0ce7b0be7b0ae7b09d7b08d7b07d7b06c7,
        0xb05c7b04c7b03c7b02c7b01c7b00c7affc7afec7afdd7afcd7afbd7afae7af9e,
        0x7af8e7af7f7af6f7af607af517af417af327af237af147af047aef57aee67aed,
        0x77aec87aeb97aeab7ae9c7ae8d7ae7e7ae6f7ae617ae527ae447ae357ae277ae,
        0x187ae0a7adfc7aded7addf7add17adc37adb57ada67ad987ad8a7ad7d7ad6f7a,
        0xd617ad537ad457ad377ad2a7ad1c7ad0f7ad017acf47ace67acd97accb7acbe7,
        0xacb17aca37ac967ac897ac7c7ac6f7ac627ac557ac487ac3b7ac2e7ac217ac14,
        0x7ac087abfb7abee7abe27abd57abc97abbc7abb07aba37ab977ab8a7ab7e7ab7,
        0x27ab667ab5a7ab4d7ab417ab357ab297ab1d7ab117ab067aafa7aaee7aae27aa,
        0xd67aacb7aabf7aab47aaa87aa9c7aa917aa867aa7a7aa6f7aa647aa587aa4d7a,
        0xa427aa377aa2c7aa207aa157aa0a7aa007a9f57a9ea7a9df7a9d47a9c97a9bf7,
        0xa9b47a9a97a99f7a9947a98a7a97f7a9757a96a7a9607a9567a94b7a9417a937,
        0x7a92d7a9237a9197a90f7a9057a8fb7a8f17a8e77a8dd7a8d37a8c97a8c07a8b,
        0x67a8ac7a8a37a8997a8907a8867a87d7a8737a86a7a8607a8577a84e7a8457a8,
        0x3b7a8327a8297a8207a8177a80e7a8057a7fc7a7f37a7eb7a7e27a7d97a7d07a,
        0x7c87a7bf7a7b67a7ae7a7a57a79d7a7947a78c7a7837a77b7a7737a76a7a7627,
        0xa75a7a7527a74a7a7427a73a7a7327a72a7a7227a71a7a7127a70a7a7037a6fb,
        0x7a6f37a6eb7a6e47a6dc7a6d57a6cd7a6c67a6be7a6b77a6b07a6a87a6a17a69,
        0xa7a6937a68b7a6847a67d7a6767a66f7a6687a6617a65a7a6537a64d7a6467a6,
        0x3f7a6387a6327a62b7a6257a61e7a6177a6117a60b7a6047a5fe7a5f77a5f17a,
        0x5eb7a5e57a5df7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5af7a5a97a5a37,
        0xa59d7a5977a5927a58c7a5877a5817a57c7a5767a5717a56b7a5667a5607a55b,
        0x7a5567a5517a54c7a5467a5417a53c7a5377a5327a52d7a5287a5247a51f7a51,
        0xa7a5157a5117a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4ca7a4c67a4c27a4be7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a87a4a47a4a07a49d7a4997a4957a4927a48f7a48b7a4887a4847a4817,
        0xa47e7a47b7a4787a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4157a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 248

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
        checkHeight grid (reachTick 201 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P248
