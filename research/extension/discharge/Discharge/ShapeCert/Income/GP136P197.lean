import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793ee793b77935d792e17924379189790b078fbf78eb578d9578c6278b2,
        0x0789cf78872787097859a78423782a97812a77fa877e2577ca277b1f7799c778,
        0x1b7769d77521773a877232770bf76f5076de676c7f76b1d769bd768637670d76,
        0x5bb7646e76324761df7609e75f6275e2975cf475bc375a977596e75849757287,
        0x560a754f1753db752c8751b9750ad74fa474e9f74d9d74c9e74ba274aa9749b3,
        0x748c0747cf746e2745f77450f74429743477426674188740ad73fd373efc73e2,
        0x873d5573c8573bb773aeb73a217395a73894737d07370e7364e7358f734d3734,
        0x1973360732a9731f37313f7308d72fdd72f2e72e8072dd472d2a72c8172bda72,
        0xb3472a8f729ec7294a728a97280a7276c726d0726347259a725017246a723d37,
        0x233e722aa7221772185720f47206471fd571f4871ebb71e3071da571d1c71c93,
        0x71c0b71b8571aff71a7a719f671973718f171870717f071770716f271674715f,
        0x77157b71500714857140c713937131b712a37122c711b771141710cd7105970f,
        0xe670f7470f0270e9170e2170db170d4270cd470c6670bf970b8d70b2170ab670,
        0xa4b709e1709787090f708a770840707d9707727070c706a770642705de7057a7,
        0x0517704b470452703f17038f7032f702cf7026f70210701b170153700f670098,
        0x7003c6ffe06ff846ff286fece6fe736fe196fdc06fd676fd0e6fcb66fc5e6fc0,
        0x66fbaf6fb596fb036faad6fa586fa036f9ae6f95a6f9066f8b36f8606f80d6f7,
        0xbb6f7696f7176f6c66f6766f6256f5d56f5856f5366f4e76f4986f44a6f3fc6f,
        0x3ae6f3616f3146f2c76f27b6f22f6f1e36f1986f14d6f1026f0b86f06e6f0246,
        0xefdb6ef916ef496ef006eeb86ee706ee286ede16ed9a6ed536ed0c6ecc66ec80,
        0x6ec3a6ebf56ebb06eb6b6eb266eae26ea9e6ea5a6ea176e9d36e9906e94e6e90,
        0xb6e8c96e8876e8456e8046e7c26e7826e7416e7006e6c06e6806e6406e6016e5,
        0xc16e5826e5436e5056e4c66e4886e44a6e40d6e3cf6e3926e3556e3186e2dc6e,
        0x29f6e2636e2276e1eb6e1b06e1756e1396e0ff6e0c46e0896e04f6e0156dfdb6,
        0xdfa16df686df2f6def66debd6de846de4c6de136dddb6dda36dd6c6dd346dcfd,
        0x6dcc66dc8f6dc586dc216dbeb6dbb56db7f6db496db136dade6daa86da736da3,
        0xe6da096d9d56d9a06d96c6d9386d9046d8d06d89c6d8696d8366d8036d7d06d7,
        0x9d6d76a6d7386d7056d6d36d6a16d66f6d63e6d60c6d5db6d5aa6d5796d5486d,
        0x5176d4e66d4b66d4866d4566d4266d3f66d3c66d3976d3676d3386d3096d2da6,
        0xd2ab6d27d6d24e6d2206d1f16d1c36d1956d1686d13a6d10c6d0df6d0b26d085,
        0x6d0586d02b6cffe6cfd16cfa56cf796cf4d6cf206cef56cec96ce9d6ce726ce4,
        0x66ce1b6cdf06cdc56cd9a6cd6f6cd456cd1a6ccf06ccc56cc9b6cc716cc476cc,
        0x1e6cbf46cbca6cba16cb786cb4f6cb266cafd6cad46caab6ca836ca5a6ca326c,
        0xa0a6c9e16c9ba6c9926c96a6c9426c91b6c8f36c8cc6c8a56c87e6c8576c8306,
        0xc8096c7e36c7bc6c7966c76f6c7496c7236c6fd6c6d76c6b16c68c6c6666c641,
        0x6c61b6c5f66c5d16c5ac6c5876c5626c53d6c5196c4f46c4d06c4ac6c4876c46,
        0x36c43f6c41b6c3f86c3d46c3b06c38d6c3696c3466c3236c3006c2dd6c2ba6c2,
        0x976c2746c2526c22f6c20d6c1ea6c1c86c1a66c1846c1626c1406c11e6c0fc6c,
        0x0db6c0b96c0986c0776c0556c0346c0136bff26bfd16bfb16bf906bf6f6bf4f6,
        0xbf2e6bf0e6beee6bece6beae6be8e6be6e6be4e6be2e6be0f6bdef6bdd06bdb0,
        0x6bd916bd726bd536bd346bd156bcf66bcd76bcb86bc9a6bc7b6bc5d6bc3e6bc2,
        0x06bc026bbe46bbc66bba86bb8a6bb6c6bb4f6bb316bb136baf66bad96babb6ba,
        0x9e6ba816ba646ba476ba2a6ba0d6b9f06b9d46b9b76b99b6b97e6b9626b9466b,
        0x9296b90d6b8f16b8d56b8b96b89d6b8826b8666b84a6b82f6b8146b7f86b7dd6,
        0xb7c26b7a76b78b6b7706b7566b73b6b7206b7056b6eb6b6d06b6b66b69b6b681,
        0x6b6676b64c6b6326b6186b5fe6b5e46b5cb6b5b16b5976b57e6b5646b54b6b53,
        0x16b5186b4ff6b4e56b4cc6b4b36b49a6b4816b4696b4506b4376b41e6b4066b3,
        0xed6b3d56b3bd6b3a46b38c6b3746b35c6b3446b32c6b3146b2fc6b2e46b2cd6b,
        0x2b56b29e6b2866b26f6b2576b2406b2296b2126b1fb6b1e46b1cd6b1b66b19f6,
        0xb1886b1726b15b6b1446b12e6b1186b1016b0eb6b0d56b0be6b0a86b0926b07c,
        0x6b0666b0516b03b6b0256b00f6affa6afe46afcf6afb96afa46af8f6af7a6af6,
        0x46af4f6af3a6af256af106aefc6aee76aed26aebd6aea96ae946ae806ae6b6ae,
        0x576ae436ae2f6ae1a6ae066adf26adde6adca6adb66ada36ad8f6ad7b6ad686a,
        0xd546ad416ad2d6ad1a6ad066acf36ace06accd6acba6aca76ac946ac816ac6e6,
        0xac5b6ac486ac366ac236ac116abfe6abec6abd96abc76abb56aba36ab906ab7e,
        0x6ab6c6ab5a6ab486ab376ab256ab136ab016aaf06aade6aacd6aabb6aaaa6aa9,
        0x96aa876aa766aa656aa546aa436aa326aa216aa106a9ff6a9ee6a9de6a9cd6a9,
        0xbc6a9ac6a99b6a98b6a97b6a96a6a95a6a94a6a93a6a92a6a91a6a90a6a8fa6a,
        0x8ea6a8da6a8ca6a8bb6a8ab6a89b6a88c6a87c6a86d6a85e6a84e6a83f6a8306,
        0xa8216a8126a8036a7f46a7e56a7d66a7c76a7b86a7aa6a79b6a78c6a77e6a76f,
        0x6a7616a7536a7446a7366a7286a71a6a70c6a6fe6a6f06a6e26a6d46a6c66a6b,
        0x86a6ab6a69d6a68f6a6826a6746a6676a6596a64c6a63f6a6326a6256a6176a6,
        0x0a6a5fd6a5f06a5e46a5d76a5ca6a5bd6a5b06a5a46a5976a58b6a57e6a5726a,
        0x5666a5596a54d6a5416a5356a5296a51d6a5116a5056a4f96a4ed6a4e16a4d66,
        0xa4ca6a4be6a4b36a4a76a49c6a4906a4856a47a6a46f6a4636a4586a44d6a442,
        0x6a4376a42c6a4226a4176a40c6a4016a3f76a3ec6a3e26a3d76a3cd6a3c26a3b,
        0x86a3ae6a3a46a39a6a38f6a3856a37b6a3716a3686a35e6a3546a34a6a3416a3,
        0x376a32d6a3246a31b6a3116a3086a2ff6a2f56a2ec6a2e36a2da6a2d16a2c86a,
        0x2bf6a2b66a2ad6a2a56a29c6a2936a28b6a2826a27a6a2716a2696a2616a2586,
        0xa2506a2486a2406a2386a2306a2286a2206a2186a2116a2096a2016a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d46a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1876a1816a17a6a1736a16d6a1676a1606a15a6a1546a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11d6a1186a1126a10c6a1076a1016a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dc6a0d76a0d26a0cd6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ac6a0a86a0a46a09f6a09b6a0976a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f7793d27938a7931f79291791e67911c7903678f3978e2478cfa78bbf78a7,
        0x67891f787bb78650784dd78364781e77806677ee477d6177bde77a5b778da777,
        0x5a775dd77462772eb771767700676e9976d3076bcc76a6b7690e767b67666276,
        0x513763c7762807613d75ffe75ec475d8d75c5a75b2c75a01758da757b7756987,
        0x557c75465753507523f751327502774f2074e1d74d1c74c1f74b2474a2d74938,
        0x74847747587466c745827449b743b7742d6741f67411a7403f73f6773e9173db,
        0xe73ced73c1e73b5173a86739bd738f6738317376e736ad735ee7353173475733,
        0xbc733047324d73199730e67303472f8572ed772e2a72d7f72cd572c2d72b8672,
        0xae172a3d7299b728f97285a727bb7271e72682725e77254e724b57241e723887,
        0x22f472260721cd7213c720ac7201d71f8e71f0171e7571dea71d6071cd771c4f,
        0x71bc871b4271abc71a38719b571932718b171830717b071731716b371636715b,
        0x97153d714c271448713cf71356712df71268711f17117c71107710937101f70f,
        0xad70f3b70ec970e5970de970d7a70d0b70c9d70c3070bc370b5770aeb70a8070,
        0xa16709ad70944708db708737080c707a57073f706d97067470610705ac705487,
        0x04e57048370421703c07035f702ff7029f70240701e17018270124700c77006a,
        0x7000e6ffb26ff566fefb6fea06fe466fdec6fd936fd3a6fce26fc8a6fc326fbd,
        0xb6fb846fb2e6fad86fa826fa2d6f9d86f9846f9306f8dc6f8896f8366f7e46f7,
        0x926f7406f6ef6f69e6f64d6f5fd6f5ad6f55e6f50e6f4c06f4716f4236f3d56f,
        0x3886f33a6f2ee6f2a16f2556f2096f1be6f1736f1286f0dd6f0936f0496efff6,
        0xefb66ef6d6ef246eedc6ee946ee4c6ee046edbd6ed766ed306ece96eca36ec5d,
        0x6ec186ebd26eb8d6eb496eb046eac06ea7c6ea386e9f56e9b26e96f6e92c6e8e,
        0xa6e8a86e8666e8246e7e36e7a26e7616e7206e6e06e6a06e6606e6206e5e16e5,
        0xa26e5636e5246e4e66e4a76e4696e42b6e3ee6e3b16e3736e3366e2fa6e2bd6e,
        0x2816e2456e2096e1ce6e1926e1576e11c6e0e16e0a76e06c6e0326dff86dfbe6,
        0xdf856df4b6df126ded96dea06de686de2f6ddf76ddbf6dd876dd506dd186dce1,
        0x6dcaa6dc736dc3d6dc066dbd06db9a6db646db2e6daf86dac36da8e6da596da2,
        0x46d9ef6d9ba6d9866d9526d91e6d8ea6d8b66d8836d84f6d81c6d7e96d7b66d7,
        0x836d7516d71f6d6ec6d6ba6d6886d6576d6256d5f46d5c26d5916d5606d52f6d,
        0x4ff6d4ce6d49e6d46e6d43e6d40e6d3de6d3ae6d37f6d3506d3206d2f16d2c36,
        0xd2946d2656d2376d2086d1da6d1ac6d17e6d1516d1236d0f66d0c86d09b6d06e,
        0x6d0416d0146cfe86cfbb6cf8f6cf636cf366cf0b6cedf6ceb36ce876ce5c6ce3,
        0x16ce056cdda6cdaf6cd856cd5a6cd2f6cd056ccda6ccb06cc866cc5c6cc326cc,
        0x096cbdf6cbb66cb8c6cb636cb3a6cb116cae86cabf6ca976ca6e6ca466ca1e6c,
        0x9f66c9cd6c9a66c97e6c9566c92e6c9076c8e06c8b86c8916c86a6c8436c81d6,
        0xc7f66c7cf6c7a96c7826c75c6c7366c7106c6ea6c6c46c69f6c6796c6536c62e,
        0x6c6096c5e46c5be6c5996c5756c5506c52b6c5076c4e26c4be6c49a6c4756c45,
        0x16c42d6c4096c3e66c3c26c39e6c37b6c3586c3346c3116c2ee6c2cb6c2a86c2,
        0x866c2636c2406c21e6c1fb6c1d96c1b76c1956c1736c1516c12f6c10d6c0ec6c,
        0x0ca6c0a96c0876c0666c0456c0246c0036bfe26bfc16bfa06bf806bf5f6bf3f6,
        0xbf1e6befe6bede6bebe6be9e6be7e6be5e6be3e6be1e6bdff6bddf6bdc06bda1,
        0x6bd816bd626bd436bd246bd056bce66bcc86bca96bc8a6bc6c6bc4e6bc2f6bc1,
        0x16bbf36bbd56bbb76bb996bb7b6bb5d6bb406bb226bb056bae76baca6baad6ba,
        0x8f6ba726ba556ba386ba1b6b9ff6b9e26b9c56b9a96b98c6b9706b9546b9376b,
        0x91b6b8ff6b8e36b8c76b8ab6b8906b8746b8586b83d6b8216b8066b7eb6b7cf6,
        0xb7b46b7996b77e6b7636b7486b72d6b7136b6f86b6dd6b6c36b6a86b68e6b674,
        0x6b65a6b63f6b6256b60b6b5f16b5d86b5be6b5a46b58a6b5716b5576b53e6b52,
        0x56b50b6b4f26b4d96b4c06b4a76b48e6b4756b45c6b4436b42b6b4126b3fa6b3,
        0xe16b3c96b3b06b3986b3806b3686b3506b3386b3206b3086b2f06b2d96b2c16b,
        0x2a96b2926b27a6b2636b24c6b2356b21d6b2066b1ef6b1d86b1c16b1aa6b1946,
        0xb17d6b1666b1506b1396b1236b10c6b0f66b0e06b0ca6b0b36b09d6b0876b071,
        0x6b05c6b0466b0306b01a6b0056afef6afda6afc46afaf6af996af846af6f6af5,
        0xa6af456af306af1b6af066aef16aedc6aec86aeb36ae9f6ae8a6ae766ae616ae,
        0x4d6ae396ae246ae106adfc6ade86add46adc06adad6ad996ad856ad716ad5e6a,
        0xd4a6ad376ad236ad106acfd6acea6acd66acc36acb06ac9d6ac8a6ac776ac656,
        0xac526ac3f6ac2c6ac1a6ac076abf56abe36abd06abbe6abac6ab996ab876ab75,
        0x6ab636ab516ab3f6ab2e6ab1c6ab0a6aaf96aae76aad56aac46aab36aaa16aa9,
        0x06aa7f6aa6d6aa5c6aa4b6aa3a6aa296aa186aa086a9f76a9e66a9d56a9c56a9,
        0xb46a9a46a9936a9836a9726a9626a9526a9426a9326a9226a9126a9026a8f26a,
        0x8e26a8d26a8c26a8b36a8a36a8946a8846a8756a8656a8566a8476a8376a8286,
        0xa8196a80a6a7fb6a7ec6a7dd6a7cf6a7c06a7b16a7a26a7946a7856a7776a768,
        0x6a75a6a74c6a73d6a72f6a7216a7136a7056a6f76a6e96a6db6a6cd6a6bf6a6b,
        0x16a6a46a6966a6896a67b6a66e6a6606a6536a6466a6386a62b6a61e6a6116a6,
        0x046a5f76a5ea6a5dd6a5d06a5c46a5b76a5aa6a59e6a5916a5856a5786a56c6a,
        0x55f6a5536a5476a53b6a52f6a5236a5176a50b6a4ff6a4f36a4e76a4db6a4d06,
        0xa4c46a4b96a4ad6a4a26a4966a48b6a47f6a4746a4696a45e6a4536a4486a43d,
        0x6a4326a4276a41c6a4116a4076a3fc6a3f16a3e76a3dc6a3d26a3c86a3bd6a3b,
        0x36a3a96a39f6a3946a38a6a3806a3766a36d6a3636a3596a34f6a3456a33c6a3,
        0x326a3296a31f6a3166a30c6a3036a2fa6a2f16a2e86a2de6a2d56a2cc6a2c36a,
        0x2bb6a2b26a2a96a2a06a2986a28f6a2866a27e6a2766a26d6a2656a25d6a2546,
        0xa24c6a2446a23c6a2346a22c6a2246a21c6a2146a20d6a2056a1fd6a1f66a1ee,
        0x6a1e76a1df6a1d86a1d16a1c96a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x16a18b6a1846a17d6a1776a1706a16a6a1636a15d6a1576a1506a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 197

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
        checkHeight grid (reachTick 136 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 197 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 197 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 197 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 197 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 197 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 197 :=
    (Slice.join 139711
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 197 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P197
