import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fd763f5763e8763d5763bc7639f7637c7635476328762f6762bf7628,
        0x476243761ff761b57616876116760c1760677600a75fa975f4475edc75e7175e,
        0x0375d9275d1e75ca775c2e75bb275b3475ab475a32759ae75928758a07581775,
        0x78c7570075673755e475555754c475433753a07530d7527a751e675151750bc7,
        0x502674f9074efa74e6474dcd74d3674ca074c0974b7274adc74a46749af74919,
        0x74883747ee74758746c37462f7459a7450674473743e07434d742bb742297419,
        0x8741077407773fe773f5873eca73e3c73dae73d2173c9573c0a73b7e73af473a,
        0x6a739e173958738d073849737c27373c736b773632735ae7352a734a77342573,
        0x3a373322732a273222731a373125730a77302a72fad72f3172eb672e3b72dc17,
        0x2d4872ccf72c5772bdf72b6872af272a7c72a07729927291e728ab72838727c6,
        0x72754726e372672726027259372524724b672448723db7236e72302722967222,
        0xb721c172157720ed720847201c71fb471f4d71ee671e7f71e1a71db471d4f71c,
        0xeb71c8771c2371bc071b5e71afc71a9a71a39719d97197871919718b97185b71,
        0x7fc7179e71741716e4716877162b715cf7157471519714be714647140a713b17,
        0x135871300712a871250711f8711a27114b710f57109f7104a70ff570fa070f4c,
        0x70ef870ea470e5170dfe70dac70d5a70d0870cb770c6670c1570bc470b7470b2,
        0x570ad570a8670a38709e97099b7094e70900708b3708667081a707ce70782707,
        0x36706eb706a0706567060c705c2705787052e704e57049d704547040c703c470,
        0x37c70335702ee702a7702607021a701d47018e7014970104700bf7007a700356,
        0xfff16ffad6ff6a6ff266fee36fea06fe5e6fe1b6fdd96fd976fd566fd146fcd3,
        0x6fc926fc526fc116fbd16fb916fb516fb126fad36fa946fa556fa166f9d86f99,
        0xa6f95c6f91e6f8e16f8a36f8666f82a6f7ed6f7b16f7746f7386f6fd6f6c16f6,
        0x866f64b6f6106f5d56f59b6f5606f5266f4ec6f4b26f4796f4406f4076f3ce6f,
        0x3956f35c6f3246f2ec6f2b46f27c6f2446f20d6f1d66f19f6f1686f1316f0fb6,
        0xf0c46f08e6f0586f0226efed6efb76ef826ef4d6ef186eee36eeaf6ee7a6ee46,
        0x6ee126edde6edab6ed776ed446ed106ecdd6ecaa6ec786ec456ec136ebe06eba,
        0xe6eb7c6eb4b6eb196eae86eab66ea856ea546ea236e9f26e9c26e9926e9616e9,
        0x316e9016e8d16e8a26e8726e8436e8146e7e56e7b66e7876e7586e72a6e6fb6e,
        0x6cd6e69f6e6716e6436e6166e5e86e5bb6e58e6e5606e5336e5076e4da6e4ad6,
        0xe4816e4556e4286e3fc6e3d06e3a56e3796e34d6e3226e2f76e2cc6e2a16e276,
        0x6e24b6e2206e1f66e1cb6e1a16e1776e14d6e1236e0f96e0d06e0a66e07d6e05,
        0x36e02a6e0016dfd86dfaf6df876df5e6df366df0d6dee56debd6de956de6d6de,
        0x456de1e6ddf66ddcf6dda76dd806dd596dd326dd0b6dce46dcbe6dc976dc716d,
        0xc4a6dc246dbfe6dbd86dbb26db8c6db666db416db1b6daf66dad16daac6da876,
        0xda626da3d6da186d9f36d9cf6d9aa6d9866d9626d93e6d9196d8f66d8d26d8ae,
        0x6d88a6d8676d8436d8206d7fd6d7d96d7b66d7936d7716d74e6d72b6d7096d6e,
        0x66d6c46d6a16d67f6d65d6d63b6d6196d5f76d5d56d5b46d5926d5716d54f6d5,
        0x2e6d50d6d4ec6d4cb6d4aa6d4896d4686d4486d4276d4076d3e66d3c66d3a66d,
        0x3866d3666d3466d3266d3066d2e66d2c76d2a76d2886d2686d2496d22a6d20b6,
        0xd1ec6d1cd6d1ae6d18f6d1716d1526d1336d1156d0f76d0d86d0ba6d09c6d07e,
        0x6d0606d0426d0246d0076cfe96cfcc6cfae6cf916cf736cf566cf396cf1c6cef,
        0xf6cee26cec56cea96ce8c6ce6f6ce536ce366ce1a6cdfe6cde16cdc56cda96cd,
        0x8d6cd716cd566cd3a6cd1e6cd026cce76cccb6ccb06cc956cc7a6cc5e6cc436c,
        0xc286cc0d6cbf26cbd86cbbd6cba26cb886cb6d6cb536cb386cb1e6cb046caea6,
        0xcad06cab66ca9c6ca826ca686ca4e6ca356ca1b6ca026c9e86c9cf6c9b56c99c,
        0x6c9836c96a6c9516c9386c91f6c9066c8ed6c8d56c8bc6c8a46c88b6c8736c85,
        0xa6c8426c82a6c8126c7fa6c7e16c7ca6c7b26c79a6c7826c76a6c7536c73b6c7,
        0x246c70c6c6f56c6de6c6c66c6af6c6986c6816c66a6c6536c63c6c6266c60f6c,
        0x5f86c5e26c5cb6c5b56c59e6c5886c5726c55b6c5456c52f6c5196c5036c4ed6,
        0xc4d86c4c26c4ac6c4966c4816c46b6c4566c4406c42b6c4166c4016c3ec6c3d6,
        0x6c3c16c3ac6c3986c3836c36e6c3596c3446c3306c31b6c3076c2f26c2de6c2c,
        0xa6c2b66c2a16c28d6c2796c2656c2516c23d6c2296c2166c2026c1ee6c1db6c1,
        0xc76c1b46c1a06c18d6c17a6c1666c1536c1406c12d6c11a6c1076c0f46c0e16c,
        0x0ce6c0bc6c0a96c0976c0846c0716c05f6c04d6c03a6c0286c0166c0046bff26,
        0xbfe06bfce6bfbc6bfaa6bf986bf866bf746bf636bf516bf406bf2e6bf1d6bf0b,
        0x6befa6bee96bed86bec76beb56bea46be936be836be726be616be506be3f6be2,
        0xf6be1e6be0e6bdfd6bded6bddc6bdcc6bdbc6bdac6bd9b6bd8b6bd7b6bd6b6bd,
        0x5b6bd4b6bd3c6bd2c6bd1c6bd0c6bcfd6bced6bcde6bcce6bcbf6bcb06bca06b,
        0xc916bc826bc736bc646bc556bc466bc376bc286bc196bc0a6bbfc6bbed6bbde6,
        0xbbd06bbc16bbb36bba56bb966bb886bb7a6bb6c6bb5d6bb4f6bb416bb336bb26,
        0x6bb186bb0a6bafc6baee6bae16bad36bac66bab86baab6ba9d6ba906ba836ba7,
        0x66ba686ba5b6ba4e6ba416ba346ba276ba1a6ba0e6ba016b9f46b9e86b9db6b9,
        0xce6b9c26b9b56b9a96b99d6b9906b9846b9786b96c6b9606b9546b9486b93c6b,
        0x9306b9246b9186b90d6b9016b8f56b8ea6b8de6b8d36b8c86b8bc6b8b16b8a66,
        0xb89a6b88f6b8846b8796b86e6b8636b8586b84d6b8436b8386b82d6b8236b818,
        0x6b80e6b8036b7f96b7ee6b7e46b7da6b7cf6b7c56b7bb6b7b16b7a76b79d6b79,
        0x36b7896b7806b7766b76c6b7636b7596b74f6b7466b73c6b7336b72a6b7206b7,
        0x176b70e6b7056b6fc6b6f36b6ea6b6e16b6d86b6cf6b6c66b6be6b6b56b6ac6b,
        0x6a46b69b6b6936b68a6b6826b67a6b6726b6696b6616b6596b6516b6496b6416,
        0xb6396b6316b62a6b6226b61a6b6136b60b6b6046b5fc6b5f56b5ed6b5e66b5df,
        0x6b5d86b5d06b5c96b5c26b5bb6b5b46b5ad6b5a76b5a06b5996b5926b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5536b54c6b5466b5406b53a6b5,
        0x356b52f6b5296b5236b51e6b5186b5126b50d6b5076b5026b4fd6b4f76b4f26b,
        0x4ed6b4e86b4e36b4de6b4d96b4d46b4cf6b4ca6b4c66b4c16b4bc6b4b86b4b36,
        0xb4af6b4aa6b4a66b4a16b49d6b4996b4956b4916b48d6b4896b4856b4816b47d,
        0x6b4796b4766b4726b46e6b46b6b4676b4646b4616b45d6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b43f6b43d6b43a6b4376b4356b4326b4306b4,
        0x2e6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763ff763f9763ee763de763c8763ae7638e763687633e7630f762da762a17626,
        0x376221761da7618f7613f760eb760947603875fd975f7675f1075ea775e3a75d,
        0xca75d5875ce275c6a75bf075b7375af475a73759ef7596a758e47585b757d175,
        0x746756b97562b7559c7550c7547b753e975357752c37522f7519b75106750707,
        0x4fdb74f4574eae74e1874d8174ceb74c5474bbd74b2774a90749fa74964748ce,
        0x74838747a37470d74679745e474550744bc74429743967430474272741e07414,
        0xf740bf7402f73f9f73f1173e8273df573d6873cdb73c4f73bc473b3973aaf73a,
        0x257399c739147388c738057377f736f973674735f07356c734e973466733e473,
        0x363732e273262731e373164730e67306872feb72f6f72ef472e7972dfe72d847,
        0x2d0b72c9372c1b72ba472b2d72ab772a41729cc72958728e472871727ff7278d,
        0x7271b726aa7263a725ca7255b724ed7247f72411723a472338722cc72261721f,
        0x67218c72122720b97205071fe871f8071f1971eb271e4c71de771d8271d1d71c,
        0xb971c5571bf271b8f71b2d71acb71a6a71a09719a871948718e97188a7182b71,
        0x7cd7176f71712716b571659715fd715a171546714eb7149171437713de713847,
        0x132c712d37127c71224711cd7117671120710ca710747101f70fca70f7670f22,
        0x70ece70e7b70e2870dd570d8370d3170cdf70c8e70c3d70bed70b9c70b4d70af,
        0xd70aae70a5f70a10709c27097470927708da7088d70840707f4707a87075c707,
        0x11706c67067b70631705e67059d705537050a704c17047870430703e8703a070,
        0x35870311702ca702837023d701f7701b17016b70126700e17009c70058700136,
        0xffcf6ff8c6ff486ff056fec26fe7f6fe3d6fdfa6fdb86fd776fd356fcf46fcb3,
        0x6fc726fc316fbf16fbb16fb716fb326faf26fab36fa746fa356f9f76f9b96f97,
        0xb6f93d6f8ff6f8c26f8856f8486f80b6f7cf6f7926f7566f71b6f6df6f6a36f6,
        0x686f62d6f5f26f5b86f57d6f5436f5096f4cf6f4966f45c6f4236f3ea6f3b16f,
        0x3796f3406f3086f2d06f2986f2606f2296f1f16f1ba6f1836f14c6f1166f0df6,
        0xf0a96f0736f03d6f0086efd26ef9d6ef686ef336eefe6eec96ee956ee606ee2c,
        0x6edf86edc46ed916ed5d6ed2a6ecf76ecc46ec916ec5e6ec2c6ebfa6ebc76eb9,
        0x56eb636eb326eb006eacf6ea9e6ea6d6ea3c6ea0b6e9da6e9aa6e9796e9496e9,
        0x196e8e96e8ba6e88a6e85b6e82b6e7fc6e7cd6e79e6e7706e7416e7136e6e46e,
        0x6b66e6886e65a6e62c6e5ff6e5d16e5a46e5776e54a6e51d6e4f06e4c46e4976,
        0xe46b6e43e6e4126e3e66e3ba6e38f6e3636e3386e30c6e2e16e2b66e28b6e260,
        0x6e2366e20b6e1e16e1b66e18c6e1626e1386e10e6e0e46e0bb6e0916e0686e03,
        0xf6e0166dfed6dfc46df9b6df726df4a6df216def96ded16dea96de816de596de,
        0x316de0a6dde26ddbb6dd946dd6c6dd456dd1e6dcf86dcd16dcaa6dc846dc5d6d,
        0xc376dc116dbeb6dbc56db9f6db796db546db2e6db096dae36dabe6da996da746,
        0xda4f6da2a6da066d9e16d9bc6d9986d9746d9506d92b6d9076d8e46d8c06d89c,
        0x6d8786d8556d8326d80e6d7eb6d7c86d7a56d7826d75f6d73c6d71a6d6f76d6d,
        0x56d6b26d6906d66e6d64c6d62a6d6086d5e66d5c56d5a36d5826d5606d53f6d5,
        0x1e6d4fc6d4db6d4ba6d4996d4796d4586d4376d4176d3f66d3d66d3b66d3966d,
        0x3766d3566d3366d3166d2f66d2d66d2b76d2976d2786d2596d2396d21a6d1fb6,
        0xd1dc6d1bd6d19f6d1806d1616d1436d1246d1066d0e86d0c96d0ab6d08d6d06f,
        0x6d0516d0336d0166cff86cfda6cfbd6cf9f6cf826cf656cf486cf2b6cf0e6cef,
        0x16ced46ceb76ce9a6ce7e6ce616ce456ce286ce0c6cdf06cdd36cdb76cd9b6cd,
        0x7f6cd636cd486cd2c6cd106ccf56ccd96ccbe6cca26cc876cc6c6cc516cc366c,
        0xc1b6cc006cbe56cbca6cbb06cb956cb7a6cb606cb466cb2b6cb116caf76cadd6,
        0xcac36caa96ca8f6ca756ca5b6ca416ca286ca0e6c9f56c9db6c9c26c9a96c990,
        0x6c9766c95d6c9446c92b6c9136c8fa6c8e16c8c86c8b06c8976c87f6c8666c84,
        0xe6c8366c81e6c8066c7ed6c7d66c7be6c7a66c78e6c7766c75f6c7476c72f6c7,
        0x186c7016c6e96c6d26c6bb6c6a46c68d6c6766c65f6c6486c6316c61a6c6046c,
        0x5ed6c5d66c5c06c5a96c5936c57d6c5676c5506c53a6c5246c50e6c4f86c4e26,
        0xc4cd6c4b76c4a16c48c6c4766c4616c44b6c4366c4216c40b6c3f66c3e16c3cc,
        0x6c3b76c3a26c38d6c3786c3646c34f6c33a6c3266c3116c2fd6c2e86c2d46c2c,
        0x06c2ab6c2976c2836c26f6c25b6c2476c2336c2206c20c6c1f86c1e56c1d16c1,
        0xbd6c1aa6c1976c1836c1706c15d6c14a6c1376c1236c1106c0fe6c0eb6c0d86c,
        0x0c56c0b26c0a06c08d6c07b6c0686c0566c0436c0316c01f6c00d6bffb6bfe96,
        0xbfd76bfc56bfb36bfa16bf8f6bf7d6bf6c6bf5a6bf486bf376bf266bf146bf03,
        0x6bef26bee06becf6bebe6bead6be9c6be8b6be7a6be696be586be486be376be2,
        0x66be166be056bdf56bde56bdd46bdc46bdb46bda36bd936bd836bd736bd636bd,
        0x536bd446bd346bd246bd146bd056bcf56bce66bcd66bcc76bcb76bca86bc996b,
        0xc896bc7a6bc6b6bc5c6bc4d6bc3e6bc2f6bc216bc126bc036bbf46bbe66bbd76,
        0xbbc96bbba6bbac6bb9d6bb8f6bb816bb736bb656bb566bb486bb3a6bb2c6bb1f,
        0x6bb116bb036baf56bae86bada6bacc6babf6bab16baa46ba976ba896ba7c6ba6,
        0xf6ba626ba556ba486ba3b6ba2e6ba216ba146ba076b9fb6b9ee6b9e16b9d56b9,
        0xc86b9bc6b9af6b9a36b9976b98a6b97e6b9726b9666b95a6b94e6b9426b9366b,
        0x92a6b91e6b9136b9076b8fb6b8f06b8e46b8d96b8cd6b8c26b8b76b8ab6b8a06,
        0xb8956b88a6b87f6b8746b8696b85e6b8536b8486b83d6b8336b8286b81d6b813,
        0x6b8086b7fe6b7f36b7e96b7df6b7d56b7ca6b7c06b7b66b7ac6b7a26b7986b78,
        0xe6b7856b77b6b7716b7676b75e6b7546b74b6b7416b7386b72e6b7256b71c6b7,
        0x136b7096b7006b6f76b6ee6b6e56b6dc6b6d46b6cb6b6c26b6b96b6b16b6a86b,
        0x6a06b6976b68f6b6866b67e6b6766b66d6b6656b65d6b6556b64d6b6456b63d6,
        0xb6356b62e6b6266b61e6b6166b60f6b6076b6006b5f86b5f16b5ea6b5e26b5db,
        0x6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5966b58f6b5886b58,
        0x26b57b6b5756b56f6b5686b5626b55c6b5566b54f6b5496b5436b53d6b5386b5,
        0x326b52c6b5266b5206b51b6b5156b5106b50a6b5056b4ff6b4fa6b4f56b4f06b,
        0x4ea6b4e56b4e06b4db6b4d66b4d16b4cd6b4c86b4c36b4be6b4ba6b4b56b4b16,
        0xb4ac6b4a86b4a46b49f6b49b6b4976b4936b48f6b48b6b4876b4836b47f6b47b,
        0x6b4786b4746b4706b46d6b4696b4666b4626b45f6b45c6b4586b4556b4526b44,
        0xf6b44c6b4496b4466b4436b4416b43e6b43b6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 185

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
        checkHeight grid (reachTick 141 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 185 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 185 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 185 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 185 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 185 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 185 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P185
