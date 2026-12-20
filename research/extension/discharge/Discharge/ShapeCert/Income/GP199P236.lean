import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffd82ff282fe182fc982faa82f8582f5982f2882ef082eb182e6d82e2,
        0x482dd582d8082d2782cc882c6682bff82b9382b2482ab182a3a829c182944828,
        0xc482842827bd82736826ac82621825948250682476823e682353822c08222c82,
        0x197821028206c81fd681f3f81ea981e1281d7b81ce481c4d81bb681b2081a898,
        0x19f38195e818c981834817a08170c81679815e681554814c381433813a381314,
        0x81285811f88116b810df8105380fc980f3f80eb680e2e80da680d2080c9a80c1,
        0x580b9180b0e80a8c80a0a809898090a8088a8080c8078f80712806968061b805,
        0xa180528804af80437803c08034a802d580260801ec801798010780095800247f,
        0xfb47ff447fed67fe687fdfb7fd8e7fd227fcb77fc4d7fbe37fb7a7fb117faaa7,
        0xfa437f9dc7f9767f9117f8ad7f8497f7e67f7837f7217f6bf7f65f7f5fe7f59f,
        0x7f5407f4e17f4837f4267f3c97f36d7f3117f2b67f25c7f2027f1a87f14f7f0f,
        0x77f09f7f0477eff07ef9a7ef447eeef7ee9a7ee457edf17ed9e7ed4b7ecf87ec,
        0xa67ec547ec037ebb27eb627eb127eac37ea737ea257e9d77e9897e93c7e8ef7e,
        0x8a27e8567e80a7e7bf7e7747e72a7e6df7e6967e64c7e6037e5bb7e5727e52b7,
        0xe4e37e49c7e4557e40f7e3c97e3837e33d7e2f87e2b47e26f7e22b7e1e77e1a4,
        0x7e1617e11e7e0dc7e09a7e0587e0167dfd57df947df547df147ded47de947de5,
        0x57de167ddd77dd987dd5a7dd1c7dcde7dca17dc647dc277dbeb7dbae7db727db,
        0x377dafb7dac07da857da4a7da107d9d67d99c7d9627d9297d8f07d8b77d87e7d,
        0x8467d80d7d7d67d79e7d7667d72f7d6f87d6c17d68b7d6547d61e7d5e87d5b37,
        0xd57d7d5487d5137d4de7d4aa7d4757d4417d40d7d3da7d3a67d3737d3407d30d,
        0x7d2da7d2a87d2757d2437d2117d1df7d1ae7d17d7d14b7d11b7d0ea7d0b97d08,
        0x97d0597d0297cff97cfc97cf9a7cf6a7cf3b7cf0c7cede7ceaf7ce817ce527ce,
        0x247cdf77cdc97cd9b7cd6e7cd417cd147cce77ccba7cc8d7cc617cc357cc097c,
        0xbdd7cbb17cb867cb5a7cb2f7cb047cad97caae7ca837ca597ca2e7ca047c9da7,
        0xc9b07c9867c95d7c9337c90a7c8e17c8b87c88f7c8667c83d7c8157c7ed7c7c4,
        0x7c79c7c7747c74d7c7257c6fd7c6d67c6af7c6887c6617c63a7c6137c5ec7c5c,
        0x67c59f7c5797c5537c52d7c5077c4e27c4bc7c4977c4717c44c7c4277c4027c3,
        0xdd7c3b87c3947c36f7c34b7c3277c3027c2de7c2bb7c2977c2737c24f7c22c7c,
        0x2097c1e57c1c27c19f7c17c7c15a7c1377c1147c0f27c0d07c0ad7c08b7c0697,
        0xc0477c0267c0047bfe27bfc17bf9f7bf7e7bf5d7bf3c7bf1b7befa7bed97beb9,
        0x7be987be777be577be377be177bdf77bdd77bdb77bd977bd777bd587bd387bd1,
        0x97bcf97bcda7bcbb7bc9c7bc7d7bc5e7bc407bc217bc027bbe47bbc67bba77bb,
        0x897bb6b7bb4d7bb2f7bb117baf47bad67bab87ba9b7ba7d7ba607ba437ba267b,
        0xa097b9ec7b9cf7b9b27b9957b9797b95c7b9407b9237b9077b8eb7b8cf7b8b37,
        0xb8977b87b7b85f7b8437b8287b80c7b7f17b7d57b7ba7b79f7b7847b7687b74d,
        0x7b7337b7187b6fd7b6e27b6c87b6ad7b6937b6787b65e7b6447b6297b60f7b5f,
        0x57b5db7b5c27b5a87b58e7b5747b55b7b5417b5287b50f7b4f57b4dc7b4c37b4,
        0xaa7b4917b4787b45f7b4467b42e7b4157b3fc7b3e47b3cb7b3b37b39b7b3827b,
        0x36a7b3527b33a7b3227b30a7b2f27b2db7b2c37b2ab7b2947b27c7b2657b24e7,
        0xb2367b21f7b2087b1f17b1da7b1c37b1ac7b1957b17e7b1677b1517b13a7b124,
        0x7b10d7b0f77b0e07b0ca7b0b47b09e7b0887b0727b05c7b0467b0307b01a7b00,
        0x47afef7afd97afc47afae7af997af837af6e7af597af447af2e7af197af047ae,
        0xef7aedb7aec67aeb17ae9c7ae887ae737ae5e7ae4a7ae367ae217ae0d7adf97a,
        0xde47add07adbc7ada87ad947ad807ad6c7ad597ad457ad317ad1d7ad0a7acf67,
        0xace37accf7acbc7aca97ac957ac827ac6f7ac5c7ac497ac367ac237ac107abfd,
        0x7abea7abd87abc57abb27aba07ab8d7ab7b7ab687ab567ab447ab327ab1f7ab0,
        0xd7aafb7aae97aad77aac57aab37aaa17aa907aa7e7aa6c7aa5a7aa497aa377aa,
        0x267aa147aa037a9f27a9e07a9cf7a9be7a9ad7a99c7a98b7a97a7a9697a9587a,
        0x9477a9367a9257a9157a9047a8f37a8e37a8d27a8c27a8b17a8a17a8917a8807,
        0xa8707a8607a8507a8407a8307a8207a8107a8007a7f07a7e07a7d07a7c17a7b1,
        0x7a7a17a7927a7827a7737a7637a7547a7457a7357a7267a7177a7087a6f97a6e,
        0xa7a6db7a6cc7a6bd7a6ae7a69f7a6907a6817a6737a6647a6557a6477a6387a6,
        0x2a7a61b7a60d7a5ff7a5f07a5e27a5d47a5c67a5b77a5a97a59b7a58d7a57f7a,
        0x5717a5647a5567a5487a53a7a52c7a51f7a5117a5047a4f67a4e97a4db7a4ce7,
        0xa4c07a4b37a4a67a4997a48b7a47e7a4717a4647a4577a44a7a43d7a4307a423,
        0x7a4177a40a7a3fd7a3f07a3e47a3d77a3cb7a3be7a3b27a3a57a3997a38c7a38,
        0x07a3747a3687a35b7a34f7a3437a3377a32b7a31f7a3137a3077a2fb7a2f07a2,
        0xe47a2d87a2cc7a2c17a2b57a2aa7a29e7a2927a2877a27c7a2707a2657a25a7a,
        0x24e7a2437a2387a22d7a2227a2177a20c7a2017a1f67a1eb7a1e07a1d57a1ca7,
        0xa1c07a1b57a1aa7a1a07a1957a18b7a1807a1767a16b7a1617a1577a14c7a142,
        0x7a1387a12e7a1237a1197a10f7a1057a0fb7a0f17a0e77a0de7a0d47a0ca7a0c,
        0x07a0b67a0ad7a0a37a09a7a0907a0877a07d7a0747a06a7a0617a0587a04e7a0,
        0x457a03c7a0337a0297a0207a0177a00e7a00579ffc79ff479feb79fe279fd979,
        0xfd079fc879fbf79fb679fae79fa579f9d79f9479f8c79f8379f7b79f7379f6a7,
        0x9f6279f5a79f5279f4a79f4279f3979f3179f2979f2279f1a79f1279f0a79f02,
        0x79efa79ef379eeb79ee379edc79ed479ecd79ec579ebe79eb679eaf79ea879ea,
        0x079e9979e9279e8b79e8479e7d79e7679e6e79e6879e6179e5a79e5379e4c79e,
        0x4579e3e79e3879e3179e2a79e2479e1d79e1779e1079e0a79e0379dfd79df779,
        0xdf079dea79de479dde79dd879dd179dcb79dc579dbf79db979db479dae79da87,
        0x9da279d9c79d9779d9179d8b79d8679d8079d7b79d7579d7079d6a79d6579d60,
        0x79d5a79d5579d5079d4b79d4579d4079d3b79d3679d3179d2c79d2779d2379d1,
        0xe79d1979d1479d0f79d0b79d0679d0279cfd79cf979cf479cf079ceb79ce779c,
        0xe379cde79cda79cd679cd279cce79cc979cc579cc179cbd79cb979cb679cb279,
        0xcae79caa79ca679ca379c9f79c9c79c9879c9479c9179c8e79c8a79c8779c837,
        0x9c8079c7d79c7a79c7779c7379c7079c6d79c6a79c6779c6479c6179c5f79c5c,
        0x79c5979c5679c5479c5179c4e79c4c79c4979c4779c4479c4279c4079c3d79c3,
        0xb79c3979c3779c3579c3379c3079c2e79c2c79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82ffe82ff782fea82fd582fba82f9882f6f82f4182f0c82ed082e8f82e4882df,
        0xc82daa82d5382cf782c9782c3282bc982b5b82aea82a75829fd8298282903828,
        0x82827ff82779826f182666825db8254d824be8242e8239c8230982276821e182,
        0x14c820b78202181f8a81ef481e5d81dc681d2f81c9881c0181b6a81ad481a3e8,
        0x19a8819138187e817e981755816c28162f8159d8150c8147b813ea8135b812cc,
        0x8123e811b181124810998100e80f8380efa80e7180dea80d6380cdd80c5780bd,
        0x380b4f80acd80a4b809c980949808ca8084b807cd80750806d480659805de805,
        0x64804eb80473803fc803858030f8029a80226801b280140800ce8005c7ffec7f,
        0xf7c7ff0d7fe9f7fe317fdc47fd587fced7fc827fc187fbae7fb457fadd7fa767,
        0xfa0f7f9a97f9447f8df7f87b7f8177f7b47f7527f6f07f68f7f62e7f5ce7f56f,
        0x7f5107f4b27f4557f3f77f39b7f33f7f2e47f2897f22f7f1d57f17c7f1237f0c,
        0xb7f0737f01c7efc57ef6f7ef197eec47ee6f7ee1b7edc77ed747ed217eccf7ec,
        0x7d7ec2b7ebda7eb8a7eb3a7eaea7ea9b7ea4c7e9fe7e9b07e9627e9157e8c87e,
        0x87c7e8307e7e57e79a7e74f7e7047e6bb7e6717e6287e5df7e5977e54e7e5077,
        0xe4bf7e4787e4327e3eb7e3a67e3607e31b7e2d67e2917e24d7e2097e1c67e182,
        0x7e13f7e0fd7e0bb7e0797e0377dff67dfb57df747df347def37deb47de747de3,
        0x57ddf67ddb77dd797dd3b7dcfd7dcc07dc837dc467dc097dbcd7db907db557db,
        0x197dade7daa37da687da2d7d9f37d9b97d97f7d9467d90c7d8d37d89a7d8627d,
        0x82a7d7f17d7ba7d7827d74b7d7147d6dd7d6a67d66f7d6397d6037d5ce7d5987,
        0xd5637d52e7d4f97d4c47d48f7d45b7d4277d3f37d3c07d38c7d3597d3267d2f3,
        0x7d2c17d28e7d25c7d22a7d1f87d1c77d1957d1647d1337d1027d0d17d0a17d07,
        0x17d0417d0117cfe17cfb17cf827cf537cf247cef57cec67ce987ce6a7ce3b7ce,
        0x0d7cde07cdb27cd857cd577cd2a7ccfd7ccd07cca47cc777cc4b7cc1f7cbf37c,
        0xbc77cb9b7cb707cb447cb197caee7cac37ca997ca6e7ca437ca197c9ef7c9c57,
        0xc99b7c9727c9487c91f7c8f57c8cc7c8a37c87a7c8527c8297c8017c7d87c7b0,
        0x7c7887c7607c7397c7117c6ea7c6c27c69b7c6747c64d7c6267c6007c5d97c5b,
        0x37c58c7c5667c5407c51a7c4f47c4cf7c4a97c4847c45f7c4397c4147c3ef7c3,
        0xcb7c3a67c3817c35d7c3397c3147c2f07c2cc7c2a97c2857c2617c23e7c21a7c,
        0x1f77c1d47c1b17c18e7c16b7c1487c1267c1037c0e17c0be7c09c7c07a7c0587,
        0xc0367c0157bff37bfd17bfb07bf8f7bf6d7bf4c7bf2b7bf0a7beea7bec97bea8,
        0x7be887be677be477be277be077bde77bdc77bda77bd877bd677bd487bd287bd0,
        0x97bcea7bccb7bcac7bc8d7bc6e7bc4f7bc307bc127bbf37bbd57bbb67bb987bb,
        0x7a7bb5c7bb3e7bb207bb027bae57bac77baaa7ba8c7ba6f7ba527ba347ba177b,
        0x9fa7b9dd7b9c07b9a47b9877b96a7b94e7b9327b9157b8f97b8dd7b8c17b8a57,
        0xb8897b86d7b8517b8367b81a7b7fe7b7e37b7c87b7ac7b7917b7767b75b7b740,
        0x7b7257b70a7b6f07b6d57b6ba7b6a07b6857b66b7b6517b6377b61c7b6027b5e,
        0x87b5ce7b5b57b59b7b5817b5687b54e7b5357b51b7b5027b4e97b4cf7b4b67b4,
        0x9d7b4847b46b7b4537b43a7b4217b4097b3f07b3d87b3bf7b3a77b38f7b3767b,
        0x35e7b3467b32e7b3167b2fe7b2e77b2cf7b2b77b2a07b2887b2717b2597b2427,
        0xb22b7b2137b1fc7b1e57b1ce7b1b77b1a07b18a7b1737b15c7b1457b12f7b118,
        0x7b1027b0ec7b0d57b0bf7b0a97b0937b07d7b0677b0517b03b7b0257b00f7aff,
        0xa7afe47afce7afb97afa37af8e7af797af637af4e7af397af247af0f7aefa7ae,
        0xe57aed07aebb7aea77ae927ae7d7ae697ae547ae407ae2b7ae177ae037adee7a,
        0xdda7adc67adb27ad9e7ad8a7ad767ad627ad4f7ad3b7ad277ad147ad007aced7,
        0xacd97acc67acb27ac9f7ac8c7ac797ac667ac527ac3f7ac2c7ac1a7ac077abf4,
        0x7abe17abce7abbc7aba97ab977ab847ab727ab5f7ab4d7ab3b7ab287ab167ab0,
        0x47aaf27aae07aace7aabc7aaaa7aa987aa877aa757aa637aa527aa407aa2f7aa,
        0x1d7aa0c7a9fa7a9e97a9d87a9c67a9b57a9a47a9937a9827a9717a9607a94f7a,
        0x93e7a92e7a91d7a90c7a8fc7a8eb7a8db7a8ca7a8ba7a8a97a8997a8897a8787,
        0xa8687a8587a8487a8387a8287a8187a8087a7f87a7e87a7d87a7c97a7b97a7a9,
        0x7a79a7a78a7a77b7a76b7a75c7a74c7a73d7a72e7a71f7a70f7a7007a6f17a6e,
        0x27a6d37a6c47a6b57a6a67a6987a6897a67a7a66b7a65d7a64e7a6407a6317a6,
        0x237a6147a6067a5f77a5e97a5db7a5cd7a5bf7a5b07a5a27a5947a5867a5787a,
        0x56a7a55d7a54f7a5417a5337a5267a5187a50a7a4fd7a4ef7a4e27a4d47a4c77,
        0xa4ba7a4ac7a49f7a4927a4857a4787a46b7a45e7a4517a4447a4377a42a7a41d,
        0x7a4107a4037a3f77a3ea7a3dd7a3d17a3c47a3b87a3ab7a39f7a3937a3867a37,
        0xa7a36e7a3627a3557a3497a33d7a3317a3257a3197a30d7a3017a2f57a2ea7a2,
        0xde7a2d27a2c77a2bb7a2af7a2a47a2987a28d7a2817a2767a26b7a25f7a2547a,
        0x2497a23e7a2327a2277a21c7a2117a2067a1fb7a1f07a1e57a1db7a1d07a1c57,
        0xa1ba7a1b07a1a57a19a7a1907a1857a17b7a1707a1667a15c7a1517a1477a13d,
        0x7a1337a1297a11e7a1147a10a7a1007a0f67a0ec7a0e27a0d97a0cf7a0c57a0b,
        0xb7a0b27a0a87a09e7a0957a08b7a0827a0787a06f7a0667a05c7a0537a04a7a0,
        0x407a0377a02e7a0257a01c7a0137a00a7a00179ff879fef79fe679fdd79fd579,
        0xfcc79fc379fbb79fb279fa979fa179f9879f9079f8879f7f79f7779f6f79f667,
        0x9f5e79f5679f4e79f4679f3d79f3579f2d79f2679f1e79f1679f0e79f0679efe,
        0x79ef779eef79ee779ee079ed879ed179ec979ec279eba79eb379eab79ea479e9,
        0xd79e9679e8e79e8779e8079e7979e7279e6b79e6479e5d79e5679e4f79e4979e,
        0x4279e3b79e3479e2e79e2779e2179e1a79e1379e0d79e0779e0079dfa79df479,
        0xded79de779de179ddb79dd579dce79dc879dc279dbc79db679db179dab79da57,
        0x9d9f79d9979d9479d8e79d8879d8379d7d79d7879d7279d6d79d6879d6279d5d,
        0x79d5879d5279d4d79d4879d4379d3e79d3979d3479d2f79d2a79d2579d2079d1,
        0xb79d1779d1279d0d79d0879d0479cff79cfb79cf679cf279ced79ce979ce579c,
        0xe079cdc79cd879cd479cd079ccb79cc779cc379cbf79cbb79cb879cb479cb079,
        0xcac79ca879ca579ca179c9d79c9a79c9679c9379c8f79c8c79c8879c8579c827,
        0x9c7f79c7b79c7879c7579c7279c6f79c6c79c6979c6679c6379c6079c5d79c5a,
        0x79c5879c5579c5279c5079c4d79c4b79c4879c4679c4379c4179c3f79c3c79c3,
        0xa79c3879c3679c3479c3279c2f79c2d79c2c79c2a79c2879c2679c2479c2279c,
        0x2179c1f79c1d79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0e79c0d79c0c79c0b79c0a79c0979c0879c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 236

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
        checkHeight grid (reachTick 199 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P236
