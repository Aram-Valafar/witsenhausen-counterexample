import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P239

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083bfe83bf983bef83be283bd183bbd83ba583b8a83b6b83b4883b2383af,
        0xa83acd83a9e83a6b83a35839fc839c18398383942838fe838b88386f83824837,
        0xd78378883737836e38368e83637835de8358483527834ca8346b8340b833aa83,
        0x347832e48327f83219831b38314b830e38307b8301182fa782f3d82ed282e668,
        0x2dfa82d8e82d2282cb582c4882bdb82b6e82b0182a9482a26829b98294c828df,
        0x8287182804827978272b826be82652825e68257a8250e824a382437823cd8236,
        0x2822f88228e82224821bb82152820ea820828201a81fb381f4c81ee581e7f81e,
        0x1a81db581d5081ceb81c8781c2481bc181b5e81afc81a9a81a39819d88197881,
        0x918818b98185a817fb8179d8173f816e28168581629815cd8157281517814bc8,
        0x146281409813af81357812ff812a78124f811f8811a28114c810f6810a18104c,
        0x80ff880fa480f5080efd80eaa80e5880e0680db580d6480d1380cc380c7380c2,
        0x380bd480b8680b3780ae980a9c80a4f80a02809b68096a8091e808d380888808,
        0x3d807f3807a98076080717806ce806868063e805f6805ae8056780521804da80,
        0x4948044f80409803c4803808033b802f7802b3802708022d801ea801a8801658,
        0x0124800e2800a1800608001f7ffdf7ff9e7ff5f7ff1f7fee07fea17fe627fe24,
        0x7fde67fda87fd6a7fd2d7fcf07fcb37fc777fc3b7fbff7fbc37fb877fb4c7fb1,
        0x17fad77fa9c7fa627fa287f9ee7f9b57f97c7f9437f90a7f8d27f8997f8617f8,
        0x2a7f7f27f7bb7f7847f74d7f7167f6e07f6aa7f6747f63e7f6087f5d37f59e7f,
        0x5697f5347f5007f4cc7f4987f4647f4307f3fd7f3ca7f3977f3647f3317f2ff7,
        0xf2cd7f29b7f2697f2377f2067f1d57f1a47f1737f1427f1127f0e17f0b17f081,
        0x7f0527f0227eff37efc37ef947ef667ef377ef087eeda7eeac7ee7e7ee507ee2,
        0x27edf57edc87ed9b7ed6e7ed417ed147ece87ecbb7ec8f7ec637ec377ec0c7eb,
        0xe07ebb57eb897eb5e7eb347eb097eade7eab47ea897ea5f7ea357ea0b7e9e27e,
        0x9b87e98f7e9657e93c7e9137e8ea7e8c27e8997e8717e8487e8207e7f87e7d07,
        0xe7a97e7817e75a7e7327e70b7e6e47e6bd7e6967e6707e6497e6237e5fc7e5d6,
        0x7e5b07e58a7e5647e53f7e5197e4f47e4cf7e4a97e4847e4607e43b7e4167e3f,
        0x17e3cd7e3a97e3857e3607e33c7e3197e2f57e2d17e2ae7e28a7e2677e2447e2,
        0x217e1fe7e1db7e1b87e1967e1737e1517e12f7e10d7e0ea7e0c97e0a77e0857e,
        0x0637e0427e0207dfff7dfde7dfbd7df9c7df7b7df5a7df397df197def87ded87,
        0xdeb77de977de777de577de377de177ddf87ddd87ddb97dd997dd7a7dd5b7dd3b,
        0x7dd1c7dcfe7dcdf7dcc07dca17dc837dc647dc467dc277dc097dbeb7dbcd7dba,
        0xf7db917db747db567db387db1b7dafd7dae07dac37daa67da897da6c7da4f7da,
        0x327da157d9f97d9dc7d9c07d9a37d9877d96b7d94f7d9327d9177d8fb7d8df7d,
        0x8c37d8a77d88c7d8707d8557d83a7d81e7d8037d7e87d7cd7d7b27d7977d77d7,
        0xd7627d7477d72d7d7127d6f87d6dd7d6c37d6a97d68f7d6757d65b7d6417d627,
        0x7d60e7d5f47d5da7d5c17d5a77d58e7d5757d55b7d5427d5297d5107d4f77d4d,
        0xe7d4c67d4ad7d4947d47c7d4637d44b7d4327d41a7d4027d3ea7d3d27d3b97d3,
        0xa27d38a7d3727d35a7d3427d32b7d3137d2fc7d2e47d2cd7d2b57d29e7d2877d,
        0x2707d2597d2427d22b7d2147d1fd7d1e77d1d07d1b97d1a37d18c7d1767d1607,
        0xd1497d1337d11d7d1077d0f17d0db7d0c57d0af7d0997d0837d06e7d0587d043,
        0x7d02d7d0187d0027cfed7cfd87cfc37cfad7cf987cf837cf6e7cf597cf457cf3,
        0x07cf1b7cf067cef27cedd7cec97ceb47cea07ce8b7ce777ce637ce4f7ce3b7ce,
        0x277ce137cdff7cdeb7cdd77cdc37cdaf7cd9c7cd887cd757cd617cd4e7cd3a7c,
        0xd277cd147cd007cced7ccda7ccc77ccb47cca17cc8e7cc7b7cc687cc567cc437,
        0xcc307cc1e7cc0b7cbf97cbe67cbd47cbc17cbaf7cb9d7cb8b7cb797cb677cb54,
        0x7cb427cb317cb1f7cb0d7cafb7cae97cad87cac67cab47caa37ca917ca807ca6,
        0xf7ca5d7ca4c7ca3b7ca297ca187ca077c9f67c9e57c9d47c9c37c9b27c9a27c9,
        0x917c9807c96f7c95f7c94e7c93e7c92d7c91d7c90c7c8fc7c8ec7c8dc7c8cb7c,
        0x8bb7c8ab7c89b7c88b7c87b7c86b7c85b7c84c7c83c7c82c7c81c7c80d7c7fd7,
        0xc7ee7c7de7c7cf7c7bf7c7b07c7a07c7917c7827c7737c7647c7547c7457c736,
        0x7c7277c7187c70a7c6fb7c6ec7c6dd7c6cf7c6c07c6b17c6a37c6947c6867c67,
        0x77c6697c65a7c64c7c63e7c6307c6217c6137c6057c5f77c5e97c5db7c5cd7c5,
        0xbf7c5b17c5a47c5967c5887c57a7c56d7c55f7c5527c5447c5377c5297c51c7c,
        0x50f7c5017c4f47c4e77c4da7c4cc7c4bf7c4b27c4a57c4987c48b7c47f7c4727,
        0xc4657c4587c44b7c43f7c4327c4257c4197c40c7c4007c3f37c3e77c3db7c3ce,
        0x7c3c27c3b67c3aa7c39d7c3917c3857c3797c36d7c3617c3557c3497c33e7c33,
        0x27c3267c31a7c30f7c3037c2f77c2ec7c2e07c2d57c2c97c2be7c2b37c2a77c2,
        0x9c7c2917c2857c27a7c26f7c2647c2597c24e7c2437c2387c22d7c2227c2177c,
        0x20d7c2027c1f77c1ec7c1e27c1d77c1cd7c1c27c1b87c1ad7c1a37c1987c18e7,
        0xc1847c17a7c16f7c1657c15b7c1517c1477c13d7c1337c1297c11f7c1157c10b,
        0x7c1017c0f87c0ee7c0e47c0db7c0d17c0c77c0be7c0b47c0ab7c0a17c0987c08,
        0xf7c0857c07c7c0737c06a7c0617c0577c04e7c0457c03c7c0337c02a7c0217c0,
        0x197c0107c0077bffe7bff57bfed7bfe47bfdb7bfd37bfca7bfc27bfb97bfb17b,
        0xfa97bfa07bf987bf907bf877bf7f7bf777bf6f7bf677bf5f7bf577bf4f7bf477,
        0xbf3f7bf377bf2f7bf277bf207bf187bf107bf097bf017bef97bef27beea7bee3,
        0x7bedb7bed47becd7bec57bebe7beb77beb07bea87bea17be9a7be937be8c7be8,
        0x57be7e7be777be707be6a7be637be5c7be557be4f7be487be417be3b7be347be,
        0x2e7be277be217be1a7be147be0e7be077be017bdfb7bdf57bdee7bde87bde27b,
        0xddc7bdd67bdd07bdca7bdc47bdbf7bdb97bdb37bdad7bda87bda27bd9c7bd977,
        0xbd917bd8c7bd867bd817bd7b7bd767bd707bd6b7bd667bd617bd5c7bd567bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2e7bd2a7bd257bd207bd1b7bd177bd1,
        0x27bd0e7bd097bd047bd007bcfc7bcf77bcf37bcee7bcea7bce67bce27bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcba7bcb67bcb27bcae7bcab7b,
        0xca77bca37bca07bc9c7bc997bc957bc927bc8e7bc8b7bc887bc857bc817bc7e7,
        0xbc7b7bc787bc757bc727bc6f7bc6c7bc697bc667bc637bc607bc5e7bc5b7bc58,
        0x7bc557bc537bc507bc4e7bc4b7bc497bc467bc447bc427bc3f7bc3d7bc3b7bc3,
        0x97bc377bc357bc337bc307bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1b7bc1a7bc197bc177bc167bc147bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc057bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83bff83bfb83bf483be983bda83bc783bb183b9783b7a83b5a83b3583b0e83ae,
        0x383ab583a8483a5083a19839df839a28396283920838db838948384a837fe837,
        0xb08375f8370d836b8836628360a835b183555834f98349b8343b833da8337883,
        0x315832b18324c831e68317f83117830af8304682fdc82f7282f0782e9c82e308,
        0x2dc482d5882ceb82c7f82c1282ba582b3782aca82a5d829f08298282915828a8,
        0x8283b827ce82761826f4826888261b825af82544824d88246d82402823978232,
        0xd822c382259821f0821878211e820b68204e81fe681f7f81f1981eb281e4c81d,
        0xe781d8281d1d81cb981c5681bf281b8f81b2d81acb81a6a81a09819a88194881,
        0x8e8818898182a817cc8176e81710816b481657815fb8159f81544814e98148f8,
        0x1435813dc813838132b812d28127b81224811cd8117781121810cb8107681022,
        0x80fce80f7a80f2680ed480e8180e2f80ddd80d8c80d3b80ceb80c9b80c4b80bf,
        0xc80bad80b5e80b1080ac380a7580a28809dc8099080944808f8808ad80862808,
        0x18807ce807848073b806f2806aa806618061a805d28058b80544804fd804b780,
        0x4718042c803e7803a28035d80319802d5802928024e8020b801c980186801448,
        0x0103800c1800808003f7ffff7ffbe7ff7e7ff3f7feff7fec07fe827fe437fe05,
        0x7fdc77fd897fd4c7fd0e7fcd27fc957fc597fc1c7fbe17fba57fb6a7fb2f7faf,
        0x47fab97fa7f7fa457fa0b7f9d27f9987f95f7f9267f8ee7f8b57f87d7f8457f8,
        0x0e7f7d67f79f7f7687f7317f6fb7f6c57f68f7f6597f6237f5ee7f5b87f5847f,
        0x54f7f51a7f4e67f4b27f47e7f44a7f4177f3e37f3b07f37d7f34b7f3187f2e67,
        0xf2b47f2827f2507f21f7f1ed7f1bc7f18b7f15a7f12a7f0f97f0c97f0997f069,
        0x7f03a7f00a7efdb7efac7ef7d7ef4e7ef207eef17eec37ee957ee677ee397ee0,
        0xc7edde7edb17ed847ed577ed2a7ecfe7ecd17eca57ec797ec4d7ec217ebf67eb,
        0xca7eb9f7eb747eb497eb1e7eaf37eac97ea9f7ea747ea4a7ea207e9f67e9cd7e,
        0x9a37e97a7e9517e9287e8ff7e8d67e8ad7e8857e85d7e8347e80c7e7e47e7bd7,
        0xe7957e76d7e7467e71f7e6f87e6d17e6aa7e6837e65c7e6367e60f7e5e97e5c3,
        0x7e59d7e5777e5527e52c7e5077e4e17e4bc7e4977e4727e44d7e4287e4047e3d,
        0xf7e3bb7e3977e3727e34e7e32b7e3077e2e37e2c07e29c7e2797e2567e2327e2,
        0x0f7e1ed7e1ca7e1a77e1857e1627e1407e11e7e0fb7e0d97e0b87e0967e0747e,
        0x0537e0317e0107dfee7dfcd7dfac7df8b7df6a7df4a7df297df087dee87dec87,
        0xdea77de877de677de477de277de087dde87ddc87dda97dd8a7dd6a7dd4b7dd2c,
        0x7dd0d7dcee7dccf7dcb17dc927dc737dc557dc377dc187dbfa7dbdc7dbbe7dba,
        0x07db827db657db477db2a7db0c7daef7dad17dab47da977da7a7da5d7da407da,
        0x247da077d9ea7d9ce7d9b17d9957d9797d95d7d9417d9247d9097d8ed7d8d17d,
        0x8b57d89a7d87e7d8637d8477d82c7d8117d7f67d7db7d7c07d7a57d78a7d76f7,
        0xd7547d73a7d71f7d7057d6eb7d6d07d6b67d69c7d6827d6687d64e7d6347d61a,
        0x7d6017d5e77d5ce7d5b47d59b7d5817d5687d54f7d5367d51d7d5047d4eb7d4d,
        0x27d4b97d4a17d4887d46f7d4577d43f7d4267d40e7d3f67d3de7d3c67d3ad7d3,
        0x967d37e7d3667d34e7d3367d31f7d3077d2f07d2d87d2c17d2aa7d2937d27c7d,
        0x2647d24d7d2367d2207d2097d1f27d1db7d1c57d1ae7d1987d1817d16b7d1547,
        0xd13e7d1287d1127d0fc7d0e67d0d07d0ba7d0a47d08e7d0797d0637d04d7d038,
        0x7d0227d00d7cff87cfe27cfcd7cfb87cfa37cf8e7cf797cf647cf4f7cf3a7cf2,
        0x57cf117cefc7cee77ced37cebe7ceaa7ce967ce817ce6d7ce597ce457ce317ce,
        0x1d7ce097cdf57cde17cdcd7cdb97cda67cd927cd7e7cd6b7cd577cd447cd317c,
        0xd1d7cd0a7ccf77cce47ccd17ccbe7ccab7cc987cc857cc727cc5f7cc4c7cc3a7,
        0xcc277cc147cc027cbef7cbdd7cbcb7cbb87cba67cb947cb827cb707cb5d7cb4b,
        0x7cb3a7cb287cb167cb047caf27cae07cacf7cabd7caac7ca9a7ca897ca777ca6,
        0x67ca557ca437ca327ca217ca107c9ff7c9ee7c9dd7c9cc7c9bb7c9aa7c9997c9,
        0x887c9787c9677c9577c9467c9367c9257c9157c9047c8f47c8e47c8d47c8c37c,
        0x8b37c8a37c8937c8837c8737c8637c8537c8447c8347c8247c8147c8057c7f57,
        0xc7e67c7d67c7c77c7b77c7a87c7997c78a7c77a7c76b7c75c7c74d7c73e7c72f,
        0x7c7207c7117c7027c6f37c6e57c6d67c6c77c6b97c6aa7c69b7c68d7c67e7c67,
        0x07c6627c6537c6457c6377c6297c61a7c60c7c5fe7c5f07c5e27c5d47c5c67c5,
        0xb87c5ab7c59d7c58f7c5817c5747c5667c5587c54b7c53d7c5307c5237c5157c,
        0x5087c4fb7c4ed7c4e07c4d37c4c67c4b97c4ac7c49f7c4927c4857c4787c46b7,
        0xc45e7c4527c4457c4387c42c7c41f7c4137c4067c3fa7c3ed7c3e17c3d47c3c8,
        0x7c3bc7c3b07c3a47c3977c38b7c37f7c3737c3677c35b7c34f7c3437c3387c32,
        0xc7c3207c3147c3097c2fd7c2f27c2e67c2da7c2cf7c2c47c2b87c2ad7c2a27c2,
        0x967c28b7c2807c2757c26a7c25e7c2537c2487c23d7c2337c2287c21d7c2127c,
        0x2077c1fc7c1f27c1e77c1dc7c1d27c1c77c1bd7c1b27c1a87c19e7c1937c1897,
        0xc17f7c1747c16a7c1607c1567c14c7c1427c1387c12e7c1247c11a7c1107c106,
        0x7c0fd7c0f37c0e97c0df7c0d67c0cc7c0c37c0b97c0b07c0a67c09d7c0937c08,
        0xa7c0817c0777c06e7c0657c05c7c0537c04a7c0417c0387c02f7c0267c01d7c0,
        0x147c00b7c0037bffa7bff17bfe87bfe07bfd77bfcf7bfc67bfbe7bfb57bfad7b,
        0xfa47bf9c7bf947bf8c7bf837bf7b7bf737bf6b7bf637bf5b7bf537bf4b7bf437,
        0xbf3b7bf337bf2b7bf247bf1c7bf147bf0c7bf057befd7bef67beee7bee77bedf,
        0x7bed87bed07bec97bec27beba7beb37beac7bea57be9e7be977be907be897be8,
        0x27be7b7be747be6d7be667be5f7be597be527be4b7be457be3e7be377be317be,
        0x2a7be247be1d7be177be117be0a7be047bdfe7bdf87bdf27bdeb7bde57bddf7b,
        0xdd97bdd37bdcd7bdc77bdc27bdbc7bdb67bdb07bdaa7bda57bd9f7bd997bd947,
        0xbd8e7bd897bd837bd7e7bd797bd737bd6e7bd697bd637bd5e7bd597bd547bd4f,
        0x7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd277bd237bd1e7bd197bd147bd1,
        0x07bd0b7bd077bd027bcfe7bcf97bcf57bcf17bcec7bce87bce47bce07bcdb7bc,
        0xd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb87bcb47bcb07bcac7bca97b,
        0xca57bca27bc9e7bc9a7bc977bc947bc907bc8d7bc897bc867bc837bc807bc7d7,
        0xbc797bc767bc737bc707bc6d7bc6a7bc677bc657bc627bc5f7bc5c7bc597bc57,
        0x7bc547bc527bc4f7bc4d7bc4a7bc487bc457bc437bc417bc3e7bc3c7bc3a7bc3,
        0x87bc367bc347bc317bc307bc2e7bc2c7bc2a7bc287bc267bc247bc237bc217bc,
        0x1f7bc1e7bc1c7bc1b7bc197bc187bc167bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 239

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
        checkHeight grid (reachTick 207 239) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 239 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 239 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P239
