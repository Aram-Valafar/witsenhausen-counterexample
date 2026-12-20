import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bf486bd186b9686b4586ade86a64869d58693586884867c4866f68661,
        0xd865388644a8635386256861538604b85f4085e3085d2085c0e85afb859e7858,
        0xd4857c2856b0855a085491853848527a851728506b84f6884e6784d6984c6d84,
        0xb7484a7e8498b8489b847ad846c3845db844f68441484335842588417e840a78,
        0x3fd283f0083e3183d6483c9a83bd283b0c83a4983988838ca8380e837548369c,
        0x835e68353283481833d18332483278831ce831278308182fdc82f3a82e9982df,
        0xa82d5d82cc282c2782b8f82af882a63829cf8293d828ac8281c8278e82702826,
        0x76825ec82564824dc82456823d18234e822cb8224a821ca8214b820cd8205081,
        0xfd581f5a81ee181e6881df181d7a81d0581c9081c1d81baa81b3981ac881a588,
        0x19e98197b8190e818a281836817cb81762816f88169081629815c28155c814f7,
        0x814938142f813cc8136a81308812a781247811e7811888112a810cd810708101,
        0x480fb880f5d80f0280ea980e4f80df780d9f80d4780cf080c9a80c4480bef80b,
        0x9a80b4680af280a9f80a4c809fa809a98095780907808b78086780818807c980,
        0x77b8072d806e08069380646805fa805af8056380519804ce804858043b803f28,
        0x03a98036180319802d28028b80244801fe801b8801728012d800e8800a480060,
        0x8001c7ffd97ff967ff537ff117fecf7fe8d7fe4c7fe0b7fdca7fd8a7fd4a7fd0,
        0xa7fccb7fc8c7fc4d7fc0f7fbd07fb937fb557fb187fadb7fa9e7fa627fa267f9,
        0xea7f9ae7f9737f9387f8fe7f8c37f8897f84f7f8157f7dc7f7a37f76a7f7327f,
        0x6f97f6c17f68a7f6527f61b7f5e47f5ad7f5767f5407f50a7f4d47f49e7f4697,
        0xf4347f3ff7f3ca7f3967f3617f32d7f2fa7f2c67f2937f2607f22d7f1fa7f1c7,
        0x7f1957f1637f1317f0ff7f0ce7f09d7f06c7f03b7f00a7efd97efa97ef797ef4,
        0x97ef197eeea7eebb7ee8b7ee5d7ee2e7edff7edd17eda37ed757ed477ed197ec,
        0xeb7ecbe7ec917ec647ec377ec0b7ebde7ebb27eb867eb5a7eb2e7eb027ead77e,
        0xaab7ea807ea557ea2a7ea007e9d57e9ab7e9817e9577e92d7e9037e8d97e8b07,
        0xe8877e85e7e8357e80c7e7e37e7ba7e7927e76a7e7427e71a7e6f27e6ca7e6a3,
        0x7e67b7e6547e62d7e6067e5df7e5b87e5927e56b7e5457e51f7e4f97e4d37e4a,
        0xd7e4877e4627e43c7e4177e3f27e3cd7e3a87e3837e35e7e33a7e3157e2f17e2,
        0xcd7e2a97e2857e2617e23e7e21a7e1f77e1d37e1b07e18d7e16a7e1477e1247e,
        0x1027e0df7e0bd7e09a7e0787e0567e0347e0127dff17dfcf7dfad7df8c7df6b7,
        0xdf497df287df077dee67dec67dea57de847de647de437de237de037dde37ddc3,
        0x7dda37dd837dd647dd447dd257dd057dce67dcc77dca87dc897dc6a7dc4b7dc2,
        0xc7dc0e7dbef7dbd17dbb27db947db767db587db3a7db1c7dafe7dae17dac37da,
        0xa67da887da6b7da4e7da317da147d9f77d9da7d9bd7d9a07d9847d9677d94b7d,
        0x92e7d9127d8f67d8da7d8be7d8a27d8867d86a7d84e7d8337d8177d7fc7d7e07,
        0xd7c57d7aa7d78f7d7747d7597d73e7d7237d7087d6ee7d6d37d6b97d69e7d684,
        0x7d66a7d64f7d6357d61b7d6017d5e77d5ce7d5b47d59a7d5817d5677d54e7d53,
        0x47d51b7d5027d4e97d4d07d4b77d49e7d4857d46c7d4537d43b7d4227d40a7d3,
        0xf17d3d97d3c07d3a87d3907d3787d3607d3487d3307d3187d3017d2e97d2d17d,
        0x2ba7d2a27d28b7d2747d25c7d2457d22e7d2177d2007d1e97d1d27d1bb7d1a57,
        0xd18e7d1777d1617d14a7d1347d11d7d1077d0f17d0db7d0c57d0af7d0997d083,
        0x7d06d7d0577d0417d02c7d0167d0007cfeb7cfd57cfc07cfab7cf957cf807cf6,
        0xb7cf567cf417cf2c7cf177cf027ceee7ced97cec47ceb07ce9b7ce877ce727ce,
        0x5e7ce497ce357ce217ce0d7cdf97cde57cdd17cdbd7cda97cd957cd817cd6e7c,
        0xd5a7cd467cd337cd1f7cd0c7ccf97cce57ccd27ccbf7ccac7cc997cc867cc737,
        0xcc607cc4d7cc3a7cc277cc157cc027cbef7cbdd7cbca7cbb87cba57cb937cb81,
        0x7cb6e7cb5c7cb4a7cb387cb267cb147cb027caf07cade7cacd7cabb7caa97ca9,
        0x77ca867ca747ca637ca517ca407ca2f7ca1d7ca0c7c9fb7c9ea7c9d97c9c87c9,
        0xb77c9a67c9957c9847c9737c9637c9527c9417c9317c9207c9107c8ff7c8ef7c,
        0x8de7c8ce7c8be7c8ad7c89d7c88d7c87d7c86d7c85d7c84d7c83d7c82d7c81e7,
        0xc80e7c7fe7c7ee7c7df7c7cf7c7c07c7b07c7a17c7917c7827c7737c7647c754,
        0x7c7457c7367c7277c7187c7097c6fa7c6eb7c6dc7c6ce7c6bf7c6b07c6a17c69,
        0x37c6847c6767c6677c6597c64a7c63c7c62e7c61f7c6117c6037c5f57c5e77c5,
        0xd97c5cb7c5bd7c5af7c5a17c5937c5857c5787c56a7c55c7c54f7c5417c5337c,
        0x5267c5187c50b7c4fe7c4f07c4e37c4d67c4c97c4bb7c4ae7c4a17c4947c4877,
        0xc47a7c46d7c4607c4547c4477c43a7c42d7c4217c4147c4087c3fb7c3ee7c3e2,
        0x7c3d67c3c97c3bd7c3b17c3a47c3987c38c7c3807c3747c3687c35c7c3507c34,
        0x47c3387c32c7c3207c3147c3097c2fd7c2f17c2e67c2da7c2cf7c2c37c2b87c2,
        0xac7c2a17c2967c28a7c27f7c2747c2697c25d7c2527c2477c23c7c2317c2267c,
        0x21b7c2117c2067c1fb7c1f07c1e57c1db7c1d07c1c67c1bb7c1b07c1a67c19c7,
        0xc1917c1877c17c7c1727c1687c15e7c1547c1497c13f7c1357c12b7c1217c117,
        0x7c10d7c1047c0fa7c0f07c0e67c0dd7c0d37c0c97c0c07c0b67c0ad7c0a37c09,
        0xa7c0907c0877c07d7c0747c06b7c0627c0597c04f7c0467c03d7c0347c02b7c0,
        0x227c0197c0107c0087bfff7bff67bfed7bfe57bfdc7bfd37bfcb7bfc27bfba7b,
        0xfb17bfa97bfa07bf987bf907bf877bf7f7bf777bf6f7bf677bf5f7bf577bf4e7,
        0xbf477bf3f7bf377bf2f7bf277bf1f7bf177bf107bf087bf007bef97bef17beea,
        0x7bee27bedb7bed37becc7bec47bebd7beb67beaf7bea77bea07be997be927be8,
        0xb7be847be7d7be767be6f7be687be617be5b7be547be4d7be467be407be397be,
        0x337be2c7be267be1f7be197be127be0c7be067bdff7bdf97bdf37bded7bde77b,
        0xde07bdda7bdd47bdce7bdc87bdc37bdbd7bdb77bdb17bdab7bda67bda07bd9a7,
        0xbd957bd8f7bd8a7bd847bd7f7bd797bd747bd6e7bd697bd647bd5f7bd597bd54,
        0x7bd4f7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd277bd237bd1e7bd197bd1,
        0x57bd107bd0b7bd077bd027bcfe7bcf97bcf57bcf17bcec7bce87bce47bcdf7bc,
        0xdb7bcd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb47bcb07bcac7b,
        0xca87bca57bca17bc9e7bc9a7bc977bc937bc907bc8c7bc897bc867bc827bc7f7,
        0xbc7c7bc797bc767bc737bc707bc6d7bc6a7bc677bc647bc617bc5e7bc5c7bc59,
        0x7bc567bc547bc517bc4e7bc4c7bc497bc477bc457bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc267bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0f7bc0d7bc0c7bc0b7bc0a7bc0a7bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bfa86be286bb386b6d86b1186aa186a1c86984868dc868248675c86688865a,
        0xa864c0863cd862d3861d3860ce85fc485eb785da785c9685b8385a708595c858,
        0x4a85738856278551785409852fe851f4850ed84fe984ee684de684cea84bef84,
        0xaf884a048491284823847378464e8456884484843a3842c5841ea841128403c8,
        0x3f6883e9883dca83cfe83c3583b6e83aaa839e8839288386b837b0836f783640,
        0x8358c834d9834288337a832cd832238317a830d38302e82f8b82ee982e4982da,
        0xb82d0f82c7482bdb82b4382aad82a1982986828f482864827d582748826bc826,
        0x31825a88252082499824138238f8230c8228a8220a8218a8210c8208e8201281,
        0xf9781f1d81ea481e2c81db581d3f81cca81c5681be381b7181b0081a9081a208,
        0x19b281944818d78186c81801817968172d816c48165c815f58158f81529814c5,
        0x81461813fd8139b81339812d78127781217811b881159810fb8109e8104280fe,
        0x680f8a80f2f80ed580e7c80e2380dca80d7380d1c80cc580c6f80c1980bc480b,
        0x7080b1c80ac880a7580a23809d1809808092f808df8088f8083f807f0807a280,
        0x75480706806b98066c80620805d4805898053e804f4804a98046080417803ce8,
        0x03858033d802f6802ae8026780221801db80195801508010b800c6800828003e,
        0x7fffa7ffb77ff747ff327fef07feae7fe6c7fe2b7fdea7fdaa7fd6a7fd2a7fce,
        0xa7fcab7fc6c7fc2e7fbef7fbb17fb747fb367faf97fabc7fa807fa447fa087f9,
        0xcc7f9917f9567f91b7f8e07f8a67f86c7f8327f7f97f7c07f7877f74e7f7157f,
        0x6dd7f6a57f66e7f6367f5ff7f5c87f5917f55b7f5257f4ef7f4b97f4847f44e7,
        0xf4197f3e47f3b07f37c7f3477f3137f2e07f2ac7f2797f2467f2137f1e17f1ae,
        0x7f17c7f14a7f1187f0e77f0b57f0847f0537f0227eff27efc17ef917ef617ef3,
        0x17ef027eed27eea37ee747ee457ee167ede87edba7ed8b7ed5e7ed307ed027ec,
        0xd57eca87ec7a7ec4e7ec217ebf47ebc87eb9c7eb707eb447eb187eaec7eac17e,
        0xa967ea6b7ea407ea157e9ea7e9c07e9967e96c7e9427e9187e8ee7e8c57e89b7,
        0xe8727e8497e8207e7f77e7cf7e7a67e77e7e7567e72e7e7067e6de7e6b67e68f,
        0x7e6687e6407e6197e5f27e5cc7e5a57e57e7e5587e5327e50c7e4e67e4c07e49,
        0xa7e4747e44f7e42a7e4047e3df7e3ba7e3957e3717e34c7e3287e3037e2df7e2,
        0xbb7e2977e2737e24f7e22c7e2087e1e57e1c27e19e7e17b7e1587e1367e1137e,
        0x0f07e0ce7e0ac7e0897e0677e0457e0237e0017dfe07dfbe7df9d7df7b7df5a7,
        0xdf397df187def77ded67deb57de957de747de547de337de137ddf37ddd37ddb3,
        0x7dd937dd737dd547dd347dd157dcf67dcd67dcb77dc987dc797dc5a7dc3c7dc1,
        0xd7dbfe7dbe07dbc27dba37db857db677db497db2b7db0d7daf07dad27dab47da,
        0x977da7a7da5c7da3f7da227da057d9e87d9cb7d9af7d9927d9757d9597d93c7d,
        0x9207d9047d8e87d8cc7d8b07d8947d8787d85c7d8407d8257d8097d7ee7d7d37,
        0xd7b77d79c7d7817d7667d74b7d7307d7167d6fb7d6e07d6c67d6ab7d6917d677,
        0x7d65c7d6427d6287d60e7d5f47d5da7d5c17d5a77d58d7d5747d55a7d5417d52,
        0x87d50e7d4f57d4dc7d4c37d4aa7d4917d4787d4607d4477d42e7d4167d3fd7d3,
        0xe57d3cd7d3b47d39c7d3847d36c7d3547d33c7d3247d30c7d2f57d2dd7d2c67d,
        0x2ae7d2977d27f7d2687d2517d23a7d2227d20b7d1f47d1de7d1c77d1b07d1997,
        0xd1837d16c7d1557d13f7d1297d1127d0fc7d0e67d0d07d0ba7d0a47d08e7d078,
        0x7d0627d04c7d0367d0217d00b7cff67cfe07cfcb7cfb57cfa07cf8b7cf767cf6,
        0x17cf4c7cf377cf227cf0d7cef87cee37cecf7ceba7cea57ce917ce7c7ce687ce,
        0x547ce3f7ce2b7ce177ce037cdef7cddb7cdc77cdb37cd9f7cd8b7cd787cd647c,
        0xd507cd3d7cd297cd167cd027ccef7ccdc7ccc97ccb57cca27cc8f7cc7c7cc697,
        0xcc567cc437cc317cc1e7cc0b7cbf97cbe67cbd37cbc17cbaf7cb9c7cb8a7cb78,
        0x7cb657cb537cb417cb2f7cb1d7cb0b7caf97cae77cad57cac47cab27caa07ca8,
        0xf7ca7d7ca6c7ca5a7ca497ca377ca267ca157ca047c9f27c9e17c9d07c9bf7c9,
        0xae7c99d7c98c7c97c7c96b7c95a7c94a7c9397c9287c9187c9077c8f77c8e67c,
        0x8d67c8c67c8b67c8a57c8957c8857c8757c8657c8557c8457c8357c8267c8167,
        0xc8067c7f67c7e77c7d77c7c87c7b87c7a97c7997c78a7c77b7c76b7c75c7c74d,
        0x7c73e7c72f7c7207c7117c7027c6f37c6e47c6d57c6c67c6b77c6a97c69a7c68,
        0xc7c67d7c66e7c6607c6527c6437c6357c6277c6187c60a7c5fc7c5ee7c5e07c5,
        0xd27c5c47c5b67c5a87c59a7c58c7c57e7c5717c5637c5557c5487c53a7c52d7c,
        0x51f7c5127c5047c4f77c4ea7c4dc7c4cf7c4c27c4b57c4a87c49b7c48e7c4817,
        0xc4747c4677c45a7c44d7c4407c4347c4277c41a7c40e7c4017c3f57c3e87c3dc,
        0x7c3cf7c3c37c3b77c3aa7c39e7c3927c3867c37a7c36e7c3627c3567c34a7c33,
        0xe7c3327c3267c31a7c30f7c3037c2f77c2ec7c2e07c2d47c2c97c2bd7c2b27c2,
        0xa77c29b7c2907c2857c2797c26e7c2637c2587c24d7c2427c2377c22c7c2217c,
        0x2167c20b7c2007c1f67c1eb7c1e07c1d57c1cb7c1c07c1b67c1ab7c1a17c1967,
        0xc18c7c1827c1777c16d7c1637c1597c14e7c1447c13a7c1307c1267c11c7c112,
        0x7c1097c0ff7c0f57c0eb7c0e17c0d87c0ce7c0c47c0bb7c0b17c0a87c09e7c09,
        0x57c08b7c0827c0797c0707c0667c05d7c0547c04b7c0427c0397c0307c0277c0,
        0x1e7c0157c00c7c0037bffa7bff27bfe97bfe07bfd87bfcf7bfc67bfbe7bfb57b,
        0xfad7bfa57bf9c7bf947bf8c7bf837bf7b7bf737bf6b7bf637bf5b7bf527bf4a7,
        0xbf437bf3b7bf337bf2b7bf237bf1b7bf147bf0c7bf047befd7bef57beed7bee6,
        0x7bede7bed77becf7bec87bec17beb97beb27beab7bea47be9d7be967be8e7be8,
        0x77be807be797be737be6c7be657be5e7be577be507be4a7be437be3c7be367be,
        0x2f7be297be227be1c7be157be0f7be097be027bdfc7bdf67bdf07bdea7bde47b,
        0xddd7bdd77bdd17bdcb7bdc67bdc07bdba7bdb47bdae7bda87bda37bd9d7bd977,
        0xbd927bd8c7bd877bd817bd7c7bd767bd717bd6c7bd667bd617bd5c7bd577bd52,
        0x7bd4d7bd477bd427bd3d7bd397bd347bd2f7bd2a7bd257bd207bd1c7bd177bd1,
        0x27bd0e7bd097bd047bd007bcfc7bcf77bcf37bcee7bcea7bce67bce27bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb27bcae7bcaa7b,
        0xca77bca37bc9f7bc9c7bc987bc957bc917bc8e7bc8b7bc877bc847bc817bc7e7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc637bc607bc5d7bc5a7bc58,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3d7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 251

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
        checkHeight grid (reachTick 207 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P251
