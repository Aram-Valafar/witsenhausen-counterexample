import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffa76fea76fcd76fa676f7476f3976ef176ea176e4676de276d7476cf,
        0xf76c8076bfa76b6b76ad776a3b76999768f17684376790766d97661e7655e764,
        0x9a763d47630a7623e7616f7609e75fcc75ef875e2275d4c75c7475b9b75ac375,
        0x9e975910758367575c75683755aa754d1753f9753217524a751747509f74fca7,
        0x4ef674e2374d5274c8174bb174ae374a15749497487e747b5746ec746257455f,
        0x7449b743d7743157425574195740d77401b73f5f73ea573dec73d3573c7e73bc,
        0x973b1673a63739b27390273854737a7736fb73650735a6734fe73456733b0733,
        0x0c73268731c6731247308472fe572f4772eaa72e0e72d7472cda72c4272baa72,
        0xb1472a7f729ea72957728c572833727a37271472685725f87256b724e0724557,
        0x23cb72342722ba72233721ad72128720a37202071f9d71f1b71e9a71e1971d9a,
        0x71d1b71c9d71c2071ba371b2871aad71a33719b971941718c871851717db7176,
        0x5716f07167b716077159471522714b07143f713ce7135e712ef7128071212711,
        0xa571138710cc7106070ff570f8b70f2170eb870e4f70de770d7f70d1870cb270,
        0xc4c70be670b8170b1d70ab970a56709f3709917092f708ce7086d7080c707ad7,
        0x074d706ee7069070632705d4705777051b704bf7046370408703ad70352702f9,
        0x7029f70246701ed701957013d700e67008f700386ffe26ff8c6ff376fee26fe8,
        0xd6fe396fde56fd916fd3e6fceb6fc996fc476fbf56fba46fb536fb026fab26fa,
        0x626fa136f9c46f9756f9266f8d86f88a6f83d6f7ef6f7a36f7566f70a6f6be6f,
        0x6726f6276f5dc6f5916f5476f4fd6f4b36f46a6f4216f3d86f38f6f3476f2ff6,
        0xf2b86f2706f2296f1e26f19c6f1556f1106f0ca6f0846f03f6effa6efb66ef71,
        0x6ef2d6eee96eea66ee636ee1f6eddd6ed9a6ed586ed166ecd46ec926ec516ec1,
        0x06ebcf6eb8f6eb4e6eb0e6eace6ea8f6ea4f6ea106e9d16e9936e9546e9166e8,
        0xd86e89a6e85d6e81f6e7e26e7a56e7686e72c6e6f06e6b46e6786e63c6e6016e,
        0x5c66e58b6e5506e5156e4db6e4a16e4676e42d6e3f36e3ba6e3816e3486e30f6,
        0xe2d66e29e6e2666e22e6e1f66e1be6e1876e14f6e1186e0e16e0ab6e0746e03e,
        0x6e0076dfd16df9c6df666df306defb6dec66de916de5c6de286ddf36ddbf6dd8,
        0xb6dd576dd236dcf06dcbc6dc896dc566dc236dbf06dbbd6db8b6db596db276da,
        0xf56dac36da916da606da2e6d9fd6d9cc6d99b6d96a6d93a6d9096d8d96d8a96d,
        0x8796d8496d81a6d7ea6d7bb6d78b6d75c6d72d6d6ff6d6d06d6a16d6736d6456,
        0xd6176d5e96d5bb6d58d6d5606d5326d5056d4d86d4ab6d47e6d4516d4256d3f8,
        0x6d3cc6d3a06d3746d3486d31c6d2f06d2c56d2996d26e6d2436d2186d1ed6d1c,
        0x26d1976d16d6d1426d1186d0ee6d0c46d09a6d0706d0466d01d6cff36cfca6cf,
        0xa16cf786cf4f6cf266cefd6ced56ceac6ce846ce5c6ce346ce0c6cde46cdbc6c,
        0xd946cd6d6cd456cd1e6ccf76cccf6cca86cc826cc5b6cc346cc0e6cbe76cbc16,
        0xcb9a6cb746cb4e6cb286cb036cadd6cab76ca926ca6c6ca476ca226c9fd6c9d8,
        0x6c9b36c98e6c96a6c9456c9216c8fc6c8d86c8b46c8906c86c6c8486c8246c80,
        0x06c7dd6c7b96c7966c7736c7506c72d6c70a6c6e76c6c46c6a16c67f6c65c6c6,
        0x3a6c6176c5f56c5d36c5b16c58f6c56d6c54c6c52a6c5086c4e76c4c66c4a46c,
        0x4836c4626c4416c4206c3ff6c3de6c3be6c39d6c37d6c35c6c33c6c31c6c2fc6,
        0xc2dc6c2bc6c29c6c27c6c25c6c23d6c21d6c1fe6c1df6c1bf6c1a06c1816c162,
        0x6c1436c1246c1056c0e76c0c86c0aa6c08b6c06d6c04f6c0316c0126bff46bfd,
        0x66bfb96bf9b6bf7d6bf606bf426bf256bf076beea6becd6beb06be936be766be,
        0x596be3c6be1f6be036bde66bdc96bdad6bd916bd746bd586bd3c6bd206bd046b,
        0xce86bccc6bcb16bc956bc796bc5e6bc426bc276bc0c6bbf16bbd56bbba6bb9f6,
        0xbb856bb6a6bb4f6bb346bb1a6baff6bae56baca6bab06ba966ba7b6ba616ba47,
        0x6ba2d6ba136b9fa6b9e06b9c66b9ad6b9936b9796b9606b9476b92d6b9146b8f,
        0xb6b8e26b8c96b8b06b8976b87f6b8666b84d6b8356b81c6b8046b7eb6b7d36b7,
        0xbb6b7a36b78b6b7736b75b6b7436b72b6b7136b6fb6b6e46b6cc6b6b56b69d6b,
        0x6866b66f6b6576b6406b6296b6126b5fb6b5e46b5cd6b5b76b5a06b5896b5736,
        0xb55c6b5466b52f6b5196b5036b4ed6b4d66b4c06b4aa6b4946b47f6b4696b453,
        0x6b43d6b4286b4126b3fd6b3e76b3d26b3bd6b3a76b3926b37d6b3686b3536b33,
        0xe6b3296b3146b3006b2eb6b2d66b2c26b2ad6b2996b2846b2706b25c6b2476b2,
        0x336b21f6b20b6b1f76b1e36b1d06b1bc6b1a86b1946b1816b16d6b15a6b1466b,
        0x1336b1206b10c6b0f96b0e66b0d36b0c06b0ad6b09a6b0876b0756b0626b04f6,
        0xb03d6b02a6b0186b0056aff36afe06afce6afbc6afaa6af986af866af746af62,
        0x6af506af3e6af2d6af1b6af096aef86aee66aed56aec36aeb26aea16ae906ae7,
        0xe6ae6d6ae5c6ae4b6ae3a6ae296ae196ae086adf76ade76add66adc56adb56ad,
        0xa46ad946ad846ad746ad636ad536ad436ad336ad236ad136ad036acf36ace46a,
        0xcd46acc46acb56aca56ac966ac866ac776ac686ac586ac496ac3a6ac2b6ac1c6,
        0xac0d6abfe6abef6abe06abd16abc36abb46aba66ab976ab886ab7a6ab6c6ab5d,
        0x6ab4f6ab416ab336ab256ab166ab086aafa6aaed6aadf6aad16aac36aab66aaa,
        0x86aa9a6aa8d6aa7f6aa726aa656aa576aa4a6aa3d6aa306aa236aa166aa096a9,
        0xfc6a9ef6a9e26a9d56a9c86a9bc6a9af6a9a36a9966a98a6a97d6a9716a9656a,
        0x9586a94c6a9406a9346a9286a91c6a9106a9046a8f96a8ed6a8e16a8d56a8ca6,
        0xa8be6a8b36a8a76a89c6a8916a8856a87a6a86f6a8646a8596a84e6a8436a838,
        0x6a82d6a8226a8186a80d6a8026a7f86a7ed6a7e36a7d86a7ce6a7c46a7b96a7a,
        0xf6a7a56a79b6a7916a7876a77d6a7736a7696a75f6a7566a74c6a7426a7396a7,
        0x2f6a7266a71c6a7136a70a6a7006a6f76a6ee6a6e56a6dc6a6d36a6ca6a6c16a,
        0x6b86a6b06a6a76a69e6a6966a68d6a6856a67c6a6746a66b6a6636a65b6a6536,
        0xa64b6a6436a63b6a6336a62b6a6236a61b6a6136a60c6a6046a5fc6a5f56a5ed,
        0x6a5e66a5df6a5d76a5d06a5c96a5c26a5ba6a5b36a5ac6a5a66a59f6a5986a59,
        0x16a58a6a5846a57d6a5766a5706a56a6a5636a55d6a5576a5506a54a6a5446a5,
        0x3e6a5386a5326a52c6a5266a5216a51b6a5156a50f6a50a6a5046a4ff6a4fa6a,
        0x4f46a4ef6a4ea6a4e56a4df6a4da6a4d56a4d06a4cc6a4c76a4c26a4bd6a4b96,
        0xa4b46a4af6a4ab6a4a66a4a26a49e6a4996a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffd76ff276fdb76fba76f8d76f5676f1576ec976e7376e1476dab76d3976cb,
        0xf76c3d76bb276b2176a88769e97694476899767e9767347667b765bd764fb764,
        0x377636e762a3761d6761067603475f6175e8c75db675cdf75c0775b2e75a5575,
        0x97c758a2757c9756ef756167553d754647538c752b5751de751097503374f5f7,
        0x4e8c74dba74ce974c1874b4974a7b749af748e3748197475074688745c2744fd,
        0x7443974376742b5741f5741367407873fbc73f0173e4873d9073cd973c2373b6,
        0xf73abc73a0a7395a738ab737fd73750736a5735fa73551734aa734037335e732,
        0xb97321673175730d47303472f9672ef872e5c72dc172d2772c8e72bf672b5f72,
        0xac972a34729a07290e7287c727eb7275b726cc7263e725b1725257249a724107,
        0x2387722fe72277721f07216a720e57206171fde71f5c71eda71e5971dd971d5a,
        0x71cdc71c5e71be171b6571aea71a70719f67197d719047188d71816717a07172,
        0xa716b571641715ce7155b714e971477714067139671326712b871249711db711,
        0x6e71102710967102b70fc070f5670eec70e8370e1b70db370d4c70ce570c7f70,
        0xc1970bb470b4f70aeb70a8770a24709c270960708fe7089d7083c707dc7077d7,
        0x071e706bf7066170603705a670549704ed7049170435703da7038070325702cc,
        0x7027270219701c17016970111700ba700637000d6ffb76ff616ff0c6feb76fe6,
        0x36fe0f6fdbb6fd686fd156fcc26fc706fc1e6fbcd6fb7b6fb2b6fada6fa8a6fa,
        0x3a6f9eb6f99c6f94d6f8ff6f8b16f8636f8166f7c96f77c6f7306f6e46f6986f,
        0x64d6f6026f5b76f56c6f5226f4d86f48f6f4456f3fc6f3b46f36b6f3236f2db6,
        0xf2946f24d6f2066f1bf6f1796f1326f0ed6f0a76f0626f01d6efd86ef936ef4f,
        0x6ef0b6eec86ee846ee416edfe6edbb6ed796ed376ecf56ecb36ec726ec316ebf,
        0x06ebaf6eb6f6eb2e6eaee6eaaf6ea6f6ea306e9f16e9b26e9736e9356e8f76e8,
        0xb96e87b6e83e6e8016e7c46e7876e74a6e70e6e6d26e6966e65a6e61e6e5e36e,
        0x5a86e56d6e5326e4f86e4be6e4846e44a6e4106e3d66e39d6e3646e32b6e2f26,
        0xe2ba6e2826e2496e2126e1da6e1a26e16b6e1346e0fd6e0c66e08f6e0596e022,
        0x6dfec6dfb66df816df4b6df166dee16deab6de776de426de0d6ddd96dda56dd7,
        0x16dd3d6dd096dcd66dca26dc6f6dc3c6dc096dbd76dba46db726db406db0e6da,
        0xdc6daaa6da786da476da166d9e56d9b46d9836d9526d9226d8f16d8c16d8916d,
        0x8616d8316d8026d7d26d7a36d7746d7456d7166d6e76d6b96d68a6d65c6d62e6,
        0xd6006d5d26d5a46d5766d5496d51c6d4ee6d4c16d4946d4686d43b6d40e6d3e2,
        0x6d3b66d38a6d35e6d3326d3066d2da6d2af6d2836d2586d22d6d2026d1d76d1a,
        0xd6d1826d1586d12d6d1036d0d96d0af6d0856d05b6d0326d0086cfdf6cfb66cf,
        0x8c6cf636cf3b6cf126cee96cec16ce986ce706ce486ce206cdf86cdd06cda86c,
        0xd806cd596cd316cd0a6cce36ccbc6cc956cc6e6cc476cc216cbfa6cbd46cbae6,
        0xcb876cb616cb3b6cb156caf06caca6caa46ca7f6ca5a6ca346ca0f6c9ea6c9c5,
        0x6c9a16c97c6c9576c9336c90e6c8ea6c8c66c8a26c87e6c85a6c8366c8126c7e,
        0xf6c7cb6c7a86c7846c7616c73e6c71b6c6f86c6d56c6b36c6906c66d6c64b6c6,
        0x296c6066c5e46c5c26c5a06c57e6c55c6c53b6c5196c4f86c4d66c4b56c4946c,
        0x4726c4516c4306c4106c3ef6c3ce6c3ad6c38d6c36d6c34c6c32c6c30c6c2ec6,
        0xc2cc6c2ac6c28c6c26c6c24d6c22d6c20e6c1ee6c1cf6c1b06c1916c1716c153,
        0x6c1346c1156c0f66c0d76c0b96c09a6c07c6c05e6c0406c0216c0036bfe56bfc,
        0x86bfaa6bf8c6bf6e6bf516bf336bf166bef96bedb6bebe6bea16be846be676be,
        0x4a6be2e6be116bdf46bdd86bdbb6bd9f6bd836bd666bd4a6bd2e6bd126bcf66b,
        0xcda6bcbf6bca36bc876bc6c6bc506bc356bc196bbfe6bbe36bbc86bbad6bb926,
        0xbb776bb5c6bb426bb276bb0c6baf26bad76babd6baa36ba896ba6e6ba546ba3a,
        0x6ba206ba066b9ed6b9d36b9b96b9a06b9866b96d6b9536b93a6b9216b9086b8e,
        0xf6b8d66b8bd6b8a46b88b6b8726b85a6b8416b8286b8106b7f86b7df6b7c76b7,
        0xaf6b7976b77f6b7676b74f6b7376b71f6b7076b6f06b6d86b6c06b6a96b6926b,
        0x67a6b6636b64c6b6356b61e6b6076b5f06b5d96b5c26b5ab6b5956b57e6b5676,
        0xb5516b53b6b5246b50e6b4f86b4e26b4cb6b4b56b49f6b4896b4746b45e6b448,
        0x6b4326b41d6b4076b3f26b3dd6b3c76b3b26b39d6b3886b3726b35d6b3486b33,
        0x46b31f6b30a6b2f56b2e06b2cc6b2b76b2a36b28e6b27a6b2666b2526b23d6b2,
        0x296b2156b2016b1ed6b1d96b1c66b1b26b19e6b18b6b1776b1636b1506b13d6b,
        0x1296b1166b1036b0f06b0dd6b0ca6b0b76b0a46b0916b07e6b06b6b0596b0466,
        0xb0336b0216b00e6affc6afea6afd76afc56afb36afa16af8f6af7d6af6b6af59,
        0x6af476af356af246af126af016aeef6aede6aecc6aebb6aea96ae986ae876ae7,
        0x66ae656ae546ae436ae326ae216ae106ae006adef6adde6adce6adbd6adad6ad,
        0x9c6ad8c6ad7c6ad6b6ad5b6ad4b6ad3b6ad2b6ad1b6ad0b6acfb6acec6acdc6a,
        0xccc6acbd6acad6ac9d6ac8e6ac7f6ac6f6ac606ac516ac426ac326ac236ac146,
        0xac056abf76abe86abd96abca6abbb6abad6ab9e6ab906ab816ab736ab646ab56,
        0x6ab486ab3a6ab2c6ab1d6ab0f6ab016aaf46aae66aad86aaca6aabc6aaaf6aaa,
        0x16aa946aa866aa796aa6b6aa5e6aa516aa436aa366aa296aa1c6aa0f6aa026a9,
        0xf56a9e86a9dc6a9cf6a9c26a9b66a9a96a99c6a9906a9846a9776a96b6a95f6a,
        0x9526a9466a93a6a92e6a9226a9166a90a6a8fe6a8f36a8e76a8db6a8d06a8c46,
        0xa8b96a8ad6a8a26a8966a88b6a8806a8756a8696a85e6a8536a8486a83d6a833,
        0x6a8286a81d6a8126a8086a7fd6a7f26a7e86a7dd6a7d36a7c96a7be6a7b46a7a,
        0xa6a7a06a7966a78c6a7826a7786a76e6a7646a75b6a7516a7476a73e6a7346a7,
        0x2b6a7216a7186a70e6a7056a6fc6a6f36a6ea6a6e16a6d86a6cf6a6c66a6bd6a,
        0x6b46a6ab6a6a36a69a6a6916a6896a6806a6786a6706a6676a65f6a6576a64f6,
        0xa6476a63f6a6376a62f6a6276a61f6a6176a60f6a6086a6006a5f96a5f16a5ea,
        0x6a5e26a5db6a5d46a5cc6a5c56a5be6a5b76a5b06a5a96a5a26a59b6a5946a58,
        0xe6a5876a5806a57a6a5736a56d6a5666a5606a55a6a5536a54d6a5476a5416a5,
        0x3b6a5356a52f6a5296a5236a51e6a5186a5126a50d6a5076a5026a4fc6a4f76a,
        0x4f26a4ec6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c46a4c06a4bb6a4b66,
        0xa4b26a4ad6a4a96a4a46a4a06a49c6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4776a4746a4706a46c6a4696a4656a4626a45f6a45b6a4586a4556a45,
        0x26a44e6a44b6a4486a4466a4436a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 188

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
        checkHeight grid (reachTick 137 188) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 137 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 188 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 188 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 188 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 188 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 188 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 188 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P188
