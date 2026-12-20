import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793f5793d2793997934a792e67926e791e1791437909478fd378f0378e2,
        0x778d3e78c4878b4878a41789307881a786fc785da784b37838a7825e7812e77f,
        0xfe77ecd77d9b77c6977b3777a06778d6777a87767a7754f77424772fc771d777,
        0x0b376f9276e7376d5776c3d76b2676a11768ff767f0766e4765da764d3763ce7,
        0x62cc761cd760d075fd675edf75dea75cf875c0875b1b75a3075948758627577e,
        0x7569d755be754e1754077532e7525875184750b374fe374f1574e4974d8074cb,
        0x874bf274b2e74a6c749ab748ed7483074775746bc746047454f7449a743e7743,
        0x3674287741d97412c7408173fd873f3073e8973de473d4073c9e73bfc73b5d73,
        0xabe73a2173985738ea73850737b8737217368b735f673563734d07343f733ae7,
        0x331f732917320473178730ed7306272fd972f5172eca72e4472dbf72d3a72cb7,
        0x72c3572bb372b3272ab372a33729b572938728bc72840727c57274b726d27265,
        0xa725e27256b724f57247f7240b7239772323722b17223f721ce7215d720ee720,
        0x7f7201071fa271f3571ec971e5d71df171d8771d1d71cb371c4b71be271b7b71,
        0xb1471aad71a47719e27197d71919718b571852717f07178e7172c716cb7166a7,
        0x160a715ab7154c714ed7148f71432713d5713787131c712c1712657120b711b0,
        0x71157710fd710a47104c70ff470f9c70f4570eee70e9870e4270dec70d9770d4,
        0x370cee70c9a70c4770bf470ba170b4f70afd70aab70a5a70a09709b970968709,
        0x19708c97087a7082c707dd7078f70742706f4706a77065b7060e705c27057770,
        0x52b704e0704967044b70401703b87036e70325702dc702947024c70204701bc7,
        0x01757012e700e7700a17005b700156ffcf6ff8a6ff456ff006febc6fe786fe34,
        0x6fdf06fdad6fd6a6fd276fce46fca26fc606fc1e6fbdd6fb9c6fb5a6fb1a6fad,
        0x96fa996fa596fa196f9d96f99a6f95b6f91c6f8de6f89f6f8616f8236f7e66f7,
        0xa86f76b6f72e6f6f16f6b56f6786f63c6f6006f5c56f5896f54e6f5136f4d86f,
        0x49d6f4636f4296f3ef6f3b56f37c6f3426f3096f2d06f2976f25f6f2266f1ee6,
        0xf1b66f17e6f1476f10f6f0d86f0a16f06a6f0346effd6efc76ef916ef5b6ef25,
        0x6eef06eeba6ee856ee506ee1b6ede76edb26ed7e6ed4a6ed166ece26ecaf6ec7,
        0xb6ec486ec156ebe26ebaf6eb7c6eb4a6eb186eae66eab46ea826ea506ea1f6e9,
        0xee6e9bc6e98b6e95b6e92a6e8f96e8c96e8996e8696e8396e8096e7d96e7aa6e,
        0x77b6e74c6e71d6e6ee6e6bf6e6906e6626e6346e6066e5d86e5aa6e57c6e54e6,
        0xe5216e4f46e4c76e49a6e46d6e4406e4136e3e76e3bb6e38e6e3626e3366e30b,
        0x6e2df6e2b36e2886e25d6e2326e2076e1dc6e1b16e1866e15c6e1316e1076e0d,
        0xd6e0b36e0896e0606e0366e00c6dfe36dfba6df916df686df3f6df166deed6de,
        0xc56de9c6de746de4c6de246ddfc6ddd46ddac6dd856dd5d6dd366dd0f6dce76d,
        0xcc06dc9a6dc736dc4c6dc256dbff6dbd96dbb26db8c6db666db406db1b6daf56,
        0xdacf6daaa6da846da5f6da3a6da156d9f06d9cb6d9a66d9826d95d6d9396d914,
        0x6d8f06d8cc6d8a86d8846d8606d83c6d8196d7f56d7d26d7ae6d78b6d7686d74,
        0x56d7226d6ff6d6dd6d6ba6d6976d6756d6536d6306d60e6d5ec6d5ca6d5a86d5,
        0x866d5656d5436d5226d5006d4df6d4be6d49d6d47b6d45b6d43a6d4196d3f86d,
        0x3d86d3b76d3976d3766d3566d3366d3166d2f66d2d66d2b66d2976d2776d2576,
        0xd2386d2196d1f96d1da6d1bb6d19c6d17d6d15e6d13f6d1216d1026d0e46d0c5,
        0x6d0a76d0896d06a6d04c6d02e6d0106cff36cfd56cfb76cf9a6cf7c6cf5f6cf4,
        0x16cf246cf076ceea6cecd6ceb06ce936ce766ce596ce3d6ce206ce036cde76cd,
        0xcb6cdae6cd926cd766cd5a6cd3e6cd226cd076cceb6cccf6ccb46cc986cc7d6c,
        0xc616cc466cc2b6cc106cbf56cbda6cbbf6cba46cb896cb6f6cb546cb396cb1f6,
        0xcb056caea6cad06cab66ca9c6ca826ca686ca4e6ca346ca1a6ca016c9e76c9ce,
        0x6c9b46c99b6c9816c9686c94f6c9366c91d6c9046c8eb6c8d26c8b96c8a16c88,
        0x86c8706c8576c83f6c8266c80e6c7f66c7de6c7c66c7ae6c7966c77e6c7666c7,
        0x4e6c7366c71f6c7076c6f06c6d86c6c16c6aa6c6936c67b6c6646c64d6c6366c,
        0x6206c6096c5f26c5db6c5c56c5ae6c5986c5816c56b6c5546c53e6c5286c5126,
        0xc4fc6c4e66c4d06c4ba6c4a46c48f6c4796c4636c44e6c4386c4236c40d6c3f8,
        0x6c3e36c3ce6c3b96c3a46c38f6c37a6c3656c3506c33b6c3276c3126c2fd6c2e,
        0x96c2d46c2c06c2ac6c2976c2836c26f6c25b6c2476c2336c21f6c20b6c1f86c1,
        0xe46c1d06c1bd6c1a96c1956c1826c16f6c15b6c1486c1356c1226c10f6c0fc6c,
        0x0e96c0d66c0c36c0b06c09e6c08b6c0786c0666c0536c0416c02e6c01c6c00a6,
        0xbff86bfe56bfd36bfc16bfaf6bf9d6bf8c6bf7a6bf686bf566bf456bf336bf22,
        0x6bf106beff6beed6bedc6becb6beba6bea96be986be866be766be656be546be4,
        0x36be326be226be116be006bdf06bddf6bdcf6bdbf6bdae6bd9e6bd8e6bd7e6bd,
        0x6e6bd5e6bd4e6bd3e6bd2e6bd1e6bd0e6bcff6bcef6bce06bcd06bcc16bcb16b,
        0xca26bc926bc836bc746bc656bc566bc476bc386bc296bc1a6bc0b6bbfc6bbee6,
        0xbbdf6bbd06bbc26bbb36bba56bb966bb886bb7a6bb6c6bb5d6bb4f6bb416bb33,
        0x6bb256bb176bb096bafc6baee6bae06bad36bac56bab76baaa6ba9d6ba8f6ba8,
        0x26ba756ba676ba5a6ba4d6ba406ba336ba266ba196ba0c6b9ff6b9f36b9e66b9,
        0xd96b9cd6b9c06b9b46b9a76b99b6b98f6b9826b9766b96a6b95e6b9526b9466b,
        0x93a6b92e6b9226b9166b90a6b8ff6b8f36b8e76b8dc6b8d06b8c56b8ba6b8ae6,
        0xb8a36b8986b88d6b8816b8766b86b6b8606b8556b84b6b8406b8356b82a6b820,
        0x6b8156b80b6b8006b7f66b7eb6b7e16b7d76b7cc6b7c26b7b86b7ae6b7a46b79,
        0xa6b7906b7866b77c6b7726b7696b75f6b7556b74c6b7426b7396b7306b7266b7,
        0x1d6b7146b70a6b7016b6f86b6ef6b6e66b6dd6b6d46b6cb6b6c36b6ba6b6b16b,
        0x6a96b6a06b6986b68f6b6876b67e6b6766b66e6b6666b65d6b6556b64d6b6456,
        0xb63d6b6356b62e6b6266b61e6b6166b60f6b6076b6006b5f86b5f16b5e96b5e2,
        0x6b5db6b5d46b5cd6b5c56b5be6b5b76b5b06b5aa6b5a36b59c6b5956b58f6b58,
        0x86b5816b57b6b5746b56e6b5686b5616b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5256b5206b51a6b5146b50f6b5096b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e46b4df6b4da6b4d56b4d16b4cc6b4c76b4c26b4bd6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fa793e3793b67937279318792aa7922879192790eb7903378f6b78e9478db,
        0x278cc278bc778ac3789b7788a47878a7866a785457841d782f3781c57809577f,
        0x6477e3377d0177bcf77a9d7796d7783d7770f775e3774b87738f772687714477,
        0x02176f0176de476cc976bb076a9b7698776877767697665e765557644f7634c7,
        0x624b7614e7605275f5a75e6475d7075c7f75b9175aa5759bb758d4757ef7570d,
        0x7562d7554f754737539a752c3751ee7511b7504a74f7b74eaf74de474d1b74c5,
        0x474b8f74acc74a0b7494c7488e747d27471874660745a9744f4744407438f742,
        0xde7423074182740d77402c73f8373edc73e3673d9273cee73c4d73bac73b0d73,
        0xa6f739d2739377389d738047376c736d673640735ac7351973487733f6733667,
        0x32d87324a731bd73132730a77301e72f9572f0d72e8772e0172d7c72cf972c76,
        0x72bf472b7272af272a73729f472977728fa7287e72802727887270e726967261,
        0xd725a672530724ba72445723d07235d722ea72278722067219572125720b6720,
        0x4771fd971f6c71eff71e9271e2771dbc71d5271ce871c7f71c1671bae71b4771,
        0xae071a7a71a15719b07194b718e77188471821717be7175d716fb7169b7163a7,
        0x15db7157b7151d714be7146171403713a67134a712ee7129371238711dd71183,
        0x7112a710d1710787102070fc870f7170f1a70ec370e6d70e1770dc270d6d70d1,
        0x870cc470c7170c1d70bca70b7870b2670ad470a8270a31709e17099070940708,
        0xf1708a27085370804707b6707687071b706ce7068170634705e87059d7055170,
        0x506704bb7047170426703dd703937034a70301702b87027070228701e0701997,
        0x01517010b700c47007e700386fff26ffad6ff686ff236fede6fe9a6fe566fe12,
        0x6fdcf6fd8b6fd486fd066fcc36fc816fc3f6fbfe6fbbc6fb7b6fb3a6faf96fab,
        0x96fa796fa396f9f96f9ba6f97b6f93c6f8fd6f8be6f8806f8426f8046f7c76f7,
        0x896f74c6f70f6f6d36f6966f65a6f61e6f5e26f5a76f56b6f5306f4f56f4bb6f,
        0x4806f4466f40c6f3d26f3986f35f6f3266f2ec6f2b46f27b6f2436f20a6f1d26,
        0xf19a6f1636f12b6f0f46f0bd6f0866f04f6f0186efe26efac6ef766ef406ef0b,
        0x6eed56eea06ee6b6ee366ee016edcc6ed986ed646ed306ecfc6ecc86ec956ec6,
        0x16ec2e6ebfb6ebc86eb966eb636eb316eaff6eacd6ea9b6ea696ea386ea066e9,
        0xd56e9a46e9736e9426e9126e8e16e8b16e8816e8516e8216e7f16e7c26e7926e,
        0x7636e7346e7056e6d66e6a86e6796e64b6e61d6e5ef6e5c16e5936e5656e5386,
        0xe50a6e4dd6e4b06e4836e4566e42a6e3fd6e3d16e3a46e3786e34c6e3206e2f5,
        0x6e2c96e29e6e2726e2476e21c6e1f16e1c66e19c6e1716e1476e11c6e0f26e0c,
        0x86e09e6e0746e04b6e0216dff86dfce6dfa56df7c6df536df2a6df026ded96de,
        0xb16de886de606de386de106dde86ddc06dd996dd716dd4a6dd226dcfb6dcd46d,
        0xcad6dc866dc5f6dc396dc126dbec6dbc66db9f6db796db536db2d6db086dae26,
        0xdabc6da976da726da4c6da276da026d9dd6d9b96d9946d96f6d94b6d9266d902,
        0x6d8de6d8ba6d8966d8726d84e6d82b6d8076d7e36d7c06d79d6d77a6d7576d73,
        0x46d7116d6ee6d6cb6d6a96d6866d6646d6416d61f6d5fd6d5db6d5b96d5976d5,
        0x766d5546d5326d5116d4f06d4ce6d4ad6d48c6d46b6d44a6d4296d4096d3e86d,
        0x3c76d3a76d3876d3666d3466d3266d3066d2e66d2c66d2a66d2876d2676d2486,
        0xd2286d2096d1ea6d1cb6d1ac6d18d6d16e6d14f6d1306d1116d0f36d0d46d0b6,
        0x6d0986d07a6d05b6d03d6d01f6d0026cfe46cfc66cfa86cf8b6cf6d6cf506cf3,
        0x36cf156cef86cedb6cebe6cea16ce846ce686ce4b6ce2e6ce126cdf56cdd96cd,
        0xbd6cda06cd846cd686cd4c6cd306cd146ccf96ccdd6ccc16cca66cc8a6cc6f6c,
        0xc546cc386cc1d6cc026cbe76cbcc6cbb16cb976cb7c6cb616cb476cb2c6cb126,
        0xcaf76cadd6cac36caa96ca8f6ca756ca5b6ca416ca276ca0e6c9f46c9da6c9c1,
        0x6c9a76c98e6c9756c95c6c9426c9296c9106c8f76c8df6c8c66c8ad6c8946c87,
        0xc6c8636c84b6c8326c81a6c8026c7ea6c7d26c7ba6c7a26c78a6c7726c75a6c7,
        0x426c72b6c7136c6fc6c6e46c6cd6c6b56c69e6c6876c6706c6596c6426c62b6c,
        0x6146c5fd6c5e76c5d06c5b96c5a36c58c6c5766c5606c5496c5336c51d6c5076,
        0xc4f16c4db6c4c56c4af6c4996c4846c46e6c4586c4436c42d6c4186c4036c3ee,
        0x6c3d86c3c36c3ae6c3996c3846c36f6c35a6c3466c3316c31c6c3086c2f36c2d,
        0xf6c2ca6c2b66c2a26c28d6c2796c2656c2516c23d6c2296c2156c2016c1ee6c1,
        0xda6c1c66c1b36c19f6c18c6c1786c1656c1526c13f6c12b6c1186c1056c0f26c,
        0x0df6c0cc6c0ba6c0a76c0946c0826c06f6c05c6c04a6c0386c0256c0136c0016,
        0xbfef6bfdc6bfca6bfb86bfa66bf956bf836bf716bf5f6bf4e6bf3c6bf2a6bf19,
        0x6bf076bef66bee56bed36bec26beb16bea06be8f6be7e6be6d6be5c6be4b6be3,
        0xb6be2a6be196be096bdf86bde86bdd76bdc76bdb76bda66bd966bd866bd766bd,
        0x666bd566bd466bd366bd266bd166bd076bcf76bce76bcd86bcc86bcb96bca96b,
        0xc9a6bc8b6bc7c6bc6c6bc5d6bc4e6bc3f6bc306bc216bc136bc046bbf56bbe66,
        0xbbd86bbc96bbbb6bbac6bb9e6bb8f6bb816bb736bb656bb566bb486bb3a6bb2c,
        0x6bb1e6bb106bb036baf56bae76bad96bacc6babe6bab16baa36ba966ba886ba7,
        0xb6ba6e6ba616ba546ba466ba396ba2c6ba206ba136ba066b9f96b9ec6b9e06b9,
        0xd36b9c66b9ba6b9ae6b9a16b9956b9886b97c6b9706b9646b9586b94c6b9406b,
        0x9346b9286b91c6b9106b9056b8f96b8ed6b8e26b8d66b8cb6b8bf6b8b46b8a96,
        0xb89d6b8926b8876b87c6b8716b8666b85b6b8506b8456b83a6b8306b8256b81a,
        0x6b8106b8056b7fb6b7f06b7e66b7dc6b7d16b7c76b7bd6b7b36b7a96b79f6b79,
        0x56b78b6b7816b7776b76e6b7646b75a6b7516b7476b73e6b7346b72b6b7226b7,
        0x186b70f6b7066b6fd6b6f46b6eb6b6e26b6d96b6d06b6c76b6be6b6b66b6ad6b,
        0x6a46b69c6b6936b68b6b6836b67a6b6726b66a6b6616b6596b6516b6496b6416,
        0xb6396b6326b62a6b6226b61a6b6136b60b6b6036b5fc6b5f56b5ed6b5e66b5df,
        0x6b5d76b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b59f6b5996b5926b58b6b58,
        0x56b57e6b5786b5716b56b6b5656b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5286b5226b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a06b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46d6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 197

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
        checkHeight grid (reachTick 141 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 197 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 197 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 197 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 197 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 197 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 197 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P197
