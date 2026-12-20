import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086ff286fc986f8486f2586eae86e2086d7b86cc386bf886b1d86a328693,
        0xc8683a8672f8661b86502863e2862c08619a8607285f4985e2085cf685bcd85a,
        0xa5859808585b8573a8561a854fd853e3852cd851b8850a884f9b84e9184d8a84,
        0xc8684b8784a8a849908489a847a8846b8845cb844e2843fc84319842398415b8,
        0x408183faa83ed583e0383d3483c6883b9e83ad783a128395083890837d283717,
        0x8365e835a7834f28344083390832e1832358318b830e28303c82f9782ef482e5,
        0x382db482d1682c7a82be082b4882ab182a1b82987828f582864827d482746826,
        0xb98262e825a48251b824948240e8238982306822838220282182821038208682,
        0x00981f8d81f1381e9a81e2181daa81d3481cbf81c4a81bd781b6481af381a828,
        0x1a13819a481936818c98185d817f2817888171e816b58164d815e68157f8151a,
        0x814b581451813ed8138a81328812c78126681206811a781148810ea8108d8103,
        0x080fd480f7980f1e80ec480e6a80e1180db980d6180d0a80cb380c5d80c0780b,
        0xb280b5e80b0a80ab680a6380a11809bf8096e8091d808cc8087d8082d807de80,
        0x79080742806f4806a78065a8060e805c2805778052c804e1804978044e804048,
        0x03bc803738032b802e38029c802558020f801c9801838013e800f9800b480070,
        0x8002c7ffe87ffa57ff627ff207fede7fe9c7fe5b7fe197fdd97fd987fd587fd1,
        0x87fcd97fc997fc5a7fc1c7fbde7fba07fb627fb257fae87faab7fa6e7fa327f9,
        0xf67f9bb7f97f7f9447f9097f8cf7f8957f85b7f8217f7e87f7ae7f7757f73d7f,
        0x7047f6cc7f6947f65d7f6257f5ee7f5b77f5817f54a7f5147f4de7f4a87f4737,
        0xf43e7f4097f3d47f39f7f36b7f3377f3037f2cf7f29c7f2697f2367f2037f1d0,
        0x7f19e7f16c7f13a7f1087f0d67f0a57f0747f0437f0127efe27efb17ef817ef5,
        0x17ef217eef27eec27ee937ee647ee357ee077edd87edaa7ed7c7ed4e7ed207ec,
        0xf37ecc57ec987ec6b7ec3e7ec117ebe57ebb97eb8c7eb607eb357eb097eadd7e,
        0xab27ea877ea5c7ea317ea067e9dc7e9b17e9877e95d7e9337e9097e8df7e8b67,
        0xe88d7e8637e83a7e8127e7e97e7c07e7987e7707e7477e71f7e6f77e6d07e6a8,
        0x7e6817e6597e6327e60b7e5e47e5be7e5977e5707e54a7e5247e4fe7e4d87e4b,
        0x27e48c7e4677e4417e41c7e3f77e3d27e3ad7e3887e3637e33f7e31a7e2f67e2,
        0xd27e2ae7e28a7e2667e2427e21e7e1fb7e1d87e1b47e1917e16e7e14b7e1297e,
        0x1067e0e37e0c17e09f7e07c7e05a7e0387e0167dff57dfd37dfb17df907df6f7,
        0xdf4d7df2c7df0b7deea7dec97dea97de887de687de477de277de077dde77ddc7,
        0x7dda77dd877dd677dd487dd287dd097dce97dcca7dcab7dc8c7dc6d7dc4e7dc3,
        0x07dc117dbf37dbd47dbb67db977db797db5b7db3d7db1f7db027dae47dac67da,
        0xa97da8b7da6e7da517da347da177d9fa7d9dd7d9c07d9a37d9867d96a7d94d7d,
        0x9317d9157d8f97d8dc7d8c07d8a47d8897d86d7d8517d8357d81a7d7fe7d7e37,
        0xd7c87d7ac7d7917d7767d75b7d7407d7267d70b7d6f07d6d67d6bb7d6a17d686,
        0x7d66c7d6527d6387d61e7d6047d5ea7d5d07d5b67d59c7d5837d5697d5507d53,
        0x77d51d7d5047d4eb7d4d27d4b97d4a07d4877d46e7d4557d43d7d4247d40c7d3,
        0xf37d3db7d3c37d3aa7d3927d37a7d3627d34a7d3327d31a7d3037d2eb7d2d37d,
        0x2bc7d2a47d28d7d2767d25e7d2477d2307d2197d2027d1eb7d1d47d1bd7d1a67,
        0xd1907d1797d1637d14c7d1367d11f7d1097d0f37d0dc7d0c67d0b07d09a7d084,
        0x7d06e7d0597d0437d02d7d0187d0027cfed7cfd77cfc27cfac7cf977cf827cf6,
        0xd7cf587cf437cf2e7cf197cf047ceef7ceda7cec67ceb17ce9d7ce887ce747ce,
        0x5f7ce4b7ce377ce227ce0e7cdfa7cde67cdd27cdbe7cdaa7cd977cd837cd6f7c,
        0xd5b7cd487cd347cd217cd0d7ccfa7cce77ccd37ccc07ccad7cc9a7cc877cc747,
        0xcc617cc4e7cc3b7cc297cc167cc037cbf07cbde7cbcb7cbb97cba77cb947cb82,
        0x7cb707cb5d7cb4b7cb397cb277cb157cb037caf17cadf7cace7cabc7caaa7ca9,
        0x97ca877ca757ca647ca527ca417ca307ca1e7ca0d7c9fc7c9eb7c9da7c9c97c9,
        0xb87c9a77c9967c9857c9747c9647c9537c9427c9327c9217c9107c9007c8f07c,
        0x8df7c8cf7c8bf7c8ae7c89e7c88e7c87e7c86e7c85e7c84e7c83e7c82e7c81e7,
        0xc80f7c7ff7c7ef7c7e07c7d07c7c17c7b17c7a27c7927c7837c7747c7647c755,
        0x7c7467c7377c7287c7197c70a7c6fb7c6ec7c6dd7c6ce7c6c07c6b17c6a27c69,
        0x47c6857c6767c6687c65a7c64b7c63d7c62e7c6207c6127c6047c5f67c5e77c5,
        0xd97c5cb7c5bd7c5af7c5a27c5947c5867c5787c56a7c55d7c54f7c5427c5347c,
        0x5277c5197c50c7c4fe7c4f17c4e47c4d67c4c97c4bc7c4af7c4a27c4957c4887,
        0xc47b7c46e7c4617c4547c4477c43b7c42e7c4217c4157c4087c3fc7c3ef7c3e3,
        0x7c3d67c3ca7c3bd7c3b17c3a57c3997c38c7c3807c3747c3687c35c7c3507c34,
        0x47c3387c32c7c3217c3157c3097c2fd7c2f27c2e67c2db7c2cf7c2c47c2b87c2,
        0xad7c2a17c2967c28b7c27f7c2747c2697c25e7c2537c2487c23d7c2327c2277c,
        0x21c7c2117c2067c1fb7c1f17c1e67c1db7c1d17c1c67c1bb7c1b17c1a67c19c7,
        0xc1927c1877c17d7c1737c1687c15e7c1547c14a7c1407c1367c12c7c1227c118,
        0x7c10e7c1047c0fa7c0f07c0e77c0dd7c0d37c0ca7c0c07c0b67c0ad7c0a37c09,
        0xa7c0907c0877c07e7c0747c06b7c0627c0597c0507c0477c03d7c0347c02b7c0,
        0x227c01a7c0117c0087bfff7bff67bfee7bfe57bfdc7bfd47bfcb7bfc27bfba7b,
        0xfb17bfa97bfa17bf987bf907bf887bf7f7bf777bf6f7bf677bf5f7bf577bf4f7,
        0xbf477bf3f7bf377bf2f7bf277bf1f7bf187bf107bf087bf007bef97bef17beea,
        0x7bee27bedb7bed37becc7bec57bebd7beb67beaf7bea87bea07be997be927be8,
        0xb7be847be7d7be767be6f7be687be627be5b7be547be4d7be477be407be397be,
        0x337be2c7be267be1f7be197be127be0c7be067bdff7bdf97bdf37bded7bde77b,
        0xde17bddb7bdd47bdcf7bdc97bdc37bdbd7bdb77bdb17bdab7bda67bda07bd9a7,
        0xbd957bd8f7bd8a7bd847bd7f7bd797bd747bd6e7bd697bd647bd5f7bd597bd54,
        0x7bd4f7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd287bd237bd1e7bd197bd1,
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
        0x86ff986fdd86fa686f5586ee986e6786dcd86d1e86c5d86b8986aa6869b6868b,
        0xa867b3866a38658d86470863508622b8610485fdb85eb285d8985c6085b3785a,
        0x11858ec857c9856a88558a8546e85356852418512f8502084f1484e0c84d0784,
        0xc0584b0784a0c84914848208472f84641845568446e84389842a8841c9840ed8,
        0x401583f3f83e6c83d9b83ccd83c0283b3a83a74839b0838ef8383083774836ba,
        0x836028354c83499833e7833388328b831df831368308f82fe982f4582ea382e0,
        0x382d6582cc882c2d82b9382afc82a65829d18293d828ac8281c8278d826ff826,
        0x73825e98255f824d782451823cb82347822c482242821c282142820c48204781,
        0xfcb81f5081ed681e5d81de581d6f81cf981c8481c1081b9d81b2c81abb81a4a8,
        0x19db8196d819008189381827817bd81753816e98168181619815b28154c814e7,
        0x814828141f813bc81359812f78129681236811d68117881119810bc8105f8100,
        0x280fa780f4b80ef180e9780e3e80de580d8d80d3580cde80c8880c3280bdd80b,
        0x8880b3480ae080a8d80a3a809e88099680945808f5808a48085580805807b780,
        0x7688071b806cd8068080634805e88059c8055180506804bc8047280429803e08,
        0x03978034f80307802c08027980232801ec801a6801608011b800d6800928004e,
        0x8000a7ffc77ff847ff417feff7febd7fe7b7fe3a7fdf97fdb87fd787fd387fcf,
        0x87fcb97fc7a7fc3b7fbfd7fbbf7fb817fb437fb067fac97fa8d7fa507fa147f9,
        0xd87f99d7f9627f9277f8ec7f8b27f8787f83e7f8047f7cb7f7927f7597f7217f,
        0x6e87f6b07f6787f6417f60a7f5d37f59c7f5657f52f7f4f97f4c37f48e7f4587,
        0xf4237f3ee7f3ba7f3857f3517f31d7f2e97f2b67f2827f24f7f21c7f1e97f1b7,
        0x7f1857f1537f1217f0ef7f0be7f08c7f05b7f02b7effa7efc97ef997ef697ef3,
        0x97ef0a7eeda7eeab7ee7c7ee4d7ee1e7edf07edc17ed937ed657ed377ed097ec,
        0xdc7ecaf7ec827ec557ec287ebfb7ebcf7eba27eb767eb4a7eb1f7eaf37eac87e,
        0xa9c7ea717ea467ea1b7e9f17e9c67e99c7e9727e9487e91e7e8f47e8cb7e8a17,
        0xe8787e84f7e8267e7fd7e7d57e7ac7e7847e75b7e7337e70b7e6e47e6bc7e694,
        0x7e66d7e6467e61f7e5f87e5d17e5aa7e5847e55d7e5377e5117e4eb7e4c57e49,
        0xf7e4797e4547e42f7e4097e3e47e3bf7e39a7e3767e3517e32c7e3087e2e47e2,
        0xc07e29c7e2787e2547e2307e20d7e1e97e1c67e1a37e1807e15d7e13a7e1177e,
        0x0f57e0d27e0b07e08d7e06b7e0497e0277e0057dfe47dfc27dfa17df7f7df5e7,
        0xdf3d7df1c7defb7deda7deb97de987de787de577de377de177ddf77ddd77ddb7,
        0x7dd977dd777dd577dd387dd187dcf97dcda7dcbb7dc9c7dc7d7dc5e7dc3f7dc2,
        0x07dc027dbe37dbc57dba77db887db6a7db4c7db2e7db107daf37dad57dab87da,
        0x9a7da7d7da5f7da427da257da087d9eb7d9ce7d9b17d9957d9787d95c7d93f7d,
        0x9237d9077d8ea7d8ce7d8b27d8967d87b7d85f7d8437d8287d80c7d7f17d7d57,
        0xd7ba7d79f7d7847d7697d74e7d7337d7187d6fd7d6e37d6c87d6ae7d6937d679,
        0x7d65f7d6457d62b7d6117d5f77d5dd7d5c37d5a97d5907d5767d55d7d5437d52,
        0xa7d5117d4f77d4de7d4c57d4ac7d4937d47b7d4627d4497d4307d4187d3ff7d3,
        0xe77d3cf7d3b67d39e7d3867d36e7d3567d33e7d3267d30f7d2f77d2df7d2c87d,
        0x2b07d2997d2817d26a7d2537d23b7d2247d20d7d1f67d1df7d1c97d1b27d19b7,
        0xd1847d16e7d1577d1417d12a7d1147d0fe7d0e87d0d17d0bb7d0a57d08f7d079,
        0x7d0647d04e7d0387d0227d00d7cff77cfe27cfcc7cfb77cfa27cf8c7cf777cf6,
        0x27cf4d7cf387cf237cf0e7cefa7cee57ced07cebb7cea77ce927ce7e7ce697ce,
        0x557ce417ce2d7ce187ce047cdf07cddc7cdc87cdb47cda07cd8d7cd797cd657c,
        0xd527cd3e7cd2b7cd177cd047ccf07ccdd7ccca7ccb77cca47cc907cc7d7cc6a7,
        0xcc587cc457cc327cc1f7cc0c7cbfa7cbe77cbd57cbc27cbb07cb9d7cb8b7cb79,
        0x7cb667cb547cb427cb307cb1e7cb0c7cafa7cae87cad77cac57cab37caa17ca9,
        0x07ca7e7ca6d7ca5b7ca4a7ca387ca277ca167ca057c9f37c9e27c9d17c9c07c9,
        0xaf7c99e7c98d7c97d7c96c7c95b7c94a7c93a7c9297c9197c9087c8f87c8e77c,
        0x8d77c8c77c8b77c8a67c8967c8867c8767c8667c8567c8467c8367c8267c8177,
        0xc8077c7f77c7e87c7d87c7c87c7b97c7a97c79a7c78b7c77b7c76c7c75d7c74e,
        0x7c73e7c72f7c7207c7117c7027c6f37c6e57c6d67c6c77c6b87c6aa7c69b7c68,
        0xc7c67e7c66f7c6617c6527c6447c6367c6277c6197c60b7c5fd7c5ef7c5e07c5,
        0xd27c5c47c5b67c5a97c59b7c58d7c57f7c5717c5647c5567c5487c53b7c52d7c,
        0x5207c5127c5057c4f87c4ea7c4dd7c4d07c4c37c4b57c4a87c49b7c48e7c4817,
        0xc4747c4677c45b7c44e7c4417c4347c4287c41b7c40e7c4027c3f57c3e97c3dc,
        0x7c3d07c3c47c3b77c3ab7c39f7c3937c3867c37a7c36e7c3627c3567c34a7c33,
        0xe7c3327c3277c31b7c30f7c3037c2f87c2ec7c2e07c2d57c2c97c2be7c2b27c2,
        0xa77c29c7c2907c2857c27a7c26f7c2637c2587c24d7c2427c2377c22c7c2217c,
        0x2167c20c7c2017c1f67c1eb7c1e07c1d67c1cb7c1c17c1b67c1ac7c1a17c1977,
        0xc18c7c1827c1787c16d7c1637c1597c14f7c1457c13b7c1317c1277c11d7c113,
        0x7c1097c0ff7c0f57c0eb7c0e27c0d87c0ce7c0c57c0bb7c0b27c0a87c09f7c09,
        0x57c08c7c0827c0797c0707c0677c05d7c0547c04b7c0427c0397c0307c0277c0,
        0x1e7c0157c00c7c0037bffb7bff27bfe97bfe07bfd87bfcf7bfc77bfbe7bfb67b,
        0xfad7bfa57bf9c7bf947bf8c7bf847bf7b7bf737bf6b7bf637bf5b7bf537bf4b7,
        0xbf437bf3b7bf337bf2b7bf237bf1b7bf147bf0c7bf047befd7bef57beee7bee6,
        0x7bedf7bed77bed07bec87bec17beba7beb27beab7bea47be9d7be967be8f7be8,
        0x87be817be7a7be737be6c7be657be5e7be577be517be4a7be437be3d7be367be,
        0x2f7be297be227be1c7be167be0f7be097be037bdfc7bdf67bdf07bdea7bde47b,
        0xdde7bdd87bdd27bdcc7bdc67bdc07bdba7bdb47bdae7bda97bda37bd9d7bd987,
        0xbd927bd8c7bd877bd817bd7c7bd777bd717bd6c7bd677bd617bd5c7bd577bd52,
        0x7bd4d7bd487bd437bd3e7bd397bd347bd2f7bd2a7bd257bd207bd1c7bd177bd1,
        0x27bd0e7bd097bd057bd007bcfc7bcf77bcf37bcee7bcea7bce67bce27bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb27bcae7bcaa7b,
        0xca77bca37bc9f7bc9c7bc987bc957bc917bc8e7bc8b7bc877bc847bc817bc7e7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc637bc607bc5d7bc5a7bc58,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3d7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 252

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
        checkHeight grid (reachTick 207 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P252
