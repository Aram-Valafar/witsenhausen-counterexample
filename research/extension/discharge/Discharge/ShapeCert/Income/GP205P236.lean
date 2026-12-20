import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffe82ffa82ff282fe782fd982fc882fb482f9d82f8382f6682f4782f2,
        0x482eff82ed782eac82e7f82e4f82e1d82de882db182d7782d3c82cfe82cbe82c,
        0x7c82c3882bf282baa82b6182b1582ac982a7a82a2a829d98298782933828de82,
        0x88782830827d78277d82723826c88266b8260e825b182552824f382493824338,
        0x23d28237182310822ae8224b821e88218582122820bf8205b81ff881f9481f30,
        0x81ecc81e6881e0481da081d3b81cd781c7481c1081bac81b4881ae581a8181a1,
        0xe819bb81958818f68189381831817cf8176e8170c816ab8164b815ea8158a815,
        0x2a814ca8146b8140c813ad8134f812f18129381236811d98117c81120810c481,
        0x0698100e80fb380f5880efe80ea580e4b80df280d9a80d4280cea80c9280c3b8,
        0x0be580b8e80b3980ae380a8e80a39809e5809918093d808ea8089780844807f2,
        0x807a18074f806fe806ae8065d8060d805be8056f80520804d18048380435803e,
        0x88039b8034e80302802b68026a8021f801d48018a8013f800f5800ac80063800,
        0x1a7ffd17ff897ff417fef97feb27fe6b7fe247fdde7fd987fd527fd0d7fcc87f,
        0xc837fc3f7fbfb7fbb77fb737fb307faed7faaa7fa687fa267f9e47f9a37f9627,
        0xf9217f8e07f8a07f8607f8207f7e07f7a17f7627f7247f6e57f6a77f6697f62c,
        0x7f5ee7f5b17f5747f5387f4fb7f4bf7f4847f4487f40d7f3d27f3977f35c7f32,
        0x27f2e87f2ae7f2757f23b7f2027f1c97f1917f1587f1207f0e87f0b07f0797f0,
        0x417f00a7efd47ef9d7ef677ef307eefa7eec57ee8f7ee5a7ee257edf07edbb7e,
        0xd877ed527ed1e7ecea7ecb77ec837ec507ec1d7ebea7ebb77eb857eb527eb207,
        0xeaee7eabd7ea8b7ea5a7ea297e9f87e9c77e9967e9667e9367e9067e8d67e8a6,
        0x7e8767e8477e8187e7e97e7ba7e78b7e75d7e72f7e7007e6d27e6a57e6777e64,
        0xa7e61c7e5ef7e5c27e5957e5697e53c7e5107e4e47e4b87e48c7e4607e4347e4,
        0x097e3de7e3b37e3887e35d7e3327e3087e2dd7e2b37e2897e25f7e2357e20c7e,
        0x1e27e1b97e1907e1677e13e7e1157e0ec7e0c47e09b7e0737e04b7e0237dffb7,
        0xdfd37dfac7df857df5d7df367df0f7dee87dec17de9b7de747de4e7de287de01,
        0x7dddb7ddb57dd907dd6a7dd457dd1f7dcfa7dcd57dcb07dc8b7dc667dc417dc1,
        0xd7dbf87dbd47dbb07db8c7db687db447db207dafc7dad97dab67da927da6f7da,
        0x4c7da297da067d9e37d9c17d99e7d97c7d95a7d9377d9157d8f37d8d17d8b07d,
        0x88e7d86c7d84b7d82a7d8087d7e77d7c67d7a57d7847d7647d7437d7227d7027,
        0xd6e27d6c17d6a17d6817d6617d6417d6217d6027d5e27d5c37d5a37d5847d565,
        0x7d5467d5277d5087d4e97d4ca7d4ac7d48d7d46f7d4507d4327d4147d3f67d3d,
        0x87d3ba7d39c7d37e7d3617d3437d3267d3087d2eb7d2ce7d2b07d2937d2767d2,
        0x5a7d23d7d2207d2037d1e77d1ca7d1ae7d1927d1767d1597d13d7d1217d1057d,
        0x0ea7d0ce7d0b27d0977d07b7d0607d0447d0297d00e7cff37cfd87cfbd7cfa27,
        0xcf877cf6d7cf527cf377cf1d7cf037cee87cece7ceb47ce9a7ce807ce667ce4c,
        0x7ce327ce187cdfe7cde57cdcb7cdb27cd997cd7f7cd667cd4d7cd347cd1b7cd0,
        0x27cce97ccd07ccb77cc9f7cc867cc6d7cc557cc3d7cc247cc0c7cbf47cbdc7cb,
        0xc47cbac7cb947cb7c7cb647cb4c7cb357cb1d7cb057caee7cad77cabf7caa87c,
        0xa917ca7a7ca637ca4c7ca357ca1e7ca077c9f07c9d97c9c37c9ac7c9967c97f7,
        0xc9697c9537c93c7c9267c9107c8fa7c8e47c8ce7c8b87c8a27c88c7c8777c861,
        0x7c84b7c8367c8207c80b7c7f67c7e07c7cb7c7b67c7a17c78c7c7777c7627c74,
        0xd7c7387c7237c70f7c6fa7c6e57c6d17c6bc7c6a87c6937c67f7c66b7c6577c6,
        0x437c62e7c61a7c6067c5f27c5df7c5cb7c5b77c5a37c5907c57c7c5687c5557c,
        0x5427c52e7c51b7c5087c4f47c4e17c4ce7c4bb7c4a87c4957c4827c46f7c45c7,
        0xc44a7c4377c4247c4127c3ff7c3ed7c3da7c3c87c3b67c3a37c3917c37f7c36d,
        0x7c35b7c3497c3377c3257c3137c3017c2ef7c2dd7c2cc7c2ba7c2a97c2977c28,
        0x67c2747c2637c2517c2407c22f7c21e7c20c7c1fb7c1ea7c1d97c1c87c1b77c1,
        0xa77c1967c1857c1747c1647c1537c1437c1327c1227c1117c1017c0f07c0e07c,
        0x0d07c0c07c0b07c09f7c08f7c07f7c06f7c05f7c0507c0407c0307c0207c0117,
        0xc0017bff17bfe27bfd27bfc37bfb37bfa47bf957bf857bf767bf677bf587bf49,
        0x7bf3a7bf2b7bf1c7bf0d7befe7beef7bee07bed27bec37beb47bea67be977be8,
        0x87be7a7be6c7be5d7be4f7be407be327be247be167be087bdfa7bdeb7bddd7bd,
        0xcf7bdc27bdb47bda67bd987bd8a7bd7d7bd6f7bd617bd547bd467bd397bd2b7b,
        0xd1e7bd107bd037bcf67bce87bcdb7bcce7bcc17bcb47bca77bc9a7bc8d7bc807,
        0xbc737bc667bc597bc4d7bc407bc337bc267bc1a7bc0d7bc017bbf47bbe87bbdb,
        0x7bbcf7bbc37bbb77bbaa7bb9e7bb927bb867bb7a7bb6e7bb627bb567bb4a7bb3,
        0xe7bb327bb267bb1b7bb0f7bb037baf87baec7bae07bad57bac97babe7bab27ba,
        0xa77ba9c7ba917ba857ba7a7ba6f7ba647ba597ba4e7ba437ba387ba2d7ba227b,
        0xa177ba0c7ba017b9f77b9ec7b9e17b9d77b9cc7b9c17b9b77b9ac7b9a27b9987,
        0xb98d7b9837b9797b96e7b9647b95a7b9507b9467b93c7b9327b9287b91e7b914,
        0x7b90a7b9007b8f67b8ed7b8e37b8d97b8d07b8c67b8bc7b8b37b8a97b8a07b89,
        0x77b88d7b8847b87b7b8717b8687b85f7b8567b84d7b8447b83b7b8327b8297b8,
        0x207b8177b80e7b8057b7fc7b7f47b7eb7b7e27b7da7b7d17b7c87b7c07b7b77b,
        0x7af7b7a77b79e7b7967b78e7b7857b77d7b7757b76d7b7657b75d7b7557b74d7,
        0xb7457b73d7b7357b72d7b7257b71d7b7167b70e7b7067b6ff7b6f77b6ef7b6e8,
        0x7b6e07b6d97b6d27b6ca7b6c37b6bc7b6b47b6ad7b6a67b69f7b6987b6917b68,
        0xa7b6837b67c7b6757b66e7b6677b6607b6597b6537b64c7b6457b63f7b6387b6,
        0x317b62b7b6247b61e7b6187b6117b60b7b6057b5fe7b5f87b5f27b5ec7b5e67b,
        0x5df7b5d97b5d37b5cd7b5c87b5c27b5bc7b5b67b5b07b5aa7b5a57b59f7b5997,
        0xb5947b58e7b5897b5837b57e7b5787b5737b56e7b5687b5637b55e7b5597b554,
        0x7b54e7b5497b5447b53f7b53a7b5357b5317b52c7b5277b5227b51d7b5197b51,
        0x47b50f7b50b7b5067b5027b4fd7b4f97b4f47b4f07b4ec7b4e77b4e37b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4af7b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4897b4857b4827b47f7,
        0xb47c7b4797b4767b4727b46f7b46c7b46a7b4677b4647b4617b45e7b45b7b459,
        0x7b4567b4537b4517b44e7b44c7b4497b4477b4457b4427b4407b43e7b43b7b43,
        0x97b4377b4357b4337b4317b42f7b42d7b42b7b4297b4277b4267b4247b4227b4,
        0x207b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40d7b40c7b40b7b40a7b4097b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82fff82ffc82ff682fec82fe082fd182fbe82fa982f9082f7582f5782f3582f1,
        0x282eeb82ec182e9582e6782e3682e0282dcc82d9482d5982d1d82cde82c9d82c,
        0x5a82c1582bce82b8582b3b82aef82aa182a5282a02829b08295c82908828b282,
        0x85b82803827aa82750826f5826998263d825df8258182522824c382463824038,
        0x23a282340822de8227c8221a821b782154820f08208d8202981fc681f6281efe,
        0x81e9a81e3581dd181d6d81d0981ca581c4181bde81b7a81b1681ab381a50819e,
        0xd8198a81927818c481862818008179e8173d816dc8167b8161a815ba8155a814,
        0xfa8149a8143b813dc8137e81320812c28126481207811ab8114e810f28109681,
        0x03b80fe080f8580f2b80ed180e7880e1f80dc680d6e80d1680cbe80c6780c108,
        0x0bb980b6380b0e80ab880a6380a0f809bb8096780913808c08086e8081b807c9,
        0x8077880727806d68068580635805e58059680547804f8804aa8045c8040f803c,
        0x18037580328802dc8029080245801fa801af801648011a800d0800878003e7ff,
        0xf57ffad7ff657ff1d7fed57fe8e7fe487fe017fdbb7fd757fd307fcea7fca57f,
        0xc617fc1d7fbd97fb957fb527fb0e7facc7fa897fa477fa057f9c37f9827f9417,
        0xf9007f8c07f8807f8407f8007f7c17f7827f7437f7047f6c67f6887f64a7f60d,
        0x7f5d07f5937f5567f51a7f4dd7f4a17f4667f42a7f3ef7f3b47f37a7f33f7f30,
        0x57f2cb7f2917f2587f21f7f1e67f1ad7f1747f13c7f1047f0cc7f0947f05d7f0,
        0x267efef7efb87ef827ef4b7ef157eedf7eeaa7ee747ee3f7ee0a7edd57eda17e,
        0xd6c7ed387ed047ecd07ec9d7ec697ec367ec037ebd17eb9e7eb6c7eb397eb077,
        0xead57eaa47ea727ea417ea107e9df7e9af7e97e7e94e7e91e7e8ee7e8be7e88e,
        0x7e85f7e82f7e8007e7d17e7a37e7747e7467e7187e6e97e6bc7e68e7e6607e63,
        0x37e6067e5d97e5ac7e57f7e5527e5267e4fa7e4cd7e4a27e4767e44a7e41f7e3,
        0xf37e3c87e39d7e3727e3477e31d7e2f27e2c87e29e7e2747e24a7e2207e1f77e,
        0x1cd7e1a47e17b7e1527e1297e1007e0d87e0af7e0877e05f7e0377e00f7dfe77,
        0xdfc07df987df717df4a7df237defc7ded57deae7de877de617de3b7de147ddee,
        0x7ddc87dda37dd7d7dd577dd327dd0c7dce77dcc27dc9d7dc787dc547dc2f7dc0,
        0xa7dbe67dbc27db9e7db7a7db567db327db0e7daeb7dac77daa47da817da5e7da,
        0x3a7da187d9f57d9d27d9b07d98d7d96b7d9487d9267d9047d8e27d8c07d89f7d,
        0x87d7d85c7d83a7d8197d7f87d7d77d7b67d7957d7747d7537d7337d7127d6f27,
        0xd6d17d6b17d6917d6717d6517d6317d6127d5f27d5d37d5b37d5947d5747d555,
        0x7d5367d5177d4f87d4da7d4bb7d49c7d47e7d45f7d4417d4237d4057d3e77d3c,
        0x97d3ab7d38d7d36f7d3527d3347d3177d2f97d2dc7d2bf7d2a27d2857d2687d2,
        0x4b7d22e7d2127d1f57d1d97d1bc7d1a07d1847d1677d14b7d12f7d1137d0f87d,
        0x0dc7d0c07d0a47d0897d06e7d0527d0377d01c7d0007cfe57cfca7cfb07cf957,
        0xcf7a7cf5f7cf457cf2a7cf107cef57cedb7cec17cea77ce8d7ce737ce597ce3f,
        0x7ce257ce0b7cdf27cdd87cdbf7cda57cd8c7cd737cd597cd407cd277cd0e7ccf,
        0x57ccdc7ccc47ccab7cc927cc7a7cc617cc497cc307cc187cc007cbe87cbd07cb,
        0xb87cba07cb887cb707cb587cb407cb297cb117cafa7cae27cacb7cab47ca9c7c,
        0xa857ca6e7ca577ca407ca297ca127c9fb7c9e57c9ce7c9b77c9a17c98a7c9747,
        0xc95e7c9477c9317c91b7c9057c8ef7c8d97c8c37c8ad7c8977c8827c86c7c856,
        0x7c8417c82b7c8167c8007c7eb7c7d67c7c07c7ab7c7967c7817c76c7c7577c74,
        0x27c72e7c7197c7047c6f07c6db7c6c77c6b27c69e7c6897c6757c6617c64d7c6,
        0x387c6247c6107c5fc7c5e97c5d57c5c17c5ad7c5997c5867c5727c55f7c54b7c,
        0x5387c5247c5117c4fe7c4eb7c4d87c4c47c4b17c49e7c48c7c4797c4667c4537,
        0xc4407c42e7c41b7c4087c3f67c3e37c3d17c3bf7c3ac7c39a7c3887c3767c364,
        0x7c3527c3407c32e7c31c7c30a7c2f87c2e67c2d57c2c37c2b17c2a07c28e7c27,
        0xd7c26b7c25a7c2497c2377c2267c2157c2047c1f37c1e27c1d17c1c07c1af7c1,
        0x9e7c18d7c17d7c16c7c15b7c14b7c13a7c12a7c1197c1097c0f97c0e87c0d87c,
        0x0c87c0b87c0a77c0977c0877c0777c0677c0587c0487c0387c0287c0187c0097,
        0xbff97bfea7bfda7bfcb7bfbb7bfac7bf9c7bf8d7bf7e7bf6f7bf5f7bf507bf41,
        0x7bf327bf237bf147bf057bef67bee87bed97beca7bebb7bead7be9e7be907be8,
        0x17be737be647be567be487be397be2b7be1d7be0f7be017bdf27bde47bdd67bd,
        0xc97bdbb7bdad7bd9f7bd917bd837bd767bd687bd5a7bd4d7bd3f7bd327bd247b,
        0xd177bd0a7bcfc7bcef7bce27bcd57bcc77bcba7bcad7bca07bc937bc867bc797,
        0xbc6d7bc607bc537bc467bc397bc2d7bc207bc147bc077bbfb7bbee7bbe27bbd5,
        0x7bbc97bbbd7bbb07bba47bb987bb8c7bb807bb747bb687bb5c7bb507bb447bb3,
        0x87bb2c7bb207bb157bb097bafd7baf27bae67badb7bacf7bac47bab87baad7ba,
        0xa17ba967ba8b7ba807ba747ba697ba5e7ba537ba487ba3d7ba327ba277ba1c7b,
        0xa127ba077b9fc7b9f17b9e77b9dc7b9d17b9c77b9bc7b9b27b9a77b99d7b9927,
        0xb9887b97e7b9747b9697b95f7b9557b94b7b9417b9377b92d7b9237b9197b90f,
        0x7b9057b8fb7b8f27b8e87b8de7b8d47b8cb7b8c17b8b87b8ae7b8a57b89b7b89,
        0x27b8897b87f7b8767b86d7b8637b85a7b8517b8487b83f7b8367b82d7b8247b8,
        0x1b7b8127b8097b8017b7f87b7ef7b7e77b7de7b7d57b7cd7b7c47b7bc7b7b37b,
        0x7ab7b7a27b79a7b7927b7897b7817b7797b7717b7697b7617b7597b7517b7497,
        0xb7417b7397b7317b7297b7217b7197b7127b70a7b7027b6fb7b6f37b6ec7b6e4,
        0x7b6dd7b6d57b6ce7b6c77b6bf7b6b87b6b17b6aa7b6a27b69b7b6947b68d7b68,
        0x67b67f7b6787b6717b66a7b6647b65d7b6567b64f7b6497b6427b63b7b6357b6,
        0x2e7b6287b6217b61b7b6147b60e7b6087b6017b5fb7b5f57b5ef7b5e97b5e37b,
        0x5dc7b5d67b5d07b5cb7b5c57b5bf7b5b97b5b37b5ad7b5a87b5a27b59c7b5977,
        0xb5917b58c7b5867b5817b57b7b5767b5707b56b7b5667b5617b55b7b5567b551,
        0x7b54c7b5477b5427b53d7b5387b5337b52e7b5297b5257b5207b51b7b5167b51,
        0x27b50d7b5097b5047b5007b4fb7b4f77b4f27b4ee7b4ea7b4e57b4e17b4dd7b4,
        0xd97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ae7b4aa7b,
        0x4a67b4a37b49f7b49c7b4987b4957b4917b48e7b48a7b4877b4847b4817b47d7,
        0xb47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b4607b45d7b45a7b457,
        0x7b4557b4527b4507b44d7b44b7b4487b4467b4437b4417b43f7b43c7b43a7b43,
        0x87b4367b4347b4327b4307b42e7b42c7b42a7b4287b4267b4257b4237b4217b4,
        0x207b41e7b41c7b41b7b4197b4187b4177b4157b4147b4137b4117b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 236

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
        checkHeight grid (reachTick 205 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P236
