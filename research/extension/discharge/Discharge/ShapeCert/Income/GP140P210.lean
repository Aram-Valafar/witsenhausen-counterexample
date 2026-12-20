import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7be7c6fc7c5c37c4217c2277bfed7bd747badb7b8257b55f7b2917afc,
        0x77acff7aa3f7a7887a4e17a24779fbe79d4279ad5798797962d793ef791be78f,
        0x9d78d8a78b83789897879b785b8783e2782177805677ea077cf277b4e779b377,
        0x82177697775157739b77228770bd76f5876dfa76ca276b5076a05768bf7677f7,
        0x66447650e763de762b27618c7606a75f4c75e3275d1d75c0c75aff759f6758f0,
        0x757ef756f0755f5754fe7540a753197522b751407505874f7374e9174db174cd,
        0x474bfa74b2374a4d7497b748aa747dc747117464774580744bb743f774336742,
        0x77741ba740ff7404673f8e73ed973e2573d7373cc273c1473b6773abb73a1173,
        0x969738c27381d73779736d67363673596734f87345b733bf733257328c731f57,
        0x315e730c97303572fa272f1172e8072df172d6272cd572c4972bbe72b3472aab,
        0x72a237299d72917728927280e7278b72708726877260772588725097248b7240,
        0xf72393723187229d72224721ab72133720bc7204671fd071f5c71ee871e7471e,
        0x0271d9071d1f71cae71c3f71bcf71b6171af371a8671a1a719ae71943718d871,
        0x86f718057179d71735716cd71666716007159a71535714d17146d71409713a67,
        0x1344712e27128171220711c07116071101710a27104470fe670f8970f2c70ed0,
        0x70e7470e1970dbe70d6470d0a70cb070c5770bff70ba670b4f70af770aa170a4,
        0xa709f47099f70949708f5708a07084c707f9707a57075370700706ae7065d706,
        0x0b705ba7056a7051a704ca7047b7042c703dd7038f70341702f3702a67025970,
        0x20c701c07017470128700dd70092700476fffd6ffb36ff696ff206fed76fe8e6,
        0xfe466fdfd6fdb66fd6e6fd276fce06fc996fc536fc0d6fbc76fb826fb3c6faf7,
        0x6fab36fa6e6fa2a6f9e66f9a36f95f6f91c6f8da6f8976f8556f8136f7d16f79,
        0x06f74f6f70e6f6cd6f68c6f64c6f60c6f5cc6f58d6f54e6f50f6f4d06f4916f4,
        0x536f4156f3d76f39a6f35c6f31f6f2e26f2a56f2696f22d6f1f16f1b56f1796f,
        0x13e6f1036f0c86f08d6f0526f0186efde6efa46ef6a6ef316eef86eebf6ee866,
        0xee4d6ee156eddc6eda46ed6c6ed356ecfd6ecc66ec8f6ec586ec216ebea6ebb4,
        0x6eb7e6eb486eb126eadc6eaa76ea726ea3c6ea076e9d36e99e6e96a6e9366e90,
        0x26e8ce6e89a6e8666e8336e8006e7cd6e79a6e7676e7356e7026e6d06e69e6e6,
        0x6c6e63b6e6096e5d86e5a66e5756e5446e5146e4e36e4b36e4826e4526e4226e,
        0x3f26e3c36e3936e3646e3356e3066e2d76e2a86e2796e24b6e21c6e1ee6e1c06,
        0xe1926e1646e1376e1096e0dc6e0af6e0826e0556e0286dffb6dfcf6dfa26df76,
        0x6df4a6df1e6def26dec66de9b6de6f6de446de196ddee6ddc36dd986dd6d6dd4,
        0x36dd186dcee6dcc46dc9a6dc706dc466dc1c6dbf36dbc96dba06db776db4e6db,
        0x256dafc6dad36daab6da826da5a6da326da0a6d9e26d9ba6d9926d96a6d9436d,
        0x91b6d8f46d8cd6d8a66d87f6d8586d8316d80b6d7e46d7be6d7976d7716d74b6,
        0xd7256d6ff6d6da6d6b46d68e6d6696d6446d61e6d5f96d5d46d5af6d58b6d566,
        0x6d5416d51d6d4f96d4d46d4b06d48c6d4686d4446d4206d3fd6d3d96d3b66d39,
        0x26d36f6d34c6d3296d3066d2e36d2c06d29e6d27b6d2586d2366d2146d1f26d1,
        0xcf6d1ad6d18c6d16a6d1486d1266d1056d0e36d0c26d0a16d0806d05f6d03e6d,
        0x01d6cffc6cfdb6cfba6cf9a6cf7a6cf596cf396cf196cef96ced96ceb96ce996,
        0xce796ce5a6ce3a6ce1b6cdfb6cddc6cdbd6cd9d6cd7e6cd5f6cd416cd226cd03,
        0x6cce56ccc66cca86cc896cc6b6cc4d6cc2f6cc116cbf36cbd56cbb76cb996cb7,
        0xc6cb5e6cb416cb236cb066cae96cacc6caae6ca916ca756ca586ca3b6ca1e6ca,
        0x026c9e56c9c96c9ac6c9906c9746c9586c93c6c9206c9046c8e86c8cc6c8b16c,
        0x8956c87a6c85e6c8436c8286c80c6c7f16c7d66c7bb6c7a06c7856c76b6c7506,
        0xc7356c71b6c7006c6e66c6cc6c6b16c6976c67d6c6636c6496c62f6c6156c5fc,
        0x6c5e26c5c86c5af6c5956c57c6c5636c5496c5306c5176c4fe6c4e56c4cc6c4b,
        0x36c49b6c4826c4696c4516c4386c4206c4076c3ef6c3d76c3bf6c3a76c38f6c3,
        0x776c35f6c3476c32f6c3186c3006c2e86c2d16c2ba6c2a26c28b6c2746c25d6c,
        0x2466c22f6c2186c2016c1ea6c1d36c1bc6c1a66c18f6c1796c1626c14c6c1366,
        0xc11f6c1096c0f36c0dd6c0c76c0b16c09b6c0866c0706c05a6c0456c02f6c019,
        0x6c0046bfef6bfd96bfc46bfaf6bf9a6bf856bf706bf5b6bf466bf316bf1d6bf0,
        0x86bef36bedf6beca6beb66bea16be8d6be796be656be516be3d6be296be156be,
        0x016bded6bdd96bdc56bdb26bd9e6bd8b6bd776bd646bd506bd3d6bd2a6bd176b,
        0xd046bcf16bcde6bccb6bcb86bca56bc926bc7f6bc6d6bc5a6bc486bc356bc236,
        0xbc106bbfe6bbec6bbda6bbc86bbb66bba46bb926bb806bb6e6bb5c6bb4a6bb39,
        0x6bb276bb166bb046baf36bae16bad06babf6baad6ba9c6ba8b6ba7a6ba696ba5,
        0x86ba476ba376ba266ba156ba046b9f46b9e36b9d36b9c26b9b26b9a26b9916b9,
        0x816b9716b9616b9516b9416b9316b9216b9116b9026b8f26b8e26b8d36b8c36b,
        0x8b46b8a46b8956b8856b8766b8676b8586b8496b83a6b82b6b81c6b80d6b7fe6,
        0xb7ef6b7e06b7d26b7c36b7b56b7a66b7986b7896b77b6b76d6b75e6b7506b742,
        0x6b7346b7266b7186b70a6b6fc6b6ee6b6e16b6d36b6c56b6b86b6aa6b69d6b68,
        0xf6b6826b6746b6676b65a6b64d6b6406b6336b6266b6196b60c6b5ff6b5f26b5,
        0xe56b5d96b5cc6b5bf6b5b36b5a66b59a6b58e6b5816b5756b5696b55d6b5516b,
        0x5446b5386b52d6b5216b5156b5096b4fd6b4f26b4e66b4da6b4cf6b4c36b4b86,
        0xb4ad6b4a16b4966b48b6b4806b4746b4696b45e6b4536b4496b43e6b4336b428,
        0x6b41d6b4136b4086b3fe6b3f36b3e96b3de6b3d46b3ca6b3c06b3b56b3ab6b3a,
        0x16b3976b38d6b3836b37a6b3706b3666b35c6b3536b3496b3406b3366b32d6b3,
        0x236b31a6b3116b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2c06b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2736b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16b6b1646b15e6b1586b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1176b1116b10b6b1066b1016b0fb6b0f66b,
        0x0f16b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06d6b0696b0666b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7df7c75d7c65e7c4f07c3207c1057beaa7bc207b9787b6bb7b3f07b1247ae5,
        0xb7ab977a8dc7a62e7a38d7a0fc79e7a79c06799a27974e79509792d2790a978e,
        0x8f78c8278a827888e786a6784ca782fa7813377f7877dc677c1d77a7e778e877,
        0x75a775d477456772df771707700876ea776d4c76bf776aa9769607681d766e07,
        0x65a876475763477621e760f975fd975ebe75da775c9475b8575a7a759727586f,
        0x7576f75672755797548375390752a1751b5750cb74fe574f0174e2074d4274c6,
        0x774b8e74ab7749e3749127484374776746ab745e37451d7445974396742d6742,
        0x187415c740a273fea73f3373e7e73dcb73d1a73c6b73bbd73b1073a66739bd73,
        0x9157386f737ca7372773686735e573547734a97340d73372732d873240731a97,
        0x31137307f72feb72f5972ec872e3872da972d1c72c8f72c0372b7972af072a67,
        0x729e072959728d47284f727cc72749726c872647725c772548724ca7244d723d,
        0x072355722da72260721e77216f720f8720817200b71f9671f2171eae71e3b71d,
        0xc971d5771ce671c7671c0771b9871b2a71abd71a50719e4719787190e718a371,
        0x83a717d171769717017169a71633715cd71568715037149f7143b713d8713757,
        0x1313712b171250711f07119071130710d1710737101570fb870f5b70efe70ea2,
        0x70e4670deb70d9170d3770cdd70c8470c2b70bd270b7a70b2370acc70a7570a1,
        0xf709c9709747091f708ca7087670822707cf7077c70729706d77068570634705,
        0xe37059270542704f2704a27045370404703b6703677031a702cc7027f7023270,
        0x1e67019a7014e70102700b77006d700226ffd86ff8e6ff456fefb6feb26fe6a6,
        0xfe216fdda6fd926fd4a6fd036fcbd6fc766fc306fbea6fba46fb5f6fb1a6fad5,
        0x6fa906fa4c6fa086f9c56f9816f93e6f8fb6f8b86f8766f8346f7f26f7b06f76,
        0xf6f72e6f6ed6f6ad6f66c6f62c6f5ec6f5ad6f56d6f52e6f4ef6f4b16f4726f4,
        0x346f3f66f3b86f37b6f33e6f3016f2c46f2876f24b6f20f6f1d36f1976f15c6f,
        0x1206f0e56f0aa6f0706f0356effb6efc16ef876ef4e6ef146eedb6eea26ee696,
        0xee316edf86edc06ed886ed506ed196ece16ecaa6ec736ec3c6ec066ebcf6eb99,
        0x6eb636eb2d6eaf76eac16ea8c6ea576ea226e9ed6e9b86e9846e9506e91c6e8e,
        0x86e8b46e8806e84d6e8196e7e66e7b36e7816e74e6e71c6e6e96e6b76e6856e6,
        0x536e6226e5f06e5bf6e58e6e55d6e52c6e4fb6e4cb6e49b6e46a6e43a6e40a6e,
        0x3db6e3ab6e37c6e34c6e31d6e2ee6e2bf6e2906e2626e2336e2056e1d76e1a96,
        0xe17b6e14e6e1206e0f36e0c56e0986e06b6e03e6e0116dfe56dfb86df8c6df60,
        0x6df346df086dedc6deb06de856de5a6de2e6de036ddd86ddad6dd836dd586dd2,
        0xd6dd036dcd96dcaf6dc856dc5b6dc316dc086dbde6dbb56db8b6db626db396db,
        0x106dae86dabf6da966da6e6da466da1e6d9f66d9ce6d9a66d97e6d9576d92f6d,
        0x9086d8e06d8b96d8926d86b6d8456d81e6d7f76d7d16d7ab6d7846d75e6d7386,
        0xd7126d6ec6d6c76d6a16d67c6d6566d6316d60c6d5e76d5c26d59d6d5786d554,
        0x6d52f6d50b6d4e66d4c26d49e6d47a6d4566d4326d40f6d3eb6d3c76d3a46d38,
        0x16d35d6d33a6d3176d2f46d2d26d2af6d28c6d26a6d2476d2256d2036d1e06d1,
        0xbe6d19c6d17b6d1596d1376d1166d0f46d0d36d0b16d0906d06f6d04e6d02d6d,
        0x00c6cfeb6cfcb6cfaa6cf8a6cf696cf496cf296cf096cee96cec96cea96ce896,
        0xce696ce4a6ce2a6ce0b6cdeb6cdcc6cdad6cd8e6cd6f6cd506cd316cd126ccf4,
        0x6ccd56ccb76cc986cc7a6cc5c6cc3e6cc206cc026cbe46cbc66cba86cb8a6cb6,
        0xd6cb4f6cb326cb156caf76cada6cabd6caa06ca836ca666ca496ca2d6ca106c9,
        0xf36c9d76c9bb6c99e6c9826c9666c94a6c92e6c9126c8f66c8da6c8bf6c8a36c,
        0x8876c86c6c8516c8356c81a6c7ff6c7e46c7c96c7ae6c7936c7786c75d6c7436,
        0xc7286c70e6c6f36c6d96c6be6c6a46c68a6c6706c6566c63c6c6226c6096c5ef,
        0x6c5d56c5bc6c5a26c5896c56f6c5566c53d6c5246c50b6c4f26c4d96c4c06c4a,
        0x76c48e6c4766c45d6c4446c42c6c4146c3fb6c3e36c3cb6c3b36c39b6c3836c3,
        0x6b6c3536c33b6c3236c30c6c2f46c2dd6c2c56c2ae6c2976c27f6c2686c2516c,
        0x23a6c2236c20c6c1f56c1de6c1c86c1b16c19b6c1846c16e6c1576c1416c12b6,
        0xc1146c0fe6c0e86c0d26c0bc6c0a66c0906c07b6c0656c04f6c03a6c0246c00f,
        0x6bff96bfe46bfcf6bfba6bfa46bf8f6bf7a6bf656bf516bf3c6bf276bf126bef,
        0xe6bee96bed46bec06beac6be976be836be6f6be5b6be476be336be1f6be0b6bd,
        0xf76bde36bdcf6bdbc6bda86bd946bd816bd6d6bd5a6bd476bd336bd206bd0d6b,
        0xcfa6bce76bcd46bcc16bcae6bc9c6bc896bc766bc646bc516bc3e6bc2c6bc1a6,
        0xbc076bbf56bbe36bbd16bbbf6bbad6bb9b6bb896bb776bb656bb536bb426bb30,
        0x6bb1e6bb0d6bafb6baea6bad96bac76bab66baa56ba946ba836ba726ba616ba5,
        0x06ba3f6ba2e6ba1d6ba0d6b9fc6b9ec6b9db6b9cb6b9ba6b9aa6b99a6b9896b9,
        0x796b9696b9596b9496b9396b9296b9196b9096b8fa6b8ea6b8da6b8cb6b8bb6b,
        0x8ac6b89c6b88d6b87e6b86f6b85f6b8506b8416b8326b8236b8146b8056b7f76,
        0xb7e86b7d96b7ca6b7bc6b7ad6b79f6b7906b7826b7746b7656b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e76b6da6b6cc6b6be6b6b16b6a36b6966b68,
        0x86b67b6b66e6b6616b6536b6466b6396b62c6b61f6b6126b6056b5f86b5ec6b5,
        0xdf6b5d26b5c66b5b96b5ad6b5a06b5946b5876b57b6b56f6b5636b5576b54a6b,
        0x53e6b5326b5276b51b6b50f6b5036b4f76b4ec6b4e06b4d56b4c96b4be6b4b26,
        0xb4a76b49c6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42d6b423,
        0x6b4186b40d6b4036b3f86b3ee6b3e46b3d96b3cf6b3c56b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3756b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1f6b3156b30c6b3036b2fa6b2f16b2e86b2df6b2d66b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2996b2906b2886b27f6b2776b26f6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21f6b2176b20f6b2086b2006b1f96b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cd6b1c66b1be6b1b76b1b06b1aa6b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1556b14e6b1486b1426b13c6b1,
        0x366b1306b12b6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f96b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0ab6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 210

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
        checkHeight grid (reachTick 140 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 210 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 210 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 210 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P210
