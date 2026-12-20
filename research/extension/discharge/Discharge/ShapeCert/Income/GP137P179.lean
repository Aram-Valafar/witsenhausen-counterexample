import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfe74bf874bee74be074bce74bb974b9f74b8274b6174b3c74b1474ae,
        0x874ab974a8674a4f74a15749d874998749557490e748c5748797482a747d8747,
        0x847472d746d4746787461a745b974557744f37448c74424743ba7434e742e174,
        0x27274202741907411d740a97403373fbc73f4573ecc73e5273dd773d5c73ce07,
        0x3c6373be673b6873ae973a6a739ea7396a738ea73869737e873767736e573664,
        0x735e273560734de7345c733da73358732d673254731d273150730cf7304d72fc,
        0xc72f4b72eca72e4972dc972d4972cc972c4972bca72b4b72acc72a4e729d0729,
        0x52728d572858727db7275f726e372668725ed72572724f87247e724057238c72,
        0x3147229c72224721ad72136720c07204b71fd571f6071eec71e7871e0571d927,
        0x1d1f71cad71c3c71bca71b5a71aea71a7a71a0b7199c7192e718c071852717e5,
        0x717797170d716a171636715cc71561714f87148e71426713bd71355712ee7128,
        0x771220711ba71155710ef7108a7102670fc270f5f70efc70e9970e3770dd570d,
        0x7370d1270cb270c5270bf270b9370b3470ad570a7770a19709bc7095f7090370,
        0x8a67084b707ef707947073a706e0706867062c705d37057b70522704ca704737,
        0x041b703c57036e70318702c27026d70218701c37016e7011a700c77007370020,
        0x6ffce6ff7b6ff296fed76fe866fe356fde46fd946fd446fcf46fca56fc566fc0,
        0x76fbb86fb6a6fb1c6facf6fa816fa346f9e86f99b6f94f6f9036f8b86f86d6f8,
        0x226f7d76f78d6f7436f6f96f6af6f6666f61d6f5d56f58c6f5446f4fc6f4b56f,
        0x46d6f4266f3df6f3996f3536f30d6f2c76f2816f23c6f1f76f1b36f16e6f12a6,
        0xf0e66f0a26f05f6f01b6efd86ef966ef536ef116eecf6ee8d6ee4b6ee0a6edc9,
        0x6ed886ed476ed076ecc76ec876ec476ec086ebc86eb896eb4a6eb0c6eacd6ea8,
        0xf6ea516ea136e9d66e9986e95b6e91e6e8e26e8a56e8696e82d6e7f16e7b56e7,
        0x7a6e73e6e7036e6c86e68d6e6536e6196e5df6e5a56e56b6e5316e4f86e4bf6e,
        0x4866e44d6e4146e3dc6e3a46e36c6e3346e2fc6e2c56e28d6e2566e21f6e1e86,
        0xe1b26e17b6e1456e10f6e0d96e0a36e06d6e0386e0036dfce6df996df646df2f,
        0x6defb6dec76de936de5f6de2b6ddf76ddc46dd916dd5e6dd2b6dcf86dcc56dc9,
        0x36dc606dc2e6dbfc6dbca6db986db676db356db046dad36daa26da716da416da,
        0x106d9e06d9af6d97f6d94f6d9206d8f06d8c06d8916d8626d8336d8046d7d56d,
        0x7a66d7786d7496d71b6d6ed6d6bf6d6916d6646d6366d6086d5db6d5ae6d5816,
        0xd5546d5276d4fb6d4ce6d4a26d4756d4496d41d6d3f16d3c66d39a6d36e6d343,
        0x6d3186d2ed6d2c26d2976d26c6d2416d2176d1ed6d1c26d1986d16e6d1446d11,
        0xa6d0f16d0c76d09e6d0746d04b6d0226cff96cfd06cfa86cf7f6cf566cf2e6cf,
        0x066cede6ceb66ce8e6ce666ce3e6ce166cdef6cdc86cda06cd796cd526cd2b6c,
        0xd046ccdd6ccb76cc906cc6a6cc446cc1d6cbf76cbd16cbab6cb866cb606cb3a6,
        0xcb156caf06caca6caa56ca806ca5b6ca366ca116c9ed6c9c86c9a46c97f6c95b,
        0x6c9376c9136c8ef6c8cb6c8a76c8846c8606c83d6c8196c7f66c7d36c7b06c78,
        0xd6c76a6c7476c7246c7026c6df6c6bd6c69a6c6786c6566c6346c6126c5f06c5,
        0xce6c5ac6c58b6c5696c5486c5276c5056c4e46c4c36c4a26c4816c4606c4406c,
        0x41f6c3fe6c3de6c3be6c39d6c37d6c35d6c33d6c31d6c2fd6c2dd6c2be6c29e6,
        0xc27f6c25f6c2406c2216c2016c1e26c1c36c1a46c1866c1676c1486c12a6c10b,
        0x6c0ed6c0ce6c0b06c0926c0746c0566c0386c01a6bffc6bfde6bfc16bfa36bf8,
        0x66bf686bf4b6bf2e6bf116bef46bed76beba6be9d6be806be636be476be2a6be,
        0x0e6bdf16bdd56bdb96bd9d6bd806bd646bd496bd2d6bd116bcf56bcda6bcbe6b,
        0xca26bc876bc6c6bc506bc356bc1a6bbff6bbe46bbc96bbae6bb946bb796bb5e6,
        0xbb446bb296bb0f6baf56bada6bac06baa66ba8c6ba726ba586ba3e6ba256ba0b,
        0x6b9f16b9d86b9be6b9a56b98b6b9726b9596b9406b9276b90e6b8f56b8dc6b8c,
        0x36b8aa6b8926b8796b8616b8486b8306b8176b7ff6b7e76b7cf6b7b76b79f6b7,
        0x876b76f6b7576b7406b7286b7106b6f96b6e16b6ca6b6b36b69b6b6846b66d6b,
        0x6566b63f6b6286b6116b5fa6b5e36b5cd6b5b66b5a06b5896b5736b55c6b5466,
        0xb5306b51a6b5036b4ed6b4d76b4c26b4ac6b4966b4806b46a6b4556b43f6b42a,
        0x6b4146b3ff6b3ea6b3d46b3bf6b3aa6b3956b3806b36b6b3566b3416b32d6b31,
        0x86b3036b2ef6b2da6b2c66b2b16b29d6b2896b2756b2606b24c6b2386b2246b2,
        0x106b1fc6b1e96b1d56b1c16b1ae6b19a6b1876b1736b1606b14c6b1396b1266b,
        0x1136b1006b0ed6b0da6b0c76b0b46b0a16b08e6b07c6b0696b0566b0446b0316,
        0xb01f6b00d6affa6afe86afd66afc46afb26afa06af8e6af7c6af6a6af586af47,
        0x6af356af246af126af006aeef6aede6aecc6aebb6aeaa6ae996ae886ae776ae6,
        0x66ae556ae446ae336ae226ae126ae016adf06ade06adcf6adbf6adae6ad9e6ad,
        0x8e6ad7e6ad6e6ad5d6ad4d6ad3d6ad2e6ad1e6ad0e6acfe6acee6acdf6accf6a,
        0xcc06acb06aca16ac916ac826ac736ac636ac546ac456ac366ac276ac186ac096,
        0xabfa6abec6abdd6abce6abc06abb16aba26ab946ab866ab776ab696ab5b6ab4c,
        0x6ab3e6ab306ab226ab146ab066aaf86aaeb6aadd6aacf6aac26aab46aaa66aa9,
        0x96aa8b6aa7e6aa716aa636aa566aa496aa3c6aa2f6aa226aa156aa086a9fb6a9,
        0xee6a9e16a9d56a9c86a9bc6a9af6a9a26a9966a98a6a97d6a9716a9656a9596a,
        0x94d6a9406a9346a9286a91d6a9116a9056a8f96a8ed6a8e26a8d66a8cb6a8bf6,
        0xa8b46a8a86a89d6a8926a8876a87b6a8706a8656a85a6a84f6a8446a8396a82f,
        0x6a8246a8196a80f6a8046a7f96a7ef6a7e56a7da6a7d06a7c66a7bb6a7b16a7a,
        0x76a79d6a7936a7896a77f6a7756a76b6a7626a7586a74e6a7456a73b6a7326a7,
        0x286a71f6a7166a70c6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a6bb6a,
        0x6b36a6aa6a6a16a6996a6906a6886a67f6a6776a66e6a6666a65e6a6566a64e6,
        0xa6466a63e6a6366a62e6a6266a61e6a6166a60f6a6076a6006a5f86a5f16a5e9,
        0x6a5e26a5db6a5d36a5cc6a5c56a5be6a5b76a5b06a5a96a5a26a59b6a5946a58,
        0xe6a5876a5806a57a6a5736a56d6a5676a5606a55a6a5546a54e6a5476a5416a5,
        0x3b6a5356a52f6a52a6a5246a51e6a5186a5136a50d6a5086a5026a4fd6a4f76a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a16a49c6a4986a4946a4906a48c6a4886a4846a480,
        0x6a47c6a4786a4756a4716a46d6a46a6a4666a4636a45f6a45c6a4596a4566a45,
        0x26a44f6a44c6a4496a4466a4446a4416a43e6a43b6a4396a4366a4346a4316a4,
        0x2f6a42c6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bfb74bf374be774bd774bc474bac74b9174b7274b4f74b2874afe74ad,
        0x074a9f74a6a74a32749f7749b87497674932748ea7489f7485174801747ae747,
        0x5874700746a674649745e97458874525744bf74458743ef7438474318742aa74,
        0x23a741c974156740e37406e73ff873f8073f0873e8f73e1573d9a73d1e73ca17,
        0x3c2473ba673b2873aa973a2a739aa7392a738a973828737a773726736a473622,
        0x735a17351f7349d7341b73399733177329573213731917310f7308e7300c72f8,
        0xb72f0a72e8972e0972d8872d0872c8972c0972b8a72b0b72a8d72a0e72991729,
        0x1372896728197279d72721726a57262a725af72535724bb72441723c87235072,
        0x2d772260721e872172720fb720857201071f9b71f2671eb271e3e71dcb71d587,
        0x1ce671c7471c0371b9271b2271ab271a42719d371965718f6718897181c717af,
        0x71743716d77166c71601715967152c714c37145a713f17138971322712ba7125,
        0x3711ed7118771122710bd7105870ff470f9070f2d70eca70e6870e0670da470d,
        0x4370ce270c8270c2270bc270b6370b0470aa670a48709eb7098d70931708d470,
        0x8787081d707c2707677070d706b37065970600705a77054e704f67049e704477,
        0x03f07039970343702ed7029770242701ed7019970144700f07009d7004a6fff7,
        0x6ffa46ff526ff006feaf6fe5d6fe0d6fdbc6fd6c6fd1c6fccc6fc7d6fc2e6fbd,
        0xf6fb916fb436faf56faa86fa5b6fa0e6f9c16f9756f9296f8de6f8926f8476f7,
        0xfc6f7b26f7686f71e6f6d46f68b6f6426f5f96f5b06f5686f5206f4d86f4916f,
        0x44a6f4036f3bc6f3766f3306f2ea6f2a46f25f6f21a6f1d56f1906f14c6f1086,
        0xf0c46f0806f03d6effa6efb76ef746ef326eef06eeae6ee6c6ee2b6edea6eda9,
        0x6ed686ed276ece76eca76ec676ec276ebe86eba96eb6a6eb2b6eaed6eaae6ea7,
        0x06ea326e9f56e9b76e97a6e93d6e9006e8c36e8876e84b6e80f6e7d36e7976e7,
        0x5c6e7216e6e66e6ab6e6706e6366e5fc6e5c26e5886e54e6e5156e4db6e4a26e,
        0x4696e4316e3f86e3c06e3886e3506e3186e2e06e2a96e2726e23a6e2046e1cd6,
        0xe1966e1606e12a6e0f46e0be6e0886e0536e01d6dfe86dfb36df7e6df4a6df15,
        0x6dee16dead6de796de456de116ddde6ddaa6dd776dd446dd116dcde6dcac6dc7,
        0x96dc476dc156dbe36dbb16db806db4e6db1d6daec6dabb6da8a6da596da286d9,
        0xf86d9c86d9976d9676d9386d9086d8d86d8a96d8796d84a6d81b6d7ec6d7be6d,
        0x78f6d7616d7326d7046d6d66d6a86d67a6d64d6d61f6d5f26d5c56d5976d56a6,
        0xd53e6d5116d4e46d4b86d48c6d45f6d4336d4076d3db6d3b06d3846d3596d32d,
        0x6d3026d2d76d2ac6d2816d2576d22c6d2026d1d76d1ad6d1836d1596d12f6d10,
        0x66d0dc6d0b26d0896d0606d0376d00e6cfe56cfbc6cf936cf6b6cf426cf1a6ce,
        0xf26ceca6cea26ce7a6ce526ce2a6ce036cddb6cdb46cd8d6cd666cd3f6cd186c,
        0xcf16ccca6cca46cc7d6cc576cc306cc0a6cbe46cbbe6cb996cb736cb4d6cb286,
        0xcb026cadd6cab86ca936ca6e6ca496ca246c9ff6c9da6c9b66c9926c96d6c949,
        0x6c9256c9016c8dd6c8b96c8956c8726c84e6c82b6c8086c7e46c7c16c79e6c77,
        0xb6c7586c7366c7136c6f06c6ce6c6ab6c6896c6676c6456c6236c6016c5df6c5,
        0xbd6c59c6c57a6c5596c5376c5166c4f56c4d46c4b36c4926c4716c4506c42f6c,
        0x40f6c3ee6c3ce6c3ad6c38d6c36d6c34d6c32d6c30d6c2ed6c2ce6c2ae6c28e6,
        0xc26f6c2506c2306c2116c1f26c1d36c1b46c1956c1766c1586c1396c11a6c0fc,
        0x6c0dd6c0bf6c0a16c0836c0656c0476c0296c00b6bfed6bfd06bfb26bf946bf7,
        0x76bf5a6bf3c6bf1f6bf026bee56bec86beab6be8e6be726be556be386be1c6bd,
        0xff6bde36bdc76bdab6bd8e6bd726bd566bd3b6bd1f6bd036bce76bccc6bcb06b,
        0xc956bc796bc5e6bc436bc286bc0d6bbf26bbd76bbbc6bba16bb866bb6c6bb516,
        0xbb376bb1c6bb026bae76bacd6bab36ba996ba7f6ba656ba4b6ba316ba186b9fe,
        0x6b9e46b9cb6b9b16b9986b97f6b9666b94c6b9336b91a6b9016b8e86b8d06b8b,
        0x76b89e6b8856b86d6b8546b83c6b8246b80b6b7f36b7db6b7c36b7ab6b7936b7,
        0x7b6b7636b74b6b7346b71c6b7056b6ed6b6d66b6be6b6a76b6906b6796b6616b,
        0x64a6b6336b61d6b6066b5ef6b5d86b5c16b5ab6b5946b57e6b5686b5516b53b6,
        0xb5256b50f6b4f86b4e26b4cc6b4b76b4a16b48b6b4756b4606b44a6b4346b41f,
        0x6b40a6b3f46b3df6b3ca6b3b56b3a06b38b6b3766b3616b34c6b3376b3226b30,
        0xe6b2f96b2e46b2d06b2bc6b2a76b2936b27f6b26a6b2566b2426b22e6b21a6b2,
        0x066b1f36b1df6b1cb6b1b76b1a46b1906b17d6b1696b1566b1436b1306b11c6b,
        0x1096b0f66b0e36b0d06b0bd6b0aa6b0986b0856b0726b0606b04d6b03b6b0286,
        0xb0166b0046aff16afdf6afcd6afbb6afa96af976af856af736af616af506af3e,
        0x6af2c6af1b6af096aef86aee66aed56aec46aeb26aea16ae906ae7f6ae6e6ae5,
        0xd6ae4c6ae3b6ae2b6ae1a6ae096adf96ade86add86adc76adb76ada66ad966ad,
        0x866ad766ad666ad556ad456ad356ad266ad166ad066acf66ace76acd76acc76a,
        0xcb86aca86ac996ac8a6ac7a6ac6b6ac5c6ac4d6ac3e6ac2f6ac206ac116ac026,
        0xabf36abe46abd66abc76abb86abaa6ab9b6ab8d6ab7e6ab706ab626ab546ab45,
        0x6ab376ab296ab1b6ab0d6aaff6aaf26aae46aad66aac86aabb6aaad6aaa06aa9,
        0x26aa856aa776aa6a6aa5d6aa506aa426aa356aa286aa1b6aa0e6aa016a9f56a9,
        0xe86a9db6a9ce6a9c26a9b56a9a96a99c6a9906a9836a9776a96b6a95f6a9536a,
        0x9466a93a6a92e6a9236a9176a90b6a8ff6a8f36a8e86a8dc6a8d06a8c56a8b96,
        0xa8ae6a8a36a8976a88c6a8816a8766a86b6a8606a8556a84a6a83f6a8346a829,
        0x6a81f6a8146a8096a7ff6a7f46a7ea6a7df6a7d56a7cb6a7c06a7b66a7ac6a7a,
        0x26a7986a78e6a7846a77a6a7706a7676a75d6a7536a74a6a7406a7366a72d6a7,
        0x246a71a6a7116a7086a6ff6a6f56a6ec6a6e36a6da6a6d16a6c86a6c06a6b76a,
        0x6ae6a6a66a69d6a6946a68c6a6836a67b6a6736a66a6a6626a65a6a6526a64a6,
        0xa6426a63a6a6326a62a6a6226a61a6a6136a60b6a6036a5fc6a5f46a5ed6a5e5,
        0x6a5de6a5d76a5d06a5c86a5c16a5ba6a5b36a5ac6a5a56a59f6a5986a5916a58,
        0xa6a5846a57d6a5776a5706a56a6a5636a55d6a5576a5516a54a6a5446a53e6a5,
        0x386a5326a52d6a5276a5216a51b6a5166a5106a50a6a5056a5006a4fa6a4f56a,
        0x4f06a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96a4b56,
        0xa4b06a4ac6a4a76a4a36a49f6a49a6a4966a4926a48e6a48a6a4866a4826a47e,
        0x6a47a6a4766a4736a46f6a46b6a4686a4646a4616a45e6a45a6a4576a4546a45,
        0x16a44e6a44b6a4486a4456a4426a43f6a43d6a43a6a4376a4356a4326a4306a4,
        0x2e6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4086a4076a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 179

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
        checkHeight grid (reachTick 137 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 179 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 179 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 179 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 179 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 179 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 179 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 179 :=
    (Slice.join 140735
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P179
