import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867f3867cb8678a8672f866bd8663686597864e686424863508626e8618,
        0x18608885f8585e7985d6885c5185b3685a17858f5857d3856b08558c85468853,
        0x46852258510584fe784ecb84db284c9b84b8884a76849698485d847558465184,
        0x54f84451843558425d841688407783f8883e9c83db483ccf83bec83b0c83a2f8,
        0x39568387e837aa836d98360a8353d83473833ac832e78322583165830a782fec,
        0x82f3282e7b82dc682d1482c6382bb482b0882a5d829b48290d82868827c58272,
        0x382683825e582549824ae824158237d822e782253821c08212e8209e8201081f,
        0x8281ef781e6c81de381d5b81cd481c4f81bcb81b4881ac681a45819c68194781,
        0x8ca8184e817d381759816e081668815f18157c815078149381420813ae8133c8,
        0x12cc8125d811ee8118181114810a88103d80fd380f6a80f0180e9980e3280dcc,
        0x80d6680d0180c9d80c3a80bd780b7580b1480ab480a54809f58099680938808d,
        0xb8087e80822807c78076c80712806b88065f80607805af8055880501804ab804,
        0x5580400803ac8035880304802b18025f8020d801bc8016b8011a800ca8007b80,
        0x02c7ffdd7ff8f7ff417fef47fea77fe5b7fe0f7fdc47fd797fd2e7fce47fc9a7,
        0xfc517fc087fbbf7fb777fb2f7fae87faa17fa5b7fa147f9cf7f9897f9447f8ff,
        0x7f8bb7f8777f8337f7f07f7ad7f76a7f7287f6e67f6a47f6637f6227f5e27f5a,
        0x17f5617f5227f4e27f4a37f4657f4267f3e87f3aa7f36d7f3307f2f37f2b67f2,
        0x7a7f23e7f2027f1c67f18b7f1507f1157f0db7f0a17f0677f02d7eff47efbb7e,
        0xf827ef4a7ef117eed97eea17ee6a7ee337edfb7edc57ed8e7ed587ed227ecec7,
        0xecb67ec817ec4c7ec177ebe27ebad7eb797eb457eb117eade7eaaa7ea777ea44,
        0x7ea117e9df7e9ac7e97a7e9487e9167e8e57e8b47e8837e8527e8217e7f07e7c,
        0x07e7907e7607e7307e7017e6d17e6a27e6737e6447e6167e5e77e5b97e58b7e5,
        0x5d7e52f7e5017e4d47e4a77e47a7e44d7e4207e3f47e3c77e39b7e36f7e3437e,
        0x3187e2ec7e2c17e2957e26a7e23f7e2157e1ea7e1c07e1957e16b7e1417e1187,
        0xe0ee7e0c47e09b7e0727e0497e0207dff77dfce7dfa67df7e7df557df2d7df06,
        0x7dede7deb67de8f7de677de407de197ddf27ddcb7dda57dd7e7dd587dd317dd0,
        0xb7dce57dcbf7dc9a7dc747dc4e7dc297dc047dbdf7dbba7db957db707db4c7db,
        0x277db037dade7daba7da967da727da4f7da2b7da077d9e47d9c17d99e7d97b7d,
        0x9587d9357d9127d8ef7d8cd7d8ab7d8887d8667d8447d8227d8007d7df7d7bd7,
        0xd79b7d77a7d7597d7377d7167d6f57d6d57d6b47d6937d6737d6527d6327d611,
        0x7d5f17d5d17d5b17d5917d5727d5527d5327d5137d4f47d4d47d4b57d4967d47,
        0x77d4587d43a7d41b7d3fc7d3de7d3bf7d3a17d3837d3657d3477d3297d30b7d2,
        0xed7d2cf7d2b27d2947d2777d25a7d23c7d21f7d2027d1e57d1c87d1ac7d18f7d,
        0x1727d1567d1397d11d7d1017d0e47d0c87d0ac7d0907d0747d0597d03d7d0217,
        0xd0067cfea7cfcf7cfb47cf987cf7d7cf627cf477cf2c7cf127cef77cedc7cec2,
        0x7cea77ce8d7ce727ce587ce3e7ce247ce0a7cdf07cdd67cdbc7cda27cd897cd6,
        0xf7cd567cd3c7cd237cd097ccf07ccd77ccbe7cca57cc8c7cc737cc5a7cc427cc,
        0x297cc107cbf87cbe07cbc77cbaf7cb977cb7e7cb667cb4e7cb367cb1f7cb077c,
        0xaef7cad77cac07caa87ca917ca797ca627ca4b7ca337ca1c7ca057c9ee7c9d77,
        0xc9c07c9a97c9937c97c7c9657c94f7c9387c9227c90c7c8f57c8df7c8c97c8b3,
        0x7c89d7c8877c8717c85b7c8457c82f7c81a7c8047c7ee7c7d97c7c37c7ae7c79,
        0x97c7837c76e7c7597c7447c72f7c71a7c7057c6f07c6db7c6c77c6b27c69d7c6,
        0x897c6747c6607c64c7c6377c6237c60f7c5fb7c5e67c5d27c5be7c5aa7c5977c,
        0x5837c56f7c55b7c5487c5347c5217c50d7c4fa7c4e67c4d37c4c07c4ac7c4997,
        0xc4867c4737c4607c44d7c43a7c4277c4157c4027c3ef7c3dd7c3ca7c3b87c3a5,
        0x7c3937c3807c36e7c35c7c34a7c3377c3257c3137c3017c2ef7c2dd7c2cc7c2b,
        0xa7c2a87c2967c2857c2737c2627c2507c23f7c22d7c21c7c20b7c1f97c1e87c1,
        0xd77c1c67c1b57c1a47c1937c1827c1717c1607c1507c13f7c12e7c11e7c10d7c,
        0x0fd7c0ec7c0dc7c0cb7c0bb7c0ab7c09b7c08a7c07a7c06a7c05a7c04a7c03a7,
        0xc02a7c01a7c00b7bffb7bfeb7bfdb7bfcc7bfbc7bfad7bf9d7bf8e7bf7e7bf6f,
        0x7bf607bf517bf417bf327bf237bf147bf057bef67bee77bed87bec97bebb7bea,
        0xc7be9d7be8e7be807be717be637be547be467be377be297be1b7be0c7bdfe7bd,
        0xf07bde27bdd47bdc67bdb87bdaa7bd9c7bd8e7bd807bd727bd657bd577bd497b,
        0xd3c7bd2e7bd207bd137bd057bcf87bceb7bcdd7bcd07bcc37bcb67bca87bc9b7,
        0xbc8e7bc817bc747bc677bc5a7bc4e7bc417bc347bc277bc1a7bc0e7bc017bbf5,
        0x7bbe87bbdc7bbcf7bbc37bbb67bbaa7bb9e7bb927bb857bb797bb6d7bb617bb5,
        0x57bb497bb3d7bb317bb257bb197bb0d7bb027baf67baea7badf7bad37bac87ba,
        0xbc7bab17baa57ba9a7ba8e7ba837ba787ba6c7ba617ba567ba4b7ba407ba357b,
        0xa2a7ba1f7ba147ba097b9fe7b9f37b9e97b9de7b9d37b9c97b9be7b9b37b9a97,
        0xb99e7b9947b9897b97f7b9757b96a7b9607b9567b94c7b9427b9387b92d7b923,
        0x7b9197b90f7b9067b8fc7b8f27b8e87b8de7b8d57b8cb7b8c17b8b87b8ae7b8a,
        0x47b89b7b8927b8887b87f7b8757b86c7b8637b85a7b8507b8477b83e7b8357b8,
        0x2c7b8237b81a7b8117b8087b7ff7b7f77b7ee7b7e57b7dc7b7d47b7cb7b7c37b,
        0x7ba7b7b17b7a97b7a17b7987b7907b7877b77f7b7777b76f7b7677b75e7b7567,
        0xb74e7b7467b73e7b7367b72e7b7277b71f7b7177b70f7b7077b7007b6f87b6f0,
        0x7b6e97b6e17b6da7b6d27b6cb7b6c47b6bc7b6b57b6ae7b6a67b69f7b6987b69,
        0x17b68a7b6837b67c7b6757b66e7b6677b6607b6597b6537b64c7b6457b63e7b6,
        0x387b6317b62b7b6247b61e7b6177b6117b60a7b6047b5fe7b5f77b5f17b5eb7b,
        0x5e57b5df7b5d97b5d37b5cd7b5c77b5c17b5bb7b5b57b5af7b5a97b5a47b59e7,
        0xb5987b5937b58d7b5887b5827b57d7b5777b5727b56c7b5677b5627b55d7b557,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5217b51c7b51,
        0x77b5127b50e7b5097b5057b5007b4fc7b4f77b4f37b4ee7b4ea7b4e67b4e17b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ae7b,
        0x4aa7b4a67b4a37b49f7b49b7b4987b4947b4917b48e7b48a7b4877b4847b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4417b43e7b43c7b43,
        0xa7b4387b4367b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41e7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40d7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867f9867df867aa8675c866f686679865e68653e86484863b9862de861f78610,
        0x38600585efe85def85cdb85bc285aa58598585862857408561c854f9853d5852,
        0xb4851938507484f5884e3d84d2584c1084afe849ee848e2847d8846d2845cf84,
        0x4cf843d2842d8841e2840ef83ffe83f1183e2783d4083c5c83b7b83a9d839c28,
        0x38e9838148374183670835a3834d78340f8334983285831c4831058304982f8e,
        0x82ed682e2082d6c82cbb82c0b82b5d82ab282a0882960828ba8281682773826d,
        0x38263482597824fb82461823c9823328229d8220982177820e68205781fc981f,
        0x3c81eb181e2781d9e81d1781c9181c0c81b8981b0681a8581a05819868190981,
        0x88c81810817968171c816a48162d815b681541814cc81459813e681375813048,
        0x129481225811b78114a810de810738100880f9e80f3580ecd80e6580dff80d99,
        0x80d3480ccf80c6c80c0980ba680b4580ae480a8480a24809c58096780909808a,
        0xc80850807f4807998073f806e58068c80633805db805838052c804d680480804,
        0x2b803d6803828032e802db8028880236801e48019380142800f2800a28005380,
        0x0047ffb67ff687ff1b7fece7fe817fe357fde97fd9e7fd537fd097fcbf7fc757,
        0xfc2c7fbe47fb9b7fb537fb0c7fac57fa7e7fa377f9f17f9ac7f9667f9227f8dd,
        0x7f8997f8557f8117f7ce7f78c7f7497f7077f6c57f6847f6437f6027f5c17f58,
        0x17f5427f5027f4c37f4847f4457f4077f3c97f38b7f34e7f3117f2d47f2987f2,
        0x5c7f2207f1e47f1a97f16e7f1337f0f87f0be7f0847f04a7f0117efd77ef9f7e,
        0xf667ef2d7eef57eebd7ee867ee4e7ee177ede07eda97ed737ed3d7ed077ecd17,
        0xec9b7ec667ec317ebfc7ebc87eb937eb5f7eb2b7eaf77eac47ea907ea5d7ea2b,
        0x7e9f87e9c57e9937e9617e92f7e8fe7e8cc7e89b7e86a7e8397e8097e7d87e7a,
        0x87e7787e7487e7187e6e97e6ba7e68a7e65c7e62d7e5fe7e5d07e5a27e5747e5,
        0x467e5187e4eb7e4bd7e4907e4637e4377e40a7e3de7e3b17e3857e3597e32d7e,
        0x3027e2d67e2ab7e2807e2557e22a7e1ff7e1d57e1ab7e1807e1567e12c7e1037,
        0xe0d97e0b07e0867e05d7e0347e00b7dfe37dfba7df927df6a7df417df197def2,
        0x7deca7dea27de7b7de547de2d7de067dddf7ddb87dd917dd6b7dd447dd1e7dcf,
        0x87dcd27dcac7dc877dc617dc3c7dc167dbf17dbcc7dba77db837db5e7db397db,
        0x157daf17dacc7daa87da847da617da3d7da197d9f67d9d27d9af7d98c7d9697d,
        0x9467d9237d9017d8de7d8bc7d8997d8777d8557d8337d8117d7ef7d7ce7d7ac7,
        0xd78b7d7697d7487d7277d7067d6e57d6c47d6a37d6837d6627d6427d6227d601,
        0x7d5e17d5c17d5a17d5827d5627d5427d5237d5037d4e47d4c57d4a67d4877d46,
        0x87d4497d42a7d40c7d3ed7d3cf7d3b07d3927d3747d3567d3387d31a7d2fc7d2,
        0xde7d2c17d2a37d2867d2687d24b7d22e7d2117d1f47d1d77d1ba7d19d7d1807d,
        0x1647d1477d12b7d10f7d0f27d0d67d0ba7d09e7d0827d0677d04b7d02f7d0147,
        0xcff87cfdd7cfc17cfa67cf8b7cf707cf557cf3a7cf1f7cf047ceea7cecf7ceb4,
        0x7ce9a7ce807ce657ce4b7ce317ce177cdfd7cde37cdc97cdaf7cd967cd7c7cd6,
        0x27cd497cd2f7cd167ccfd7cce47cccb7ccb27cc997cc807cc677cc4e7cc357cc,
        0x1d7cc047cbec7cbd37cbbb7cba37cb8b7cb727cb5a7cb427cb2a7cb137cafb7c,
        0xae37cacb7cab47ca9c7ca857ca6e7ca567ca3f7ca287ca117c9fa7c9e37c9cc7,
        0xc9b57c99e7c9877c9717c95a7c9447c92d7c9177c9007c8ea7c8d47c8be7c8a8,
        0x7c8927c87c7c8667c8507c83a7c8247c80f7c7f97c7e47c7ce7c7b97c7a37c78,
        0xe7c7797c7647c74f7c7397c7247c7107c6fb7c6e67c6d17c6bc7c6a87c6937c6,
        0x7f7c66a7c6567c6417c62d7c6197c6057c5f07c5dc7c5c87c5b47c5a17c58d7c,
        0x5797c5657c5517c53e7c52a7c5177c5037c4f07c4dd7c4c97c4b67c4a37c4907,
        0xc47d7c46a7c4577c4447c4317c41e7c40b7c3f97c3e67c3d37c3c17c3ae7c39c,
        0x7c3897c3777c3657c3537c3407c32e7c31c7c30a7c2f87c2e67c2d47c2c37c2b,
        0x17c29f7c28d7c27c7c26a7c2597c2477c2367c2257c2137c2027c1f17c1e07c1,
        0xce7c1bd7c1ac7c19b7c18a7c17a7c1697c1587c1477c1377c1267c1157c1057c,
        0x0f47c0e47c0d47c0c37c0b37c0a37c0927c0827c0727c0627c0527c0427c0327,
        0xc0227c0127c0037bff37bfe37bfd47bfc47bfb57bfa57bf967bf867bf777bf67,
        0x7bf587bf497bf3a7bf2b7bf1c7bf0c7befd7beef7bee07bed17bec27beb37bea,
        0x47be967be877be787be6a7be5b7be4d7be3f7be307be227be147be057bdf77bd,
        0xe97bddb7bdcd7bdbf7bdb17bda37bd957bd877bd797bd6b7bd5e7bd507bd427b,
        0xd357bd277bd1a7bd0c7bcff7bcf17bce47bcd77bcc97bcbc7bcaf7bca27bc957,
        0xbc887bc7b7bc6e7bc617bc547bc477bc3a7bc2e7bc217bc147bc087bbfb7bbee,
        0x7bbe27bbd57bbc97bbbd7bbb07bba47bb987bb8b7bb7f7bb737bb677bb5b7bb4,
        0xf7bb437bb377bb2b7bb1f7bb137bb087bafc7baf07bae47bad97bacd7bac27ba,
        0xb67baab7ba9f7ba947ba897ba7d7ba727ba677ba5c7ba517ba457ba3a7ba2f7b,
        0xa247ba197ba0f7ba047b9f97b9ee7b9e37b9d97b9ce7b9c37b9b97b9ae7b9a47,
        0xb9997b98f7b9847b97a7b9707b9657b95b7b9517b9477b93d7b9327b9287b91e,
        0x7b9147b90a7b9017b8f77b8ed7b8e37b8d97b8d07b8c67b8bc7b8b37b8a97b8a,
        0x07b8967b88d7b8837b87a7b8717b8677b85e7b8557b84c7b8437b83a7b8317b8,
        0x287b81f7b8167b80d7b8047b7fb7b7f27b7e97b7e17b7d87b7cf7b7c77b7be7b,
        0x7b67b7ad7b7a57b79c7b7947b78c7b7837b77b7b7737b76b7b7627b75a7b7527,
        0xb74a7b7427b73a7b7327b72a7b7237b71b7b7137b70b7b7047b6fc7b6f47b6ed,
        0x7b6e57b6de7b6d67b6cf7b6c77b6c07b6b97b6b17b6aa7b6a37b69c7b6957b68,
        0xd7b6867b67f7b6787b6717b66a7b6647b65d7b6567b64f7b6487b6427b63b7b6,
        0x347b62e7b6277b6217b61a7b6147b60e7b6077b6017b5fb7b5f47b5ee7b5e87b,
        0x5e27b5dc7b5d67b5d07b5ca7b5c47b5be7b5b87b5b27b5ac7b5a77b5a17b59b7,
        0xb5967b5907b58a7b5857b57f7b57a7b5757b56f7b56a7b5647b55f7b55a7b555,
        0x7b5507b54b7b5457b5407b53b7b5367b5327b52d7b5287b5237b51e7b5197b51,
        0x57b5107b50b7b5077b5027b4fe7b4f97b4f57b4f17b4ec7b4e87b4e47b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4b07b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4897b4857b4827b47f7,
        0xb47c7b4787b4757b4727b46f7b46c7b4697b4667b4637b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42b7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 250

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
        checkHeight grid (reachTick 205 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P250
