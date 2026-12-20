import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fd843f3843e2843cb843ae8438a8436084330842fa842be8427d8423,
        0x6841ea8419984143840e8840898402583fbe83f5383ee483e7283dfc83d8483d,
        0x0883c8b83c0b83b8883b0383a7d839f58396c838e083854837c783738836a983,
        0x61983589834f883466833d483342832b08321d8318b830f98306682fd582f438,
        0x2eb182e2082d8f82cff82c6f82be082b5182ac282a35829a88291b8288f82804,
        0x8277a826f082667825df82557824d08244a823c582341822bd8223a821b88213,
        0x7820b68203681fb781f3981ebc81e3f81dc481d4981ccf81c5581bdd81b6581a,
        0xee81a7881a028198e8191a818a681834817c281751816e181672816038159581,
        0x528814bb8144f813e48137a81310812a78123e811d68116f81109810a38103e8,
        0x0fda80f7680f1280eb080e4e80dec80d8c80d2b80ccc80c6d80c0e80bb180b53,
        0x80af780a9b80a3f809e48098a80930808d68087d80825807cd807768071f806c,
        0x9806738061e805c98057580521804ce8047b80429803d78038580334802e4802,
        0x9480244801f5801a6801588010a800bc8006f800227ffd67ff8a7ff3f7fef47f,
        0xea97fe5f7fe157fdcc7fd837fd3a7fcf27fcaa7fc627fc1b7fbd47fb8e7fb487,
        0xfb027fabc7fa777fa337f9ee7f9aa7f9677f9237f8e07f89d7f85b7f8197f7d7,
        0x7f7967f7557f7147f6d47f6937f6547f6147f5d57f5967f5577f5197f4db7f49,
        0xd7f45f7f4227f3e57f3a87f36c7f3307f2f47f2b97f27d7f2427f2087f1cd7f1,
        0x937f1597f11f7f0e67f0ac7f0737f03b7f0027efca7ef927ef5a7ef237eeeb7e,
        0xeb47ee7e7ee477ee117eddb7eda57ed6f7ed3a7ed047ecd07ec9b7ec667ec327,
        0xebfe7ebca7eb967eb637eb2f7eafc7eaca7ea977ea657ea327ea007e9ce7e99d,
        0x7e96b7e93a7e9097e8d87e8a87e8777e8477e8177e7e77e7b77e7887e7587e72,
        0x97e6fa7e6cb7e69d7e66e7e6407e6127e5e47e5b67e5897e55b7e52e7e5017e4,
        0xd47e4a77e47b7e44e7e4227e3f67e3ca7e39e7e3737e3477e31c7e2f17e2c67e,
        0x29b7e2717e2467e21c7e1f17e1c77e19e7e1747e14a7e1217e0f77e0ce7e0a57,
        0xe07c7e0547e02b7e0037dfda7dfb27df8a7df627df3b7df137deec7dec47de9d,
        0x7de767de4f7de287de027dddb7ddb57dd8f7dd687dd427dd1c7dcf77dcd17dca,
        0xc7dc867dc617dc3c7dc177dbf27dbcd7dba97db847db607db3b7db177daf37da,
        0xcf7daac7da887da647da417da1d7d9fa7d9d77d9b47d9917d96f7d94c7d9297d,
        0x9077d8e57d8c27d8a07d87e7d85c7d83b7d8197d7f77d7d67d7b47d7937d7727,
        0xd7517d7307d70f7d6ef7d6ce7d6ad7d68d7d66d7d64c7d62c7d60c7d5ec7d5cc,
        0x7d5ad7d58d7d56e7d54e7d52f7d5107d4f07d4d17d4b27d4937d4757d4567d43,
        0x77d4197d3fb7d3dc7d3be7d3a07d3827d3647d3467d3287d30b7d2ed7d2d07d2,
        0xb27d2957d2787d25a7d23d7d2207d2047d1e77d1ca7d1ad7d1917d1747d1587d,
        0x13c7d11f7d1037d0e77d0cb7d0af7d0947d0787d05c7d0417d0257d00a7cfef7,
        0xcfd37cfb87cf9d7cf827cf677cf4c7cf327cf177cefc7cee27cec77cead7ce93,
        0x7ce787ce5e7ce447ce2a7ce107cdf67cddd7cdc37cda97cd907cd767cd5d7cd4,
        0x37cd2a7cd117ccf87ccdf7ccc67ccad7cc947cc7b7cc637cc4a7cc317cc197cc,
        0x017cbe87cbd07cbb87cba07cb887cb707cb587cb407cb287cb107caf97cae17c,
        0xac97cab27ca9b7ca837ca6c7ca557ca3e7ca277ca107c9f97c9e27c9cb7c9b47,
        0xc99d7c9877c9707c95a7c9437c92d7c9177c9007c8ea7c8d47c8be7c8a87c892,
        0x7c87c7c8667c8517c83b7c8257c8107c7fa7c7e57c7cf7c7ba7c7a57c7907c77,
        0xa7c7657c7507c73b7c7267c7127c6fd7c6e87c6d37c6bf7c6aa7c6967c6817c6,
        0x6d7c6587c6447c6307c61c7c6087c5f47c5e07c5cc7c5b87c5a47c5907c57c7c,
        0x5697c5557c5427c52e7c51b7c5077c4f47c4e17c4cd7c4ba7c4a77c4947c4817,
        0xc46e7c45b7c4487c4367c4237c4107c3fd7c3eb7c3d87c3c67c3b37c3a17c38f,
        0x7c37c7c36a7c3587c3467c3347c3227c3107c2fe7c2ec7c2da7c2c87c2b77c2a,
        0x57c2937c2827c2707c25f7c24d7c23c7c22b7c2197c2087c1f77c1e67c1d57c1,
        0xc47c1b37c1a27c1917c1807c16f7c15f7c14e7c13d7c12d7c11c7c10c7c0fb7c,
        0x0eb7c0da7c0ca7c0ba7c0aa7c0997c0897c0797c0697c0597c0497c0397c02a7,
        0xc01a7c00a7bffa7bfeb7bfdb7bfcc7bfbc7bfad7bf9d7bf8e7bf7e7bf6f7bf60,
        0x7bf517bf417bf327bf237bf147bf057bef67bee77bed97beca7bebb7beac7be9,
        0xe7be8f7be817be727be637be557be477be387be2a7be1c7be0d7bdff7bdf17bd,
        0xe37bdd57bdc77bdb97bdab7bd9d7bd8f7bd827bd747bd667bd587bd4b7bd3d7b,
        0xd307bd227bd157bd077bcfa7bced7bcdf7bcd27bcc57bcb87bcab7bc9d7bc907,
        0xbc837bc767bc6a7bc5d7bc507bc437bc367bc2a7bc1d7bc107bc047bbf77bbeb,
        0x7bbde7bbd27bbc57bbb97bbad7bba07bb947bb887bb7c7bb707bb647bb587bb4,
        0xc7bb407bb347bb287bb1c7bb107bb057baf97baed7bae27bad67bacb7babf7ba,
        0xb47baa87ba9d7ba927ba867ba7b7ba707ba657ba597ba4e7ba437ba387ba2d7b,
        0xa227ba177ba0d7ba027b9f77b9ec7b9e17b9d77b9cc7b9c27b9b77b9ac7b9a27,
        0xb9987b98d7b9837b9787b96e7b9647b95a7b9507b9457b93b7b9317b9277b91d,
        0x7b9137b9097b9007b8f67b8ec7b8e27b8d87b8cf7b8c57b8bc7b8b27b8a87b89,
        0xf7b8967b88c7b8837b8797b8707b8677b85e7b8547b84b7b8427b8397b8307b8,
        0x277b81e7b8157b80c7b8037b7fb7b7f27b7e97b7e07b7d87b7cf7b7c77b7be7b,
        0x7b67b7ad7b7a57b79c7b7947b78c7b7837b77b7b7737b76b7b7637b75a7b7527,
        0xb74a7b7427b73a7b7337b72b7b7237b71b7b7137b70c7b7047b6fc7b6f57b6ed,
        0x7b6e67b6de7b6d77b6cf7b6c87b6c07b6b97b6b27b6ab7b6a37b69c7b6957b68,
        0xe7b6877b6807b6797b6727b66b7b6647b65d7b6577b6507b6497b6427b63c7b6,
        0x357b62f7b6287b6227b61b7b6157b60e7b6087b6027b5fb7b5f57b5ef7b5e97b,
        0x5e37b5dd7b5d77b5d17b5cb7b5c57b5bf7b5b97b5b37b5ad7b5a87b5a27b59c7,
        0xb5977b5917b58b7b5867b5807b57b7b5767b5707b56b7b5667b5607b55b7b556,
        0x7b5517b54c7b5477b5427b53d7b5387b5337b52e7b5297b5247b51f7b51b7b51,
        0x67b5117b50d7b5087b5037b4ff7b4fb7b4f67b4f27b4ed7b4e97b4e57b4e17b4,
        0xdc7b4d87b4d47b4d07b4cc7b4c87b4c47b4c07b4bc7b4b87b4b47b4b17b4ad7b,
        0x4a97b4a67b4a27b49e7b49b7b4977b4947b4907b48d7b48a7b4867b4837b4807,
        0xb47d7b4797b4767b4737b4707b46d7b46a7b4677b4647b4627b45f7b45c7b459,
        0x7b4577b4547b4517b44f7b44c7b44a7b4477b4457b4437b4407b43e7b43c7b43,
        0xa7b4377b4357b4337b4317b42f7b42d7b42b7b4297b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fe843f8843ea843d7843bc8439c843758434884315842dc8429d842598421,
        0x0841c18416e84115840b88405783ff283f8883f1b83eaa83e3783dc083d4683c,
        0xc983c4a83bc983b4583ac083a39839b0839268389a8380d8377f836f18366183,
        0x5d183540834ae8341d8338b832f983266831d483141830af8301d82f8b82ef98,
        0x2e6882dd782d4782cb782c2782b9882b0982a7b829ee82961828d582849827bf,
        0x82734826ab826228259b825138248d8240782382822fe8227b821f982177820f,
        0x68207681ff781f7881efa81e7d81e0181d8681d0b81c9281c1981ba181b2981a,
        0xb381a3d819c881953818e08186d817fb8178a81719816a98163a815cc8155e81,
        0x4f18148581419813af81344812db812728120a811a38113c810d6810708100c8,
        0x0fa780f4480ee180e7f80e1d80dbc80d5b80cfc80c9c80c3e80bdf80b8280b25,
        0x80ac980a6d80a11809b78095d80903808aa80851807f9807a28074b806f48069,
        0xe80648805f38059f8054b804f7804a480452803ff803ae8035d8030c802bb802,
        0x6c8021c801cd8017f80130800e380096800497fffc7ffb07ff657ff197fece7f,
        0xe847fe3a7fdf07fda77fd5e7fd167fcce7fc867fc3e7fbf77fbb17fb6b7fb257,
        0xfadf7fa9a7fa557fa107f9cc7f9887f9457f9027f8bf7f87c7f83a7f7f87f7b7,
        0x7f7757f7347f6f47f6b37f6737f6347f5f47f5b57f5767f5387f4fa7f4bc7f47,
        0xe7f4417f4047f3c77f38a7f34e7f3127f2d67f29b7f2607f2257f1ea7f1b07f1,
        0x767f13c7f1027f0c97f0907f0577f01e7efe67efae7ef767ef3e7ef077eed07e,
        0xe997ee627ee2c7edf67edc07ed8a7ed547ed1f7ecea7ecb57ec807ec4c7ec187,
        0xebe47ebb07eb7c7eb497eb167eae37eab07ea7e7ea4b7ea197e9e77e9b67e984,
        0x7e9537e9227e8f17e8c07e88f7e85f7e82f7e7ff7e7cf7e79f7e7707e7417e71,
        0x27e6e37e6b47e6857e6577e6297e5fb7e5cd7e59f7e5727e5457e5177e4ea7e4,
        0xbe7e4917e4647e4387e40c7e3e07e3b47e3887e35d7e3327e3067e2db7e2b17e,
        0x2867e25b7e2317e2077e1dc7e1b27e1897e15f7e1357e10c7e0e37e0ba7e0917,
        0xe0687e03f7e0177dfef7dfc67df9e7df767df4f7df277deff7ded87deb17de8a,
        0x7de637de3c7de157ddee7ddc87dda27dd7b7dd557dd2f7dd0a7dce47dcbe7dc9,
        0x97dc747dc4e7dc297dc047dbe07dbbb7db967db727db4e7db297db057dae17da,
        0xbd7da9a7da767da537da2f7da0c7d9e97d9c67d9a37d9807d95d7d93b7d9187d,
        0x8f67d8d37d8b17d88f7d86d7d84b7d82a7d8087d7e77d7c57d7a47d7837d7627,
        0xd7417d7207d6ff7d6de7d6be7d69d7d67d7d65c7d63c7d61c7d5fc7d5dc7d5bd,
        0x7d59d7d57d7d55e7d53e7d51f7d5007d4e17d4c27d4a37d4847d4657d4477d42,
        0x87d40a7d3eb7d3cd7d3af7d3917d3737d3557d3377d3197d2fc7d2de7d2c17d2,
        0xa37d2867d2697d24c7d22f7d2127d1f57d1d87d1bc7d19f7d1837d1667d14a7d,
        0x12e7d1117d0f57d0d97d0bd7d0a27d0867d06a7d04f7d0337d0187cffc7cfe17,
        0xcfc67cfab7cf907cf757cf5a7cf3f7cf247cf0a7ceef7ced47ceba7cea07ce85,
        0x7ce6b7ce517ce377ce1d7ce037cde97cdd07cdb67cd9c7cd837cd6a7cd507cd3,
        0x77cd1e7cd047cceb7ccd27ccb97cca17cc887cc6f7cc567cc3e7cc257cc0d7cb,
        0xf47cbdc7cbc47cbac7cb947cb7c7cb647cb4c7cb347cb1c7cb047caed7cad57c,
        0xabe7caa67ca8f7ca787ca607ca497ca327ca1b7ca047c9ed7c9d67c9c07c9a97,
        0xc9927c97c7c9657c94f7c9387c9227c90c7c8f57c8df7c8c97c8b37c89d7c887,
        0x7c8717c85c7c8467c8307c81b7c8057c7f07c7da7c7c57c7af7c79a7c7857c77,
        0x07c75b7c7467c7317c71c7c7077c6f27c6de7c6c97c6b47c6a07c68b7c6777c6,
        0x637c64e7c63a7c6267c6127c5fe7c5ea7c5d67c5c27c5ae7c59a7c5867c5737c,
        0x55f7c54b7c5387c5247c5117c4fe7c4ea7c4d77c4c47c4b17c49e7c48b7c4787,
        0xc4657c4527c43f7c42c7c4197c4077c3f47c3e27c3cf7c3bd7c3aa7c3987c385,
        0x7c3737c3617c34f7c33d7c32b7c3197c3077c2f57c2e37c2d17c2bf7c2ae7c29,
        0xc7c28b7c2797c2687c2567c2457c2337c2227c2117c2007c1ee7c1dd7c1cc7c1,
        0xbb7c1aa7c1997c1897c1787c1677c1567c1467c1357c1247c1147c1037c0f37c,
        0x0e37c0d27c0c27c0b27c0a27c0917c0817c0717c0617c0517c0417c0327c0227,
        0xc0127c0027bff37bfe37bfd37bfc47bfb47bfa57bf957bf867bf777bf677bf58,
        0x7bf497bf3a7bf2b7bf1c7bf0d7befe7beef7bee07bed17bec27beb47bea57be9,
        0x67be887be797be6b7be5c7be4e7be3f7be317be237be157be067bdf87bdea7bd,
        0xdc7bdce7bdc07bdb27bda47bd967bd887bd7b7bd6d7bd5f7bd527bd447bd367b,
        0xd297bd1b7bd0e7bd017bcf37bce67bcd97bccb7bcbe7bcb17bca47bc977bc8a7,
        0xbc7d7bc707bc637bc567bc497bc3d7bc307bc237bc177bc0a7bbfd7bbf17bbe4,
        0x7bbd87bbcc7bbbf7bbb37bba77bb9a7bb8e7bb827bb767bb6a7bb5e7bb527bb4,
        0x67bb3a7bb2e7bb227bb167bb0b7baff7baf37bae87badc7bad07bac57bab97ba,
        0xae7baa37ba977ba8c7ba817ba757ba6a7ba5f7ba547ba497ba3e7ba337ba287b,
        0xa1d7ba127ba077b9fc7b9f27b9e77b9dc7b9d17b9c77b9bc7b9b27b9a77b99d7,
        0xb9927b9887b97e7b9737b9697b95f7b9557b94a7b9407b9367b92c7b9227b918,
        0x7b90e7b9047b8fb7b8f17b8e77b8dd7b8d47b8ca7b8c07b8b77b8ad7b8a47b89,
        0xa7b8917b8877b87e7b8757b86b7b8627b8597b8507b8477b83e7b8357b82c7b8,
        0x237b81a7b8117b8087b7ff7b7f67b7ee7b7e57b7dc7b7d47b7cb7b7c27b7ba7b,
        0x7b17b7a97b7a07b7987b7907b7877b77f7b7777b76f7b7677b75f7b7567b74e7,
        0xb7467b73e7b7377b72f7b7277b71f7b7177b70f7b7087b7007b6f87b6f17b6e9,
        0x7b6e27b6da7b6d37b6cb7b6c47b6bd7b6b57b6ae7b6a77b6a07b6997b6927b68,
        0xb7b6837b67c7b6767b66f7b6687b6617b65a7b6537b64d7b6467b63f7b6397b6,
        0x327b62b7b6257b61e7b6187b6127b60b7b6057b5ff7b5f87b5f27b5ec7b5e67b,
        0x5e07b5da7b5d47b5ce7b5c87b5c27b5bc7b5b67b5b07b5aa7b5a57b59f7b5997,
        0xb5947b58e7b5897b5837b57e7b5787b5737b56e7b5687b5637b55e7b5587b553,
        0x7b54e7b5497b5447b53f7b53a7b5357b5307b52b7b5267b5227b51d7b5187b51,
        0x47b50f7b50a7b5067b5017b4fd7b4f87b4f47b4f07b4eb7b4e77b4e37b4de7b4,
        0xda7b4d67b4d27b4ce7b4ca7b4c67b4c27b4be7b4ba7b4b67b4b37b4af7b4ab7b,
        0x4a77b4a47b4a07b49d7b4997b4967b4927b48f7b48b7b4887b4857b4817b47e7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4607b45d7b45b7b458,
        0x7b4557b4537b4507b44e7b44b7b4497b4467b4447b4417b43f7b43d7b43b7b43,
        0x87b4367b4347b4327b4307b42e7b42c7b42a7b4287b4277b4257b4237b4217b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 241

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
        checkHeight grid (reachTick 205 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P241
