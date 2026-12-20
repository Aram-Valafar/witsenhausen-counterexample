import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7c27b70b7b5e27b4557b2727b0517adf07ab6d7a8cc7a6187a35a7a09,
        0xd79de079b2979879795d879341790ba78e4178bd4789777872a784ea782b7780,
        0x9377e7c77c7277a74778827769b774c1772f17712b76f7076dbd76c1476a7576,
        0x8dd7674e765c776447762cf7615f75ff575e9175d3475bde75a8d75942757fd7,
        0x56bd755827544d7531c751f1750ca74fa774e8974d6f74c5974b4774a397492f,
        0x7482974726746267452a744327433c7424a7415b7406e73f8573e9e73dbb73cd,
        0xa73bfb73b1f73a467396f7389b737c9736f97362b7356073497733d07330b732,
        0x4873187730c87300b72f5072e9672ddf72d2972c7572bc372b1272a63729b672,
        0x90a7285f727b77270f7266a725c57252272481723e072342722a4722087216d7,
        0x20d37203b71fa471f0e71e7971de571d5371cc171c3171ba271b1471a87719fb,
        0x71970718e67185d717d57174e716c871643715bf7153c714ba71438713b87133,
        0x8712b97123c711be71142710c77104c70fd270f5970ee170e6a70df370d7d70d,
        0x0870c9370c2070bac70b3a70ac870a58709e770978709097089a7082d707c070,
        0x753706e87067d70612705a87053f704d67046e70407703a070339702d37026e7,
        0x0209701a570142700df7007c7001a6ffb86ff576fef76fe976fe376fdd86fd7a,
        0x6fd1c6fcbe6fc616fc056fba96fb4d6faf26fa976fa3d6f9e36f9896f9306f8d,
        0x86f8806f8286f7d16f77a6f7236f6cd6f6786f6226f5ce6f5796f5256f4d16f4,
        0x7e6f42b6f3d96f3876f3356f2e36f2926f2426f1f16f1a16f1526f1036f0b46f,
        0x0656f0176efc96ef7b6ef2e6eee16ee956ee496edfd6edb16ed666ed1b6ecd06,
        0xec866ec3c6ebf36eba96eb606eb176eacf6ea876ea3f6e9f76e9b06e9696e922,
        0x6e8dc6e8966e8506e80a6e7c56e7806e73b6e6f76e6b26e66e6e62b6e5e76e5a,
        0x46e5616e51e6e4dc6e49a6e4586e4166e3d56e3946e3536e3126e2d26e2926e2,
        0x526e2126e1d36e1936e1546e1166e0d76e0996e05b6e01d6dfdf6dfa26df656d,
        0xf286deeb6deae6de726de366ddfa6ddbe6dd836dd486dd0d6dcd26dc976dc5d6,
        0xdc236dbe96dbaf6db756db3c6db036daca6da916da586da206d9e86d9b06d978,
        0x6d9406d9096d8d16d89a6d8636d82d6d7f66d7c06d78a6d7546d71e6d6e86d6b,
        0x36d67d6d6486d6136d5df6d5aa6d5766d5416d50d6d4d96d4a66d4726d43f6d4,
        0x0b6d3d86d3a56d3736d3406d30e6d2db6d2a96d2776d2466d2146d1e36d1b16d,
        0x1806d14f6d11e6d0ee6d0bd6d08d6d05c6d02c6cffc6cfcd6cf9d6cf6d6cf3e6,
        0xcf0f6cee06ceb16ce826ce546ce256cdf76cdc96cd9b6cd6d6cd3f6cd116cce4,
        0x6ccb66cc896cc5c6cc2f6cc026cbd66cba96cb7d6cb506cb246caf86cacc6caa,
        0x16ca756ca496ca1e6c9f36c9c86c99d6c9726c9476c91d6c8f26c8c86c89e6c8,
        0x736c8496c8206c7f66c7cc6c7a36c7796c7506c7276c6fe6c6d56c6ac6c6846c,
        0x65b6c6336c60a6c5e26c5ba6c5926c56a6c5436c51b6c4f36c4cc6c4a56c47e6,
        0xc4576c4306c4096c3e26c3bb6c3956c36f6c3486c3226c2fc6c2d66c2b06c28a,
        0x6c2656c23f6c21a6c1f56c1cf6c1aa6c1856c1606c13c6c1176c0f26c0ce6c0a,
        0x96c0856c0616c03d6c0196bff56bfd16bfad6bf8a6bf666bf436bf206befc6be,
        0xd96beb66be936be716be4e6be2b6be096bde66bdc46bda26bd806bd5e6bd3c6b,
        0xd1a6bcf86bcd66bcb56bc936bc726bc516bc2f6bc0e6bbed6bbcc6bbab6bb8b6,
        0xbb6a6bb496bb296bb096bae86bac86baa86ba886ba686ba486ba286ba096b9e9,
        0x6b9c96b9aa6b98b6b96b6b94c6b92d6b90e6b8ef6b8d06b8b26b8936b8746b85,
        0x66b8376b8196b7fb6b7dd6b7bf6b7a16b7836b7656b7476b7296b70c6b6ee6b6,
        0xd16b6b36b6966b6796b65c6b63f6b6226b6056b5e86b5cb6b5af6b5926b5766b,
        0x5596b53d6b5216b5046b4e86b4cc6b4b06b4946b4796b45d6b4416b4266b40a6,
        0xb3ef6b3d46b3b86b39d6b3826b3676b34c6b3316b3166b2fb6b2e16b2c66b2ac,
        0x6b2916b2776b25d6b2426b2286b20e6b1f46b1da6b1c06b1a66b18d6b1736b15,
        0x96b1406b1266b10d6b0f46b0db6b0c16b0a86b08f6b0766b05d6b0456b02c6b0,
        0x136affb6afe26afca6afb16af996af816af686af506af386af206af086aef06a,
        0xed96aec16aea96ae926ae7a6ae636ae4b6ae346ae1d6ae066adee6add76adc06,
        0xadaa6ad936ad7c6ad656ad4f6ad386ad216ad0b6acf56acde6acc86acb26ac9c,
        0x6ac856ac6f6ac5a6ac446ac2e6ac186ac026abed6abd76abc26abac6ab976ab8,
        0x26ab6c6ab576ab426ab2d6ab186ab036aaee6aad96aac56aab06aa9b6aa876aa,
        0x726aa5e6aa496aa356aa216aa0d6a9f86a9e46a9d06a9bc6a9a96a9956a9816a,
        0x96d6a95a6a9466a9326a91f6a90c6a8f86a8e56a8d26a8bf6a8ab6a8986a8856,
        0xa8736a8606a84d6a83a6a8276a8156a8026a7f06a7dd6a7cb6a7b96a7a66a794,
        0x6a7826a7706a75e6a74c6a73a6a7286a7166a7046a6f36a6e16a6d06a6be6a6a,
        0xd6a69b6a68a6a6796a6676a6566a6456a6346a6236a6126a6016a5f06a5e06a5,
        0xcf6a5be6a5ae6a59d6a58d6a57c6a56c6a55b6a54b6a53b6a52b6a51b6a50b6a,
        0x4fb6a4eb6a4db6a4cb6a4bb6a4ac6a49c6a48c6a47d6a46d6a45e6a44f6a43f6,
        0xa4306a4216a4126a4036a3f46a3e56a3d66a3c76a3b86a3a96a39b6a38c6a37d,
        0x6a36f6a3616a3526a3446a3356a3276a3196a30b6a2fd6a2ef6a2e16a2d36a2c,
        0x56a2b76a2a96a29c6a28e6a2806a2736a2656a2586a24b6a23d6a2306a2236a2,
        0x166a2096a1fc6a1ef6a1e26a1d56a1c86a1bb6a1af6a1a26a1956a1896a17c6a,
        0x1706a1636a1576a14b6a13f6a1326a1266a11a6a10e6a1026a0f66a0ea6a0df6,
        0xa0d36a0c76a0bc6a0b06a0a56a0996a08e6a0826a0776a06c6a0616a0556a04a,
        0x6a03f6a0346a0296a01f6a0146a00969ffe69ff469fe969fde69fd469fca69fb,
        0xf69fb569fab69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5169f4769f,
        0x3d69f3369f2a69f2069f1769f0e69f0469efb69ef269ee869edf69ed669ecd69,
        0xec469ebb69eb269eaa69ea169e9869e9069e8769e7e69e7669e6e69e6569e5d6,
        0x9e5569e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0d69e0569dfd69df6,
        0x69dee69de769ddf69dd869dd069dc969dc269dbb69db469dad69da669d9f69d9,
        0x869d9169d8a69d8469d7d69d7669d7069d6969d6369d5c69d5669d5069d4a69d,
        0x4369d3d69d3769d3169d2b69d2569d2069d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7869c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x569c5169c4e69c4b69c4869c4569c4269c4069c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7e17b7667b6757b5197b3607b15d7af1a7aca87aa157a76b7a4b27a1f479f3,
        0x779c7d799ca7972279486791f878f7878d0478aa07884c78605783cc781a177f,
        0x8477d7377b6f779777778b775ab773d67720b7704b76e9476ce676b42769a676,
        0x81376688765057638976215760a875f4175de175c8775b34759e67589e7575b7,
        0x561e754e7753b4752857515c7503774f1774dfb74ce374bcf74abf749b3748ab,
        0x747a6746a5745a8744ad743b6742c2741d1740e473ff973f1173e2c73d4973c6,
        0xa73b8d73ab2739da73904738317376073692735c5734fb734337336d732a9731,
        0xe7731277306972fad72ef372e3a72d8472ccf72c1c72b6a72aba72a0c7295f72,
        0x8b47280b72763726bc7261772573724d17243072391722f372256721ba721207,
        0x208771fef71f5871ec371e2f71d9c71d0a71c7971be971b5b71acd71a41719b5,
        0x7192b718a171819717917170b71685716017157d714fb71479713f871378712f,
        0x97127a711fd7118071104710897100f70f9670f1d70ea570e2e70db870d4270c,
        0xcd70c5970be670b7370b0170a9070a1f709af70940708d170863707f67078970,
        0x71d706b270647705dd705737050a704a27043a703d37036c70306702a17023c7,
        0x01d77017370110700ad7004b6ffe96ff886ff276fec76fe676fe086fda96fd4b,
        0x6fced6fc906fc336fbd76fb7b6fb1f6fac46fa6a6fa106f9b66f95d6f9046f8a,
        0xc6f8546f7fc6f7a56f74e6f6f86f6a26f64d6f5f86f5a36f54f6f4fb6f4a86f4,
        0x556f4026f3b06f35e6f30c6f2bb6f26a6f2196f1c96f17a6f12a6f0db6f08c6f,
        0x03e6eff06efa26ef556ef086eebb6ee6f6ee236edd76ed8c6ed406ecf66ecab6,
        0xec616ec176ebce6eb856eb3c6eaf36eaab6ea636ea1b6e9d46e98c6e9466e8ff,
        0x6e8b96e8736e82d6e7e76e7a26e75d6e7196e6d46e6906e64c6e6096e5c66e58,
        0x36e5406e4fd6e4bb6e4796e4376e3f66e3b46e3736e3336e2f26e2b26e2726e2,
        0x326e1f26e1b36e1746e1356e0f66e0b86e07a6e03c6dffe6dfc06df836df466d,
        0xf096decd6de906de546de186dddc6dda16dd656dd2a6dcef6dcb56dc7a6dc406,
        0xdc066dbcc6db926db596db1f6dae66daad6da756da3c6da046d9cc6d9946d95c,
        0x6d9246d8ed6d8b66d87f6d8486d8116d7db6d7a56d76f6d7396d7036d6cd6d69,
        0x86d6636d62e6d5f96d5c46d5906d55b6d5276d4f36d4bf6d48c6d4586d4256d3,
        0xf26d3bf6d38c6d3596d3276d2f56d2c26d2906d25f6d22d6d1fb6d1ca6d1996d,
        0x1686d1376d1066d0d56d0a56d0756d0446d0146cfe46cfb56cf856cf566cf276,
        0xcef76cec86ce9a6ce6b6ce3c6ce0e6cde06cdb26cd846cd566cd286ccfa6cccd,
        0x6cca06cc736cc466cc196cbec6cbbf6cb936cb666cb3a6cb0e6cae26cab66ca8,
        0xb6ca5f6ca346ca086c9dd6c9b26c9876c95d6c9326c9076c8dd6c8b36c8886c8,
        0x5e6c8356c80b6c7e16c7b76c78e6c7656c73c6c7126c6ea6c6c16c6986c66f6c,
        0x6476c61f6c5f66c5ce6c5a66c57e6c5566c52f6c5076c4e06c4b86c4916c46a6,
        0xc4436c41c6c3f56c3cf6c3a86c3826c35b6c3356c30f6c2e96c2c36c29d6c278,
        0x6c2526c22d6c2076c1e26c1bd6c1986c1736c14e6c1296c1056c0e06c0bc6c09,
        0x76c0736c04f6c02b6c0076bfe36bfbf6bf9c6bf786bf556bf316bf0e6beeb6be,
        0xc86bea56be826be5f6be3d6be1a6bdf86bdd56bdb36bd916bd6f6bd4d6bd2b6b,
        0xd096bce76bcc66bca46bc836bc616bc406bc1f6bbfe6bbdd6bbbc6bb9b6bb7a6,
        0xbb5a6bb396bb196baf86bad86bab86ba986ba786ba586ba386ba186b9f96b9d9,
        0x6b9ba6b99a6b97b6b95c6b93d6b91e6b8ff6b8e06b8c16b8a26b8846b8656b84,
        0x76b8286b80a6b7ec6b7ce6b7b06b7926b7746b7566b7386b71a6b6fd6b6df6b6,
        0xc26b6a56b6876b66a6b64d6b6306b6136b5f66b5da6b5bd6b5a06b5846b5676b,
        0x54b6b52f6b5136b4f66b4da6b4be6b4a26b4876b46b6b44f6b4346b4186b3fd6,
        0xb3e16b3c66b3ab6b38f6b3746b3596b33e6b3246b3096b2ee6b2d36b2b96b29e,
        0x6b2846b26a6b24f6b2356b21b6b2016b1e76b1cd6b1b36b19a6b1806b1666b14,
        0xd6b1336b11a6b1006b0e76b0ce6b0b56b09c6b0836b06a6b0516b0386b0206b0,
        0x076afee6afd66afbd6afa56af8d6af756af5c6af446af2c6af146aefc6aee56a,
        0xecd6aeb56ae9e6ae866ae6e6ae576ae406ae286ae116adfa6ade36adcc6adb56,
        0xad9e6ad876ad716ad5a6ad436ad2d6ad166ad006ace96acd36acbd6aca76ac91,
        0x6ac7a6ac656ac4f6ac396ac236ac0d6abf86abe26abcc6abb76aba26ab8c6ab7,
        0x76ab626ab4d6ab376ab226ab0d6aaf96aae46aacf6aaba6aaa66aa916aa7c6aa,
        0x686aa546aa3f6aa2b6aa176aa036a9ee6a9da6a9c66a9b26a99f6a98b6a9776a,
        0x9636a9506a93c6a9296a9156a9026a8ef6a8db6a8c86a8b56a8a26a88f6a87c6,
        0xa8696a8566a8436a8316a81e6a80c6a7f96a7e66a7d46a7c26a7af6a79d6a78b,
        0x6a7796a7676a7556a7436a7316a71f6a70d6a6fc6a6ea6a6d86a6c76a6b56a6a,
        0x46a6926a6816a6706a65f6a64e6a63c6a62b6a61a6a60a6a5f96a5e86a5d76a5,
        0xc66a5b66a5a56a5956a5846a5746a5646a5536a5436a5336a5236a5136a5036a,
        0x4f36a4e36a4d36a4c36a4b46a4a46a4946a4856a4756a4666a4566a4476a4386,
        0xa4296a4196a40a6a3fb6a3ec6a3dd6a3ce6a3c06a3b16a3a26a3936a3856a376,
        0x6a3686a3596a34b6a33d6a32e6a3206a3126a3046a2f66a2e86a2da6a2cc6a2b,
        0xe6a2b06a2a36a2956a2876a27a6a26c6a25f6a2516a2446a2376a22a6a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c26a1b56a1a86a19c6a18f6a1826a1766a,
        0x16a6a15d6a1516a1456a1386a12c6a1206a1146a1086a0fc6a0f06a0e56a0d96,
        0xa0cd6a0c16a0b66a0aa6a09f6a0936a0886a07d6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00e6a00469ff969fee69fe469fd969fcf69fc469fb,
        0xa69fb069fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4c69f4269f,
        0x3869f2f69f2569f1c69f1269f0969f0069ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9d69e9469e8b69e8369e7a69e7269e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1169e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc669dbe69db769db069da969da269d9b69d9,
        0x469d8e69d8769d8069d7a69d7369d6c69d6669d6069d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0169cfb69,
        0xcf669cf069ceb69ce669ce169cdc69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca369c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 206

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
        checkHeight grid (reachTick 135 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 206 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 206 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P206
