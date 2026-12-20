import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086be986ba586b3486a9a869d8868f7867f3866d6865a086457862fc8619,
        0x78602785eaf85d3285bb385a31858b185731855b385438852c28514f84fe184e,
        0x7784d1484bb584a5b84907847b8846708452d843ee842b7841838405583f2c83,
        0xe0883ce983bcf83ab9839a88389d837948369183591834968339e832ab831ba8,
        0x30ce82fe682f0182e1f82d4082c6582b8c82ab7829e5829168284a82780826b9,
        0x825f58253482474823b8822fd8224582190820dc8202b81f7c81ecf81e2481d7,
        0xb81cd481c2e81b8b81aea81a4a819ac8191081875817dd81745816b08161c815,
        0x89814f881469813da8134e812c281238811af81128810a28101d80f9a80f1780,
        0xe9680e1680d9780d1a80c9d80c2180ba780b2e80ab580a3e809c880953808de8,
        0x086b807f98078780717806a780638805cb8055e804f1804868041c803b280349,
        0x802e18027a80213801ae80148800e4800818001e7ffbc7ff5a7fefa7fe9a7fe3,
        0xa7fddb7fd7d7fd207fcc37fc677fc0b7fbb07fb567fafc7faa37fa4b7f9f37f9,
        0x9b7f9457f8ee7f8987f8437f7ef7f79a7f7477f6f47f6a17f64f7f5fd7f5ac7f,
        0x55c7f50c7f4bc7f46d7f41e7f3d07f3827f3357f2e87f29b7f24f7f2047f1b87,
        0xf16e7f1237f0da7f0907f0477effe7efb67ef6e7ef277eedf7ee997ee527ee0c,
        0x7edc77ed817ed3d7ecf87ecb47ec707ec2d7ebea7eba77eb647eb227eae07ea9,
        0xf7ea5e7ea1d7e9dd7e99d7e95d7e91d7e8de7e89f7e8617e8227e7e47e7a77e7,
        0x697e72c7e6ef7e6b37e6777e63b7e5ff7e5c47e5897e54e7e5137e4d97e49f7e,
        0x4657e42c7e3f27e3b97e3817e3487e3107e2d87e2a07e2697e2317e1fa7e1c47,
        0xe18d7e1577e1217e0eb7e0b57e0807e04b7e0167dfe17dfad7df797df457df11,
        0x7dedd7deaa7de777de447de117dddf7ddac7dd7a7dd487dd177dce57dcb47dc8,
        0x37dc527dc217dbf17dbc07db907db607db317db017dad27daa27da737da457da,
        0x167d9e87d9b97d98b7d95d7d92f7d9027d8d47d8a77d87a7d84d7d8217d7f47d,
        0x7c87d79b7d76f7d7447d7187d6ec7d6c17d6967d66b7d6407d6157d5ea7d5c07,
        0xd5967d56b7d5417d5187d4ee7d4c47d49b7d4727d4497d4207d3f77d3ce7d3a6,
        0x7d37d7d3557d32d7d3057d2dd7d2b67d28e7d2677d2407d2187d1f17d1cb7d1a,
        0x47d17d7d1577d1317d10a7d0e47d0be7d0997d0737d04d7d0287d0037cfdd7cf,
        0xb87cf947cf6f7cf4a7cf267cf017cedd7ceb97ce957ce717ce4d7ce297ce067c,
        0xde27cdbf7cd9b7cd787cd557cd327cd107cced7ccca7cca87cc867cc637cc417,
        0xcc1f7cbfd7cbdc7cbba7cb987cb777cb567cb347cb137caf27cad17cab07ca90,
        0x7ca6f7ca4e7ca2e7ca0e7c9ed7c9cd7c9ad7c98d7c96e7c94e7c92e7c90f7c8e,
        0xf7c8d07c8b17c8927c8727c8547c8357c8167c7f77c7d97c7ba7c79c7c77e7c7,
        0x5f7c7417c7237c7057c6e77c6ca7c6ac7c68e7c6717c6547c6367c6197c5fc7c,
        0x5df7c5c27c5a57c5887c56c7c54f7c5337c5167c4fa7c4de7c4c17c4a57c4897,
        0xc46d7c4517c4367c41a7c3fe7c3e37c3c77c3ac7c3917c3767c35a7c33f7c324,
        0x7c30a7c2ef7c2d47c2b97c29f7c2847c26a7c2507c2357c21b7c2017c1e77c1c,
        0xd7c1b37c1997c1807c1667c14c7c1337c1197c1007c0e77c0cd7c0b47c09b7c0,
        0x827c0697c0507c0387c01f7c0067bfee7bfd57bfbd7bfa47bf8c7bf747bf5c7b,
        0xf447bf2c7bf147befc7bee47becc7beb47be9d7be857be6e7be567be3f7be287,
        0xbe117bdf97bde27bdcb7bdb47bd9d7bd877bd707bd597bd437bd2c7bd157bcff,
        0x7bce97bcd27bcbc7bca67bc907bc7a7bc647bc4e7bc387bc227bc0c7bbf77bbe,
        0x17bbcb7bbb67bba07bb8b7bb767bb607bb4b7bb367bb217bb0c7baf77bae27ba,
        0xcd7bab87baa47ba8f7ba7a7ba667ba517ba3d7ba287ba147ba007b9ec7b9d77b,
        0x9c37b9af7b99b7b9877b9747b9607b94c7b9387b9257b9117b8fd7b8ea7b8d67,
        0xb8c37b8b07b89d7b8897b8767b8637b8507b83d7b82a7b8177b8047b7f27b7df,
        0x7b7cc7b7b97b7a77b7947b7827b7707b75d7b74b7b7397b7267b7147b7027b6f,
        0x07b6de7b6cc7b6ba7b6a87b6977b6857b6737b6627b6507b63e7b62d7b61b7b6,
        0x0a7b5f97b5e77b5d67b5c57b5b47b5a37b5927b5817b5707b55f7b54e7b53d7b,
        0x52c7b51c7b50b7b4fb7b4ea7b4d97b4c97b4b97b4a87b4987b4887b4777b4677,
        0xb4577b4477b4377b4277b4177b4077b3f77b3e87b3d87b3c87b3b87b3a97b399,
        0x7b38a7b37a7b36b7b35c7b34c7b33d7b32e7b31e7b30f7b3007b2f17b2e27b2d,
        0x37b2c47b2b57b2a77b2987b2897b27a7b26c7b25d7b24e7b2407b2317b2237b2,
        0x157b2067b1f87b1ea7b1dc7b1cd7b1bf7b1b17b1a37b1957b1877b1797b16b7b,
        0x15e7b1507b1427b1347b1277b1197b10c7b0fe7b0f17b0e37b0d67b0c87b0bb7,
        0xb0ae7b0a17b0937b0867b0797b06c7b05f7b0527b0457b0387b02c7b01f7b012,
        0x7b0057aff97afec7afdf7afd37afc67afba7afad7afa17af957af887af7c7af7,
        0x07af647af587af4c7af407af347af287af1c7af107af047aef87aeec7aee17ae,
        0xd57aec97aebe7aeb27aea77ae9b7ae907ae847ae797ae6e7ae627ae577ae4c7a,
        0xe417ae357ae2a7ae1f7ae147ae097adfe7adf47ade97adde7add37adc87adbe7,
        0xadb37ada87ad9e7ad937ad897ad7e7ad747ad6a7ad5f7ad557ad4b7ad417ad36,
        0x7ad2c7ad227ad187ad0e7ad047acfa7acf07ace67acdd7acd37acc97acbf7acb,
        0x67acac7aca27ac997ac8f7ac867ac7c7ac737ac6a7ac607ac577ac4e7ac457ac,
        0x3b7ac327ac297ac207ac177ac0e7ac057abfc7abf37abeb7abe27abd97abd07a,
        0xbc87abbf7abb77abae7aba57ab9d7ab957ab8c7ab847ab7b7ab737ab6b7ab637,
        0xab5a7ab527ab4a7ab427ab3a7ab327ab2a7ab227ab1a7ab137ab0b7ab037aafb,
        0x7aaf47aaec7aae47aadd7aad57aace7aac67aabf7aab87aab07aaa97aaa27aa9,
        0xa7aa937aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa547aa4d7aa477aa,
        0x407aa397aa337aa2c7aa257aa1f7aa187aa127aa0c7aa057a9ff7a9f87a9f27a,
        0x9ec7a9e67a9e07a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9b07a9aa7a9a47,
        0xa99e7a9997a9937a98d7a9887a9827a97d7a9777a9727a96c7a9677a9627a95c,
        0x7a9577a9527a94d7a9487a9427a93d7a9387a9337a92f7a92a7a9257a9207a91,
        0xb7a9167a9127a90d7a9087a9047a8ff7a8fb7a8f67a8f27a8ed7a8e97a8e57a8,
        0xe07a8dc7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b47a8b07a,
        0x8ac7a8a97a8a57a8a17a89e7a89a7a8977a8937a8907a88c7a8897a8867a8827,
        0xa87f7a87c7a8797a8757a8727a86f7a86c7a8697a8667a8637a8617a85e7a85b,
        0x7a8587a8567a8537a8507a84e7a84b7a8497a8467a8447a8427a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bf486bc786b6c86ae686a3886967868748676386639864f9863a786247860d,
        0xd85f6985dee85c6f85aef8596e857ee8566f854f38537b852068509684f2a84d,
        0xc384c6284b06849af8485e84712845cc8448c843518421b840ea83fbf83e9883,
        0xd7783c5b83b4383a308392183817837118361083512834198332383231831438,
        0x305982f7282e8f82dae82cd282bf882b2182a4e8297d828af827e48271c82657,
        0x82594824d3824158235a822a1821ea821358208381fd381f2581e7981dcf81d2,
        0x781c8181bdc81b3a81a99819fb8195e818c28182981791816fa81665815d2815,
        0x40814b08142181394813078127d811f38116b810e58105f80fdb80f5880ed680,
        0xe5680dd680d5880cdb80c5f80be480b6a80af180a7a80a038098d80918808a48,
        0x0832807c08074f806df80670806018059480527804bc80451803e78037d80315,
        0x802ad80246801e08017b80116800b28004f7ffed7ff8b7ff2a7fec97fe6a7fe0,
        0xb7fdac7fd4f7fcf17fc957fc397fbde7fb837fb297fad07fa777fa1f7f9c77f9,
        0x707f9197f8c37f86e7f8197f7c47f7717f71d7f6ca7f6787f6267f5d57f5847f,
        0x5347f4e47f4947f4457f3f77f3a97f35b7f30e7f2c17f2757f2297f1de7f1937,
        0xf1497f0fe7f0b57f06b7f0237efda7ef927ef4a7ef037eebc7ee757ee2f7ede9,
        0x7eda47ed5f7ed1a7ecd67ec927ec4e7ec0b7ebc87eb857eb437eb017eac07ea7,
        0xe7ea3e7e9fd7e9bd7e97d7e93d7e8fe7e8bf7e8807e8417e8037e7c67e7887e7,
        0x4b7e70e7e6d17e6957e6597e61d7e5e17e5a67e56b7e5307e4f67e4bc7e4827e,
        0x4487e40f7e3d67e39d7e3647e32c7e2f47e2bc7e2847e24d7e2167e1df7e1a87,
        0xe1727e13c7e1067e0d07e09b7e0667e0317dffc7dfc77df937df5f7df2b7def7,
        0x7dec47de907de5d7de2b7ddf87ddc57dd937dd617dd2f7dcfe7dccc7dc9b7dc6,
        0xa7dc397dc097dbd87dba87db787db487db197dae97daba7da8b7da5c7da2d7d9,
        0xff7d9d07d9a27d9747d9467d9197d8eb7d8be7d8917d8647d8377d80a7d7de7d,
        0x7b27d7857d7597d72e7d7027d6d77d6ab7d6807d6557d62a7d6007d5d57d5ab7,
        0xd5807d5567d52c7d5037d4d97d4b07d4867d45d7d4347d40b7d3e37d3ba7d392,
        0x7d3697d3417d3197d2f17d2c97d2a27d27a7d2537d22c7d2057d1de7d1b77d19,
        0x17d16a7d1447d11d7d0f77d0d17d0ab7d0867d0607d03b7d0157cff07cfcb7cf,
        0xa67cf817cf5c7cf387cf137ceef7cecb7cea77ce837ce5f7ce3b7ce177cdf47c,
        0xdd07cdad7cd8a7cd677cd447cd217ccfe7ccdc7ccb97cc977cc747cc527cc307,
        0xcc0e7cbec7cbcb7cba97cb887cb667cb457cb247cb037cae27cac17caa07ca7f,
        0x7ca5f7ca3e7ca1e7c9fe7c9dd7c9bd7c99d7c97d7c95e7c93e7c91e7c8ff7c8e,
        0x07c8c07c8a17c8827c8637c8447c8257c8077c7e87c7c97c7ab7c78d7c76e7c7,
        0x507c7327c7147c6f67c6d97c6bb7c69d7c6807c6627c6457c6287c60b7c5ed7c,
        0x5d07c5b47c5977c57a7c55d7c5417c5247c5087c4ec7c4cf7c4b37c4977c47b7,
        0xc45f7c4447c4287c40c7c3f17c3d57c3ba7c39e7c3837c3687c34d7c3327c317,
        0x7c2fc7c2e17c2c77c2ac7c2927c2777c25d7c2427c2287c20e7c1f47c1da7c1c,
        0x07c1a67c18c7c1737c1597c1407c1267c10d7c0f37c0da7c0c17c0a87c08f7c0,
        0x767c05d7c0447c02b7c0137bffa7bfe17bfc97bfb17bf987bf807bf687bf507b,
        0xf387bf207bf087bef07bed87bec07bea97be917be7a7be627be4b7be337be1c7,
        0xbe057bdee7bdd77bdc07bda97bd927bd7b7bd647bd4e7bd377bd217bd0a7bcf4,
        0x7bcdd7bcc77bcb17bc9b7bc857bc6f7bc597bc437bc2d7bc177bc017bbec7bbd,
        0x67bbc17bbab7bb967bb807bb6b7bb567bb417bb2c7bb167bb017baec7bad87ba,
        0xc37baae7ba997ba857ba707ba5c7ba477ba337ba1e7ba0a7b9f67b9e27b9cd7b,
        0x9b97b9a57b9917b97d7b96a7b9567b9427b92e7b91b7b9077b8f47b8e07b8cd7,
        0xb8b97b8a67b8937b8807b86d7b85a7b8467b8347b8217b80e7b7fb7b7e87b7d5,
        0x7b7c37b7b07b79e7b78b7b7797b7667b7547b7427b72f7b71d7b70b7b6f97b6e,
        0x77b6d57b6c37b6b17b69f7b68e7b67c7b66a7b6597b6477b6367b6247b6137b6,
        0x017b5f07b5df7b5ce7b5bc7b5ab7b59a7b5897b5787b5677b5567b5467b5357b,
        0x5247b5137b5037b4f27b4e27b4d17b4c17b4b07b4a07b4907b4807b46f7b45f7,
        0xb44f7b43f7b42f7b41f7b40f7b3ff7b3ef7b3e07b3d07b3c07b3b17b3a17b392,
        0x7b3827b3737b3637b3547b3457b3357b3267b3177b3087b2f97b2ea7b2db7b2c,
        0xc7b2bd7b2ae7b29f7b2907b2827b2737b2647b2567b2477b2397b22a7b21c7b2,
        0x0d7b1ff7b1f17b1e37b1d47b1c67b1b87b1aa7b19c7b18e7b1807b1727b1657b,
        0x1577b1497b13b7b12e7b1207b1127b1057b0f77b0ea7b0dc7b0cf7b0c27b0b57,
        0xb0a77b09a7b08d7b0807b0737b0667b0597b04c7b03f7b0327b0257b0187b00c,
        0x7afff7aff27afe67afd97afcd7afc07afb47afa77af9b7af8f7af827af767af6,
        0xa7af5e7af527af467af3a7af2e7af227af167af0a7aefe7aef27aee67aedb7ae,
        0xcf7aec37aeb87aeac7aea17ae957ae8a7ae7f7ae737ae687ae5d7ae517ae467a,
        0xe3b7ae307ae257ae1a7ae0f7ae047adf97adee7ade37add97adce7adc37adb87,
        0xadae7ada37ad997ad8e7ad847ad797ad6f7ad657ad5a7ad507ad467ad3b7ad31,
        0x7ad277ad1d7ad137ad097acff7acf57aceb7ace17acd87acce7acc47acba7acb,
        0x17aca77ac9e7ac947ac8b7ac817ac787ac6e7ac657ac5c7ac527ac497ac407ac,
        0x377ac2e7ac257ac1c7ac137ac0a7ac017abf87abef7abe67abdd7abd57abcc7a,
        0xbc37abbb7abb27abaa7aba17ab997ab907ab887ab807ab777ab6f7ab677ab5f7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab177ab0f7ab077aaff7aaf8,
        0x7aaf07aae87aae17aad97aad27aaca7aac37aabb7aab47aaad7aaa57aa9e7aa9,
        0x77aa907aa897aa817aa7a7aa737aa6c7aa657aa5f7aa587aa517aa4a7aa437aa,
        0x3d7aa367aa2f7aa297aa227aa1c7aa157aa0f7aa087aa027a9fc7a9f57a9ef7a,
        0x9e97a9e37a9dd7a9d67a9d07a9ca7a9c47a9be7a9b87a9b37a9ad7a9a77a9a17,
        0xa99b7a9967a9907a98a7a9857a97f7a97a7a9747a96f7a96a7a9647a95f7a95a,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91e7a91,
        0x97a9147a90f7a90b7a9067a9027a8fd7a8f87a8f47a8f07a8eb7a8e77a8e37a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8ae7a,
        0x8ab7a8a77a8a37a8a07a89c7a8987a8957a8917a88e7a88b7a8877a8847a8817,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8487a8457a8437a8407a83e7a83c7a83,
        0xa7a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 251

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
        checkHeight grid (reachTick 202 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P251
