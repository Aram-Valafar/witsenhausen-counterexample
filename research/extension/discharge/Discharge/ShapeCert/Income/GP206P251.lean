import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bf286bca86b8786b2a86ab586a2b86989868d58680e86737866508655,
        0xf864628635a8624a861358601a85efb85dd985cb485b8e85a68859428581b856,
        0xf6855d2854b08539185273851578503f84f2a84e1884d0984bfc84af3849ee84,
        0x8eb847ec846f0845f7845018440f84320842348414b8406583f8283ea383dc58,
        0x3ceb83c1483b4083a6e8399f838d283808837418367c835ba834fa8343c83381,
        0x832c8832118315c830aa82ff982f4b82e9e82df482d4b82ca482bff82b5c82ab,
        0xb82a1b8297e828e182847827ae8271782681825ed8255a824c982439823ab823,
        0x1e82292822088217f820f78207181fec81f6881ee581e6481de381d6481ce681,
        0xc6981bed81b7381af981a8081a09819928191d818a881834817c281750816df8,
        0x166f816008159281525814b88144d813e2813788130f812a78123f811d881172,
        0x8110d810a98104580fe280f8080f1e80ebd80e5d80dfd80d9e80d4080ce280c8,
        0x580c2980bcd80b7280b1880abe80a6580a0c809b48095c80905808af80859808,
        0x04807af8075b80707806b4806618060f805bd8056c8051b804cb8047b8042c80,
        0x3dd8038f80341802f4802a78025a8020e801c3801788012d800e2800988004f8,
        0x00067ffbd7ff757ff2d7fee67fe9e7fe587fe117fdcb7fd867fd417fcfc7fcb7,
        0x7fc737fc2f7fbec7fba97fb667fb247fae27faa07fa5f7fa1e7f9dd7f99d7f95,
        0xc7f91d7f8dd7f89e7f85f7f8217f7e37f7a57f7677f72a7f6ed7f6b07f6747f6,
        0x387f5fc7f5c07f5857f54a7f50f7f4d57f49b7f4617f4277f3ee7f3b57f37c7f,
        0x3437f30b7f2d37f29b7f2637f22c7f1f57f1be7f1877f1517f11b7f0e57f0af7,
        0xf07a7f0447f00f7efdb7efa67ef727ef3e7ef0a7eed67eea37ee707ee3d7ee0a,
        0x7edd77eda57ed737ed417ed0f7ecde7ecac7ec7b7ec4a7ec197ebe97ebb97eb8,
        0x87eb587eb297eaf97eaca7ea9b7ea6c7ea3d7ea0e7e9e07e9b17e9837e9557e9,
        0x287e8fa7e8cd7e89f7e8727e8457e8197e7ec7e7c07e7947e7687e73c7e7107e,
        0x6e57e6b97e68e7e6637e6387e60d7e5e37e5b87e58e7e5647e53a7e5107e4e77,
        0xe4bd7e4947e46b7e4427e4197e3f07e3c77e39f7e3767e34e7e3267e2fe7e2d7,
        0x7e2af7e2887e2607e2397e2127e1eb7e1c47e19e7e1777e1517e12b7e1047e0d,
        0xe7e0b97e0937e06d7e0487e0227dffd7dfd87dfb37df8e7df6a7df457df217de,
        0xfc7ded87deb47de907de6c7de487de257de017ddde7ddbb7dd977dd747dd517d,
        0xd2f7dd0c7dce97dcc77dca47dc827dc607dc3e7dc1c7dbfa7dbd97dbb77db967,
        0xdb747db537db327db117daf07dacf7daae7da8e7da6d7da4d7da2c7da0c7d9ec,
        0x7d9cc7d9ac7d98c7d96c7d94d7d92d7d90e7d8ee7d8cf7d8b07d8917d8727d85,
        0x37d8357d8167d7f77d7d97d7ba7d79c7d77e7d7607d7427d7247d7067d6e87d6,
        0xcb7d6ad7d6907d6727d6557d6387d61b7d5fe7d5e17d5c47d5a77d58b7d56e7d,
        0x5517d5357d5197d4fd7d4e07d4c47d4a87d48c7d4717d4557d4397d41e7d4027,
        0xd3e77d3cb7d3b07d3957d37a7d35f7d3447d3297d30e7d2f37d2d97d2be7d2a4,
        0x7d2897d26f7d2557d23b7d2217d2077d1ed7d1d37d1b97d19f7d1867d16c7d15,
        0x37d1397d1207d1077d0ee7d0d47d0bb7d0a27d0897d0717d0587d03f7d0277d0,
        0x0e7cff67cfdd7cfc57cfad7cf947cf7c7cf647cf4c7cf347cf1c7cf057ceed7c,
        0xed57cebe7cea67ce8f7ce777ce607ce497ce327ce1a7ce037cdec7cdd67cdbf7,
        0xcda87cd917cd7b7cd647cd4d7cd377cd217cd0a7ccf47ccde7ccc87ccb17cc9b,
        0x7cc857cc707cc5a7cc447cc2e7cc197cc037cbed7cbd87cbc37cbad7cb987cb8,
        0x37cb6d7cb587cb437cb2e7cb197cb047caf07cadb7cac67cab27ca9d7ca887ca,
        0x747ca607ca4b7ca377ca237ca0e7c9fa7c9e67c9d27c9be7c9aa7c9977c9837c,
        0x96f7c95b7c9487c9347c9217c90d7c8fa7c8e67c8d37c8c07c8ad7c89a7c8877,
        0xc8747c8617c84e7c83b7c8287c8157c8037c7f07c7dd7c7cb7c7b87c7a67c793,
        0x7c7817c76f7c75d7c74a7c7387c7267c7147c7027c6f07c6de7c6cd7c6bb7c6a,
        0x97c6977c6867c6747c6637c6517c6407c62e7c61d7c60c7c5fb7c5ea7c5d87c5,
        0xc77c5b67c5a57c5947c5847c5737c5627c5517c5417c5307c51f7c50f7c4fe7c,
        0x4ee7c4dd7c4cd7c4bd7c4ad7c49c7c48c7c47c7c46c7c45c7c44c7c43c7c42c7,
        0xc41c7c40d7c3fd7c3ed7c3de7c3ce7c3be7c3af7c39f7c3907c3817c3717c362,
        0x7c3537c3447c3357c3257c3167c3077c2f87c2ea7c2db7c2cc7c2bd7c2ae7c2a,
        0x07c2917c2827c2747c2657c2577c2487c23a7c22c7c21d7c20f7c2017c1f37c1,
        0xe57c1d77c1c97c1bb7c1ad7c19f7c1917c1837c1757c1677c15a7c14c7c13f7c,
        0x1317c1237c1167c1097c0fb7c0ee7c0e17c0d37c0c67c0b97c0ac7c09f7c0927,
        0xc0857c0787c06b7c05e7c0517c0447c0377c02b7c01e7c0117c0057bff87bfec,
        0x7bfdf7bfd37bfc67bfba7bfae7bfa17bf957bf897bf7d7bf717bf657bf597bf4,
        0xd7bf417bf357bf297bf1d7bf117bf057befa7beee7bee27bed77becb7bec07be,
        0xb47bea97be9d7be927be877be7c7be707be657be5a7be4f7be447be397be2e7b,
        0xe237be187be0d7be027bdf77bded7bde27bdd77bdcd7bdc27bdb77bdad7bda27,
        0xbd987bd8d7bd837bd797bd6e7bd647bd5a7bd507bd467bd3c7bd327bd287bd1e,
        0x7bd147bd0a7bd007bcf67bcec7bce27bcd97bccf7bcc57bcbc7bcb27bca97bc9,
        0xf7bc967bc8c7bc837bc7a7bc707bc677bc5e7bc557bc4b7bc427bc397bc307bc,
        0x277bc1e7bc157bc0c7bc047bbfb7bbf27bbe97bbe17bbd87bbcf7bbc77bbbe7b,
        0xbb67bbad7bba57bb9c7bb947bb8c7bb837bb7b7bb737bb6b7bb637bb5b7bb527,
        0xbb4a7bb427bb3b7bb337bb2b7bb237bb1b7bb137bb0c7bb047bafc7baf57baed,
        0x7bae67bade7bad77bacf7bac87bac07bab97bab27baab7baa37ba9c7ba957ba8,
        0xe7ba877ba807ba797ba727ba6b7ba647ba5d7ba577ba507ba497ba427ba3c7ba,
        0x357ba2f7ba287ba227ba1b7ba157ba0e7ba087ba027b9fb7b9f57b9ef7b9e97b,
        0x9e37b9dd7b9d77b9d17b9cb7b9c57b9bf7b9b97b9b37b9ad7b9a87b9a27b99c7,
        0xb9977b9917b98b7b9867b9807b97b7b9767b9707b96b7b9667b9607b95b7b956,
        0x7b9517b94c7b9477b9417b93c7b9387b9337b92e7b9297b9247b91f7b91b7b91,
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
        0x86bf986bde86ba886b5986af086a70869da8692e86871867a2866c3865d7864d,
        0xf863dd862d1861be860a685f8985e6985d4585c1f85af9859d3858ad85787856,
        0x62855408541f85300851e4850ca84fb384e9f84d8f84c8184b7684a6f8496b84,
        0x86a8476d846728457b8448784397842a9841be840d783ff383f1283e3383d578,
        0x3c7f83ba983ad683a06839388386d837a4836de8361b835598349b833de83324,
        0x8326c831b6831028305182fa182ef482e4882d9f82cf782c5182bad82b0b82a6,
        0xb829cc8292f82894827fa82762826cc82637825a38251182481823f182364822,
        0xd88224d821c38213b820b48202e81fa981f2681ea481e2381da381d2581ca781,
        0xc2b81bb081b3681abd81a44819cd81957818e28186e817fb8178981717816a78,
        0x1638815c98155b814ee8148281417813ad81343812db812738120c811a581140,
        0x810db810778101380fb180f4f80eed80e8d80e2d80dcd80d6f80d1180cb480c5,
        0x780bfb80ba080b4580aeb80a9180a38809e08098880931808da808848082e807,
        0xd98078580731806dd8068a80638805e68059480544804f3804a3804548040580,
        0x3b6803688031a802cd8028180234801e88019d8015280107800bd800748002a7,
        0xffe17ff997ff517ff097fec27fe7b7fe347fdee7fda97fd637fd1e7fcd97fc95,
        0x7fc517fc0e7fbca7fb877fb457fb037fac17fa7f7fa3e7f9fd7f9bd7f97c7f93,
        0xd7f8fd7f8be7f87f7f8407f8027f7c47f7867f7497f70b7f6cf7f6927f6567f6,
        0x1a7f5de7f5a37f5677f52d7f4f27f4b87f47e7f4447f40a7f3d17f3987f35f7f,
        0x3277f2ef7f2b77f27f7f2477f2107f1d97f1a27f16c7f1367f1007f0ca7f0947,
        0xf05f7f02a7eff57efc07ef8c7ef587ef247eef07eebd7ee897ee567ee237edf1,
        0x7edbe7ed8c7ed5a7ed287ecf67ecc57ec947ec637ec327ec017ebd17eba07eb7,
        0x07eb417eb117eae17eab27ea837ea547ea257e9f77e9c87e99a7e96c7e93e7e9,
        0x117e8e37e8b67e8897e85c7e82f7e8027e7d67e7aa7e77e7e7527e7267e6fa7e,
        0x6cf7e6a47e6787e64d7e6237e5f87e5ce7e5a37e5797e54f7e5257e4fb7e4d27,
        0xe4a87e47f7e4567e42d7e4047e3dc7e3b37e38b7e3627e33a7e3127e2eb7e2c3,
        0x7e29b7e2747e24d7e2267e1ff7e1d87e1b17e18a7e1647e13e7e1177e0f17e0c,
        0xb7e0a67e0807e05a7e0357e0107dfeb7dfc67dfa17df7c7df577df337df0e7de,
        0xea7dec67dea27de7e7de5a7de367de137ddef7ddcc7dda97dd867dd637dd407d,
        0xd1d7dcfb7dcd87dcb67dc937dc717dc4f7dc2d7dc0b7dbe97dbc87dba67db857,
        0xdb647db427db217db007dadf7dabf7da9e7da7d7da5d7da3c7da1c7d9fc7d9dc,
        0x7d9bc7d99c7d97c7d95d7d93d7d91e7d8fe7d8df7d8c07d8a17d8827d8637d84,
        0x47d8257d8077d7e87d7ca7d7ab7d78d7d76f7d7517d7337d7157d6f77d6da7d6,
        0xbc7d69e7d6817d6647d6467d6297d60c7d5ef7d5d27d5b67d5997d57c7d5607d,
        0x5437d5277d50b7d4ee7d4d27d4b67d49a7d47e7d4637d4477d42b7d4107d3f47,
        0xd3d97d3be7d3a27d3877d36c7d3517d3367d31c7d3017d2e67d2cc7d2b17d297,
        0x7d27c7d2627d2487d22e7d2147d1fa7d1e07d1c67d1ac7d1937d1797d15f7d14,
        0x67d12d7d1137d0fa7d0e17d0c87d0af7d0967d07d7d0647d04c7d0337d01a7d0,
        0x027cfe97cfd17cfb97cfa07cf887cf707cf587cf407cf287cf117cef97cee17c,
        0xec97ceb27ce9a7ce837ce6c7ce547ce3d7ce267ce0f7cdf87cde17cdca7cdb37,
        0xcd9d7cd867cd6f7cd597cd427cd2c7cd157ccff7cce97ccd37ccbc7cca67cc90,
        0x7cc7a7cc657cc4f7cc397cc237cc0e7cbf87cbe37cbcd7cbb87cba27cb8d7cb7,
        0x87cb637cb4e7cb397cb247cb0f7cafa7cae57cad17cabc7caa77ca937ca7e7ca,
        0x6a7ca557ca417ca2d7ca197ca047c9f07c9dc7c9c87c9b47c9a07c98d7c9797c,
        0x9657c9527c93e7c92a7c9177c9037c8f07c8dd7c8ca7c8b67c8a37c8907c87d7,
        0xc86a7c8577c8447c8317c81f7c80c7c7f97c7e77c7d47c7c17c7af7c79d7c78a,
        0x7c7787c7667c7537c7417c72f7c71d7c70b7c6f97c6e77c6d57c6c47c6b27c6a,
        0x07c68f7c67d7c66b7c65a7c6497c6377c6267c6157c6037c5f27c5e17c5d07c5,
        0xbf7c5ae7c59d7c58c7c57b7c56a7c55a7c5497c5387c5287c5177c5077c4f67c,
        0x4e67c4d57c4c57c4b57c4a47c4947c4847c4747c4647c4547c4447c4347c4247,
        0xc4157c4057c3f57c3e57c3d67c3c67c3b77c3a77c3987c3887c3797c36a7c35a,
        0x7c34b7c33c7c32d7c31e7c30f7c3007c2f17c2e27c2d37c2c47c2b67c2a77c29,
        0x87c28a7c27b7c26d7c25e7c2507c2417c2337c2257c2167c2087c1fa7c1ec7c1,
        0xde7c1d07c1c27c1b47c1a67c1987c18a7c17c7c16e7c1617c1537c1457c1387c,
        0x12a7c11d7c10f7c1027c0f47c0e77c0da7c0cd7c0bf7c0b27c0a57c0987c08b7,
        0xc07e7c0717c0647c0577c04a7c03e7c0317c0247c0187c00b7bffe7bff27bfe5,
        0x7bfd97bfcc7bfc07bfb47bfa77bf9b7bf8f7bf837bf777bf6b7bf5f7bf537bf4,
        0x77bf3b7bf2f7bf237bf177bf0b7bf007bef47bee87bedd7bed17bec67beba7be,
        0xaf7bea37be987be8c7be817be767be6b7be607be547be497be3e7be337be287b,
        0xe1d7be127be087bdfd7bdf27bde77bddd7bdd27bdc77bdbd7bdb27bda87bd9d7,
        0xbd937bd887bd7e7bd747bd697bd5f7bd557bd4b7bd417bd377bd2d7bd237bd19,
        0x7bd0f7bd057bcfb7bcf17bce77bcde7bcd47bcca7bcc17bcb77bcad7bca47bc9,
        0xa7bc917bc887bc7e7bc757bc6c7bc627bc597bc507bc477bc3e7bc357bc2c7bc,
        0x237bc1a7bc117bc087bbff7bbf67bbee7bbe57bbdc7bbd47bbcb7bbc27bbba7b,
        0xbb17bba97bba17bb987bb907bb887bb7f7bb777bb6f7bb677bb5f7bb577bb4e7,
        0xbb467bb3f7bb377bb2f7bb277bb1f7bb177bb0f7bb087bb007baf87baf17bae9,
        0x7bae27bada7bad37bacb7bac47babd7bab57baae7baa77baa07ba997ba927ba8,
        0xb7ba837ba7c7ba767ba6f7ba687ba617ba5a7ba537ba4d7ba467ba3f7ba397ba,
        0x327ba2b7ba257ba1e7ba187ba127ba0b7ba057b9ff7b9f87b9f27b9ec7b9e67b,
        0x9e07b9da7b9d47b9ce7b9c87b9c27b9bc7b9b67b9b07b9aa7b9a57b99f7b9997,
        0xb9947b98e7b9897b9837b97e7b9787b9737b96d7b9687b9637b95e7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9267b9227b91d7b9187b91,
        0x47b90f7b90a7b9067b9017b8fd7b8f87b8f47b8ef7b8eb7b8e77b8e37b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b27b8af7b8ab7b,
        0x8a77b8a47b8a07b89d7b8997b8967b8927b88f7b88b7b8887b8857b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84e7b84b7b8497b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8127b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 251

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
        checkHeight grid (reachTick 206 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P251
