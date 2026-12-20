import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7c47c7137c5f57c4757c2a27c0927be447bbd57b9487b6a87b3fd7b15,
        0x37aeaa7ac057a9677a6d67a4517a1da79f7079d1279ac479885796537942d792,
        0x167900c78e0e78c1c78a357885a7868b784c67830a7815a77fb177e1277c7c77,
        0xaee77969777ea77674775047739d7723b770e076f8b76e3d76cf476bb176a737,
        0x693b76808766da765b17648c7636c76250761397602675f1775e0c75d0475c00,
        0x75b0075a047590a758157572275632755467545d7537675293751b2750d374ff,
        0x874f1f74e4974d7574ca374bd474b0774a3d74974748ae747ea7472874668745,
        0xaa744ee744347437c742c5742117415e740ad73ffd73f5073ea373df973d5073,
        0xca973c0373b5e73abb73a1a7397a738db7383e737a2737077366d735d57353e7,
        0x34a97341473381732ef7325e731cf73140730b27302672f9b72f1072e8772dff,
        0x72d7872cf272c6c72be872b6572ae272a61729e072961728e272864727e77276,
        0xb726f072675725fc725837250b724937241d723a772332722be7224b721d8721,
        0x66720f5720847201471fa571f3771ec971e5c71def71d8371d1871cad71c4371,
        0xbda71b7171b0971aa271a3b719d57196f7190a718a571841717dd7177b717187,
        0x16b671655715f47159471534714d57147671418713ba7135d71300712a471248,
        0x711ed7119271138710de710847102b70fd370f7a70f2370ecb70e7570e1e70dc,
        0x870d7370d1d70cc970c7470c2070bcd70b7a70b2770ad570a8370a31709e0709,
        0x8f7093f708ee7089f7084f70800707b27076370716706c87067b7062e705e170,
        0x59570549704fe704b2704677041d703d3703897033f702f6702ad702647021c7,
        0x01d47018c70144700fd700b6700707002a6ffe36ff9e6ff586ff136fece6fe8a,
        0x6fe456fe016fdbe6fd7a6fd376fcf46fcb16fc6f6fc2d6fbeb6fba96fb686fb2,
        0x76fae66faa56fa656fa256f9e56f9a56f9666f9276f8e86f8a96f86b6f82c6f7,
        0xee6f7b16f7736f7366f6f96f6bc6f6806f6436f6076f5cb6f58f6f5546f5196f,
        0x4dd6f4a36f4686f42e6f3f36f3b96f3806f3466f30d6f2d36f29a6f2626f2296,
        0xf1f16f1b86f1806f1496f1116f0da6f0a26f06b6f0356effe6efc86ef916ef5b,
        0x6ef256eef06eeba6ee856ee4f6ee1a6ede66edb16ed7d6ed486ed146ece06eca,
        0xd6ec796ec456ec126ebdf6ebac6eb7a6eb476eb156eae26eab06ea7e6ea4d6ea,
        0x1b6e9e96e9b86e9876e9566e9256e8f56e8c46e8946e8646e8346e8046e7d46e,
        0x7a46e7756e7466e7176e6e86e6b96e68a6e65c6e62d6e5ff6e5d16e5a36e5756,
        0xe5486e51a6e4ed6e4bf6e4926e4656e4386e40c6e3df6e3b36e3876e35a6e32e,
        0x6e3026e2d76e2ab6e2806e2546e2296e1fe6e1d36e1a86e17e6e1536e1296e0f,
        0xe6e0d46e0aa6e0806e0566e02c6e0036dfd96dfb06df876df5e6df356df0c6de,
        0xe36debb6de926de6a6de426de1a6ddf26ddca6dda26dd7a6dd536dd2b6dd046d,
        0xcdd6dcb66dc8f6dc686dc416dc1b6dbf46dbce6dba76db816db5b6db356db0f6,
        0xdae96dac46da9e6da796da546da2e6da096d9e46d9bf6d99b6d9766d9516d92d,
        0x6d9086d8e46d8c06d89c6d8786d8546d8306d80d6d7e96d7c66d7a26d77f6d75,
        0xc6d7396d7166d6f36d6d06d6ad6d68b6d6686d6466d6246d6026d5df6d5bd6d5,
        0x9c6d57a6d5586d5366d5156d4f36d4d26d4b16d4906d46f6d44e6d42d6d40c6d,
        0x3eb6d3cb6d3aa6d38a6d3696d3496d3296d3096d2e96d2c96d2a96d2896d26a6,
        0xd24a6d22b6d20b6d1ec6d1cd6d1ae6d18f6d1706d1516d1326d1136d0f56d0d6,
        0x6d0b86d09a6d07b6d05d6d03f6d0216d0036cfe56cfc76cfaa6cf8c6cf6e6cf5,
        0x16cf346cf166cef96cedc6cebf6cea26ce856ce686ce4c6ce2f6ce126cdf66cd,
        0xd96cdbd6cda16cd856cd686cd4c6cd316cd156ccf96ccdd6ccc16cca66cc8a6c,
        0xc6f6cc546cc386cc1d6cc026cbe76cbcc6cbb16cb966cb7c6cb616cb466cb2c6,
        0xcb116caf76cadd6cac26caa86ca8e6ca746ca5a6ca406ca266ca0d6c9f36c9d9,
        0x6c9c06c9a66c98d6c9746c95a6c9416c9286c90f6c8f66c8dd6c8c46c8ac6c89,
        0x36c87a6c8626c8496c8316c8196c8006c7e86c7d06c7b86c7a06c7886c7706c7,
        0x586c7416c7296c7116c6fa6c6e26c6cb6c6b46c69c6c6856c66e6c6576c6406c,
        0x6296c6126c5fb6c5e46c5ce6c5b76c5a16c58a6c5746c55d6c5476c5316c51b6,
        0xc5056c4ee6c4d86c4c36c4ad6c4976c4816c46c6c4566c4406c42b6c4166c400,
        0x6c3eb6c3d66c3c06c3ab6c3966c3816c36c6c3586c3436c32e6c3196c3056c2f,
        0x06c2dc6c2c76c2b36c29f6c28a6c2766c2626c24e6c23a6c2266c2126c1fe6c1,
        0xeb6c1d76c1c36c1b06c19c6c1896c1756c1626c14f6c13b6c1286c1156c1026c,
        0x0ef6c0dc6c0c96c0b66c0a46c0916c07e6c06c6c0596c0476c0346c0226c0106,
        0xbffd6bfeb6bfd96bfc76bfb56bfa36bf916bf7f6bf6e6bf5c6bf4a6bf386bf27,
        0x6bf156bf046bef36bee16bed06bebf6beae6be9d6be8b6be7a6be6a6be596be4,
        0x86be376be266be166be056bdf56bde46bdd46bdc36bdb36bda36bd926bd826bd,
        0x726bd626bd526bd426bd326bd226bd136bd036bcf36bce46bcd46bcc56bcb56b,
        0xca66bc966bc876bc786bc696bc5a6bc4b6bc3c6bc2d6bc1e6bc0f6bc006bbf16,
        0xbbe36bbd46bbc56bbb76bba86bb9a6bb8c6bb7d6bb6f6bb616bb536bb456bb36,
        0x6bb296bb1b6bb0d6baff6baf16bae36bad66bac86baba6baad6baa06ba926ba8,
        0x56ba776ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f56b9e96b9,
        0xdc6b9cf6b9c36b9b66b9aa6b99d6b9916b9856b9796b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90d6b9016b8f56b8ea6b8de6b8d36b8c76b8bc6b8b06,
        0xb8a56b89a6b88f6b8836b8786b86d6b8626b8576b84c6b8426b8376b82c6b821,
        0x6b8176b80c6b8026b7f76b7ed6b7e36b7d86b7ce6b7c46b7ba6b7af6b7a56b79,
        0xb6b7916b7886b77e6b7746b76a6b7616b7576b74d6b7446b73a6b7316b7286b7,
        0x1e6b7156b70c6b7036b6f96b6f06b6e76b6de6b6d66b6cd6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6676b65e6b6566b64e6b6466,
        0xb63e6b6366b62f6b6276b61f6b6176b6106b6086b6016b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x96b5826b57b6b5756b56f6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43b6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7e27c76b7c6837c5337c3887c1967bf667bd067ba877b7f17b54b7b2a17aff,
        0x77ad507aaaf7a8187a58d7a30f7a09f79e3b79be6799a0797677953c7931d791,
        0x0d78f0978d1178b25789457876f785a5783e57822f7808377edf77d4577bb377,
        0xa29778a77772d775ba7744f772ea7718c7703476ee276d9776c5176b11769d67,
        0x68a076770766447651d763fb762dd761c4760ae75f9d75e9075d8775c8175b7f,
        0x75a81759867588f7579a756a9755bb754d1753e97530475221751427506574f8,
        0xb74eb374dde74d0b74c3b74b6d74aa2749d8749117484c74789746c874609745,
        0x4c74491743d8743207426b741b7741057405573fa673ef973e4e73da473cfc73,
        0xc5573bb073b0c73a6a739c97392a7388c737ef73754736ba736217358a734f37,
        0x345e733cb73338732a67321673187730f97306c72fe072f5572ecb72e4372dbb,
        0x72d3472caf72c2a72ba672b2372aa172a20729a072921728a372825727a97272,
        0xd726b272638725bf72546724cf72458723e27236d722f872284722117219f721,
        0x2d720bc7204c71fdc71f6e71eff71e9271e2571db971d4d71ce371c7871c0f71,
        0xba671b3d71ad571a6e71a08719a27193c718d7718737180f717ac71749716e77,
        0x168671624715c47156471504714a571447713e97138c7132e712d2712767121a,
        0x711bf711657110a710b17105870fff70fa670f4e70ef770ea070e4970df370d9,
        0xd70d4870cf370c9e70c4a70bf770ba370b5070afe70aac70a5a70a08709b7709,
        0x6770916708c77087770828707d97078b7073c706ef706a17065470607705bb70,
        0x56f70523704d87048d70442703f8703ae703647031a702d17028870240701f87,
        0x01b07016870121700da700937004d700066ffc16ff7b6ff366fef16feac6fe68,
        0x6fe236fde06fd9c6fd596fd156fcd36fc906fc4e6fc0c6fbca6fb896fb476fb0,
        0x66fac66fa856fa456fa056f9c56f9856f9466f9076f8c86f88a6f84c6f80d6f7,
        0xd06f7926f7556f7176f6da6f69e6f6616f6256f5e96f5ad6f5726f5366f4fb6f,
        0x4c06f4856f44b6f4106f3d66f39c6f3636f3296f2f06f2b76f27e6f2456f20d6,
        0xf1d56f19c6f1656f12d6f0f56f0be6f0876f0506f0196efe36efac6ef766ef40,
        0x6ef0a6eed56ee9f6ee6a6ee356ee006edcb6ed976ed626ed2e6ecfa6ecc66ec9,
        0x36ec5f6ec2c6ebf96ebc66eb936eb606eb2e6eafb6eac96ea976ea656ea346ea,
        0x026e9d16e9a06e96f6e93e6e90d6e8dc6e8ac6e87c6e84c6e81c6e7ec6e7bc6e,
        0x78d6e75d6e72e6e6ff6e6d06e6a26e6736e6446e6166e5e86e5ba6e58c6e55e6,
        0xe5316e5036e4d66e4a96e47c6e44f6e4226e3f56e3c96e39d6e3706e3446e318,
        0x6e2ed6e2c16e2956e26a6e23f6e2146e1e96e1be6e1936e1686e13e6e1136e0e,
        0x96e0bf6e0956e06b6e0416e0186dfee6dfc56df9c6df726df496df206def86de,
        0xcf6dea76de7e6de566de2e6de066ddde6ddb66dd8e6dd676dd3f6dd186dcf06d,
        0xcc96dca26dc7b6dc556dc2e6dc076dbe16dbba6db946db6e6db486db226dafc6,
        0xdad76dab16da8c6da666da416da1c6d9f76d9d26d9ad6d9886d9646d93f6d91b,
        0x6d8f66d8d26d8ae6d88a6d8666d8426d81e6d7fb6d7d76d7b46d7916d76d6d74,
        0xa6d7276d7046d6e26d6bf6d69c6d67a6d6576d6356d6136d5f06d5ce6d5ac6d5,
        0x8b6d5696d5476d5266d5046d4e36d4c16d4a06d47f6d45e6d43d6d41c6d3fc6d,
        0x3db6d3ba6d39a6d3796d3596d3396d3196d2f96d2d96d2b96d2996d27a6d25a6,
        0xd23a6d21b6d1fc6d1dc6d1bd6d19e6d17f6d1606d1426d1236d1046d0e66d0c7,
        0x6d0a96d08a6d06c6d04e6d0306d0126cff46cfd66cfb86cf9b6cf7d6cf606cf4,
        0x26cf256cf086ceeb6cecd6ceb06ce946ce776ce5a6ce3d6ce216ce046cde86cd,
        0xcb6cdaf6cd936cd776cd5a6cd3e6cd236cd076cceb6cccf6ccb46cc986cc7d6c,
        0xc616cc466cc2b6cc106cbf46cbd96cbbf6cba46cb896cb6e6cb546cb396cb1e6,
        0xcb046caea6cacf6cab56ca9b6ca816ca676ca4d6ca336ca196ca006c9e66c9cd,
        0x6c9b36c99a6c9806c9676c94e6c9356c91c6c9036c8ea6c8d16c8b86c89f6c88,
        0x76c86e6c8566c83d6c8256c80c6c7f46c7dc6c7c46c7ac6c7946c77c6c7646c7,
        0x4c6c7356c71d6c7066c6ee6c6d76c6bf6c6a86c6916c6796c6626c64b6c6346c,
        0x61d6c6076c5f06c5d96c5c26c5ac6c5956c57f6c5686c5526c53c6c5266c5106,
        0xc4f96c4e36c4ce6c4b86c4a26c48c6c4766c4616c44b6c4366c4206c40b6c3f6,
        0x6c3e06c3cb6c3b66c3a16c38c6c3776c3626c34d6c3386c3246c30f6c2fb6c2e,
        0x66c2d26c2bd6c2a96c2956c2806c26c6c2586c2446c2306c21c6c2086c1f46c1,
        0xe16c1cd6c1b96c1a66c1926c17f6c16c6c1586c1456c1326c11f6c10c6c0f96c,
        0x0e66c0d36c0c06c0ad6c09a6c0886c0756c0626c0506c03d6c02b6c0196c0076,
        0xbff46bfe26bfd06bfbe6bfac6bf9a6bf886bf766bf656bf536bf416bf306bf1e,
        0x6bf0d6befb6beea6bed96bec76beb66bea56be946be836be726be616be506be3,
        0xf6be2f6be1e6be0d6bdfd6bdec6bddc6bdcb6bdbb6bdab6bd9b6bd8a6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2a6bd1b6bd0b6bcfb6bceb6bcdc6bccc6bcbd6bcad6b,
        0xc9e6bc8f6bc806bc706bc616bc526bc436bc346bc256bc166bc076bbf96bbea6,
        0xbbdb6bbcd6bbbe6bbb06bba16bb936bb846bb766bb686bb5a6bb4c6bb3e6bb2f,
        0x6bb226bb146bb066baf86baea6badc6bacf6bac16bab46baa66ba996ba8b6ba7,
        0xe6ba716ba646ba566ba496ba3c6ba2f6ba226ba156ba096b9fc6b9ef6b9e26b9,
        0xd66b9c96b9bd6b9b06b9a46b9976b98b6b97f6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9136b9076b8fb6b8ef6b8e46b8d86b8cd6b8c16b8b66b8ab6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8326b8276b81c,
        0x6b8126b8076b7fd6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b56b7aa6b7a06b79,
        0x66b78d6b7836b7796b76f6b7656b75c6b7526b7496b73f6b7366b72c6b7236b7,
        0x1a6b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6c06b6b76b6ae6b,
        0x6a66b69d6b6946b68c6b6846b67b6b6736b66b6b6636b65a6b6526b64a6b6426,
        0xb63a6b6326b62b6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5936b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50d6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 210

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
        checkHeight grid (reachTick 141 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 210 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 210 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 210 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 210 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P210
