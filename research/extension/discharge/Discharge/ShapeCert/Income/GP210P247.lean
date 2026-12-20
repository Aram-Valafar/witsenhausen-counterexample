import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bfc85bef85bda85bbd85b9785b6a85b3485af885ab385a6885a15859b,
        0xd8595e858f88588d8581d857a78572d856af8562c855a58551b8548e853fd853,
        0x69852d48523c851a2851058506884fc984f2984e8884de684d4384ca084bfd84,
        0xb5984ab584a118496d848c98482584782846df8463c8459b844f984458843b88,
        0x43198427a841dc8413f840a38400883f6d83ed483e3c83da483d0e83c7883be4,
        0x83b5083abd83a2c8399b8390c8387d837f083763836d88364e835c48353c834b,
        0x48342e833a983324832a18321e8319d8311c8309d8301e82fa182f2482ea882e,
        0x2d82db382d3a82cc282c4b82bd482b5f82aea82a7682a038299182920828af82,
        0x840827d182763826f5826898261d825b282548824de824758240d823a68233f8,
        0x22d9822748220f821ac82148820e6820848202381fc281f6281f0381ea481e46,
        0x81de881d8c81d2f81cd481c7881c1e81bc481b6a81b1281ab981a6281a0a819b,
        0x48195e81908818b38185e8180a817b78176481711816bf8166d8161c815cc815,
        0x7b8152c814dc8148e8143f813f1813a4813578130a812be8127281227811dc81,
        0x19281148810fe810b58106c8102380fdb80f9380f4c80f0580ebf80e7880e338,
        0x0ded80da880d6380d1f80cdb80c9780c5480c1180bce80b8c80b4a80b0880ac7,
        0x80a8680a4580a05809c5809858094580906808c7808898084b8080d807cf8079,
        0x28075580718806dc8069f8066380628805ed805b1805778053c80502804c8804,
        0x8e804558041c803e3803aa803718033980301802ca802928025b80224801ed80,
        0x1b7801818014b80115800df800aa80075800408000b7ffd77ffa37ff6f7ff3b7,
        0xff087fed47fea17fe6e7fe3c7fe097fdd77fda57fd737fd417fd107fcdf7fcae,
        0x7fc7d7fc4c7fc1c7fbeb7fbbb7fb8b7fb5c7fb2c7fafd7face7fa9f7fa707fa4,
        0x27fa137f9e57f9b77f9897f95b7f92e7f9017f8d37f8a67f87a7f84d7f8207f7,
        0xf47f7c87f79c7f7707f7457f7197f6ee7f6c37f6987f66d7f6427f6187f5ed7f,
        0x5c37f5997f56f7f5457f51c7f4f27f4c97f4a07f4777f44e7f4257f3fd7f3d47,
        0xf3ac7f3847f35c7f3347f30c7f2e57f2be7f2967f26f7f2487f2217f1fa7f1d4,
        0x7f1ad7f1877f1617f13b7f1157f0ef7f0c97f0a47f07e7f0597f0347f00f7efe,
        0xa7efc57efa07ef7c7ef577ef337ef0f7eeeb7eec77eea37ee7f7ee5c7ee387ee,
        0x157edf27edcf7edac7ed897ed667ed437ed217ecfe7ecdc7ecba7ec987ec767e,
        0xc547ec327ec107ebef7ebcd7ebac7eb8b7eb6a7eb497eb287eb077eae67eac67,
        0xeaa57ea857ea647ea447ea247ea047e9e47e9c47e9a57e9857e9667e9467e927,
        0x7e9087e8e97e8ca7e8ab7e88c7e86d7e84f7e8307e8127e7f37e7d57e7b77e79,
        0x97e77b7e75d7e73f7e7217e7047e6e67e6c97e6ac7e68e7e6717e6547e6377e6,
        0x1a7e5fd7e5e17e5c47e5a77e58b7e56f7e5527e5367e51a7e4fe7e4e27e4c67e,
        0x4aa7e48f7e4737e4577e43c7e4207e4057e3ea7e3cf7e3b47e3997e37e7e3637,
        0xe3487e32e7e3137e2f87e2de7e2c47e2a97e28f7e2757e25b7e2417e2277e20d,
        0x7e1f37e1da7e1c07e1a77e18d7e1747e15a7e1417e1287e10f7e0f67e0dd7e0c,
        0x47e0ab7e0937e07a7e0617e0497e0307e0187e0007dfe77dfcf7dfb77df9f7df,
        0x877df6f7df577df407df287df107def97dee17deca7deb27de9b7de847de6d7d,
        0xe567de3f7de287de117ddfa7dde37ddcc7ddb67dd9f7dd897dd727dd5c7dd467,
        0xdd2f7dd197dd037dced7dcd77dcc17dcab7dc957dc7f7dc6a7dc547dc3f7dc29,
        0x7dc147dbfe7dbe97dbd37dbbe7dba97db947db7f7db6a7db557db407db2b7db1,
        0x77db027daed7dad97dac47dab07da9b7da877da737da5e7da4a7da367da227da,
        0x0e7d9fa7d9e67d9d27d9bf7d9ab7d9977d9847d9707d95d7d9497d9367d9227d,
        0x90f7d8fc7d8e97d8d57d8c27d8af7d89c7d88a7d8777d8647d8517d83e7d82c7,
        0xd8197d8077d7f47d7e27d7cf7d7bd7d7ab7d7987d7867d7747d7627d7507d73e,
        0x7d72c7d71a7d7087d6f77d6e57d6d37d6c27d6b07d69e7d68d7d67c7d66a7d65,
        0x97d6487d6367d6257d6147d6037d5f27d5e17d5d07d5bf7d5ae7d59e7d58d7d5,
        0x7c7d56b7d55b7d54a7d53a7d5297d5197d5097d4f87d4e87d4d87d4c87d4b77d,
        0x4a77d4977d4877d4777d4687d4587d4487d4387d4287d4197d4097d3fa7d3ea7,
        0xd3db7d3cb7d3bc7d3ac7d39d7d38e7d37f7d36f7d3607d3517d3427d3337d324,
        0x7d3157d3077d2f87d2e97d2da7d2cc7d2bd7d2ae7d2a07d2917d2837d2747d26,
        0x67d2587d2497d23b7d22d7d21f7d2117d2037d1f57d1e77d1d97d1cb7d1bd7d1,
        0xaf7d1a17d1947d1867d1787d16b7d15d7d1507d1427d1357d1277d11a7d10d7d,
        0x0ff7d0f27d0e57d0d87d0cb7d0be7d0b17d0a47d0977d08a7d07d7d0707d0637,
        0xd0577d04a7d03d7d0317d0247d0177d00b7cffe7cff27cfe67cfd97cfcd7cfc1,
        0x7cfb57cfa87cf9c7cf907cf847cf787cf6c7cf607cf547cf497cf3d7cf317cf2,
        0x57cf197cf0e7cf027cef77ceeb7cee07ced47cec97cebd7ceb27cea77ce9b7ce,
        0x907ce857ce7a7ce6f7ce647ce597ce4e7ce437ce387ce2d7ce227ce177ce0d7c,
        0xe027cdf77cdec7cde27cdd77cdcd7cdc27cdb87cdad7cda37cd997cd8e7cd847,
        0xcd7a7cd707cd667cd5b7cd517cd477cd3d7cd337cd297cd1f7cd167cd0c7cd02,
        0x7ccf87ccef7cce57ccdb7ccd27ccc87ccbf7ccb57ccac7cca27cc997cc907cc8,
        0x67cc7d7cc747cc6b7cc627cc587cc4f7cc467cc3d7cc347cc2c7cc237cc1a7cc,
        0x117cc087cbff7cbf77cbee7cbe57cbdd7cbd47cbcc7cbc37cbbb7cbb27cbaa7c,
        0xba27cb9a7cb917cb897cb817cb797cb717cb697cb607cb587cb517cb497cb417,
        0xcb397cb317cb297cb227cb1a7cb127cb0a7cb037cafb7caf47caec7cae57cadd,
        0x7cad67cacf7cac77cac07cab97cab27caab7caa37ca9c7ca957ca8e7ca877ca8,
        0x07ca797ca737ca6c7ca657ca5e7ca577ca517ca4a7ca447ca3d7ca367ca307ca,
        0x297ca237ca1d7ca167ca107ca0a7ca037c9fd7c9f77c9f17c9eb7c9e57c9df7c,
        0x9d97c9d37c9cd7c9c77c9c17c9bb7c9b57c9b07c9aa7c9a47c99f7c9997c9947,
        0xc98e7c9897c9837c97e7c9787c9737c96e7c9687c9637c95e7c9597c9547c94f,
        0x7c94a7c9457c9407c93b7c9367c9317c92c7c9277c9237c91e7c9197c9157c91,
        0x07c90b7c9077c9027c8fe7c8fa7c8f57c8f17c8ed7c8e87c8e47c8e07c8dc7c8,
        0xd87c8d47c8d07c8cc7c8c87c8c47c8c07c8bc7c8b87c8b47c8b17c8ad7c8a97c,
        0x8a67c8a27c89f7c89b7c8987c8947c8917c88d7c88a7c8877c8837c8807c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8627c8607c85d7c85a7c857,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8447c8417c83f7c83d7c83b7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8297c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfe85bf585be585bcb85baa85b8085b4f85b1685ad585a8d85a3e859e98598,
        0xd8592b858c285855857e28576a856ee8566d855e885560854d485445853b3853,
        0x1e85287851ee85153850b68501884f7984ed884e3784d9484cf184c4e84baa84,
        0xb0684a62849be8491a84877847d3847308468d845eb84549844a884408843688,
        0x42c98422b8418d840f18405583fba83f2083e8783df083d5983cc283c2d83b99,
        0x83b0683a74839e383953838c483836837a98371d836928360983580834f88347,
        0x1833eb83366832e28325f831dd8315c830dc8305d82fdf82f6282ee682e6a82d,
        0xf082d7782cfe82c8682c0f82b9982b2482ab082a3d829ca82958828e78287782,
        0x808827998272c826bf82653825e78257d82513824a982441823d9823728230c8,
        0x22a682241821dd8217a82117820b58205381ff281f9281f3281ed381e7581e17,
        0x81dba81d5d81d0181ca681c4b81bf181b9781b3e81ae581a8d81a36819df8198,
        0x981933818dd8188981834817e08178d8173a816e88169681645815f4815a3815,
        0x5381504814b58146681418813cb8137d81331812e4812988124d81202811b781,
        0x16d81123810d9810908104780fff80fb780f7080f2980ee280e9b80e5580e108,
        0x0dca80d8680d4180cfd80cb980c7580c3280bef80bad80b6b80b2980ae780aa6,
        0x80a6580a25809e5809a58096580926808e7808a88086a8082c807ee807b08077,
        0x380736806fa806bd80681806468060a805cf80594805598051f804e5804ab804,
        0x7180438803ff803c68038e803558031d802e5802ae802778023f80209801d280,
        0x19c8016680130800fa800c58008f8005a800267fff17ffbd7ff897ff557ff217,
        0xfeee7febb7fe887fe557fe227fdf07fdbe7fd8c7fd5a7fd297fcf77fcc67fc95,
        0x7fc647fc347fc037fbd37fba37fb747fb447fb157fae57fab67fa877fa597fa2,
        0xa7f9fc7f9ce7f9a07f9727f9457f9177f8ea7f8bd7f8907f8637f8377f80a7f7,
        0xde7f7b27f7867f75a7f72f7f7037f6d87f6ad7f6827f6587f62d7f6027f5d87f,
        0x5ae7f5847f55a7f5317f5077f4de7f4b47f48b7f4637f43a7f4117f3e97f3c07,
        0xf3987f3707f3487f3207f2f97f2d17f2aa7f2837f25c7f2357f20e7f1e77f1c1,
        0x7f19a7f1747f14e7f1287f1027f0dc7f0b77f0917f06c7f0467f0217effc7efd,
        0x77efb37ef8e7ef6a7ef457ef217eefd7eed97eeb57ee917ee6e7ee4a7ee277ee,
        0x037ede07edbd7ed9a7ed777ed557ed327ed107eced7eccb7eca97ec877ec657e,
        0xc437ec217ec007ebde7ebbd7eb9b7eb7a7eb597eb387eb177eaf77ead67eab57,
        0xea957ea757ea547ea347ea147e9f47e9d47e9b57e9957e9757e9567e9377e917,
        0x7e8f87e8d97e8ba7e89b7e87d7e85e7e83f7e8217e8027e7e47e7c67e7a87e78,
        0xa7e76c7e74e7e7307e7137e6f57e6d87e6ba7e69d7e6807e6637e6467e6297e6,
        0x0c7e5ef7e5d27e5b67e5997e57d7e5607e5447e5287e50c7e4f07e4d47e4b87e,
        0x49c7e4817e4657e44a7e42e7e4137e3f87e3dc7e3c17e3a67e38b7e3707e3567,
        0xe33b7e3207e3067e2eb7e2d17e2b67e29c7e2827e2687e24e7e2347e21a7e200,
        0x7e1e77e1cd7e1b37e19a7e1807e1677e14e7e1357e11c7e1027e0e97e0d17e0b,
        0x87e09f7e0867e06e7e0557e03d7e0247e00c7dff47dfdb7dfc37dfab7df937df,
        0x7b7df637df4c7df347df1c7df057deed7ded67debe7dea77de907de787de617d,
        0xe4a7de337de1c7de057ddef7ddd87ddc17ddab7dd947dd7e7dd677dd517dd3a7,
        0xdd247dd0e7dcf87dce27dccc7dcb67dca07dc8a7dc757dc5f7dc497dc347dc1e,
        0x7dc097dbf37dbde7dbc97dbb47db9f7db897db747db5f7db4b7db367db217db0,
        0xc7daf87dae37dace7daba7daa67da917da7d7da697da547da407da2c7da187da,
        0x047d9f07d9dc7d9c87d9b57d9a17d98d7d97a7d9667d9537d93f7d92c7d9197d,
        0x9057d8f27d8df7d8cc7d8b97d8a67d8937d8807d86d7d85a7d8487d8357d8227,
        0xd8107d7fd7d7eb7d7d87d7c67d7b47d7a27d78f7d77d7d76b7d7597d7477d735,
        0x7d7237d7117d6ff7d6ee7d6dc7d6ca7d6b97d6a77d6967d6847d6737d6627d65,
        0x07d63f7d62e7d61d7d60c7d5fa7d5e97d5d97d5c87d5b77d5a67d5957d5847d5,
        0x747d5637d5537d5427d5327d5217d5117d5007d4f07d4e07d4d07d4c07d4af7d,
        0x49f7d48f7d47f7d46f7d4607d4507d4407d4307d4217d4117d4017d3f27d3e27,
        0xd3d37d3c37d3b47d3a57d3957d3867d3777d3687d3597d34a7d33b7d32c7d31d,
        0x7d30e7d2ff7d2f07d2e27d2d37d2c47d2b67d2a77d2997d28a7d27c7d26d7d25,
        0xf7d2517d2427d2347d2267d2187d20a7d1fc7d1ee7d1e07d1d27d1c47d1b67d1,
        0xa87d19a7d18d7d17f7d1717d1647d1567d1497d13b7d12e7d1217d1137d1067d,
        0x0f97d0eb7d0de7d0d17d0c47d0b77d0aa7d09d7d0907d0837d0767d06a7d05d7,
        0xd0507d0437d0377d02a7d01e7d0117d0057cff87cfec7cfe07cfd37cfc77cfbb,
        0x7cfaf7cfa27cf967cf8a7cf7e7cf727cf667cf5a7cf4e7cf437cf377cf2b7cf1,
        0xf7cf147cf087cefc7cef17cee57ceda7cece7cec37ceb87ceac7cea17ce967ce,
        0x8b7ce7f7ce747ce697ce5e7ce537ce487ce3d7ce327ce277ce1d7ce127ce077c,
        0xdfc7cdf27cde77cddd7cdd27cdc77cdbd7cdb37cda87cd9e7cd937cd897cd7f7,
        0xcd757cd6b7cd607cd567cd4c7cd427cd387cd2e7cd247cd1b7cd117cd077ccfd,
        0x7ccf37ccea7cce07ccd77cccd7ccc37ccba7ccb07cca77cc9e7cc947cc8b7cc8,
        0x27cc787cc6f7cc667cc5d7cc547cc4b7cc427cc397cc307cc277cc1e7cc157cc,
        0x0d7cc047cbfb7cbf27cbea7cbe17cbd97cbd07cbc87cbbf7cbb77cbae7cba67c,
        0xb9e7cb957cb8d7cb857cb7d7cb757cb6d7cb657cb5c7cb557cb4d7cb457cb3d7,
        0xcb357cb2d7cb257cb1e7cb167cb0e7cb077caff7caf87caf07cae97cae17cada,
        0x7cad27cacb7cac47cabd7cab57caae7caa77caa07ca997ca927ca8b7ca847ca7,
        0xd7ca767ca6f7ca687ca627ca5b7ca547ca4d7ca477ca407ca3a7ca337ca2d7ca,
        0x267ca207ca197ca137ca0d7ca077ca007c9fa7c9f47c9ee7c9e87c9e27c9dc7c,
        0x9d67c9d07c9ca7c9c47c9be7c9b87c9b37c9ad7c9a77c9a27c99c7c9967c9917,
        0xc98b7c9867c9807c97b7c9767c9707c96b7c9667c9617c95b7c9567c9517c94c,
        0x7c9477c9427c93d7c9387c9337c92f7c92a7c9257c9207c91c7c9177c9127c90,
        0xe7c9097c9057c9007c8fc7c8f77c8f37c8ef7c8ea7c8e67c8e27c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8ba7c8b67c8b27c8af7c8ab7c8a77c,
        0x8a47c8a07c89d7c8997c8967c8927c88f7c88c7c8887c8857c8827c87f7c87c7,
        0xc8787c8757c8727c86f7c86c7c8697c8677c8647c8617c85e7c85b7c8597c856,
        0x7c8547c8517c84e7c84c7c8497c8477c8457c8427c8407c83e7c83c7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81b7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 247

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
        checkHeight grid (reachTick 210 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P247
