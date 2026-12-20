import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfb97cee87cd997cbda7c9bf7c7647c4c87c20f7bf3b7bc5a7b9737b69,
        0x27b3b77b0e67ae207ab6c7a8c67a6337a3b07a13b79ed979c8879a4679811795,
        0xec793d7791ce78fd278de278bff78a287885d7869b784e5783377819477ffa77,
        0xe6877cdf77b5e779e47787277708775a477447772f0771a07705676f1276dd27,
        0x6c9976b6576a367690c767e6766c6765a9764917637e7626e761637605b75f57,
        0x75e5675d5a75c6075b6a75a77759887589b757b2756cc755e875507754297534,
        0xe752757519f750cb74ffa74f2b74e5e74d9474ccc74c0674b4274a80749c1749,
        0x03748477478e746d6746207456b744b97440874359742ac7420074155740ad74,
        0x00673f6073ebc73e1a73d7973cd973c3b73b9e73b0273a68739cf73937738a17,
        0x380b73777736e573653735c373533734a5734187338c7330173277731ee73166,
        0x730e07305a72fd572f5172ece72e4c72dcb72d4b72ccc72c4e72bd072b5472ad,
        0x872a5d729e37296a728f27287a728037278d72718726a372630725bc7254a724,
        0xd972468723f87238872319722ab7223e721d172165720fa7208f7202571fbb71,
        0xf5271eea71e8271e1b71db471d4f71ce971c8471c2071bbd71b5a71af771a957,
        0x1a34719d37197271912718b371854717f6717987173b716de7168171625715ca,
        0x7156f71515714bb7146171408713af71357712ff712a871251711fb711a57114,
        0xf710fa710a57105170ffd70fa970f5670f0370eb170e5f70e0d70dbc70d6b70d,
        0x1a70cca70c7b70c2b70bdc70b8e70b3f70af170aa470a5770a0a709bd7097170,
        0x925708d97088e70843707f9707af707657071b706d27068970640705f8705b07,
        0x056870521704d9704937044c70406703c07037a70335702f0702ab7026670222,
        0x701de7019a7015770114700d17008e7004c7000a6ffc86ff866ff456ff046fec,
        0x36fe836fe426fe026fdc26fd836fd436fd046fcc66fc876fc496fc0a6fbcd6fb,
        0x8f6fb516fb146fad76fa9a6fa5e6fa226f9e66f9aa6f96e6f9336f8f76f8bc6f,
        0x8826f8476f80d6f7d36f7996f75f6f7256f6ec6f6b36f67a6f6416f6096f5d16,
        0xf5996f5616f5296f4f16f4ba6f4836f44c6f4156f3df6f3a86f3726f33c6f306,
        0x6f2d16f29b6f2666f2316f1fc6f1c76f1936f15e6f12a6f0f66f0c26f08f6f05,
        0xb6f0286eff56efc26ef8f6ef5c6ef2a6eef76eec56ee936ee616ee306edfe6ed,
        0xcd6ed9c6ed6b6ed3a6ed096ecd96eca86ec786ec486ec186ebe86ebb86eb896e,
        0xb5a6eb2a6eafb6eacd6ea9e6ea6f6ea416ea136e9e46e9b66e9896e95b6e92d6,
        0xe9006e8d36e8a56e8786e84c6e81f6e7f26e7c66e7996e76d6e7416e7156e6e9,
        0x6e6be6e6926e6676e63c6e6116e5e66e5bb6e5906e5656e53b6e5116e4e66e4b,
        0xc6e4926e4686e43f6e4156e3ec6e3c26e3996e3706e3476e31e6e2f56e2cd6e2,
        0xa46e27c6e2546e22c6e2046e1dc6e1b46e18c6e1656e13d6e1166e0ef6e0c86e,
        0x0a16e07a6e0536e02c6e0066dfdf6dfb96df936df6d6df476df216defb6ded56,
        0xdeb06de8a6de656de406de1b6ddf66ddd16ddac6dd876dd636dd3e6dd1a6dcf6,
        0x6dcd16dcad6dc896dc666dc426dc1e6dbfb6dbd76dbb46db906db6d6db4a6db2,
        0x76db046dae26dabf6da9c6da7a6da576da356da136d9f16d9cf6d9ad6d98b6d9,
        0x696d9486d9266d9056d8e36d8c26d8a16d8806d85f6d83e6d81d6d7fd6d7dc6d,
        0x7bb6d79b6d77b6d75a6d73a6d71a6d6fa6d6da6d6ba6d69b6d67b6d65c6d63c6,
        0xd61d6d5fd6d5de6d5bf6d5a06d5816d5626d5446d5256d5066d4e86d4c96d4ab,
        0x6d48d6d46e6d4506d4326d4146d3f76d3d96d3bb6d39d6d3806d3626d3456d32,
        0x86d30b6d2ed6d2d06d2b36d2976d27a6d25d6d2406d2246d2076d1eb6d1cf6d1,
        0xb26d1966d17a6d15e6d1426d1266d10a6d0ef6d0d36d0b76d09c6d0816d0656d,
        0x04a6d02f6d0146cff96cfde6cfc36cfa86cf8d6cf726cf586cf3d6cf236cf096,
        0xceee6ced46ceba6cea06ce866ce6c6ce526ce386ce1e6ce056cdeb6cdd26cdb8,
        0x6cd9f6cd856cd6c6cd536cd3a6cd216cd086ccef6ccd66ccbd6cca56cc8c6cc7,
        0x46cc5b6cc436cc2a6cc126cbfa6cbe26cbca6cbb26cb9a6cb826cb6a6cb526cb,
        0x3b6cb236cb0c6caf46cadd6cac56caae6ca976ca806ca696ca526ca3b6ca246c,
        0xa0d6c9f66c9e06c9c96c9b36c99c6c9866c96f6c9596c9436c92d6c9166c9006,
        0xc8ea6c8d56c8bf6c8a96c8936c87d6c8686c8526c83d6c8276c8126c7fd6c7e8,
        0x6c7d26c7bd6c7a86c7936c77e6c76a6c7556c7406c72b6c7176c7026c6ee6c6d,
        0x96c6c56c6b16c69c6c6886c6746c6606c64c6c6386c6246c6106c5fd6c5e96c5,
        0xd56c5c26c5ae6c59b6c5876c5746c5616c54d6c53a6c5276c5146c5016c4ee6c,
        0x4db6c4c86c4b56c4a36c4906c47e6c46b6c4596c4466c4346c4216c40f6c3fd6,
        0xc3eb6c3d96c3c76c3b56c3a36c3916c37f6c36e6c35c6c34a6c3396c3276c316,
        0x6c3046c2f36c2e26c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c2596c2496c23,
        0x86c2276c2176c2066c1f66c1e56c1d56c1c46c1b46c1a46c1946c1846c1736c1,
        0x636c1546c1446c1346c1246c1146c1056c0f56c0e56c0d66c0c66c0b76c0a86c,
        0x0986c0896c07a6c06b6c05c6c04d6c03e6c02f6c0206c0116c0026bff46bfe56,
        0xbfd66bfc86bfb96bfab6bf9c6bf8e6bf806bf726bf636bf556bf476bf396bf2b,
        0x6bf1d6bf0f6bf026bef46bee66bed96becb6bebd6beb06bea36be956be886be7,
        0xb6be6d6be606be536be466be396be2c6be1f6be126be056bdf96bdec6bddf6bd,
        0xd36bdc66bdba6bdad6bda16bd956bd886bd7c6bd706bd646bd586bd4c6bd406b,
        0xd346bd286bd1c6bd106bd056bcf96bcee6bce26bcd66bccb6bcc06bcb46bca96,
        0xbc9e6bc936bc876bc7c6bc716bc666bc5b6bc516bc466bc3b6bc306bc266bc1b,
        0x6bc106bc066bbfb6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bbaa6bba06bb9,
        0x66bb8c6bb826bb786bb6f6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb236bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86bac06bab76baae6b,
        0xaa66ba9d6ba956ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e0,
        0x6b9d96b9d26b9ca6b9c36b9bc6b9b56b9af6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b95a6b9536b94d6b9476b9416b93b6b9,
        0x356b9306b92a6b9246b91e6b9196b9136b90e6b9086b9036b8fd6b8f86b8f36b,
        0x8ee6b8e86b8e36b8de6b8d96b8d46b8d06b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8ab6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82c6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8126b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfdd7cf507ce3f7ccb67cac87c88b7c60f7c3647c09d7bdc27bade7b7fa7b51,
        0xc7b2467af7b7acbf7aa127a7767a4eb7a2707a00579dab79b6279927796fa794,
        0xdd792ce790cc78ed778ced78b117894078779785bd7840c78263780c477f2e77,
        0xda177c1c77a9f77929777bb77654774f47739a77247770f976fb276e7076d347,
        0x6bfd76acc769a07687876755766367651c76406762f5761e7760de75fd875ed6,
        0x75dd775cdc75be475af0759ff75911758267573e756597557775497753bb752e,
        0x175209751347506274f9274ec474df974d2f74c6874ba474ae174a2074961748,
        0xa5747ea747317467a745c57451274460743b07430274255741aa741017405973,
        0xfb373f0e73e6b73dc973d2873c8973bec73b5073ab573a1b73983738ec738567,
        0x37c17372e7369c7360b7357b734ec7345e733d273346732bc73232731aa73123,
        0x7309d7301772f9372f1072e8d72e0c72d8b72d0c72c8d72c0f72b9272b1672a9,
        0xa72a20729a67292e728b67283e727c872752726dd72669725f67258372511724,
        0xa072430723c072351722e272274722077219b7212f720c47205a71ff071f8671,
        0xf1e71eb671e4e71de871d8171d1c71cb771c5271bee71b8b71b2871ac671a647,
        0x1a03719a271942718e37188371825717c7717697170c716af71653715f87159c,
        0x71542714e77148e71434713dc713837132b712d47127c71226711cf7117a7112,
        0x4710cf7107b7102670fd370f7f70f2c70eda70e8870e3670de470d9370d4370c,
        0xf270ca270c5370c0470bb570b6670b1870acb70a7d70a30709e3709977094b70,
        0x8ff708b4708697081e707d47078a70740706f6706ad706647061c705d47058c7,
        0x0544704fd704b67046f70429703e37039d7035770312702cd702897024470200,
        0x701bc7017970135700f2700b07006d7002b6ffe96ffa76ff666ff246fee46fea,
        0x36fe626fe226fde26fda36fd636fd246fce56fca66fc686fc296fbeb6fbae6fb,
        0x706fb336faf66fab96fa7c6fa406fa046f9c86f98c6f9506f9156f8da6f89f6f,
        0x8646f82a6f7f06f7b66f77c6f7426f7096f6d06f6976f65e6f6256f5ed6f5b56,
        0xf57d6f5456f50d6f4d66f49e6f4676f4316f3fa6f3c36f38d6f3576f3216f2eb,
        0x6f2b66f2816f24b6f2166f1e26f1ad6f1786f1446f1106f0dc6f0a86f0756f04,
        0x16f00e6efdb6efa86ef756ef436ef106eede6eeac6ee7a6ee496ee176ede66ed,
        0xb46ed836ed526ed216ecf16ecc06ec906ec606ec306ec006ebd06eba16eb716e,
        0xb426eb136eae46eab56ea876ea586ea2a6e9fb6e9cd6e99f6e9726e9446e9176,
        0xe8e96e8bc6e88f6e8626e8356e8086e7dc6e7b06e7836e7576e72b6e6ff6e6d4,
        0x6e6a86e67d6e6516e6266e5fb6e5d06e5a56e57b6e5506e5266e4fb6e4d16e4a,
        0x76e47d6e4546e42a6e4006e3d76e3ae6e3856e35c6e3336e30a6e2e16e2b96e2,
        0x906e2686e2406e2186e1f06e1c86e1a06e1786e1516e1296e1026e0db6e0b46e,
        0x08d6e0666e0406e0196dff36dfcc6dfa66df806df5a6df346df0e6dee86dec36,
        0xde9d6de786de536de2d6de086dde36ddbe6dd9a6dd756dd516dd2c6dd086dce4,
        0x6dcbf6dc9b6dc776dc546dc306dc0c6dbe96dbc56dba26db7f6db5c6db396db1,
        0x66daf36dad06daae6da8b6da696da466da246da026d9e06d9be6d99c6d97a6d9,
        0x596d9376d9156d8f46d8d36d8b26d8906d86f6d84f6d82e6d80d6d7ec6d7cc6d,
        0x7ab6d78b6d76b6d74a6d72a6d70a6d6ea6d6ca6d6ab6d68b6d66b6d64c6d62c6,
        0xd60d6d5ee6d5cf6d5b06d5916d5726d5536d5346d5166d4f76d4d86d4ba6d49c,
        0x6d47e6d45f6d4416d4236d4056d3e86d3ca6d3ac6d38f6d3716d3546d3366d31,
        0x96d2fc6d2df6d2c26d2a56d2886d26b6d24f6d2326d2166d1f96d1dd6d1c06d1,
        0xa46d1886d16c6d1506d1346d1186d0fd6d0e16d0c56d0aa6d08e6d0736d0586d,
        0x03c6d0216d0066cfeb6cfd06cfb56cf9b6cf806cf656cf4b6cf306cf166cefb6,
        0xcee16cec76cead6ce936ce796ce5f6ce456ce2b6ce116cdf86cdde6cdc56cdab,
        0x6cd926cd796cd606cd466cd2d6cd146ccfb6cce36ccca6ccb16cc986cc806cc6,
        0x76cc4f6cc376cc1e6cc066cbee6cbd66cbbe6cba66cb8e6cb766cb5e6cb476cb,
        0x2f6cb176cb006cae86cad16caba6caa36ca8b6ca746ca5d6ca466ca2f6ca196c,
        0xa026c9eb6c9d46c9be6c9a76c9916c97a6c9646c94e6c9386c9216c90b6c8f56,
        0xc8df6c8ca6c8b46c89e6c8886c8736c85d6c8486c8326c81d6c8076c7f26c7dd,
        0x6c7c86c7b36c79e6c7896c7746c75f6c74a6c7366c7216c70c6c6f86c6e36c6c,
        0xf6c6bb6c6a66c6926c67e6c66a6c6566c6426c62e6c61a6c6066c5f36c5df6c5,
        0xcb6c5b86c5a46c5916c57d6c56a6c5576c5446c5316c51d6c50a6c4f76c4e56c,
        0x4d26c4bf6c4ac6c4996c4876c4746c4626c44f6c43d6c42b6c4186c4066c3f46,
        0xc3e26c3d06c3be6c3ac6c39a6c3886c3766c3656c3536c3416c3306c31e6c30d,
        0x6c2fc6c2ea6c2d96c2c86c2b76c2a66c2956c2846c2736c2626c2516c2406c23,
        0x06c21f6c20e6c1fe6c1ed6c1dd6c1cd6c1bc6c1ac6c19c6c18c6c17c6c16b6c1,
        0x5b6c14c6c13c6c12c6c11c6c10c6c0fd6c0ed6c0de6c0ce6c0bf6c0af6c0a06c,
        0x0916c0816c0726c0636c0546c0456c0366c0276c0186c00a6bffb6bfec6bfde6,
        0xbfcf6bfc16bfb26bfa46bf956bf876bf796bf6b6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf096befb6beed6bedf6bed26bec46beb76bea96be9c6be8f6be816be7,
        0x46be676be5a6be4d6be406be336be266be196be0c6bdff6bdf26bde66bdd96bd,
        0xcd6bdc06bdb46bda76bd9b6bd8e6bd826bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd226bd166bd0b6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcaf6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc366bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe26bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb566bb4d6bb436bb3a6bb316bb276bb1e6bb,
        0x156bb0c6bb026baf96baf06bae76bade6bad66bacd6bac46babb6bab36baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba206ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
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

private def grid := tile 142 212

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
        checkHeight grid (reachTick 142 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 212 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 212 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 212 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P212
