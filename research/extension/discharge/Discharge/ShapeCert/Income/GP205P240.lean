import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffd83ff583fe683fd383fb983f9b83f7683f4d83f1e83eeb83eb283e7,
        0x583e3383dec83da183d5283cfe83ca783c4d83bee83b8d83b2883ac083a55839,
        0xe88397883906838918381a837a283727836ab8362e835af8352f834ae8342b83,
        0x3a8833248329f8321a831948310d8308782fff82f7882ef182e6982de182d598,
        0x2cd282c4a82bc382b3c82ab582a2f829a8829228289d82818827938270f8268c,
        0x82608825868250482482824018238182301822828220482186821098208c8201,
        0x081f9581f1b81ea181e2881daf81d3781cc081c4a81bd481b5f81aea81a7781a,
        0x048199181920818af8183f817cf81760816f28168481617815ab8153f814d481,
        0x46a81400813978132f812c781260811fa811948112f810ca810668100280fa08,
        0x0f3d80edc80e7b80e1a80dba80d5b80cfc80c9e80c4080be380b8780b2b80acf,
        0x80a7480a1a809c0809678090e808b68085e80806807b08075980704806ae8065,
        0x980605805b18055e8050b804b88046680414803c38037380322802d280283802,
        0x34801e6801978014a800fc800af80063800177ffcb7ff807ff357feeb7fea17f,
        0xe577fe0d7fdc57fd7c7fd347fcec7fca47fc5d7fc177fbd07fb8a7fb447faff7,
        0xfaba7fa757fa317f9ed7f9a97f9667f9237f8e07f89e7f85c7f81a7f7d97f798,
        0x7f7577f7167f6d67f6967f6577f6177f5d97f59a7f55b7f51d7f4df7f4a27f46,
        0x57f4287f3eb7f3af7f3727f3367f2fb7f2bf7f2847f24a7f20f7f1d57f19b7f1,
        0x617f1277f0ee7f0b57f07c7f0447f00b7efd37ef9b7ef647ef2c7eef57eebe7e,
        0xe887ee517ee1b7ede57edb07ed7a7ed457ed107ecdb7eca67ec727ec3e7ec0a7,
        0xebd67eba27eb6f7eb3c7eb097ead67eaa47ea717ea3f7ea0d7e9db7e9aa7e978,
        0x7e9477e9167e8e67e8b57e8857e8547e8247e7f57e7c57e7967e7667e7377e70,
        0x87e6d97e6ab7e67d7e64e7e6207e5f27e5c57e5977e56a7e53d7e5107e4e37e4,
        0xb67e48a7e45d7e4317e4057e3d97e3ae7e3827e3577e32b7e3007e2d57e2ab7e,
        0x2807e2567e22b7e2017e1d77e1ad7e1847e15a7e1317e1077e0de7e0b57e08c7,
        0xe0647e03b7e0137dfeb7dfc27df9a7df737df4b7df237defc7ded57dead7de86,
        0x7de5f7de397de127ddec7ddc57dd9f7dd797dd537dd2d7dd077dce27dcbc7dc9,
        0x77dc717dc4c7dc277dc037dbde7dbb97db957db707db4c7db287db047dae07da,
        0xbc7da987da757da517da2e7da0b7d9e87d9c57d9a27d97f7d95c7d93a7d9187d,
        0x8f57d8d37d8b17d88f7d86d7d84b7d82a7d8087d7e77d7c57d7a47d7837d7627,
        0xd7417d7207d6ff7d6df7d6be7d69e7d67d7d65d7d63d7d61d7d5fd7d5dd7d5bd,
        0x7d59e7d57e7d55f7d53f7d5207d5017d4e27d4c37d4a47d4857d4677d4487d42,
        0x97d40b7d3ed7d3cf7d3b07d3927d3747d3577d3397d31b7d2fd7d2e07d2c37d2,
        0xa57d2887d26b7d24e7d2317d2147d1f77d1da7d1be7d1a17d1857d1687d14c7d,
        0x1307d1147d0f87d0dc7d0c07d0a47d0887d06c7d0517d0357d01a7cfff7cfe37,
        0xcfc87cfad7cf927cf777cf5c7cf427cf277cf0c7cef27ced77cebd7cea37ce88,
        0x7ce6e7ce547ce3a7ce207ce067cdec7cdd37cdb97cd9f7cd867cd6d7cd537cd3,
        0xa7cd217cd087ccee7ccd57ccbd7cca47cc8b7cc727cc5a7cc417cc287cc107cb,
        0xf87cbdf7cbc77cbaf7cb977cb7f7cb677cb4f7cb377cb207cb087caf07cad97c,
        0xac17caaa7ca927ca7b7ca647ca4d7ca367ca1f7ca087c9f17c9da7c9c37c9ac7,
        0xc9967c97f7c9697c9527c93c7c9267c90f7c8f97c8e37c8cd7c8b77c8a17c88b,
        0x7c8757c85f7c84a7c8347c81e7c8097c7f37c7de7c7c97c7b37c79e7c7897c77,
        0x47c75f7c74a7c7357c7207c70b7c6f67c6e27c6cd7c6b87c6a47c68f7c67b7c6,
        0x677c6527c63e7c62a7c6167c6027c5ee7c5da7c5c67c5b27c59e7c58a7c5777c,
        0x5637c5507c53c7c5297c5157c5027c4ee7c4db7c4c87c4b57c4a27c48f7c47c7,
        0xc4697c4567c4437c4307c41e7c40b7c3f87c3e67c3d37c3c17c3ae7c39c7c38a,
        0x7c3777c3657c3537c3417c32f7c31d7c30b7c2f97c2e77c2d57c2c47c2b27c2a,
        0x07c28f7c27d7c26c7c25a7c2497c2387c2267c2157c2047c1f37c1e27c1d17c1,
        0xc07c1af7c19e7c18d7c17c7c16b7c15b7c14a7c1397c1297c1187c1087c0f77c,
        0x0e77c0d77c0c67c0b67c0a67c0967c0867c0767c0667c0567c0467c0367c0267,
        0xc0167c0067bff77bfe77bfd87bfc87bfb97bfa97bf9a7bf8a7bf7b7bf6c7bf5c,
        0x7bf4d7bf3e7bf2f7bf207bf117bf027bef37bee47bed57bec77beb87bea97be9,
        0xb7be8c7be7d7be6f7be607be527be447be357be277be197be0b7bdfc7bdee7bd,
        0xe07bdd27bdc47bdb67bda87bd9a7bd8d7bd7f7bd717bd637bd567bd487bd3b7b,
        0xd2d7bd207bd127bd057bcf77bcea7bcdd7bcd07bcc27bcb57bca87bc9b7bc8e7,
        0xbc817bc747bc677bc5a7bc4e7bc417bc347bc277bc1b7bc0e7bc017bbf57bbe8,
        0x7bbdc7bbd07bbc37bbb77bbab7bb9e7bb927bb867bb7a7bb6e7bb627bb567bb4,
        0xa7bb3e7bb327bb267bb1a7bb0f7bb037baf77baec7bae07bad47bac97babd7ba,
        0xb27baa67ba9b7ba907ba847ba797ba6e7ba637ba587ba4d7ba427ba377ba2c7b,
        0xa217ba167ba0b7ba007b9f57b9eb7b9e07b9d57b9cb7b9c07b9b57b9ab7b9a07,
        0xb9967b98c7b9817b9777b96d7b9627b9587b94e7b9447b93a7b9307b9267b91c,
        0x7b9127b9087b8fe7b8f47b8eb7b8e17b8d77b8cd7b8c47b8ba7b8b17b8a77b89,
        0xe7b8947b88b7b8827b8787b86f7b8667b85c7b8537b84a7b8417b8387b82f7b8,
        0x267b81d7b8147b80b7b8027b7fa7b7f17b7e87b7df7b7d77b7ce7b7c67b7bd7b,
        0x7b57b7ac7b7a47b79b7b7937b78b7b7827b77a7b7727b76a7b7627b75a7b7527,
        0xb74a7b7427b73a7b7327b72a7b7227b71a7b7137b70b7b7037b6fc7b6f47b6ec,
        0x7b6e57b6dd7b6d67b6ce7b6c77b6c07b6b87b6b17b6aa7b6a37b69c7b6947b68,
        0xd7b6867b67f7b6787b6717b66b7b6647b65d7b6567b64f7b6497b6427b63b7b6,
        0x357b62e7b6287b6217b61b7b6147b60e7b6087b6017b5fb7b5f57b5ef7b5e87b,
        0x5e27b5dc7b5d67b5d07b5ca7b5c47b5be7b5b97b5b37b5ad7b5a77b5a17b59c7,
        0xb5967b5917b58b7b5867b5807b57b7b5757b5707b56a7b5657b5607b55b7b556,
        0x7b5507b54b7b5467b5417b53c7b5377b5327b52d7b5297b5247b51f7b51a7b51,
        0x67b5117b50c7b5087b5037b4ff7b4fa7b4f67b4f17b4ed7b4e97b4e57b4e07b4,
        0xdc7b4d87b4d47b4d07b4cc7b4c87b4c47b4c07b4bc7b4b87b4b47b4b07b4ad7b,
        0x4a97b4a57b4a27b49e7b49b7b4977b4947b4907b48d7b4897b4867b4837b4807,
        0xb47c7b4797b4767b4737b4707b46d7b46a7b4677b4647b4627b45f7b45c7b459,
        0x7b4577b4547b4517b44f7b44c7b44a7b4477b4457b4437b4407b43e7b43c7b43,
        0xa7b4377b4357b4337b4317b42f7b42d7b42b7b4297b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40d7b40c7b40b7b40a7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83fff83ff983fed83fdc83fc683faa83f8883f6283f3683f0483ece83e9383e5,
        0x383e0f83dc683d7983d2883cd383c7a83c1d83bbd83b5a83af483a8a83a1e839,
        0xb08393f838cb83855837de83764836e98366c835ee8356f834ee8346c833e983,
        0x366832e18325c831d683150830ca8304382fbb82f3482eac82e2582d9d82d158,
        0x2c8e82c0682b7f82af882a72829eb82965828df8285a827d582751826cd8264a,
        0x825c782544824c382441823c182341822c182243821c582147820ca8204e81fd,
        0x281f5881edd81e6481deb81d7381cfb81c8581c0f81b9981b2481ab081a3d819,
        0xca81958818e781876818068179781729816bb8164d815e1815758150a8149f81,
        0x435813cc81363812fb812948122d811c781161810fc810988103480fd180f6e8,
        0x0f0c80eab80e4a80dea80d8b80d2b80ccd80c6f80c1280bb580b5980afd80aa2,
        0x80a47809ed809938093a808e28088a80832807db807848072e806d9806848062,
        0xf805db8058780534804e18048f8043d803ec8039b8034a802fa802ab8025b802,
        0x0d801be8017080123800d6800898003d7fff17ffa67ff5a7ff107fec57fe7c7f,
        0xe327fde97fda07fd587fd107fcc87fc817fc3a7fbf37fbad7fb677fb227fadc7,
        0xfa987fa537fa0f7f9cb7f9887f9447f9027f8bf7f87d7f83b7f7f97f7b87f777,
        0x7f7377f6f67f6b67f6767f6377f5f87f5b97f57b7f53c7f4fe7f4c17f4837f44,
        0x67f4097f3cd7f3907f3547f3197f2dd7f2a27f2677f22c7f1f27f1b87f17e7f1,
        0x447f10b7f0d17f0997f0607f0277efef7efb77ef807ef487ef117eeda7eea37e,
        0xe6d7ee367ee007edca7ed957ed5f7ed2a7ecf57ecc07ec8c7ec587ec247ebf07,
        0xebbc7eb897eb557eb227eaef7eabd7ea8a7ea587ea267e9f47e9c37e9917e960,
        0x7e92f7e8fe7e8cd7e89d7e86c7e83c7e80c7e7dd7e7ad7e77e7e74f7e7207e6f,
        0x17e6c27e6947e6657e6377e6097e5dc7e5ae7e5817e5537e5267e4f97e4cc7e4,
        0xa07e4737e4477e41b7e3ef7e3c37e3987e36c7e3417e3167e2eb7e2c07e2957e,
        0x26b7e2407e2167e1ec7e1c27e1987e16f7e1457e11c7e0f37e0ca7e0a17e0787,
        0xe04f7e0277dfff7dfd67dfae7df867df5f7df377df107dee87dec17de9a7de73,
        0x7de4c7de257ddff7ddd87ddb27dd8c7dd667dd407dd1a7dcf47dccf7dca97dc8,
        0x47dc5f7dc3a7dc157dbf07dbcb7dba77db827db5e7db3a7db167daf27dace7da,
        0xaa7da877da637da407da1c7d9f97d9d67d9b37d9917d96e7d94b7d9297d9067d,
        0x8e47d8c27d8a07d87e7d85c7d83a7d8197d7f77d7d67d7b57d7937d7727d7517,
        0xd7307d7107d6ef7d6ce7d6ae7d68d7d66d7d64d7d62d7d60d7d5ed7d5cd7d5ae,
        0x7d58e7d56e7d54f7d5307d5117d4f17d4d27d4b37d4957d4767d4577d4397d41,
        0xa7d3fc7d3de7d3bf7d3a17d3837d3657d3487d32a7d30c7d2ef7d2d17d2b47d2,
        0x977d2797d25c7d23f7d2227d2057d1e97d1cc7d1af7d1937d1767d15a7d13e7d,
        0x1227d1067d0ea7d0ce7d0b27d0967d07a7d05f7d0437d0287d00c7cff17cfd67,
        0xcfbb7cfa07cf857cf6a7cf4f7cf347cf1a7ceff7cee47ceca7ceb07ce957ce7b,
        0x7ce617ce477ce2d7ce137cdf97cde07cdc67cdac7cd937cd797cd607cd477cd2,
        0xd7cd147ccfb7cce27ccc97ccb07cc977cc7f7cc667cc4d7cc357cc1c7cc047cb,
        0xec7cbd37cbbb7cba37cb8b7cb737cb5b7cb437cb2b7cb147cafc7cae47cacd7c,
        0xab57ca9e7ca877ca6f7ca587ca417ca2a7ca137c9fc7c9e57c9cf7c9b87c9a17,
        0xc98a7c9747c95d7c9477c9317c91a7c9047c8ee7c8d87c8c27c8ac7c8967c880,
        0x7c86a7c8557c83f7c8297c8147c7fe7c7e97c7d37c7be7c7a97c7947c77e7c76,
        0x97c7547c73f7c72a7c7167c7017c6ec7c6d77c6c37c6ae7c69a7c6857c6717c6,
        0x5d7c6487c6347c6207c60c7c5f87c5e47c5d07c5bc7c5a87c5947c5817c56d7c,
        0x5597c5467c5327c51f7c50b7c4f87c4e57c4d27c4be7c4ab7c4987c4857c4727,
        0xc45f7c44c7c43a7c4277c4147c4027c3ef7c3dc7c3ca7c3b87c3a57c3937c381,
        0x7c36e7c35c7c34a7c3387c3267c3147c3027c2f07c2de7c2cd7c2bb7c2a97c29,
        0x87c2867c2757c2637c2527c2407c22f7c21e7c20c7c1fb7c1ea7c1d97c1c87c1,
        0xb77c1a67c1957c1847c1747c1637c1527c1427c1317c1207c1107c0ff7c0ef7c,
        0x0df7c0ce7c0be7c0ae7c09e7c08e7c07e7c06e7c05e7c04e7c03e7c02e7c01e7,
        0xc00e7bfff7bfef7bfdf7bfd07bfc07bfb17bfa17bf927bf837bf737bf647bf55,
        0x7bf467bf377bf287bf197bf0a7befb7beec7bedd7bece7bebf7beb17bea27be9,
        0x37be857be767be687be597be4b7be3c7be2e7be207be127be037bdf57bde77bd,
        0xd97bdcb7bdbd7bdaf7bda17bd947bd867bd787bd6a7bd5d7bd4f7bd417bd347b,
        0xd267bd197bd0b7bcfe7bcf17bce37bcd67bcc97bcbc7bcaf7bca27bc957bc887,
        0xbc7b7bc6e7bc617bc547bc477bc3a7bc2e7bc217bc147bc087bbfb7bbef7bbe2,
        0x7bbd67bbc97bbbd7bbb17bba47bb987bb8c7bb807bb747bb687bb5c7bb507bb4,
        0x47bb387bb2c7bb207bb147bb097bafd7baf17bae67bada7bacf7bac37bab87ba,
        0xac7baa17ba957ba8a7ba7f7ba747ba687ba5d7ba527ba477ba3c7ba317ba267b,
        0xa1b7ba107ba067b9fb7b9f07b9e57b9db7b9d07b9c57b9bb7b9b07b9a67b99b7,
        0xb9917b9867b97c7b9727b9687b95d7b9537b9497b93f7b9357b92b7b9217b917,
        0x7b90d7b9037b8f97b8ef7b8e67b8dc7b8d27b8c97b8bf7b8b67b8ac7b8a27b89,
        0x97b8907b8867b87d7b8747b86a7b8617b8587b84f7b8467b83d7b8347b82a7b8,
        0x227b8197b8107b8077b7fe7b7f57b7ed7b7e47b7db7b7d37b7ca7b7c17b7b97b,
        0x7b07b7a87b7a07b7977b78f7b7877b77e7b7767b76e7b7667b75e7b7567b74e7,
        0xb7467b73e7b7367b72e7b7267b71e7b7167b70f7b7077b6ff7b6f87b6f07b6e9,
        0x7b6e17b6da7b6d27b6cb7b6c37b6bc7b6b57b6ae7b6a67b69f7b6987b6917b68,
        0xa7b6837b67c7b6757b66e7b6677b6607b6597b6537b64c7b6457b63f7b6387b6,
        0x317b62b7b6247b61e7b6177b6117b60b7b6047b5fe7b5f87b5f27b5eb7b5e57b,
        0x5df7b5d97b5d37b5cd7b5c77b5c17b5bb7b5b67b5b07b5aa7b5a47b59f7b5997,
        0xb5937b58e7b5887b5837b57d7b5787b5727b56d7b5687b5637b55d7b5587b553,
        0x7b54e7b5497b5447b53f7b53a7b5357b5307b52b7b5267b5217b51d7b5187b51,
        0x37b50f7b50a7b5057b5017b4fc7b4f87b4f47b4ef7b4eb7b4e77b4e27b4de7b4,
        0xda7b4d67b4d27b4ce7b4ca7b4c67b4c27b4be7b4ba7b4b67b4b27b4af7b4ab7b,
        0x4a77b4a47b4a07b49c7b4997b4957b4927b48f7b48b7b4887b4857b4817b47e7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4607b45d7b45b7b458,
        0x7b4557b4537b4507b44d7b44b7b4497b4467b4447b4417b43f7b43d7b43b7b43,
        0x87b4367b4347b4327b4307b42e7b42c7b42a7b4287b4277b4257b4237b4217b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 240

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
        checkHeight grid (reachTick 205 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P240
