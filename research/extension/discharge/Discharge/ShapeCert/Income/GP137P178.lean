import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747fe747f9747f0747e4747d4747c1747aa7479074772747517472d7470,
        0x6746db746ad7467c7464974612745d87459b7455c7451a744d57448e74444743,
        0xf8743a97435874305742af74258741fe741a374146740e7740867402373fbf73,
        0xf5a73ef373e8a73e2073db573d4973cdb73c6d73bfd73b8d73b1b73aa973a357,
        0x39c27394d738d873862737eb73774736fc736847360c735937351a734a073426,
        0x733ac73332732b87323d731c373148730cd7305272fd772f5c72ee272e6772de,
        0xc72d7172cf772c7d72c0272b8872b0e72a9572a1b729a272929728b072837727,
        0xbf72747726cf72658725e17256a724f37247d72407723927231d722a87223372,
        0x1bf7214c720d87206571ff371f8171f0f71e9d71e2c71dbc71d4c71cdc71c6c7,
        0x1bfd71b8f71b2171ab371a46719d97196c719007189471829717be71754716ea,
        0x7168071617715ae71546714de714777140f713a971342712dd7127771212711a,
        0xe71149710e6710827101f70fbd70f5a70ef970e9770e3670dd670d7570d1670c,
        0xb670c5770bf870b9a70b3c70adf70a8270a25709c97096d70911708b67085b70,
        0x801707a67074d706f37069a70642705e9705917053a704e37048c70435703df7,
        0x038970334702de7028a70235701e17018d7013a700e770094700416ffef6ff9d,
        0x6ff4c6fefa6feaa6fe596fe096fdb96fd696fd1a6fccb6fc7c6fc2e6fbe06fb9,
        0x26fb446faf76faaa6fa5e6fa116f9c56f9796f92e6f8e36f8986f84d6f8036f7,
        0xb96f76f6f7266f6dc6f6946f64b6f6026f5ba6f5726f52b6f4e36f49c6f4566f,
        0x40f6f3c96f3836f33d6f2f76f2b26f26d6f2286f1e46f19f6f15b6f1186f0d46,
        0xf0916f04e6f00b6efc86ef866ef446ef026eec06ee7f6ee3d6edfd6edbc6ed7b,
        0x6ed3b6ecfb6ecbb6ec7b6ec3c6ebfd6ebbe6eb7f6eb406eb026eac46ea866ea4,
        0x86ea0b6e9ce6e9916e9546e9176e8db6e89e6e8626e8266e7eb6e7af6e7746e7,
        0x396e6fe6e6c46e6896e64f6e6156e5db6e5a16e5686e52e6e4f56e4bc6e4836e,
        0x44b6e4126e3da6e3a26e36a6e3336e2fb6e2c46e28d6e2566e21f6e1e86e1b26,
        0xe17c6e1456e1106e0da6e0a46e06f6e03a6e0046dfd06df9b6df666df326defe,
        0x6dec96de956de626de2e6ddfb6ddc76dd946dd616dd2e6dcfc6dcc96dc976dc6,
        0x56dc336dc016dbcf6db9d6db6c6db3b6db0a6dad96daa86da776da466da166d9,
        0xe66d9b66d9866d9566d9266d8f76d8c76d8986d8696d83a6d80b6d7dc6d7ae6d,
        0x77f6d7516d7236d6f56d6c76d6996d66c6d63e6d6116d5e36d5b66d5896d55d6,
        0xd5306d5036d4d76d4ab6d47e6d4526d4266d3fb6d3cf6d3a36d3786d34d6d321,
        0x6d2f66d2cc6d2a16d2766d24b6d2216d1f76d1cc6d1a26d1786d14f6d1256d0f,
        0xb6d0d26d0a86d07f6d0566d02d6d0046cfdb6cfb36cf8a6cf626cf396cf116ce,
        0xe96cec16ce996ce716ce4a6ce226cdfb6cdd36cdac6cd856cd5e6cd376cd106c,
        0xce96ccc36cc9c6cc766cc506cc2a6cc036cbde6cbb86cb926cb6c6cb476cb216,
        0xcafc6cad76cab26ca8d6ca686ca436ca1e6c9fa6c9d56c9b16c98c6c9686c944,
        0x6c9206c8fc6c8d86c8b46c8916c86d6c84a6c8266c8036c7e06c7bd6c79a6c77,
        0x76c7546c7326c70f6c6ec6c6ca6c6a86c6856c6636c6416c61f6c5fd6c5dc6c5,
        0xba6c5986c5776c5566c5346c5136c4f26c4d16c4b06c48f6c46e6c44d6c42d6c,
        0x40c6c3ec6c3cc6c3ab6c38b6c36b6c34b6c32b6c30b6c2eb6c2cc6c2ac6c28d6,
        0xc26d6c24e6c22f6c2106c1f16c1d26c1b36c1946c1756c1566c1386c1196c0fb,
        0x6c0dc6c0be6c0a06c0826c0646c0466c0286c00a6bfed6bfcf6bfb16bf946bf7,
        0x76bf596bf3c6bf1f6bf026bee56bec86beab6be8e6be726be556be386be1c6be,
        0x006bde36bdc76bdab6bd8f6bd736bd576bd3b6bd1f6bd046bce86bccc6bcb16b,
        0xc956bc7a6bc5f6bc446bc296bc0d6bbf36bbd86bbbd6bba26bb876bb6d6bb526,
        0xbb386bb1d6bb036bae96bacf6bab46ba9a6ba806ba666ba4d6ba336ba196ba00,
        0x6b9e66b9cd6b9b36b99a6b9806b9676b94e6b9356b91c6b9036b8ea6b8d16b8b,
        0x96b8a06b8876b86f6b8566b83e6b8266b80d6b7f56b7dd6b7c56b7ad6b7956b7,
        0x7d6b7656b74e6b7366b71e6b7076b6ef6b6d86b6c16b6a96b6926b67b6b6646b,
        0x64d6b6366b61f6b6086b5f16b5db6b5c46b5ae6b5976b5816b56a6b5546b53e6,
        0xb5276b5116b4fb6b4e56b4cf6b4b96b4a46b48e6b4786b4636b44d6b4376b422,
        0x6b40d6b3f76b3e26b3cd6b3b86b3a36b38e6b3796b3646b34f6b33a6b3256b31,
        0x16b2fc6b2e86b2d36b2bf6b2aa6b2966b2826b26e6b25a6b2466b2326b21e6b2,
        0x0a6b1f66b1e26b1ce6b1bb6b1a76b1946b1806b16d6b15a6b1466b1336b1206b,
        0x10d6b0fa6b0e76b0d46b0c16b0ae6b09b6b0896b0766b0636b0516b03e6b02c6,
        0xb01a6b0076aff56afe36afd16afbf6afad6af9b6af896af776af656af536af42,
        0x6af306af1e6af0d6aefc6aeea6aed96aec86aeb66aea56ae946ae836ae726ae6,
        0x16ae506ae3f6ae2e6ae1e6ae0d6adfc6adec6addb6adcb6adbb6adaa6ad9a6ad,
        0x8a6ad7a6ad696ad596ad496ad396ad296ad1a6ad0a6acfa6acea6acdb6accb6a,
        0xcbc6acac6ac9d6ac8d6ac7e6ac6f6ac606ac516ac426ac326ac246ac156ac066,
        0xabf76abe86abd96abcb6abbc6abae6ab9f6ab916ab826ab746ab666ab586ab49,
        0x6ab3b6ab2d6ab1f6ab116ab036aaf56aae86aada6aacc6aabf6aab16aaa36aa9,
        0x66aa896aa7b6aa6e6aa616aa536aa466aa396aa2c6aa1f6aa126aa056a9f86a9,
        0xec6a9df6a9d26a9c66a9b96a9ad6a9a06a9946a9876a97b6a96f6a9636a9566a,
        0x94a6a93e6a9326a9266a91a6a90f6a9036a8f76a8eb6a8e06a8d46a8c96a8bd6,
        0xa8b26a8a66a89b6a8906a8856a87a6a86e6a8636a8586a84d6a8436a8386a82d,
        0x6a8226a8186a80d6a8026a7f86a7ed6a7e36a7d96a7ce6a7c46a7ba6a7b06a7a,
        0x66a79b6a7916a7886a77e6a7746a76a6a7606a7576a74d6a7436a73a6a7306a7,
        0x276a71e6a7146a70b6a7026a6f96a6f06a6e76a6de6a6d56a6cc6a6c36a6ba6a,
        0x6b16a6a96a6a06a6986a68f6a6876a67e6a6766a66d6a6656a65d6a6556a64d6,
        0xa6456a63d6a6356a62d6a6256a61d6a6166a60e6a6066a5ff6a5f76a5f06a5e8,
        0x6a5e16a5da6a5d36a5cb6a5c46a5bd6a5b66a5af6a5a86a5a16a59b6a5946a58,
        0xd6a5866a5806a5796a5736a56c6a5666a5606a5596a5536a54d6a5476a5416a5,
        0x3b6a5356a52f6a5296a5236a51e6a5186a5126a50d6a5076a5026a4fc6a4f76a,
        0x4f26a4ed6a4e76a4e26a4dd6a4d86a4d36a4ce6a4ca6a4c56a4c06a4bb6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48c6a4886a4846a480,
        0x6a47c6a4786a4746a4716a46d6a46a6a4666a4636a45f6a45c6a4596a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4416a43e6a43b6a4396a4366a4336a4316a4,
        0x2f6a42c6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747ff747fc747f4747ea747dc747ca747b57479d74781747627473f74719746f,
        0x0746c474695746627462d745f5745ba7457c7453b744f7744b1744697441e743,
        0xd0743807432e742da742837422b741d17417474116740b67405473ff173f8c73,
        0xf2673ebe73e5573dea73d7f73d1273ca473c3573bc573b5473ae273a6f739fb7,
        0x3987739127389c73826737af73738736c073648735cf73556734dd73463733e9,
        0x7336f732f57327a73200731857310a7308f7301472f9a72f1f72ea472e2972da,
        0xf72d3472cba72c3f72bc572b4b72ad172a58729de72965728ec72873727fb727,
        0x837270b726937261c725a57252e724b872442723cc72357722e27226d721f972,
        0x185721127209f7202c71fb971f4771ed671e6571df471d8371d1371ca471c357,
        0x1bc671b5871aea71a7c71a0f719a271936718ca7185f717f4717897171f716b5,
        0x7164c715e37157a71512714aa71443713dc713757130f712aa71245711e07117,
        0xb71117710b47105070fee70f8b70f2970ec870e6770e0670da570d4570ce670c,
        0x8770c2870bc970b6b70b0d70ab070a53709f77099b7093f708e3708887082e70,
        0x7d37077970720706c77066e70615705bd705657050e704b7704607040a703b47,
        0x035e70309702b47025f7020b701b77016370110700bd7006a700186ffc66ff74,
        0x6ff236fed26fe816fe316fde16fd916fd416fcf26fca36fc556fc076fbb96fb6,
        0xb6fb1e6fad16fa846fa376f9eb6f99f6f9546f9086f8bd6f8736f8286f7de6f7,
        0x946f74a6f7016f6b86f66f6f6276f5de6f5966f54f6f5076f4c06f4796f4326f,
        0x3ec6f3a66f3606f31a6f2d56f2906f24b6f2066f1c26f17d6f1396f0f66f0b26,
        0xf06f6f02c6efe96efa76ef656ef236eee16ee9f6ee5e6ee1d6eddc6ed9b6ed5b,
        0x6ed1b6ecdb6ec9b6ec5c6ec1c6ebdd6eb9e6eb606eb216eae36eaa56ea676ea2,
        0xa6e9ec6e9af6e9726e9356e8f96e8bc6e8806e8446e8096e7cd6e7926e7576e7,
        0x1c6e6e16e6a66e66c6e6326e5f86e5be6e5846e54b6e5126e4d96e4a06e4676e,
        0x42f6e3f66e3be6e3866e34e6e3176e2df6e2a86e2716e23a6e2046e1cd6e1976,
        0xe1606e12a6e0f56e0bf6e0896e0546e01f6dfea6dfb56df806df4c6df186dee3,
        0x6deaf6de7c6de486de146dde16ddae6dd7b6dd486dd156dce26dcb06dc7e6dc4,
        0xc6dc1a6dbe86dbb66db856db536db226daf16dac06da8f6da5f6da2e6d9fe6d9,
        0xce6d99e6d96e6d93e6d90e6d8df6d8b06d8806d8516d8226d7f46d7c56d7966d,
        0x7686d73a6d70c6d6de6d6b06d6826d6556d6276d5fa6d5cd6d5a06d5736d5466,
        0xd51a6d4ed6d4c16d4946d4686d43c6d4106d3e56d3b96d38e6d3626d3376d30c,
        0x6d2e16d2b66d28b6d2616d2366d20c6d1e26d1b76d18d6d1636d13a6d1106d0e,
        0x66d0bd6d0946d06b6d0416d0186cff06cfc76cf9e6cf766cf4d6cf256cefd6ce,
        0xd56cead6ce856ce5d6ce366ce0e6cde76cdc06cd986cd716cd4a6cd236ccfd6c,
        0xcd66ccb06cc896cc636cc3d6cc176cbf16cbcb6cba56cb7f6cb5a6cb346cb0f6,
        0xcae96cac46ca9f6ca7a6ca556ca306ca0c6c9e76c9c36c99e6c97a6c9566c932,
        0x6c90e6c8ea6c8c66c8a36c87f6c85b6c8386c8156c7f16c7ce6c7ab6c7886c76,
        0x66c7436c7206c6fe6c6db6c6b96c6976c6746c6526c6306c60e6c5ed6c5cb6c5,
        0xa96c5886c5666c5456c5246c5026c4e16c4c06c49f6c47f6c45e6c43d6c41d6c,
        0x3fc6c3dc6c3bb6c39b6c37b6c35b6c33b6c31b6c2fb6c2dc6c2bc6c29c6c27d6,
        0xc25e6c23e6c21f6c2006c1e16c1c26c1a36c1846c1666c1476c1286c10a6c0ec,
        0x6c0cd6c0af6c0916c0736c0556c0376c0196bffb6bfde6bfc06bfa36bf856bf6,
        0x86bf4b6bf2d6bf106bef36bed66beb96be9d6be806be636be476be2a6be0e6bd,
        0xf16bdd56bdb96bd9d6bd816bd656bd496bd2d6bd116bcf66bcda6bcbf6bca36b,
        0xc886bc6c6bc516bc366bc1b6bc006bbe56bbca6bbaf6bb956bb7a6bb5f6bb456,
        0xbb2a6bb106baf66badc6bac16baa76ba8d6ba736ba5a6ba406ba266ba0c6b9f3,
        0x6b9d96b9c06b9a66b98d6b9746b95b6b9426b9296b9106b8f76b8de6b8c56b8a,
        0xc6b8946b87b6b8636b84a6b8326b81a6b8016b7e96b7d16b7b96b7a16b7896b7,
        0x716b75a6b7426b72a6b7136b6fb6b6e46b6cc6b6b56b69e6b6876b66f6b6586b,
        0x6416b62b6b6146b5fd6b5e66b5cf6b5b96b5a26b58c6b5756b55f6b5496b5336,
        0xb51c6b5066b4f06b4da6b4c46b4af6b4996b4836b46d6b4586b4426b42d6b417,
        0x6b4026b3ed6b3d76b3c26b3ad6b3986b3836b36e6b3596b3456b3306b31b6b30,
        0x66b2f26b2dd6b2c96b2b56b2a06b28c6b2786b2646b2506b23c6b2286b2146b2,
        0x006b1ec6b1d86b1c56b1b16b19e6b18a6b1776b1636b1506b13d6b1296b1166b,
        0x1036b0f06b0dd6b0ca6b0b76b0a56b0926b07f6b06d6b05a6b0486b0356b0236,
        0xb0106affe6afec6afda6afc86afb66afa46af926af806af6e6af5c6af4b6af39,
        0x6af276af166af046aef36aee16aed06aebf6aeae6ae9d6ae8b6ae7a6ae696ae5,
        0x96ae486ae376ae266ae156ae056adf46ade46add36adc36adb26ada26ad926ad,
        0x826ad716ad616ad516ad416ad316ad226ad126ad026acf26ace36acd36acc36a,
        0xcb46aca56ac956ac866ac776ac676ac586ac496ac3a6ac2b6ac1c6ac0d6abfe6,
        0xabf06abe16abd26abc36abb56aba66ab986ab8a6ab7b6ab6d6ab5f6ab506ab42,
        0x6ab346ab266ab186ab0a6aafc6aaef6aae16aad36aac56aab86aaaa6aa9d6aa8,
        0xf6aa826aa756aa676aa5a6aa4d6aa406aa336aa266aa196aa0c6a9ff6a9f26a9,
        0xe56a9d96a9cc6a9bf6a9b36a9a66a99a6a98d6a9816a9756a9696a95c6a9506a,
        0x9446a9386a92c6a9206a9156a9096a8fd6a8f16a8e66a8da6a8ce6a8c36a8b86,
        0xa8ac6a8a16a8966a88a6a87f6a8746a8696a85e6a8536a8486a83d6a8326a828,
        0x6a81d6a8126a8086a7fd6a7f36a7e86a7de6a7d36a7c96a7bf6a7b56a7ab6a7a,
        0x16a7966a78d6a7836a7796a76f6a7656a75b6a7526a7486a73f6a7356a72c6a7,
        0x226a7196a7106a7066a6fd6a6f46a6eb6a6e26a6d96a6d06a6c76a6bf6a6b66a,
        0x6ad6a6a46a69c6a6936a68b6a6826a67a6a6726a6696a6616a6596a6516a6496,
        0xa6416a6396a6316a6296a6216a6196a6126a60a6a6036a5fb6a5f46a5ec6a5e5,
        0x6a5dd6a5d66a5cf6a5c86a5c16a5ba6a5b36a5ac6a5a56a59e6a5976a5906a58,
        0xa6a5836a57d6a5766a5706a5696a5636a55d6a5566a5506a54a6a5446a53e6a5,
        0x386a5326a52c6a5266a5216a51b6a5156a5106a50a6a5056a4ff6a4fa6a4f46a,
        0x4ef6a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4be6a4b96a4b46,
        0xa4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48e6a48a6a4866a4826a47e,
        0x6a47a6a4766a4736a46f6a46b6a4686a4646a4616a45e6a45a6a4576a4546a45,
        0x16a44e6a44b6a4486a4456a4426a43f6a43d6a43a6a4376a4356a4326a4306a4,
        0x2d6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4086a4076a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 178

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
        checkHeight grid (reachTick 137 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 178 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 178 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 178 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 178 :=
    (Slice.join 140735
        range330_0
        range330_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P178
