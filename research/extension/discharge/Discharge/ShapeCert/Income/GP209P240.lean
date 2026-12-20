import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP209P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffe83ff983ff183fe583fd783fc583faf83f9783f7c83f5d83f3b83f1,
        0x783eef83ec583e9883e6883e3583e0083dc883d8e83d5183d1383cd183c8e83c,
        0x4883c0183bb883b6c83b1f83ad083a8083a2e839da839858392f838d78387e83,
        0x824837c98376d83710836b283653835f38359383531834d08346d8340a833a78,
        0x3343832df8327a83215831b08314a830e48307e8301882fb282f4b82ee582e7f,
        0x82e1882db282d4b82ce582c7f82c1982bb382b4d82ae782a8182a1c829b78295,
        0x2828ed8288982824827c18275d826fa8269782634825d18256f8250d824ac824,
        0x4b823ea8238a8232a822ca8226b8220c821ad8214f820f1820948203781fda81,
        0xf7e81f2281ec781e6c81e1181db781d5d81d0481cab81c5281bfa81ba281b4b8,
        0x1af481a9d81a47819f18199c81947818f28189e8184a817f7817a481751816ff,
        0x816ad8165c8160b815ba8156a8151a814ca8147b8142c813de8139081342812f,
        0x5812a88125b8120f811c3811788112d810e2810978104d8100480fba80f7180f,
        0x2880ee080e9880e5080e0980dc280d7b80d3580cef80ca980c6480c1f80bda80,
        0xb9680b5280b0e80aca80a8780a4480a02809bf8097d8093c808fa808b9808788,
        0x0838807f8807b88077880739806fa806bb8067c8063e80600805c28058580548,
        0x8050b804ce80492804568041a803de803a3803688032d802f3802b88027e8024,
        0x48020b801d1801988015f80127800ee800b68007e800468000f7ffd87ffa17ff,
        0x6a7ff337fefd7fec77fe917fe5b7fe267fdf17fdbc7fd877fd527fd1e7fcea7f,
        0xcb67fc827fc4e7fc1b7fbe87fbb57fb827fb4f7fb1d7faeb7fab97fa877fa557,
        0xfa247f9f37f9c27f9917f9607f9307f9007f8d07f8a07f8707f8407f8117f7e2,
        0x7f7b37f7847f7557f7277f6f87f6ca7f69c7f66f7f6417f6137f5e67f5b97f58,
        0xc7f55f7f5337f5067f4da7f4ae7f4827f4567f42a7f3ff7f3d37f3a87f37d7f3,
        0x527f3277f2fd7f2d27f2a87f27e7f2547f22a7f2007f1d77f1ad7f1847f15b7f,
        0x1327f1097f0e07f0b87f08f7f0677f03f7f0177efef7efc77efa07ef787ef517,
        0xef2a7ef037eedc7eeb57ee8e7ee687ee417ee1b7edf57edcf7eda97ed837ed5e,
        0x7ed387ed137eced7ecc87eca37ec7e7ec597ec357ec107ebec7ebc77eba37eb7,
        0xf7eb5b7eb377eb147eaf07eacd7eaa97ea867ea637ea407ea1d7e9fa7e9d77e9,
        0xb57e9927e9707e94d7e92b7e9097e8e77e8c57e8a47e8827e8617e83f7e81e7e,
        0x7fd7e7db7e7ba7e79a7e7797e7587e7377e7177e6f77e6d67e6b67e6967e6767,
        0xe6567e6367e6177e5f77e5d77e5b87e5997e5797e55a7e53b7e51c7e4fd7e4df,
        0x7e4c07e4a17e4837e4657e4467e4287e40a7e3ec7e3ce7e3b07e3927e3757e35,
        0x77e33a7e31c7e2ff7e2e27e2c57e2a77e28a7e26e7e2517e2347e2177e1fb7e1,
        0xde7e1c27e1a67e18a7e16d7e1517e1357e1197e0fe7e0e27e0c67e0ab7e08f7e,
        0x0747e0597e03d7e0227e0077dfec7dfd17dfb67df9b7df817df667df4c7df317,
        0xdf177defc7dee27dec87deae7de947de7a7de607de467de2c7de137ddf97dde0,
        0x7ddc67ddad7dd947dd7a7dd617dd487dd2f7dd167dcfd7dce57dccc7dcb37dc9,
        0xb7dc827dc6a7dc517dc397dc217dc097dbf17dbd87dbc17dba97db917db797db,
        0x617db4a7db327db1b7db037daec7dad47dabd7daa67da8f7da787da617da4a7d,
        0xa337da1c7da067d9ef7d9d87d9c27d9ab7d9957d97f7d9687d9527d93c7d9267,
        0xd9107d8fa7d8e47d8ce7d8b87d8a27d88d7d8777d8627d84c7d8377d8217d80c,
        0x7d7f77d7e27d7cc7d7b77d7a27d78d7d7787d7647d74f7d73a7d7257d7117d6f,
        0xc7d6e87d6d37d6bf7d6aa7d6967d6827d66e7d65a7d6467d6327d61e7d60a7d5,
        0xf67d5e27d5ce7d5bb7d5a77d5947d5807d56d7d5597d5467d5337d51f7d50c7d,
        0x4f97d4e67d4d37d4c07d4ad7d49a7d4877d4757d4627d44f7d43d7d42a7d4177,
        0xd4057d3f37d3e07d3ce7d3bc7d3aa7d3977d3857d3737d3617d34f7d33d7d32c,
        0x7d31a7d3087d2f67d2e57d2d37d2c27d2b07d29f7d28d7d27c7d26b7d2597d24,
        0x87d2377d2267d2157d2047d1f37d1e27d1d17d1c07d1af7d19f7d18e7d17d7d1,
        0x6d7d15c7d14c7d13b7d12b7d11b7d10a7d0fa7d0ea7d0da7d0ca7d0b97d0a97d,
        0x0997d0897d07a7d06a7d05a7d04a7d03b7d02b7d01b7d00c7cffc7cfed7cfdd7,
        0xcfce7cfbf7cfaf7cfa07cf917cf827cf727cf637cf547cf457cf367cf287cf19,
        0x7cf0a7cefb7ceec7cede7cecf7cec07ceb27cea37ce957ce867ce787ce6a7ce5,
        0xb7ce4d7ce3f7ce317ce237ce157ce077cdf97cdeb7cddd7cdcf7cdc17cdb37cd,
        0xa67cd987cd8a7cd7d7cd6f7cd617cd547cd467cd397cd2c7cd1e7cd117cd047c,
        0xcf77cce97ccdc7cccf7ccc27ccb57cca87cc9b7cc8e7cc827cc757cc687cc5b7,
        0xcc4f7cc427cc357cc297cc1c7cc107cc047cbf77cbeb7cbde7cbd27cbc67cbba,
        0x7cbae7cba17cb957cb897cb7d7cb717cb657cb5a7cb4e7cb427cb367cb2a7cb1,
        0xf7cb137cb087cafc7caf07cae57cada7cace7cac37cab77caac7caa17ca967ca,
        0x8a7ca7f7ca747ca697ca5e7ca537ca487ca3d7ca327ca287ca1d7ca127ca077c,
        0x9fd7c9f27c9e77c9dd7c9d27c9c87c9bd7c9b37c9a97c99e7c9947c98a7c97f7,
        0xc9757c96b7c9617c9577c94d7c9437c9397c92f7c9257c91b7c9117c9087c8fe,
        0x7c8f47c8eb7c8e17c8d77c8ce7c8c47c8bb7c8b17c8a87c89f7c8957c88c7c88,
        0x37c87a7c8707c8677c85e7c8557c84c7c8437c83a7c8317c8287c81f7c8177c8,
        0x0e7c8057c7fc7c7f47c7eb7c7e27c7da7c7d17c7c97c7c07c7b87c7b07c7a77c,
        0x79f7c7977c78f7c7867c77e7c7767c76e7c7667c75e7c7567c74e7c7467c73e7,
        0xc7367c72f7c7277c71f7c7177c7107c7087c7017c6f97c6f27c6ea7c6e37c6db,
        0x7c6d47c6cd7c6c57c6be7c6b77c6b07c6a97c6a17c69a7c6937c68c7c6857c67,
        0xf7c6787c6717c66a7c6637c65c7c6567c64f7c6487c6427c63b7c6357c62e7c6,
        0x287c6217c61b7c6157c60e7c6087c6027c5fc7c5f67c5ef7c5e97c5e37c5dd7c,
        0x5d77c5d17c5cc7c5c67c5c07c5ba7c5b47c5af7c5a97c5a37c59e7c5987c5927,
        0xc58d7c5887c5827c57d7c5777c5727c56d7c5677c5627c55d7c5587c5537c54e,
        0x7c5497c5447c53f7c53a7c5357c5307c52b7c5277c5227c51d7c5197c5147c50,
        0xf7c50b7c5067c5027c4fd7c4f97c4f57c4f07c4ec7c4e87c4e47c4df7c4db7c4,
        0xd77c4d37c4cf7c4cb7c4c77c4c37c4bf7c4bb7c4b87c4b47c4b07c4ac7c4a97c,
        0x4a57c4a27c49e7c49b7c4977c4947c4907c48d7c48a7c4867c4837c4807c47d7,
        0xc47a7c4777c4747c4717c46e7c46b7c4687c4657c4627c45f7c45d7c45a7c457,
        0x7c4557c4527c44f7c44d7c44b7c4487c4467c4437c4417c43f7c43d7c43a7c43,
        0x87c4367c4347c4327c4307c42e7c42c7c42a7c4287c4277c4257c4237c4217c4,
        0x207c41e7c41d7c41b7c41a7c4187c4177c4167c4147c4137c4127c4117c40f7c,
        0x40e7c40d7c40c7c40b7c40a7c4097c4087c4087c4077c4067c4057c4057c4047,
        0xc4047c4037c4037c4027c4027c4017c4017c4017c4017c4007c4007c4007c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83fff83ffc83ff583feb83fde83fce83fba83fa383f8983f6c83f4c83f2983f0,
        0x383eda83eae83e8083e4e83e1b83de483dab83d7083d3283cf283cb083c6b83c,
        0x2583bdc83b9283b4683af883aa883a5783a04839b08395a83903838ab8385183,
        0x7f78379b8373e836e18368283623835c383562835008349e8343c833d8833758,
        0x3311832ac83247831e28317d83117830b18304b82fe582f7e82f1882eb282e4b,
        0x82de582d7e82d1882cb282c4b82be582b7f82b1a82ab482a4e829e9829848291,
        0xf828bb82856827f28278f8272b826c88266582602825a08253e824dc8247b824,
        0x1a823ba8235a822fa8229a8223b821dc8217e82120820c3820658200981fac81,
        0xf5081ef481e9981e3e81de481d8a81d3081cd781c7e81c2681bce81b7681b1f8,
        0x1ac881a7281a1c819c6819718191c818c88187481820817cd8177a81728816d6,
        0x8168481633815e28159281542814f2814a28145381405813b7813698131b812c,
        0xe8128181235811e98119d8115281107810bc810728102880fdf80f9680f4d80f,
        0x0480ebc80e7480e2d80de580d9f80d5880d1280ccc80c8780c4180bfc80bb880,
        0xb7480b3080aec80aa980a6680a23809e08099e8095d8091b808da80899808588,
        0x0818807d8807988075880719806da8069c8065d8061f805e1805a48056680529,
        0x804ed804b08047480438803fc803c1803858034a80310802d58029b802618022,
        0x7801ee801b58017c801438010a800d28009a800628002b7fff37ffbc7ff857ff,
        0x4f7ff187fee27feac7fe767fe417fe0b7fdd67fda17fd6c7fd387fd047fccf7f,
        0xc9c7fc687fc347fc017fbce7fb9b7fb697fb367fb047fad27faa07fa6e7fa3d7,
        0xfa0b7f9da7f9a97f9797f9487f9187f8e87f8b87f8887f8587f8297f7f97f7ca,
        0x7f79b7f76d7f73e7f7107f6e17f6b37f6857f6587f62a7f5fd7f5d07f5a37f57,
        0x67f5497f51c7f4f07f4c47f4987f46c7f4407f4147f3e97f3be7f3937f3687f3,
        0x3d7f3127f2e87f2bd7f2937f2697f23f7f2157f1eb7f1c27f1997f16f7f1467f,
        0x11d7f0f57f0cc7f0a47f07b7f0537f02b7f0037efdb7efb47ef8c7ef657ef3d7,
        0xef167eeef7eec87eea27ee7b7ee557ee2e7ee087ede27edbc7ed967ed707ed4b,
        0x7ed257ed007ecdb7ecb67ec917ec6c7ec477ec227ebfe7ebda7ebb57eb917eb6,
        0xd7eb497eb257eb027eade7eabb7ea977ea747ea517ea2e7ea0b7e9e97e9c67e9,
        0xa37e9817e95f7e93c7e91a7e8f87e8d67e8b57e8937e8717e8507e82e7e80d7e,
        0x7ec7e7cb7e7aa7e7897e7687e7487e7277e7077e6e67e6c67e6a67e6867e6667,
        0xe6467e6267e6077e5e77e5c87e5a87e5897e56a7e54b7e52c7e50d7e4ee7e4cf,
        0x7e4b17e4927e4747e4557e4377e4197e3fb7e3dd7e3bf7e3a17e3847e3667e34,
        0x87e32b7e30e7e2f07e2d37e2b67e2997e27c7e25f7e2427e2267e2097e1ed7e1,
        0xd07e1b47e1987e17b7e15f7e1437e1277e10c7e0f07e0d47e0b97e09d7e0827e,
        0x0667e04b7e0307e0157dffa7dfdf7dfc47dfa97df8e7df737df597df3e7df247,
        0xdf0a7deef7ded57debb7dea17de877de6d7de537de397de207de067ddec7ddd3,
        0x7ddba7dda07dd877dd6e7dd557dd3c7dd237dd0a7dcf17dcd87dcc07dca77dc8,
        0xe7dc767dc5e7dc457dc2d7dc157dbfd7dbe47dbcc7dbb57db9d7db857db6d7db,
        0x557db3e7db267db0f7daf77dae07dac97dab27da9b7da837da6c7da557da3f7d,
        0xa287da117d9fa7d9e47d9cd7d9b77d9a07d98a7d9737d95d7d9477d9317d91b7,
        0xd9057d8ef7d8d97d8c37d8ad7d8987d8827d86c7d8577d8417d82c7d8177d801,
        0x7d7ec7d7d77d7c27d7ad7d7987d7837d76e7d7597d7447d7307d71b7d7067d6f,
        0x27d6dd7d6c97d6b57d6a07d68c7d6787d6647d6507d63c7d6287d6147d6007d5,
        0xec7d5d87d5c57d5b17d59d7d58a7d5767d5637d5507d53c7d5297d5167d5037d,
        0x4ef7d4dc7d4c97d4b67d4a47d4917d47e7d46b7d4587d4467d4337d4217d40e7,
        0xd3fc7d3e97d3d77d3c57d3b37d3a07d38e7d37c7d36a7d3587d3467d3347d323,
        0x7d3117d2ff7d2ed7d2dc7d2ca7d2b97d2a77d2967d2847d2737d2627d2517d23,
        0xf7d22e7d21d7d20c7d1fb7d1ea7d1d97d1c97d1b87d1a77d1967d1867d1757d1,
        0x647d1547d1447d1337d1237d1127d1027d0f27d0e27d0d27d0c17d0b17d0a17d,
        0x0917d0827d0727d0627d0527d0427d0337d0237d0137d0047cff47cfe57cfd67,
        0xcfc67cfb77cfa87cf987cf897cf7a7cf6b7cf5c7cf4d7cf3e7cf2f7cf207cf11,
        0x7cf027cef47cee57ced67cec87ceb97ceab7ce9c7ce8e7ce7f7ce717ce637ce5,
        0x47ce467ce387ce2a7ce1c7ce0e7ce007cdf27cde47cdd67cdc87cdba7cdac7cd,
        0x9f7cd917cd837cd767cd687cd5b7cd4d7cd407cd327cd257cd187cd0a7ccfd7c,
        0xcf07cce37ccd67ccc97ccbc7ccaf7cca27cc957cc887cc7b7cc6e7cc627cc557,
        0xcc487cc3c7cc2f7cc237cc167cc0a7cbfd7cbf17cbe57cbd87cbcc7cbc07cbb4,
        0x7cba87cb9b7cb8f7cb837cb777cb6b7cb607cb547cb487cb3c7cb307cb257cb1,
        0x97cb0d7cb027caf67caeb7cadf7cad47cac87cabd7cab27caa77ca9b7ca907ca,
        0x857ca7a7ca6f7ca647ca597ca4e7ca437ca387ca2d7ca227ca177ca0d7ca027c,
        0x9f77c9ed7c9e27c9d87c9cd7c9c37c9b87c9ae7c9a37c9997c98f7c9857c97a7,
        0xc9707c9667c95c7c9527c9487c93e7c9347c92a7c9207c9167c90d7c9037c8f9,
        0x7c8ef7c8e67c8dc7c8d37c8c97c8c07c8b67c8ad7c8a37c89a7c8917c8877c87,
        0xe7c8757c86c7c8637c85a7c8507c8477c83f7c8367c82d7c8247c81b7c8127c8,
        0x097c8017c7f87c7ef7c7e77c7de7c7d67c7cd7c7c57c7bc7c7b47c7ab7c7a37c,
        0x79b7c7937c78a7c7827c77a7c7727c76a7c7627c75a7c7527c74a7c7427c73a7,
        0xc7337c72b7c7237c71b7c7147c70c7c7047c6fd7c6f57c6ee7c6e67c6df7c6d8,
        0x7c6d07c6c97c6c27c6bb7c6b37c6ac7c6a57c69e7c6977c6907c6897c6827c67,
        0xb7c6747c66d7c6677c6607c6597c6527c64c7c6457c63f7c6387c6327c62b7c6,
        0x257c61e7c6187c6127c60b7c6057c5ff7c5f97c5f37c5ec7c5e67c5e07c5da7c,
        0x5d47c5ce7c5c97c5c37c5bd7c5b77c5b17c5ac7c5a67c5a07c59b7c5957c5907,
        0xc58a7c5857c57f7c57a7c5757c56f7c56a7c5657c5607c55b7c5557c5507c54b,
        0x7c5467c5417c53c7c5377c5337c52e7c5297c5247c5207c51b7c5167c5127c50,
        0xd7c5097c5047c5007c4fb7c4f77c4f27c4ee7c4ea7c4e67c4e17c4dd7c4d97c4,
        0xd57c4d17c4cd7c4c97c4c57c4c17c4bd7c4ba7c4b67c4b27c4ae7c4ab7c4a77c,
        0x4a37c4a07c49c7c4997c4957c4927c48f7c48b7c4887c4857c4827c47e7c47b7,
        0xc4787c4757c4727c46f7c46c7c4697c4667c4637c4617c45e7c45b7c4597c456,
        0x7c4537c4517c44e7c44c7c4497c4477c4457c4427c4407c43e7c43b7c4397c43,
        0x77c4357c4337c4317c42f7c42d7c42b7c4297c4287c4267c4247c4227c4217c4,
        0x1f7c41d7c41c7c41a7c4197c4187c4167c4157c4147c4127c4117c4107c40f7c,
        0x40e7c40d7c40c7c40b7c40a7c4097c4087c4077c4067c4067c4057c4047c4047,
        0xc4037c4037c4027c4027c4027c4017c4017c4017c4007c4007c4007c4007c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 209 240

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
        checkHeight grid (reachTick 209 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 209 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 209 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP209P240
