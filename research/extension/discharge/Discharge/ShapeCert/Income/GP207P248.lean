import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff985fe285fbd85f8a85f4985efb85e9f85e3785dc485d4585cbb85c2,
        0x885b8c85ae885a3b85988858cf858108574d85684855b8854ea8541885343852,
        0x6d85196850bd84fe484f0a84e2f84d5584c7b84ba284ac9849f18491a8484484,
        0x76f8469c845c9844f8844298435c8428f841c5840fc8403583f7083eac83dea8,
        0x3d2a83c6c83bb083af583a3c83985838d08381c8376a836bb8360c8355f834b4,
        0x8340b83363832bd8321983176830d58303582f9782efa82e5f82dc582d2d82c9,
        0x682c0182b6d82ada82a49829b98292b8289e8281182787826fd82675825ee825,
        0x68824e382460823dd8235c822dc8225d821df82162820e68206b81ff181f7981,
        0xf0181e8a81e1481d9f81d2b81cb881c4681bd481b6481af481a8681a18819ab8,
        0x193f818d381869817ff817968172e816c681660815fa8159481530814cc81469,
        0x81407813a581344812e48128481225811c7811698110c810af8105380ff880f9,
        0xd80f4380eea80e9180e3880de180d8980d3380cdd80c8780c3280bdd80b8980b,
        0x3680ae380a9080a3f809ed8099c8094c808fc808ac8085d8080e807c08077280,
        0x725806d88068c80640805f4805a98055f80514804cb8048180438803ef803a78,
        0x035f80318802d18028a80244801fe801b8801738012e800ea800a6800628001f,
        0x7ffdc7ff997ff577ff147fed37fe917fe507fe107fdcf7fd8f7fd4f7fd107fcd,
        0x17fc927fc537fc157fbd77fb9a7fb5c7fb1f7fae37faa67fa6a7fa2e7f9f27f9,
        0xb77f97c7f9417f9077f8cd7f8937f8597f81f7f7e67f7ad7f7757f73c7f7047f,
        0x6cc7f6957f65d7f6267f5ef7f5b87f5827f54c7f5167f4e07f4ab7f4757f4407,
        0xf40b7f3d77f3a27f36e7f33a7f3077f2d37f2a07f26d7f23a7f2077f1d57f1a3,
        0x7f1717f13f7f10d7f0dc7f0ab7f07a7f0497f0187efe87efb87ef887ef587ef2,
        0x87eef97eec97ee9a7ee6b7ee3d7ee0e7ede07edb27ed847ed567ed287ecfb7ec,
        0xce7eca07ec737ec477ec1a7ebee7ebc17eb957eb697eb3e7eb127eae77eabb7e,
        0xa907ea657ea3a7ea107e9e57e9bb7e9917e9677e93d7e9137e8ea7e8c07e8977,
        0xe86e7e8457e81c7e7f37e7cb7e7a37e77a7e7527e72a7e7027e6db7e6b37e68c,
        0x7e6657e63d7e6167e5f07e5c97e5a27e57c7e5567e52f7e5097e4e37e4be7e49,
        0x87e4727e44d7e4287e4037e3de7e3b97e3947e36f7e34b7e3267e3027e2de7e2,
        0xba7e2967e2727e24e7e22b7e2077e1e47e1c17e19e7e17b7e1587e1357e1137e,
        0x0f07e0ce7e0ab7e0897e0677e0457e0237e0017dfe07dfbe7df9d7df7b7df5a7,
        0xdf397df187def77ded67deb67de957de757de547de347de147ddf47ddd47ddb4,
        0x7dd947dd747dd557dd357dd167dcf77dcd87dcb87dc997dc7b7dc5c7dc3d7dc1,
        0xe7dc007dbe17dbc37dba57db877db697db4b7db2d7db0f7daf17dad47dab67da,
        0x997da7c7da5e7da417da247da077d9ea7d9cd7d9b17d9947d9777d95b7d93f7d,
        0x9227d9067d8ea7d8ce7d8b27d8967d87a7d85f7d8437d8277d80c7d7f17d7d57,
        0xd7ba7d79f7d7847d7697d74e7d7337d7187d6fe7d6e37d6c97d6ae7d6947d67a,
        0x7d65f7d6457d62b7d6117d5f77d5dd7d5c47d5aa7d5907d5777d55d7d5447d52,
        0xb7d5127d4f87d4df7d4c67d4ad7d4947d47c7d4637d44a7d4327d4197d4017d3,
        0xe87d3d07d3b87d3a07d3877d36f7d3577d3407d3287d3107d2f87d2e17d2c97d,
        0x2b27d29a7d2837d26c7d2547d23d7d2267d20f7d1f87d1e17d1ca7d1b47d19d7,
        0xd1867d1707d1597d1437d12c7d1167d1007d0ea7d0d37d0bd7d0a77d0917d07c,
        0x7d0667d0507d03a7d0257d00f7cffa7cfe47cfcf7cfb97cfa47cf8f7cf7a7cf6,
        0x57cf507cf3b7cf267cf117cefc7cee77ced37cebe7cea97ce957ce807ce6c7ce,
        0x587ce437ce2f7ce1b7ce077cdf37cddf7cdcb7cdb77cda37cd8f7cd7c7cd687c,
        0xd547cd417cd2d7cd1a7cd077ccf37cce07cccd7ccba7cca67cc937cc807cc6d7,
        0xcc5a7cc487cc357cc227cc0f7cbfd7cbea7cbd87cbc57cbb37cba07cb8e7cb7c,
        0x7cb6a7cb577cb457cb337cb217cb0f7cafd7caeb7cada7cac87cab67caa57ca9,
        0x37ca817ca707ca5e7ca4d7ca3c7ca2a7ca197ca087c9f77c9e67c9d57c9c47c9,
        0xb37c9a27c9917c9807c96f7c95e7c94e7c93d7c92d7c91c7c90c7c8fb7c8eb7c,
        0x8da7c8ca7c8ba7c8aa7c89a7c8897c8797c8697c8597c8497c83a7c82a7c81a7,
        0xc80a7c7fb7c7eb7c7db7c7cc7c7bc7c7ad7c79d7c78e7c77f7c7707c7607c751,
        0x7c7427c7337c7247c7157c7067c6f77c6e87c6d97c6ca7c6bc7c6ad7c69e7c69,
        0x07c6817c6737c6647c6567c6477c6397c62b7c61d7c60e7c6007c5f27c5e47c5,
        0xd67c5c87c5ba7c5ac7c59e7c5907c5837c5757c5677c55a7c54c7c53e7c5317c,
        0x5237c5167c5097c4fb7c4ee7c4e17c4d37c4c67c4b97c4ac7c49f7c4927c4857,
        0xc4787c46b7c45e7c4517c4457c4387c42b7c41e7c4127c4057c3f97c3ec7c3e0,
        0x7c3d37c3c77c3bb7c3ae7c3a27c3967c38a7c37e7c3727c3667c35a7c34e7c34,
        0x27c3367c32a7c31e7c3127c3077c2fb7c2ef7c2e47c2d87c2cd7c2c17c2b67c2,
        0xaa7c29f7c2947c2887c27d7c2727c2677c25c7c2517c2467c23b7c2307c2257c,
        0x21a7c20f7c2047c1f97c1ef7c1e47c1d97c1cf7c1c47c1b97c1af7c1a57c19a7,
        0xc1907c1857c17b7c1717c1677c15c7c1527c1487c13e7c1347c12a7c1207c116,
        0x7c10c7c1027c0f87c0ef7c0e57c0db7c0d27c0c87c0be7c0b57c0ab7c0a27c09,
        0x87c08f7c0867c07c7c0737c06a7c0617c0577c04e7c0457c03c7c0337c02a7c0,
        0x217c0187c00f7c0077bffe7bff57bfec7bfe47bfdb7bfd27bfca7bfc17bfb97b,
        0xfb07bfa87bf9f7bf977bf8f7bf877bf7e7bf767bf6e7bf667bf5e7bf567bf4e7,
        0xbf467bf3e7bf367bf2e7bf267bf1e7bf177bf0f7bf077bf007bef87bef07bee9,
        0x7bee17beda7bed27becb7bec47bebc7beb57beae7bea77bea07be987be917be8,
        0xa7be837be7c7be757be6e7be687be617be5a7be537be4d7be467be3f7be397be,
        0x327be2b7be257be1f7be187be127be0b7be057bdff7bdf97bdf27bdec7bde67b,
        0xde07bdda7bdd47bdce7bdc87bdc27bdbc7bdb67bdb17bdab7bda57bd9f7bd9a7,
        0xbd947bd8f7bd897bd847bd7e7bd797bd737bd6e7bd697bd637bd5e7bd597bd54,
        0x7bd4f7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd277bd227bd1e7bd197bd1,
        0x47bd107bd0b7bd067bd027bcfe7bcf97bcf57bcf07bcec7bce87bce37bcdf7bc,
        0xdb7bcd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb37bcb07bcac7b,
        0xca87bca57bca17bc9d7bc9a7bc967bc937bc907bc8c7bc897bc867bc827bc7f7,
        0xbc7c7bc797bc767bc737bc707bc6d7bc6a7bc677bc647bc617bc5e7bc5c7bc59,
        0x7bc567bc547bc517bc4e7bc4c7bc497bc477bc457bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc267bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0f7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffc85fed85fd085fa485f6985f2285ecd85e6b85dfd85d8485cff85c7185bd,
        0xa85b3985a91859e18592b8586f857ae856e88561d8555085480853ad852d8852,
        0x01851298505084f7684e9b84dc184ce784c0e84b3584a5c84984848ae847d984,
        0x704846328456084490843c1842f584229841608409883fd283f0d83e4b83d8a8,
        0x3ccb83c0d83b5283a98839e08392a83875837c38371283663835b5835098345f,
        0x833b7833108326b831c7831258308582fe682f4882eac82e1282d7982ce182c4,
        0xb82bb782b2382a9182a0182972828e482857827cc82742826b982631825ab825,
        0x25824a18241e8239c8231c8229c8221e821a082124820a88202e81fb581f3c81,
        0xec581e4f81dd981d6581cf181c7f81c0d81b9c81b2c81abd81a4f819e1819758,
        0x19098189e81834817ca81762816fa816938162c815c781562814fe8149a81438,
        0x813d68137481314812b481254811f6811978113a810dd810818102580fca80f7,
        0x080f1680ebd80e6480e0c80db580d5e80d0880cb280c5c80c0880bb380b6080b,
        0x0c80aba80a6780a16809c48097480923808d48088480835807e7807998074c80,
        0x6ff806b2806668061a805cf8058480539804ef804a68045d80414803cb803838,
        0x033c802f4802ad8026780221801db80196801518010c800c880084800407fffd,
        0x7ffba7ff787ff357fef47feb27fe717fe307fdef7fdaf7fd6f7fd307fcf07fcb,
        0x17fc737fc347fbf67fbb87fb7b7fb3e7fb017fac47fa887fa4c7fa107f9d57f9,
        0x9a7f95f7f9247f8ea7f8b07f8767f83c7f8037f7ca7f7917f7587f7207f6e87f,
        0x6b07f6797f6427f60a7f5d47f59d7f5677f5317f4fb7f4c57f4907f45b7f4267,
        0xf3f17f3bd7f3887f3547f3207f2ed7f2b97f2867f2537f2217f1ee7f1bc7f18a,
        0x7f1587f1267f0f57f0c37f0927f0617f0317f0007efd07efa07ef707ef407ef1,
        0x07eee17eeb27ee837ee547ee257edf77edc97ed9b7ed6d7ed3f7ed117ece47ec,
        0xb77ec8a7ec5d7ec307ec047ebd77ebab7eb7f7eb537eb287eafc7ead17eaa67e,
        0xa7b7ea507ea257e9fb7e9d07e9a67e97c7e9527e9287e8fe7e8d57e8ac7e8827,
        0xe8597e8307e8087e7df7e7b77e78e7e7667e73e7e7167e6ef7e6c77e6a07e678,
        0x7e6517e62a7e6037e5dc7e5b67e58f7e5697e5427e51c7e4f67e4d17e4ab7e48,
        0x57e4607e43a7e4157e3f07e3cb7e3a67e3827e35d7e3397e3147e2f07e2cc7e2,
        0xa87e2847e2607e23d7e2197e1f67e1d27e1af7e18c7e1697e1477e1247e1017e,
        0x0df7e0bc7e09a7e0787e0567e0347e0127dff17dfcf7dfae7df8c7df6b7df4a7,
        0xdf297df087dee77dec67dea57de857de647de447de247de047dde47ddc47dda4,
        0x7dd847dd657dd457dd267dd067dce77dcc87dca97dc8a7dc6b7dc4c7dc2e7dc0,
        0xf7dbf17dbd27dbb47db967db787db5a7db3c7db1e7db007dae37dac57daa87da,
        0x8a7da6d7da507da337da167d9f97d9dc7d9bf7d9a27d9867d9697d94d7d9307d,
        0x9147d8f87d8dc7d8c07d8a47d8887d86c7d8517d8357d81a7d7fe7d7e37d7c87,
        0xd7ac7d7917d7767d75b7d7417d7267d70b7d6f07d6d67d6bb7d6a17d6877d66c,
        0x7d6527d6387d61e7d6047d5ea7d5d17d5b77d59d7d5847d56a7d5517d5377d51,
        0xe7d5057d4ec7d4d37d4ba7d4a17d4887d46f7d4577d43e7d4257d40d7d3f47d3,
        0xdc7d3c47d3ac7d3947d37b7d3637d34c7d3347d31c7d3047d2ec7d2d57d2bd7d,
        0x2a67d28f7d2777d2607d2497d2327d21b7d2047d1ed7d1d67d1bf7d1a87d1927,
        0xd17b7d1647d14e7d1387d1217d10b7d0f57d0df7d0c87d0b27d09c7d0867d071,
        0x7d05b7d0457d02f7d01a7d0047cfef7cfd97cfc47cfaf7cf997cf847cf6f7cf5,
        0xa7cf457cf307cf1b7cf067cef27cedd7cec87ceb47ce9f7ce8b7ce767ce627ce,
        0x4e7ce397ce257ce117cdfd7cde97cdd57cdc17cdad7cd997cd867cd727cd5e7c,
        0xd4b7cd377cd247cd107ccfd7ccea7ccd67ccc37ccb07cc9d7cc8a7cc777cc647,
        0xcc517cc3e7cc2b7cc197cc067cbf37cbe17cbce7cbbc7cbaa7cb977cb857cb73,
        0x7cb607cb4e7cb3c7cb2a7cb187cb067caf47cae37cad17cabf7caad7ca9c7ca8,
        0xa7ca797ca677ca567ca447ca337ca227ca107c9ff7c9ee7c9dd7c9cc7c9bb7c9,
        0xaa7c9997c9887c9787c9677c9567c9457c9357c9247c9147c9037c8f37c8e37c,
        0x8d27c8c27c8b27c8a27c8917c8817c8717c8617c8517c8427c8327c8227c8127,
        0xc8027c7f37c7e37c7d47c7c47c7b57c7a57c7967c7867c7777c7687c7597c74a,
        0x7c73a7c72b7c71c7c70d7c6fe7c6f07c6e17c6d27c6c37c6b47c6a67c6977c68,
        0x97c67a7c66b7c65d7c64f7c6407c6327c6247c6157c6077c5f97c5eb7c5dd7c5,
        0xcf7c5c17c5b37c5a57c5977c5897c57c7c56e7c5607c5537c5457c5387c52a7c,
        0x51d7c50f7c5027c4f47c4e77c4da7c4cd7c4c07c4b27c4a57c4987c48b7c47e7,
        0xc4717c4657c4587c44b7c43e7c4317c4257c4187c40c7c3ff7c3f37c3e67c3da,
        0x7c3cd7c3c17c3b57c3a87c39c7c3907c3847c3787c36c7c3607c3547c3487c33,
        0xc7c3307c3247c3187c30d7c3017c2f57c2ea7c2de7c2d37c2c77c2bc7c2b07c2,
        0xa57c2997c28e7c2837c2787c26c7c2617c2567c24b7c2407c2357c22a7c21f7c,
        0x2147c20a7c1ff7c1f47c1e97c1df7c1d47c1c97c1bf7c1b47c1aa7c19f7c1957,
        0xc18b7c1807c1767c16c7c1617c1577c14d7c1437c1397c12f7c1257c11b7c111,
        0x7c1077c0fd7c0f47c0ea7c0e07c0d67c0cd7c0c37c0ba7c0b07c0a77c09d7c09,
        0x47c08a7c0817c0787c06e7c0657c05c7c0537c04a7c0417c0387c02f7c0267c0,
        0x1d7c0147c00b7c0027bff97bff17bfe87bfdf7bfd77bfce7bfc57bfbd7bfb47b,
        0xfac7bfa47bf9b7bf937bf8b7bf827bf7a7bf727bf6a7bf627bf5a7bf527bf4a7,
        0xbf427bf3a7bf327bf2a7bf227bf1a7bf137bf0b7bf037befc7bef47beed7bee5,
        0x7bede7bed67becf7bec77bec07beb97beb27beaa7bea37be9c7be957be8e7be8,
        0x77be807be797be727be6b7be647be5d7be577be507be497be437be3c7be357be,
        0x2f7be287be227be1b7be157be0f7be087be027bdfc7bdf57bdef7bde97bde37b,
        0xddd7bdd77bdd17bdcb7bdc57bdbf7bdb97bdb47bdae7bda87bda27bd9d7bd977,
        0xbd917bd8c7bd867bd817bd7b7bd767bd717bd6b7bd667bd617bd5c7bd567bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2e7bd2a7bd257bd207bd1b7bd177bd1,
        0x27bd0d7bd097bd047bd007bcfb7bcf77bcf27bcee7bcea7bce67bce17bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb17bcae7bcaa7b,
        0xca67bca37bc9f7bc9c7bc987bc957bc917bc8e7bc8a7bc877bc847bc817bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc607bc5d7bc5a7bc57,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3d7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 248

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
        checkHeight grid (reachTick 207 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P248
