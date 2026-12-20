import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffe83ff683fea83fd883fc283fa783f8783f6383f3a83f0d83edb83ea,
        0x583e6b83e2c83dea83da483d5a83d0d83cbc83c6883c1183bb883b5b83afb83a,
        0x9983a35839ce83965838f98388c8381e837ad8373b836c883653835dd8356683,
        0x4ed83474833fa8337f83304832888320b8318e83110830938301582f9682f188,
        0x2e9982e1b82d9c82d1e82c9f82c2182ba382b2582aa782a2a829ac8292f828b3,
        0x82837827bb82740826c58264a825d082557824dd82465823ed82375822fe8228,
        0x8822128219d82128820b48204081fcd81f5b81ee981e7881e0781d9781d2781c,
        0xb881c4a81bdd81b6f81b0381a9781a2c819c181957818ee818858181c817b581,
        0x74e816e7816818161c815b781553814ef8148c8142a813c88136681306812a58,
        0x1246811e6811888112a810cc8106f8101380fb780f5b80f0080ea680e4c80df3,
        0x80d9a80d4180ce980c9280c3b80be580b8f80b3980ae480a8f80a3b809e88099,
        0x580942808ef8089e8084c807fb807ab8075b8070b806bc8066d8061e805d1805,
        0x8380536804e98049d8045180405803ba8036f80325802db8029180248801ff80,
        0x1b68016e80126800df80098800518000a7ffc47ff7f7ff397fef47feb07fe6b7,
        0xfe277fde47fda07fd5d7fd1a7fcd87fc967fc547fc137fbd27fb917fb507fb10,
        0x7fad07fa907fa517fa127f9d37f9957f9577f9197f8db7f89e7f8617f8247f7e,
        0x77f7ab7f76f7f7347f6f87f6bd7f6827f6477f60d7f5d37f5997f55f7f5267f4,
        0xed7f4b47f47b7f4437f40b7f3d37f39b7f3647f32d7f2f67f2bf7f2887f2527f,
        0x21c7f1e67f1b17f17b7f1467f1117f0dc7f0a87f0747f03f7f00c7efd87efa47,
        0xef717ef3e7ef0b7eed97eea67ee747ee427ee107eddf7edad7ed7c7ed4b7ed1a,
        0x7ece97ecb97ec887ec587ec287ebf97ebc97eb9a7eb6b7eb3c7eb0d7eade7eab,
        0x07ea817ea537ea257e9f77e9ca7e99c7e96f7e9427e9157e8e87e8bc7e88f7e8,
        0x637e8377e80b7e7df7e7b37e7887e75d7e7327e7077e6dc7e6b17e6867e65c7e,
        0x6327e6087e5de7e5b47e58a7e5617e5377e50e7e4e57e4bc7e4947e46b7e4427,
        0xe41a7e3f27e3ca7e3a27e37a7e3527e32b7e3037e2dc7e2b57e28e7e2677e241,
        0x7e21a7e1f47e1cd7e1a77e1817e15b7e1357e10f7e0ea7e0c47e09f7e07a7e05,
        0x57e0307e00b7dfe67dfc27df9d7df797df557df317df0d7dee97dec57dea17de,
        0x7e7de5b7de377de147ddf17ddce7ddab7dd887dd667dd437dd217dcff7dcdd7d,
        0xcba7dc987dc777dc557dc337dc127dbf07dbcf7dbae7db8d7db6c7db4b7db2a7,
        0xdb097dae97dac87daa87da877da677da477da277da077d9e77d9c87d9a87d989,
        0x7d9697d94a7d92b7d90c7d8ec7d8ce7d8af7d8907d8717d8537d8347d8167d7f,
        0x87d7d97d7bb7d79d7d77f7d7617d7447d7267d7097d6eb7d6ce7d6b07d6937d6,
        0x767d6597d63c7d61f7d6027d5e67d5c97d5ac7d5907d5747d5577d53b7d51f7d,
        0x5037d4e77d4cb7d4af7d4947d4787d45d7d4417d4267d40a7d3ef7d3d47d3b97,
        0xd39e7d3837d3687d34d7d3337d3187d2fe7d2e37d2c97d2af7d2947d27a7d260,
        0x7d2467d22c7d2127d1f97d1df7d1c57d1ac7d1927d1797d15f7d1467d12d7d11,
        0x47d0fb7d0e27d0c97d0b07d0977d07f7d0667d04d7d0357d01d7d0047cfec7cf,
        0xd47cfbc7cfa47cf8c7cf747cf5c7cf447cf2c7cf157cefd7cee57cece7ceb77c,
        0xe9f7ce887ce717ce5a7ce427ce2b7ce157cdfe7cde77cdd07cdb97cda37cd8c7,
        0xcd767cd5f7cd497cd337cd1c7cd067ccf07ccda7ccc47ccae7cc987cc827cc6d,
        0x7cc577cc417cc2c7cc167cc017cbeb7cbd67cbc17cbab7cb967cb817cb6c7cb5,
        0x77cb427cb2d7cb197cb047caef7cada7cac67cab17ca9d7ca887ca747ca607ca,
        0x4c7ca377ca237ca0f7c9fb7c9e77c9d37c9c07c9ac7c9987c9847c9717c95d7c,
        0x94a7c9367c9237c90f7c8fc7c8e97c8d67c8c37c8af7c89c7c8897c8767c8647,
        0xc8517c83e7c82b7c8197c8067c7f37c7e17c7cf7c7bc7c7aa7c7977c7857c773,
        0x7c7617c74f7c73d7c72b7c7197c7077c6f57c6e37c6d27c6c07c6ae7c69d7c68,
        0xb7c67a7c6687c6577c6457c6347c6237c6127c6017c5ef7c5de7c5cd7c5bc7c5,
        0xac7c59b7c58a7c5797c5687c5587c5477c5377c5267c5167c5057c4f57c4e47c,
        0x4d47c4c47c4b47c4a47c4947c4837c4737c4647c4547c4447c4347c4247c4147,
        0xc4057c3f57c3e67c3d67c3c67c3b77c3a87c3987c3897c37a7c36a7c35b7c34c,
        0x7c33d7c32e7c31f7c3107c3017c2f27c2e37c2d57c2c67c2b77c2a97c29a7c28,
        0xb7c27d7c26e7c2607c2527c2437c2357c2277c2187c20a7c1fc7c1ee7c1e07c1,
        0xd27c1c47c1b67c1a87c19a7c18d7c17f7c1717c1647c1567c1487c13b7c12d7c,
        0x1207c1127c1057c0f87c0eb7c0dd7c0d07c0c37c0b67c0a97c09c7c08f7c0827,
        0xc0757c0687c05b7c04e7c0427c0357c0287c01c7c00f7c0037bff67bfea7bfdd,
        0x7bfd17bfc47bfb87bfac7bfa07bf937bf877bf7b7bf6f7bf637bf577bf4b7bf3,
        0xf7bf347bf287bf1c7bf107bf047bef97beed7bee27bed67becb7bebf7beb47be,
        0xa87be9d7be927be867be7b7be707be657be5a7be4f7be447be397be2e7be237b,
        0xe187be0d7be027bdf87bded7bde27bdd87bdcd7bdc27bdb87bdad7bda37bd987,
        0xbd8e7bd847bd797bd6f7bd657bd5b7bd517bd477bd3d7bd327bd287bd1f7bd15,
        0x7bd0b7bd017bcf77bced7bce47bcda7bcd07bcc77bcbd7bcb47bcaa7bca17bc9,
        0x77bc8e7bc847bc7b7bc727bc697bc5f7bc567bc4d7bc447bc3b7bc327bc297bc,
        0x207bc177bc0e7bc067bbfd7bbf47bbeb7bbe37bbda7bbd17bbc97bbc07bbb87b,
        0xbaf7bba77bb9f7bb967bb8e7bb867bb7d7bb757bb6d7bb657bb5d7bb557bb4d7,
        0xbb457bb3d7bb357bb2d7bb257bb1e7bb167bb0e7bb077baff7baf77baf07bae8,
        0x7bae17bad97bad27baca7bac37babc7bab57baad7baa67ba9f7ba987ba917ba8,
        0xa7ba837ba7c7ba757ba6e7ba677ba607ba5a7ba537ba4c7ba457ba3f7ba387ba,
        0x327ba2b7ba257ba1e7ba187ba117ba0b7ba057b9fe7b9f87b9f27b9ec7b9e67b,
        0x9e07b9da7b9d47b9ce7b9c87b9c27b9bc7b9b67b9b07b9ab7b9a57b99f7b99a7,
        0xb9947b98e7b9897b9837b97e7b9797b9737b96e7b9687b9637b95e7b9597b954,
        0x7b94f7b9497b9447b93f7b93a7b9367b9317b92c7b9277b9227b91d7b9197b91,
        0x47b90f7b90b7b9067b9027b8fd7b8f97b8f47b8f07b8ec7b8e87b8e37b8df7b8,
        0xdb7b8d77b8d37b8cf7b8cb7b8c77b8c37b8bf7b8bb7b8b77b8b37b8af7b8ac7b,
        0x8a87b8a47b8a17b89d7b89a7b8967b8937b88f7b88c7b8897b8857b8827b87f7,
        0xb87c7b8797b8767b8737b86f7b86d7b86a7b8677b8647b8617b85e7b85b7b859,
        0x7b8567b8537b8517b84e7b84c7b8497b8477b8457b8427b8407b83e7b83b7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x207b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b8097b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83fff83ffa83ff083fe183fcd83fb583f9783f7583f4f83f2383ef483ec083e8,
        0x883e4b83e0b83dc783d7f83d3483ce583c9283c3d83be483b8983b2b83aca83a,
        0x6783a01839998392f838c383855837e583774837018368d83617835a18352983,
        0x4b083437833bc83341832c583249831cc8314f830d18305382fd582f5782ed88,
        0x2e5a82ddb82d5d82cde82c6082be182b6382ae582a68829eb8296e828f182875,
        0x827f98277d82702826878260d825938251a824a182429823b18233a822c38224,
        0xd821d782162820ee8207a8200681f9481f2181eb081e3f81dcf81d5f81cf081c,
        0x8181c1381ba681b3981acd81a61819f68198c81922818b981850817e88178181,
        0x71a816b48164e815e98158581521814be8145b813f98139781336812d5812758,
        0x1216811b781159810fb8109e8104180fe480f8980f2e80ed380e7980e1f80dc6,
        0x80d6d80d1580cbd80c6680c1080bb980b6480b0e80aba80a6580a11809be8096,
        0xb80919808c68087580824807d38078380733806e38069480646805f7805aa805,
        0x5c8050f804c3804778042b803df803948034a80300802b68026c80223801da80,
        0x1928014a80102800bb800748002e7ffe77ffa17ff5c7ff177fed27fe8d7fe497,
        0xfe057fdc27fd7f7fd3c7fcf97fcb77fc757fc337fbf27fbb17fb707fb307faf0,
        0x7fab07fa717fa327f9f37f9b47f9767f9387f8fa7f8bc7f87f7f8427f8067f7c,
        0x97f78d7f7517f7167f6da7f69f7f6657f62a7f5f07f5b67f57c7f5437f5097f4,
        0xd07f4987f45f7f4277f3ef7f3b77f37f7f3487f3117f2da7f2a47f26d7f2377f,
        0x2017f1cb7f1967f1617f12b7f0f77f0c27f08e7f0597f0257eff27efbe7ef8b7,
        0xef587ef257eef27eebf7ee8d7ee5b7ee297edf77edc67ed947ed637ed327ed02,
        0x7ecd17eca17ec707ec407ec117ebe17ebb17eb827eb537eb247eaf57eac77ea9,
        0x87ea6a7ea3c7ea0e7e9e17e9b37e9867e9597e92c7e8ff7e8d27e8a57e8797e8,
        0x4d7e8217e7f57e7c97e79e7e7727e7477e71c7e6f17e6c67e69c7e6717e6477e,
        0x61d7e5f37e5c97e59f7e5767e54c7e5237e4fa7e4d17e4a87e47f7e4577e42e7,
        0xe4067e3de7e3b67e38e7e3667e33f7e3177e2f07e2c97e2a27e27b7e2547e22d,
        0x7e2077e1e07e1ba7e1947e16e7e1487e1227e0fd7e0d77e0b27e08d7e0677e04,
        0x27e01e7dff97dfd47dfb07df8b7df677df437df1f7defb7ded77deb37de907de,
        0x6c7de497de267de037dde07ddbd7dd9a7dd777dd557dd327dd107dcee7dccb7d,
        0xca97dc887dc667dc447dc227dc017dbe07dbbe7db9d7db7c7db5b7db3a7db1a7,
        0xdaf97dad87dab87da987da777da577da377da177d9f77d9d87d9b87d9987d979,
        0x7d9597d93a7d91b7d8fc7d8dd7d8be7d89f7d8817d8627d8437d8257d8077d7e,
        0x87d7ca7d7ac7d78e7d7707d7537d7357d7177d6fa7d6dc7d6bf7d6a27d6857d6,
        0x677d64a7d62e7d6117d5f47d5d77d5bb7d59e7d5827d5657d5497d52d7d5117d,
        0x4f57d4d97d4bd7d4a27d4867d46a7d44f7d4337d4187d3fd7d3e27d3c67d3ab7,
        0xd3907d3767d35b7d3407d3257d30b7d2f07d2d67d2bc7d2a17d2877d26d7d253,
        0x7d2397d21f7d2057d1ec7d1d27d1b87d19f7d1857d16c7d1537d13a7d1207d10,
        0x77d0ee7d0d57d0bd7d0a47d08b7d0727d05a7d0417d0297d0107cff87cfe07cf,
        0xc87cfb07cf987cf807cf687cf507cf387cf207cf097cef17ceda7cec27ceab7c,
        0xe947ce7c7ce657ce4e7ce377ce207ce097cdf27cddb7cdc57cdae7cd977cd817,
        0xcd6a7cd547cd3e7cd277cd117ccfb7cce57cccf7ccb97cca37cc8d7cc777cc62,
        0x7cc4c7cc367cc217cc0b7cbf67cbe17cbcb7cbb67cba17cb8c7cb777cb627cb4,
        0xd7cb387cb237cb0e7caf97cae57cad07cabc7caa77ca937ca7e7ca6a7ca567ca,
        0x427ca2d7ca197ca057c9f17c9dd7c9c97c9b67c9a27c98e7c97a7c9677c9537c,
        0x9407c92c7c9197c9067c8f27c8df7c8cc7c8b97c8a67c8937c8807c86d7c85a7,
        0xc8477c8357c8227c80f7c7fd7c7ea7c7d87c7c57c7b37c7a17c78e7c77c7c76a,
        0x7c7587c7467c7347c7227c7107c6fe7c6ec7c6da7c6c97c6b77c6a57c6947c68,
        0x27c6717c65f7c64e7c63d7c62c7c61a7c6097c5f87c5e77c5d67c5c57c5b47c5,
        0xa37c5927c5827c5717c5607c54f7c53f7c52e7c51e7c50d7c4fd7c4ed7c4dc7c,
        0x4cc7c4bc7c4ac7c49c7c48c7c47b7c46c7c45c7c44c7c43c7c42c7c41c7c40d7,
        0xc3fd7c3ed7c3de7c3ce7c3bf7c3af7c3a07c3917c3817c3727c3637c3547c345,
        0x7c3367c3267c3187c3097c2fa7c2eb7c2dc7c2cd7c2bf7c2b07c2a17c2937c28,
        0x47c2767c2677c2597c24a7c23c7c22e7c2207c2117c2037c1f57c1e77c1d97c1,
        0xcb7c1bd7c1af7c1a17c1947c1867c1787c16a7c15d7c14f7c1427c1347c1277c,
        0x1197c10c7c0fe7c0f17c0e47c0d77c0ca7c0bc7c0af7c0a27c0957c0887c07b7,
        0xc06e7c0627c0557c0487c03b7c02f7c0227c0157c0097bffc7bff07bfe37bfd7,
        0x7bfcb7bfbe7bfb27bfa67bf9a7bf8d7bf817bf757bf697bf5d7bf517bf457bf3,
        0x97bf2e7bf227bf167bf0a7beff7bef37bee77bedc7bed07bec57beb97beae7be,
        0xa37be977be8c7be817be767be6a7be5f7be547be497be3e7be337be287be1d7b,
        0xe137be087bdfd7bdf27bde87bddd7bdd27bdc87bdbd7bdb37bda87bd9e7bd937,
        0xbd897bd7f7bd747bd6a7bd607bd567bd4c7bd427bd387bd2d7bd247bd1a7bd10,
        0x7bd067bcfc7bcf27bce87bcdf7bcd57bccb7bcc27bcb87bcaf7bca57bc9c7bc9,
        0x37bc897bc807bc777bc6d7bc647bc5b7bc527bc497bc407bc377bc2e7bc257bc,
        0x1c7bc137bc0a7bc017bbf87bbf07bbe77bbde7bbd67bbcd7bbc57bbbc7bbb47b,
        0xbab7bba37bb9a7bb927bb8a7bb827bb797bb717bb697bb617bb597bb517bb497,
        0xbb417bb397bb317bb297bb227bb1a7bb127bb0a7bb037bafb7baf47baec7bae4,
        0x7badd7bad67bace7bac77babf7bab87bab17baaa7baa37ba9b7ba947ba8d7ba8,
        0x67ba7f7ba787ba717ba6b7ba647ba5d7ba567ba4f7ba497ba427ba3b7ba357ba,
        0x2e7ba287ba217ba1b7ba157ba0e7ba087ba027b9fb7b9f57b9ef7b9e97b9e37b,
        0x9dd7b9d77b9d17b9cb7b9c57b9bf7b9b97b9b37b9ad7b9a87b9a27b99c7b9977,
        0xb9917b98c7b9867b9817b97b7b9767b9707b96b7b9667b9617b95b7b9567b951,
        0x7b94c7b9477b9427b93d7b9387b9337b92e7b9297b9257b9207b91b7b9167b91,
        0x27b90d7b9097b9047b9007b8fb7b8f77b8f27b8ee7b8ea7b8e57b8e17b8dd7b8,
        0xd97b8d57b8d17b8cd7b8c97b8c57b8c17b8bd7b8b97b8b57b8b17b8ae7b8aa7b,
        0x8a67b8a37b89f7b89c7b8987b8957b8917b88e7b88a7b8877b8847b8817b87d7,
        0xb87a7b8777b8747b8717b86e7b86b7b8687b8657b8627b8607b85d7b85a7b857,
        0x7b8557b8527b8507b84d7b84b7b8487b8467b8437b8417b83f7b83c7b83a7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8267b8257b8237b8217b8,
        0x207b81e7b81c7b81b7b8197b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 240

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
        checkHeight grid (reachTick 206 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P240
