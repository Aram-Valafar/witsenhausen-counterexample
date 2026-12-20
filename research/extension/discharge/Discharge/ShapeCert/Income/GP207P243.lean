import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bfd84bf284be184bc984bab84b8684b5a84b2984af184ab384a6f84a2,
        0x6849d7849838492a848cd8486b848048479a8472b846b984644845cb8454f844,
        0xd184450843cc84347842bf84235841aa8411e840908400183f7083edf83e4d83,
        0xdbb83d2883c9483c0083b6c83ad783a43839ae8391a83885837f18375d836ca8,
        0x3636835a4835118347f833ee8335d832cd8323d831ae83120830928300582f79,
        0x82eee82e6382dd982d5082cc882c4082bb982b3382aae82a2a829a682924828a,
        0x282821827a182721826a382625825a88252c824b182436823bd82344822cc822,
        0x55821de82169820f4820808200c81f9a81f2881eb781e4781dd881d6981cfb81,
        0xc8e81c2181bb581b4a81ae081a7681a0d819a58193d818d6818708180a817a58,
        0x1741816dd8167a81617815b681554814f48149481435813d6813788131a812bd,
        0x8126181205811a98114f810f48109b8104280fe980f9180f3980ee280e8c80e3,
        0x680de180d8c80d3780ce380c9080c3d80bea80b9880b4680af580aa580a5480a,
        0x05809b58096680918808ca8087c8082f807e2807968074a806ff806b48066980,
        0x61f805d58058b80542804f9804b18046980421803da803938034d80307802c18,
        0x027c80237801f2801ae8016980126800e28009f8005d8001a7ffd87ff977ff55,
        0x7ff147fed47fe937fe537fe137fdd47fd957fd567fd177fcd97fc9b7fc5d7fc1,
        0xf7fbe27fba57fb697fb2d7faf17fab57fa797fa3e7fa037f9c87f98e7f9547f9,
        0x1a7f8e07f8a77f86e7f8357f7fc7f7c47f78c7f7547f71c7f6e57f6ae7f6777f,
        0x6407f60a7f5d37f59d7f5687f5327f4fd7f4c87f4937f45e7f42a7f3f67f3c27,
        0xf38e7f35a7f3277f2f47f2c17f28e7f25c7f2297f1f77f1c57f1947f1627f131,
        0x7f1007f0cf7f09e7f06e7f03d7f00d7efdd7efad7ef7e7ef4e7ef1f7eef07eec,
        0x17ee937ee647ee367ee087edda7edac7ed7e7ed517ed247ecf77ecca7ec9d7ec,
        0x707ec447ec187ebec7ebc07eb947eb687eb3d7eb117eae67eabb7ea917ea667e,
        0xa3b7ea117e9e77e9bd7e9937e9697e9407e9167e8ed7e8c47e89b7e8727e8497,
        0xe8217e7f87e7d07e7a87e7807e7587e7307e7097e6e17e6ba7e6937e66c7e645,
        0x7e61e7e5f77e5d17e5aa7e5847e55e7e5387e5127e4ec7e4c77e4a17e47c7e45,
        0x77e4327e40d7e3e87e3c37e39f7e37a7e3567e3317e30d7e2e97e2c57e2a27e2,
        0x7e7e25a7e2377e2147e1f17e1cd7e1ab7e1887e1657e1427e1207e0fd7e0db7e,
        0x0b97e0977e0757e0537e0317e0107dfee7dfcd7dfab7df8a7df697df487df277,
        0xdf067dee67dec57dea57de847de647de447de247de047dde47ddc47dda47dd85,
        0x7dd657dd467dd277dd077dce87dcc97dcaa7dc8c7dc6d7dc4e7dc307dc117dbf,
        0x37dbd57dbb77db987db7a7db5d7db3f7db217db037dae67dac87daab7da8e7da,
        0x717da547da377da1a7d9fd7d9e07d9c37d9a77d98a7d96e7d9527d9357d9197d,
        0x8fd7d8e17d8c57d8a97d88e7d8727d8567d83b7d8207d8047d7e97d7ce7d7b37,
        0xd7987d77d7d7627d7477d72c7d7127d6f77d6dd7d6c27d6a87d68e7d6747d659,
        0x7d63f7d6257d60c7d5f27d5d87d5be7d5a57d58b7d5727d5597d53f7d5267d50,
        0xd7d4f47d4db7d4c27d4a97d4907d4787d45f7d4467d42e7d4167d3fd7d3e57d3,
        0xcd7d3b57d39c7d3847d36d7d3557d33d7d3257d30d7d2f67d2de7d2c77d2af7d,
        0x2987d2817d26a7d2527d23b7d2247d20d7d1f67d1e07d1c97d1b27d19c7d1857,
        0xd16f7d1587d1427d12b7d1157d0ff7d0e97d0d37d0bd7d0a77d0917d07b7d065,
        0x7d0507d03a7d0247d00f7cff97cfe47cfcf7cfb97cfa47cf8f7cf7a7cf657cf5,
        0x07cf3b7cf267cf117cefd7cee87ced37cebf7ceaa7ce967ce817ce6d7ce597ce,
        0x457ce307ce1c7ce087cdf47cde07cdcc7cdb97cda57cd917cd7d7cd6a7cd567c,
        0xd437cd2f7cd1c7cd097ccf57cce27cccf7ccbc7cca97cc967cc837cc707cc5d7,
        0xcc4a7cc377cc257cc127cbff7cbed7cbda7cbc87cbb67cba37cb917cb7f7cb6c,
        0x7cb5a7cb487cb367cb247cb127cb007caef7cadd7cacb7cab97caa87ca967ca8,
        0x57ca737ca627ca507ca3f7ca2e7ca1d7ca0b7c9fa7c9e97c9d87c9c77c9b67c9,
        0xa57c9957c9847c9737c9627c9527c9417c9317c9207c9107c8ff7c8ef7c8df7c,
        0x8ce7c8be7c8ae7c89e7c88e7c87e7c86e7c85e7c84e7c83e7c82e7c81e7c80f7,
        0xc7ff7c7ef7c7e07c7d07c7c17c7b17c7a27c7937c7837c7747c7657c7567c747,
        0x7c7387c7297c71a7c70b7c6fc7c6ed7c6de7c6cf7c6c17c6b27c6a37c6957c68,
        0x67c6787c6697c65b7c64c7c63e7c6307c6227c6137c6057c5f77c5e97c5db7c5,
        0xcd7c5bf7c5b17c5a37c5967c5887c57a7c56c7c55f7c5517c5447c5367c5297c,
        0x51b7c50e7c5017c4f37c4e67c4d97c4cc7c4be7c4b17c4a47c4977c48a7c47d7,
        0xc4707c4647c4577c44a7c43d7c4317c4247c4177c40b7c3fe7c3f27c3e57c3d9,
        0x7c3cd7c3c07c3b47c3a87c39c7c38f7c3837c3777c36b7c35f7c3537c3477c33,
        0xc7c3307c3247c3187c30c7c3017c2f57c2ea7c2de7c2d27c2c77c2bc7c2b07c2,
        0xa57c2997c28e7c2837c2787c26d7c2617c2567c24b7c2407c2357c22a7c21f7c,
        0x2157c20a7c1ff7c1f47c1ea7c1df7c1d47c1ca7c1bf7c1b57c1aa7c1a07c1957,
        0xc18b7c1817c1767c16c7c1627c1587c14e7c1447c13a7c1307c1267c11c7c112,
        0x7c1087c0fe7c0f47c0eb7c0e17c0d77c0ce7c0c47c0ba7c0b17c0a77c09e7c09,
        0x57c08b7c0827c0797c06f7c0667c05d7c0547c04b7c0427c0397c0307c0277c0,
        0x1e7c0157c00c7c0037bffb7bff27bfe97bfe07bfd87bfcf7bfc77bfbe7bfb67b,
        0xfad7bfa57bf9d7bf947bf8c7bf847bf7b7bf737bf6b7bf637bf5b7bf537bf4b7,
        0xbf437bf3b7bf337bf2b7bf247bf1c7bf147bf0c7bf057befd7bef67beee7bee7,
        0x7bedf7bed87bed07bec97bec27beba7beb37beac7bea57be9d7be967be8f7be8,
        0x87be817be7a7be737be6d7be667be5f7be587be517be4b7be447be3d7be377be,
        0x307be2a7be237be1d7be167be107be0a7be037bdfd7bdf77bdf17bdeb7bde57b,
        0xddf7bdd87bdd37bdcd7bdc77bdc17bdbb7bdb57bdaf7bdaa7bda47bd9e7bd997,
        0xbd937bd8d7bd887bd827bd7d7bd787bd727bd6d7bd687bd627bd5d7bd587bd53,
        0x7bd4e7bd497bd447bd3f7bd3a7bd357bd307bd2b7bd267bd227bd1d7bd187bd1,
        0x37bd0f7bd0a7bd067bd017bcfd7bcf87bcf47bcf07bceb7bce77bce37bcdf7bc,
        0xda7bcd67bcd27bcce7bcca7bcc67bcc27bcbe7bcba7bcb77bcb37bcaf7bcab7b,
        0xca87bca47bca07bc9d7bc997bc967bc927bc8f7bc8c7bc887bc857bc827bc7f7,
        0xbc7c7bc787bc757bc727bc6f7bc6c7bc697bc667bc647bc617bc5e7bc5b7bc59,
        0x7bc567bc537bc517bc4e7bc4c7bc497bc477bc447bc427bc407bc3d7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfe84bf784bea84bd584bba84b9884b7084b4184b0d84ad284a9184a4a849f,
        0xf849ad84957848fb8489c84837847cf84762846f28467e846078458d84510844,
        0x908440e84389843038427a841f084164840d68404883fb883f2783e9683e0483,
        0xd7183cdd83c4983bb583b2183a8d839f883964838cf8383b837a783713836808,
        0x35ed8355a834c883436833a58331583285831f583167830d98304c82fbf82f33,
        0x82ea882e1e82d9482d0b82c8382bfc82b7682af082a6c829e882965828e28286,
        0x1827e082761826e282664825e68256a824ee82473823f9823808230882290822,
        0x19821a38212e820ba8204681fd381f6181ef081e7f81e0f81da081d3281cc481,
        0xc5781beb81b7f81b1581aab81a41819d98197181909818a38183d817d7817738,
        0x170f816ab81648815e68158581524814c48146481405813a781349812eb8128f,
        0x81232811d78117c81121810c78106e8101580fbd80f6580f0e80eb780e6180e0,
        0xb80db680d6180d0d80cb980c6680c1380bc180b6f80b1e80acd80a7c80a2c809,
        0xdd8098e8093f808f1808a38085680809807bc8077080724806d98068e8064480,
        0x5fa805b0805678051e804d58048d80445803fe803b7803708032a802e48029e8,
        0x025980214801d08018b8014880104800c18007e8003c7fff97ffb87ff767ff35,
        0x7fef47feb37fe737fe337fdf37fdb47fd757fd367fcf87fcba7fc7c7fc3e7fc0,
        0x17fbc47fb877fb4b7fb0e7fad37fa977fa5c7fa217f9e67f9ab7f9717f9377f8,
        0xfd7f8c47f88a7f8517f8197f7e07f7a87f7707f7387f7017f6c97f6927f65b7f,
        0x6257f5ee7f5b87f5827f54d7f5177f4e27f4ad7f4797f4447f4107f3dc7f3a87,
        0xf3747f3417f30d7f2da7f2a77f2757f2427f2107f1de7f1ac7f17b7f1497f118,
        0x7f0e77f0b67f0867f0557f0257eff57efc57ef967ef667ef377ef087eed97eea,
        0xa7ee7b7ee4d7ee1f7edf17edc37ed957ed687ed3a7ed0d7ece07ecb37ec877ec,
        0x5a7ec2e7ec027ebd67ebaa7eb7e7eb527eb277eafc7ead17eaa67ea7b7ea517e,
        0xa267e9fc7e9d27e9a87e97e7e9547e92b7e9017e8d87e8af7e8867e85d7e8357,
        0xe80c7e7e47e7bc7e7947e76c7e7447e71c7e6f57e6cd7e6a67e67f7e6587e631,
        0x7e60b7e5e47e5be7e5977e5717e54b7e5257e4ff7e4da7e4b47e48f7e4697e44,
        0x47e41f7e3fa7e3d57e3b17e38c7e3687e3447e31f7e2fb7e2d77e2b47e2907e2,
        0x6c7e2497e2257e2027e1df7e1bc7e1997e1767e1547e1317e10f7e0ec7e0ca7e,
        0x0a87e0867e0647e0427e0217dfff7dfdd7dfbc7df9b7df7a7df597df387df177,
        0xdef67ded57deb57de947de747de547de347de147ddf47ddd47ddb47dd957dd75,
        0x7dd567dd367dd177dcf87dcd97dcba7dc9b7dc7c7dc5e7dc3f7dc217dc027dbe,
        0x47dbc67dba77db897db6c7db4e7db307db127daf57dad77daba7da9c7da7f7da,
        0x627da457da287da0b7d9ee7d9d27d9b57d9997d97c7d9607d9437d9277d90b7d,
        0x8ef7d8d37d8b77d89c7d8807d8647d8497d82d7d8127d7f77d7db7d7c07d7a57,
        0xd78a7d76f7d7547d73a7d71f7d7047d6ea7d6cf7d6b57d69b7d6817d6667d64c,
        0x7d6327d6197d5ff7d5e57d5cb7d5b27d5987d57f7d5657d54c7d5337d51a7d50,
        0x07d4e77d4ce7d4b67d49d7d4847d46b7d4537d43a7d4227d4097d3f17d3d97d3,
        0xc17d3a87d3907d3787d3617d3497d3317d3197d3027d2ea7d2d37d2bb7d2a47d,
        0x28c7d2757d25e7d2477d2307d2197d2027d1eb7d1d47d1be7d1a77d1907d17a7,
        0xd1637d14d7d1377d1207d10a7d0f47d0de7d0c87d0b27d09c7d0867d0707d05b,
        0x7d0457d02f7d01a7d0047cfef7cfd97cfc47cfaf7cf9a7cf857cf6f7cf5a7cf4,
        0x67cf317cf1c7cf077cef27cede7cec97ceb57cea07ce8c7ce777ce637ce4f7ce,
        0x3a7ce267ce127cdfe7cdea7cdd67cdc27cdaf7cd9b7cd877cd747cd607cd4c7c,
        0xd397cd267cd127ccff7ccec7ccd87ccc57ccb27cc9f7cc8c7cc797cc667cc537,
        0xcc417cc2e7cc1b7cc097cbf67cbe47cbd17cbbf7cbac7cb9a7cb887cb767cb63,
        0x7cb517cb3f7cb2d7cb1b7cb097caf87cae67cad47cac27cab17ca9f7ca8e7ca7,
        0xc7ca6b7ca597ca487ca377ca257ca147ca037c9f27c9e17c9d07c9bf7c9ae7c9,
        0x9d7c98c7c97b7c96b7c95a7c9497c9397c9287c9187c9077c8f77c8e77c8d67c,
        0x8c67c8b67c8a67c8967c8867c8767c8667c8567c8467c8367c8267c8177c8077,
        0xc7f77c7e87c7d87c7c97c7b97c7aa7c79a7c78b7c77c7c76d7c75d7c74e7c73f,
        0x7c7307c7217c7127c7037c6f47c6e67c6d77c6c87c6b97c6ab7c69c7c68d7c67,
        0xf7c6707c6627c6547c6457c6377c6297c61b7c60c7c5fe7c5f07c5e27c5d47c5,
        0xc67c5b87c5aa7c59d7c58f7c5817c5737c5667c5587c54a7c53d7c52f7c5227c,
        0x5157c5077c4fa7c4ed7c4df7c4d27c4c57c4b87c4ab7c49e7c4917c4847c4777,
        0xc46a7c45d7c4507c4447c4377c42a7c41e7c4117c4057c3f87c3ec7c3df7c3d3,
        0x7c3c77c3ba7c3ae7c3a27c3967c3897c37d7c3717c3657c3597c34d7c3417c33,
        0x67c32a7c31e7c3127c3077c2fb7c2ef7c2e47c2d87c2cd7c2c17c2b67c2aa7c2,
        0x9f7c2947c2897c27d7c2727c2677c25c7c2517c2467c23b7c2307c2257c21a7c,
        0x20f7c2047c1fa7c1ef7c1e47c1da7c1cf7c1c47c1ba7c1af7c1a57c19b7c1907,
        0xc1867c17c7c1717c1677c15d7c1537c1497c13f7c1357c12b7c1217c1177c10d,
        0x7c1037c0f97c0ef7c0e67c0dc7c0d27c0c97c0bf7c0b67c0ac7c0a37c0997c09,
        0x07c0877c07d7c0747c06b7c0627c0587c04f7c0467c03d7c0347c02b7c0227c0,
        0x197c0107c0087bfff7bff67bfed7bfe57bfdc7bfd47bfcb7bfc27bfba7bfb17b,
        0xfa97bfa17bf987bf907bf887bf807bf777bf6f7bf677bf5f7bf577bf4f7bf477,
        0xbf3f7bf377bf2f7bf287bf207bf187bf107bf097bf017bef97bef27beea7bee3,
        0x7bedb7bed47becd7bec57bebe7beb77beaf7bea87bea17be9a7be937be8c7be8,
        0x57be7e7be777be707be697be627be5c7be557be4e7be477be417be3a7be347be,
        0x2d7be277be207be1a7be137be0d7be077be007bdfa7bdf47bdee7bde87bde27b,
        0xddc7bdd57bdd07bdca7bdc47bdbe7bdb87bdb27bdac7bda77bda17bd9b7bd967,
        0xbd907bd8b7bd857bd807bd7a7bd757bd707bd6a7bd657bd607bd5b7bd557bd50,
        0x7bd4b7bd467bd417bd3c7bd377bd327bd2e7bd297bd247bd1f7bd1a7bd167bd1,
        0x17bd0d7bd087bd037bcff7bcfb7bcf67bcf27bced7bce97bce57bce17bcdc7bc,
        0xd87bcd47bcd07bccc7bcc87bcc47bcc07bcbc7bcb97bcb57bcb17bcad7bcaa7b,
        0xca67bca27bc9f7bc9b7bc987bc947bc917bc8d7bc8a7bc877bc847bc807bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc5f7bc5d7bc5a7bc57,
        0x7bc557bc527bc4f7bc4d7bc4a7bc487bc467bc437bc417bc3f7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 243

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
        checkHeight grid (reachTick 207 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P243
