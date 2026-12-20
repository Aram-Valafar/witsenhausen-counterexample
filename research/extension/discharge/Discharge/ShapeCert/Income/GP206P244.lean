import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ffb84fee84fd784fb784f8e84f5e84f2484ee284e9984e4884def84d9,
        0x084d2984cbd84c4a84bd184b5384ad184a4a849be8492e8489b848058476b846,
        0xcf846308458f844ec84447843a0842f984250841a6840fc8405183fa683efa83,
        0xe4e83da383cf783c4b83ba083af583a4b839a1838f78384f837a783700836598,
        0x35b48350f8346b833c88332683286831e683147830a98300d82f7182ed682e3d,
        0x82da482d0d82c7782be282b4e82abb82a2982999829098287b827ed82761826d,
        0x68264b825c28253a824b38242d823a882324822a18221f8219f8211f820a0820,
        0x2281fa581f2881ead81e3381dba81d4181cca81c5381bdd81b6881af481a8181,
        0xa0f8199d8192d818bd8184e817df8177281705816998162e815c48155a814f18,
        0x148981421813bb81355812ef8128a81226811c381160810fe8109d8103c80fdc,
        0x80f7d80f1e80ec080e6280e0580da980d4d80cf280c9780c3d80be380b8a80b3,
        0x280ada80a8380a2c809d6809808092b808d6808828082e807db8078880736806,
        0xe48069380642805f2805a28055280503804b58046780419803cc8037f8033380,
        0x2e78029b8025080206801bb8017180128800df800968004e800067ffbe7ff777,
        0xff307feea7fea47fe5e7fe197fdd47fd8f7fd4b7fd077fcc47fc807fc3d7fbfb,
        0x7fbb97fb777fb357faf47fab37fa727fa327f9f27f9b27f9737f9347f8f57f8b,
        0x77f8797f83b7f7fd7f7c07f7837f7467f70a7f6ce7f6927f6567f61b7f5e07f5,
        0xa57f56a7f5307f4f67f4bd7f4837f44a7f4117f3d87f3a07f3687f3307f2f87f,
        0x2c07f2897f2527f21b7f1e57f1af7f1797f1437f10d7f0d87f0a37f06e7f0397,
        0xf0057efd07ef9c7ef697ef357ef027eece7ee9c7ee697ee367ee047edd27eda0,
        0x7ed6e7ed3d7ed0b7ecda7eca97ec787ec487ec187ebe77ebb77eb887eb587eb2,
        0x97eaf97eaca7ea9c7ea6d7ea3e7ea107e9e27e9b47e9867e9597e92b7e8fe7e8,
        0xd17e8a47e8777e84b7e81e7e7f27e7c67e79a7e76e7e7437e7177e6ec7e6c17e,
        0x6967e66b7e6407e6167e5eb7e5c17e5977e56d7e5447e51a7e4f17e4c77e49e7,
        0xe4757e44c7e4247e3fb7e3d37e3aa7e3827e35a7e3337e30b7e2e37e2bc7e295,
        0x7e26d7e2467e21f7e1f97e1d27e1ac7e1857e15f7e1397e1137e0ed7e0c77e0a,
        0x27e07c7e0577e0327e00d7dfe87dfc37df9e7df7a7df557df317df0d7dee97de,
        0xc57dea17de7d7de597de367de137ddef7ddcc7dda97dd867dd637dd417dd1e7d,
        0xcfb7dcd97dcb77dc957dc737dc517dc2f7dc0d7dbec7dbca7dba97db877db667,
        0xdb457db247db037dae37dac27daa17da817da617da407da207da007d9e07d9c0,
        0x7d9a07d9817d9617d9427d9227d9037d8e47d8c57d8a67d8877d8687d84a7d82,
        0xb7d80c7d7ee7d7d07d7b27d7937d7757d7577d7397d71c7d6fe7d6e07d6c37d6,
        0xa67d6887d66b7d64e7d6317d6147d5f77d5da7d5bd7d5a17d5847d5687d54b7d,
        0x52f7d5137d4f77d4db7d4bf7d4a37d4877d46b7d4507d4347d4197d3fd7d3e27,
        0xd3c77d3ac7d3907d3757d35b7d3407d3257d30a7d2f07d2d57d2bb7d2a07d286,
        0x7d26c7d2527d2387d21e7d2047d1ea7d1d07d1b67d19d7d1837d16a7d1507d13,
        0x77d11e7d1057d0ec7d0d37d0ba7d0a17d0887d06f7d0567d03e7d0257d00d7cf,
        0xf47cfdc7cfc47cfac7cf947cf7c7cf647cf4c7cf347cf1c7cf047ceed7ced57c,
        0xebe7cea67ce8f7ce777ce607ce497ce327ce1b7ce047cded7cdd67cdbf7cda97,
        0xcd927cd7b7cd657cd4e7cd387cd227cd0b7ccf57ccdf7ccc97ccb37cc9d7cc87,
        0x7cc717cc5b7cc457cc307cc1a7cc057cbef7cbda7cbc47cbaf7cb9a7cb857cb7,
        0x07cb5a7cb457cb317cb1c7cb077caf27cadd7cac97cab47caa07ca8b7ca777ca,
        0x627ca4e7ca3a7ca267ca117c9fd7c9e97c9d57c9c17c9ae7c99a7c9867c9727c,
        0x95f7c94b7c9387c9247c9117c8fd7c8ea7c8d77c8c37c8b07c89d7c88a7c8777,
        0xc8647c8517c83f7c82c7c8197c8067c7f47c7e17c7cf7c7bc7c7aa7c7987c785,
        0x7c7737c7617c74f7c73d7c72a7c7187c7077c6f57c6e37c6d17c6bf7c6ae7c69,
        0xc7c68a7c6797c6677c6567c6457c6337c6227c6117c5ff7c5ee7c5dd7c5cc7c5,
        0xbb7c5aa7c5997c5887c5787c5677c5567c5467c5357c5247c5147c5037c4f37c,
        0x4e37c4d27c4c27c4b27c4a27c4917c4817c4717c4617c4517c4417c4327c4227,
        0xc4127c4027c3f37c3e37c3d37c3c47c3b47c3a57c3967c3867c3777c3687c358,
        0x7c3497c33a7c32b7c31c7c30d7c2fe7c2ef7c2e07c2d27c2c37c2b47c2a57c29,
        0x77c2887c27a7c26b7c25d7c24e7c2407c2327c2237c2157c2077c1f97c1eb7c1,
        0xdc7c1ce7c1c07c1b37c1a57c1977c1897c17b7c16d7c1607c1527c1457c1377c,
        0x1297c11c7c10f7c1017c0f47c0e77c0d97c0cc7c0bf7c0b27c0a57c0987c08b7,
        0xc07e7c0717c0647c0577c04a7c03d7c0317c0247c0177c00b7bffe7bff27bfe5,
        0x7bfd97bfcc7bfc07bfb47bfa77bf9b7bf8f7bf837bf777bf6b7bf5f7bf537bf4,
        0x77bf3b7bf2f7bf237bf177bf0c7bf007bef47bee97bedd7bed17bec67beba7be,
        0xaf7bea47be987be8d7be827be767be6b7be607be557be4a7be3f7be347be297b,
        0xe1e7be137be087bdfe7bdf37bde87bddd7bdd37bdc87bdbe7bdb37bda87bd9e7,
        0xbd947bd897bd7f7bd757bd6a7bd607bd567bd4c7bd427bd387bd2e7bd247bd1a,
        0x7bd107bd067bcfc7bcf27bce87bcdf7bcd57bccb7bcc27bcb87bcaf7bca57bc9,
        0xc7bc927bc897bc807bc767bc6d7bc647bc5b7bc517bc487bc3f7bc367bc2d7bc,
        0x247bc1b7bc127bc097bc017bbf87bbef7bbe67bbde7bbd57bbcc7bbc47bbbb7b,
        0xbb37bbaa7bba27bb9a7bb917bb897bb817bb797bb707bb687bb607bb587bb507,
        0xbb487bb407bb387bb307bb287bb217bb197bb117bb097bb027bafa7baf37baeb,
        0x7bae37badc7bad57bacd7bac67babe7bab77bab07baa97baa17ba9a7ba937ba8,
        0xc7ba857ba7e7ba777ba707ba697ba637ba5c7ba557ba4e7ba487ba417ba3a7ba,
        0x347ba2d7ba277ba207ba1a7ba137ba0d7ba077ba007b9fa7b9f47b9ee7b9e77b,
        0x9e17b9db7b9d57b9cf7b9c97b9c37b9be7b9b87b9b27b9ac7b9a67b9a17b99b7,
        0xb9957b9907b98a7b9857b97f7b97a7b9747b96f7b96a7b9657b95f7b95a7b955,
        0x7b9507b94b7b9467b9417b93c7b9377b9327b92d7b9287b9237b91e7b91a7b91,
        0x57b9107b90c7b9077b9037b8fe7b8fa7b8f57b8f17b8ed7b8e87b8e47b8e07b8,
        0xdc7b8d87b8d37b8cf7b8cb7b8c77b8c37b8bf7b8bc7b8b87b8b47b8b07b8ac7b,
        0x8a97b8a57b8a17b89e7b89a7b8977b8937b8907b88d7b8897b8867b8837b87f7,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85f7b85c7b859,
        0x7b8567b8547b8517b84f7b84c7b84a7b8477b8457b8427b8407b83e7b83c7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffe84ff584fe284fc784fa384f7684f4184f0384ebe84e7084e1b84dbf84d5,
        0xc84cf384c8384c0d84b9284b1284a8d84a0384976848e484850847b88471c846,
        0x7f845df8453d84499843f38434c842a4841fb84151840a683ffb83f5083ea483,
        0xdf883d4c83ca183bf583b4a83aa0839f58394c838a3837fa83753836ac836068,
        0x3561834bd8341983377832d68323583196830f88305a82fbe82f2382e8982df0,
        0x82d5882cc282c2c82b9882b0482a72829e182951828c282834827a78271b8269,
        0x0826078257e824f682470823ea82366822e382260821df8215e820df8206081f,
        0xe381f6681eeb81e7081df681d7d81d0581c8e81c1881ba381b2e81aba81a4881,
        0x9d681965818f48188581816817a88173b816cf81663815f98158f81525814bd8,
        0x1455813ee8138781322812bd81258811f5811928112f810ce8106d8100c80fac,
        0x80f4d80eef80e9180e3480dd780d7b80d1f80cc480c6a80c1080bb780b5e80b0,
        0x680aae80a5780a01809ab8095580900808ac8085880804807b18075f8070d806,
        0xbb8066a8061a805ca8057a8052b804dc8048e80440803f2803a5803598030d80,
        0x2c1802768022b801e0801968014d80103800ba800728002a7ffe27ff9b7ff547,
        0xff0d7fec77fe817fe3c7fdf67fdb27fd6d7fd297fce57fca27fc5f7fc1c7fbda,
        0x7fb987fb567fb147fad37fa937fa527fa127f9d27f9937f9537f9157f8d67f89,
        0x87f85a7f81c7f7de7f7a17f7647f7287f6ec7f6b07f6747f6387f5fd7f5c27f5,
        0x887f54d7f5137f4d97f4a07f4667f42d7f3f47f3bc7f3847f34b7f3147f2dc7f,
        0x2a57f26e7f2377f2007f1ca7f1947f15e7f1287f0f27f0bd7f0887f0537f01f7,
        0xefea7efb67ef827ef4f7ef1b7eee87eeb57ee827ee4f7ee1d7edeb7edb97ed87,
        0x7ed557ed247ecf37ecc27ec917ec607ec307ebff7ebcf7eba07eb707eb407eb1,
        0x17eae27eab37ea847ea567ea277e9f97e9cb7e99d7e96f7e9427e9157e8e77e8,
        0xba7e88e7e8617e8347e8087e7dc7e7b07e7847e7587e72d7e7017e6d67e6ab7e,
        0x6807e6567e62b7e6017e5d67e5ac7e5827e5597e52f7e5057e4dc7e4b37e48a7,
        0xe4617e4387e40f7e3e77e3bf7e3967e36e7e3467e31f7e2f77e2d07e2a87e281,
        0x7e25a7e2337e20c7e1e57e1bf7e1987e1727e14c7e1267e1007e0da7e0b57e08,
        0xf7e06a7e0447e01f7dffa7dfd57dfb17df8c7df677df437df1f7defb7ded77de,
        0xb37de8f7de6b7de487de247de017ddde7ddbb7dd987dd757dd527dd2f7dd0d7d,
        0xcea7dcc87dca67dc847dc627dc407dc1e7dbfc7dbdb7dbb97db987db777db567,
        0xdb357db147daf37dad27dab27da917da717da507da307da107d9f07d9d07d9b0,
        0x7d9917d9717d9527d9327d9137d8f47d8d47d8b57d8967d8787d8597d83a7d81,
        0xc7d7fd7d7df7d7c17d7a27d7847d7667d7487d72b7d70d7d6ef7d6d27d6b47d6,
        0x977d67a7d65c7d63f7d6227d6057d5e87d5cc7d5af7d5927d5767d5597d53d7d,
        0x5217d5057d4e97d4cd7d4b17d4957d4797d45d7d4427d4267d40b7d3f07d3d47,
        0xd3b97d39e7d3837d3687d34d7d3327d3187d2fd7d2e27d2c87d2ae7d2937d279,
        0x7d25f7d2457d22b7d2117d1f77d1dd7d1c37d1aa7d1907d1777d15d7d1447d12,
        0xa7d1117d0f87d0df7d0c67d0ad7d0947d07c7d0637d04a7d0327d0197d0017cf,
        0xe87cfd07cfb87cfa07cf887cf707cf587cf407cf287cf107cef87cee17cec97c,
        0xeb27ce9a7ce837ce6c7ce557ce3d7ce267ce0f7cdf87cde17cdcb7cdb47cd9d7,
        0xcd877cd707cd597cd437cd2d7cd167cd007ccea7ccd47ccbe7cca87cc927cc7c,
        0x7cc667cc507cc3b7cc257cc0f7cbfa7cbe47cbcf7cbba7cba47cb8f7cb7a7cb6,
        0x57cb507cb3b7cb267cb117cafc7cae87cad37cabe7caaa7ca957ca817ca6c7ca,
        0x587ca447ca307ca1b7ca077c9f37c9df7c9cb7c9b77c9a47c9907c97c7c9687c,
        0x9557c9417c92e7c91a7c9077c8f47c8e07c8cd7c8ba7c8a77c8947c8817c86e7,
        0xc85b7c8487c8357c8227c8107c7fd7c7eb7c7d87c7c67c7b37c7a17c78e7c77c,
        0x7c76a7c7587c7467c7337c7217c7107c6fe7c6ec7c6da7c6c87c6b67c6a57c69,
        0x37c6827c6707c65f7c64d7c63c7c62b7c6197c6087c5f77c5e67c5d57c5c47c5,
        0xb37c5a27c5917c5807c56f7c55f7c54e7c53d7c52d7c51c7c50c7c4fb7c4eb7c,
        0x4da7c4ca7c4ba7c4aa7c49a7c4897c4797c4697c4597c4497c43a7c42a7c41a7,
        0xc40a7c3fa7c3eb7c3db7c3cc7c3bc7c3ad7c39d7c38e7c37f7c36f7c3607c351,
        0x7c3427c3337c3247c3157c3067c2f77c2e87c2d97c2ca7c2bb7c2ad7c29e7c28,
        0xf7c2817c2727c2647c2557c2477c2397c22a7c21c7c20e7c2007c1f27c1e47c1,
        0xd57c1c77c1ba7c1ac7c19e7c1907c1827c1747c1677c1597c14b7c13e7c1307c,
        0x1237c1157c1087c0fb7c0ed7c0e07c0d37c0c57c0b87c0ab7c09e7c0917c0847,
        0xc0777c06a7c05d7c0517c0447c0377c02a7c01e7c0117c0057bff87bfeb7bfdf,
        0x7bfd37bfc67bfba7bfae7bfa17bf957bf897bf7d7bf717bf657bf597bf4d7bf4,
        0x17bf357bf297bf1d7bf117bf067befa7beee7bee37bed77becc7bec07beb57be,
        0xa97be9e7be937be877be7c7be717be667be5b7be4f7be447be397be2e7be237b,
        0xe197be0e7be037bdf87bded7bde37bdd87bdcd7bdc37bdb87bdae7bda37bd997,
        0xbd8e7bd847bd7a7bd6f7bd657bd5b7bd517bd477bd3d7bd337bd297bd1f7bd15,
        0x7bd0b7bd017bcf77bced7bce47bcda7bcd07bcc77bcbd7bcb37bcaa7bca07bc9,
        0x77bc8e7bc847bc7b7bc727bc687bc5f7bc567bc4d7bc447bc3b7bc327bc297bc,
        0x207bc177bc0e7bc057bbfc7bbf37bbeb7bbe27bbd97bbd17bbc87bbc07bbb77b,
        0xbaf7bba67bb9e7bb967bb8d7bb857bb7d7bb747bb6c7bb647bb5c7bb547bb4c7,
        0xbb447bb3c7bb347bb2c7bb257bb1d7bb157bb0d7bb067bafe7baf67baef7bae7,
        0x7bae07bad87bad17bac97bac27babb7bab47baac7baa57ba9e7ba977ba907ba8,
        0x97ba827ba7b7ba747ba6d7ba667ba5f7ba587ba527ba4b7ba447ba3e7ba377ba,
        0x307ba2a7ba237ba1d7ba167ba107ba0a7ba037b9fd7b9f77b9f17b9eb7b9e47b,
        0x9de7b9d87b9d27b9cc7b9c67b9c07b9bb7b9b57b9af7b9a97b9a47b99e7b9987,
        0xb9937b98d7b9887b9827b97d7b9777b9727b96c7b9677b9627b95d7b9577b952,
        0x7b94d7b9487b9437b93e7b9397b9347b92f7b92a7b9267b9217b91c7b9177b91,
        0x37b90e7b90a7b9057b9007b8fc7b8f87b8f37b8ef7b8ea7b8e67b8e27b8de7b8,
        0xda7b8d57b8d17b8cd7b8c97b8c57b8c17b8bd7b8ba7b8b67b8b27b8ae7b8ab7b,
        0x8a77b8a37b8a07b89c7b8997b8957b8927b88e7b88b7b8887b8847b8817b87e7,
        0xb87b7b8787b8747b8717b86e7b86b7b8687b8667b8637b8607b85d7b85a7b858,
        0x7b8557b8527b8507b84d7b84b7b8487b8467b8447b8417b83f7b83d7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 244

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
        checkHeight grid (reachTick 206 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P244
