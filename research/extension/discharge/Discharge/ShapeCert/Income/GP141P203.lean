import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abe87ab9f7ab287aa847a9b67a8c47a7ab7a6777a5267a3bd7a2407a0b,
        0x479f1a79d7479bc679a147985d796a6794ed793337917d78fc978e1878c6b78a,
        0xc27891e7877f785e578450782c17813877fb577e3777cc077b4c779e07787977,
        0x717775bb7746377311771c47707d76f3a76dfc76cc376b8e76a5e769327680a7,
        0x66e7765c8764ad7639676282761737606675f5e75e5975d5875c5975b5e75a67,
        0x759727588075791756a6755bd754d6753f37531275234751587507f74fa874ed,
        0x474e0274d3274c6574b9a74ad074a097494474881747c0747027464474589744,
        0xd07441874362742ae741fc7414b7409c73fef73f4373e9973df073d4973ca373,
        0xbff73b5c73aba73a1a7397c738de73842737a77370e73676735df73549734b47,
        0x34217338f732fe7326e731df73151730c47303972fae72f2572e9c72e1572d8e,
        0x72d0872c8472c0072b7e72afc72a7b729fb7297c728fd7288072804727887270,
        0xd726937261a725a17252a724b37243d723c772353722df7226c721f972188721,
        0x17720a67203771fc871f5971eec71e7f71e1371da771d3c71cd271c6871bff71,
        0xb9671b2e71ac771a60719fa719947192f718cb7186771804717a17173e716dd7,
        0x167b7161b715bb7155b714fc7149d7143f713e17138471327712cb7127071214,
        0x711b97115f71105710ac7105370ffa70fa270f4a70ef370e9c70e4670df070d9,
        0xb70d4570cf170c9c70c4870bf570ba270b4f70afd70aab70a5970a08709b7709,
        0x6770916708c77087770828707da7078b7073d706f0706a37065670609705bd70,
        0x57170525704da7048f70445703fa703b0703677031d702d47028c70243701fb7,
        0x01b37016c70125700de70097700517000b6ffc56ff806ff3a6fef56feb16fe6c,
        0x6fe286fde56fda16fd5e6fd1b6fcd86fc966fc536fc116fbd06fb8e6fb4d6fb0,
        0xc6facc6fa8b6fa4b6fa0b6f9cb6f98c6f94d6f90e6f8cf6f8916f8526f8146f7,
        0xd66f7996f75c6f71f6f6e26f6a56f6696f62c6f5f06f5b56f5796f53e6f5036f,
        0x4c86f48d6f4526f4186f3de6f3a46f36b6f3316f2f86f2bf6f2866f24d6f2156,
        0xf1dd6f1a56f16d6f1356f0fe6f0c66f08f6f0586f0226efeb6efb56ef7f6ef49,
        0x6ef136eedd6eea86ee736ee3e6ee096edd46eda06ed6b6ed376ed036eccf6ec9,
        0xc6ec686ec356ec026ebcf6eb9c6eb696eb376eb056ead26eaa06ea6f6ea3d6ea,
        0x0b6e9da6e9a96e9786e9476e9166e8e66e8b56e8856e8556e8256e7f56e7c66e,
        0x7966e7676e7386e7096e6da6e6ab6e67d6e64e6e6206e5f26e5c46e5966e5686,
        0xe53a6e50d6e4e06e4b26e4856e4596e42c6e3ff6e3d36e3a66e37a6e34e6e322,
        0x6e2f66e2cb6e29f6e2746e2486e21d6e1f26e1c76e19d6e1726e1486e11d6e0f,
        0x36e0c96e09f6e0756e04b6e0226dff86dfcf6dfa56df7c6df536df2a6df026de,
        0xd96deb06de886de606de386de0f6dde86ddc06dd986dd706dd496dd226dcfa6d,
        0xcd36dcac6dc856dc5e6dc386dc116dbeb6dbc46db9e6db786db526db2c6db066,
        0xdae16dabb6da956da706da4b6da266da016d9dc6d9b76d9926d96d6d9496d924,
        0x6d9006d8dc6d8b86d8946d8706d84c6d8286d8056d7e16d7be6d79a6d7776d75,
        0x46d7316d70e6d6eb6d6c96d6a66d6836d6616d63f6d61c6d5fa6d5d86d5b66d5,
        0x946d5736d5516d52f6d50e6d4ec6d4cb6d4aa6d4896d4686d4476d4266d4056d,
        0x3e56d3c46d3a36d3836d3636d3436d3226d3026d2e26d2c36d2a36d2836d2636,
        0xd2446d2256d2056d1e66d1c76d1a86d1896d16a6d14b6d12c6d10e6d0ef6d0d1,
        0x6d0b26d0946d0766d0576d0396d01b6cffd6cfe06cfc26cfa46cf876cf696cf4,
        0xc6cf2e6cf116cef46ced76ceba6ce9d6ce806ce636ce466ce2a6ce0d6cdf16cd,
        0xd46cdb86cd9c6cd806cd646cd486cd2c6cd106ccf46ccd86ccbd6cca16cc866c,
        0xc6a6cc4f6cc346cc196cbfd6cbe26cbc76cbad6cb926cb776cb5c6cb426cb276,
        0xcb0d6caf36cad86cabe6caa46ca8a6ca706ca566ca3c6ca226ca096c9ef6c9d5,
        0x6c9bc6c9a26c9896c9706c9576c93d6c9246c90b6c8f26c8d96c8c16c8a86c88,
        0xf6c8776c85e6c8466c82d6c8156c7fd6c7e56c7cc6c7b46c79c6c7846c76d6c7,
        0x556c73d6c7256c70e6c6f66c6df6c6c86c6b06c6996c6826c66b6c6546c63d6c,
        0x6266c60f6c5f86c5e16c5cb6c5b46c59e6c5876c5716c55a6c5446c52e6c5186,
        0xc5026c4ec6c4d66c4c06c4aa6c4946c47e6c4696c4536c43e6c4286c4136c3fd,
        0x6c3e86c3d36c3be6c3a96c3946c37f6c36a6c3556c3406c32c6c3176c3026c2e,
        0xe6c2d96c2c56c2b06c29c6c2886c2746c2606c24c6c2386c2246c2106c1fc6c1,
        0xe86c1d56c1c16c1ad6c19a6c1866c1736c1606c14c6c1396c1266c1136c1006c,
        0x0ed6c0da6c0c76c0b46c0a26c08f6c07c6c06a6c0576c0456c0326c0206c00e6,
        0xbffb6bfe96bfd76bfc56bfb36bfa16bf8f6bf7d6bf6c6bf5a6bf486bf376bf25,
        0x6bf146bf026bef16bee06bece6bebd6beac6be9b6be8a6be796be686be576be4,
        0x66be356be256be146be036bdf36bde26bdd26bdc26bdb16bda16bd916bd816bd,
        0x716bd616bd516bd416bd316bd216bd116bd026bcf26bce26bcd36bcc36bcb46b,
        0xca46bc956bc866bc776bc676bc586bc496bc3a6bc2b6bc1c6bc0e6bbff6bbf06,
        0xbbe16bbd36bbc46bbb66bba76bb996bb8a6bb7c6bb6e6bb606bb526bb436bb35,
        0x6bb276bb196bb0c6bafe6baf06bae26bad56bac76bab96baac6ba9e6ba916ba8,
        0x46ba766ba696ba5c6ba4f6ba426ba356ba286ba1b6ba0e6ba016b9f46b9e86b9,
        0xdb6b9ce6b9c26b9b56b9a96b99d6b9906b9846b9786b96b6b95f6b9536b9476b,
        0x93b6b92f6b9236b9186b90c6b9006b8f56b8e96b8dd6b8d26b8c66b8bb6b8b06,
        0xb8a46b8996b88e6b8836b8786b86d6b8626b8576b84c6b8416b8366b82c6b821,
        0x6b8166b80c6b8016b7f76b7ec6b7e26b7d86b7cd6b7c36b7b96b7af6b7a56b79,
        0xb6b7916b7876b77d6b7736b76a6b7606b7566b74d6b7436b73a6b7306b7276b7,
        0x1e6b7146b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c36b6bb6b6b26b,
        0x6a96b6a16b6986b6906b6876b67f6b6776b66e6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6266b61f6b6176b60f6b6086b6006b5f96b5f16b5ea6b5e3,
        0x6b5db6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5966b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55b6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf47abc37ab637aad57aa1c7a93c7a8377a7107a5cd7a4707a2fc7a17779fe,
        0x479e4479c9b79aea799367977f795c67940d79255790a078eee78d3f78b93789,
        0xed7884c786af7851878386781fa7807477ef477d7977c0477a947792a777c677,
        0x6677750d773b9772697711f76fda76e9a76d5e76c2776af5769c77689d767787,
        0x665676539764207630b761f9760eb75fe175edb75dd775cd875bdb75ae2759eb,
        0x758f8758087571b75630755497546475382752a2751c6750eb7501374f3e74e6,
        0xa74d9a74ccb74bff74b3474a6c749a6748e27482074761746a2745e67452c744,
        0x74743bd7430874255741a3740f37404573f9873eed73e4473d9c73cf573c5073,
        0xbad73b0b73a6a739cb7392d73890737f47375a736c17362a73593734fe7346a7,
        0x33d873346732b573226731987310a7307e72ff372f6972ee072e5872dd172d4b,
        0x72cc672c4272bbf72b3c72abb72a3b729bb7293c728bf72842727c57274a726d,
        0x072656725dd72565724ee72477724027238d72319722a572232721c07214f720,
        0xde7206e71fff71f9071f2271eb571e4971ddd71d7171d0771c9d71c3371bca71,
        0xb6271afa71a9371a2d719c771962718fd7189971835717d27176f7170d716ac7,
        0x164b715eb7158b7152b714cc7146e71410713b371356712f97129d71242711e7,
        0x7118c71132710d87107f7102670fce70f7670f1f70ec870e7170e1b70dc570d7,
        0x070d1b70cc670c7270c1f70bcb70b7870b2670ad470a8270a30709df7098f709,
        0x3e708ef7089f7085070801707b27076470717706c97067c7062f705e37059770,
        0x54b70500704b57046a7041f703d57038b70342702f9702b0702677021f701d77,
        0x01907014870101700ba700747002e6ffe86ffa26ff5d6ff186fed36fe8f6fe4a,
        0x6fe066fdc36fd7f6fd3c6fcf96fcb76fc746fc326fbf16fbaf6fb6e6fb2d6fae,
        0xc6faab6fa6b6fa2b6f9eb6f9ac6f96c6f92d6f8ee6f8b06f8716f8336f7f56f7,
        0xb86f77a6f73d6f7006f6c36f6876f64a6f60e6f5d26f5976f55b6f5206f4e56f,
        0x4aa6f4706f4356f3fb6f3c16f3876f34e6f3156f2db6f2a26f26a6f2316f1f96,
        0xf1c16f1896f1516f1196f0e26f0ab6f0746f03d6f0066efd06ef9a6ef646ef2e,
        0x6eef86eec36ee8d6ee586ee236edee6edba6ed856ed516ed1d6ece96ecb56ec8,
        0x26ec4e6ec1b6ebe86ebb56eb836eb506eb1e6eaeb6eab96ea876ea566ea246e9,
        0xf36e9c16e9906e95f6e92f6e8fe6e8ce6e89d6e86d6e83d6e80d6e7de6e7ae6e,
        0x77f6e74f6e7206e6f16e6c26e6946e6656e6376e6096e5db6e5ad6e57f6e5516,
        0xe5246e4f66e4c96e49c6e46f6e4426e4156e3e96e3bd6e3906e3646e3386e30c,
        0x6e2e16e2b56e2896e25e6e2336e2086e1dd6e1b26e1876e15d6e1326e1086e0d,
        0xe6e0b46e08a6e0606e0366e00d6dfe36dfba6df916df686df3f6df166deed6de,
        0xc56de9c6de746de4c6de236ddfb6ddd46ddac6dd846dd5d6dd356dd0e6dce76d,
        0xcc06dc996dc726dc4b6dc246dbfe6dbd86dbb16db8b6db656db3f6db196daf36,
        0xdace6daa86da836da5d6da386da136d9ee6d9c96d9a46d9806d95b6d9376d912,
        0x6d8ee6d8ca6d8a66d8826d85e6d83a6d8166d7f36d7cf6d7ac6d7896d7666d74,
        0x36d7206d6fd6d6da6d6b76d6956d6726d6506d62d6d60b6d5e96d5c76d5a56d5,
        0x836d5626d5406d51f6d4fd6d4dc6d4ba6d4996d4786d4576d4366d4166d3f56d,
        0x3d46d3b46d3936d3736d3536d3326d3126d2f26d2d26d2b36d2936d2736d2546,
        0xd2346d2156d1f66d1d66d1b76d1986d1796d15a6d13c6d11d6d0fe6d0e06d0c1,
        0x6d0a36d0856d0666d0486d02a6d00c6cfee6cfd16cfb36cf956cf786cf5a6cf3,
        0xd6cf206cf026cee56cec86ceab6ce8e6ce726ce556ce386ce1c6cdff6cde36cd,
        0xc66cdaa6cd8e6cd726cd566cd3a6cd1e6cd026cce66cccb6ccaf6cc936cc786c,
        0xc5d6cc416cc266cc0b6cbf06cbd56cbba6cb9f6cb846cb6a6cb4f6cb356cb1a6,
        0xcb006cae56cacb6cab16ca976ca7d6ca636ca496ca2f6ca156c9fc6c9e26c9c9,
        0x6c9af6c9966c97c6c9636c94a6c9316c9186c8ff6c8e66c8cd6c8b46c89c6c88,
        0x36c86a6c8526c83a6c8216c8096c7f16c7d86c7c06c7a86c7906c7796c7616c7,
        0x496c7316c71a6c7026c6eb6c6d36c6bc6c6a56c68d6c6766c65f6c6486c6316c,
        0x61a6c6036c5ed6c5d66c5bf6c5a96c5926c57c6c5656c54f6c5396c5236c50d6,
        0xc4f76c4e16c4cb6c4b56c49f6c4896c4746c45e6c4486c4336c41d6c4086c3f3,
        0x6c3de6c3c86c3b36c39e6c3896c3746c35f6c34b6c3366c3216c30d6c2f86c2e,
        0x36c2cf6c2bb6c2a66c2926c27e6c26a6c2566c2426c22e6c21a6c2066c1f26c1,
        0xde6c1cb6c1b76c1a46c1906c17d6c1696c1566c1436c1306c11c6c1096c0f66c,
        0x0e36c0d16c0be6c0ab6c0986c0866c0736c0606c04e6c03b6c0296c0176c0056,
        0xbff26bfe06bfce6bfbc6bfaa6bf986bf866bf756bf636bf516bf3f6bf2e6bf1c,
        0x6bf0b6befa6bee86bed76bec66beb46bea36be926be816be706be5f6be4f6be3,
        0xe6be2d6be1c6be0c6bdfb6bdeb6bdda6bdca6bdb96bda96bd996bd896bd796bd,
        0x696bd596bd496bd396bd296bd196bd096bcfa6bcea6bcda6bccb6bcbb6bcac6b,
        0xc9d6bc8d6bc7e6bc6f6bc606bc516bc426bc336bc246bc156bc066bbf76bbe96,
        0xbbda6bbcb6bbbd6bbae6bba06bb926bb836bb756bb676bb596bb4a6bb3c6bb2e,
        0x6bb206bb136bb056baf76bae96badb6bace6bac06bab36baa56ba986ba8a6ba7,
        0xd6ba706ba636ba556ba486ba3b6ba2e6ba216ba146ba086b9fb6b9ee6b9e16b9,
        0xd56b9c86b9bc6b9af6b9a36b9966b98a6b97e6b9726b9656b9596b94d6b9416b,
        0x9356b9296b91e6b9126b9066b8fa6b8ef6b8e36b8d86b8cc6b8c16b8b56b8aa6,
        0xb89f6b8946b8886b87d6b8726b8676b85c6b8516b8466b83c6b8316b8266b81c,
        0x6b8116b8066b7fc6b7f16b7e76b7dd6b7d36b7c86b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7786b76f6b7656b75b6b7526b7486b73f6b7356b72c6b7226b7,
        0x196b7106b7076b6fe6b6f46b6eb6b6e26b6da6b6d16b6c86b6bf6b6b66b6ae6b,
        0x6a56b69d6b6946b68c6b6836b67b6b6736b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e66b5df,
        0x6b5d86b5d16b5c96b5c26b5bb6b5b46b5ad6b5a76b5a06b5996b5926b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5176b5126b50c6b5076b5016b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 203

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
        checkHeight grid (reachTick 141 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 203 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 203 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 203 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 203 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 203 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 203 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P203
