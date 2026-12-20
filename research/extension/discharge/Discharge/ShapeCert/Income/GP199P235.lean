import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P235

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082bfd82bf482be582bd182bb682b9682b7082b4582b1482ade82aa382a6,
        0x382a1e829d58298682934828dd8288382824827c28275c826f48268882618825,
        0xa782533824bc82443823c78234a822cb8224b821c882145820c08203a81fb381,
        0xf2b81ea281e1981d8e81d0481c7981bed81b6281ad681a4a819bd81931818a58,
        0x18198178d8170181676815eb81560814d58144b813c281339812b081227811a0,
        0x81119810928100c80f8780f0280e7e80dfa80d7780cf580c7480bf380b7380af,
        0x380a74809f680979808fc80880808058078b80711806988061f805a880531804,
        0xba80445803d08035c802e980276802048019380122800b2800437ffd47ff667f,
        0xef97fe8d7fe217fdb67fd4b7fce17fc787fc0f7fba77fb407fad97fa737fa0e7,
        0xf9a97f9457f8e17f87e7f81c7f7ba7f7587f6f87f6987f6387f5d97f57b7f51d,
        0x7f4bf7f4637f4067f3ab7f3507f2f57f29b7f2417f1e87f18f7f1377f0e07f08,
        0x97f0327efdc7ef877ef317eedd7ee887ee357ede17ed8f7ed3c7ecea7ec997ec,
        0x487ebf77eba77eb577eb087eab97ea6b7ea1d7e9cf7e9827e9357e8e97e89d7e,
        0x8517e8067e7bb7e7717e7267e6dd7e6937e64b7e6027e5ba7e5727e52a7e4e37,
        0xe49c7e4567e4107e3ca7e3857e3407e2fb7e2b77e2727e22f7e1eb7e1a87e165,
        0x7e1237e0e17e09f7e05d7e01c7dfdb7df9b7df5a7df1a7dedb7de9b7de5c7de1,
        0xd7dddf7dda07dd627dd257dce77dcaa7dc6d7dc317dbf47dbb87db7c7db417db,
        0x067dacb7da907da557da1b7d9e17d9a77d96e7d9357d8fb7d8c37d88a7d8527d,
        0x81a7d7e27d7aa7d7737d73c7d7057d6ce7d6987d6627d62c7d5f67d5c07d58b7,
        0xd5567d5217d4ec7d4b87d4847d4507d41c7d3e87d3b57d3817d34e7d31c7d2e9,
        0x7d2b77d2847d2527d2207d1ef7d1bd7d18c7d15b7d12a7d0f97d0c97d0997d06,
        0x97d0397d0097cfd97cfaa7cf7b7cf4c7cf1d7ceee7cebf7ce917ce637ce357ce,
        0x077cdd97cdac7cd7f7cd517cd247ccf87cccb7cc9e7cc727cc467cc1a7cbee7c,
        0xbc27cb977cb6b7cb407cb157caea7cabf7ca947ca6a7ca407ca157c9eb7c9c27,
        0xc9987c96e7c9457c91b7c8f27c8c97c8a07c8787c84f7c8267c7fe7c7d67c7ae,
        0x7c7867c75e7c7377c70f7c6e87c6c07c6997c6727c64b7c6257c5fe7c5d87c5b,
        0x17c58b7c5657c53f7c5197c4f37c4ce7c4a87c4837c45e7c4397c4147c3ef7c3,
        0xca7c3a67c3817c35d7c3387c3147c2f07c2cc7c2a97c2857c2617c23e7c21b7c,
        0x1f77c1d47c1b17c18e7c16b7c1497c1267c1047c0e17c0bf7c09d7c07b7c0597,
        0xc0377c0167bff47bfd27bfb17bf907bf6f7bf4e7bf2d7bf0c7beeb7beca7beaa,
        0x7be897be697be487be287be087bde87bdc87bda97bd897bd697bd4a7bd2a7bd0,
        0xb7bcec7bccd7bcae7bc8f7bc707bc517bc327bc147bbf57bbd77bbb97bb9b7bb,
        0x7c7bb5e7bb407bb237bb057bae77baca7baac7ba8f7ba717ba547ba377ba1a7b,
        0x9fd7b9e07b9c37b9a77b98a7b96d7b9517b9347b9187b8fc7b8e07b8c47b8a87,
        0xb88c7b8707b8547b8397b81d7b8027b7e67b7cb7b7b07b7947b7797b75e7b743,
        0x7b7287b70e7b6f37b6d87b6be7b6a37b6897b66e7b6547b63a7b6207b6067b5e,
        0xc7b5d27b5b87b59e7b5857b56b7b5527b5387b51f7b5067b4ec7b4d37b4ba7b4,
        0xa17b4887b46f7b4567b43e7b4257b40c7b3f47b3db7b3c37b3ab7b3927b37a7b,
        0x3627b34a7b3327b31a7b3027b2eb7b2d37b2bb7b2a47b28c7b2757b25d7b2467,
        0xb22f7b2177b2007b1e97b1d27b1bb7b1a47b18e7b1777b1607b14a7b1337b11d,
        0x7b1067b0f07b0da7b0c37b0ad7b0977b0817b06b7b0557b03f7b0297b0147aff,
        0xe7afe87afd37afbd7afa87af927af7d7af687af537af3d7af287af137aefe7ae,
        0xe97aed57aec07aeab7ae967ae827ae6d7ae597ae447ae307ae1b7ae077adf37a,
        0xddf7adcb7adb77ada37ad8f7ad7b7ad677ad537ad3f7ad2c7ad187ad057acf17,
        0xacde7acca7acb77aca47ac907ac7d7ac6a7ac577ac447ac317ac1e7ac0b7abf8,
        0x7abe67abd37abc07abae7ab9b7ab897ab767ab647ab527ab3f7ab2d7ab1b7ab0,
        0x97aaf77aae57aad37aac17aaaf7aa9d7aa8b7aa7a7aa687aa567aa457aa337aa,
        0x227aa107a9ff7a9ee7a9dc7a9cb7a9ba7a9a97a9987a9877a9767a9657a9547a,
        0x9437a9327a9227a9117a9007a8f07a8df7a8cf7a8be7a8ae7a89d7a88d7a87d7,
        0xa86d7a85c7a84c7a83c7a82c7a81c7a80c7a7fc7a7ed7a7dd7a7cd7a7bd7a7ae,
        0x7a79e7a78f7a77f7a7707a7607a7517a7427a7327a7237a7147a7057a6f67a6e,
        0x77a6d87a6c97a6ba7a6ab7a69c7a68d7a67e7a6707a6617a6537a6447a6357a6,
        0x277a6197a60a7a5fc7a5ee7a5df7a5d17a5c37a5b57a5a77a5997a58b7a57d7a,
        0x56f7a5617a5537a5457a5387a52a7a51c7a50f7a5017a4f47a4e67a4d97a4cb7,
        0xa4be7a4b17a4a37a4967a4897a47c7a46f7a4627a4557a4487a43b7a42e7a421,
        0x7a4147a4087a3fb7a3ee7a3e27a3d57a3c97a3bc7a3b07a3a37a3977a38a7a37,
        0xe7a3727a3667a3597a34d7a3417a3357a3297a31d7a3117a3057a2fa7a2ee7a2,
        0xe27a2d67a2cb7a2bf7a2b37a2a87a29c7a2917a2857a27a7a26f7a2637a2587a,
        0x24d7a2427a2367a22b7a2207a2157a20a7a1ff7a1f47a1e97a1df7a1d47a1c97,
        0xa1be7a1b47a1a97a19e7a1947a1897a17f7a1747a16a7a1607a1557a14b7a141,
        0x7a1367a12c7a1227a1187a10e7a1047a0fa7a0f07a0e67a0dc7a0d37a0c97a0b,
        0xf7a0b57a0ac7a0a27a0987a08f7a0857a07c7a0727a0697a0607a0567a04d7a0,
        0x447a03b7a0327a0287a01f7a0167a00d7a00479ffb79ff379fea79fe179fd879,
        0xfcf79fc779fbe79fb579fad79fa479f9c79f9379f8b79f8279f7a79f7279f6a7,
        0x9f6179f5979f5179f4979f4179f3979f3179f2979f2179f1979f1179f0979f01,
        0x79efa79ef279eea79ee379edb79ed479ecc79ec579ebd79eb679eae79ea779ea,
        0x079e9979e9179e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4b79e,
        0x4579e3e79e3779e3179e2a79e2379e1d79e1679e1079e0979e0379dfd79df679,
        0xdf079dea79de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da279d9c79d9679d9179d8b79d8579d8079d7a79d7579d6f79d6a79d6579d5f,
        0x79d5a79d5579d4f79d4a79d4579d4079d3b79d3679d3179d2c79d2779d2279d1,
        0xd79d1979d1479d0f79d0b79d0679d0179cfd79cf879cf479cef79ceb79ce779c,
        0xe279cde79cda79cd679cd179ccd79cc979cc579cc179cbd79cb979cb579cb279,
        0xcae79caa79ca679ca379c9f79c9b79c9879c9479c9179c8d79c8a79c8779c837,
        0x9c8079c7d79c7a79c7679c7379c7079c6d79c6a79c6779c6479c6179c5f79c5c,
        0x79c5979c5679c5479c5179c4e79c4c79c4979c4779c4479c4279c4079c3d79c3,
        0xb79c3979c3779c3579c3279c3079c2e79c2c79c2b79c2979c2779c2579c2379c,
        0x2179c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82bff82bf982bed82bdb82bc382ba682b8382b5b82b2d82af982ac182a8382a4,
        0x1829fa829ae8295d82909828b082853827f38278f82728826bd82650825df825,
        0x6c824f78247f82405823888230a8228b8220982186821028207d81ff681f6f81,
        0xee681e5d81dd381d4981cbe81c3381ba781b1b81a8f81a0381977818eb8185f8,
        0x17d381747816bb81630815a58151a81490814068137d812f48126b811e38115c,
        0x810d58104f80fc980f4480ebf80e3c80db880d3680cb480c3380bb280b3380ab,
        0x380a35809b78093a808be80842807c88074d806d48065b805e38056c804f5804,
        0x7f8040a8039680322802af8023d801cb8015a800ea8007a8000b7ff9d7ff307f,
        0xec37fe577fdeb7fd807fd167fcac7fc437fbdb7fb737fb0c7faa67fa407f9db7,
        0xf9777f9137f8af7f84d7f7ea7f7897f7287f6c77f6687f6087f5aa7f54b7f4ee,
        0x7f4917f4347f3d87f37d7f3227f2c87f26e7f2157f1bc7f1637f10c7f0b47f05,
        0xd7f0077efb17ef5c7ef077eeb27ee5f7ee0b7edb87ed657ed137ecc27ec707ec,
        0x207ebcf7eb7f7eb307eae17ea927ea447e9f67e9a87e95b7e90f7e8c37e8777e,
        0x82b7e7e07e7967e74b7e7027e6b87e66f7e6267e5de7e5967e54e7e5077e4c07,
        0xe4797e4337e3ed7e3a77e3627e31d7e2d97e2947e2517e20d7e1ca7e1877e144,
        0x7e1027e0c07e07e7e03d7dffc7dfbb7df7b7df3a7defa7debb7de7c7de3d7ddf,
        0xe7ddc07dd817dd447dd067dcc97dc8c7dc4f7dc127dbd67db9a7db5f7db237da,
        0xe87daad7da737da387d9fe7d9c47d98a7d9517d9187d8df7d8a67d86e7d8367d,
        0x7fe7d7c67d78f7d7577d7207d6ea7d6b37d67d7d6477d6117d5db7d5a67d5707,
        0xd53b7d5077d4d27d49e7d46a7d4367d4027d3ce7d39b7d3687d3357d3027d2d0,
        0x7d29d7d26b7d2397d2087d1d67d1a57d1747d1437d1127d0e17d0b17d0817d05,
        0x17d0217cff17cfc17cf927cf637cf347cf057ced77cea87ce7a7ce4c7ce1e7cd,
        0xf07cdc37cd957cd687cd3b7cd0e7cce17ccb57cc887cc5c7cc307cc047cbd87c,
        0xbac7cb817cb567cb2a7caff7cad47caaa7ca7f7ca557ca2b7ca007c9d67c9ad7,
        0xc9837c9597c9307c9077c8de7c8b57c88c7c8637c83b7c8127c7ea7c7c27c79a,
        0x7c7727c74a7c7237c6fb7c6d47c6ad7c6867c65f7c6387c6117c5eb7c5c47c59,
        0xe7c5787c5527c52c7c5067c4e17c4bb7c4967c4707c44b7c4267c4017c3dd7c3,
        0xb87c3937c36f7c34b7c3267c3027c2de7c2ba7c2977c2737c2507c22c7c2097c,
        0x1e67c1c37c1a07c17d7c15a7c1377c1157c0f37c0d07c0ae7c08c7c06a7c0487,
        0xc0267c0057bfe37bfc27bfa07bf7f7bf5e7bf3d7bf1c7befb7bedb7beba7be99,
        0x7be797be597be387be187bdf87bdd87bdb87bd997bd797bd597bd3a7bd1b7bcf,
        0xb7bcdc7bcbd7bc9e7bc7f7bc607bc427bc237bc057bbe67bbc87bbaa7bb8b7bb,
        0x6d7bb4f7bb327bb147baf67bad87babb7ba9d7ba807ba637ba467ba287ba0b7b,
        0x9ee7b9d27b9b57b9987b97c7b95f7b9437b9267b90a7b8ee7b8d27b8b67b89a7,
        0xb87e7b8627b8467b82b7b80f7b7f47b7d87b7bd7b7a27b7877b76c7b7517b736,
        0x7b71b7b7007b6e67b6cb7b6b07b6967b67c7b6617b6477b62d7b6137b5f97b5d,
        0xf7b5c57b5ab7b5927b5787b55e7b5457b52c7b5127b4f97b4e07b4c77b4ae7b4,
        0x957b47c7b4637b44a7b4317b4197b4007b3e87b3cf7b3b77b39f7b3867b36e7b,
        0x3567b33e7b3267b30e7b2f67b2df7b2c77b2af7b2987b2807b2697b2527b23a7,
        0xb2237b20c7b1f57b1de7b1c77b1b07b1997b1827b16c7b1557b13e7b1287b111,
        0x7b0fb7b0e57b0ce7b0b87b0a27b08c7b0767b0607b04a7b0347b01e7b0097aff,
        0x37afdd7afc87afb27af9d7af887af727af5d7af487af337af1e7af097aef47ae,
        0xdf7aeca7aeb57aea17ae8c7ae777ae637ae4e7ae3a7ae267ae117adfd7ade97a,
        0xdd57adc17adad7ad997ad857ad717ad5d7ad497ad367ad227ad0e7acfb7ace77,
        0xacd47acc17acad7ac9a7ac877ac747ac607ac4d7ac3a7ac287ac157ac027abef,
        0x7abdc7abca7abb77aba47ab927ab7f7ab6d7ab5b7ab487ab367ab247ab127ab0,
        0x07aaee7aadc7aaca7aab87aaa67aa947aa827aa717aa5f7aa4d7aa3c7aa2a7aa,
        0x197aa087a9f67a9e57a9d47a9c27a9b17a9a07a98f7a97e7a96d7a95c7a94b7a,
        0x93b7a92a7a9197a9097a8f87a8e77a8d77a8c67a8b67a8a67a8957a8857a8757,
        0xa8657a8547a8447a8347a8247a8147a8047a7f57a7e57a7d57a7c57a7b67a7a6,
        0x7a7967a7877a7777a7687a7597a7497a73a7a72b7a71b7a70c7a6fd7a6ee7a6d,
        0xf7a6d07a6c17a6b27a6a37a6957a6867a6777a6687a65a7a64b7a63d7a62e7a6,
        0x207a6117a6037a5f57a5e67a5d87a5ca7a5bc7a5ae7a5a07a5927a5847a5767a,
        0x5687a55a7a54c7a53f7a5317a5237a5167a5087a4fa7a4ed7a4df7a4d27a4c57,
        0xa4b77a4aa7a49d7a4907a4837a4757a4687a45b7a44e7a4417a4347a4287a41b,
        0x7a40e7a4017a3f57a3e87a3db7a3cf7a3c27a3b67a3a97a39d7a3917a3847a37,
        0x87a36c7a3607a3537a3477a33b7a32f7a3237a3177a30b7a2ff7a2f47a2e87a2,
        0xdc7a2d07a2c57a2b97a2ae7a2a27a2977a28b7a2807a2747a2697a25e7a2527a,
        0x2477a23c7a2317a2267a21b7a2107a2057a1fa7a1ef7a1e47a1d97a1ce7a1c47,
        0xa1b97a1ae7a1a47a1997a18e7a1847a17a7a16f7a1657a15a7a1507a1467a13c,
        0x7a1317a1277a11d7a1137a1097a0ff7a0f57a0eb7a0e17a0d77a0ce7a0c47a0b,
        0xa7a0b07a0a77a09d7a0947a08a7a0817a0777a06e7a0647a05b7a0527a0497a0,
        0x3f7a0367a02d7a0247a01b7a0127a0097a00079ff779fee79fe579fdc79fd479,
        0xfcb79fc279fba79fb179fa979fa079f9879f8f79f8779f7e79f7679f6e79f657,
        0x9f5d79f5579f4d79f4579f3d79f3579f2d79f2579f1d79f1579f0d79f0579efe,
        0x79ef679eee79ee779edf79ed779ed079ec879ec179eb979eb279eab79ea379e9,
        0xc79e9579e8e79e8779e8079e7879e7179e6a79e6379e5d79e5679e4f79e4879e,
        0x4179e3b79e3479e2d79e2779e2079e1979e1379e0d79e0679e0079df979df379,
        0xded79de779de079dda79dd479dce79dc879dc279dbc79db679db079daa79da57,
        0x9d9f79d9979d9379d8e79d8879d8279d7d79d7779d7279d6d79d6779d6279d5d,
        0x79d5779d5279d4d79d4879d4379d3e79d3879d3379d2f79d2a79d2579d2079d1,
        0xb79d1679d1279d0d79d0879d0479cff79cfb79cf679cf279ced79ce979ce479c,
        0xe079cdc79cd879cd479ccf79ccb79cc779cc379cbf79cbb79cb779cb479cb079,
        0xcac79ca879ca479ca179c9d79c9a79c9679c9379c8f79c8c79c8879c8579c827,
        0x9c7e79c7b79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5a,
        0x79c5879c5579c5279c5079c4d79c4b79c4879c4679c4379c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3179c2f79c2d79c2b79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 235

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
        checkHeight grid (reachTick 199 235) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 235 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 235 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P235
