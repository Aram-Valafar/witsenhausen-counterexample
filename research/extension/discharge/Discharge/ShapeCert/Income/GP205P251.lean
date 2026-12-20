import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bf186bc286b7686b0d86a88869eb86934868698678a8669a865998648,
        0xd86375862548612a85ffb85ec785d9185c5785b1c859e1858a78576c85633854,
        0xfc853c885296851678503b84f1284dec84ccb84bac84a938497b848688475984,
        0x64d845458444184340842438414a8405483f6183e7183d8683c9d83bb883ad58,
        0x39f68391a838418376b83697835c7834f98342e833658329f831dc8311b8305c,
        0x82fa082ee682e2e82d7982cc582c1482b6582ab882a0d82964828bd828178277,
        0x4826d28263382594824f88245d823c48232d82296822028216f820de8204e81f,
        0xbf81f3281ea681e1c81d9381d0b81c8581bff81b7b81af981a77819f78197881,
        0x8fa8187d81801817868170c816948161c815a581530814bb81447813d5813638,
        0x12f28128281213811a581138810cb8106080ff580f8b80f2280eb980e5280deb,
        0x80d8580d2080cbb80c5880bf580b9280b3180ad080a6f80a10809b180953808f,
        0x5808988083c807e0807858072a806d1806778061e805c68056f80518804c1804,
        0x6c80416803c18036d80319802c68027380221801d08017e8012e800dd8008e80,
        0x03e7fff07ffa17ff547ff067feb97fe6d7fe217fdd57fd8a7fd3f7fcf57fcab7,
        0xfc617fc187fbcf7fb877fb3f7faf87fab07fa6a7fa237f9dd7f9987f9527f90e,
        0x7f8c97f8857f8417f7fe7f7bb7f7787f7357f6f37f6b27f6707f62f7f5ee7f5a,
        0xe7f56e7f52e7f4ef7f4af7f4717f4327f3f47f3b67f3787f33b7f2fe7f2c17f2,
        0x857f2497f20d7f1d17f1967f15b7f1207f0e57f0ab7f0717f0387effe7efc57e,
        0xf8c7ef537ef1b7eee37eeab7ee737ee3c7ee057edce7ed977ed617ed2b7ecf57,
        0xecbf7ec897ec547ec1f7ebea7ebb67eb817eb4d7eb197eae67eab27ea7f7ea4c,
        0x7ea197e9e77e9b47e9827e9507e91e7e8ed7e8bb7e88a7e8597e8287e7f87e7c,
        0x77e7977e7677e7377e7087e6d87e6a97e67a7e64b7e61c7e5ee7e5bf7e5917e5,
        0x637e5367e5087e4db7e4ad7e4807e4537e4267e3fa7e3cd7e3a17e3757e3497e,
        0x31e7e2f27e2c77e29b7e2707e2457e21a7e1f07e1c57e19b7e1717e1477e11d7,
        0xe0f37e0ca7e0a07e0777e04e7e0257dffc7dfd47dfab7df837df5b7df327df0b,
        0x7dee37debb7de947de6c7de457de1e7ddf77ddd07dda97dd837dd5c7dd367dd1,
        0x07dcea7dcc47dc9e7dc787dc537dc2e7dc087dbe37dbbe7db997db747db507db,
        0x2b7db077dae37dabe7da9a7da777da537da2f7da0b7d9e87d9c57d9a27d97e7d,
        0x95b7d9397d9167d8f37d8d17d8ae7d88c7d86a7d8487d8267d8047d7e27d7c07,
        0xd79f7d77e7d75c7d73b7d71a7d6f97d6d87d6b77d6967d6767d6557d6357d615,
        0x7d5f57d5d57d5b57d5957d5757d5557d5367d5167d4f77d4d77d4b87d4997d47,
        0xa7d45b7d43d7d41e7d3ff7d3e17d3c27d3a47d3867d3687d3497d32c7d30e7d2,
        0xf07d2d27d2b57d2977d27a7d25c7d23f7d2227d2057d1e87d1cb7d1ae7d1917d,
        0x1757d1587d13c7d11f7d1037d0e77d0cb7d0af7d0937d0777d05b7d03f7d0247,
        0xd0087cfed7cfd17cfb67cf9b7cf807cf657cf4a7cf2f7cf147cef97cede7cec4,
        0x7cea97ce8f7ce757ce5a7ce407ce267ce0c7cdf27cdd87cdbe7cda47cd8b7cd7,
        0x17cd587cd3e7cd257cd0c7ccf27ccd97ccc07cca77cc8e7cc757cc5c7cc447cc,
        0x2b7cc127cbfa7cbe17cbc97cbb17cb997cb807cb687cb507cb387cb207cb097c,
        0xaf17cad97cac17caaa7ca927ca7b7ca647ca4c7ca357ca1e7ca077c9f07c9d97,
        0xc9c27c9ab7c9947c97e7c9677c9507c93a7c9237c90d7c8f77c8e17c8ca7c8b4,
        0x7c89e7c8887c8727c85c7c8467c8317c81b7c8057c7f07c7da7c7c57c7af7c79,
        0xa7c7857c7707c75a7c7457c7307c71b7c7067c6f27c6dd7c6c87c6b37c69f7c6,
        0x8a7c6767c6617c64d7c6387c6247c6107c5fc7c5e87c5d47c5c07c5ac7c5987c,
        0x5847c5707c55d7c5497c5357c5227c50e7c4fb7c4e77c4d47c4c17c4ae7c49a7,
        0xc4877c4747c4617c44e7c43b7c4297c4167c4037c3f07c3de7c3cb7c3b97c3a6,
        0x7c3947c3817c36f7c35d7c34b7c3387c3267c3147c3027c2f07c2de7c2cd7c2b,
        0xb7c2a97c2977c2867c2747c2637c2517c2407c22e7c21d7c20c7c1fa7c1e97c1,
        0xd87c1c77c1b67c1a57c1947c1837c1727c1617c1507c1407c12f7c11f7c10e7c,
        0x0fd7c0ed7c0dd7c0cc7c0bc7c0ac7c09b7c08b7c07b7c06b7c05b7c04b7c03b7,
        0xc02b7c01b7c00b7bffc7bfec7bfdc7bfcd7bfbd7bfad7bf9e7bf8f7bf7f7bf70,
        0x7bf617bf517bf427bf337bf247bf157bf067bef77bee87bed97beca7bebb7bea,
        0xc7be9e7be8f7be807be727be637be557be467be387be2a7be1b7be0d7bdff7bd,
        0xf17bde27bdd47bdc67bdb87bdaa7bd9c7bd8e7bd817bd737bd657bd577bd4a7b,
        0xd3c7bd2e7bd217bd137bd067bcf97bceb7bcde7bcd17bcc37bcb67bca97bc9c7,
        0xbc8f7bc827bc757bc687bc5b7bc4e7bc417bc347bc287bc1b7bc0e7bc027bbf5,
        0x7bbe97bbdc7bbd07bbc37bbb77bbab7bb9e7bb927bb867bb7a7bb6d7bb617bb5,
        0x57bb497bb3d7bb317bb267bb1a7bb0e7bb027baf67baeb7badf7bad37bac87ba,
        0xbc7bab17baa57ba9a7ba8f7ba837ba787ba6d7ba627ba567ba4b7ba407ba357b,
        0xa2a7ba1f7ba147ba097b9ff7b9f47b9e97b9de7b9d47b9c97b9be7b9b47b9a97,
        0xb99f7b9947b98a7b97f7b9757b96b7b9607b9567b94c7b9427b9387b92e7b924,
        0x7b91a7b9107b9067b8fc7b8f27b8e87b8df7b8d57b8cb7b8c17b8b87b8ae7b8a,
        0x57b89b7b8927b8887b87f7b8767b86c7b8637b85a7b8517b8477b83e7b8357b8,
        0x2c7b8237b81a7b8117b8087b8007b7f77b7ee7b7e57b7dd7b7d47b7cb7b7c37b,
        0x7ba7b7b27b7a97b7a17b7987b7907b7887b77f7b7777b76f7b7677b75f7b7577,
        0xb74e7b7467b73e7b7367b72f7b7277b71f7b7177b70f7b7087b7007b6f87b6f1,
        0x7b6e97b6e27b6da7b6d37b6cb7b6c47b6bc7b6b57b6ae7b6a77b69f7b6987b69,
        0x17b68a7b6837b67c7b6757b66e7b6677b6607b6597b6537b64c7b6457b63f7b6,
        0x387b6317b62b7b6247b61e7b6177b6117b60a7b6047b5fe7b5f87b5f17b5eb7b,
        0x5e57b5df7b5d97b5d37b5cd7b5c77b5c17b5bb7b5b57b5af7b5aa7b5a47b59e7,
        0xb5987b5937b58d7b5887b5827b57d7b5777b5727b56d7b5677b5627b55d7b557,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5217b51c7b51,
        0x77b5127b50e7b5097b5057b5007b4fc7b4f77b4f37b4ee7b4ea7b4e67b4e27b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ae7b,
        0x4aa7b4a67b4a37b49f7b49b7b4987b4947b4917b48e7b48a7b4877b4847b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4417b43e7b43c7b43,
        0xa7b4387b4367b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41e7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40d7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bf886bd986b9c86b4186aca86a398698f868ce867f98671186618865128640,
        0x0862e3861bd8609185f6085e2a85cf285bb885a7d8594285808856ce85596854,
        0x608532d851fd850cf84fa484e7d84d5a84c3a84b1e84a05848f0847df846d284,
        0x5c8844c2843bf842c0841c5840cd83fd983ee883dfb83d1083c2983b4683a658,
        0x3987838ad837d5837008362e8355f83492833c8833018323d8317a830bb82ffd,
        0x82f4282e8982dd382d1e82c6c82bbc82b0e82a62829b8829108286a827c58272,
        0x382682825e382546824aa8241082378822e18224c821b882126820958200681f,
        0x7881eec81e6181dd781d4f81cc881c4281bbd81b3a81ab881a37819b78193881,
        0x8bb8183e817c381749816d081658815e08156a814f5814818140e8139c8132a8,
        0x12ba8124a811dc8116e81101810958102a80fc080f5680eed80e8680e1e80db8,
        0x80d5280cee80c8980c2680bc380b6180b0080a9f80a3f809e08098280924808c,
        0x68086a8080e807b280757806fd806a48064b805f28059a80543804ec80496804,
        0x41803ec8039780343802f08029d8024a801f8801a78015680105800b58006680,
        0x0177ffc87ff7a7ff2d7fee07fe937fe477fdfb7fdaf7fd647fd1a7fcd07fc867,
        0xfc3c7fbf47fbab7fb637fb1b7fad47fa8d7fa467fa007f9ba7f9757f9307f8eb,
        0x7f8a77f8637f81f7f7dc7f7997f7577f7147f6d27f6917f6507f60f7f5ce7f58,
        0xe7f54e7f50e7f4cf7f4907f4517f4137f3d57f3977f35a7f31c7f2e07f2a37f2,
        0x677f22b7f1ef7f1b37f1787f13d7f1037f0c87f08e7f0547f01b7efe27efa87e,
        0xf707ef377eeff7eec77ee8f7ee587ee207ede97edb37ed7c7ed467ed107ecda7,
        0xeca47ec6f7ec3a7ec057ebd07eb9c7eb677eb337eb007eacc7ea997ea657ea33,
        0x7ea007e9cd7e99b7e9697e9377e9057e8d47e8a37e8717e8417e8107e7df7e7a,
        0xf7e77f7e74f7e71f7e6f07e6c17e6917e6627e6347e6057e5d77e5a87e57a7e5,
        0x4c7e51f7e4f17e4c47e4977e46a7e43d7e4107e3e47e3b77e38b7e35f7e3337e,
        0x3087e2dc7e2b17e2867e25b7e2307e2057e1db7e1b07e1867e15c7e1327e1087,
        0xe0df7e0b57e08c7e0637e03a7e0117dfe87dfbf7df977df6f7df467df1e7def7,
        0x7decf7dea77de807de587de317de0a7dde37ddbd7dd967dd6f7dd497dd237dcf,
        0xd7dcd77dcb17dc8b7dc667dc407dc1b7dbf67dbd17dbac7db877db627db3e7db,
        0x197daf57dad17daac7da887da657da417da1d7d9fa7d9d67d9b37d9907d96d7d,
        0x94a7d9277d9047d8e27d8bf7d89d7d87b7d8597d8377d8157d7f37d7d17d7b07,
        0xd78e7d76d7d74c7d72a7d7097d6e87d6c87d6a77d6867d6667d6457d6257d605,
        0x7d5e57d5c57d5a57d5857d5657d5457d5267d5067d4e77d4c87d4a97d48a7d46,
        0xb7d44c7d42d7d40e7d3f07d3d17d3b37d3957d3777d3587d33a7d31d7d2ff7d2,
        0xe17d2c37d2a67d2887d26b7d24e7d2307d2137d1f67d1d97d1bd7d1a07d1837d,
        0x1667d14a7d12e7d1117d0f57d0d97d0bd7d0a17d0857d0697d04d7d0327d0167,
        0xcffa7cfdf7cfc47cfa87cf8d7cf727cf577cf3c7cf217cf077ceec7ced17ceb7,
        0x7ce9c7ce827ce677ce4d7ce337ce197cdff7cde57cdcb7cdb17cd987cd7e7cd6,
        0x47cd4b7cd317cd187ccff7cce67cccd7ccb37cc9b7cc827cc697cc507cc377cc,
        0x1f7cc067cbee7cbd57cbbd7cba57cb8c7cb747cb5c7cb447cb2c7cb147cafd7c,
        0xae57cacd7cab67ca9e7ca877ca6f7ca587ca417ca2a7ca127c9fb7c9e47c9cd7,
        0xc9b77c9a07c9897c9727c95c7c9457c92f7c9187c9027c8ec7c8d57c8bf7c8a9,
        0x7c8937c87d7c8677c8517c83c7c8267c8107c7fb7c7e57c7d07c7ba7c7a57c78,
        0xf7c77a7c7657c7507c73b7c7267c7117c6fc7c6e77c6d27c6be7c6a97c6947c6,
        0x807c66b7c6577c6437c62e7c61a7c6067c5f27c5de7c5ca7c5b67c5a27c58e7c,
        0x57a7c5667c5537c53f7c52b7c5187c5057c4f17c4de7c4ca7c4b77c4a47c4917,
        0xc47e7c46b7c4587c4457c4327c41f7c40c7c3fa7c3e77c3d47c3c27c3af7c39d,
        0x7c38b7c3787c3667c3547c3417c32f7c31d7c30b7c2f97c2e77c2d57c2c47c2b,
        0x27c2a07c28e7c27d7c26b7c25a7c2487c2377c2257c2147c2037c1f27c1e07c1,
        0xcf7c1be7c1ad7c19c7c18b7c17a7c16a7c1597c1487c1377c1277c1167c1067c,
        0x0f57c0e57c0d47c0c47c0b47c0a37c0937c0837c0737c0637c0537c0437c0337,
        0xc0237c0137c0037bff47bfe47bfd47bfc57bfb57bfa67bf967bf877bf777bf68,
        0x7bf597bf4a7bf3a7bf2b7bf1c7bf0d7befe7beef7bee07bed17bec37beb47bea,
        0x57be967be887be797be6b7be5c7be4e7be3f7be317be227be147be067bdf87bd,
        0xea7bddb7bdcd7bdbf7bdb17bda37bd957bd887bd7a7bd6c7bd5e7bd517bd437b,
        0xd357bd287bd1a7bd0d7bcff7bcf27bce57bcd77bcca7bcbd7bcb07bca27bc957,
        0xbc887bc7b7bc6e7bc617bc547bc487bc3b7bc2e7bc217bc157bc087bbfb7bbef,
        0x7bbe27bbd67bbc97bbbd7bbb17bba47bb987bb8c7bb807bb747bb677bb5b7bb4,
        0xf7bb437bb377bb2b7bb207bb147bb087bafc7baf17bae57bad97bace7bac27ba,
        0xb77baab7baa07ba947ba897ba7e7ba727ba677ba5c7ba517ba467ba3b7ba307b,
        0xa257ba1a7ba0f7ba047b9f97b9ee7b9e47b9d97b9ce7b9c47b9b97b9ae7b9a47,
        0xb9997b98f7b9857b97a7b9707b9667b95b7b9517b9477b93d7b9337b9297b91f,
        0x7b9157b90b7b9017b8f77b8ed7b8e37b8da7b8d07b8c67b8bd7b8b37b8aa7b8a,
        0x07b8977b88d7b8847b87a7b8717b8687b85e7b8557b84c7b8437b83a7b8317b8,
        0x287b81f7b8167b80d7b8047b7fb7b7f27b7ea7b7e17b7d87b7d07b7c77b7be7b,
        0x7b67b7ad7b7a57b79d7b7947b78c7b7847b77b7b7737b76b7b7637b75b7b7527,
        0xb74a7b7427b73a7b7337b72b7b7237b71b7b7137b70b7b7047b6fc7b6f47b6ed,
        0x7b6e57b6de7b6d67b6cf7b6c77b6c07b6b97b6b17b6aa7b6a37b69c7b6957b68,
        0xe7b6877b67f7b6787b6727b66b7b6647b65d7b6567b64f7b6497b6427b63b7b6,
        0x357b62e7b6277b6217b61b7b6147b60e7b6077b6017b5fb7b5f47b5ee7b5e87b,
        0x5e27b5dc7b5d67b5d07b5ca7b5c47b5be7b5b87b5b27b5ac7b5a77b5a17b59b7,
        0xb5967b5907b58a7b5857b57f7b57a7b5757b56f7b56a7b5657b55f7b55a7b555,
        0x7b5507b54b7b5467b5407b53b7b5377b5327b52d7b5287b5237b51e7b51a7b51,
        0x57b5107b50c7b5077b5027b4fe7b4f97b4f57b4f17b4ec7b4e87b4e47b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4b07b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4897b4857b4827b47f7,
        0xb47c7b4787b4757b4727b46f7b46c7b4697b4667b4637b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4477b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42b7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 251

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
        checkHeight grid (reachTick 205 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P251
