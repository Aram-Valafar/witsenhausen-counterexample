import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bf777bdd77bb177b7477b2677aca77a5c779e077956778be778197776,
        0x8776ad775e6775167743e7735d77276771877709376f9a76e9d76d9c76c9776b,
        0x8f76a867697a7686d7675e7664f7653f7643076320762117610275ff475ee875,
        0xddc75cd175bc875ac0759ba758b6757b3756b2755b2754b5753ba752c1751c97,
        0x50d374fe074eef74dff74d1274c2774b3e74a57749727488f747ae746cf745f2,
        0x745177443e7436774292741be740ed7401d73f5073e8473dba73cf273c2b73b6,
        0x773aa3739e27392373865737a8736ee736357357d734c77341373360732ae731,
        0xfe73150730a372ff772f4d72ea472dfc72d5672cb172c0e72b6b72aca72a2b72,
        0x98c728ef72852727b77271e72685725ee72557724c27242e7239b72309722787,
        0x21e872159720cb7203e71fb271f2771e9d71e1471d8c71d0571c7f71bfa71b75,
        0x71af271a6f719ed7196c718ec7186d717ee71771716f471678715fc715827150,
        0x87148f714177139f71329712b37123d711c971155710e17106f70ffd70f8c70f,
        0x1b70eab70e3c70dcd70d5f70cf270c8570c1970bae70b4370ad870a6f70a0670,
        0x99d70935708ce70867708007079b70735706d17066d70609705a670543704e17,
        0x04807041f703be7035e702fe7029f70241701e37018570128700cb7006f70013,
        0x6ffb76ff5c6ff026fea86fe4e6fdf56fd9c6fd446fcec6fc956fc3e6fbe76fb9,
        0x16fb3b6fae56fa906fa3b6f9e76f9936f9406f8ec6f89a6f8476f7f56f7a46f7,
        0x526f7016f6b16f6616f6116f5c16f5726f5236f4d56f4866f4396f3eb6f39e6f,
        0x3516f3056f2b86f26c6f2216f1d66f18b6f1406f0f66f0ac6f0626f0196efd06,
        0xef876ef3e6eef66eeae6ee676ee1f6edd86ed926ed4b6ed056ecbf6ec796ec34,
        0x6ebef6ebaa6eb666eb216eadd6ea9a6ea566ea136e9d06e98d6e94b6e9086e8c,
        0x66e8856e8436e8026e7c16e7806e7406e7006e6c06e6806e6406e6016e5c26e5,
        0x836e5446e5066e4c86e48a6e44c6e40f6e3d16e3946e3586e31b6e2df6e2a26e,
        0x2666e22b6e1ef6e1b46e1796e13e6e1036e0c86e08e6e0546e01a6dfe06dfa76,
        0xdf6e6df356defc6dec36de8a6de526de1a6dde26ddaa6dd736dd3b6dd046dccd,
        0x6dc966dc606dc296dbf36dbbd6db876db516db1b6dae66dab16da7c6da476da1,
        0x26d9de6d9a96d9756d9416d90d6d8da6d8a66d8736d8406d80d6d7da6d7a76d7,
        0x746d7426d7106d6de6d6ac6d67a6d6496d6176d5e66d5b56d5846d5536d5226d,
        0x4f26d4c26d4916d4616d4316d4026d3d26d3a36d3736d3446d3156d2e66d2b86,
        0xd2896d25a6d22c6d1fe6d1d06d1a26d1746d1476d1196d0ec6d0bf6d0926d065,
        0x6d0386d00b6cfdf6cfb26cf866cf5a6cf2e6cf026ced66ceab6ce7f6ce546ce2,
        0x96cdfe6cdd36cda86cd7d6cd536cd286ccfe6ccd46cca96cc806cc566cc2c6cc,
        0x026cbd96cbb06cb866cb5d6cb346cb0b6cae36caba6ca916ca696ca416ca186c,
        0x9f06c9c86c9a16c9796c9516c92a6c9026c8db6c8b46c88d6c8666c83f6c8186,
        0xc7f26c7cb6c7a56c77f6c7586c7326c70c6c6e76c6c16c69b6c6766c6506c62b,
        0x6c6066c5e16c5bc6c5976c5726c54d6c5286c5046c4e06c4bb6c4976c4736c44,
        0xf6c42b6c4076c3e46c3c06c39d6c3796c3566c3336c3106c2ed6c2ca6c2a76c2,
        0x846c2616c23f6c21d6c1fa6c1d86c1b66c1946c1726c1506c12e6c10c6c0eb6c,
        0x0c96c0a86c0876c0656c0446c0236c0026bfe16bfc16bfa06bf7f6bf5f6bf3e6,
        0xbf1e6befe6bede6bebe6be9e6be7e6be5e6be3e6be1f6bdff6bde06bdc06bda1,
        0x6bd826bd636bd446bd256bd066bce76bcc86bcaa6bc8b6bc6d6bc4e6bc306bc1,
        0x26bbf46bbd66bbb86bb9a6bb7c6bb5f6bb416bb236bb066bae96bacb6baae6ba,
        0x916ba746ba576ba3a6ba1d6ba006b9e46b9c76b9ab6b98e6b9726b9556b9396b,
        0x91d6b9016b8e56b8c96b8ad6b8926b8766b85a6b83f6b8236b8086b7ed6b7d26,
        0xb7b66b79b6b7806b7656b74b6b7306b7156b6fa6b6e06b6c56b6ab6b6916b676,
        0x6b65c6b6426b6286b60e6b5f46b5da6b5c16b5a76b58d6b5746b55a6b5416b52,
        0x76b50e6b4f56b4dc6b4c36b4aa6b4916b4786b45f6b4476b42e6b4156b3fd6b3,
        0xe46b3cc6b3b46b39b6b3836b36b6b3536b33b6b3236b30b6b2f46b2dc6b2c46b,
        0x2ad6b2956b27e6b2676b24f6b2386b2216b20a6b1f36b1dc6b1c56b1ae6b1976,
        0xb1816b16a6b1536b13d6b1266b1106b0fa6b0e36b0cd6b0b76b0a16b08b6b075,
        0x6b05f6b0496b0346b01e6b0086aff36afdd6afc86afb36af9d6af886af736af5,
        0xe6af496af346af1f6af0a6aef56aee06aecc6aeb76aea36ae8e6ae7a6ae656ae,
        0x516ae3d6ae296ae146ae006adec6add86adc46adb16ad9d6ad896ad766ad626a,
        0xd4e6ad3b6ad286ad146ad016acee6acdb6acc76acb46aca16ac8e6ac7c6ac696,
        0xac566ac436ac316ac1e6ac0c6abf96abe76abd46abc26abb06ab9e6ab8c6ab7a,
        0x6ab686ab566ab446ab326ab206ab0f6aafd6aaeb6aada6aac86aab76aaa56aa9,
        0x46aa836aa726aa616aa506aa3f6aa2e6aa1d6aa0c6a9fb6a9ea6a9da6a9c96a9,
        0xb86a9a86a9986a9876a9776a9676a9566a9466a9366a9266a9166a9066a8f66a,
        0x8e66a8d76a8c76a8b76a8a86a8986a8886a8796a86a6a85a6a84b6a83c6a82d6,
        0xa81e6a80e6a7ff6a7f16a7e26a7d36a7c46a7b56a7a76a7986a7896a77b6a76d,
        0x6a75e6a7506a7426a7336a7256a7176a7096a6fb6a6ed6a6df6a6d16a6c36a6b,
        0x66a6a86a69a6a68d6a67f6a6726a6646a6576a64a6a63c6a62f6a6226a6156a6,
        0x086a5fb6a5ee6a5e16a5d46a5c86a5bb6a5ae6a5a26a5956a5896a57c6a5706a,
        0x5636a5576a54b6a53f6a5336a5276a51b6a50f6a5036a4f76a4eb6a4df6a4d46,
        0xa4c86a4bc6a4b16a4a56a49a6a48f6a4836a4786a46d6a4626a4576a44c6a441,
        0x6a4366a42b6a4206a4156a40b6a4006a3f56a3eb6a3e06a3d66a3cb6a3c16a3b,
        0x76a3ac6a3a26a3986a38e6a3846a37a6a3706a3666a35d6a3536a3496a33f6a3,
        0x366a32c6a3236a3196a3106a3076a2fd6a2f46a2eb6a2e26a2d96a2d06a2c76a,
        0x2be6a2b56a2ac6a2a46a29b6a2926a28a6a2816a2796a2706a2686a2606a2586,
        0xa24f6a2476a23f6a2376a22f6a2276a21f6a2186a2106a2086a2006a1f96a1f1,
        0x6a1ea6a1e26a1db6a1d46a1cc6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a19,
        0x46a18d6a1876a1806a17a6a1736a16c6a1666a1606a1596a1536a14d6a1476a1,
        0x416a13a6a1346a12f6a1296a1236a11d6a1176a1126a10c6a1076a1016a0fc6a,
        0x0f66a0f16a0ec6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0bf6a0ba6,
        0xa0b56a0b16a0ac6a0a86a0a36a09f6a09b6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0736a06f6a06b6a0686a0646a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x2f6a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfc77bea77bc777b9277b4d77af877a9377a1e7799b779097786b777c07770,
        0xa776497757d774a9773cd772e9771fe7710c7701676f1b76e1c76d1876c1276b,
        0x09769ff768f2767e4766d5765c6764b6763a776298761897607a75f6d75e6175,
        0xd5575c4c75b4375a3c7593775833757317563175533754377533c752447514d7,
        0x505974f6774e7674d8874c9c74bb274aca749e4749007481e7473e7466074584,
        0x744aa743d2742fc74227741557408573fb673ee973e1e73d5573c8e73bc873b0,
        0x573a4273982738c3738067374b73691735d8735227346c733b97330773256731,
        0xa7730f97304d72fa272ef872e5072da972d0372c5f72bbc72b1a72a7a729db72,
        0x93d728a0728057276a726d172639725a27250c72478723e472351722c0722307,
        0x21a0721127208471ff871f6d71ee271e5971dd071d4971cc271c3c71bb771b33,
        0x71ab071a2e719ac7192c718ac7182d717af71732716b57163a715bf71545714c,
        0xb71453713db71364712ed71278712037118e7111b710a87103670fc470f5370e,
        0xe370e7370e0570d9670d2970cbc70c4f70be370b7870b0d70aa370a3a709d170,
        0x969709017089a70833707cd70768707037069f7063b705d77057470512704b07,
        0x044f703ee7038e7032e702cf7027070212701b470156700f97009d700416ffe5,
        0x6ff8a6ff2f6fed56fe7b6fe226fdc96fd706fd186fcc06fc696fc126fbbc6fb6,
        0x66fb106fabb6fa666fa116f9bd6f9696f9166f8c36f8706f81e6f7cc6f77b6f7,
        0x2a6f6d96f6896f6396f5e96f5996f54a6f4fc6f4ad6f45f6f4126f3c46f3776f,
        0x32b6f2de6f2926f2476f1fb6f1b06f1656f11b6f0d16f0876f03d6eff46efab6,
        0xef636ef1a6eed26ee8b6ee436edfc6edb56ed6e6ed286ece26ec9c6ec576ec11,
        0x6ebcd6eb886eb436eaff6eabb6ea786ea346e9f16e9ae6e96c6e9296e8e76e8a,
        0x66e8646e8236e7e16e7a16e7606e7206e6e06e6a06e6606e6216e5e16e5a26e5,
        0x646e5256e4e76e4a96e46b6e42d6e3f06e3b36e3766e3396e2fd6e2c06e2846e,
        0x2486e20d6e1d16e1966e15b6e1206e0e66e0ab6e0716e0376dffd6dfc46df8a6,
        0xdf516df186dedf6dea76de6e6de366ddfe6ddc66dd8e6dd576dd206dce86dcb2,
        0x6dc7b6dc446dc0e6dbd86dba26db6c6db366db016dacb6da966da616da2d6d9f,
        0x86d9c36d98f6d95b6d9276d8f36d8c06d88c6d8596d8266d7f36d7c06d78e6d7,
        0x5b6d7296d6f76d6c56d6936d6616d6306d5ff6d5cd6d59c6d56b6d53b6d50a6d,
        0x4da6d4a96d4796d4496d41a6d3ea6d3ba6d38b6d35c6d32d6d2fe6d2cf6d2a06,
        0xd2726d2436d2156d1e76d1b96d18b6d15e6d1306d1036d0d56d0a86d07b6d04e,
        0x6d0226cff56cfc96cf9c6cf706cf446cf186ceec6cec16ce956ce6a6ce3e6ce1,
        0x36cde86cdbd6cd936cd686cd3d6cd136cce96ccbf6cc946cc6b6cc416cc176cb,
        0xee6cbc46cb9b6cb726cb496cb206caf76cace6caa66ca7d6ca556ca2c6ca046c,
        0x9dc6c9b46c98d6c9656c93d6c9166c8ef6c8c76c8a06c8796c8526c82c6c8056,
        0xc7de6c7b86c7926c76b6c7456c71f6c6f96c6d46c6ae6c6886c6636c63e6c618,
        0x6c5f36c5ce6c5a96c5846c55f6c53b6c5166c4f26c4cd6c4a96c4856c4616c43,
        0xd6c4196c3f56c3d26c3ae6c38b6c3686c3446c3216c2fe6c2db6c2b86c2956c2,
        0x736c2506c22e6c20b6c1e96c1c76c1a56c1836c1616c13f6c11d6c0fc6c0da6c,
        0x0b96c0976c0766c0556c0346c0136bff26bfd16bfb06bf906bf6f6bf4f6bf2e6,
        0xbf0e6beee6bece6beae6be8e6be6e6be4e6be2f6be0f6bdef6bdd06bdb16bd91,
        0x6bd726bd536bd346bd156bcf76bcd86bcb96bc9b6bc7c6bc5e6bc3f6bc216bc0,
        0x36bbe56bbc76bba96bb8b6bb6d6bb506bb326bb156baf76bada6babd6ba9f6ba,
        0x826ba656ba486ba2c6ba0f6b9f26b9d56b9b96b99c6b9806b9646b9476b92b6b,
        0x90f6b8f36b8d76b8bb6b8a06b8846b8686b84d6b8316b8166b7fa6b7df6b7c46,
        0xb7a96b78e6b7736b7586b73d6b7226b7086b6ed6b6d36b6b86b69e6b6846b669,
        0x6b64f6b6356b61b6b6016b5e76b5cd6b5b46b59a6b5806b5676b54d6b5346b51,
        0xb6b5026b4e86b4cf6b4b66b49d6b4846b46c6b4536b43a6b4226b4096b3f16b3,
        0xd86b3c06b3a86b38f6b3776b35f6b3476b32f6b3176b3006b2e86b2d06b2b96b,
        0x2a16b28a6b2726b25b6b2446b22c6b2156b1fe6b1e76b1d06b1b96b1a36b18c6,
        0xb1756b15f6b1486b1326b11b6b1056b0ef6b0d86b0c26b0ac6b0966b0806b06a,
        0x6b0546b03f6b0296b0136affe6afe86afd36afbd6afa86af936af7d6af686af5,
        0x36af3e6af296af146af006aeeb6aed66aec16aead6ae986ae846ae6f6ae5b6ae,
        0x476ae336ae1e6ae0a6adf66ade26adce6adbb6ada76ad936ad7f6ad6c6ad586a,
        0xd456ad316ad1e6ad0b6acf76ace46acd16acbe6acab6ac986ac856ac726ac5f6,
        0xac4d6ac3a6ac276ac156ac026abf06abde6abcb6abb96aba76ab956ab836ab71,
        0x6ab5f6ab4d6ab3b6ab296ab176ab066aaf46aae36aad16aac06aaae6aa9d6aa8,
        0xc6aa7a6aa696aa586aa476aa366aa256aa146aa036a9f36a9e26a9d16a9c16a9,
        0xb06a9a06a98f6a97f6a96f6a95e6a94e6a93e6a92e6a91e6a90e6a8fe6a8ee6a,
        0x8de6a8cf6a8bf6a8af6a8a06a8906a8816a8716a8626a8536a8436a8346a8256,
        0xa8166a8076a7f86a7e96a7da6a7cb6a7bd6a7ae6a79f6a7916a7826a7746a765,
        0x6a7576a7496a73a6a72c6a71e6a7106a7026a6f46a6e66a6d86a6ca6a6bd6a6a,
        0xf6a6a16a6946a6866a6796a66b6a65e6a6506a6436a6366a6296a61c6a60f6a6,
        0x026a5f56a5e86a5db6a5ce6a5c16a5b56a5a86a59b6a58f6a5826a5766a56a6a,
        0x55d6a5516a5456a5396a52d6a5216a5156a5096a4fd6a4f16a4e56a4da6a4ce6,
        0xa4c26a4b76a4ab6a4a06a4946a4896a47e6a4736a4676a45c6a4516a4466a43b,
        0x6a4306a4256a41b6a4106a4056a3fb6a3f06a3e56a3db6a3d16a3c66a3bc6a3b,
        0x26a3a76a39d6a3936a3896a37f6a3756a36b6a3616a3586a34e6a3446a33b6a3,
        0x316a3286a31e6a3156a30b6a3026a2f96a2f06a2e66a2dd6a2d46a2cb6a2c26a,
        0x2ba6a2b16a2a86a29f6a2976a28e6a2866a27d6a2756a26c6a2646a25c6a2536,
        0xa24b6a2436a23b6a2336a22b6a2236a21b6a2146a20c6a2046a1fd6a1f56a1ee,
        0x6a1e66a1df6a1d76a1d06a1c96a1c26a1ba6a1b36a1ac6a1a56a19f6a1986a19,
        0x16a18a6a1836a17d6a1766a1706a1696a1636a15c6a1566a1506a14a6a1446a1,
        0x3e6a1376a1326a12c6a1266a1206a11a6a1146a10f6a1096a1046a0fe6a0f96a,
        0x0f46a0ee6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bc6a0b86,
        0xa0b36a0ae6a0aa6a0a66a0a16a09d6a0996a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 191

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
        checkHeight grid (reachTick 136 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 191 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 191 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 191 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 191 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 191 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 191 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P191
