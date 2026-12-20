import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afd47af527ae7e7ad5d7abf97aa617a8907a69c7a4887a25c7a01d79dd,
        0x679b8879936796e4794977924f7900f78dd678ba47897e787627855078346781,
        0x4877f5577d6b77b8b779b4777e8776257746b772b97711276f7176dd976c4976,
        0xac076940767c576652764e67638076221760c775f7375e2675cde75b9b75a5d7,
        0x5925757f1756c3755987547375352752357511c7500774ef674dea74ce074bda,
        0x74ad8749da748de747e6746f1745ff74510744257433c74256741727409173fb,
        0x373ed873dff73d2873c5473b8273ab2739e57391a738517378a736c573603735,
        0x4273483733c67330b732527319a730e57303172f7e72ece72e1f72d7172cc672,
        0xc1b72b7372acb72a2672981728de7283d7279d726fe72661725c57252a724907,
        0x23f872361722cb72236721a2721107207f71fee71f5f71ed171e4471db871d2d,
        0x71ca471c1b71b9371b0c71a8671a017197d718fa71878717f771776716f77167,
        0x8715fa7157d71501714867140b7139271319712a071229711b27113d710c7710,
        0x5370fdf70f6c70efa70e8970e1870da870d3870cc970c5b70bed70b8170b1470,
        0xaa970a3e709d37096a709007089870830707c870761706fb7069670630705cc7,
        0x056870504704a17043f703dd7037c7031b702ba7025a701fb7019c7013e700e0,
        0x70082700256ffc96ff6d6ff116feb66fe5c6fe026fda86fd4f6fcf66fc9d6fc4,
        0x56fbee6fb966fb406fae96fa936fa3e6f9e96f9946f9406f8ec6f8986f8456f7,
        0xf26f7a06f74e6f6fc6f6ab6f65a6f60a6f5ba6f56a6f51a6f4cb6f47c6f42e6f,
        0x3e06f3926f3456f2f86f2ab6f25f6f2136f1c76f17b6f1306f0e66f09b6f0516,
        0xf0076efbe6ef746ef2b6eee36ee9b6ee536ee0b6edc36ed7c6ed356ecef6eca8,
        0x6ec626ec1d6ebd76eb926eb4d6eb096eac46ea806ea3c6e9f96e9b56e9726e93,
        0x06e8ed6e8ab6e8696e8276e7e66e7a46e7636e7236e6e26e6a26e6626e6226e5,
        0xe26e5a36e5646e5256e4e76e4a86e46a6e42c6e3ee6e3b16e3746e3376e2fa6e,
        0x2bd6e2816e2456e2096e1cd6e1926e1566e11b6e0e06e0a66e06b6e0316dff76,
        0xdfbd6df836df4a6df116ded86de9f6de666de2e6ddf56ddbd6dd856dd4e6dd16,
        0x6dcdf6dca86dc716dc3a6dc036dbcd6db976db616db2b6daf56dac06da8a6da5,
        0x56da206d9ec6d9b76d9826d94e6d91a6d8e66d8b26d87f6d84b6d8186d7e56d7,
        0xb26d77f6d74d6d71a6d6e86d6b66d6846d6526d6216d5ef6d5be6d58d6d55c6d,
        0x52b6d4fa6d4c96d4996d4696d4396d4096d3d96d3a96d37a6d34a6d31b6d2ec6,
        0xd2bd6d28f6d2606d2316d2036d1d56d1a76d1796d14b6d11e6d0f06d0c36d095,
        0x6d0686d03b6d00f6cfe26cfb56cf896cf5d6cf316cf056ced96cead6ce816ce5,
        0x66ce2a6cdff6cdd46cda96cd7e6cd546cd296ccfe6ccd46ccaa6cc806cc566cc,
        0x2c6cc026cbd96cbaf6cb866cb5d6cb336cb0a6cae26cab96ca906ca686ca3f6c,
        0xa176c9ef6c9c76c99f6c9776c94f6c9286c9006c8d96c8b16c88a6c8636c83c6,
        0xc8166c7ef6c7c86c7a26c77b6c7556c72f6c7096c6e36c6bd6c6976c6726c64c,
        0x6c6276c6026c5dc6c5b76c5926c56d6c5496c5246c4ff6c4db6c4b66c4926c46,
        0xe6c44a6c4266c4026c3de6c3bb6c3976c3746c3506c32d6c30a6c2e76c2c46c2,
        0xa16c27e6c25b6c2396c2166c1f46c1d26c1af6c18d6c16b6c1496c1286c1066c,
        0x0e46c0c36c0a16c0806c05e6c03d6c01c6bffb6bfda6bfb96bf996bf786bf576,
        0xbf376bf176bef66bed66beb66be966be766be566be366be176bdf76bdd86bdb8,
        0x6bd996bd7a6bd5b6bd3b6bd1c6bcfe6bcdf6bcc06bca16bc836bc646bc466bc2,
        0x86bc096bbeb6bbcd6bbaf6bb916bb736bb566bb386bb1a6bafd6bae06bac26ba,
        0xa56ba886ba6b6ba4e6ba316ba146b9f76b9da6b9be6b9a16b9856b9686b94c6b,
        0x9306b9146b8f86b8dc6b8c06b8a46b8886b86c6b8516b8356b81a6b7fe6b7e36,
        0xb7c86b7ac6b7916b7766b75b6b7416b7266b70b6b6f06b6d66b6bb6b6a16b686,
        0x6b66c6b6526b6386b61e6b6046b5ea6b5d06b5b66b59c6b5836b5696b5506b53,
        0x66b51d6b5046b4eb6b4d16b4b86b49f6b4866b46d6b4556b43c6b4236b40b6b3,
        0xf26b3da6b3c16b3a96b3916b3796b3616b3486b3306b3196b3016b2e96b2d16b,
        0x2ba6b2a26b28b6b2736b25c6b2446b22d6b2166b1ff6b1e86b1d16b1ba6b1a36,
        0xb18c6b1766b15f6b1486b1326b11b6b1056b0ef6b0d96b0c26b0ac6b0966b080,
        0x6b06a6b0546b03f6b0296b0136affd6afe86afd26afbd6afa86af926af7d6af6,
        0x86af536af3e6af296af146aeff6aeea6aed56aec16aeac6ae986ae836ae6f6ae,
        0x5a6ae466ae326ae1e6ae096adf56ade16adcd6adba6ada66ad926ad7e6ad6b6a,
        0xd576ad436ad306ad1d6ad096acf66ace36acd06acbd6aca96ac966ac846ac716,
        0xac5e6ac4b6ac386ac266ac136ac016abee6abdc6abca6abb76aba56ab936ab81,
        0x6ab6f6ab5d6ab4b6ab396ab276ab156ab046aaf26aae16aacf6aabe6aaac6aa9,
        0xb6aa8a6aa786aa676aa566aa456aa346aa236aa126aa016a9f06a9e06a9cf6a9,
        0xbe6a9ae6a99d6a98d6a97d6a96c6a95c6a94c6a93c6a92c6a91c6a90c6a8fc6a,
        0x8ec6a8dc6a8cc6a8bc6a8ad6a89d6a88e6a87e6a86f6a85f6a8506a8416a8326,
        0xa8226a8136a8046a7f56a7e66a7d86a7c96a7ba6a7ab6a79d6a78e6a77f6a771,
        0x6a7636a7546a7466a7386a7296a71b6a70d6a6ff6a6f16a6e36a6d56a6c76a6b,
        0xa6a6ac6a69e6a6916a6836a6766a6686a65b6a64d6a6406a6336a6266a6196a6,
        0x0c6a5ff6a5f26a5e56a5d86a5cb6a5be6a5b26a5a56a5986a58c6a57f6a5736a,
        0x5676a55a6a54e6a5426a5366a52a6a51e6a5126a5066a4fa6a4ee6a4e26a4d76,
        0xa4cb6a4bf6a4b46a4a86a49d6a4916a4866a47b6a4706a4646a4596a44e6a443,
        0x6a4386a42d6a4226a4186a40d6a4026a3f86a3ed6a3e26a3d86a3ce6a3c36a3b,
        0x96a3af6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3556a34b6a3416a3,
        0x386a32e6a3256a31b6a3126a3086a2ff6a2f66a2ed6a2e46a2da6a2d16a2c86a,
        0x2c06a2b76a2ae6a2a56a29c6a2946a28b6a2836a27a6a2726a2696a2616a2596,
        0xa2516a2486a2406a2386a2306a2286a2216a2196a2116a2096a2026a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d56a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1886a1816a17a6a1746a16d6a1676a1606a15a6a1546a14e6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10d6a1076a1026a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0936a08e6a08a6a0866a082,
        0x6a07e6a07b6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0356a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7afea7af937aee77adec7aca97ab2a7a9757a7927a58e7a36d7a13779ef479ca,
        0xa79a5a79808795b87936e7912a78eed78cb878a8d7886c786557844778243780,
        0x4b77e5c77c7777a9c778cb777037754577390771e37703f76ea276d0f76b8276,
        0x9fe768807670a7659a76431762cf761727601c75ecb75d8075c3b75afb759c07,
        0x588a757597562c75504753e1752c2751a77509074f7e74e6f74d6474c5c74b58,
        0x74a587495b748617476b74677745877449a743af742c8741e3741017402273f4,
        0x573e6a73d9373cbd73bea73b1a73a4b7397f738b5737ed7372773663735a2734,
        0xe27342473368732ae731f67313f7308a72fd772f2672e7672dc872d1b72c7072,
        0xbc772b1f72a78729d3729307288d727ed7274d726af7261272577724dd724447,
        0x23ac7231572280721ec72159720c77203671fa771f1871e8a71dfe71d7371ce8,
        0x71c5f71bd771b4f71ac971a43719bf7193b718b971837717b671736716b77163,
        0x9715bc7153f714c371448713ce71355712dc71265711ee71177711027108d710,
        0x1970fa670f3370ec170e5070ddf70d7070d0070c9270c2470bb770b4a70ade70,
        0xa7370a087099e70935708cc70864707fc707957072e706c870663705fe7059a7,
        0x0536704d3704707040e703ac7034b702ea7028a7022b701cb7016d7010f700b1,
        0x700546fff76ff9b6ff3f6fee46fe896fe2f6fdd56fd7b6fd226fcc96fc716fc1,
        0x96fbc26fb6b6fb146fabe6fa696fa136f9be6f96a6f9166f8c26f86f6f81c6f7,
        0xc96f7776f7256f6d46f6836f6326f5e26f5926f5426f4f36f4a46f4556f4076f,
        0x3b96f36c6f31e6f2d16f2856f2396f1ed6f1a16f1566f10b6f0c06f0766f02c6,
        0xefe26ef996ef506ef076eebf6ee766ee2f6ede76eda06ed596ed126eccc6ec85,
        0x6ec406ebfa6ebb56eb706eb2b6eae66eaa26ea5e6ea1b6e9d76e9946e9516e90,
        0xe6e8cc6e88a6e8486e8066e7c56e7846e7436e7026e6c26e6826e6426e6026e5,
        0xc36e5846e5456e5066e4c76e4896e44b6e40d6e3d06e3926e3556e3186e2dc6e,
        0x29f6e2636e2276e1eb6e1af6e1746e1396e0fe6e0c36e0886e04e6e0146dfda6,
        0xdfa06df676df2d6def46debb6de826de4a6de116ddd96dda16dd696dd326dcfa,
        0x6dcc36dc8c6dc556dc1f6dbe86dbb26db7c6db466db106dada6daa56da706da3,
        0xb6da066d9d16d99d6d9686d9346d9006d8cc6d8996d8656d8326d7ff6d7cc6d7,
        0x996d7666d7346d7016d6cf6d69d6d66b6d6396d6086d5d66d5a56d5746d5436d,
        0x5126d4e26d4b16d4816d4516d4216d3f16d3c16d3926d3626d3336d3046d2d56,
        0xd2a66d2776d2496d21a6d1ec6d1be6d1906d1626d1346d1076d0d96d0ac6d07f,
        0x6d0526d0256cff86cfcc6cf9f6cf736cf476cf1b6ceef6cec36ce976ce6c6ce4,
        0x06ce156cdea6cdbf6cd946cd696cd3e6cd146cce96ccbf6cc956cc6b6cc416cc,
        0x176cbed6cbc46cb9b6cb716cb486cb1f6caf66cacd6caa46ca7c6ca536ca2b6c,
        0xa036c9db6c9b36c98b6c9636c93b6c9146c8ec6c8c56c89e6c8776c8506c8296,
        0xc8026c7dc6c7b56c78f6c7686c7426c71c6c6f66c6d06c6aa6c6856c65f6c63a,
        0x6c6146c5ef6c5ca6c5a56c5806c55b6c5366c5126c4ed6c4c96c4a46c4806c45,
        0xc6c4386c4146c3f06c3cd6c3a96c3856c3626c33f6c31b6c2f86c2d56c2b26c2,
        0x8f6c26d6c24a6c2286c2056c1e36c1c16c19e6c17c6c15a6c1386c1176c0f56c,
        0x0d36c0b26c0906c06f6c04e6c02d6c00c6bfeb6bfca6bfa96bf886bf686bf476,
        0xbf276bf066bee66bec66bea66be866be666be466be276be076bde76bdc86bda9,
        0x6bd896bd6a6bd4b6bd2c6bd0d6bcee6bccf6bcb16bc926bc746bc556bc376bc1,
        0x86bbfa6bbdc6bbbe6bba06bb826bb656bb476bb296bb0c6baee6bad16bab46ba,
        0x966ba796ba5c6ba3f6ba226ba056b9e96b9cc6b9af6b9936b9766b95a6b93e6b,
        0x9226b9066b8ea6b8ce6b8b26b8966b87a6b85e6b8436b8276b80c6b7f16b7d56,
        0xb7ba6b79f6b7846b7696b74e6b7336b7186b6fe6b6e36b6c96b6ae6b6946b679,
        0x6b65f6b6456b62b6b6116b5f76b5dd6b5c36b5a96b5906b5766b55d6b5436b52,
        0xa6b5106b4f76b4de6b4c56b4ac6b4936b47a6b4616b4486b4306b4176b3fe6b3,
        0xe66b3ce6b3b56b39d6b3856b36d6b3546b33c6b3256b30d6b2f56b2dd6b2c56b,
        0x2ae6b2966b27f6b2676b2506b2396b2226b20a6b1f36b1dc6b1c56b1af6b1986,
        0xb1816b16a6b1546b13d6b1276b1106b0fa6b0e46b0cd6b0b76b0a16b08b6b075,
        0x6b05f6b0496b0346b01e6b0086aff36afdd6afc86afb26af9d6af886af736af5,
        0xd6af486af336af1e6af096aef56aee06aecb6aeb66aea26ae8d6ae796ae646ae,
        0x506ae3c6ae286ae136adff6adeb6add76adc36adb06ad9c6ad886ad746ad616a,
        0xd4d6ad3a6ad266ad136ad006acec6acd96acc66acb36aca06ac8d6ac7a6ac676,
        0xac556ac426ac2f6ac1d6ac0a6abf86abe56abd36abc06abae6ab9c6ab8a6ab78,
        0x6ab666ab546ab426ab306ab1e6ab0d6aafb6aae96aad86aac66aab56aaa36aa9,
        0x26aa816aa706aa5f6aa4d6aa3c6aa2b6aa1b6aa0a6a9f96a9e86a9d76a9c76a9,
        0xb66a9a66a9956a9856a9746a9646a9546a9446a9346a9246a9146a9046a8f46a,
        0x8e46a8d46a8c46a8b56a8a56a8956a8866a8766a8676a8586a8486a8396a82a6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d06a7c16a7b36a7a46a7956a7876a7786a76a,
        0x6a75b6a74d6a73f6a7306a7226a7146a7066a6f86a6ea6a6dc6a6ce6a6c16a6b,
        0x36a6a56a6976a68a6a67c6a66f6a6616a6546a6476a63a6a62c6a61f6a6126a6,
        0x056a5f86a5eb6a5de6a5d16a5c56a5b86a5ab6a59f6a5926a5866a5796a56d6a,
        0x5616a5546a5486a53c6a5306a5246a5186a50c6a5006a4f46a4e86a4dc6a4d16,
        0xa4c56a4b96a4ae6a4a26a4976a48c6a4806a4756a46a6a45f6a4546a4496a43e,
        0x6a4336a4286a41d6a4126a4086a3fd6a3f26a3e86a3dd6a3d36a3c86a3be6a3b,
        0x46a3a96a39f6a3956a38b6a3816a3776a36d6a3636a35a6a3506a3466a33c6a3,
        0x336a3296a3206a3166a30d6a3046a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2aa6a2a16a2986a2906a2876a27e6a2766a26e6a2656a25d6a2556,
        0xa24d6a2446a23c6a2346a22c6a2246a21d6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c36a1bb6a1b46a1ad6a1a66a19f6a1996a19,
        0x26a18b6a1846a17e6a1776a1716a16a6a1646a15d6a1576a1516a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1216a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0416a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0286a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0156a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 204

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
        checkHeight grid (reachTick 136 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 204 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 204 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 204 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 204 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 204 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 204 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P204
