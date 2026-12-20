import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ffb84feb84fd184fad84f7e84f4784f0584ebb84e6784e0b84da784d3,
        0xb84cc884c4d84bcc84b4584ab984a2784991848f584856847b48470e84664845,
        0xb98450b8445a843a9842f5842408418b840d48401d83f6683ead83df683d3e83,
        0xc8683bce83b1783a60839aa838f5838408378c836d98362883576834c6834178,
        0x3369832bc8321183166830bd8301582f6e82ec882e2482d8182cdf82c3f82b9f,
        0x82b0182a64829c98292e82895827fd82767826d18263d825aa8251882488823f,
        0x88236a822dd82251821c68213d820b48202d81fa681f2181e9d81e1a81d9881d,
        0x1781c9781c1881b9a81b1d81aa181a26819ac81933818ba81843817cd8175781,
        0x6e38166f815fc8158a81519814a981439813ca8135d812f08128381218811ad8,
        0x1143810da810718100a80fa380f3c80ed780e7280e0e80daa80d4780ce580c84,
        0x80c2380bc380b6380b0480aa680a48809eb8098f80933808d78087d80823807c,
        0x98077080718806c08066880611805bb8056580510804bb8046780413803c0803,
        0x6e8031b802ca8027880228801d78018780138800e98009a8004c7ffff7ffb27f,
        0xf657ff197fecd7fe817fe367fdec7fda17fd577fd0e7fcc57fc7c7fc347fbec7,
        0xfba57fb5e7fb177fad17fa8b7fa457fa007f9bb7f9767f9327f8ee7f8ab7f867,
        0x7f8257f7e27f7a07f75e7f71d7f6db7f69b7f65a7f61a7f5da7f59a7f55b7f51,
        0xc7f4dd7f49f7f4617f4237f3e57f3a87f36b7f32f7f2f27f2b67f27a7f23f7f2,
        0x037f1c97f18e7f1537f1197f0df7f0a67f06c7f0337effa7efc17ef897ef517e,
        0xf197eee17eeaa7ee737ee3c7ee057edcf7ed987ed627ed2d7ecf77ecc27ec8d7,
        0xec587ec237ebef7ebbb7eb877eb537eb1f7eaec7eab97ea867ea537ea217e9ef,
        0x7e9bd7e98b7e9597e9287e8f67e8c57e8947e8647e8337e8037e7d37e7a37e77,
        0x37e7437e7147e6e57e6b67e6877e6587e62a7e5fc7e5ce7e5a07e5727e5447e5,
        0x177e4ea7e4bd7e4907e4637e4377e40a7e3de7e3b27e3867e35a7e32f7e3037e,
        0x2d87e2ad7e2827e2577e22d7e2027e1d87e1ae7e1847e15a7e1307e1077e0dd7,
        0xe0b47e08b7e0627e0397e0117dfe87dfc07df977df6f7df477df207def87ded0,
        0x7dea97de827de5b7de347de0d7dde67ddbf7dd997dd737dd4c7dd267dd007dcd,
        0xb7dcb57dc8f7dc6a7dc457dc1f7dbfa7dbd57dbb17db8c7db677db437db1f7da,
        0xfa7dad67dab27da8f7da6b7da477da247da007d9dd7d9ba7d9977d9747d9517d,
        0x92e7d90c7d8e97d8c77d8a57d8837d8617d83f7d81d7d7fb7d7da7d7b87d7977,
        0xd7767d7547d7337d7127d6f27d6d17d6b07d6907d66f7d64f7d62f7d60e7d5ee,
        0x7d5ce7d5af7d58f7d56f7d5507d5307d5117d4f27d4d27d4b37d4947d4767d45,
        0x77d4387d4197d3fb7d3dd7d3be7d3a07d3827d3647d3467d3287d30a7d2ed7d2,
        0xcf7d2b27d2947d2777d25a7d23c7d21f7d2027d1e67d1c97d1ac7d18f7d1737d,
        0x1567d13a7d11e7d1027d0e57d0c97d0ae7d0927d0767d05a7d03f7d0237d0087,
        0xcfec7cfd17cfb67cf9a7cf7f7cf647cf4a7cf2f7cf147cef97cedf7cec47ceaa,
        0x7ce8f7ce757ce5b7ce417ce277ce0d7cdf37cdd97cdbf7cda67cd8c7cd727cd5,
        0x97cd407cd267cd0d7ccf47ccdb7ccc27cca97cc907cc777cc5e7cc467cc2d7cc,
        0x147cbfc7cbe47cbcb7cbb37cb9b7cb837cb6b7cb537cb3b7cb237cb0b7caf47c,
        0xadc7cac47caad7ca957ca7e7ca677ca4f7ca387ca217ca0a7c9f37c9dc7c9c57,
        0xc9af7c9987c9817c96b7c9547c93e7c9277c9117c8fb7c8e47c8ce7c8b87c8a2,
        0x7c88c7c8767c8607c84b7c8357c81f7c80a7c7f47c7df7c7c97c7b47c79f7c78,
        0x97c7747c75f7c74a7c7357c7207c70b7c6f67c6e27c6cd7c6b87c6a47c68f7c6,
        0x7b7c6667c6527c63e7c6297c6157c6017c5ed7c5d97c5c57c5b17c59d7c5897c,
        0x5767c5627c54e7c53b7c5277c5147c5007c4ed7c4da7c4c67c4b37c4a07c48d7,
        0xc47a7c4677c4547c4417c42e7c41c7c4097c3f67c3e47c3d17c3bf7c3ac7c39a,
        0x7c3877c3757c3637c3517c33e7c32c7c31a7c3087c2f67c2e57c2d37c2c17c2a,
        0xf7c29e7c28c7c27a7c2697c2577c2467c2347c2237c2127c2017c1ef7c1de7c1,
        0xcd7c1bc7c1ab7c19a7c1897c1797c1687c1577c1467c1367c1257c1147c1047c,
        0x0f47c0e37c0d37c0c27c0b27c0a27c0927c0827c0727c0627c0527c0427c0327,
        0xc0227c0127c0027bff37bfe37bfd37bfc47bfb47bfa57bf957bf867bf777bf67,
        0x7bf587bf497bf3a7bf2b7bf1c7bf0d7befe7beef7bee07bed17bec27beb37bea,
        0x57be967be877be797be6a7be5c7be4d7be3f7be317be227be147be067bdf87bd,
        0xe97bddb7bdcd7bdbf7bdb17bda37bd957bd887bd7a7bd6c7bd5e7bd517bd437b,
        0xd357bd287bd1a7bd0d7bd007bcf27bce57bcd87bcca7bcbd7bcb07bca37bc967,
        0xbc897bc7c7bc6f7bc627bc557bc487bc3b7bc2f7bc227bc157bc097bbfc7bbf0,
        0x7bbe37bbd77bbca7bbbe7bbb17bba57bb997bb8d7bb817bb747bb687bb5c7bb5,
        0x07bb447bb387bb2c7bb217bb157bb097bafd7baf27bae67bada7bacf7bac37ba,
        0xb87baac7baa17ba967ba8a7ba7f7ba747ba687ba5d7ba527ba477ba3c7ba317b,
        0xa267ba1b7ba107ba057b9fb7b9f07b9e57b9da7b9d07b9c57b9ba7b9b07b9a57,
        0xb99b7b9907b9867b97c7b9717b9677b95d7b9537b9497b93e7b9347b92a7b920,
        0x7b9167b90c7b9027b8f97b8ef7b8e57b8db7b8d27b8c87b8be7b8b57b8ab7b8a,
        0x27b8987b88f7b8857b87c7b8737b8697b8607b8577b84e7b8457b83c7b8337b8,
        0x2a7b8217b8187b80f7b8067b7fd7b7f47b7eb7b7e37b7da7b7d17b7c97b7c07b,
        0x7b87b7af7b7a77b79e7b7967b78e7b7857b77d7b7757b76d7b7657b75c7b7547,
        0xb74c7b7447b73c7b7347b72d7b7257b71d7b7157b70d7b7067b6fe7b6f67b6ef,
        0x7b6e77b6e07b6d87b6d17b6c97b6c27b6bb7b6b37b6ac7b6a57b69e7b6977b68,
        0xf7b6887b6817b67a7b6737b66d7b6667b65f7b6587b6517b64a7b6447b63d7b6,
        0x377b6307b6297b6237b61c7b6167b6107b6097b6037b5fd7b5f67b5f07b5ea7b,
        0x5e47b5de7b5d87b5d27b5cc7b5c67b5c07b5ba7b5b47b5ae7b5a97b5a37b59d7,
        0xb5977b5927b58c7b5877b5817b57c7b5767b5717b56c7b5667b5617b55c7b557,
        0x7b5517b54c7b5477b5427b53d7b5387b5337b52e7b52a7b5257b5207b51b7b51,
        0x67b5127b50d7b5097b5047b5007b4fb7b4f77b4f27b4ee7b4ea7b4e57b4e17b4,
        0xdd7b4d97b4d47b4d07b4cc7b4c87b4c47b4c07b4bc7b4b97b4b57b4b17b4ad7b,
        0x4aa7b4a67b4a27b49f7b49b7b4987b4947b4917b48d7b48a7b4877b4837b4807,
        0xb47d7b47a7b4777b4747b4707b46d7b46a7b4687b4657b4627b45f7b45c7b45a,
        0x7b4577b4547b4527b44f7b44c7b44a7b4487b4457b4437b4407b43e7b43c7b43,
        0xa7b4387b4357b4337b4317b42f7b42d7b42b7b4297b4287b4267b4247b4227b4,
        0x217b41f7b41d7b41c7b41a7b4197b4177b4167b4157b4137b4127b4117b4107b,
        0x40f7b40e7b40c7b40b7b40b7b40a7b4097b4087b4077b4067b4067b4057b4047,
        0xb4047b4037b4037b4027b4027b4017b4017b4017b4017b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffd84ff384fde84fbf84f9684f6384f2684ee084e9184e3984dd984d7184d0,
        0x184c8a84c0c84b8884aff84a70849db84942848a58480484760846b88460e845,
        0x61844b2844018434e8429a841e58412f8407883fc183f0983e5183d9983ce183,
        0xc2983b7283abb83a058394f8389a837e68373283680835ce8351e8346e833c08,
        0x331283266831bb831118306982fc182f1b82e7682dd282d3082c8e82bee82b50,
        0x82ab282a168297b828e182849827b28271c82687825f382561824d082440823b,
        0x182323822978220b82181820f88207081fe981f6481edf81e5b81dd981d5781c,
        0xd781c5781bd981b5b81adf81a63819e98196f818f68187e81808817928171d81,
        0x6a881635815c381551814e081471814028139381326812b98124d811e2811788,
        0x110e810a58103d80fd680f6f80f0980ea480e4080ddc80d7980d1680cb480c53,
        0x80bf380b9380b3480ad580a7780a1a809bd8096180905808aa80850807f68079,
        0xc80744806eb806948063d805e6805908053b804e6804918043d803ea80397803,
        0x44802f2802a180250801ff801af8016080110800c280073800267ffd87ff8b7f,
        0xf3f7fef37fea77fe5c7fe117fdc67fd7c7fd337fce97fca17fc587fc107fbc87,
        0xfb817fb3a7faf47faae7fa687fa227f9dd7f9987f9547f9107f8cc7f8897f846,
        0x7f8037f7c17f77f7f73d7f6fc7f6bb7f67a7f63a7f5fa7f5ba7f57b7f53b7f4f,
        0xd7f4be7f4807f4427f4047f3c77f38a7f34d7f3107f2d47f2987f25c7f2217f1,
        0xe67f1ab7f1717f1367f0fc7f0c27f0897f0507f0167efde7efa57ef6d7ef357e,
        0xefd7eec67ee8e7ee577ee207edea7edb47ed7d7ed487ed127ecdc7eca77ec727,
        0xec3e7ec097ebd57eba17eb6d7eb397eb067ead37eaa07ea6d7ea3a7ea087e9d6,
        0x7e9a47e9727e9407e90f7e8de7e8ad7e87c7e84b7e81b7e7eb7e7bb7e78b7e75,
        0xb7e72c7e6fc7e6cd7e69e7e6707e6417e6137e5e57e5b77e5897e55b7e52e7e5,
        0x007e4d37e4a67e4797e44d7e4207e3f47e3c87e39c7e3707e3457e3197e2ee7e,
        0x2c37e2987e26d7e2427e2177e1ed7e1c37e1997e16f7e1457e11b7e0f27e0c97,
        0xe0a07e0767e04e7e0257dffc7dfd47dfac7df837df5b7df337df0c7dee47debd,
        0x7de957de6e7de477de207ddf97ddd37ddac7dd867dd5f7dd397dd137dced7dcc,
        0x87dca27dc7d7dc577dc327dc0d7dbe87dbc37db9e7db7a7db557db317db0c7da,
        0xe87dac47daa07da7d7da597da357da127d9ef7d9cb7d9a87d9857d9637d9407d,
        0x91d7d8fb7d8d87d8b67d8947d8727d8507d82e7d80c7d7ea7d7c97d7a77d7867,
        0xd7657d7447d7237d7027d6e17d6c07d6a07d67f7d65f7d63f7d61e7d5fe7d5de,
        0x7d5be7d59f7d57f7d55f7d5407d5217d5017d4e27d4c37d4a47d4857d4667d44,
        0x77d4297d40a7d3ec7d3cd7d3af7d3917d3737d3557d3377d3197d2fb7d2de7d2,
        0xc07d2a37d2867d2687d24b7d22e7d2117d1f47d1d77d1ba7d19e7d1817d1657d,
        0x1487d12c7d1107d0f47d0d77d0bb7d0a07d0847d0687d04c7d0317d0157cffa7,
        0xcfde7cfc37cfa87cf8d7cf727cf577cf3c7cf217cf077ceec7ced17ceb77ce9d,
        0x7ce827ce687ce4e7ce347ce1a7ce007cde67cdcc7cdb27cd997cd7f7cd667cd4,
        0xc7cd337cd1a7cd007cce77ccce7ccb57cc9c7cc837cc6b7cc527cc397cc217cc,
        0x087cbf07cbd77cbbf7cba77cb8f7cb777cb5f7cb477cb2f7cb177caff7cae87c,
        0xad07cab97caa17ca8a7ca727ca5b7ca447ca2d7ca167c9ff7c9e87c9d17c9ba7,
        0xc9a37c98d7c9767c95f7c9497c9327c91c7c9067c8ef7c8d97c8c37c8ad7c897,
        0x7c8817c86b7c8567c8407c82a7c8147c7ff7c7e97c7d47c7bf7c7a97c7947c77,
        0xf7c76a7c7547c73f7c72a7c7167c7017c6ec7c6d77c6c37c6ae7c6997c6857c6,
        0x707c65c7c6487c6337c61f7c60b7c5f77c5e37c5cf7c5bb7c5a77c5937c57f7c,
        0x56c7c5587c5447c5317c51d7c50a7c4f77c4e37c4d07c4bd7c4aa7c4977c4837,
        0xc4707c45d7c44b7c4387c4257c4127c4007c3ed7c3da7c3c87c3b57c3a37c391,
        0x7c37e7c36c7c35a7c3487c3357c3237c3117c2ff7c2ed7c2dc7c2ca7c2b87c2a,
        0x67c2957c2837c2727c2607c24f7c23d7c22c7c21a7c2097c1f87c1e77c1d67c1,
        0xc57c1b47c1a37c1927c1817c1707c15f7c14f7c13e7c12d7c11d7c10c7c0fc7c,
        0x0eb7c0db7c0cb7c0ba7c0aa7c09a7c08a7c07a7c06a7c05a7c04a7c03a7c02a7,
        0xc01a7c00a7bffa7bfeb7bfdb7bfcc7bfbc7bfad7bf9d7bf8e7bf7e7bf6f7bf60,
        0x7bf517bf417bf327bf237bf147bf057bef67bee77bed87bec97bebb7beac7be9,
        0xd7be8f7be807be717be637be557be467be387be297be1b7be0d7bdff7bdf07bd,
        0xe27bdd47bdc67bdb87bdaa7bd9c7bd8f7bd817bd737bd657bd587bd4a7bd3c7b,
        0xd2f7bd217bd147bd067bcf97bcec7bcde7bcd17bcc47bcb77bca97bc9c7bc8f7,
        0xbc827bc757bc687bc5b7bc4f7bc427bc357bc287bc1c7bc0f7bc027bbf67bbe9,
        0x7bbdd7bbd07bbc47bbb87bbab7bb9f7bb937bb877bb7a7bb6e7bb627bb567bb4,
        0xa7bb3e7bb327bb277bb1b7bb0f7bb037baf77baec7bae07bad57bac97babe7ba,
        0xb27baa77ba9b7ba907ba857ba797ba6e7ba637ba587ba4d7ba427ba377ba2c7b,
        0xa217ba167ba0b7ba007b9f57b9ea7b9e07b9d57b9ca7b9c07b9b57b9ab7b9a07,
        0xb9967b98b7b9817b9777b96c7b9627b9587b94e7b9437b9397b92f7b9257b91b,
        0x7b9117b9077b8fe7b8f47b8ea7b8e07b8d67b8cd7b8c37b8ba7b8b07b8a67b89,
        0xd7b8937b88a7b8817b8777b86e7b8657b85c7b8527b8497b8407b8377b82e7b8,
        0x257b81c7b8137b80a7b8017b7f97b7f07b7e77b7de7b7d67b7cd7b7c57b7bc7b,
        0x7b37b7ab7b7a37b79a7b7927b78a7b7817b7797b7717b7697b7607b7587b7507,
        0xb7487b7407b7387b7307b7297b7217b7197b7117b7097b7027b6fa7b6f37b6eb,
        0x7b6e37b6dc7b6d47b6cd7b6c67b6be7b6b77b6b07b6a97b6a17b69a7b6937b68,
        0xc7b6857b67e7b6777b6707b6697b6627b65b7b6557b64e7b6477b6407b63a7b6,
        0x337b62d7b6267b6207b6197b6137b60c7b6067b6007b5f97b5f37b5ed7b5e77b,
        0x5e17b5db7b5d57b5cf7b5c97b5c37b5bd7b5b77b5b17b5ab7b5a67b5a07b59a7,
        0xb5957b58f7b58a7b5847b57f7b5797b5747b56e7b5697b5647b55e7b5597b554,
        0x7b54f7b54a7b5457b5407b53b7b5367b5317b52c7b5277b5227b51e7b5197b51,
        0x47b5107b50b7b5067b5027b4fd7b4f97b4f47b4f07b4ec7b4e77b4e37b4df7b4,
        0xdb7b4d77b4d27b4ce7b4ca7b4c67b4c27b4be7b4bb7b4b77b4b37b4af7b4ab7b,
        0x4a87b4a47b4a07b49d7b4997b4967b4927b48f7b48c7b4887b4857b4827b47e7,
        0xb47b7b4787b4757b4727b46f7b46c7b4697b4667b4637b4607b45e7b45b7b458,
        0x7b4567b4537b4507b44e7b44b7b4497b4467b4447b4427b43f7b43d7b43b7b43,
        0x97b4367b4347b4327b4307b42e7b42c7b42a7b4297b4277b4257b4237b4227b4,
        0x207b41e7b41d7b41b7b41a7b4187b4177b4157b4147b4137b4127b4107b40f7b,
        0x40e7b40d7b40c7b40b7b40a7b4097b4087b4077b4077b4067b4057b4057b4047,
        0xb4037b4037b4027b4027b4027b4017b4017b4017b4007b4007b4007b4007b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 205 244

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
        checkHeight grid (reachTick 205 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 205 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 205 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP205P244
