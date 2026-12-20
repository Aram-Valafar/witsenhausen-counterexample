import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086ff086fc186f7386f0786e7f86ddf86d2386c5486b7186a7c869778686,
        0x68674986623864f5863c28628a861508601285ed385d9585c5885b1b859df858,
        0xa68576f8563b8550a853dc852b18518a8506884f4884e2d84d1484c0084af084,
        0x9e4848db847d6846d5845d7844dd843e7842f484204841188402f83f4a83e678,
        0x3d8883cac83bd383afd83a29839598388b837c0836f7836318356e834ad833ef,
        0x8333383279831c18310c8305982fa882ef982e4d82da282cf982c5282bad82b0,
        0xa82a68829c98292b8288f827f48275c826c48262f8259b8250882477823e7823,
        0x59822cc82241821b78212e820a68202081f9b81f1881e9581e1481d9481d1581,
        0xc9781c1b81b9f81b2581aab81a33819bc81946818d08185c817e981776817058,
        0x169481625815b681548814db8146f814048139981330812c78125f811f881191,
        0x8112b810c68106280fff80f9c80f3a80ed980e7880e1880db980d5a80cfc80c9,
        0xf80c4280be680b8b80b3080ad680a7c80a23809cb809738091c808c58086f808,
        0x19807c4807708071c806c88067580623805d18057f8052f804de8048e8043f80,
        0x3f0803a18035380306802b88026c8021f801d4801888013d800f3800a98005f8,
        0x00167ffcd7ff847ff3c7fef57fead7fe677fe207fdda7fd947fd4f7fd0a7fcc5,
        0x7fc817fc3d7fbf97fbb67fb737fb317faef7faad7fa6b7fa2a7f9e97f9a97f96,
        0x97f9297f8e97f8aa7f86b7f82d7f7ee7f7b07f7737f7357f6f87f6bb7f67f7f6,
        0x437f6077f5cb7f5907f5547f51a7f4df7f4a57f46b7f4317f3f87f3be7f3857f,
        0x34d7f3147f2dc7f2a47f26c7f2357f1fe7f1c77f1907f15a7f1247f0ee7f0b87,
        0xf0827f04d7f0187efe37efaf7ef7a7ef467ef127eede7eeab7ee787ee457ee12,
        0x7eddf7edad7ed7a7ed487ed177ece57ecb47ec827ec517ec217ebf07ebc07eb8,
        0xf7eb5f7eb307eb007ead17eaa17ea727ea437ea157e9e67e9b87e98a7e95c7e9,
        0x2e7e9007e8d37e8a67e8797e84c7e81f7e7f27e7c67e79a7e76e7e7427e7167e,
        0x6ea7e6bf7e6947e6697e63e7e6137e5e87e5be7e5947e5697e53f7e5167e4ec7,
        0xe4c27e4997e4707e4477e41e7e3f57e3cc7e3a47e37b7e3537e32b7e3037e2dc,
        0x7e2b47e28c7e2657e23e7e2177e1f07e1c97e1a27e17c7e1557e12f7e1097e0e,
        0x37e0bd7e0977e0727e04c7e0277e0017dfdc7dfb77df937df6e7df497df257df,
        0x007dedc7deb87de947de707de4c7de297de057dde27ddbe7dd9b7dd787dd557d,
        0xd327dd107dced7dcca7dca87dc867dc647dc427dc207dbfe7dbdc7dbbb7db997,
        0xdb787db567db357db147daf37dad27dab17da917da707da507da2f7da0f7d9ef,
        0x7d9cf7d9af7d98f7d9707d9507d9307d9117d8f27d8d27d8b37d8947d8757d85,
        0x67d8377d8197d7fa7d7dc7d7bd7d79f7d7817d7637d7457d7277d7097d6eb7d6,
        0xce7d6b07d6927d6757d6587d63b7d61d7d6007d5e37d5c77d5aa7d58d7d5717d,
        0x5547d5387d51b7d4ff7d4e37d4c77d4ab7d48f7d4737d4577d43c7d4207d4047,
        0xd3e97d3ce7d3b27d3977d37c7d3617d3467d32b7d3107d2f67d2db7d2c07d2a6,
        0x7d28c7d2717d2577d23d7d2237d2097d1ef7d1d57d1bb7d1a17d1887d16e7d15,
        0x57d13b7d1227d1097d0ef7d0d67d0bd7d0a47d08b7d0737d05a7d0417d0287d0,
        0x107cff77cfdf7cfc77cfae7cf967cf7e7cf667cf4e7cf367cf1e7cf067ceef7c,
        0xed77cebf7cea87ce907ce797ce627ce4a7ce337ce1c7ce057cdee7cdd77cdc07,
        0xcdaa7cd937cd7c7cd657cd4f7cd387cd227cd0c7ccf57ccdf7ccc97ccb37cc9d,
        0x7cc877cc717cc5b7cc457cc307cc1a7cc047cbef7cbd97cbc47cbaf7cb997cb8,
        0x47cb6f7cb5a7cb457cb307cb1b7cb067caf17cadc7cac87cab37ca9e7ca8a7ca,
        0x757ca617ca4c7ca387ca247ca107c9fc7c9e87c9d37c9c07c9ac7c9987c9847c,
        0x9707c95d7c9497c9357c9227c90e7c8fb7c8e87c8d47c8c17c8ae7c89b7c8887,
        0xc8757c8627c84f7c83c7c8297c8167c8047c7f17c7de7c7cc7c7b97c7a77c794,
        0x7c7827c7707c75e7c74b7c7397c7277c7157c7037c6f17c6df7c6ce7c6bc7c6a,
        0xa7c6987c6877c6757c6647c6527c6417c62f7c61e7c60d7c5fc7c5ea7c5d97c5,
        0xc87c5b77c5a67c5957c5847c5747c5637c5527c5417c5317c5207c5107c4ff7c,
        0x4ef7c4de7c4ce7c4be7c4ad7c49d7c48d7c47d7c46d7c45d7c44d7c43d7c42d7,
        0xc41d7c40d7c3fe7c3ee7c3de7c3cf7c3bf7c3b07c3a07c3917c3817c3727c363,
        0x7c3547c3447c3357c3267c3177c3087c2f97c2ea7c2db7c2cc7c2be7c2af7c2a,
        0x07c2927c2837c2747c2667c2577c2497c23b7c22c7c21e7c2107c2027c1f37c1,
        0xe57c1d77c1c97c1bb7c1ad7c19f7c1917c1847c1767c1687c15a7c14d7c13f7c,
        0x1327c1247c1177c1097c0fc7c0ee7c0e17c0d47c0c77c0b97c0ac7c09f7c0927,
        0xc0857c0787c06b7c05e7c0517c0457c0387c02b7c01e7c0127c0057bff97bfec,
        0x7bfe07bfd37bfc77bfba7bfae7bfa27bf967bf897bf7d7bf717bf657bf597bf4,
        0xd7bf417bf357bf297bf1d7bf127bf067befa7beee7bee37bed77becc7bec07be,
        0xb57bea97be9e7be937be877be7c7be717be657be5a7be4f7be447be397be2e7b,
        0xe237be187be0d7be027bdf87bded7bde27bdd87bdcd7bdc27bdb87bdad7bda37,
        0xbd987bd8e7bd837bd797bd6f7bd657bd5a7bd507bd467bd3c7bd327bd287bd1e,
        0x7bd147bd0a7bd007bcf67bcec7bce37bcd97bccf7bcc67bcbc7bcb27bca97bc9,
        0xf7bc967bc8d7bc837bc7a7bc717bc677bc5e7bc557bc4c7bc437bc397bc307bc,
        0x277bc1e7bc167bc0d7bc047bbfb7bbf27bbea7bbe17bbd87bbd07bbc77bbbe7b,
        0xbb67bbad7bba57bb9d7bb947bb8c7bb847bb7b7bb737bb6b7bb637bb5b7bb537,
        0xbb4b7bb437bb3b7bb337bb2b7bb237bb1b7bb147bb0c7bb047bafc7baf57baed,
        0x7bae67bade7bad77bacf7bac87bac17bab97bab27baab7baa47ba9c7ba957ba8,
        0xe7ba877ba807ba797ba727ba6b7ba647ba5e7ba577ba507ba497ba437ba3c7ba,
        0x357ba2f7ba287ba227ba1b7ba157ba0e7ba087ba027b9fc7b9f57b9ef7b9e97b,
        0x9e37b9dd7b9d77b9d17b9cb7b9c57b9bf7b9b97b9b37b9ad7b9a87b9a27b99c7,
        0xb9977b9917b98b7b9867b9807b97b7b9767b9707b96b7b9667b9607b95b7b956,
        0x7b9517b94c7b9477b9427b93d7b9387b9337b92e7b9297b9247b91f7b91b7b91,
        0x67b9117b90d7b9087b9047b8ff7b8fb7b8f67b8f27b8ed7b8e97b8e57b8e17b8,
        0xdc7b8d87b8d47b8d07b8cc7b8c87b8c47b8c07b8bc7b8b87b8b47b8b17b8ad7b,
        0x8a97b8a67b8a27b89e7b89b7b8977b8947b8907b88d7b88a7b8867b8837b8807,
        0xb87d7b8797b8767b8737b8707b86d7b86a7b8677b8647b8627b85f7b85c7b859,
        0x7b8577b8547b8517b84f7b84c7b84a7b8477b8457b8437b8407b83e7b83c7b83,
        0xa7b8377b8357b8337b8317b82f7b82d7b82b7b8297b8287b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80e7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ff886fd886f9a86f3c86ec286e2e86d8086cbb86be286af5869f8868ed867d,
        0x6866b58658a8645a86324861eb860af85f7185e3285cf485bb785a7b85940858,
        0x08856d3855a185471853458521c850f784fd684eb984d9f84c8984b7784a6984,
        0x95e84857847548465584559844618436c8427b8418d840a383fbc83ed883df78,
        0x3d1983c3f83b6783a92839c0838f1838248375b83694835cf8350d8344d83390,
        0x832d58321d83166830b28300082f5082ea282df782d4d82ca582bff82b5b82ab,
        0x982a188297a828dc82841827a88271082679825e482551824bf8242f823a0823,
        0x1282286821fb82172820ea8206381fde81f5981ed681e5481dd481d5481cd681,
        0xc5981bdd81b6281ae881a6f819f7819808190b8189681822817af8173d816cc8,
        0x165c815ed8157f81511814a581439813ce81364812fb812938122b811c48115e,
        0x810f9810948103080fcd80f6b80f0980ea880e4880de880d8980d2b80ccd80c7,
        0x080c1480bb880b5d80b0380aa980a4f809f78099f80947808f08089a80844807,
        0xee8079a80745806f28069f8064c805fa805a88055780506804b6804668041780,
        0x3c88037a8032c802df8029280245801f9801ae8016380118800ce800848003a7,
        0xfff17ffa97ff607ff187fed17fe8a7fe437fdfd7fdb77fd717fd2c7fce77fca3,
        0x7fc5f7fc1b7fbd87fb957fb527fb107face7fa8c7fa4b7fa0a7f9c97f9897f94,
        0x97f9097f8ca7f88b7f84c7f80d7f7cf7f7917f7547f7177f6da7f69d7f6617f6,
        0x247f5e97f5ad7f5727f5377f4fc7f4c27f4887f44e7f4147f3db7f3a27f3697f,
        0x3307f2f87f2c07f2887f2517f2197f1e27f1ab7f1757f13f7f1087f0d37f09d7,
        0xf0687f0327effd7efc97ef947ef607ef2c7eef87eec57ee917ee5e7ee2b7edf8,
        0x7edc67ed937ed617ed2f7ecfe7eccc7ec9b7ec6a7ec397ec087ebd87eba87eb7,
        0x77eb487eb187eae87eab97ea8a7ea5b7ea2c7e9fd7e9cf7e9a17e9737e9457e9,
        0x177e8ea7e8bc7e88f7e8627e8357e8097e7dc7e7b07e7847e7587e72c7e7007e,
        0x6d57e6a97e67e7e6537e6287e5fe7e5d37e5a97e57e7e5547e52a7e5017e4d77,
        0xe4ae7e4847e45b7e4327e4097e3e17e3b87e3907e3677e33f7e3177e2ef7e2c8,
        0x7e2a07e2797e2517e22a7e2037e1dc7e1b67e18f7e1687e1427e11c7e0f67e0d,
        0x07e0aa7e0847e05f7e0397e0147dfef7dfca7dfa57df807df5b7df377df127de,
        0xee7deca7dea67de827de5e7de3a7de177ddf37ddd07ddad7dd8a7dd677dd447d,
        0xd217dcfe7dcdc7dcb97dc977dc757dc537dc317dc0f7dbed7dbcb7dbaa7db887,
        0xdb677db467db257db047dae37dac27daa17da817da607da407da1f7d9ff7d9df,
        0x7d9bf7d99f7d97f7d9607d9407d9217d9017d8e27d8c37d8a47d8857d8667d84,
        0x77d8287d8097d7eb7d7cd7d7ae7d7907d7727d7547d7367d7187d6fa7d6dc7d6,
        0xbf7d6a17d6847d6667d6497d62c7d60f7d5f27d5d57d5b87d59b7d57f7d5627d,
        0x5467d5297d50d7d4f17d4d57d4b97d49d7d4817d4657d4497d42e7d4127d3f77,
        0xd3db7d3c07d3a57d38a7d36f7d3547d3397d31e7d3037d2e87d2ce7d2b37d299,
        0x7d27e7d2647d24a7d2307d2167d1fc7d1e27d1c87d1ae7d1957d17b7d1617d14,
        0x87d12f7d1157d0fc7d0e37d0ca7d0b17d0987d07f7d0667d04d7d0357d01c7d0,
        0x047cfeb7cfd37cfbb7cfa27cf8a7cf727cf5a7cf427cf2a7cf127cefb7cee37c,
        0xecb7ceb47ce9c7ce857ce6d7ce567ce3f7ce287ce117cdfa7cde37cdcc7cdb57,
        0xcd9e7cd877cd717cd5a7cd447cd2d7cd177cd017ccea7ccd47ccbe7cca87cc92,
        0x7cc7c7cc667cc507cc3b7cc257cc0f7cbfa7cbe47cbcf7cbb97cba47cb8f7cb7,
        0x97cb647cb4f7cb3a7cb257cb107cafb7cae77cad27cabd7caa97ca947ca7f7ca,
        0x6b7ca577ca427ca2e7ca1a7ca067c9f27c9de7c9ca7c9b67c9a27c98e7c97a7c,
        0x9667c9537c93f7c92c7c9187c9057c8f17c8de7c8cb7c8b77c8a47c8917c87e7,
        0xc86b7c8587c8457c8327c8207c80d7c7fa7c7e87c7d57c7c37c7b07c79e7c78b,
        0x7c7797c7677c7547c7427c7307c71e7c70c7c6fa7c6e87c6d67c6c57c6b37c6a,
        0x17c6907c67e7c66c7c65b7c6497c6387c6277c6157c6047c5f37c5e27c5d17c5,
        0xc07c5af7c59e7c58d7c57c7c56b7c55a7c54a7c5397c5287c5187c5077c4f77c,
        0x4e67c4d67c4c67c4b57c4a57c4957c4857c4757c4657c4557c4457c4357c4257,
        0xc4157c4067c3f67c3e67c3d77c3c77c3b77c3a87c3987c3897c37a7c36a7c35b,
        0x7c34c7c33d7c32e7c31f7c3107c3017c2f27c2e37c2d47c2c57c2b67c2a87c29,
        0x97c28a7c27c7c26d7c25f7c2507c2427c2337c2257c2177c2097c1fa7c1ec7c1,
        0xde7c1d07c1c27c1b47c1a67c1987c18a7c17d7c16f7c1617c1547c1467c1387c,
        0x12b7c11d7c1107c1027c0f57c0e87c0da7c0cd7c0c07c0b37c0a67c0997c08c7,
        0xc07f7c0727c0657c0587c04b7c03e7c0317c0257c0187c00b7bfff7bff27bfe6,
        0x7bfd97bfcd7bfc17bfb47bfa87bf9c7bf8f7bf837bf777bf6b7bf5f7bf537bf4,
        0x77bf3b7bf2f7bf237bf177bf0c7bf007bef47bee97bedd7bed17bec67beba7be,
        0xaf7bea47be987be8d7be827be767be6b7be607be557be4a7be3f7be347be297b,
        0xe1e7be137be087bdfd7bdf27bde87bddd7bdd27bdc87bdbd7bdb27bda87bd9d7,
        0xbd937bd897bd7e7bd747bd6a7bd5f7bd557bd4b7bd417bd377bd2d7bd237bd19,
        0x7bd0f7bd057bcfb7bcf17bce87bcde7bcd47bcca7bcc17bcb77bcae7bca47bc9,
        0xb7bc917bc887bc7e7bc757bc6c7bc637bc597bc507bc477bc3e7bc357bc2c7bc,
        0x237bc1a7bc117bc087bbff7bbf77bbee7bbe57bbdc7bbd47bbcb7bbc37bbba7b,
        0xbb27bba97bba17bb987bb907bb887bb7f7bb777bb6f7bb677bb5f7bb577bb4f7,
        0xbb477bb3f7bb377bb2f7bb277bb1f7bb177bb107bb087bb007baf97baf17bae9,
        0x7bae27bada7bad37bacc7bac47babd7bab67baae7baa77baa07ba997ba927ba8,
        0xb7ba847ba7d7ba767ba6f7ba687ba617ba5a7ba537ba4d7ba467ba3f7ba397ba,
        0x327ba2c7ba257ba1f7ba187ba127ba0b7ba057b9ff7b9f87b9f27b9ec7b9e67b,
        0x9e07b9da7b9d47b9ce7b9c87b9c27b9bc7b9b67b9b07b9ab7b9a57b99f7b9997,
        0xb9947b98e7b9897b9837b97e7b9787b9737b96e7b9687b9637b95e7b9587b953,
        0x7b94e7b9497b9447b93f7b93a7b9357b9307b92b7b9277b9227b91d7b9187b91,
        0x47b90f7b90a7b9067b9017b8fd7b8f87b8f47b8f07b8eb7b8e77b8e37b8de7b8,
        0xda7b8d67b8d27b8ce7b8ca7b8c67b8c27b8be7b8ba7b8b67b8b37b8af7b8ab7b,
        0x8a77b8a47b8a07b89d7b8997b8967b8927b88f7b88b7b8887b8857b8817b87e7,
        0xb87b7b8787b8757b8727b86f7b86c7b8697b8667b8637b8607b85d7b85b7b858,
        0x7b8557b8537b8507b84e7b84b7b8497b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8127b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 252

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
        checkHeight grid (reachTick 206 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P252
