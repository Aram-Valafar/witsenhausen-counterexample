import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3ef7a3bc7a3677a2f27a25d7a1ae7a0e179ffd79f0279df279ccf79b9,
        0xd79a5d79911797ba7965c794f67938d7921e790ad78f3a78dc778c5378ae0789,
        0x6e787fe7869078525783bc78257780f577f9777e3c77ce677b9277a43778f977,
        0x7b17766f7752f773f4772bd7718b7705b76f3076e0876ce576bc576aa9769907,
        0x687b767697665c76551764497634576244761467604b75f5375e5f75d6d75c7e,
        0x75b9175aa8759c1758dd757fb7571c7563f755657548d753b8752e4752137514,
        0x57507874fad74ee574e1f74d5a74c9874bd874b1974a5c749a2748e974831747,
        0x7c746c87461674565744b7744097435e742b37420b74164740be7401a73f7773,
        0xed573e3573d9673cf973c5d73bc273b2973a90739f973963738cf7383b737a97,
        0x371873687735f87356b734de73452733c77333d732b57322d731a6731217309c,
        0x7301872f9572f1372e9272e1272d9372d1472c9772c1a72b9e72b2372aa972a2,
        0xf729b77293f728c872851727dc72767726f3726807260d7259b7252a724ba724,
        0x4a723db7236c722ff7229172225721b97214e720e37207a7201071fa771f3f71,
        0xed871e7171e0b71da571d4071cdb71c7771c1371bb171b4e71aec71a8b71a2a7,
        0x19ca7196a7190b718ac7184e717f07179271736716d97167d71622715c77156d,
        0x71513714b97146071407713af7135771300712a971253711fd711a771152710f,
        0xd710a8710547100170fae70f5b70f0870eb670e6470e1370dc270d7270d2270c,
        0xd270c8270c3370be470b9670b4870afa70aad70a6070a13709c77097b7092f70,
        0x8e4708997084e70804707ba7077070727706de706957064d70605705bd705757,
        0x052e704e7704a07045a70414703ce7038970343702fe702ba7027570231701ed,
        0x701aa7016770123700e17009e7005c7001a6ffd86ff976ff566ff156fed46fe9,
        0x46fe536fe136fdd46fd946fd556fd166fcd76fc996fc5a6fc1c6fbdf6fba16fb,
        0x646fb276faea6faad6fa706fa346f9f86f9bc6f9816f9466f90a6f8d06f8956f,
        0x85a6f8206f7e66f7ac6f7726f7396f7006f6c76f68e6f6556f61d6f5e56f5ac6,
        0xf5756f53d6f5066f4ce6f4976f4606f42a6f3f36f3bd6f3876f3516f31b6f2e5,
        0x6f2b06f27b6f2466f2116f1dc6f1a76f1736f13f6f10b6f0d76f0a46f0706f03,
        0xd6f00a6efd76efa46ef716ef3f6ef0d6eeda6eea86ee776ee456ee136ede26ed,
        0xb16ed806ed4f6ed1e6ecee6ecbe6ec8d6ec5d6ec2d6ebfe6ebce6eb9f6eb6f6e,
        0xb406eb116eae26eab36ea856ea566ea286e9fa6e9cc6e99e6e9706e9436e9166,
        0xe8e86e8bb6e88e6e8616e8346e8086e7db6e7af6e7836e7576e72b6e6ff6e6d4,
        0x6e6a86e67d6e6516e6266e5fb6e5d06e5a66e57b6e5516e5266e4fc6e4d26e4a,
        0x86e47e6e4546e42b6e4016e3d86e3af6e3866e35d6e3346e30b6e2e26e2ba6e2,
        0x926e2696e2416e2196e1f16e1c96e1a26e17a6e1536e12b6e1046e0dd6e0b66e,
        0x08f6e0686e0426e01b6dff56dfce6dfa86df826df5c6df366df106deeb6dec56,
        0xdea06de7a6de556de306de0b6dde66ddc16dd9d6dd786dd536dd2f6dd0b6dce7,
        0x6dcc26dc9f6dc7b6dc576dc336dc106dbec6dbc96dba56db826db5f6db3c6db1,
        0x96daf66dad46dab16da8f6da6c6da4a6da286da066d9e46d9c26d9a06d97e6d9,
        0x5c6d93b6d9196d8f86d8d76d8b66d8946d8736d8536d8326d8116d7f06d7d06d,
        0x7af6d78f6d76f6d74f6d72e6d70e6d6ef6d6cf6d6af6d68f6d6706d6506d6316,
        0xd6126d5f26d5d36d5b46d5956d5766d5586d5396d51a6d4fc6d4dd6d4bf6d4a0,
        0x6d4826d4646d4466d4286d40a6d3ec6d3cf6d3b16d3946d3766d3596d33b6d31,
        0xe6d3016d2e46d2c76d2aa6d28d6d2706d2546d2376d21b6d1fe6d1e26d1c66d1,
        0xa96d18d6d1716d1556d1396d11d6d1026d0e66d0ca6d0af6d0936d0786d05d6d,
        0x0426d0266d00b6cff06cfd56cfbb6cfa06cf856cf6a6cf506cf356cf1b6cf016,
        0xcee66cecc6ceb26ce986ce7e6ce646ce4a6ce316ce176cdfd6cde46cdca6cdb1,
        0x6cd986cd7e6cd656cd4c6cd336cd1a6cd016cce86cccf6ccb76cc9e6cc856cc6,
        0xd6cc556cc3c6cc246cc0c6cbf36cbdb6cbc36cbab6cb936cb7c6cb646cb4c6cb,
        0x356cb1d6cb056caee6cad76cabf6caa86ca916ca7a6ca636ca4c6ca356ca1e6c,
        0xa076c9f16c9da6c9c36c9ad6c9966c9806c96a6c9536c93d6c9276c9116c8fb6,
        0xc8e56c8cf6c8b96c8a46c88e6c8786c8636c84d6c8386c8226c80d6c7f86c7e3,
        0x6c7ce6c7b86c7a36c78f6c77a6c7656c7506c73b6c7276c7126c6fe6c6e96c6d,
        0x56c6c06c6ac6c6986c6846c6706c65c6c6486c6346c6206c60c6c5f86c5e56c5,
        0xd16c5bd6c5aa6c5966c5836c5706c55c6c5496c5366c5236c5106c4fd6c4ea6c,
        0x4d76c4c46c4b26c49f6c48c6c47a6c4676c4556c4426c4306c41e6c40c6c3f96,
        0xc3e76c3d56c3c36c3b16c39f6c38e6c37c6c36a6c3586c3476c3356c3246c312,
        0x6c3016c2f06c2de6c2cd6c2bc6c2ab6c29a6c2896c2786c2676c2566c2466c23,
        0x56c2246c2146c2036c1f36c1e26c1d26c1c26c1b16c1a16c1916c1816c1716c1,
        0x616c1516c1416c1316c1216c1126c1026c0f26c0e36c0d36c0c46c0b46c0a56c,
        0x0966c0876c0776c0686c0596c04a6c03b6c02c6c01e6c00f6c0006bff16bfe36,
        0xbfd46bfc66bfb76bfa96bf9a6bf8c6bf7e6bf706bf616bf536bf456bf376bf29,
        0x6bf1b6bf0e6bf006bef26bee46bed76bec96bebc6beae6bea16be936be866be7,
        0x96be6c6be5e6be516be446be376be2a6be1d6be116be046bdf76bdea6bdde6bd,
        0xd16bdc56bdb86bdac6bd9f6bd936bd876bd7b6bd6e6bd626bd566bd4a6bd3e6b,
        0xd326bd276bd1b6bd0f6bd036bcf86bcec6bce16bcd56bcca6bcbe6bcb36bca86,
        0xbc9d6bc916bc866bc7b6bc706bc656bc5a6bc4f6bc456bc3a6bc2f6bc256bc1a,
        0x6bc0f6bc056bbfa6bbf06bbe66bbdb6bbd16bbc76bbbd6bbb36bba96bb9f6bb9,
        0x56bb8b6bb816bb776bb6e6bb646bb5a6bb516bb476bb3e6bb346bb2b6bb226bb,
        0x186bb0f6bb066bafd6baf46baeb6bae26bad96bad06bac86babf6bab66baae6b,
        0xaa56ba9c6ba946ba8c6ba836ba7b6ba736ba6a6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba326ba2b6ba236ba1b6ba136ba0c6ba046b9fd6b9f56b9ee6b9e76b9df,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a06b99a6b9936b98c6b98,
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
        0x7a3f77a3d57a3917a32c7a2a77a2057a1477a06e79f7f79e7979d5f79c3479af,
        0xc799b57986379709795a77943f792d37916378ff178e7e78d0b78b9878a25788,
        0xb478745785d97846f78308781a47804477ee877d8f77c3a77ae97799c7785377,
        0x70e775ce774907735777223770f276fc476e9b76d7676c5476b3676a1b769047,
        0x67f1766e1765d5764cc763c6762c3761c4760c875fce75ed875de575cf475c07,
        0x75b1c75a337594e7586b7578a756ad755d1754f8754227534d7527b751ab750d,
        0xe7501274f4974e8174dbc74cf974c3774b7874aba749ff749457488c747d6747,
        0x227466f745bd7450e7445f743b3743087425f741b7741107406b73fc873f2673,
        0xe8573de573d4773cab73c0f73b7573adc73a44739ae7391973885737f2737607,
        0x36cf73640735b173524734987340c73382732f973271731e973163730de7305a,
        0x72fd672f5472ed272e5272dd272d5372cd572c5872bdc72b6072ae672a6c729f,
        0x37297b729037288c72817727a17272d726b972646725d472563724f272482724,
        0x12723a372335722c87225b721ef7218372119720ae7204571fdc71f7371f0c71,
        0xea471e3e71dd871d7271d0d71ca971c4571be271b7f71b1d71abb71a5a719fa7,
        0x199a7193a718db7187d7181f717c17176471707716ab71650715f47159a71540,
        0x714e67148c71434713db713837132c712d47127e71227711d27117c71127710d,
        0x37107e7102a70fd770f8470f3170edf70e8d70e3c70deb70d9a70d4a70cfa70c,
        0xaa70c5b70c0c70bbd70b6f70b2170ad470a8670a3a709ed709a1709557090a70,
        0x8bf7087470829707df707957074c70702706b97067170629705e170599705517,
        0x050a704c47047d70437703f1703ab7036670321702dc70297702537020f701cc,
        0x701887014570102700bf7007d7003b6fff96ffb76ff766ff356fef46feb46fe7,
        0x36fe336fdf36fdb46fd746fd356fcf76fcb86fc796fc3b6fbfd6fbc06fb826fb,
        0x456fb086facb6fa8f6fa526fa166f9da6f99f6f9636f9286f8ed6f8b26f8786f,
        0x83d6f8036f7c96f78f6f7566f71c6f6e36f6aa6f6726f6396f6016f5c86f5916,
        0xf5596f5216f4ea6f4b36f47c6f4456f40e6f3d86f3a26f36c6f3366f3006f2cb,
        0x6f2956f2606f22b6f1f66f1c26f18d6f1596f1256f0f16f0bd6f08a6f0566f02,
        0x36eff06efbd6ef8b6ef586ef266eef36eec16ee8f6ee5e6ee2c6edfb6edca6ed,
        0x986ed686ed376ed066ecd66eca56ec756ec456ec156ebe66ebb66eb876eb586e,
        0xb296eafa6eacb6ea9c6ea6e6ea3f6ea116e9e36e9b56e9876e95a6e92c6e8ff6,
        0xe8d26e8a56e8786e84b6e81e6e7f26e7c56e7996e76d6e7416e7156e6e96e6be,
        0x6e6926e6676e63c6e6116e5e66e5bb6e5906e5666e53b6e5116e4e76e4bd6e49,
        0x36e4696e4406e4166e3ed6e3c36e39a6e3716e3486e31f6e2f76e2ce6e2a66e2,
        0x7d6e2556e22d6e2056e1dd6e1b66e18e6e1666e13f6e1186e0f16e0ca6e0a36e,
        0x07c6e0556e02e6e0086dfe26dfbb6df956df6f6df496df236defe6ded86deb26,
        0xde8d6de686de436de1e6ddf96ddd46ddaf6dd8a6dd666dd416dd1d6dcf96dcd5,
        0x6dcb06dc8d6dc696dc456dc216dbfe6dbda6dbb76db946db716db4e6db2b6db0,
        0x86dae56dac26daa06da7d6da5b6da396da176d9f56d9d36d9b16d98f6d96d6d9,
        0x4c6d92a6d9096d8e76d8c66d8a56d8846d8636d8426d8216d8016d7e06d7c06d,
        0x79f6d77f6d75f6d73f6d71e6d6ff6d6df6d6bf6d69f6d6806d6606d6416d6216,
        0xd6026d5e36d5c46d5a56d5866d5676d5486d5296d50b6d4ec6d4ce6d4b06d491,
        0x6d4736d4556d4376d4196d3fb6d3de6d3c06d3a26d3856d3676d34a6d32d6d31,
        0x06d2f26d2d56d2b86d29c6d27f6d2626d2456d2296d20c6d1f06d1d46d1b76d1,
        0x9b6d17f6d1636d1476d12b6d1106d0f46d0d86d0bd6d0a16d0866d06a6d04f6d,
        0x0346d0196cffe6cfe36cfc86cfad6cf926cf786cf5d6cf436cf286cf0e6cef46,
        0xced96cebf6cea56ce8b6ce716ce576ce3d6ce246ce0a6cdf16cdd76cdbe6cda4,
        0x6cd8b6cd726cd596cd3f6cd266cd0d6ccf56ccdc6ccc36ccaa6cc926cc796cc6,
        0x16cc486cc306cc186cc006cbe76cbcf6cbb76cb9f6cb886cb706cb586cb406cb,
        0x296cb116cafa6cae26cacb6cab46ca9d6ca856ca6e6ca576ca406ca2a6ca136c,
        0x9fc6c9e56c9cf6c9b86c9a26c98b6c9756c95f6c9486c9326c91c6c9066c8f06,
        0xc8da6c8c46c8af6c8996c8836c86e6c8586c8436c82d6c8186c8026c7ed6c7d8,
        0x6c7c36c7ae6c7996c7846c76f6c75a6c7466c7316c71c6c7086c6f36c6df6c6c,
        0xb6c6b66c6a26c68e6c67a6c6666c6526c63e6c62a6c6166c6026c5ee6c5db6c5,
        0xc76c5b46c5a06c58d6c5796c5666c5536c5406c52d6c51a6c5076c4f46c4e16c,
        0x4ce6c4bb6c4a86c4966c4836c4716c45e6c44c6c4396c4276c4156c4036c3f06,
        0xc3de6c3cc6c3ba6c3a86c3976c3856c3736c3616c3506c33e6c32d6c31b6c30a,
        0x6c2f86c2e76c2d66c2c56c2b46c2a36c2916c2816c2706c25f6c24e6c23d6c22,
        0xd6c21c6c20b6c1fb6c1ea6c1da6c1ca6c1b96c1a96c1996c1896c1796c1696c1,
        0x596c1496c1396c1296c11a6c10a6c0fa6c0eb6c0db6c0cc6c0bc6c0ad6c09e6c,
        0x08e6c07f6c0706c0616c0526c0436c0346c0256c0166c0076bff96bfea6bfdb6,
        0xbfcd6bfbe6bfb06bfa16bf936bf856bf776bf686bf5a6bf4c6bf3e6bf306bf22,
        0x6bf146bf076bef96beeb6bede6bed06bec26beb56bea76be9a6be8d6be7f6be7,
        0x26be656be586be4b6be3e6be316be246be176be0a6bdfd6bdf16bde46bdd76bd,
        0xcb6bdbe6bdb26bda66bd996bd8d6bd816bd756bd686bd5c6bd506bd446bd386b,
        0xd2d6bd216bd156bd096bcfe6bcf26bce66bcdb6bccf6bcc46bcb96bcad6bca26,
        0xbc976bc8c6bc816bc766bc6b6bc606bc556bc4a6bc3f6bc356bc2a6bc1f6bc15,
        0x6bc0a6bc006bbf56bbeb6bbe16bbd66bbcc6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb866bb7c6bb726bb696bb5f6bb566bb4c6bb436bb396bb306bb266bb1d6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac36baba6bab26baa96b,
        0xaa16ba986ba906ba876ba7f6ba776ba6e6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2e6ba276ba1f6ba176ba106ba086ba016b9f96b9f26b9ea6b9e36b9dc,
        0x6b9d56b9ce6b9c66b9bf6b9b86b9b26b9ab6b9a46b99d6b9966b9906b9896b98,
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

private def grid := tile 142 201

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
        checkHeight grid (reachTick 142 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 201 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 201 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 201 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 201 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 201 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 201 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P201
