import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fc847f1847dd847c3847a084777847468470f846d08468b8463f845e,
        0xe8459784539844d68446f84402843918431b842a184224841a38411f84097840,
        0x0d83f8083ef183e6083dcc83d3783ca183c0983b7083ad683a3a8399e8390283,
        0x865837c78372a8368c835ee83550834b28341483377832da8323d831a1831058,
        0x306a82fcf82f3582e9b82e0382d6b82cd382c3d82ba782b1382a7f829eb82959,
        0x828c882837827a8827198268b825fe82572824e78245d823d48234c822c48223,
        0xe821b882134820b08202e81fac81f2b81eab81e2c81dae81d3081cb481c3881b,
        0xbe81b4481acb81a53819dc81965818ef8187b818078179481721816b08163f81,
        0x5cf81560814f18148481417813aa8133f812d48126a812018119881130810c98,
        0x106380ffd80f9780f3380ecf80e6c80e0980da780d4680ce580c8580c2680bc7,
        0x80b6980b0b80aae80a52809f68099a80940808e58088c80833807da807828072,
        0xa806d38067d80627805d28057d80528804d4804818042e803db8038980338802,
        0xe78029680246801f6801a7801588010a800bc8006e800217ffd47ff887ff3c7f,
        0xef17fea67fe5b7fe117fdc77fd7e7fd357fcec7fca47fc5c7fc147fbcd7fb877,
        0xfb407fafa7fab47fa6f7fa2a7f9e57f9a17f95d7f91a7f8d67f8937f8517f80e,
        0x7f7cd7f78b7f74a7f7097f6c87f6887f6477f6087f5c87f5897f54a7f50c7f4c,
        0xd7f4907f4527f4147f3d77f39b7f35e7f3227f2e67f2aa7f26f7f2337f1f97f1,
        0xbe7f1847f1497f1107f0d67f09d7f0647f02b7eff27efba7ef827ef4a7ef127e,
        0xedb7eea47ee6d7ee367ee007edca7ed947ed5e7ed297ecf37ecbe7ec897ec557,
        0xec207ebec7ebb87eb847eb517eb1e7eaeb7eab87ea857ea527ea207e9ee7e9bc,
        0x7e98b7e9597e9287e8f77e8c67e8957e8657e8347e8047e7d47e7a47e7757e74,
        0x57e7167e6e77e6b87e68a7e65b7e62d7e5ff7e5d17e5a37e5757e5487e51b7e4,
        0xee7e4c17e4947e4677e43b7e40f7e3e37e3b77e38b7e35f7e3347e3097e2de7e,
        0x2b37e2887e25d7e2337e2087e1de7e1b47e18a7e1607e1377e10d7e0e47e0bb7,
        0xe0927e0697e0407e0187dfef7dfc77df9f7df777df4f7df277df007ded87deb1,
        0x7de8a7de637de3c7de157ddee7ddc87dda17dd7b7dd557dd2f7dd097dce37dcb,
        0xe7dc987dc737dc4e7dc287dc037dbdf7dbba7db957db717db4c7db287db047da,
        0xe07dabc7da987da757da517da2e7da0a7d9e77d9c47d9a17d97e7d95b7d9397d,
        0x9167d8f47d8d17d8af7d88d7d86b7d8497d8277d8067d7e47d7c37d7a17d7807,
        0xd75f7d73e7d71d7d6fc7d6dc7d6bb7d69a7d67a7d65a7d63a7d6197d5f97d5d9,
        0x7d5ba7d59a7d57a7d55b7d53b7d51c7d4fd7d4de7d4bf7d4a07d4817d4627d44,
        0x37d4257d4067d3e87d3ca7d3ac7d38d7d36f7d3527d3347d3167d2f87d2db7d2,
        0xbd7d2a07d2837d2657d2487d22b7d20e7d1f17d1d57d1b87d19b7d17f7d1627d,
        0x1467d12a7d10e7d0f17d0d57d0b97d09e7d0827d0667d04b7d02f7d0147cff87,
        0xcfdd7cfc27cfa77cf8b7cf707cf567cf3b7cf207cf057ceeb7ced07ceb67ce9b,
        0x7ce817ce677ce4d7ce337ce197cdff7cde57cdcb7cdb27cd987cd7f7cd657cd4,
        0xc7cd327cd197cd007cce77ccce7ccb57cc9c7cc837cc6a7cc527cc397cc217cc,
        0x087cbf07cbd87cbbf7cba77cb8f7cb777cb5f7cb477cb2f7cb177cb007cae87c,
        0xad17cab97caa27ca8a7ca737ca5c7ca447ca2d7ca167c9ff7c9e87c9d27c9bb7,
        0xc9a47c98d7c9777c9607c94a7c9337c91d7c9077c8f17c8da7c8c47c8ae7c898,
        0x7c8827c86d7c8577c8417c82b7c8167c8007c7eb7c7d57c7c07c7ab7c7957c78,
        0x07c76b7c7567c7417c72c7c7177c7027c6ee7c6d97c6c47c6b07c69b7c6877c6,
        0x727c65e7c6497c6357c6217c60d7c5f97c5e57c5d17c5bd7c5a97c5957c5817c,
        0x56e7c55a7c5467c5337c51f7c50c7c4f97c4e57c4d27c4bf7c4ac7c4997c4867,
        0xc4737c4607c44d7c43a7c4277c4147c4027c3ef7c3dd7c3ca7c3b87c3a57c393,
        0x7c3817c36e7c35c7c34a7c3387c3267c3147c3027c2f07c2de7c2cc7c2bb7c2a,
        0x97c2977c2867c2747c2637c2517c2407c22e7c21d7c20c7c1fb7c1ea7c1d87c1,
        0xc77c1b67c1a57c1957c1847c1737c1627c1517c1417c1307c1207c10f7c0ff7c,
        0x0ee7c0de7c0cd7c0bd7c0ad7c09d7c08d7c07d7c06c7c05c7c04d7c03d7c02d7,
        0xc01d7c00d7bffd7bfee7bfde7bfcf7bfbf7bfb07bfa07bf917bf817bf727bf63,
        0x7bf547bf447bf357bf267bf177bf087bef97beea7bedb7becd7bebe7beaf7bea,
        0x07be927be837be757be667be587be497be3b7be2c7be1e7be107be027bdf47bd,
        0xe57bdd77bdc97bdbb7bdad7bda07bd927bd847bd767bd687bd5b7bd4d7bd3f7b,
        0xd327bd247bd177bd097bcfc7bcef7bce17bcd47bcc77bcba7bcad7bca07bc927,
        0xbc857bc787bc6c7bc5f7bc527bc457bc387bc2c7bc1f7bc127bc067bbf97bbed,
        0x7bbe07bbd47bbc77bbbb7bbaf7bba27bb967bb8a7bb7e7bb727bb667bb597bb4,
        0xe7bb427bb367bb2a7bb1e7bb127bb067bafb7baef7bae37bad87bacc7bac17ba,
        0xb57baaa7ba9e7ba937ba887ba7d7ba717ba667ba5b7ba507ba457ba3a7ba2f7b,
        0xa247ba197ba0e7ba037b9f87b9ee7b9e37b9d87b9cd7b9c37b9b87b9ae7b9a37,
        0xb9997b98e7b9847b97a7b96f7b9657b95b7b9517b9477b93c7b9327b9287b91e,
        0x7b9147b90b7b9017b8f77b8ed7b8e37b8da7b8d07b8c67b8bd7b8b37b8a97b8a,
        0x07b8977b88d7b8847b87a7b8717b8687b85f7b8557b84c7b8437b83a7b8317b8,
        0x287b81f7b8167b80d7b8047b7fc7b7f37b7ea7b7e17b7d97b7d07b7c77b7bf7b,
        0x7b67b7ae7b7a67b79d7b7957b78c7b7847b77c7b7747b76b7b7637b75b7b7537,
        0xb74b7b7437b73b7b7337b72b7b7247b71c7b7147b70c7b7057b6fd7b6f57b6ee,
        0x7b6e67b6df7b6d77b6d07b6c87b6c17b6ba7b6b27b6ab7b6a47b69d7b6967b68,
        0xf7b6887b6817b67a7b6737b66c7b6657b65e7b6577b6507b64a7b6437b63c7b6,
        0x367b62f7b6297b6227b61c7b6157b60f7b6087b6027b5fc7b5f67b5ef7b5e97b,
        0x5e37b5dd7b5d77b5d17b5cb7b5c57b5bf7b5b97b5b37b5ae7b5a87b5a27b59d7,
        0xb5977b5917b58c7b5867b5817b57b7b5767b5707b56b7b5667b5617b55b7b556,
        0x7b5517b54c7b5477b5427b53d7b5387b5337b52e7b5297b5247b5207b51b7b51,
        0x67b5117b50d7b5087b5047b4ff7b4fb7b4f67b4f27b4ee7b4e97b4e57b4e17b4,
        0xdc7b4d87b4d47b4d07b4cc7b4c87b4c47b4c07b4bc7b4b87b4b57b4b17b4ad7b,
        0x4a97b4a67b4a27b49e7b49b7b4977b4947b4907b48d7b48a7b4867b4837b4807,
        0xb47d7b47a7b4767b4737b4707b46d7b46a7b4677b4657b4627b45f7b45c7b459,
        0x7b4577b4547b4517b44f7b44c7b44a7b4477b4457b4437b4407b43e7b43c7b43,
        0xa7b4377b4357b4337b4317b42f7b42d7b42b7b4297b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fe847f6847e7847d0847b18478c8475f8472a846ef846ae8466584617845c,
        0x28456884508844a284438843c984356842de84262841e384161840db8405283f,
        0xc683f3883ea883e1683d8183cec83c5483bbc83b2283a87839ec83950838b383,
        0x81683778836da8363c8359e8350083463833c5833288328b831ee83152830b78,
        0x301c82f8182ee882e4f82db682d1f82c8882bf282b5d82ac882a35829a282910,
        0x8287f827ef82760826d282644825b88252c824a2824188238f8230882281821f,
        0xb82176820f28206f81fec81f6b81eeb81e6b81dec81d6f81cf281c7681bfb81b,
        0x8181b0781a8f81a17819a08192a818b581840817cd8175a816e8816778160781,
        0x59781528814ba8144d813e081374813098129f81235811cc81164810fc810968,
        0x102f80fca80f6580f0180e9d80e3a80dd880d7780d1680cb580c5580bf680b98,
        0x80b3a80add80a8080a24809c88096d80912808b88085f80806807ae80756806f,
        0xf806a880652805fc805a780552804fe804aa8045780404803b2803608030f802,
        0xbe8026e8021e801ce8017f80131800e380095800487fffb7ffae7ff627ff177f,
        0xecb7fe807fe367fdec7fda27fd597fd107fcc87fc807fc387fbf17fbaa7fb637,
        0xfb1d7fad77fa927fa4c7fa087f9c37f97f7f93b7f8f87f8b57f8727f8307f7ed,
        0x7f7ac7f76a7f7297f6e87f6a87f6677f6287f5e87f5a97f56a7f52b7f4ed7f4a,
        0xe7f4717f4337f3f67f3b97f37c7f3407f3047f2c87f28c7f2517f2167f1db7f1,
        0xa17f1667f12c7f0f37f0b97f0807f0477f00e7efd67ef9e7ef667ef2e7eef77e,
        0xebf7ee887ee527ee1b7ede57edaf7ed797ed437ed0e7ecd97eca47ec6f7ec3b7,
        0xec067ebd27eb9e7eb6b7eb377eb047ead17ea9e7ea6c7ea397ea077e9d57e9a3,
        0x7e9727e9407e90f7e8de7e8ad7e87d7e84c7e81c7e7ec7e7bc7e78d7e75d7e72,
        0xe7e6ff7e6d07e6a17e6727e6447e6167e5e87e5ba7e58c7e55f7e5317e5047e4,
        0xd77e4aa7e47e7e4517e4257e3f97e3cd7e3a17e3757e34a7e31e7e2f37e2c87e,
        0x29d7e2727e2487e21d7e1f37e1c97e19f7e1757e14c7e1227e0f97e0cf7e0a67,
        0xe07d7e0557e02c7e0037dfdb7dfb37df8b7df637df3b7df137deec7dec47de9d,
        0x7de767de4f7de287de017dddb7ddb47dd8e7dd687dd427dd1c7dcf67dcd07dca,
        0xb7dc857dc607dc3b7dc167dbf17dbcc7dba77db837db5e7db3a7db167daf27da,
        0xce7daaa7da867da637da3f7da1c7d9f97d9d57d9b27d98f7d96d7d94a7d9277d,
        0x9057d8e27d8c07d89e7d87c7d85a7d8387d8177d7f57d7d37d7b27d7917d7707,
        0xd74f7d72e7d70d7d6ec7d6cb7d6ab7d68a7d66a7d64a7d6297d6097d5e97d5ca,
        0x7d5aa7d58a7d56b7d54b7d52c7d50c7d4ed7d4ce7d4af7d4907d4727d4537d43,
        0x47d4167d3f77d3d97d3bb7d39d7d37e7d3607d3437d3257d3077d2ea7d2cc7d2,
        0xaf7d2917d2747d2577d23a7d21d7d2007d1e37d1c67d1aa7d18d7d1717d1547d,
        0x1387d11c7d0ff7d0e37d0c77d0ac7d0907d0747d0587d03d7d0217d0067cfea7,
        0xcfcf7cfb47cf997cf7e7cf637cf487cf2d7cf137cef87cede7cec37cea97ce8e,
        0x7ce747ce5a7ce407ce267ce0c7cdf27cdd87cdbf7cda57cd8b7cd727cd587cd3,
        0xf7cd267cd0d7ccf37ccda7ccc17cca87cc907cc777cc5e7cc467cc2d7cc147cb,
        0xfc7cbe47cbcb7cbb37cb9b7cb837cb6b7cb537cb3b7cb237cb0c7caf47cadc7c,
        0xac57caad7ca967ca7f7ca677ca507ca397ca227ca0b7c9f47c9dd7c9c67c9af7,
        0xc9997c9827c96c7c9557c93f7c9287c9127c8fc7c8e57c8cf7c8b97c8a37c88d,
        0x7c8777c8627c84c7c8367c8217c80b7c7f57c7e07c7cb7c7b57c7a07c78b7c77,
        0x67c7617c74b7c7377c7227c70d7c6f87c6e37c6cf7c6ba7c6a57c6917c67c7c6,
        0x687c6547c63f7c62b7c6177c6037c5ef7c5db7c5c77c5b37c59f7c58b7c5787c,
        0x5647c5507c53d7c5297c5167c5027c4ef7c4dc7c4c97c4b57c4a27c48f7c47c7,
        0xc4697c4567c4437c4317c41e7c40b7c3f97c3e67c3d37c3c17c3ae7c39c7c38a,
        0x7c3777c3657c3537c3417c32f7c31d7c30b7c2f97c2e77c2d57c2c37c2b27c2a,
        0x07c28e7c27d7c26b7c25a7c2487c2377c2267c2157c2037c1f27c1e17c1d07c1,
        0xbf7c1ae7c19d7c18c7c17b7c16a7c15a7c1497c1387c1287c1177c1077c0f67c,
        0x0e67c0d67c0c57c0b57c0a57c0957c0857c0747c0647c0547c0457c0357c0257,
        0xc0157c0057bff67bfe67bfd67bfc77bfb77bfa87bf987bf897bf7a7bf6a7bf5b,
        0x7bf4c7bf3d7bf2e7bf1f7bf107bf017bef27bee37bed47bec57beb67bea87be9,
        0x97be8a7be7c7be6d7be5f7be507be427be347be257be177be097bdfb7bded7bd,
        0xde7bdd07bdc27bdb47bda77bd997bd8b7bd7d7bd6f7bd627bd547bd467bd397b,
        0xd2b7bd1e7bd107bd037bcf57bce87bcdb7bcce7bcc07bcb37bca67bc997bc8c7,
        0xbc7f7bc727bc657bc587bc4b7bc3f7bc327bc257bc197bc0c7bbff7bbf37bbe6,
        0x7bbda7bbcd7bbc17bbb57bba87bb9c7bb907bb847bb787bb6c7bb607bb537bb4,
        0x87bb3c7bb307bb247bb187bb0c7bb017baf57bae97bade7bad27bac77babb7ba,
        0xb07baa47ba997ba8d7ba827ba777ba6c7ba617ba557ba4a7ba3f7ba347ba297b,
        0xa1e7ba137ba097b9fe7b9f37b9e87b9dd7b9d37b9c87b9be7b9b37b9a97b99e7,
        0xb9947b9897b97f7b9757b96a7b9607b9567b94c7b9427b9377b92d7b9237b919,
        0x7b90f7b9067b8fc7b8f27b8e87b8de7b8d57b8cb7b8c17b8b87b8ae7b8a57b89,
        0xb7b8927b8887b87f7b8767b86c7b8637b85a7b8517b8487b83f7b8367b82d7b8,
        0x247b81b7b8127b8097b8007b7f77b7ee7b7e67b7dd7b7d47b7cc7b7c37b7bb7b,
        0x7b27b7aa7b7a17b7997b7917b7887b7807b7787b7707b7677b75f7b7577b74f7,
        0xb7477b73f7b7377b72f7b7277b7207b7187b7107b7087b7017b6f97b6f27b6ea,
        0x7b6e27b6db7b6d47b6cc7b6c57b6bd7b6b67b6af7b6a87b6a07b6997b6927b68,
        0xb7b6847b67d7b6767b66f7b6687b6617b65b7b6547b64d7b6467b6407b6397b6,
        0x327b62c7b6257b61f7b6187b6127b60c7b6057b5ff7b5f97b5f37b5ec7b5e67b,
        0x5e07b5da7b5d47b5ce7b5c87b5c27b5bc7b5b67b5b17b5ab7b5a57b59f7b59a7,
        0xb5947b58f7b5897b5837b57e7b5797b5737b56e7b5687b5637b55e7b5597b554,
        0x7b54e7b5497b5447b53f7b53a7b5357b5307b52c7b5277b5227b51d7b5187b51,
        0x47b50f7b50b7b5067b5017b4fd7b4f87b4f47b4f07b4eb7b4e77b4e37b4df7b4,
        0xda7b4d67b4d27b4ce7b4ca7b4c67b4c27b4be7b4ba7b4b67b4b37b4af7b4ab7b,
        0x4a77b4a47b4a07b49d7b4997b4967b4927b48f7b48b7b4887b4857b4827b47e7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4607b45e7b45b7b458,
        0x7b4557b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4367b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4217b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 242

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
        checkHeight grid (reachTick 205 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P242
