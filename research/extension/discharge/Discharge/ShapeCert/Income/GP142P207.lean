import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbdb7bb6e7baba7b9c67b8967b7377b5a67b3f37b2217b0357ae377ac2,
        0xd7aa1a7a8007a5e47a3c97a1b079f9c79d8d79b83799827978979597793ac791,
        0xcb78ff378e2378c5d78a9d788e77873978594783f678261780d277f4b77dcc77,
        0xc5277ae17797577810776b27755a77407772ba771727703076ef376dbc76c897,
        0x6b5b76a327690d767ed766d1765b9764a57639576289761817607c75f7b75e7e,
        0x75d8375c8d75b9975aa8759bb758d0757e8757047562275542754667538b752b,
        0x4751df7510c7503c74f6e74ea274dd974d1174c4c74b8974ac874a097494b748,
        0x90747d77471f7466a745b67450374453743a4742f77424b741a1740f97405273,
        0xfad73f0973e6673dc573d2673c8773beb73b4f73ab573a1c73984738ed738587,
        0x37c473731736a07360f73580734f273464733d87334d732c37323a731b27312b,
        0x730a67302172f9d72f1a72e9772e1672d9672d1772c9872c1b72b9e72b2272aa,
        0x772a2d729b37293b728c37284c727d672760726ec72678726047259272520724,
        0xaf7243f723cf72360722f27228472217721ab7213f720d47206a7200071f9771,
        0xf2f71ec771e5f71df971d9371d2d71cc871c6471c0071b9d71b3a71ad871a767,
        0x1a15719b471954718f57189671837717d97177b7171e716c2716667160a715af,
        0x71554714fa714a071447713ee713967133e712e67128f71239711e27118c7113,
        0x7710e27108e7103970fe670f9270f3f70eed70e9b70e4970df770da670d5670d,
        0x0570cb570c6670c1770bc870b7970b2b70ade70a9070a43709f6709aa7095e70,
        0x912708c77087c70831707e77079d7075370709706c0706777062f705e77059f7,
        0x055770510704c9704827043c703f6703b07036a70325702e07029b7025770213,
        0x701cf7018b7014870105700c2700807003d6fffb6ffba6ff786ff376fef66feb,
        0x56fe756fe356fdf56fdb56fd766fd366fcf76fcb96fc7a6fc3c6fbfe6fbc06fb,
        0x826fb456fb086facb6fa8e6fa526fa166f9da6f99e6f9626f9276f8ec6f8b16f,
        0x8766f83c6f8026f7c76f78e6f7546f71b6f6e16f6a86f66f6f6376f5fe6f5c66,
        0xf58e6f5566f51f6f4e76f4b06f4796f4426f40b6f3d56f39f6f3686f3326f2fd,
        0x6f2c76f2926f25d6f2286f1f36f1be6f18a6f1556f1216f0ed6f0b96f0866f05,
        0x26f01f6efec6efb96ef866ef546ef216eeef6eebd6ee8b6ee596ee286edf66ed,
        0xc56ed946ed636ed326ed016ecd16eca06ec706ec406ec106ebe16ebb16eb826e,
        0xb526eb236eaf46eac56ea976ea686ea3a6ea0b6e9dd6e9af6e9826e9546e9266,
        0xe8f96e8cc6e89f6e8726e8456e8186e7ec6e7bf6e7936e7676e73b6e70f6e6e3,
        0x6e6b86e68c6e6616e6366e60a6e5df6e5b56e58a6e55f6e5356e50b6e4e06e4b,
        0x66e48c6e4636e4396e40f6e3e66e3bd6e3936e36a6e3416e3196e2f06e2c76e2,
        0x9f6e2776e24e6e2266e1fe6e1d66e1af6e1876e15f6e1386e1116e0ea6e0c26e,
        0x09c6e0756e04e6e0276e0016dfda6dfb46df8e6df686df426df1c6def66ded16,
        0xdeab6de866de616de3b6de166ddf16ddcc6dda86dd836dd5e6dd3a6dd166dcf1,
        0x6dccd6dca96dc856dc616dc3e6dc1a6dbf66dbd36dbb06db8c6db696db466db2,
        0x36db006dade6dabb6da986da766da546da316da0f6d9ed6d9cb6d9a96d9876d9,
        0x666d9446d9236d9016d8e06d8bf6d89d6d87c6d85b6d83b6d81a6d7f96d7d86d,
        0x7b86d7986d7776d7576d7376d7176d6f76d6d76d6b76d6976d6786d6586d6396,
        0xd6196d5fa6d5db6d5bc6d59d6d57e6d55f6d5406d5226d5036d4e56d4c66d4a8,
        0x6d48a6d46b6d44d6d42f6d4116d3f46d3d66d3b86d39b6d37d6d3606d3426d32,
        0x56d3086d2eb6d2ce6d2b16d2946d2776d25a6d23e6d2216d2056d1e86d1cc6d1,
        0xb06d1946d1776d15b6d1406d1246d1086d0ec6d0d16d0b56d0996d07e6d0636d,
        0x0486d02c6d0116cff66cfdb6cfc06cfa66cf8b6cf706cf566cf3b6cf216cf066,
        0xceec6ced26ceb86ce9e6ce846ce6a6ce506ce366ce1c6ce036cde96cdcf6cdb6,
        0x6cd9d6cd836cd6a6cd516cd386cd1f6cd066cced6ccd46ccbc6cca36cc8a6cc7,
        0x26cc596cc416cc296cc106cbf86cbe06cbc86cbb06cb986cb806cb686cb516cb,
        0x396cb216cb0a6caf26cadb6cac46caac6ca956ca7e6ca676ca506ca396ca226c,
        0xa0b6c9f56c9de6c9c76c9b16c99a6c9846c96e6c9576c9416c92b6c9156c8ff6,
        0xc8e96c8d36c8bd6c8a76c8926c87c6c8666c8516c83b6c8266c8116c7fb6c7e6,
        0x6c7d16c7bc6c7a76c7926c77d6c7686c7536c73f6c72a6c7156c7016c6ec6c6d,
        0x86c6c46c6af6c69b6c6876c6736c65f6c64b6c6376c6236c60f6c5fb6c5e86c5,
        0xd46c5c06c5ad6c5996c5866c5736c55f6c54c6c5396c5266c5136c5006c4ed6c,
        0x4da6c4c76c4b46c4a26c48f6c47c6c46a6c4576c4456c4336c4206c40e6c3fc6,
        0xc3ea6c3d86c3c66c3b46c3a26c3906c37e6c36d6c35b6c3496c3386c3266c315,
        0x6c3036c2f26c2e16c2d06c2be6c2ad6c29c6c28b6c27a6c2696c2596c2486c23,
        0x76c2266c2166c2056c1f56c1e46c1d46c1c46c1b36c1a36c1936c1836c1736c1,
        0x636c1536c1436c1336c1236c1136c1046c0f46c0e56c0d56c0c66c0b66c0a76c,
        0x0986c0886c0796c06a6c05b6c04c6c03d6c02e6c01f6c0106c0026bff36bfe46,
        0xbfd66bfc76bfb96bfaa6bf9c6bf8d6bf7f6bf716bf636bf556bf476bf396bf2b,
        0x6bf1d6bf0f6bf016bef36bee66bed86beca6bebd6beaf6bea26be956be876be7,
        0xa6be6d6be606be536be466be396be2c6be1f6be126be056bdf86bdec6bddf6bd,
        0xd26bdc66bdb96bdad6bda16bd946bd886bd7c6bd706bd636bd576bd4b6bd3f6b,
        0xd336bd286bd1c6bd106bd046bcf96bced6bce26bcd66bccb6bcbf6bcb46bca96,
        0xbc9d6bc926bc876bc7c6bc716bc666bc5b6bc506bc456bc3b6bc306bc256bc1b,
        0x6bc106bc066bbfb6bbf16bbe66bbdc6bbd26bbc86bbbe6bbb36bba96bb9f6bb9,
        0x66bb8c6bb826bb786bb6e6bb656bb5b6bb516bb486bb3e6bb356bb2c6bb226bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86babf6bab76baae6b,
        0xaa56ba9d6ba946ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba526ba4a6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ee6b9e76b9e0,
        0x6b9d96b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8d06b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbee7bba47bb137ba3f7b92c7b7e57b66c7b4c97b3067b1277af327ad2e7ab1,
        0xf7a9097a6ee7a4d27a2b87a0a279e9179c8479a7e798817968c7949e792b8790,
        0xdc78f0878d3d78b7a789bf7880d78664784c378329781977800c77e8977d0d77,
        0xb9877a29778c17775f77604774af7735f77214770d076f9076e5676d2176bf17,
        0x6ac57699e7687c7675d766447652e7641c7630e76204760fe75ffb75efc75e00,
        0x75d0775c1275b2075a31759447585b7577575692755b1754d3753f87531f7524,
        0x975175750a374fd474f0774e3d74d7474cae74bea74b2874a68749aa748ed748,
        0x337477b746c47460f7455c744ab743fb7434d742a1741f67414d740a573fff73,
        0xf5a73eb773e1673d7573cd673c3973b9c73b0173a68739d073938738a37380e7,
        0x377b736e873657735c773538734ab7341e73392733087327f731f67316f730e8,
        0x7306372fde72f5b72ed872e5772dd672d5672cd772c5972bdc72b6072ae472a6,
        0xa729f072977728ff72887728117279b72726726b17263e725cb72559724e7724,
        0x77724077239772329722bb7224e721e1721757210a7209f7203571fcc71f6371,
        0xefb71e9371e2c71dc671d6071cfa71c9671c3271bce71b6b71b0971aa771a457,
        0x19e47198471924718c57186671808717aa7174d716f07169471638715dc71581,
        0x71527714cd714747141a713c27136a71312712bb712647120d711b7711627110,
        0xd710b8710637100f70fbc70f6970f1670ec470e7270e2070dcf70d7e70d2d70c,
        0xdd70c8e70c3e70bef70ba170b5270b0470ab770a6a70a1d709d0709847093870,
        0x8ec708a1708567080c707c2707787072e706e57069c706537060b705c37057b7,
        0x0533704ec704a57045f70419703d37038d7034870302702be7027970235701f1,
        0x701ad7016a70126700e4700a17005f7001c6ffdb6ff996ff586ff166fed66fe9,
        0x56fe556fe156fdd56fd956fd566fd176fcd86fc996fc5b6fc1d6fbdf6fba16fb,
        0x646fb266fae96faad6fa706fa346f9f86f9bc6f9806f9456f9096f8ce6f8946f,
        0x8596f81f6f7e46f7aa6f7716f7376f6fe6f6c56f68c6f6536f61b6f5e26f5aa6,
        0xf5726f53a6f5036f4cc6f4946f45d6f4276f3f06f3ba6f3836f34d6f3186f2e2,
        0x6f2ac6f2776f2426f20d6f1d86f1a46f16f6f13b6f1076f0d36f0a06f06c6f03,
        0x96f0056efd26efa06ef6d6ef3a6ef086eed66eea46ee726ee406ee0f6eddd6ed,
        0xac6ed7b6ed4a6ed1a6ece96ecb96ec886ec586ec286ebf86ebc96eb996eb6a6e,
        0xb3b6eb0c6eadd6eaae6ea7f6ea516ea236e9f46e9c66e9986e96b6e93d6e9106,
        0xe8e26e8b56e8886e85b6e82e6e8026e7d56e7a96e77d6e7516e7256e6f96e6cd,
        0x6e6a26e6766e64b6e6206e5f56e5ca6e59f6e5756e54a6e5206e4f66e4cb6e4a,
        0x16e4786e44e6e4246e3fb6e3d16e3a86e37f6e3566e32d6e3046e2dc6e2b36e2,
        0x8b6e2626e23a6e2126e1ea6e1c26e19b6e1736e14c6e1246e0fd6e0d66e0af6e,
        0x0886e0616e03b6e0146dfee6dfc76dfa16df7b6df556df2f6df096dee46debe6,
        0xde996de736de4e6de296de046dddf6ddba6dd956dd716dd4c6dd286dd036dcdf,
        0x6dcbb6dc976dc736dc4f6dc2c6dc086dbe56dbc16db9e6db7b6db586db356db1,
        0x26daef6dacc6daaa6da876da656da426da206d9fe6d9dc6d9ba6d9986d9766d9,
        0x556d9336d9126d8f06d8cf6d8ae6d88d6d86c6d84b6d82a6d8096d7e96d7c86d,
        0x7a86d7876d7676d7476d7276d7076d6e76d6c76d6a76d6886d6686d6496d6296,
        0xd60a6d5eb6d5cb6d5ac6d58d6d56f6d5506d5316d5126d4f46d4d56d4b76d499,
        0x6d47b6d45c6d43e6d4206d4036d3e56d3c76d3a96d38c6d36e6d3516d3346d31,
        0x66d2f96d2dc6d2bf6d2a26d2856d2696d24c6d22f6d2136d1f66d1da6d1be6d1,
        0xa26d1866d1696d14d6d1326d1166d0fa6d0de6d0c36d0a76d08c6d0706d0556d,
        0x03a6d01f6d0046cfe96cfce6cfb36cf986cf7d6cf636cf486cf2e6cf136cef96,
        0xcedf6cec56ceab6ce906ce776ce5d6ce436ce296ce0f6cdf66cddc6cdc36cda9,
        0x6cd906cd776cd5e6cd446cd2b6cd126ccf96cce16ccc86ccaf6cc976cc7e6cc6,
        0x56cc4d6cc356cc1c6cc046cbec6cbd46cbbc6cba46cb8c6cb746cb5c6cb456cb,
        0x2d6cb166cafe6cae76cacf6cab86caa16ca8a6ca736ca5c6ca456ca2e6ca176c,
        0xa006c9e96c9d36c9bc6c9a66c98f6c9796c9626c94c6c9366c9206c90a6c8f46,
        0xc8de6c8c86c8b26c89d6c8876c8716c85c6c8466c8316c81b6c8066c7f16c7dc,
        0x6c7c66c7b16c79c6c7876c7736c75e6c7496c7346c7206c70b6c6f76c6e26c6c,
        0xe6c6b96c6a56c6916c67d6c6696c6556c6416c62d6c6196c6056c5f16c5de6c5,
        0xca6c5b76c5a36c5906c57c6c5696c5566c5436c52f6c51c6c5096c4f66c4e36c,
        0x4d16c4be6c4ab6c4986c4866c4736c4616c44e6c43c6c42a6c4176c4056c3f36,
        0xc3e16c3cf6c3bd6c3ab6c3996c3876c3756c3646c3526c3406c32f6c31d6c30c,
        0x6c2fb6c2e96c2d86c2c76c2b66c2a56c2946c2836c2726c2616c2506c23f6c22,
        0xf6c21e6c20d6c1fd6c1ec6c1dc6c1cc6c1bb6c1ab6c19b6c18b6c17b6c16b6c1,
        0x5b6c14b6c13b6c12b6c11b6c10c6c0fc6c0ec6c0dd6c0cd6c0be6c0af6c09f6c,
        0x0906c0816c0726c0636c0536c0446c0366c0276c0186c0096bffa6bfec6bfdd6,
        0xbfce6bfc06bfb16bfa36bf956bf866bf786bf6a6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf086befa6beed6bedf6bed16bec46beb66bea96be9b6be8e6be816be7,
        0x36be666be596be4c6be3f6be326be256be186be0b6bdff6bdf26bde56bdd96bd,
        0xcc6bdc06bdb36bda76bd9a6bd8e6bd826bd766bd696bd5d6bd516bd456bd396b,
        0xd2e6bd226bd166bd0a6bcff6bcf36bce76bcdc6bcd06bcc56bcba6bcae6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc356bc2b6bc206bc15,
        0x6bc0b6bc006bbf66bbec6bbe16bbd76bbcd6bbc36bbb96bbae6bba46bb9a6bb9,
        0x16bb876bb7d6bb736bb696bb606bb566bb4d6bb436bb3a6bb306bb276bb1e6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba7f6ba776ba6f6ba676ba5f6ba576ba4e6ba466ba3f6,
        0xba376ba2f6ba276ba1f6ba186ba106ba096ba016b9fa6b9f26b9eb6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8706b86d6b8696b8666b8636b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 207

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
        checkHeight grid (reachTick 142 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 207 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 207 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 207 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 207 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 207 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 207 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P207
