import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857f5857d6857a185759856fd8568f8560e8557e854df8543085374852a,
        0xe851dc851018501d84f3384e4184d4c84c5184b5284a528494f8484a84744846,
        0x3e84538844328432c84227841248402283f2283e2483d2883c2d83b3583a3f83,
        0x94c8385b8376c8368083596834b0833cb832e9832098312d8305282f7a82ea48,
        0x2dd182d0182c3382b6782a9d829d6829118284f8278e826d0826148255a824a2,
        0x823ec8233882286821d7821288207c81fd281f2a81e8381dde81d3b81c9981bf,
        0xa81b5b81abf81a248198a818f38185c817c781734816a28161181582814f4814,
        0x68813dc81352812ca81242811bc81137810b38103180faf80f2f80eb080e3280,
        0xdb580d3980cbe80c4480bcb80b5380adc80a66809f18097d8090a80898808278,
        0x07b780747806d88066b805fe8059280526804bc80452803e9803818031a802b3,
        0x8024d801e88018480120800bd8005b7fff97ff987ff387fed97fe7a7fe1b7fdb,
        0xe7fd617fd047fca87fc4d7fbf27fb987fb3f7fae67fa8e7fa367f9df7f9887f9,
        0x327f8dd7f8887f8337f7df7f78c7f7397f6e67f6947f6437f5f27f5a17f5517f,
        0x5027f4b37f4647f4167f3c87f37b7f32e7f2e27f2967f24a7f1ff7f1b47f16a7,
        0xf1207f0d77f08e7f0457effd7efb57ef6d7ef267eedf7ee997ee537ee0d7edc8,
        0x7ed837ed3e7ecfa7ecb67ec737ec307ebed7ebaa7eb687eb277eae57eaa47ea6,
        0x37ea237e9e27e9a27e9637e9247e8e57e8a67e8687e82a7e7ec7e7ae7e7717e7,
        0x347e6f87e6bb7e67f7e6447e6087e5cd7e5927e5577e51d7e4e37e4a97e46f7e,
        0x4367e3fd7e3c47e38b7e3537e31b7e2e37e2ab7e2747e23d7e2067e1d07e1997,
        0xe1637e12d7e0f77e0c27e08d7e0587e0237dfee7dfba7df867df527df1e7deeb,
        0x7deb77de847de517de1f7ddec7ddba7dd887dd567dd257dcf37dcc27dc917dc6,
        0x07dc307dbff7dbcf7db9f7db6f7db3f7db107dae07dab17da827da547da257d9,
        0xf77d9c87d99a7d96d7d93f7d9117d8e47d8b77d88a7d85d7d8307d8047d7d77d,
        0x7ab7d77f7d7537d7287d6fc7d6d17d6a67d67b7d6507d6257d5fa7d5d07d5a67,
        0xd57c7d5527d5287d4fe7d4d57d4ab7d4827d4597d4307d4077d3df7d3b67d38e,
        0x7d3667d33e7d3167d2ee7d2c67d29f7d2777d2507d2297d2027d1db7d1b57d18,
        0xe7d1687d1417d11b7d0f57d0cf7d0a97d0847d05e7d0397d0147cfee7cfc97cf,
        0xa47cf807cf5b7cf367cf127ceee7ceca7cea67ce827ce5e7ce3a7ce167cdf37c,
        0xdd07cdac7cd897cd667cd437cd217ccfe7ccdb7ccb97cc977cc747cc527cc307,
        0xcc0e7cbed7cbcb7cba97cb887cb667cb457cb247cb037cae27cac17caa07ca80,
        0x7ca5f7ca3f7ca1f7c9fe7c9de7c9be7c99e7c97e7c95f7c93f7c9207c9007c8e,
        0x17c8c27c8a27c8837c8647c8457c8277c8087c7e97c7cb7c7ad7c78e7c7707c7,
        0x527c7347c7167c6f87c6da7c6bd7c69f7c6827c6647c6477c62a7c60d7c5f07c,
        0x5d37c5b67c5997c57c7c5607c5437c5277c50a7c4ee7c4d27c4b67c49a7c47e7,
        0xc4627c4467c42a7c40f7c3f37c3d87c3bc7c3a17c3867c36b7c3507c3357c31a,
        0x7c2ff7c2e47c2c97c2af7c2947c27a7c2607c2457c22b7c2117c1f77c1dd7c1c,
        0x37c1a97c18f7c1767c15c7c1437c1297c1107c0f67c0dd7c0c47c0ab7c0927c0,
        0x797c0607c0477c02f7c0167bffd7bfe57bfcc7bfb47bf9c7bf837bf6b7bf537b,
        0xf3b7bf237bf0b7bef37bedc7bec47beac7be957be7d7be667be4e7be377be207,
        0xbe097bdf17bdda7bdc37bdad7bd967bd7f7bd687bd527bd3b7bd247bd0e7bcf8,
        0x7bce17bccb7bcb57bc9f7bc897bc737bc5d7bc477bc317bc1b7bc057bbf07bbd,
        0xa7bbc57bbaf7bb9a7bb847bb6f7bb5a7bb457bb307bb1a7bb057baf17badc7ba,
        0xc77bab27ba9d7ba897ba747ba607ba4b7ba377ba227ba0e7b9fa7b9e67b9d27b,
        0x9bd7b9a97b9967b9827b96e7b95a7b9467b9337b91f7b90b7b8f87b8e47b8d17,
        0xb8be7b8aa7b8977b8847b8717b85e7b84b7b8387b8257b8127b7ff7b7ec7b7da,
        0x7b7c77b7b47b7a27b78f7b77d7b76b7b7587b7467b7347b7227b70f7b6fd7b6e,
        0xb7b6d97b6c77b6b67b6a47b6927b6807b66f7b65d7b64b7b63a7b6287b6177b6,
        0x067b5f47b5e37b5d27b5c17b5b07b59f7b58e7b57d7b56c7b55b7b54a7b5397b,
        0x5287b5187b5077b4f77b4e67b4d67b4c57b4b57b4a47b4947b4847b4747b4647,
        0xb4537b4437b4337b4237b4137b4047b3f47b3e47b3d47b3c57b3b57b3a57b396,
        0x7b3867b3777b3677b3587b3497b33a7b32a7b31b7b30c7b2fd7b2ee7b2df7b2d,
        0x07b2c17b2b27b2a37b2957b2867b2777b2697b25a7b24b7b23d7b22e7b2207b2,
        0x127b2037b1f57b1e77b1d97b1cb7b1bc7b1ae7b1a07b1927b1847b1777b1697b,
        0x15b7b14d7b13f7b1327b1247b1177b1097b0fc7b0ee7b0e17b0d37b0c67b0b97,
        0xb0ab7b09e7b0917b0847b0777b06a7b05d7b0507b0437b0367b0297b01d7b010,
        0x7b0037aff67afea7afdd7afd17afc47afb87afab7af9f7af937af867af7a7af6,
        0xe7af627af567af4a7af3e7af327af267af1a7af0e7af027aef67aeea7aedf7ae,
        0xd37aec77aebc7aeb07aea57ae997ae8e7ae827ae777ae6c7ae607ae557ae4a7a,
        0xe3f7ae347ae297ae1e7ae137ae087adfd7adf27ade77addc7add27adc77adbc7,
        0xadb27ada77ad9c7ad927ad877ad7d7ad737ad687ad5e7ad547ad497ad3f7ad35,
        0x7ad2b7ad217ad177ad0d7ad037acf97acef7ace57acdb7acd17acc87acbe7acb,
        0x47acab7aca17ac987ac8e7ac857ac7b7ac727ac697ac5f7ac567ac4d7ac437ac,
        0x3a7ac317ac287ac1f7ac167ac0d7ac047abfb7abf27abea7abe17abd87abcf7a,
        0xbc77abbe7abb67abad7aba47ab9c7ab947ab8b7ab837ab7b7ab727ab6a7ab627,
        0xab5a7ab517ab497ab417ab397ab317ab297ab227ab1a7ab127ab0a7ab027aafb,
        0x7aaf37aaeb7aae47aadc7aad57aacd7aac67aabe7aab77aab07aaa87aaa17aa9,
        0xa7aa937aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5b7aa547aa4d7aa467aa,
        0x3f7aa397aa327aa2b7aa257aa1e7aa187aa117aa0b7aa057a9fe7a9f87a9f27a,
        0x9eb7a9e57a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9af7a9a97a9a47,
        0xa99e7a9987a9937a98d7a9877a9827a97c7a9777a9717a96c7a9677a9617a95c,
        0x7a9577a9527a94c7a9477a9427a93d7a9387a9337a92e7a9297a9247a9207a91,
        0xb7a9167a9117a90d7a9087a9047a8ff7a8fa7a8f67a8f27a8ed7a8e97a8e57a8,
        0xe07a8dc7a8d87a8d47a8d07a8cb7a8c77a8c37a8bf7a8bc7a8b87a8b47a8b07a,
        0x8ac7a8a87a8a57a8a17a89e7a89a7a8967a8937a88f7a88c7a8897a8857a8827,
        0xa87f7a87c7a8787a8757a8727a86f7a86c7a8697a8667a8637a8617a85e7a85b,
        0x7a8587a8567a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fb857e6857bc8577d8572b856c68564f855c68552e85487853d2853108524,
        0x48516e8508e84fa784eb984dc584ccd84bd184ad1849cf848cb847c6846c0845,
        0xba844b3843ae842a9841a4840a283fa183ea283da583ca983bb083ab9839c583,
        0x8d2837e3836f58360a835228343c83359832788319a830be82fe582f0e82e3a8,
        0x2d6882c9982bcc82b0182a3982973828af827ee8272e82671825b6824fd82447,
        0x82392822df8222e8217f820d28202781f7d81ed681e3081d8c81cea81c4981ba,
        0xa81b0d81a71819d78193e818a7818118177d816ea81659815c98153b814ad814,
        0x22813978130e81286811ff81179810f58107280ff080f6f80eef80e7080df380,
        0xd7680cfb80c8180c0780b8f80b1780aa180a2c809b780944808d18085f807ef8,
        0x077f80710806a180634805c88055c804f1804878041e803b58034d802e680280,
        0x8021b801b680152800ef8008c8002a7ffc97ff687ff087fea97fe4a7fdec7fd8,
        0xf7fd327fcd67fc7b7fc207fbc57fb6c7fb127faba7fa627fa0a7f9b37f95d7f9,
        0x077f8b27f85d7f8097f7b57f7627f70f7f6bd7f66c7f61a7f5ca7f5797f5297f,
        0x4da7f48b7f43d7f3ef7f3a17f3547f3087f2bc7f2707f2247f1da7f18f7f1457,
        0xf0fb7f0b27f0697f0217efd97ef917ef4a7ef037eebc7ee767ee307edeb7eda5,
        0x7ed617ed1c7ecd87ec957ec517ec0e7ebcc7eb897eb477eb067eac47ea837ea4,
        0x37ea027e9c27e9837e9437e9047e8c57e8877e8487e80b7e7cd7e7907e7537e7,
        0x167e6d97e69d7e6617e6267e5ea7e5af7e5747e53a7e5007e4c67e48c7e4527e,
        0x4197e3e07e3a87e36f7e3377e2ff7e2c77e2907e2597e2227e1eb7e1b47e17e7,
        0xe1487e1127e0dd7e0a77e0727e03d7e0087dfd47dfa07df6c7df387df047ded1,
        0x7de9e7de6b7de387de067ddd37dda17dd6f7dd3d7dd0c7dcdb7dcaa7dc797dc4,
        0x87dc177dbe77dbb77db877db577db287daf87dac97da9a7da6b7da3c7da0e7d9,
        0xe07d9b17d9837d9567d9287d8fb7d8cd7d8a07d8737d8477d81a7d7ee7d7c17d,
        0x7957d7697d73e7d7127d6e77d6bb7d6907d6657d63a7d6107d5e57d5bb7d5917,
        0xd5677d53d7d5137d4e97d4c07d4977d46e7d4457d41c7d3f37d3cb7d3a27d37a,
        0x7d3527d32a7d3027d2da7d2b37d28b7d2647d23d7d2167d1ef7d1c87d1a17d17,
        0xb7d1547d12e7d1087d0e27d0bc7d0977d0717d04c7d0267d0017cfdc7cfb77cf,
        0x927cf6d7cf497cf247cf007cedc7ceb87ce947ce707ce4c7ce287ce057cde17c,
        0xdbe7cd9b7cd787cd557cd327cd0f7cced7ccca7cca87cc857cc637cc417cc1f7,
        0xcbfd7cbdc7cbba7cb997cb777cb567cb357cb147caf37cad27cab17ca907ca70,
        0x7ca4f7ca2f7ca0e7c9ee7c9ce7c9ae7c98e7c96f7c94f7c92f7c9107c8f07c8d,
        0x17c8b27c8937c8747c8557c8367c8177c7f97c7da7c7bc7c79d7c77f7c7617c7,
        0x437c7257c7077c6e97c6cc7c6ae7c6907c6737c6567c6387c61b7c5fe7c5e17c,
        0x5c47c5a77c58b7c56e7c5517c5357c5187c4fc7c4e07c4c47c4a87c48c7c4707,
        0xc4547c4387c41c7c4017c3e57c3ca7c3af7c3937c3787c35d7c3427c3277c30c,
        0x7c2f27c2d77c2bc7c2a27c2877c26d7c2527c2387c21e7c2047c1ea7c1d07c1b,
        0x67c19c7c1837c1697c14f7c1367c11c7c1037c0ea7c0d17c0b87c09e7c0857c0,
        0x6d7c0547c03b7c0227c00a7bff17bfd97bfc07bfa87bf8f7bf777bf5f7bf477b,
        0xf2f7bf177beff7bee77bed07beb87bea07be897be717be5a7be437be2b7be147,
        0xbdfd7bde67bdcf7bdb87bda17bd8a7bd747bd5d7bd467bd307bd197bd037bcec,
        0x7bcd67bcc07bcaa7bc947bc7e7bc687bc527bc3c7bc267bc107bbfa7bbe57bbc,
        0xf7bbba7bba47bb8f7bb7a7bb647bb4f7bb3a7bb257bb107bafb7bae67bad17ba,
        0xbc7baa87ba937ba7e7ba6a7ba557ba417ba2d7ba187ba047b9f07b9dc7b9c87b,
        0x9b37b99f7b98c7b9787b9647b9507b93c7b9297b9157b9027b8ee7b8db7b8c77,
        0xb8b47b8a17b88e7b87a7b8677b8547b8417b82e7b81b7b8097b7f67b7e37b7d0,
        0x7b7be7b7ab7b7997b7867b7747b7617b74f7b73d7b72b7b7197b7067b6f47b6e,
        0x27b6d07b6bf7b6ad7b69b7b6897b6777b6667b6547b6437b6317b6207b60e7b5,
        0xfd7b5ec7b5db7b5c97b5b87b5a77b5967b5857b5747b5637b5527b5427b5317b,
        0x5207b50f7b4ff7b4ee7b4de7b4cd7b4bd7b4ad7b49c7b48c7b47c7b46c7b45b7,
        0xb44b7b43b7b42b7b41b7b40c7b3fc7b3ec7b3dc7b3cc7b3bd7b3ad7b39e7b38e,
        0x7b37f7b36f7b3607b3507b3417b3327b3237b3147b3047b2f57b2e67b2d77b2c,
        0x97b2ba7b2ab7b29c7b28d7b27f7b2707b2617b2537b2447b2367b2277b2197b2,
        0x0b7b1fc7b1ee7b1e07b1d27b1c37b1b57b1a77b1997b18b7b17e7b1707b1627b,
        0x1547b1467b1397b12b7b11d7b1107b1027b0f57b0e77b0da7b0cd7b0bf7b0b27,
        0xb0a57b0987b08a7b07d7b0707b0637b0567b0497b03d7b0307b0237b0167b009,
        0x7affd7aff07afe47afd77afca7afbe7afb27afa57af997af8d7af807af747af6,
        0x87af5c7af507af447af387af2c7af207af147af087aefc7aef07aee57aed97ae,
        0xcd7aec27aeb67aeaa7ae9f7ae947ae887ae7d7ae717ae667ae5b7ae507ae447a,
        0xe397ae2e7ae237ae187ae0d7ae027adf77aded7ade27add77adcc7adc27adb77,
        0xadac7ada27ad977ad8d7ad827ad787ad6d7ad637ad597ad4e7ad447ad3a7ad30,
        0x7ad267ad1c7ad127ad087acfe7acf47acea7ace07acd67accd7acc37acb97acb,
        0x07aca67ac9c7ac937ac897ac807ac777ac6d7ac647ac5b7ac517ac487ac3f7ac,
        0x367ac2d7ac247ac1b7ac127ac097ac007abf77abee7abe57abdc7abd47abcb7a,
        0xbc27abba7abb17aba97aba07ab987ab8f7ab877ab7f7ab767ab6e7ab667ab5e7,
        0xab567ab4d7ab457ab3d7ab357ab2d7ab257ab1e7ab167ab0e7ab067aafe7aaf7,
        0x7aaef7aae77aae07aad87aad17aac97aac27aabb7aab37aaac7aaa57aa9d7aa9,
        0x67aa8f7aa887aa817aa7a7aa737aa6c7aa657aa5e7aa577aa507aa4a7aa437aa,
        0x3c7aa357aa2f7aa287aa227aa1b7aa157aa0e7aa087aa017a9fb7a9f57a9ef7a,
        0x9e87a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ac7a9a77a9a17,
        0xa99b7a9957a9907a98a7a9857a97f7a97a7a9747a96f7a9697a9647a95f7a959,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x87a9147a90f7a90a7a9067a9017a8fd7a8f87a8f47a8ef7a8eb7a8e77a8e27a8,
        0xde7a8da7a8d67a8d27a8cd7a8c97a8c57a8c17a8bd7a8ba7a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8807,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 246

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
        checkHeight grid (reachTick 202 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P246
