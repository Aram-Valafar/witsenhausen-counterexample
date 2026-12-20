import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bfa85be785bc785b9b85b6385b2085ad185a7785a13859a58592d858a,
        0xd8582485794856fc8565e855b98551085461853ae852f78523d8517f850be84f,
        0xfc84f3784e7184daa84ce184c1884b4e84a84849ba848f1848278475e8469584,
        0x5cd84506844408437b842b7841f4841328407283fb383ef583e3983d7e83cc48,
        0x3c0d83b5683aa1839ee8393c8388b837dc8372f83683835d98353083489833e3,
        0x8333f8329c831fb8315b830bd8302082f8482eea82e5182dba82d2482c8f82bf,
        0xc82b6982ad982a49829bb8292e828a2828188278e827068267f825fa82575824,
        0xf18246f823ee8236d822ee82270821f382177820fc820828200981f9081f1981,
        0xea381e2e81dba81d4681cd481c6281bf181b8181b1281aa481a36819ca8195e8,
        0x18f3818898181f817b78174f816e8816818161c815b781553814ef8148c8142a,
        0x813c88136881308812a881249811eb8118d81130810d4810788101d80fc380f6,
        0x980f0f80eb680e5e80e0680daf80d5980d0380cad80c5880c0480bb080b5c80b,
        0x0980ab780a6580a13809c28097280922808d28088380835807e7807998074c80,
        0x6ff806b2806668061b805d0805858053b804f1804a88045f80416803ce803868,
        0x033e802f7802b08026a80224801df801998015480110800cc800888004580001,
        0x7ffbf7ff7c7ff3a7fef87feb77fe767fe357fdf57fdb47fd757fd357fcf67fcb,
        0x77fc787fc3a7fbfc7fbbf7fb817fb447fb077facb7fa8e7fa537fa177f9db7f9,
        0xa07f9667f92b7f8f17f8b77f87d7f8437f80a7f7d17f7987f7607f7287f6f07f,
        0x6b87f6807f6497f6127f5db7f5a57f56f7f5397f5037f4cd7f4987f4637f42e7,
        0xf3f97f3c57f3917f35d7f3297f2f57f2c27f28f7f25c7f2297f1f77f1c47f192,
        0x7f1607f12f7f0fd7f0cc7f09b7f06a7f0397f0097efd97efa87ef797ef497ef1,
        0x97eeea7eebb7ee8c7ee5d7ee2e7ee007edd27eda47ed767ed487ed1b7eced7ec,
        0xc07ec937ec667ec3a7ec0d7ebe17ebb57eb897eb5d7eb317eb067eada7eaaf7e,
        0xa847ea597ea2e7ea047e9d97e9af7e9857e95b7e9317e9087e8de7e8b57e88c7,
        0xe8637e83a7e8117e7e97e7c07e7987e7707e7487e7207e6f87e6d07e6a97e682,
        0x7e65a7e6337e60c7e5e67e5bf7e5987e5727e54c7e5267e5007e4da7e4b47e48,
        0xf7e4697e4447e41f7e3f97e3d57e3b07e38b7e3667e3427e31e7e2f97e2d57e2,
        0xb17e28d7e26a7e2467e2227e1ff7e1dc7e1b97e1967e1737e1507e12d7e10b7e,
        0x0e87e0c67e0a37e0817e05f7e03d7e01c7dffa7dfd87dfb77df957df747df537,
        0xdf327df117def07decf7deaf7de8e7de6e7de4d7de2d7de0d7dded7ddcd7ddad,
        0x7dd8d7dd6e7dd4e7dd2f7dd0f7dcf07dcd17dcb27dc937dc747dc557dc377dc1,
        0x87dbfa7dbdb7dbbd7db9f7db817db637db457db277db097daeb7dace7dab07da,
        0x937da767da597da3b7da1e7da017d9e57d9c87d9ab7d98f7d9727d9567d9397d,
        0x91d7d9017d8e57d8c97d8ad7d8917d8757d8597d83e7d8227d8077d7ec7d7d07,
        0xd7b57d79a7d77f7d7647d7497d72e7d7147d6f97d6de7d6c47d6aa7d68f7d675,
        0x7d65b7d6417d6277d60d7d5f37d5d97d5bf7d5a67d58c7d5737d5597d5407d52,
        0x67d50d7d4f47d4db7d4c27d4a97d4907d4787d45f7d4467d42e7d4157d3fd7d3,
        0xe47d3cc7d3b47d39c7d3847d36c7d3547d33c7d3247d30c7d2f57d2dd7d2c57d,
        0x2ae7d2977d27f7d2687d2517d23a7d2237d20c7d1f57d1de7d1c77d1b07d1997,
        0xd1837d16c7d1567d13f7d1297d1137d0fc7d0e67d0d07d0ba7d0a47d08e7d078,
        0x7d0637d04d7d0377d0227d00c7cff67cfe17cfcc7cfb67cfa17cf8c7cf777cf6,
        0x27cf4d7cf387cf237cf0e7cef97cee47ced07cebb7cea77ce927ce7e7ce697ce,
        0x557ce417ce2c7ce187ce047cdf07cddc7cdc87cdb47cda17cd8d7cd797cd657c,
        0xd527cd3e7cd2b7cd177cd047ccf17ccdd7ccca7ccb77cca47cc917cc7e7cc6b7,
        0xcc587cc457cc337cc207cc0d7cbfa7cbe87cbd57cbc37cbb17cb9e7cb8c7cb7a,
        0x7cb677cb557cb437cb317cb1f7cb0d7cafb7cae97cad87cac67cab47caa27ca9,
        0x17ca7f7ca6e7ca5c7ca4b7ca3a7ca287ca177ca067c9f57c9e47c9d37c9c27c9,
        0xb17c9a07c98f7c97e7c96d7c95d7c94c7c93b7c92b7c91a7c90a7c8f97c8e97c,
        0x8d97c8c87c8b87c8a87c8987c8887c8787c8687c8587c8487c8387c8287c8187,
        0xc8097c7f97c7e97c7da7c7ca7c7bb7c7ab7c79c7c78d7c77d7c76e7c75f7c750,
        0x7c7407c7317c7227c7137c7047c6f67c6e77c6d87c6c97c6ba7c6ac7c69d7c68,
        0xe7c6807c6717c6637c6547c6467c6387c6297c61b7c60d7c5ff7c5f17c5e37c5,
        0xd57c5c77c5b97c5ab7c59d7c58f7c5817c5747c5667c5587c54b7c53d7c5307c,
        0x5227c5157c5077c4fa7c4ed7c4df7c4d27c4c57c4b87c4ab7c49e7c4917c4847,
        0xc4777c46a7c45d7c4507c4447c4377c42a7c41d7c4117c4047c3f87c3eb7c3df,
        0x7c3d27c3c67c3ba7c3ae7c3a17c3957c3897c37d7c3717c3657c3597c34d7c34,
        0x17c3357c3297c31d7c3127c3067c2fa7c2ef7c2e37c2d77c2cc7c2c07c2b57c2,
        0xaa7c29e7c2937c2887c27c7c2717c2667c25b7c2507c2457c23a7c22f7c2247c,
        0x2197c20e7c2037c1f97c1ee7c1e37c1d97c1ce7c1c37c1b97c1ae7c1a47c1997,
        0xc18f7c1857c17a7c1707c1667c15c7c1527c1477c13d7c1337c1297c11f7c115,
        0x7c10c7c1027c0f87c0ee7c0e47c0db7c0d17c0c77c0be7c0b47c0ab7c0a17c09,
        0x87c08e7c0857c07c7c0737c0697c0607c0577c04e7c0457c03c7c0337c02a7c0,
        0x217c0187c00f7c0067bffd7bff57bfec7bfe37bfda7bfd27bfc97bfc17bfb87b,
        0xfb07bfa77bf9f7bf977bf8e7bf867bf7e7bf767bf6e7bf657bf5d7bf557bf4d7,
        0xbf457bf3d7bf357bf2e7bf267bf1e7bf167bf0f7bf077beff7bef87bef07bee9,
        0x7bee17beda7bed27becb7bec37bebc7beb57beae7bea67be9f7be987be917be8,
        0xa7be837be7c7be757be6e7be677be617be5a7be537be4c7be467be3f7be387be,
        0x327be2b7be257be1e7be187be117be0b7be057bdff7bdf87bdf27bdec7bde67b,
        0xde07bdda7bdd47bdce7bdc87bdc27bdbc7bdb67bdb07bdab7bda57bd9f7bd9a7,
        0xbd947bd8e7bd897bd837bd7e7bd797bd737bd6e7bd697bd637bd5e7bd597bd54,
        0x7bd4f7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd277bd227bd1e7bd197bd1,
        0x47bd107bd0b7bd067bd027bcfd7bcf97bcf57bcf07bcec7bce87bce37bcdf7bc,
        0xdb7bcd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb37bcb07bcac7b,
        0xca87bca47bca17bc9d7bc9a7bc967bc937bc8f7bc8c7bc897bc857bc827bc7f7,
        0xbc7c7bc797bc767bc737bc707bc6d7bc6a7bc677bc647bc617bc5e7bc5b7bc59,
        0x7bc567bc537bc517bc4e7bc4c7bc497bc477bc457bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc267bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0f7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfd85bf085bd785bb185b7f85b4185af885aa485a45859db85968858ec8586,
        0x8857db85747856ac8560b85564854b8854078535285299851dd8511e8505c84f,
        0x9984ed484e0d84d4584c7c84bb284ae984a1f849558488b847c1846f98463084,
        0x569844a3843dd843188425584193840d28401283f5383e9683ddb83d2183c688,
        0x3bb183afb83a4783994838e38383383785836d98362e83584834dc8343683391,
        0x832ed8324b831ab8310b8306e82fd182f3782e9d82e0582d6e82cd982c4582bb,
        0x282b2182a9182a0282974828e88285d827d38274a826c38263c825b782533824,
        0xb08242e823ad8232d822af82231821b582139820be8204581fcc81f5581ede81,
        0xe6881df381d8081d0d81c9a81c2981bb981b4981adb81a6d81a0081994819288,
        0x18be81854817eb817838171b816b48164e815e98158581521814bd8145b813f9,
        0x8139881337812d8812788121a811bc8115f81102810a68104a80ff080f9580f3,
        0xc80ee380e8a80e3280ddb80d8480d2d80cd880c8280c2e80bd980b8680b3380a,
        0xe080a8e80a3c809eb8099a8094a808fa808ab8085c8080e807c0807728072580,
        0x6d98068c80641805f5805aa8056080516804cc804838043a803f2803aa803628,
        0x031b802d48028d8024780201801bc8017780132800ee800aa80066800237ffe0,
        0x7ff9d7ff5b7ff197fed87fe967fe557fe157fdd47fd947fd557fd157fcd67fc9,
        0x87fc597fc1b7fbdd7fba07fb637fb267fae97faad7fa707fa357f9f97f9be7f9,
        0x837f9487f90e7f8d47f89a7f8607f8277f7ee7f7b57f77c7f7447f70c7f6d47f,
        0x69c7f6657f62e7f5f77f5c07f58a7f5547f51e7f4e87f4b37f47d7f4487f4147,
        0xf3df7f3ab7f3777f3437f30f7f2dc7f2a87f2757f2427f2107f1dd7f1ab7f179,
        0x7f1477f1167f0e57f0b37f0827f0527f0217eff17efc07ef907ef617ef317ef0,
        0x27eed27eea37ee747ee467ee177ede97edbb7ed8d7ed5f7ed317ed047ecd77ec,
        0xaa7ec7d7ec507ec237ebf77ebcb7eb9e7eb737eb477eb1b7eaf07eac57ea997e,
        0xa6e7ea447ea197e9ef7e9c47e99a7e9707e9467e91d7e8f37e8ca7e8a07e8777,
        0xe84e7e8257e7fd7e7d47e7ac7e7847e75c7e7347e70c7e6e47e6bd7e6957e66e,
        0x7e6477e6207e5f97e5d27e5ac7e5857e55f7e5397e5137e4ed7e4c77e4a17e47,
        0xc7e4567e4317e40c7e3e77e3c27e39d7e3797e3547e3307e30b7e2e77e2c37e2,
        0x9f7e27b7e2587e2347e2117e1ed7e1ca7e1a77e1847e1617e13e7e11c7e0f97e,
        0x0d77e0b57e0927e0707e04e7e02c7e00b7dfe97dfc77dfa67df857df637df427,
        0xdf217df007dee07debf7de9e7de7e7de5d7de3d7de1d7ddfd7dddd7ddbd7dd9d,
        0x7dd7e7dd5e7dd3e7dd1f7dd007dce17dcc27dca27dc847dc657dc467dc277dc0,
        0x97dbea7dbcc7dbae7db907db727db547db367db187dafa7dadd7dabf7daa27da,
        0x847da677da4a7da2d7da107d9f37d9d67d9b97d99d7d9807d9647d9477d92b7d,
        0x90f7d8f37d8d77d8bb7d89f7d8837d8677d84c7d8307d8157d7f97d7de7d7c37,
        0xd7a87d78c7d7717d7577d73c7d7217d7067d6ec7d6d17d6b77d69c7d6827d668,
        0x7d64e7d6347d61a7d6007d5e67d5cc7d5b27d5997d57f7d5667d54c7d5337d51,
        0xa7d5017d4e87d4cf7d4b67d49d7d4847d46b7d4527d43a7d4217d4097d3f07d3,
        0xd87d3c07d3a87d3907d3787d3607d3487d3307d3187d3007d2e97d2d17d2ba7d,
        0x2a27d28b7d2747d25c7d2457d22e7d2177d2007d1e97d1d27d1bc7d1a57d18e7,
        0xd1787d1617d14b7d1347d11e7d1087d0f17d0db7d0c57d0af7d0997d0837d06d,
        0x7d0587d0427d02c7d0177d0017cfec7cfd67cfc17cfac7cf967cf817cf6c7cf5,
        0x77cf427cf2d7cf187cf047ceef7ceda7cec57ceb17ce9c7ce887ce737ce5f7ce,
        0x4b7ce377ce227ce0e7cdfa7cde67cdd27cdbe7cdaa7cd977cd837cd6f7cd5c7c,
        0xd487cd357cd217cd0e7ccfa7cce77ccd47ccc17ccae7cc9a7cc877cc747cc627,
        0xcc4f7cc3c7cc297cc167cc047cbf17cbdf7cbcc7cbba7cba77cb957cb837cb70,
        0x7cb5e7cb4c7cb3a7cb287cb167cb047caf27cae07cacf7cabd7caab7ca9a7ca8,
        0x87ca777ca657ca547ca427ca317ca207ca0f7c9fd7c9ec7c9db7c9ca7c9b97c9,
        0xa87c9977c9877c9767c9657c9547c9447c9337c9237c9127c9027c8f17c8e17c,
        0x8d17c8c07c8b07c8a07c8907c8807c8707c8607c8507c8407c8307c8207c8117,
        0xc8017c7f17c7e27c7d27c7c37c7b37c7a47c7947c7857c7767c7667c7577c748,
        0x7c7397c72a7c71b7c70c7c6fd7c6ee7c6df7c6d07c6c27c6b37c6a47c6967c68,
        0x77c6797c66a7c65c7c64d7c63f7c6317c6227c6147c6067c5f87c5ea7c5dc7c5,
        0xce7c5c07c5b27c5a47c5967c5887c57b7c56d7c55f7c5527c5447c5367c5297c,
        0x51b7c50e7c5017c4f37c4e67c4d97c4cc7c4be7c4b17c4a47c4977c48a7c47d7,
        0xc4707c4647c4577c44a7c43d7c4307c4247c4177c40b7c3fe7c3f27c3e57c3d9,
        0x7c3cc7c3c07c3b47c3a77c39b7c38f7c3837c3777c36b7c35f7c3537c3477c33,
        0xb7c32f7c3237c3177c30c7c3007c2f47c2e97c2dd7c2d27c2c67c2bb7c2af7c2,
        0xa47c2997c28d7c2827c2777c26c7c2607c2557c24a7c23f7c2347c2297c21e7c,
        0x2147c2097c1fe7c1f37c1e97c1de7c1d37c1c97c1be7c1b47c1a97c19f7c1947,
        0xc18a7c1807c1757c16b7c1617c1577c14c7c1427c1387c12e7c1247c11a7c110,
        0x7c1077c0fd7c0f37c0e97c0e07c0d67c0cc7c0c37c0b97c0b07c0a67c09d7c09,
        0x37c08a7c0807c0777c06e7c0657c05b7c0527c0497c0407c0377c02e7c0257c0,
        0x1c7c0137c00a7c0027bff97bff07bfe77bfdf7bfd67bfce7bfc57bfbd7bfb47b,
        0xfac7bfa37bf9b7bf937bf8a7bf827bf7a7bf727bf697bf617bf597bf517bf497,
        0xbf417bf397bf327bf2a7bf227bf1a7bf127bf0b7bf037befb7bef47beec7bee5,
        0x7bedd7bed67bece7bec77bec07beb87beb17beaa7bea37be9c7be957be8e7be8,
        0x77be807be797be727be6b7be647be5d7be567be507be497be427be3c7be357be,
        0x2f7be287be227be1b7be157be0e7be087be027bdfb7bdf57bdef7bde97bde37b,
        0xddd7bdd77bdd17bdcb7bdc57bdbf7bdb97bdb37bdae7bda87bda27bd9c7bd977,
        0xbd917bd8c7bd867bd817bd7b7bd767bd717bd6b7bd667bd617bd5b7bd567bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2e7bd297bd257bd207bd1b7bd167bd1,
        0x27bd0d7bd097bd047bd007bcfb7bcf77bcf27bcee7bcea7bce57bce17bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb17bcae7bcaa7b,
        0xca67bca37bc9f7bc9c7bc987bc957bc917bc8e7bc8a7bc877bc847bc817bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc607bc5d7bc5a7bc57,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3d7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 247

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
        checkHeight grid (reachTick 207 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P247
