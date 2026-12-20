import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863ea863a98633e862ab861f38611c8602385f1285de985cab85b5d85a0,
        0x48589f85732855bf85449852d18515984fe084e6984cf584b8584a18848ae847,
        0x49845e98448e84338841e68409b83f5483e1383cd783ba183a6e839418381a83,
        0x6f7835d9834bf833aa8329a8318e8308682f8382e8382d8882c9082b9d82aac8,
        0x29c0828d7827f28270f82630825558247c823a6822d482204821378206d81fa6,
        0x81ee181e1e81d5f81ca181be681b2d81a77819c38191181861817b3817088165,
        0xe815b6815108146c813ca8132a8128b811ee81153810b98102180f8b80ef680e,
        0x6380dd180d4180cb280c2480b9880b0d80a84809fc80975808ef8086b807e880,
        0x766806e580665805e78056a804ed80472803f88037f80307802908021a801a58,
        0x0131800be8004c7ffdb7ff6a7fefb7fe8c7fe1f7fdb27fd467fcdb7fc707fc07,
        0x7fb9e7fb367facf7fa697fa037f99e7f93a7f8d67f8737f8117f7b07f74f7f6e,
        0xf7f6907f6317f5d37f5767f5197f4bd7f4617f4067f3ac7f3527f2f97f2a07f2,
        0x487f1f17f19a7f1447f0ee7f0987f0447eff07ef9c7ef497eef67eea47ee527e,
        0xe017edb07ed607ed107ecc17ec727ec247ebd67eb887eb3b7eaef7eaa37ea577,
        0xea0c7e9c17e9767e92c7e8e37e8997e8517e8087e7c07e7787e7317e6ea7e6a4,
        0x7e65e7e6187e5d27e58d7e5497e5047e4c07e47d7e43a7e3f77e3b47e3727e33,
        0x07e2ee7e2ad7e26c7e22b7e1eb7e1ab7e16b7e12c7e0ed7e0ae7e0707e0327df,
        0xf47dfb67df797df3c7deff7dec37de877de4b7de0f7ddd47dd997dd5e7dd247d,
        0xcea7dcb07dc767dc3d7dc037dbca7db927db597db217dae97dab27da7a7da437,
        0xda0c7d9d57d99f7d9697d9337d8fd7d8c77d8927d85d7d8287d7f37d7bf7d78b,
        0x7d7577d7237d6ef7d6bc7d6897d6567d6237d5f17d5be7d58c7d55b7d5297d4f,
        0x77d4c67d4957d4647d4337d4037d3d27d3a27d3727d3437d3137d2e47d2b57d2,
        0x867d2577d2287d1fa7d1cb7d19d7d16f7d1417d1147d0e67d0b97d08c7d05f7d,
        0x0327d0067cfd97cfad7cf817cf557cf2a7cefe7ced27cea77ce7c7ce517ce267,
        0xcdfc7cdd17cda77cd7d7cd537cd297ccff7ccd67ccac7cc837cc5a7cc317cc08,
        0x7cbdf7cbb77cb8e7cb667cb3e7cb167caee7cac67ca9f7ca777ca507ca297ca0,
        0x27c9db7c9b47c98d7c9677c9417c91a7c8f47c8ce7c8a87c8837c85d7c8387c8,
        0x127c7ed7c7c87c7a37c77e7c7597c7357c7107c6ec7c6c87c6a37c67f7c65c7c,
        0x6387c6147c5f17c5cd7c5aa7c5877c5647c5417c51e7c4fb7c4d87c4b67c4947,
        0xc4717c44f7c42d7c40b7c3e97c3c77c3a67c3847c3637c3427c3207c2ff7c2de,
        0x7c2bd7c29c7c27c7c25b7c23b7c21a7c1fa7c1da7c1ba7c19a7c17a7c15a7c13,
        0xa7c11b7c0fb7c0dc7c0bc7c09d7c07e7c05f7c0407c0217c0037bfe47bfc57bf,
        0xa77bf897bf6a7bf4c7bf2e7bf107bef27bed47beb77be997be7b7be5e7be417b,
        0xe237be067bde97bdcc7bdaf7bd927bd757bd597bd3c7bd207bd037bce77bccb7,
        0xbcae7bc927bc767bc5a7bc3f7bc237bc077bbec7bbd07bbb57bb997bb7e7bb63,
        0x7bb487bb2d7bb127baf77badc7bac17baa77ba8c7ba727ba577ba3d7ba227ba0,
        0x87b9ee7b9d47b9ba7b9a07b9867b96d7b9537b93a7b9207b9077b8ed7b8d47b8,
        0xbb7b8a27b8887b86f7b8567b83e7b8257b80c7b7f37b7db7b7c27b7aa7b7927b,
        0x7797b7617b7497b7317b7197b7017b6e97b6d17b6b97b6a27b68a7b6727b65b7,
        0xb6447b62c7b6157b5fe7b5e67b5cf7b5b87b5a17b58b7b5747b55d7b5467b530,
        0x7b5197b5027b4ec7b4d67b4bf7b4a97b4937b47d7b4677b4517b43b7b4257b40,
        0xf7b3f97b3e47b3ce7b3b87b3a37b38d7b3787b3637b34d7b3387b3237b30e7b2,
        0xf97b2e47b2cf7b2ba7b2a57b2917b27c7b2677b2537b23e7b22a7b2157b2017b,
        0x1ed7b1d87b1c47b1b07b19c7b1887b1747b1607b14c7b1397b1257b1117b0fe7,
        0xb0ea7b0d77b0c37b0b07b09c7b0897b0767b0637b0507b03d7b02a7b0177b004,
        0x7aff17afde7afcb7afb97afa67af937af817af6e7af5c7af4a7af377af257af1,
        0x37af017aeef7aedd7aecb7aeb97aea77ae957ae837ae717ae607ae4e7ae3c7ae,
        0x2b7ae197ae087adf77ade57add47adc37adb17ada07ad8f7ad7e7ad6d7ad5c7a,
        0xd4b7ad3a7ad2a7ad197ad087acf87ace77acd67acc67acb57aca57ac957ac847,
        0xac747ac647ac547ac437ac337ac237ac137ac037abf47abe47abd47abc47abb4,
        0x7aba57ab957ab867ab767ab677ab577ab487ab397ab297ab1a7ab0b7aafc7aae,
        0xd7aadd7aace7aabf7aab17aaa27aa937aa847aa757aa677aa587aa497aa3b7aa,
        0x2c7aa1e7aa0f7aa017a9f37a9e47a9d67a9c87a9ba7a9ac7a99e7a9907a9827a,
        0x9747a9667a9587a94a7a93c7a92f7a9217a9137a9067a8f87a8eb7a8dd7a8d07,
        0xa8c27a8b57a8a87a89a7a88d7a8807a8737a8667a8597a84c7a83f7a8327a825,
        0x7a8187a80b7a7ff7a7f27a7e57a7d97a7cc7a7c07a7b37a7a77a79a7a78e7a78,
        0x17a7757a7697a75d7a7517a7447a7387a72c7a7207a7147a7087a6fd7a6f17a6,
        0xe57a6d97a6ce7a6c27a6b67a6ab7a69f7a6947a6887a67d7a6717a6667a65b7a,
        0x64f7a6447a6397a62e7a6237a6187a60d7a6027a5f77a5ec7a5e17a5d67a5cb7,
        0xa5c17a5b67a5ab7a5a17a5967a58b7a5817a5767a56c7a5627a5577a54d7a543,
        0x7a5387a52e7a5247a51a7a5107a5067a4fc7a4f27a4e87a4de7a4d47a4cb7a4c,
        0x17a4b77a4ad7a4a47a49a7a4917a4877a47e7a4747a46b7a4617a4587a44f7a4,
        0x457a43c7a4337a42a7a4217a4187a40f7a4067a3fd7a3f47a3eb7a3e27a3d97a,
        0x3d17a3c87a3bf7a3b77a3ae7a3a67a39d7a3957a38c7a3847a37b7a3737a36b7,
        0xa3627a35a7a3527a34a7a3427a33a7a3327a32a7a3227a31a7a3127a30a7a302,
        0x7a2fb7a2f37a2eb7a2e47a2dc7a2d47a2cd7a2c57a2be7a2b77a2af7a2a87a2a,
        0x17a2997a2927a28b7a2847a27d7a2767a26f7a2687a2617a25a7a2537a24c7a2,
        0x457a23f7a2387a2317a22b7a2247a21d7a2177a2107a20a7a2037a1fd7a1f77a,
        0x1f07a1ea7a1e47a1de7a1d87a1d27a1cc7a1c57a1bf7a1ba7a1b47a1ae7a1a87,
        0xa1a27a19c7a1977a1917a18b7a1867a1807a17b7a1757a1707a16a7a1657a160,
        0x7a15a7a1557a1507a14b7a1457a1407a13b7a1367a1317a12c7a1277a1237a11,
        0xe7a1197a1147a1107a10b7a1067a1027a0fd7a0f97a0f47a0f07a0eb7a0e77a0,
        0xe37a0de7a0da7a0d67a0d27a0ce7a0c97a0c57a0c17a0bd7a0ba7a0b67a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09c7a0987a0947a0917a08e7a08a7a0877a0837,
        0xa0807a07d7a07a7a0777a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0457a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863f5863ca86373862f48624f861878609e85f9985e7b85d4885c0285aae8594,
        0xf857e685676855018538a852128509a84f2284dad84c3b84acc84960847f9846,
        0x9784539843e18428d8413e83ff583eb283d7383c3a83b06839d6838ac8378783,
        0x6668354b834338332183213831098300382f0282e0482d0b82c1582b2382a358,
        0x294a828638277f8269f825c2824e7824108233c8226b8219d820d18200981f42,
        0x81e7f81dbe81cff81c4381b8981ad281a1d81969818b98180a8175d816b28160,
        0xa81563814be8141b81379812da8123c811a0811068106d80fd680f4080eac80e,
        0x1980d8880cf980c6a80bde80b5280ac880a3f809b880932808ad80829807a680,
        0x725806a580626805a88052b804b080435803bc80343802cc80255801e08016b8,
        0x00f780085800137ffa27ff337fec37fe557fde87fd7c7fd107fca57fc3b7fbd2,
        0x7fb6a7fb027fa9c7fa367f9d07f96c7f9087f8a57f8427f7e17f77f7f71f7f6b,
        0xf7f6607f6027f5a47f5477f4eb7f48f7f4347f3d97f37f7f3257f2cc7f2747f2,
        0x1c7f1c57f16f7f1197f0c37f06e7f0197efc67ef727ef1f7eecd7ee7b7ee297e,
        0xdd87ed887ed387ece87ec997ec4b7ebfd7ebaf7eb627eb157eac97ea7d7ea317,
        0xe9e67e99b7e9517e9077e8be7e8757e82c7e7e47e79c7e7557e70e7e6c77e681,
        0x7e63b7e5f57e5b07e56b7e5277e4e27e49f7e45b7e4187e3d57e3937e3517e30,
        0xf7e2ce7e28c7e24c7e20b7e1cb7e18b7e14c7e10d7e0ce7e08f7e0517e0137df,
        0xd57df987df5a7df1e7dee17dea57de697de2d7ddf27ddb77dd7c7dd417dd077d,
        0xccd7dc937dc597dc207dbe77dbae7db767db3d7db057dacd7da967da5f7da277,
        0xd9f17d9ba7d9847d94e7d9187d8e27d8ad7d8777d8427d80e7d7d97d7a57d771,
        0x7d73d7d7097d6d67d6a27d66f7d63d7d60a7d5d87d5a57d5737d5427d5107d4d,
        0xf7d4ad7d47c7d44c7d41b7d3eb7d3ba7d38a7d35a7d32b7d2fb7d2cc7d29d7d2,
        0x6e7d23f7d2117d1e27d1b47d1867d1587d12b7d0fd7d0d07d0a37d0767d0497d,
        0x01c7cff07cfc37cf977cf6b7cf3f7cf147cee87cebd7ce927ce677ce3c7ce117,
        0xcde67cdbc7cd927cd687cd3e7cd147ccea7ccc17cc977cc6e7cc457cc1c7cbf3,
        0x7cbcb7cba27cb7a7cb527cb2a7cb027cada7cab27ca8b7ca647ca3c7ca157c9e,
        0xe7c9c77c9a17c97a7c9547c92d7c9077c8e17c8bb7c8957c8707c84a7c8257c8,
        0x007c7da7c7b57c7907c76c7c7477c7227c6fe7c6da7c6b67c6917c66e7c64a7c,
        0x6267c6027c5df7c5bc7c5987c5757c5527c52f7c50c7c4ea7c4c77c4a57c4827,
        0xc4607c43e7c41c7c3fa7c3d87c3b77c3957c3747c3527c3317c3107c2ef7c2ce,
        0x7c2ad7c28c7c26b7c24b7c22a7c20a7c1ea7c1ca7c1aa7c18a7c16a7c14a7c12,
        0xa7c10b7c0eb7c0cc7c0ad7c08e7c06f7c0507c0317c0127bff37bfd57bfb67bf,
        0x987bf797bf5b7bf3d7bf1f7bf017bee37bec57bea87be8a7be6d7be4f7be327b,
        0xe157bdf87bdda7bdbd7bda17bd847bd677bd4a7bd2e7bd117bcf57bcd97bcbd7,
        0xbca07bc847bc687bc4c7bc317bc157bbf97bbde7bbc27bba77bb8c7bb707bb55,
        0x7bb3a7bb1f7bb047bae97bacf7bab47ba997ba7f7ba647ba4a7ba307ba157b9f,
        0xb7b9e17b9c77b9ad7b9937b97a7b9607b9467b92d7b9137b8fa7b8e17b8c77b8,
        0xae7b8957b87c7b8637b84a7b8317b8187b8007b7e77b7cf7b7b67b79e7b7857b,
        0x76d7b7557b73d7b7257b70d7b6f57b6dd7b6c57b6ad7b6967b67e7b6677b64f7,
        0xb6387b6217b6097b5f27b5db7b5c47b5ad7b5967b57f7b5687b5527b53b7b524,
        0x7b50e7b4f77b4e17b4ca7b4b47b49e7b4887b4727b45c7b4467b4307b41a7b40,
        0x47b3ee7b3d97b3c37b3ae7b3987b3837b36d7b3587b3437b32e7b3187b3037b2,
        0xee7b2d97b2c47b2b07b29b7b2867b2727b25d7b2487b2347b21f7b20b7b1f77b,
        0x1e37b1ce7b1ba7b1a67b1927b17e7b16a7b1567b1437b12f7b11b7b1077b0f47,
        0xb0e07b0cd7b0b97b0a67b0937b0807b06c7b0597b0467b0337b0207b00d7affa,
        0x7afe87afd57afc27afaf7af9d7af8a7af787af657af537af417af2e7af1c7af0,
        0xa7aef87aee67aed47aec27aeb07ae9e7ae8c7ae7a7ae687ae577ae457ae347ae,
        0x227ae117adff7adee7addd7adcb7adba7ada97ad987ad877ad767ad657ad547a,
        0xd437ad327ad217ad117ad007acef7acdf7acce7acbe7acad7ac9d7ac8c7ac7c7,
        0xac6c7ac5c7ac4c7ac3b7ac2b7ac1b7ac0b7abfc7abec7abdc7abcc7abbc7abad,
        0x7ab9d7ab8d7ab7e7ab6e7ab5f7ab507ab407ab317ab227ab127ab037aaf47aae,
        0x57aad67aac77aab87aaa97aa9a7aa8b7aa7d7aa6e7aa5f7aa517aa427aa347aa,
        0x257aa177aa087a9fa7a9ec7a9dd7a9cf7a9c17a9b37a9a57a9977a9897a97b7a,
        0x96d7a95f7a9517a9437a9357a9287a91a7a90c7a8ff7a8f17a8e47a8d67a8c97,
        0xa8bc7a8ae7a8a17a8947a8877a8797a86c7a85f7a8527a8457a8387a82b7a81f,
        0x7a8127a8057a7f87a7ec7a7df7a7d27a7c67a7b97a7ad7a7a07a7947a7887a77,
        0xb7a76f7a7637a7577a74b7a73e7a7327a7267a71a7a70e7a7037a6f77a6eb7a6,
        0xdf7a6d37a6c87a6bc7a6b07a6a57a6997a68e7a6827a6777a66c7a6607a6557a,
        0x64a7a63f7a6337a6287a61d7a6127a6077a5fc7a5f17a5e67a5db7a5d17a5c67,
        0xa5bb7a5b17a5a67a59b7a5917a5867a57c7a5717a5677a55c7a5527a5487a53e,
        0x7a5337a5297a51f7a5157a50b7a5017a4f77a4ed7a4e37a4d97a4cf7a4c67a4b,
        0xc7a4b27a4a97a49f7a4957a48c7a4827a4797a46f7a4667a45d7a4537a44a7a4,
        0x417a4387a42e7a4257a41c7a4137a40a7a4017a3f87a3ef7a3e77a3de7a3d57a,
        0x3cc7a3c47a3bb7a3b27a3aa7a3a17a3997a3907a3887a37f7a3777a36f7a3677,
        0xa35e7a3567a34e7a3467a33e7a3367a32e7a3267a31e7a3167a30e7a3067a2ff,
        0x7a2f77a2ef7a2e77a2e07a2d87a2d17a2c97a2c27a2ba7a2b37a2ac7a2a47a29,
        0xd7a2967a28f7a2877a2807a2797a2727a26b7a2647a25d7a2567a2507a2497a2,
        0x427a23b7a2357a22e7a2277a2217a21a7a2147a20d7a2077a2007a1fa7a1f47a,
        0x1ed7a1e77a1e17a1db7a1d57a1cf7a1c87a1c27a1bd7a1b77a1b17a1ab7a1a57,
        0xa19f7a19a7a1947a18e7a1897a1837a17d7a1787a1727a16d7a1687a1627a15d,
        0x7a1587a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1177a1127a10d7a1097a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0d07a0cb7a0c77a0c37a0bf7a0bb7a0b87a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07f7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0327a02f7a02d7a02c7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 249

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
        checkHeight grid (reachTick 200 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P249
