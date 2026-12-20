import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffa83fe783fc883f9c83f6583f2383ed483e7c83e1983dac83d3583cb,
        0x683c2f83b9f83b0883a6b839c78391f83871837be837078364d83590834cf834,
        0x0c8334783280831b8830ef8302482f5982e8e82dc382cf882c2c82b6182a9782,
        0x9cc829038283b82773826ad825e882523824608239e822de8221f82161820a48,
        0x1fea81f3081e7881dc181d0c81c5981ba781af681a478199a818ee818438179a,
        0x816f28164c815a78150481462813c28132381286811e98114f810b58101d80f8,
        0x780ef180e5d80dca80d3980ca880c1980b8b80aff80a73809e980960808d8808,
        0x51807cc80747806c380641805c08053f804c080442803c580349802cd8025380,
        0x1da80161800ea800747fffe7ff897ff157fea37fe307fdbf7fd4f7fcdf7fc717,
        0xfc037fb967fb297fabe7fa537f9e97f9807f9177f8af7f8487f7e27f77c7f718,
        0x7f6b37f6507f5ed7f58b7f5297f4c87f4687f4087f3a97f34b7f2ed7f2907f23,
        0x37f1d77f17c7f1217f0c77f06d7f0147efbb7ef637ef0c7eeb57ee5f7ee097ed,
        0xb37ed5f7ed0a7ecb67ec637ec107ebbe7eb6c7eb1a7eac97ea797ea297e9d97e,
        0x98a7e93b7e8ed7e89f7e8527e8057e7b97e76c7e7217e6d57e68b7e6407e5f67,
        0xe5ac7e5637e51a7e4d27e48a7e4427e3fb7e3b47e36d7e3277e2e17e29b7e256,
        0x7e2117e1cd7e1897e1457e1017e0be7e07b7e0397dff77dfb57df747df327def,
        0x27deb17de717de317ddf17ddb27dd737dd347dcf67dcb87dc7a7dc3c7dbff7db,
        0xc27db857db497db0d7dad17da957da5a7da1f7d9e47d9a97d96f7d9357d8fb7d,
        0x8c27d8897d8507d8177d7de7d7a67d76e7d7367d6ff7d6c77d6907d65a7d6237,
        0xd5ed7d5b67d5817d54b7d5157d4e07d4ab7d4767d4427d40d7d3d97d3a57d372,
        0x7d33e7d30b7d2d87d2a57d2727d2407d20e7d1db7d1aa7d1787d1467d1157d0e,
        0x47d0b37d0837d0527d0227cff27cfc27cf927cf627cf337cf047ced57cea67ce,
        0x777ce497ce1a7cdec7cdbe7cd907cd637cd357cd087ccdb7ccae7cc817cc557c,
        0xc287cbfc7cbd07cba47cb787cb4c7cb217caf57caca7ca9f7ca747ca4a7ca1f7,
        0xc9f57c9cb7c9a07c9767c94d7c9237c8f97c8d07c8a77c87e7c8557c82c7c804,
        0x7c7db7c7b37c78a7c7627c73a7c7137c6eb7c6c37c69c7c6757c64e7c6277c60,
        0x07c5d97c5b27c58c7c5667c53f7c5197c4f37c4ce7c4a87c4827c45d7c4377c4,
        0x127c3ed7c3c87c3a37c37f7c35a7c3367c3117c2ed7c2c97c2a57c2817c25d7c,
        0x23a7c2167c1f37c1cf7c1ac7c1897c1667c1437c1207c0fe7c0db7c0b97c0977,
        0xc0747c0527c0307c00e7bfed7bfcb7bfa97bf887bf677bf457bf247bf037bee2,
        0x7bec27bea17be807be607be3f7be1f7bdff7bddf7bdbf7bd9f7bd7f7bd5f7bd3,
        0xf7bd207bd007bce17bcc27bca37bc847bc657bc467bc277bc087bbea7bbcb7bb,
        0xad7bb8f7bb707bb527bb347bb167baf87badb7babd7ba9f7ba827ba647ba477b,
        0xa2a7ba0d7b9f07b9d37b9b67b9997b97c7b95f7b9437b9267b90a7b8ee7b8d27,
        0xb8b57b8997b87d7b8617b8467b82a7b80e7b7f37b7d77b7bc7b7a07b7857b76a,
        0x7b74f7b7347b7197b6fe7b6e37b6c97b6ae7b6937b6797b65f7b6447b62a7b61,
        0x07b5f67b5dc7b5c27b5a87b58e7b5747b55b7b5417b5287b50e7b4f57b4dc7b4,
        0xc27b4a97b4907b4777b45e7b4457b42d7b4147b3fb7b3e37b3ca7b3b27b3997b,
        0x3817b3697b3517b3397b3217b3097b2f17b2d97b2c17b2a97b2927b27a7b2637,
        0xb24b7b2347b21d7b2057b1ee7b1d77b1c07b1a97b1927b17c7b1657b14e7b137,
        0x7b1217b10a7b0f47b0dd7b0c77b0b17b09b7b0857b06e7b0587b0427b02d7b01,
        0x77b0017afeb7afd67afc07afab7af957af807af6a7af557af407af2b7af167af,
        0x007aeeb7aed77aec27aead7ae987ae837ae6f7ae5a7ae467ae317ae1d7ae087a,
        0xdf47ade07adcc7adb87ada47ad907ad7c7ad687ad547ad407ad2c7ad197ad057,
        0xacf17acde7acca7acb77aca47ac907ac7d7ac6a7ac577ac447ac317ac1e7ac0b,
        0x7abf87abe57abd27abc07abad7ab9b7ab887ab767ab637ab517ab3e7ab2c7ab1,
        0xa7ab087aaf67aae37aad17aabf7aaae7aa9c7aa8a7aa787aa667aa557aa437aa,
        0x327aa207aa0f7a9fd7a9ec7a9da7a9c97a9b87a9a77a9967a9857a9747a9637a,
        0x9527a9417a9307a91f7a90f7a8fe7a8ed7a8dd7a8cc7a8bc7a8ab7a89b7a88a7,
        0xa87a7a86a7a85a7a84a7a8397a8297a8197a8097a7fa7a7ea7a7da7a7ca7a7ba,
        0x7a7ab7a79b7a78b7a77c7a76c7a75d7a74e7a73e7a72f7a7207a7107a7017a6f,
        0x27a6e37a6d47a6c57a6b67a6a77a6987a68a7a67b7a66c7a65d7a64f7a6407a6,
        0x327a6237a6157a6067a5f87a5ea7a5db7a5cd7a5bf7a5b17a5a37a5957a5877a,
        0x5797a56b7a55d7a54f7a5417a5337a5267a5187a50a7a4fd7a4ef7a4e27a4d47,
        0xa4c77a4ba7a4ac7a49f7a4927a4857a4777a46a7a45d7a4507a4437a4367a429,
        0x7a41d7a4107a4037a3f67a3ea7a3dd7a3d07a3c47a3b77a3ab7a39e7a3927a38,
        0x67a3797a36d7a3617a3557a3497a33c7a3307a3247a3187a30c7a3017a2f57a2,
        0xe97a2dd7a2d17a2c67a2ba7a2ae7a2a37a2977a28c7a2807a2757a26a7a25e7a,
        0x2537a2487a23c7a2317a2267a21b7a2107a2057a1fa7a1ef7a1e47a1d97a1cf7,
        0xa1c47a1b97a1ae7a1a47a1997a18f7a1847a17a7a16f7a1657a15a7a1507a146,
        0x7a13c7a1317a1277a11d7a1137a1097a0ff7a0f57a0eb7a0e17a0d77a0cd7a0c,
        0x47a0ba7a0b07a0a67a09d7a0937a08a7a0807a0777a06d7a0647a05b7a0517a0,
        0x487a03f7a0367a02c7a0237a01a7a0117a00879fff79ff679fed79fe579fdc79,
        0xfd379fca79fc279fb979fb079fa879f9f79f9779f8e79f8679f7d79f7579f6d7,
        0x9f6479f5c79f5479f4c79f4479f3c79f3479f2c79f2479f1c79f1479f0c79f04,
        0x79efc79ef579eed79ee579ede79ed679ecf79ec779ec079eb879eb179eaa79ea,
        0x279e9b79e9479e8d79e8579e7e79e7779e7079e6979e6279e5b79e5479e4e79e,
        0x4779e4079e3979e3379e2c79e2579e1f79e1879e1279e0b79e0579dfe79df879,
        0xdf279deb79de579ddf79dd979dd379dcd79dc779dc179dbb79db579daf79da97,
        0x9da379d9d79d9879d9279d8c79d8779d8179d7c79d7679d7179d6b79d6679d60,
        0x79d5b79d5679d5179d4b79d4679d4179d3c79d3779d3279d2d79d2879d2379d1,
        0xe79d1a79d1579d1079d0b79d0779d0279cfe79cf979cf579cf079cec79ce779c,
        0xe379cdf79cdb79cd679cd279cce79cca79cc679cc279cbe79cba79cb679cb279,
        0xcae79cab79ca779ca379ca079c9c79c9879c9579c9179c8e79c8a79c8779c847,
        0x9c8079c7d79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5979c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83ffd83ff083fd783fb283f8183f4483efb83ea883e4a83de283d7083cf583c7,
        0x283be683b5383ab983a1983973838c78381783762836aa835ee8352f8346d833,
        0xa9832e38321c831538308982fbe82ef382e2882d5c82c9182bc682afb82a3182,
        0x9678289e827d68270f8264a82585824c1823ff8233e8227e821bf82102820468,
        0x1f8c81ed381e1c81d6681cb281bff81b4e81a9e819f08194381898817ee81746,
        0x8169f815f981555814b38141281372812d4812378119c811028106980fd180f3,
        0xb80ea780e1380d8180cf080c6080bd280b4580ab980a2e809a48091c80894808,
        0x0e807898070580682806008057f805008048180403803868030b802908021680,
        0x19d80125800af800387ffc37ff4f7fedc7fe697fdf87fd877fd177fca87fc397,
        0xfbcc7fb5f7faf37fa887fa1e7f9b47f94b7f8e37f87c7f8157f7af7f74a7f6e5,
        0x7f6817f61e7f5bc7f55a7f4f87f4987f4387f3d97f37a7f31c7f2be7f2627f20,
        0x57f1aa7f14e7f0f47f09a7f0417efe87ef8f7ef387eee07ee8a7ee347edde7ed,
        0x897ed347ece07ec8c7ec397ebe77eb957eb437eaf27eaa17ea517ea017e9b27e,
        0x9637e9147e8c67e8797e82b7e7df7e7927e7467e6fb7e6b07e6657e61b7e5d17,
        0xe5887e53f7e4f67e4ae7e4667e41e7e3d77e3907e34a7e3047e2be7e2797e234,
        0x7e1ef7e1ab7e1677e1237e0e07e09d7e05a7e0187dfd67df947df537df127ded,
        0x17de917de517de117ddd17dd927dd537dd157dcd77dc997dc5b7dc1d7dbe07db,
        0xa37db677db2b7daef7dab37da777da3c7da017d9c77d98c7d9527d9187d8df7d,
        0x8a57d86c7d8337d7fa7d7c27d78a7d7527d71a7d6e37d6ac7d6757d63e7d6087,
        0xd5d17d59b7d5667d5307d4fb7d4c67d4917d45c7d4287d3f37d3bf7d38c7d358,
        0x7d3257d2f17d2be7d28c7d2597d2277d1f47d1c27d1917d15f7d12e7d0fd7d0c,
        0xc7d09b7d06a7d03a7d00a7cfda7cfaa7cf7a7cf4b7cf1b7ceec7cebd7ce8e7ce,
        0x607ce317ce037cdd57cda77cd7a7cd4c7cd1f7ccf17ccc47cc987cc6b7cc3e7c,
        0xc127cbe67cbba7cb8e7cb627cb377cb0b7cae07cab57ca8a7ca5f7ca347ca0a7,
        0xc9e07c9b57c98b7c9627c9387c90e7c8e57c8bc7c8927c8697c8417c8187c7ef,
        0x7c7c77c79f7c7767c74e7c7267c6ff7c6d77c6b07c6887c6617c63a7c6137c5e,
        0xc7c5c67c59f7c5797c5527c52c7c5067c4e07c4bb7c4957c46f7c44a7c4257c4,
        0x007c3db7c3b67c3917c36c7c3487c3237c2ff7c2db7c2b77c2937c26f7c24b7c,
        0x2287c2047c1e17c1be7c19b7c1787c1557c1327c10f7c0ed7c0ca7c0a87c0857,
        0xc0637c0417c01f7bffe7bfdc7bfba7bf997bf777bf567bf357bf147bef37bed2,
        0x7beb17be907be707be4f7be2f7be0f7bdef7bdcf7bdaf7bd8f7bd6f7bd4f7bd3,
        0x07bd107bcf17bcd17bcb27bc937bc747bc557bc367bc187bbf97bbdb7bbbc7bb,
        0x9e7bb7f7bb617bb437bb257bb077bae97bacc7baae7ba917ba737ba567ba387b,
        0xa1b7b9fe7b9e17b9c47b9a77b98a7b96e7b9517b9357b9187b8fc7b8e07b8c37,
        0xb8a77b88b7b86f7b8547b8387b81c7b8007b7e57b7c97b7ae7b7937b7787b75c,
        0x7b7417b7267b70c7b6f17b6d67b6bb7b6a17b6867b66c7b6517b6377b61d7b60,
        0x37b5e97b5cf7b5b57b59b7b5817b5687b54e7b5347b51b7b5027b4e87b4cf7b4,
        0xb67b49d7b4847b46b7b4527b4397b4207b4087b3ef7b3d67b3be7b3a67b38d7b,
        0x3757b35d7b3457b32d7b3157b2fd7b2e57b2cd7b2b57b29e7b2867b26f7b2577,
        0xb2407b2287b2117b1fa7b1e37b1cc7b1b57b19e7b1877b1707b1597b1437b12c,
        0x7b1167b0ff7b0e97b0d27b0bc7b0a67b0907b0797b0637b04d7b0387b0227b00,
        0xc7aff67afe07afcb7afb57afa07af8a7af757af607af4a7af357af207af0b7ae,
        0xf67aee17aecc7aeb77aea27ae8e7ae797ae647ae507ae3b7ae277ae137adfe7a,
        0xdea7add67adc27adae7ad9a7ad867ad727ad5e7ad4a7ad367ad227ad0f7acfb7,
        0xace87acd47acc17acad7ac9a7ac877ac747ac607ac4d7ac3a7ac277ac147ac01,
        0x7abef7abdc7abc97abb67aba47ab917ab7f7ab6c7ab5a7ab487ab357ab237ab1,
        0x17aaff7aaec7aada7aac87aab67aaa57aa937aa817aa6f7aa5e7aa4c7aa3a7aa,
        0x297aa177aa067a9f47a9e37a9d27a9c17a9af7a99e7a98d7a97c7a96b7a95a7a,
        0x9497a9387a9287a9177a9067a8f67a8e57a8d47a8c47a8b37a8a37a8937a8827,
        0xa8727a8627a8527a8427a8317a8217a8117a8017a7f27a7e27a7d27a7c27a7b3,
        0x7a7a37a7937a7847a7747a7657a7557a7467a7377a7277a7187a7097a6fa7a6e,
        0xb7a6dc7a6cd7a6be7a6af7a6a07a6917a6827a6737a6657a6567a6477a6397a6,
        0x2a7a61c7a60d7a5ff7a5f17a5e27a5d47a5c67a5b87a5aa7a59c7a58e7a5807a,
        0x5727a5647a5567a5487a53a7a52d7a51f7a5117a5047a4f67a4e97a4db7a4ce7,
        0xa4c07a4b37a4a67a4987a48b7a47e7a4717a4647a4577a44a7a43d7a4307a423,
        0x7a4167a4097a3fd7a3f07a3e37a3d77a3ca7a3be7a3b17a3a57a3987a38c7a38,
        0x07a3737a3677a35b7a34f7a3427a3367a32a7a31e7a3127a3067a2fb7a2ef7a2,
        0xe37a2d77a2cb7a2c07a2b47a2a97a29d7a2927a2867a27b7a26f7a2647a2597a,
        0x24d7a2427a2377a22c7a2217a2167a20b7a2007a1f57a1ea7a1df7a1d47a1c97,
        0xa1be7a1b47a1a97a19e7a1947a1897a17f7a1747a16a7a1607a1557a14b7a141,
        0x7a1367a12c7a1227a1187a10e7a1047a0fa7a0f07a0e67a0dc7a0d27a0c87a0b,
        0xf7a0b57a0ab7a0a27a0987a08e7a0857a07b7a0727a0697a05f7a0567a04d7a0,
        0x437a03a7a0317a0287a01f7a0167a00d7a00479ffb79ff279fe979fe079fd779,
        0xfcf79fc679fbd79fb579fac79fa379f9b79f9279f8a79f8279f7979f7179f697,
        0x9f6079f5879f5079f4879f4079f3879f3079f2879f2079f1879f1079f0879f00,
        0x79ef979ef179ee979ee279eda79ed279ecb79ec379ebc79eb579ead79ea679e9,
        0xf79e9779e9079e8979e8279e7b79e7479e6d79e6679e5f79e5879e5179e4a79e,
        0x4379e3d79e3679e2f79e2979e2279e1b79e1579e0e79e0879e0279dfb79df579,
        0xdef79de879de279ddc79dd679dd079dca79dc479dbe79db879db279dac79da67,
        0x9da079d9a79d9579d8f79d8979d8479d7e79d7979d7379d6e79d6879d6379d5e,
        0x79d5879d5379d4e79d4979d4479d3f79d3a79d3579d3079d2b79d2679d2179d1,
        0xc79d1779d1379d0e79d0979d0579d0079cfb79cf779cf279cee79cea79ce579c,
        0xe179cdd79cd879cd479cd079ccc79cc879cc479cc079cbc79cb879cb479cb079,
        0xcad79ca979ca579ca179c9e79c9a79c9779c9379c9079c8c79c8979c8579c827,
        0x9c7f79c7c79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5b,
        0x79c5879c5579c5379c5079c4d79c4b79c4879c4679c4379c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 240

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
        checkHeight grid (reachTick 199 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P240
