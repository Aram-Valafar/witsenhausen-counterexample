import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853f4853d18539785346852e085267851d8851398508984fca84efc84e2,
        0x384d3f84c5084b5984a5c849588484f8474284632845208440c842f7841e1840,
        0xcb83fb783ea283d8f83c7d83b6d83a5f839548384a837438363e8353c8343d83,
        0x34083247831508305b82f6a82e7b82d9082ca782bc082add829fc8291e828438,
        0x276a82694825c1824f082422823568228c821c5821008203e81f7e81ec081e04,
        0x81d4a81c9381bde81b2a81a79819c98191c81870817c78171f81679815d58153,
        0x281491813f281354812b88121e81185810ee8105880fc480f3180ea080e1080d,
        0x8180cf480c6880bdd80b5480acc80a45809bf8093b808b880836807b58073580,
        0x6b680639805bc80541804c68044d803d58035d802e780271801fd80189801178,
        0x00a5800347ffc47ff557fee77fe797fe0d7fda17fd367fccc7fc637fbfa7fb92,
        0x7fb2b7fac57fa607f9fb7f9977f9337f8d07f86e7f80d7f7ac7f74c7f6ed7f68,
        0xe7f6307f5d37f5767f51a7f4be7f4637f4097f3af7f3567f2fd7f2a57f24e7f1,
        0xf77f1a07f14a7f0f57f0a07f04c7eff87efa47ef527eeff7eeae7ee5c7ee0b7e,
        0xdbb7ed6b7ed1c7eccd7ec7e7ec307ebe27eb957eb497eafc7eab07ea657ea1a7,
        0xe9cf7e9857e93b7e8f27e8a97e8607e8187e7d07e7897e7427e6fb7e6b57e66f,
        0x7e6297e5e47e59f7e55a7e5167e4d27e48f7e44c7e4097e3c77e3847e3437e30,
        0x17e2c07e27f7e23f7e1ff7e1bf7e17f7e1407e1017e0c27e0847e0467e0087df,
        0xcb7df8d7df507df147ded87de9b7de607de247dde97ddae7dd737dd397dcff7d,
        0xcc57dc8b7dc527dc197dbe07dba77db6f7db377daff7dac77da907da597da227,
        0xd9eb7d9b57d97f7d9497d9137d8dd7d8a87d8737d83e7d80a7d7d57d7a17d76d,
        0x7d7397d7067d6d27d69f7d66c7d63a7d6077d5d57d5a37d5717d53f7d50e7d4d,
        0xc7d4ab7d47b7d44a7d4197d3e97d3b97d3897d3597d32a7d2fa7d2cb7d29c7d2,
        0x6d7d23f7d2107d1e27d1b47d1867d1587d12a7d0fd7d0d07d0a37d0767d0497d,
        0x01c7cff07cfc47cf987cf6c7cf407cf147cee97cebe7ce937ce687ce3d7ce127,
        0xcde87cdbd7cd937cd697cd3f7cd157ccec7ccc27cc997cc707cc477cc1e7cbf5,
        0x7cbcd7cba47cb7c7cb547cb2c7cb047cadc7cab57ca8d7ca667ca3f7ca187c9f,
        0x17c9ca7c9a37c97d7c9567c9307c90a7c8e47c8be7c8987c8737c84d7c8287c8,
        0x037c7de7c7b97c7947c76f7c74a7c7267c7017c6dd7c6b97c6957c6717c64d7c,
        0x62a7c6067c5e37c5bf7c59c7c5797c5567c5337c5107c4ee7c4cb7c4a97c4867,
        0xc4647c4427c4207c3fe7c3dc7c3bb7c3997c3787c3567c3357c3147c2f37c2d2,
        0x7c2b17c2907c2707c24f7c22f7c20f7c1ee7c1ce7c1ae7c18e7c16e7c14f7c12,
        0xf7c1107c0f07c0d17c0b17c0927c0737c0547c0357c0177bff87bfd97bfbb7bf,
        0x9d7bf7e7bf607bf427bf247bf067bee87beca7bead7be8f7be727be547be377b,
        0xe1a7bdfd7bddf7bdc37bda67bd897bd6c7bd4f7bd337bd177bcfa7bcde7bcc27,
        0xbca67bc897bc6e7bc527bc367bc1a7bbff7bbe37bbc87bbac7bb917bb767bb5a,
        0x7bb3f7bb247bb097baef7bad47bab97ba9f7ba847ba6a7ba4f7ba357ba1b7ba0,
        0x17b9e77b9cd7b9b37b9997b97f7b9657b94c7b9327b9197b8ff7b8e67b8cd7b8,
        0xb47b89a7b8817b8687b8507b8377b81e7b8057b7ed7b7d47b7bc7b7a37b78b7b,
        0x7737b75a7b7427b72a7b7127b6fa7b6e27b6cb7b6b37b69b7b6847b66c7b6557,
        0xb63d7b6267b60f7b5f87b5e07b5c97b5b27b59c7b5857b56e7b5577b5407b52a,
        0x7b5137b4fd7b4e67b4d07b4ba7b4a47b48d7b4777b4617b44b7b4357b41f7b40,
        0xa7b3f47b3de7b3c97b3b37b39e7b3887b3737b35e7b3487b3337b31e7b3097b2,
        0xf47b2df7b2ca7b2b57b2a07b28c7b2777b2627b24e7b2397b2257b2117b1fc7b,
        0x1e87b1d47b1c07b1ac7b1987b1847b1707b15c7b1487b1347b1217b10d7b0f97,
        0xb0e67b0d27b0bf7b0ac7b0987b0857b0727b05f7b04c7b0397b0267b0137b000,
        0x7afed7afda7afc77afb57afa27af907af7d7af6b7af587af467af347af217af0,
        0xf7aefd7aeeb7aed97aec77aeb57aea37ae917ae807ae6e7ae5c7ae4b7ae397ae,
        0x277ae167ae057adf37ade27add17adbf7adae7ad9d7ad8c7ad7b7ad6a7ad597a,
        0xd487ad377ad277ad167ad057acf47ace47acd37acc37acb27aca27ac927ac817,
        0xac717ac617ac517ac417ac317ac217ac117ac017abf17abe17abd17abc17abb2,
        0x7aba27ab937ab837ab737ab647ab557ab457ab367ab277ab177ab087aaf97aae,
        0xa7aadb7aacc7aabd7aaae7aa9f7aa907aa827aa737aa647aa567aa477aa397aa,
        0x2a7aa1c7aa0d7a9ff7a9f07a9e27a9d47a9c67a9b87a9a97a99b7a98d7a97f7a,
        0x9727a9647a9567a9487a93a7a92d7a91f7a9117a9047a8f67a8e97a8db7a8ce7,
        0xa8c07a8b37a8a67a8997a88b7a87e7a8717a8647a8577a84a7a83d7a8307a823,
        0x7a8167a80a7a7fd7a7f07a7e47a7d77a7ca7a7be7a7b17a7a57a7997a78c7a78,
        0x07a7747a7677a75b7a74f7a7437a7377a72b7a71f7a7137a7077a6fb7a6ef7a6,
        0xe47a6d87a6cc7a6c07a6b57a6a97a69e7a6927a6877a67b7a6707a6657a6597a,
        0x64e7a6437a6387a62d7a6217a6167a60b7a6007a5f57a5eb7a5e07a5d57a5ca7,
        0xa5bf7a5b57a5aa7a59f7a5957a58a7a5807a5757a56b7a5617a5567a54c7a542,
        0x7a5377a52d7a5237a5197a50f7a5057a4fb7a4f17a4e77a4dd7a4d37a4ca7a4c,
        0x07a4b67a4ac7a4a37a4997a4907a4867a47d7a4737a46a7a4607a4577a44e7a4,
        0x457a43b7a4327a4297a4207a4177a40e7a4057a3fc7a3f37a3ea7a3e17a3d97a,
        0x3d07a3c77a3bf7a3b67a3ad7a3a57a39c7a3947a38b7a3837a37b7a3727a36a7,
        0xa3627a35a7a3517a3497a3417a3397a3317a3297a3217a3197a3117a30a7a302,
        0x7a2fa7a2f27a2eb7a2e37a2db7a2d47a2cc7a2c57a2bd7a2b67a2af7a2a77a2a,
        0x07a2997a2927a28a7a2837a27c7a2757a26e7a2677a2607a2597a2527a24c7a2,
        0x457a23e7a2377a2317a22a7a2247a21d7a2167a2107a20a7a2037a1fd7a1f67a,
        0x1f07a1ea7a1e47a1dd7a1d77a1d17a1cb7a1c57a1bf7a1b97a1b37a1ad7a1a87,
        0xa1a27a19c7a1967a1917a18b7a1857a1807a17a7a1757a16f7a16a7a1657a15f,
        0x7a15a7a1557a1507a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11,
        0xe7a1197a1147a10f7a10b7a1067a1017a0fd7a0f87a0f47a0ef7a0eb7a0e77a0,
        0xe27a0de7a0da7a0d67a0d27a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09b7a0987a0947a0917a08d7a08a7a0877a0837,
        0xa0807a07d7a07a7a0767a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0337a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x227a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fa853e3853b48536e85313852a38521f85188850e18502984f6284e8f84db,
        0x084cc784bd484ad9849d8848d2847c8846b9845a784495843808426b84155840,
        0x4083f2b83e1783d0583bf483ae5839d8838ce837c5836c0835bc834bc833be83,
        0x2c2831ca830d482fe182ef282e0582d1a82c3282b4e82a6c8298c828b0827d68,
        0x26fe8262a8255882488823bb822f082228821628209e81fdd81f1e81e6181da7,
        0x81cee81c3881b8381ad181a2181972818c68181b81772816cb8162681583814e,
        0x181441813a3813068126b811d181139810a38100e80f7a80ee880e5780dc880d,
        0x3a80cae80c2280b9880b1080a8880a028097d808f980876807f580775806f580,
        0x677805fa8057e8050380489804108039980322802ac80237801c380150800dd8,
        0x006c7fffc7ff8c7ff1e7feb07fe437fdd77fd6b7fd017fc977fc2e7fbc67fb5f,
        0x7faf87fa927fa2d7f9c87f9657f9027f89f7f83e7f7dd7f77c7f71d7f6be7f65,
        0xf7f6017f5a47f5487f4ec7f4917f4367f3dc7f3827f3297f2d17f2797f2227f1,
        0xcb7f1757f11f7f0ca7f0767f0227efce7ef7b7ef287eed67ee857ee347ede37e,
        0xd937ed437ecf47eca57ec577ec097ebbc7eb6f7eb227ead67ea8b7ea3f7e9f47,
        0xe9aa7e9607e9167e8cd7e8847e83c7e7f47e7ac7e7657e71e7e6d87e6927e64c,
        0x7e6067e5c17e57d7e5387e4f47e4b17e46d7e42a7e3e87e3a57e3637e3227e2e,
        0x17e2a07e25f7e21f7e1df7e19f7e15f7e1207e0e17e0a37e0657e0277dfe97df,
        0xac7df6f7df327def67deb97de7e7de427de077ddcb7dd917dd567dd1c7dce27d,
        0xca87dc6f7dc357dbfc7dbc47db8b7db537db1b7dae37daac7da747da3d7da067,
        0xd9d07d99a7d9647d92e7d8f87d8c37d88d7d8597d8247d7ef7d7bb7d7877d753,
        0x7d71f7d6ec7d6b97d6867d6537d6207d5ee7d5bc7d58a7d5587d5267d4f57d4c,
        0x47d4937d4627d4327d4017d3d17d3a17d3717d3417d3127d2e37d2b37d2857d2,
        0x567d2277d1f97d1cb7d19d7d16f7d1417d1147d0e67d0b97d08c7d05f7d0337d,
        0x0067cfda7cfae7cf827cf567cf2a7ceff7ced37cea87ce7d7ce527ce277cdfd7,
        0xcdd27cda87cd7e7cd547cd2a7cd017ccd77ccae7cc847cc5b7cc327cc0a7cbe1,
        0x7cbb97cb907cb687cb407cb187caf07cac87caa17ca7a7ca527ca2b7ca047c9d,
        0xd7c9b77c9907c96a7c9437c91d7c8f77c8d17c8ab7c8867c8607c83b7c8157c7,
        0xf07c7cb7c7a67c7817c75d7c7387c7147c6ef7c6cb7c6a77c6837c65f7c63b7c,
        0x6187c5f47c5d17c5ae7c58a7c5677c5447c5227c4ff7c4dc7c4ba7c4977c4757,
        0xc4537c4317c40f7c3ed7c3cc7c3aa7c3887c3677c3467c3247c3037c2e27c2c2,
        0x7c2a17c2807c25f7c23f7c21f7c1fe7c1de7c1be7c19e7c17e7c15f7c13f7c11,
        0xf7c1007c0e07c0c17c0a27c0837c0647c0457c0267c0077bfe97bfca7bfac7bf,
        0x8d7bf6f7bf517bf337bf157bef77bed97bebc7be9e7be807be637be467be287b,
        0xe0b7bdee7bdd17bdb47bd977bd7a7bd5e7bd417bd257bd087bcec7bcd07bcb47,
        0xbc977bc7b7bc607bc447bc287bc0c7bbf17bbd57bbba7bb9e7bb837bb687bb4d,
        0x7bb327bb177bafc7bae17bac77baac7ba917ba777ba5c7ba427ba287ba0e7b9f,
        0x47b9da7b9c07b9a67b98c7b9727b9587b93f7b9257b90c7b8f37b8d97b8c07b8,
        0xa77b88e7b8757b85c7b8437b82a7b8127b7f97b7e07b7c87b7af7b7977b77f7b,
        0x7677b74e7b7367b71e7b7067b6ee7b6d77b6bf7b6a77b6907b6787b6607b6497,
        0xb6327b61a7b6037b5ec7b5d57b5be7b5a77b5907b5797b5627b54c7b5357b51f,
        0x7b5087b4f27b4db7b4c57b4af7b4987b4827b46c7b4567b4407b42a7b4157b3f,
        0xf7b3e97b3d37b3be7b3a87b3937b37e7b3687b3537b33e7b3297b3137b2fe7b2,
        0xe97b2d47b2c07b2ab7b2967b2817b26d7b2587b2447b22f7b21b7b2067b1f27b,
        0x1de7b1ca7b1b67b1a27b18e7b17a7b1667b1527b13e7b12a7b1177b1037b0f07,
        0xb0dc7b0c97b0b57b0a27b08f7b07b7b0687b0557b0427b02f7b01c7b0097aff6,
        0x7afe47afd17afbe7afac7af997af867af747af627af4f7af3d7af2b7af187af0,
        0x67aef47aee27aed07aebe7aeac7ae9a7ae887ae777ae657ae537ae427ae307ae,
        0x1f7ae0d7adfc7adea7add97adc87adb77ada67ad947ad837ad727ad617ad517a,
        0xd407ad2f7ad1e7ad0d7acfd7acec7acdc7accb7acbb7acaa7ac9a7ac8a7ac797,
        0xac697ac597ac497ac397ac297ac197ac097abf97abe97abd97abc97abba7abaa,
        0x7ab9a7ab8b7ab7b7ab6c7ab5c7ab4d7ab3e7ab2e7ab1f7ab107ab017aaf27aae,
        0x37aad47aac57aab67aaa77aa987aa897aa7a7aa6c7aa5d7aa4e7aa407aa317aa,
        0x237aa147aa067a9f87a9e97a9db7a9cd7a9bf7a9b17a9a27a9947a9867a9787a,
        0x96b7a95d7a94f7a9417a9337a9267a9187a90a7a8fd7a8ef7a8e27a8d47a8c77,
        0xa8ba7a8ac7a89f7a8927a8857a8787a86b7a85d7a8507a8437a8377a82a7a81d,
        0x7a8107a8037a7f77a7ea7a7dd7a7d17a7c47a7b87a7ab7a79f7a7927a7867a77,
        0xa7a76d7a7617a7557a7497a73d7a7317a7257a7197a70d7a7017a6f57a6e97a6,
        0xde7a6d27a6c67a6bb7a6af7a6a37a6987a68c7a6817a6767a66a7a65f7a6547a,
        0x6487a63d7a6327a6277a61c7a6117a6067a5fb7a5f07a5e57a5da7a5cf7a5c57,
        0xa5ba7a5af7a5a57a59a7a5907a5857a57b7a5707a5667a55b7a5517a5477a53c,
        0x7a5327a5287a51e7a5147a50a7a5007a4f67a4ec7a4e27a4d87a4ce7a4c57a4b,
        0xb7a4b17a4a87a49e7a4947a48b7a4817a4787a46e7a4657a45c7a4527a4497a4,
        0x407a4377a42e7a4257a41b7a4127a4097a4007a3f87a3ef7a3e67a3dd7a3d47a,
        0x3cc7a3c37a3ba7a3b27a3a97a3a17a3987a3907a3877a37f7a3767a36e7a3667,
        0xa35e7a3557a34d7a3457a33d7a3357a32d7a3257a31d7a3157a30e7a3067a2fe,
        0x7a2f67a2ef7a2e77a2df7a2d87a2d07a2c97a2c17a2ba7a2b27a2ab7a2a47a29,
        0xc7a2957a28e7a2877a2807a2797a2727a26b7a2647a25d7a2567a24f7a2487a2,
        0x427a23b7a2347a22d7a2277a2207a21a7a2137a20d7a2067a2007a1fa7a1f37a,
        0x1ed7a1e77a1e17a1da7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1ab7a1a57,
        0xa19f7a1997a1937a18e7a1887a1837a17d7a1787a1727a16d7a1677a1627a15d,
        0x7a1577a1527a14d7a1487a1437a13e7a1397a1347a12f7a12a7a1257a1207a11,
        0xb7a1167a1127a10d7a1087a1047a0ff7a0fb7a0f67a0f27a0ed7a0e97a0e57a0,
        0xe07a0dc7a0d87a0d47a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b47a0b07a,
        0x0ac7a0a87a0a57a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0317a02f7a02d7a02b7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0047a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 245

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
        checkHeight grid (reachTick 200 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P245
