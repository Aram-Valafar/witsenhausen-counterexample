import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f27a3c77a3817a3207a2a57a2137a1677a0a779fd379eeb79df379ce,
        0xd79bd979ab97998e7985b79720795e07949a7935079203790b578f6578e1378c,
        0xc278b7178a21788d27878578639784f0783aa782667812577fe677eab77d7377,
        0xc3e77b0d779de778b37778b7766777546774287730d771f6770e276fd176ec37,
        0x6db976cb176bad76aac769ad768b2767b9766c4765d1764e1763f47630976221,
        0x7613b7605875f7875e9a75dbe75ce575c0e75b3975a6775997758c8757fc7573,
        0x37566b755a5754e17541f7535f752a1751e57512a7507174fba74f0574e5274d,
        0xa074cef74c4174b9474ae874a3e74996748ef74849747a57470274661745c174,
        0x52274485743e97434e742b57421d74186740f07405b73fc873f3673ea473e147,
        0x3d8673cf873c6b73bdf73b5573acb73a42739bb73934738af7382a737a673723,
        0x736a173620735a073521734a373425733a97332d732b273238731bf73146730c,
        0xe7305772fe172f6c72ef772e8372e1072d9e72d2c72cbb72c4b72bdb72b6c72a,
        0xfe72a9072a23729b77294b728e0728767280c727a37273a726d27266b7260472,
        0x59e72538724d37246f7240b723a872345722e37228172220721bf7215f720ff7,
        0x20a07204271fe471f8671f2971ecc71e7071e1471db971d5e71d0471caa71c51,
        0x71bf871ba071b4871af071a9971a42719ec7199671941718ec7189771843717e,
        0xf7179c71749716f6716a47165271601715af7155f7150e714be7146f71420713,
        0xd17138271334712e6712997124c711ff711b3711677111b710cf710847103a70,
        0xfef70fa570f5b70f1270ec970e8070e3770def70da770d6070d1870cd170c8b7,
        0x0c4470bfe70bb870b7370b2d70ae870aa470a5f70a1b709d770994709507090d,
        0x708cb708887084670804707c2707817073f706fe706be7067d7063d705fd705b,
        0xd7057e7053f70500704c1704837044470406703c87038b7034e70311702d4702,
        0x977025b7021e701e2701a77016b70130700f5700ba7007f700457000b6ffd16f,
        0xf976ff5d6ff246feeb6feb26fe796fe406fe086fdd06fd986fd606fd286fcf16,
        0xfcba6fc836fc4c6fc156fbdf6fba86fb726fb3c6fb076fad16fa9c6fa676fa32,
        0x6f9fd6f9c86f9946f9606f92c6f8f86f8c46f8906f85d6f82a6f7f76f7c46f79,
        0x16f75f6f72c6f6fa6f6c86f6966f6646f6336f6016f5d06f59f6f56e6f53e6f5,
        0x0d6f4dc6f4ac6f47c6f44c6f41c6f3ed6f3bd6f38e6f35f6f32f6f3016f2d26f,
        0x2a36f2756f2466f2186f1ea6f1bc6f18f6f1616f1336f1066f0d96f0ac6f07f6,
        0xf0526f0266eff96efcd6efa16ef756ef496ef1d6eef16eec66ee9a6ee6f6ee44,
        0x6ee196edee6edc36ed996ed6e6ed446ed196ecef6ecc56ec9b6ec726ec486ec1,
        0xf6ebf56ebcc6eba36eb7a6eb516eb286eb006ead76eaaf6ea876ea5e6ea366ea,
        0x0e6e9e76e9bf6e9976e9706e9496e9216e8fa6e8d36e8ac6e8866e85f6e8386e,
        0x8126e7ec6e7c66e79f6e7796e7546e72e6e7086e6e36e6bd6e6986e6736e64d6,
        0xe6286e6046e5df6e5ba6e5956e5716e54d6e5286e5046e4e06e4bc6e4986e474,
        0x6e4516e42d6e40a6e3e66e3c36e3a06e37d6e35a6e3376e3146e2f26e2cf6e2a,
        0xc6e28a6e2686e2466e2236e2016e1e06e1be6e19c6e17a6e1596e1376e1166e0,
        0xf56e0d46e0b36e0926e0716e0506e02f6e00f6dfee6dfce6dfad6df8d6df6d6d,
        0xf4d6df2d6df0d6deed6dece6deae6de8e6de6f6de506de306de116ddf26ddd36,
        0xddb46dd956dd766dd586dd396dd1b6dcfc6dcde6dcbf6dca16dc836dc656dc47,
        0x6dc296dc0c6dbee6dbd06dbb36db956db786db5b6db3d6db206db036dae66dac,
        0x96daad6da906da736da576da3a6da1e6da016d9e56d9c96d9ad6d9916d9756d9,
        0x596d93d6d9226d9066d8ea6d8cf6d8b36d8986d87d6d8626d8476d82b6d8116d,
        0x7f66d7db6d7c06d7a56d78b6d7706d7566d73b6d7216d7076d6ed6d6d36d6b96,
        0xd69f6d6856d66b6d6516d6386d61e6d6046d5eb6d5d26d5b86d59f6d5866d56d,
        0x6d5546d53b6d5226d5096d4f06d4d86d4bf6d4a66d48e6d4766d45d6d4456d42,
        0xd6d4156d3fd6d3e56d3cd6d3b56d39d6d3856d36d6d3566d33e6d3276d30f6d2,
        0xf86d2e16d2ca6d2b26d29b6d2846d26d6d2576d2406d2296d2126d1fc6d1e56d,
        0x1cf6d1b86d1a26d18b6d1756d15f6d1496d1336d11d6d1076d0f16d0db6d0c66,
        0xd0b06d09a6d0856d06f6d05a6d0446d02f6d01a6d0056cff06cfda6cfc56cfb1,
        0x6cf9c6cf876cf726cf5d6cf496cf346cf206cf0b6cef76cee26cece6ceba6cea,
        0x66ce926ce7e6ce6a6ce566ce426ce2e6ce1a6ce076cdf36cde06cdcc6cdb96cd,
        0xa56cd926cd7f6cd6b6cd586cd456cd326cd1f6cd0c6ccf96cce76ccd46ccc16c,
        0xcaf6cc9c6cc896cc776cc656cc526cc406cc2e6cc1c6cc096cbf76cbe56cbd36,
        0xcbc26cbb06cb9e6cb8c6cb7b6cb696cb576cb466cb346cb236cb126cb016caef,
        0x6cade6cacd6cabc6caab6ca9a6ca896ca786ca686ca576ca466ca366ca256ca1,
        0x56ca046c9f46c9e36c9d36c9c36c9b36c9a36c9926c9826c9736c9636c9536c9,
        0x436c9336c9246c9146c9046c8f56c8e56c8d66c8c76c8b76c8a86c8996c88a6c,
        0x87b6c86c6c85d6c84e6c83f6c8306c8216c8126c8046c7f56c7e76c7d86c7ca6,
        0xc7bb6c7ad6c79f6c7906c7826c7746c7666c7586c74a6c73c6c72e6c7206c712,
        0x6c7056c6f76c6e96c6dc6c6ce6c6c16c6b36c6a66c6996c68c6c67e6c6716c66,
        0x46c6576c64a6c63d6c6306c6236c6176c60a6c5fd6c5f16c5e46c5d86c5cb6c5,
        0xbf6c5b26c5a66c59a6c58d6c5816c5756c5696c55d6c5516c5456c5396c52e6c,
        0x5226c5166c50b6c4ff6c4f36c4e86c4dc6c4d16c4c66c4ba6c4af6c4a46c4996,
        0xc48e6c4836c4786c46d6c4626c4576c44c6c4426c4376c42c6c4226c4176c40d,
        0x6c4026c3f86c3ee6c3e36c3d96c3cf6c3c56c3bb6c3b16c3a76c39d6c3936c38,
        0x96c3806c3766c36c6c3636c3596c3506c3466c33d6c3336c32a6c3216c3186c3,
        0x0f6c3056c2fc6c2f36c2eb6c2e26c2d96c2d06c2c76c2bf6c2b66c2ad6c2a56c,
        0x29c6c2946c28c6c2836c27b6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2336c22b6c2246c21c6c2146c20d6c2056c1fe6c1f76c1ef6c1e86c1e16c1d9,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1b06c1a96c1a26c19b6c1956c18e6c1876c18,
        0x16c17a6c1746c16e6c1676c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12b6c1266c1206c11a6c1156c10f6c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0ea6c0e56c0e06c0db6c0d66c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09b6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f97a3dd7a3a47a3507a2e27a25b7a1bc7a1067a03c79f5e79e6e79d6f79c6,
        0x279b4879a22798f3797bc7967f7953c793f4792a87915b7900b78eba78d6978c,
        0x1878ac7789787882a786dd785937844c78306781c47808477f4777e0e77cd777,
        0xba477a74779477781e776f8775d5774b677399772807716b7705876f4976e3d7,
        0x6d3476c2e76b2c76a2c7692f768357673e7664a765587646a7637e76294761ad,
        0x760c975fe775f0875e2b75d5175c7975ba375acf759fe7592f7586275797756c,
        0xe75607755427547f753bf752ff7524275187750cd7501574f5f74eab74df874d,
        0x4774c9874bea74b3e74a93749e9749427489b747f774753746b1746117457174,
        0x4d3744377439b7430174268741d17413a740a57401173f7e73eed73e5c73dcd7,
        0x3d3e73cb173c2573b9a73b1073a86739fe73977738f17386c737e873764736e2,
        0x73661735e073561734e273464733e77336b732ef73275731fb731827310a7309,
        0x37301c72fa672f3172ebd72e4a72dd772d6572cf372c8372c1372ba372b3572a,
        0xc772a59729ed7298172915728ab72841727d77276e727067269e72637725d172,
        0x56b72506724a17243d723d97237672314722b272250721ef7218f7212f720d07,
        0x20717201271fb571f5771efa71e9e71e4271de771d8c71d3171cd771c7e71c24,
        0x71bcc71b7471b1c71ac471a6e71a17719c17196b71916718c17186d71819717c,
        0x5717727171f716cd7167b71629715d87158771536714e67149771447713f8713,
        0xa97135b7130d712c07127271225711d97118d71141710f5710aa7105f7101470,
        0xfca70f8070f3670eed70ea470e5b70e1370dcb70d8370d3c70cf570cae70c677,
        0x0c2170bdb70b9570b5070b0b70ac670a8170a3d709f9709b5709727092f708ec,
        0x708a97086770825707e3707a1707607071f706de7069d7065d7061d705dd7059,
        0xe7055e7051f704e0704a27046370425703e7703aa7036c7032f702f2702b5702,
        0x797023c70200701c5701897014d70112700d77009d70062700286ffee6ffb46f,
        0xf7a6ff406ff076fece6fe956fe5c6fe246fdec6fdb46fd7c6fd446fd0c6fcd56,
        0xfc9e6fc676fc306fbfa6fbc36fb8d6fb576fb226faec6fab76fa816fa4c6fa17,
        0x6f9e36f9ae6f97a6f9466f9126f8de6f8aa6f8776f8436f8106f7dd6f7aa6f77,
        0x86f7456f7136f6e16f6af6f67d6f64c6f61a6f5e96f5b86f5876f5566f5256f4,
        0xf56f4c46f4946f4646f4346f4046f3d56f3a56f3766f3476f3186f2e96f2ba6f,
        0x28c6f25e6f22f6f2016f1d36f1a56f1786f14a6f11d6f0f06f0c26f0956f0696,
        0xf03c6f00f6efe36efb76ef8b6ef5f6ef336ef076eedb6eeb06ee856ee596ee2e,
        0x6ee036edd86edae6ed836ed596ed2f6ed046ecda6ecb06ec876ec5d6ec336ec0,
        0xa6ebe16ebb76eb8e6eb656eb3d6eb146eaeb6eac36ea9b6ea726ea4a6ea226e9,
        0xfb6e9d36e9ab6e9846e95c6e9356e90e6e8e76e8c06e8996e8726e84c6e8256e,
        0x7ff6e7d96e7b26e78c6e7666e7416e71b6e6f56e6d06e6aa6e6856e6606e63b6,
        0xe6166e5f16e5cc6e5a86e5836e55f6e53a6e5166e4f26e4ce6e4aa6e4866e463,
        0x6e43f6e41b6e3f86e3d56e3b16e38e6e36b6e3486e3266e3036e2e06e2be6e29,
        0xb6e2796e2576e2356e2126e1f16e1cf6e1ad6e18b6e16a6e1486e1276e1056e0,
        0xe46e0c36e0a26e0816e0606e0406e01f6dffe6dfde6dfbe6df9d6df7d6df5d6d,
        0xf3d6df1d6defd6dedd6debe6de9e6de7f6de5f6de406de216de016dde26ddc36,
        0xdda56dd866dd676dd486dd2a6dd0b6dced6dccf6dcb06dc926dc746dc566dc38,
        0x6dc1a6dbfd6dbdf6dbc26dba46db876db696db4c6db2f6db126daf56dad86dab,
        0xb6da9e6da826da656da486da2c6da106d9f36d9d76d9bb6d99f6d9836d9676d9,
        0x4b6d92f6d9146d8f86d8dd6d8c16d8a66d88a6d86f6d8546d8396d81e6d8036d,
        0x7e86d7cd6d7b36d7986d77e6d7636d7496d72e6d7146d6fa6d6e06d6c66d6ac6,
        0xd6926d6786d65e6d6446d62b6d6116d5f86d5de6d5c56d5ac6d5926d5796d560,
        0x6d5476d52e6d5156d4fd6d4e46d4cb6d4b36d49a6d4826d4696d4516d4396d42,
        0x16d4096d3f16d3d96d3c16d3a96d3916d3796d3626d34a6d3336d31b6d3046d2,
        0xec6d2d56d2be6d2a76d2906d2796d2626d24b6d2346d21e6d2076d1f06d1da6d,
        0x1c36d1ad6d1976d1806d16a6d1546d13e6d1286d1126d0fc6d0e66d0d06d0bb6,
        0xd0a56d08f6d07a6d0646d04f6d03a6d0246d00f6cffa6cfe56cfd06cfbb6cfa6,
        0x6cf916cf7c6cf686cf536cf3e6cf2a6cf156cf016ceed6ced86cec46ceb06ce9,
        0xc6ce886ce746ce606ce4c6ce386ce246ce116cdfd6cde96cdd66cdc26cdaf6cd,
        0x9c6cd886cd756cd626cd4f6cd3c6cd296cd166cd036ccf06ccdd6cccb6ccb86c,
        0xca56cc936cc806cc6e6cc5b6cc496cc376cc256cc136cc006cbee6cbdc6cbcb6,
        0xcbb96cba76cb956cb836cb726cb606cb4f6cb3d6cb2c6cb1a6cb096caf86cae7,
        0x6cad66cac46cab36caa36ca926ca816ca706ca5f6ca4e6ca3e6ca2d6ca1d6ca0,
        0xc6c9fc6c9eb6c9db6c9cb6c9bb6c9ab6c99a6c98a6c97a6c96b6c95b6c94b6c9,
        0x3b6c92b6c91c6c90c6c8fd6c8ed6c8de6c8ce6c8bf6c8b06c8a06c8916c8826c,
        0x8736c8646c8556c8466c8376c8286c81a6c80b6c7fc6c7ee6c7df6c7d16c7c26,
        0xc7b46c7a66c7976c7896c77b6c76d6c75f6c7516c7436c7356c7276c7196c70c,
        0x6c6fe6c6f06c6e36c6d56c6c86c6ba6c6ad6c69f6c6926c6856c6786c66b6c65,
        0xe6c6516c6446c6376c62a6c61d6c6106c6046c5f76c5ea6c5de6c5d16c5c56c5,
        0xb86c5ac6c5a06c5946c5876c57b6c56f6c5636c5576c54b6c53f6c5346c5286c,
        0x51c6c5106c5056c4f96c4ee6c4e26c4d76c4cb6c4c06c4b56c4aa6c49e6c4936,
        0xc4886c47d6c4726c4676c45d6c4526c4476c43c6c4326c4276c41d6c4126c408,
        0x6c3fd6c3f36c3e96c3de6c3d46c3ca6c3c06c3b66c3ac6c3a26c3986c38e6c38,
        0x46c37b6c3716c3676c35e6c3546c34b6c3416c3386c32f6c3266c31c6c3136c3,
        0x0a6c3016c2f86c2ef6c2e66c2dd6c2d46c2cc6c2c36c2ba6c2b26c2a96c2a16c,
        0x2986c2906c2886c27f6c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc22f6c2276c2206c2186c2116c2096c2026c1fa6c1f36c1ec6c1e46c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a56c19f6c1986c1916c18b6c1846c17,
        0xe6c1776c1716c16b6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0816c07e6c07a,
        0x6c0766c0736c06f6c06b6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 201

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
        checkHeight grid (reachTick 144 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 201 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 201 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 201 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 201 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 201 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 201 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P201
