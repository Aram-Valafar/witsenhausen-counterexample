import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P235

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082bfe82bf882bee82be082bce82bb882b9f82b8182b6082b3b82b1382ae,
        0x782ab782a8482a4e82a15829d8829998295682911828c98287e82831827e1827,
        0x8f8273a826e48268b82630825d48257682516824b482452823ed823878232082,
        0x2b88224f821e5821798210d820a08203381fc481f5581ee681e7681e0681d958,
        0x1d2481cb281c4081bce81b5c81aea81a7881a068199381921818af8183d817cb,
        0x81759816e781675816048159381522814b181441813d181361812f1812828121,
        0x3811a581137810c98105c80fef80f8380f1780eac80e4080dd680d6c80d0280c,
        0x9980c3080bc780b5f80af880a9180a2b809c58095f808fa8089580831807ce80,
        0x76b80708806a680644805e38058280522804c38046380405803a680348802eb8,
        0x028e80232801d68017b80120800c58006b800127ffb87ff607ff087feb07fe59,
        0x7fe027fdab7fd557fd007fcab7fc567fc027fbae7fb5b7fb087fab57fa637fa1,
        0x17f9c07f96f7f91f7f8ce7f87f7f8307f7e17f7927f7447f6f67f6a97f65c7f6,
        0x107f5c37f5787f52c7f4e17f4967f44c7f4027f3b87f36f7f3267f2de7f2957f,
        0x24e7f2067f1bf7f1787f1327f0eb7f0a67f0607f01b7efd67ef917ef4d7ef097,
        0xeec67ee827ee407edfd7edbb7ed787ed377ecf57ecb47ec737ec337ebf37ebb3,
        0x7eb737eb337eaf47eab57ea777ea397e9fb7e9bd7e97f7e9427e9057e8c97e88,
        0xc7e8507e8147e7d97e79d7e7627e7277e6ed7e6b27e6787e63e7e6057e5cb7e5,
        0x927e5597e5217e4e87e4b07e4787e4407e4097e3d27e39b7e3647e32d7e2f77e,
        0x2c17e28b7e2557e21f7e1ea7e1b57e1807e14c7e1177e0e37e0af7e07b7e0487,
        0xe0147dfe17dfae7df7b7df497df167dee47deb27de807de4e7de1d7ddec7ddbb,
        0x7dd8a7dd597dd297dcf87dcc87dc987dc687dc397dc097dbda7dbab7db7c7db4,
        0xd7db1f7daf07dac27da947da667da397da0b7d9de7d9b17d9837d9577d92a7d8,
        0xfd7d8d17d8a57d8797d84d7d8217d7f57d7ca7d79f7d7737d7487d71e7d6f37d,
        0x6c87d69e7d6747d64a7d6207d5f67d5cc7d5a37d5797d5507d5277d4fe7d4d57,
        0xd4ad7d4847d45c7d4337d40b7d3e37d3bc7d3947d36c7d3457d31d7d2f67d2cf,
        0x7d2a87d2827d25b7d2347d20e7d1e87d1c27d19c7d1767d1507d12a7d1057d0d,
        0xf7d0ba7d0957d0707d04b7d0267d0017cfdd7cfb87cf947cf707cf4c7cf287cf,
        0x047cee07cebd7ce997ce767ce527ce2f7ce0c7cde97cdc67cda47cd817cd5e7c,
        0xd3c7cd1a7ccf77ccd57ccb37cc927cc707cc4e7cc2d7cc0b7cbea7cbc87cba77,
        0xcb867cb657cb447cb247cb037cae37cac27caa27ca827ca617ca417ca217ca01,
        0x7c9e27c9c27c9a37c9837c9647c9447c9257c9067c8e77c8c87c8a97c88b7c86,
        0xc7c84d7c82f7c8117c7f27c7d47c7b67c7987c77a7c75c7c73f7c7217c7037c6,
        0xe67c6c97c6ab7c68e7c6717c6547c6377c61a7c5fd7c5e17c5c47c5a77c58b7c,
        0x56f7c5527c5367c51a7c4fe7c4e27c4c67c4aa7c48f7c4737c4577c43c7c4217,
        0xc4057c3ea7c3cf7c3b47c3997c37e7c3637c3487c32d7c3137c2f87c2de7c2c3,
        0x7c2a97c28f7c2757c25b7c2417c2277c20d7c1f37c1d97c1c07c1a67c18c7c17,
        0x37c15a7c1407c1277c10e7c0f57c0dc7c0c37c0aa7c0917c0797c0607c0477c0,
        0x2f7c0167bffe7bfe67bfcd7bfb57bf9d7bf857bf6d7bf557bf3d7bf257bf0e7b,
        0xef67bedf7bec77beb07be987be817be6a7be527be3b7be247be0d7bdf67bddf7,
        0xbdc97bdb27bd9b7bd857bd6e7bd587bd417bd2b7bd147bcfe7bce87bcd27bcbc,
        0x7bca67bc907bc7a7bc647bc4e7bc397bc237bc0e7bbf87bbe37bbcd7bbb87bba,
        0x37bb8d7bb787bb637bb4e7bb397bb247bb0f7bafb7bae67bad17babc7baa87ba,
        0x937ba7f7ba6b7ba567ba427ba2e7ba197ba057b9f17b9dd7b9c97b9b57b9a27b,
        0x98e7b97a7b9667b9537b93f7b92c7b9187b9057b8f17b8de7b8cb7b8b87b8a47,
        0xb8917b87e7b86b7b8587b8467b8337b8207b80d7b7fb7b7e87b7d57b7c37b7b0,
        0x7b79e7b78c7b7797b7677b7557b7437b7317b71f7b70d7b6fb7b6e97b6d77b6c,
        0x57b6b37b6a27b6907b67e7b66d7b65b7b64a7b6397b6277b6167b6057b5f37b5,
        0xe27b5d17b5c07b5af7b59e7b58d7b57c7b56c7b55b7b54a7b5397b5297b5187b,
        0x5087b4f77b4e77b4d67b4c67b4b67b4a67b4957b4857b4757b4657b4557b4457,
        0xb4357b4257b4167b4067b3f67b3e67b3d77b3c77b3b87b3a87b3997b3897b37a,
        0x7b36a7b35b7b34c7b33d7b32e7b31f7b3107b3017b2f27b2e37b2d47b2c57b2b,
        0x67b2a77b2997b28a7b27b7b26d7b25e7b2507b2417b2337b2257b2167b2087b1,
        0xfa7b1ec7b1de7b1d07b1c27b1b47b1a67b1987b18a7b17c7b16e7b1607b1537b,
        0x1457b1377b12a7b11c7b10f7b1017b0f47b0e77b0d97b0cc7b0bf7b0b27b0a57,
        0xb0977b08a7b07d7b0707b0637b0577b04a7b03d7b0307b0237b0177b00a7affd,
        0x7aff17afe47afd87afcb7afbf7afb37afa67af9a7af8e7af827af757af697af5,
        0xd7af517af457af397af2d7af217af157af0a7aefe7aef27aee77aedb7aecf7ae,
        0xc47aeb87aead7aea17ae967ae8b7ae7f7ae747ae697ae5d7ae527ae477ae3c7a,
        0xe317ae267ae1b7ae107ae057adfa7adf07ade57adda7adcf7adc57adba7adb07,
        0xada57ad9b7ad907ad867ad7b7ad717ad677ad5c7ad527ad487ad3e7ad347ad2a,
        0x7ad207ad167ad0c7ad027acf87acee7ace47acda7acd17acc77acbd7acb47aca,
        0xa7aca17ac977ac8e7ac847ac7b7ac727ac687ac5f7ac567ac4d7ac437ac3a7ac,
        0x317ac287ac1f7ac167ac0d7ac047abfc7abf37abea7abe17abd97abd07abc77a,
        0xbbf7abb67abae7aba57ab9d7ab947ab8c7ab847ab7b7ab737ab6b7ab637ab5b7,
        0xab537ab4a7ab427ab3a7ab337ab2b7ab237ab1b7ab137ab0b7ab047aafc7aaf4,
        0x7aaed7aae57aade7aad67aacf7aac77aac07aab97aab17aaaa7aaa37aa9c7aa9,
        0x47aa8d7aa867aa7f7aa787aa717aa6a7aa637aa5c7aa567aa4f7aa487aa417aa,
        0x3b7aa347aa2e7aa277aa207aa1a7aa147aa0d7aa077aa007a9fa7a9f47a9ee7a,
        0x9e77a9e17a9db7a9d57a9cf7a9c97a9c37a9bd7a9b77a9b27a9ac7a9a67a9a07,
        0xa99b7a9957a98f7a98a7a9847a97f7a9797a9747a96e7a9697a9647a95e7a959,
        0x7a9547a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91d7a91,
        0x97a9147a90f7a90b7a9067a9017a8fd7a8f87a8f47a8f07a8eb7a8e77a8e37a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8af7a,
        0x8ab7a8a77a8a37a8a07a89c7a8997a8957a8927a88e7a88b7a8887a8847a8817,
        0xa87e7a87b7a8787a8747a8717a86e7a86b7a8687a8657a8637a8607a85d7a85a,
        0x7a8587a8557a8527a8507a84d7a84b7a8487a8467a8437a8417a83f7a83c7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8247a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82bff82bfb82bf382be782bd782bc382bab82b9082b7182b4e82b2782afd82ac,
        0xf82a9e82a6982a31829f6829b88297782933828ed828a38285782809827b8827,
        0x648270f826b78265e82602825a582546824e5824838241f823ba82354822ec82,
        0x2838221a821af82143820d78206981ffb81f8d81f1d81eae81e3e81dcd81d5c8,
        0x1ceb81c7981c0781b9581b2381ab181a3f819cc8195a818e8818758180381791,
        0x8171f816ae8163c815cb8155a814e981479814088139881329812ba8124b811d,
        0xc8116e81100810938102680fb980f4d80ee180e7680e0b80da080d3680ccd80c,
        0x6480bfb80b9380b2c80ac480a5e809f7809928092c808c880863807ff8079c80,
        0x739806d78067580614805b380552804f28049380434803d5803778031a802bd8,
        0x026080204801a88014d800f2800988003e7ffe57ff8c7ff347fedc7fe847fe2d,
        0x7fdd67fd807fd2a7fcd57fc807fc2c7fbd87fb847fb317fade7fa8c7fa3a7f9e,
        0x87f9977f9477f8f67f8a77f8577f8087f7b97f76b7f71d7f6d07f6827f6367f5,
        0xe97f59d7f5527f5067f4bc7f4717f4277f3dd7f3947f34b7f3027f2b97f2717f,
        0x22a7f1e27f19b7f1557f10e7f0c87f0837f03d7eff87efb47ef6f7ef2b7eee77,
        0xeea47ee617ee1e7eddc7ed997ed587ed167ecd57ec947ec537ec137ebd27eb93,
        0x7eb537eb147ead57ea967ea587ea1a7e9dc7e99e7e9617e9247e8e77e8aa7e86,
        0xe7e8327e7f67e7bb7e7807e7457e70a7e6cf7e6957e65b7e6217e5e87e5af7e5,
        0x767e53d7e5047e4cc7e4947e45c7e4257e3ed7e3b67e37f7e3487e3127e2dc7e,
        0x2a67e2707e23a7e2057e1d07e19b7e1667e1317e0fd7e0c97e0957e0617e02e7,
        0xdffa7dfc77df947df627df2f7defd7decb7de997de677de367de047ddd37dda2,
        0x7dd717dd417dd107dce07dcb07dc807dc507dc217dbf27dbc27db947db657db3,
        0x67db087dad97daab7da7d7da4f7da227d9f47d9c77d99a7d96d7d9407d9147d8,
        0xe77d8bb7d88f7d8637d8377d80b7d7e07d7b47d7897d75e7d7337d7087d6de7d,
        0x6b37d6897d65f7d6357d60b7d5e17d5b77d58e7d5657d53c7d5137d4ea7d4c17,
        0xd4987d4707d4487d41f7d3f77d3cf7d3a87d3807d3587d3317d30a7d2e37d2bc,
        0x7d2957d26e7d2487d2217d1fb7d1d57d1af7d1897d1637d13d7d1177d0f27d0c,
        0xd7d0a77d0827d05d7d0387d0147cfef7cfcb7cfa67cf827cf5e7cf3a7cf167ce,
        0xf27cece7ceab7ce877ce647ce417ce1e7cdfb7cdd87cdb57cd927cd707cd4d7c,
        0xd2b7cd097cce67ccc47cca27cc817cc5f7cc3d7cc1c7cbfa7cbd97cbb87cb977,
        0xcb767cb557cb347cb137caf37cad27cab27ca927ca717ca517ca317ca117c9f2,
        0x7c9d27c9b27c9937c9737c9547c9357c9167c8f77c8d87c8b97c89a7c87b7c85,
        0xd7c83e7c8207c8027c7e37c7c57c7a77c7897c76b7c74e7c7307c7127c6f57c6,
        0xd77c6ba7c69d7c6807c6627c6457c6297c60c7c5ef7c5d27c5b67c5997c57d7c,
        0x5607c5447c5287c50c7c4f07c4d47c4b87c49c7c4817c4657c44a7c42e7c4137,
        0xc3f87c3dc7c3c17c3a67c38b7c3707c3567c33b7c3207c3067c2eb7c2d17c2b6,
        0x7c29c7c2827c2687c24e7c2347c21a7c2007c1e67c1cc7c1b37c1997c1807c16,
        0x67c14d7c1347c11b7c1017c0e87c0cf7c0b67c09e7c0857c06c7c0547c03b7c0,
        0x227c00a7bff27bfd97bfc17bfa97bf917bf797bf617bf497bf317bf1a7bf027b,
        0xeea7bed37bebb7bea47be8c7be757be5e7be477be307be197be027bdeb7bdd47,
        0xbdbd7bda77bd907bd797bd637bd4c7bd367bd207bd097bcf37bcdd7bcc77bcb1,
        0x7bc9b7bc857bc6f7bc597bc447bc2e7bc187bc037bbed7bbd87bbc37bbad7bb9,
        0x87bb837bb6e7bb597bb447bb2f7bb1a7bb057baf07badb7bac77bab27ba9e7ba,
        0x897ba757ba607ba4c7ba387ba247ba0f7b9fb7b9e77b9d37b9bf7b9ab7b9987b,
        0x9847b9707b95c7b9497b9357b9227b90e7b8fb7b8e87b8d47b8c17b8ae7b89b7,
        0xb8887b8757b8627b84f7b83c7b8297b8177b8047b7f17b7df7b7cc7b7ba7b7a7,
        0x7b7957b7837b7707b75e7b74c7b73a7b7287b7167b7047b6f27b6e07b6ce7b6b,
        0xc7b6ab7b6997b6877b6767b6647b6537b6417b6307b61f7b60d7b5fc7b5eb7b5,
        0xda7b5c97b5b87b5a77b5967b5857b5747b5637b5527b5427b5317b5217b5107b,
        0x5007b4ef7b4df7b4ce7b4be7b4ae7b49d7b48d7b47d7b46d7b45d7b44d7b43d7,
        0xb42d7b41d7b40e7b3fe7b3ee7b3de7b3cf7b3bf7b3b07b3a07b3917b3817b372,
        0x7b3637b3547b3447b3357b3267b3177b3087b2f97b2ea7b2db7b2cc7b2be7b2a,
        0xf7b2a07b2917b2837b2747b2667b2577b2497b23a7b22c7b21e7b20f7b2017b1,
        0xf37b1e57b1d77b1c97b1bb7b1ad7b19f7b1917b1837b1757b1677b15a7b14c7b,
        0x13e7b1317b1237b1167b1087b0fb7b0ed7b0e07b0d37b0c57b0b87b0ab7b09e7,
        0xb0917b0847b0777b06a7b05d7b0507b0437b0367b02a7b01d7b0107b0047aff7,
        0x7afeb7afde7afd27afc57afb97afac7afa07af947af887af7b7af6f7af637af5,
        0x77af4b7af3f7af337af277af1b7af107af047aef87aeec7aee17aed57aeca7ae,
        0xbe7aeb27aea77ae9c7ae907ae857ae7a7ae6e7ae637ae587ae4d7ae427ae377a,
        0xe2c7ae217ae167ae0b7ae007adf57adea7addf7add57adca7adbf7adb57adaa7,
        0xada07ad957ad8b7ad807ad767ad6c7ad627ad577ad4d7ad437ad397ad2f7ad25,
        0x7ad1b7ad117ad077acfd7acf37ace97acdf7acd67accc7acc27acb97acaf7aca,
        0x57ac9c7ac927ac897ac807ac767ac6d7ac647ac5a7ac517ac487ac3f7ac367ac,
        0x2d7ac247ac1b7ac127ac097ac007abf77abee7abe67abdd7abd47abcc7abc37a,
        0xbba7abb27aba97aba17ab997ab907ab887ab807ab777ab6f7ab677ab5f7ab577,
        0xab4f7ab467ab3e7ab377ab2f7ab277ab1f7ab177ab0f7ab087ab007aaf87aaf1,
        0x7aae97aae17aada7aad27aacb7aac47aabc7aab57aaae7aaa67aa9f7aa987aa9,
        0x17aa8a7aa837aa7c7aa757aa6e7aa677aa607aa597aa527aa4b7aa457aa3e7aa,
        0x377aa317aa2a7aa247aa1d7aa177aa107aa0a7aa047a9fd7a9f77a9f17a9eb7a,
        0x9e47a9de7a9d87a9d27a9cc7a9c67a9c07a9ba7a9b47a9af7a9a97a9a37a99d7,
        0xa9987a9927a98c7a9877a9817a97c7a9767a9717a96c7a9667a9617a95c7a957,
        0x7a9517a94c7a9477a9427a93d7a9387a9337a92e7a9297a9257a9207a91b7a91,
        0x67a9127a90d7a9087a9047a8ff7a8fb7a8f67a8f27a8ed7a8e97a8e57a8e17a8,
        0xdc7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b47a8b07a8ad7a,
        0x8a97a8a57a8a27a89e7a89b7a8977a8947a8907a88d7a8897a8867a8837a87f7,
        0xa87c7a8797a8767a8737a8707a86d7a86a7a8677a8647a8617a85e7a85c7a859,
        0x7a8567a8547a8517a84e7a84c7a8497a8477a8447a8427a8407a83d7a83b7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8237a8227a8,
        0x207a81e7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8107a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 235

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
        checkHeight grid (reachTick 202 235) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 235 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 235 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P235
