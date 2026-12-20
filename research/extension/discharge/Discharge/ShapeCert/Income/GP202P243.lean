import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bf984be584bc484b9684b5b84b1584ac184a63849fa84987849098488,
        0x3847f48475d846be846198456e844bd844078434c8428e841cc841078403f83f,
        0x7583ea983ddc83d0d83c3d83b6d83a9c839cb838fa8382a837598368a835bb83,
        0x4ed834208335383288831be830f68302e82f6882ea482de182d1f82c5f82ba08,
        0x2ae382a288296e828b6827ff8274a82697825e58253582486823d98232e82284,
        0x821db821358208f81feb81f4981ea881e0981d6b81ccf81c3481b9a81b0281a6,
        0xb819d681942818af8181d8178d816fe81670815e481559814cf81446813be813,
        0x38812b28122e811ab81129810a88102880fa980f2b80eaf80e3380db880d3f80,
        0xcc680c4e80bd780b6180aec80a7880a058099280921808b080841807d2807638,
        0x06f68068a8061e805b380549804e0804778040f803a880342802dc8027780213,
        0x801af8014d800ea80089800287ffc87ff687ff097feab7fe4d7fdf07fd947fd3,
        0x87fcdc7fc827fc287fbce7fb757fb1d7fac57fa6d7fa177f9c17f96b7f9167f8,
        0xc17f86d7f8197f7c67f7737f7217f6cf7f67e7f62d7f5dd7f58d7f53e7f4ef7f,
        0x4a17f4537f4057f3b87f36b7f31f7f2d37f2887f23d7f1f27f1a87f15e7f1157,
        0xf0cc7f0847f03b7eff47efac7ef657ef1e7eed87ee927ee4d7ee077edc27ed7e,
        0x7ed3a7ecf67ecb27ec6f7ec2c7ebea7eba87eb667eb257eae37eaa37ea627ea2,
        0x27e9e27e9a27e9637e9247e8e57e8a77e8697e82b7e7ee7e7b17e7747e7377e6,
        0xfb7e6bf7e6837e6477e60c7e5d17e5967e55c7e5227e4e87e4ae7e4757e43b7e,
        0x4027e3ca7e3917e3597e3217e2ea7e2b27e27b7e2447e20d7e1d77e1a17e16b7,
        0xe1357e0ff7e0ca7e0957e0607e02b7dff77dfc37df8f7df5b7df287def47dec1,
        0x7de8e7de5b7de297ddf67ddc47dd927dd617dd2f7dcfe7dccd7dc9c7dc6b7dc3,
        0xb7dc0a7dbda7dbaa7db7a7db4b7db1b7daec7dabd7da8e7da607da317da037d9,
        0xd57d9a77d9797d94b7d91e7d8f17d8c37d8967d86a7d83d7d8117d7e47d7b87d,
        0x78c7d7617d7357d7097d6de7d6b37d6887d65d7d6337d6087d5de7d5b37d5897,
        0xd55f7d5367d50c7d4e37d4b97d4907d4677d43e7d4167d3ed7d3c47d39c7d374,
        0x7d34c7d3247d2fc7d2d57d2ad7d2867d25f7d2387d2117d1ea7d1c37d19d7d17,
        0x67d1507d12a7d1047d0de7d0b87d0937d06d7d0487d0227cffd7cfd87cfb37cf,
        0x8f7cf6a7cf457cf217cefd7ced97ceb57ce917ce6d7ce497ce267ce027cddf7c,
        0xdbc7cd997cd767cd537cd307cd0d7cceb7ccc87cca67cc847cc627cc407cc1e7,
        0xcbfc7cbda7cbb97cb977cb767cb557cb337cb127caf17cad17cab07ca8f7ca6f,
        0x7ca4e7ca2e7ca0e7c9ee7c9ce7c9ae7c98e7c96e7c94e7c92f7c9107c8f07c8d,
        0x17c8b27c8937c8747c8557c8367c8177c7f97c7da7c7bc7c79e7c77f7c7617c7,
        0x437c7257c7087c6ea7c6cc7c6af7c6917c6747c6567c6397c61c7c5ff7c5e27c,
        0x5c57c5a87c58c7c56f7c5527c5367c51a7c4fd7c4e17c4c57c4a97c48d7c4717,
        0xc4557c43a7c41e7c4027c3e77c3cc7c3b07c3957c37a7c35f7c3447c3297c30e,
        0x7c2f37c2d97c2be7c2a37c2897c26f7c2547c23a7c2207c2067c1ec7c1d27c1b,
        0x87c19e7c1857c16b7c1527c1387c11f7c1057c0ec7c0d37c0ba7c0a17c0887c0,
        0x6f7c0567c03d7c0257c00c7bff47bfdb7bfc37bfaa7bf927bf7a7bf627bf4a7b,
        0xf327bf1a7bf027beea7bed27bebb7bea37be8c7be747be5d7be467be2e7be177,
        0xbe007bde97bdd27bdbb7bda47bd8d7bd777bd607bd497bd337bd1c7bd067bcf0,
        0x7bcd97bcc37bcad7bc977bc817bc6b7bc557bc3f7bc297bc137bbfe7bbe87bbd,
        0x37bbbd7bba87bb927bb7d7bb687bb537bb3d7bb287bb137bafe7baea7bad57ba,
        0xc07baab7ba977ba827ba6d7ba597ba447ba307ba1c7ba077b9f37b9df7b9cb7b,
        0x9b77b9a37b98f7b97b7b9677b9547b9407b92c7b9197b9057b8f27b8de7b8cb7,
        0xb8b87b8a47b8917b87e7b86b7b8587b8457b8327b81f7b80c7b7fa7b7e77b7d4,
        0x7b7c27b7af7b79c7b78a7b7787b7657b7537b7417b72e7b71c7b70a7b6f87b6e,
        0x67b6d47b6c27b6b17b69f7b68d7b67b7b66a7b6587b6477b6357b6247b6127b6,
        0x017b5f07b5de7b5cd7b5bc7b5ab7b59a7b5897b5787b5677b5567b5457b5357b,
        0x5247b5137b5037b4f27b4e27b4d17b4c17b4b17b4a07b4907b4807b4707b45f7,
        0xb44f7b43f7b42f7b41f7b4107b4007b3f07b3e07b3d07b3c17b3b17b3a27b392,
        0x7b3837b3737b3647b3547b3457b3367b3277b3187b3087b2f97b2ea7b2db7b2c,
        0xc7b2be7b2af7b2a07b2917b2837b2747b2657b2577b2487b23a7b22b7b21d7b2,
        0x0f7b2007b1f27b1e47b1d67b1c77b1b97b1ab7b19d7b18f7b1817b1747b1667b,
        0x1587b14a7b13d7b12f7b1217b1147b1067b0f97b0eb7b0de7b0d17b0c37b0b67,
        0xb0a97b09c7b08e7b0817b0747b0677b05a7b04d7b0407b0347b0277b01a7b00d,
        0x7b0017aff47afe77afdb7afce7afc27afb57afa97af9d7af907af847af787af6,
        0xc7af607af537af477af3b7af2f7af237af177af0c7af007aef47aee87aedd7ae,
        0xd17aec57aeba7aeae7aea37ae977ae8c7ae807ae757ae6a7ae5f7ae537ae487a,
        0xe3d7ae327ae277ae1c7ae117ae067adfb7adf07ade57addb7add07adc57adbb7,
        0xadb07ada57ad9b7ad907ad867ad7b7ad717ad677ad5c7ad527ad487ad3e7ad33,
        0x7ad297ad1f7ad157ad0b7ad017acf77aced7ace47acda7acd07acc67acbd7acb,
        0x37aca97aca07ac967ac8d7ac837ac7a7ac717ac677ac5e7ac557ac4b7ac427ac,
        0x397ac307ac277ac1e7ac157ac0c7ac037abfa7abf17abe87abe07abd77abce7a,
        0xbc67abbd7abb47abac7aba37ab9b7ab937ab8a7ab827ab7a7ab717ab697ab617,
        0xab597ab517ab487ab407ab387ab307ab297ab217ab197ab117ab097ab017aafa,
        0x7aaf27aaea7aae37aadb7aad47aacc7aac57aabd7aab67aaaf7aaa87aaa07aa9,
        0x97aa927aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5a7aa537aa4c7aa467aa,
        0x3f7aa387aa317aa2b7aa247aa1e7aa177aa117aa0a7aa047a9fe7a9f77a9f17a,
        0x9eb7a9e57a9df7a9d87a9d27a9cc7a9c67a9c07a9ba7a9b57a9af7a9a97a9a37,
        0xa99d7a9987a9927a98c7a9877a9817a97c7a9767a9717a96c7a9667a9617a95c,
        0x7a9567a9517a94c7a9477a9427a93d7a9387a9337a92e7a9297a9247a91f7a91,
        0xb7a9167a9117a90c7a9087a9037a8ff7a8fa7a8f67a8f17a8ed7a8e97a8e47a8,
        0xe07a8dc7a8d87a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b47a8b07a,
        0x8ac7a8a87a8a57a8a17a89d7a89a7a8967a8937a88f7a88c7a8897a8857a8827,
        0xa87f7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85e7a85b,
        0x7a8587a8557a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfd84bef84bd584bad84b7884b3884aeb84a9284a2f849c084948848c68483,
        0xb847a88470d8466b845c38451584462843a9842ec8422c84169840a283fd983f,
        0x0e83e4283d7383ca483bd483b0383a338396283891837c1836f1836228355383,
        0x485833b9832ed83222831598309182fcb82f0582e4182d7f82cbe82bff82b418,
        0x2a85829ca829118285a827a4826f08263d8258c824dd8242f82383822d88222f,
        0x82187820e18203d81f9a81ef881e5881dba81d1d81c8181be781b4e81ab681a2,
        0x08198b818f881866817d581745816b78162a8159e815138148a814028137b812,
        0xf581270811ec8116a810e88106880fe880f6a80eed80e7180df580d7b80d0280,
        0xc8a80c1280b9c80b2680ab280a3e809cb80959808e880878808098079a8072d8,
        0x06c080654805e88057e80514804ab80443803dc803758030f802a980245801e1,
        0x8017e8011b800b9800587fff87ff987ff387feda7fe7c7fe1e7fdc27fd667fd0,
        0xa7fcaf7fc557fbfb7fba17fb497faf17fa997fa427f9ec7f9967f9407f8eb7f8,
        0x977f8437f7ef7f79d7f74a7f6f87f6a77f6567f6057f5b57f5667f5177f4c87f,
        0x47a7f42c7f3df7f3927f3457f2f97f2ae7f2627f2187f1cd7f1837f13a7f0f17,
        0xf0a87f05f7f0177efd07ef887ef427eefb7eeb57ee6f7ee2a7ede57eda07ed5c,
        0x7ed187ecd47ec917ec4e7ec0b7ebc97eb877eb457eb047eac37ea827ea427ea0,
        0x27e9c27e9837e9447e9057e8c67e8887e84a7e80c7e7cf7e7927e7557e7197e6,
        0xdc7e6a17e6657e6297e5ee7e5b37e5797e53f7e5057e4cb7e4917e4587e41f7e,
        0x3e67e3ae7e3757e33d7e3067e2ce7e2977e2607e2297e1f27e1bc7e1867e1507,
        0xe11a7e0e57e0b07e07b7e0467e0117dfdd7dfa97df757df417df0e7dedb7dea7,
        0x7de757de427de107dddd7ddab7dd7a7dd487dd177dce57dcb47dc837dc537dc2,
        0x27dbf27dbc27db927db637db337db047dad57daa67da777da487da1a7d9ec7d9,
        0xbe7d9907d9627d9347d9077d8da7d8ad7d8807d8537d8277d7fa7d7ce7d7a27d,
        0x7767d74b7d71f7d6f47d6c97d69e7d6737d6487d61d7d5f37d5c97d59e7d5747,
        0xd54b7d5217d4f77d4ce7d4a57d47c7d4537d42a7d4017d3d97d3b07d3887d360,
        0x7d3387d3107d2e97d2c17d29a7d2727d24b7d2247d1fd7d1d77d1b07d1897d16,
        0x37d13d7d1177d0f17d0cb7d0a57d0807d05a7d0357d0107cfeb7cfc67cfa17cf,
        0x7c7cf587cf337cf0f7ceeb7cec77cea37ce7f7ce5b7ce377ce147cdf07cdcd7c,
        0xdaa7cd877cd647cd417cd1f7ccfc7ccd97ccb77cc957cc737cc517cc2f7cc0d7,
        0xcbeb7cbc97cba87cb867cb657cb447cb237cb027cae17cac07caa07ca7f7ca5e,
        0x7ca3e7ca1e7c9fe7c9de7c9be7c99e7c97e7c95e7c93f7c91f7c9007c8e17c8c,
        0x17c8a27c8837c8647c8467c8277c8087c7ea7c7cb7c7ad7c78f7c7707c7527c7,
        0x347c7167c6f97c6db7c6bd7c6a07c6827c6657c6487c62b7c60d7c5f07c5d37c,
        0x5b77c59a7c57d7c5617c5447c5287c50b7c4ef7c4d37c4b77c49b7c47f7c4637,
        0xc4477c42c7c4107c3f57c3d97c3be7c3a37c3877c36c7c3517c3367c31b7c301,
        0x7c2e67c2cb7c2b17c2967c27c7c2627c2477c22d7c2137c1f97c1df7c1c57c1a,
        0xb7c1927c1787c15e7c1457c12b7c1127c0f97c0e07c0c67c0ad7c0947c07b7c0,
        0x637c04a7c0317c0187c0007bfe77bfcf7bfb67bf9e7bf867bf6e7bf567bf3e7b,
        0xf267bf0e7bef67bede7bec77beaf7be977be807be697be517be3a7be237be0c7,
        0xbdf47bddd7bdc67bdb07bd997bd827bd6b7bd557bd3e7bd287bd117bcfb7bce4,
        0x7bcce7bcb87bca27bc8c7bc767bc607bc4a7bc347bc1e7bc097bbf37bbdd7bbc,
        0x87bbb27bb9d7bb887bb727bb5d7bb487bb337bb1e7bb097baf47badf7baca7ba,
        0xb67baa17ba8c7ba787ba637ba4f7ba3a7ba267ba127b9fd7b9e97b9d57b9c17b,
        0x9ad7b9997b9857b9717b95e7b94a7b9367b9237b90f7b8fc7b8e87b8d57b8c17,
        0xb8ae7b89b7b8887b8757b8617b84e7b83b7b8297b8167b8037b7f07b7dd7b7cb,
        0x7b7b87b7a67b7937b7817b76e7b75c7b74a7b7387b7257b7137b7017b6ef7b6d,
        0xd7b6cb7b6b97b6a87b6967b6847b6737b6617b64f7b63e7b62c7b61b7b60a7b5,
        0xf87b5e77b5d67b5c57b5b47b5a27b5917b5807b5707b55f7b54e7b53d7b52c7b,
        0x51c7b50b7b4fb7b4ea7b4da7b4c97b4b97b4a87b4987b4887b4787b4677b4577,
        0xb4477b4377b4277b4177b4087b3f87b3e87b3d87b3c97b3b97b3a97b39a7b38a,
        0x7b37b7b36b7b35c7b34d7b33e7b32e7b31f7b3107b3017b2f27b2e37b2d47b2c,
        0x57b2b67b2a77b2997b28a7b27b7b26d7b25e7b24f7b2417b2327b2247b2167b2,
        0x077b1f97b1eb7b1dd7b1ce7b1c07b1b27b1a47b1967b1887b17b7b16d7b15f7b,
        0x1517b1437b1367b1287b11a7b10d7b0ff7b0f27b0e57b0d77b0ca7b0bd7b0af7,
        0xb0a27b0957b0887b07b7b06e7b0617b0547b0477b03a7b02d7b0207b0147b007,
        0x7affa7afee7afe17afd57afc87afbc7afaf7afa37af967af8a7af7e7af727af6,
        0x67af597af4d7af417af357af297af1d7af127af067aefa7aeee7aee27aed77ae,
        0xcb7aec07aeb47aea87ae9d7ae927ae867ae7b7ae6f7ae647ae597ae4e7ae437a,
        0xe377ae2c7ae217ae167ae0b7ae017adf67adeb7ade07add57adcb7adc07adb57,
        0xadab7ada07ad957ad8b7ad817ad767ad6c7ad617ad577ad4d7ad437ad397ad2e,
        0x7ad247ad1a7ad107ad067acfc7acf27ace97acdf7acd57accb7acc27acb87aca,
        0xe7aca57ac9b7ac927ac887ac7f7ac757ac6c7ac637ac597ac507ac477ac3e7ac,
        0x357ac2b7ac227ac197ac107ac077abff7abf67abed7abe47abdb7abd37abca7a,
        0xbc17abb97abb07aba87ab9f7ab977ab8e7ab867ab7e7ab757ab6d7ab657ab5d7,
        0xab557ab4d7ab447ab3c7ab347ab2c7ab257ab1d7ab157ab0d7ab057aafe7aaf6,
        0x7aaee7aae77aadf7aad87aad07aac97aac17aaba7aab27aaab7aaa47aa9d7aa9,
        0x57aa8e7aa877aa807aa797aa727aa6b7aa647aa5d7aa567aa507aa497aa427aa,
        0x3b7aa357aa2e7aa287aa217aa1b7aa147aa0e7aa077aa017a9fb7a9f47a9ee7a,
        0x9e87a9e27a9dc7a9d57a9cf7a9c97a9c37a9bd7a9b87a9b27a9ac7a9a67a9a07,
        0xa99b7a9957a98f7a98a7a9847a97f7a9797a9747a96e7a9697a9647a95e7a959,
        0x7a9547a94f7a9497a9447a93f7a93a7a9357a9307a92b7a9277a9227a91d7a91,
        0x87a9137a90f7a90a7a9067a9017a8fc7a8f87a8f47a8ef7a8eb7a8e67a8e27a8,
        0xde7a8da7a8d67a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b67a8b27a8ae7a,
        0x8aa7a8a67a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8807,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a859,
        0x7a8577a8547a8517a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 243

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
        checkHeight grid (reachTick 202 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P243
