import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfe74bf774bec74bdd74bca74bb274b9674b7674b5274b2a74afd74ac,
        0xd74a9974a6274a26749e7749a47495e74915748c87487874826747d074777747,
        0x1b746bd7465c745f9745937452b744c174455743e67437674304742907421b74,
        0x1a47412b740b17403673fb973f3c73ebd73e3d73dbc73d3b73cb873c3573bb17,
        0x3b2c73aa773a227399b739157388e738067377f736f77366f735e77355e734d6,
        0x7344d733c57333c732b47322b731a37311b730937300b72f8372efc72e7572de,
        0xe72d6772ce172c5b72bd572b4f72aca72a45729c17293d728ba72836727b3727,
        0x31726af7262e725ad7252c724ac7242c723ad7232e722b072232721b57213972,
        0x0bc7204071fc571f4a71ed071e5671ddd71d6471cec71c7471bfd71b8771b107,
        0x1a9b71a25719b17193d718c971856717e371771717007168e7161e715ae7153e,
        0x714cf71460713f27138571318712ab7123f711d371168710fd710937102970fc,
        0x070f5770eef70e8770e2070db970d5270cec70c8770c2270bbd70b5970af570a,
        0x9270a2f709cc7096a70909708a870847707e77078770727706c87066a7060b70,
        0x5ae70550704f3704977043b703df7038470329702ce702747021a701c1701677,
        0x010f700b67005f700076ffb06ff596ff036fead6fe576fe016fdac6fd586fd03,
        0x6fcaf6fc5c6fc096fbb66fb636fb116fabf6fa6d6fa1c6f9cb6f97b6f92a6f8d,
        0xa6f88b6f83b6f7ec6f79e6f74f6f7016f6b46f6666f6196f5cc6f5806f5336f4,
        0xe86f49c6f4516f4066f3bb6f3706f3266f2dc6f2936f2496f2006f1b76f16f6f,
        0x1276f0df6f0976f0506f0096efc26ef7b6ef356eeef6eea96ee636ee1e6edd96,
        0xed946ed506ed0b6ecc76ec836ec406ebfd6ebba6eb776eb346eaf26eab06ea6e,
        0x6ea2c6e9eb6e9aa6e9696e9286e8e86e8a76e8676e8286e7e86e7a96e7696e72,
        0xb6e6ec6e6ad6e66f6e6316e5f36e5b66e5786e53b6e4fe6e4c16e4856e4496e4,
        0x0c6e3d06e3956e3596e31e6e2e36e2a86e26d6e2326e1f86e1be6e1846e14a6e,
        0x1116e0d76e09e6e0656e02c6dff46dfbb6df836df4b6df136dedb6dea46de6c6,
        0xde356ddfe6ddc76dd916dd5a6dd246dcee6dcb86dc826dc4c6dc176dbe26dbac,
        0x6db786db436db0e6dada6daa56da716da3d6da0a6d9d66d9a36d96f6d93c6d90,
        0x96d8d66d8a46d8716d83f6d80d6d7db6d7a96d7776d7456d7146d6e36d6b26d6,
        0x816d6506d61f6d5ee6d5be6d58e6d55e6d52e6d4fe6d4ce6d49f6d46f6d4406d,
        0x4116d3e26d3b36d3856d3566d3286d2f96d2cb6d29d6d26f6d2426d2146d1e76,
        0xd1b96d18c6d15f6d1326d1056d0d96d0ac6d0806d0546d0276cffb6cfcf6cfa4,
        0x6cf786cf4d6cf216cef66cecb6cea06ce756ce4a6ce1f6cdf56cdcb6cda06cd7,
        0x66cd4c6cd226ccf86cccf6cca56cc7c6cc526cc296cc006cbd76cbae6cb856cb,
        0x5d6cb346cb0c6cae46cabb6ca936ca6b6ca446ca1c6c9f46c9cd6c9a56c97e6c,
        0x9576c9306c9096c8e26c8bb6c8956c86e6c8486c8216c7fb6c7d56c7af6c7896,
        0xc7636c73e6c7186c6f36c6cd6c6a86c6836c65e6c6396c6146c5ef6c5ca6c5a6,
        0x6c5816c55d6c5396c5156c4f16c4cd6c4a96c4856c4616c43e6c41a6c3f76c3d,
        0x46c3b06c38d6c36a6c3476c3256c3026c2df6c2bd6c29a6c2786c2566c2336c2,
        0x116c1ef6c1ce6c1ac6c18a6c1686c1476c1256c1046c0e36c0c26c0a16c0806c,
        0x05f6c03e6c01d6bffd6bfdc6bfbc6bf9b6bf7b6bf5b6bf3b6bf1b6befb6bedb6,
        0xbebb6be9b6be7c6be5c6be3d6be1d6bdfe6bddf6bdc06bda16bd826bd636bd44,
        0x6bd266bd076bce96bcca6bcac6bc8e6bc6f6bc516bc336bc156bbf76bbda6bbb,
        0xc6bb9e6bb816bb636bb466bb296bb0b6baee6bad16bab46ba976ba7a6ba5e6ba,
        0x416ba246ba086b9eb6b9cf6b9b36b9966b97a6b95e6b9426b9266b90a6b8ef6b,
        0x8d36b8b76b89c6b8806b8656b8496b82e6b8136b7f86b7dd6b7c26b7a76b78c6,
        0xb7716b7576b73c6b7226b7076b6ed6b6d26b6b86b69e6b6846b66a6b6506b636,
        0x6b61c6b6026b5e96b5cf6b5b66b59c6b5836b5696b5506b5376b51e6b5056b4e,
        0xc6b4d36b4ba6b4a16b4886b4706b4576b43f6b4266b40e6b3f66b3dd6b3c56b3,
        0xad6b3956b37d6b3656b34d6b3366b31e6b3066b2ef6b2d76b2c06b2a86b2916b,
        0x27a6b2626b24b6b2346b21d6b2066b1f06b1d96b1c26b1ab6b1956b17e6b1686,
        0xb1516b13b6b1256b10e6b0f86b0e26b0cc6b0b66b0a06b08a6b0756b05f6b049,
        0x6b0346b01e6b0096aff36afde6afc96afb36af9e6af896af746af5f6af4a6af3,
        0x56af206af0c6aef76aee26aece6aeb96aea56ae916ae7c6ae686ae546ae406ae,
        0x2c6ae186ae046adf06addc6adc86adb56ada16ad8d6ad7a6ad666ad536ad3f6a,
        0xd2c6ad196ad066acf36ace06accd6acba6aca76ac946ac816ac6e6ac5c6ac496,
        0xac376ac246ac126abff6abed6abdb6abc96abb66aba46ab926ab806ab6e6ab5d,
        0x6ab4b6ab396ab276ab166ab046aaf36aae16aad06aabf6aaad6aa9c6aa8b6aa7,
        0xa6aa696aa586aa476aa366aa256aa146aa046a9f36a9e26a9d26a9c16a9b16a9,
        0xa06a9906a9806a9706a95f6a94f6a93f6a92f6a91f6a90f6a9006a8f06a8e06a,
        0x8d06a8c16a8b16a8a26a8926a8836a8746a8646a8556a8466a8376a8286a8196,
        0xa80a6a7fb6a7ec6a7dd6a7cf6a7c06a7b16a7a36a7946a7866a7776a7696a75b,
        0x6a74c6a73e6a7306a7226a7146a7066a6f86a6ea6a6dc6a6cf6a6c16a6b36a6a,
        0x66a6986a68b6a67d6a6706a6626a6556a6486a63b6a62e6a6216a6146a6076a5,
        0xfa6a5ed6a5e06a5d36a5c76a5ba6a5ad6a5a16a5946a5886a57c6a56f6a5636a,
        0x5576a54b6a53f6a5326a5266a51b6a50f6a5036a4f76a4eb6a4e06a4d46a4c86,
        0xa4bd6a4b16a4a66a49b6a48f6a4846a4796a46e6a4636a4586a44d6a4426a437,
        0x6a42c6a4216a4166a40c6a4016a3f76a3ec6a3e26a3d76a3cd6a3c36a3b86a3a,
        0xe6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3556a34b6a3416a3386a3,
        0x2e6a3256a31c6a3126a3096a3006a2f76a2ed6a2e46a2db6a2d26a2c96a2c16a,
        0x2b86a2af6a2a66a29e6a2956a28c6a2846a27c6a2736a26b6a2636a25a6a2526,
        0xa24a6a2426a23a6a2326a22a6a2226a21a6a2136a20b6a2036a1fc6a1f46a1ed,
        0x6a1e56a1de6a1d76a1d06a1c86a1c16a1ba6a1b36a1ac6a1a56a19e6a1976a19,
        0x16a18a6a1836a17d6a1766a1706a1696a1636a15d6a1566a1506a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0ea6a0e46a0df6a0da6a0d56a0d06a0cb6a0c76a0c26a0bd6a0b86,
        0xa0b46a0af6a0ab6a0a66a0a26a09e6a0996a0956a0916a08d6a0896a0856a081,
        0x6a07d6a0796a0756a0726a06e6a06b6a0676a0646a0606a05d6a0596a0566a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03e6a03c6a0396a0366a0346a0316a0,
        0x2f6a02d6a02a6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0136a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bfb74bf274be574bd374bbe74ba474b8674b6474b3e74b1374ae574ab,
        0x374a7d74a4474a06749c6749817493a748ef748a07484f747fb747a374749746,
        0xec7468d7462b745c67455f744f67448b7441d743ae7433d742ca74255741df74,
        0x167740ee7407373ff773f7a73efc73e7d73dfc73d7b73cf973c7673bf373b6e7,
        0x3ae973a64739de73958738d17384a737c27373b736b37362b735a27351a73491,
        0x7340973380732f87326f731e77315f730d77304f72fc772f3f72eb872e3172da,
        0xa72d2472c9d72c1772b9272b0d72a8872a037297f728fb72878727f572772726,
        0xf07266e725ed7256c724ec7246c723ed7236e722ef72271721f472177720fa72,
        0x07e7200371f8871f0d71e9371e1a71da171d2871cb071c3971bc271b4b71ad57,
        0x1a60719eb71977719037188f7181c717aa71738716c771656715e67157671506,
        0x7149871429713bb7134e712e171275712097119d71132710c87105e70ff570f8,
        0xb70f2370ebb70e5370dec70d8570d1f70cb970c5470bef70b8b70b2770ac370a,
        0x60709fd7099b70939708d87087770817707b770757706f8706997063a705dc70,
        0x57f70522704c5704697040d703b170356702fb702a170247701ed701947013b7,
        0x00e37008a700336ffdb6ff846ff2e6fed76fe826fe2c6fdd76fd826fd2d6fcd9,
        0x6fc866fc326fbdf6fb8c6fb3a6fae86fa966fa456f9f46f9a36f9526f9026f8b,
        0x26f8636f8146f7c56f7766f7286f6da6f68d6f6406f5f36f5a66f55a6f50d6f4,
        0xc26f4766f42b6f3e06f3956f34b6f3016f2b76f26e6f2256f1dc6f1936f14b6f,
        0x1036f0bb6f0736f02c6efe56ef9e6ef586ef126eecc6ee866ee416edfb6edb66,
        0xed726ed2d6ece96eca56ec626ec1e6ebdb6eb986eb556eb136ead16ea8f6ea4d,
        0x6ea0b6e9ca6e9896e9486e9086e8c76e8876e8476e8086e7c86e7896e74a6e70,
        0xb6e6cd6e68e6e6506e6126e5d46e5976e55a6e51d6e4e06e4a36e4676e42a6e3,
        0xee6e3b36e3776e33b6e3006e2c56e28a6e2506e2156e1db6e1a16e1676e12d6e,
        0x0f46e0bb6e0816e0496e0106dfd76df9f6df676df2f6def76debf6de886de516,
        0xde196dde36ddac6dd756dd3f6dd096dcd36dc9d6dc676dc326dbfc6dbc76db92,
        0x6db5d6db286daf46dac06da8b6da576da246d9f06d9bc6d9896d9566d9236d8f,
        0x06d8bd6d88a6d8586d8266d7f46d7c26d7906d75e6d72d6d6fb6d6ca6d6996d6,
        0x686d6376d6076d5d66d5a66d5766d5466d5166d4e66d4b76d4876d4586d4296d,
        0x3fa6d3cb6d39c6d36d6d33f6d3116d2e26d2b46d2866d2596d22b6d1fd6d1d06,
        0xd1a36d1766d1496d11c6d0ef6d0c26d0966d06a6d03d6d0116cfe56cfba6cf8e,
        0x6cf626cf376cf0c6cee06ceb56ce8a6ce5f6ce356ce0a6cde06cdb56cd8b6cd6,
        0x16cd376cd0d6cce46ccba6cc906cc676cc3e6cc156cbec6cbc36cb9a6cb716cb,
        0x496cb206caf86cad06caa76ca7f6ca586ca306ca086c9e06c9b96c9926c96a6c,
        0x9436c91c6c8f56c8cf6c8a86c8816c85b6c8356c80e6c7e86c7c26c79c6c7766,
        0xc7516c72b6c7056c6e06c6bb6c6956c6706c64b6c6266c6026c5dd6c5b86c594,
        0x6c56f6c54b6c5276c5036c4df6c4bb6c4976c4736c44f6c42c6c4096c3e56c3c,
        0x26c39f6c37c6c3596c3366c3136c2f06c2ce6c2ab6c2896c2676c2456c2226c2,
        0x006c1de6c1bd6c19b6c1796c1586c1366c1156c0f36c0d26c0b16c0906c06f6c,
        0x04e6c02e6c00d6bfec6bfcc6bfab6bf8b6bf6b6bf4b6bf2b6bf0b6beeb6becb6,
        0xbeab6be8c6be6c6be4d6be2d6be0e6bdef6bdd06bdb06bd916bd736bd546bd35,
        0x6bd166bcf86bcd96bcbb6bc9d6bc7e6bc606bc426bc246bc066bbe96bbcb6bba,
        0xd6bb906bb726bb556bb376bb1a6bafd6bae06bac36baa66ba896ba6c6ba4f6ba,
        0x336ba166b9fa6b9dd6b9c16b9a46b9886b96c6b9506b9346b9186b8fc6b8e16b,
        0x8c56b8a96b88e6b8726b8576b83c6b8216b8056b7ea6b7cf6b7b46b79a6b77f6,
        0xb7646b7496b72f6b7146b6fa6b6e06b6c56b6ab6b6916b6776b65d6b6436b629,
        0x6b60f6b5f66b5dc6b5c26b5a96b58f6b5766b55d6b5446b52a6b5116b4f86b4d,
        0xf6b4c66b4ae6b4956b47c6b4646b44b6b4336b41a6b4026b3e96b3d16b3b96b3,
        0xa16b3896b3716b3596b3416b32a6b3126b2fa6b2e36b2cb6b2b46b29d6b2856b,
        0x26e6b2576b2406b2296b2126b1fb6b1e46b1cd6b1b76b1a06b1896b1736b15c6,
        0xb1466b1306b11a6b1036b0ed6b0d76b0c16b0ab6b0956b07f6b06a6b0546b03e,
        0x6b0296b0136affe6afe96afd36afbe6afa96af946af7f6af6a6af556af406af2,
        0xb6af166af016aeed6aed86aec46aeaf6ae9b6ae866ae726ae5e6ae4a6ae366ae,
        0x226ae0e6adfa6ade66add26adbe6adab6ad976ad836ad706ad5d6ad496ad366a,
        0xd236ad0f6acfc6ace96acd66acc36acb06ac9d6ac8b6ac786ac656ac526ac406,
        0xac2d6ac1b6ac096abf66abe46abd26abc06abad6ab9b6ab896ab776ab666ab54,
        0x6ab426ab306ab1f6ab0d6aafc6aaea6aad96aac76aab66aaa56aa936aa826aa7,
        0x16aa606aa4f6aa3e6aa2d6aa1d6aa0c6a9fb6a9eb6a9da6a9ca6a9b96a9a96a9,
        0x986a9886a9786a9686a9576a9476a9376a9276a9176a9086a8f86a8e86a8d86a,
        0x8c96a8b96a8aa6a89a6a88b6a87b6a86c6a85d6a84e6a83e6a82f6a8206a8116,
        0xa8026a7f46a7e56a7d66a7c76a7b96a7aa6a79b6a78d6a77e6a7706a7626a754,
        0x6a7456a7376a7296a71b6a70d6a6ff6a6f16a6e36a6d56a6c86a6ba6a6ac6a69,
        0xf6a6916a6846a6766a6696a65c6a64f6a6416a6346a6276a61a6a60d6a6006a5,
        0xf36a5e66a5da6a5cd6a5c06a5b46a5a76a59b6a58e6a5826a5756a5696a55d6a,
        0x5516a5456a5386a52c6a5206a5156a5096a4fd6a4f16a4e56a4da6a4ce6a4c36,
        0xa4b76a4ac6a4a06a4956a48a6a47e6a4736a4686a45d6a4526a4476a43c6a431,
        0x6a4276a41c6a4116a4066a3fc6a3f16a3e76a3dc6a3d26a3c86a3bd6a3b36a3a,
        0x96a39f6a3956a38b6a3816a3776a36d6a3636a35a6a3506a3466a33d6a3336a3,
        0x2a6a3206a3176a30e6a3046a2fb6a2f26a2e96a2e06a2d76a2ce6a2c56a2bc6a,
        0x2b36a2ab6a2a26a2996a2916a2886a2806a2776a26f6a2676a25e6a2566a24e6,
        0xa2466a23e6a2366a22e6a2266a21e6a2176a20f6a2076a2006a1f86a1f16a1e9,
        0x6a1e26a1da6a1d36a1cc6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a1946a18,
        0xd6a1876a1806a1796a1736a16c6a1666a1606a1596a1536a14d6a1476a1416a1,
        0x3b6a1356a12f6a1296a1236a11d6a1186a1126a10c6a1076a1016a0fc6a0f76a,
        0x0f16a0ec6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c46a0bf6a0bb6a0b66,
        0xa0b16a0ad6a0a86a0a46a0a06a09b6a0976a0936a08f6a08b6a0876a0836a07f,
        0x6a07b6a0776a0746a0706a06c6a0696a0656a0626a05e6a05b6a0586a0556a05,
        0x16a04e6a04b6a0486a0456a0436a0406a03d6a03a6a0386a0356a0336a0306a0,
        0x2e6a02c6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 179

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
        checkHeight grid (reachTick 136 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 179 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 179 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 179 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 179 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 179 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 179 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 179 :=
    (Slice.join 139711
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P179
