import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbb97baea7b99b7b7dd7b5c17b3657b0c87ae0a7ab327a84a7a55c7a27,
        0x379f8f79cb4799e47972579475791d778f4878cc878a5a787fe785b078370781,
        0x4077f1f77d0a77b04779097771b7753a773647719876fd776e1f76c7276ace76,
        0x932767a0766157649276316761a37603675ed075d7175c1875ac575978758317,
        0x56ef755b37547c7534a7521d750f474fd074eb174d9574c7f74b6c74a5d74951,
        0x7484a7474674646745497444f7435974266741767408973f9f73eb873dd373cf,
        0x273c1373b3673a5c73985738b0737de7370d7363f73574734aa733e37331d732,
        0x5a73199730da7301c72f6172ea772def72d3972c8572bd272b2172a72729c472,
        0x9187286d727c47271d72677725d27252f7248d723ed7234e722b072213721787,
        0x20de7204671fae71f1871e8371def71d5d71ccb71c3b71bac71b1d71a9071a04,
        0x71979718ef71866717de71757716d17164c715c771544714c271440713c07134,
        0x0712c171243711c67114a710ce7105370fd970f6070ee870e7070dfa70d8470d,
        0x0e70c9a70c2670bb370b4070acf70a5e709ed7097e7090f708a070832707c570,
        0x759706ed7068270617705ad70544704db704737040c703a57033e702d8702737,
        0x020e701aa70146700e3700817001f6ffbd6ff5c6fefb6fe9b6fe3c6fddd6fd7e,
        0x6fd206fcc36fc656fc096fbad6fb516faf66fa9b6fa406f9e76f98d6f9346f8d,
        0xc6f8836f82c6f7d46f77d6f7276f6d16f67b6f6266f5d16f57c6f5286f4d56f4,
        0x816f42e6f3dc6f38a6f3386f2e66f2956f2456f1f46f1a46f1556f1066f0b76f,
        0x0686f01a6efcc6ef7e6ef316eee46ee986ee4b6ee006edb46ed696ed1e6ecd36,
        0xec896ec3f6ebf56ebac6eb636eb1a6ead16ea896ea416e9fa6e9b26e96b6e925,
        0x6e8de6e8986e8526e80c6e7c76e7826e73d6e6f96e6b56e6716e62d6e5e96e5a,
        0x66e5636e5216e4de6e49c6e45a6e4186e3d76e3966e3556e3146e2d46e2946e2,
        0x546e2146e1d46e1956e1566e1176e0d96e09b6e05c6e01f6dfe16dfa46df666d,
        0xf296deed6deb06de746de386ddfc6ddc06dd856dd496dd0e6dcd46dc996dc5f6,
        0xdc246dbea6dbb16db776db3e6db046dacb6da926da5a6da216d9e96d9b16d979,
        0x6d9426d90a6d8d36d89c6d8656d82e6d7f86d7c16d78b6d7556d71f6d6ea6d6b,
        0x46d67f6d64a6d6156d5e06d5ab6d5776d5436d50f6d4db6d4a76d4736d4406d4,
        0x0d6d3da6d3a76d3746d3416d30f6d2dd6d2ab6d2796d2476d2156d1e46d1b26d,
        0x1816d1506d11f6d0ef6d0be6d08e6d05e6d02d6cffe6cfce6cf9e6cf6f6cf3f6,
        0xcf106cee16ceb26ce836ce556ce266cdf86cdca6cd9c6cd6e6cd406cd126cce5,
        0x6ccb76cc8a6cc5d6cc306cc036cbd76cbaa6cb7e6cb516cb256caf96cacd6caa,
        0x26ca766ca4a6ca1f6c9f46c9c96c99e6c9736c9486c91d6c8f36c8c96c89e6c8,
        0x746c84a6c8206c7f76c7cd6c7a46c77a6c7516c7286c6ff6c6d66c6ad6c6846c,
        0x65c6c6336c60b6c5e36c5bb6c5936c56b6c5436c51c6c4f46c4cd6c4a66c47e6,
        0xc4576c4306c40a6c3e36c3bc6c3966c36f6c3496c3236c2fd6c2d76c2b16c28b,
        0x6c2666c2406c21b6c1f56c1d06c1ab6c1866c1616c13c6c1176c0f36c0ce6c0a,
        0xa6c0866c0616c03d6c0196bff66bfd26bfae6bf8a6bf676bf446bf206befd6be,
        0xda6beb76be946be716be4f6be2c6be096bde76bdc56bda26bd806bd5e6bd3c6b,
        0xd1a6bcf96bcd76bcb56bc946bc726bc516bc306bc0f6bbee6bbcd6bbac6bb8b6,
        0xbb6b6bb4a6bb2a6bb096bae96bac96baa86ba886ba686ba496ba296ba096b9e9,
        0x6b9ca6b9aa6b98b6b96c6b94d6b92e6b90f6b8f06b8d16b8b26b8936b8756b85,
        0x66b8386b8196b7fb6b7dd6b7bf6b7a16b7836b7656b7476b72a6b70c6b6ef6b6,
        0xd16b6b46b6966b6796b65c6b63f6b6226b6056b5e86b5cc6b5af6b5936b5766b,
        0x55a6b53d6b5216b5056b4e96b4cd6b4b16b4956b4796b45d6b4426b4266b40b6,
        0xb3ef6b3d46b3b96b39d6b3826b3676b34c6b3316b3176b2fc6b2e16b2c76b2ac,
        0x6b2926b2776b25d6b2436b2286b20e6b1f46b1da6b1c16b1a76b18d6b1736b15,
        0xa6b1406b1276b10d6b0f46b0db6b0c26b0a96b0906b0776b05e6b0456b02c6b0,
        0x136affb6afe26afca6afb16af996af816af696af516af396af216af096aef16a,
        0xed96aec16aeaa6ae926ae7a6ae636ae4c6ae346ae1d6ae066adef6add86adc16,
        0xadaa6ad936ad7c6ad656ad4f6ad386ad226ad0b6acf56acde6acc86acb26ac9c,
        0x6ac866ac706ac5a6ac446ac2e6ac186ac036abed6abd76abc26abac6ab976ab8,
        0x26ab6d6ab576ab426ab2d6ab186ab036aaee6aada6aac56aab06aa9b6aa876aa,
        0x726aa5e6aa4a6aa356aa216aa0d6a9f96a9e56a9d16a9bd6a9a96a9956a9816a,
        0x96d6a95a6a9466a9336a91f6a90c6a8f86a8e56a8d26a8bf6a8ac6a8996a8866,
        0xa8736a8606a84d6a83a6a8286a8156a8026a7f06a7dd6a7cb6a7b96a7a66a794,
        0x6a7826a7706a75e6a74c6a73a6a7286a7166a7056a6f36a6e16a6d06a6be6a6a,
        0xd6a69b6a68a6a6796a6676a6566a6456a6346a6236a6126a6016a5f06a5e06a5,
        0xcf6a5be6a5ae6a59d6a58d6a57c6a56c6a55c6a54b6a53b6a52b6a51b6a50b6a,
        0x4fb6a4eb6a4db6a4cb6a4bb6a4ac6a49c6a48d6a47d6a46e6a45e6a44f6a43f6,
        0xa4306a4216a4126a4036a3f46a3e56a3d66a3c76a3b86a3a96a39b6a38c6a37e,
        0x6a36f6a3616a3526a3446a3366a3276a3196a30b6a2fd6a2ef6a2e16a2d36a2c,
        0x56a2b76a2aa6a29c6a28e6a2816a2736a2666a2586a24b6a23d6a2306a2236a2,
        0x166a2096a1fc6a1ef6a1e26a1d56a1c86a1bb6a1af6a1a26a1956a1896a17c6a,
        0x1706a1636a1576a14b6a13f6a1326a1266a11a6a10e6a1026a0f66a0eb6a0df6,
        0xa0d36a0c76a0bc6a0b06a0a56a0996a08e6a0826a0776a06c6a0616a0556a04a,
        0x6a03f6a0346a0296a01f6a0146a00969ffe69ff469fe969fde69fd469fca69fb,
        0xf69fb569fab69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5169f4769f,
        0x3d69f3469f2a69f2069f1769f0e69f0469efb69ef269ee869edf69ed669ecd69,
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
        0x7bbdd7bb517ba407b8b97b6ca7b48e7b2107af617ac967a9b67a6cb7a3df7a0f,
        0x979e1979b447987d795c67931f7908978e0278b8b78927786d27848b78253780,
        0x2b77e1077c0377a037780f776277744b7727b770b576ef876d4676b9d769fd76,
        0x866766d876551763d27625b760eb75f8275e1f75cc375b6d75a1d758d37578f7,
        0x565075516753e2752b2751877506174f3f74e2274d0974bf474ae3749d6748cd,
        0x747c7746c5745c6744cb743d3742df741ed740ff7401373f2b73e4573d6273c8,
        0x173ba473ac9739f07391a7384673775736a6735d97350e7344673380732bb731,
        0xf9731397307a72fbe72f0372e4a72d9472cde72c2b72b7972ac972a1a7296d72,
        0x8c27281872770726c97262472580724de7243c7239d722fe72261721c67212b7,
        0x209271ffa71f6371ece71e3971da671d1471c8371bf371b6471ad671a4a719be,
        0x71934718aa718227179a717147168e7160971585715037148171400713807130,
        0x07128271204711887110c710917101670f9d70f2470eac70e3570dbe70d4970c,
        0xd470c6070bec70b7970b0770a9670a25709b570946708d770869707fc7078f70,
        0x723706b77064d705e27057970510704a77043f703d8703717030b702a6702407,
        0x01dc7017870115700b27004f6ffee6ff8c6ff2c6fecb6fe6b6fe0c6fdad6fd4f,
        0x6fcf16fc946fc376fbdb6fb7f6fb236fac86fa6e6fa136f9ba6f9616f9086f8a,
        0xf6f8576f8006f7a96f7526f6fc6f6a66f6506f5fb6f5a76f5526f4fe6f4ab6f4,
        0x586f4056f3b36f3616f30f6f2be6f26d6f21d6f1cc6f17d6f12d6f0de6f08f6f,
        0x0416eff36efa56ef586ef0b6eebe6ee726ee256edda6ed8e6ed436ecf86ecae6,
        0xec646ec1a6ebd06eb876eb3e6eaf66eaad6ea656ea1d6e9d66e98f6e9486e901,
        0x6e8bb6e8756e82f6e7ea6e7a56e7606e71b6e6d76e6926e64f6e60b6e5c86e58,
        0x56e5426e4ff6e4bd6e47b6e4396e3f86e3b66e3756e3356e2f46e2b46e2746e2,
        0x346e1f46e1b56e1766e1376e0f86e0ba6e07c6e03e6e0006dfc26df856df486d,
        0xf0b6dece6de926de566de1a6ddde6dda26dd676dd2c6dcf16dcb66dc7c6dc416,
        0xdc076dbcd6db946db5a6db216dae86daaf6da766da3e6da056d9cd6d9956d95d,
        0x6d9266d8ee6d8b76d8806d8496d8136d7dc6d7a66d7706d73a6d7046d6cf6d69,
        0x96d6646d62f6d5fa6d5c66d5916d55d6d5296d4f56d4c16d48d6d45a6d4266d3,
        0xf36d3c06d38d6d35b6d3286d2f66d2c46d2926d2606d22e6d1fc6d1cb6d19a6d,
        0x1696d1386d1076d0d66d0a66d0766d0456d0156cfe66cfb66cf866cf576cf286,
        0xcef86cec96ce9b6ce6c6ce3d6ce0f6cde16cdb36cd856cd576cd296ccfb6ccce,
        0x6cca16cc746cc476cc1a6cbed6cbc06cb946cb676cb3b6cb0f6cae36cab76ca8,
        0xc6ca606ca356ca096c9de6c9b36c9886c95d6c9336c9086c8de6c8b46c8896c8,
        0x5f6c8356c80c6c7e26c7b86c78f6c7666c73c6c7136c6ea6c6c26c6996c6706c,
        0x6486c61f6c5f76c5cf6c5a76c57f6c5576c5306c5086c4e16c4b96c4926c46b6,
        0xc4446c41d6c3f66c3cf6c3a96c3826c35c6c3366c3106c2ea6c2c46c29e6c278,
        0x6c2536c22d6c2086c1e36c1bd6c1986c1736c14f6c12a6c1056c0e16c0bc6c09,
        0x86c0746c04f6c02b6c0076bfe46bfc06bf9c6bf796bf556bf326bf0f6beeb6be,
        0xc86bea56be836be606be3d6be1b6bdf86bdd66bdb46bd916bd6f6bd4d6bd2b6b,
        0xd096bce86bcc66bca56bc836bc626bc416bc1f6bbfe6bbdd6bbbc6bb9c6bb7b6,
        0xbb5a6bb3a6bb196baf96bad96bab86ba986ba786ba586ba396ba196b9f96b9da,
        0x6b9ba6b99b6b97b6b95c6b93d6b91e6b8ff6b8e06b8c16b8a36b8846b8656b84,
        0x76b8296b80a6b7ec6b7ce6b7b06b7926b7746b7566b7396b71b6b6fd6b6e06b6,
        0xc26b6a56b6886b66b6b64e6b6316b6146b5f76b5da6b5bd6b5a16b5846b5686b,
        0x54b6b52f6b5136b4f76b4db6b4bf6b4a36b4876b46b6b4506b4346b4186b3fd6,
        0xb3e26b3c66b3ab6b3906b3756b35a6b33f6b3246b3096b2ee6b2d46b2b96b29f,
        0x6b2846b26a6b2506b2366b21b6b2016b1e76b1cd6b1b46b19a6b1806b1676b14,
        0xd6b1336b11a6b1016b0e76b0ce6b0b56b09c6b0836b06a6b0516b0396b0206b0,
        0x076afef6afd66afbe6afa56af8d6af756af5d6af456af2d6af156aefd6aee56a,
        0xecd6aeb56ae9e6ae866ae6f6ae576ae406ae296ae116adfa6ade36adcc6adb56,
        0xad9e6ad886ad716ad5a6ad436ad2d6ad166ad006acea6acd36acbd6aca76ac91,
        0x6ac7b6ac656ac4f6ac396ac236ac0d6abf86abe26abcd6abb76aba26ab8c6ab7,
        0x76ab626ab4d6ab386ab236ab0e6aaf96aae46aacf6aaba6aaa66aa916aa7d6aa,
        0x686aa546aa3f6aa2b6aa176aa036a9ef6a9db6a9c76a9b36a99f6a98b6a9776a,
        0x9646a9506a93c6a9296a9156a9026a8ef6a8dc6a8c86a8b56a8a26a88f6a87c6,
        0xa8696a8566a8446a8316a81e6a80c6a7f96a7e76a7d46a7c26a7b06a79d6a78b,
        0x6a7796a7676a7556a7436a7316a71f6a70d6a6fc6a6ea6a6d86a6c76a6b56a6a,
        0x46a6936a6816a6706a65f6a64e6a63d6a62c6a61b6a60a6a5f96a5e86a5d76a5,
        0xc76a5b66a5a56a5956a5846a5746a5646a5536a5436a5336a5236a5136a5036a,
        0x4f36a4e36a4d36a4c36a4b46a4a46a4946a4856a4756a4666a4566a4476a4386,
        0xa4296a4196a40a6a3fb6a3ec6a3dd6a3ce6a3c06a3b16a3a26a3936a3856a376,
        0x6a3686a3596a34b6a33d6a32e6a3206a3126a3046a2f66a2e86a2da6a2cc6a2b,
        0xe6a2b06a2a36a2956a2876a27a6a26c6a25f6a2516a2446a2376a22a6a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c26a1b56a1a86a19c6a18f6a1836a1766a,
        0x16a6a15d6a1516a1456a1396a12c6a1206a1146a1086a0fc6a0f06a0e56a0d96,
        0xa0cd6a0c26a0b66a0aa6a09f6a0936a0886a07d6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00e6a00469ff969fee69fe469fd969fcf69fc469fb,
        0xa69fb069fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4c69f4269f,
        0x3869f2f69f2569f1c69f1269f0969f0069ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9d69e9469e8b69e8369e7a69e7269e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1169e0969e0169df969df2,
        0x69dea69de369ddc69dd469dcd69dc669dbe69db769db069da969da269d9b69d9,
        0x469d8e69d8769d8069d7a69d7369d6c69d6669d6069d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0169cfb69,
        0xcf669cf069ceb69ce669ce169cdc69cd669cd169ccd69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca369c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 207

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
        checkHeight grid (reachTick 135 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 207 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P207
