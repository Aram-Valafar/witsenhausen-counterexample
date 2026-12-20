import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P238

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000837fd837f5837e7837d4837bc8379e8377b8375383726836f4836bd8368,
        0x283642835fd835b48356883517834c38346b8340f833b08334e832e983281832,
        0x16831aa8313a830c88305482fdf82f6782eee82e7382df782d7982cfb82c7b82,
        0xbfa82b7982af682a73829f08296c828e782862827dd82757826d28264c825c68,
        0x2540824ba82435823af8232a822a5822208219c82118820948201181f8e81f0b,
        0x81e8981e0881d8781d0681c8681c0781b8881b0a81a8c81a0f81993819178189,
        0xc81821817a78172e816b58163d815c68154f814d981464813ef8137b81308812,
        0x9581223811b281141810d18106280ff380f8580f1780eab80e3f80dd380d6880,
        0xcfe80c9480c2b80bc380b5b80af480a8e80a28809c38095e808fa80896808348,
        0x07d1807708070e806ae8064e805ee8059080531804d38047680419803bd80362,
        0x80307802ac80252801f88019f80147800ef80097800407ffea7ff947ff3e7fee,
        0x97fe947fe407fded7fd997fd477fcf47fca27fc517fc007fbb07fb5f7fb107fa,
        0xc07fa727fa237f9d57f9887f93a7f8ee7f8a17f8557f80a7f7bf7f7747f7297f,
        0x6df7f6967f64d7f6047f5bb7f5737f52b7f4e47f49d7f4567f4107f3ca7f3847,
        0xf33f7f2fa7f2b57f2717f22d7f1e97f1a67f1637f1207f0de7f09c7f05a7f018,
        0x7efd77ef967ef567ef167eed67ee967ee577ee187edd97ed9b7ed5d7ed1f7ece,
        0x17eca47ec677ec2a7ebed7ebb17eb757eb3a7eafe7eac37ea887ea4d7ea137e9,
        0xd97e99f7e9657e92c7e8f37e8ba7e8817e8497e8117e7d97e7a17e76a7e7337e,
        0x6fc7e6c57e68e7e6587e6227e5ec7e5b77e5817e54c7e5177e4e27e4ae7e4797,
        0xe4457e4127e3de7e3aa7e3777e3447e3117e2df7e2ac7e27a7e2487e2167e1e4,
        0x7e1b37e1827e1507e1207e0ef7e0be7e08e7e05e7e02e7dffe7dfcf7df9f7df7,
        0x07df417df127dee37deb57de867de587de2a7ddfc7ddcf7dda17dd747dd477dd,
        0x1a7dced7dcc07dc947dc687dc3b7dc0f7dbe47dbb87db8c7db617db367db0b7d,
        0xae07dab57da8b7da607da367da0c7d9e27d9b87d98e7d9657d93b7d9127d8e97,
        0xd8c07d8977d86e7d8467d81d7d7f57d7cd7d7a57d77d7d7557d72e7d7067d6df,
        0x7d6b87d6917d66a7d6437d61c7d5f67d5d07d5a97d5837d55d7d5377d5117d4e,
        0xc7d4c67d4a17d47c7d4577d4327d40d7d3e87d3c37d39f7d37a7d3567d3327d3,
        0x0e7d2ea7d2c67d2a27d27f7d25b7d2387d2157d1f17d1ce7d1ab7d1897d1667d,
        0x1437d1217d0ff7d0dc7d0ba7d0987d0767d0547d0337d0117cff07cfce7cfad7,
        0xcf8c7cf6b7cf4a7cf297cf087cee77cec77cea67ce867ce667ce457ce257ce05,
        0x7cde57cdc67cda67cd867cd677cd487cd287cd097ccea7cccb7ccac7cc8d7cc6,
        0xe7cc507cc317cc137cbf47cbd67cbb87cb9a7cb7c7cb5e7cb407cb227cb057ca,
        0xe77caca7caac7ca8f7ca727ca557ca387ca1b7c9fe7c9e17c9c47c9a87c98b7c,
        0x96f7c9527c9367c91a7c8fe7c8e27c8c67c8aa7c88e7c8727c8577c83b7c8207,
        0xc8047c7e97c7ce7c7b37c7987c77d7c7627c7477c72c7c7117c6f77c6dc7c6c2,
        0x7c6a77c68d7c6737c6597c63f7c6257c60b7c5f17c5d77c5bd7c5a47c58a7c57,
        0x17c5577c53e7c5257c50c7c4f27c4d97c4c07c4a77c48f7c4767c45d7c4457c4,
        0x2c7c4137c3fb7c3e37c3ca7c3b27c39a7c3827c36a7c3527c33a7c3227c30b7c,
        0x2f37c2db7c2c47c2ac7c2957c27e7c2667c24f7c2387c2217c20a7c1f37c1dc7,
        0xc1c57c1ae7c1987c1817c16a7c1547c13d7c1277c1117c0fb7c0e47c0ce7c0b8,
        0x7c0a27c08c7c0767c0607c04b7c0357c01f7c00a7bff47bfdf7bfc97bfb47bf9,
        0xf7bf897bf747bf5f7bf4a7bf357bf207bf0b7bef77bee27becd7beb87bea47be,
        0x8f7be7b7be667be527be3e7be297be157be017bded7bdd97bdc57bdb17bd9d7b,
        0xd8a7bd767bd627bd4e7bd3b7bd277bd147bd007bced7bcda7bcc77bcb37bca07,
        0xbc8d7bc7a7bc677bc547bc417bc2e7bc1c7bc097bbf67bbe47bbd17bbbf7bbac,
        0x7bb9a7bb877bb757bb637bb517bb3f7bb2c7bb1a7bb087baf67bae57bad37bac,
        0x17baaf7ba9d7ba8c7ba7a7ba697ba577ba467ba347ba237ba127ba007b9ef7b9,
        0xde7b9cd7b9bc7b9ab7b99a7b9897b9787b9677b9577b9467b9357b9257b9147b,
        0x9047b8f37b8e37b8d27b8c27b8b27b8a27b8917b8817b8717b8617b8517b8417,
        0xb8317b8217b8127b8027b7f27b7e27b7d37b7c37b7b47b7a47b7957b7857b776,
        0x7b7677b7577b7487b7397b72a7b71b7b70c7b6fd7b6ee7b6df7b6d07b6c17b6b,
        0x27b6a47b6957b6867b6787b6697b65b7b64c7b63e7b62f7b6217b6137b6057b5,
        0xf67b5e87b5da7b5cc7b5be7b5b07b5a27b5947b5867b5787b56b7b55d7b54f7b,
        0x5427b5347b5267b5197b50c7b4fe7b4f17b4e37b4d67b4c97b4bc7b4ae7b4a17,
        0xb4947b4877b47a7b46d7b4607b4537b4467b43a7b42d7b4207b4137b4077b3fa,
        0x7b3ee7b3e17b3d57b3c87b3bc7b3b07b3a37b3977b38b7b37f7b3727b3667b35,
        0xa7b34e7b3427b3367b32a7b31e7b3137b3077b2fb7b2ef7b2e47b2d87b2cd7b2,
        0xc17b2b57b2aa7b29f7b2937b2887b27d7b2717b2667b25b7b2507b2457b23a7b,
        0x22f7b2247b2197b20e7b2037b1f87b1ed7b1e27b1d87b1cd7b1c27b1b87b1ad7,
        0xb1a37b1987b18e7b1837b1797b16f7b1647b15a7b1507b1467b13c7b1317b127,
        0x7b11d7b1137b1097b1007b0f67b0ec7b0e27b0d87b0cf7b0c57b0bb7b0b27b0a,
        0x87b09f7b0957b08c7b0827b0797b0707b0667b05d7b0547b04b7b0427b0387b0,
        0x2f7b0267b01d7b0147b00c7b0037affa7aff17afe87afe07afd77afce7afc67a,
        0xfbd7afb47afac7afa47af9b7af937af8a7af827af7a7af727af697af617af597,
        0xaf517af497af417af397af317af297af217af1a7af127af0a7af027aefb7aef3,
        0x7aeeb7aee47aedc7aed57aecd7aec67aebf7aeb77aeb07aea97aea27ae9a7ae9,
        0x37ae8c7ae857ae7e7ae777ae707ae697ae627ae5b7ae557ae4e7ae477ae407ae,
        0x3a7ae337ae2d7ae267ae1f7ae197ae137ae0c7ae067adff7adf97adf37aded7a,
        0xde77ade07adda7add47adce7adc87adc27adbc7adb77adb17adab7ada57ad9f7,
        0xad9a7ad947ad8f7ad897ad837ad7e7ad797ad737ad6e7ad687ad637ad5e7ad59,
        0x7ad537ad4e7ad497ad447ad3f7ad3a7ad357ad307ad2b7ad267ad227ad1d7ad1,
        0x87ad137ad0f7ad0a7ad067ad017acfc7acf87acf47acef7aceb7ace77ace27ac,
        0xde7acda7acd67acd27acce7acc97acc57acc17acbe7acba7acb67acb27acae7a,
        0xcab7aca77aca37aca07ac9c7ac987ac957ac927ac8e7ac8b7ac877ac847ac817,
        0xac7e7ac7a7ac777ac747ac717ac6e7ac6b7ac687ac657ac627ac607ac5d7ac5a,
        0x7ac577ac557ac527ac4f7ac4d7ac4a7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x837ff837f9837ee837de837c8837ad8378c837678373c8370d836d88369f8366,
        0x28361f835d98358e8353f834ed834968343d833df8337f8331b832b58324c831,
        0xe083172831018308e8301982fa382f2a82eb082e3582db882d3a82cbb82c3b82,
        0xbb982b3782ab582a31829ad82929828a48281f8279a827148268e82609825838,
        0x24fd82477823f28236c822e782262821de82159820d68205281fcf81f4c81eca,
        0x81e4881dc781d4681cc681c4681bc781b4981acb81a4d819d181954818d98185,
        0xe817e48176a816f181679816018158a815148149e81429813b581341812ce812,
        0x5c811ea8117981109810998102a80fbc80f4e80ee180e7480e0980d9d80d3380,
        0xcc980c6080bf780b8f80b2880ac180a5b809f5809908092c808c880865808028,
        0x07a08073f806de8067e8061e805bf8056080502804a580448803eb8038f80334,
        0x802d98027f80225801cc801738011b800c38006c800157ffbf7ff697ff147feb,
        0xf7fe6a7fe167fdc37fd707fd1d7fccb7fc7a7fc287fbd87fb877fb377fae87fa,
        0x997fa4a7f9fc7f9ae7f9617f9147f8c77f87b7f8307f7e47f7997f74f7f7047f,
        0x6bb7f6717f6287f5df7f5977f54f7f5077f4c07f4797f4337f3ed7f3a77f3617,
        0xf31c7f2d77f2937f24f7f20b7f1c77f1847f1417f0ff7f0bc7f07b7f0397eff8,
        0x7efb77ef767ef367eef67eeb67ee767ee377edf87edba7ed7c7ed3e7ed007ecc,
        0x27ec857ec487ec0c7ebcf7eb937eb577eb1c7eae07eaa57ea6b7ea307e9f67e9,
        0xbc7e9827e9497e90f7e8d67e89e7e8657e82d7e7f57e7bd7e7867e74e7e7177e,
        0x6e07e6aa7e6737e63d7e6077e5d17e59c7e5677e5327e4fd7e4c87e4947e45f7,
        0xe42b7e3f87e3c47e3917e35e7e32b7e2f87e2c57e2937e2617e22f7e1fd7e1cb,
        0x7e19a7e1697e1387e1077e0d77e0a67e0767e0467e0167dfe67dfb77df887df5,
        0x87df297defb7decc7de9e7de6f7de417de137dde67ddb87dd8b7dd5d7dd307dd,
        0x037dcd77dcaa7dc7e7dc527dc257dbfa7dbce7dba27db777db4b7db207daf57d,
        0xaca7daa07da757da4b7da217d9f77d9cd7d9a37d9797d9507d9277d8fd7d8d47,
        0xd8ab7d8837d85a7d8317d8097d7e17d7b97d7917d7697d7427d71a7d6f37d6cb,
        0x7d6a47d67d7d6567d6307d6097d5e37d5bc7d5967d5707d54a7d5247d4ff7d4d,
        0x97d4b47d48e7d4697d4447d41f7d3fa7d3d67d3b17d38c7d3687d3447d3207d2,
        0xfc7d2d87d2b47d2907d26d7d2497d2267d2037d1e07d1bd7d19a7d1777d1557d,
        0x1327d1107d0ed7d0cb7d0a97d0877d0657d0447d0227d0007cfdf7cfbe7cf9c7,
        0xcf7b7cf5a7cf397cf187cef87ced77ceb67ce967ce767ce557ce357ce157cdf5,
        0x7cdd67cdb67cd967cd777cd577cd387cd197ccf97ccda7ccbb7cc9d7cc7e7cc5,
        0xf7cc407cc227cc047cbe57cbc77cba97cb8b7cb6d7cb4f7cb317cb137caf67ca,
        0xd87cabb7ca9e7ca807ca637ca467ca297ca0c7c9ef7c9d37c9b67c9997c97d7c,
        0x9607c9447c9287c90c7c8f07c8d47c8b87c89c7c8807c8657c8497c82d7c8127,
        0xc7f77c7db7c7c07c7a57c78a7c76f7c7547c7397c71f7c7047c6ea7c6cf7c6b5,
        0x7c69a7c6807c6667c64c7c6327c6187c5fe7c5e47c5ca7c5b17c5977c57e7c56,
        0x47c54b7c5317c5187c4ff7c4e67c4cd7c4b47c49b7c4827c46a7c4517c4387c4,
        0x207c4077c3ef7c3d77c3be7c3a67c38e7c3767c35e7c3467c32e7c3167c2ff7c,
        0x2e77c2d07c2b87c2a17c2897c2727c25b7c2437c22c7c2157c1fe7c1e77c1d17,
        0xc1ba7c1a37c18c7c1767c15f7c1497c1327c11c7c1067c0ef7c0d97c0c37c0ad,
        0x7c0977c0817c06b7c0567c0407c02a7c0157bfff7bfe97bfd47bfbf7bfa97bf9,
        0x47bf7f7bf6a7bf557bf407bf2b7bf167bf017beec7bed77bec37beae7be9a7be,
        0x857be717be5c7be487be347be1f7be0b7bdf77bde37bdcf7bdbb7bda77bd937b,
        0xd807bd6c7bd587bd457bd317bd1e7bd0a7bcf77bce37bcd07bcbd7bcaa7bc977,
        0xbc847bc717bc5e7bc4b7bc387bc257bc127bc007bbed7bbda7bbc87bbb57bba3,
        0x7bb917bb7e7bb6c7bb5a7bb487bb357bb237bb117baff7baed7badc7baca7bab,
        0x87baa67ba957ba837ba717ba607ba4e7ba3d7ba2c7ba1a7ba097b9f87b9e77b9,
        0xd67b9c57b9b37b9a37b9927b9817b9707b95f7b94e7b93e7b92d7b91c7b90c7b,
        0x8fb7b8eb7b8db7b8ca7b8ba7b8aa7b8997b8897b8797b8697b8597b8497b8397,
        0xb8297b8197b80a7b7fa7b7ea7b7db7b7cb7b7bb7b7ac7b79c7b78d7b77e7b76e,
        0x7b75f7b7507b7417b7317b7227b7137b7047b6f57b6e67b6d77b6c97b6ba7b6a,
        0xb7b69c7b68e7b67f7b6707b6627b6537b6457b6377b6287b61a7b60c7b5fd7b5,
        0xef7b5e17b5d37b5c57b5b77b5a97b59b7b58d7b57f7b5727b5647b5567b5487b,
        0x53b7b52d7b5207b5127b5057b4f77b4ea7b4dd7b4cf7b4c27b4b57b4a87b49b7,
        0xb48e7b4817b4747b4677b45a7b44d7b4407b4337b4277b41a7b40d7b4017b3f4,
        0x7b3e77b3db7b3ce7b3c27b3b67b3a97b39d7b3917b3857b3787b36c7b3607b35,
        0x47b3487b33c7b3307b3247b3197b30d7b3017b2f57b2ea7b2de7b2d27b2c77b2,
        0xbb7b2b07b2a47b2997b28e7b2827b2777b26c7b2607b2557b24a7b23f7b2347b,
        0x2297b21e7b2137b2087b1fd7b1f37b1e87b1dd7b1d27b1c87b1bd7b1b27b1a87,
        0xb19d7b1937b1897b17e7b1747b16a7b15f7b1557b14b7b1417b1377b12c7b122,
        0x7b1187b10e7b1057b0fb7b0f17b0e77b0dd7b0d47b0ca7b0c07b0b77b0ad7b0a,
        0x37b09a7b0907b0877b07e7b0747b06b7b0627b0587b04f7b0467b03d7b0347b0,
        0x2b7b0227b0197b0107b0077affe7aff57afed7afe47afdb7afd37afca7afc17a,
        0xfb97afb07afa87af9f7af977af8f7af867af7e7af767af6d7af657af5d7af557,
        0xaf4d7af457af3d7af357af2d7af257af1d7af167af0e7af067aefe7aef77aeef,
        0x7aee87aee07aed97aed17aeca7aec27aebb7aeb47aeac7aea57ae9e7ae977ae9,
        0x07ae897ae817ae7a7ae737ae6d7ae667ae5f7ae587ae517ae4a7ae447ae3d7ae,
        0x367ae307ae297ae237ae1c7ae167ae0f7ae097ae037adfc7adf67adf07adea7a,
        0xde47addd7add77add17adcb7adc57adbf7adba7adb47adae7ada87ada27ad9d7,
        0xad977ad917ad8c7ad867ad817ad7b7ad767ad707ad6b7ad667ad607ad5b7ad56,
        0x7ad517ad4c7ad477ad427ad3d7ad387ad337ad2e7ad297ad247ad1f7ad1a7ad1,
        0x67ad117ad0c7ad087ad037acff7acfa7acf67acf17aced7ace97ace47ace07ac,
        0xdc7acd87acd47acd07accb7acc77acc37acc07acbc7acb87acb47acb07acac7a,
        0xca97aca57aca17ac9e7ac9a7ac977ac937ac907ac8c7ac897ac867ac827ac7f7,
        0xac7c7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5e7ac5b7ac59,
        0x7ac567ac537ac517ac4e7ac4c7ac497ac477ac447ac427ac407ac3d7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 238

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
        checkHeight grid (reachTick 203 238) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 238 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 238 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P238
