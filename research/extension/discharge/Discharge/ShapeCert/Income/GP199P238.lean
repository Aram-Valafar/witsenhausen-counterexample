import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fb837ed837d6837b68378d8375b83721836de8369483641835e78358,
        0x68351e834b08343b833c183341832bc83233831a5831138307d82fe482f4882e,
        0xa882e0782d6382cbd82c1582b6b82ac182a1582968828bb8280c8275d826af82,
        0x5ff82550824a1823f28234382295821e7821398208c81fe081f3481e8a81de08,
        0x1d3681c8e81be781b4081a9b819f781953818b1818108176f816d08163281595,
        0x814f98145f813c58132c81295811ff8116a810d58104380fb180f2080e9080e0,
        0x280d7480ce880c5c80bd280b4980ac180a3a809b38092e808aa80827807a5807,
        0x24806a480625805a680529804ad80431803b78033d802c58024d801d68016080,
        0x0ea80076800027ff907ff1e7fead7fe3d7fdcd7fd5e7fcf07fc837fc177fbab7,
        0xfb407fad67fa6d7fa047f99c7f9357f8ce7f8687f8037f79e7f73a7f6d77f675,
        0x7f6137f5b17f5517f4f17f4917f4327f3d47f3767f3197f2bd7f2617f2067f1a,
        0xb7f1517f0f77f09e7f0457efed7ef967ef3f7eee87ee927ee3d7ede87ed937ed,
        0x3f7ecec7ec997ec467ebf47eba37eb527eb017eab17ea617ea127e9c37e9747e,
        0x9267e8d97e88c7e83f7e7f37e7a77e75b7e7107e6c57e67b7e6317e5e87e59f7,
        0xe5567e50e7e4c67e47e7e4377e3f07e3a97e3637e31d7e2d87e2937e24e7e20a,
        0x7e1c67e1827e13e7e0fb7e0b97e0767e0347dff27dfb17df707df2f7deee7dea,
        0xe7de6e7de2f7ddef7ddb07dd727dd337dcf57dcb77dc7a7dc3c7dbff7dbc37db,
        0x867db4a7db0e7dad37da977da5c7da217d9e77d9ac7d9727d9397d8ff7d8c67d,
        0x88d7d8547d81b7d7e37d7ab7d7737d73c7d7047d6cd7d6967d6607d6297d5f37,
        0xd5bd7d5877d5527d51c7d4e77d4b27d47e7d4497d4157d3e17d3ad7d37a7d346,
        0x7d3137d2e07d2ae7d27b7d2497d2177d1e57d1b37d1817d1507d11f7d0ee7d0b,
        0xd7d08c7d05c7d02c7cffc7cfcc7cf9c7cf6d7cf3e7cf0e7cee07ceb17ce827ce,
        0x547ce267cdf77cdca7cd9c7cd6e7cd417cd147cce77ccba7cc8d7cc617cc347c,
        0xc087cbdc7cbb07cb847cb597cb2d7cb027cad77caac7ca817ca567ca2c7ca027,
        0xc9d77c9ad7c9847c95a7c9307c9077c8dd7c8b47c88b7c8627c83a7c8117c7e9,
        0x7c7c07c7987c7707c7487c7207c6f97c6d17c6aa7c6837c65c7c6357c60e7c5e,
        0x77c5c07c59a7c5747c54e7c5277c5027c4dc7c4b67c4917c46b7c4467c4217c3,
        0xfc7c3d77c3b27c38d7c3697c3447c3207c2fc7c2d77c2b37c2907c26c7c2487c,
        0x2257c2017c1de7c1bb7c1987c1757c1527c12f7c10d7c0ea7c0c87c0a57c0837,
        0xc0617c03f7c01d7bffc7bfda7bfb87bf977bf767bf547bf337bf127bef17bed0,
        0x7beb07be8f7be6f7be4e7be2e7be0e7bdee7bdce7bdae7bd8e7bd6e7bd4e7bd2,
        0xf7bd0f7bcf07bcd17bcb27bc937bc747bc557bc367bc177bbf97bbda7bbbc7bb,
        0x9e7bb7f7bb617bb437bb257bb077baea7bacc7baae7ba917ba737ba567ba397b,
        0xa1c7b9ff7b9e27b9c57b9a87b98b7b96f7b9527b9357b9197b8fd7b8e17b8c47,
        0xb8a87b88c7b8707b8557b8397b81d7b8027b7e67b7cb7b7af7b7947b7797b75e,
        0x7b7437b7287b70d7b6f27b6d87b6bd7b6a27b6887b66d7b6537b6397b61f7b60,
        0x57b5eb7b5d17b5b77b59d7b5837b5697b5507b5367b51d7b5047b4ea7b4d17b4,
        0xb87b49f7b4867b46d7b4547b43b7b4227b40a7b3f17b3d97b3c07b3a87b3907b,
        0x3777b35f7b3477b32f7b3177b2ff7b2e77b2d07b2b87b2a07b2897b2717b25a7,
        0xb2427b22b7b2147b1fd7b1e67b1ce7b1b87b1a17b18a7b1737b15c7b1467b12f,
        0x7b1187b1027b0ec7b0d57b0bf7b0a97b0937b07c7b0667b0507b03b7b0257b00,
        0xf7aff97afe47afce7afb87afa37af8e7af787af637af4e7af387af237af0e7ae,
        0xf97aee47aecf7aebb7aea67ae917ae7c7ae687ae537ae3f7ae2a7ae167ae027a,
        0xded7add97adc57adb17ad9d7ad897ad757ad617ad4d7ad3a7ad267ad127acff7,
        0xaceb7acd87acc47acb17ac9e7ac8a7ac777ac647ac517ac3e7ac2b7ac187ac05,
        0x7abf27abdf7abcd7abba7aba77ab957ab827ab707ab5e7ab4b7ab397ab277ab1,
        0x47ab027aaf07aade7aacc7aaba7aaa87aa977aa857aa737aa617aa507aa3e7aa,
        0x2d7aa1b7aa0a7a9f87a9e77a9d67a9c47a9b37a9a27a9917a9807a96f7a95e7a,
        0x94d7a93c7a92b7a91b7a90a7a8f97a8e97a8d87a8c87a8b77a8a77a8967a8867,
        0xa8767a8667a8567a8457a8357a8257a8157a8057a7f57a7e67a7d67a7c67a7b6,
        0x7a7a77a7977a7887a7787a7697a7597a74a7a73a7a72b7a71c7a70d7a6fe7a6e,
        0xf7a6df7a6d07a6c17a6b37a6a47a6957a6867a6777a6697a65a7a64b7a63d7a6,
        0x2e7a6207a6117a6037a5f57a5e67a5d87a5ca7a5bc7a5ae7a5a07a5917a5837a,
        0x5767a5687a55a7a54c7a53e7a5307a5237a5157a5087a4fa7a4ec7a4df7a4d27,
        0xa4c47a4b77a4aa7a49c7a48f7a4827a4757a4687a45b7a44e7a4417a4347a427,
        0x7a41a7a40d7a4017a3f47a3e77a3db7a3ce7a3c17a3b57a3a87a39c7a3907a38,
        0x37a3777a36b7a35f7a3527a3467a33a7a32e7a3227a3167a30a7a2fe7a2f27a2,
        0xe77a2db7a2cf7a2c47a2b87a2ac7a2a17a2957a28a7a27e7a2737a2687a25c7a,
        0x2517a2467a23b7a22f7a2247a2197a20e7a2037a1f87a1ed7a1e27a1d87a1cd7,
        0xa1c27a1b77a1ad7a1a27a1977a18d7a1827a1787a16e7a1637a1597a14e7a144,
        0x7a13a7a1307a1267a11b7a1117a1077a0fd7a0f37a0e97a0e07a0d67a0cc7a0c,
        0x27a0b87a0af7a0a57a09b7a0927a0887a07f7a0757a06c7a0637a0597a0507a0,
        0x477a03d7a0347a02b7a0227a0197a0107a00779ffe79ff579fec79fe379fdb79,
        0xfd279fc979fc079fb879faf79fa779f9e79f9679f8d79f8579f7c79f7479f6c7,
        0x9f6379f5b79f5379f4b79f4379f3b79f3379f2b79f2379f1b79f1379f0b79f03,
        0x79efc79ef479eec79ee579edd79ed579ece79ec679ebf79eb779eb079ea979ea,
        0x179e9a79e9379e8c79e8579e7e79e7679e6f79e6879e6179e5b79e5479e4d79e,
        0x4679e3f79e3979e3279e2b79e2579e1e79e1879e1179e0b79e0479dfe79df779,
        0xdf179deb79de579dde79dd879dd279dcc79dc679dc079dba79db479dae79da87,
        0x9da379d9d79d9779d9179d8c79d8679d8179d7b79d7679d7079d6b79d6579d60,
        0x79d5b79d5579d5079d4b79d4679d4179d3c79d3779d3279d2d79d2879d2379d1,
        0xe79d1979d1579d1079d0b79d0779d0279cfd79cf979cf479cf079cec79ce779c,
        0xe379cdf79cda79cd679cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcae79caa79ca779ca379c9f79c9c79c9879c9579c9179c8e79c8a79c8779c847,
        0x9c8079c7d79c7a79c7779c7479c7079c6d79c6a79c6779c6579c6279c5f79c5c,
        0x79c5979c5679c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837fe837f4837e2837c6837a1837748373e836ff836b98366a83614835b68355,
        0x2834e783475833fe83381832fe83277831eb8315b830c88303082f9582ef882e,
        0x5782db482d0f82c6882bc082b1582a6a829be8291182863827b4827058265682,
        0x5a7824f8824498239a822eb8223d8218f820e28203681f8a81edf81e3481d8b8,
        0x1ce281c3a81b9381aed81a48819a48190281860817bf8171f81681815e381547,
        0x814ac8141181378812e081249811b48111f8108c80ff980f6880ed880e4980db,
        0xb80d2e80ca280c1780b8d80b0580a7d809f680971808ec80868807e680764806,
        0xe480664805e580567804eb8046f803f48037a8030180288802118019a8012580,
        0x0b08003c7ffc97ff577fee57fe747fe057fd957fd277fcba7fc4d7fbe17fb767,
        0xfb0b7faa17fa387f9d07f9687f9017f89b7f8357f7d17f76c7f7097f6a67f643,
        0x7f5e27f5817f5207f4c17f4627f4037f3a57f3487f2eb7f28f7f2337f1d87f17,
        0xd7f1247f0ca7f0717f0197efc17ef6a7ef137eebd7ee677ee127edbd7ed697ed,
        0x157ecc27ec6f7ec1d7ebcb7eb7a7eb297ead97ea897ea397e9ea7e99b7e94d7e,
        0x8ff7e8b27e8657e8197e7cd7e7817e7367e6eb7e6a07e6567e60c7e5c37e57a7,
        0xe5327e4e97e4a27e45a7e4137e3cd7e3867e3407e2fb7e2b57e2707e22c7e1e8,
        0x7e1a47e1607e11d7e0da7e0977e0557e0137dfd27df907df4f7df0f7dece7de8,
        0xe7de4e7de0f7ddd07dd917dd527dd147dcd67dc987dc5b7dc1e7dbe17dba47db,
        0x687db2c7daf07dab57da7a7da3f7da047d9ca7d98f7d9557d91c7d8e27d8a97d,
        0x8707d8387d7ff7d7c77d78f7d7577d7207d6e97d6b27d67b7d6447d60e7d5d87,
        0xd5a27d56c7d5377d5027d4cd7d4987d4647d42f7d3fb7d3c77d3947d3607d32d,
        0x7d2fa7d2c77d2947d2627d2307d1fe7d1cc7d19a7d1697d1377d1067d0d57d0a,
        0x57d0747d0447d0147cfe47cfb47cf857cf557cf267cef77cec87ce997ce6b7ce,
        0x3d7ce0e7cde07cdb37cd857cd587cd2a7ccfd7ccd07cca37cc777cc4a7cc1e7c,
        0xbf27cbc67cb9a7cb6e7cb437cb187caec7cac17ca977ca6c7ca417ca177c9ed7,
        0xc9c27c9987c96f7c9457c91b7c8f27c8c97c8a07c8777c84e7c8257c7fd7c7d4,
        0x7c7ac7c7847c75c7c7347c70c7c6e57c6bd7c6967c66f7c6487c6217c5fa7c5d,
        0x47c5ad7c5877c5617c53a7c5147c4ef7c4c97c4a37c47e7c4587c4337c40e7c3,
        0xe97c3c47c39f7c37b7c3567c3327c30e7c2e97c2c57c2a27c27e7c25a7c2367c,
        0x2137c1f07c1cc7c1a97c1867c1637c1417c11e7c0fb7c0d97c0b77c0947c0727,
        0xc0507c02e7c00c7bfeb7bfc97bfa87bf867bf657bf447bf237bf027bee17bec0,
        0x7be9f7be7f7be5e7be3e7be1e7bdfe7bdde7bdbe7bd9e7bd7e7bd5e7bd3f7bd1,
        0xf7bd007bce17bcc17bca27bc837bc647bc457bc277bc087bbea7bbcb7bbad7bb,
        0x8e7bb707bb527bb347bb167baf97badb7babd7baa07ba827ba657ba477ba2a7b,
        0xa0d7b9f07b9d37b9b67b99a7b97d7b9607b9447b9277b90b7b8ef7b8d27b8b67,
        0xb89a7b87e7b8637b8477b82b7b80f7b7f47b7d87b7bd7b7a27b7877b76b7b750,
        0x7b7357b71a7b7007b6e57b6ca7b6b07b6957b67b7b6607b6467b62c7b6127b5f,
        0x87b5de7b5c47b5aa7b5907b5767b55d7b5437b52a7b5107b4f77b4de7b4c47b4,
        0xab7b4927b4797b4607b4487b42f7b4167b3fe7b3e57b3cc7b3b47b39c7b3837b,
        0x36b7b3537b33b7b3237b30b7b2f37b2db7b2c47b2ac7b2947b27d7b2657b24e7,
        0xb2377b21f7b2087b1f17b1da7b1c37b1ac7b1957b17e7b1687b1517b13a7b124,
        0x7b10d7b0f77b0e07b0ca7b0b47b09e7b0887b0717b05b7b0467b0307b01a7b00,
        0x47afee7afd97afc37afae7af987af837af6d7af587af437af2e7af197af047ae,
        0xef7aeda7aec57aeb07ae9b7ae877ae727ae5e7ae497ae357ae207ae0c7adf87a,
        0xde37adcf7adbb7ada77ad937ad7f7ad6b7ad577ad447ad307ad1c7ad097acf57,
        0xace17acce7acbb7aca77ac947ac817ac6e7ac5a7ac477ac347ac217ac0f7abfc,
        0x7abe97abd67abc37abb17ab9e7ab8c7ab797ab677ab547ab427ab307ab1e7ab0,
        0xb7aaf97aae77aad57aac37aab17aa9f7aa8e7aa7c7aa6a7aa587aa477aa357aa,
        0x247aa127aa017a9f07a9de7a9cd7a9bc7a9ab7a9997a9887a9777a9667a9567a,
        0x9457a9347a9237a9127a9027a8f17a8e07a8d07a8bf7a8af7a89f7a88e7a87e7,
        0xa86e7a85e7a84d7a83d7a82d7a81d7a80d7a7fd7a7ee7a7de7a7ce7a7be7a7af,
        0x7a79f7a78f7a7807a7707a7617a7517a7427a7337a7247a7147a7057a6f67a6e,
        0x77a6d87a6c97a6ba7a6ab7a69c7a68d7a67f7a6707a6617a6537a6447a6367a6,
        0x277a6197a60a7a5fc7a5ed7a5df7a5d17a5c37a5b57a5a77a5987a58a7a57d7a,
        0x56f7a5617a5537a5457a5377a52a7a51c7a50e7a5017a4f37a4e67a4d87a4cb7,
        0xa4be7a4b07a4a37a4967a4887a47b7a46e7a4617a4547a4477a43a7a42d7a420,
        0x7a4147a4077a3fa7a3ed7a3e17a3d47a3c87a3bb7a3af7a3a27a3967a3897a37,
        0xd7a3717a3657a3587a34c7a3407a3347a3287a31c7a3107a3047a2f87a2ed7a2,
        0xe17a2d57a2c97a2be7a2b27a2a77a29b7a2907a2847a2797a26d7a2627a2577a,
        0x24b7a2407a2357a22a7a21f7a2147a2097a1fe7a1f37a1e87a1dd7a1d27a1c77,
        0xa1bd7a1b27a1a77a19d7a1927a1887a17d7a1737a1687a15e7a1547a1497a13f,
        0x7a1357a12b7a1207a1167a10c7a1027a0f87a0ee7a0e47a0db7a0d17a0c77a0b,
        0xd7a0b47a0aa7a0a07a0977a08d7a0847a07a7a0717a0677a05e7a0557a04b7a0,
        0x427a0397a0307a0277a01e7a0147a00b7a00279ffa79ff179fe879fdf79fd679,
        0xfcd79fc579fbc79fb379fab79fa279f9a79f9179f8979f8179f7879f7079f687,
        0x9f5f79f5779f4f79f4779f3f79f3779f2f79f2779f1f79f1779f0f79f0779eff,
        0x79ef879ef079ee879ee179ed979ed279eca79ec379ebb79eb479eac79ea579e9,
        0xe79e9779e8f79e8879e8179e7a79e7379e6c79e6579e5e79e5779e5079e4979e,
        0x4379e3c79e3579e2f79e2879e2179e1b79e1479e0e79e0779e0179dfb79df479,
        0xdee79de879de279ddb79dd579dcf79dc979dc379dbd79db779db179dab79da67,
        0x9da079d9a79d9479d8f79d8979d8379d7e79d7879d7379d6d79d6879d6379d5d,
        0x79d5879d5379d4e79d4879d4379d3e79d3979d3479d2f79d2a79d2579d2179d1,
        0xc79d1779d1279d0e79d0979d0479d0079cfb79cf779cf279cee79ce979ce579c,
        0xe179cdc79cd879cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcac79ca979ca579ca179c9e79c9a79c9679c9379c8f79c8c79c8979c8579c827,
        0x9c7f79c7b79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5b,
        0x79c5879c5579c5279c5079c4d79c4b79c4879c4679c4379c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 238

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
        checkHeight grid (reachTick 199 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P238
