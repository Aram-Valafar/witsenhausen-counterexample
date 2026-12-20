import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf179bc579b7d79b1879a9879a017994f79889797ad796bf795be794b,
        0x0793947926b7913778ffb78eb878d6f78c2078acd7897878822786c97856f784,
        0x16782be781667801077ebb77d6977c1977acc779817783a776f5775b47747677,
        0x33b77204770d076fa076e7276d4976c2376b00769e0768c5767ac76697765847,
        0x64757636a762617615c7605975f5a75e5d75d6475c6d75b7a75a897599a758af,
        0x757c6756df755fb7551a7543b7535e75284751ac750d77500374f3274e6374d9,
        0x674ccb74c0374b3c74a77749b4748f47483574777746bc746027454a74494743,
        0xe07432d7427c741cc7411e7407273fc773f1d73e7573dcf73d2a73c8673be473,
        0xb4373aa373a0573968738cd7383273799737017366a735d573541734ad7341b7,
        0x338a732fa7326c731de73151730c67303b72fb272f2972ea272e1b72d9572d11,
        0x72c8d72c0a72b8872b0772a8772a08729897290c7288f72813727987271e726a,
        0x47262c725b47253d724c672451723dc72368722f472282722107219e7212e720,
        0xbe7204f71fe071f7271f0571e9871e2d71dc171d5671cec71c8371c1a71bb271,
        0xb4a71ae371a7d71a17719b17194d718e87188571821717bf7175d716fb7169a7,
        0x163a715da7157a7151b714bd7145f71401713a471348712ec7129071235711da,
        0x7118071126710cd710747101c70fc470f6c70f1570ebe70e6870e1270dbc70d6,
        0x770d1370cbe70c6b70c1770bc470b7170b1f70acd70a7c70a2b709da70989709,
        0x39708ea7089a7084b707fd707ae7076070713706c6706797062c705e07059470,
        0x548704fd704b2704687041e703d47038a70341702f8702af702667021e701d77,
        0x018f7014870101700ba700747002e6ffe86ffa36ff5e6ff196fed46fe906fe4c,
        0x6fe086fdc46fd816fd3e6fcfb6fcb96fc776fc356fbf36fbb16fb706fb2f6fae,
        0xf6faae6fa6e6fa2e6f9ee6f9af6f9706f9316f8f26f8b36f8756f8376f7f96f7,
        0xbc6f77e6f7416f7046f6c76f68b6f64f6f6136f5d76f59b6f5606f5256f4ea6f,
        0x4af6f4756f43a6f4006f3c66f38d6f3536f31a6f2e16f2a86f26f6f2376f1fe6,
        0xf1c66f18e6f1576f11f6f0e86f0b16f07a6f0436f00d6efd66efa06ef6a6ef34,
        0x6eeff6eec96ee946ee5f6ee2a6edf56edc06ed8c6ed586ed246ecf06ecbc6ec8,
        0x96ec556ec226ebef6ebbc6eb8a6eb576eb256eaf36eac16ea8f6ea5d6ea2b6e9,
        0xfa6e9c96e9986e9676e9366e9056e8d56e8a56e8756e8456e8156e7e56e7b66e,
        0x7866e7576e7286e6f96e6ca6e69c6e66d6e63f6e6116e5e26e5b56e5876e5596,
        0xe52c6e4fe6e4d16e4a46e4776e44a6e41e6e3f16e3c56e3986e36c6e3406e314,
        0x6e2e96e2bd6e2926e2666e23b6e2106e1e56e1ba6e1906e1656e13b6e1106e0e,
        0x66e0bc6e0926e0686e03f6e0156dfec6dfc36df996df706df476df1f6def66de,
        0xcd6dea56de7c6de546de2c6de046dddc6ddb46dd8d6dd656dd3e6dd176dcef6d,
        0xcc86dca16dc7a6dc546dc2d6dc076dbe06dbba6db946db6e6db486db226dafc6,
        0xdad66dab16da8c6da666da416da1c6d9f76d9d26d9ad6d9886d9646d93f6d91b,
        0x6d8f76d8d36d8af6d88b6d8676d8436d81f6d7fc6d7d86d7b56d7926d76e6d74,
        0xb6d7286d7066d6e36d6c06d69d6d67b6d6596d6366d6146d5f26d5d06d5ae6d5,
        0x8c6d56b6d5496d5276d5066d4e56d4c36d4a26d4816d4606d43f6d41e6d3fe6d,
        0x3dd6d3bc6d39c6d37c6d35b6d33b6d31b6d2fb6d2db6d2bb6d29c6d27c6d25c6,
        0xd23d6d21e6d1fe6d1df6d1c06d1a16d1826d1636d1446d1266d1076d0e86d0ca,
        0x6d0ac6d08d6d06f6d0516d0336d0156cff76cfd96cfbc6cf9e6cf806cf636cf4,
        0x66cf286cf0b6ceee6ced16ceb46ce976ce7a6ce5d6ce416ce246ce086cdeb6cd,
        0xcf6cdb26cd966cd7a6cd5e6cd426cd266cd0a6ccef6ccd36ccb76cc9c6cc806c,
        0xc656cc4a6cc2f6cc136cbf86cbdd6cbc26cba86cb8d6cb726cb586cb3d6cb226,
        0xcb086caee6cad36cab96ca9f6ca856ca6b6ca516ca376ca1e6ca046c9ea6c9d1,
        0x6c9b76c99e6c9856c96b6c9526c9396c9206c9076c8ee6c8d56c8bc6c8a46c88,
        0xb6c8736c85a6c8426c8296c8116c7f96c7e16c7c86c7b06c7986c7816c7696c7,
        0x516c7396c7226c70a6c6f36c6db6c6c46c6ad6c6956c67e6c6676c6506c6396c,
        0x6226c60b6c5f56c5de6c5c76c5b16c59a6c5846c56d6c5576c5416c52a6c5146,
        0xc4fe6c4e86c4d26c4bc6c4a76c4916c47b6c4666c4506c43a6c4256c4106c3fa,
        0x6c3e56c3d06c3bb6c3a66c3916c37c6c3676c3526c33d6c3296c3146c2ff6c2e,
        0xb6c2d66c2c26c2ae6c2996c2856c2716c25d6c2496c2356c2216c20d6c1f96c1,
        0xe66c1d26c1be6c1ab6c1976c1846c1716c15d6c14a6c1376c1246c1116c0fd6c,
        0x0eb6c0d86c0c56c0b26c09f6c08d6c07a6c0676c0556c0426c0306c01e6c00b6,
        0xbff96bfe76bfd56bfc36bfb16bf9f6bf8d6bf7b6bf6a6bf586bf466bf356bf23,
        0x6bf126bf006beef6bede6becc6bebb6beaa6be996be886be776be666be556be4,
        0x46be346be236be126be026bdf16bde16bdd06bdc06bdb06bd9f6bd8f6bd7f6bd,
        0x6f6bd5f6bd4f6bd3f6bd2f6bd1f6bd106bd006bcf06bce16bcd16bcc26bcb26b,
        0xca36bc946bc846bc756bc666bc576bc486bc396bc2a6bc1b6bc0c6bbfd6bbef6,
        0xbbe06bbd16bbc36bbb46bba66bb976bb896bb7b6bb6d6bb5e6bb506bb426bb34,
        0x6bb266bb186bb0a6bafd6baef6bae16bad36bac66bab86baab6ba9d6ba906ba8,
        0x36ba756ba686ba5b6ba4e6ba416ba346ba276ba1a6ba0d6ba006b9f36b9e76b9,
        0xda6b9cd6b9c16b9b46b9a86b99c6b98f6b9836b9776b96b6b95e6b9526b9466b,
        0x93a6b92e6b9236b9176b90b6b8ff6b8f46b8e86b8dd6b8d16b8c66b8ba6b8af6,
        0xb8a46b8986b88d6b8826b8776b86c6b8616b8566b84b6b8406b8366b82b6b820,
        0x6b8166b80b6b8006b7f66b7ec6b7e16b7d76b7cd6b7c36b7b86b7ae6b7a46b79,
        0xa6b7906b7866b77d6b7736b7696b75f6b7566b74c6b7436b7396b7306b7276b7,
        0x1d6b7146b70b6b7026b6f96b6ef6b6e66b6de6b6d56b6cc6b6c36b6ba6b6b26b,
        0x6a96b6a06b6986b68f6b6876b67f6b6766b66e6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6266b61e6b6176b60f6b6076b6006b5f86b5f16b5ea6b5e2,
        0x6b5db6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5956b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5256b5206b51a6b5146b50f6b5096b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4df6b4da6b4d56b4d16b4cc6b4c76b4c26b4be6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf979bdb79ba179b4a79ad879a4c799a8798eb7981a797357963d795367942,
        0x1792fe791cf7909778f5878e1278cc678b7578a21788cb787747861a784c1783,
        0x6878210780b977f6477e1077cbf77b7177a25778dc777967765377514773d777,
        0x29e771697703776f0876ddc76cb576b9076a6f7695176837767207660c764fc7,
        0x63ef762e5761de760da75fd975edb75de075ce875bf375b0075a117592475839,
        0x757527566d7558a754aa753cc752f175218751417506c74f9a74eca74dfc74d3,
        0x074c6774b9f74ad974a157495474894747d5747197465f745a6744ef7443a743,
        0x86742d47422474175740c77401c73f7273ec973e2273d7c73cd873c3573b9373,
        0xaf373a54739b67391a7387f737e57374d736b57361f7358a734f773464733d27,
        0x3342732b373225731977310b7308072ff672f6d72ee572e5e72dd872d5372cce,
        0x72c4b72bc972b4772ac772a47729c87294a728cd72851727d57275b726e17266,
        0x8725f072578725017248b72416723a27232e722bb72249721d772166720f6720,
        0x867201771fa971f3c71ecf71e6271df771d8c71d2171cb871c4e71be671b7e71,
        0xb1671ab071a4a719e47197f7191a718b671853717f07178e7172c716cb7166a7,
        0x160a715aa7154b714ec7148e71430713d3713767131a712be7126271207711ad,
        0x71153710f9710a07104870fef70f9870f4070ee970e9370e3d70de770d9270d3,
        0xd70ce970c9470c4170bee70b9b70b4870af670aa470a5370a02709b170961709,
        0x11708c27087370824707d5707877073a706ec7069f7065270606705ba7056e70,
        0x523704d87048d70443703f8703af703657031c702d37028b70242701fa701b37,
        0x016b70124700de70097700517000b6ffc56ff806ff3b6fef66feb26fe6e6fe2a,
        0x6fde66fda36fd5f6fd1d6fcda6fc986fc556fc146fbd26fb916fb506fb0f6fac,
        0xe6fa8e6fa4e6fa0e6f9ce6f98f6f9506f9116f8d26f8946f8566f8186f7da6f7,
        0x9d6f7606f7236f6e66f6a96f66d6f6316f5f56f5b96f57e6f5426f5076f4cc6f,
        0x4926f4576f41d6f3e36f3a96f3706f3366f2fd6f2c46f28b6f2536f21b6f1e26,
        0xf1aa6f1736f13b6f1046f0cc6f0956f05e6f0286eff16efbb6ef856ef4f6ef19,
        0x6eee46eeae6ee796ee446ee0f6eddb6eda66ed726ed3e6ed0a6ecd66eca26ec6,
        0xf6ec3c6ec096ebd66eba36eb706eb3e6eb0c6eada6eaa86ea766ea446ea136e9,
        0xe16e9b06e97f6e94e6e91e6e8ed6e8bd6e88d6e85d6e82d6e7fd6e7cd6e79e6e,
        0x76f6e73f6e7106e6e26e6b36e6846e6566e6286e5f96e5cb6e59e6e5706e5426,
        0xe5156e4e86e4bb6e48e6e4616e4346e4076e3db6e3af6e3826e3566e32a6e2ff,
        0x6e2d36e2a76e27c6e2516e2266e1fb6e1d06e1a56e17a6e1506e1266e0fb6e0d,
        0x16e0a76e07d6e0546e02a6e0016dfd76dfae6df856df5c6df336df0a6dee16de,
        0xb96de916de686de406de186ddf06ddc86dda16dd796dd526dd2a6dd036dcdc6d,
        0xcb56dc8e6dc676dc406dc1a6dbf36dbcd6dba76db816db5b6db356db0f6dae96,
        0xdac46da9e6da796da546da2e6da096d9e46d9c06d99b6d9766d9526d92d6d909,
        0x6d8e56d8c16d89d6d8796d8556d8316d80d6d7ea6d7c76d7a36d7806d75d6d73,
        0xa6d7176d6f46d6d16d6af6d68c6d66a6d6476d6256d6036d5e16d5bf6d59d6d5,
        0x7b6d55a6d5386d5176d4f56d4d46d4b36d4926d4716d4506d42f6d40e6d3ed6d,
        0x3cd6d3ac6d38c6d36c6d34b6d32b6d30b6d2eb6d2cb6d2ac6d28c6d26c6d24d6,
        0xd22d6d20e6d1ef6d1d06d1b06d1916d1736d1546d1356d1166d0f86d0d96d0bb,
        0x6d09c6d07e6d0606d0426d0246d0066cfe86cfca6cfad6cf8f6cf726cf546cf3,
        0x76cf1a6cefc6cedf6cec26cea56ce896ce6c6ce4f6ce326ce166cdf96cddd6cd,
        0xc16cda46cd886cd6c6cd506cd346cd186ccfd6cce16ccc56ccaa6cc8e6cc736c,
        0xc576cc3c6cc216cc066cbeb6cbd06cbb56cb9a6cb7f6cb656cb4a6cb306cb156,
        0xcafb6cae16cac66caac6ca926ca786ca5e6ca446ca2b6ca116c9f76c9de6c9c4,
        0x6c9ab6c9916c9786c95f6c9466c92c6c9136c8fb6c8e26c8c96c8b06c8976c87,
        0xf6c8666c84e6c8356c81d6c8056c7ed6c7d46c7bc6c7a46c78c6c7756c75d6c7,
        0x456c72d6c7166c6fe6c6e76c6cf6c6b86c6a16c68a6c6736c65b6c6446c62e6c,
        0x6176c6006c5e96c5d26c5bc6c5a56c58f6c5786c5626c54c6c5366c51f6c5096,
        0xc4f36c4dd6c4c76c4b26c49c6c4866c4706c45b6c4456c4306c41a6c4056c3f0,
        0x6c3db6c3c56c3b06c39b6c3866c3716c35c6c3486c3336c31e6c30a6c2f56c2e,
        0x16c2cc6c2b86c2a46c28f6c27b6c2676c2536c23f6c22b6c2176c2036c1f06c1,
        0xdc6c1c86c1b56c1a16c18e6c17a6c1676c1546c1406c12d6c11a6c1076c0f46c,
        0x0e16c0ce6c0bb6c0a96c0966c0836c0716c05e6c04c6c0396c0276c0156c0026,
        0xbff06bfde6bfcc6bfba6bfa86bf966bf846bf726bf616bf4f6bf3d6bf2c6bf1a,
        0x6bf096bef86bee66bed56bec46beb36bea16be906be7f6be6e6be5e6be4d6be3,
        0xc6be2b6be1b6be0a6bdf96bde96bdd86bdc86bdb86bda76bd976bd876bd776bd,
        0x676bd576bd476bd376bd276bd176bd086bcf86bce86bcd96bcc96bcba6bcab6b,
        0xc9b6bc8c6bc7d6bc6e6bc5e6bc4f6bc406bc316bc226bc146bc056bbf66bbe76,
        0xbbd96bbca6bbbc6bbad6bb9f6bb906bb826bb746bb656bb576bb496bb3b6bb2d,
        0x6bb1f6bb116bb036baf66bae86bada6bacd6babf6bab26baa46ba976ba896ba7,
        0xc6ba6f6ba626ba546ba476ba3a6ba2d6ba206ba136ba076b9fa6b9ed6b9e06b9,
        0xd46b9c76b9bb6b9ae6b9a26b9956b9896b97d6b9716b9656b9586b94c6b9406b,
        0x9346b9296b91d6b9116b9056b8fa6b8ee6b8e26b8d76b8cb6b8c06b8b56b8a96,
        0xb89e6b8936b8886b87c6b8716b8666b85b6b8516b8466b83b6b8306b8256b81b,
        0x6b8106b8066b7fb6b7f16b7e66b7dc6b7d26b7c86b7bd6b7b36b7a96b79f6b79,
        0x56b78b6b7826b7786b76e6b7646b75b6b7516b7486b73e6b7356b72b6b7226b7,
        0x196b70f6b7066b6fd6b6f46b6eb6b6e26b6d96b6d06b6c76b6bf6b6b66b6ad6b,
        0x6a56b69c6b6946b68b6b6836b67a6b6726b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6226b61b6b6136b60b6b6046b5fc6b5f56b5ed6b5e66b5df,
        0x6b5d76b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b5a06b5996b5926b58b6b58,
        0x56b57e6b5786b5716b56b6b5656b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46e6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 199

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
        checkHeight grid (reachTick 141 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 199 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 199 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 199 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 199 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 199 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 199 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P199
