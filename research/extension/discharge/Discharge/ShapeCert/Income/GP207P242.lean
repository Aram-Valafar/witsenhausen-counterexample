import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fd847f4847e5847d1847b784797847718474784716846e1846a68466,
        0x784623845da8458c8453b844e58448b8442e843cd84368843018429684228841,
        0xb884145840d08405883fdf83f6383ee683e6783de783d6683ce383c5f83bda83,
        0xb5483ace83a46839be83936838ae838258379b8371283688835ff83575834ec8,
        0x3462833d983350832c78323f831b78312f830a88302182f9b82f1582e9082e0b,
        0x82d8782d0382c8082bfd82b7b82afa82a7a829fa8297b828fc8287e828018278,
        0x5827098268e826138259982521824a882431823ba82344822ce8225a821e6821,
        0x72821008208e8201d81fac81f3c81ecd81e5f81df181d8481d1881cac81c4181,
        0xbd681b6d81b0481a9b81a34819cc81966819008189b81836817d28176f8170c8,
        0x16aa81649815e88158781528814c88146a8140c813ae81351812f5812998123e,
        0x811e3811898112f810d68107d8102580fce80f7780f2080eca80e7480e1f80dc,
        0xb80d7680d2380cd080c7d80c2b80bd980b8780b3780ae680a9680a47809f7809,
        0xa98095b8090d808bf8087280826807d98078e80742806f7806ad806638061980,
        0x5cf805868053e804f5804ae804668041f803d8803928034c80306802c08027b8,
        0x0237801f2801ae8016b80127800e4800a28005f8001d7ffdc7ff9a7ff597ff18,
        0x7fed87fe987fe587fe187fdd97fd9a7fd5b7fd1d7fcdf7fca17fc647fc267fbe,
        0xa7fbad7fb717fb347faf97fabd7fa827fa477fa0c7f9d17f9977f95d7f9247f8,
        0xea7f8b17f8787f83f7f8077f7ce7f7977f75f7f7277f6f07f6b97f6827f64c7f,
        0x6157f5df7f5a97f5747f53e7f5097f4d47f49f7f46b7f4377f4037f3cf7f39b7,
        0xf3677f3347f3017f2ce7f29c7f2697f2377f2057f1d37f1a27f1707f13f7f10e,
        0x7f0dd7f0ad7f07c7f04c7f01c7efec7efbc7ef8d7ef5d7ef2e7eeff7eed07eea,
        0x27ee737ee457ee177ede97edbb7ed8e7ed607ed337ed067ecd97ecad7ec807ec,
        0x547ec277ebfb7ebd07eba47eb787eb4d7eb227eaf77eacc7eaa17ea767ea4c7e,
        0xa217e9f77e9cd7e9a37e97a7e9507e9277e8fd7e8d47e8ab7e8827e85a7e8317,
        0xe8097e7e17e7b87e7907e7697e7417e7197e6f27e6cb7e6a37e67c7e6567e62f,
        0x7e6087e5e27e5bb7e5957e56f7e5497e5237e4fd7e4d87e4b27e48d7e4687e44,
        0x37e41e7e3f97e3d47e3b07e38b7e3677e3437e31e7e2fa7e2d77e2b37e28f7e2,
        0x6c7e2487e2257e2027e1df7e1bc7e1997e1767e1537e1317e10f7e0ec7e0ca7e,
        0x0a87e0867e0647e0427e0217dfff7dfde7dfbd7df9b7df7a7df597df387df187,
        0xdef77ded67deb67de957de757de557de357de157ddf57ddd57ddb57dd967dd76,
        0x7dd577dd387dd187dcf97dcda7dcbb7dc9d7dc7e7dc5f7dc417dc227dc047dbe,
        0x67dbc77dba97db8b7db6d7db507db327db147daf77dad97dabc7da9f7da817da,
        0x647da477da2a7da0e7d9f17d9d47d9b77d99b7d97f7d9627d9467d92a7d90e7d,
        0x8f27d8d67d8ba7d89e7d8827d8677d84b7d8307d8157d7f97d7de7d7c37d7a87,
        0xd78d7d7727d7577d73d7d7227d7077d6ed7d6d27d6b87d69e7d6847d66a7d650,
        0x7d6367d61c7d6027d5e87d5ce7d5b57d59b7d5827d5697d54f7d5367d51d7d50,
        0x47d4eb7d4d27d4b97d4a07d4877d46f7d4567d43e7d4257d40d7d3f57d3dc7d3,
        0xc47d3ac7d3947d37c7d3647d34c7d3357d31d7d3057d2ee7d2d67d2bf7d2a77d,
        0x2907d2797d2627d24b7d2347d21d7d2067d1ef7d1d87d1c17d1ab7d1947d17e7,
        0xd1677d1517d13a7d1247d10e7d0f87d0e27d0cc7d0b67d0a07d08a7d0747d05f,
        0x7d0497d0337d01e7d0087cff37cfdd7cfc87cfb37cf9e7cf897cf747cf5f7cf4,
        0xa7cf357cf207cf0b7cef67cee27cecd7ceb97cea47ce907ce7b7ce677ce537ce,
        0x3f7ce2b7ce167ce027cdee7cddb7cdc77cdb37cd9f7cd8b7cd787cd647cd517c,
        0xd3d7cd2a7cd167cd037ccf07ccdd7ccca7ccb67cca37cc907cc7d7cc6b7cc587,
        0xcc457cc327cc207cc0d7cbfa7cbe87cbd57cbc37cbb17cb9e7cb8c7cb7a7cb68,
        0x7cb567cb447cb327cb207cb0e7cafc7caea7cad87cac77cab57caa37ca927ca8,
        0x07ca6f7ca5e7ca4c7ca3b7ca2a7ca187ca077c9f67c9e57c9d47c9c37c9b27c9,
        0xa17c9917c9807c96f7c95e7c94e7c93d7c92d7c91c7c90c7c8fb7c8eb7c8db7c,
        0x8cb7c8ba7c8aa7c89a7c88a7c87a7c86a7c85a7c84a7c83a7c82b7c81b7c80b7,
        0xc7fc7c7ec7c7dc7c7cd7c7be7c7ae7c79f7c78f7c7807c7717c7627c7537c743,
        0x7c7347c7257c7167c7087c6f97c6ea7c6db7c6cc7c6be7c6af7c6a07c6927c68,
        0x37c6757c6667c6587c64a7c63b7c62d7c61f7c6117c6037c5f47c5e67c5d87c5,
        0xca7c5bc7c5af7c5a17c5937c5857c5787c56a7c55c7c54f7c5417c5347c5267c,
        0x5197c50b7c4fe7c4f17c4e47c4d67c4c97c4bc7c4af7c4a27c4957c4887c47b7,
        0xc46e7c4617c4557c4487c43b7c42e7c4227c4157c4097c3fc7c3f07c3e37c3d7,
        0x7c3cb7c3be7c3b27c3a67c39a7c38d7c3817c3757c3697c35d7c3517c3457c33,
        0xa7c32e7c3227c3167c30b7c2ff7c2f37c2e87c2dc7c2d17c2c57c2ba7c2ae7c2,
        0xa37c2987c28c7c2817c2767c26b7c2607c2557c24a7c23f7c2347c2297c21e7c,
        0x2137c2087c1fd7c1f37c1e87c1dd7c1d37c1c87c1be7c1b37c1a97c19e7c1947,
        0xc18a7c17f7c1757c16b7c1617c1567c14c7c1427c1387c12e7c1247c11a7c111,
        0x7c1077c0fd7c0f37c0e97c0e07c0d67c0cc7c0c37c0b97c0b07c0a67c09d7c09,
        0x37c08a7c0817c0787c06e7c0657c05c7c0537c04a7c0417c0387c02f7c0267c0,
        0x1d7c0147c00b7c0027bffa7bff17bfe87bfdf7bfd77bfce7bfc67bfbd7bfb57b,
        0xfac7bfa47bf9c7bf937bf8b7bf837bf7b7bf727bf6a7bf627bf5a7bf527bf4a7,
        0xbf427bf3a7bf327bf2b7bf237bf1b7bf137bf0c7bf047befc7bef57beed7bee6,
        0x7bede7bed77bed07bec87bec17beba7beb27beab7bea47be9d7be967be8f7be8,
        0x87be817be7a7be737be6c7be657be5e7be587be517be4a7be437be3d7be367be,
        0x307be297be237be1c7be167be107be097be037bdfd7bdf77bdf07bdea7bde47b,
        0xdde7bdd87bdd27bdcc7bdc67bdc07bdba7bdb57bdaf7bda97bda37bd9e7bd987,
        0xbd937bd8d7bd887bd827bd7d7bd777bd727bd6d7bd677bd627bd5d7bd587bd53,
        0x7bd4d7bd487bd437bd3e7bd397bd357bd307bd2b7bd267bd217bd1d7bd187bd1,
        0x37bd0f7bd0a7bd057bd017bcfc7bcf87bcf47bcef7bceb7bce77bce37bcde7bc,
        0xda7bcd67bcd27bcce7bcca7bcc67bcc27bcbe7bcba7bcb67bcb37bcaf7bcab7b,
        0xca87bca47bca07bc9d7bc997bc967bc927bc8f7bc8c7bc887bc857bc827bc7f7,
        0xbc7b7bc787bc757bc727bc6f7bc6c7bc697bc667bc637bc617bc5e7bc5b7bc58,
        0x7bc567bc537bc517bc4e7bc4c7bc497bc477bc447bc427bc407bc3d7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc147bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847ff847f9847ed847db847c4847a7847848475c8472f846fc846c4846878464,
        0x5845fe845b38456384510844b88445c843fd8439a84334842cb8425f841f0841,
        0x7e8410a840948401b83fa183f2483ea683e2783da683d2483ca083c1c83b9783,
        0xb1083a8a83a028397a838f183869837e083756836cd83643835ba83530834a68,
        0x341d833948330b83283831fb83173830eb8306482fde82f5882ed282e4d82dc8,
        0x82d4482cc182c3e82bbc82b3b82aba82a3a829ba8293b828bd8283f827c28274,
        0x6826cb82650825d68255d824e48246c823f58237f82309822948221f821ac821,
        0x39820c78205581fe481f7481f0581e9681e2881dba81d4e81ce281c7681c0c81,
        0xba181b3881acf81a6781a008199981933818cd8186881804817a18173d816db8,
        0x167981618815b781557814f8814998143b813dd8138081323812c78126b81210,
        0x811b68115c81102810aa8105180ff980fa280f4b80ef580e9f80e4a80df580da,
        0x080d4c80cf980ca680c5480c0280bb080b5f80b0e80abe80a6e80a1f809d0809,
        0x8280933808e6808998084c807ff807b3807688071d806d2806888063e805f480,
        0x5ab805628051a804d18048a80442803fb803b58036f80329802e38029e802598,
        0x0214801d08018c8014980106800c3800808003e7fffc7ffbb7ff7a7ff397fef8,
        0x7feb87fe787fe387fdf97fdb97fd7b7fd3c7fcfe7fcc07fc827fc457fc087fbc,
        0xb7fb8f7fb527fb167fadb7fa9f7fa647fa297f9ef7f9b47f97a7f9407f9077f8,
        0xcd7f8947f85b7f8237f7eb7f7b27f77b7f7437f70c7f6d47f69e7f6677f6307f,
        0x5fa7f5c47f58f7f5597f5247f4ef7f4ba7f4857f4517f41d7f3e97f3b57f3817,
        0xf34e7f31b7f2e87f2b57f2837f2507f21e7f1ec7f1ba7f1897f1587f1267f0f6,
        0x7f0c57f0947f0647f0347f0047efd47efa47ef757ef467ef177eee87eeb97ee8,
        0xb7ee5c7ee2e7ee007edd27eda57ed777ed4a7ed1d7ecf07ecc37ec967ec6a7ec,
        0x3e7ec117ebe57ebba7eb8e7eb637eb377eb0c7eae17eab67ea8b7ea617ea377e,
        0xa0c7e9e27e9b87e98e7e9657e93b7e9127e8e97e8c07e8977e86e7e8467e81d7,
        0xe7f57e7cd7e7a47e77d7e7557e72d7e7067e6de7e6b77e6907e6697e6427e61b,
        0x7e5f57e5ce7e5a87e5827e55c7e5367e5107e4eb7e4c57e4a07e47a7e4557e43,
        0x07e40b7e3e77e3c27e39d7e3797e3557e3307e30c7e2e87e2c57e2a17e27d7e2,
        0x5a7e2377e2137e1f07e1cd7e1aa7e1877e1657e1427e1207e0fd7e0db7e0b97e,
        0x0977e0757e0537e0327e0107dfef7dfcd7dfac7df8b7df6a7df497df287df077,
        0xdee77dec67dea67de857de657de457de257de057dde57ddc57dda67dd867dd67,
        0x7dd477dd287dd097dcea7dccb7dcac7dc8d7dc6f7dc507dc317dc137dbf57dbd,
        0x67dbb87db9a7db7c7db5f7db417db237db057dae87dacb7daad7da907da737da,
        0x567da397da1c7d9ff7d9e27d9c67d9a97d98d7d9707d9547d9387d91c7d9007d,
        0x8e47d8c87d8ac7d8907d8757d8597d83e7d8227d8077d7ec7d7d17d7b57d79a7,
        0xd7807d7657d74a7d72f7d7157d6fa7d6e07d6c57d6ab7d6917d6777d65d7d643,
        0x7d6297d60f7d5f57d5db7d5c27d5a87d58f7d5757d55c7d5437d5297d5107d4f,
        0x77d4de7d4c57d4ad7d4947d47b7d4637d44a7d4317d4197d4017d3e87d3d07d3,
        0xb87d3a07d3887d3707d3587d3407d3297d3117d2f97d2e27d2cb7d2b37d29c7d,
        0x2857d26d7d2567d23f7d2287d2117d1fa7d1e37d1cd7d1b67d19f7d1897d1727,
        0xd15c7d1467d12f7d1197d1037d0ed7d0d77d0c17d0ab7d0957d07f7d0697d054,
        0x7d03e7d0287d0137cffe7cfe87cfd37cfbe7cfa87cf937cf7e7cf697cf547cf3,
        0xf7cf2a7cf167cf017ceec7ced87cec37ceae7ce9a7ce867ce717ce5d7ce497ce,
        0x357ce217ce0c7cdf87cde57cdd17cdbd7cda97cd957cd827cd6e7cd5a7cd477c,
        0xd347cd207cd0d7ccfa7cce67ccd37ccc07ccad7cc9a7cc877cc747cc617cc4e7,
        0xcc3c7cc297cc167cc047cbf17cbdf7cbcc7cbba7cba87cb957cb837cb717cb5f,
        0x7cb4d7cb3b7cb297cb177cb057caf37cae17cad07cabe7caac7ca9b7ca897ca7,
        0x87ca667ca557ca447ca327ca217ca107c9ff7c9ee7c9dd7c9cc7c9bb7c9aa7c9,
        0x997c9887c9777c9677c9567c9467c9357c9247c9147c9047c8f37c8e37c8d37c,
        0x8c27c8b27c8a27c8927c8827c8727c8627c8527c8427c8337c8237c8137c8037,
        0xc7f47c7e47c7d57c7c57c7b67c7a67c7977c7887c7797c7697c75a7c74b7c73c,
        0x7c72d7c71e7c70f7c7007c6f17c6e27c6d47c6c57c6b67c6a87c6997c68b7c67,
        0xc7c66e7c65f7c6517c6427c6347c6267c6187c60a7c5fb7c5ed7c5df7c5d17c5,
        0xc37c5b67c5a87c59a7c58c7c57e7c5717c5637c5557c5487c53a7c52d7c51f7c,
        0x5127c5057c4f77c4ea7c4dd7c4d07c4c37c4b67c4a87c49b7c48e7c4827c4757,
        0xc4687c45b7c44e7c4417c4357c4287c41c7c40f7c4027c3f67c3ea7c3dd7c3d1,
        0x7c3c47c3b87c3ac7c3a07c3947c3877c37b7c36f7c3637c3577c34b7c3407c33,
        0x47c3287c31c7c3107c3057c2f97c2ed7c2e27c2d67c2cb7c2bf7c2b47c2a97c2,
        0x9d7c2927c2877c27c7c2707c2657c25a7c24f7c2447c2397c22e7c2237c2187c,
        0x20e7c2037c1f87c1ed7c1e37c1d87c1ce7c1c37c1b87c1ae7c1a47c1997c18f7,
        0xc1847c17a7c1707c1667c15c7c1517c1477c13d7c1337c1297c11f7c1157c10c,
        0x7c1027c0f87c0ee7c0e57c0db7c0d17c0c87c0be7c0b57c0ab7c0a27c0987c08,
        0xf7c0857c07c7c0737c06a7c0607c0577c04e7c0457c03c7c0337c02a7c0217c0,
        0x187c00f7c0077bffe7bff57bfec7bfe47bfdb7bfd37bfca7bfc17bfb97bfb17b,
        0xfa87bfa07bf977bf8f7bf877bf7f7bf777bf6e7bf667bf5e7bf567bf4e7bf467,
        0xbf3e7bf367bf2f7bf277bf1f7bf177bf107bf087bf007bef97bef17beea7bee2,
        0x7bedb7bed37becc7bec57bebd7beb67beaf7bea87bea07be997be927be8b7be8,
        0x47be7d7be767be6f7be697be627be5b7be547be4d7be477be407be3a7be337be,
        0x2d7be267be207be197be137be0c7be067be007bdfa7bdf37bded7bde77bde17b,
        0xddb7bdd57bdcf7bdc97bdc37bdbd7bdb87bdb27bdac7bda67bda17bd9b7bd957,
        0xbd907bd8a7bd857bd7f7bd7a7bd757bd6f7bd6a7bd657bd5f7bd5a7bd557bd50,
        0x7bd4b7bd467bd417bd3c7bd377bd327bd2d7bd287bd247bd1f7bd1a7bd167bd1,
        0x17bd0c7bd087bd037bcff7bcfa7bcf67bcf27bced7bce97bce57bce07bcdc7bc,
        0xd87bcd47bcd07bccc7bcc87bcc47bcc07bcbc7bcb87bcb57bcb17bcad7bca97b,
        0xca67bca27bc9f7bc9b7bc987bc947bc917bc8d7bc8a7bc877bc837bc807bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc5f7bc5d7bc5a7bc57,
        0x7bc547bc527bc4f7bc4d7bc4a7bc487bc457bc437bc417bc3f7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x1f7bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 242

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
        checkHeight grid (reachTick 207 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P242
