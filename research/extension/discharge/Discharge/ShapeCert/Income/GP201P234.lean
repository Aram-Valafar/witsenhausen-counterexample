import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P234

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000827fe827f8827ee827e0827cf827ba827a082783827638273e82716826e,
        0xb826bc8268a826558261c825e1825a2825618251c824d58248b8243f823f0823,
        0x9f8234c822f68229f82245821ea8218d8212e820ce8206c8200981fa481f3e81,
        0xed781e6f81e0681d9b81d3081cc581c5881beb81b7d81b0e81a9f81a30819c08,
        0x194f818df8186e817fd8178c8171a816a981637815c581554814e281471813ff,
        0x8138e8131d812ac8123b811ca8115a810ea8107a8100a80f9b80f2c80ebd80e4,
        0xf80de180d7480d0680c9a80c2d80bc180b5580aea80a7f80a15809ab80942808,
        0xd98087080808807a080739806d28066c80606805a18053c804d8804748041080,
        0x3ad8034b802e98028780226801c68016580106800a7800487ffea7ff8c7ff2f7,
        0xfed27fe767fe1a7fdbe7fd647fd097fcaf7fc557fbfc7fba47fb4b7faf47fa9c,
        0x7fa457f9ef7f9997f9437f8ee7f89a7f8457f7f27f79e7f74b7f6f87f6a67f65,
        0x57f6037f5b27f5627f5127f4c27f4727f4237f3d57f3877f3397f2ec7f29f7f2,
        0x527f2067f1ba7f16e7f1237f0d87f08e7f0447effa7efb17ef687ef1f7eed77e,
        0xe8f7ee477ee007edb97ed727ed2c7ece67eca07ec5b7ec167ebd17eb8d7eb497,
        0xeb057eac27ea7f7ea3c7e9fa7e9b77e9757e9347e8f37e8b27e8717e8317e7f0,
        0x7e7b17e7717e7327e6f37e6b47e6767e6387e5fa7e5bc7e57f7e5427e5057e4c,
        0x87e48c7e4507e4147e3d97e39e7e3637e3287e2ed7e2b37e2797e23f7e2067e1,
        0xcc7e1937e15b7e1227e0ea7e0b27e07a7e0427e00b7dfd47df9d7df667df2f7d,
        0xef97dec37de8d7de577de227dded7ddb87dd837dd4e7dd1a7dce67dcb27dc7e7,
        0xdc4b7dc177dbe47dbb17db7e7db4c7db1a7dae77dab57da847da527da217d9ef,
        0x7d9be7d98e7d95d7d92c7d8fc7d8cc7d89c7d86c7d83d7d80d7d7de7d7af7d78,
        0x07d7527d7237d6f57d6c77d6997d66b7d63d7d60f7d5e27d5b57d5887d55b7d5,
        0x2e7d5027d4d57d4a97d47d7d4517d4267d3fa7d3cf7d3a37d3787d34d7d3227d,
        0x2f87d2cd7d2a37d2787d24e7d2247d1fb7d1d17d1a87d17e7d1557d12c7d1037,
        0xd0da7d0b17d0897d0617d0387d0107cfe87cfc07cf997cf717cf4a7cf227cefb,
        0x7ced47cead7ce867ce607ce397ce137cdec7cdc67cda07cd7a7cd557cd2f7cd0,
        0x97cce47ccbf7cc9a7cc747cc507cc2b7cc067cbe17cbbd7cb997cb747cb507cb,
        0x2c7cb097cae57cac17ca9e7ca7a7ca577ca347ca117c9ee7c9cb7c9a87c9857c,
        0x9637c9407c91e7c8fc7c8da7c8b87c8967c8747c8527c8317c80f7c7ee7c7cd7,
        0xc7ab7c78a7c7697c7497c7287c7077c6e77c6c67c6a67c6867c6657c6457c625,
        0x7c6057c5e67c5c67c5a67c5877c5677c5487c5297c50a7c4eb7c4cc7c4ad7c48,
        0xe7c4707c4517c4337c4147c3f67c3d87c3ba7c39c7c37e7c3607c3427c3247c3,
        0x077c2e97c2cc7c2af7c2917c2747c2577c23a7c21d7c2007c1e47c1c77c1aa7c,
        0x18e7c1727c1557c1397c11d7c1017c0e57c0c97c0ad7c0917c0767c05a7c03f7,
        0xc0237c0087bfed7bfd17bfb67bf9b7bf807bf657bf4b7bf307bf157befb7bee0,
        0x7bec67beab7be917be777be5d7be437be297be0f7bdf57bddb7bdc27bda87bd8,
        0xe7bd757bd5c7bd427bd297bd107bcf77bcde7bcc57bcac7bc937bc7a7bc617bc,
        0x497bc307bc187bbff7bbe77bbcf7bbb77bb9e7bb867bb6e7bb567bb3f7bb277b,
        0xb0f7baf77bae07bac87bab17ba997ba827ba6b7ba537ba3c7ba257ba0e7b9f77,
        0xb9e07b9c97b9b37b99c7b9857b96f7b9587b9427b92b7b9157b8ff7b8e97b8d2,
        0x7b8bc7b8a67b8907b87a7b8657b84f7b8397b8237b80e7b7f87b7e37b7cd7b7b,
        0x87b7a37b78e7b7787b7637b74e7b7397b7247b70f7b6fa7b6e67b6d17b6bc7b6,
        0xa87b6937b67f7b66a7b6567b6427b62d7b6197b6057b5f17b5dd7b5c97b5b57b,
        0x5a17b58d7b5797b5667b5527b53e7b52b7b5177b5047b4f17b4dd7b4ca7b4b77,
        0xb4a47b4917b47d7b46a7b4577b4457b4327b41f7b40c7b3f97b3e77b3d47b3c2,
        0x7b3af7b39d7b38a7b3787b3667b3547b3417b32f7b31d7b30b7b2f97b2e77b2d,
        0x57b2c47b2b27b2a07b28e7b27d7b26b7b25a7b2487b2377b2267b2147b2037b1,
        0xf27b1e17b1cf7b1be7b1ad7b19c7b18b7b17a7b16a7b1597b1487b1377b1277b,
        0x1167b1067b0f57b0e57b0d47b0c47b0b47b0a37b0937b0837b0737b0637b0537,
        0xb0437b0337b0237b0137b0037aff47afe47afd47afc57afb57afa57af967af87,
        0x7af777af687af597af497af3a7af2b7af1c7af0d7aefe7aeef7aee07aed17aec,
        0x27aeb37aea57ae967ae877ae797ae6a7ae5b7ae4d7ae3e7ae307ae227ae137ae,
        0x057adf77ade97addb7adcc7adbe7adb07ada27ad947ad877ad797ad6b7ad5d7a,
        0xd4f7ad427ad347ad277ad197ad0c7acfe7acf17ace37acd67acc97acbb7acae7,
        0xaca17ac947ac877ac7a7ac6d7ac607ac537ac467ac397ac2c7ac207ac137ac06,
        0x7abfa7abed7abe17abd47abc87abbb7abaf7aba27ab967ab8a7ab7e7ab727ab6,
        0x57ab597ab4d7ab417ab357ab297ab1d7ab127ab067aafa7aaee7aae37aad77aa,
        0xcb7aac07aab47aaa97aa9d7aa927aa877aa7b7aa707aa657aa597aa4e7aa437a,
        0xa387aa2d7aa227aa177aa0c7aa017a9f67a9eb7a9e17a9d67a9cb7a9c17a9b67,
        0xa9ab7a9a17a9967a98c7a9817a9777a96d7a9627a9587a94e7a9447a93a7a92f,
        0x7a9257a91b7a9117a9077a8fd7a8f47a8ea7a8e07a8d67a8cc7a8c37a8b97a8a,
        0xf7a8a67a89c7a8937a8897a8807a8777a86d7a8647a85b7a8517a8487a83f7a8,
        0x367a82d7a8247a81b7a8127a8097a8007a7f77a7ee7a7e67a7dd7a7d47a7cc7a,
        0x7c37a7ba7a7b27a7a97a7a17a7987a7907a7887a77f7a7777a76f7a7677a75e7,
        0xa7567a74e7a7467a73e7a7367a72e7a7267a71e7a7177a70f7a7077a6ff7a6f8,
        0x7a6f07a6e87a6e17a6d97a6d27a6ca7a6c37a6bc7a6b47a6ad7a6a67a69e7a69,
        0x77a6907a6897a6827a67b7a6747a66d7a6667a65f7a6587a6517a64b7a6447a6,
        0x3d7a6377a6307a6297a6237a61c7a6167a60f7a6097a6037a5fc7a5f67a5f07a,
        0x5ea7a5e37a5dd7a5d77a5d17a5cb7a5c57a5bf7a5b97a5b37a5ae7a5a87a5a27,
        0xa59c7a5977a5917a58b7a5867a5807a57b7a5757a5707a56b7a5657a5607a55b,
        0x7a5567a5507a54b7a5467a5417a53c7a5377a5327a52d7a5287a5237a51f7a51,
        0xa7a5157a5107a50c7a5077a5037a4fe7a4fa7a4f57a4f17a4ec7a4e87a4e47a4,
        0xdf7a4db7a4d77a4d37a4cf7a4cb7a4c77a4c37a4bf7a4bb7a4b77a4b37a4af7a,
        0x4ac7a4a87a4a47a4a17a49d7a4997a4967a4927a48f7a48c7a4887a4857a4827,
        0xa47e7a47b7a4787a4757a4727a46f7a46c7a4697a4667a4637a4607a45d7a45b,
        0x7a4587a4557a4537a4507a44d7a44b7a4487a4467a4447a4417a43f7a43d7a43,
        0xa7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4257a4237a4,
        0x217a41f7a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x827ff827fb827f3827e7827d8827c4827ad8279282773827508272a82701826d,
        0x4826a38267082639825fe825c1825818253e824f8824b08246582418823c8823,
        0x7582321822cb8227282218821bb8215d820fe8209d8203a81fd681f7181f0a81,
        0xea381e3a81dd081d6681cfa81c8e81c2181bb381b4581ad681a67819f7819878,
        0x1917818a681835817c481753816e181670815fe8158c8151b814a981438813c6,
        0x81355812e481273812028119281122810b28104280fd380f6380ef580e8680e1,
        0x880daa80d3d80cd080c6380bf780b8b80b2080ab580a4a809e0809768090d808,
        0xa48083c807d48076c807058069f80639805d38056e8050a804a580442803df80,
        0x37c8031a802b880256801f68019580136800d680077800197ffbb7ff5d7ff007,
        0xfea47fe487fdec7fd917fd367fcdc7fc827fc297fbd07fb777fb1f7fac87fa71,
        0x7fa1a7f9c47f96e7f9197f8c47f86f7f81b7f7c87f7747f7227f6cf7f67d7f62,
        0xc7f5db7f58a7f53a7f4ea7f49a7f44b7f3fc7f3ae7f3607f3127f2c57f2787f2,
        0x2c7f1e07f1947f1487f0fd7f0b37f0697f01f7efd57ef8c7ef437eefb7eeb37e,
        0xe6b7ee237eddc7ed957ed4f7ed097ecc37ec7e7ec387ebf47ebaf7eb6b7eb277,
        0xeae37eaa07ea5d7ea1b7e9d87e9967e9557e9137e8d27e8917e8517e8107e7d0,
        0x7e7917e7517e7127e6d37e6957e6577e6197e5db7e59d7e5607e5237e4e77e4a,
        0xa7e46e7e4327e3f77e3bb7e3807e3457e30b7e2d07e2967e25c7e2227e1e97e1,
        0xb07e1777e13e7e1067e0ce7e0967e05e7e0267dfef7dfb87df817df4b7df147d,
        0xede7dea87de727de3d7de077ddd27dd9d7dd697dd347dd007dccc7dc987dc647,
        0xdc317dbfe7dbcb7db987db657db337db007dace7da9c7da6b7da397da087d9d7,
        0x7d9a67d9757d9457d9147d8e47d8b47d8847d8557d8257d7f67d7c77d7987d76,
        0x97d73a7d70c7d6de7d6af7d6827d6547d6267d5f97d5cc7d59e7d5717d5457d5,
        0x187d4ec7d4bf7d4937d4677d43b7d4107d3e47d3b97d38e7d3637d3387d30d7d,
        0x2e27d2b87d28e7d2637d2397d2107d1e67d1bc7d1937d16a7d1407d1177d0ee7,
        0xd0c67d09d7d0757d04c7d0247cffc7cfd47cfac7cf857cf5d7cf367cf0f7cee8,
        0x7cec17ce9a7ce737ce4c7ce267ce007cdd97cdb37cd8d7cd677cd427cd1c7ccf,
        0x77ccd17ccac7cc877cc627cc3d7cc187cbf47cbcf7cbab7cb877cb627cb3e7cb,
        0x1a7caf77cad37caaf7ca8c7ca687ca457ca227c9ff7c9dc7c9b97c9977c9747c,
        0x9527c92f7c90d7c8eb7c8c97c8a77c8857c8637c8427c8207c7ff7c7dd7c7bc7,
        0xc79b7c77a7c7597c7387c7177c6f77c6d67c6b67c6967c6757c6557c6357c615,
        0x7c5f67c5d67c5b67c5977c5777c5587c5397c5197c4fa7c4db7c4bc7c49e7c47,
        0xf7c4607c4427c4237c4057c3e77c3c97c3ab7c38d7c36f7c3517c3337c3167c2,
        0xf87c2db7c2bd7c2a07c2837c2667c2497c22c7c20f7c1f27c1d57c1b97c19c7c,
        0x1807c1637c1477c12b7c10f7c0f37c0d77c0bb7c09f7c0847c0687c04c7c0317,
        0xc0167bffa7bfdf7bfc47bfa97bf8e7bf737bf587bf3d7bf237bf087beed7bed3,
        0x7beb97be9e7be847be6a7be507be367be1c7be027bde87bdce7bdb57bd9b7bd8,
        0x27bd687bd4f7bd367bd1c7bd037bcea7bcd17bcb87bc9f7bc877bc6e7bc557bc,
        0x3d7bc247bc0c7bbf37bbdb7bbc37bbaa7bb927bb7a7bb627bb4a7bb337bb1b7b,
        0xb037baec7bad47babc7baa57ba8e7ba767ba5f7ba487ba317ba1a7ba037b9ec7,
        0xb9d57b9be7b9a77b9917b97a7b9647b94d7b9377b9207b90a7b8f47b8de7b8c7,
        0x7b8b17b89b7b8857b8707b85a7b8447b82e7b8197b8037b7ee7b7d87b7c37b7a,
        0xd7b7987b7837b76e7b7597b7447b72f7b71a7b7057b6f07b6db7b6c77b6b27b6,
        0x9d7b6897b6747b6607b64c7b6377b6237b60f7b5fb7b5e77b5d37b5bf7b5ab7b,
        0x5977b5837b5707b55c7b5487b5357b5217b50e7b4fa7b4e77b4d47b4c07b4ad7,
        0xb49a7b4877b4747b4617b44e7b43b7b4287b4167b4037b3f07b3de7b3cb7b3b8,
        0x7b3a67b3947b3817b36f7b35d7b34b7b3387b3267b3147b3027b2f07b2de7b2c,
        0xd7b2bb7b2a97b2977b2867b2747b2637b2517b2407b22e7b21d7b20c7b1fa7b1,
        0xe97b1d87b1c77b1b67b1a57b1947b1837b1727b1617b1507b1407b12f7b11e7b,
        0x10e7b0fd7b0ed7b0dc7b0cc7b0bc7b0ab7b09b7b08b7b07b7b06b7b05b7b04b7,
        0xb03b7b02b7b01b7b00b7affb7afec7afdc7afcc7afbd7afad7af9e7af8e7af7f,
        0x7af707af607af517af427af337af237af147af057aef67aee77aed87aec97aeb,
        0xb7aeac7ae9d7ae8e7ae807ae717ae637ae547ae467ae377ae297ae1b7ae0c7ad,
        0xfe7adf07ade27add37adc57adb77ada97ad9b7ad8e7ad807ad727ad647ad567a,
        0xd497ad3b7ad2d7ad207ad127ad057acf77acea7acdd7accf7acc27acb57aca87,
        0xac9a7ac8d7ac807ac737ac667ac597ac4c7ac407ac337ac267ac197ac0d7ac00,
        0x7abf37abe77abda7abce7abc17abb57aba97ab9c7ab907ab847ab787ab6b7ab5,
        0xf7ab537ab477ab3b7ab2f7ab237ab187ab0c7ab007aaf47aae87aadd7aad17aa,
        0xc67aaba7aaae7aaa37aa987aa8c7aa817aa767aa6a7aa5f7aa547aa497aa3e7a,
        0xa337aa277aa1c7aa127aa077a9fc7a9f17a9e67a9db7a9d17a9c67a9bb7a9b17,
        0xa9a67a99c7a9917a9877a97c7a9727a9687a95d7a9537a9497a93f7a9357a92a,
        0x7a9207a9167a90c7a9027a8f97a8ef7a8e57a8db7a8d17a8c87a8be7a8b47a8a,
        0xb7a8a17a8987a88e7a8857a87b7a8727a8697a85f7a8567a84d7a8447a83b7a8,
        0x317a8287a81f7a8167a80d7a8057a7fc7a7f37a7ea7a7e17a7d97a7d07a7c77a,
        0x7bf7a7b67a7ae7a7a57a79d7a7947a78c7a7837a77b7a7737a76b7a7637a75a7,
        0xa7527a74a7a7427a73a7a7327a72a7a7227a71b7a7137a70b7a7037a6fc7a6f4,
        0x7a6ec7a6e57a6dd7a6d67a6ce7a6c77a6bf7a6b87a6b17a6a97a6a27a69b7a69,
        0x47a68d7a6857a67e7a6777a6707a6697a6637a65c7a6557a64e7a6477a6417a6,
        0x3a7a6337a62d7a6267a6207a6197a6137a60c7a6067a6007a5f97a5f37a5ed7a,
        0x5e77a5e07a5da7a5d47a5ce7a5c87a5c27a5bc7a5b67a5b17a5ab7a5a57a59f7,
        0xa59a7a5947a58e7a5897a5837a57e7a5787a5737a56d7a5687a5637a55d7a558,
        0x7a5537a54e7a5497a5447a53f7a5397a5357a5307a52b7a5267a5217a51c7a51,
        0x77a5137a50e7a5097a5057a5007a4fc7a4f77a4f37a4ef7a4ea7a4e67a4e27a4,
        0xdd7a4d97a4d57a4d17a4cd7a4c97a4c57a4c17a4bd7a4b97a4b57a4b17a4ad7a,
        0x4aa7a4a67a4a27a49f7a49b7a4987a4947a4917a48d7a48a7a4877a4837a4807,
        0xa47d7a47a7a4767a4737a4707a46d7a46a7a4677a4647a4627a45f7a45c7a459,
        0x7a4577a4547a4517a44f7a44c7a44a7a4477a4457a4427a4407a43e7a43c7a43,
        0x97a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4257a4247a4227a4,
        0x207a41f7a41d7a41b7a41a7a4187a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 234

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
        checkHeight grid (reachTick 201 234) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 234 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 234 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P234
