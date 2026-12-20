import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfc83bf183bdf83bc683ba583b7e83b5083b1c83ae083a9f83a5783a0,
        0xa839b68395e839008389d83835837c983759836e48366c835f083572834ef834,
        0x6a833e383359832cd8323e831ae8311d8308a82ff582f6082ec982e3182d9982,
        0xd0082c6782bcd82b3382a98829fe82964828c98282f82795826fb82662825c88,
        0x2530824988240082369822d38223d821a7821138207f81fec81f5a81ec881e37,
        0x81da781d1881c8a81bfc81b7081ae481a59819cf81946818be81836817b08172,
        0xa816a5816218159e8151c8149b8141a8139b8131c8129e81221811a58112a810,
        0xaf8103580fbd80f4580ecd80e5780de280d6d80cf980c8680c1380ba280b3180,
        0xac180a51809e380975809088089b80830807c58075a806f18068880620805b88,
        0x0551804eb8048680421803bd80359802f68029480232801d18017180111800b2,
        0x800537fff57ff977ff3b7fede7fe827fe277fdcc7fd727fd197fcc07fc677fc0,
        0xf7fbb87fb617fb0a7fab47fa5f7fa0a7f9b57f9617f90e7f8bb7f8687f8167f7,
        0xc57f7747f7237f6d37f6837f6337f5e57f5967f5487f4fa7f4ad7f4607f4147f,
        0x3c87f37c7f3317f2e67f29c7f2527f2097f1bf7f1767f12e7f0e67f09e7f0577,
        0xf0107efc97ef837ef3d7eef87eeb27ee6e7ee297ede57eda17ed5e7ed1a7ecd8,
        0x7ec957ec537ec117ebcf7eb8e7eb4d7eb0d7eacc7ea8c7ea4d7ea0d7e9ce7e98,
        0xf7e9517e9137e8d57e8977e85a7e81d7e7e07e7a37e7677e72b7e6ef7e6b47e6,
        0x797e63e7e6037e5c97e58f7e5557e51b7e4e27e4a97e4707e4377e3ff7e3c77e,
        0x38f7e3577e3207e2e87e2b17e27b7e2447e20e7e1d87e1a27e16d7e1377e1027,
        0xe0cd7e0987e0647e0307dffc7dfc87df947df617df2e7defb7dec87de957de63,
        0x7de317ddff7ddcd7dd9b7dd6a7dd397dd087dcd77dca67dc767dc457dc157dbe,
        0x67dbb67db867db577db287daf97daca7da9b7da6d7da3f7da117d9e37d9b57d9,
        0x877d95a7d92d7d9007d8d37d8a67d87a7d84d7d8217d7f57d7c97d79d7d7727d,
        0x7467d71b7d6f07d6c57d69a7d66f7d6457d61a7d5f07d5c67d59c7d5737d5497,
        0xd51f7d4f67d4cd7d4a47d47b7d4527d42a7d4017d3d97d3b17d3897d3617d339,
        0x7d3117d2ea7d2c37d29b7d2747d24d7d2277d2007d1d97d1b37d18d7d1667d14,
        0x07d11a7d0f57d0cf7d0a97d0847d05f7d03a7d0157cff07cfcb7cfa67cf827cf,
        0x5d7cf397cf157cef17cecd7cea97ce857ce617ce3e7ce1a7cdf77cdd47cdb17c,
        0xd8e7cd6b7cd497cd267cd037cce17ccbf7cc9d7cc7b7cc597cc377cc157cbf37,
        0xcbd27cbb17cb8f7cb6e7cb4d7cb2c7cb0b7caea7caca7caa97ca887ca687ca48,
        0x7ca287ca087c9e87c9c87c9a87c9887c9697c9497c92a7c90a7c8eb7c8cc7c8a,
        0xd7c88e7c86f7c8507c8327c8137c7f57c7d67c7b87c79a7c77c7c75e7c7407c7,
        0x227c7047c6e77c6c97c6ac7c68e7c6717c6547c6377c61a7c5fd7c5e07c5c37c,
        0x5a67c58a7c56d7c5517c5347c5187c4fc7c4e07c4c47c4a87c48c7c4707c4547,
        0xc4397c41d7c4027c3e67c3cb7c3b07c3957c37a7c35f7c3447c3297c30e7c2f3,
        0x7c2d97c2be7c2a47c28a7c26f7c2557c23b7c2217c2077c1ed7c1d37c1b97c1a,
        0x07c1867c16c7c1537c13a7c1207c1077c0ee7c0d57c0bc7c0a37c08a7c0717c0,
        0x587c03f7c0277c00e7bff67bfdd7bfc57bfad7bf957bf7c7bf647bf4c7bf347b,
        0xf1c7bf057beed7bed57bebe7bea67be8f7be777be607be497be317be1a7be037,
        0xbdec7bdd57bdbe7bda87bd917bd7a7bd647bd4d7bd377bd207bd0a7bcf37bcdd,
        0x7bcc77bcb17bc9b7bc857bc6f7bc597bc437bc2d7bc187bc027bbed7bbd77bbc,
        0x27bbac7bb977bb827bb6c7bb577bb427bb2d7bb187bb037baee7bad97bac57ba,
        0xb07ba9b7ba877ba727ba5e7ba497ba357ba217ba0d7b9f87b9e47b9d07b9bc7b,
        0x9a87b9947b9817b96d7b9597b9457b9327b91e7b90b7b8f77b8e47b8d17b8bd7,
        0xb8aa7b8977b8847b8717b85e7b84b7b8387b8257b8127b7ff7b7ed7b7da7b7c7,
        0x7b7b57b7a27b7907b77e7b76b7b7597b7477b7357b7227b7107b6fe7b6ec7b6d,
        0xa7b6c97b6b77b6a57b6937b6827b6707b65e7b64d7b63b7b62a7b6197b6077b5,
        0xf67b5e57b5d47b5c37b5b17b5a07b58f7b57f7b56e7b55d7b54c7b53b7b52b7b,
        0x51a7b5097b4f97b4e87b4d87b4c87b4b77b4a77b4977b4867b4767b4667b4567,
        0xb4467b4367b4267b4167b4067b3f77b3e77b3d77b3c87b3b87b3a87b3997b389,
        0x7b37a7b36b7b35b7b34c7b33d7b32e7b31e7b30f7b3007b2f17b2e27b2d37b2c,
        0x57b2b67b2a77b2987b2897b27b7b26c7b25e7b24f7b2417b2327b2247b2167b2,
        0x077b1f97b1eb7b1dd7b1ce7b1c07b1b27b1a47b1967b1887b17b7b16d7b15f7b,
        0x1517b1447b1367b1287b11b7b10d7b1007b0f27b0e57b0d87b0ca7b0bd7b0b07,
        0xb0a37b0957b0887b07b7b06e7b0617b0547b0477b03b7b02e7b0217b0147b008,
        0x7affb7afee7afe27afd57afc97afbc7afb07afa47af977af8b7af7f7af737af6,
        0x77af5a7af4e7af427af367af2a7af1e7af137af077aefb7aeef7aee47aed87ae,
        0xcc7aec17aeb57aeaa7ae9e7ae937ae877ae7c7ae717ae657ae5a7ae4f7ae447a,
        0xe397ae2e7ae237ae187ae0d7ae027adf77adec7ade17add77adcc7adc17adb77,
        0xadac7ada17ad977ad8c7ad827ad787ad6d7ad637ad597ad4e7ad447ad3a7ad30,
        0x7ad267ad1c7ad127ad087acfe7acf47acea7ace07acd77accd7acc37acba7acb,
        0x07aca67ac9d7ac937ac8a7ac807ac777ac6e7ac647ac5b7ac527ac497ac3f7ac,
        0x367ac2d7ac247ac1b7ac127ac097ac007abf87abef7abe67abdd7abd47abcc7a,
        0xbc37abbb7abb27abaa7aba17ab997ab907ab887ab807ab777ab6f7ab677ab5f7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1f7ab177ab0f7ab077ab007aaf8,
        0x7aaf07aae97aae17aad97aad27aacb7aac37aabc7aab47aaad7aaa67aa9f7aa9,
        0x77aa907aa897aa827aa7b7aa747aa6d7aa667aa5f7aa587aa527aa4b7aa447aa,
        0x3d7aa377aa307aa297aa237aa1c7aa167aa107aa097aa037a9fc7a9f67a9f07a,
        0x9ea7a9e47a9dd7a9d77a9d17a9cb7a9c57a9bf7a9b97a9b47a9ae7a9a87a9a27,
        0xa99c7a9977a9917a98b7a9867a9807a97b7a9757a9707a96b7a9657a9607a95b,
        0x7a9567a9507a94b7a9467a9417a93c7a9377a9327a92d7a9287a9237a91f7a91,
        0xa7a9157a9107a90c7a9077a9037a8fe7a8fa7a8f57a8f17a8ec7a8e87a8e47a8,
        0xdf7a8db7a8d77a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b37a8af7a,
        0x8ac7a8a87a8a47a8a17a89d7a8997a8967a8927a88f7a88c7a8887a8857a8827,
        0xa87e7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85d7a85b,
        0x7a8587a8557a8537a8507a84d7a84b7a8487a8467a8447a8417a83f7a83d7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bfe83bf783be883bd383bb683b9283b6783b3683afe83abf83a7b83a30839e,
        0x08398a8392e838ce83869837ff837918371e836a88362e835b183530834ac834,
        0x268339e8331383285831f683165830d38303f82faa82f1482e7d82de582d4c82,
        0xcb382c1982b7f82ae582a4b829b0829168287c827e282748826ae826158257c8,
        0x24e38244c823b48231d82287821f28215d820c98203581fa281f1181e7f81def,
        0x81d5f81cd181c4381bb681b2981a9e81a148198a8190181879817f28176c816e,
        0x781663815df8155d814db8145a813da8135b812dd8125f811e381167810ec810,
        0x7280ff980f8080f0980e9280e1c80da780d3380cbf80c4c80bda80b6980af980,
        0xa8980a1a809ac8093e808d180865807fa8078f80725806bc80654805ec805858,
        0x051e804b880453803ef8038b80328802c58026380202801a180141800e180082,
        0x800247ffc67ff697ff0c7feb07fe557fdfa7fd9f7fd457fcec7fc937fc3b7fbe,
        0x37fb8c7fb357fadf7fa897fa347f9e07f98b7f9387f8e47f8927f83f7f7ed7f7,
        0x9c7f74b7f6fb7f6ab7f65b7f60c7f5bd7f56f7f5217f4d47f4877f43a7f3ee7f,
        0x3a27f3577f30c7f2c17f2777f22d7f1e47f19b7f1527f10a7f0c27f07a7f0337,
        0xefed7efa67ef607ef1a7eed57ee907ee4b7ee077edc37ed7f7ed3c7ecf97ecb6,
        0x7ec747ec327ebf07ebaf7eb6e7eb2d7eaec7eaac7ea6c7ea2d7e9ee7e9af7e97,
        0x07e9327e8f47e8b67e8787e83b7e7fe7e7c17e7857e7497e70d7e6d17e6967e6,
        0x5b7e6207e5e67e5ac7e5727e5387e4fe7e4c57e48c7e4537e41b7e3e37e3ab7e,
        0x3737e33b7e3047e2cd7e2967e25f7e2297e1f37e1bd7e1877e1527e11d7e0e87,
        0xe0b37e07e7e04a7e0167dfe27dfae7df7a7df477df147dee17deae7de7c7de4a,
        0x7de187dde67ddb47dd837dd517dd207dcef7dcbe7dc8e7dc5e7dc2d7dbfd7dbc,
        0xe7db9e7db6f7db3f7db107dae17dab37da847da567da287d9fa7d9cc7d99e7d9,
        0x717d9437d9167d8e97d8bd7d8907d8637d8377d80b7d7df7d7b37d7877d75c7d,
        0x7317d7057d6da7d6af7d6857d65a7d6307d6057d5db7d5b17d5877d55e7d5347,
        0xd50b7d4e27d4b87d4907d4677d43e7d4167d3ed7d3c57d39d7d3757d34d7d325,
        0x7d2fe7d2d67d2af7d2887d2617d23a7d2137d1ed7d1c67d1a07d1797d1537d12,
        0xd7d1087d0e27d0bc7d0977d0717d04c7d0277d0027cfdd7cfb87cf947cf6f7cf,
        0x4b7cf277cf037cedf7cebb7ce977ce737ce507ce2c7ce097cde67cdc27cda07c,
        0xd7d7cd5a7cd377cd157ccf27ccd07ccae7cc8c7cc6a7cc487cc267cc047cbe37,
        0xcbc17cba07cb7f7cb5d7cb3c7cb1b7cafb7cada7cab97ca997ca787ca587ca38,
        0x7ca187c9f77c9d87c9b87c9987c9787c9597c9397c91a7c8fb7c8dc7c8bc7c89,
        0xd7c87f7c8607c8417c8237c8047c7e67c7c77c7a97c78b7c76d7c74f7c7317c7,
        0x137c6f57c6d87c6ba7c69d7c6807c6627c6457c6287c60b7c5ee7c5d17c5b57c,
        0x5987c57b7c55f7c5427c5267c50a7c4ee7c4d27c4b67c49a7c47e7c4627c4477,
        0xc42b7c40f7c3f47c3d97c3bd7c3a27c3877c36c7c3517c3367c31c7c3017c2e6,
        0x7c2cc7c2b17c2977c27c7c2627c2487c22e7c2147c1fa7c1e07c1c67c1ac7c19,
        0x37c1797c1607c1467c12d7c1147c0fa7c0e17c0c87c0af7c0967c07d7c0647c0,
        0x4c7c0337c01a7c0027bfea7bfd17bfb97bfa17bf887bf707bf587bf407bf287b,
        0xf117bef97bee17bec97beb27be9a7be837be6c7be547be3d7be267be0f7bdf87,
        0xbde17bdca7bdb37bd9c7bd867bd6f7bd587bd427bd2b7bd157bcff7bce87bcd2,
        0x7bcbc7bca67bc907bc7a7bc647bc4e7bc387bc237bc0d7bbf77bbe27bbcc7bbb,
        0x77bba17bb8c7bb777bb627bb4d7bb387bb237bb0e7baf97bae47bacf7baba7ba,
        0xa67ba917ba7d7ba687ba547ba3f7ba2b7ba177ba037b9ee7b9da7b9c67b9b27b,
        0x99e7b98b7b9777b9637b94f7b93c7b9287b9157b9017b8ee7b8da7b8c77b8b47,
        0xb8a07b88d7b87a7b8677b8547b8417b82e7b81c7b8097b7f67b7e37b7d17b7be,
        0x7b7ac7b7997b7877b7747b7627b7507b73e7b72c7b7197b7077b6f57b6e37b6d,
        0x27b6c07b6ae7b69c7b68a7b6797b6677b6567b6447b6337b6217b6107b5ff7b5,
        0xed7b5dc7b5cb7b5ba7b5a97b5987b5877b5767b5657b5547b5447b5337b5227b,
        0x5127b5017b4f17b4e07b4d07b4bf7b4af7b49f7b48f7b47e7b46e7b45e7b44e7,
        0xb43e7b42e7b41e7b40e7b3ff7b3ef7b3df7b3cf7b3c07b3b07b3a17b3917b382,
        0x7b3727b3637b3547b3447b3357b3267b3177b3087b2f97b2ea7b2db7b2cc7b2b,
        0xd7b2ae7b2a07b2917b2827b2747b2657b2567b2487b2397b22b7b21d7b20e7b2,
        0x007b1f27b1e47b1d67b1c77b1b97b1ab7b19d7b18f7b1827b1747b1667b1587b,
        0x14a7b13d7b12f7b1227b1147b1067b0f97b0ec7b0de7b0d17b0c47b0b67b0a97,
        0xb09c7b08f7b0827b0757b0687b05b7b04e7b0417b0347b0277b01b7b00e7b001,
        0x7aff57afe87afdc7afcf7afc37afb67afaa7af9d7af917af857af797af6d7af6,
        0x07af547af487af3c7af307af247af197af0d7af017aef57aee97aede7aed27ae,
        0xc67aebb7aeaf7aea47ae987ae8d7ae827ae767ae6b7ae607ae557ae497ae3e7a,
        0xe337ae287ae1d7ae127ae077adfc7adf27ade77addc7add17adc77adbc7adb17,
        0xada77ad9c7ad927ad877ad7d7ad727ad687ad5e7ad547ad497ad3f7ad357ad2b,
        0x7ad217ad177ad0d7ad037acf97acef7ace57acdc7acd27acc87acbe7acb57aca,
        0xb7aca27ac987ac8f7ac857ac7c7ac727ac697ac607ac567ac4d7ac447ac3b7ac,
        0x327ac297ac207ac177ac0e7ac057abfc7abf37abea7abe27abd97abd07abc87a,
        0xbbf7abb67abae7aba57ab9d7ab947ab8c7ab847ab7b7ab737ab6b7ab637ab5b7,
        0xab527ab4a7ab427ab3a7ab327ab2a7ab237ab1b7ab137ab0b7ab037aafc7aaf4,
        0x7aaec7aae57aadd7aad67aace7aac77aabf7aab87aab17aaa97aaa27aa9b7aa9,
        0x47aa8d7aa867aa7f7aa787aa717aa6a7aa637aa5c7aa557aa4e7aa477aa417aa,
        0x3a7aa337aa2d7aa267aa207aa197aa137aa0c7aa067aa007a9f97a9f37a9ed7a,
        0x9e77a9e07a9da7a9d47a9ce7a9c87a9c27a9bc7a9b67a9b17a9ab7a9a57a99f7,
        0xa99a7a9947a98e7a9897a9837a97e7a9787a9737a96d7a9687a9637a95d7a958,
        0x7a9537a94e7a9497a9447a93f7a93a7a9357a9307a92b7a9267a9217a91c7a91,
        0x87a9137a90e7a90a7a9057a9007a8fc7a8f77a8f37a8ef7a8ea7a8e67a8e27a8,
        0xdd7a8d97a8d57a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b57a8b17a8ad7a,
        0x8aa7a8a67a8a27a89f7a89b7a8987a8947a8917a88d7a88a7a8877a8837a8807,
        0xa87d7a87a7a8767a8737a8707a86d7a86a7a8677a8647a8627a85f7a85c7a859,
        0x7a8577a8547a8517a84f7a84c7a84a7a8477a8457a8427a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 239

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
        checkHeight grid (reachTick 202 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P239
