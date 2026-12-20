import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff179fc479f7979f1179e8e79df279d3b79c6f79b8e79a99799937987,
        0xe7975b7962c794f1793b0792667911778fc378e6b78d1078bb578a58788f9787,
        0x9c78640784e47838a78232780dd77f8a77e3a77ced77ba477a5c77919777da77,
        0x69d775647742f772fd771ce770a476f7d76e5976d3876c1c76b02769ec768d97,
        0x67ca766be765b5764af763ac762ac761b0760b675fbf75ecb75dda75cec75c00,
        0x75b1775a317594d7586c7578d756b0755d6754ff754297535675285751b6750e,
        0xa7501f74f5774e9074dcc74d0974c4874b8a74acd74a1274959748a1747eb747,
        0x3774685745d47452574477743cb7432074277741d07412a7408573fe273f4073,
        0xe9f73e0073d6273cc673c2b73b9173af873a61739ca73935738a17380e7377d7,
        0x36ec7365d735ce73541734b57342a733a0733177328e7320773181730fc73078,
        0x72ff472f7272ef172e7072df072d7172cf372c7672bfa72b7f72b0472a8a72a1,
        0x17299972922728ab72835727c07274b726d872665725f27258172510724a0724,
        0x30723c272353722e6722797220d721a172137720cc7206371ffa71f9171f2971,
        0xec271e5b71df571d9071d2b71cc671c6371bff71b9d71b3a71ad971a7871a177,
        0x19b771957718f8718997183b717de7178171724716c87166c71611715b67155c,
        0x71502714a971450713f77139f71348712f07129a71243711ed7119871143710e,
        0xe7109a7104670ff270f9f70f4d70efa70ea870e5770e0670db570d6470d1470c,
        0xc570c7570c2670bd870b8970b3c70aee70aa170a5470a07709bb7096f7092470,
        0x8d87088e70843707f9707af707657071c706d37068a70642705fa705b27056b7,
        0x0523704dd70496704507040a703c47037f70339702f5702b07026c70228701e4,
        0x701a07015d7011a700d87009570053700116ffcf6ff8e6ff4d6ff0c6fecb6fe8,
        0xb6fe4b6fe0b6fdcb6fd8c6fd4d6fd0e6fccf6fc916fc526fc146fbd76fb996fb,
        0x5c6fb1f6fae26faa56fa696fa2d6f9f16f9b56f97a6f93e6f9036f8c86f88e6f,
        0x8536f8196f7df6f7a56f76c6f7326f6f96f6c06f6876f64f6f6166f5de6f5a66,
        0xf56e6f5376f4ff6f4c86f4916f45a6f4236f3ed6f3b76f3816f34b6f3156f2df,
        0x6f2aa6f2756f2406f20b6f1d66f1a26f16d6f1396f1056f0d26f09e6f06b6f03,
        0x76f0046efd16ef9f6ef6c6ef3a6ef076eed56eea36ee716ee406ee0e6eddd6ed,
        0xac6ed7b6ed4a6ed1a6ece96ecb96ec896ec586ec296ebf96ebc96eb9a6eb6b6e,
        0xb3b6eb0c6eade6eaaf6ea806ea526ea246e9f66e9c86e99a6e96c6e93f6e9116,
        0xe8e46e8b76e88a6e85d6e8306e8046e7d76e7ab6e77f6e7536e7276e6fb6e6d0,
        0x6e6a46e6796e64e6e6226e5f76e5cd6e5a26e5776e54d6e5236e4f86e4ce6e4a,
        0x46e47b6e4516e4276e3fe6e3d46e3ab6e3826e3596e3306e3086e2df6e2b76e2,
        0x8e6e2666e23e6e2166e1ee6e1c66e19e6e1776e14f6e1286e1016e0da6e0b36e,
        0x08c6e0656e03f6e0186dff26dfcb6dfa56df7f6df596df336df0e6dee86dec26,
        0xde9d6de786de526de2d6de086dde36ddbe6dd9a6dd756dd516dd2c6dd086dce4,
        0x6dcc06dc9c6dc786dc546dc316dc0d6dbe96dbc66dba36db806db5d6db3a6db1,
        0x76daf46dad16daaf6da8c6da6a6da486da256da036d9e16d9bf6d99d6d97c6d9,
        0x5a6d9396d9176d8f66d8d46d8b36d8926d8716d8506d8306d80f6d7ee6d7ce6d,
        0x7ad6d78d6d76d6d74c6d72c6d70c6d6ec6d6cd6d6ad6d68d6d66e6d64e6d62f6,
        0xd6106d5f06d5d16d5b26d5936d5746d5566d5376d5186d4fa6d4db6d4bd6d49f,
        0x6d4806d4626d4446d4266d4086d3eb6d3cd6d3af6d3926d3746d3576d33a6d31,
        0xc6d2ff6d2e26d2c56d2a86d28b6d26f6d2526d2356d2196d1fd6d1e06d1c46d1,
        0xa86d18c6d1706d1546d1386d11c6d1006d0e46d0c96d0ad6d0926d0776d05b6d,
        0x0406d0256d00a6cfef6cfd46cfb96cf9e6cf846cf696cf4f6cf346cf1a6ceff6,
        0xcee56cecb6ceb16ce976ce7d6ce636ce496ce2f6ce166cdfc6cde26cdc96cdb0,
        0x6cd966cd7d6cd646cd4b6cd326cd196cd006cce76ccce6ccb56cc9d6cc846cc6,
        0xc6cc536cc3b6cc236cc0a6cbf26cbda6cbc26cbaa6cb926cb7a6cb636cb4b6cb,
        0x336cb1c6cb046caed6cad66cabe6caa76ca906ca796ca626ca4b6ca346ca1d6c,
        0xa066c9f06c9d96c9c26c9ac6c9956c97f6c9696c9526c93c6c9266c9106c8fa6,
        0xc8e46c8ce6c8b86c8a36c88d6c8776c8626c84c6c8376c8226c80c6c7f76c7e2,
        0x6c7cd6c7b86c7a36c78e6c7796c7646c74f6c73a6c7266c7116c6fd6c6e86c6d,
        0x46c6c06c6ab6c6976c6836c66f6c65b6c6476c6336c61f6c60b6c5f86c5e46c5,
        0xd06c5bd6c5a96c5966c5826c56f6c55c6c5496c5356c5226c50f6c4fc6c4e96c,
        0x4d76c4c46c4b16c49e6c48c6c4796c4676c4546c4426c42f6c41d6c40b6c3f96,
        0xc3e76c3d56c3c36c3b16c39f6c38d6c37b6c36a6c3586c3466c3356c3236c312,
        0x6c3006c2ef6c2de6c2cd6c2bc6c2aa6c2996c2886c2786c2676c2566c2456c23,
        0x46c2246c2136c2036c1f26c1e26c1d16c1c16c1b16c1a16c1906c1806c1706c1,
        0x606c1506c1406c1316c1216c1116c1026c0f26c0e26c0d36c0c36c0b46c0a56c,
        0x0956c0866c0776c0686c0596c04a6c03b6c02c6c01d6c00e6c0006bff16bfe26,
        0xbfd46bfc56bfb76bfa86bf9a6bf8c6bf7d6bf6f6bf616bf536bf456bf376bf29,
        0x6bf1b6bf0d6beff6bef26bee46bed66bec96bebb6beae6bea06be936be866be7,
        0x86be6b6be5e6be516be446be376be2a6be1d6be106be046bdf76bdea6bddd6bd,
        0xd16bdc46bdb86bdac6bd9f6bd936bd876bd7a6bd6e6bd626bd566bd4a6bd3e6b,
        0xd326bd266bd1b6bd0f6bd036bcf86bcec6bce06bcd56bcc96bcbe6bcb36bca86,
        0xbc9c6bc916bc866bc7b6bc706bc656bc5a6bc4f6bc446bc3a6bc2f6bc246bc1a,
        0x6bc0f6bc056bbfa6bbf06bbe56bbdb6bbd16bbc76bbbd6bbb36bba96bb9f6bb9,
        0x56bb8b6bb816bb776bb6d6bb646bb5a6bb516bb476bb3e6bb346bb2b6bb226bb,
        0x186bb0f6bb066bafd6baf46baeb6bae26bad96bad06bac76babf6bab66baad6b,
        0xaa56ba9c6ba946ba8b6ba836ba7b6ba726ba6a6ba626ba5a6ba526ba4a6ba426,
        0xba3a6ba326ba2a6ba236ba1b6ba136ba0c6ba046b9fd6b9f56b9ee6b9e76b9df,
        0x6b9d86b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a06b99a6b9936b98c6b98,
        0x66b97f6b9796b9726b96c6b9666b95f6b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b9296b9246b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f36b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8336b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff879fda79f9e79f4579ecf79e3f79d9679cd579bfe79b1379a1579907797e,
        0xb796c27958d7944f79309791bd7906c78f1578dbc78c6178b04789a778849786,
        0xec7859078435782dd781867803277ee177d9277c4777aff779b9778787773a77,
        0x5ff774c87739477264771387700f76ee976dc776ca976b8e76a7676962768507,
        0x674376638765317642d7632b7622d761327603a75f4575e5275d6275c7575b8b,
        0x75aa3759be758dc757fb7571e756437556a75493753bf752ed7521d7514f7508,
        0x474fba74ef374e2d74d6a74ca874be974b2b74a6f749b5748fc7484674791746,
        0xdd7462c7457c744cd7442074375742cb742237417c740d77403373f9073eef73,
        0xe4f73db173d1473c7873bdd73b4473aac73a157397f738eb73857737c5737347,
        0x36a47361573588734fb7346f733e57335b732d27324b731c47313e730ba73036,
        0x72fb372f3172eb072e3072db172d3272cb572c3872bbc72b4172ac772a4e729d,
        0x57295d728e672870727fa72785727117269e7262b725b972548724d872468723,
        0xf97238a7231d722af72243721d77216c72101720977202e71fc571f5d71ef671,
        0xe8f71e2871dc271d5d71cf871c9471c3171bce71b6b71b0971aa871a47719e77,
        0x198771928718c97186a7180c717af71752716f67169a7163e715e4715897152f,
        0x714d57147c71423713cb713737131c712c57126e71218711c37116d71118710c,
        0x4710707101c70fc970f7670f2370ed170e8070e2e70ddd70d8d70d3c70cec70c,
        0x9d70c4e70bff70bb170b6270b1570ac770a7a70a2e709e17099570949708fe70,
        0x8b3708687081e707d47078a70741706f7706af706667061e705d67058e705477,
        0x0500704b9704737042d703e7703a17035c70317702d27028e7024a70206701c2,
        0x7017f7013c700f9700b670074700326fff06ffaf6ff6d6ff2c6feec6feab6fe6,
        0xb6fe2b6fdeb6fdac6fd6c6fd2d6fcee6fcb06fc716fc336fbf66fbb86fb7a6fb,
        0x3d6fb006fac46fa876fa4b6fa0f6f9d36f9976f95c6f9216f8e66f8ab6f8706f,
        0x8366f7fc6f7c26f7886f74f6f7166f6dc6f6a46f66b6f6326f5fa6f5c26f58a6,
        0xf5526f51b6f4e36f4ac6f4756f43f6f4086f3d26f39c6f3666f3306f2fa6f2c5,
        0x6f28f6f25a6f2256f1f16f1bc6f1886f1536f11f6f0ec6f0b86f0846f0516f01,
        0xe6efeb6efb86ef856ef536ef206eeee6eebc6ee8a6ee596ee276edf66edc56ed,
        0x936ed636ed326ed016ecd16eca16ec706ec416ec116ebe16ebb26eb826eb536e,
        0xb246eaf56eac66ea986ea696ea3b6ea0d6e9df6e9b16e9836e9556e9286e8fb6,
        0xe8cd6e8a06e8736e8476e81a6e7ee6e7c16e7956e7696e73d6e7116e6e56e6ba,
        0x6e68e6e6636e6386e60d6e5e26e5b76e58d6e5626e5386e50d6e4e36e4b96e48,
        0xf6e4666e43c6e4126e3e96e3c06e3976e36e6e3456e31c6e2f36e2cb6e2a26e2,
        0x7a6e2526e22a6e2026e1da6e1b26e18b6e1636e13c6e1156e0ed6e0c66e09f6e,
        0x0796e0526e02b6e0056dfdf6dfb86df926df6c6df466df206defb6ded56deb06,
        0xde8a6de656de406de1b6ddf66ddd16ddac6dd876dd636dd3f6dd1a6dcf66dcd2,
        0x6dcae6dc8a6dc666dc426dc1f6dbfb6dbd86dbb46db916db6e6db4b6db286db0,
        0x56dae36dac06da9d6da7b6da596da366da146d9f26d9d06d9ae6d98d6d96b6d9,
        0x496d9286d9066d8e56d8c46d8a36d8826d8616d8406d81f6d7ff6d7de6d7bd6d,
        0x79d6d77d6d75d6d73c6d71c6d6fc6d6dd6d6bd6d69d6d67d6d65e6d63f6d61f6,
        0xd6006d5e16d5c26d5a36d5846d5656d5466d5286d5096d4ea6d4cc6d4ae6d48f,
        0x6d4716d4536d4356d4176d3fa6d3dc6d3be6d3a16d3836d3666d3486d32b6d30,
        0xe6d2f16d2d46d2b76d29a6d27d6d2606d2446d2276d20b6d1ee6d1d26d1b66d1,
        0x9a6d17e6d1626d1466d12a6d10e6d0f26d0d76d0bb6d0a06d0846d0696d04e6d,
        0x0326d0176cffc6cfe16cfc76cfac6cf916cf766cf5c6cf416cf276cf0c6cef26,
        0xced86cebe6cea46ce8a6ce706ce566ce3c6ce226ce096cdef6cdd66cdbc6cda3,
        0x6cd8a6cd706cd576cd3e6cd256cd0c6ccf36ccdb6ccc26cca96cc916cc786cc6,
        0x06cc476cc2f6cc176cbfe6cbe66cbce6cbb66cb9e6cb866cb6f6cb576cb3f6cb,
        0x286cb106caf96cae16caca6cab36ca9b6ca846ca6d6ca566ca3f6ca296ca126c,
        0x9fb6c9e46c9ce6c9b76c9a16c98a6c9746c95e6c9476c9316c91b6c9056c8ef6,
        0xc8d96c8c36c8ae6c8986c8826c86d6c8576c8426c82c6c8176c8026c7ec6c7d7,
        0x6c7c26c7ad6c7986c7836c76e6c75a6c7456c7306c71c6c7076c6f36c6de6c6c,
        0xa6c6b56c6a16c68d6c6796c6656c6516c63d6c6296c6156c6016c5ee6c5da6c5,
        0xc66c5b36c59f6c58c6c5796c5656c5526c53f6c52c6c5196c5066c4f36c4e06c,
        0x4cd6c4ba6c4a86c4956c4826c4706c45d6c44b6c4396c4266c4146c4026c3f06,
        0xc3de6c3cc6c3ba6c3a86c3966c3846c3726c3616c34f6c33e6c32c6c31b6c309,
        0x6c2f86c2e76c2d56c2c46c2b36c2a26c2916c2806c26f6c25e6c24d6c23d6c22,
        0xc6c21b6c20b6c1fa6c1ea6c1da6c1c96c1b96c1a96c1986c1886c1786c1686c1,
        0x586c1486c1396c1296c1196c1096c0fa6c0ea6c0db6c0cb6c0bc6c0ac6c09d6c,
        0x08e6c07f6c06f6c0606c0516c0426c0336c0256c0166c0076bff86bfea6bfdb6,
        0xbfcc6bfbe6bfaf6bfa16bf936bf846bf766bf686bf5a6bf4c6bf3e6bf306bf22,
        0x6bf146bf066bef96beeb6bedd6bed06bec26beb56bea76be9a6be8c6be7f6be7,
        0x26be656be586be4a6be3d6be306be246be176be0a6bdfd6bdf06bde46bdd76bd,
        0xcb6bdbe6bdb26bda56bd996bd8d6bd806bd746bd686bd5c6bd506bd446bd386b,
        0xd2c6bd206bd156bd096bcfd6bcf26bce66bcdb6bccf6bcc46bcb86bcad6bca26,
        0xbc976bc8c6bc806bc756bc6a6bc606bc556bc4a6bc3f6bc346bc2a6bc1f6bc14,
        0x6bc0a6bbff6bbf56bbeb6bbe06bbd66bbcc6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb866bb7c6bb726bb696bb5f6bb556bb4c6bb426bb396bb306bb266bb1d6bb,
        0x146bb0b6bb016baf86baef6bae66badd6bad56bacc6bac36baba6bab26baa96b,
        0xaa16ba986ba906ba876ba7f6ba776ba6e6ba666ba5e6ba566ba4e6ba466ba3e6,
        0xba366ba2e6ba276ba1f6ba176ba106ba086ba016b9f96b9f26b9ea6b9e36b9dc,
        0x6b9d56b9cd6b9c66b9bf6b9b86b9b16b9ab6b9a46b99d6b9966b9906b9896b98,
        0x26b97c6b9766b96f6b9696b9626b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fa6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 200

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
        checkHeight grid (reachTick 142 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 200 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 200 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 200 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 200 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 200 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 200 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P200
