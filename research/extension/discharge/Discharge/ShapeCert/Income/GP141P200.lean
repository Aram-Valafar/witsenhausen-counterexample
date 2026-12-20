import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fef79fbe79f6b79efa79e6a79dbf79cf879c1a79b2579a1c79900797d,
        0x57969c7955779406792af7915078fed78e8478d1878bab78a3d788ce7875f785,
        0xf1784857831b781b37804e77eeb77d8c77c3177ad87798477832776e57759c77,
        0x45777316771d87709e76f6876e3676d0876bdd76ab7769947687476759766407,
        0x652c7641b7630d76202760fb75ff775ef675df875cfd75c0675b1175a1f75930,
        0x758437575a756737558e754ac753cd752f0752167513e7506874f9474ec374df,
        0x474d2774c5c74b9474acd74a087494674885747c6747097464e74594744dd744,
        0x2774373742c07420f74160740b27400673f5b73eb273e0b73d6573cc073c1d73,
        0xb7b73ada73a3b7399d7390173865737cb737337369b7360573570734db734497,
        0x33b77332673297732097317b730ef7306472fda72f5172ec972e4172dbb72d36,
        0x72cb272c2e72bac72b2a72aaa72a2a729ab7292d728b072833727b87273d726c,
        0x37264a725d27255b724e47246e723f972384723107229d7222b721b972149720,
        0xd87206971ffa71f8c71f1e71eb171e4571dd971d6e71d0471c9a71c3171bc971,
        0xb6171af971a9371a2d719c771962718fd7189971836717d3717717170f716ae7,
        0x164d715ed7158d7152e714cf7147171414713b67135a712fd712a271246711eb,
        0x7119171137710de710857102c70fd470f7c70f2570ece70e7770e2170dcc70d7,
        0x770d2270ccd70c7970c2670bd370b8070b2d70adb70a8a70a38709e770997709,
        0x47708f7708a7708587080a707bb7076d70720706d27068570639705ec705a070,
        0x55570509704be7047470429703df703957034c70303702ba7027270229701e17,
        0x019a701537010c700c57007f700386fff36ffad6ff686ff236fede6fe9a6fe55,
        0x6fe126fdce6fd8b6fd476fd056fcc26fc806fc3e6fbfc6fbba6fb796fb386faf,
        0x76fab76fa776fa376f9f76f9b76f9786f9396f8fa6f8bc6f87d6f83f6f8016f7,
        0xc46f7866f7496f70c6f6cf6f6936f6566f61a6f5de6f5a36f5676f52c6f4f16f,
        0x4b66f47c6f4426f4076f3cd6f3946f35a6f3216f2e86f2af6f2766f23d6f2056,
        0xf1cd6f1956f15d6f1266f0ee6f0b76f0806f0496f0136efdc6efa66ef706ef3a,
        0x6ef056eecf6ee9a6ee656ee306edfb6edc66ed926ed5e6ed2a6ecf66ecc26ec8,
        0xe6ec5b6ec286ebf56ebc26eb8f6eb5d6eb2a6eaf86eac66ea946ea626ea316e9,
        0xff6e9ce6e99d6e96c6e93b6e90b6e8da6e8aa6e87a6e84a6e81a6e7ea6e7ba6e,
        0x78b6e75c6e72d6e6fe6e6cf6e6a06e6726e6436e6156e5e76e5b96e58b6e55e6,
        0xe5306e5036e4d56e4a86e47b6e44f6e4226e3f56e3c96e39d6e3706e3446e319,
        0x6e2ed6e2c16e2966e26a6e23f6e2146e1e96e1be6e1946e1696e13f6e1146e0e,
        0xa6e0c06e0966e06c6e0426e0196dfef6dfc66df9d6df746df4b6df226def96de,
        0xd16dea86de806de586de306de076dde06ddb86dd906dd696dd416dd1a6dcf36d,
        0xccc6dca56dc7e6dc576dc306dc0a6dbe36dbbd6db976db716db4b6db256daff6,
        0xdad96dab46da8e6da696da446da1f6d9fa6d9d56d9b06d98b6d9676d9426d91e,
        0x6d8fa6d8d56d8b16d88d6d8696d8466d8226d7fe6d7db6d7b86d7946d7716d74,
        0xe6d72b6d7086d6e56d6c36d6a06d67d6d65b6d6396d6176d5f46d5d26d5b06d5,
        0x8f6d56d6d54b6d52a6d5086d4e76d4c66d4a46d4836d4626d4416d4216d4006d,
        0x3df6d3bf6d39e6d37e6d35e6d33d6d31d6d2fd6d2dd6d2be6d29e6d27e6d25f6,
        0xd23f6d2206d2006d1e16d1c26d1a36d1846d1656d1466d1286d1096d0ea6d0cc,
        0x6d0ae6d08f6d0716d0536d0356d0176cff96cfdb6cfbd6cfa06cf826cf656cf4,
        0x76cf2a6cf0d6cef06ced36ceb66ce996ce7c6ce5f6ce426ce266ce096cded6cd,
        0xd06cdb46cd986cd7c6cd606cd446cd286cd0c6ccf06ccd56ccb96cc9d6cc826c,
        0xc676cc4b6cc306cc156cbfa6cbdf6cbc46cba96cb8e6cb746cb596cb3e6cb246,
        0xcb0a6caef6cad56cabb6caa16ca876ca6d6ca536ca396ca1f6ca056c9ec6c9d2,
        0x6c9b96c99f6c9866c96d6c9536c93a6c9216c9086c8ef6c8d66c8be6c8a56c88,
        0xc6c8746c85b6c8436c82a6c8126c7fa6c7e26c7ca6c7b26c79a6c7826c76a6c7,
        0x526c73a6c7236c70b6c6f46c6dc6c6c56c6ae6c6966c67f6c6686c6516c63a6c,
        0x6236c60c6c5f66c5df6c5c86c5b26c59b6c5856c56e6c5586c5426c52b6c5156,
        0xc4ff6c4e96c4d36c4bd6c4a86c4926c47c6c4666c4516c43b6c4266c4116c3fb,
        0x6c3e66c3d16c3bc6c3a76c3926c37d6c3686c3536c33e6c3296c3156c3006c2e,
        0xc6c2d76c2c36c2af6c29a6c2866c2726c25e6c24a6c2366c2226c20e6c1fa6c1,
        0xe66c1d36c1bf6c1ac6c1986c1856c1716c15e6c14b6c1376c1246c1116c0fe6c,
        0x0eb6c0d86c0c56c0b36c0a06c08d6c07b6c0686c0566c0436c0316c01e6c00c6,
        0xbffa6bfe86bfd66bfc46bfb26bfa06bf8e6bf7c6bf6a6bf586bf476bf356bf24,
        0x6bf126bf016beef6bede6becd6bebc6beab6be996be886be776be676be566be4,
        0x56be346be236be136be026bdf26bde16bdd16bdc06bdb06bda06bd906bd806bd,
        0x6f6bd5f6bd4f6bd406bd306bd206bd106bd006bcf16bce16bcd26bcc26bcb36b,
        0xca36bc946bc856bc766bc666bc576bc486bc396bc2a6bc1b6bc0d6bbfe6bbef6,
        0xbbe06bbd26bbc36bbb56bba66bb986bb896bb7b6bb6d6bb5f6bb516bb436bb35,
        0x6bb276bb196bb0b6bafd6baef6bae16bad46bac66bab96baab6ba9e6ba906ba8,
        0x36ba766ba686ba5b6ba4e6ba416ba346ba276ba1a6ba0d6ba006b9f46b9e76b9,
        0xda6b9ce6b9c16b9b56b9a86b99c6b9906b9836b9776b96b6b95f6b9536b9476b,
        0x93b6b92f6b9236b9176b90b6b9006b8f46b8e86b8dd6b8d16b8c66b8ba6b8af6,
        0xb8a46b8996b88d6b8826b8776b86c6b8616b8566b84b6b8416b8366b82b6b820,
        0x6b8166b80b6b8016b7f66b7ec6b7e16b7d76b7cd6b7c36b7b96b7ae6b7a46b79,
        0xa6b7916b7876b77d6b7736b7696b7606b7566b74c6b7436b7396b7306b7276b7,
        0x1d6b7146b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c36b6ba6b6b26b,
        0x6a96b6a16b6986b6906b6876b67f6b6766b66e6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6266b61e6b6176b60f6b6086b6006b5f96b5f16b5ea6b5e2,
        0x6b5db6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5966b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b5096b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4df6b4da6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff879fd679f9479f3279eb179e1479d5b79c8879b9f79a9f7998c798697973,
        0x7795f8794ad79359791fe7909c78f3678dcc78c5f78af27898378814786a6785,
        0x39783ce78265780ff77f9b77e3a77cdd77b8377a2c778da7778a7763f774f877,
        0x3b577275771397700176ece76d9e76c7176b4976a2476903767e5766cc765b57,
        0x64a276393762877617e7607875f7675e7675d7a75c8175b8b75a97759a7758b9,
        0x757ce756e6756007551d7543c7535e75282751a9750d274ffe74f2b74e5b74d8,
        0xd74cc174bf874b3074a6a749a7748e57482574767746ab745f17453874481743,
        0xcc7431974267741b7741097405c73fb073f0673e5e73db773d1273c6e73bcb73,
        0xb2a73a8a739ec7394e738b3738187377f736e67364f735ba7352573492734007,
        0x336e732de73250731c273135730a97301f72f9572f0c72e8572dfe72d7872cf3,
        0x72c7072bed72b6b72aea72a6a729ea7296c728ee72871727f67277a727007268,
        0x77260e725967251f724a972433723be7234a722d772264721f27218172110720,
        0xa07203171fc371f5571ee871e7b71e0f71da471d3971ccf71c6671bfd71b9571,
        0xb2d71ac671a60719fa7199471930718cb7186871805717a271740716de7167e7,
        0x161d715bd7155e714ff714a071442713e5713887132b712cf7127471219711be,
        0x711647110a710b1710587100070fa870f5070ef970ea370e4c70df770da170d4,
        0xc70cf870ca370c5070bfc70ba970b5770b0470ab270a6170a10709bf7096f709,
        0x1f708cf7088070831707e27079470746706f9706ac7065f70612705c67057a70,
        0x52f704e4704997044e70404703ba7037170327702de702967024d70205701be7,
        0x01767012f700e8700a27005b700156ffd06ff8a6ff456ff006febc6fe776fe33,
        0x6fdf06fdac6fd696fd266fce36fca16fc5f6fc1d6fbdb6fb9a6fb596fb186fad,
        0x76fa976fa576fa176f9d76f9986f9586f91a6f8db6f89c6f85e6f8206f7e26f7,
        0xa56f7686f72a6f6ee6f6b16f6756f6386f5fc6f5c16f5856f54a6f50f6f4d46f,
        0x4996f45f6f4246f3ea6f3b06f3776f33d6f3046f2cb6f2926f25a6f2216f1e96,
        0xf1b16f1796f1426f10a6f0d36f09c6f0656f02e6eff86efc16ef8b6ef556ef1f,
        0x6eeea6eeb46ee7f6ee4a6ee156ede16edac6ed786ed446ed106ecdc6eca86ec7,
        0x56ec416ec0e6ebdb6eba86eb766eb436eb116eadf6eaad6ea7b6ea496ea186e9,
        0xe76e9b56e9846e9546e9236e8f26e8c26e8926e8626e8326e8026e7d26e7a36e,
        0x7736e7446e7156e6e66e6b86e6896e65a6e62c6e5fe6e5d06e5a26e5746e5476,
        0xe5196e4ec6e4bf6e4926e4656e4386e40c6e3df6e3b36e3866e35a6e32e6e303,
        0x6e2d76e2ab6e2806e2556e22a6e1ff6e1d46e1a96e17e6e1546e1296e0ff6e0d,
        0x56e0ab6e0816e0576e02e6e0046dfdb6dfb26df886df5f6df366df0e6dee56de,
        0xbc6de946de6c6de446de1b6ddf46ddcc6dda46dd7c6dd556dd2d6dd066dcdf6d,
        0xcb86dc916dc6a6dc446dc1d6dbf76dbd06dbaa6db846db5e6db386db126daec6,
        0xdac76daa16da7c6da576da316da0c6d9e76d9c26d99e6d9796d9546d9306d90c,
        0x6d8e76d8c36d89f6d87b6d8586d8346d8106d7ed6d7c96d7a66d7836d75f6d73,
        0xc6d71a6d6f76d6d46d6b16d68f6d66c6d64a6d6286d6056d5e36d5c16d5a06d5,
        0x7e6d55c6d53a6d5196d4f86d4d66d4b56d4946d4736d4526d4316d4106d3f06d,
        0x3cf6d3ae6d38e6d36e6d34e6d32d6d30d6d2ed6d2cd6d2ae6d28e6d26e6d24f6,
        0xd22f6d2106d1f16d1d26d1b26d1936d1756d1566d1376d1186d0fa6d0db6d0bd,
        0x6d09e6d0806d0626d0446d0266d0086cfea6cfcc6cfaf6cf916cf746cf566cf3,
        0x96cf1b6cefe6cee16cec46cea76ce8a6ce6d6ce516ce346ce186cdfb6cddf6cd,
        0xc26cda66cd8a6cd6e6cd526cd366cd1a6ccfe6cce26ccc76ccab6cc906cc746c,
        0xc596cc3e6cc236cc076cbec6cbd16cbb76cb9c6cb816cb666cb4c6cb316cb176,
        0xcafc6cae26cac86caae6ca946ca7a6ca606ca466ca2c6ca126c9f96c9df6c9c5,
        0x6c9ac6c9936c9796c9606c9476c92e6c9156c8fc6c8e36c8ca6c8b16c8996c88,
        0x06c8686c84f6c8376c81e6c8066c7ee6c7d66c7be6c7a66c78e6c7766c75e6c7,
        0x466c72f6c7176c6ff6c6e86c6d16c6b96c6a26c68b6c6746c65d6c6466c62f6c,
        0x6186c6016c5ea6c5d46c5bd6c5a66c5906c5796c5636c54d6c5376c5206c50a6,
        0xc4f46c4de6c4c86c4b26c49d6c4876c4716c45c6c4466c4316c41b6c4066c3f1,
        0x6c3db6c3c66c3b16c39c6c3876c3726c35d6c3496c3346c31f6c30b6c2f66c2e,
        0x16c2cd6c2b96c2a46c2906c27c6c2686c2546c2406c22c6c2186c2046c1f06c1,
        0xdd6c1c96c1b56c1a26c18e6c17b6c1686c1546c1416c12e6c11b6c1086c0f56c,
        0x0e26c0cf6c0bc6c0a96c0976c0846c0716c05f6c04c6c03a6c0286c0156c0036,
        0xbff16bfdf6bfcd6bfbb6bfa96bf976bf856bf736bf616bf506bf3e6bf2c6bf1b,
        0x6bf0a6bef86bee76bed66bec46beb36bea26be916be806be6f6be5e6be4d6be3,
        0xd6be2c6be1b6be0b6bdfa6bde96bdd96bdc96bdb86bda86bd986bd886bd776bd,
        0x676bd576bd476bd386bd286bd186bd086bcf96bce96bcd96bcca6bcba6bcab6b,
        0xc9c6bc8c6bc7d6bc6e6bc5f6bc506bc416bc326bc236bc146bc056bbf66bbe86,
        0xbbd96bbca6bbbc6bbad6bb9f6bb916bb826bb746bb666bb586bb4a6bb3c6bb2e,
        0x6bb206bb126bb046baf66bae86badb6bacd6babf6bab26baa46ba976ba8a6ba7,
        0xc6ba6f6ba626ba556ba486ba3b6ba2e6ba216ba146ba076b9fa6b9ed6b9e16b9,
        0xd46b9c76b9bb6b9ae6b9a26b9966b9896b97d6b9716b9656b9596b94d6b9416b,
        0x9356b9296b91d6b9116b9056b8fa6b8ee6b8e36b8d76b8cc6b8c06b8b56b8a96,
        0xb89e6b8936b8886b87d6b8726b8676b85c6b8516b8466b83b6b8306b8266b81b,
        0x6b8106b8066b7fb6b7f16b7e76b7dc6b7d26b7c86b7be6b7b46b7a96b79f6b79,
        0x66b78c6b7826b7786b76e6b7646b75b6b7516b7486b73e6b7356b72b6b7226b7,
        0x196b7106b7066b6fd6b6f46b6eb6b6e26b6d96b6d06b6c86b6bf6b6b66b6ad6b,
        0x6a56b69c6b6946b68b6b6836b67b6b6726b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6226b61b6b6136b60b6b6046b5fc6b5f56b5ed6b5e66b5df,
        0x6b5d86b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b5a06b5996b5926b58c6b58,
        0x56b57e6b5786b5716b56b6b5656b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 200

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
        checkHeight grid (reachTick 141 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 200 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 200 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 200 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 200 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 200 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 200 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P200
