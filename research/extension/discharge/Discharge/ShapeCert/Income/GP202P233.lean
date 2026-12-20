import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P233

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000823ff823fa823f3823e8823db823cb823b7823a1823898236d8234f8232,
        0xe8230a822e4822bb8228f8226182231821fe821c982192821598211e820e0820,
        0xa08205f8201c81fd781f9081f4781efd81eb181e6481e1681dc681d7481d2281,
        0xcce81c7a81c2481bcd81b7581b1c81ac381a6881a0d819b181954818f7818998,
        0x183b817dc8177d8171d816bd8165c815fc8159a81539814d88147681414813b2,
        0x81350812ed8128b81229811c681164811028109f8103d80fdb80f7980f1780eb,
        0x580e5480df280d9180d3080ccf80c6e80c0e80bad80b4d80aed80a8e80a2f809,
        0xd08097180912808b480856807f98079c8073f806e2806868062a805ce8057380,
        0x518804bd8046380409803b080356802fe802a58024d801f58019e80147800f08,
        0x009a800447ffee7ff997ff447feef7fe9b7fe477fdf47fda17fd4e7fcfc7fca9,
        0x7fc587fc077fbb67fb657fb157fac57fa757fa267f9d77f9897f93b7f8ed7f8a,
        0x07f8537f8067f7b97f76d7f7227f6d67f68b7f6417f5f67f5ac7f5627f5197f4,
        0xd07f4877f43f7f3f77f3af7f3677f3207f2da7f2937f24d7f2077f1c17f17c7f,
        0x1377f0f27f0ae7f06a7f0267efe37efa07ef5d7ef1a7eed87ee967ee547ee137,
        0xedd17ed907ed507ed107eccf7ec907ec507ec117ebd27eb937eb557eb177ead9,
        0x7ea9b7ea5e7ea207e9e47e9a77e96b7e92e7e8f37e8b77e87c7e8407e8057e7c,
        0xb7e7907e7567e71c7e6e37e6a97e6707e6377e5fe7e5c57e58d7e5557e51d7e4,
        0xe67e4ae7e4777e4407e4097e3d37e39c7e3667e3307e2fb7e2c57e2907e25b7e,
        0x2267e1f17e1bd7e1887e1547e1217e0ed7e0b97e0867e0537e0207dfee7dfbb7,
        0xdf897df577df257def37dec27de907de5f7de2e7ddfd7ddcd7dd9c7dd6c7dd3c,
        0x7dd0c7dcdc7dcad7dc7d7dc4e7dc1f7dbf07dbc17db937db647db367db087dad,
        0xa7daad7da7f7da527da257d9f77d9cb7d99e7d9717d9457d9197d8ec7d8c17d8,
        0x957d8697d83e7d8127d7e77d7bc7d7917d7667d73c7d7117d6e77d6bd7d6937d,
        0x6697d63f7d6167d5ec7d5c37d59a7d5717d5487d51f7d4f77d4ce7d4a67d47d7,
        0xd4557d42d7d4067d3de7d3b67d38f7d3687d3417d31a7d2f37d2cc7d2a57d27f,
        0x7d2587d2327d20c7d1e67d1c07d19a7d1757d14f7d12a7d1057d0df7d0ba7d09,
        0x57d0717d04c7d0277d0037cfdf7cfba7cf967cf727cf4e7cf2b7cf077cee37ce,
        0xc07ce9d7ce7a7ce567ce337ce117cdee7cdcb7cda97cd867cd647cd427cd1f7c,
        0xcfd7ccdb7ccba7cc987cc767cc557cc337cc127cbf17cbd07cbaf7cb8e7cb6d7,
        0xcb4d7cb2c7cb0b7caeb7cacb7caab7ca8a7ca6a7ca4b7ca2b7ca0b7c9eb7c9cc,
        0x7c9ac7c98d7c96e7c94f7c9307c9117c8f27c8d37c8b47c8967c8777c8597c83,
        0xa7c81c7c7fe7c7e07c7c27c7a47c7867c7697c74b7c72d7c7107c6f37c6d57c6,
        0xb87c69b7c67e7c6617c6447c6277c60b7c5ee7c5d27c5b57c5997c57c7c5607c,
        0x5447c5287c50c7c4f07c4d47c4b97c49d7c4827c4667c44b7c42f7c4147c3f97,
        0xc3de7c3c37c3a87c38d7c3727c3577c33d7c3227c3087c2ed7c2d37c2b97c29f,
        0x7c2857c26a7c2517c2377c21d7c2037c1e97c1d07c1b67c19d7c1837c16a7c15,
        0x17c1387c11f7c1067c0ed7c0d47c0bb7c0a27c0897c0717c0587c0407c0277c0,
        0x0f7bff77bfdf7bfc67bfae7bf967bf7e7bf677bf4f7bf377bf1f7bf087bef07b,
        0xed97bec17beaa7be937be7b7be647be4d7be367be1f7be087bdf17bddb7bdc47,
        0xbdad7bd977bd807bd6a7bd537bd3d7bd277bd117bcfa7bce47bcce7bcb87bca2,
        0x7bc8d7bc777bc617bc4b7bc367bc207bc0b7bbf57bbe07bbcb7bbb57bba07bb8,
        0xb7bb767bb617bb4c7bb377bb227bb0d7baf97bae47bacf7babb7baa67ba927ba,
        0x7d7ba697ba557ba417ba2c7ba187ba047b9f07b9dc7b9c87b9b57b9a17b98d7b,
        0x9797b9667b9527b93f7b92b7b9187b9047b8f17b8de7b8cb7b8b87b8a47b8917,
        0xb87e7b86c7b8597b8467b8337b8207b80e7b7fb7b7e97b7d67b7c47b7b17b79f,
        0x7b78c7b77a7b7687b7567b7447b7327b7207b70e7b6fc7b6ea7b6d87b6c67b6b,
        0x57b6a37b6927b6807b66e7b65d7b64c7b63a7b6297b6187b6077b5f57b5e47b5,
        0xd37b5c27b5b17b5a07b58f7b57f7b56e7b55d7b54c7b53c7b52b7b51b7b50a7b,
        0x4fa7b4e97b4d97b4c97b4b87b4a87b4987b4887b4787b4687b4587b4487b4387,
        0xb4287b4187b4097b3f97b3e97b3da7b3ca7b3bb7b3ab7b39c7b38c7b37d7b36e,
        0x7b35f7b34f7b3407b3317b3227b3137b3047b2f57b2e67b2d77b2c97b2ba7b2a,
        0xb7b29c7b28e7b27f7b2717b2627b2547b2457b2377b2297b21a7b20c7b1fe7b1,
        0xf07b1e27b1d47b1c67b1b87b1aa7b19c7b18e7b1807b1727b1657b1577b1497b,
        0x13c7b12e7b1217b1137b1067b0f87b0eb7b0de7b0d17b0c37b0b67b0a97b09c7,
        0xb08f7b0827b0757b0687b05b7b04e7b0417b0357b0287b01b7b00f7b0027aff5,
        0x7afe97afdc7afd07afc47afb77afab7af9f7af927af867af7a7af6e7af627af5,
        0x67af4a7af3e7af327af267af1a7af0f7af037aef77aeeb7aee07aed47aec97ae,
        0xbd7aeb27aea67ae9b7ae907ae847ae797ae6e7ae637ae577ae4c7ae417ae367a,
        0xe2b7ae207ae157ae0a7ae007adf57adea7addf7add57adca7adbf7adb57adaa7,
        0xada07ad957ad8b7ad807ad767ad6c7ad627ad577ad4d7ad437ad397ad2f7ad25,
        0x7ad1b7ad117ad077acfd7acf37ace97ace07acd67accc7acc37acb97acaf7aca,
        0x67ac9c7ac937ac897ac807ac777ac6d7ac647ac5b7ac527ac497ac3f7ac367ac,
        0x2d7ac247ac1b7ac127ac0a7ac017abf87abef7abe67abde7abd57abcc7abc47a,
        0xbbb7abb37abaa7aba27ab997ab917ab897ab807ab787ab707ab687ab607ab587,
        0xab507ab477ab3f7ab387ab307ab287ab207ab187ab107ab097ab017aaf97aaf2,
        0x7aaea7aae37aadb7aad47aacc7aac57aabd7aab67aaaf7aaa87aaa07aa997aa9,
        0x27aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5a7aa547aa4d7aa467aa3f7aa,
        0x397aa327aa2c7aa257aa1f7aa187aa127aa0b7aa057a9ff7a9f87a9f27a9ec7a,
        0x9e67a9e07a9da7a9d47a9ce7a9c87a9c27a9bc7a9b67a9b07a9aa7a9a57a99f7,
        0xa9997a9937a98e7a9887a9837a97d7a9787a9727a96d7a9687a9627a95d7a958,
        0x7a9537a94e7a9497a9447a93f7a93a7a9357a9307a92b7a9267a9217a91c7a91,
        0x87a9137a90e7a90a7a9057a9017a8fc7a8f87a8f37a8ef7a8eb7a8e67a8e27a8,
        0xde7a8da7a8d57a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88b7a8877a8847a8817,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85d7a85a,
        0x7a8577a8557a8527a84f7a84d7a84a7a8487a8457a8437a8417a83e7a83c7a83,
        0xa7a8387a8367a8347a8317a82f7a82d7a82c7a82a7a8287a8267a8247a8237a8,
        0x217a81f7a81e7a81c7a81a7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x823ff823fc823f6823ed823e1823d3823c1823ac823958237b8235e8233e8231,
        0xc822f7822cf822a5822788224982218821e4821ae821768213b820ff820c0820,
        0x808203d81ff981fb381f6b81f2281ed781e8b81e3d81dee81d9d81d4b81cf881,
        0xca481c4f81bf881ba181b4881aef81a9581a3a819df8198381926818c88186a8,
        0x180b817ac8174d816ed8168c8162c815cb8156a81508814a781445813e381381,
        0x8131e812bc8125a811f78119581133810d08106e8100c80faa80f4880ee680e8,
        0x480e2380dc180d6080cff80c9e80c3e80bdd80b7d80b1d80abd80a5e809ff809,
        0xa080941808e38088580827807ca8076d80710806b480658805fc805a08054580,
        0x4ea8049080436803dc803838032a802d18027980221801c9801728011b800c58,
        0x006e800197ffc37ff6e7ff197fec57fe717fe1d7fdca7fd777fd257fcd27fc81,
        0x7fc2f7fbde7fb8d7fb3d7faed7fa9d7fa4e7f9ff7f9b07f9627f9147f8c67f87,
        0x97f82c7f7e07f7937f7477f6fc7f6b17f6667f61b7f5d17f5877f53e7f4f47f4,
        0xab7f4637f41b7f3d37f38b7f3447f2fd7f2b67f2707f22a7f1e47f19f7f1597f,
        0x1157f0d07f08c7f0487f0047efc17ef7e7ef3b7eef97eeb77ee757ee337edf27,
        0xedb17ed707ed307ecef7ecaf7ec707ec307ebf17ebb37eb747eb367eaf87eaba,
        0x7ea7c7ea3f7ea027e9c57e9897e94c7e9107e8d57e8997e85e7e8237e7e87e7a,
        0xe7e7737e7397e6ff7e6c67e68c7e6537e61a7e5e27e5a97e5717e5397e5017e4,
        0xca7e4927e45b7e4257e3ee7e3b77e3817e34b7e3157e2e07e2aa7e2757e2407e,
        0x20b7e1d77e1a37e16e7e13a7e1077e0d37e0a07e06d7e03a7e0077dfd47dfa27,
        0xdf707df3e7df0c7deda7dea97de787de467de167dde57ddb47dd847dd547dd24,
        0x7dcf47dcc47dc957dc667dc367dc077dbd97dbaa7db7c7db4d7db1f7daf17dac,
        0x37da967da687da3b7da0e7d9e17d9b47d9887d95b7d92f7d9027d8d67d8ab7d8,
        0x7f7d8537d8287d7fd7d7d17d7a77d77c7d7517d7277d6fc7d6d27d6a87d67e7d,
        0x6547d62a7d6017d5d87d5ae7d5857d55c7d5337d50b7d4e27d4ba7d4927d4697,
        0xd4417d41a7d3f27d3ca7d3a37d37b7d3547d32d7d3067d2df7d2b97d2927d26c,
        0x7d2457d21f7d1f97d1d37d1ad7d1887d1627d13d7d1177d0f27d0cd7d0a87d08,
        0x37d05e7d03a7d0157cff17cfcc7cfa87cf847cf607cf3d7cf197cef57ced27ce,
        0xae7ce8b7ce687ce457ce227cdff7cddc7cdba7cd977cd757cd537cd307cd0e7c,
        0xcec7cccb7cca97cc877cc667cc447cc237cc027cbe07cbbf7cb9e7cb7e7cb5d7,
        0xcb3c7cb1c7cafb7cadb7cabb7ca9b7ca7a7ca5a7ca3b7ca1b7c9fb7c9dc7c9bc,
        0x7c99d7c97d7c95e7c93f7c9207c9017c8e27c8c47c8a57c8867c8687c84a7c82,
        0xb7c80d7c7ef7c7d17c7b37c7957c7777c75a7c73c7c71f7c7017c6e47c6c77c6,
        0xaa7c68c7c66f7c6537c6367c6197c5fc7c5e07c5c37c5a77c58b7c56e7c5527c,
        0x5367c51a7c4fe7c4e27c4c77c4ab7c48f7c4747c4587c43d7c4227c4067c3eb7,
        0xc3d07c3b57c39a7c3807c3657c34a7c3307c3157c2fb7c2e07c2c67c2ac7c292,
        0x7c2777c25d7c2447c22a7c2107c1f67c1dd7c1c37c1aa7c1907c1777c15d7c14,
        0x47c12b7c1127c0f97c0e07c0c77c0ae7c0967c07d7c0657c04c7c0347c01b7c0,
        0x037bfeb7bfd27bfba7bfa27bf8a7bf727bf5b7bf437bf2b7bf147befc7bee47b,
        0xecd7beb67be9e7be877be707be597be427be2b7be147bdfd7bde67bdcf7bdb97,
        0xbda27bd8b7bd757bd5f7bd487bd327bd1c7bd057bcef7bcd97bcc37bcad7bc97,
        0x7bc827bc6c7bc567bc417bc2b7bc157bc007bbeb7bbd57bbc07bbab7bb967bb8,
        0x07bb6b7bb567bb417bb2d7bb187bb037baee7bada7bac57bab07ba9c7ba887ba,
        0x737ba5f7ba4b7ba367ba227ba0e7b9fa7b9e67b9d27b9be7b9ab7b9977b9837b,
        0x9707b95c7b9487b9357b9217b90e7b8fb7b8e77b8d47b8c17b8ae7b89b7b8887,
        0xb8757b8627b84f7b83c7b82a7b8177b8047b7f27b7df7b7cd7b7ba7b7a87b796,
        0x7b7837b7717b75f7b74d7b73b7b7297b7177b7057b6f37b6e17b6cf7b6be7b6a,
        0xc7b69a7b6897b6777b6667b6547b6437b6327b6207b60f7b5fe7b5ed7b5dc7b5,
        0xcb7b5ba7b5a97b5987b5877b5767b5657b5557b5447b5337b5237b5127b5027b,
        0x4f27b4e17b4d17b4c17b4b07b4a07b4907b4807b4707b4607b4507b4407b4307,
        0xb4207b4117b4017b3f17b3e27b3d27b3c27b3b37b3a47b3947b3857b3757b366,
        0x7b3577b3487b3397b32a7b31a7b30b7b2fd7b2ee7b2df7b2d07b2c17b2b27b2a,
        0x47b2957b2867b2787b2697b25b7b24d7b23e7b2307b2217b2137b2057b1f77b1,
        0xe97b1db7b1cd7b1bf7b1b17b1a37b1957b1877b1797b16c7b15e7b1507b1437b,
        0x1357b1277b11a7b10d7b0ff7b0f27b0e47b0d77b0ca7b0bd7b0b07b0a27b0957,
        0xb0887b07b7b06e7b0627b0557b0487b03b7b02e7b0227b0157b0087affc7afef,
        0x7afe37afd67afca7afbd7afb17afa57af997af8c7af807af747af687af5c7af5,
        0x07af447af387af2c7af207af157af097aefd7aef17aee67aeda7aece7aec37ae,
        0xb77aeac7aea17ae957ae8a7ae7f7ae737ae687ae5d7ae527ae477ae3c7ae317a,
        0xe267ae1b7ae107ae057adfa7adef7ade57adda7adcf7adc57adba7adaf7ada57,
        0xad9a7ad907ad867ad7b7ad717ad677ad5c7ad527ad487ad3e7ad347ad2a7ad20,
        0x7ad167ad0c7ad027acf87acee7ace57acdb7acd17acc77acbe7acb47acab7aca,
        0x17ac987ac8e7ac857ac7b7ac727ac697ac607ac567ac4d7ac447ac3b7ac327ac,
        0x297ac207ac177ac0e7ac057abfc7abf47abeb7abe27abd97abd17abc87abc07a,
        0xbb77abaf7aba67ab9e7ab957ab8d7ab857ab7c7ab747ab6c7ab647ab5c7ab547,
        0xab4b7ab437ab3c7ab347ab2c7ab247ab1c7ab147ab0c7ab057aafd7aaf57aaee,
        0x7aae67aadf7aad77aad07aac87aac17aaba7aab27aaab7aaa47aa9d7aa967aa8,
        0xe7aa877aa807aa797aa727aa6b7aa657aa5e7aa577aa507aa497aa437aa3c7aa,
        0x357aa2f7aa287aa227aa1b7aa157aa0e7aa087aa027a9fb7a9f57a9ef7a9e97a,
        0x9e37a9dd7a9d77a9d17a9cb7a9c57a9bf7a9b97a9b37a9ad7a9a77a9a27a99c7,
        0xa9967a9917a98b7a9867a9807a97b7a9757a9707a96a7a9657a9607a95b7a955,
        0x7a9507a94b7a9467a9417a93c7a9377a9327a92d7a9287a9247a91f7a91a7a91,
        0x57a9117a90c7a9077a9037a8fe7a8fa7a8f57a8f17a8ed7a8e87a8e47a8e07a8,
        0xdc7a8d77a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b47a8b07a8ac7a,
        0x8a87a8a57a8a17a89e7a89a7a8967a8937a8907a88c7a8897a8867a8827a87f7,
        0xa87c7a8797a8767a8727a86f7a86c7a8697a8677a8647a8617a85e7a85b7a859,
        0x7a8567a8537a8517a84e7a84c7a8497a8477a8447a8427a8407a83d7a83b7a83,
        0x97a8377a8357a8327a8307a82e7a82d7a82b7a8297a8277a8257a8237a8227a8,
        0x207a81e7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8107a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 233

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
        checkHeight grid (reachTick 202 233) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 233 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 233 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P233
