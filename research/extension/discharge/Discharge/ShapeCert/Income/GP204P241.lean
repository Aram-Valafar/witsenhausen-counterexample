import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fc843f1843de843c4843a28437a8434984313842d68429284247841f,
        0x7841a184146840e48407e8401383fa483f3083eb883e3c83dbd83d3b83cb583c,
        0x2d83ba283b1483a85839f38395f838cb838348379d837048366a835d08353583,
        0x499833fd83360832c4832278318a830ee8305182fb482f1982e7d82de182d468,
        0x2cac82c1282b7982ae082a48829b18291a82885827ef8275b826c882635825a3,
        0x8251282482823f382365822d78224b821bf82135820ab8202281f9a81f1381e8,
        0xd81e0781d8381d0081c7d81bfb81b7b81afb81a7c819fe819818190481889818,
        0x0e817948171b816a38162c815b681540814cb81457813e481372813008128f81,
        0x21f811b081142810d48106780ffa80f8f80f2480eba80e5180de880d8080d198,
        0x0cb280c4c80be780b8280b1e80abb80a58809f68099580934808d48087480815,
        0x807b780759806fc8069f80643805e78058c80532804d88047f80426803ce8037,
        0x68031f802c9802728021d801c8801738011f800cb80078800267ffd37ff827ff,
        0x307fee07fe8f7fe3f7fdf07fda17fd527fd047fcb67fc697fc1c7fbd07fb847f,
        0xb387faed7faa27fa587fa0e7f9c47f97b7f9327f8ea7f8a27f85a7f8137f7cc7,
        0xf7857f73f7f6f97f6b37f66e7f6297f5e57f5a17f55d7f51a7f4d67f4947f451,
        0x7f40f7f3cd7f38c7f34a7f30a7f2c97f2897f2497f2097f1ca7f18b7f14c7f10,
        0xe7f0d07f0927f0547f0177efda7ef9d7ef617ef257eee97eead7ee727ee377ed,
        0xfc7edc17ed877ed4d7ed137ecda7eca07ec677ec2f7ebf67ebbe7eb867eb4e7e,
        0xb167eadf7eaa87ea717ea3b7ea047e9ce7e9987e9637e92d7e8f87e8c37e88e7,
        0xe85a7e8257e7f17e7bd7e7897e7567e7237e6f07e6bd7e68a7e6587e6257e5f3,
        0x7e5c27e5907e55e7e52d7e4fc7e4cb7e49b7e46a7e43a7e40a7e3da7e3aa7e37,
        0xa7e34b7e31c7e2ed7e2be7e28f7e2617e2337e2057e1d77e1a97e17b7e14e7e1,
        0x217e0f47e0c77e09a7e06d7e0417e0157dfe97dfbd7df917df657df3a7df0f7d,
        0xee37deb87de8e7de637de387de0e7dde47ddba7dd907dd667dd3d7dd137dcea7,
        0xdcc17dc987dc6f7dc467dc1e7dbf57dbcd7dba57db7d7db557db2d7db057dade,
        0x7dab77da8f7da687da417da1b7d9f47d9cd7d9a77d9817d95b7d9357d90f7d8e,
        0x97d8c37d89e7d8787d8537d82e7d8097d7e47d7bf7d79b7d7767d7527d72d7d7,
        0x097d6e57d6c17d69e7d67a7d6567d6337d60f7d5ec7d5c97d5a67d5837d5607d,
        0x53e7d51b7d4f97d4d67d4b47d4927d4707d44e7d42c7d40b7d3e97d3c87d3a67,
        0xd3857d3647d3437d3227d3017d2e07d2c07d29f7d27f7d25e7d23e7d21e7d1fe,
        0x7d1de7d1be7d19e7d17f7d15f7d1407d1207d1017d0e27d0c37d0a47d0857d06,
        0x67d0487d0297d00b7cfec7cfce7cfb07cf927cf737cf567cf387cf1a7cefc7ce,
        0xdf7cec17cea47ce867ce697ce4c7ce2f7ce127cdf57cdd87cdbb7cd9f7cd827c,
        0xd667cd497cd2d7cd117ccf57ccd97ccbd7cca17cc857cc697cc4e7cc327cc177,
        0xcbfb7cbe07cbc57cbaa7cb8e7cb737cb597cb3e7cb237cb087caee7cad37cab9,
        0x7ca9e7ca847ca6a7ca507ca357ca1b7ca017c9e87c9ce7c9b47c99b7c9817c96,
        0x77c94e7c9357c91b7c9027c8e97c8d07c8b77c89e7c8857c86d7c8547c83b7c8,
        0x237c80a7c7f27c7d97c7c17c7a97c7917c7797c7617c7497c7317c7197c7017c,
        0x6ea7c6d27c6bb7c6a37c68c7c6747c65d7c6467c62f7c6187c6017c5ea7c5d37,
        0xc5bc7c5a57c58e7c5787c5617c54b7c5347c51e7c5087c4f17c4db7c4c57c4af,
        0x7c4997c4837c46d7c4577c4427c42c7c4167c4017c3eb7c3d67c3c07c3ab7c39,
        0x67c3817c36b7c3567c3417c32c7c3177c3037c2ee7c2d97c2c47c2b07c29b7c2,
        0x877c2727c25e7c2497c2357c2217c20d7c1f97c1e57c1d17c1bd7c1a97c1957c,
        0x1817c16d7c15a7c1467c1337c11f7c10c7c0f87c0e57c0d27c0be7c0ab7c0987,
        0xc0857c0727c05f7c04c7c0397c0267c0147c0017bfee7bfdc7bfc97bfb77bfa4,
        0x7bf927bf807bf6d7bf5b7bf497bf377bf257bf137bf017beef7bedd7becb7beb,
        0x97bea87be967be847be737be617be507be3e7be2d7be1c7be0a7bdf97bde87bd,
        0xd77bdc67bdb57bda47bd937bd827bd717bd607bd507bd3f7bd2e7bd1e7bd0d7b,
        0xcfd7bcec7bcdc7bccb7bcbb7bcab7bc9b7bc8b7bc7a7bc6a7bc5a7bc4a7bc3a7,
        0xbc2b7bc1b7bc0b7bbfb7bbeb7bbdc7bbcc7bbbd7bbad7bb9e7bb8e7bb7f7bb70,
        0x7bb607bb517bb427bb337bb247bb157bb057baf77bae87bad97baca7babb7baa,
        0xc7ba9e7ba8f7ba807ba727ba637ba557ba467ba387ba2a7ba1b7ba0d7b9ff7b9,
        0xf17b9e37b9d47b9c67b9b87b9aa7b99c7b98f7b9817b9737b9657b9587b94a7b,
        0x93c7b92f7b9217b9147b9067b8f97b8eb7b8de7b8d17b8c47b8b67b8a97b89c7,
        0xb88f7b8827b8757b8687b85b7b84e7b8427b8357b8287b81b7b80f7b8027b7f5,
        0x7b7e97b7dc7b7d07b7c47b7b77b7ab7b79f7b7927b7867b77a7b76e7b7627b75,
        0x67b74a7b73e7b7327b7267b71a7b70e7b7037b6f77b6eb7b6e07b6d47b6c87b6,
        0xbd7b6b17b6a67b69b7b68f7b6847b6797b66d7b6627b6577b64c7b6417b6367b,
        0x62b7b6207b6157b60a7b5ff7b5f47b5e97b5df7b5d47b5c97b5bf7b5b47b5aa7,
        0xb59f7b5957b58a7b5807b5767b56b7b5617b5577b54d7b5427b5387b52e7b524,
        0x7b51a7b5107b5067b4fc7b4f37b4e97b4df7b4d57b4cc7b4c27b4b87b4af7b4a,
        0x57b49c7b4927b4897b47f7b4767b46d7b4647b45a7b4517b4487b43f7b4367b4,
        0x2d7b4247b41b7b4127b4097b4007b3f77b3ef7b3e67b3dd7b3d47b3cc7b3c37b,
        0x3bb7b3b27b3aa7b3a17b3997b3907b3887b3807b3787b36f7b3677b35f7b3577,
        0xb34f7b3477b33f7b3377b32f7b3277b31f7b3187b3107b3087b3007b2f97b2f1,
        0x7b2e97b2e27b2da7b2d37b2cc7b2c47b2bd7b2b67b2ae7b2a77b2a07b2997b29,
        0x27b28a7b2837b27c7b2757b26e7b2687b2617b25a7b2537b24c7b2467b23f7b2,
        0x387b2327b22b7b2257b21e7b2187b2117b20b7b2047b1fe7b1f87b1f27b1eb7b,
        0x1e57b1df7b1d97b1d37b1cd7b1c77b1c17b1bb7b1b57b1b07b1aa7b1a47b19e7,
        0xb1997b1937b18e7b1887b1827b17d7b1787b1727b16d7b1677b1627b15d7b158,
        0x7b1537b14d7b1487b1437b13e7b1397b1347b12f7b12a7b1267b1217b11c7b11,
        0x77b1137b10e7b1097b1057b1007b0fc7b0f77b0f37b0ef7b0ea7b0e67b0e27b0,
        0xdd7b0d97b0d57b0d17b0cd7b0c97b0c57b0c17b0bd7b0b97b0b57b0b27b0ae7b,
        0x0aa7b0a67b0a37b09f7b09c7b0987b0957b0917b08e7b08a7b0877b0847b0807,
        0xb07d7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b05f7b05d7b05a,
        0x7b0577b0547b0527b04f7b04d7b04a7b0487b0457b0437b0417b03e7b03c7b03,
        0xa7b0387b0367b0337b0317b02f7b02d7b02c7b02a7b0287b0267b0247b0227b0,
        0x217b01f7b01e7b01c7b01a7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fe843f7843e7843d1843b38438e843628432e842f4842b48426c8421f841c,
        0xc8417384115840b18404983fdb83f6a83ef483e7a83dfd83d7c83cf883c7083b,
        0xe783b5b83acc83a3b839a9839158387f837e883750836b78361c83582834e683,
        0x44a833ae8331283275831d88313c8309f8300282f6682eca82e2f82d9382cf98,
        0x2c5f82bc582b2c82a94829fc82965828cf8283a827a5827118267e825ec8255b,
        0x824ca8243a823ac8231e82291822058217a820ef8206681fde81f5681ecf81e4,
        0xa81dc581d4181cbe81c3c81bbb81b3a81abb81a3c819bf81942818c68184b817,
        0xd181758816df81667815f18157b81505814918141e813ab81339812c88125781,
        0x1e7811798110a8109d8103080fc580f5980eef80e8580e1c80db480d4c80ce58,
        0x0c7f80c1980bb480b5080aec80a8980a27809c58096480903808a480844807e6,
        0x807888072a806cd8067180615805ba8055f80505804ab80452803fa803a28034,
        0xb802f48029d80248801f28019d80149800f5800a28004f7fffc7ffaa7ff597ff,
        0x087feb77fe677fe177fdc87fd797fd2b7fcdd7fc907fc437fbf67fbaa7fb5e7f,
        0xb137fac87fa7d7fa337f9e97f9a07f9567f90e7f8c67f87e7f8367f7ef7f7a87,
        0xf7627f71c7f6d67f6917f64c7f6077f5c37f57f7f53b7f4f87f4b57f4727f430,
        0x7f3ee7f3ac7f36b7f32a7f2e97f2a97f2697f2297f1ea7f1aa7f16b7f12d7f0e,
        0xf7f0b17f0737f0357eff87efbb7ef7f7ef437ef077eecb7ee8f7ee547ee197ed,
        0xde7eda47ed6a7ed307ecf67ecbd7ec847ec4b7ec127ebda7eba27eb6a7eb327e,
        0xafb7eac47ea8d7ea567ea1f7e9e97e9b37e97d7e9487e9137e8dd7e8a97e8747,
        0xe83f7e80b7e7d77e7a37e7707e73c7e7097e6d67e6a37e6717e63f7e60c7e5da,
        0x7e5a97e5777e5467e5157e4e47e4b37e4827e4527e4227e3f27e3c27e3927e36,
        0x37e3337e3047e2d57e2a77e2787e24a7e21c7e1ee7e1c07e1927e1657e1377e1,
        0x0a7e0dd7e0b07e0847e0577e02b7dfff7dfd37dfa77df7b7df507df247def97d,
        0xece7dea37de787de4e7de237ddf97ddcf7dda57dd7b7dd517dd287dcff7dcd57,
        0xdcac7dc837dc5a7dc327dc097dbe17dbb97db917db697db417db197daf27daca,
        0x7daa37da7c7da557da2e7da077d9e17d9ba7d9947d96e7d9487d9227d8fc7d8d,
        0x67d8b07d88b7d8667d8417d81b7d7f77d7d27d7ad7d7887d7647d7407d71b7d6,
        0xf77d6d37d6af7d68c7d6687d6457d6217d5fe7d5db7d5b87d5957d5727d54f7d,
        0x52c7d50a7d4e87d4c57d4a37d4817d45f7d43d7d41c7d3fa7d3d87d3b77d3967,
        0xd3747d3537d3327d3117d2f17d2d07d2af7d28f7d26f7d24e7d22e7d20e7d1ee,
        0x7d1ce7d1ae7d18f7d16f7d1507d1307d1117d0f27d0d37d0b47d0957d0767d05,
        0x77d0387d01a7cffb7cfdd7cfbf7cfa17cf827cf647cf477cf297cf0b7ceed7ce,
        0xd07ceb27ce957ce787ce5b7ce3d7ce207ce037cde77cdca7cdad7cd917cd747c,
        0xd587cd3b7cd1f7cd037cce77cccb7ccaf7cc937cc777cc5c7cc407cc247cc097,
        0xcbee7cbd27cbb77cb9c7cb817cb667cb4b7cb307cb167cafb7cae07cac67caab,
        0x7ca917ca777ca5d7ca427ca287ca0e7c9f57c9db7c9c17c9a77c98e7c9747c95,
        0xb7c9417c9287c90f7c8f67c8dd7c8c47c8ab7c8927c8797c8607c8487c82f7c8,
        0x167c7fe7c7e67c7cd7c7b57c79d7c7857c76d7c7557c73d7c7257c70d7c6f57c,
        0x6de7c6c67c6af7c6977c6807c6697c6517c63a7c6237c60c7c5f57c5de7c5c77,
        0xc5b17c59a7c5837c56d7c5567c5407c5297c5137c4fd7c4e67c4d07c4ba7c4a4,
        0x7c48e7c4787c4627c44d7c4377c4217c40c7c3f67c3e17c3cb7c3b67c3a07c38,
        0xb7c3767c3617c34c7c3377c3227c30d7c2f87c2e37c2cf7c2ba7c2a57c2917c2,
        0x7c7c2687c2547c23f7c22b7c2177c2037c1ef7c1db7c1c77c1b37c19f7c18b7c,
        0x1777c1647c1507c13c7c1297c1157c1027c0ef7c0db7c0c87c0b57c0a27c08e7,
        0xc07b7c0687c0567c0437c0307c01d7c00a7bff87bfe57bfd27bfc07bfad7bf9b,
        0x7bf897bf767bf647bf527bf407bf2e7bf1c7bf0a7bef87bee67bed47bec27beb,
        0x07be9f7be8d7be7b7be6a7be587be477be367be247be137be027bdf17bddf7bd,
        0xce7bdbd7bdac7bd9b7bd8a7bd7a7bd697bd587bd477bd377bd267bd157bd057b,
        0xcf47bce47bcd47bcc37bcb37bca37bc937bc827bc727bc627bc527bc427bc327,
        0xbc237bc137bc037bbf37bbe47bbd47bbc47bbb57bba57bb967bb877bb777bb68,
        0x7bb597bb497bb3a7bb2b7bb1c7bb0d7bafe7baef7bae07bad17bac27bab47baa,
        0x57ba967ba887ba797ba6b7ba5c7ba4e7ba3f7ba317ba227ba147ba067b9f87b9,
        0xea7b9db7b9cd7b9bf7b9b17b9a37b9967b9887b97a7b96c7b95e7b9517b9437b,
        0x9357b9287b91a7b90d7b9007b8f27b8e57b8d77b8ca7b8bd7b8b07b8a37b8967,
        0xb8897b87c7b86f7b8627b8557b8487b83b7b82e7b8227b8157b8087b7fc7b7ef,
        0x7b7e37b7d67b7ca7b7bd7b7b17b7a57b7997b78c7b7807b7747b7687b75c7b75,
        0x07b7447b7387b72c7b7207b7147b7087b6fd7b6f17b6e57b6da7b6ce7b6c37b6,
        0xb77b6ac7b6a07b6957b68a7b67e7b6737b6687b65d7b6517b6467b63b7b6307b,
        0x6257b61a7b60f7b6047b5fa7b5ef7b5e47b5d97b5cf7b5c47b5ba7b5af7b5a47,
        0xb59a7b5907b5857b57b7b5707b5667b55c7b5527b5487b53d7b5337b5297b51f,
        0x7b5157b50b7b5017b4f87b4ee7b4e47b4da7b4d07b4c77b4bd7b4b47b4aa7b4a,
        0x17b4977b48e7b4847b47b7b4717b4687b45f7b4567b44d7b4437b43a7b4317b4,
        0x287b41f7b4167b40d7b4057b3fc7b3f37b3ea7b3e17b3d97b3d07b3c77b3bf7b,
        0x3b67b3ae7b3a57b39d7b3957b38c7b3847b37c7b3737b36b7b3637b35b7b3537,
        0xb34b7b3437b33b7b3337b32b7b3237b31b7b3147b30c7b3047b2fd7b2f57b2ed,
        0x7b2e67b2de7b2d77b2cf7b2c87b2c07b2b97b2b27b2ab7b2a37b29c7b2957b28,
        0xe7b2877b2807b2797b2727b26b7b2647b25d7b2567b2507b2497b2427b23c7b2,
        0x357b22e7b2287b2217b21b7b2147b20e7b2087b2017b1fb7b1f57b1ef7b1e87b,
        0x1e27b1dc7b1d67b1d07b1ca7b1c47b1be7b1b87b1b37b1ad7b1a77b1a17b19c7,
        0xb1967b1907b18b7b1857b1807b17a7b1757b16f7b16a7b1657b1607b15a7b155,
        0x7b1507b14b7b1467b1417b13c7b1377b1327b12d7b1287b1237b11e7b11a7b11,
        0x57b1107b10c7b1077b1037b0fe7b0fa7b0f57b0f17b0ec7b0e87b0e47b0e07b0,
        0xdb7b0d77b0d37b0cf7b0cb7b0c77b0c37b0bf7b0bb7b0b77b0b37b0b07b0ac7b,
        0x0a87b0a57b0a17b09d7b09a7b0967b0937b08f7b08c7b0897b0857b0827b07f7,
        0xb07c7b0797b0757b0727b06f7b06c7b0697b0667b0647b0617b05e7b05b7b058,
        0x7b0567b0537b0517b04e7b04b7b0497b0477b0447b0427b03f7b03d7b03b7b03,
        0x97b0377b0357b0327b0307b02e7b02c7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 241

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
        checkHeight grid (reachTick 204 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P241
