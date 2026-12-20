import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P174

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000737ff737fb737f4737ea737de737cf737bd737a973793737797375d7373,
        0xf7371e736fa736d4736ac736817365473625735f3735bf735897355173517734,
        0xdb7349c7345c7341a733d6733907334973300732b5732687321a731cb7317a73,
        0x127730d37307e7302872fd072f7772f1d72ec272e6672e0972daa72d4b72ceb7,
        0x2c8a72c2872bc672b6372aff72a9a72a35729cf72969729027289a72832727ca,
        0x72761726f87268e72624725ba72550724e57247a7240f723a372338722cc7226,
        0x0721f4721887211c720b07204471fd871f6b71eff71e9371e2771dbb71d4f71c,
        0xe371c7771c0b71ba071b3471ac971a5d719f2719887191d718b271848717de71,
        0x7747170a716a071637715ce71565714fd714947142c713c47135d712f57128e7,
        0x1228711c17115b710f57108f7102a70fc570f6070efc70e9870e3470dd070d6d,
        0x70d0a70ca870c4570be370b8270b2070abf70a5e709fe7099e7093e708df7088,
        0x070821707c27076470706706a97064c705ef7059270536704da7047e70423703,
        0xc87036e70313702b97026070206701ad70155700fc700a47004c6fff56ff9e6f,
        0xf476fef16fe9a6fe446fdef6fd9a6fd456fcf06fc9c6fc486fbf46fba06fb4d6,
        0xfafa6faa86fa566fa046f9b26f9616f9106f8bf6f86e6f81e6f7ce6f77e6f72f,
        0x6f6e06f6916f6436f5f56f5a76f5596f50c6f4bf6f4726f4256f3d96f38d6f34,
        0x16f2f66f2ab6f2606f2156f1ca6f1806f1366f0ed6f0a36f05a6f0126efc96ef,
        0x816ef396eef16eea96ee626ee1b6edd46ed8d6ed476ed016ecbb6ec756ec306e,
        0xbeb6eba66eb616eb1d6ead96ea956ea516ea0d6e9ca6e9876e9446e9026e8bf6,
        0xe87d6e83b6e7f96e7b86e7776e7366e6f56e6b46e6746e6346e5f46e5b46e574,
        0x6e5356e4f66e4b76e4786e43a6e3fc6e3bd6e3806e3426e3046e2c76e28a6e24,
        0xd6e2116e1d46e1986e15c6e1206e0e46e0a96e06d6e0326dff76dfbc6df826df,
        0x476df0d6ded36de996de606de266dded6ddb46dd7b6dd426dd0a6dcd16dc996d,
        0xc616dc296dbf16dbba6db836db4b6db146dade6daa76da706da3a6da046d9ce6,
        0xd9986d9636d92d6d8f86d8c36d88e6d8596d8246d7ef6d7bb6d7876d7536d71f,
        0x6d6eb6d6b86d6846d6516d61e6d5eb6d5b86d5856d5536d5216d4ee6d4bc6d48,
        0xa6d4596d4276d3f66d3c46d3936d3626d3316d3006d2d06d29f6d26f6d23f6d2,
        0x0f6d1df6d1af6d1806d1506d1216d0f26d0c36d0946d0656d0366d0086cfd96c,
        0xfab6cf7d6cf4f6cf216cef36cec66ce986ce6b6ce3e6ce116cde46cdb76cd8a6,
        0xcd5e6cd316cd056ccd96ccad6cc816cc556cc296cbfe6cbd26cba76cb7c6cb51,
        0x6cb266cafb6cad06caa66ca7b6ca516ca266c9fc6c9d26c9a86c97f6c9556c92,
        0xb6c9026c8d96c8af6c8866c85d6c8356c80c6c7e36c7bb6c7926c76a6c7426c7,
        0x1a6c6f26c6ca6c6a26c67a6c6536c62b6c6046c5dd6c5b66c58f6c5686c5416c,
        0x51a6c4f46c4cd6c4a76c4816c45b6c4346c40f6c3e96c3c36c39d6c3786c3526,
        0xc32d6c3086c2e36c2bd6c2996c2746c24f6c22a6c2066c1e16c1bd6c1996c174,
        0x6c1506c12c6c1096c0e56c0c16c09e6c07a6c0576c0336c0106bfed6bfca6bfa,
        0x76bf846bf616bf3f6bf1c6befa6bed76beb56be936be716be4f6be2d6be0b6bd,
        0xe96bdc86bda66bd856bd636bd426bd216bd006bcdf6bcbe6bc9d6bc7c6bc5b6b,
        0xc3b6bc1a6bbfa6bbd96bbb96bb996bb796bb596bb396bb196baf96bada6baba6,
        0xba9b6ba7b6ba5c6ba3d6ba1d6b9fe6b9df6b9c06b9a26b9836b9646b9466b927,
        0x6b9096b8ea6b8cc6b8ae6b8906b8726b8546b8366b8186b7fa6b7dd6b7bf6b7a,
        0x26b7846b7676b74a6b72c6b70f6b6f26b6d56b6b86b69c6b67f6b6626b6466b6,
        0x296b60d6b5f06b5d46b5b86b59c6b5806b5646b5486b52c6b5106b4f56b4d96b,
        0x4be6b4a26b4876b46b6b4506b4356b41a6b3ff6b3e46b3c96b3ae6b3946b3796,
        0xb35e6b3446b3296b30f6b2f56b2db6b2c06b2a66b28c6b2726b2586b23f6b225,
        0x6b20b6b1f26b1d86b1bf6b1a56b18c6b1736b1596b1406b1276b10e6b0f56b0d,
        0xc6b0c46b0ab6b0926b07a6b0616b0496b0306b0186b0006afe86afcf6afb76af,
        0x9f6af876af706af586af406af286af116aef96aee26aeca6aeb36ae9c6ae856a,
        0xe6d6ae566ae3f6ae286ae126adfb6ade46adcd6adb76ada06ad8a6ad736ad5d6,
        0xad466ad306ad1a6ad046acee6acd86acc26acac6ac966ac806ac6b6ac556ac3f,
        0x6ac2a6ac146abff6abea6abd56abbf6abaa6ab956ab806ab6b6ab566ab416ab2,
        0xd6ab186ab036aaef6aada6aac66aab16aa9d6aa896aa746aa606aa4c6aa386aa,
        0x246aa106a9fc6a9e86a9d56a9c16a9ad6a99a6a9866a9736a95f6a94c6a9396a,
        0x9256a9126a8ff6a8ec6a8d96a8c66a8b36a8a06a88e6a87b6a8686a8566a8436,
        0xa8316a81e6a80c6a7fa6a7e76a7d56a7c36a7b16a79f6a78d6a77b6a7696a757,
        0x6a7466a7346a7226a7116a6ff6a6ee6a6dc6a6cb6a6ba6a6a86a6976a6866a67,
        0x56a6646a6536a6426a6316a6216a6106a5ff6a5ef6a5de6a5ce6a5bd6a5ad6a5,
        0x9c6a58c6a57c6a56c6a55c6a54b6a53b6a52c6a51c6a50c6a4fc6a4ec6a4dd6a,
        0x4cd6a4bd6a4ae6a49e6a48f6a4806a4706a4616a4526a4436a4346a4256a4166,
        0xa4076a3f86a3e96a3da6a3cc6a3bd6a3ae6a3a06a3916a3836a3756a3666a358,
        0x6a34a6a33c6a32d6a31f6a3116a3036a2f66a2e86a2da6a2cc6a2be6a2b16a2a,
        0x36a2966a2886a27b6a26e6a2606a2536a2466a2396a22c6a21e6a2126a2056a1,
        0xf86a1eb6a1de6a1d16a1c56a1b86a1ac6a19f6a1936a1866a17a6a16e6a1616a,
        0x1556a1496a13d6a1316a1256a1196a10d6a1016a0f56a0ea6a0de6a0d26a0c76,
        0xa0bb6a0b06a0a56a0996a08e6a0836a0786a06c6a0616a0566a04b6a0406a036,
        0x6a02b6a0206a0156a00b6a00069ff569feb69fe169fd669fcc69fc169fb769fa,
        0xd69fa369f9969f8f69f8569f7b69f7169f6769f5e69f5469f4a69f4169f3769f,
        0x2e69f2469f1b69f1169f0869eff69ef669eed69ee469edb69ed269ec969ec069,
        0xeb769eae69ea669e9d69e9469e8c69e8369e7b69e7369e6a69e6269e5a69e526,
        0x9e4969e4169e3969e3169e2a69e2269e1a69e1269e0b69e0369dfb69df469dec,
        0x69de569dde69dd669dcf69dc869dc169dba69db369dac69da569d9e69d9769d9,
        0x069d8a69d8369d7c69d7669d6f69d6969d6369d5c69d5669d5069d4a69d4369d,
        0x3d69d3769d3169d2c69d2669d2069d1a69d1569d0f69d0969d0469cff69cf969,
        0xcf469cef69ce969ce469cdf69cda69cd569cd069ccb69cc669cc269cbd69cb86,
        0x9cb469caf69cab69ca669ca269c9d69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7269c6e69c6a69c6769c6369c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3c69c3969c3669c3469c3169c,
        0x2f69c2d69c2a69c2869c2669c2469c2269c2069c1e69c1c69c1a69c1869c1769,
        0xc1569c1369c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x737ff737fd737f7737ef737e4737d6737c6737b37379e737867376b7374e7372,
        0xe7370c736e7736c0736967366a7363c7360c735d9735a47356d73534734f9734,
        0xbb7347c7343b733f8733b37336c73324732da7328e73241731f2731a27315073,
        0x0fd730a97305372ffc72fa372f4a72eef72e9472e3772dd972d7b72d1b72cba7,
        0x2c5972bf772b9472b3172acc72a6772a027299c72935728ce72866727fe72795,
        0x7272c726c372659725ef725857251a724af72444723d97236d72302722967222,
        0xa721be72152720e67207a7200e71fa171f3571ec971e5d71df171d8571d1971c,
        0xad71c4171bd571b6a71afe71a9371a28719bd71952718e77187d71813717a971,
        0x73f716d57166c716027159a71531714c871460713f87139071329712c27125b7,
        0x11f47118e71128710c27105d70ff770f9370f2e70eca70e6670e0270d9f70d3b,
        0x70cd970c7670c1470bb270b5170af070a8f70a2e709ce7096e7090e708af7085,
        0x0707f17079370735706d77067a7061d705c07056470508704ac70451703f6703,
        0x9b70340702e67028c70233701da7018170128700d070078700216ffc96ff726f,
        0xf1c6fec56fe6f6fe1a6fdc46fd6f6fd1a6fcc66fc716fc1e6fbca6fb776fb246,
        0xfad16fa7f6fa2c6f9db6f9896f9386f8e76f8966f8466f7f66f7a66f7576f708,
        0x6f6b96f66a6f61c6f5ce6f5806f5326f4e56f4986f44b6f3ff6f3b36f3676f31,
        0xb6f2d06f2856f23a6f1f06f1a56f15b6f1126f0c86f07f6f0366efed6efa56ef,
        0x5d6ef156eecd6ee856ee3e6edf76edb06ed6a6ed246ecde6ec986ec536ec0d6e,
        0xbc86eb836eb3f6eafb6eab76ea736ea2f6e9ec6e9a86e9666e9236e8e06e89e6,
        0xe85c6e81a6e7d96e7976e7566e7156e6d56e6946e6546e6146e5d46e5946e555,
        0x6e5156e4d66e4986e4596e41b6e3dc6e39f6e3616e3236e2e66e2a96e26c6e22,
        0xf6e1f26e1b66e17a6e13e6e1026e0c66e08b6e0506e0156dfda6df9f6df656df,
        0x2a6def06deb66de7c6de436de0a6ddd06dd976dd5f6dd266dced6dcb56dc7d6d,
        0xc456dc0d6dbd66db9e6db676db306daf96dac26da8c6da556da1f6d9e96d9b36,
        0xd97d6d9486d9126d8dd6d8a86d8736d83e6d80a6d7d56d7a16d76d6d7396d705,
        0x6d6d16d69e6d66b6d6376d6046d5d26d59f6d56c6d53a6d5076d4d56d4a36d47,
        0x26d4406d40e6d3dd6d3ac6d37b6d34a6d3196d2e86d2b86d2876d2576d2276d1,
        0xf76d1c76d1976d1686d1396d1096d0da6d0ab6d07c6d04e6d01f6cff16cfc26c,
        0xf946cf666cf386cf0a6cedd6ceaf6ce826ce546ce276cdfa6cdcd6cda16cd746,
        0xcd476cd1b6ccef6ccc36cc976cc6b6cc3f6cc136cbe86cbbd6cb916cb666cb3b,
        0x6cb106cae56cabb6ca906ca666ca3c6ca116c9e76c9bd6c9936c96a6c9406c91,
        0x76c8ed6c8c46c89b6c8726c8496c8206c7f76c7cf6c7a66c77e6c7566c72e6c7,
        0x066c6de6c6b66c68e6c6676c63f6c6186c5f06c5c96c5a26c57b6c5546c52e6c,
        0x5076c4e16c4ba6c4946c46e6c4476c4216c3fc6c3d66c3b06c38a6c3656c3406,
        0xc31a6c2f56c2d06c2ab6c2866c2616c23d6c2186c1f36c1cf6c1ab6c1876c162,
        0x6c13e6c11a6c0f76c0d36c0af6c08c6c0686c0456c0226bfff6bfdb6bfb86bf9,
        0x66bf736bf506bf2e6bf0b6bee96bec66bea46be826be606be3e6be1c6bdfa6bd,
        0xd86bdb76bd956bd746bd536bd316bd106bcef6bcce6bcad6bc8c6bc6c6bc4b6b,
        0xc2a6bc0a6bbea6bbc96bba96bb896bb696bb496bb296bb096baea6baca6baaa6,
        0xba8b6ba6c6ba4c6ba2d6ba0e6b9ef6b9d06b9b16b9926b9736b9556b9366b918,
        0x6b8f96b8db6b8bd6b89f6b8816b8636b8456b8276b8096b7eb6b7ce6b7b06b79,
        0x36b7756b7586b73b6b71e6b7016b6e46b6c76b6aa6b68d6b6716b6546b6376b6,
        0x1b6b5ff6b5e26b5c66b5aa6b58e6b5726b5566b53a6b51e6b5036b4e76b4cb6b,
        0x4b06b4946b4796b45e6b4436b4286b40c6b3f16b3d76b3bc6b3a16b3866b36c6,
        0xb3516b3376b31c6b3026b2e86b2cd6b2b36b2996b27f6b2656b24b6b2326b218,
        0x6b1fe6b1e56b1cb6b1b26b1986b17f6b1666b14d6b1346b11b6b1026b0e96b0d,
        0x06b0b76b09f6b0866b06d6b0556b03c6b0246b00c6aff46afdb6afc36afab6af,
        0x936af7b6af646af4c6af346af1d6af056aeee6aed66aebf6aea76ae906ae796a,
        0xe626ae4b6ae346ae1d6ae066adef6add96adc26adab6ad956ad7e6ad686ad526,
        0xad3b6ad256ad0f6acf96ace36accd6acb76aca16ac8b6ac756ac606ac4a6ac35,
        0x6ac1f6ac0a6abf46abdf6abca6abb56aba06ab8b6ab766ab616ab4c6ab376ab2,
        0x26ab0e6aaf96aae46aad06aabb6aaa76aa936aa7e6aa6a6aa566aa426aa2e6aa,
        0x1a6aa066a9f26a9de6a9cb6a9b76a9a36a9906a97c6a9696a9566a9426a92f6a,
        0x91c6a9096a8f66a8e36a8d06a8bd6a8aa6a8976a8846a8726a85f6a84c6a83a6,
        0xa8276a8156a8036a7f06a7de6a7cc6a7ba6a7a86a7966a7846a7726a7606a74e,
        0x6a73d6a72b6a71a6a7086a6f66a6e56a6d46a6c26a6b16a6a06a68f6a67e6a66,
        0xd6a65c6a64b6a63a6a6296a6186a6086a5f76a5e66a5d66a5c56a5b56a5a56a5,
        0x946a5846a5746a5646a5546a5436a5336a5246a5146a5046a4f46a4e46a4d56a,
        0x4c56a4b66a4a66a4976a4876a4786a4696a4596a44a6a43b6a42c6a41d6a40e6,
        0xa3ff6a3f06a3e26a3d36a3c46a3b66a3a76a3996a38a6a37c6a36d6a35f6a351,
        0x6a3436a3346a3266a3186a30a6a2fc6a2ef6a2e16a2d36a2c56a2b86a2aa6a29,
        0xd6a28f6a2826a2746a2676a25a6a24c6a23f6a2326a2256a2186a20b6a1fe6a1,
        0xf16a1e46a1d86a1cb6a1be6a1b26a1a56a1996a18c6a1806a1746a1676a15b6a,
        0x14f6a1436a1376a12b6a11f6a1136a1076a0fb6a0f06a0e46a0d86a0cd6a0c16,
        0xa0b66a0aa6a09f6a0946a0886a07d6a0726a0676a05c6a0516a0466a03b6a030,
        0x6a0256a01b6a0106a00569ffb69ff069fe669fdb69fd169fc769fbc69fb269fa,
        0x869f9e69f9469f8a69f8069f7669f6c69f6269f5969f4f69f4569f3c69f3269f,
        0x2969f1f69f1669f0d69f0469efa69ef169ee869edf69ed669ecd69ec469ebb69,
        0xeb369eaa69ea169e9969e9069e8869e7f69e7769e6e69e6669e5e69e5669e4e6,
        0x9e4569e3d69e3569e2e69e2669e1e69e1669e0e69e0769dff69df869df069de9,
        0x69de169dda69dd369dcc69dc469dbd69db669daf69da869da169d9a69d9469d8,
        0xd69d8669d8069d7969d7369d6c69d6669d5f69d5969d5369d4d69d4769d4069d,
        0x3a69d3469d2f69d2969d2369d1d69d1769d1269d0c69d0769d0169cfc69cf669,
        0xcf169cec69ce769ce269cdd69cd869cd369cce69cc969cc469cbf69cbb69cb66,
        0x9cb169cad69ca869ca469ca069c9b69c9769c9369c8f69c8b69c8769c8369c7f,
        0x69c7b69c7769c7369c7069c6c69c6969c6569c6269c5e69c5b69c5869c5569c5,
        0x169c4e69c4b69c4869c4569c4369c4069c3d69c3a69c3869c3569c3369c3069c,
        0x2e69c2c69c2969c2769c2569c2369c2169c1f69c1d69c1b69c1969c1869c1669,
        0xc1469c1369c1169c1069c0e69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 174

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
        checkHeight grid (reachTick 135 174) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 174 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 174 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 174 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 174 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P174
