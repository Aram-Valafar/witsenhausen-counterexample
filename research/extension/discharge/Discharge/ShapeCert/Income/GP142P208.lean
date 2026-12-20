import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfd67bf597be8e7bd7a7bc247ba9c7b8dd7b6fd7b4fc7b2e37b0b97ae8,
        0x67ac4b7aa0c7a7cc7a5917a35a7a12b79f0279ce179aca798bd796b9794bd792,
        0xcd790e678f0978d3678b6b789aa787f3786447849e783017816a77fdd77e5777,
        0xcd777b60779ef7788577722775c57746e7731d771d27708d76f4c76e1276cdc7,
        0x6bab76a7f769587683576717765fd764e6763d5762c7761bd760b775fb475eb5,
        0x75db975cc075bcb75ad9759ea758ff75816757307564d7556c7548f753b3752d,
        0xb75205751317506074f9174ec574dfb74d3374c6c74ba974ae774a2774969748,
        0xad747f37473b74685745d17451e7446d743be7431074264741b9741117406973,
        0xfc373f1f73e7c73ddb73d3b73c9c73bff73b6373ac873a2f73997739007386b7,
        0x37d673743736b173620735917350273475733e87335d732d37324a731c27313a,
        0x730b47302f72fab72f2872ea572e2472da472d2472ca572c2872bab72b2f72ab,
        0x372a39729c072947728cf72858727e17276c726f7726837260f7259d7252b724,
        0xba72449723d97236a722fc7228e72221721b572149720de720737200a71fa071,
        0xf3871ed071e6871e0171d9b71d3671cd171c6c71c0871ba571b4271ae071a7e7,
        0x1a1d719bc7195c718fc7189d7183e717e07178371726716c97166d71611715b6,
        0x7155b71501714a77144e713f57139c71344712ed712967123f711e9711937113,
        0xd710e8710947103f70fec70f9870f4570ef270ea070e4e70dfd70dac70d5b70d,
        0x0b70cbb70c6b70c1c70bcd70b7f70b3070ae370a9570a48709fb709af7096370,
        0x917708cc7088070836707eb707a1707577070e706c57067c70633705eb705a37,
        0x055b70514704cd7048670440703fa703b47036e70329702e47029f7025b70217,
        0x701d37018f7014c70109700c670083700416ffff6ffbd6ff7c6ff3b6fefa6feb,
        0x96fe786fe386fdf86fdb86fd796fd3a6fcfb6fcbc6fc7d6fc3f6fc016fbc36fb,
        0x866fb486fb0b6face6fa916fa556fa196f9dd6f9a16f9656f92a6f8ef6f8b46f,
        0x8796f83f6f8046f7ca6f7906f7576f71d6f6e46f6ab6f6726f63a6f6016f5c96,
        0xf5916f5596f5216f4ea6f4b36f47b6f4456f40e6f3d76f3a16f36b6f3356f2ff,
        0x6f2ca6f2946f25f6f22a6f1f56f1c06f18c6f1586f1236f0ef6f0bc6f0886f05,
        0x56f0216efee6efbb6ef886ef566ef236eef16eebf6ee8d6ee5b6ee2a6edf86ed,
        0xc76ed966ed656ed346ed036ecd36eca26ec726ec426ec126ebe26ebb36eb836e,
        0xb546eb256eaf66eac76ea986ea6a6ea3c6ea0d6e9df6e9b16e9836e9566e9286,
        0xe8fb6e8cd6e8a06e8736e8476e81a6e7ed6e7c16e7956e7686e73c6e7116e6e5,
        0x6e6b96e68e6e6626e6376e60c6e5e16e5b66e58b6e5616e5366e50c6e4e26e4b,
        0x86e48e6e4646e43a6e4116e3e76e3be6e3956e36c6e3436e31a6e2f16e2c96e2,
        0xa06e2786e2506e2286e2006e1d86e1b06e1886e1616e1396e1126e0eb6e0c46e,
        0x09d6e0766e04f6e0296e0026dfdc6dfb56df8f6df696df436df1d6def86ded26,
        0xdeac6de876de626de3c6de176ddf26ddce6dda96dd846dd5f6dd3b6dd176dcf2,
        0x6dcce6dcaa6dc866dc626dc3f6dc1b6dbf76dbd46dbb16db8d6db6a6db476db2,
        0x46db016dadf6dabc6da996da776da556da326da106d9ee6d9cc6d9aa6d9886d9,
        0x676d9456d9236d9026d8e16d8bf6d89e6d87d6d85c6d83b6d81b6d7fa6d7d96d,
        0x7b96d7986d7786d7586d7386d7186d6f86d6d86d6b86d6986d6796d6596d63a6,
        0xd61a6d5fb6d5dc6d5bd6d59e6d57f6d5606d5416d5236d5046d4e56d4c76d4a9,
        0x6d48a6d46c6d44e6d4306d4126d3f46d3d76d3b96d39b6d37e6d3606d3436d32,
        0x66d3096d2eb6d2ce6d2b16d2956d2786d25b6d23e6d2226d2056d1e96d1cd6d1,
        0xb06d1946d1786d15c6d1406d1246d1096d0ed6d0d16d0b66d09a6d07f6d0636d,
        0x0486d02d6d0126cff76cfdc6cfc16cfa66cf8b6cf716cf566cf3c6cf216cf076,
        0xceed6ced26ceb86ce9e6ce846ce6a6ce506ce366ce1d6ce036cdea6cdd06cdb7,
        0x6cd9d6cd846cd6b6cd526cd386cd1f6cd066ccee6ccd56ccbc6cca36cc8b6cc7,
        0x26cc5a6cc416cc296cc116cbf96cbe06cbc86cbb06cb986cb816cb696cb516cb,
        0x396cb226cb0a6caf36cadb6cac46caad6ca966ca7f6ca676ca506ca3a6ca236c,
        0xa0c6c9f56c9de6c9c86c9b16c99b6c9846c96e6c9586c9426c92b6c9156c8ff6,
        0xc8e96c8d36c8be6c8a86c8926c87c6c8676c8516c83c6c8266c8116c7fc6c7e7,
        0x6c7d16c7bc6c7a76c7926c77d6c7696c7546c73f6c72a6c7166c7016c6ed6c6d,
        0x86c6c46c6b06c69b6c6876c6736c65f6c64b6c6376c6236c60f6c5fc6c5e86c5,
        0xd46c5c16c5ad6c59a6c5866c5736c5606c54c6c5396c5266c5136c5006c4ed6c,
        0x4da6c4c76c4b56c4a26c48f6c47d6c46a6c4586c4456c4336c4216c40e6c3fc6,
        0xc3ea6c3d86c3c66c3b46c3a26c3906c37f6c36d6c35b6c3496c3386c3266c315,
        0x6c3046c2f26c2e16c2d06c2bf6c2ad6c29c6c28b6c27a6c26a6c2596c2486c23,
        0x76c2276c2166c2056c1f56c1e46c1d46c1c46c1b36c1a36c1936c1836c1736c1,
        0x636c1536c1436c1336c1236c1146c1046c0f46c0e56c0d56c0c66c0b66c0a76c,
        0x0986c0896c0796c06a6c05b6c04c6c03d6c02e6c01f6c0116c0026bff36bfe46,
        0xbfd66bfc76bfb96bfaa6bf9c6bf8e6bf7f6bf716bf636bf556bf476bf396bf2b,
        0x6bf1d6bf0f6bf016bef46bee66bed86becb6bebd6beb06bea26be956be876be7,
        0xa6be6d6be606be536be466be396be2c6be1f6be126be056bdf86bdec6bddf6bd,
        0xd26bdc66bdb96bdad6bda16bd946bd886bd7c6bd706bd646bd576bd4b6bd3f6b,
        0xd346bd286bd1c6bd106bd046bcf96bced6bce26bcd66bccb6bcbf6bcb46bca96,
        0xbc9e6bc926bc876bc7c6bc716bc666bc5b6bc506bc466bc3b6bc306bc256bc1b,
        0x6bc106bc066bbfb6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bba96bba06bb9,
        0x66bb8c6bb826bb786bb6e6bb656bb5b6bb516bb486bb3e6bb356bb2c6bb226bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86babf6bab76baae6b,
        0xaa56ba9d6ba946ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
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
        0x7bfeb7bf977bef37be037bccd7bb5e7b9ba7b7e97b5f87b3eb7b1c97af9a7ad6,
        0x37ab267a8e77a6aa7a4717a23e7a01279ded79bd1799bf797b7795b7793c1791,
        0xd678ff478e1c78c4d78a88788cc787197856f783cd78233780a177f1777d9577,
        0xc1a77aa677939777d27767277518773c4772767712e76feb76eae76d7576c427,
        0x6b14769ea768c5767a576689765707645d7634d76241761397603475f3375e36,
        0x75d3c75c4575b5175a617597475889757a2756bd755dc754fd75420753477526,
        0xf7519b750c874ff874f2b74e5f74d9674ccf74c0a74b4774a86749c87490b748,
        0x5074797746e07462a74577744c57441574366742b97420e74165740bd7401673,
        0xf7173ecd73e2b73d8a73ceb73c4d73bb173b1573a7b739e37394b738b5738207,
        0x378c736fa73669735d873549734bb7342e733a3733187328e732057317e730f7,
        0x7307272fed72f6972ee672e6572de472d6472ce572c6672be972b6d72af172a7,
        0x6729fc729837290b728937281c727a672731726bd72649725d672564724f2724,
        0x8172411723a272333722c572258721eb7217f72113720a87203e71fd571f6c71,
        0xf0471e9c71e3571dce71d6871d0371c9e71c3a71bd671b7371b1171aaf71a4d7,
        0x19ec7198c7192c718cc7186e7180f717b171754716f77169b7163f715e371588,
        0x7152e714d47147a71421713c87137071318712c17126a71214711bd711687111,
        0x3710be710697101570fc270f6e70f1c70ec970e7770e2670dd470d8370d3370c,
        0xe370c9370c4470bf470ba670b5770b0970abc70a6f70a22709d5709897093d70,
        0x8f1708a67085b70810707c67077c70733706e9706a0706577060f705c77057f7,
        0x0538704f1704aa704637041d703d7703917034c70307702c27027d70239701f5,
        0x701b17016d7012a700e7700a570062700206ffde6ff9d6ff5b6ff1a6fed96fe9,
        0x96fe586fe186fdd86fd996fd596fd1a6fcdb6fc9d6fc5e6fc206fbe26fba46fb,
        0x676fb2a6faed6fab06fa736fa376f9fb6f9bf6f9836f9486f90c6f8d16f8966f,
        0x85c6f8216f7e76f7ad6f7746f73a6f7016f6c76f68f6f6566f61d6f5e56f5ad6,
        0xf5756f53d6f5056f4ce6f4976f4606f4296f3f36f3bc6f3866f3506f31a6f2e4,
        0x6f2af6f27a6f2446f20f6f1db6f1a66f1726f13d6f1096f0d66f0a26f06e6f03,
        0xb6f0086efd56efa26ef6f6ef3d6ef0a6eed86eea66ee746ee426ee116eddf6ed,
        0xae6ed7d6ed4c6ed1c6eceb6ecbb6ec8a6ec5a6ec2a6ebfa6ebcb6eb9b6eb6c6e,
        0xb3d6eb0d6eadf6eab06ea816ea536ea246e9f66e9c86e99a6e96d6e93f6e9116,
        0xe8e46e8b76e88a6e85d6e8306e8046e7d76e7ab6e77e6e7526e7266e6fb6e6cf,
        0x6e6a36e6786e64d6e6226e5f66e5cc6e5a16e5766e54c6e5216e4f76e4cd6e4a,
        0x36e4796e44f6e4266e3fc6e3d36e3a96e3806e3576e32e6e3066e2dd6e2b56e2,
        0x8c6e2646e23c6e2146e1ec6e1c46e19c6e1746e14d6e1266e0fe6e0d76e0b06e,
        0x0896e0636e03c6e0156dfef6dfc96dfa26df7c6df566df306df0a6dee56debf6,
        0xde9a6de746de4f6de2a6de056dde06ddbb6dd966dd726dd4d6dd296dd046dce0,
        0x6dcbc6dc986dc746dc506dc2d6dc096dbe66dbc26db9f6db7c6db596db366db1,
        0x36daf06dacd6daab6da886da666da436da216d9ff6d9dd6d9bb6d9996d9776d9,
        0x566d9346d9136d8f16d8d06d8af6d88e6d86d6d84c6d82b6d80a6d7ea6d7c96d,
        0x7a96d7886d7686d7486d7286d7086d6e86d6c86d6a86d6886d6696d6496d62a6,
        0xd60b6d5eb6d5cc6d5ad6d58e6d56f6d5516d5326d5136d4f56d4d66d4b86d49a,
        0x6d47b6d45d6d43f6d4216d4036d3e56d3c86d3aa6d38d6d36f6d3526d3346d31,
        0x76d2fa6d2dd6d2c06d2a36d2866d2696d24d6d2306d2146d1f76d1db6d1bf6d1,
        0xa26d1866d16a6d14e6d1326d1166d0fb6d0df6d0c36d0a86d08c6d0716d0566d,
        0x03b6d01f6d0046cfe96cfce6cfb46cf996cf7e6cf636cf496cf2e6cf146cefa6,
        0xcedf6cec56ceab6ce916ce776ce5d6ce436ce2a6ce106cdf66cddd6cdc36cdaa,
        0x6cd916cd776cd5e6cd456cd2c6cd136ccfa6cce16ccc86ccb06cc976cc7e6cc6,
        0x66cc4e6cc356cc1d6cc056cbec6cbd46cbbc6cba46cb8d6cb756cb5d6cb456cb,
        0x2e6cb166caff6cae76cad06cab86caa16ca8a6ca736ca5c6ca456ca2e6ca176c,
        0xa006c9ea6c9d36c9bd6c9a66c9906c9796c9636c94d6c9366c9206c90a6c8f46,
        0xc8de6c8c86c8b36c89d6c8876c8726c85c6c8476c8316c81c6c8066c7f16c7dc,
        0x6c7c76c7b26c79d6c7886c7736c75e6c7496c7356c7206c70b6c6f76c6e26c6c,
        0xe6c6ba6c6a56c6916c67d6c6696c6556c6416c62d6c6196c6056c5f26c5de6c5,
        0xca6c5b76c5a36c5906c57d6c5696c5566c5436c5306c51d6c50a6c4f76c4e46c,
        0x4d16c4be6c4ab6c4996c4866c4736c4616c44f6c43c6c42a6c4186c4056c3f36,
        0xc3e16c3cf6c3bd6c3ab6c3996c3876c3766c3646c3526c3416c32f6c31e6c30c,
        0x6c2fb6c2ea6c2d86c2c76c2b66c2a56c2946c2836c2726c2616c2506c2406c22,
        0xf6c21e6c20e6c1fd6c1ed6c1dc6c1cc6c1bc6c1ab6c19b6c18b6c17b6c16b6c1,
        0x5b6c14b6c13b6c12b6c11c6c10c6c0fc6c0ed6c0dd6c0ce6c0be6c0af6c09f6c,
        0x0906c0816c0726c0636c0546c0456c0366c0276c0186c0096bffa6bfec6bfdd6,
        0xbfcf6bfc06bfb26bfa36bf956bf876bf786bf6a6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf086befa6beed6bedf6bed16bec46beb66bea96be9b6be8e6be816be7,
        0x46be666be596be4c6be3f6be326be256be186be0c6bdff6bdf26bde56bdd96bd,
        0xcc6bdc06bdb36bda76bd9a6bd8e6bd826bd766bd6a6bd5d6bd516bd456bd3a6b,
        0xd2e6bd226bd166bd0a6bcff6bcf36bce76bcdc6bcd06bcc56bcba6bcae6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc356bc2b6bc206bc15,
        0x6bc0b6bc006bbf66bbec6bbe16bbd76bbcd6bbc36bbb96bbaf6bba46bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb566bb4d6bb436bb3a6bb306bb276bb1e6bb,
        0x156bb0b6bb026baf96baf06bae76bade6bad56bacd6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba1f6ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b8696b8666b8636b85f6b85c6b8596b8566b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 208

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
        checkHeight grid (reachTick 142 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 208 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 208 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 208 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 208 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 208 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 208 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P208
