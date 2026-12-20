import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffa76fe776fc976f9e76f6776f2676ed876e7f76e1d76daf76d3876cb,
        0x876c2f76b9d76b0276a61769b87690a7685576799766d9766157654c7647f763,
        0xae762da762037612a7604e75f7175e9275db175cd075bee75b0a75a267594375,
        0x85e7577a75696755b2754cf753ed7530a75229751487506974f8a74eac74dcf7,
        0x4cf474c1a74b4174a6974992748bd747e9747167464574575744a7743da7430e,
        0x742447417b740b473fee73f2a73e6773da673ce573c2773b6a73aae739f37393,
        0xa73882737cc7371773664735b17350173451733a3732f67324a731a0730f7730,
        0x4f72fa872f0372e5e72dbb72d1a72c7972bd972b3b72a9e72a0272967728cd72,
        0x8347279d7270672670725dc72548724b672425723947230572276721e87215c7,
        0x20d07204671fbc71f3371eab71e2471d9e71d1871c9471c1071b8d71b0b71a8a,
        0x71a0a7198b7190c7188e7181171794717197169e71624715aa71532714ba7144,
        0x3713cc71356712e17126d711f97118671114710a27103170fc170f5170ee270e,
        0x7370e0570d9870d2b70cbf70c5370be970b7e70b1570aab70a43709db7097370,
        0x90c708a670840707db7077670712706ae7064b705e87058670524704c3704627,
        0x0402703a270343702e47028670228701ca7016d70111700b5700596fffe6ffa3,
        0x6ff496feef6fe966fe3d6fde46fd8c6fd346fcdd6fc866fc2f6fbd96fb846fb2,
        0xe6fad96fa856fa306f9dd6f9896f9366f8e36f8916f83f6f7ee6f79c6f74b6f6,
        0xfb6f6ab6f65b6f60b6f5bc6f56d6f51f6f4d16f4836f4366f3e86f39c6f34f6f,
        0x3036f2b76f26c6f2206f1d56f18b6f1416f0f76f0ad6f0636f01a6efd26ef896,
        0xef416eef96eeb16ee6a6ee236eddc6ed966ed4f6ed096ecc46ec7e6ec396ebf4,
        0x6ebb06eb6b6eb276eae46eaa06ea5d6ea1a6e9d76e9946e9526e9106e8ce6e88,
        0xd6e84c6e80a6e7ca6e7896e7496e7096e6c96e6896e64a6e60b6e5cc6e58d6e5,
        0x4f6e5106e4d26e4956e4576e41a6e3dd6e3a06e3636e3266e2ea6e2ae6e2726e,
        0x2376e1fb6e1c06e1856e14a6e1106e0d56e09b6e0616e0276dfee6dfb46df7b6,
        0xdf426df096ded16de986de606de286ddf06ddb86dd816dd4a6dd126dcdc6dca5,
        0x6dc6e6dc386dc026dbcc6db966db606db2b6daf56dac06da8b6da566da226d9e,
        0xd6d9b96d9856d9516d91d6d8ea6d8b66d8836d8506d81d6d7ea6d7b76d7856d7,
        0x536d7206d6ee6d6bd6d68b6d6596d6286d5f76d5c66d5956d5646d5336d5036d,
        0x4d36d4a36d4736d4436d4136d3e36d3b46d3856d3566d3276d2f86d2c96d29b6,
        0xd26c6d23e6d2106d1e26d1b46d1866d1596d12b6d0fe6d0d16d0a46d0776d04a,
        0x6d01d6cff16cfc46cf986cf6c6cf406cf146cee96cebd6ce926ce666ce3b6ce1,
        0x06cde56cdba6cd906cd656cd3b6cd106cce66ccbc6cc926cc686cc3e6cc156cb,
        0xeb6cbc26cb996cb706cb476cb1e6caf56cacc6caa46ca7c6ca536ca2b6ca036c,
        0x9db6c9b36c98c6c9646c93c6c9156c8ee6c8c76c8a06c8796c8526c82b6c8056,
        0xc7de6c7b86c7916c76b6c7456c71f6c6f96c6d46c6ae6c6886c6636c63e6c618,
        0x6c5f36c5ce6c5a96c5856c5606c53b6c5176c4f26c4ce6c4aa6c4866c4626c43,
        0xe6c41a6c3f66c3d36c3af6c38c6c3696c3456c3226c2ff6c2dc6c2ba6c2976c2,
        0x746c2526c22f6c20d6c1eb6c1c96c1a66c1846c1636c1416c11f6c0fe6c0dc6c,
        0x0bb6c0996c0786c0576c0366c0156bff46bfd36bfb36bf926bf716bf516bf316,
        0xbf106bef06bed06beb06be906be716be516be316be126bdf26bdd36bdb36bd94,
        0x6bd756bd566bd376bd186bcf96bcdb6bcbc6bc9e6bc7f6bc616bc426bc246bc0,
        0x66bbe86bbca6bbac6bb8e6bb716bb536bb366bb186bafb6badd6bac06baa36ba,
        0x866ba696ba4c6ba2f6ba126b9f66b9d96b9bc6b9a06b9846b9676b94b6b92f6b,
        0x9136b8f76b8db6b8bf6b8a36b8886b86c6b8516b8356b81a6b7fe6b7e36b7c86,
        0xb7ad6b7926b7776b75c6b7416b7276b70c6b6f16b6d76b6bc6b6a26b6886b66d,
        0x6b6536b6396b61f6b6056b5eb6b5d26b5b86b59e6b5856b56b6b5526b5386b51,
        0xf6b5066b4ed6b4d46b4bb6b4a26b4896b4706b4576b43f6b4266b40e6b3f56b3,
        0xdd6b3c46b3ac6b3946b37c6b3646b34c6b3346b31c6b3046b2ed6b2d56b2bd6b,
        0x2a66b28e6b2776b2606b2486b2316b21a6b2036b1ec6b1d56b1be6b1a76b1916,
        0xb17a6b1636b14d6b1366b1206b10a6b0f36b0dd6b0c76b0b16b09b6b0856b06f,
        0x6b0596b0446b02e6b0186b0036afed6afd86afc26afad6af986af826af6d6af5,
        0x86af436af2e6af196af056aef06aedb6aec66aeb26ae9d6ae896ae746ae606ae,
        0x4c6ae386ae236ae0f6adfb6ade76add36adc06adac6ad986ad846ad716ad5d6a,
        0xd4a6ad366ad236ad106acfc6ace96acd66acc36acb06ac9d6ac8a6ac776ac646,
        0xac526ac3f6ac2c6ac1a6ac076abf56abe36abd06abbe6abac6ab9a6ab886ab76,
        0x6ab646ab526ab406ab2e6ab1c6ab0b6aaf96aae86aad66aac56aab36aaa26aa9,
        0x16aa7f6aa6e6aa5d6aa4c6aa3b6aa2a6aa196aa086a9f86a9e76a9d66a9c66a9,
        0xb56a9a56a9946a9846a9746a9636a9536a9436a9336a9236a9136a9036a8f36a,
        0x8e36a8d46a8c46a8b46a8a56a8956a8866a8766a8676a8586a8486a8396a82a6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d06a7c16a7b36a7a46a7966a7876a7786a76a,
        0x6a75c6a74d6a73f6a7316a7236a7156a7076a6f96a6eb6a6dd6a6cf6a6c16a6b,
        0x36a6a66a6986a68b6a67d6a6706a6626a6556a6486a63a6a62d6a6206a6136a6,
        0x066a5f96a5ec6a5df6a5d36a5c66a5b96a5ac6a5a06a5936a5876a57a6a56e6a,
        0x5626a5556a5496a53d6a5316a5256a5196a50d6a5016a4f56a4ea6a4de6a4d26,
        0xa4c76a4bb6a4af6a4a46a4996a48d6a4826a4776a46c6a4606a4556a44a6a43f,
        0x6a4346a42a6a41f6a4146a4096a3ff6a3f46a3e96a3df6a3d56a3ca6a3c06a3b,
        0x66a3ab6a3a16a3976a38d6a3836a3796a36f6a3656a35b6a3526a3486a33e6a3,
        0x356a32b6a3226a3186a30f6a3066a2fc6a2f36a2ea6a2e16a2d86a2cf6a2c66a,
        0x2bd6a2b46a2ac6a2a36a29a6a2926a2896a2806a2786a2706a2676a25f6a2576,
        0xa24f6a2466a23e6a2366a22e6a2276a21f6a2176a20f6a2076a2006a1f86a1f1,
        0x6a1e96a1e26a1da6a1d36a1cc6a1c56a1bd6a1b66a1af6a1a86a1a16a19b6a19,
        0x46a18d6a1866a1806a1796a1736a16c6a1666a15f6a1596a1536a14c6a1466a1,
        0x406a13a6a1346a12e6a1286a1226a11d6a1176a1116a10c6a1066a1016a0fb6a,
        0x0f66a0f16a0eb6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0be6a0ba6,
        0xa0b56a0b16a0ac6a0a86a0a36a09f6a09a6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0736a06f6a06b6a0686a0646a0616a05d6a05a6a0576a05,
        0x46a0516a04d6a04a6a0476a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffd76ff176fd876fb376f8276f4676efe76eab76e4e76de676d7376cf876c7,
        0x376be576b4f76ab176a0c76961768af767f77673976677765b0764e576416763,
        0x437626e76196760bb75fdf75f0175e2175d4075c5e75b7b75a97759b4758d075,
        0x7ec7570875624755407545d7537b75299751b8750d874ff974f1a74e3d74d617,
        0x4c8674bac74ad4749fd74927748527477f746ad745dd7450e7444074374742a9,
        0x741df741177405173f8c73ec873e0673d4573c8673bc873b0b73a5073996738d,
        0xe7382773771736bd7360a73559734a8733fa7334c732a0731f57314b730a272f,
        0xfb72f5572eb072e0d72d6a72cc972c2972b8a72aec72a50729b47291a7288072,
        0x7e872751726bb7262672592724ff7246d723dc7234c722bd7222f721a2721167,
        0x208b7200071f7771eef71e6771de071d5b71cd671c5271bcf71b4c71acb71a4a,
        0x719ca7194b718cd7184f717d271756716db71661715e77156e714f67147e7140,
        0x7713917131c712a771233711c07114d710db7106970ff970f8870f1970eaa70e,
        0x3c70dce70d6170cf570c8970c1e70bb370b4970ae070a7770a0f709a77094070,
        0x8d9708737080d707a870744706e07067c70619705b770555704f370492704327,
        0x03d27037270313702b570257701f97019c7013f700e3700877002c6ffd16ff76,
        0x6ff1c6fec26fe696fe106fdb86fd606fd086fcb16fc5b6fc046fbae6fb596fb0,
        0x46faaf6fa5a6fa066f9b36f9606f90d6f8ba6f8686f8166f7c56f7746f7236f6,
        0xd36f6836f6336f5e46f5956f5466f4f86f4aa6f45c6f40f6f3c26f3756f3296f,
        0x2dd6f2916f2466f1fb6f1b06f1666f11b6f0d26f0886f03f6eff66efad6ef656,
        0xef1d6eed56ee8e6ee466edff6edb96ed726ed2c6ece76eca16ec5c6ec176ebd2,
        0x6eb8e6eb496eb056eac26ea7e6ea3b6e9f86e9b66e9736e9316e8ef6e8ad6e86,
        0xc6e82b6e7ea6e7a96e7696e7296e6e96e6a96e6696e62a6e5eb6e5ac6e56e6e5,
        0x2f6e4f16e4b36e4766e4386e3fb6e3be6e3816e3456e3086e2cc6e2906e2546e,
        0x2196e1de6e1a26e1686e12d6e0f26e0b86e07e6e0446e00a6dfd16df986df5f6,
        0xdf266deed6deb46de7c6de446de0c6ddd46dd9d6dd656dd2e6dcf76dcc06dc8a,
        0x6dc536dc1d6dbe76dbb16db7b6db456db106dadb6daa66da716da3c6da086d9d,
        0x36d99f6d96b6d9376d9036d8d06d89c6d8696d8366d8036d7d16d79e6d76c6d7,
        0x396d7076d6d56d6a46d6726d6416d60f6d5de6d5ad6d57c6d54c6d51b6d4eb6d,
        0x4bb6d48b6d45b6d42b6d3fb6d3cc6d39c6d36d6d33e6d30f6d2e06d2b26d2836,
        0xd2556d2276d1f96d1cb6d19d6d16f6d1426d1146d0e76d0ba6d08d6d0606d034,
        0x6d0076cfdb6cfae6cf826cf566cf2a6cefe6ced36cea76ce7c6ce516ce266cdf,
        0xb6cdd06cda56cd7a6cd506cd256ccfb6ccd16cca76cc7d6cc536cc2a6cc006cb,
        0xd76cbad6cb846cb5b6cb326cb096cae16cab86ca906ca676ca3f6ca176c9ef6c,
        0x9c76c99f6c9786c9506c9296c9016c8da6c8b36c88c6c8656c83e6c8186c7f16,
        0xc7cb6c7a56c77e6c7586c7326c70c6c6e66c6c16c69b6c6766c6506c62b6c606,
        0x6c5e16c5bc6c5976c5726c54e6c5296c5056c4e06c4bc6c4986c4746c4506c42,
        0xc6c4086c3e56c3c16c39e6c37a6c3576c3346c3116c2ee6c2cb6c2a86c2866c2,
        0x636c2406c21e6c1fc6c1da6c1b76c1956c1746c1526c1306c10e6c0ed6c0cb6c,
        0x0aa6c0896c0676c0466c0256c0046bfe46bfc36bfa26bf826bf616bf416bf216,
        0xbf006bee06bec06bea06be806be616be416be216be026bde26bdc36bda46bd85,
        0x6bd666bd476bd286bd096bcea6bccb6bcad6bc8e6bc706bc526bc336bc156bbf,
        0x76bbd96bbbb6bb9d6bb806bb626bb446bb276bb096baec6bacf6bab16ba946ba,
        0x776ba5a6ba3d6ba216ba046b9e76b9cb6b9ae6b9926b9756b9596b93d6b9216b,
        0x9056b8e96b8cd6b8b16b8966b87a6b85e6b8436b8276b80c6b7f16b7d66b7ba6,
        0xb79f6b7846b7696b74f6b7346b7196b6ff6b6e46b6ca6b6af6b6956b67b6b660,
        0x6b6466b62c6b6126b5f86b5df6b5c56b5ab6b5926b5786b55f6b5456b52c6b51,
        0x36b4f96b4e06b4c76b4ae6b4956b47d6b4646b44b6b4326b41a6b4016b3e96b3,
        0xd16b3b86b3a06b3886b3706b3586b3406b3286b3106b2f86b2e16b2c96b2b26b,
        0x29a6b2836b26b6b2546b23d6b2266b20f6b1f86b1e16b1ca6b1b36b19c6b1856,
        0xb16f6b1586b1426b12b6b1156b0ff6b0e86b0d26b0bc6b0a66b0906b07a6b064,
        0x6b04e6b0396b0236b00d6aff86afe26afcd6afb86afa26af8d6af786af636af4,
        0xe6af396af246af0f6aefa6aee56aed16aebc6aea86ae936ae7f6ae6a6ae566ae,
        0x426ae2e6ae196ae056adf16addd6adc96adb66ada26ad8e6ad7b6ad676ad536a,
        0xd406ad2d6ad196ad066acf36ace06accc6acb96aca66ac946ac816ac6e6ac5b6,
        0xac486ac366ac236ac116abfe6abec6abd96abc76abb56aba36ab916ab7f6ab6d,
        0x6ab5b6ab496ab376ab256ab146ab026aaf06aadf6aacd6aabc6aaaa6aa996aa8,
        0x86aa776aa666aa556aa446aa336aa226aa116aa006a9ef6a9df6a9ce6a9bd6a9,
        0xad6a99c6a98c6a97c6a96b6a95b6a94b6a93b6a92b6a91b6a90b6a8fb6a8eb6a,
        0x8db6a8cc6a8bc6a8ac6a89d6a88d6a87e6a86e6a85f6a8506a8416a8316a8226,
        0xa8136a8046a7f56a7e66a7d86a7c96a7ba6a7ab6a79d6a78e6a7806a7716a763,
        0x6a7556a7466a7386a72a6a71c6a70e6a7006a6f26a6e46a6d66a6c86a6ba6a6a,
        0xd6a69f6a6916a6846a6766a6696a65c6a64e6a6416a6346a6276a61a6a60d6a6,
        0x006a5f36a5e66a5d96a5cc6a5bf6a5b36a5a66a59a6a58d6a5816a5746a5686a,
        0x55c6a54f6a5436a5376a52b6a51f6a5136a5076a4fb6a4ef6a4e46a4d86a4cc6,
        0xa4c16a4b56a4aa6a49e6a4936a4886a47c6a4716a4666a45b6a4506a4456a43a,
        0x6a42f6a4246a4196a40f6a4046a3f96a3ef6a3e46a3da6a3cf6a3c56a3bb6a3b,
        0x06a3a66a39c6a3926a3886a37e6a3746a36a6a3606a3576a34d6a3436a33a6a3,
        0x306a3276a31d6a3146a30a6a3016a2f86a2ef6a2e66a2dc6a2d36a2ca6a2c26a,
        0x2b96a2b06a2a76a29e6a2966a28d6a2856a27c6a2746a26b6a2636a25b6a2536,
        0xa24b6a2426a23a6a2326a22a6a2236a21b6a2136a20b6a2046a1fc6a1f46a1ed,
        0x6a1e56a1de6a1d76a1cf6a1c86a1c16a1ba6a1b36a1ac6a1a56a19e6a1976a19,
        0x06a18a6a1836a17c6a1766a16f6a1696a1626a15c6a1566a1506a1496a1436a1,
        0x3d6a1376a1316a12b6a1256a1206a11a6a1146a10f6a1096a1036a0fe6a0f96a,
        0x0f36a0ee6a0e96a0e46a0de6a0d96a0d46a0cf6a0ca6a0c66a0c16a0bc6a0b76,
        0xa0b36a0ae6a0aa6a0a56a0a16a09d6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0746a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 188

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
        checkHeight grid (reachTick 136 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 188 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 188 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 188 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 188 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 188 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 188 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P188
