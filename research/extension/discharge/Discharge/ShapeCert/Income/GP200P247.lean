import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf085bc085b7185b0485a7b859d98591c8584b857658566d855658545,
        0x18533185207850d584f9e84e6284d2384be184a9e8495b84818846d784596844,
        0x578431c841e3840ad83f7983e4a83d1e83bf683ad1839b1838948377b8366683,
        0x554834478333d83237831348303682f3b82e4382d4f82c5f82b7182a87829a08,
        0x28bd827dc826ff826248254c82478823a6822d78220a821408207981fb481ef2,
        0x81e3281d7481cb981c0081b4981a95819e28193281883817d78172d81684815d,
        0xd8153981496813f481355812b78121b81181810e88105080fbb80f2680e9480e,
        0x0280d7380ce480c5780bcb80b4180ab880a30809a980924808a08081d8079c80,
        0x71b8069c8061d805a080524804a98042f803b68033e802c780251801dc801688,
        0x00f580083800127ffa27ff327fec47fe567fde97fd7d7fd127fca87fc3e7fbd5,
        0x7fb6d7fb067faa07fa3a7f9d57f9717f90d7f8aa7f8487f7e67f7867f7267f6c,
        0x67f6677f6097f5ac7f54f7f4f27f4977f43c7f3e17f3877f32e7f2d57f27d7f2,
        0x267f1cf7f1787f1227f0cd7f0787f0237efd07ef7c7ef2a7eed77ee857ee347e,
        0xde37ed937ed437ecf47eca57ec567ec087ebba7eb6d7eb217ead47ea887ea3d7,
        0xe9f27e9a77e95d7e9137e8ca7e8817e8397e7f07e7a97e7617e71a7e6d47e68d,
        0x7e6477e6027e5bd7e5787e5337e4ef7e4ab7e4687e4257e3e27e3a07e35e7e31,
        0xc7e2db7e29a7e2597e2187e1d87e1987e1597e11a7e0db7e09c7e05e7e0207df,
        0xe27dfa57df687df2b7deee7deb27de767de3b7ddff7ddc47dd897dd4e7dd147d,
        0xcda7dca07dc677dc2d7dbf47dbbc7db837db4b7db137dadb7daa37da6c7da357,
        0xd9fe7d9c87d9917d95b7d9257d8ef7d8ba7d8857d8507d81b7d7e77d7b27d77e,
        0x7d74a7d7177d6e37d6b07d67d7d64a7d6177d5e57d5b37d5817d54f7d51d7d4e,
        0xc7d4bb7d48a7d4597d4287d3f87d3c87d3987d3687d3387d3097d2d97d2aa7d2,
        0x7b7d24c7d21e7d1ef7d1c17d1937d1657d1387d10a7d0dd7d0b07d0837d0567d,
        0x0297cffd7cfd07cfa47cf787cf4c7cf217cef57ceca7ce9e7ce737ce497ce1e7,
        0xcdf37cdc97cd9f7cd747cd4a7cd217ccf77cccd7cca47cc7b7cc527cc297cc00,
        0x7cbd77cbaf7cb867cb5e7cb367cb0e7cae67cabf7ca977ca707ca497ca217c9f,
        0xb7c9d47c9ad7c9867c9607c93a7c9137c8ed7c8c77c8a27c87c7c8567c8317c8,
        0x0c7c7e67c7c17c79c7c7787c7537c72e7c70a7c6e67c6c17c69d7c6797c6567c,
        0x6327c60e7c5eb7c5c77c5a47c5817c55e7c53b7c5187c4f57c4d37c4b07c48e7,
        0xc46c7c44a7c4287c4067c3e47c3c27c3a07c37f7c35e7c33c7c31b7c2fa7c2d9,
        0x7c2b87c2977c2777c2567c2367c2157c1f57c1d57c1b57c1957c1757c1557c13,
        0x67c1167c0f67c0d77c0b87c0997c07a7c05b7c03c7c01d7bffe7bfe07bfc17bf,
        0xa37bf847bf667bf487bf2a7bf0c7beee7bed07beb27be957be777be5a7be3c7b,
        0xe1f7be027bde57bdc87bdab7bd8e7bd717bd557bd387bd1c7bcff7bce37bcc77,
        0xbcab7bc8f7bc737bc577bc3b7bc1f7bc037bbe87bbcc7bbb17bb967bb7a7bb5f,
        0x7bb447bb297bb0e7baf37bad97babe7baa37ba897ba6e7ba547ba397ba1f7ba0,
        0x57b9eb7b9d17b9b77b99d7b9837b96a7b9507b9367b91d7b9037b8ea7b8d17b8,
        0xb87b89f7b8857b86c7b8547b83b7b8227b8097b7f17b7d87b7c07b7a77b78f7b,
        0x7767b75e7b7467b72e7b7167b6fe7b6e67b6ce7b6b77b69f7b6877b6707b6587,
        0xb6417b62a7b6127b5fb7b5e47b5cd7b5b67b59f7b5887b5717b55a7b5447b52d,
        0x7b5177b5007b4ea7b4d37b4bd7b4a77b4917b47a7b4647b44e7b4387b4237b40,
        0xd7b3f77b3e17b3cc7b3b67b3a17b38b7b3767b3607b34b7b3367b3217b30c7b2,
        0xf77b2e27b2cd7b2b87b2a37b28e7b27a7b2657b2517b23c7b2287b2137b1ff7b,
        0x1eb7b1d67b1c27b1ae7b19a7b1867b1727b15e7b14b7b1377b1237b10f7b0fc7,
        0xb0e87b0d57b0c17b0ae7b09b7b0877b0747b0617b04e7b03b7b0287b0157b002,
        0x7afef7afdc7afca7afb77afa47af927af7f7af6d7af5a7af487af367af247af1,
        0x17aeff7aeed7aedb7aec97aeb77aea57ae937ae827ae707ae5e7ae4d7ae3b7ae,
        0x297ae187ae067adf57ade47add27adc17adb07ad9f7ad8e7ad7d7ad6c7ad5b7a,
        0xd4a7ad397ad287ad187ad077acf67ace67acd57acc57acb47aca47ac937ac837,
        0xac737ac637ac527ac427ac327ac227ac127ac027abf27abe37abd37abc37abb3,
        0x7aba47ab947ab857ab757ab667ab567ab477ab377ab287ab197ab0a7aafb7aae,
        0xb7aadc7aacd7aabe7aab07aaa17aa927aa837aa747aa667aa577aa487aa3a7aa,
        0x2b7aa1d7aa0e7aa007a9f27a9e37a9d57a9c77a9b97a9ab7a99d7a98f7a9817a,
        0x9737a9657a9577a9497a93b7a92e7a9207a9127a9057a8f77a8ea7a8dc7a8cf7,
        0xa8c17a8b47a8a77a89a7a88c7a87f7a8727a8657a8587a84b7a83e7a8317a824,
        0x7a8177a80b7a7fe7a7f17a7e57a7d87a7cb7a7bf7a7b27a7a67a7997a78d7a78,
        0x17a7757a7687a75c7a7507a7447a7387a72c7a7207a7147a7087a6fc7a6f07a6,
        0xe47a6d97a6cd7a6c17a6b67a6aa7a69e7a6937a6887a67c7a6717a6657a65a7a,
        0x64f7a6447a6387a62d7a6227a6177a60c7a6017a5f67a5eb7a5e07a5d67a5cb7,
        0xa5c07a5b57a5ab7a5a07a5957a58b7a5807a5767a56c7a5617a5577a54d7a542,
        0x7a5387a52e7a5247a51a7a50f7a5057a4fb7a4f27a4e87a4de7a4d47a4ca7a4c,
        0x07a4b77a4ad7a4a37a49a7a4907a4877a47d7a4747a46a7a4617a4587a44e7a4,
        0x457a43c7a4337a42a7a4207a4177a40e7a4057a3fc7a3f47a3eb7a3e27a3d97a,
        0x3d07a3c87a3bf7a3b67a3ae7a3a57a39d7a3947a38c7a3837a37b7a3737a36a7,
        0xa3627a35a7a3527a34a7a3427a3397a3317a3297a3227a31a7a3127a30a7a302,
        0x7a2fa7a2f37a2eb7a2e37a2dc7a2d47a2cd7a2c57a2be7a2b67a2af7a2a87a2a,
        0x07a2997a2927a28b7a2847a27d7a2757a26e7a2677a2617a25a7a2537a24c7a2,
        0x457a23e7a2387a2317a22a7a2247a21d7a2177a2107a20a7a2037a1fd7a1f77a,
        0x1f07a1ea7a1e47a1de7a1d87a1d17a1cb7a1c57a1bf7a1b97a1b37a1ae7a1a87,
        0xa1a27a19c7a1977a1917a18b7a1867a1807a17b7a1757a1707a16a7a1657a15f,
        0x7a15a7a1557a1507a14b7a1457a1407a13b7a1367a1317a12c7a1277a1237a11,
        0xe7a1197a1147a10f7a10b7a1067a1027a0fd7a0f87a0f47a0f07a0eb7a0e77a0,
        0xe27a0de7a0da7a0d67a0d27a0cd7a0c97a0c57a0c17a0bd7a0b97a0b67a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09c7a0987a0947a0917a08d7a08a7a0877a0837,
        0xa0807a07d7a07a7a0767a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bf885bd885b9985b3b85abf85a2a8597a858b3857d7856e8855e8854da853b,
        0xf8529a8516c8503884efe84dc084c8084b3d849fa848b88477684634844f5843,
        0xb88427d841468401183ee083db283c8883b6283a408392183806836ef835dc83,
        0x4cc833c1832b9831b4830b482fb782ebe82dc882cd682be782afb82a138292d8,
        0x284b8276c82691825b7824e18240e8233d82270821a4820dc8201681f5281e91,
        0x81dd281d1681c5c81ba481aee81a3b81989818da8182d81781816d8816308158,
        0xb814e781445813a48130681269811cd811348109c8100580f7080edd80e4b80d,
        0xba80d2b80c9d80c1180b8680afc80a74809ec80966808e28085e807dc8075b80,
        0x6db8065c805de80562804e68046c803f28037a803038028c80217801a28012f8,
        0x00bc8004a7ffda7ff6a7fefb7fe8d7fe1f7fdb37fd477fcdd7fc737fc0a7fba1,
        0x7fb3a7fad37fa6d7fa077f9a37f93f7f8db7f8797f8177f7b67f7557f6f67f69,
        0x77f6387f5da7f57d7f5207f4c47f4697f40e7f3b47f35b7f3027f2a97f2517f1,
        0xfa7f1a37f14d7f0f77f0a27f04e7eff97efa67ef537ef007eeae7ee5d7ee0c7e,
        0xdbb7ed6b7ed1b7eccc7ec7d7ec2f7ebe17eb947eb477eafa7eaae7ea637ea177,
        0xe9cd7e9827e9387e8ef7e8a57e85d7e8147e7cc7e7857e73e7e6f77e6b07e66a,
        0x7e6247e5df7e59a7e5557e5117e4cd7e48a7e4467e4047e3c17e37f7e33d7e2f,
        0xb7e2ba7e2797e2397e1f87e1b87e1797e1397e0fa7e0bc7e07d7e03f7e0017df,
        0xc47df867df497df0d7ded07de947de587de1d7dde17dda67dd6c7dd317dcf77d,
        0xcbd7dc837dc4a7dc117dbd87db9f7db677db2f7daf77dabf7da887da507da197,
        0xd9e37d9ac7d9767d9407d90a7d8d57d89f7d86a7d8357d8017d7cc7d7987d764,
        0x7d7307d6fd7d6c97d6967d6637d6317d5fe7d5cc7d59a7d5687d5367d5057d4d,
        0x37d4a27d4717d4417d4107d3e07d3b07d3807d3507d3207d2f17d2c27d2937d2,
        0x647d2357d2077d1d87d1aa7d17c7d14e7d1217d0f37d0c67d0997d06c7d03f7d,
        0x0137cfe67cfba7cf8e7cf627cf367cf0b7cedf7ceb47ce897ce5e7ce337ce087,
        0xcdde7cdb47cd897cd5f7cd357cd0c7cce27ccb97cc8f7cc667cc3d7cc147cbec,
        0x7cbc37cb9b7cb727cb4a7cb227cafa7cad37caab7ca847ca5c7ca357ca0e7c9e,
        0x77c9c07c99a7c9737c94d7c9267c9007c8da7c8b47c88f7c8697c8447c81e7c7,
        0xf97c7d47c7af7c78a7c7657c7417c71c7c6f87c6d37c6af7c68b7c6677c6447c,
        0x6207c5fc7c5d97c5b67c5927c56f7c54c7c5297c5077c4e47c4c27c49f7c47d7,
        0xc45b7c4397c4177c3f57c3d37c3b17c3907c36e7c34d7c32c7c30a7c2e97c2c9,
        0x7c2a87c2877c2667c2467c2257c2057c1e57c1c57c1a57c1857c1657c1457c12,
        0x67c1067c0e77c0c77c0a87c0897c06a7c04b7c02c7c00e7bfef7bfd07bfb27bf,
        0x937bf757bf577bf397bf1b7befd7bedf7bec17bea47be867be697be4b7be2e7b,
        0xe117bdf47bdd67bdba7bd9d7bd807bd637bd477bd2a7bd0e7bcf17bcd57bcb97,
        0xbc9d7bc817bc657bc497bc2d7bc117bbf67bbda7bbbf7bba37bb887bb6d7bb52,
        0x7bb377bb1c7bb017bae67bacb7bab07ba967ba7b7ba617ba477ba2c7ba127b9f,
        0x87b9de7b9c47b9aa7b9907b9767b95d7b9437b92a7b9107b8f77b8dd7b8c47b8,
        0xab7b8927b8797b8607b8477b82e7b8167b7fd7b7e47b7cc7b7b37b79b7b7837b,
        0x76a7b7527b73a7b7227b70a7b6f27b6da7b6c27b6ab7b6937b67c7b6647b64d7,
        0xb6357b61e7b6077b5f07b5d87b5c17b5aa7b5937b57d7b5667b54f7b5387b522,
        0x7b50b7b4f57b4de7b4c87b4b27b49c7b4857b46f7b4597b4437b42d7b4187b40,
        0x27b3ec7b3d67b3c17b3ab7b3967b3807b36b7b3567b3417b32b7b3167b3017b2,
        0xec7b2d77b2c27b2ae7b2997b2847b26f7b25b7b2467b2327b21d7b2097b1f57b,
        0x1e17b1cc7b1b87b1a47b1907b17c7b1687b1547b1417b12d7b1197b1067b0f27,
        0xb0df7b0cb7b0b87b0a47b0917b07e7b06b7b0587b0447b0317b01e7b00c7aff9,
        0x7afe67afd37afc07afae7af9b7af897af767af647af517af3f7af2d7af1a7af0,
        0x87aef67aee47aed27aec07aeae7ae9c7ae8a7ae797ae677ae557ae447ae327ae,
        0x217ae0f7adfe7adec7addb7adca7adb97ada77ad967ad857ad747ad637ad527a,
        0xd427ad317ad207ad0f7acff7acee7acdd7accd7acbc7acac7ac9c7ac8b7ac7b7,
        0xac6b7ac5a7ac4a7ac3a7ac2a7ac1a7ac0a7abfa7abea7abdb7abcb7abbb7abab,
        0x7ab9c7ab8c7ab7d7ab6d7ab5e7ab4e7ab3f7ab307ab217ab117ab027aaf37aae,
        0x47aad57aac67aab77aaa87aa997aa8a7aa7c7aa6d7aa5e7aa507aa417aa337aa,
        0x247aa167aa077a9f97a9eb7a9dc7a9ce7a9c07a9b27a9a47a9967a9887a97a7a,
        0x96c7a95e7a9507a9427a9357a9277a9197a90c7a8fe7a8f07a8e37a8d67a8c87,
        0xa8bb7a8ad7a8a07a8937a8867a8797a86c7a85f7a8517a8457a8387a82b7a81e,
        0x7a8117a8047a7f87a7eb7a7de7a7d27a7c57a7b97a7ac7a7a07a7937a7877a77,
        0xb7a76e7a7627a7567a74a7a73e7a7327a7267a71a7a70e7a7027a6f67a6ea7a6,
        0xde7a6d37a6c77a6bb7a6b07a6a47a6997a68d7a6827a6767a66b7a6607a6547a,
        0x6497a63e7a6337a6287a61d7a6127a6077a5fc7a5f17a5e67a5db7a5d07a5c57,
        0xa5bb7a5b07a5a57a59b7a5907a5867a57b7a5717a5667a55c7a5527a5477a53d,
        0x7a5337a5297a51f7a5157a50a7a5007a4f77a4ed7a4e37a4d97a4cf7a4c57a4b,
        0xb7a4b27a4a87a49f7a4957a48b7a4827a4787a46f7a4667a45c7a4537a44a7a4,
        0x407a4377a42e7a4257a41c7a4137a40a7a4017a3f87a3ef7a3e67a3dd7a3d57a,
        0x3cc7a3c37a3bb7a3b27a3a97a3a17a3987a3907a3887a37f7a3777a36f7a3667,
        0xa35e7a3567a34e7a3467a33e7a3357a32d7a3267a31e7a3167a30e7a3067a2fe,
        0x7a2f77a2ef7a2e77a2e07a2d87a2d07a2c97a2c27a2ba7a2b37a2ab7a2a47a29,
        0xd7a2967a28e7a2877a2807a2797a2727a26b7a2647a25d7a2567a24f7a2497a2,
        0x427a23b7a2347a22e7a2277a2207a21a7a2137a20d7a2077a2007a1fa7a1f37a,
        0x1ed7a1e77a1e17a1db7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b17a1ab7a1a57,
        0xa19f7a1997a1947a18e7a1887a1837a17d7a1787a1727a16d7a1677a1627a15d,
        0x7a1587a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1177a1127a10d7a1087a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cb7a0c77a0c37a0bf7a0bb7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0317a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 247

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
        checkHeight grid (reachTick 200 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P247
