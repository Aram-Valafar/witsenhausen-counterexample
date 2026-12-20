import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P237

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000833fd833f5833e8833d5833bd833a08337d833568332a832f8832c28328,
        0x88324983206831be8317383123830d0830798301f82fc182f6182efd82e9682e,
        0x2d82dc282d5482ce382c7182bfd82b8682b0f82a9582a1b8299e82921828a382,
        0x823827a382722826a08261d8259a82517824938240e8238a8230582281821fc8,
        0x2177820f28206d81fe981f6481ee081e5c81dd881d5581cd281c4f81bcd81b4b,
        0x81ac981a48819c881948818c88184a817cb8174d816d081654815d78155c814e,
        0x181467813ed81374812fc812848120d8119781121810ac8103880fc480f5080e,
        0xde80e6c80dfb80d8a80d1a80cab80c3d80bcf80b6180af580a8880a1d809b280,
        0x948808de808768080d807a68073f806d8806728060d805a880544804e18047e8,
        0x041b803ba80359802f88029880238801d98017b8011d800c080063800077ffab,
        0x7ff507fef57fe9b7fe427fde87fd907fd387fce07fc897fc327fbdc7fb877fb3,
        0x17fadd7fa887fa357f9e17f98e7f93c7f8ea7f8987f8477f7f77f7a67f7567f7,
        0x077f6b87f66a7f61b7f5ce7f5807f5347f4e77f49b7f44f7f4047f3b97f36e7f,
        0x3247f2da7f2917f2487f1ff7f1b77f16f7f1277f0e07f0997f0537f00d7efc77,
        0xef817ef3c7eef77eeb37ee6f7ee2b7ede77eda47ed617ed1f7ecdd7ec9b7ec59,
        0x7ec187ebd77eb967eb567eb167ead67ea977ea577ea187e9da7e99c7e95d7e92,
        0x07e8e27e8a57e8687e82b7e7ef7e7b37e7777e73c7e7007e6c57e68a7e6507e6,
        0x157e5db7e5a27e5687e52f7e4f67e4bd7e4847e44c7e4147e3dc7e3a57e36d7e,
        0x3367e2ff7e2c87e2927e25c7e2267e1f07e1ba7e1857e1507e11b7e0e67e0b27,
        0xe07e7e04a7e0167dfe27dfaf7df7c7df497df167dee37deb17de7e7de4c7de1b,
        0x7dde97ddb87dd867dd557dd247dcf47dcc37dc937dc637dc337dc037dbd47dba,
        0x47db757db467db177dae97daba7da8c7da5e7da307da027d9d47d9a77d9797d9,
        0x4c7d91f7d8f27d8c67d8997d86d7d8417d8157d7e97d7bd7d7927d7677d73b7d,
        0x7107d6e57d6bb7d6907d6667d63b7d6117d5e77d5bd7d5947d56a7d5417d5177,
        0xd4ee7d4c57d49c7d4747d44b7d4237d3fb7d3d27d3aa7d3837d35b7d3337d30c,
        0x7d2e47d2bd7d2967d26f7d2487d2227d1fb7d1d57d1af7d1887d1627d13d7d11,
        0x77d0f17d0cc7d0a67d0817d05c7d0377d0127cfed7cfc87cfa47cf7f7cf5b7cf,
        0x377cf137ceef7cecb7cea77ce847ce607ce3d7ce1a7cdf67cdd37cdb07cd8e7c,
        0xd6b7cd487cd267cd037cce17ccbf7cc9d7cc7b7cc597cc377cc167cbf47cbd37,
        0xcbb27cb907cb6f7cb4e7cb2d7cb0d7caec7cacb7caab7ca8a7ca6a7ca4a7ca2a,
        0x7ca0a7c9ea7c9ca7c9aa7c98b7c96b7c94c7c92c7c90d7c8ee7c8cf7c8b07c89,
        0x17c8727c8547c8357c8177c7f87c7da7c7bc7c79e7c7807c7627c7447c7267c7,
        0x087c6eb7c6cd7c6b07c6937c6757c6587c63b7c61e7c6017c5e47c5c87c5ab7c,
        0x58e7c5727c5567c5397c51d7c5017c4e57c4c97c4ad7c4917c4757c45a7c43e7,
        0xc4237c4077c3ec7c3d17c3b67c39a7c37f7c3647c34a7c32f7c3147c2f97c2df,
        0x7c2c47c2aa7c2907c2757c25b7c2417c2277c20d7c1f37c1da7c1c07c1a67c18,
        0xd7c1737c15a7c1407c1277c10e7c0f57c0db7c0c27c0a97c0917c0787c05f7c0,
        0x467c02e7c0157bffd7bfe47bfcc7bfb47bf9c7bf847bf6c7bf547bf3c7bf247b,
        0xf0c7bef47bedd7bec57beae7be967be7f7be687be507be397be227be0b7bdf47,
        0xbddd7bdc67bdaf7bd997bd827bd6b7bd557bd3e7bd287bd127bcfb7bce57bccf,
        0x7bcb97bca37bc8d7bc777bc617bc4b7bc367bc207bc0a7bbf57bbdf7bbca7bbb,
        0x47bb9f7bb8a7bb757bb5f7bb4a7bb357bb207bb0b7baf77bae27bacd7bab87ba,
        0xa47ba8f7ba7b7ba667ba527ba3e7ba297ba157ba017b9ed7b9d97b9c57b9b17b,
        0x99d7b9897b9757b9627b94e7b93a7b9277b9137b9007b8ed7b8d97b8c67b8b37,
        0xb8a07b88c7b8797b8667b8537b8407b82e7b81b7b8087b7f57b7e37b7d07b7be,
        0x7b7ab7b7997b7867b7747b7627b74f7b73d7b72b7b7197b7077b6f57b6e37b6d,
        0x17b6c07b6ae7b69c7b68a7b6797b6677b6567b6447b6337b6217b6107b5ff7b5,
        0xee7b5dc7b5cb7b5ba7b5a97b5987b5877b5767b5667b5557b5447b5337b5237b,
        0x5127b5027b4f17b4e17b4d07b4c07b4b07b49f7b48f7b47f7b46f7b45f7b44f7,
        0xb43f7b42f7b41f7b40f7b3ff7b3f07b3e07b3d07b3c17b3b17b3a27b3927b383,
        0x7b3737b3647b3557b3467b3367b3277b3187b3097b2fa7b2eb7b2dc7b2cd7b2b,
        0xe7b2b07b2a17b2927b2847b2757b2667b2587b2497b23b7b22c7b21e7b2107b2,
        0x027b1f37b1e57b1d77b1c97b1bb7b1ad7b19f7b1917b1837b1757b1687b15a7b,
        0x14c7b13e7b1317b1237b1167b1087b0fb7b0ed7b0e07b0d37b0c57b0b87b0ab7,
        0xb09e7b0917b0847b0777b06a7b05d7b0507b0437b0367b0297b01d7b0107b003,
        0x7aff77afea7afde7afd17afc57afb87afac7afa07af937af877af7b7af6f7af6,
        0x37af567af4a7af3e7af327af277af1b7af0f7af037aef77aeec7aee07aed47ae,
        0xc97aebd7aeb27aea67ae9b7ae8f7ae847ae797ae6d7ae627ae577ae4c7ae417a,
        0xe367ae2a7ae1f7ae157ae0a7adff7adf47ade97adde7add47adc97adbe7adb47,
        0xada97ad9f7ad947ad8a7ad7f7ad757ad6a7ad607ad567ad4c7ad427ad377ad2d,
        0x7ad237ad197ad0f7ad057acfb7acf17ace87acde7acd47acca7acc17acb77aca,
        0xd7aca47ac9a7ac917ac877ac7e7ac757ac6b7ac627ac597ac507ac467ac3d7ac,
        0x347ac2b7ac227ac197ac107ac077abfe7abf67abed7abe47abdb7abd37abca7a,
        0xbc17abb97abb07aba87ab9f7ab977ab8e7ab867ab7e7ab767ab6d7ab657ab5d7,
        0xab557ab4d7ab457ab3d7ab357ab2d7ab257ab1d7ab157ab0d7ab067aafe7aaf6,
        0x7aaef7aae77aae07aad87aad17aac97aac27aaba7aab37aaac7aaa57aa9d7aa9,
        0x67aa8f7aa887aa817aa7a7aa737aa6c7aa657aa5e7aa577aa507aa4a7aa437aa,
        0x3c7aa367aa2f7aa287aa227aa1b7aa157aa0e7aa087aa027a9fb7a9f57a9ef7a,
        0x9e97a9e37a9dc7a9d67a9d07a9ca7a9c47a9be7a9b97a9b37a9ad7a9a77a9a17,
        0xa99c7a9967a9907a98b7a9857a9807a97a7a9757a96f7a96a7a9657a95f7a95a,
        0x7a9557a9507a94b7a9457a9407a93b7a9367a9317a92d7a9287a9237a91e7a91,
        0x97a9157a9107a90b7a9077a9027a8fe7a8f97a8f57a8f07a8ec7a8e87a8e37a8,
        0xdf7a8db7a8d77a8d37a8ce7a8ca7a8c67a8c27a8be7a8bb7a8b77a8b37a8af7a,
        0x8ab7a8a87a8a47a8a07a89d7a8997a8967a8927a88f7a88b7a8887a8857a8817,
        0xa87e7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85d7a85a,
        0x7a8587a8557a8527a8507a84d7a84b7a8487a8467a8437a8417a83f7a83d7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8247a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x833ff833f9833ee833de833c9833ae8338e833698334083311832dd832a58326,
        0x883227831e2831988314b830f9830a48304c82ff082f9182f2f82eca82e6282d,
        0xf782d8b82d1b82caa82c3682bc182b4a82ad282a58829dc8295f828e18286282,
        0x7e382762826e08265e825db82558824d482450823cc82347822c38223e821b98,
        0x2134820af8202b81fa681f2281e9d81e1a81d9681d1381c9081c0e81b8b81b0a,
        0x81a8981a088198881908818898180a8178c8170e8169281615815998151e814a,
        0x48142a813b181338812c081249811d28115c810e68107280ffd80f8a80f1780e,
        0xa580e3380dc280d5280ce380c7480c0580b9880b2b80abe80a53809e78097d80,
        0x913808aa80841807d9807728070b806a58063f805da8057680512804af8044c8,
        0x03ea8038980328802c88026880209801aa8014c800ee80091800357ffd97ff7d,
        0x7ff237fec87fe6e7fe157fdbc7fd647fd0c7fcb47fc5e7fc077fbb17fb5c7fb0,
        0x77fab27fa5e7fa0b7f9b87f9657f9137f8c17f8707f81f7f7ce7f77e7f72f7f6,
        0xe07f6917f6427f5f57f5a77f55a7f50d7f4c17f4757f4297f3de7f3947f3497f,
        0x2ff7f2b67f26c7f2247f1db7f1937f14b7f1047f0bd7f0767f0307efea7efa47,
        0xef5f7ef1a7eed57ee917ee4d7ee097edc67ed837ed407ecfe7ecbc7ec7a7ec38,
        0x7ebf77ebb77eb767eb367eaf67eab67ea777ea387e9f97e9bb7e97c7e93f7e90,
        0x17e8c47e8877e84a7e80d7e7d17e7957e7597e71e7e6e37e6a87e66d7e6337e5,
        0xf87e5bf7e5857e54b7e5127e4d97e4a17e4687e4307e3f87e3c07e3897e3527e,
        0x31b7e2e47e2ad7e2777e2417e20b7e1d57e1a07e16b7e1367e1017e0cc7e0987,
        0xe0647e0307dffc7dfc87df957df627df2f7defc7deca7de987de657de347de02,
        0x7ddd07dd9f7dd6e7dd3d7dd0c7dcdb7dcab7dc7b7dc4b7dc1b7dbeb7dbbc7db8,
        0xd7db5e7db2f7db007dad17daa37da757da477da197d9eb7d9bd7d9907d9637d9,
        0x367d9097d8dc7d8b07d8837d8577d82b7d7ff7d7d37d7a87d77c7d7517d7267d,
        0x6fb7d6d07d6a57d67b7d6507d6267d5fc7d5d27d5a87d57f7d5557d52c7d5037,
        0xd4da7d4b17d4887d45f7d4377d40f7d3e67d3be7d3967d36f7d3477d31f7d2f8,
        0x7d2d17d2aa7d2837d25c7d2357d20f7d1e87d1c27d19c7d1757d14f7d12a7d10,
        0x47d0de7d0b97d0947d06e7d0497d0247cfff7cfdb7cfb67cf927cf6d7cf497cf,
        0x257cf017cedd7ceb97ce967ce727ce4f7ce2b7ce087cde57cdc27cd9f7cd7c7c,
        0xd5a7cd377cd157ccf27ccd07ccae7cc8c7cc6a7cc487cc277cc057cbe47cbc27,
        0xcba17cb807cb5f7cb3e7cb1d7cafc7cadc7cabb7ca9b7ca7a7ca5a7ca3a7ca1a,
        0x7c9fa7c9da7c9ba7c99a7c97b7c95b7c93c7c91d7c8fe7c8df7c8c07c8a17c88,
        0x27c8637c8447c8267c8077c7e97c7cb7c7ad7c78f7c7717c7537c7357c7177c6,
        0xfa7c6dc7c6bf7c6a17c6847c6677c64a7c62d7c6107c5f37c5d67c5b97c59d7c,
        0x5807c5647c5477c52b7c50f7c4f37c4d77c4bb7c49f7c4837c4687c44c7c4307,
        0xc4157c3fa7c3de7c3c37c3a87c38d7c3727c3577c33c7c3217c3077c2ec7c2d2,
        0x7c2b77c29d7c2837c2687c24e7c2347c21a7c2007c1e67c1cd7c1b37c1997c18,
        0x07c1667c14d7c1347c11a7c1017c0e87c0cf7c0b67c09d7c0847c06b7c0537c0,
        0x3a7c0227c0097bff17bfd87bfc07bfa87bf907bf787bf607bf487bf307bf187b,
        0xf007bee97bed17beb97bea27be8b7be737be5c7be457be2e7be167bdff7bde87,
        0xbdd27bdbb7bda47bd8d7bd777bd607bd4a7bd337bd1d7bd067bcf07bcda7bcc4,
        0x7bcae7bc987bc827bc6c7bc567bc407bc2b7bc157bbff7bbea7bbd47bbbf7bba,
        0xa7bb947bb7f7bb6a7bb557bb407bb2b7bb167bb017baec7bad77bac37baae7ba,
        0x9a7ba857ba717ba5c7ba487ba337ba1f7ba0b7b9f77b9e37b9cf7b9bb7b9a77b,
        0x9937b97f7b96c7b9587b9447b9317b91d7b90a7b8f67b8e37b8d07b8bc7b8a97,
        0xb8967b8837b8707b85d7b84a7b8377b8247b8117b7ff7b7ec7b7d97b7c77b7b4,
        0x7b7a27b7907b77d7b76b7b7597b7467b7347b7227b7107b6fe7b6ec7b6da7b6c,
        0x87b6b77b6a57b6937b6827b6707b65e7b64d7b63c7b62a7b6197b6077b5f67b5,
        0xe57b5d47b5c37b5b27b5a17b5907b57f7b56e7b55d7b54c7b53c7b52b7b51a7b,
        0x50a7b4f97b4e97b4d97b4c87b4b87b4a87b4977b4877b4777b4677b4577b4477,
        0xb4377b4277b4177b4077b3f87b3e87b3d87b3c97b3b97b3a97b39a7b38a7b37b,
        0x7b36c7b35c7b34d7b33e7b32f7b3207b3117b3027b2f37b2e47b2d57b2c67b2b,
        0x77b2a87b29a7b28b7b27c7b26e7b25f7b2517b2427b2347b2257b2177b2097b1,
        0xfa7b1ec7b1de7b1d07b1c27b1b47b1a67b1987b18a7b17c7b16e7b1617b1537b,
        0x1457b1387b12a7b11c7b10f7b1017b0f47b0e77b0d97b0cc7b0bf7b0b27b0a47,
        0xb0977b08a7b07d7b0707b0637b0567b0497b03d7b0307b0237b0167b00a7affd,
        0x7aff07afe47afd77afcb7afbe7afb27afa67af997af8d7af817af757af697af5,
        0xc7af507af447af387af2c7af217af157af097aefd7aef17aee67aeda7aece7ae,
        0xc37aeb77aeac7aea07ae957ae8a7ae7e7ae737ae687ae5c7ae517ae467ae3b7a,
        0xe307ae257ae1a7ae0f7ae047adf97adee7ade47add97adce7adc47adb97adae7,
        0xada47ad997ad8f7ad847ad7a7ad707ad657ad5b7ad517ad477ad3c7ad327ad28,
        0x7ad1e7ad147ad0a7ad007acf67aced7ace37acd97accf7acc67acbc7acb27aca,
        0x97ac9f7ac967ac8c7ac837ac797ac707ac677ac5d7ac547ac4b7ac427ac397ac,
        0x307ac277ac1e7ac157ac0c7ac037abfa7abf17abe87abe07abd77abce7abc67a,
        0xbbd7abb47abac7aba37ab9b7ab937ab8a7ab827ab7a7ab717ab697ab617ab597,
        0xab517ab497ab417ab397ab317ab297ab217ab197ab117ab0a7ab027aafa7aaf3,
        0x7aaeb7aae37aadc7aad47aacd7aac57aabe7aab77aaaf7aaa87aaa17aa9a7aa9,
        0x37aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5b7aa547aa4d7aa467aa407aa,
        0x397aa327aa2c7aa257aa1f7aa187aa127aa0b7aa057a9ff7a9f87a9f27a9ec7a,
        0x9e67a9e07a9d97a9d37a9cd7a9c77a9c17a9bb7a9b67a9b07a9aa7a9a47a99e7,
        0xa9997a9937a98e7a9887a9827a97d7a9777a9727a96d7a9677a9627a95d7a958,
        0x7a9527a94d7a9487a9437a93e7a9397a9347a92f7a92a7a9257a9207a91c7a91,
        0x77a9127a90e7a9097a9047a9007a8fb7a8f77a8f27a8ee7a8ea7a8e57a8e17a8,
        0xdd7a8d97a8d57a8d07a8cc7a8c87a8c47a8c07a8bc7a8b97a8b57a8b17a8ad7a,
        0x8a97a8a67a8a27a89e7a89b7a8977a8947a8907a88d7a88a7a8867a8837a8807,
        0xa87d7a8797a8767a8737a8707a86d7a86a7a8677a8647a8617a85f7a85c7a859,
        0x7a8567a8547a8517a84f7a84c7a84a7a8477a8457a8427a8407a83e7a83b7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 237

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
        checkHeight grid (reachTick 202 237) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 237 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 237 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P237
