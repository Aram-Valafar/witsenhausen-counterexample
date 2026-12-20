import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857fb857ea857cf857a98577985740856fb856ae85657855f88558f8552,
        0x0854a98542a853a58531985288851f285157850b78501484f6d84ec284e1584d,
        0x6584cb284bfe84b4884a91849d88491f84865847ab846f0846358457a844bf84,
        0x4048434a84290841d78411f8406783fb183efb83e4683d9283cdf83c2d83b7d8,
        0x3acd83a1f83972838c78381c83773836cb836248357f834db8343983397832f7,
        0x83258831bb8311f8308482fea82f5282ebb82e2582d9182cfe82c6c82bdb82b4,
        0xb82abd82a30829a4829198288f828068277f826f982673825ef8256c824ea824,
        0x69823e98236b822ed82270821f482179820ff820868200e81f9781f2181eac81,
        0xe3781dc481d5181ce081c6f81bff81b9081b2181ab481a47819db81970819068,
        0x189c81833817cb81764816fd8169781632815cd8156a81506814a481442813e1,
        0x8138181321812c28126381205811a88114b810ef810948103980fde80f8580f2,
        0xc80ed380e7b80e2380dcc80d7680d2080ccb80c7680c2280bce80b7b80b2880a,
        0xd680a8480a32809e28099180941808f2808a38085480806807b98076b8071f80,
        0x6d2806868063b805f0805a58055b80511804c88047f80436803ee803a68035f8,
        0x0318802d18028b80245801ff801ba8017580131800ed800a980065800227ffdf,
        0x7ff9d7ff5b7ff197fed87fe977fe567fe157fdd57fd957fd567fd177fcd87fc9,
        0x97fc5b7fc1d7fbdf7fba27fb657fb287faeb7faaf7fa737fa377f9fc7f9c17f9,
        0x867f94b7f9117f8d77f89d7f8637f82a7f7f17f7b87f7807f7487f7107f6d87f,
        0x6a07f6697f6327f5fb7f5c57f58e7f5587f5227f4ed7f4b77f4827f44d7f4197,
        0xf3e47f3b07f37c7f3487f3147f2e17f2ae7f27b7f2487f2157f1e37f1b17f17f,
        0x7f14d7f11c7f0ea7f0b97f0887f0587f0277eff77efc77ef977ef677ef377ef0,
        0x87eed97eeaa7ee7b7ee4c7ee1e7edef7edc17ed937ed667ed387ed0b7ecdd7ec,
        0xb07ec837ec577ec2a7ebfe7ebd27eba67eb7a7eb4e7eb227eaf77eacc7eaa17e,
        0xa767ea4b7ea207e9f67e9cc7e9a17e9777e94e7e9247e8fa7e8d17e8a87e87f7,
        0xe8567e82d7e8047e7dc7e7b37e78b7e7637e73b7e7137e6ec7e6c47e69d7e676,
        0x7e64f7e6287e6017e5da7e5b37e58d7e5677e5417e51a7e4f57e4cf7e4a97e48,
        0x47e45e7e4397e4147e3ef7e3ca7e3a57e3817e35c7e3387e3137e2ef7e2cb7e2,
        0xa77e2837e2607e23c7e2197e1f57e1d27e1af7e18c7e1697e1467e1247e1017e,
        0x0df7e0bd7e09a7e0787e0567e0347e0137dff17dfcf7dfae7df8d7df6b7df4a7,
        0xdf297df087dee87dec77dea67de867de657de457de257de057dde57ddc57dda5,
        0x7dd867dd667dd467dd277dd087dce97dcc97dcaa7dc8c7dc6d7dc4e7dc2f7dc1,
        0x17dbf27dbd47dbb67db987db7a7db5c7db3e7db207db027dae57dac77daaa7da,
        0x8c7da6f7da527da357da187d9fb7d9de7d9c17d9a57d9887d96c7d94f7d9337d,
        0x9177d8fb7d8df7d8c37d8a77d88b7d86f7d8537d8387d81c7d8017d7e67d7ca7,
        0xd7af7d7947d7797d75e7d7437d7297d70e7d6f37d6d97d6be7d6a47d68a7d670,
        0x7d6557d63b7d6217d6077d5ee7d5d47d5ba7d5a07d5877d56d7d5547d53b7d52,
        0x17d5087d4ef7d4d67d4bd7d4a47d48b7d4737d45a7d4417d4297d4107d3f87d3,
        0xe07d3c77d3af7d3977d37f7d3677d34f7d3377d3207d3087d2f07d2d97d2c17d,
        0x2aa7d2927d27b7d2647d24d7d2357d21e7d2077d1f07d1da7d1c37d1ac7d1957,
        0xd17f7d1687d1527d13b7d1257d10f7d0f97d0e27d0cc7d0b67d0a07d08a7d075,
        0x7d05f7d0497d0337d01e7d0087cff37cfdd7cfc87cfb37cf9e7cf887cf737cf5,
        0xe7cf497cf347cf1f7cf0b7cef67cee17cecc7ceb87cea37ce8f7ce7a7ce667ce,
        0x527ce3d7ce297ce157ce017cded7cdd97cdc57cdb17cd9e7cd8a7cd767cd627c,
        0xd4f7cd3b7cd287cd157cd017ccee7ccdb7ccc77ccb47cca17cc8e7cc7b7cc687,
        0xcc557cc437cc307cc1d7cc0a7cbf87cbe57cbd37cbc07cbae7cb9c7cb897cb77,
        0x7cb657cb537cb417cb2f7cb1d7cb0b7caf97cae77cad57cac37cab27caa07ca8,
        0xf7ca7d7ca6c7ca5a7ca497ca377ca267ca157ca047c9f37c9e17c9d07c9bf7c9,
        0xae7c99e7c98d7c97c7c96b7c95b7c94a7c9397c9297c9187c9087c8f77c8e77c,
        0x8d77c8c67c8b67c8a67c8967c8867c8767c8667c8567c8467c8367c8267c8177,
        0xc8077c7f77c7e87c7d87c7c87c7b97c7aa7c79a7c78b7c77b7c76c7c75d7c74e,
        0x7c73f7c7307c7217c7127c7037c6f47c6e57c6d67c6c77c6b97c6aa7c69b7c68,
        0xd7c67e7c6707c6617c6537c6457c6367c6287c61a7c60c7c5fd7c5ef7c5e17c5,
        0xd37c5c57c5b77c5a97c59c7c58e7c5807c5727c5657c5577c5497c53c7c52e7c,
        0x5217c5137c5067c4f97c4eb7c4de7c4d17c4c47c4b77c4aa7c49c7c48f7c4837,
        0xc4767c4697c45c7c44f7c4427c4367c4297c41c7c4107c4037c3f77c3ea7c3de,
        0x7c3d17c3c57c3b97c3ac7c3a07c3947c3887c37c7c3707c3647c3587c34c7c34,
        0x07c3347c3287c31c7c3117c3057c2f97c2ee7c2e27c2d67c2cb7c2bf7c2b47c2,
        0xa97c29d7c2927c2877c27b7c2707c2657c25a7c24f7c2447c2397c22e7c2237c,
        0x2187c20d7c2037c1f87c1ed7c1e27c1d87c1cd7c1c37c1b87c1ad7c1a37c1997,
        0xc18e7c1847c17a7c16f7c1657c15b7c1517c1477c13d7c1337c1297c11f7c115,
        0x7c10b7c1017c0f77c0ed7c0e47c0da7c0d07c0c77c0bd7c0b47c0aa7c0a17c09,
        0x77c08e7c0847c07b7c0727c0697c05f7c0567c04d7c0447c03b7c0327c0297c0,
        0x207c0177c00e7c0067bffd7bff47bfeb7bfe37bfda7bfd17bfc97bfc07bfb87b,
        0xfaf7bfa77bf9f7bf967bf8e7bf867bf7d7bf757bf6d7bf657bf5d7bf557bf4d7,
        0xbf457bf3d7bf357bf2d7bf257bf1e7bf167bf0e7bf067beff7bef77bef07bee8,
        0x7bee17bed97bed27beca7bec37bebc7beb47bead7bea67be9f7be987be917be8,
        0xa7be837be7c7be757be6e7be677be607be597be537be4c7be457be3f7be387be,
        0x317be2b7be247be1e7be187be117be0b7be057bdfe7bdf87bdf27bdec7bde67b,
        0xde07bdd97bdd37bdce7bdc87bdc27bdbc7bdb67bdb07bdaa7bda57bd9f7bd997,
        0xbd947bd8e7bd897bd837bd7e7bd787bd737bd6e7bd687bd637bd5e7bd597bd54,
        0x7bd4e7bd497bd447bd3f7bd3a7bd357bd317bd2c7bd277bd227bd1d7bd197bd1,
        0x47bd0f7bd0b7bd067bd027bcfd7bcf97bcf47bcf07bcec7bce77bce37bcdf7bc,
        0xdb7bcd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb37bcaf7bcac7b,
        0xca87bca47bca17bc9d7bc9a7bc967bc937bc8f7bc8c7bc897bc857bc827bc7f7,
        0xbc7c7bc797bc767bc727bc6f7bc6c7bc6a7bc677bc647bc617bc5e7bc5b7bc59,
        0x7bc567bc537bc517bc4e7bc4c7bc497bc477bc457bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc267bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0f7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fd857f2857dd857bc857918575c8571d856d48568285627855c385557854e,
        0x485469853e78535f852d08523d851a4851078506584fc084f1784e6b84dbc84d,
        0x0b84c5884ba384aec84a348497b848c2848078474d84692845d78451c8446184,
        0x3a7842ed842338417a840c38400b83f5583ea083deb83d3883c8683bd583b248,
        0x3a76839c88391c83871837c78371e83677835d18352d83489833e783347832a7,
        0x832098316c830d18303782f9e82f0682e7082ddb82d4782cb482c2382b9382b0,
        0x482a76829e98295e828d48284a827c28273c826b682631825ad8252b824aa824,
        0x29823aa8232b822ae82232821b68213c820c28204a81fd381f5c81ee681e7181,
        0xdfd81d8a81d1881ca781c3781bc781b5881aea81a7d81a11819a58193b818d18,
        0x1867817ff8179781730816ca81664815ff8159b81538814d58147381411813b1,
        0x81351812f18129281234811d6811798111d810c1810668100b80fb180f5880ef,
        0xf80ea780e4f80df880da180d4b80cf580ca080c4c80bf880ba480b5180aff80a,
        0xac80a5b80a0a809b98096980919808ca8087b8082d807df8079280745806f880,
        0x6ac8066180615805cb8058080536804ed804a38045b80412803ca803828033b8,
        0x02f4802ae8026880222801dd80198801538010f800cb8008780044800017ffbe,
        0x7ff7c7ff3a7fef87feb77fe767fe367fdf57fdb57fd767fd367fcf77fcb87fc7,
        0xa7fc3c7fbfe7fbc07fb837fb467fb097facd7fa917fa557fa1a7f9de7f9a37f9,
        0x687f92e7f8f47f8ba7f8807f8477f80e7f7d57f79c7f7647f72c7f6f47f6bc7f,
        0x6857f64d7f6177f5e07f5a97f5737f53d7f5087f4d27f49d7f4687f4337f3fe7,
        0xf3ca7f3967f3627f32e7f2fb7f2c77f2947f2617f22f7f1fc7f1ca7f1987f166,
        0x7f1357f1037f0d27f0a17f0707f03f7f00f7efdf7efaf7ef7f7ef4f7ef207eef,
        0x07eec17ee927ee647ee357ee077edd87edaa7ed7d7ed4f7ed217ecf47ecc77ec,
        0x9a7ec6d7ec407ec147ebe87ebbc7eb907eb647eb387eb0d7eae17eab67ea8b7e,
        0xa607ea367ea0b7e9e17e9b67e98c7e9637e9397e90f7e8e67e8bc7e8937e86a7,
        0xe8417e8197e7f07e7c87e79f7e7777e74f7e7277e7007e6d87e6b17e6897e662,
        0x7e63b7e6147e5ed7e5c77e5a07e57a7e5547e52d7e5087e4e27e4bc7e4967e47,
        0x17e44c7e4267e4017e3dc7e3b87e3937e36e7e34a7e3257e3017e2dd7e2b97e2,
        0x957e2727e24e7e22a7e2077e1e47e1c17e19e7e17b7e1587e1357e1137e0f07e,
        0x0ce7e0ab7e0897e0677e0457e0247e0027dfe07dfbf7df9d7df7c7df5b7df3a7,
        0xdf197def87ded77deb77de967de767de557de357de157ddf57ddd57ddb57dd95,
        0x7dd767dd567dd377dd177dcf87dcd97dcba7dc9b7dc7c7dc5d7dc3f7dc207dc0,
        0x27dbe37dbc57dba77db897db6b7db4d7db2f7db117daf37dad67dab87da9b7da,
        0x7e7da607da437da267da097d9ec7d9d07d9b37d9967d97a7d95d7d9417d9257d,
        0x9097d8ed7d8d17d8b57d8997d87d7d8617d8467d82a7d80f7d7f37d7d87d7bd7,
        0xd7a27d7877d76c7d7517d7367d71b7d7017d6e67d6cc7d6b17d6977d67d7d662,
        0x7d6487d62e7d6147d5fa7d5e17d5c77d5ad7d5947d57a7d5617d5477d52e7d51,
        0x57d4fc7d4e37d4ca7d4b17d4987d47f7d4667d44e7d4357d41d7d4047d3ec7d3,
        0xd47d3bb7d3a37d38b7d3737d35b7d3437d32b7d3147d2fc7d2e47d2cd7d2b57d,
        0x29e7d2877d26f7d2587d2417d22a7d2137d1fc7d1e57d1ce7d1b77d1a17d18a7,
        0xd1747d15d7d1477d1307d11a7d1047d0ee7d0d77d0c17d0ab7d0957d0807d06a,
        0x7d0547d03e7d0297d0137cffe7cfe87cfd37cfbd7cfa87cf937cf7e7cf697cf5,
        0x47cf3f7cf2a7cf157cf007ceeb7ced77cec27ceae7ce997ce857ce707ce5c7ce,
        0x487ce337ce1f7ce0b7cdf77cde37cdcf7cdbb7cda77cd947cd807cd6c7cd597c,
        0xd457cd327cd1e7cd0b7ccf77cce47ccd17ccbe7ccab7cc987cc857cc727cc5f7,
        0xcc4c7cc397cc267cc147cc017cbef7cbdc7cbca7cbb77cba57cb927cb807cb6e,
        0x7cb5c7cb4a7cb387cb267cb147cb027caf07cade7cacc7cabb7caa97ca977ca8,
        0x67ca747ca637ca517ca407ca2f7ca1d7ca0c7c9fb7c9ea7c9d97c9c87c9b77c9,
        0xa67c9957c9847c9747c9637c9527c9427c9317c9207c9107c9007c8ef7c8df7c,
        0x8cf7c8be7c8ae7c89e7c88e7c87e7c86e7c85e7c84e7c83e7c82e7c81e7c80f7,
        0xc7ff7c7ef7c7e07c7d07c7c17c7b17c7a27c7927c7837c7747c7657c7557c746,
        0x7c7377c7287c7197c70a7c6fb7c6ec7c6de7c6cf7c6c07c6b17c6a37c6947c68,
        0x67c6777c6697c65a7c64c7c63d7c62f7c6217c6137c6047c5f67c5e87c5da7c5,
        0xcc7c5be7c5b07c5a27c5957c5877c5797c56b7c55e7c5507c5437c5357c5287c,
        0x51a7c50d7c4ff7c4f27c4e57c4d87c4ca7c4bd7c4b07c4a37c4967c4897c47c7,
        0xc46f7c4627c4557c4497c43c7c42f7c4237c4167c4097c3fd7c3f07c3e47c3d8,
        0x7c3cb7c3bf7c3b37c3a67c39a7c38e7c3827c3767c36a7c35e7c3527c3467c33,
        0xa7c32e7c3227c3167c30b7c2ff7c2f37c2e87c2dc7c2d17c2c57c2ba7c2ae7c2,
        0xa37c2987c28c7c2817c2767c26b7c2607c2547c2497c23e7c2337c2297c21e7c,
        0x2137c2087c1fd7c1f27c1e87c1dd7c1d27c1c87c1bd7c1b37c1a87c19e7c1937,
        0xc1897c17f7c1747c16a7c1607c1567c14c7c1427c1387c12e7c1247c11a7c110,
        0x7c1067c0fc7c0f27c0e97c0df7c0d57c0cc7c0c27c0b87c0af7c0a57c09c7c09,
        0x37c0897c0807c0777c06d7c0647c05b7c0527c0497c0407c0377c02e7c0257c0,
        0x1c7c0137c00a7c0017bff87bff07bfe77bfde7bfd67bfcd7bfc57bfbc7bfb47b,
        0xfab7bfa37bf9a7bf927bf8a7bf827bf797bf717bf697bf617bf597bf517bf497,
        0xbf417bf397bf317bf297bf217bf1a7bf127bf0a7bf037befb7bef37beec7bee4,
        0x7bedd7bed57bece7bec77bebf7beb87beb17beaa7bea27be9b7be947be8d7be8,
        0x67be7f7be787be717be6a7be647be5d7be567be4f7be497be427be3b7be357be,
        0x2e7be287be217be1b7be147be0e7be087be017bdfb7bdf57bdef7bde97bde37b,
        0xddd7bdd67bdd17bdcb7bdc57bdbf7bdb97bdb37bdad7bda87bda27bd9c7bd977,
        0xbd917bd8c7bd867bd817bd7b7bd767bd707bd6b7bd667bd617bd5b7bd567bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2e7bd297bd257bd207bd1b7bd167bd1,
        0x27bd0d7bd097bd047bcff7bcfb7bcf77bcf27bcee7bcea7bce57bce17bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb17bcae7bcaa7b,
        0xca67bca37bc9f7bc9b7bc987bc957bc917bc8e7bc8a7bc877bc847bc817bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc607bc5d7bc5a7bc57,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 246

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
        checkHeight grid (reachTick 207 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P246
