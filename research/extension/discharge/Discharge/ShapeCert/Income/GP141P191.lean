import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfa77bea77bce77ba877b7777b3c77af677aa777a4e779eb779807790,
        0xc778907780c77780776ed77654775b57751077465773b577302772497718c770,
        0xcc7700976f4376e7a76daf76ce176c1276b4276a707699d768c9767f47671f76,
        0x649765747649d763c7762f27621c761477607375f9e75ecb75df875d2775c557,
        0x5b8575ab6759e87591b7584f75784756ba755f17552a754637539e752db75218,
        0x751577509774fd874f1b74e5e74da474cea74c3274b7b74ac574a117495e748a,
        0xc747fb7474c7469e745f1745467449b743f27434a742a4741fe7415a740b7740,
        0x1573f7473ed573e3673d9973cfc73c6173bc773b2e73a96739ff7396a738d573,
        0x841737ae7371d7368c735fc7356d734e073453733c77333c732b273229731a17,
        0x311a730937300e72f8972f0572e8272e0072d7f72cfe72c7f72c0072b8272b05,
        0x72a8872a0d72992729187289e72825727ad72736726c07264a725d572560724e,
        0xd7247a724077239672325722b472245721d572167720f97208c7201f71fb371f,
        0x4871edd71e7371e0a71da171d3871cd071c6971c0271b9c71b3671ad171a6d71,
        0xa09719a571942718e07187e7181c717bb7175b716fb7169b7163c715de715807,
        0x1522714c5714697140c713b171356712fb712a071246711ed711947113b710e3,
        0x7108b7103470fdd70f8670f3070edb70e8570e3070ddc70d8870d3470ce070c8,
        0xd70c3b70be970b9770b4570af470aa370a5370a03709b37096470915708c6708,
        0x787082a707dc7078f70742706f5706a97065d70611705c67057b70530704e670,
        0x49c7045270408703bf703767032e702e67029e702567020f701c8701817013a7,
        0x00f4700ae70068700236ffde6ff996ff556ff106fecc6fe886fe456fe026fdbf,
        0x6fd7c6fd3a6fcf76fcb56fc746fc326fbf16fbb06fb6f6fb2f6faef6faaf6fa6,
        0xf6fa306f9f06f9b16f9736f9346f8f66f8b86f87a6f83c6f7ff6f7c26f7856f7,
        0x486f70b6f6cf6f6936f6576f61b6f5e06f5a56f56a6f52f6f4f46f4ba6f4806f,
        0x4466f40c6f3d26f3996f3606f3276f2ee6f2b66f27d6f2456f20d6f1d56f19e6,
        0xf1666f12f6f0f86f0c16f08a6f0546f01e6efe76efb16ef7c6ef466ef116eedc,
        0x6eea66ee726ee3d6ee086edd46eda06ed6c6ed386ed046ecd16ec9e6ec6a6ec3,
        0x76ec056ebd26eb9f6eb6d6eb3b6eb096ead76eaa56ea746ea426ea116e9e06e9,
        0xaf6e97f6e94e6e91e6e8ed6e8bd6e88d6e85d6e82e6e7fe6e7cf6e79f6e7706e,
        0x7416e7136e6e46e6b56e6876e6596e62b6e5fd6e5cf6e5a16e5746e5466e5196,
        0xe4ec6e4bf6e4926e4666e4396e40d6e3e06e3b46e3886e35c6e3316e3056e2d9,
        0x6e2ae6e2836e2586e22d6e2026e1d76e1ad6e1826e1586e12e6e1036e0da6e0b,
        0x06e0866e05c6e0336e00a6dfe06dfb76df8e6df656df3d6df146deeb6dec36de,
        0x9b6de736de4a6de236ddfb6ddd36ddab6dd846dd5d6dd356dd0e6dce76dcc06d,
        0xc996dc736dc4c6dc266dbff6dbd96dbb36db8d6db676db416db1c6daf66dad06,
        0xdaab6da866da616da3c6da176d9f26d9cd6d9a86d9846d95f6d93b6d9176d8f3,
        0x6d8ce6d8ab6d8876d8636d83f6d81c6d7f86d7d56d7b26d78f6d76c6d7496d72,
        0x66d7036d6e06d6be6d69b6d6796d6576d6346d6126d5f06d5ce6d5ad6d58b6d5,
        0x696d5486d5266d5056d4e46d4c36d4a26d4816d4606d43f6d41e6d3fe6d3dd6d,
        0x3bd6d39c6d37c6d35c6d33c6d31c6d2fc6d2dc6d2bc6d29d6d27d6d25e6d23e6,
        0xd21f6d2006d1e16d1c16d1a36d1846d1656d1466d1286d1096d0eb6d0cc6d0ae,
        0x6d0906d0716d0536d0356d0186cffa6cfdc6cfbe6cfa16cf836cf666cf496cf2,
        0xb6cf0e6cef16ced46ceb76ce9a6ce7e6ce616ce446ce286ce0b6cdef6cdd36cd,
        0xb66cd9a6cd7e6cd626cd466cd2b6cd0f6ccf36ccd76ccbc6cca06cc856cc6a6c,
        0xc4f6cc336cc186cbfd6cbe26cbc76cbad6cb926cb776cb5d6cb426cb286cb0d6,
        0xcaf36cad96cabf6caa56ca8b6ca716ca576ca3d6ca236ca0a6c9f06c9d76c9bd,
        0x6c9a46c98b6c9716c9586c93f6c9266c90d6c8f46c8dc6c8c36c8aa6c8926c87,
        0x96c8616c8486c8306c8186c7ff6c7e76c7cf6c7b76c79f6c7876c7706c7586c7,
        0x406c7296c7116c6fa6c6e26c6cb6c6b46c69c6c6856c66e6c6576c6406c6296c,
        0x6136c5fc6c5e56c5cf6c5b86c5a26c58b6c5756c55e6c5486c5326c51c6c5066,
        0xc4f06c4da6c4c46c4ae6c4996c4836c46d6c4586c4426c42d6c4186c4026c3ed,
        0x6c3d86c3c36c3ae6c3996c3846c36f6c35a6c3456c3316c31c6c3086c2f36c2d,
        0xf6c2ca6c2b66c2a26c28d6c2796c2656c2516c23d6c2296c2166c2026c1ee6c1,
        0xda6c1c76c1b36c1a06c18c6c1796c1666c1526c13f6c12c6c1196c1066c0f36c,
        0x0e06c0cd6c0bb6c0a86c0956c0836c0706c05d6c04b6c0396c0266c0146c0026,
        0xbff06bfde6bfcc6bfba6bfa86bf966bf846bf726bf616bf4f6bf3d6bf2c6bf1a,
        0x6bf096bef86bee66bed56bec46beb36bea26be916be806be6f6be5e6be4d6be3,
        0xc6be2c6be1b6be0a6bdfa6bde96bdd96bdc96bdb86bda86bd986bd886bd786bd,
        0x686bd586bd486bd386bd286bd186bd096bcf96bce96bcda6bcca6bcbb6bcac6b,
        0xc9c6bc8d6bc7e6bc6f6bc606bc506bc416bc336bc246bc156bc066bbf76bbe96,
        0xbbda6bbcb6bbbd6bbae6bba06bb926bb836bb756bb676bb596bb4b6bb3d6bb2f,
        0x6bb216bb136bb056baf76baea6badc6bace6bac16bab36baa66ba986ba8b6ba7,
        0xe6ba716ba636ba566ba496ba3c6ba2f6ba226ba156ba086b9fc6b9ef6b9e26b9,
        0xd66b9c96b9bd6b9b06b9a46b9976b98b6b97f6b9736b9676b95a6b94e6b9426b,
        0x9376b92b6b91f6b9136b9076b8fc6b8f06b8e46b8d96b8ce6b8c26b8b76b8ab6,
        0xb8a06b8956b88a6b87f6b8746b8696b85e6b8536b8486b83d6b8326b8286b81d,
        0x6b8136b8086b7fe6b7f36b7e96b7de6b7d46b7ca6b7c06b7b66b7ac6b7a26b79,
        0x86b78e6b7846b77a6b7706b7676b75d6b7536b74a6b7406b7376b72e6b7246b7,
        0x1b6b7126b7096b6ff6b6f66b6ed6b6e46b6db6b6d36b6ca6b6c16b6b86b6b06b,
        0x6a76b69f6b6966b68e6b6856b67d6b6756b66c6b6646b65c6b6546b64c6b6446,
        0xb63c6b6346b62c6b6256b61d6b6156b60e6b6066b5ff6b5f76b5f06b5e86b5e1,
        0x6b5da6b5d36b5cb6b5c46b5bd6b5b66b5af6b5a96b5a26b59b6b5946b58e6b58,
        0x76b5806b57a6b5746b56d6b5676b5616b55a6b5546b54e6b5486b5426b53c6b5,
        0x366b5306b52a6b5256b51f6b5196b5146b50e6b5096b5036b4fe6b4f96b4f36b,
        0x4ee6b4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c66b4c26b4bd6b4b86b4b46,
        0xb4af6b4ab6b4a76b4a26b49e6b49a6b4966b4916b48d6b4896b4856b4826b47e,
        0x6b47a6b4766b4736b46f6b46b6b4686b4646b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfd77bf277bdc77bbb77b8f77b5977b1977ace77a7a77a1c779b577945778c,
        0xe7784d777c577736776a07760477562774ba7740d7735b772a5771ea7712c770,
        0x6a76fa576ede76e1476d4776c7976ba976ad876a06769327685e76789766b376,
        0x5de76508764327635c76286761b1760dc7600875f3475e6175d8f75cbd75bed7,
        0x5b1d75a4e75981758b4757e97571e756557558d754c6754007533c75279751b7,
        0x750f67503774f7974ebc74e0174d4674c8e74bd674b2074a6b749b7749047485,
        0x3747a3746f5746477459b744f0744467439e742f774251741ac741087406673f,
        0xc473f2473e8573de773d4a73cae73c1473b7a73ae273a4a739b47391f7388b73,
        0x7f773765736d473644735b573526734997340d73381732f77326d731e57315d7,
        0x30d67305072fcb72f4772ec372e4172dbf72d3e72cbe72c3f72bc172b4372ac6,
        0x72a4a729cf72954728db72862727e972772726fb726857260f7259a72526724b,
        0x372440723ce7235d722ec7227c7220d7219e72130720c37205671fe971f7e71f,
        0x1371ea871e3e71dd571d6c71d0471c9c71c3571bcf71b6971b0471a9f71a3a71,
        0x9d77197371911718af7184d717ec7178b7172b716cb7166c7160d715af715517,
        0x14f4714977143a713de7138371328712cd712737121a711c0711677110f710b7,
        0x7105f7100870fb270f5b70f0570eb070e5b70e0670db270d5e70d0a70cb770c6,
        0x470c1270bbf70b6e70b1c70acc70a7b70a2b709db7098b7093c708ed7089f708,
        0x5170803707b5707687071b706cf7068370637705ec705a0705557050b704c170,
        0x4777042d703e47039b703527030a702c27027a70232701eb701a47015d701177,
        0x00d17008b70046700006ffbb6ff776ff326feee6feaa6fe676fe236fde06fd9d,
        0x6fd5b6fd186fcd66fc956fc536fc126fbd16fb906fb4f6fb0f6facf6fa8f6fa4,
        0xf6fa106f9d16f9926f9536f9156f8d76f8996f85b6f81d6f7e06f7a36f7666f7,
        0x2a6f6ed6f6b16f6756f6396f5fe6f5c26f5876f54c6f5126f4d76f49d6f4636f,
        0x4296f3ef6f3b66f37c6f3436f30a6f2d26f2996f2616f2296f1f16f1b96f1826,
        0xf14a6f1136f0dc6f0a66f06f6f0396f0026efcc6ef976ef616ef2b6eef66eec1,
        0x6ee8c6ee576ee236edee6edba6ed866ed526ed1e6eceb6ecb76ec846ec516ec1,
        0xe6ebeb6ebb96eb866eb546eb226eaf06eabe6ea8d6ea5b6ea2a6e9f96e9c86e9,
        0x976e9666e9366e9056e8d56e8a56e8756e8456e8166e7e66e7b76e7886e7596e,
        0x72a6e6fb6e6cd6e69e6e6706e6426e6146e5e66e5b86e58b6e55d6e5306e5036,
        0xe4d66e4a96e47c6e44f6e4236e3f76e3ca6e39e6e3726e3466e31b6e2ef6e2c4,
        0x6e2986e26d6e2426e2176e1ed6e1c26e1976e16d6e1436e1186e0ee6e0c56e09,
        0xb6e0716e0486e01e6dff56dfcc6dfa36df7a6df516df286df006ded76deaf6de,
        0x876de5e6de376de0f6dde76ddbf6dd986dd706dd496dd226dcfb6dcd46dcad6d,
        0xc866dc5f6dc396dc136dbec6dbc66dba06db7a6db546db2e6db096dae36dabe6,
        0xda986da736da4e6da296da046d9df6d9bb6d9966d9716d94d6d9296d9056d8e1,
        0x6d8bd6d8996d8756d8516d82e6d80a6d7e76d7c36d7a06d77d6d75a6d7376d71,
        0x46d6f26d6cf6d6ad6d68a6d6686d6466d6236d6016d5df6d5be6d59c6d57a6d5,
        0x596d5376d5166d4f46d4d36d4b26d4916d4706d44f6d42f6d40e6d3ed6d3cd6d,
        0x3ac6d38c6d36c6d34c6d32c6d30c6d2ec6d2cc6d2ac6d28d6d26d6d24e6d22f6,
        0xd20f6d1f06d1d16d1b26d1936d1746d1556d1376d1186d0fa6d0db6d0bd6d09f,
        0x6d0816d0626d0446d0276d0096cfeb6cfcd6cfb06cf926cf756cf576cf3a6cf1,
        0xd6cf006cee36cec66cea96ce8c6ce6f6ce536ce366ce1a6cdfd6cde16cdc56cd,
        0xa86cd8c6cd706cd546cd386cd1d6cd016cce56ccca6ccae6cc936cc776cc5c6c,
        0xc416cc266cc0b6cbf06cbd56cbba6cb9f6cb856cb6a6cb4f6cb356cb1b6cb006,
        0xcae66cacc6cab26ca986ca7e6ca646ca4a6ca306ca176c9fd6c9e36c9ca6c9b1,
        0x6c9976c97e6c9656c94c6c9336c91a6c9016c8e86c8cf6c8b66c89e6c8856c86,
        0xd6c8546c83c6c8246c80b6c7f36c7db6c7c36c7ab6c7936c77b6c7646c74c6c7,
        0x346c71d6c7056c6ee6c6d76c6bf6c6a86c6916c67a6c6636c64c6c6356c61e6c,
        0x6076c5f16c5da6c5c36c5ad6c5966c5806c56a6c5536c53d6c5276c5116c4fb6,
        0xc4e56c4cf6c4b96c4a36c48e6c4786c4636c44d6c4386c4226c40d6c3f86c3e2,
        0x6c3cd6c3b86c3a36c38e6c3796c3656c3506c33b6c3266c3126c2fd6c2e96c2d,
        0x46c2c06c2ac6c2986c2836c26f6c25b6c2476c2336c21f6c20c6c1f86c1e46c1,
        0xd16c1bd6c1a96c1966c1836c16f6c15c6c1496c1366c1236c10f6c0fd6c0ea6c,
        0x0d76c0c46c0b16c09e6c08c6c0796c0676c0546c0426c02f6c01d6c00b6bff96,
        0xbfe76bfd56bfc36bfb16bf9f6bf8d6bf7b6bf696bf586bf466bf356bf236bf12,
        0x6bf006beef6bede6becc6bebb6beaa6be996be886be776be666be556be456be3,
        0x46be236be136be026bdf26bde16bdd16bdc16bdb06bda06bd906bd806bd706bd,
        0x606bd506bd406bd306bd206bd116bd016bcf16bce26bcd26bcc36bcb36bca46b,
        0xc956bc856bc766bc676bc586bc496bc3a6bc2b6bc1c6bc0d6bbff6bbf06bbe16,
        0xbbd36bbc46bbb66bba76bb996bb8b6bb7c6bb6e6bb606bb526bb446bb366bb28,
        0x6bb1a6bb0c6bafe6baf06bae36bad56bac86baba6baad6ba9f6ba926ba846ba7,
        0x76ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f56b9e96b9dc6b9,
        0xcf6b9c36b9b66b9aa6b99e6b9916b9856b9796b96d6b9616b9546b9486b93d6b,
        0x9316b9256b9196b90d6b9026b8f66b8ea6b8df6b8d36b8c86b8bc6b8b16b8a66,
        0xb89b6b88f6b8846b8796b86e6b8636b8586b84d6b8436b8386b82d6b8226b818,
        0x6b80d6b8036b7f86b7ee6b7e46b7d96b7cf6b7c56b7bb6b7b16b7a76b79d6b79,
        0x36b7896b77f6b7756b76c6b7626b7586b74f6b7456b73c6b7326b7296b7206b7,
        0x166b70d6b7046b6fb6b6f26b6e96b6e06b6d76b6ce6b6c56b6bd6b6b46b6ab6b,
        0x6a36b69a6b6926b6896b6816b6796b6706b6686b6606b6586b6506b6486b6406,
        0xb6386b6306b6286b6216b6196b6116b60a6b6026b5fb6b5f36b5ec6b5e56b5dd,
        0x6b5d66b5cf6b5c86b5c16b5ba6b5b36b5ac6b5a56b59e6b5986b5916b58a6b58,
        0x46b57d6b5776b5706b56a6b5646b55d6b5576b5516b54b6b5456b53f6b5396b5,
        0x336b52d6b5286b5226b51c6b5176b5116b50b6b5066b5016b4fb6b4f66b4f16b,
        0x4ec6b4e66b4e16b4dc6b4d76b4d26b4ce6b4c96b4c46b4bf6b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a46b4a06b49c6b4986b4946b48f6b48b6b4876b4846b4806b47c,
        0x6b4786b4746b4716b46d6b46a6b4666b4636b45f6b45c6b4596b4566b4536b45,
        0x06b44c6b44a6b4476b4446b4416b43e6b43c6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 191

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
        checkHeight grid (reachTick 141 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 191 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 191 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 191 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 191 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 191 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 191 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P191
