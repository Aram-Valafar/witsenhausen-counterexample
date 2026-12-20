import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fe837fa837f2837e6837d8837c7837b28379a8378083762837418371,
        0xe836f7836ce836a283673836428360f835d8835a08356583527834e8834a6834,
        0x628341d833d58338c83340832f3832a58325583203831b08315b83105830af83,
        0x05682ffd82fa382f4782eeb82e8e82e3082dd182d7282d1282cb182c4f82bed8,
        0x2b8b82b2882ac582a62829fe8299a82935828d18286c82807827a28273d826d8,
        0x826728260d825a882543824de8247882413823af8234a822e5822818221d821b,
        0x882155820f18208e8202a81fc781f6581f0381ea081e3f81ddd81d7c81d1b81c,
        0xbb81c5a81bfb81b9b81b3c81add81a7f81a20819c38196581908818ac8184f81,
        0x7f4817988173d816e2816888162e815d48157b81522814ca814728141a813c38,
        0x136c81316812c08126a81215811c08116b81117810c4810708101d80fcb80f78,
        0x80f2780ed580e8480e3480de380d9380d4480cf580ca680c5780c0980bbc80b6,
        0xe80b2180ad580a8880a3c809f1809a68095b80910808c68087c80833807ea807,
        0xa18075880710806c8806818063a805f3805ac8056680520804db804968045180,
        0x40c803c88038480340802fd802ba8027780235801f2801b08016f8012e800ed8,
        0x00ac8006c8002b7ffec7ffac7ff6d7ff2e7feef7feb07fe727fe347fdf77fdb9,
        0x7fd7c7fd3f7fd037fcc67fc8a7fc4e7fc137fbd87fb9d7fb627fb277faed7fab,
        0x37fa797fa3f7fa067f9cd7f9947f95b7f9237f8eb7f8b37f87b7f8447f80c7f7,
        0xd57f79e7f7687f7317f6fb7f6c57f6907f65a7f6257f5f07f5bb7f5867f5527f,
        0x51e7f4ea7f4b67f4827f44f7f41b7f3e87f3b67f3837f3517f31e7f2ec7f2ba7,
        0xf2897f2577f2267f1f57f1c47f1937f1637f1327f1027f0d27f0a27f0737f043,
        0x7f0147efe57efb67ef877ef597ef2a7eefc7eece7eea07ee727ee457ee187ede,
        0xa7edbd7ed907ed647ed377ed0b7ecde7ecb27ec867ec5b7ec2f7ec047ebd87eb,
        0xad7eb827eb577eb2c7eb027ead77eaad7ea837ea597ea2f7ea067e9dc7e9b37e,
        0x98a7e9607e9377e90f7e8e67e8bd7e8957e86d7e8457e81d7e7f57e7cd7e7a67,
        0xe77e7e7577e7307e7097e6e27e6bb7e6947e66e7e6477e6217e5fb7e5d57e5af,
        0x7e5897e5647e53e7e5197e4f37e4ce7e4a97e4847e45f7e43b7e4167e3f27e3c,
        0xd7e3a97e3857e3617e33d7e31a7e2f67e2d37e2af7e28c7e2697e2467e2237e2,
        0x007e1dd7e1ba7e1987e1767e1537e1317e10f7e0ed7e0cb7e0a97e0887e0667e,
        0x0457e0237e0027dfe17dfc07df9f7df7e7df5e7df3d7df1c7defc7dedc7debb7,
        0xde9b7de7b7de5b7de3c7de1c7ddfc7dddd7ddbd7dd9e7dd7f7dd5f7dd407dd21,
        0x7dd027dce47dcc57dca67dc887dc697dc4b7dc2d7dc0f7dbf17dbd37dbb57db9,
        0x77db797db5c7db3e7db217db037dae67dac97daac7da8f7da727da557da387da,
        0x1c7d9ff7d9e37d9c67d9aa7d98d7d9717d9557d9397d91d7d9017d8e67d8ca7d,
        0x8ae7d8937d8777d85c7d8417d8267d80a7d7ef7d7d47d7b97d79f7d7847d7697,
        0xd74f7d7347d71a7d6ff7d6e57d6cb7d6b17d6977d67d7d6637d6497d62f7d615,
        0x7d5fc7d5e27d5c97d5af7d5967d57d7d5647d54a7d5317d5187d4ff7d4e77d4c,
        0xe7d4b57d49d7d4847d46b7d4537d43b7d4227d40a7d3f27d3da7d3c27d3aa7d3,
        0x927d37a7d3637d34b7d3337d31c7d3047d2ed7d2d57d2be7d2a77d2907d2797d,
        0x2627d24b7d2347d21d7d2067d1ef7d1d97d1c27d1ac7d1957d17f7d1687d1527,
        0xd13c7d1267d1107d0fa7d0e47d0ce7d0b87d0a27d08d7d0777d0617d04c7d036,
        0x7d0217d00b7cff67cfe17cfcc7cfb77cfa17cf8c7cf777cf637cf4e7cf397cf2,
        0x47cf107cefb7cee67ced27cebd7cea97ce957ce807ce6c7ce587ce447ce307ce,
        0x1c7ce087cdf47cde07cdcd7cdb97cda57cd927cd7e7cd6a7cd577cd447cd307c,
        0xd1d7cd0a7ccf77cce37ccd07ccbd7ccaa7cc977cc857cc727cc5f7cc4c7cc3a7,
        0xcc277cc157cc027cbf07cbdd7cbcb7cbb97cba67cb947cb827cb707cb5e7cb4c,
        0x7cb3a7cb287cb167cb047caf37cae17cacf7cabe7caac7ca9b7ca897ca787ca6,
        0x77ca557ca447ca337ca227ca117ca007c9ef7c9de7c9cd7c9bc7c9ab7c99a7c9,
        0x897c9797c9687c9587c9477c9377c9267c9167c9057c8f57c8e57c8d57c8c57c,
        0x8b47c8a47c8947c8847c8747c8657c8557c8457c8357c8267c8167c8067c7f77,
        0xc7e77c7d87c7c87c7b97c7aa7c79a7c78b7c77c7c76d7c75e7c74f7c7407c731,
        0x7c7227c7137c7047c6f57c6e67c6d87c6c97c6ba7c6ac7c69d7c68f7c6807c67,
        0x27c6637c6557c6477c6397c62a7c61c7c60e7c6007c5f27c5e47c5d67c5c87c5,
        0xba7c5ad7c59f7c5917c5837c5767c5687c55b7c54d7c5407c5327c5257c5177c,
        0x50a7c4fd7c4f07c4e27c4d57c4c87c4bb7c4ae7c4a17c4947c4877c47a7c46d7,
        0xc4617c4547c4477c43b7c42e7c4217c4157c4087c3fc7c3ef7c3e37c3d77c3ca,
        0x7c3be7c3b27c3a67c39a7c38e7c3827c3767c36a7c35e7c3527c3467c33a7c32,
        0xe7c3237c3177c30b7c3007c2f47c2e87c2dd7c2d17c2c67c2bb7c2af7c2a47c2,
        0x997c28d7c2827c2777c26c7c2617c2567c24b7c2407c2357c22a7c21f7c2147c,
        0x20a7c1ff7c1f47c1ea7c1df7c1d47c1ca7c1bf7c1b57c1aa7c1a07c1967c18b7,
        0xc1817c1777c16d7c1637c1587c14e7c1447c13a7c1307c1267c11d7c1137c109,
        0x7c0ff7c0f57c0ec7c0e27c0d87c0cf7c0c57c0bc7c0b27c0a97c09f7c0967c08,
        0xd7c0837c07a7c0717c0687c05e7c0557c04c7c0437c03a7c0317c0287c01f7c0,
        0x177c00e7c0057bffc7bff47bfeb7bfe27bfda7bfd17bfc97bfc07bfb87bfaf7b,
        0xfa77bf9f7bf967bf8e7bf867bf7e7bf757bf6d7bf657bf5d7bf557bf4d7bf457,
        0xbf3d7bf367bf2e7bf267bf1e7bf177bf0f7bf077bf007bef87bef17bee97bee2,
        0x7beda7bed37becb7bec47bebd7beb67beae7bea77bea07be997be927be8b7be8,
        0x47be7d7be767be6f7be687be627be5b7be547be4d7be477be407be3a7be337be,
        0x2d7be267be207be197be137be0d7be067be007bdfa7bdf47bdee7bde77bde17b,
        0xddb7bdd57bdcf7bdca7bdc47bdbe7bdb87bdb27bdac7bda77bda17bd9c7bd967,
        0xbd907bd8b7bd857bd807bd7b7bd757bd707bd6b7bd657bd607bd5b7bd567bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2e7bd297bd247bd207bd1b7bd167bd1,
        0x27bd0d7bd097bd047bd007bcfb7bcf77bcf27bcee7bcea7bce57bce17bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb27bcae7bcaa7b,
        0xca77bca37bc9f7bc9c7bc987bc957bc927bc8e7bc8b7bc887bc847bc817bc7e7,
        0xbc7b7bc787bc757bc727bc6f7bc6c7bc697bc667bc637bc607bc5d7bc5b7bc58,
        0x7bc557bc537bc507bc4e7bc4b7bc497bc467bc447bc427bc3f7bc3d7bc3b7bc3,
        0x97bc377bc347bc327bc307bc2e7bc2d7bc2b7bc297bc277bc257bc237bc227bc,
        0x207bc1f7bc1d7bc1b7bc1a7bc187bc177bc167bc147bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc057bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837ff837fc837f6837ec837df837cf837bc837a68378d83771837518372f8370,
        0xa836e3836b88368b8365b83628835f3835bc835828354683508834c783484834,
        0x40833f9833b0833668331a832cc8327d8322c831d98318583130830da8308283,
        0x02982fd082f7582f1982ebc82e5f82e0082da182d4182ce182c8082c1e82bbc8,
        0x2b5a82af782a9382a30829cc82967829038289e82839827d48276f8270a826a5,
        0x82640825da8257582510824ab82446823e18237c82317822b38224e821ea8218,
        0x682123820bf8205c81ff981f9681f3481ed181e6f81e0e81dac81d4b81ceb81c,
        0x8a81c2a81bcb81b6b81b0c81aae81a4f819f18199481937818da8187d8182181,
        0x7c68176a8170f816b58165b81601815a88154f814f68149e81446813ef813988,
        0x1341812eb812958123f811ea8119681141810ed8109a8104780ff480fa180f4f,
        0x80efe80ead80e5c80e0b80dbb80d6b80d1c80ccd80c7e80c3080be280b9580b4,
        0x880afb80aae80a6280a16809cb8098080935808eb808a1808578080e807c5807,
        0x7c80734806ec806a48065d80616805d08058980543804fd804b8804738042e80,
        0x3ea803a6803628031e802db802988025680213801d1801908014e8010d800cc8,
        0x008c8004b8000b7ffcc7ff8c7ff4d7ff0e7fed07fe917fe537fe157fdd87fd9b,
        0x7fd5e7fd217fce47fca87fc6c7fc317fbf57fbba7fb7f7fb447fb0a7fad07fa9,
        0x67fa5c7fa237f9e97f9b07f9787f93f7f9077f8cf7f8977f85f7f8287f7f17f7,
        0xba7f7837f74d7f7167f6e07f6aa7f6757f63f7f60a7f5d57f5a17f56c7f5387f,
        0x5037f4d07f49c7f4687f4357f4027f3cf7f39c7f36a7f3377f3057f2d37f2a27,
        0xf2707f23f7f20d7f1dc7f1ac7f17b7f14b7f11a7f0ea7f0ba7f08b7f05b7f02c,
        0x7effd7efce7ef9f7ef707ef427ef137eee57eeb77ee897ee5c7ee2e7ee017edd,
        0x47eda77ed7a7ed4d7ed217ecf47ecc87ec9c7ec707ec457ec197ebee7ebc37eb,
        0x977eb6d7eb427eb177eaed7eac27ea987ea6e7ea447ea1a7e9f17e9c77e99e7e,
        0x9757e94c7e9237e8fa7e8d27e8a97e8817e8597e8317e8097e7e17e7b97e7927,
        0xe76a7e7437e71c7e6f57e6ce7e6a87e6817e65a7e6347e60e7e5e87e5c27e59c,
        0x7e5767e5517e52b7e5067e4e17e4bc7e4977e4727e44d7e4287e4047e3e07e3b,
        0xb7e3977e3737e34f7e32b7e3087e2e47e2c17e29d7e27a7e2577e2347e2117e1,
        0xee7e1cc7e1a97e1877e1647e1427e1207e0fe7e0dc7e0ba7e0997e0777e0557e,
        0x0347e0137dff27dfd17dfb07df8f7df6e7df4d7df2d7df0c7deec7decc7deab7,
        0xde8b7de6b7de4b7de2c7de0c7ddec7ddcd7ddad7dd8e7dd6f7dd507dd317dd12,
        0x7dcf37dcd47dcb67dc977dc797dc5a7dc3c7dc1e7dc007dbe27dbc47dba67db8,
        0x87db6a7db4d7db2f7db127daf57dad77daba7da9d7da807da637da477da2a7da,
        0x0d7d9f17d9d47d9b87d99c7d97f7d9637d9477d92b7d90f7d8f47d8d87d8bc7d,
        0x8a17d8857d86a7d84e7d8337d8187d7fd7d7e27d7c77d7ac7d7917d7777d75c7,
        0xd7417d7277d70c7d6f27d6d87d6be7d6a47d68a7d6707d6567d63c7d6227d609,
        0x7d5ef7d5d57d5bc7d5a37d5897d5707d5577d53e7d5257d50c7d4f37d4da7d4c,
        0x17d4a97d4907d4787d45f7d4477d42f7d4167d3fe7d3e67d3ce7d3b67d39e7d3,
        0x867d36e7d3577d33f7d3277d3107d2f87d2e17d2ca7d2b37d29b7d2847d26d7d,
        0x2567d23f7d2287d2127d1fb7d1e47d1cd7d1b77d1a07d18a7d1747d15d7d1477,
        0xd1317d11b7d1057d0ef7d0d97d0c37d0ad7d0977d0827d06c7d0567d0417d02b,
        0x7d0167d0017cfeb7cfd67cfc17cfac7cf977cf827cf6d7cf587cf437cf2f7cf1,
        0xa7cf057cef17cedc7cec87ceb37ce9f7ce8b7ce767ce627ce4e7ce3a7ce267ce,
        0x127cdfe7cdea7cdd67cdc37cdaf7cd9b7cd887cd747cd617cd4d7cd3a7cd277c,
        0xd137cd007cced7ccda7ccc77ccb47cca17cc8e7cc7b7cc687cc567cc437cc307,
        0xcc1e7cc0b7cbf97cbe67cbd47cbc27cbaf7cb9d7cb8b7cb797cb677cb557cb43,
        0x7cb317cb1f7cb0d7cafc7caea7cad87cac77cab57caa37ca927ca817ca6f7ca5,
        0xe7ca4d7ca3b7ca2a7ca197ca087c9f77c9e67c9d57c9c47c9b37c9a37c9927c9,
        0x817c9717c9607c94f7c93f7c92e7c91e7c90e7c8fd7c8ed7c8dd7c8cd7c8bc7c,
        0x8ac7c89c7c88c7c87c7c86d7c85d7c84d7c83d7c82d7c81e7c80e7c7ff7c7ef7,
        0xc7df7c7d07c7c17c7b17c7a27c7937c7837c7747c7657c7567c7477c7387c729,
        0x7c71a7c70b7c6fc7c6ee7c6df7c6d07c6c27c6b37c6a47c6967c6877c6797c66,
        0xb7c65c7c64e7c6407c6317c6237c6157c6077c5f97c5eb7c5dd7c5cf7c5c17c5,
        0xb37c5a67c5987c58a7c57d7c56f7c5617c5547c5467c5397c52b7c51e7c5117c,
        0x5037c4f67c4e97c4dc7c4cf7c4c27c4b47c4a77c49b7c48e7c4817c4747c4677,
        0xc45a7c44e7c4417c4347c4287c41b7c40f7c4027c3f67c3e97c3dd7c3d17c3c4,
        0x7c3b87c3ac7c3a07c3947c3887c37c7c3707c3647c3587c34c7c3407c3347c32,
        0x87c31d7c3117c3057c2fa7c2ee7c2e37c2d77c2cc7c2c07c2b57c2aa7c29e7c2,
        0x937c2887c27d7c2727c2667c25b7c2507c2457c23a7c2307c2257c21a7c20f7c,
        0x2047c1fa7c1ef7c1e47c1da7c1cf7c1c57c1ba7c1b07c1a57c19b7c1917c1867,
        0xc17c7c1727c1687c15e7c1537c1497c13f7c1357c12b7c1217c1187c10e7c104,
        0x7c0fa7c0f07c0e77c0dd7c0d47c0ca7c0c07c0b77c0ad7c0a47c09b7c0917c08,
        0x87c07f7c0757c06c7c0637c05a7c0517c0487c03f7c0367c02d7c0247c01b7c0,
        0x127c0097c0017bff87bfef7bfe77bfde7bfd57bfcd7bfc47bfbc7bfb37bfab7b,
        0xfa37bf9a7bf927bf8a7bf827bf7a7bf717bf697bf617bf597bf517bf497bf417,
        0xbf3a7bf327bf2a7bf227bf1a7bf137bf0b7bf037befc7bef47beed7bee57bede,
        0x7bed67becf7bec87bec07beb97beb27beab7bea47be9d7be967be8e7be877be8,
        0x17be7a7be737be6c7be657be5e7be587be517be4a7be447be3d7be367be307be,
        0x297be237be1d7be167be107be097be037bdfd7bdf77bdf17bdeb7bde47bdde7b,
        0xdd87bdd27bdcc7bdc77bdc17bdbb7bdb57bdaf7bdaa7bda47bd9e7bd997bd937,
        0xbd8e7bd887bd837bd7d7bd787bd737bd6d7bd687bd637bd5e7bd587bd537bd4e,
        0x7bd497bd447bd3f7bd3a7bd357bd307bd2c7bd277bd227bd1d7bd197bd147bd0,
        0xf7bd0b7bd067bd027bcfd7bcf97bcf57bcf07bcec7bce87bce37bcdf7bcdb7bc,
        0xd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb47bcb07bcac7bca87b,
        0xca57bca17bc9e7bc9a7bc977bc937bc907bc8d7bc897bc867bc837bc7f7bc7c7,
        0xbc797bc767bc737bc707bc6d7bc6a7bc677bc647bc627bc5f7bc5c7bc597bc57,
        0x7bc547bc517bc4f7bc4c7bc4a7bc487bc457bc437bc407bc3e7bc3c7bc3a7bc3,
        0x87bc367bc337bc317bc2f7bc2d7bc2c7bc2a7bc287bc267bc247bc237bc217bc,
        0x1f7bc1e7bc1c7bc1b7bc197bc187bc167bc157bc147bc127bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 238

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
        checkHeight grid (reachTick 207 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P238
