import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fd763f4763e5763d0763b6763957636f7634376312762dc762a07625,
        0xf76218761cd7617d76129760cf760727601175fab75f4175ed475e6475def75d,
        0x7875cfe75c8075c0075b7d75af875a70759e67595a758cd7583d757ac7571975,
        0x685755f075559754c1754287538f752f475259751bd751217508474fe774f497,
        0x4eab74e0d74d6f74cd174c3374b9474af674a58749ba7491c7487f747e274745,
        0x746a87460c74570744d57443a7439f743067426c741d37413b740a37400c73f7,
        0x573edf73e4a73db573d2173c8e73bfb73b6973ad773a46739b67392773898738,
        0x0a7377d736f073664735d87354e734c47343b733b27332b732a37321d7319773,
        0x1127308e7300a72f8772f0572e8472e0372d8372d0372c8472c0672b8872b0c7,
        0x2a8f72a14729997291f728a57282c727b47273c726c57264f725d972564724ef,
        0x7247b724087239572323722b272241721d072160720f1720837201571fa771f3,
        0xa71ece71e6271df771d8c71d2271cb871c4f71be671b7e71b1771aaf71a49719,
        0xe37197d71918718b471850717ec7178971727716c47166371602715a17154171,
        0x4e17148271423713c47136671309712ac7124f711f3711977113c710e1710867,
        0x102c70fd370f7970f2070ec870e7070e1870dc170d6a70d1470cbd70c6870c12,
        0x70bbd70b6970b1570ac170a6d70a1a709c77097570923708d1708807082f707d,
        0xe7078e7073e706ee7069f7065070602705b37056570518704cb7047e70431703,
        0xe4703987034d70301702b67026b70221701d77018d70143700fa700b17006870,
        0x0206ffd86ff906ff486ff016feba6fe736fe2d6fde66fda06fd5b6fd156fcd06,
        0xfc8b6fc476fc036fbbe6fb7b6fb376faf46fab16fa6e6fa2b6f9e96f9a76f965,
        0x6f9246f8e36f8a16f8616f8206f7e06f7a06f7606f7206f6e16f6a26f6636f62,
        0x46f5e56f5a76f5696f52b6f4ee6f4b06f4736f4366f3f96f3bd6f3816f3446f3,
        0x096f2cd6f2916f2566f21b6f1e06f1a66f16b6f1316f0f76f0bd6f0836f04a6f,
        0x0116efd86ef9f6ef666ef2e6eef56eebd6ee856ee4e6ee166eddf6eda86ed716,
        0xed3a6ed036eccd6ec976ec606ec2b6ebf56ebbf6eb8a6eb556eb206eaeb6eab6,
        0x6ea826ea4d6ea196e9e56e9b16e97e6e94a6e9176e8e46e8b16e87e6e84b6e81,
        0x96e7e66e7b46e7826e7506e71e6e6ed6e6bb6e68a6e6596e6286e5f76e5c76e5,
        0x966e5666e5366e5066e4d66e4a66e4766e4476e4186e3e86e3b96e38b6e35c6e,
        0x32d6e2ff6e2d06e2a26e2746e2466e2196e1eb6e1bd6e1906e1636e1366e1096,
        0xe0dc6e0af6e0836e0576e02a6dffe6dfd26dfa66df7b6df4f6df236def86decd,
        0x6dea26de776de4c6de216ddf76ddcc6dda26dd786dd4d6dd236dcfa6dcd06dca,
        0x66dc7d6dc536dc2a6dc016dbd86dbaf6db866db5e6db356db0d6dae46dabc6da,
        0x946da6c6da446da1c6d9f56d9cd6d9a66d97f6d9576d9306d9096d8e26d8bc6d,
        0x8956d86f6d8486d8226d7fc6d7d66d7b06d78a6d7646d73e6d7196d6f36d6ce6,
        0xd6a96d6846d65f6d63a6d6156d5f06d5cb6d5a76d5826d55e6d53a6d5166d4f2,
        0x6d4ce6d4aa6d4866d4636d43f6d41c6d3f86d3d56d3b26d38f6d36c6d3496d32,
        0x66d3046d2e16d2bf6d29c6d27a6d2586d2366d2146d1f26d1d06d1ae6d18d6d1,
        0x6b6d14a6d1286d1076d0e66d0c56d0a46d0836d0626d0426d0216d0006cfe06c,
        0xfc06cf9f6cf7f6cf5f6cf3f6cf1f6ceff6cedf6cec06cea06ce816ce616ce426,
        0xce236ce046cde46cdc56cda76cd886cd696cd4a6cd2c6cd0d6ccef6ccd16ccb2,
        0x6cc946cc766cc586cc3a6cc1c6cbff6cbe16cbc36cba66cb886cb6b6cb4e6cb3,
        0x06cb136caf66cad96cabc6caa06ca836ca666ca4a6ca2d6ca116c9f46c9d86c9,
        0xbc6c9a06c9846c9686c94c6c9306c9146c8f96c8dd6c8c26c8a66c88b6c8706c,
        0x8546c8396c81e6c8036c7e86c7cd6c7b36c7986c77d6c7636c7486c72e6c7146,
        0xc6f96c6df6c6c56c6ab6c6916c6776c65d6c6436c62a6c6106c5f66c5dd6c5c4,
        0x6c5aa6c5916c5786c55f6c5466c52c6c5146c4fb6c4e26c4c96c4b06c4986c47,
        0xf6c4676c44f6c4366c41e6c4066c3ee6c3d66c3be6c3a66c38e6c3766c35e6c3,
        0x476c32f6c3176c3006c2e96c2d16c2ba6c2a36c28c6c2756c25e6c2476c2306c,
        0x2196c2026c1ec6c1d56c1be6c1a86c1916c17b6c1656c14f6c1386c1226c10c6,
        0xc0f66c0e06c0ca6c0b56c09f6c0896c0746c05e6c0496c0336c01e6c0086bff3,
        0x6bfde6bfc96bfb46bf9f6bf8a6bf756bf606bf4c6bf376bf226bf0e6bef96bee,
        0x56bed06bebc6bea86be936be7f6be6b6be576be436be2f6be1b6be086bdf46bd,
        0xe06bdcd6bdb96bda66bd926bd7f6bd6b6bd586bd456bd326bd1f6bd0c6bcf96b,
        0xce66bcd36bcc06bcad6bc9b6bc886bc766bc636bc516bc3e6bc2c6bc1a6bc076,
        0xbbf56bbe36bbd16bbbf6bbad6bb9b6bb896bb786bb666bb546bb436bb316bb20,
        0x6bb0e6bafd6baeb6bada6bac96bab86baa76ba966ba856ba746ba636ba526ba4,
        0x16ba316ba206ba0f6b9ff6b9ee6b9de6b9cd6b9bd6b9ad6b99d6b98c6b97c6b9,
        0x6c6b95c6b94c6b93c6b92d6b91d6b90d6b8fd6b8ee6b8de6b8cf6b8bf6b8b06b,
        0x8a16b8916b8826b8736b8646b8556b8466b8376b8286b8196b80a6b7fb6b7ed6,
        0xb7de6b7cf6b7c16b7b26b7a46b7966b7876b7796b76b6b75d6b74f6b7406b732,
        0x6b7256b7176b7096b6fb6b6ed6b6e06b6d26b6c46b6b76b6a96b69c6b68f6b68,
        0x16b6746b6676b65a6b64c6b63f6b6326b6256b6196b60c6b5ff6b5f26b5e66b5,
        0xd96b5cc6b5c06b5b36b5a76b59b6b58e6b5826b5766b56a6b55d6b5516b5456b,
        0x5396b52e6b5226b5166b50a6b4fe6b4f36b4e76b4dc6b4d06b4c56b4b96b4ae6,
        0xb4a36b4986b48c6b4816b4766b46b6b4606b4556b44a6b4406b4356b42a6b420,
        0x6b4156b40a6b4006b3f56b3eb6b3e16b3d66b3cc6b3c26b3b86b3ae6b3a46b39,
        0xa6b3906b3866b37c6b3726b3696b35f6b3556b34c6b3426b3396b32f6b3266b3,
        0x1d6b3146b30a6b3016b2f86b2ef6b2e66b2dd6b2d46b2cb6b2c36b2ba6b2b16b,
        0x2a96b2a06b2986b28f6b2876b27e6b2766b26e6b2666b25d6b2556b24d6b2456,
        0xb23d6b2356b22e6b2266b21e6b2166b20f6b2076b2006b1f86b1f16b1e96b1e2,
        0x6b1db6b1d46b1cd6b1c56b1be6b1b76b1b06b1aa6b1a36b19c6b1956b18f6b18,
        0x86b1816b17b6b1746b16e6b1686b1616b15b6b1556b14f6b1496b1436b13d6b1,
        0x376b1316b12b6b1256b1206b11a6b1146b10f6b1096b1046b0ff6b0f96b0f46b,
        0x0ef6b0ea6b0e46b0df6b0da6b0d56b0d16b0cc6b0c76b0c26b0be6b0b96b0b46,
        0xb0b06b0ab6b0a76b0a36b09e6b09a6b0966b0926b08e6b08a6b0866b0826b07e,
        0x6b07a6b0776b0736b06f6b06c6b0686b0656b0616b05e6b05b6b0586b0546b05,
        0x16b04e6b04b6b0486b0456b0436b0406b03d6b03a6b0386b0356b0336b0306b0,
        0x2e6b02c6b0296b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763ff763f9763ed763db763c3763a576382763597632b762f7762be7627f7623,
        0xb761f3761a576153760fc760a17604175fde75f7675f0b75e9c75e2975db375d,
        0x3a75cbf75c4075bbe75b3a75ab475a2b759a07591375885757f475762756cf75,
        0x63a755a47550d75474753db75341752a67520b7516f750d27503574f9874efa7,
        0x4e5c74dbe74d2074c8174be374b4574aa774a097496b748cd7483074793746f6,
        0x7465a745be7452274487743ec74352742b97421f74187740ef7405773fc073f2,
        0xa73e9473dff73d6b73cd773c4473bb173b2073a8e739fe7396e738df73851737,
        0xc373736736aa7361e73593735097347f733f67336e732e773260731da7315573,
        0x0d07304c72fc972f4672ec472e4372dc272d4372cc372c4572bc772b4a72acd7,
        0x2a51729d67295c728e272869727f072778727017268a726147259e72529724b5,
        0x72442723ce7235c722ea72279722087219872129720ba7204b71fde71f7071f0,
        0x471e9871e2c71dc171d5771ced71c8371c1a71bb271b4a71ae371a7c71a16719,
        0xb07194b718e6718827181e717bb71758716f57169471632715d1715717151171,
        0x4b171452713f47139571338712da7127d71221711c5711697110e710b4710597,
        0x0fff70fa670f4d70ef470e9c70e4470dec70d9570d3f70ce870c9370c3d70be8,
        0x70b9370b3f70aeb70a9770a44709f17099e7094c708fa708a97085770807707b,
        0x67076670716706c77067870629705da7058c7053f704f1704a4704577040b703,
        0xbe7037370327702dc7029170246701fc701b2701687011e700d57008c700446f,
        0xffc6ffb46ff6c6ff246fedd6fe966fe506fe096fdc36fd7e6fd386fcf36fcae6,
        0xfc696fc256fbe06fb9d6fb596fb156fad26fa8f6fa4d6fa0a6f9c86f9866f945,
        0x6f9036f8c26f8816f8406f8006f7c06f7806f7406f7006f6c16f6826f6436f60,
        0x56f5c66f5886f54a6f50c6f4cf6f4926f4556f4186f3db6f39f6f3626f3266f2,
        0xeb6f2af6f2746f2396f1fe6f1c36f1886f14e6f1146f0da6f0a06f0676f02d6e,
        0xff46efbb6ef826ef4a6ef116eed96eea16ee696ee326edfa6edc36ed8c6ed556,
        0xed1e6ece86ecb26ec7b6ec456ec106ebda6eba56eb6f6eb3a6eb056ead16ea9c,
        0x6ea686ea336e9ff6e9cb6e9986e9646e9316e8fd6e8ca6e8976e8656e8326e7f,
        0xf6e7cd6e79b6e7696e7376e7066e6d46e6a36e6726e6416e6106e5df6e5ae6e5,
        0x7e6e54e6e51e6e4ee6e4be6e48e6e45f6e42f6e4006e3d16e3a26e3736e3446e,
        0x3166e2e86e2b96e28b6e25d6e22f6e2026e1d46e1a76e17a6e14c6e11f6e0f36,
        0xe0c66e0996e06d6e0406e0146dfe86dfbc6df906df656df396df0e6dee26deb7,
        0x6de8c6de616de376de0c6dde16ddb76dd8d6dd626dd386dd0e6dce56dcbb6dc9,
        0x16dc686dc3f6dc156dbec6dbc36db9b6db726db496db216daf86dad06daa86da,
        0x806da586da306da096d9e16d9ba6d9926d96b6d9446d91d6d8f66d8cf6d8a86d,
        0x8826d85b6d8356d80f6d7e96d7c36d79d6d7776d7516d72b6d7066d6e16d6bb6,
        0xd6966d6716d64c6d6276d6026d5de6d5b96d5956d5706d54c6d5286d5046d4e0,
        0x6d4bc6d4986d4746d4516d42d6d40a6d3e76d3c46d3a06d37d6d35b6d3386d31,
        0x56d2f26d2d06d2ae6d28b6d2696d2476d2256d2036d1e16d1bf6d19e6d17c6d1,
        0x5b6d1396d1186d0f76d0d56d0b46d0946d0736d0526d0316d0116cff06cfd06c,
        0xfaf6cf8f6cf6f6cf4f6cf2f6cf0f6ceef6ced06ceb06ce906ce716ce526ce326,
        0xce136cdf46cdd56cdb66cd976cd786cd5a6cd3b6cd1d6ccfe6cce06ccc16cca3,
        0x6cc856cc676cc496cc2b6cc0d6cbf06cbd26cbb56cb976cb7a6cb5c6cb3f6cb2,
        0x26cb056cae86cacb6caae6ca916ca756ca586ca3b6ca1f6ca036c9e66c9ca6c9,
        0xae6c9926c9766c95a6c93e6c9226c9076c8eb6c8cf6c8b46c8996c87d6c8626c,
        0x8476c82c6c8116c7f66c7db6c7c06c7a56c78b6c7706c7566c73b6c7216c7066,
        0xc6ec6c6d26c6b86c69e6c6846c66a6c6506c6376c61d6c6036c5ea6c5d06c5b7,
        0x6c59e6c5846c56b6c5526c5396c5206c5076c4ee6c4d66c4bd6c4a46c48c6c47,
        0x36c45b6c4426c42a6c4126c3fa6c3e26c3ca6c3b26c39a6c3826c36a6c3526c3,
        0x3b6c3236c30c6c2f46c2dd6c2c66c2ae6c2976c2806c2696c2526c23b6c2246c,
        0x20e6c1f76c1e06c1ca6c1b36c19d6c1866c1706c15a6c1436c12d6c1176c1016,
        0xc0eb6c0d56c0c06c0aa6c0946c07e6c0696c0536c03e6c0286c0136bffe6bfe9,
        0x6bfd36bfbe6bfa96bf946bf806bf6b6bf566bf416bf2c6bf186bf036beef6bed,
        0xa6bec66beb26be9e6be896be756be616be4d6be396be256be126bdfe6bdea6bd,
        0xd66bdc36bdaf6bd9c6bd886bd756bd626bd4f6bd3b6bd286bd156bd026bcef6b,
        0xcdc6bcca6bcb76bca46bc916bc7f6bc6c6bc5a6bc476bc356bc236bc106bbfe6,
        0xbbec6bbda6bbc86bbb66bba46bb926bb806bb6f6bb5d6bb4b6bb3a6bb286bb17,
        0x6bb056baf46bae36bad26bac06baaf6ba9e6ba8d6ba7c6ba6b6ba5a6ba4a6ba3,
        0x96ba286ba186ba076b9f66b9e66b9d66b9c56b9b56b9a56b9956b9846b9746b9,
        0x646b9546b9446b9356b9256b9156b9056b8f66b8e66b8d76b8c76b8b86b8a86b,
        0x8996b88a6b87a6b86b6b85c6b84d6b83e6b82f6b8206b8126b8036b7f46b7e56,
        0xb7d76b7c86b7ba6b7ab6b79d6b78e6b7806b7726b7646b7566b7486b7396b72c,
        0x6b71e6b7106b7026b6f46b6e66b6d96b6cb6b6be6b6b06b6a36b6956b6886b67,
        0xb6b66d6b6606b6536b6466b6396b62c6b61f6b6126b6056b5f96b5ec6b5df6b5,
        0xd36b5c66b5ba6b5ad6b5a16b5946b5886b57c6b5706b5636b5576b54b6b53f6b,
        0x5336b5286b51c6b5106b5046b4f96b4ed6b4e16b4d66b4ca6b4bf6b4b46b4a86,
        0xb49d6b4926b4876b47c6b4716b4666b45b6b4506b4456b43a6b4306b4256b41a,
        0x6b4106b4056b3fb6b3f06b3e66b3dc6b3d16b3c76b3bd6b3b36b3a96b39f6b39,
        0x56b38b6b3816b3776b36e6b3646b35a6b3516b3476b33e6b3346b32b6b3216b3,
        0x186b30f6b3066b2fd6b2f46b2eb6b2e26b2d96b2d06b2c76b2be6b2b66b2ad6b,
        0x2a46b29c6b2936b28b6b2836b27a6b2726b26a6b2616b2596b2516b2496b2416,
        0xb2396b2326b22a6b2226b21a6b2136b20b6b2036b1fc6b1f56b1ed6b1e66b1df,
        0x6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1996b1926b18b6b18,
        0x56b17e6b1786b1716b16b6b1656b15e6b1586b1526b14c6b1466b1406b13a6b1,
        0x346b12e6b1286b1226b11d6b1176b1126b10c6b1076b1016b0fc6b0f76b0f16b,
        0x0ec6b0e76b0e26b0dd6b0d86b0d36b0ce6b0c96b0c56b0c06b0bb6b0b76b0b26,
        0xb0ae6b0a96b0a56b0a06b09c6b0986b0946b0906b08c6b0886b0846b0806b07c,
        0x6b0786b0756b0716b06d6b06a6b0666b0636b0606b05c6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03e6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 185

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
        checkHeight grid (reachTick 140 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 185 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 185 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 185 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 185 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 185 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 185 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P185
