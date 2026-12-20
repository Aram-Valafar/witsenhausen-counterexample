import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfb27cecd7cd5e7cb787c9307c6a77c3dd7c0f77bdfa7baf17b7e67b4e,
        0x67b1ed7af017ac247a95b7a6a27a3fd7a16a79ee779c7879a1b797cd7958f793,
        0x617914378f3178d2f78b387894f78772785a1783da7821f7806c77ec477d2677,
        0xb9077a037787e777017758c7741f772b87715876ffe76eac76d5f76c1876ad67,
        0x699b768647673376607764df763bd7629e761857606f75f5e75e5075d4775c41,
        0x75b3f75a41759467584e7575a756697557b75491753a9752c4751e2751027502,
        0x674f4c74e7474d9f74ccd74bfd74b2f74a647499a748d47480f7474c7468b745,
        0xcd74510744557439c742e5742307417c740cb7401a73f6c73ebf73e1473d6b73,
        0xcc373c1d73b7873ad473a3273992738f373855737b97371d73684735eb735547,
        0x34be73429733967330373272731e273153730c57303972fad72f2272e9972e10,
        0x72d8972d0372c7d72bf972b7572af272a71729f072970728f172873727f67277,
        0xa726fe726837260a7259072518724a17242a723b47233f722cb72257721e4721,
        0x7272101720907202071fb171f4271ed471e6771dfa71d8e71d2371cb871c4e71,
        0xbe571b7c71b1471aac71a45719de7197971913718af7184a717e771784717217,
        0x16bf7165e715fd7159d7153d714de7147f71420713c37136571308712ac71250,
        0x711f57119a7113f710e57108c7103370fda70f8270f2a70ed370e7c70e2570dc,
        0xf70d7a70d2470cd070c7b70c2770bd470b8070b2e70adb70a8970a37709e6709,
        0x9570945708f5708a57085570806707b8707697071b706ce7068070633705e770,
        0x59b7054f70503704b87046d70422703d87038e70344702fb702b270269702217,
        0x01d9701917014970102700bb700757002e6ffe86ffa26ff5d6ff186fed36fe8e,
        0x6fe4a6fe066fdc26fd7f6fd3b6fcf86fcb66fc736fc316fbef6fbad6fb6c6fb2,
        0xb6faea6faa96fa696fa296f9e96f9a96f96a6f92b6f8ec6f8ad6f86e6f8306f7,
        0xf26f7b46f7776f73a6f6fd6f6c06f6836f6476f60a6f5cf6f5936f5576f51c6f,
        0x4e16f4a66f46b6f4316f3f76f3bd6f3836f3496f3106f2d76f29e6f2656f22c6,
        0xf1f46f1bc6f1846f14c6f1146f0dd6f0a56f06e6f0386f0016efca6ef946ef5e,
        0x6ef286eef26eebd6ee876ee526ee1d6ede86edb46ed7f6ed4b6ed176ece36eca,
        0xf6ec7b6ec486ec156ebe26ebaf6eb7c6eb496eb176eae56eab36ea816ea4f6ea,
        0x1d6e9ec6e9bb6e9896e9586e9286e8f76e8c66e8966e8666e8366e8066e7d66e,
        0x7a76e7776e7486e7196e6ea6e6bb6e68c6e65e6e62f6e6016e5d36e5a56e5776,
        0xe54a6e51c6e4ef6e4c16e4946e4676e43a6e40e6e3e16e3b56e3886e35c6e330,
        0x6e3046e2d96e2ad6e2816e2566e22b6e2006e1d56e1aa6e17f6e1556e12a6e10,
        0x06e0d66e0ac6e0826e0586e02e6e0056dfdb6dfb26df896df606df376df0e6de,
        0xe56debc6de946de6c6de436de1b6ddf36ddcb6dda36dd7c6dd546dd2d6dd066d,
        0xcde6dcb76dc906dc696dc436dc1c6dbf56dbcf6dba96db836db5c6db366db116,
        0xdaeb6dac56daa06da7a6da556da306da0b6d9e66d9c16d99c6d9776d9536d92e,
        0x6d90a6d8e56d8c16d89d6d8796d8556d8326d80e6d7ea6d7c76d7a36d7806d75,
        0xd6d73a6d7176d6f46d6d16d6af6d68c6d66a6d6476d6256d6036d5e16d5bf6d5,
        0x9d6d57b6d5596d5376d5166d4f46d4d36d4b26d4916d4706d44f6d42e6d40d6d,
        0x3ec6d3cc6d3ab6d38b6d36a6d34a6d32a6d30a6d2ea6d2ca6d2aa6d28a6d26b6,
        0xd24b6d22c6d20c6d1ed6d1ce6d1af6d1906d1716d1526d1336d1146d0f66d0d7,
        0x6d0b96d09a6d07c6d05e6d0406d0226d0046cfe66cfc86cfaa6cf8d6cf6f6cf5,
        0x26cf346cf176cefa6cedd6cec06cea36ce866ce696ce4c6ce306ce136cdf76cd,
        0xda6cdbe6cda26cd856cd696cd4d6cd316cd156ccfa6ccde6ccc26cca76cc8b6c,
        0xc706cc546cc396cc1e6cc036cbe86cbcd6cbb26cb976cb7c6cb626cb476cb2c6,
        0xcb126caf86cadd6cac36caa96ca8f6ca756ca5b6ca416ca276ca0d6c9f46c9da,
        0x6c9c06c9a76c98e6c9746c95b6c9426c9296c9106c8f76c8de6c8c56c8ac6c89,
        0x46c87b6c8626c84a6c8326c8196c8016c7e96c7d16c7b86c7a06c7896c7716c7,
        0x596c7416c7296c7126c6fa6c6e36c6cb6c6b46c69d6c6866c66e6c6576c6406c,
        0x6296c6136c5fc6c5e56c5ce6c5b86c5a16c58b6c5746c55e6c5476c5316c51b6,
        0xc5056c4ef6c4d96c4c36c4ad6c4976c4826c46c6c4566c4416c42b6c4166c401,
        0x6c3eb6c3d66c3c16c3ac6c3976c3826c36d6c3586c3436c32e6c31a6c3056c2f,
        0x16c2dc6c2c86c2b36c29f6c28b6c2776c2626c24e6c23a6c2266c2136c1ff6c1,
        0xeb6c1d76c1c46c1b06c19c6c1896c1766c1626c14f6c13c6c1296c1156c1026c,
        0x0ef6c0dc6c0ca6c0b76c0a46c0916c07f6c06c6c0596c0476c0356c0226c0106,
        0xbffe6bfeb6bfd96bfc76bfb56bfa36bf916bf806bf6e6bf5c6bf4a6bf396bf27,
        0x6bf166bf046bef36bee26bed06bebf6beae6be9d6be8c6be7b6be6a6be596be4,
        0x86be376be276be166be056bdf56bde46bdd46bdc36bdb36bda36bd936bd826bd,
        0x726bd626bd526bd426bd326bd236bd136bd036bcf36bce46bcd46bcc56bcb56b,
        0xca66bc976bc876bc786bc696bc5a6bc4b6bc3c6bc2d6bc1e6bc0f6bc006bbf16,
        0xbbe36bbd46bbc66bbb76bba96bb9a6bb8c6bb7d6bb6f6bb616bb536bb456bb37,
        0x6bb296bb1b6bb0d6baff6baf16bae36bad66bac86babb6baad6baa06ba926ba8,
        0x56ba786ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f56b9e96b9,
        0xdc6b9cf6b9c36b9b66b9aa6b99e6b9916b9856b9796b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9196b90d6b9016b8f56b8ea6b8de6b8d36b8c76b8bc6b8b06,
        0xb8a56b89a6b88f6b8846b8786b86d6b8626b8576b84d6b8426b8376b82c6b822,
        0x6b8176b80c6b8026b7f76b7ed6b7e36b7d86b7ce6b7c46b7ba6b7b06b7a66b79,
        0xc6b7926b7886b77e6b7746b76a6b7616b7576b74d6b7446b73a6b7316b7286b7,
        0x1e6b7156b70c6b7036b6fa6b6f06b6e76b6df6b6d66b6cd6b6c46b6bb6b6b36b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6676b65e6b6566b64e6b6466,
        0xb63e6b6366b62f6b6276b61f6b6176b6106b6086b6016b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d56b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x96b5826b57c6b5756b56f6b5686b5626b55c6b5566b54f6b5496b5436b53d6b5,
        0x376b5316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c36b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4626b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43b6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfd97cf3f7ce147cc677ca4f7c7e57c53a7c2617bf6f7bc6c7b9627b65d7b36,
        0x07b06f7ad8a7aab77a7f77a5487a2ad7a02279da979b44798ef796a979473792,
        0x4d7903678e2c78c3078a407885d78686784ba782f97814377f9677df377c5977,
        0xac77793f777be77645774d47736a77206770a976f5376e0476cba76b7676a377,
        0x68fe767ca7669c765727644d7632c76210760f975fe575ed675dcb75cc375bbf,
        0x75abf759c3758c9757d3756e1755f2755057541c7533675252751717509474fb,
        0x874edf74e0974d3674c6474b9674ac9749ff7493674871747ad746eb7462b745,
        0x6e744b2743f8743407428a741d5741237407273fc373f1573e6a73dbf73d1773,
        0xc6f73bca73b2673a83739e273942738a4738067376b736d0736377359f735097,
        0x3473733df7334c732ba7322a7319a7310c7307f72ff372f6772edd72e5472dcc,
        0x72d4672cc072c3b72bb672b3372ab172a30729b072930728b272834727b77273,
        0xc726c072646725cd72554724dc72465723ef7237a72305722917221e721ab721,
        0x39720c87205871fe871f7971f0b71e9d71e3071dc471d5871ced71c8371c1971,
        0xbb071b4871ae071a7871a12719ab71946718e17187c71819717b571752716f07,
        0x168f7162d715cd7156d7150d714ae7144f713f17139471337712da7127e71222,
        0x711c77116c71112710b87105f7100670fae70f5670efe70ea770e5070dfa70da,
        0x470d4f70cfa70ca570c5170bfd70baa70b5770b0470ab270a6070a0f709be709,
        0x6d7091d708cd7087d7082e707df7079070742706f4706a77065a7060d705c170,
        0x57570529704dd7049270447703fd703b3703697031f702d67028d70245701fd7,
        0x01b57016d70126700df70098700517000b6ffc56ff806ff3a6fef56feb16fe6c,
        0x6fe286fde46fda06fd5d6fd1a6fcd76fc946fc526fc106fbce6fb8d6fb4b6fb0,
        0xa6faca6fa896fa496fa096f9c96f9896f94a6f90b6f8cc6f88e6f84f6f8116f7,
        0xd36f7966f7586f71b6f6de6f6a16f6656f6296f5ec6f5b16f5756f53a6f4fe6f,
        0x4c36f4896f44e6f4146f3da6f3a06f3666f32c6f2f36f2ba6f2816f2486f2106,
        0xf1d86f19f6f1686f1306f0f86f0c16f08a6f0536f01c6efe66efaf6ef796ef43,
        0x6ef0d6eed86eea26ee6d6ee386ee036edce6ed996ed656ed316ecfd6ecc96ec9,
        0x56ec626ec2e6ebfb6ebc86eb956eb636eb306eafe6eacc6ea9a6ea686ea366ea,
        0x056e9d36e9a26e9716e9406e90f6e8df6e8ae6e87e6e84e6e81e6e7ee6e7be6e,
        0x78f6e7606e7306e7016e6d26e6a46e6756e6476e6186e5ea6e5bc6e58e6e5606,
        0xe5336e5056e4d86e4ab6e47e6e4516e4246e3f76e3cb6e39f6e3726e3466e31a,
        0x6e2ee6e2c36e2976e26c6e2406e2156e1ea6e1bf6e1956e16a6e13f6e1156e0e,
        0xb6e0c16e0976e06d6e0436e0196dff06dfc66df9d6df746df4b6df226def96de,
        0xd16dea86de806de576de2f6de076dddf6ddb76dd906dd686dd416dd196dcf26d,
        0xccb6dca46dc7d6dc566dc2f6dc096dbe26dbbc6db966db6f6db496db246dafe6,
        0xdad86dab26da8d6da686da426da1d6d9f86d9d36d9ae6d9896d9656d9406d91c,
        0x6d8f86d8d36d8af6d88b6d8676d8436d8206d7fc6d7d96d7b56d7926d76f6d74,
        0xb6d7286d7066d6e36d6c06d69d6d67b6d6586d6366d6146d5f26d5d06d5ae6d5,
        0x8c6d56a6d5486d5276d5056d4e46d4c36d4a16d4806d45f6d43e6d41d6d3fd6d,
        0x3dc6d3bb6d39b6d37a6d35a6d33a6d31a6d2fa6d2da6d2ba6d29a6d27b6d25b6,
        0xd23b6d21c6d1fd6d1dd6d1be6d19f6d1806d1616d1426d1246d1056d0e66d0c8,
        0x6d0aa6d08b6d06d6d04f6d0316d0136cff56cfd76cfb96cf9c6cf7e6cf616cf4,
        0x36cf266cf096ceeb6cece6ceb16ce946ce776ce5b6ce3e6ce216ce056cde86cd,
        0xcc6cdb06cd936cd776cd5b6cd3f6cd236cd076ccec6ccd06ccb46cc996cc7d6c,
        0xc626cc476cc2b6cc106cbf56cbda6cbbf6cba46cb8a6cb6f6cb546cb3a6cb1f6,
        0xcb056caea6cad06cab66ca9c6ca826ca686ca4e6ca346ca1a6ca006c9e76c9cd,
        0x6c9b46c99a6c9816c9686c94e6c9356c91c6c9036c8ea6c8d16c8b96c8a06c88,
        0x76c86f6c8566c83e6c8256c80d6c7f56c7dd6c7c46c7ac6c7946c77d6c7656c7,
        0x4d6c7356c71e6c7066c6ef6c6d76c6c06c6a86c6916c67a6c6636c64c6c6356c,
        0x61e6c6076c5f06c5da6c5c36c5ac6c5966c57f6c5696c5536c53c6c5266c5106,
        0xc4fa6c4e46c4ce6c4b86c4a26c48d6c4776c4616c44c6c4366c4216c40b6c3f6,
        0x6c3e16c3cb6c3b66c3a16c38c6c3776c3626c34e6c3396c3246c30f6c2fb6c2e,
        0x66c2d26c2be6c2a96c2956c2816c26d6c2586c2446c2306c21d6c2096c1f56c1,
        0xe16c1cd6c1ba6c1a66c1936c17f6c16c6c1596c1456c1326c11f6c10c6c0f96c,
        0x0e66c0d36c0c06c0ad6c09b6c0886c0756c0636c0506c03e6c02b6c0196c0076,
        0xbff56bfe26bfd06bfbe6bfac6bf9a6bf886bf776bf656bf536bf426bf306bf1e,
        0x6bf0d6befc6beea6bed96bec86beb66bea56be946be836be726be616be506be4,
        0x06be2f6be1e6be0e6bdfd6bded6bddc6bdcc6bdbb6bdab6bd9b6bd8b6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2b6bd1b6bd0b6bcfb6bcec6bcdc6bccd6bcbd6bcae6b,
        0xc9e6bc8f6bc806bc716bc616bc526bc436bc346bc256bc166bc086bbf96bbea6,
        0xbbdb6bbcd6bbbe6bbb06bba16bb936bb856bb766bb686bb5a6bb4c6bb3e6bb30,
        0x6bb226bb146bb066baf86baea6badd6bacf6bac16bab46baa66ba996ba8c6ba7,
        0xe6ba716ba646ba576ba496ba3c6ba2f6ba226ba166ba096b9fc6b9ef6b9e26b9,
        0xd66b9c96b9bd6b9b06b9a46b9976b98b6b97f6b9736b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9136b9076b8fb6b8f06b8e46b8d86b8cd6b8c26b8b66b8ab6,
        0xb8a06b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8326b8276b81c,
        0x6b8126b8076b7fd6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b56b7ab6b7a16b79,
        0x76b78d6b7836b7796b76f6b7656b75c6b7526b7496b73f6b7366b72c6b7236b7,
        0x1a6b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6c06b6b76b6ae6b,
        0x6a66b69d6b6956b68c6b6846b67b6b6736b66b6b6636b65a6b6526b64a6b6426,
        0xb63a6b6336b62b6b6236b61b6b6146b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5936b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52f6b5296b5236b51d6b5186b5126b50d6b5076b5026b4fc6b4f76b4f26b,
        0x4ed6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bc6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 212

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
        checkHeight grid (reachTick 141 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 212 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P212
