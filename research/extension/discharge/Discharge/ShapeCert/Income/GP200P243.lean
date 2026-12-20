import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bf784bdd84bb284b7784b2b84ad084a65849ed84967848d5848368478,
        0xe846dc846208455c84491843bf842e98420d8412c8404883f6283e7983d8d83c,
        0xa183bb383ac5839d6838e7837f98370b8361e83532834488335d832758318f83,
        0x0aa82fc782ee582e0582d2782c4c82b7282a9a829c5828f18282082750826838,
        0x25b7824ee82427823628229f821de8211f8206281fa781eee81e3681d8181ccd,
        0x81c1c81b6c81abe81a1281967818be8181781772816ce8162c8158c814ed8145,
        0x0813b48131a81281811e981153810bf8102c80f9a80f0a80e7b80ded80d6180c,
        0xd580c4c80bc380b3b80ab580a30809ac80929808a880827807a880729806ac80,
        0x630805b48053a804c180449803d28035b802e680271801fe8018b8011a800a98,
        0x00397ffca7ff5b7feee7fe817fe157fdaa7fd407fcd77fc6e7fc067fb9f7fb38,
        0x7fad37fa6e7fa097f9a67f9437f8e17f87f7f81e7f7be7f75e7f6ff7f6a17f64,
        0x37f5e67f58a7f52e7f4d37f4787f41e7f3c47f36c7f3137f2bb7f2647f20d7f1,
        0xb77f1617f10c7f0b87f0647f0107efbd7ef6a7ef187eec77ee757ee257edd47e,
        0xd857ed357ece77ec987ec4a7ebfd7ebb07eb637eb177eacb7ea807ea357e9ea7,
        0xe9a07e9577e90d7e8c47e87c7e8347e7ec7e7a57e75e7e7177e6d17e68b7e645,
        0x7e6007e5bb7e5777e5337e4ef7e4ab7e4687e4267e3e37e3a17e35f7e31e7e2d,
        0xd7e29c7e25c7e21b7e1dc7e19c7e15d7e11e7e0df7e0a17e0637e0257dfe87df,
        0xaa7df6e7df317def57deb97de7d7de417de067ddcb7dd907dd567dd1c7dce27d,
        0xca87dc6f7dc367dbfd7dbc47db8c7db547db1c7dae47daad7da767da3f7da087,
        0xd9d27d99b7d9657d9307d8fa7d8c57d8907d85b7d8267d7f27d7be7d78a7d756,
        0x7d7227d6ef7d6bc7d6897d6567d6237d5f17d5bf7d58d7d55b7d52a7d4f97d4c,
        0x87d4977d4667d4357d4057d3d57d3a57d3757d3457d3167d2e77d2b87d2897d2,
        0x5a7d22c7d1fd7d1cf7d1a17d1737d1467d1187d0eb7d0be7d0917d0647d0387d,
        0x00b7cfdf7cfb37cf877cf5b7cf2f7cf047ced97cead7ce827ce587ce2d7ce027,
        0xcdd87cdae7cd847cd5a7cd307cd067ccdd7ccb37cc8a7cc617cc387cc0f7cbe7,
        0x7cbbe7cb967cb6e7cb467cb1e7caf67cace7caa77ca807ca587ca317ca0a7c9e,
        0x37c9bd7c9967c9707c9497c9237c8fd7c8d77c8b27c88c7c8667c8417c81c7c7,
        0xf67c7d17c7ad7c7887c7637c73f7c71a7c6f67c6d27c6ae7c68a7c6667c6427c,
        0x61e7c5fb7c5d87c5b47c5917c56e7c54b7c5287c5067c4e37c4c17c49e7c47c7,
        0xc45a7c4387c4167c3f47c3d27c3b17c38f7c36e7c34d7c32b7c30a7c2e97c2c8,
        0x7c2a87c2877c2667c2467c2267c2057c1e57c1c57c1a57c1857c1657c1467c12,
        0x67c1077c0e77c0c87c0a97c08a7c06b7c04c7c02d7c00e7bff07bfd17bfb37bf,
        0x947bf767bf587bf3a7bf1c7befe7bee07bec37bea57be877be6a7be4d7be2f7b,
        0xe127bdf57bdd87bdbb7bd9e7bd827bd657bd487bd2c7bd0f7bcf37bcd77bcbb7,
        0xbc9f7bc837bc677bc4b7bc2f7bc137bbf87bbdc7bbc17bba57bb8a7bb6f7bb54,
        0x7bb397bb1e7bb037bae87bace7bab37ba987ba7e7ba637ba497ba2f7ba157b9f,
        0xb7b9e17b9c77b9ad7b9937b9797b95f7b9467b92c7b9137b8fa7b8e07b8c77b8,
        0xae7b8957b87c7b8637b84a7b8317b8197b8007b7e77b7cf7b7b67b79e7b7867b,
        0x76d7b7557b73d7b7257b70d7b6f57b6dd7b6c67b6ae7b6967b67f7b6677b6507,
        0xb6397b6217b60a7b5f37b5dc7b5c57b5ae7b5977b5807b5697b5537b53c7b525,
        0x7b50f7b4f87b4e27b4cc7b4b57b49f7b4897b4737b45d7b4477b4317b41b7b40,
        0x67b3f07b3da7b3c57b3af7b39a7b3847b36f7b35a7b3447b32f7b31a7b3057b2,
        0xf07b2db7b2c67b2b17b29d7b2887b2737b25f7b24a7b2367b2217b20d7b1f97b,
        0x1e47b1d07b1bc7b1a87b1947b1807b16c7b1587b1457b1317b11d7b10a7b0f67,
        0xb0e37b0cf7b0bc7b0a87b0957b0827b06f7b05c7b0487b0357b0227b0107affd,
        0x7afea7afd77afc47afb27af9f7af8d7af7a7af687af557af437af317af1f7af0,
        0xc7aefa7aee87aed67aec47aeb27aea07ae8f7ae7d7ae6b7ae597ae487ae367ae,
        0x257ae137ae027adf17addf7adce7adbd7adac7ad9b7ad897ad787ad677ad577a,
        0xd467ad357ad247ad137ad037acf27ace27acd17acc17acb07aca07ac8f7ac7f7,
        0xac6f7ac5f7ac4f7ac3e7ac2e7ac1e7ac0e7abff7abef7abdf7abcf7abbf7abb0,
        0x7aba07ab907ab817ab717ab627ab537ab437ab347ab257ab157ab067aaf77aae,
        0x87aad97aaca7aabb7aaac7aa9d7aa8f7aa807aa717aa627aa547aa457aa377aa,
        0x287aa1a7aa0b7a9fd7a9ef7a9e07a9d27a9c47a9b67a9a87a99a7a98c7a97e7a,
        0x9707a9627a9547a9467a9397a92b7a91d7a9107a9027a8f57a8e77a8da7a8cc7,
        0xa8bf7a8b27a8a47a8977a88a7a87d7a8707a8637a8567a8497a83c7a82f7a822,
        0x7a8157a8087a7fc7a7ef7a7e27a7d67a7c97a7bd7a7b07a7a47a7977a78b7a77,
        0xf7a7727a7667a75a7a74e7a7427a7367a72a7a71e7a7127a7067a6fa7a6ee7a6,
        0xe27a6d77a6cb7a6bf7a6b47a6a87a69d7a6917a6867a67a7a66f7a6647a6587a,
        0x64d7a6427a6377a62b7a6207a6157a60a7a5ff7a5f47a5ea7a5df7a5d47a5c97,
        0xa5be7a5b47a5a97a59e7a5947a5897a57f7a5747a56a7a5607a5557a54b7a541,
        0x7a5377a52c7a5227a5187a50e7a5047a4fa7a4f07a4e67a4dc7a4d37a4c97a4b,
        0xf7a4b57a4ac7a4a27a4987a48f7a4857a47c7a4727a4697a4607a4567a44d7a4,
        0x447a43b7a4327a4287a41f7a4167a40d7a4047a3fb7a3f27a3ea7a3e17a3d87a,
        0x3cf7a3c77a3be7a3b57a3ad7a3a47a39c7a3937a38b7a3827a37a7a3727a3697,
        0xa3617a3597a3517a3497a3417a3397a3317a3297a3217a3197a3117a3097a301,
        0x7a2fa7a2f27a2ea7a2e37a2db7a2d37a2cc7a2c57a2bd7a2b67a2ae7a2a77a2a,
        0x07a2987a2917a28a7a2837a27c7a2757a26e7a2677a2607a2597a2527a24b7a2,
        0x457a23e7a2377a2307a22a7a2237a21d7a2167a2107a2097a2037a1fc7a1f67a,
        0x1f07a1ea7a1e37a1dd7a1d77a1d17a1cb7a1c57a1bf7a1b97a1b37a1ad7a1a77,
        0xa1a27a19c7a1967a1907a18b7a1857a1807a17a7a1757a16f7a16a7a1647a15f,
        0x7a15a7a1557a14f7a14a7a1457a1407a13b7a1367a1317a12c7a1277a1227a11,
        0xd7a1197a1147a10f7a10a7a1067a1017a0fd7a0f87a0f47a0ef7a0eb7a0e77a0,
        0xe27a0de7a0da7a0d67a0d17a0cd7a0c97a0c57a0c17a0bd7a0b97a0b57a0b27a,
        0x0ae7a0aa7a0a67a0a37a09f7a09b7a0987a0947a0917a08d7a08a7a0877a0837,
        0xa0807a07d7a07a7a0767a0737a0707a06d7a06a7a0677a0647a0617a05f7a05c,
        0x7a0597a0567a0547a0517a04e7a04c7a0497a0477a0447a0427a0407a03d7a03,
        0xb7a0397a0377a0357a0327a0307a02e7a02c7a02b7a0297a0277a0257a0237a0,
        0x217a0207a01e7a01d7a01b7a01a7a0187a0177a0157a0147a0137a0117a0107a,
        0x00f7a00e7a00d7a00c7a00b7a00a7a0097a0087a0077a0067a0067a0057a0047,
        0xa0047a0037a0037a0027a0027a0017a0017a0017a0017a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfc84bea84bc884b9484b5084afd84a9a84a29849aa8491e84885847e28473,
        0x48467d845bd844f684427843538427a8419b840b983fd483eec83e0283d1683c,
        0x2983b3b83a4d8395e8386f8378183694835a7834bc833d2832e8832018311b83,
        0x03782f5582e7482d9582cb982bde82b0682a2f8295a82888827b7826e98261c8,
        0x25528248a823c4823008223e8217e820c08200381f4981e9181ddb81d2781c74,
        0x81bc381b1481a67819bc819128186a817c4817208167d815dc8153c8149e8140,
        0x181366812cd812358119e811098107580fe380f5280ec280e3480da680d1b80c,
        0x9080c0780b7f80af880a72809ee8096a808e880867807e780768806ea8066e80,
        0x5f280577804fd804858040d8039680320802ab80237801c480152800e1800718,
        0x00017ff927ff247feb77fe4b7fde07fd757fd0b7fca27fc3a7fbd27fb6b7fb05,
        0x7faa07fa3b7f9d77f9747f9127f8b07f84e7f7ee7f78e7f72f7f6d07f6727f61,
        0x57f5b87f55c7f5007f4a57f44b7f3f17f3987f33f7f2e77f2907f2397f1e27f1,
        0x8c7f1377f0e27f08e7f03a7efe67ef937ef417eeef7ee9e7ee4d7edfc7edac7e,
        0xd5d7ed0e7ecbf7ec717ec237ebd67eb897eb3d7eaf17eaa57ea5a7ea107e9c57,
        0xe97b7e9327e8e97e8a07e8587e8107e7c87e7817e73a7e6f47e6ae7e6687e623,
        0x7e5de7e5997e5557e5117e4cd7e48a7e4477e4047e3c27e3807e33f7e2fd7e2b,
        0xc7e27c7e23b7e1fb7e1bc7e17c7e13d7e0fe7e0c07e0827e0447e0067dfc97df,
        0x8c7df4f7df137ded67de9b7de5f7de247dde87ddae7dd737dd397dcff7dcc57d,
        0xc8b7dc527dc197dbe07dba87db707db387db007dac87da917da5a7da237d9ed7,
        0xd9b67d9807d94a7d9157d8df7d8aa7d8757d8407d80c7d7d87d7a37d7707d73c,
        0x7d7087d6d57d6a27d66f7d63d7d60a7d5d87d5a67d5747d5437d5117d4e07d4a,
        0xf7d47e7d44e7d41d7d3ed7d3bd7d38d7d35d7d32e7d2fe7d2cf7d2a07d2727d2,
        0x437d2157d1e67d1b87d18a7d15d7d12f7d1027d0d47d0a77d07b7d04e7d0217c,
        0xff57cfc97cf9d7cf717cf457cf1a7ceee7cec37ce987ce6d7ce427ce187cded7,
        0xcdc37cd997cd6f7cd457cd1b7ccf17ccc87cc9f7cc767cc4d7cc247cbfb7cbd3,
        0x7cbaa7cb827cb5a7cb327cb0a7cae27cabb7ca937ca6c7ca457ca1e7c9f77c9d,
        0x07c9a97c9837c95d7c9367c9107c8ea7c8c47c89f7c8797c8547c82e7c8097c7,
        0xe47c7bf7c79a7c7757c7517c72c7c7087c6e47c6c07c69c7c6787c6547c6307c,
        0x60d7c5e97c5c67c5a37c5807c55d7c53a7c5177c4f47c4d27c4af7c48d7c46b7,
        0xc4497c4277c4057c3e37c3c27c3a07c37f7c35d7c33c7c31b7c2fa7c2d97c2b8,
        0x7c2977c2777c2567c2367c2157c1f57c1d57c1b57c1957c1757c1567c1367c11,
        0x67c0f77c0d87c0b87c0997c07a7c05b7c03c7c01e7bfff7bfe07bfc27bfa47bf,
        0x857bf677bf497bf2b7bf0d7beef7bed17beb47be967be797be5b7be3e7be217b,
        0xe047bde77bdca7bdad7bd907bd737bd577bd3a7bd1e7bd017bce57bcc97bcad7,
        0xbc917bc757bc597bc3d7bc217bc067bbea7bbcf7bbb37bb987bb7d7bb617bb46,
        0x7bb2b7bb107baf67badb7bac07baa67ba8b7ba717ba567ba3c7ba227ba087b9e,
        0xe7b9d47b9ba7b9a07b9867b96c7b9537b9397b9207b9067b8ed7b8d47b8ba7b8,
        0xa17b8887b86f7b8567b83e7b8257b80c7b7f47b7db7b7c37b7aa7b7927b77a7b,
        0x7617b7497b7317b7197b7017b6e97b6d27b6ba7b6a27b68b7b6737b65c7b6447,
        0xb62d7b6167b5fe7b5e77b5d07b5b97b5a27b58b7b5757b55e7b5477b5317b51a,
        0x7b5047b4ed7b4d77b4c17b4aa7b4947b47e7b4687b4527b43c7b4267b4107b3f,
        0xb7b3e57b3cf7b3ba7b3a47b38f7b3797b3647b34f7b33a7b3257b3107b2fa7b2,
        0xe67b2d17b2bc7b2a77b2927b27e7b2697b2547b2407b22c7b2177b2037b1ef7b,
        0x1da7b1c67b1b27b19e7b18a7b1767b1627b14f7b13b7b1277b1137b1007b0ec7,
        0xb0d97b0c57b0b27b09f7b08b7b0787b0657b0527b03f7b02c7b0197b0067aff3,
        0x7afe17afce7afbb7afa97af967af837af717af5f7af4c7af3a7af287af157af0,
        0x37aef17aedf7aecd7aebb7aea97ae987ae867ae747ae627ae517ae3f7ae2e7ae,
        0x1c7ae0b7adf97ade87add77adc57adb47ada37ad927ad817ad707ad5f7ad4e7a,
        0xd3d7ad2c7ad1c7ad0b7acfa7acea7acd97acc97acb87aca87ac987ac877ac777,
        0xac677ac577ac467ac367ac267ac167ac067abf77abe77abd77abc77abb77aba8,
        0x7ab987ab897ab797ab6a7ab5a7ab4b7ab3c7ab2c7ab1d7ab0e7aaff7aaf07aae,
        0x17aad27aac37aab47aaa57aa967aa877aa787aa6a7aa5b7aa4d7aa3e7aa2f7aa,
        0x217aa137aa047a9f67a9e87a9d97a9cb7a9bd7a9af7a9a17a9937a9857a9777a,
        0x9697a95b7a94d7a93f7a9327a9247a9167a9097a8fb7a8ee7a8e07a8d37a8c67,
        0xa8b87a8ab7a89e7a8907a8837a8767a8697a85c7a84f7a8427a8357a8287a81b,
        0x7a80f7a8027a7f57a7e97a7dc7a7cf7a7c37a7b67a7aa7a79d7a7917a7857a77,
        0x87a76c7a7607a7547a7487a73c7a7307a7247a7187a70c7a7007a6f47a6e87a6,
        0xdc7a6d17a6c57a6b97a6ae7a6a27a6977a68b7a6807a6757a6697a65e7a6537a,
        0x6477a63c7a6317a6267a61b7a6107a6057a5fa7a5ef7a5e47a5d97a5cf7a5c47,
        0xa5b97a5ae7a5a47a5997a58f7a5847a57a7a56f7a5657a55a7a5507a5467a53c,
        0x7a5317a5277a51d7a5137a5097a4ff7a4f57a4eb7a4e17a4d77a4ce7a4c47a4b,
        0xa7a4b07a4a77a49d7a4947a48a7a4817a4777a46e7a4647a45b7a4527a4497a4,
        0x3f7a4367a42d7a4247a41b7a4127a4097a4007a3f77a3ee7a3e57a3dc7a3d47a,
        0x3cb7a3c27a3ba7a3b17a3a87a3a07a3977a38f7a3877a37e7a3767a36e7a3657,
        0xa35d7a3557a34d7a3457a33d7a3357a32d7a3257a31d7a3157a30d7a3057a2fd,
        0x7a2f67a2ee7a2e67a2df7a2d77a2d07a2c87a2c17a2b97a2b27a2ab7a2a37a29,
        0xc7a2957a28e7a2877a27f7a2787a2717a26a7a2637a25c7a2567a24f7a2487a2,
        0x417a23a7a2347a22d7a2267a2207a2197a2137a20c7a2067a2007a1f97a1f37a,
        0x1ed7a1e67a1e07a1da7a1d47a1ce7a1c87a1c27a1bc7a1b67a1b07a1aa7a1a47,
        0xa19f7a1997a1937a18e7a1887a1827a17d7a1777a1727a16c7a1677a1627a15c,
        0x7a1577a1527a14d7a1487a1427a13d7a1387a1337a12e7a12a7a1257a1207a11,
        0xb7a1167a1127a10d7a1087a1047a0ff7a0fa7a0f67a0f27a0ed7a0e97a0e47a0,
        0xe07a0dc7a0d87a0d37a0cf7a0cb7a0c77a0c37a0bf7a0bb7a0b77a0b37a0b07a,
        0x0ac7a0a87a0a47a0a17a09d7a09a7a0967a0937a08f7a08c7a0887a0857a0827,
        0xa07e7a07b7a0787a0757a0727a06f7a06c7a0697a0667a0637a0607a05d7a05a,
        0x7a0587a0557a0527a0507a04d7a04b7a0487a0467a0437a0417a03f7a03c7a03,
        0xa7a0387a0367a0347a0317a02f7a02d7a02b7a02a7a0287a0267a0247a0227a0,
        0x217a01f7a01d7a01c7a01a7a0197a0177a0167a0157a0137a0127a0117a0107a,
        0x00e7a00d7a00c7a00b7a00a7a0097a0087a0087a0077a0067a0057a0057a0047,
        0xa0037a0037a0027a0027a0027a0017a0017a0017a0007a0007a0007a0007a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 200 243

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
        checkHeight grid (reachTick 200 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 200 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 200 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP200P243
