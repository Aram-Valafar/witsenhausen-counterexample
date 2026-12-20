import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f6793d6793a37935b792ff792927921179180790df7902e78f6f78ea,
        0x478dcc78ce978bfc78b0678a0878904787f9786e8785d4784bc783a078281781,
        0x617804077f1d77dfa77cd677bb277a8f7796e7784c7772d7760e774f1773d677,
        0x2bc771a57708f76f7c76e6b76d5d76c5076b4676a3e769397683676736766377,
        0x653c764437634c76258761667607675f8975e9e75db675cd075bec75b0b75a2b,
        0x7594e758737579a756c4755ef7551c7544c7537e752b1751e77511e7505774f9,
        0x274ecf74e0e74d4f74c9174bd574b1b74a63749ac748f77484374791746e1746,
        0x3274584744d87442e74385742dd7423774192740ef7404d73fac73f0d73e6f73,
        0xdd273d3673c9c73c0373b6b73ad473a3f739aa7391773884737f373763736d47,
        0x3647735ba7352e734a373419733907330973282731fc73177730f37307072fed,
        0x72f6c72eec72e6c72ded72d6f72cf272c7672bfb72b8072b0672a8d72a157299,
        0xe72927728b17283c727c772753726e07266e725fc7258b7251b724ab7243d723,
        0xce72361722f4722877221c721b172146720dc720737200b71fa271f3b71ed471,
        0xe6e71e0871da371d3e71cda71c7771c1471bb171b5071aee71a8d71a2d719cd7,
        0x196e7190f718b171853717f5717997173c716e0716857162a715cf715757151b,
        0x714c27146a71411713b9713627130b712b47125e71208711b37115e71109710b,
        0x5710627100e70fbb70f6970f1670ec570e7370e2270dd170d8170d3170ce270c,
        0x9270c4370bf570ba770b5970b0b70abe70a7170a25709d97098d70942708f670,
        0x8ac7086170817707cd707837073a706f1706a97066070618705d170589705427,
        0x04fb704b57046e70428703e37039d7035870313702cf7028b7024770203701bf,
        0x7017c70139700f6700b470072700306ffee6ffad6ff6c6ff2b6feea6feaa6fe6,
        0xa6fe2a6fdea6fdab6fd6c6fd2d6fcee6fcb06fc716fc346fbf66fbb86fb7b6fb,
        0x3e6fb016fac46fa886fa4c6fa106f9d46f9996f95d6f9226f8e76f8ad6f8726f,
        0x8386f7fe6f7c46f78a6f7516f7186f6df6f6a66f66d6f6356f5fd6f5c56f58d6,
        0xf5556f51e6f4e76f4af6f4796f4426f40b6f3d56f39f6f3696f3336f2fe6f2c8,
        0x6f2936f25e6f2296f1f56f1c06f18c6f1586f1246f0f06f0bc6f0896f0556f02,
        0x26efef6efbd6ef8a6ef576ef256eef36eec16ee8f6ee5e6ee2c6edfb6edca6ed,
        0x996ed686ed376ed076ecd66eca66ec766ec466ec166ebe76ebb76eb886eb596e,
        0xb2a6eafb6eacc6ea9d6ea6f6ea416ea136e9e56e9b76e9896e95b6e92e6e9016,
        0xe8d46e8a76e87a6e84d6e8206e7f46e7c76e79b6e76f6e7436e7186e6ec6e6c0,
        0x6e6956e66a6e63f6e6146e5e96e5be6e5936e5696e53e6e5146e4ea6e4c06e49,
        0x66e46c6e4436e4196e3f06e3c76e39e6e3756e34c6e3236e2fa6e2d26e2a96e2,
        0x816e2596e2316e2096e1e16e1b96e1926e16a6e1436e11c6e0f56e0ce6e0a76e,
        0x0806e0596e0336e00c6dfe66dfc06df9a6df736df4e6df286df026dedd6deb76,
        0xde926de6c6de476de226ddfd6ddd86ddb46dd8f6dd6a6dd466dd226dcfe6dcd9,
        0x6dcb56dc916dc6e6dc4a6dc266dc036dbdf6dbbc6db996db766db536db306db0,
        0xd6daea6dac86daa56da836da606da3e6da1c6d9fa6d9d86d9b66d9946d9736d9,
        0x516d9306d90e6d8ed6d8cc6d8ab6d88a6d8696d8486d8276d8066d7e66d7c56d,
        0x7a56d7856d7646d7446d7246d7046d6e46d6c56d6a56d6856d6666d6466d6276,
        0xd6086d5e96d5ca6d5ab6d58c6d56d6d54e6d52f6d5116d4f26d4d46d4b66d497,
        0x6d4796d45b6d43d6d41f6d4016d3e46d3c66d3a86d38b6d36d6d3506d3336d31,
        0x66d2f96d2dc6d2bf6d2a26d2856d2686d24c6d22f6d2136d1f66d1da6d1be6d1,
        0xa16d1856d1696d14d6d1326d1166d0fa6d0de6d0c36d0a76d08c6d0716d0556d,
        0x03a6d01f6d0046cfe96cfce6cfb36cf996cf7e6cf636cf496cf2f6cf146cefa6,
        0xcee06cec56ceab6ce916ce776ce5e6ce446ce2a6ce106cdf76cddd6cdc46cdab,
        0x6cd916cd786cd5f6cd466cd2d6cd146ccfb6cce26ccc96ccb16cc986cc806cc6,
        0x76cc4f6cc366cc1e6cc066cbee6cbd66cbbe6cba66cb8e6cb766cb5e6cb476cb,
        0x2f6cb186cb006cae96cad16caba6caa36ca8c6ca756ca5e6ca476ca306ca196c,
        0xa026c9ec6c9d56c9be6c9a86c9926c97b6c9656c94f6c9396c9226c90c6c8f66,
        0xc8e06c8cb6c8b56c89f6c8896c8746c85e6c8496c8336c81e6c8096c7f46c7de,
        0x6c7c96c7b46c79f6c78a6c7756c7616c74c6c7376c7236c70e6c6fa6c6e56c6d,
        0x16c6bc6c6a86c6946c6806c66c6c6586c6446c6306c61c6c6086c5f56c5e16c5,
        0xcd6c5ba6c5a66c5936c5806c56c6c5596c5466c5336c5206c50d6c4fa6c4e76c,
        0x4d46c4c16c4ae6c49c6c4896c4776c4646c4526c43f6c42d6c41b6c4086c3f66,
        0xc3e46c3d26c3c06c3ae6c39c6c38b6c3796c3676c3566c3446c3326c3216c310,
        0x6c2fe6c2ed6c2dc6c2cb6c2b96c2a86c2976c2866c2756c2656c2546c2436c23,
        0x26c2226c2116c2016c1f06c1e06c1cf6c1bf6c1af6c19f6c18f6c17e6c16e6c1,
        0x5e6c14f6c13f6c12f6c11f6c10f6c1006c0f06c0e16c0d16c0c26c0b26c0a36c,
        0x0946c0856c0756c0666c0576c0486c0396c02a6c01c6c00d6bffe6bfef6bfe16,
        0xbfd26bfc46bfb56bfa76bf986bf8a6bf7c6bf6e6bf606bf516bf436bf356bf27,
        0x6bf1a6bf0c6befe6bef06bee36bed56bec76beba6bead6be9f6be926be846be7,
        0x76be6a6be5d6be506be436be366be296be1c6be0f6be026bdf66bde96bddc6bd,
        0xd06bdc36bdb76bdaa6bd9e6bd926bd866bd796bd6d6bd616bd556bd496bd3d6b,
        0xd316bd256bd1a6bd0e6bd026bcf76bceb6bcdf6bcd46bcc96bcbd6bcb26bca76,
        0xbc9b6bc906bc856bc7a6bc6f6bc646bc596bc4e6bc446bc396bc2e6bc246bc19,
        0x6bc0e6bc046bbf96bbef6bbe56bbda6bbd06bbc66bbbc6bbb26bba86bb9e6bb9,
        0x46bb8a6bb806bb776bb6d6bb636bb5a6bb506bb466bb3d6bb346bb2a6bb216bb,
        0x186bb0f6bb056bafc6baf36baea6bae16bad96bad06bac76babe6bab66baad6b,
        0xaa46ba9c6ba936ba8b6ba836ba7a6ba726ba6a6ba626ba5a6ba516ba496ba426,
        0xba3a6ba326ba2a6ba226ba1b6ba136ba0b6ba046b9fc6b9f56b9ee6b9e66b9df,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a06b9996b9936b98c6b98,
        0x56b97f6b9786b9726b96c6b9656b95f6b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b9296b9236b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c66b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b8796b8766b8726b86f6b86b6b8686b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fb793e6793bc7937e7932d792c879251791c87912f7908678fce78f0978e3,
        0x778d5a78c7278b8078a86789857887e787707865d785477842d78310781f0780,
        0xcf77fad77e8a77d6677c4377b20779fd778dc777bb7769c7757e774627734877,
        0x22f771197700576ef276de376cd576bca76ac1769bb768b7767b5766b6765b97,
        0x64be763c7762d1761de760ed75fff75f1375e2a75d4275c5d75b7b75a9a759bc,
        0x758e0758067572e7565975585754b4753e4753177524b75182750ba74ff474f3,
        0x074e6e74dae74cf074c3374b7874abe74a07749517489c747ea7473874689745,
        0xdb7452e74483743d9743317428a741e4741407409e73ffc73f5c73ebe73e2073,
        0xd8473ce973c4f73bb773b1f73a89739f473960738cd7383c737ab7371c7368d7,
        0x360073574734e87345e733d57334c732c57323f731b973135730b17302e72fad,
        0x72f2c72eac72e2c72dae72d3172cb472c3872bbd72b4372aca72a51729d97296,
        0x2728ec72876728017278d7271a726a772635725c472553724e37247472405723,
        0x977232a722bd72251721e67217b72111720a87203f71fd671f6f71f0771ea171,
        0xe3b71dd571d7171d0c71ca871c4571be371b8071b1f71abe71a5d719fd7199d7,
        0x193e718e07188271824717c77176a7170e716b271657715fc715a271548714ef,
        0x714967143d713e57138d71336712df7128971233711de7118871134710df7108,
        0xb7103870fe570f9270f3f70eed70e9c70e4b70dfa70da970d5970d0970cba70c,
        0x6b70c1c70bce70b8070b3270ae570a9870a4b709ff709b3709677091c708d170,
        0x8867083c707f2707a87075f70716706cd706847063c705f4705ad705667051f7,
        0x04d8704917044b70406703c07037b70336702f1702ad7026870225701e17019e,
        0x7015b70118700d570093700517000f6ffce6ff8c6ff4b6ff0b6feca6fe8a6fe4,
        0xa6fe0a6fdcb6fd8b6fd4c6fd0d6fccf6fc916fc526fc156fbd76fb9a6fb5c6fb,
        0x1f6fae36faa66fa6a6fa2e6f9f26f9b66f97b6f9406f9056f8ca6f88f6f8556f,
        0x81b6f7e16f7a76f76e6f7346f6fb6f6c26f68a6f6516f6196f5e16f5a96f5716,
        0xf5396f5026f4cb6f4946f45d6f4276f3f06f3ba6f3846f34e6f3186f2e36f2ae,
        0x6f2796f2446f20f6f1da6f1a66f1726f13e6f10a6f0d66f0a26f06f6f03c6f00,
        0x96efd66efa36ef716ef3e6ef0c6eeda6eea86ee766ee456ee136ede26edb16ed,
        0x806ed4f6ed1f6ecee6ecbe6ec8e6ec5e6ec2e6ebfe6ebcf6eb9f6eb706eb416e,
        0xb126eae36eab56ea866ea586ea2a6e9fc6e9ce6e9a06e9726e9456e9176e8ea6,
        0xe8bd6e8906e8636e8376e80a6e7de6e7b16e7856e7596e72d6e7026e6d66e6ab,
        0x6e67f6e6546e6296e5fe6e5d36e5a96e57e6e5546e5296e4ff6e4d56e4ab6e48,
        0x16e4586e42e6e4056e3db6e3b26e3896e3606e3376e30f6e2e66e2be6e2956e2,
        0x6d6e2456e21d6e1f56e1cd6e1a66e17e6e1576e12f6e1086e0e16e0ba6e0936e,
        0x06d6e0466e01f6dff96dfd36dfad6df866df616df3b6df156deef6deca6dea46,
        0xde7f6de5a6de356de106ddeb6ddc66dda16dd7d6dd586dd346dd106dceb6dcc7,
        0x6dca36dc806dc5c6dc386dc156dbf16dbce6dbaa6db876db646db416db1e6daf,
        0xc6dad96dab66da946da726da4f6da2d6da0b6d9e96d9c76d9a56d9836d9626d9,
        0x406d91f6d8fe6d8dc6d8bb6d89a6d8796d8586d8376d8176d7f66d7d56d7b56d,
        0x7956d7746d7546d7346d7146d6f46d6d46d6b56d6956d6766d6566d6376d6176,
        0xd5f86d5d96d5ba6d59b6d57c6d55d6d53f6d5206d5026d4e36d4c56d4a66d488,
        0x6d46a6d44c6d42e6d4106d3f26d3d56d3b76d39a6d37c6d35f6d3416d3246d30,
        0x76d2ea6d2cd6d2b06d2936d2776d25a6d23d6d2216d2046d1e86d1cc6d1af6d1,
        0x936d1776d15b6d13f6d1246d1086d0ec6d0d16d0b56d09a6d07e6d0636d0486d,
        0x02d6d0126cff76cfdc6cfc16cfa66cf8b6cf716cf566cf3c6cf216cf076ceed6,
        0xced36ceb86ce9e6ce846ce6b6ce516ce376ce1d6ce046cdea6cdd16cdb76cd9e,
        0x6cd856cd6b6cd526cd396cd206cd076ccee6ccd66ccbd6cca46cc8c6cc736cc5,
        0xb6cc426cc2a6cc126cbfa6cbe26cbca6cbb26cb9a6cb826cb6a6cb536cb3b6cb,
        0x236cb0c6caf46cadd6cac66caae6ca976ca806ca696ca526ca3b6ca246ca0e6c,
        0x9f76c9e06c9ca6c9b36c99d6c9866c9706c95a6c9446c92d6c9176c9016c8eb6,
        0xc8d66c8c06c8aa6c8946c87f6c8696c8546c83e6c8296c8136c7fe6c7e96c7d4,
        0x6c7bf6c7aa6c7956c7806c76b6c7566c7426c72d6c7186c7046c6ef6c6db6c6c,
        0x76c6b26c69e6c68a6c6766c6626c64e6c63a6c6266c6126c5fe6c5eb6c5d76c5,
        0xc46c5b06c59d6c5896c5766c5636c54f6c53c6c5296c5166c5036c4f06c4dd6c,
        0x4ca6c4b86c4a56c4926c4806c46d6c45b6c4486c4366c4246c4126c3ff6c3ed6,
        0xc3db6c3c96c3b76c3a56c3946c3826c3706c35e6c34d6c33b6c32a6c3186c307,
        0x6c2f66c2e46c2d36c2c26c2b16c2a06c28f6c27e6c26d6c25c6c24b6c23b6c22,
        0xa6c2196c2096c1f86c1e86c1d86c1c76c1b76c1a76c1976c1866c1766c1666c1,
        0x566c1476c1376c1276c1176c1086c0f86c0e86c0d96c0c96c0ba6c0ab6c09b6c,
        0x08c6c07d6c06e6c05f6c0506c0416c0326c0236c0146c0056bff76bfe86bfd96,
        0xbfcb6bfbc6bfae6bfa06bf916bf836bf756bf676bf586bf4a6bf3c6bf2e6bf21,
        0x6bf136bf056bef76bee96bedc6bece6bec16beb36bea66be986be8b6be7e6be7,
        0x16be636be566be496be3c6be2f6be226be166be096bdfc6bdef6bde36bdd66bd,
        0xca6bdbd6bdb16bda46bd986bd8c6bd7f6bd736bd676bd5b6bd4f6bd436bd376b,
        0xd2b6bd1f6bd146bd086bcfc6bcf16bce56bcda6bcce6bcc36bcb86bcac6bca16,
        0xbc966bc8b6bc806bc756bc6a6bc5f6bc546bc496bc3e6bc346bc296bc1e6bc14,
        0x6bc096bbff6bbf46bbea6bbe06bbd56bbcb6bbc16bbb76bbad6bba36bb996bb8,
        0xf6bb856bb7b6bb726bb686bb5e6bb556bb4b6bb426bb386bb2f6bb266bb1c6bb,
        0x136bb0a6bb016baf86baef6bae66badd6bad46bacb6bac36baba6bab16baa96b,
        0xaa06ba986ba8f6ba876ba7e6ba766ba6e6ba666ba5e6ba566ba4d6ba466ba3e6,
        0xba366ba2e6ba266ba1e6ba176ba0f6ba086ba006b9f96b9f16b9ea6b9e36b9db,
        0x6b9d46b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a36b99d6b9966b98f6b9896b98,
        0x26b97c6b9756b96f6b9696b9626b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9266b9216b91b6b9156b9106b90a6b9056b9006b8fa6b8f56b8f06b,
        0x8eb6b8e56b8e06b8db6b8d66b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a46b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 197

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
        checkHeight grid (reachTick 142 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 197 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 197 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 197 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 197 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 197 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 197 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P197
