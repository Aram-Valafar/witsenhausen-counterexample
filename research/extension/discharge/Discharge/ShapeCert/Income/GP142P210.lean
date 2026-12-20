import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7ca7c7287c6237c4c37c3157c12c7bf077bcc17ba5b7b7e17b55a7b2d,
        0x17b0457adbc7ab377a8be7a64e7a3ea7a19179f4479d0579ad4798ae79694794,
        0x87792877909278ea978cca78af77892e78770785ba7840f7826c780d277f4177,
        0xdb777c3777abd7794a777de7767a7751c773c4772737712776fe176ea176d667,
        0x6c3176b00769d5768ae7678b7666e765547643f7632e76221761177601275f10,
        0x75e1175d1775c1f75b2b75a3a7594c758617577975694755b2754d3753f67531,
        0xc752447516f7509c74fcc74efe74e3374d6a74ca274bdd74b1a74a597499b748,
        0xde748237476a746b3745fd7454974498743e8743397428c741e1741377408f73,
        0xfe973f4473ea073dfe73d5e73cbe73c2173b8473ae973a4f739b77391f738897,
        0x37f473761736ce7363d735ad7351e734907340373378732ed73263731db73153,
        0x730cd7304772fc372f3f72ebd72e3b72dba72d3a72cbb72c3d72bc072b4472ac,
        0x872a4d729d47295b728e27286b727f47277f727097269572622725af7253d724,
        0xcb7245a723ea7237b7230d7229f72231721c572159720ee720837201971faf71,
        0xf4771ede71e7771e1071da971d4471cde71c7a71c1671bb271b4f71aed71a8b7,
        0x1a2a719c97196871909718a97184b717ec7178f71731716d5716787161d715c1,
        0x715667150c714b27145971400713a77134f712f7712a071249711f37119d7114,
        0x7710f27109d7104970ff570fa270f4f70efc70eaa70e5870e0670db570d6470d,
        0x1470cc470c7470c2570bd670b8770b3970aeb70a9d70a5070a03709b77096b70,
        0x91f708d3708887083d707f3707a97075f70715706cc706837063b705f2705aa7,
        0x05637051b704d47048d7044770401703bb7037570330702eb702a6702617021d,
        0x701d970196701527010f700cc7008a70047700056ffc36ff826ff406feff6feb,
        0xf6fe7e6fe3e6fdfe6fdbe6fd7e6fd3f6fd006fcc16fc836fc446fc066fbc86fb,
        0x8b6fb4d6fb106fad36fa976fa5a6fa1e6f9e26f9a66f96a6f92f6f8f46f8b96f,
        0x87e6f8436f8096f7cf6f7956f75b6f7226f6e96f6b06f6776f63e6f6066f5cd6,
        0xf5956f55d6f5266f4ee6f4b76f4806f4496f4126f3db6f3a56f36f6f3396f303,
        0x6f2ce6f2986f2636f22e6f1f96f1c46f1906f15b6f1276f0f36f0bf6f08c6f05,
        0x86f0256eff26efbf6ef8c6ef596ef276eef56eec26ee916ee5f6ee2d6edfc6ed,
        0xca6ed996ed686ed376ed076ecd66eca66ec756ec456ec156ebe66ebb66eb876e,
        0xb576eb286eaf96eaca6ea9c6ea6d6ea3f6ea106e9e26e9b46e9866e9596e92b6,
        0xe8fe6e8d06e8a36e8766e8496e81d6e7f06e7c46e7976e76b6e73f6e7136e6e7,
        0x6e6bc6e6906e6656e63a6e60f6e5e46e5b96e58e6e5636e5396e50f6e4e46e4b,
        0xa6e4906e4676e43d6e4136e3ea6e3c16e3976e36e6e3456e31c6e2f46e2cb6e2,
        0xa36e27a6e2526e22a6e2026e1da6e1b26e18a6e1636e13c6e1146e0ed6e0c66e,
        0x09f6e0786e0516e02b6e0046dfde6dfb76df916df6b6df456df1f6defa6ded46,
        0xdeae6de896de646de3e6de196ddf46ddcf6ddab6dd866dd616dd3d6dd186dcf4,
        0x6dcd06dcac6dc886dc646dc406dc1d6dbf96dbd66dbb26db8f6db6c6db496db2,
        0x66db036dae06dabe6da9b6da796da566da346da126d9f06d9ce6d9ac6d98a6d9,
        0x686d9476d9256d9046d8e26d8c16d8a06d87f6d85e6d83d6d81c6d7fb6d7db6d,
        0x7ba6d79a6d77a6d7596d7396d7196d6f96d6d96d6b96d69a6d67a6d65b6d63b6,
        0xd61c6d5fc6d5dd6d5be6d59f6d5806d5616d5436d5246d5056d4e76d4c86d4aa,
        0x6d48c6d46d6d44f6d4316d4136d3f66d3d86d3ba6d39d6d37f6d3626d3446d32,
        0x76d30a6d2ed6d2d06d2b36d2966d2796d25c6d2406d2236d2066d1ea6d1ce6d1,
        0xb16d1956d1796d15d6d1416d1256d10a6d0ee6d0d26d0b76d09b6d0806d0646d,
        0x0496d02e6d0136cff86cfdd6cfc26cfa76cf8c6cf726cf576cf3d6cf226cf086,
        0xceed6ced36ceb96ce9f6ce856ce6b6ce516ce376ce1e6ce046cdea6cdd16cdb7,
        0x6cd9e6cd856cd6c6cd526cd396cd206cd076ccee6ccd66ccbd6cca46cc8c6cc7,
        0x36cc5b6cc426cc2a6cc126cbf96cbe16cbc96cbb16cb996cb816cb6a6cb526cb,
        0x3a6cb236cb0b6caf46cadc6cac56caae6ca966ca7f6ca686ca516ca3a6ca236c,
        0xa0d6c9f66c9df6c9c96c9b26c99b6c9856c96f6c9586c9426c92c6c9166c9006,
        0xc8ea6c8d46c8be6c8a86c8936c87d6c8676c8526c83c6c8276c8126c7fc6c7e7,
        0x6c7d26c7bd6c7a86c7936c77e6c7696c7546c7406c72b6c7166c7026c6ed6c6d,
        0x96c6c46c6b06c69c6c6886c6746c6606c64c6c6386c6246c6106c5fc6c5e86c5,
        0xd56c5c16c5ae6c59a6c5876c5736c5606c54d6c53a6c5276c5146c5016c4ee6c,
        0x4db6c4c86c4b56c4a26c4906c47d6c46b6c4586c4466c4336c4216c40f6c3fd6,
        0xc3eb6c3d86c3c66c3b46c3a36c3916c37f6c36d6c35c6c34a6c3386c3276c315,
        0x6c3046c2f36c2e16c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c2596c2486c23,
        0x86c2276c2166c2066c1f56c1e56c1d46c1c46c1b46c1a46c1936c1836c1736c1,
        0x636c1536c1436c1346c1246c1146c1046c0f56c0e56c0d66c0c66c0b76c0a76c,
        0x0986c0896c07a6c06b6c05b6c04c6c03d6c02f6c0206c0116c0026bff36bfe56,
        0xbfd66bfc86bfb96bfab6bf9c6bf8e6bf806bf716bf636bf556bf476bf396bf2b,
        0x6bf1d6bf0f6bf026bef46bee66bed86becb6bebd6beb06bea26be956be886be7,
        0xa6be6d6be606be536be466be396be2c6be1f6be126be056bdf96bdec6bddf6bd,
        0xd36bdc66bdba6bdad6bda16bd946bd886bd7c6bd706bd646bd586bd4c6bd406b,
        0xd346bd286bd1c6bd106bd056bcf96bced6bce26bcd66bccb6bcc06bcb46bca96,
        0xbc9e6bc926bc876bc7c6bc716bc666bc5b6bc506bc466bc3b6bc306bc266bc1b,
        0x6bc106bc066bbfb6bbf16bbe76bbdc6bbd26bbc86bbbe6bbb46bbaa6bba06bb9,
        0x66bb8c6bb826bb786bb6e6bb656bb5b6bb526bb486bb3f6bb356bb2c6bb236bb,
        0x196bb106bb076bafe6baf56baec6bae36bada6bad16bac86babf6bab76baae6b,
        0xaa66ba9d6ba956ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba536ba4b6ba436,
        0xba3b6ba336ba2b6ba236ba1c6ba146ba0c6ba056b9fd6b9f66b9ef6b9e76b9e0,
        0x6b9d96b9d26b9ca6b9c36b9bc6b9b56b9ae6b9a86b9a16b99a6b9936b98d6b98,
        0x66b9806b9796b9736b96c6b9666b9606b95a6b9536b94d6b9476b9416b93b6b9,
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
        0x7c7e57c7797c6a57c5717c3e97c21d7c0157bddf7bb887b9187b6977b40f7b18,
        0x47aefa7ac737a9f57a7807a5167a2b87a06679e2079be8799bc7979d79589793,
        0x837918978f9a78db678bdd78a0f7884c78692784e27833b7819c7800777e7a77,
        0xcf577b7777a01778927772a775c97746f7731a771cb7708376f4076e0276cca7,
        0x6b9776a69769407681b766fb765e0764c8763b5762a67619b7609475f9075e90,
        0x75d9375c9a75ba475ab2759c2758d6757ec7570675622755427546475388752a,
        0xf751d9751057503474f6574e9874dce74d0574c3f74b7b74ab9749fa7493c748,
        0x80747c67470e74657745a3744f07443f74390742e2742367418c740e37403c73,
        0xf9673ef273e4f73dae73d0e73c6f73bd273b3673a9c73a027396b738d47383e7,
        0x37aa7371773685735f573565734d773449733bd73332732a87321f7319773110,
        0x7308a7300572f8172efe72e7c72dfa72d7a72cfb72c7c72bfe72b8272b0672a8,
        0xb72a10729977291e728a772830727b972744726cf7265b725e87257572504724,
        0x9372422723b372344722d572268721fb7218f72123720b87204e71fe471f7b71,
        0xf1271eab71e4371ddd71d7671d1171cac71c4871be471b8171b1e71abc71a5a7,
        0x19f97199871938718d97187a7181b717bd7176071703716a67164a715ef71594,
        0x71539714df714857142c713d37137b71323712cb712747121e711c8711727111,
        0xd710c8710737101f70fcb70f7870f2570ed370e8070e2f70ddd70d8c70d3c70c,
        0xec70c9c70c4c70bfd70bae70b6070b1270ac470a7770a2a709dd709917094570,
        0x8f9708ae7086370818707ce707847073a706f1706a87065f70616705ce705867,
        0x053f704f8704b17046a70424703de70398703527030d702c8702847023f701fb,
        0x701b77017470131700ee700ab70068700266ffe46ffa36ff616ff206fedf6fe9,
        0xe6fe5e6fe1e6fdde6fd9e6fd5f6fd206fce16fca26fc646fc256fbe76fbaa6fb,
        0x6c6fb2f6faf26fab56fa786fa3c6fa006f9c46f9886f94d6f9116f8d66f89b6f,
        0x8616f8266f7ec6f7b26f7786f73f6f7056f6cc6f6936f65a6f6226f5e96f5b16,
        0xf5796f5416f50a6f4d26f49b6f4646f42d6f3f76f3c06f38a6f3546f31e6f2e8,
        0x6f2b36f27e6f2486f2136f1df6f1aa6f1766f1416f10d6f0d96f0a66f0726f03,
        0xf6f00b6efd86efa56ef736ef406ef0e6eedc6eea96ee786ee466ee146ede36ed,
        0xb26ed816ed506ed1f6ecee6ecbe6ec8d6ec5d6ec2d6ebfe6ebce6eb9e6eb6f6e,
        0xb406eb116eae26eab36ea846ea566ea276e9f96e9cb6e99d6e96f6e9426e9146,
        0xe8e76e8ba6e88d6e8606e8336e8066e7da6e7ad6e7816e7556e7296e6fd6e6d2,
        0x6e6a66e67b6e64f6e6246e5f96e5ce6e5a36e5796e54e6e5246e4fa6e4cf6e4a,
        0x56e47b6e4526e4286e3ff6e3d56e3ac6e3836e35a6e3316e3086e2df6e2b76e2,
        0x8e6e2666e23e6e2166e1ee6e1c66e19e6e1776e14f6e1286e1016e0d96e0b26e,
        0x08b6e0656e03e6e0176dff16dfcb6dfa46df7e6df586df326df0c6dee76dec16,
        0xde9c6de766de516de2c6de076dde26ddbd6dd986dd746dd4f6dd2b6dd066dce2,
        0x6dcbe6dc9a6dc766dc526dc2f6dc0b6dbe76dbc46dba16db7d6db5a6db376db1,
        0x46daf26dacf6daac6da8a6da676da456da236da016d9df6d9bd6d99b6d9796d9,
        0x576d9366d9146d8f36d8d26d8b06d88f6d86e6d84d6d82d6d80c6d7eb6d7cb6d,
        0x7aa6d78a6d7696d7496d7296d7096d6e96d6c96d6aa6d68a6d66a6d64b6d62b6,
        0xd60c6d5ed6d5ce6d5af6d5906d5716d5526d5336d5156d4f66d4d76d4b96d49b,
        0x6d47d6d45e6d4406d4226d4056d3e76d3c96d3ab6d38e6d3706d3536d3366d31,
        0x86d2fb6d2de6d2c16d2a46d2876d26b6d24e6d2316d2156d1f86d1dc6d1c06d1,
        0xa36d1876d16b6d14f6d1336d1176d0fc6d0e06d0c46d0a96d08d6d0726d0576d,
        0x03c6d0206d0056cfea6cfcf6cfb56cf9a6cf7f6cf646cf4a6cf2f6cf156cefb6,
        0xcee06cec66ceac6ce926ce786ce5e6ce446ce2a6ce116cdf76cdde6cdc46cdab,
        0x6cd916cd786cd5f6cd466cd2d6cd146ccfb6cce26ccc96ccb16cc986cc7f6cc6,
        0x76cc4e6cc366cc1e6cc056cbed6cbd56cbbd6cba56cb8d6cb756cb5e6cb466cb,
        0x2e6cb176caff6cae86cad16cab96caa26ca8b6ca746ca5d6ca466ca2f6ca186c,
        0xa016c9ea6c9d46c9bd6c9a76c9906c97a6c9646c94d6c9376c9216c90b6c8f56,
        0xc8df6c8c96c8b36c89e6c8886c8726c85d6c8476c8326c81c6c8076c7f26c7dd,
        0x6c7c76c7b26c79d6c7886c7746c75f6c74a6c7356c7216c70c6c6f86c6e36c6c,
        0xf6c6ba6c6a66c6926c67e6c66a6c6566c6426c62e6c61a6c6066c5f26c5df6c5,
        0xcb6c5b76c5a46c5906c57d6c56a6c5576c5436c5306c51d6c50a6c4f76c4e46c,
        0x4d16c4bf6c4ac6c4996c4866c4746c4616c44f6c43d6c42a6c4186c4066c3f46,
        0xc3e16c3cf6c3bd6c3ac6c39a6c3886c3766c3646c3536c3416c3306c31e6c30d,
        0x6c2fb6c2ea6c2d96c2c86c2b66c2a56c2946c2836c2726c2626c2516c2406c22,
        0xf6c21f6c20e6c1fe6c1ed6c1dd6c1cc6c1bc6c1ac6c19b6c18b6c17b6c16b6c1,
        0x5b6c14b6c13b6c12c6c11c6c10c6c0fd6c0ed6c0dd6c0ce6c0be6c0af6c0a06c,
        0x0906c0816c0726c0636c0546c0456c0366c0276c0186c0096bffb6bfec6bfdd6,
        0xbfcf6bfc06bfb26bfa36bf956bf876bf796bf6a6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf086befb6beed6bedf6bed26bec46beb76bea96be9c6be8e6be816be7,
        0x46be676be596be4c6be3f6be326be256be196be0c6bdff6bdf26bde66bdd96bd,
        0xcc6bdc06bdb36bda76bd9b6bd8e6bd826bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd226bd166bd0a6bcff6bcf36bce86bcdc6bcd16bcc56bcba6bcaf6bca36,
        0xbc986bc8d6bc826bc776bc6c6bc616bc566bc4b6bc406bc366bc2b6bc206bc16,
        0x6bc0b6bc016bbf66bbec6bbe16bbd76bbcd6bbc36bbb96bbaf6bba56bb9b6bb9,
        0x16bb876bb7d6bb736bb6a6bb606bb566bb4d6bb436bb3a6bb306bb276bb1e6bb,
        0x156bb0b6bb026baf96baf06bae76bade6bad56bacd6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba1f6ba186ba106ba096ba016b9fa6b9f26b9eb6b9e46b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b9706b9696b9636b95d6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92d6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8716b86d6b8696b8666b8636b85f6b85c6b8596b8566b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 210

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
        checkHeight grid (reachTick 142 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 210 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 210 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 210 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 210 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 210 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 210 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P210
