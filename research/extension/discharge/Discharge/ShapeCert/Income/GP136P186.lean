import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fb767ec767d4767b2767877675376715766cf7667f76628765c87656,
        0x1764f27647c763fe7637a762f076261761cb761307609175fed75f4475e9775d,
        0xe775d3475c7d75bc475b0775a4875988758c6758017573c75675755ad754e475,
        0x41a7535175286751bb750ef7502474f5974e8e74dc374cf874c2e74b6474a9b7,
        0x49d27490a748437477c746b6745f17452d7446a743a8742e77422674167740a9,
        0x73fec73f3073e7573dbb73d0273c4a73b9473ade73a2a73977738c5738147376,
        0x4736b5736087355c734b0734067335d732b67320f73169730c57302172f7f72e,
        0xde72e3d72d9e72d0072c6372bc772b2c72a92729f972962728cb72835727a072,
        0x70c72679725e772556724c672436723a87231b7228e7220372178720ee720657,
        0x1fdd71f5671ed071e4a71dc671d4271cbf71c3d71bbb71b3b71abb71a3c719bd,
        0x71940718c371847717cc71751716d77165e715e67156e714f7714807140b7139,
        0x671321712ae7123b711c871157710e6710757100570f9670f2870eba70e4c70d,
        0xdf70d7370d0870c9d70c3270bc870b5f70af670a8e70a26709bf70958708f270,
        0x88d70828707c37075f706fc7069970636705d47057370512704b170451703f27,
        0x039370334702d6702787021b701be7016270106700ab7004f6fff56ff9b6ff41,
        0x6fee86fe8f6fe366fdde6fd866fd2f6fcd86fc826fc2c6fbd66fb816fb2c6fad,
        0x76fa836fa2f6f9dc6f9896f9366f8e46f8926f8406f7ef6f79e6f74e6f6fd6f6,
        0xae6f65e6f60f6f5c06f5726f5236f4d66f4886f43b6f3ee6f3a26f3556f3096f,
        0x2be6f2736f2286f1dd6f1936f1496f0ff6f0b56f06c6f0236efdb6ef926ef4a6,
        0xef036eebb6ee746ee2d6ede76eda06ed5a6ed156eccf6ec8a6ec456ec006ebbc,
        0x6eb786eb346eaf06eaad6ea6a6ea276e9e46e9a26e9606e91e6e8dc6e89b6e85,
        0xa6e8196e7d86e7986e7576e7176e6d86e6986e6596e61a6e5db6e59d6e55e6e5,
        0x206e4e26e4a56e4676e42a6e3ed6e3b06e3736e3376e2fb6e2bf6e2836e2486e,
        0x20c6e1d16e1966e15c6e1216e0e76e0ad6e0736e0396dfff6dfc66df8d6df546,
        0xdf1b6dee36deaa6de726de3a6de026ddcb6dd936dd5c6dd256dcee6dcb86dc81,
        0x6dc4b6dc156dbdf6dba96db736db3e6db096dad36da9f6da6a6da356da016d9c,
        0xd6d9986d9656d9316d8fd6d8ca6d8976d8646d8316d7fe6d7cb6d7996d7676d7,
        0x346d7026d6d16d69f6d66d6d63c6d60b6d5da6d5a96d5786d5486d5176d4e76d,
        0x4b76d4876d4576d4276d3f86d3c86d3996d36a6d33b6d30c6d2de6d2af6d2816,
        0xd2526d2246d1f66d1c96d19b6d16d6d1406d1136d0e56d0b86d08c6d05f6d032,
        0x6d0066cfd96cfad6cf816cf556cf296cefd6ced26cea66ce7b6ce506ce256cdf,
        0xa6cdcf6cda46cd7a6cd4f6cd256ccfb6ccd16cca76cc7d6cc536cc2a6cc006cb,
        0xd76cbae6cb856cb5c6cb336cb0a6cae16cab96ca906ca686ca406ca186c9f06c,
        0x9c86c9a06c9796c9516c92a6c9036c8dc6c8b46c88e6c8676c8406c8196c7f36,
        0xc7cc6c7a66c7806c75a6c7346c70e6c6e86c6c36c69d6c6786c6526c62d6c608,
        0x6c5e36c5be6c5996c5756c5506c52b6c5076c4e36c4bf6c49a6c4766c4536c42,
        0xf6c40b6c3e76c3c46c3a06c37d6c35a6c3376c3146c2f16c2ce6c2ab6c2896c2,
        0x666c2446c2216c1ff6c1dd6c1bb6c1996c1776c1556c1336c1126c0f06c0cf6c,
        0x0ad6c08c6c06b6c04a6c0296c0086bfe76bfc76bfa66bf856bf656bf456bf246,
        0xbf046bee46bec46bea46be846be656be456be256be066bde76bdc76bda86bd89,
        0x6bd6a6bd4b6bd2c6bd0d6bcee6bcd06bcb16bc936bc746bc566bc386bc1a6bbf,
        0xc6bbde6bbc06bba26bb846bb666bb496bb2b6bb0e6baf16bad36bab66ba996ba,
        0x7c6ba5f6ba426ba256ba096b9ec6b9cf6b9b36b9976b97a6b95e6b9426b9266b,
        0x90a6b8ee6b8d26b8b66b89a6b87f6b8636b8486b82c6b8116b7f66b7db6b7bf6,
        0xb7a46b7896b76f6b7546b7396b71e6b7046b6e96b6cf6b6b46b69a6b6806b666,
        0x6b64b6b6316b6186b5fe6b5e46b5ca6b5b06b5976b57d6b5646b54a6b5316b51,
        0x86b4ff6b4e66b4cd6b4b46b49b6b4826b4696b4506b4386b41f6b4076b3ee6b3,
        0xd66b3be6b3a56b38d6b3756b35d6b3456b32d6b3166b2fe6b2e66b2cf6b2b76b,
        0x29f6b2886b2716b2596b2426b22b6b2146b1fd6b1e66b1cf6b1b86b1a26b18b6,
        0xb1746b15e6b1476b1316b11a6b1046b0ee6b0d86b0c26b0ab6b0956b0806b06a,
        0x6b0546b03e6b0286b0136affd6afe86afd26afbd6afa86af936af7d6af686af5,
        0x36af3e6af296af146af006aeeb6aed66aec26aead6ae996ae846ae706ae5b6ae,
        0x476ae336ae1f6ae0b6adf76ade36adcf6adbb6ada76ad946ad806ad6c6ad596a,
        0xd466ad326ad1f6ad0b6acf86ace56acd26acbf6acac6ac996ac866ac736ac616,
        0xac4e6ac3b6ac296ac166ac046abf16abdf6abcd6abba6aba86ab966ab846ab72,
        0x6ab606ab4e6ab3c6ab2b6ab196ab076aaf66aae46aad36aac16aab06aa9f6aa8,
        0xd6aa7c6aa6b6aa5a6aa496aa386aa276aa166aa056a9f56a9e46a9d36a9c36a9,
        0xb26a9a26a9916a9816a9716a9606a9506a9406a9306a9206a9106a9006a8f06a,
        0x8e16a8d16a8c16a8b26a8a26a8926a8836a8746a8646a8556a8466a8376a8276,
        0xa8186a8096a7fa6a7ec6a7dd6a7ce6a7bf6a7b06a7a26a7936a7856a7766a768,
        0x6a75a6a74b6a73d6a72f6a7216a7136a7056a6f76a6e96a6db6a6cd6a6bf6a6b,
        0x16a6a46a6966a6896a67b6a66e6a6606a6536a6466a6396a62b6a61e6a6116a6,
        0x046a5f76a5ea6a5de6a5d16a5c46a5b76a5ab6a59e6a5926a5856a5796a56c6a,
        0x5606a5546a5486a53c6a5306a5236a5186a50c6a5006a4f46a4e86a4dc6a4d16,
        0xa4c56a4ba6a4ae6a4a36a4976a48c6a4816a4756a46a6a45f6a4546a4496a43e,
        0x6a4336a4286a41e6a4136a4086a3fd6a3f36a3e86a3de6a3d36a3c96a3bf6a3b,
        0x46a3aa6a3a06a3966a38c6a3826a3786a36e6a3646a35a6a3516a3476a33d6a3,
        0x346a32a6a3216a3186a30e6a3056a2fc6a2f26a2e96a2e06a2d76a2ce6a2c56a,
        0x2bc6a2b46a2ab6a2a26a2996a2916a2886a2806a2776a26f6a2676a25e6a2566,
        0xa24e6a2466a23e6a2366a22e6a2266a21e6a2166a20f6a2076a1ff6a1f86a1f0,
        0x6a1e96a1e16a1da6a1d36a1cb6a1c46a1bd6a1b66a1af6a1a86a1a16a19a6a19,
        0x36a18d6a1866a17f6a1796a1726a16c6a1656a15f6a1596a1526a14c6a1466a1,
        0x406a13a6a1346a12e6a1286a1226a11c6a1176a1116a10b6a1066a1006a0fb6a,
        0x0f66a0f06a0eb6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0be6a0ba6,
        0xa0b56a0b06a0ac6a0a76a0a36a09f6a09a6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0726a06f6a06b6a0686a0646a0616a05d6a05a6a0576a05,
        0x46a0506a04d6a04a6a0476a0446a0426a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fe767f4767e0767c37679c7676d76734766f2766a776654765f8765947652,
        0x9764b77643d763bc76335762a8762167617d760e07603e75f9875eed75e3f75d,
        0x8d75cd875c2075b6575aa7759e875926758637579e756d875610755487547f75,
        0x3b5752eb75220751547508974fbe74ef374e2874d5d74c9274bc874aff74a367,
        0x496d748a6747df74719746537458f744cb744087434774286741c6741087404a,
        0x73f8d73ed273e1773d5e73ca673bef73b3973a84739d07391d7386c737bc7370,
        0xc7365e735b2735067345b733b27330973262731bc731177307372fd072f2e72e,
        0x8d72dee72d4f72cb172c1572b7972adf72a45729ad729167287f727ea7275672,
        0x6c2726307259e7250d7247e723ef72361722d472248721bd72133720aa720217,
        0x1f9a71f1371e8d71e0871d8471d0071c7e71bfc71b7b71afa71a7b719fc7197e,
        0x7190171885718097178e717147169a71622715aa71532714bb71445713d07135,
        0xb712e771274712017118f7111e710ad7103d70fce70f5f70ef070e8370e1670d,
        0xa970d3d70cd270c6770bfd70b9370b2a70ac270a5a709f27098c70925708bf70,
        0x85a707f5707917072d706ca7066870605705a470542704e27048170422703c27,
        0x036370305702a77024a701ed7019070134700d87007d700226ffc86ff6e6ff14,
        0x6febb6fe626fe0a6fdb26fd5b6fd046fcad6fc576fc016fbab6fb566fb016faa,
        0xd6fa596fa056f9b26f95f6f90d6f8bb6f8696f8186f7c66f7766f7256f6d56f6,
        0x866f6366f5e76f5996f54a6f4fc6f4af6f4616f4146f3c86f37b6f32f6f2e46f,
        0x2986f24d6f2026f1b86f16d6f1246f0da6f0916f0486efff6efb76ef6e6ef276,
        0xeedf6ee986ee516ee0a6edc46ed7d6ed376ecf26ecac6ec676ec236ebde6eb9a,
        0x6eb566eb126eace6ea8b6ea486ea056e9c36e9816e93f6e8fd6e8bb6e87a6e83,
        0x96e7f86e7b86e7776e7376e6f86e6b86e6796e6396e5fb6e5bc6e57d6e53f6e5,
        0x016e4c36e4866e4486e40b6e3ce6e3926e3556e3196e2dd6e2a16e2656e22a6e,
        0x1ef6e1b46e1796e13e6e1046e0ca6e0906e0566e01c6dfe36dfaa6df706df386,
        0xdeff6dec76de8e6de566de1e6dde76ddaf6dd786dd416dd0a6dcd36dc9c6dc66,
        0x6dc306dbfa6dbc46db8e6db586db236daee6dab96da846da4f6da1b6d9e76d9b,
        0x26d97e6d94b6d9176d8e46d8b06d87d6d84a6d8176d7e56d7b26d7806d74d6d7,
        0x1b6d6ea6d6b86d6866d6556d6246d5f26d5c16d5916d5606d52f6d4ff6d4cf6d,
        0x49f6d46f6d43f6d4106d3e06d3b16d3826d3536d3246d2f56d2c66d2986d26a6,
        0xd23b6d20d6d1df6d1b26d1846d1576d1296d0fc6d0cf6d0a26d0756d0486d01c,
        0x6cfef6cfc36cf976cf6b6cf3f6cf136cee86cebc6ce916ce666ce3a6ce0f6cde,
        0x56cdba6cd8f6cd656cd3a6cd106cce66ccbc6cc926cc686cc3f6cc156cbec6cb,
        0xc26cb996cb706cb476cb1e6caf66cacd6caa56ca7c6ca546ca2c6ca046c9dc6c,
        0x9b46c98d6c9656c93e6c9166c8ef6c8c86c8a16c87a6c8536c82d6c8066c7e06,
        0xc7b96c7936c76d6c7476c7216c6fb6c6d66c6b06c68a6c6656c6406c61b6c5f6,
        0x6c5d16c5ac6c5876c5626c53e6c5196c4f56c4d16c4ac6c4886c4646c4416c41,
        0xd6c3f96c3d66c3b26c38f6c36c6c3486c3256c3026c2df6c2bd6c29a6c2776c2,
        0x556c2326c2106c1ee6c1cc6c1aa6c1886c1666c1446c1236c1016c0e06c0be6c,
        0x09d6c07c6c05b6c03a6c0196bff86bfd76bfb66bf966bf756bf556bf356bf146,
        0xbef46bed46beb46be946be756be556be356be166bdf66bdd76bdb86bd986bd79,
        0x6bd5a6bd3b6bd1d6bcfe6bcdf6bcc06bca26bc836bc656bc476bc296bc0b6bbe,
        0xd6bbcf6bbb16bb936bb756bb586bb3a6bb1d6baff6bae26bac56baa86ba8b6ba,
        0x6e6ba516ba346ba176b9fa6b9de6b9c16b9a56b9886b96c6b9506b9346b9186b,
        0x8fc6b8e06b8c46b8a86b88d6b8716b8556b83a6b81f6b8036b7e86b7cd6b7b26,
        0xb7976b77c6b7616b7466b72c6b7116b6f66b6dc6b6c16b6a76b68d6b6736b659,
        0x6b63e6b6246b60b6b5f16b5d76b5bd6b5a46b58a6b5716b5576b53e6b5246b50,
        0xb6b4f26b4d96b4c06b4a76b48e6b4756b45d6b4446b42b6b4136b3fa6b3e26b3,
        0xca6b3b26b3996b3816b3696b3516b3396b3216b30a6b2f26b2da6b2c36b2ab6b,
        0x2946b27c6b2656b24e6b2376b2206b2086b1f16b1db6b1c46b1ad6b1966b1806,
        0xb1696b1526b13c6b1266b10f6b0f96b0e36b0cd6b0b66b0a06b08b6b0756b05f,
        0x6b0496b0336b01e6b0086aff36afdd6afc86afb26af9d6af886af736af5e6af4,
        0x96af346af1f6af0a6aef56aee16aecc6aeb76aea36ae8e6ae7a6ae666ae516ae,
        0x3d6ae296ae156ae016aded6add96adc56adb16ad9e6ad8a6ad766ad636ad4f6a,
        0xd3c6ad286ad156ad026acef6acdc6acc86acb56aca26ac906ac7d6ac6a6ac576,
        0xac456ac326ac1f6ac0d6abfa6abe86abd66abc36abb16ab9f6ab8d6ab7b6ab69,
        0x6ab576ab456ab346ab226ab106aafe6aaed6aadb6aaca6aab96aaa76aa966aa8,
        0x56aa746aa626aa516aa406aa2f6aa1f6aa0e6a9fd6a9ec6a9dc6a9cb6a9ba6a9,
        0xaa6a99a6a9896a9796a9696a9586a9486a9386a9286a9186a9086a8f86a8e86a,
        0x8d96a8c96a8b96a8aa6a89a6a88b6a87b6a86c6a85d6a84d6a83e6a82f6a8206,
        0xa8116a8026a7f36a7e46a7d56a7c76a7b86a7a96a79b6a78c6a77e6a76f6a761,
        0x6a7526a7446a7366a7286a71a6a70c6a6fe6a6f06a6e26a6d46a6c66a6b86a6a,
        0xb6a69d6a68f6a6826a6746a6676a65a6a64c6a63f6a6326a6256a6186a60b6a5,
        0xfe6a5f16a5e46a5d76a5ca6a5be6a5b16a5a46a5986a58b6a57f6a5736a5666a,
        0x55a6a54e6a5426a5366a5296a51d6a5126a5066a4fa6a4ee6a4e26a4d76a4cb6,
        0xa4bf6a4b46a4a86a49d6a4926a4866a47b6a4706a4656a45a6a44f6a4446a439,
        0x6a42e6a4236a4186a40d6a4036a3f86a3ee6a3e36a3d96a3ce6a3c46a3ba6a3a,
        0xf6a3a56a39b6a3916a3876a37d6a3736a3696a35f6a3566a34c6a3426a3396a3,
        0x2f6a3266a31c6a3136a3096a3006a2f76a2ee6a2e56a2dc6a2d36a2ca6a2c16a,
        0x2b86a2af6a2a66a29e6a2956a28d6a2846a27c6a2736a26b6a2626a25a6a2526,
        0xa24a6a2426a23a6a2326a22a6a2226a21a6a2126a20b6a2036a1fb6a1f46a1ec,
        0x6a1e56a1de6a1d66a1cf6a1c86a1c16a1b96a1b26a1ab6a1a46a19e6a1976a19,
        0x06a1896a1836a17c6a1756a16f6a1686a1626a15c6a1556a14f6a1496a1436a1,
        0x3d6a1376a1316a12b6a1256a11f6a11a6a1146a10e6a1096a1036a0fe6a0f86a,
        0x0f36a0ee6a0e86a0e36a0de6a0d96a0d46a0cf6a0ca6a0c56a0c16a0bc6a0b76,
        0xa0b36a0ae6a0aa6a0a56a0a16a09c6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0746a0716a06d6a0696a0666a0626a05f6a05c6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03d6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 186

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
        checkHeight grid (reachTick 136 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 186 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 186 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 186 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 186 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 186 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 186 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P186
