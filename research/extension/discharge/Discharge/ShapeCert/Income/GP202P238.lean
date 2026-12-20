import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fd837f3837e4837ce837b283790837688373b83708836cf836918364,
        0xd83605835b8835658350f834b483455833f28338c83321832b483243831d0831,
        0x59830e08306582fe782f6782ee582e6282ddd82d5682ccf82c4582bbb82b3082,
        0xaa482a178298a828fc8286e827df82750826c182632825a38251482485823f58,
        0x2367822d88224a821bc8212e820a18201481f8881efc81e7181de781d5c81cd3,
        0x81c4a81bc281b3a81ab381a2d819a8819238189f8181b8179981717816968161,
        0x58159581517814988141b8139e81322812a78122d811b38113a810c28104b80f,
        0xd480f5e80ee980e7580e0180d8e80d1c80caa80c3980bc980b5a80aeb80a7d80,
        0xa10809a380937808cc80862807f88078f80726806be80657805f08058a805258,
        0x04c08045c803f98039680334802d28027180211801b180151800f38009580037,
        0x7ffda7ff7e7ff227fec67fe6b7fe117fdb77fd5e7fd057fcad7fc567fbfe7fba,
        0x87fb517fafc7faa77fa527f9fe7f9aa7f9567f9047f8b17f85f7f80e7f7bd7f7,
        0x6c7f71c7f6cd7f67d7f62e7f5e07f5927f5457f4f77f4ab7f45e7f4127f3c77f,
        0x37c7f3317f2e77f29d7f2537f20a7f1c17f1797f1317f0e97f0a17f05a7f0147,
        0xefce7ef887ef427eefd7eeb87ee737ee2f7edeb7eda87ed657ed227ecdf7ec9d,
        0x7ec5b7ec197ebd87eb977eb567eb167ead67ea967ea567ea177e9d87e99a7e95,
        0xb7e91d7e8e07e8a27e8657e8287e7eb7e7af7e7737e7377e6fc7e6c07e6857e6,
        0x4b7e6107e5d67e59c7e5627e5297e4ef7e4b67e47e7e4457e40d7e3d57e39d7e,
        0x3667e32e7e2f77e2c07e28a7e2537e21d7e1e77e1b27e17c7e1477e1127e0dd7,
        0xe0a87e0747e0407e00c7dfd87dfa47df717df3e7df0b7ded87dea67de737de41,
        0x7de0f7ddde7ddac7dd7b7dd4a7dd197dce87dcb77dc877dc577dc277dbf77dbc,
        0x77db987db697db397db0a7dadc7daad7da7f7da517da227d9f57d9c77d9997d9,
        0x6c7d93f7d9127d8e57d8b87d88c7d85f7d8337d8077d7db7d7af7d7847d7587d,
        0x72d7d7027d6d77d6ac7d6827d6577d62d7d6037d5d97d5af7d5857d55b7d5327,
        0xd5097d4e07d4b77d48e7d4657d43c7d4147d3ec7d3c37d39b7d3737d34c7d324,
        0x7d2fd7d2d57d2ae7d2877d2607d2397d2137d1ec7d1c67d19f7d1797d1537d12,
        0xd7d1077d0e27d0bc7d0977d0717d04c7d0277d0027cfdd7cfb97cf947cf707cf,
        0x4b7cf277cf037cedf7cebb7ce987ce747ce507ce2d7ce0a7cde77cdc47cda17c,
        0xd7e7cd5b7cd387cd167ccf47ccd17ccaf7cc8d7cc6b7cc497cc287cc067cbe47,
        0xcbc37cba27cb807cb5f7cb3e7cb1d7cafd7cadc7cabb7ca9b7ca7a7ca5a7ca3a,
        0x7ca1a7c9fa7c9da7c9ba7c99a7c97b7c95b7c93c7c91c7c8fd7c8de7c8bf7c8a,
        0x07c8817c8627c8447c8257c8077c7e87c7ca7c7ac7c78e7c7707c7527c7347c7,
        0x167c6f87c6db7c6bd7c6a07c6837c6657c6487c62b7c60e7c5f17c5d57c5b87c,
        0x59b7c57f7c5627c5467c52a7c50d7c4f17c4d57c4b97c49d7c4817c4667c44a7,
        0xc42f7c4137c3f87c3dc7c3c17c3a67c38b7c3707c3557c33a7c31f7c3057c2ea,
        0x7c2cf7c2b57c29b7c2807c2667c24c7c2327c2187c1fe7c1e47c1ca7c1b07c19,
        0x77c17d7c1647c14a7c1317c1187c0fe7c0e57c0cc7c0b37c09a7c0817c0697c0,
        0x507c0377c01f7c0067bfee7bfd57bfbd7bfa57bf8d7bf757bf5d7bf457bf2d7b,
        0xf157befd7bee57bece7beb67be9f7be877be707be597be417be2a7be137bdfc7,
        0xbde57bdce7bdb77bda17bd8a7bd737bd5d7bd467bd307bd197bd037bced7bcd7,
        0x7bcc07bcaa7bc947bc7e7bc687bc537bc3d7bc277bc117bbfc7bbe67bbd17bbb,
        0xb7bba67bb917bb7c7bb667bb517bb3c7bb277bb127bafd7bae97bad47babf7ba,
        0xaa7ba967ba817ba6d7ba587ba447ba307ba1b7ba077b9f37b9df7b9cb7b9b77b,
        0x9a37b98f7b97b7b9687b9547b9407b92d7b9197b9067b8f27b8df7b8cc7b8b87,
        0xb8a57b8927b87f7b86c7b8597b8467b8337b8207b80d7b7fb7b7e87b7d57b7c3,
        0x7b7b07b79e7b78c7b7797b7677b7557b7427b7307b71e7b70c7b6fa7b6e87b6d,
        0x67b6c47b6b37b6a17b68f7b67e7b66c7b65a7b6497b6377b6267b6157b6037b5,
        0xf27b5e17b5d07b5bf7b5ae7b59d7b58c7b57b7b56a7b5597b5487b5387b5277b,
        0x5167b5067b4f57b4e57b4d47b4c47b4b47b4a37b4937b4837b4737b4637b4537,
        0xb4437b4337b4237b4137b4037b3f37b3e47b3d47b3c47b3b57b3a57b3967b386,
        0x7b3777b3687b3587b3497b33a7b32b7b31c7b30c7b2fd7b2ee7b2df7b2d17b2c,
        0x27b2b37b2a47b2957b2877b2787b2697b25b7b24c7b23e7b2307b2217b2137b2,
        0x057b1f67b1e87b1da7b1cc7b1be7b1b07b1a27b1947b1867b1787b16a7b15d7b,
        0x14f7b1417b1347b1267b1187b10b7b0fd7b0f07b0e37b0d57b0c87b0bb7b0ae7,
        0xb0a07b0937b0867b0797b06c7b05f7b0527b0457b0397b02c7b01f7b0127b006,
        0x7aff97afec7afe07afd37afc77afba7afae7afa27af957af897af7d7af717af6,
        0x57af597af4d7af407af357af297af1d7af117af057aef97aeee7aee27aed67ae,
        0xcb7aebf7aeb37aea87ae9d7ae917ae867ae7a7ae6f7ae647ae597ae4d7ae427a,
        0xe377ae2c7ae217ae167ae0b7ae007adf67adeb7ade07add57adcb7adc07adb57,
        0xadab7ada07ad967ad8b7ad817ad767ad6c7ad627ad577ad4d7ad437ad397ad2f,
        0x7ad257ad1b7ad117ad077acfd7acf37ace97acdf7acd57accc7acc27acb87aca,
        0xf7aca57ac9c7ac927ac897ac7f7ac767ac6d7ac637ac5a7ac517ac487ac3e7ac,
        0x357ac2c7ac237ac1a7ac117ac087abff7abf77abee7abe57abdc7abd47abcb7a,
        0xbc27abba7abb17aba97aba07ab987ab8f7ab877ab7f7ab767ab6e7ab667ab5e7,
        0xab567ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab167ab0e7ab077aaff7aaf7,
        0x7aaef7aae87aae07aad97aad17aaca7aac27aabb7aab47aaac7aaa57aa9e7aa9,
        0x77aa907aa897aa817aa7a7aa737aa6c7aa667aa5f7aa587aa517aa4a7aa447aa,
        0x3d7aa367aa307aa297aa227aa1c7aa157aa0f7aa097aa027a9fc7a9f67a9ef7a,
        0x9e97a9e37a9dd7a9d77a9d17a9cb7a9c57a9bf7a9b97a9b37a9ad7a9a87a9a27,
        0xa99c7a9967a9917a98b7a9867a9807a97b7a9757a9707a96a7a9657a9607a95a,
        0x7a9557a9507a94b7a9467a9417a93c7a9377a9327a92d7a9287a9237a91e7a91,
        0xa7a9157a9107a90c7a9077a9027a8fe7a8f97a8f57a8f17a8ec7a8e87a8e47a8,
        0xdf7a8db7a8d77a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b37a8af7a,
        0x8ab7a8a87a8a47a8a07a89d7a8997a8967a8927a88f7a88b7a8887a8857a8827,
        0xa87e7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85d7a85b,
        0x7a8587a8557a8527a8507a84d7a84b7a8487a8467a8447a8417a83f7a83d7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8247a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837fe837f8837ec837d9837c0837a18377c8375283721836eb836b08366f8362,
        0x9835de8358e8353a834e18348483424833bf83356832eb8327c8320983194831,
        0x1d830a28302682fa782f2682ea382e1f82d9982d1282c8a82c0082b7582aea82,
        0xa5d829d082943828b582826827988270882679825ea8255b824cc8243d823ae8,
        0x231f822918220282175820e78205a81fce81f4281eb681e2c81da181d1781c8e,
        0x81c0681b7e81af781a70819ea81965818e18185d817da81758816d681655815d,
        0x581556814d781459813dc81360812e58126a811f081176810fe810868100f80f,
        0x9980f2380eaf80e3a80dc780d5480ce380c7180c0180b9180b2280ab480a4680,
        0x9d98096d80902808978082d807c38075a806f28068a80623805bd80558804f38,
        0x048e8042a803c78036580303802a180241801e08018180122800c38006680008,
        0x7ffac7ff4f7fef47fe997fe3e7fde47fd8b7fd327fcd97fc817fc2a7fbd37fb7,
        0xc7fb267fad17fa7c7fa287f9d47f9807f92d7f8da7f8887f8377f7e57f7957f7,
        0x447f6f47f6a57f6567f6077f5b97f56b7f51e7f4d17f4847f4387f3ec7f3a17f,
        0x3567f30c7f2c27f2787f22e7f1e57f19d7f1547f10d7f0c57f07e7f0377eff17,
        0xefab7ef657ef1f7eeda7ee967ee517ee0d7edc97ed867ed437ed007ecbe7ec7c,
        0x7ec3a7ebf87ebb77eb767eb367eaf67eab67ea767ea377e9f87e9b97e97b7e93,
        0xc7e8ff7e8c17e8847e8477e80a7e7cd7e7917e7557e7197e6de7e6a37e6687e6,
        0x2d7e5f37e5b97e57f7e5457e50c7e4d37e49a7e4617e4297e3f17e3b97e3817e,
        0x34a7e3137e2dc7e2a57e26e7e2387e2027e1cc7e1977e1617e12c7e0f77e0c37,
        0xe08e7e05a7e0267dff27dfbe7df8b7df577df247def27debf7de8d7de5a7de28,
        0x7ddf67ddc57dd937dd627dd317dd007dcd07dc9f7dc6f7dc3f7dc0f7dbdf7dbb,
        0x07db807db517db227daf37dac47da967da687da397da0c7d9de7d9b07d9837d9,
        0x557d9287d8fb7d8cf7d8a27d8757d8497d81d7d7f17d7c57d79a7d76e7d7437d,
        0x7187d6ed7d6c27d6977d66c7d6427d6187d5ee7d5c47d59a7d5707d5477d51d7,
        0xd4f47d4cb7d4a27d4797d4517d4287d4007d3d77d3af7d3877d3607d3387d310,
        0x7d2e97d2c27d29a7d2737d24d7d2267d1ff7d1d97d1b27d18c7d1667d1407d11,
        0xa7d0f47d0cf7d0a97d0847d05f7d03a7d0157cff07cfcb7cfa67cf827cf5e7cf,
        0x397cf157cef17cecd7cea97ce867ce627ce3f7ce1b7cdf87cdd57cdb27cd8f7c,
        0xd6c7cd4a7cd277cd057cce27ccc07cc9e7cc7c7cc5a7cc387cc177cbf57cbd47,
        0xcbb27cb917cb707cb4f7cb2e7cb0d7caec7cacc7caab7ca8b7ca6a7ca4a7ca2a,
        0x7ca0a7c9ea7c9ca7c9aa7c98a7c96b7c94b7c92c7c90d7c8ee7c8cf7c8b07c89,
        0x17c8727c8537c8357c8167c7f87c7d97c7bb7c79d7c77f7c7617c7437c7257c7,
        0x077c6ea7c6cc7c6af7c6917c6747c6577c63a7c61d7c6007c5e37c5c67c5aa7c,
        0x58d7c5707c5547c5387c51b7c4ff7c4e37c4c77c4ab7c48f7c4747c4587c43c7,
        0xc4217c4057c3ea7c3cf7c3b47c3987c37d7c3627c3477c32d7c3127c2f77c2dd,
        0x7c2c27c2a87c28d7c2737c2597c23f7c2257c20b7c1f17c1d77c1bd7c1a47c18,
        0xa7c1707c1577c13e7c1247c10b7c0f27c0d97c0c07c0a77c08e7c0757c05c7c0,
        0x447c02b7c0127bffa7bfe27bfc97bfb17bf997bf817bf697bf517bf397bf217b,
        0xf097bef17beda7bec27beab7be937be7c7be647be4d7be367be1f7be087bdf17,
        0xbdda7bdc37bdac7bd957bd7f7bd687bd517bd3b7bd257bd0e7bcf87bce27bccb,
        0x7bcb57bc9f7bc897bc737bc5e7bc487bc327bc1c7bc077bbf17bbdc7bbc67bbb,
        0x17bb9b7bb867bb717bb5c7bb477bb327bb1d7bb087baf37bade7bac97bab57ba,
        0xa07ba8c7ba777ba637ba4e7ba3a7ba267ba117b9fd7b9e97b9d57b9c17b9ad7b,
        0x9997b9857b9727b95e7b94a7b9377b9237b90f7b8fc7b8e97b8d57b8c27b8af7,
        0xb89c7b8887b8757b8627b84f7b83d7b82a7b8177b8047b7f17b7df7b7cc7b7ba,
        0x7b7a77b7957b7827b7707b75e7b74b7b7397b7277b7157b7037b6f17b6df7b6c,
        0xd7b6bb7b6aa7b6987b6867b6757b6637b6527b6407b62f7b61d7b60c7b5fb7b5,
        0xea7b5d87b5c77b5b67b5a57b5947b5837b5727b5627b5517b5407b52f7b51f7b,
        0x50e7b4fe7b4ed7b4dd7b4cc7b4bc7b4ac7b49b7b48b7b47b7b46b7b45b7b44b7,
        0xb43b7b42b7b41b7b40b7b3fb7b3ec7b3dc7b3cc7b3bd7b3ad7b39e7b38e7b37f,
        0x7b36f7b3607b3517b3417b3327b3237b3147b3057b2f67b2e77b2d87b2c97b2b,
        0xa7b2ac7b29d7b28e7b27f7b2717b2627b2547b2457b2377b2287b21a7b20c7b1,
        0xfd7b1ef7b1e17b1d37b1c57b1b77b1a97b19b7b18d7b17f7b1717b1637b1567b,
        0x1487b13a7b12d7b11f7b1127b1047b0f77b0e97b0dc7b0cf7b0c17b0b47b0a77,
        0xb09a7b08d7b0807b0737b0667b0597b04c7b03f7b0327b0257b0197b00c7afff,
        0x7aff37afe67afda7afcd7afc17afb47afa87af9c7af8f7af837af777af6b7af5,
        0xf7af537af467af3a7af2f7af237af177af0b7aeff7aef37aee87aedc7aed07ae,
        0xc57aeb97aeae7aea27ae977ae8b7ae807ae757ae6a7ae5e7ae537ae487ae3d7a,
        0xe327ae277ae1c7ae117ae067adfb7adf07ade57addb7add07adc57adbb7adb07,
        0xada57ad9b7ad907ad867ad7c7ad717ad677ad5d7ad527ad487ad3e7ad347ad2a,
        0x7ad207ad167ad0c7ad027acf87acee7ace47acda7acd17acc77acbd7acb47aca,
        0xa7aca07ac977ac8d7ac847ac7b7ac717ac687ac5f7ac557ac4c7ac437ac3a7ac,
        0x317ac287ac1f7ac167ac0d7ac047abfb7abf27abe97abe17abd87abcf7abc77a,
        0xbbe7abb57abad7aba47ab9c7ab947ab8b7ab837ab7b7ab727ab6a7ab627ab5a7,
        0xab527ab4a7ab427ab3a7ab327ab2a7ab227ab1a7ab127ab0a7ab037aafb7aaf3,
        0x7aaec7aae47aadd7aad57aace7aac67aabf7aab77aab07aaa97aaa27aa9a7aa9,
        0x37aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa547aa4e7aa477aa407aa,
        0x3a7aa337aa2c7aa267aa1f7aa197aa127aa0c7aa057a9ff7a9f97a9f37a9ec7a,
        0x9e67a9e07a9da7a9d47a9ce7a9c87a9c27a9bc7a9b67a9b07a9aa7a9a57a99f7,
        0xa9997a9947a98e7a9887a9837a97d7a9787a9727a96d7a9687a9627a95d7a958,
        0x7a9537a94d7a9487a9437a93e7a9397a9347a92f7a92a7a9267a9217a91c7a91,
        0x77a9137a90e7a9097a9057a9007a8fc7a8f77a8f37a8ee7a8ea7a8e67a8e17a8,
        0xdd7a8d97a8d57a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b57a8b17a8ad7a,
        0x8aa7a8a67a8a27a89f7a89b7a8987a8947a8917a88d7a88a7a8867a8837a8807,
        0xa87d7a87a7a8767a8737a8707a86d7a86a7a8677a8647a8627a85f7a85c7a859,
        0x7a8567a8547a8517a84f7a84c7a84a7a8477a8457a8427a8407a83e7a83b7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 238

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
        checkHeight grid (reachTick 202 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P238
