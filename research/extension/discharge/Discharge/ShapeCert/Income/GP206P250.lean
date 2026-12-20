import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867f4867d28679886749866e48666d865e18654486497863db863108623,
        0xb8615a8607085f7d85e8385d8485c8085b7885a6c8595e85850857408562e855,
        0x1e8540e852fe851f1850e484fd884ed084dc984cc484bc384ac2849c5848cb84,
        0x7d3846de845ec844fc8440f843268423f8415a8407883f9a83ebd83de483d0d8,
        0x3c3883b6783a98839cb839018383983773836b0835ef8353183475833bb83303,
        0x8324d83199830e88303882f8a82edf82e3582d8d82ce782c4382ba082aff82a6,
        0x0829c2829278288c827f48275d826c782633825a18250f82480823f182365822,
        0xd98224f821c68213e820b88203381faf81f2c81eaa81e2a81dab81d2d81cb081,
        0xc3481bb981b3f81ac681a4f819d881962818ed81879818078179581724816b48,
        0x1644815d681569814fc8149081425813bb81352812e9812818121a811b48114f,
        0x810ea810868102380fc080f5e80efd80e9d80e3d80dde80d7f80d2180cc480c6,
        0x880c0c80bb080b5680afc80aa280a49809f18099980942808eb8089580840807,
        0xeb8079680742806ef8069c80649805f8805a68055580505804b5804658041680,
        0x3c88037a8032c802df8029280246801fa801af8016480119800cf800868003c7,
        0xfff37ffab7ff637ff1b7fed47fe8d7fe467fe007fdba7fd757fd307fceb7fca7,
        0x7fc637fc1f7fbdc7fb997fb577fb147fad37fa917fa507fa0f7f9ce7f98e7f94,
        0xe7f90f7f8cf7f8907f8527f8137f7d57f7977f75a7f71d7f6e07f6a37f6677f6,
        0x2b7f5ef7f5b47f5797f53e7f5037f4c97f48f7f4557f41b7f3e27f3a97f3707f,
        0x3387f3007f2c87f2907f2587f2217f1ea7f1b37f17d7f1467f1107f0db7f0a57,
        0xf0707f03a7f0067efd17ef9c7ef687ef347ef007eecd7ee9a7ee667ee337ee01,
        0x7edce7ed9c7ed6a7ed387ed067ecd57eca47ec737ec427ec117ebe17ebb07eb8,
        0x07eb507eb217eaf17eac27ea937ea647ea357ea067e9d87e9aa7e97c7e94e7e9,
        0x207e8f37e8c57e8987e86b7e83e7e8127e7e57e7b97e78d7e7617e7357e7097e,
        0x6de7e6b27e6877e65c7e6317e6077e5dc7e5b27e5887e55e7e5347e50a7e4e07,
        0xe4b77e48e7e4647e43b7e4137e3ea7e3c17e3997e3717e3497e3217e2f97e2d1,
        0x7e2a97e2827e25b7e2347e20d7e1e67e1bf7e1987e1727e14b7e1257e0ff7e0d,
        0x97e0b37e08e7e0687e0437e01d7dff87dfd37dfae7df897df657df407df1c7de,
        0xf77ded37deaf7de8b7de677de447de207ddfd7ddd97ddb67dd937dd707dd4d7d,
        0xd2a7dd087dce57dcc37dca07dc7e7dc5c7dc3a7dc187dbf67dbd57dbb37db917,
        0xdb707db4f7db2e7db0d7daec7dacb7daaa7da8a7da697da497da287da087d9e8,
        0x7d9c87d9a87d9887d9697d9497d92a7d90a7d8eb7d8cc7d8ad7d88e7d86f7d85,
        0x07d8317d8127d7f47d7d57d7b77d7997d77b7d75d7d73f7d7217d7037d6e57d6,
        0xc87d6aa7d68d7d66f7d6527d6357d6187d5fb7d5de7d5c17d5a47d5887d56b7d,
        0x54f7d5327d5167d4fa7d4dd7d4c17d4a57d48a7d46e7d4527d4367d41b7d3ff7,
        0xd3e47d3c97d3ad7d3927d3777d35c7d3417d3267d30c7d2f17d2d67d2bc7d2a1,
        0x7d2877d26d7d2527d2387d21e7d2047d1ea7d1d07d1b77d19d7d1837d16a7d15,
        0x07d1377d11e7d1047d0eb7d0d27d0b97d0a07d0877d06e7d0567d03d7d0247d0,
        0x0c7cff37cfdb7cfc37cfaa7cf927cf7a7cf627cf4a7cf327cf1a7cf037ceeb7c,
        0xed37cebc7cea47ce8d7ce757ce5e7ce477ce307ce197ce027cdeb7cdd47cdbd7,
        0xcda67cd8f7cd797cd627cd4c7cd357cd1f7cd087ccf27ccdc7ccc67ccb07cc9a,
        0x7cc847cc6e7cc587cc427cc2c7cc177cc017cbec7cbd67cbc17cbab7cb967cb8,
        0x17cb6c7cb577cb427cb2d7cb187cb037caee7cad97cac57cab07ca9b7ca877ca,
        0x727ca5e7ca4a7ca357ca217ca0d7c9f97c9e57c9d17c9bd7c9a97c9957c9817c,
        0x96e7c95a7c9467c9337c91f7c90c7c8f87c8e57c8d27c8bf7c8ab7c8987c8857,
        0xc8727c85f7c84c7c8397c8277c8147c8017c7ef7c7dc7c7c97c7b77c7a57c792,
        0x7c7807c76e7c75b7c7497c7377c7257c7137c7017c6ef7c6dd7c6cb7c6ba7c6a,
        0x87c6967c6857c6737c6627c6507c63f7c62d7c61c7c60b7c5fa7c5e87c5d77c5,
        0xc67c5b57c5a47c5937c5837c5727c5617c5507c5407c52f7c51e7c50e7c4fd7c,
        0x4ed7c4dc7c4cc7c4bc7c4ac7c49b7c48b7c47b7c46b7c45b7c44b7c43b7c42b7,
        0xc41c7c40c7c3fc7c3ec7c3dd7c3cd7c3be7c3ae7c39f7c38f7c3807c3717c361,
        0x7c3527c3437c3347c3257c3167c3077c2f87c2e97c2da7c2cb7c2bc7c2ae7c29,
        0xf7c2907c2827c2737c2657c2567c2487c2397c22b7c21d7c20e7c2007c1f27c1,
        0xe47c1d67c1c87c1ba7c1ac7c19e7c1907c1827c1757c1677c1597c14c7c13e7c,
        0x1307c1237c1157c1087c0fb7c0ed7c0e07c0d37c0c57c0b87c0ab7c09e7c0917,
        0xc0847c0777c06a7c05d7c0507c0437c0377c02a7c01d7c0117c0047bff87bfeb,
        0x7bfdf7bfd27bfc67bfb97bfad7bfa17bf957bf887bf7c7bf707bf647bf587bf4,
        0xc7bf407bf347bf287bf1c7bf117bf057bef97beee7bee27bed67becb7bebf7be,
        0xb47bea87be9d7be927be867be7b7be707be657be5a7be4e7be437be387be2d7b,
        0xe227be177be0d7be027bdf77bdec7bde17bdd77bdcc7bdc27bdb77bdac7bda27,
        0xbd987bd8d7bd837bd787bd6e7bd647bd5a7bd4f7bd457bd3b7bd317bd277bd1d,
        0x7bd137bd097bcff7bcf67bcec7bce27bcd87bccf7bcc57bcbb7bcb27bca87bc9,
        0xf7bc957bc8c7bc837bc797bc707bc677bc5e7bc547bc4b7bc427bc397bc307bc,
        0x277bc1e7bc157bc0c7bc037bbfb7bbf27bbe97bbe07bbd87bbcf7bbc67bbbe7b,
        0xbb57bbad7bba57bb9c7bb947bb8b7bb837bb7b7bb737bb6b7bb627bb5a7bb527,
        0xbb4a7bb427bb3a7bb327bb2b7bb237bb1b7bb137bb0b7bb047bafc7baf47baed,
        0x7bae57bade7bad67bacf7bac87bac07bab97bab27baaa7baa37ba9c7ba957ba8,
        0xe7ba877ba807ba797ba727ba6b7ba647ba5d7ba567ba507ba497ba427ba3c7ba,
        0x357ba2f7ba287ba227ba1b7ba157ba0e7ba087ba027b9fb7b9f57b9ef7b9e97b,
        0x9e37b9dd7b9d67b9d07b9cb7b9c57b9bf7b9b97b9b37b9ad7b9a77b9a27b99c7,
        0xb9967b9917b98b7b9867b9807b97b7b9757b9707b96b7b9657b9607b95b7b956,
        0x7b9517b94b7b9467b9417b93c7b9377b9337b92e7b9297b9247b91f7b91a7b91,
        0x67b9117b90d7b9087b9037b8ff7b8fa7b8f67b8f27b8ed7b8e97b8e57b8e07b8,
        0xdc7b8d87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b17b8ad7b,
        0x8a97b8a57b8a27b89e7b89b7b8977b8947b8907b88d7b88a7b8867b8837b8807,
        0xb87d7b8797b8767b8737b8707b86d7b86a7b8677b8647b8627b85f7b85c7b859,
        0x7b8577b8547b8517b84f7b84c7b84a7b8477b8457b8437b8407b83e7b83c7b83,
        0xa7b8377b8357b8337b8317b82f7b82d7b82b7b8297b8287b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80e7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867fa867e3867b58677186716866a88662786592864ed8643886375862a5861c,
        0xa860e485ff585eff85e0285d0185bfa85af0859e4858d6857c6856b6855a5854,
        0x948538585276851698505d84f5384e4b84d4584c4284b4184a43849478484e84,
        0x7588466484573844858439a842b1841cb840e88400883f2b83e5083d7783ca28,
        0x3bcf83afe83a30839658389c837d5837118364f83590834d2834178335e832a7,
        0x831f3831408308f82fe182f3482e8982de082d3982c9482bf182b4f82aaf82a1,
        0x182974828d982840827a8827128267d825e982558824c782438823ab8231e822,
        0x948220a82182820fb8207581ff081f6d81eeb81e6a81dea81d6b81cee81c7181,
        0xbf681b7c81b0281a8a81a138199d81927818b381840817cd8175c816eb8167c8,
        0x160d8159f81532814c68145b813f0813868131d812b58124e811e7811818111c,
        0x810b88105480ff180f8f80f2e80ecd80e6d80e0d80dae80d5080cf380c9680c3,
        0xa80bde80b8380b2980acf80a7680a1d809c58096d80916808c08086a80815807,
        0xc08076c80718806c58067380620805cf8057e8052d804dd8048d8043e803ef80,
        0x3a18035380306802b98026c80220801d5801898013f800f4800aa80061800187,
        0xffcf7ff877ff3f7fef77feb07fe6a7fe237fddd7fd987fd527fd0e7fcc97fc85,
        0x7fc417fbfe7fbbb7fb787fb357faf37fab27fa707fa2f7f9ef7f9ae7f96e7f92,
        0xe7f8ef7f8b07f8717f8327f7f47f7b67f7797f73b7f6fe7f6c27f6857f6497f6,
        0x0d7f5d27f5967f55b7f5207f4e67f4ac7f4727f4387f3ff7f3c67f38d7f3547f,
        0x31c7f2e37f2ac7f2747f23d7f2057f1cf7f1987f1617f12b7f0f57f0c07f08a7,
        0xf0557f0207efeb7efb77ef827ef4e7ef1a7eee77eeb37ee807ee4d7ee1a7ede7,
        0x7edb57ed837ed517ed1f7ecee7ecbc7ec8b7ec5a7ec297ebf97ebc87eb987eb6,
        0x87eb387eb097ead97eaaa7ea7b7ea4c7ea1e7e9ef7e9c17e9937e9657e9377e9,
        0x097e8dc7e8af7e8827e8557e8287e7fb7e7cf7e7a37e7777e74b7e71f7e6f47e,
        0x6c87e69d7e6727e6477e61c7e5f27e5c77e59d7e5737e5497e51f7e4f57e4cc7,
        0xe4a27e4797e4507e4277e3fe7e3d67e3ad7e3857e35d7e3357e30d7e2e57e2bd,
        0x7e2967e26e7e2477e2207e1f97e1d27e1ac7e1857e15f7e1387e1127e0ec7e0c,
        0x67e0a17e07b7e0557e0307e00b7dfe67dfc17df9c7df777df527df2e7df0a7de,
        0xe57dec17de9d7de797de567de327de0e7ddeb7ddc87dda47dd817dd5e7dd3c7d,
        0xd197dcf67dcd47dcb17dc8f7dc6d7dc4b7dc297dc077dbe57dbc47dba27db817,
        0xdb607db3e7db1d7dafc7dadb7dabb7da9a7da797da597da397da187d9f87d9d8,
        0x7d9b87d9987d9797d9597d9397d91a7d8fb7d8db7d8bc7d89d7d87e7d85f7d84,
        0x07d8227d8037d7e57d7c67d7a87d78a7d76c7d74e7d7307d7127d6f47d6d67d6,
        0xb97d69b7d67e7d6617d6437d6267d6097d5ec7d5cf7d5b37d5967d5797d55d7d,
        0x5407d5247d5087d4ec7d4cf7d4b37d4977d47c7d4607d4447d4297d40d7d3f27,
        0xd3d67d3bb7d3a07d3857d36a7d34f7d3347d3197d2fe7d2e47d2c97d2af7d294,
        0x7d27a7d25f7d2457d22b7d2117d1f77d1dd7d1c47d1aa7d1907d1777d15d7d14,
        0x47d12a7d1117d0f87d0df7d0c67d0ad7d0947d07b7d0627d0497d0317d0187d0,
        0x007cfe77cfcf7cfb77cf9e7cf867cf6e7cf567cf3e7cf267cf0e7cef77cedf7c,
        0xec77ceb07ce987ce817ce6a7ce527ce3b7ce247ce0d7cdf67cddf7cdc87cdb17,
        0xcd9b7cd847cd6d7cd577cd407cd2a7cd147ccfd7cce77ccd17ccbb7cca57cc8f,
        0x7cc797cc637cc4d7cc377cc227cc0c7cbf67cbe17cbcc7cbb67cba17cb8c7cb7,
        0x67cb617cb4c7cb377cb227cb0d7caf87cae47cacf7caba7caa67ca917ca7d7ca,
        0x687ca547ca407ca2b7ca177ca037c9ef7c9db7c9c77c9b37c99f7c98b7c9777c,
        0x9647c9507c93d7c9297c9167c9027c8ef7c8db7c8c87c8b57c8a27c88f7c87c7,
        0xc8697c8567c8437c8307c81d7c80b7c7f87c7e57c7d37c7c07c7ae7c79b7c789,
        0x7c7777c7647c7527c7407c72e7c71c7c70a7c6f87c6e67c6d47c6c37c6b17c69,
        0xf7c68d7c67c7c66a7c6597c6477c6367c6257c6137c6027c5f17c5e07c5cf7c5,
        0xbe7c5ad7c59c7c58b7c57a7c5697c5597c5487c5377c5277c5167c5067c4f57c,
        0x4e57c4d47c4c47c4b47c4a47c4937c4837c4737c4637c4537c4437c4337c4237,
        0xc4147c4047c3f47c3e57c3d57c3c57c3b67c3a67c3977c3887c3787c3697c35a,
        0x7c34a7c33b7c32c7c31d7c30e7c2ff7c2f07c2e17c2d27c2c47c2b57c2a67c29,
        0x87c2897c27a7c26c7c25d7c24f7c2407c2327c2247c2167c2077c1f97c1eb7c1,
        0xdd7c1cf7c1c17c1b37c1a57c1977c1897c17b7c16e7c1607c1527c1457c1377c,
        0x12a7c11c7c10f7c1017c0f47c0e77c0d97c0cc7c0bf7c0b27c0a57c0977c08a7,
        0xc07d7c0707c0647c0577c04a7c03d7c0307c0247c0177c00a7bffe7bff17bfe5,
        0x7bfd87bfcc7bfc07bfb37bfa77bf9b7bf8e7bf827bf767bf6a7bf5e7bf527bf4,
        0x67bf3a7bf2e7bf227bf177bf0b7beff7bef37bee87bedc7bed17bec57beba7be,
        0xae7bea37be977be8c7be817be757be6a7be5f7be547be497be3e7be337be287b,
        0xe1d7be127be077bdfc7bdf27bde77bddc7bdd17bdc77bdbc7bdb27bda77bd9d7,
        0xbd927bd887bd7e7bd737bd697bd5f7bd557bd4a7bd407bd367bd2c7bd227bd18,
        0x7bd0e7bd047bcfb7bcf17bce77bcdd7bcd47bcca7bcc07bcb77bcad7bca47bc9,
        0xa7bc917bc877bc7e7bc757bc6b7bc627bc597bc507bc477bc3e7bc347bc2b7bc,
        0x227bc1a7bc117bc087bbff7bbf67bbed7bbe57bbdc7bbd37bbcb7bbc27bbba7b,
        0xbb17bba97bba07bb987bb907bb877bb7f7bb777bb6f7bb667bb5e7bb567bb4e7,
        0xbb467bb3e7bb367bb2e7bb277bb1f7bb177bb0f7bb087bb007baf87baf17bae9,
        0x7bae27bada7bad37bacb7bac47babd7bab57baae7baa77baa07ba997ba917ba8,
        0xa7ba837ba7c7ba757ba6e7ba687ba617ba5a7ba537ba4c7ba467ba3f7ba387ba,
        0x327ba2b7ba257ba1e7ba187ba117ba0b7ba057b9fe7b9f87b9f27b9ec7b9e67b,
        0x9e07b9da7b9d37b9cd7b9c87b9c27b9bc7b9b67b9b07b9aa7b9a57b99f7b9997,
        0xb9947b98e7b9897b9837b97e7b9787b9737b96d7b9687b9637b95e7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9267b9227b91d7b9187b91,
        0x37b90f7b90a7b9067b9017b8fd7b8f87b8f47b8ef7b8eb7b8e77b8e37b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8af7b8ab7b,
        0x8a77b8a47b8a07b89c7b8997b8957b8927b88f7b88b7b8887b8857b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84e7b84b7b8497b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8127b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 250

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
        checkHeight grid (reachTick 206 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P250
