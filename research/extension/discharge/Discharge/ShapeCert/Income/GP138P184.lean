import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffd75ff375fe375fcd75fb075f8e75f6475f3675f0175ec675e8675e4,
        0x075df575da575d4f75cf575c9575c3275bca75b5d75aed75a7975a0175985759,
        0x06758857580075778756ed75660755d17553f754ab754167537e752e67524b75,
        0x1af751127507474fd574f3474e9474df274d4f74cac74c0974b6574ac174a1c7,
        0x4978748d37482e7478a746e5746407459c744f874454743b07430d7426a741c8,
        0x741267408473fe373f4273ea273e0273d6473cc573c2773b8a73aee73a52739b,
        0x77391c73882737e973751736b9736227358c734f673462733ce7333a732a8732,
        0x1673185730f57306572fd672f4872ebb72e2e72da372d1872c8d72c0472b7b72,
        0xaf372a6b729e57295f728da72855727d17274e726cc7264b725ca72549724ca7,
        0x244b723cd72350722d372257721dc72161720e77206d71ff571f7d71f0571e8e,
        0x71e1871da371d2e71cba71c4671bd371b6071aee71a7d71a0d7199c7192d718b,
        0xe71850717e271775717087169c71631715c67155b714f1714887141f713b7713,
        0x4f712e8712817121b711b571150710eb710877102470fc070f5e70efb70e9a70,
        0xe3870dd770d7770d1770cb870c5970bfa70b9c70b3e70ae170a8470a28709cc7,
        0x097170916708bb7086170807707ae70755706fc706a47064c705f57059e70547,
        0x704f17049b70445703f07039c70347702f3702a07024d701fa701a7701557010,
        0x3700b270061700106ffbf6ff6f6ff206fed06fe816fe326fde46fd966fd486fc,
        0xfb6fcae6fc616fc146fbc86fb7c6fb316fae66fa9b6fa506fa066f9bc6f9726f,
        0x9296f8df6f8976f84e6f8066f7be6f7766f72f6f6e76f6a16f65a6f6146f5ce6,
        0xf5886f5426f4fd6f4b86f4736f42f6f3eb6f3a76f3636f3206f2dd6f29a6f257,
        0x6f2146f1d26f1906f14f6f10d6f0cc6f08b6f04a6f00a6efca6ef8a6ef4a6ef0,
        0xa6eecb6ee8c6ee4d6ee0e6edd06ed926ed546ed166ecd96ec9b6ec5e6ec216eb,
        0xe56eba86eb6c6eb306eaf46eab86ea7d6ea426ea076e9cc6e9916e9576e91d6e,
        0x8e36e8a96e86f6e8366e7fd6e7c46e78b6e7526e71a6e6e26e6aa6e6726e63a6,
        0xe6036e5cb6e5946e55d6e5266e4f06e4b96e4836e44d6e4176e3e16e3ac6e377,
        0x6e3416e30c6e2d86e2a36e26e6e23a6e2066e1d26e19e6e16a6e1376e1046e0d,
        0x06e09d6e06b6e0386e0056dfd36dfa16df6f6df3d6df0b6deda6dea86de776de,
        0x466de156dde46ddb36dd836dd536dd226dcf26dcc26dc936dc636dc336dc046d,
        0xbd56dba66db776db486db1a6daeb6dabd6da8f6da616da336da056d9d76d9aa6,
        0xd97c6d94f6d9226d8f56d8c86d89c6d86f6d8436d8166d7ea6d7be6d7926d766,
        0x6d73b6d70f6d6e46d6b96d68d6d6626d6386d60d6d5e26d5b86d58d6d5636d53,
        0x96d50f6d4e56d4bb6d4916d4686d43f6d4156d3ec6d3c36d39a6d3716d3486d3,
        0x206d2f76d2cf6d2a76d27f6d2576d22f6d2076d1df6d1b86d1906d1696d1426d,
        0x11b6d0f46d0cd6d0a66d07f6d0596d0326d00c6cfe66cfbf6cf996cf736cf4e6,
        0xcf286cf026cedd6ceb76ce926ce6d6ce486ce236cdfe6cdd96cdb56cd906cd6b,
        0x6cd476cd236ccff6ccdb6ccb76cc936cc6f6cc4b6cc286cc046cbe16cbbe6cb9,
        0xa6cb776cb546cb316cb0f6caec6cac96caa76ca846ca626ca406ca1e6c9fc6c9,
        0xda6c9b86c9966c9746c9536c9316c9106c8ee6c8cd6c8ac6c88b6c86a6c8496c,
        0x8286c8086c7e76c7c76c7a66c7866c7666c7456c7256c7056c6e66c6c66c6a66,
        0xc6866c6676c6476c6286c6096c5e96c5ca6c5ab6c58c6c56d6c54f6c5306c511,
        0x6c4f36c4d46c4b66c4986c4796c45b6c43d6c41f6c4016c3e46c3c66c3a86c38,
        0xb6c36d6c3506c3326c3156c2f86c2db6c2be6c2a16c2846c2676c24b6c22e6c2,
        0x116c1f56c1d86c1bc6c1a06c1846c1686c14c6c1306c1146c0f86c0dc6c0c16c,
        0x0a56c08a6c06e6c0536c0386c01c6c0016bfe66bfcb6bfb06bf966bf7b6bf606,
        0xbf466bf2b6bf116bef66bedc6bec26bea76be8d6be736be596be406be266be0c,
        0x6bdf26bdd96bdbf6bda66bd8c6bd736bd5a6bd416bd276bd0e6bcf56bcdc6bcc,
        0x46bcab6bc926bc796bc616bc486bc306bc186bbff6bbe76bbcf6bbb76bb9f6bb,
        0x876bb6f6bb576bb3f6bb286bb106baf86bae16baca6bab26ba9b6ba846ba6c6b,
        0xa556ba3e6ba276ba106b9fa6b9e36b9cc6b9b56b99f6b9886b9726b95b6b9456,
        0xb92f6b9196b9026b8ec6b8d66b8c06b8ab6b8956b87f6b8696b8546b83e6b829,
        0x6b8136b7fe6b7e86b7d36b7be6b7a96b7946b77f6b76a6b7556b7406b72b6b71,
        0x66b7026b6ed6b6d96b6c46b6b06b69b6b6876b6736b65f6b64b6b6376b6236b6,
        0x0f6b5fb6b5e76b5d36b5c06b5ac6b5986b5856b5716b55e6b54b6b5376b5246b,
        0x5116b4fe6b4eb6b4d86b4c56b4b26b49f6b48d6b47a6b4676b4556b4426b4306,
        0xb41d6b40b6b3f96b3e66b3d46b3c26b3b06b39e6b38c6b37a6b3686b3576b345,
        0x6b3336b3226b3106b2ff6b2ed6b2dc6b2ca6b2b96b2a86b2976b2866b2756b26,
        0x46b2536b2426b2316b2206b2106b1ff6b1ee6b1de6b1cd6b1bd6b1ad6b19c6b1,
        0x8c6b17c6b16c6b15c6b14b6b13c6b12c6b11c6b10c6b0fc6b0ec6b0dd6b0cd6b,
        0x0be6b0ae6b09f6b08f6b0806b0716b0626b0526b0436b0346b0256b0166b0076,
        0xaff96afea6afdb6afcc6afbe6afaf6afa16af926af846af756af676af596af4b,
        0x6af3d6af2f6af206af136af056aef76aee96aedb6aecd6aec06aeb26aea56ae9,
        0x76ae8a6ae7c6ae6f6ae626ae546ae476ae3a6ae2d6ae206ae136ae066adf96ad,
        0xed6ade06add36adc76adba6adad6ada16ad956ad886ad7c6ad706ad636ad576a,
        0xd4b6ad3f6ad336ad276ad1b6ad0f6ad036acf86acec6ace06acd56acc96acbe6,
        0xacb26aca76ac9c6ac906ac856ac7a6ac6f6ac646ac596ac4e6ac436ac386ac2d,
        0x6ac236ac186ac0d6ac036abf86abee6abe36abd96abcf6abc46abba6abb06aba,
        0x66ab9c6ab926ab886ab7e6ab746ab6a6ab616ab576ab4d6ab446ab3a6ab316ab,
        0x276ab1e6ab156ab0b6ab026aaf96aaf06aae76aade6aad56aacc6aac36aaba6a,
        0xab26aaa96aaa06aa986aa8f6aa876aa7e6aa766aa6e6aa656aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa166aa0e6aa066a9ff6a9f76a9f06a9e9,
        0x6a9e16a9da6a9d36a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99b6a9946a98,
        0xd6a9866a9806a9796a9736a96c6a9666a9606a9596a9536a94d6a9476a9416a9,
        0x3b6a9356a92f6a9296a9236a91e6a9186a9126a90d6a9076a9026a8fc6a8f76a,
        0x8f26a8ed6a8e76a8e26a8dd6a8d86a8d36a8ce6a8ca6a8c56a8c06a8bb6a8b76,
        0xa8b26a8ae6a8a96a8a56a8a06a89c6a8986a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8786a8746a8716a86d6a86a6a8666a8636a85f6a85c6a8596a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8416a83e6a83b6a8396a8366a8336a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffe75ff875feb75fd875fbe75f9f75f7975f4d75f1b75ee475ea675e6375e1,
        0xb75dcd75d7a75d2275cc575c6475bfe75b9375b2575ab375a3d759c375946758,
        0xc575842757bb75732756a67561875588754f575460753ca7533275298751fd75,
        0x160750c37502474f8474ee474e4274da074cfd74c5a74bb674b1274a6e749ca7,
        0x492574880747dc7473774692745ee7454a744a6744027435e742bb7421974176,
        0x740d47403373f9273ef273e5273db373d1473c7673bd973b3c73aa073a047396,
        0x9738cf738367379d737057366d735d773541734ac7341773384732f17325f731,
        0xcd7313d730ad7301d72f8f72f0172e7472de872d5d72cd272c4872bbf72b3672,
        0xaaf72a28729a17291c7289772813727907270d7268b7260a725897250a7248a7,
        0x240c7238e7231172295722197219e72124720aa7203171fb871f4171eca71e53,
        0x71ddd71d6871cf371c7f71c0c71b9971b2771ab671a45719d471965718f57188,
        0x771819717ab7173e716d271666715fb7159071526714bd71454713eb71383713,
        0x1c712b47124e711e8711837111e710b97105570ff270f8f70f2c70eca70e6970,
        0xe0870da770d4770ce770c8870c2970bcb70b6d70b1070ab370a56709fa7099e7,
        0x0943708e87088e70834707da7078170728706d07067870620705c9705727051c,
        0x704c6704707041b703c6703717031d702ca7027670223701d07017e7012c700d,
        0xa70089700386ffe86ff976ff476fef86fea96fe5a6fe0b6fdbd6fd6f6fd216fc,
        0xd46fc876fc3b6fbee6fba26fb576fb0b6fac06fa756fa2b6f9e16f9976f94d6f,
        0x9046f8bb6f8726f82a6f7e26f79a6f7526f70b6f6c46f67d6f6376f5f16f5ab6,
        0xf5656f5206f4db6f4966f4516f40d6f3c96f3856f3416f2fe6f2bb6f2786f236,
        0x6f1f36f1b16f16f6f12e6f0ed6f0ac6f06b6f02a6efea6efaa6ef6a6ef2a6eee,
        0xb6eeab6ee6c6ee2e6edef6edb16ed736ed356ecf76ecba6ec7d6ec406ec036eb,
        0xc66eb8a6eb4e6eb126ead66ea9b6ea5f6ea246e9e96e9af6e9746e93a6e9006e,
        0x8c66e88c6e8536e8196e7e06e7a76e76f6e7366e6fe6e6c66e68e6e6566e61e6,
        0xe5e76e5b06e5796e5426e50b6e4d56e49e6e4686e4326e3fc6e3c76e3916e35c,
        0x6e3276e2f26e2bd6e2896e2546e2206e1ec6e1b86e1846e1516e11d6e0ea6e0b,
        0x76e0846e0516e01f6dfec6dfba6df886df566df246def26dec16de906de5e6de,
        0x2d6ddfc6ddcc6dd9b6dd6b6dd3a6dd0a6dcda6dcaa6dc7b6dc4b6dc1c6dbed6d,
        0xbbd6db8e6db606db316db026dad46daa66da786da4a6da1c6d9ee6d9c06d9936,
        0xd9666d9396d90c6d8df6d8b26d8856d8596d82c6d8006d7d46d7a86d77c6d751,
        0x6d7256d6fa6d6ce6d6a36d6786d64d6d6226d5f76d5cd6d5a26d5786d54e6d52,
        0x46d4fa6d4d06d4a66d47d6d4536d42a6d4016d3d76d3ae6d3866d35d6d3346d3,
        0x0c6d2e36d2bb6d2936d26b6d2436d21b6d1f36d1cb6d1a46d17d6d1556d12e6d,
        0x1076d0e06d0b96d0936d06c6d0456d01f6cff96cfd26cfac6cf866cf616cf3b6,
        0xcf156cef06ceca6cea56ce7f6ce5a6ce356ce106cdec6cdc76cda26cd7e6cd59,
        0x6cd356cd116cced6ccc96cca56cc816cc5d6cc396cc166cbf26cbcf6cbac6cb8,
        0x96cb666cb436cb206cafd6cadb6cab86ca956ca736ca516ca2f6ca0d6c9eb6c9,
        0xc96c9a76c9856c9636c9426c9206c8ff6c8de6c8bd6c89c6c87b6c85a6c8396c,
        0x8186c7f76c7d76c7b66c7966c7766c7566c7356c7156c6f56c6d66c6b66c6966,
        0xc6776c6576c6386c6186c5f96c5da6c5bb6c59c6c57d6c55e6c53f6c5216c502,
        0x6c4e46c4c56c4a76c4886c46a6c44c6c42e6c4106c3f26c3d56c3b76c3996c37,
        0xc6c35e6c3416c3246c3066c2e96c2cc6c2af6c2926c2766c2596c23c6c2206c2,
        0x036c1e76c1ca6c1ae6c1926c1766c15a6c13e6c1226c1066c0ea6c0cf6c0b36c,
        0x0976c07c6c0616c0456c02a6c00f6bff46bfd96bfbe6bfa36bf886bf6e6bf536,
        0xbf386bf1e6bf036bee96becf6beb56be9a6be806be666be4c6be336be196bdff,
        0x6bde56bdcc6bdb26bd996bd806bd666bd4d6bd346bd1b6bd026bce96bcd06bcb,
        0x76bc9e6bc866bc6d6bc556bc3c6bc246bc0b6bbf36bbdb6bbc36bbab6bb936bb,
        0x7b6bb636bb4b6bb336bb1c6bb046baed6bad56babe6baa76ba8f6ba786ba616b,
        0xa4a6ba336ba1c6ba056b9ee6b9d76b9c16b9aa6b9946b97d6b9676b9506b93a6,
        0xb9246b90e6b8f76b8e16b8cb6b8b56b8a06b88a6b8746b85e6b8496b8336b81e,
        0x6b8086b7f36b7de6b7c86b7b36b79e6b7896b7746b75f6b74a6b7366b7216b70,
        0xc6b6f86b6e36b6ce6b6ba6b6a66b6916b67d6b6696b6556b6416b62d6b6196b6,
        0x056b5f16b5dd6b5c96b5b66b5a26b58f6b57b6b5686b5546b5416b52e6b51b6b,
        0x5076b4f46b4e16b4ce6b4bb6b4a96b4966b4836b4706b45e6b44b6b4396b4266,
        0xb4146b4026b3ef6b3dd6b3cb6b3b96b3a76b3956b3836b3716b35f6b34e6b33c,
        0x6b32a6b3196b3076b2f66b2e46b2d36b2c26b2b16b29f6b28e6b27d6b26c6b25,
        0xb6b24a6b2396b2296b2186b2076b1f76b1e66b1d66b1c56b1b56b1a46b1946b1,
        0x846b1746b1646b1546b1436b1346b1246b1146b1046b0f46b0e56b0d56b0c56b,
        0x0b66b0a66b0976b0886b0786b0696b05a6b04b6b03c6b02d6b01e6b00f6b0006,
        0xaff16afe26afd46afc56afb66afa86af996af8b6af7d6af6e6af606af526af44,
        0x6af366af276af196af0c6aefe6aef06aee26aed46aec76aeb96aeab6ae9e6ae9,
        0x06ae836ae766ae686ae5b6ae4e6ae416ae346ae276ae1a6ae0d6ae006adf36ad,
        0xe66adda6adcd6adc06adb46ada76ad9b6ad8e6ad826ad766ad696ad5d6ad516a,
        0xd456ad396ad2d6ad216ad156ad096acfe6acf26ace66acdb6accf6acc46acb86,
        0xacad6aca16ac966ac8b6ac806ac756ac696ac5e6ac536ac496ac3e6ac336ac28,
        0x6ac1d6ac136ac086abfe6abf36abe96abde6abd46abca6abbf6abb56abab6aba,
        0x16ab976ab8d6ab836ab796ab6f6ab666ab5c6ab526ab496ab3f6ab356ab2c6ab,
        0x236ab196ab106ab076aafe6aaf46aaeb6aae26aad96aad06aac86aabf6aab66a,
        0xaad6aaa56aa9c6aa936aa8b6aa836aa7a6aa726aa6a6aa616aa596aa516aa496,
        0xaa416aa396aa316aa296aa216aa1a6aa126aa0a6aa036a9fb6a9f46a9ec6a9e5,
        0x6a9de6a9d66a9cf6a9c86a9c16a9ba6a9b36a9ac6a9a56a99e6a9976a9916a98,
        0xa6a9836a97d6a9766a9706a9696a9636a95d6a9566a9506a94a6a9446a93e6a9,
        0x386a9326a92c6a9266a9216a91b6a9156a9106a90a6a9056a8ff6a8fa6a8f56a,
        0x8ef6a8ea6a8e56a8e06a8db6a8d66a8d16a8cc6a8c76a8c26a8be6a8b96a8b46,
        0xa8b06a8ab6a8a76a8a36a89e6a89a6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8766a8736a86f6a86b6a8686a8646a8616a85e6a85a6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83d6a83a6a8376a8356a8326a8306a8,
        0x2d6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 184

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
        checkHeight grid (reachTick 138 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 184 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 184 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 184 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P184
