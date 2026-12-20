import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ff784fdd84fb184f7484f2684ec984e5c84de284d5984cc484c2284b7,
        0x784ac184a028493b8486d84798846be845df844fb844148432b8423f84151840,
        0x6283f7283e8183d9083c9f83baf83abf839d0838e2837f68370b836218353983,
        0x4538336e8328c831ab830cc82ff082f1582e3d82d6682c9282bc082af082a228,
        0x29568288c827c5826ff8263c8257a824bb823fe8234282289821d28211c82069,
        0x81fb781f0781e5981dad81d0281c5981bb281b0d81a69819c78192781888817e,
        0xb8174f816b58161c81585814ef8145b813c881336812a6812178118a810fd810,
        0x7380fe980f6080ed980e5380dce80d4a80cc880c4680bc680b4780ac980a4c80,
        0x9d080955808db80862807ea80773806fd8068880613805a08052e804bc8044c8,
        0x03dc8036d802ff8029280225801ba8014f800e58007c800137ffac7ff457fedf,
        0x7fe797fe157fdb07fd4d7fcea7fc887fc277fbc77fb677fb077faa97fa4b7f9e,
        0xd7f9907f9347f8d97f87e7f8237f7c97f7707f7177f6bf7f6687f6117f5ba7f5,
        0x647f50f7f4ba7f4667f4127f3be7f36c7f3197f2c77f2767f2257f1d57f1857f,
        0x1357f0e67f0987f0497effc7efaf7ef627ef157eec97ee7e7ee337ede87ed9e7,
        0xed547ed0b7ecc17ec797ec307ebe97eba17eb5a7eb137eacd7ea877ea417e9fc,
        0x7e9b77e9727e92e7e8ea7e8a77e8637e8217e7de7e79c7e75a7e7197e6d77e69,
        0x67e6567e6167e5d67e5967e5577e5187e4d97e49b7e45c7e41f7e3e17e3a47e3,
        0x677e32a7e2ee7e2b27e2767e23a7e1ff7e1c47e1897e14f7e1157e0db7e0a17e,
        0x0677e02e7dff57dfbd7df847df4c7df147dedd7dea57de6e7de377de007ddca7,
        0xdd937dd5d7dd287dcf27dcbd7dc887dc537dc1e7dbea7dbb57db817db4e7db1a,
        0x7dae77dab47da817da4e7da1b7d9e97d9b77d9857d9537d9227d8f07d8bf7d88,
        0xe7d85e7d82d7d7fd7d7cd7d79d7d76d7d73d7d70e7d6df7d6af7d6817d6527d6,
        0x237d5f57d5c77d5997d56b7d53e7d5107d4e37d4b67d4897d45c7d42f7d4037d,
        0x3d77d3ab7d37f7d3537d3277d2fc7d2d07d2a57d27a7d24f7d2257d1fa7d1d07,
        0xd1a67d17c7d1527d1287d0fe7d0d57d0ab7d0827d0597d0307d0087cfdf7cfb7,
        0x7cf8e7cf667cf3e7cf167ceee7cec77ce9f7ce787ce517ce2a7ce037cddc7cdb,
        0x57cd8f7cd687cd427cd1c7ccf67ccd07ccaa7cc857cc5f7cc3a7cc147cbef7cb,
        0xca7cba57cb817cb5c7cb377cb137caef7cacb7caa67ca837ca5f7ca3b7ca177c,
        0x9f47c9d17c9ad7c98a7c9677c9447c9227c8ff7c8dc7c8ba7c8987c8757c8537,
        0xc8317c80f7c7ee7c7cc7c7aa7c7897c7687c7467c7257c7047c6e37c6c27c6a2,
        0x7c6817c6607c6407c6207c5ff7c5df7c5bf7c59f7c57f7c5607c5407c5217c50,
        0x17c4e27c4c37c4a37c4847c4657c4467c4287c4097c3ea7c3cc7c3ae7c38f7c3,
        0x717c3537c3357c3177c2f97c2db7c2be7c2a07c2827c2657c2487c22b7c20d7c,
        0x1f07c1d37c1b67c19a7c17d7c1607c1447c1277c10b7c0ef7c0d27c0b67c09a7,
        0xc07e7c0627c0477c02b7c00f7bff47bfd87bfbd7bfa27bf867bf6b7bf507bf35,
        0x7bf1a7beff7bee57beca7beaf7be957be7a7be607be467be2b7be117bdf77bdd,
        0xd7bdc37bda97bd907bd767bd5c7bd437bd297bd107bcf77bcdd7bcc47bcab7bc,
        0x927bc797bc607bc477bc2e7bc167bbfd7bbe57bbcc7bbb47bb9b7bb837bb6b7b,
        0xb537bb3b7bb237bb0b7baf37badb7bac37baac7ba947ba7d7ba657ba4e7ba377,
        0xba1f7ba087b9f17b9da7b9c37b9ac7b9957b97e7b9687b9517b93a7b9247b90d,
        0x7b8f77b8e07b8ca7b8b47b89e7b8887b8727b85c7b8467b8307b81a7b8047b7e,
        0xf7b7d97b7c37b7ae7b7997b7837b76e7b7597b7437b72e7b7197b7047b6ef7b6,
        0xda7b6c67b6b17b69c7b6877b6737b65e7b64a7b6357b6217b60d7b5f87b5e47b,
        0x5d07b5bc7b5a87b5947b5807b56c7b5587b5457b5317b51d7b50a7b4f67b4e37,
        0xb4cf7b4bc7b4a87b4957b4827b46f7b45c7b4497b4367b4237b4107b3fd7b3ea,
        0x7b3d87b3c57b3b27b3a07b38d7b37b7b3687b3567b3447b3317b31f7b30d7b2f,
        0xb7b2e97b2d77b2c57b2b37b2a17b2907b27e7b26c7b25b7b2497b2377b2267b2,
        0x147b2037b1f27b1e07b1cf7b1be7b1ad7b19c7b18b7b17a7b1697b1587b1477b,
        0x1367b1267b1157b1047b0f47b0e37b0d37b0c27b0b27b0a17b0917b0817b0717,
        0xb0607b0507b0407b0307b0207b0107b0007aff17afe17afd17afc17afb27afa2,
        0x7af937af837af747af647af557af467af367af277af187af097aefa7aeeb7aed,
        0xb7aecd7aebe7aeaf7aea07ae917ae827ae747ae657ae567ae487ae397ae2b7ae,
        0x1c7ae0e7ae007adf17ade37add57adc77adb97adab7ad9d7ad8f7ad817ad737a,
        0xd657ad577ad497ad3c7ad2e7ad207ad137ad057acf87acea7acdd7accf7acc27,
        0xacb57aca77ac9a7ac8d7ac807ac737ac667ac597ac4c7ac3f7ac327ac257ac18,
        0x7ac0c7abff7abf27abe67abd97abcd7abc07abb47aba77ab9b7ab8e7ab827ab7,
        0x67ab6a7ab5e7ab517ab457ab397ab2d7ab217ab157ab097aafe7aaf27aae67aa,
        0xda7aacf7aac37aab77aaac7aaa07aa957aa897aa7e7aa737aa677aa5c7aa517a,
        0xa467aa3a7aa2f7aa247aa197aa0e7aa037a9f87a9ee7a9e37a9d87a9cd7a9c27,
        0xa9b87a9ad7a9a27a9987a98d7a9837a9787a96e7a9647a9597a94f7a9457a93b,
        0x7a9307a9267a91c7a9127a9087a8fe7a8f47a8ea7a8e17a8d77a8cd7a8c37a8b,
        0x97a8b07a8a67a89d7a8937a88a7a8807a8777a86d7a8647a85b7a8517a8487a8,
        0x3f7a8367a82d7a8247a81b7a8127a8097a8007a7f77a7ee7a7e57a7dc7a7d47a,
        0x7cb7a7c27a7ba7a7b17a7a87a7a07a7977a78f7a7877a77e7a7767a76e7a7657,
        0xa75d7a7557a74d7a7457a73d7a7357a72d7a7257a71d7a7157a70d7a7067a6fe,
        0x7a6f67a6ee7a6e77a6df7a6d87a6d07a6c97a6c17a6ba7a6b37a6ab7a6a47a69,
        0xd7a6957a68e7a6877a6807a6797a6727a66b7a6647a65d7a6567a64f7a6497a6,
        0x427a63b7a6347a62e7a6277a6217a61a7a6147a60d7a6077a6007a5fa7a5f47a,
        0x5ee7a5e77a5e17a5db7a5d57a5cf7a5c97a5c37a5bd7a5b77a5b17a5ab7a5a57,
        0xa5a07a59a7a5947a58f7a5897a5837a57e7a5787a5737a56e7a5687a5637a55d,
        0x7a5587a5537a54e7a5497a5447a53e7a5397a5347a5307a52b7a5267a5217a51,
        0xc7a5177a5137a50e7a5097a5057a5007a4fc7a4f77a4f37a4ee7a4ea7a4e67a4,
        0xe17a4dd7a4d97a4d57a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b57a4b17a,
        0x4ad7a4a97a4a67a4a27a49e7a49b7a4977a4947a4907a48d7a4897a4867a4837,
        0xa47f7a47c7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45e7a45b,
        0x7a4597a4567a4537a4517a44e7a44b7a4497a4477a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4177a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffc84fea84fc784f9284f4d84ef784e9384e1f84d9d84d0e84c7384bcc84b1,
        0xc84a618499e848d3848018472a8464d8456c844878439f842b4841c7840d883f,
        0xe983ef883e0883d1783c2683b3683a47839588386b8377f83695835ac834c583,
        0x3e0832fc8321a8313b8305d82f8282ea882dd082cfb82c2882b5782a88829bb8,
        0x28f082828827618269d825da8251a8245c8239f822e58222d82176820c28200f,
        0x81f5e81eaf81e0281d5781cad81c0581b5f81abb81a1881977818d7818398179,
        0xc8170281668815d08153a814a5814118137f812ee8125e811d081143810b8810,
        0x2d80fa480f1c80e9680e1080d8c80d0980c8780c0680b8680b0880a8a80a0d80,
        0x992809178089e80825807ae80737806c28064d805d980567804f580484804148,
        0x03a480336802c88025b801ef801848011a800b0800487ffdf7ff787ff127feac,
        0x7fe477fde27fd7f7fd1c7fcb97fc587fbf77fb967fb377fad87fa797fa1c7f9b,
        0xf7f9627f9067f8ab7f8507f7f67f79d7f7447f6eb7f6937f63c7f5e57f58f7f5,
        0x397f4e47f4907f43c7f3e87f3957f3427f2f07f29f7f24d7f1fd7f1ad7f15d7f,
        0x10e7f0bf7f0707f0237efd57ef887ef3b7eeef7eea47ee587ee0d7edc37ed797,
        0xed2f7ece67ec9d7ec557ec0c7ebc57eb7d7eb367eaf07eaaa7ea647ea1e7e9d9,
        0x7e9957e9507e90c7e8c87e8857e8427e7ff7e7bd7e77b7e7397e6f87e6b77e67,
        0x67e6367e5f67e5b67e5767e5377e4f87e4ba7e47b7e43d7e4007e3c27e3857e3,
        0x487e30c7e2d07e2947e2587e21d7e1e17e1a77e16c7e1327e0f87e0be7e0847e,
        0x04b7e0127dfd97dfa07df687df307def87dec17de897de527de1c7dde57ddaf7,
        0xdd787dd437dd0d7dcd77dca27dc6d7dc387dc047dbd07db9b7db677db347db00,
        0x7dacd7da9a7da677da357da027d9d07d99e7d96c7d93a7d9097d8d87d8a77d87,
        0x67d8457d8157d7e57d7b47d7857d7557d7257d6f67d6c77d6987d6697d63b7d6,
        0x0c7d5de7d5b07d5827d5547d5277d4f97d4cc7d49f7d4727d4467d4197d3ed7d,
        0x3c17d3947d3697d33d7d3117d2e67d2bb7d2907d2657d23a7d20f7d1e57d1bb7,
        0xd1917d1677d13d7d1137d0e97d0c07d0977d06e7d0457d01c7cff37cfcb7cfa2,
        0x7cf7a7cf527cf2a7cf027cedb7ceb37ce8c7ce647ce3d7ce167cdef7cdc97cda,
        0x27cd7b7cd557cd2f7cd097cce37ccbd7cc977cc727cc4c7cc277cc027cbdd7cb,
        0xb87cb937cb6e7cb4a7cb257cb017cadd7cab87ca947ca717ca4d7ca297ca067c,
        0x9e27c9bf7c99c7c9797c9567c9337c9107c8ee7c8cb7c8a97c8877c8647c8427,
        0xc8207c7fe7c7dd7c7bb7c79a7c7787c7577c7367c7157c6f47c6d37c6b27c691,
        0x7c6717c6507c6307c60f7c5ef7c5cf7c5af7c58f7c5707c5507c5307c5117c4f,
        0x17c4d27c4b37c4947c4757c4567c4377c4187c3fa7c3db7c3bd7c39e7c3807c3,
        0x627c3447c3267c3087c2ea7c2cc7c2af7c2917c2747c2567c2397c21c7c1ff7c,
        0x1e27c1c57c1a87c18b7c16f7c1527c1357c1197c0fd7c0e07c0c47c0a87c08c7,
        0xc0707c0547c0397c01d7c0017bfe67bfca7bfaf7bf947bf797bf5e7bf437bf28,
        0x7bf0d7bef27bed77bebd7bea27be877be6d7be537be387be1e7be047bdea7bdd,
        0x07bdb67bd9c7bd837bd697bd4f7bd367bd1d7bd037bcea7bcd17bcb87bc9e7bc,
        0x857bc6c7bc547bc3b7bc227bc097bbf17bbd87bbc07bba87bb8f7bb777bb5f7b,
        0xb477bb2f7bb177baff7bae77bacf7bab87baa07ba887ba717ba5a7ba427ba2b7,
        0xba147b9fc7b9e57b9ce7b9b77b9a07b98a7b9737b95c7b9467b92f7b9187b902,
        0x7b8ec7b8d57b8bf7b8a97b8937b87d7b8677b8517b83b7b8257b80f7b7f97b7e,
        0x47b7ce7b7b97b7a37b78e7b7797b7637b74e7b7397b7247b70f7b6fa7b6e57b6,
        0xd07b6bb7b6a67b6927b67d7b6687b6547b63f7b62b7b6177b6027b5ee7b5da7b,
        0x5c67b5b27b59e7b58a7b5767b5627b54e7b53b7b5277b5137b5007b4ec7b4d97,
        0xb4c57b4b27b49f7b48c7b4787b4657b4527b43f7b42c7b4197b4077b3f47b3e1,
        0x7b3ce7b3bc7b3a97b3977b3847b3727b35f7b34d7b33b7b3287b3167b3047b2f,
        0x27b2e07b2ce7b2bc7b2aa7b2987b2877b2757b2637b2527b2407b22f7b21d7b2,
        0x0c7b1fa7b1e97b1d87b1c77b1b67b1a47b1937b1827b1717b1607b1507b13f7b,
        0x12e7b11d7b10d7b0fc7b0eb7b0db7b0ca7b0ba7b0aa7b0997b0897b0797b0697,
        0xb0587b0487b0387b0287b0187b0087aff97afe97afd97afc97afba7afaa7af9a,
        0x7af8b7af7b7af6c7af5d7af4d7af3e7af2f7af1f7af107af017aef27aee37aed,
        0x47aec57aeb67aea77ae997ae8a7ae7b7ae6c7ae5e7ae4f7ae417ae327ae247ae,
        0x157ae077adf97adea7addc7adce7adc07adb27ada47ad967ad887ad7a7ad6c7a,
        0xd5e7ad507ad427ad357ad277ad197ad0c7acfe7acf17ace37acd67acc97acbb7,
        0xacae7aca17ac947ac867ac797ac6c7ac5f7ac527ac457ac387ac2c7ac1f7ac12,
        0x7ac057abf97abec7abdf7abd37abc67abba7abad7aba17ab957ab887ab7c7ab7,
        0x07ab647ab577ab4b7ab3f7ab337ab277ab1b7ab0f7ab047aaf87aaec7aae07aa,
        0xd57aac97aabd7aab27aaa67aa9b7aa8f7aa847aa787aa6d7aa627aa567aa4b7a,
        0xa407aa357aa2a7aa1f7aa147aa097a9fe7a9f37a9e87a9dd7a9d27a9c87a9bd7,
        0xa9b27a9a87a99d7a9937a9887a97e7a9737a9697a95f7a9547a94a7a9407a936,
        0x7a92b7a9217a9177a90d7a9037a8f97a8ef7a8e57a8dc7a8d27a8c87a8be7a8b,
        0x57a8ab7a8a17a8987a88e7a8857a87b7a8727a8697a85f7a8567a84d7a8447a8,
        0x3a7a8317a8287a81f7a8167a80d7a8047a7fb7a7f27a7e97a7e17a7d87a7cf7a,
        0x7c77a7be7a7b57a7ad7a7a47a79c7a7937a78b7a7827a77a7a7727a76a7a7617,
        0xa7597a7517a7497a7417a7397a7317a7297a7217a7197a7117a7097a7027a6fa,
        0x7a6f27a6eb7a6e37a6db7a6d47a6cc7a6c57a6be7a6b67a6af7a6a87a6a07a69,
        0x97a6927a68b7a6847a67c7a6757a66e7a6677a6617a65a7a6537a64c7a6457a6,
        0x3f7a6387a6317a62b7a6247a61d7a6177a6107a60a7a6047a5fd7a5f77a5f17a,
        0x5ea7a5e47a5de7a5d87a5d27a5cc7a5c67a5c07a5ba7a5b47a5ae7a5a87a5a37,
        0xa59d7a5977a5917a58c7a5867a5817a57b7a5767a5707a56b7a5657a5607a55b,
        0x7a5567a5507a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51e7a51,
        0xa7a5157a5107a50c7a5077a5027a4fe7a4f97a4f57a4f07a4ec7a4e87a4e37a4,
        0xdf7a4db7a4d77a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b37a4af7a,
        0x4ab7a4a77a4a47a4a07a49c7a4997a4957a4927a48e7a48b7a4887a4847a4817,
        0xa47e7a47b7a4777a4747a4717a46e7a46b7a4687a4657a4627a4607a45d7a45a,
        0x7a4577a4557a4527a44f7a44d7a44a7a4487a4457a4437a4417a43e7a43c7a43,
        0xa7a4387a4357a4337a4317a42f7a42d7a42b7a4297a4287a4267a4247a4227a4,
        0x217a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a4107a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 244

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
        checkHeight grid (reachTick 201 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P244
