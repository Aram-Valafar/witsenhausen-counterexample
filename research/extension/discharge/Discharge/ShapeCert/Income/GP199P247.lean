import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bee85bb785b5e85ae285a4785991858bc857d2856d1855be8549a8536,
        0xa8522e850e884f9b84e4a84cf484b9d84a44848ea847928463c844e784394842,
        0x44840f883fb083e6b83d2a83bed83ab583982838528372783600834dd833bf83,
        0x2a5831908307e82f7182e6782d6282c6182b6382a69829738288082791826a58,
        0x25bd824d8823f7823188223c821648208e81fbb81eeb81e1e81d5481c8c81bc7,
        0x81b0481a4381985818ca8181181759816a5815f28154181493813e68133c8129,
        0x3811ec81148810a58100380f6480ec680e2a80d8f80cf680c5f80bc980b3580a,
        0xa280a1180981808f380866807da80750806c78063f805b980533804af8042d80,
        0x3ab8032a802ab8022d801b080134800b98003f7ffc67ff4e7fed77fe627fded7,
        0xfd797fd067fc947fc237fbb27fb437fad47fa677f9fa7f98e7f9237f8b97f84f,
        0x7f7e67f77e7f7177f6b17f64b7f5e67f5827f51e7f4bc7f4597f3f87f3977f33,
        0x77f2d87f2797f21b7f1bd7f1607f1047f0a97f04e7eff37ef997ef407eee77ee,
        0x8f7ee387ede17ed8a7ed347ecdf7ec8a7ec367ebe27eb8e7eb3c7eae97ea987e,
        0xa467e9f57e9a57e9557e9067e8b77e8687e81a7e7cd7e77f7e7337e6e67e69b7,
        0xe64f7e6047e5ba7e56f7e5267e4dc7e4937e44b7e4037e3bb7e3737e32c7e2e6,
        0x7e29f7e2597e2147e1cf7e18a7e1457e1017e0bd7e07a7e0377dff47dfb27df7,
        0x07df2e7deed7deab7de6b7de2a7ddea7ddaa7dd6b7dd2b7dced7dcae7dc707dc,
        0x327dbf47dbb67db797db3c7db007dac47da887da4c7da107d9d57d99a7d9607d,
        0x9257d8eb7d8b17d8787d83e7d8057d7cc7d7947d75c7d7237d6ec7d6b47d67d7,
        0xd6467d60f7d5d87d5a27d56b7d5367d5007d4ca7d4957d4607d42b7d3f77d3c2,
        0x7d38e7d35a7d3277d2f37d2c07d28d7d25a7d2277d1f57d1c27d1907d15f7d12,
        0xd7d0fb7d0ca7d0997d0687d0387d0077cfd77cfa77cf777cf477cf187cee87ce,
        0xb97ce8a7ce5b7ce2d7cdfe7cdd07cda27cd747cd467cd197cceb7ccbe7cc917c,
        0xc647cc377cc0b7cbde7cbb27cb867cb5a7cb2e7cb037cad77caac7ca817ca567,
        0xca2b7ca017c9d67c9ac7c9827c9587c92e7c9047c8db7c8b17c8887c85f7c836,
        0x7c80d7c7e47c7bc7c7937c76b7c7437c71b7c6f37c6cb7c6a47c67c7c6557c62,
        0xe7c6077c5e07c5b97c5927c56c7c5467c51f7c4f97c4d37c4ad7c4887c4627c4,
        0x3c7c4177c3f27c3cd7c3a87c3837c35e7c33a7c3157c2f17c2cc7c2a87c2847c,
        0x2607c23d7c2197c1f57c1d27c1af7c18b7c1687c1457c1227c1007c0dd7c0bb7,
        0xc0987c0767c0547c0327c0107bfee7bfcc7bfaa7bf897bf677bf467bf257bf03,
        0x7bee27bec27bea17be807be5f7be3f7be1e7bdfe7bdde7bdbe7bd9e7bd7e7bd5,
        0xe7bd3e7bd1f7bcff7bce07bcc07bca17bc827bc637bc447bc257bc067bbe87bb,
        0xc97bbab7bb8c7bb6e7bb507bb327bb147baf67bad87baba7ba9c7ba7f7ba617b,
        0xa447ba277ba097b9ec7b9cf7b9b27b9957b9797b95c7b93f7b9237b9067b8ea7,
        0xb8ce7b8b17b8957b8797b85d7b8417b8267b80a7b7ee7b7d37b7b77b79c7b781,
        0x7b7657b74a7b72f7b7147b6f97b6de7b6c47b6a97b68e7b6747b6597b63f7b62,
        0x57b60b7b5f07b5d67b5bc7b5a27b5897b56f7b5557b53c7b5227b5097b4ef7b4,
        0xd67b4bd7b4a37b48a7b4717b4587b43f7b4277b40e7b3f57b3dd7b3c47b3ab7b,
        0x3937b37b7b3627b34a7b3327b31a7b3027b2ea7b2d27b2bb7b2a37b28b7b2747,
        0xb25c7b2457b22d7b2167b1ff7b1e87b1d07b1b97b1a27b18b7b1757b15e7b147,
        0x7b1307b11a7b1037b0ed7b0d67b0c07b0aa7b0937b07d7b0677b0517b03b7b02,
        0x57b00f7affa7afe47afce7afb97afa37af8e7af787af637af4d7af387af237af,
        0x0e7aef97aee47aecf7aeba7aea57ae907ae7c7ae677ae527ae3e7ae297ae157a,
        0xe017adec7add87adc47adb07ad9c7ad887ad747ad607ad4c7ad387ad247ad117,
        0xacfd7ace97acd67acc27acaf7ac9c7ac887ac757ac627ac4f7ac3c7ac297ac16,
        0x7ac037abf07abdd7abca7abb87aba57ab927ab807ab6d7ab5b7ab487ab367ab2,
        0x47ab127aaff7aaed7aadb7aac97aab77aaa57aa937aa827aa707aa5e7aa4c7aa,
        0x3b7aa297aa187aa067a9f57a9e37a9d27a9c17a9b07a99e7a98d7a97c7a96b7a,
        0x95a7a9497a9387a9287a9177a9067a8f57a8e57a8d47a8c47a8b37a8a37a8927,
        0xa8827a8727a8627a8517a8417a8317a8217a8117a8017a7f17a7e17a7d17a7c2,
        0x7a7b27a7a27a7937a7837a7747a7647a7557a7457a7367a7277a7177a7087a6f,
        0x97a6ea7a6db7a6cc7a6bd7a6ae7a69f7a6907a6817a6727a6647a6557a6467a6,
        0x387a6297a61b7a60c7a5fe7a5f07a5e17a5d37a5c57a5b77a5a87a59a7a58c7a,
        0x57e7a5707a5627a5557a5477a5397a52b7a51e7a5107a5027a4f57a4e77a4da7,
        0xa4cc7a4bf7a4b17a4a47a4977a48a7a47c7a46f7a4627a4557a4487a43b7a42e,
        0x7a4217a4157a4087a3fb7a3ee7a3e27a3d57a3c87a3bc7a3af7a3a37a3967a38,
        0xa7a37e7a3717a3657a3597a34d7a3417a3357a3287a31c7a3107a3057a2f97a2,
        0xed7a2e17a2d57a2ca7a2be7a2b27a2a77a29b7a2907a2847a2797a26d7a2627a,
        0x2577a24b7a2407a2357a22a7a21f7a2147a2087a1fd7a1f37a1e87a1dd7a1d27,
        0xa1c77a1bc7a1b27a1a77a19c7a1927a1877a17d7a1727a1687a15d7a1537a149,
        0x7a13e7a1347a12a7a1207a1167a10c7a1027a0f87a0ee7a0e47a0da7a0d07a0c,
        0x67a0bc7a0b37a0a97a09f7a0967a08c7a0837a0797a0707a0667a05d7a0547a0,
        0x4a7a0417a0387a02f7a0267a01c7a0137a00a7a00179ff879ff079fe779fde79,
        0xfd579fcc79fc479fbb79fb279faa79fa179f9979f9079f8879f7f79f7779f6f7,
        0x9f6679f5e79f5679f4e79f4679f3d79f3579f2d79f2579f1d79f1679f0e79f06,
        0x79efe79ef679eef79ee779edf79ed879ed079ec979ec179eba79eb279eab79ea,
        0x479e9c79e9579e8e79e8779e8079e7979e7179e6a79e6379e5d79e5679e4f79e,
        0x4879e4179e3a79e3479e2d79e2679e2079e1979e1379e0c79e0679dff79df979,
        0xdf379dec79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa7,
        0x9da479d9e79d9879d9379d8d79d8779d8279d7c79d7779d7179d6c79d6779d61,
        0x79d5c79d5779d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1579d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379cce79cca79cc679cc279cbe79cba79cb679cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5a79c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bf785bd385b8a85b2085a94859eb859268584685750856468552a85400852c,
        0xa851898503f84ef084d9d84c4684aee849958483c846e48458f8443b842ea841,
        0x9c8405283f0b83dc983c8a83b4f83a1a838e8837bb836928356d8344d8333183,
        0x2198310682ff682eeb82de482ce082be182ae5829ed828f9828088271a826308,
        0x254a8246682386822a9821cf820f88202481f5381e8481db881cef81c2981b65,
        0x81aa3819e4819278186d817b4816ff8164b81599814ea8143c81391812e78123,
        0xf8119a810f68105380fb380f1480e7880ddc80d4280caa80c1480b7f80aeb80a,
        0x59809c98093a808ac80820807958070b80683805fc80576804f18046e803eb80,
        0x36a802eb8026c801ee80172800f68007c800027ff8a7ff137fe9c7fe277fdb37,
        0xfd3f7fccd7fc5b7fbea7fb7a7fb0c7fa9d7fa307f9c47f9587f8ee7f8847f81b,
        0x7f7b27f74b7f6e47f67e7f6187f5b47f5507f4ed7f48a7f4297f3c77f3677f30,
        0x77f2a87f24a7f1ec7f18f7f1327f0d67f07b7f0207efc67ef6c7ef137eebb7ee,
        0x637ee0c7edb57ed5f7ed097ecb47ec607ec0c7ebb87eb657eb127eac07ea6f7e,
        0xa1e7e9cd7e97d7e92d7e8de7e88f7e8417e7f37e7a67e7597e70d7e6c07e6757,
        0xe62a7e5df7e5947e54a7e5017e4b87e46f7e4277e3df7e3977e3507e3097e2c2,
        0x7e27c7e2377e1f17e1ac7e1687e1237e0df7e09c7e0587e0157dfd37df917df4,
        0xf7df0d7decc7de8b7de4a7de0a7ddca7dd8a7dd4b7dd0c7dccd7dc8f7dc517dc,
        0x137dbd57db987db5b7db1e7dae27daa67da6a7da2e7d9f37d9b87d97d7d9427d,
        0x9087d8ce7d8947d85b7d8227d7e97d7b07d7787d73f7d7077d6d07d6987d6617,
        0xd62a7d5f37d5bd7d5877d5507d51b7d4e57d4b07d47b7d4467d4117d3dc7d3a8,
        0x7d3747d3407d30d7d2d97d2a67d2737d2407d20e7d1dc7d1a97d1777d1467d11,
        0x47d0e37d0b27d0817d0507d01f7cfef7cfbf7cf8f7cf5f7cf2f7cf007ced17ce,
        0xa27ce737ce447ce157cde77cdb97cd8b7cd5d7cd2f7cd027ccd57cca77cc7a7c,
        0xc4e7cc217cbf57cbc87cb9c7cb707cb447cb197caed7cac27ca977ca6c7ca417,
        0xca167c9eb7c9c17c9977c96d7c9437c9197c8ef7c8c67c89c7c8737c84a7c821,
        0x7c7f97c7d07c7a77c77f7c7577c72f7c7077c6df7c6b77c6907c6697c6417c61,
        0xa7c5f37c5cc7c5a67c57f7c5597c5327c50c7c4e67c4c07c49a7c4757c44f7c4,
        0x2a7c4047c3df7c3ba7c3957c3717c34c7c3277c3037c2df7c2ba7c2967c2727c,
        0x24e7c22b7c2077c1e47c1c07c19d7c17a7c1577c1347c1117c0ee7c0cc7c0a97,
        0xc0877c0657c0437c0217bfff7bfdd7bfbb7bf997bf787bf577bf357bf147bef3,
        0x7bed27beb17be907be707be4f7be2f7be0e7bdee7bdce7bdae7bd8e7bd6e7bd4,
        0xe7bd2e7bd0f7bcef7bcd07bcb17bc927bc727bc537bc357bc167bbf77bbd87bb,
        0xba7bb9b7bb7d7bb5f7bb417bb237bb057bae77bac97baab7ba8e7ba707ba537b,
        0xa357ba187b9fb7b9de7b9c17b9a47b9877b96a7b94e7b9317b9157b8f87b8dc7,
        0xb8c07b8a37b8877b86b7b84f7b8347b8187b7fc7b7e17b7c57b7aa7b78e7b773,
        0x7b7587b73d7b7227b7077b6ec7b6d17b6b67b69c7b6817b6677b64c7b6327b61,
        0x87b5fe7b5e37b5c97b5af7b5967b57c7b5627b5487b52f7b5157b4fc7b4e27b4,
        0xc97b4b07b4977b47e7b4657b44c7b4337b41a7b4017b3e97b3d07b3b87b39f7b,
        0x3877b36f7b3567b33e7b3267b30e7b2f67b2de7b2c67b2af7b2977b27f7b2687,
        0xb2507b2397b2227b20a7b1f37b1dc7b1c57b1ae7b1977b1807b1697b1527b13c,
        0x7b1257b10e7b0f87b0e27b0cb7b0b57b09f7b0887b0727b05c7b0467b0307b01,
        0xa7b0057afef7afd97afc37afae7af987af837af6d7af587af437af2e7af187af,
        0x037aeee7aed97aec47aeb07ae9b7ae867ae717ae5d7ae487ae347ae1f7ae0b7a,
        0xdf67ade27adce7adba7ada67ad927ad7e7ad6a7ad567ad427ad2e7ad1a7ad077,
        0xacf37ace07accc7acb97aca57ac927ac7f7ac6c7ac587ac457ac327ac1f7ac0c,
        0x7abf97abe67abd47abc17abae7ab9c7ab897ab777ab647ab527ab3f7ab2d7ab1,
        0xb7ab087aaf67aae47aad27aac07aaae7aa9c7aa8a7aa797aa677aa557aa447aa,
        0x327aa207aa0f7a9fd7a9ec7a9db7a9c97a9b87a9a77a9967a9857a9747a9637a,
        0x9527a9417a9307a91f7a90e7a8fe7a8ed7a8dd7a8cc7a8bb7a8ab7a89b7a88a7,
        0xa87a7a86a7a8597a8497a8397a8297a8197a8097a7f97a7e97a7d97a7ca7a7ba,
        0x7a7aa7a79a7a78b7a77b7a76c7a75c7a74d7a73e7a72e7a71f7a7107a7007a6f,
        0x17a6e27a6d37a6c47a6b57a6a67a6977a6897a67a7a66b7a65c7a64e7a63f7a6,
        0x317a6227a6147a6057a5f77a5e87a5da7a5cc7a5be7a5b07a5a17a5937a5857a,
        0x5777a5697a55b7a54e7a5407a5327a5247a5177a5097a4fb7a4ee7a4e07a4d37,
        0xa4c67a4b87a4ab7a49e7a4907a4837a4767a4697a45c7a44f7a4427a4357a428,
        0x7a41b7a40e7a4017a3f57a3e87a3db7a3cf7a3c27a3b67a3a97a39d7a3907a38,
        0x47a3787a36b7a35f7a3537a3477a33b7a32e7a3227a3167a30b7a2ff7a2f37a2,
        0xe77a2db7a2cf7a2c47a2b87a2ac7a2a17a2957a28a7a27e7a2737a2687a25c7a,
        0x2517a2467a23a7a22f7a2247a2197a20e7a2037a1f87a1ed7a1e27a1d77a1cd7,
        0xa1c27a1b77a1ac7a1a27a1977a18c7a1827a1777a16d7a1637a1587a14e7a144,
        0x7a1397a12f7a1257a11b7a1117a1077a0fd7a0f37a0e97a0df7a0d57a0cb7a0c,
        0x17a0b87a0ae7a0a47a09b7a0917a0877a07e7a0747a06b7a0627a0587a04f7a0,
        0x467a03c7a0337a02a7a0217a0187a00f7a00679ffd79ff479feb79fe279fd979,
        0xfd179fc879fbf79fb779fae79fa579f9d79f9479f8c79f8379f7b79f7379f6a7,
        0x9f6279f5a79f5279f4a79f4279f3979f3179f2979f2179f1a79f1279f0a79f02,
        0x79efa79ef279eeb79ee379edc79ed479ecc79ec579ebd79eb679eaf79ea779ea,
        0x079e9979e9279e8a79e8379e7c79e7579e6e79e6779e6079e5979e5279e4b79e,
        0x4579e3e79e3779e3079e2a79e2379e1d79e1679e0f79e0979e0379dfc79df679,
        0xdf079de979de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da179d9b79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5e,
        0x79d5979d5479d4f79d4a79d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xd79d1879d1379d0e79d0a79d0579d0079cfc79cf779cf379cee79cea79ce679c,
        0xe179cdd79cd979cd579cd179ccc79cc879cc479cc079cbc79cb879cb579cb179,
        0xcad79ca979ca579ca279c9e79c9a79c9779c9379c9079c8c79c8979c8679c827,
        0x9c7f79c7c79c7979c7579c7279c6f79c6c79c6979c6679c6379c6179c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4879c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 247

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
        checkHeight grid (reachTick 199 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P247
