import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086fee86fb886f5f86ee486e4a86d9486cc286bd986ada869c9868a88677,
        0xa86642864ff863b6862688611785fc485e6f85d1a85bc685a7585924857d6856,
        0x8c8554585401852c2851868504e84f1b84dec84cc184b9c84a798495c8484384,
        0x72e8461d84511844088430384203841068400d83f1883e2683d3883c4e83b668,
        0x3a82839a2838c4837ea837138363e8356d8349e833d283309832438317f830be,
        0x82fff82f4282e8882dd082d1b82c6782bb682b0782a5a829af829068285f827b,
        0xa8271782675825d6825388249b8240182368822d18223b821a7821148208381f,
        0xf481f6581ed981e4d81dc381d3a81cb381c2d81ba881b2581aa281a21819a181,
        0x922818a581828817ad81732816b981641815c981553814de8146a813f6813848,
        0x1313812a281233811c481156810e98107d8101280fa880f3e80ed580e6d80e06,
        0x80da080d3a80cd580c7180c0e80bab80b4980ae880a8780a27809c8809698090,
        0xb808ae80852807f68079a8073f806e58068c80633805da805828052b804d5804,
        0x7e80429803d48037f8032b802d88028580233801e18018f8013e800ee8009e80,
        0x04f800007ffb17ff637ff167fec87fe7c7fe2f7fde47fd987fd4d7fd037fcb97,
        0xfc6f7fc267fbdd7fb947fb4c7fb057fabe7fa777fa307f9ea7f9a47f95f7f91a,
        0x7f8d57f8917f84d7f8097f7c67f7837f7417f6ff7f6bd7f67b7f63a7f5f97f5b,
        0x97f5797f5397f4f97f4ba7f47b7f43c7f3fe7f3c07f3827f3457f3087f2cb7f2,
        0x8e7f2527f2167f1da7f19f7f1647f1297f0ee7f0b47f07a7f0407f0077efce7e,
        0xf957ef5c7ef237eeeb7eeb37ee7b7ee447ee0d7edd67ed9f7ed697ed327ecfc7,
        0xecc77ec917ec5c7ec277ebf27ebbd7eb897eb557eb217eaed7eab97ea867ea53,
        0x7ea207e9ed7e9bb7e9897e9577e9257e8f37e8c27e8907e85f7e82f7e7fe7e7c,
        0xd7e79d7e76d7e73d7e70e7e6de7e6af7e6807e6517e6227e5f47e5c57e5977e5,
        0x697e53b7e50d7e4e07e4b37e4867e4597e42c7e3ff7e3d37e3a67e37a7e34e7e,
        0x3237e2f77e2cc7e2a07e2757e24a7e21f7e1f57e1ca7e1a07e1767e14c7e1227,
        0xe0f87e0ce7e0a57e07c7e0537e02a7e0017dfd87dfb07df877df5f7df377df0f,
        0x7dee77debf7de987de707de497de227ddfb7ddd47ddad7dd877dd607dd3a7dd1,
        0x47dcee7dcc87dca27dc7c7dc577dc317dc0c7dbe77dbc27db9d7db787db537db,
        0x2f7db0a7dae67dac27da9e7da7a7da567da327da0f7d9eb7d9c87d9a57d9827d,
        0x95f7d93c7d9197d8f67d8d47d8b17d88f7d86d7d84b7d8297d8077d7e57d7c47,
        0xd7a27d7817d75f7d73e7d71d7d6fc7d6db7d6ba7d6997d6797d6587d6387d618,
        0x7d5f77d5d77d5b77d5977d5787d5587d5387d5197d4f97d4da7d4bb7d49c7d47,
        0xd7d45e7d43f7d4207d4027d3e37d3c57d3a67d3887d36a7d34c7d32e7d3107d2,
        0xf27d2d57d2b77d2997d27c7d25f7d2417d2247d2077d1ea7d1cd7d1b07d1947d,
        0x1777d15a7d13e7d1227d1057d0e97d0cd7d0b17d0957d0797d05d7d0417d0267,
        0xd00a7cfef7cfd37cfb87cf9d7cf827cf677cf4c7cf317cf167cefb7cee07cec6,
        0x7ceab7ce917ce767ce5c7ce427ce287ce0e7cdf47cdda7cdc07cda67cd8d7cd7,
        0x37cd597cd407cd277cd0d7ccf47ccdb7ccc27cca97cc907cc777cc5e7cc457cc,
        0x2d7cc147cbfc7cbe37cbcb7cbb27cb9a7cb827cb6a7cb527cb3a7cb227cb0a7c,
        0xaf27cadb7cac37caab7ca947ca7c7ca657ca4e7ca377ca1f7ca087c9f17c9da7,
        0xc9c37c9ad7c9967c97f7c9687c9527c93b7c9257c90e7c8f87c8e27c8cc7c8b6,
        0x7c89f7c8897c8737c85e7c8487c8327c81c7c8077c7f17c7dc7c7c67c7b17c79,
        0xb7c7867c7717c75c7c7477c7327c71d7c7087c6f37c6de7c6c97c6b57c6a07c6,
        0x8b7c6777c6627c64e7c63a7c6257c6117c5fd7c5e97c5d57c5c17c5ad7c5997c,
        0x5857c5717c55e7c54a7c5367c5237c50f7c4fc7c4e87c4d57c4c27c4af7c49b7,
        0xc4887c4757c4627c44f7c43c7c42a7c4177c4047c3f17c3df7c3cc7c3ba7c3a7,
        0x7c3957c3827c3707c35e7c34b7c3397c3277c3157c3037c2f17c2df7c2cd7c2b,
        0xc7c2aa7c2987c2867c2757c2637c2527c2407c22f7c21e7c20c7c1fb7c1ea7c1,
        0xd97c1c87c1b77c1a67c1957c1847c1737c1627c1517c1417c1307c11f7c10f7c,
        0x0fe7c0ee7c0dd7c0cd7c0bd7c0ac7c09c7c08c7c07c7c06c7c05c7c04c7c03c7,
        0xc02c7c01c7c00c7bffc7bfed7bfdd7bfcd7bfbe7bfae7bf9f7bf8f7bf807bf70,
        0x7bf617bf527bf437bf347bf247bf157bf067bef77bee87bed97becb7bebc7bea,
        0xd7be9e7be907be817be727be647be557be477be387be2a7be1c7be0e7bdff7bd,
        0xf17bde37bdd57bdc77bdb97bdab7bd9d7bd8f7bd817bd737bd667bd587bd4a7b,
        0xd3d7bd2f7bd217bd147bd067bcf97bcec7bcde7bcd17bcc47bcb77bca97bc9c7,
        0xbc8f7bc827bc757bc687bc5b7bc4e7bc427bc357bc287bc1b7bc0f7bc027bbf6,
        0x7bbe97bbdc7bbd07bbc47bbb77bbab7bb9f7bb927bb867bb7a7bb6e7bb627bb5,
        0x67bb4a7bb3e7bb327bb267bb1a7bb0e7bb027baf77baeb7badf7bad47bac87ba,
        0xbd7bab17baa67ba9a7ba8f7ba847ba787ba6d7ba627ba577ba4c7ba417ba367b,
        0xa2b7ba207ba157ba0a7b9ff7b9f47b9e97b9df7b9d47b9c97b9bf7b9b47b9a97,
        0xb99f7b9947b98a7b9807b9757b96b7b9617b9577b94c7b9427b9387b92e7b924,
        0x7b91a7b9107b9067b8fc7b8f27b8e97b8df7b8d57b8cb7b8c27b8b87b8af7b8a,
        0x57b89b7b8927b8897b87f7b8767b86d7b8637b85a7b8517b8487b83f7b8357b8,
        0x2c7b8237b81a7b8127b8097b8007b7f77b7ee7b7e57b7dd7b7d47b7cb7b7c37b,
        0x7ba7b7b27b7a97b7a17b7997b7907b7887b7807b7777b76f7b7677b75f7b7577,
        0xb74f7b7477b73f7b7377b72f7b7277b71f7b7177b70f7b7087b7007b6f87b6f1,
        0x7b6e97b6e27b6da7b6d37b6cb7b6c47b6bd7b6b57b6ae7b6a77b6a07b6987b69,
        0x17b68a7b6837b67c7b6757b66e7b6677b6607b65a7b6537b64c7b6457b63f7b6,
        0x387b6317b62b7b6247b61e7b6177b6117b60b7b6047b5fe7b5f87b5f17b5eb7b,
        0x5e57b5df7b5d97b5d37b5cd7b5c77b5c17b5bb7b5b57b5af7b5aa7b5a47b59e7,
        0xb5997b5937b58d7b5887b5827b57d7b5777b5727b56d7b5677b5627b55d7b558,
        0x7b5527b54d7b5487b5437b53e7b5397b5347b52f7b52a7b5257b5217b51c7b51,
        0x77b5137b50e7b5097b5057b5007b4fc7b4f77b4f37b4ee7b4ea7b4e67b4e27b4,
        0xdd7b4d97b4d57b4d17b4cd7b4c97b4c57b4c17b4bd7b4b97b4b57b4b17b4ae7b,
        0x4aa7b4a67b4a37b49f7b49c7b4987b4947b4917b48e7b48a7b4877b4847b4807,
        0xb47d7b47a7b4777b4747b4717b46e7b46b7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44d7b44a7b4487b4457b4437b4417b43e7b43c7b43,
        0xa7b4387b4367b4337b4317b42f7b42d7b42b7b42a7b4287b4267b4247b4227b4,
        0x217b41f7b41e7b41c7b41a7b4197b4187b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ff786fd386f8b86f2186e9686dee86d2a86c4c86b5886a50869378680f866d,
        0xc8659f864598630d861bd8606b85f1785dc285c6e85b1b859ca8587b8572f855,
        0xe6854a18535f85222850e884fb384e8284d5584c2d84b09849e9848ce847b784,
        0x6a4845968448b8438484282841848408983f9183e9e83dae83cc283bd983af38,
        0x3a1183932838568377d836a8835d583505834378336d832a5831e08311e8305d,
        0x82fa082ee482e2b82d7582cc082c0e82b5e82ab082a048295a828b28280c8276,
        0x8826c58262582586824e98244e823b48231c82285821f18215d820cb8203b81f,
        0xac81f1f81e9381e0881d7f81cf681c7081bea81b6681ae381a61819e18196181,
        0x8e381866817ea8176f816f58167c816058158e81518814a481430813bd8134b8,
        0x12da8126a811fb8118d81120810b38104780fdd80f7380f0a80ea180e3a80dd3,
        0x80d6d80d0880ca380c3f80bdc80b7a80b1880ab780a57809f7809998093a808d,
        0xd8088080823807c88076d80712806b88065f80606805ae8055780500804a9804,
        0x54803fe803a98035580302802ae8025c8020a801b88016780116800c68007680,
        0x0277ffd87ff8a7ff3c7feef7fea27fe567fe097fdbe7fd737fd287fcde7fc947,
        0xfc4a7fc017fbb97fb707fb297fae17fa9a7fa537fa0d7f9c77f9817f93c7f8f7,
        0x7f8b37f86f7f82b7f7e87f7a57f7627f7207f6de7f69c7f65b7f61a7f5d97f59,
        0x97f5597f5197f4d97f49a7f45c7f41d7f3df7f3a17f3637f3267f2e97f2ad7f2,
        0x707f2347f1f87f1bd7f1817f1467f10c7f0d17f0977f05d7f0247efea7efb17e,
        0xf787ef407ef077eecf7ee977ee607ee287edf17edba7ed847ed4d7ed177ece17,
        0xecac7ec767ec417ec0c7ebd77eba37eb6f7eb3a7eb077ead37eaa07ea6c7ea39,
        0x7ea077e9d47e9a27e9707e93e7e90c7e8da7e8a97e8787e8477e8167e7e67e7b,
        0x57e7857e7557e7257e6f67e6c67e6977e6687e6397e60b7e5dc7e5ae7e5807e5,
        0x527e5247e4f77e4c97e49c7e46f7e4427e4157e3e97e3bd7e3907e3647e3387e,
        0x30d7e2e17e2b67e28b7e2607e2357e20a7e1df7e1b57e18b7e1617e1377e10d7,
        0xe0e37e0ba7e0907e0677e03e7e0157dfec7dfc47df9b7df737df4b7df237defb,
        0x7ded37deab7de847de5d7de357de0e7dde77ddc17dd9a7dd737dd4d7dd277dd0,
        0x17dcdb7dcb57dc8f7dc697dc447dc1f7dbf97dbd47dbaf7db8a7db667db417db,
        0x1d7daf87dad47dab07da8c7da687da447da217d9fd7d9da7d9b67d9937d9707d,
        0x94d7d92a7d9087d8e57d8c37d8a07d87e7d85c7d83a7d8187d7f67d7d47d7b37,
        0xd7917d7707d74f7d72d7d70c7d6eb7d6ca7d6aa7d6897d6697d6487d6287d607,
        0x7d5e77d5c77d5a77d5877d5687d5487d5297d5097d4ea7d4cb7d4ab7d48c7d46,
        0xd7d44e7d4307d4117d3f27d3d47d3b67d3977d3797d35b7d33d7d31f7d3017d2,
        0xe37d2c67d2a87d28b7d26d7d2507d2337d2167d1f97d1dc7d1bf7d1a27d1857d,
        0x1697d14c7d1307d1137d0f77d0db7d0bf7d0a37d0877d06b7d04f7d0347d0187,
        0xcffd7cfe17cfc67cfaa7cf8f7cf747cf597cf3e7cf237cf087ceee7ced37ceb9,
        0x7ce9e7ce847ce697ce4f7ce357ce1b7ce017cde77cdcd7cdb37cd997cd807cd6,
        0x67cd4d7cd337cd1a7cd017cce77ccce7ccb57cc9c7cc837cc6a7cc527cc397cc,
        0x207cc087cbef7cbd77cbbe7cba67cb8e7cb767cb5e7cb467cb2e7cb167cafe7c,
        0xae67cacf7cab77caa07ca887ca717ca597ca427ca2b7ca147c9fd7c9e67c9cf7,
        0xc9b87c9a17c98a7c9747c95d7c9477c9307c91a7c9037c8ed7c8d77c8c17c8aa,
        0x7c8947c87e7c8697c8537c83d7c8277c8117c7fc7c7e67c7d17c7bb7c7a67c79,
        0x17c77b7c7667c7517c73c7c7277c7127c6fd7c6e87c6d47c6bf7c6aa7c6967c6,
        0x817c66d7c6587c6447c62f7c61b7c6077c5f37c5df7c5cb7c5b77c5a37c58f7c,
        0x57b7c5677c5547c5407c52d7c5197c5067c4f27c4df7c4cb7c4b87c4a57c4927,
        0xc47f7c46c7c4597c4467c4337c4207c40d7c3fb7c3e87c3d57c3c37c3b07c39e,
        0x7c38b7c3797c3677c3557c3427c3307c31e7c30c7c2fa7c2e87c2d67c2c47c2b,
        0x37c2a17c28f7c27e7c26c7c25b7c2497c2387c2267c2157c2047c1f27c1e17c1,
        0xd07c1bf7c1ae7c19d7c18c7c17b7c16a7c15a7c1497c1387c1287c1177c1067c,
        0x0f67c0e57c0d57c0c57c0b47c0a47c0947c0847c0747c0647c0547c0447c0347,
        0xc0247c0147c0047bff47bfe57bfd57bfc57bfb67bfa67bf977bf877bf787bf69,
        0x7bf5a7bf4a7bf3b7bf2c7bf1d7bf0e7beff7bef07bee17bed27bec37beb47bea,
        0x67be977be887be7a7be6b7be5d7be4e7be407be317be237be157be067bdf87bd,
        0xea7bddc7bdce7bdc07bdb27bda47bd967bd887bd7a7bd6c7bd5f7bd517bd437b,
        0xd367bd287bd1b7bd0d7bd007bcf27bce57bcd87bcca7bcbd7bcb07bca37bc967,
        0xbc897bc7c7bc6f7bc627bc557bc487bc3b7bc2e7bc227bc157bc087bbfc7bbef,
        0x7bbe37bbd67bbca7bbbd7bbb17bba57bb987bb8c7bb807bb747bb687bb5c7bb5,
        0x07bb447bb387bb2c7bb207bb147bb087bafd7baf17bae57bada7bace7bac27ba,
        0xb77baac7baa07ba957ba897ba7e7ba737ba687ba5c7ba517ba467ba3b7ba307b,
        0xa257ba1a7ba0f7ba047b9f97b9ef7b9e47b9d97b9cf7b9c47b9b97b9af7b9a47,
        0xb99a7b98f7b9857b97a7b9707b9667b95c7b9517b9477b93d7b9337b9297b91f,
        0x7b9157b90b7b9017b8f77b8ed7b8e47b8da7b8d07b8c77b8bd7b8b37b8aa7b8a,
        0x07b8977b88d7b8847b87b7b8717b8687b85f7b8557b84c7b8437b83a7b8317b8,
        0x287b81f7b8167b80d7b8047b7fb7b7f37b7ea7b7e17b7d87b7d07b7c77b7bf7b,
        0x7b67b7ae7b7a57b79d7b7947b78c7b7847b77b7b7737b76b7b7637b75b7b7537,
        0xb74b7b7437b73b7b7337b72b7b7237b71b7b7137b70c7b7047b6fc7b6f57b6ed,
        0x7b6e57b6de7b6d67b6cf7b6c87b6c07b6b97b6b27b6aa7b6a37b69c7b6957b68,
        0xe7b6877b6807b6797b6727b66b7b6647b65d7b6567b64f7b6497b6427b63b7b6,
        0x357b62e7b6287b6217b61b7b6147b60e7b6077b6017b5fb7b5f57b5ee7b5e87b,
        0x5e27b5dc7b5d67b5d07b5ca7b5c47b5be7b5b87b5b27b5ad7b5a77b5a17b59b7,
        0xb5967b5907b58b7b5857b5807b57a7b5757b56f7b56a7b5657b55f7b55a7b555,
        0x7b5507b54b7b5467b5417b53c7b5377b5327b52d7b5287b5237b51e7b51a7b51,
        0x57b5107b50c7b5077b5027b4fe7b4f97b4f57b4f17b4ec7b4e87b4e47b4df7b4,
        0xdb7b4d77b4d37b4cf7b4cb7b4c77b4c37b4bf7b4bb7b4b77b4b37b4b07b4ac7b,
        0x4a87b4a47b4a17b49d7b49a7b4967b4937b48f7b48c7b4897b4857b4827b47f7,
        0xb47c7b4787b4757b4727b46f7b46c7b4697b4667b4647b4617b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4477b4447b4427b43f7b43d7b43b7b43,
        0x97b4377b4347b4327b4307b42e7b42c7b42b7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 252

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
        checkHeight grid (reachTick 205 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P252
