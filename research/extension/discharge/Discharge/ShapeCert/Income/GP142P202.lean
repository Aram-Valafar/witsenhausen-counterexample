import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7ed7a7b27a7527a6ce7a6277a5627a47c7a37d7a2657a13779ff579ea,
        0x579d4679bdb79a65798e979767795e279459792ce7914278fb878e2e78ca678b,
        0x207899d7881d786a178527783b378242780d777f6f77e0c77cad77b53779fe77,
        0x8ac7776177618774d5773967725b7712576ff376ec476d9b76c7576b5376a357,
        0x691a76804766f1765e2764d6763cd762c8761c7760c875fcd75ed575de075cee,
        0x75bfe75b1275a28759417585d7577b7569c755c0754e67540e75339752667519,
        0x5750c774ffb74f3174e6974da374cdf74c1d74b5d74a9f749e37492874870747,
        0xb974704746517459f744ef7444174394742e97423f74197740f07404b73fa773,
        0xf0573e6473dc573d2673c8973bee73b5473abb73a237398c738f773863737d07,
        0x373e736ad7361e7358f7350273475733ea73360732d77324e731c773141730bc,
        0x7303772fb472f3272eb072e3072db072d3172cb372c3672bba72b3e72ac472a4,
        0xa729d172959728e17286b727f5727807270b7269872625725b372541724d0724,
        0x60723f17238272314722a77223a721ce72163720f87208e7202471fbb71f5371,
        0xeeb71e8471e1e71db871d5271ced71c8971c2571bc271b6071afe71a9c71a3b7,
        0x19da7197a7191b718bc7185e71800717a271745716e97168d71631715d67157b,
        0x71521714c87146e71416713bd713657130e712b7712607120a711b47115f7110,
        0xa710b5710617100d70fba70f6770f1570ec270e7170e1f70dce70d7d70d2d70c,
        0xdd70c8e70c3e70bf070ba170b5370b0570ab870a6b70a1e709d2709867093a70,
        0x8ee708a3708597080e707c47077a70731706e87069f706567060e705c67057e7,
        0x0537704f0704a9704637041d703d7703917034c70307702c27027e7023a701f6,
        0x701b27016f7012c700e9700a670064700226ffe06ff9f6ff5d6ff1c6fedc6fe9,
        0xb6fe5b6fe1b6fddb6fd9b6fd5c6fd1d6fcde6fca06fc616fc236fbe66fba86fb,
        0x6a6fb2d6faf06fab46fa776fa3b6f9ff6f9c36f9876f94c6f9116f8d66f89b6f,
        0x8616f8266f7ec6f7b26f7796f73f6f7066f6cd6f6946f65b6f6236f5ea6f5b26,
        0xf57a6f5436f50b6f4d46f49d6f4666f42f6f3f86f3c26f38c6f3566f3206f2eb,
        0x6f2b56f2806f24b6f2166f1e16f1ad6f1786f1446f1106f0dc6f0a86f0756f04,
        0x26f00e6efdb6efa96ef766ef436ef116eedf6eead6ee7b6ee496ee186ede76ed,
        0xb56ed846ed546ed236ecf26ecc26ec926ec626ec326ec026ebd26eba36eb736e,
        0xb446eb156eae66eab76ea896ea5a6ea2c6e9fe6e9d06e9a26e9746e9476e9196,
        0xe8ec6e8bf6e8926e8656e8386e80c6e7df6e7b36e7876e75a6e72f6e7036e6d7,
        0x6e6ac6e6806e6556e62a6e5ff6e5d46e5a96e57e6e5546e52a6e4ff6e4d56e4a,
        0xb6e4816e4586e42e6e4046e3db6e3b26e3896e3606e3376e30e6e2e56e2bd6e2,
        0x956e26c6e2446e21c6e1f46e1cc6e1a56e17d6e1566e12e6e1076e0e06e0b96e,
        0x0926e06b6e0446e01e6dff76dfd16dfab6df856df5f6df396df136deed6dec86,
        0xdea26de7d6de586de336de0e6dde96ddc46dd9f6dd7a6dd566dd316dd0d6dce9,
        0x6dcc56dca16dc7d6dc596dc356dc126dbee6dbcb6dba86db846db616db3e6db1,
        0xb6daf96dad66dab36da916da6e6da4c6da2a6da086d9e66d9c46d9a26d9806d9,
        0x5e6d93d6d91b6d8fa6d8d96d8b86d8966d8756d8556d8346d8136d7f26d7d26d,
        0x7b16d7916d7716d7506d7306d7106d6f06d6d16d6b16d6916d6726d6526d6336,
        0xd6136d5f46d5d56d5b66d5976d5786d5596d53a6d51c6d4fd6d4df6d4c06d4a2,
        0x6d4846d4666d4486d42a6d40c6d3ee6d3d06d3b36d3956d3786d35a6d33d6d32,
        0x06d3036d2e56d2c86d2ac6d28f6d2726d2556d2396d21c6d2006d1e36d1c76d1,
        0xab6d18f6d1736d1576d13b6d11f6d1036d0e76d0cc6d0b06d0956d0796d05e6d,
        0x0436d0286d00d6cff26cfd76cfbc6cfa16cf866cf6c6cf516cf376cf1c6cf026,
        0xcee86cecd6ceb36ce996ce7f6ce656ce4c6ce326ce186cdfe6cde56cdcb6cdb2,
        0x6cd996cd7f6cd666cd4d6cd346cd1b6cd026cce96ccd06ccb86cc9f6cc876cc6,
        0xe6cc566cc3d6cc256cc0d6cbf46cbdc6cbc46cbac6cb946cb7d6cb656cb4d6cb,
        0x366cb1e6cb066caef6cad86cac06caa96ca926ca7b6ca646ca4d6ca366ca1f6c,
        0xa086c9f26c9db6c9c46c9ae6c9976c9816c96b6c9546c93e6c9286c9126c8fc6,
        0xc8e66c8d06c8ba6c8a46c88f6c8796c8646c84e6c8396c8236c80e6c7f96c7e3,
        0x6c7ce6c7b96c7a46c78f6c77a6c7666c7516c73c6c7276c7136c6fe6c6ea6c6d,
        0x56c6c16c6ad6c6996c6846c6706c65c6c6486c6346c6216c60d6c5f96c5e56c5,
        0xd26c5be6c5ab6c5976c5846c5706c55d6c54a6c5376c5246c5116c4fe6c4eb6c,
        0x4d86c4c56c4b26c4a06c48d6c47a6c4686c4556c4436c4316c41e6c40c6c3fa6,
        0xc3e86c3d66c3c46c3b26c3a06c38e6c37c6c36b6c3596c3476c3366c3246c313,
        0x6c3026c2f06c2df6c2ce6c2bd6c2ac6c29a6c2896c2796c2686c2576c2466c23,
        0x56c2256c2146c2046c1f36c1e36c1d26c1c26c1b26c1a26c1916c1816c1716c1,
        0x616c1516c1416c1326c1226c1126c1026c0f36c0e36c0d46c0c46c0b56c0a66c,
        0x0966c0876c0786c0696c05a6c04b6c03c6c02d6c01e6c00f6c0006bff26bfe36,
        0xbfd46bfc66bfb76bfa96bf9b6bf8c6bf7e6bf706bf626bf546bf466bf386bf2a,
        0x6bf1c6bf0e6bf006bef26bee56bed76bec96bebc6beae6bea16be946be866be7,
        0x96be6c6be5f6be526be456be386be2b6be1e6be116be046bdf76bdeb6bdde6bd,
        0xd16bdc56bdb86bdac6bda06bd936bd876bd7b6bd6f6bd636bd576bd4b6bd3f6b,
        0xd336bd276bd1b6bd0f6bd046bcf86bcec6bce16bcd56bcca6bcbf6bcb36bca86,
        0xbc9d6bc926bc866bc7b6bc706bc656bc5a6bc506bc456bc3a6bc2f6bc256bc1a,
        0x6bc106bc056bbfb6bbf06bbe66bbdc6bbd16bbc76bbbd6bbb36bba96bb9f6bb9,
        0x56bb8b6bb816bb776bb6e6bb646bb5a6bb516bb476bb3e6bb356bb2b6bb226bb,
        0x196bb0f6bb066bafd6baf46baeb6bae26bad96bad06bac86babf6bab66baae6b,
        0xaa56ba9d6ba946ba8c6ba836ba7b6ba736ba6a6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba326ba2b6ba236ba1b6ba146ba0c6ba046b9fd6b9f66b9ee6b9e76b9e0,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a16b99a6b9936b98c6b98,
        0x66b97f6b9796b9726b96c6b9666b95f6b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b9296b9246b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f36b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f67a7cf7a7827a7107a67a7a5c47a4ee7a3fb7a2f07a1cc7a09479f4b79df,
        0x379c8e79b1e799a579826796a27951b79391792067907b78ef178d6878be078a,
        0x5c788db7875d785e27846b782f97818b7802177ebc77d5b77bfe77aa77795377,
        0x805776bb7757577434772f7771bf7708a76f5a76e2e76d0776be376ac3769a67,
        0x688e76779766687655b764517634a76247761477604a75f5075e5a75d6675c75,
        0x75b8775a9c759b4758ce757eb7570b7562e7555275479753a3752cf751fd7512,
        0xe7506074f9574ecc74e0574d4074c7d74bbc74afd74a4074985748cb74814747,
        0x5e746aa745f77454774497743ea7433e74293741eb741437409d73ff973f5673,
        0xeb473e1473d7573cd873c3b73ba073b0773a6e739d773941738ac73819737867,
        0x36f573665735d673548734bb7342f733a57331b732927320b73184730fe73079,
        0x72ff672f7372ef172e7072df072d7072cf272c7472bf872b7c72b0172a8772a0,
        0xd729957291d728a672830727ba72745726d17265e725ec7257a7250972498724,
        0x29723ba7234b722dd7227072204721987212d720c37205971ff071f8771f1f71,
        0xeb871e5171dea71d8571d2071cbb71c5771bf471b9171b2e71acd71a6b71a0b7,
        0x19aa7194b718eb7188d7182f717d17177471717716bb7165f71604715a97154e,
        0x714f47149b71442713e97139171339712e27128b71235711df7118971134710d,
        0xf7108b7103770fe470f9070f3e70eeb70e9970e4870df770da670d5570d0570c,
        0xb570c6670c1770bc870b7a70b2c70adf70a9170a44709f8709ac709607091470,
        0x8c97087e70833707e97079f707557070c706c37067a70632705ea705a27055b7,
        0x0514704cd7048670440703fa703b47036f70329702e5702a07025c70218701d4,
        0x701907014d7010a700c77008570043700016ffbf6ff7e6ff3d6fefc6febb6fe7,
        0xb6fe3b6fdfb6fdbb6fd7c6fd3d6fcfe6fcbf6fc816fc426fc046fbc76fb896fb,
        0x4c6fb0f6fad26fa956fa596fa1d6f9e16f9a56f96a6f92e6f8f36f8b86f87e6f,
        0x8436f8096f7cf6f7956f75c6f7226f6e96f6b06f6776f63f6f6066f5ce6f5966,
        0xf55e6f5276f4ef6f4b86f4816f44a6f4146f3dd6f3a76f3716f33b6f3056f2d0,
        0x6f29a6f2656f2306f1fb6f1c76f1926f15e6f12a6f0f66f0c26f08f6f05b6f02,
        0x86eff56efc26ef8f6ef5d6ef2a6eef86eec66ee946ee626ee316edff6edce6ed,
        0x9d6ed6c6ed3b6ed0b6ecda6ecaa6ec7a6ec4a6ec1a6ebea6ebba6eb8b6eb5c6e,
        0xb2d6eafe6eacf6eaa06ea726ea436ea156e9e76e9b96e98b6e95d6e9306e9036,
        0xe8d56e8a86e87b6e84e6e8226e7f56e7c96e79d6e7706e7446e7196e6ed6e6c1,
        0x6e6966e66a6e63f6e6146e5e96e5be6e5946e5696e53f6e5146e4ea6e4c06e49,
        0x66e46c6e4436e4196e3f06e3c66e39d6e3746e34b6e3226e2fa6e2d16e2a96e2,
        0x806e2586e2306e2086e1e06e1b86e1916e1696e1426e11b6e0f36e0cc6e0a56e,
        0x07f6e0586e0316e00b6dfe46dfbe6df986df726df4c6df266df006dedb6deb56,
        0xde906de6a6de456de206ddfb6ddd66ddb16dd8d6dd686dd446dd1f6dcfb6dcd7,
        0x6dcb36dc8f6dc6b6dc476dc246dc006dbdd6dbb96db966db736db506db2d6db0,
        0xa6dae76dac56daa26da806da5d6da3b6da196d9f76d9d56d9b36d9916d96f6d9,
        0x4e6d92c6d90b6d8e96d8c86d8a76d8866d8656d8446d8236d8036d7e26d7c26d,
        0x7a16d7816d7616d7406d7206d7006d6e06d6c16d6a16d6816d6626d6426d6236,
        0xd6046d5e56d5c56d5a66d5876d5696d54a6d52b6d50d6d4ee6d4d06d4b16d493,
        0x6d4756d4576d4396d41b6d3fd6d3df6d3c16d3a46d3866d3696d34c6d32e6d31,
        0x16d2f46d2d76d2ba6d29d6d2806d2646d2476d22a6d20e6d1f16d1d56d1b96d1,
        0x9d6d1816d1656d1496d12d6d1116d0f56d0da6d0be6d0a36d0876d06c6d0516d,
        0x0356d01a6cfff6cfe46cfc96cfae6cf946cf796cf5e6cf446cf296cf0f6cef56,
        0xcedb6cec06cea66ce8c6ce726ce586ce3f6ce256ce0b6cdf26cdd86cdbf6cda5,
        0x6cd8c6cd736cd5a6cd416cd286cd0f6ccf66ccdd6ccc46ccab6cc936cc7a6cc6,
        0x26cc496cc316cc196cc016cbe86cbd06cbb86cba06cb896cb716cb596cb416cb,
        0x2a6cb126cafb6cae36cacc6cab56ca9e6ca866ca6f6ca586ca416ca2a6ca146c,
        0x9fd6c9e66c9d06c9b96c9a36c98c6c9766c95f6c9496c9336c91d6c9076c8f16,
        0xc8db6c8c56c8af6c89a6c8846c86e6c8596c8436c82e6c8196c8036c7ee6c7d9,
        0x6c7c46c7af6c79a6c7856c7706c75b6c7466c7326c71d6c7096c6f46c6e06c6c,
        0xb6c6b76c6a36c68f6c67a6c6666c6526c63e6c62a6c6176c6036c5ef6c5db6c5,
        0xc86c5b46c5a16c58d6c57a6c5676c5546c5406c52d6c51a6c5076c4f46c4e16c,
        0x4ce6c4bc6c4a96c4966c4846c4716c45f6c44c6c43a6c4286c4156c4036c3f16,
        0xc3df6c3cd6c3bb6c3a96c3976c3856c3746c3626c3506c33f6c32d6c31c6c30a,
        0x6c2f96c2e86c2d66c2c56c2b46c2a36c2926c2816c2706c25f6c24e6c23e6c22,
        0xd6c21c6c20c6c1fb6c1eb6c1da6c1ca6c1ba6c1aa6c1996c1896c1796c1696c1,
        0x596c1496c1396c12a6c11a6c10a6c0fb6c0eb6c0db6c0cc6c0bd6c0ad6c09e6c,
        0x08f6c07f6c0706c0616c0526c0436c0346c0256c0176c0086bff96bfea6bfdc6,
        0xbfcd6bfbf6bfb06bfa26bf936bf856bf776bf696bf5b6bf4d6bf3f6bf316bf23,
        0x6bf156bf076bef96beeb6bede6bed06bec36beb56bea86be9a6be8d6be806be7,
        0x26be656be586be4b6be3e6be316be246be176be0a6bdfe6bdf16bde46bdd86bd,
        0xcb6bdbf6bdb26bda66bd9a6bd8d6bd816bd756bd696bd5d6bd516bd456bd396b,
        0xd2d6bd216bd156bd096bcfe6bcf26bce76bcdb6bcd06bcc46bcb96bcae6bca26,
        0xbc976bc8c6bc816bc766bc6b6bc606bc556bc4a6bc3f6bc356bc2a6bc1f6bc15,
        0x6bc0a6bc006bbf56bbeb6bbe16bbd66bbcc6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb866bb7c6bb736bb696bb5f6bb566bb4c6bb436bb396bb306bb276bb1d6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac36babb6bab26baa96b,
        0xaa16ba986ba906ba876ba7f6ba776ba6f6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2f6ba276ba1f6ba176ba106ba086ba016b9f96b9f26b9ea6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9966b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fa6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 202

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
        checkHeight grid (reachTick 142 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 202 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 202 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 202 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 202 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 202 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 202 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P202
