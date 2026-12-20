import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfb76bea76bcf76ba976b7876b3d76af876aa976a51769ef769847691,
        0x1768967681276787766f57665c765be765197646f763c07630c7625476197760,
        0xd77601475f4d75e8475db975ceb75c1b75b4a75a77759a4758cf757f97572375,
        0x64c755757549d753c6752ef75218751417506b74f9574ec074deb74d1774c447,
        0x4b7274aa0749d074901748327476574699745ce745047443b74374742ad741e8,
        0x741257406273fa173ee173e2273d6473ca873bed73b3473a7b739c47390f7385,
        0xa737a7736f57364473594734e6734397338d732e27323973191730ea7304472f,
        0x9f72efc72e5972db872d1872c7972bdb72b3e72aa272a087296e728d57283e72,
        0x7a8727127267e725ea72558724c672436723a7723187228a721fe72172720e77,
        0x205d71fd471f4c71ec571e3e71db971d3471cb071c2d71bab71b2a71aa971a29,
        0x719aa7192c718af71832717b67173b716c071647715ce71555714de71467713f,
        0x17137b71307712937121f711ac7113a710c97105870fe870f7870f0970e9b70e,
        0x2d70dc070d5470ce870c7c70c1270ba870b3e70ad570a6c70a057099d7093670,
        0x8d07086a70805707a07073c706d97067570613705b17054f704ee7048d7042d7,
        0x03cd7036e7030f702b170253701f6701997013d700e1700857002a6ffcf6ff75,
        0x6ff1b6fec26fe696fe106fdb86fd606fd096fcb26fc5b6fc056fbaf6fb5a6fb0,
        0x56fab16fa5c6fa086f9b56f9626f90f6f8bd6f86b6f8196f7c86f7776f7276f6,
        0xd66f6876f6376f5e86f5996f54b6f4fc6f4af6f4616f4146f3c76f37a6f32e6f,
        0x2e26f2976f24c6f2016f1b66f16c6f1226f0d86f08e6f0456effc6efb46ef6c6,
        0xef246eedc6ee946ee4d6ee076edc06ed7a6ed346ecee6eca96ec636ec1e6ebda,
        0x6eb956eb516eb0d6eaca6ea866ea436ea006e9be6e97c6e9396e8f86e8b66e87,
        0x56e8346e7f36e7b26e7726e7326e6f26e6b26e6726e6336e5f46e5b66e5776e5,
        0x396e4fb6e4bd6e47f6e4426e4056e3c86e38b6e34e6e3126e2d66e29a6e25e6e,
        0x2236e1e76e1ac6e1716e1376e0fc6e0c26e0886e04e6e0146dfdb6dfa26df696,
        0xdf306def76debf6de866de4e6de166dddf6dda76dd706dd386dd016dccb6dc94,
        0x6dc5e6dc276dbf16dbbb6db866db506db1b6dae56dab06da7b6da476da126d9d,
        0xe6d9aa6d9766d9426d90e6d8db6d8a76d8746d8416d80e6d7db6d7a96d7776d7,
        0x446d7126d6e06d6af6d67d6d64c6d61a6d5e96d5b86d5876d5576d5266d4f66d,
        0x4c66d4966d4666d4366d4066d3d76d3a76d3786d3496d31a6d2eb6d2bd6d28e6,
        0xd2606d2326d2046d1d66d1a86d17a6d14d6d1206d0f26d0c56d0986d06b6d03f,
        0x6d0126cfe66cfb96cf8d6cf616cf356cf0a6cede6ceb26ce876ce5c6ce316ce0,
        0x66cddb6cdb06cd856cd5b6cd306cd066ccdc6ccb26cc886cc5e6cc356cc0b6cb,
        0xe26cbb96cb8f6cb666cb3d6cb156caec6cac36ca9b6ca726ca4a6ca226c9fa6c,
        0x9d26c9aa6c9836c95b6c9346c90c6c8e56c8be6c8976c8706c8496c8236c7fc6,
        0xc7d66c7af6c7896c7636c73d6c7176c6f16c6cc6c6a66c6816c65b6c6366c611,
        0x6c5ec6c5c76c5a26c57d6c5586c5346c50f6c4eb6c4c76c4a36c47f6c45b6c43,
        0x76c4136c3ef6c3cc6c3a86c3856c3626c33f6c31b6c2f96c2d66c2b36c2906c2,
        0x6e6c24b6c2296c2066c1e46c1c26c1a06c17e6c15c6c13b6c1196c0f76c0d66c,
        0x0b46c0936c0726c0516c0306c00f6bfee6bfcd6bfad6bf8c6bf6c6bf4b6bf2b6,
        0xbf0b6beeb6becb6beab6be8b6be6b6be4b6be2c6be0c6bded6bdcd6bdae6bd8f,
        0x6bd706bd516bd326bd136bcf46bcd66bcb76bc986bc7a6bc5c6bc3d6bc1f6bc0,
        0x16bbe36bbc56bba76bb8a6bb6c6bb4e6bb316bb136baf66bad96babb6ba9e6ba,
        0x816ba646ba476ba2b6ba0e6b9f16b9d56b9b86b99c6b97f6b9636b9476b92b6b,
        0x90f6b8f36b8d76b8bb6b89f6b8846b8686b84c6b8316b8166b7fa6b7df6b7c46,
        0xb7a96b78e6b7736b7586b73d6b7236b7086b6ed6b6d36b6b96b69e6b6846b66a,
        0x6b6506b6366b61c6b6026b5e86b5ce6b5b46b59b6b5816b5686b54e6b5356b51,
        0xc6b5036b4e96b4d06b4b76b49e6b4866b46d6b4546b43b6b4236b40a6b3f26b3,
        0xda6b3c16b3a96b3916b3796b3616b3496b3316b3196b3016b2ea6b2d26b2ba6b,
        0x2a36b28b6b2746b25d6b2456b22e6b2176b2006b1e96b1d26b1bb6b1a56b18e6,
        0xb1776b1616b14a6b1346b11d6b1076b0f16b0db6b0c46b0ae6b0986b0826b06d,
        0x6b0576b0416b02b6b0166b0006afeb6afd56afc06afaa6af956af806af6b6af5,
        0x66af416af2c6af176af026aeed6aed96aec46aeb06ae9b6ae876ae726ae5e6ae,
        0x4a6ae356ae216ae0d6adf96ade56add16adbe6adaa6ad966ad826ad6f6ad5b6a,
        0xd486ad346ad216ad0e6acfa6ace76acd46acc16acae6ac9b6ac886ac756ac636,
        0xac506ac3d6ac2b6ac186ac066abf36abe16abcf6abbc6abaa6ab986ab866ab74,
        0x6ab626ab506ab3e6ab2c6ab1b6ab096aaf76aae66aad46aac36aab26aaa06aa8,
        0xf6aa7e6aa6d6aa5c6aa4b6aa3a6aa296aa186aa076a9f66a9e66a9d56a9c46a9,
        0xb46a9a36a9936a9836a9726a9626a9526a9426a9326a9226a9126a9026a8f26a,
        0x8e26a8d26a8c36a8b36a8a36a8946a8846a8756a8666a8566a8476a8386a8296,
        0xa81a6a80b6a7fc6a7ed6a7de6a7cf6a7c06a7b26a7a36a7946a7866a7776a769,
        0x6a75b6a74c6a73e6a7306a7226a7146a7066a6f86a6ea6a6dc6a6ce6a6c06a6b,
        0x36a6a56a6976a68a6a67c6a66f6a6616a6546a6476a63a6a62c6a61f6a6126a6,
        0x056a5f86a5eb6a5df6a5d26a5c56a5b86a5ac6a59f6a5936a5866a57a6a56d6a,
        0x5616a5556a5496a53c6a5306a5246a5186a50c6a5006a4f56a4e96a4dd6a4d16,
        0xa4c66a4ba6a4af6a4a36a4986a48d6a4816a4766a46b6a4606a4556a44a6a43f,
        0x6a4346a4296a41e6a4136a4096a3fe6a3f36a3e96a3de6a3d46a3ca6a3bf6a3b,
        0x56a3ab6a3a16a3976a38c6a3826a3796a36f6a3656a35b6a3516a3486a33e6a3,
        0x346a32b6a3216a3186a30f6a3056a2fc6a2f36a2ea6a2e16a2d86a2cf6a2c66a,
        0x2bd6a2b46a2ab6a2a26a29a6a2916a2896a2806a2786a26f6a2676a25f6a2566,
        0xa24e6a2466a23e6a2366a22e6a2266a21e6a2176a20f6a2076a2006a1f86a1f0,
        0x6a1e96a1e26a1da6a1d36a1cc6a1c46a1bd6a1b66a1af6a1a86a1a16a19a6a19,
        0x46a18d6a1866a17f6a1796a1726a16c6a1656a15f6a1596a1526a14c6a1466a1,
        0x406a13a6a1346a12e6a1286a1226a11d6a1176a1116a10c6a1066a1016a0fb6a,
        0x0f66a0f06a0eb6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0be6a0ba6,
        0xa0b56a0b06a0ac6a0a76a0a36a09f6a09a6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0736a06f6a06b6a0686a0646a0616a05d6a05a6a0576a05,
        0x46a0506a04d6a04a6a0476a0456a0426a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfd76bf276bdc76bbc76b9076b5b76b1b76ad176a7d76a20769b97694a768d,
        0x376854767cc7673e766a87660d7656b764c47641776365762af761f576137760,
        0x7575fb075ee875e1e75d5175c8275bb275ae075a0d75939758637578d756b775,
        0x5e075508754317535a75283751ac750d574fff74f2974e5574d8074cad74bda7,
        0x4b0874a387496874899747cb746fe74633745687449f743d7743107424a74186,
        0x740c37400173f4073e8173dc373d0673c4a73b9073ad773a1f73969738b47380,
        0x07374d7369c735ec7353d7348f733e3733377328d731e57313d7309672ff172f,
        0x4d72eaa72e0872d6872cc872c2972b8c72af072a55729bb7292172889727f372,
        0x75d726c872634725a17250f7247e723ee7235f722d172244721b87212c720a27,
        0x201871f9071f0871e8171dfb71d7671cf271c6f71bec71b6a71ae971a69719ea,
        0x7196b718ed71870717f471778716fd716837160a7159171519714a27142c713b,
        0x671341712cc71259711e67117371101710907102070fb070f4170ed270e6470d,
        0xf770d8a70d1e70cb270c4770bdc70b7370b0970aa170a38709d17096a7090370,
        0x89d70838707d37076e7070a706a770644705e2705807051e704bd7045d703fd7,
        0x039e7033f702e07028270224701c77016b7010e700b3700576fffc6ffa26ff48,
        0x6feee6fe956fe3c6fde46fd8c6fd346fcdd6fc876fc306fbda6fb856fb306fad,
        0xb6fa866fa326f9df6f98b6f9396f8e66f8946f8426f7f16f7a06f74f6f6fe6f6,
        0xae6f65f6f60f6f5c06f5726f5236f4d56f4886f43a6f3ed6f3a16f3546f3086f,
        0x2bc6f2716f2266f1db6f1916f1466f0fd6f0b36f06a6f0216efd86ef906ef476,
        0xef006eeb86ee716ee2a6ede36ed9d6ed576ed116eccb6ec866ec416ebfc6ebb7,
        0x6eb736eb2f6eaeb6eaa86ea656ea226e9df6e99d6e95a6e9186e8d76e8956e85,
        0x46e8136e7d26e7926e7526e7126e6d26e6926e6536e6146e5d56e5966e5586e5,
        0x1a6e4dc6e49e6e4606e4236e3e66e3a96e36c6e3306e2f46e2b86e27c6e2406e,
        0x2056e1ca6e18f6e1546e11a6e0df6e0a56e06b6e0316dff86dfbe6df856df4c6,
        0xdf136dedb6dea26de6a6de326ddfa6ddc36dd8b6dd546dd1d6dce66dcaf6dc79,
        0x6dc426dc0c6dbd66dba06db6b6db356db006dacb6da966da616da2c6d9f86d9c,
        0x46d9906d95c6d9286d8f46d8c16d88e6d85b6d8286d7f56d7c26d7906d75d6d7,
        0x2b6d6f96d6c76d6966d6646d6336d6026d5d16d5a06d56f6d53e6d50e6d4de6d,
        0x4ae6d47e6d44e6d41e6d3ee6d3bf6d3906d3616d3326d3036d2d46d2a66d2776,
        0xd2496d21b6d1ed6d1bf6d1916d1646d1366d1096d0dc6d0af6d0826d0556d028,
        0x6cffc6cfd06cfa36cf776cf4b6cf1f6cef46cec86ce9d6ce716ce466ce1b6cdf,
        0x06cdc56cd9b6cd706cd466cd1b6ccf16ccc76cc9d6cc736cc4a6cc206cbf66cb,
        0xcd6cba46cb7b6cb526cb296cb006cad86caaf6ca876ca5e6ca366ca0e6c9e66c,
        0x9be6c9976c96f6c9476c9206c8f96c8d26c8ab6c8846c85d6c8366c80f6c7e96,
        0xc7c36c79c6c7766c7506c72a6c7046c6de6c6b96c6936c66e6c6496c6236c5fe,
        0x6c5d96c5b46c58f6c56b6c5466c5226c4fd6c4d96c4b56c4916c46d6c4496c42,
        0x56c4016c3de6c3ba6c3976c3736c3506c32d6c30a6c2e76c2c46c2a26c27f6c2,
        0x5c6c23a6c2186c1f56c1d36c1b16c18f6c16d6c14b6c12a6c1086c0e76c0c56c,
        0x0a46c0836c0616c0406c01f6bffe6bfde6bfbd6bf9c6bf7c6bf5b6bf3b6bf1b6,
        0xbefb6bedb6bebb6be9b6be7b6be5b6be3b6be1c6bdfc6bddd6bdbe6bd9e6bd7f,
        0x6bd606bd416bd226bd046bce56bcc66bca86bc896bc6b6bc4d6bc2e6bc106bbf,
        0x26bbd46bbb66bb986bb7b6bb5d6bb3f6bb226bb056bae76baca6baad6ba906ba,
        0x736ba566ba396ba1c6b9ff6b9e36b9c66b9aa6b98d6b9716b9556b9396b91d6b,
        0x9016b8e56b8c96b8ad6b8916b8766b85a6b83f6b8236b8086b7ed6b7d26b7b66,
        0xb79b6b7806b7666b74b6b7306b7156b6fb6b6e06b6c66b6ab6b6916b6776b65d,
        0x6b6436b6296b60f6b5f56b5db6b5c16b5a86b58e6b5756b55b6b5426b5286b50,
        0xf6b4f66b4dd6b4c46b4ab6b4926b4796b4606b4486b42f6b4176b3fe6b3e66b3,
        0xcd6b3b56b39d6b3856b36d6b3556b33d6b3256b30d6b2f56b2de6b2c66b2af6b,
        0x2976b2806b2686b2516b23a6b2236b20c6b1f56b1de6b1c76b1b06b1996b1836,
        0xb16c6b1556b13f6b1296b1126b0fc6b0e66b0d06b0b96b0a36b08d6b0776b062,
        0x6b04c6b0366b0206b00b6aff56afe06afca6afb56afa06af8b6af756af606af4,
        0xb6af366af216af0d6aef86aee36aece6aeba6aea56ae916ae7c6ae686ae546ae,
        0x406ae2b6ae176ae036adef6addb6adc76adb46ada06ad8c6ad796ad656ad516a,
        0xd3e6ad2b6ad176ad046acf16acde6accb6acb86aca56ac926ac7f6ac6c6ac596,
        0xac476ac346ac216ac0f6abfc6abea6abd86abc56abb36aba16ab8f6ab7d6ab6b,
        0x6ab596ab476ab356ab246ab126ab006aaef6aadd6aacc6aaba6aaa96aa986aa8,
        0x66aa756aa646aa536aa426aa316aa206aa0f6a9ff6a9ee6a9dd6a9cd6a9bc6a9,
        0xac6a99b6a98b6a97a6a96a6a95a6a94a6a93a6a92a6a91a6a90a6a8fa6a8ea6a,
        0x8da6a8ca6a8bb6a8ab6a89c6a88c6a87d6a86d6a85e6a84f6a83f6a8306a8216,
        0xa8126a8036a7f46a7e56a7d76a7c86a7b96a7aa6a79c6a78d6a77f6a7706a762,
        0x6a7546a7456a7376a7296a71b6a70d6a6ff6a6f16a6e36a6d56a6c76a6b96a6a,
        0xc6a69e6a6906a6836a6756a6686a65b6a64d6a6406a6336a6266a6196a60c6a5,
        0xff6a5f26a5e56a5d86a5cb6a5bf6a5b26a5a56a5996a58c6a5806a5736a5676a,
        0x55b6a54f6a5426a5366a52a6a51e6a5126a5066a4fb6a4ef6a4e36a4d76a4cc6,
        0xa4c06a4b56a4a96a49e6a4926a4876a47c6a4716a4656a45a6a44f6a4446a439,
        0x6a42e6a4246a4196a40e6a4036a3f96a3ee6a3e46a3d96a3cf6a3c46a3ba6a3b,
        0x06a3a66a39c6a3926a3876a37d6a3746a36a6a3606a3566a34c6a3436a3396a3,
        0x306a3266a31d6a3136a30a6a3016a2f76a2ee6a2e56a2dc6a2d36a2ca6a2c16a,
        0x2b86a2b06a2a76a29e6a2966a28d6a2846a27c6a2746a26b6a2636a25b6a2526,
        0xa24a6a2426a23a6a2326a22a6a2226a21a6a2136a20b6a2036a1fc6a1f46a1ed,
        0x6a1e56a1de6a1d76a1cf6a1c86a1c16a1ba6a1b36a1ac6a1a56a19e6a1976a19,
        0x06a1896a1836a17c6a1766a16f6a1696a1626a15c6a1566a14f6a1496a1436a1,
        0x3d6a1376a1316a12b6a1256a11f6a11a6a1146a10e6a1096a1036a0fe6a0f86a,
        0x0f36a0ee6a0e96a0e36a0de6a0d96a0d46a0cf6a0ca6a0c66a0c16a0bc6a0b76,
        0xa0b36a0ae6a0aa6a0a56a0a16a09d6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0746a0716a06d6a0696a0666a0636a05f6a05c6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 187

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
        checkHeight grid (reachTick 136 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 187 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 187 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 187 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 187 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 187 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 187 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P187
