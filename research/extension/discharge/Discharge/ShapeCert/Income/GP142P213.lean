import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3af7d2c27d1457cf4f7ccf57ca597c77d7c4867c1797be627bb4b7b84,
        0x07b53e7b24a7af667ac967a9d87a7307a4987a21379fa179d4279af2798b2796,
        0x8379464792527904f78e5878c6e78a91788c0786f97853e7838c781e57804777,
        0xeb177d2577ba077a24778af77743775dc7747d77324771d27708676f4076dff7,
        0x6cc476b8e76a5e769327680c766ea765cc764b37639e7628e761817607975f74,
        0x75e7375d7575c7b75b8475a91759a0758b3757c9756e2755fe7551d7543e7536,
        0x275289751b2750de7500c74f3d74e7074da674cdd74c1774b5374a90749d0749,
        0x12748567479c746e47462e74579744c67441574366742b87420c74162740b974,
        0x01273f6c73ec873e2573d8473ce473c4573ba873b0c73a72739d973941738aa7,
        0x381573781736ee7365c735cb7353c734ae7342073394733097327f731f67316e,
        0x730e77306272fdd72f5972ed672e5472dd372d5272cd372c5572bd772b5a72ad,
        0xf72a64729ea72970728f87288072809727937271e726a972635725c272550724,
        0xde7246d723fd7238d7231f722b072243721d67216a720ff720947202971fc071,
        0xf5771eee71e8771e2071db971d5371cee71c8971c2571bc171b5e71afb71a997,
        0x1a38719d77197671916718b771858717fa7179c7173e716e17168571629715ce,
        0x7157371518714be714647140b713b37135a71303712ab71254711fe711a87115,
        0x2710fd710a8710547100070fac70f5970f0670eb470e6270e1070dbf70d6e70d,
        0x1d70ccd70c7d70c2e70bdf70b9070b4270af470aa670a5970a0c709c07097370,
        0x927708dc7089170846707fb707b1707677071d706d47068b70642705fa705b27,
        0x056a70523704dc704957044e70408703c27037c70337702f2702ad7026870224,
        0x701e07019c7015970116700d3700907004e7000c6ffca6ff886ff476ff066fec,
        0x56fe846fe446fe046fdc46fd856fd456fd066fcc76fc896fc4a6fc0c6fbce6fb,
        0x916fb536fb166fad96fa9c6fa606fa236f9e76f9ab6f9706f9346f8f96f8be6f,
        0x8836f8496f80e6f7d46f79a6f7606f7276f6ee6f6b46f67c6f6436f60a6f5d26,
        0xf59a6f5626f52a6f4f36f4bb6f4846f44d6f4176f3e06f3aa6f3736f33d6f308,
        0x6f2d26f29c6f2676f2326f1fd6f1c86f1946f1606f12b6f0f76f0c36f0906f05,
        0xc6f0296eff66efc36ef906ef5d6ef2b6eef86eec66ee946ee626ee316edff6ed,
        0xce6ed9d6ed6c6ed3b6ed0a6ecda6eca96ec796ec496ec196ebe96ebb96eb8a6e,
        0xb5b6eb2b6eafc6eace6ea9f6ea706ea426ea146e9e56e9b76e9896e95c6e92e6,
        0xe9016e8d36e8a66e8796e84c6e8206e7f36e7c76e79a6e76e6e7426e7166e6ea,
        0x6e6bf6e6936e6686e63d6e6116e5e66e5bc6e5916e5666e53c6e5116e4e76e4b,
        0xd6e4936e4696e4406e4166e3ec6e3c36e39a6e3716e3486e31f6e2f66e2ce6e2,
        0xa56e27d6e2546e22c6e2046e1dc6e1b56e18d6e1656e13e6e1176e0ef6e0c86e,
        0x0a16e07a6e0546e02d6e0066dfe06dfba6df936df6d6df476df216defc6ded66,
        0xdeb16de8b6de666de416de1b6ddf66ddd16ddad6dd886dd636dd3f6dd1a6dcf6,
        0x6dcd26dcae6dc8a6dc666dc426dc1f6dbfb6dbd86dbb46db916db6e6db4b6db2,
        0x86db056dae26dabf6da9d6da7a6da586da366da136d9f16d9cf6d9ad6d98c6d9,
        0x6a6d9486d9276d9056d8e46d8c36d8a16d8806d85f6d83f6d81e6d7fd6d7dc6d,
        0x7bc6d79b6d77b6d75b6d73b6d71b6d6fb6d6db6d6bb6d69b6d67c6d65c6d63d6,
        0xd61d6d5fe6d5df6d5c06d5a16d5826d5636d5446d5256d5076d4e86d4ca6d4ab,
        0x6d48d6d46f6d4516d4336d4156d3f76d3d96d3bb6d39e6d3806d3636d3456d32,
        0x86d30b6d2ee6d2d16d2b46d2976d27a6d25d6d2416d2246d2086d1eb6d1cf6d1,
        0xb36d1966d17a6d15e6d1426d1276d10b6d0ef6d0d36d0b86d09c6d0816d0666d,
        0x04a6d02f6d0146cff96cfde6cfc36cfa86cf8d6cf736cf586cf3e6cf236cf096,
        0xceee6ced46ceba6cea06ce866ce6c6ce526ce386ce1f6ce056cdeb6cdd26cdb8,
        0x6cd9f6cd866cd6c6cd536cd3a6cd216cd086ccef6ccd66ccbe6cca56cc8c6cc7,
        0x46cc5b6cc436cc2b6cc126cbfa6cbe26cbca6cbb26cb9a6cb826cb6a6cb536cb,
        0x3b6cb236cb0c6caf46cadd6cac66caae6ca976ca806ca696ca526ca3b6ca246c,
        0xa0d6c9f76c9e06c9c96c9b36c99c6c9866c96f6c9596c9436c92d6c9176c9016,
        0xc8eb6c8d56c8bf6c8a96c8936c87e6c8686c8536c83d6c8286c8126c7fd6c7e8,
        0x6c7d36c7be6c7a86c7946c77f6c76a6c7556c7406c72c6c7176c7026c6ee6c6d,
        0x96c6c56c6b16c69d6c6886c6746c6606c64c6c6386c6246c6106c5fd6c5e96c5,
        0xd56c5c26c5ae6c59b6c5876c5746c5616c54d6c53a6c5276c5146c5016c4ee6c,
        0x4db6c4c86c4b66c4a36c4906c47e6c46b6c4596c4466c4346c4226c40f6c3fd6,
        0xc3eb6c3d96c3c76c3b56c3a36c3916c37f6c36e6c35c6c34a6c3396c3276c316,
        0x6c3046c2f36c2e26c2d16c2bf6c2ae6c29d6c28c6c27b6c26a6c25a6c2496c23,
        0x86c2276c2176c2066c1f66c1e56c1d56c1c46c1b46c1a46c1946c1846c1746c1,
        0x646c1546c1446c1346c1246c1146c1056c0f56c0e56c0d66c0c66c0b76c0a86c,
        0x0986c0896c07a6c06b6c05c6c04d6c03e6c02f6c0206c0116c0026bff46bfe56,
        0xbfd66bfc86bfb96bfab6bf9d6bf8e6bf806bf726bf646bf556bf476bf396bf2b,
        0x6bf1d6bf106bf026bef46bee66bed96becb6bebe6beb06bea36be956be886be7,
        0xb6be6d6be606be536be466be396be2c6be1f6be126be066bdf96bdec6bddf6bd,
        0xd36bdc66bdba6bdad6bda16bd956bd886bd7c6bd706bd646bd586bd4c6bd406b,
        0xd346bd286bd1c6bd116bd056bcf96bcee6bce26bcd76bccb6bcc06bcb46bca96,
        0xbc9e6bc936bc886bc7c6bc716bc666bc5b6bc516bc466bc3b6bc306bc266bc1b,
        0x6bc106bc066bbfc6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bbaa6bba06bb9,
        0x66bb8c6bb826bb786bb6f6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb236bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86bac06bab76baae6b,
        0xaa66ba9d6ba956ba8c6ba846ba7c6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e0,
        0x6b9d96b9d26b9ca6b9c36b9bc6b9b56b9af6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b95a6b9536b94d6b9476b9416b93b6b9,
        0x356b9306b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8d06b8cb6b8c66b8c16b8bd6b8b86b8b46,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8126b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3d77d3377d2017d0467ce1c7cba07c8e37c5f87c2f67bfe47bccd7b9bc7b6b,
        0x67b3bb7b0cf7adf67ab307a87d7a5dd7a34f7a0d479e6b79c15799cd79796795,
        0x6f793577914c78f5078d5f78b7c789a5787da7861978462782b67811377f7977,
        0xde977c6077ae077968777f77768e7752b773cf7727a7712a76fe176e9e76d607,
        0x6c2876af5769c77689e7677a7665a7653f764287631576207760fc75ff575ef2,
        0x75df375cf775bff75b0a75a18759297583e75755756707558d754ad753d0752f,
        0x57521d751487507574fa474ed674e0a74d4174c7974bb474af174a3074971748,
        0xb4747f97474074688745d37451f7446d743bd7430f74262741b77410d7406573,
        0xfbe73f1973e7673dd473d3373c9473bf673b5a73abf73a257398c738f57385f7,
        0x37cb73737736a57361373583734f573467733da7334f732c47323b731b27312b,
        0x730a47301f72f9a72f1772e9472e1372d9272d1272c9472c1672b9972b1c72aa,
        0x172a26729ad72934728bc72844727ce72758726e37266f725fc7258972517724,
        0xa672435723c572356722e77227a7220c721a072134720c97205e71ff471f8b71,
        0xf2371eba71e5371dec71d8671d2071cbb71c5771bf371b8f71b2c71aca71a687,
        0x1a07719a671946718e67188771829717cb7176d71710716b371657715fb715a0,
        0x71545714eb7149171438713df713867132e712d77128071229711d37117d7112,
        0x7710d27107e7102a70fd670f8270f2f70edd70e8a70e3970de770d9670d4570c,
        0xf570ca570c5670c0670bb870b6970b1b70acd70a8070a33709e6709997094d70,
        0x902708b67086b70820707d67078c70742706f9706b0706677061e705d67058e7,
        0x0546704ff704b8704717042b703e57039f7035a70314702cf7028b7024670202,
        0x701be7017b70137700f4700b17006f7002d6ffeb6ffa96ff686ff266fee56fea,
        0x56fe646fe246fde46fda46fd656fd266fce76fca86fc696fc2b6fbed6fbaf6fb,
        0x726fb346faf76faba6fa7e6fa416fa056f9c96f98d6f9526f9176f8db6f8a16f,
        0x8666f82b6f7f16f7b76f77d6f7446f70a6f6d16f6986f65f6f6276f5ee6f5b66,
        0xf57e6f5466f50e6f4d76f4a06f4696f4326f3fb6f3c56f38e6f3586f3226f2ed,
        0x6f2b76f2826f24d6f2186f1e36f1ae6f17a6f1456f1116f0dd6f0aa6f0766f04,
        0x36f00f6efdc6efa96ef776ef446ef126eedf6eead6ee7b6ee4a6ee186ede76ed,
        0xb56ed846ed536ed226ecf26ecc16ec916ec616ec316ec016ebd16eba26eb726e,
        0xb436eb146eae56eab66ea886ea596ea2b6e9fc6e9ce6e9a06e9736e9456e9176,
        0xe8ea6e8bd6e8906e8636e8366e8096e7dd6e7b06e7846e7586e72c6e7006e6d4,
        0x6e6a96e67d6e6526e6276e5fc6e5d16e5a66e57b6e5516e5276e4fc6e4d26e4a,
        0x86e47e6e4546e42b6e4016e3d86e3ae6e3856e35c6e3336e30b6e2e26e2b96e2,
        0x916e2696e2406e2186e1f06e1c86e1a16e1796e1526e12a6e1036e0dc6e0b56e,
        0x08e6e0676e0406e01a6dff36dfcd6dfa76df806df5a6df346df0f6dee96dec36,
        0xde9e6de786de536de2e6de096dde46ddbf6dd9a6dd766dd516dd2d6dd086dce4,
        0x6dcc06dc9c6dc786dc546dc306dc0d6dbe96dbc66dba36db7f6db5c6db396db1,
        0x66daf36dad16daae6da8c6da696da476da256da026d9e06d9be6d99c6d97b6d9,
        0x596d9376d9166d8f56d8d36d8b26d8916d8706d84f6d82e6d80d6d7ed6d7cc6d,
        0x7ac6d78b6d76b6d74b6d72b6d70b6d6eb6d6cb6d6ab6d68b6d66c6d64c6d62d6,
        0xd60e6d5ee6d5cf6d5b06d5916d5726d5536d5356d5166d4f76d4d96d4ba6d49c,
        0x6d47e6d4606d4426d4246d4066d3e86d3ca6d3ad6d38f6d3726d3546d3376d31,
        0xa6d2fc6d2df6d2c26d2a56d2896d26c6d24f6d2326d2166d1f96d1dd6d1c16d1,
        0xa56d1886d16c6d1506d1346d1196d0fd6d0e16d0c66d0aa6d08f6d0736d0586d,
        0x03d6d0216d0066cfeb6cfd06cfb66cf9b6cf806cf656cf4b6cf306cf166cefc6,
        0xcee16cec76cead6ce936ce796ce5f6ce456ce2b6ce126cdf86cddf6cdc56cdac,
        0x6cd926cd796cd606cd476cd2e6cd156ccfc6cce36ccca6ccb16cc996cc806cc6,
        0x86cc4f6cc376cc1f6cc066cbee6cbd66cbbe6cba66cb8e6cb766cb5f6cb476cb,
        0x2f6cb186cb006cae96cad16caba6caa36ca8c6ca746ca5d6ca466ca306ca196c,
        0xa026c9eb6c9d56c9be6c9a76c9916c97b6c9646c94e6c9386c9226c90c6c8f66,
        0xc8e06c8ca6c8b46c89e6c8896c8736c85d6c8486c8326c81d6c8086c7f26c7dd,
        0x6c7c86c7b36c79e6c7896c7746c75f6c74b6c7366c7216c70d6c6f86c6e46c6c,
        0xf6c6bb6c6a76c6926c67e6c66a6c6566c6426c62e6c61a6c6076c5f36c5df6c5,
        0xcc6c5b86c5a46c5916c57e6c56a6c5576c5446c5316c51e6c50b6c4f86c4e56c,
        0x4d26c4bf6c4ac6c49a6c4876c4746c4626c44f6c43d6c42b6c4186c4066c3f46,
        0xc3e26c3d06c3be6c3ac6c39a6c3886c3776c3656c3536c3426c3306c31f6c30d,
        0x6c2fc6c2ea6c2d96c2c86c2b76c2a66c2956c2846c2736c2626c2516c2406c23,
        0x06c21f6c20e6c1fe6c1ed6c1dd6c1cd6c1bc6c1ac6c19c6c18c6c17c6c16c6c1,
        0x5c6c14c6c13c6c12c6c11c6c10d6c0fd6c0ed6c0de6c0ce6c0bf6c0af6c0a06c,
        0x0916c0826c0726c0636c0546c0456c0366c0276c0196c00a6bffb6bfec6bfde6,
        0xbfcf6bfc16bfb26bfa46bf956bf876bf796bf6b6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf096befb6beed6bedf6bed26bec46beb76bea96be9c6be8f6be816be7,
        0x46be676be5a6be4d6be406be336be266be196be0c6bdff6bdf26bde66bdd96bd,
        0xcd6bdc06bdb46bda76bd9b6bd8f6bd826bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd226bd166bd0b6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcaf6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc366bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe26bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb566bb4d6bb436bb3a6bb316bb276bb1e6bb,
        0x156bb0c6bb026baf96baf06bae76bade6bad66bacd6bac46babb6bab36baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba206ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99e6b9976b9906b9896b98,
        0x36b97c6b9766b9706b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91c6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89c6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b8696b8666b8636b85f6b85c6b8596b8566b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 213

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
        checkHeight grid (reachTick 142 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 213 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P213
