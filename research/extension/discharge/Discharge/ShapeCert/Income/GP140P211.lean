import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbb57cad97c9767c7a07c56a7c2f37c03b7bd667ba787b77e7b47f7b18,
        0xa7ae9b7abb77a8e17a61e7a36a7a0ca79e3a79bbb7994e796f4794a87926b790,
        0x3f78e2178c1178a0f78819786307845378282780bb77f0077d4d77ba577a0677,
        0x870776e37755d773e07726a770fc76f9576e3476cda76b8776a39768f1767af7,
        0x66737653b7640a762dc761b47609175f7275e5775d4175c2f75b2175a1675910,
        0x7580d7570e756127551a754257533375245751597507174f8b74ea874dc874ce,
        0xb74c1074b3874a627498f748be747f0747247465a74592744cc7440974347742,
        0x88741cb7410f7405673f9e73ee873e3473d8173cd173c2273b7473ac873a1e73,
        0x976738cf7382973785736e273641735a27350373466733ca7333073297731ff7,
        0x3169730d37303f72fac72f1a72e8a72dfa72d6c72cde72c5272bc772b3d72ab4,
        0x72a2c729a57291f7289a7281672792727107268f7260e7258f72510724937241,
        0x67239a7231f722a47222b721b27213a720c37204c71fd771f6271eee71e7a71e,
        0x0871d9671d2571cb471c4471bd571b6771af971a8c71a1f719b371948718de71,
        0x8747180a717a27173a716d27166b716057159f7153a714d5714717140e713ab7,
        0x1348712e77128571224711c47116471105710a67104870fea70f8d70f3070ed4,
        0x70e7870e1d70dc270d6770d0d70cb470c5b70c0270baa70b5270afb70aa470a4,
        0xe709f8709a27094d708f8708a37084f707fc707a97075670703706b170660706,
        0x0e705be7056d7051d704cd7047e7042e703e07039170343702f6702a87025b70,
        0x20f701c2701767012b700df700957004a700006ffb56ff6c6ff226fed96fe916,
        0xfe486fe006fdb86fd706fd296fce26fc9c6fc556fc0f6fbc96fb846fb3f6fafa,
        0x6fab56fa706fa2c6f9e86f9a56f9626f91f6f8dc6f8996f8576f8156f7d36f79,
        0x26f7516f7106f6cf6f68e6f64e6f60e6f5ce6f58f6f5506f5116f4d26f4936f4,
        0x556f4176f3d96f39b6f35e6f3216f2e46f2a76f26b6f22e6f1f26f1b76f17b6f,
        0x1406f1046f0c96f08f6f0546f01a6efe06efa66ef6c6ef336eef96eec06ee876,
        0xee4f6ee166edde6eda66ed6e6ed366ecfe6ecc76ec906ec596ec226ebec6ebb5,
        0x6eb7f6eb496eb136eade6eaa86ea736ea3e6ea096e9d46e99f6e96b6e9376e90,
        0x36e8cf6e89b6e8686e8346e8016e7ce6e79b6e7696e7366e7046e6d16e69f6e6,
        0x6e6e63c6e60a6e5d96e5a86e5776e5466e5156e4e46e4b46e4836e4536e4236e,
        0x3f46e3c46e3946e3656e3366e3076e2d86e2a96e27a6e24c6e21d6e1ef6e1c16,
        0xe1936e1656e1386e10a6e0dd6e0b06e0836e0566e0296dffc6dfd06dfa36df77,
        0x6df4b6df1f6def36dec76de9c6de706de456de1a6ddef6ddc46dd996dd6e6dd4,
        0x46dd196dcef6dcc56dc9b6dc716dc476dc1d6dbf46dbca6dba16db786db4f6db,
        0x266dafd6dad46daac6da836da5b6da326da0a6d9e26d9ba6d9936d96b6d9436d,
        0x91c6d8f56d8ce6d8a76d8806d8596d8326d80b6d7e56d7be6d7986d7726d74c6,
        0xd7266d7006d6da6d6b56d68f6d66a6d6446d61f6d5fa6d5d56d5b06d58b6d567,
        0x6d5426d51d6d4f96d4d56d4b16d48d6d4696d4456d4216d3fd6d3da6d3b66d39,
        0x36d3706d34c6d3296d3066d2e46d2c16d29e6d27b6d2596d2376d2146d1f26d1,
        0xd06d1ae6d18c6d16a6d1496d1276d1056d0e46d0c36d0a16d0806d05f6d03e6d,
        0x01d6cffc6cfdc6cfbb6cf9a6cf7a6cf5a6cf396cf196cef96ced96ceb96ce996,
        0xce7a6ce5a6ce3a6ce1b6cdfc6cddc6cdbd6cd9e6cd7f6cd606cd416cd226cd04,
        0x6cce56ccc66cca86cc8a6cc6b6cc4d6cc2f6cc116cbf36cbd56cbb76cb9a6cb7,
        0xc6cb5e6cb416cb246cb066cae96cacc6caaf6ca926ca756ca586ca3b6ca1f6ca,
        0x026c9e66c9c96c9ad6c9916c9746c9586c93c6c9206c9046c8e86c8cd6c8b16c,
        0x8956c87a6c85f6c8436c8286c80d6c7f26c7d66c7bc6c7a16c7866c76b6c7506,
        0xc7366c71b6c7016c6e66c6cc6c6b26c6986c67d6c6636c6496c6306c6166c5fc,
        0x6c5e26c5c96c5af6c5966c57c6c5636c54a6c5316c5176c4fe6c4e56c4cc6c4b,
        0x46c49b6c4826c46a6c4516c4386c4206c4086c3ef6c3d76c3bf6c3a76c38f6c3,
        0x776c35f6c3476c3306c3186c3006c2e96c2d16c2ba6c2a36c28b6c2746c25d6c,
        0x2466c22f6c2186c2016c1ea6c1d36c1bd6c1a66c18f6c1796c1636c14c6c1366,
        0xc1206c1096c0f36c0dd6c0c76c0b16c09c6c0866c0706c05a6c0456c02f6c01a,
        0x6c0046bfef6bfda6bfc46bfaf6bf9a6bf856bf706bf5b6bf466bf326bf1d6bf0,
        0x86bef36bedf6beca6beb66bea26be8d6be796be656be516be3d6be296be156be,
        0x016bded6bdd96bdc66bdb26bd9e6bd8b6bd776bd646bd516bd3d6bd2a6bd176b,
        0xd046bcf16bcde6bccb6bcb86bca56bc926bc806bc6d6bc5a6bc486bc356bc236,
        0xbc116bbfe6bbec6bbda6bbc86bbb66bba46bb926bb806bb6e6bb5c6bb4a6bb39,
        0x6bb276bb166bb046baf36bae16bad06babf6baae6ba9c6ba8b6ba7a6ba696ba5,
        0x86ba476ba376ba266ba156ba056b9f46b9e36b9d36b9c26b9b26b9a26b9926b9,
        0x816b9716b9616b9516b9416b9316b9216b9116b9026b8f26b8e26b8d36b8c36b,
        0x8b46b8a46b8956b8866b8766b8676b8586b8496b83a6b82b6b81c6b80d6b7fe6,
        0xb7ef6b7e16b7d26b7c36b7b56b7a66b7986b7896b77b6b76d6b75e6b7506b742,
        0x6b7346b7266b7186b70a6b6fc6b6ee6b6e16b6d36b6c56b6b86b6aa6b69d6b68,
        0xf6b6826b6756b6676b65a6b64d6b6406b6336b6266b6196b60c6b5ff6b5f26b5,
        0xe56b5d96b5cc6b5bf6b5b36b5a66b59a6b58e6b5816b5756b5696b55d6b5516b,
        0x5456b5396b52d6b5216b5156b5096b4fd6b4f26b4e66b4da6b4cf6b4c36b4b86,
        0xb4ad6b4a16b4966b48b6b4806b4746b4696b45e6b4536b4496b43e6b4336b428,
        0x6b41d6b4136b4086b3fe6b3f36b3e96b3de6b3d46b3ca6b3c06b3b56b3ab6b3a,
        0x16b3976b38d6b3836b37a6b3706b3666b35c6b3536b3496b3406b3366b32d6b3,
        0x236b31a6b3116b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2c06b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2736b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16b6b1646b15e6b1586b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1176b1116b10b6b1066b1016b0fb6b0f66b,
        0x0f16b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06d6b0696b0666b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbda7cb467ca257c8887c6807c4287c1907bec87bbe67b8f27b5f57b2fb7b00,
        0x97ad207aa447a7787a4bc7a21379f7c79cf479a7f7981c795c9793857915078f,
        0x2c78d1578b0c78910787217853e783677819b77fdb77e2477c7677ad37793977,
        0x7a77761e7749d77323771b17704776ee376d8576c2f76ade769937684f7670f7,
        0x65d6764a17637276247761217600075ee375dcb75cb775ba775a9b759927588e,
        0x7578d7568f755957549f753ab752bb751ce750e474ffd74f1974e3874d5974c7,
        0xd74ba374acc749f8749267485674789746be745f57452f7446a743a8742e7742,
        0x297416c740b273ff973f4273e8d73dda73d2873c7973bcb73b1e73a73739ca73,
        0x9227387c737d77373373692735f173552734b4734187337d732e37324b731b47,
        0x311e7308972ff572f6372ed272e4272db372d2572c9872c0c72b8272af872a70,
        0x729e872962728dc72857727d472751726cf7264e725ce7254f724d172454723d,
        0x87235c722e172267721ee72176720fe720877201171f9c71f2871eb471e4171d,
        0xcf71d5d71cec71c7c71c0d71b9e71b3071ac271a55719e97197e71913718a971,
        0x83f717d67176e717067169f71638715d27156c71508714a37143f713dc7137a7,
        0x1317712b671255711f47119471135710d6710777101970fbc70f5f70f0270ea6,
        0x70e4a70def70d9570d3a70ce170c8770c2e70bd670b7e70b2770acf70a7970a2,
        0x2709cd7097770922708ce7087970826707d27077f7072d706da7068870637705,
        0xe67059570545704f5704a57045670407703b87036a7031c702cf702827023570,
        0x1e97019c7015170105700ba7006f700256ffda6ff916ff476fefe6feb56fe6c6,
        0xfe246fddc6fd946fd4d6fd066fcbf6fc786fc326fbec6fba66fb616fb1c6fad7,
        0x6fa936fa4e6fa0a6f9c76f9836f9406f8fd6f8ba6f8786f8366f7f46f7b26f77,
        0x16f7306f6ef6f6ae6f66e6f62e6f5ee6f5af6f56f6f5306f4f16f4b26f4746f4,
        0x366f3f86f3ba6f37d6f33f6f3026f2c56f2896f24c6f2106f1d46f1996f15d6f,
        0x1226f0e76f0ac6f0716f0376effd6efc36ef896ef4f6ef166eedd6eea46ee6b6,
        0xee326edfa6edc26ed8a6ed526ed1a6ece36ecac6ec746ec3e6ec076ebd06eb9a,
        0x6eb646eb2e6eaf86eac36ea8d6ea586ea236e9ee6e9ba6e9856e9516e91d6e8e,
        0x96e8b56e8816e84e6e81b6e7e86e7b56e7826e74f6e71d6e6ea6e6b86e6866e6,
        0x556e6236e5f26e5c06e58f6e55e6e52d6e4fd6e4cc6e49c6e46b6e43b6e40b6e,
        0x3dc6e3ac6e37d6e34d6e31e6e2ef6e2c06e2916e2636e2346e2066e1d86e1aa6,
        0xe17c6e14e6e1216e0f36e0c66e0996e06c6e03f6e0126dfe66dfb96df8d6df61,
        0x6df356df096dedd6deb16de866de5a6de2f6de046ddd96ddae6dd836dd596dd2,
        0xe6dd046dcda6dcb06dc866dc5c6dc326dc086dbdf6dbb56db8c6db636db3a6db,
        0x116dae86dac06da976da6f6da476da1e6d9f66d9ce6d9a76d97f6d9576d9306d,
        0x9086d8e16d8ba6d8936d86c6d8456d81f6d7f86d7d26d7ab6d7856d75f6d7396,
        0xd7136d6ed6d6c76d6a26d67c6d6576d6326d60d6d5e76d5c36d59e6d5796d554,
        0x6d5306d50b6d4e76d4c36d49f6d47b6d4576d4336d40f6d3ec6d3c86d3a56d38,
        0x16d35e6d33b6d3186d2f56d2d26d2af6d28d6d26a6d2486d2256d2036d1e16d1,
        0xbf6d19d6d17b6d1596d1386d1166d0f56d0d36d0b26d0916d0706d04f6d02e6d,
        0x00d6cfec6cfcb6cfab6cf8a6cf6a6cf4a6cf296cf096cee96cec96cea96ce8a6,
        0xce6a6ce4a6ce2b6ce0b6cdec6cdcd6cdad6cd8e6cd6f6cd506cd326cd136ccf4,
        0x6ccd66ccb76cc996cc7a6cc5c6cc3e6cc206cc026cbe46cbc66cba86cb8b6cb6,
        0xd6cb506cb326cb156caf86cada6cabd6caa06ca836ca676ca4a6ca2d6ca106c9,
        0xf46c9d76c9bb6c99f6c9826c9666c94a6c92e6c9126c8f66c8db6c8bf6c8a36c,
        0x8886c86c6c8516c8366c81a6c7ff6c7e46c7c96c7ae6c7936c7786c75e6c7436,
        0xc7286c70e6c6f36c6d96c6bf6c6a56c68a6c6706c6566c63c6c6236c6096c5ef,
        0x6c5d56c5bc6c5a26c5896c5706c5566c53d6c5246c50b6c4f26c4d96c4c06c4a,
        0x76c48f6c4766c45d6c4456c42c6c4146c3fc6c3e36c3cb6c3b36c39b6c3836c3,
        0x6b6c3536c33b6c3246c30c6c2f56c2dd6c2c66c2ae6c2976c2806c2686c2516c,
        0x23a6c2236c20c6c1f66c1df6c1c86c1b16c19b6c1846c16e6c1576c1416c12b6,
        0xc1156c0fe6c0e86c0d26c0bc6c0a66c0916c07b6c0656c0506c03a6c0246c00f,
        0x6bffa6bfe46bfcf6bfba6bfa56bf906bf7b6bf666bf516bf3c6bf276bf126bef,
        0xe6bee96bed56bec06beac6be976be836be6f6be5b6be476be336be1f6be0b6bd,
        0xf76bde36bdcf6bdbc6bda86bd956bd816bd6e6bd5a6bd476bd346bd206bd0d6b,
        0xcfa6bce76bcd46bcc16bcae6bc9c6bc896bc766bc646bc516bc3f6bc2c6bc1a6,
        0xbc076bbf56bbe36bbd16bbbf6bbad6bb9b6bb896bb776bb656bb536bb426bb30,
        0x6bb1e6bb0d6bafb6baea6bad96bac76bab66baa56ba946ba836ba726ba616ba5,
        0x06ba3f6ba2e6ba1e6ba0d6b9fc6b9ec6b9db6b9cb6b9ba6b9aa6b99a6b9896b9,
        0x796b9696b9596b9496b9396b9296b9196b90a6b8fa6b8ea6b8db6b8cb6b8bb6b,
        0x8ac6b89d6b88d6b87e6b86f6b85f6b8506b8416b8326b8236b8146b8056b7f76,
        0xb7e86b7d96b7cb6b7bc6b7ad6b79f6b7916b7826b7746b7666b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e86b6da6b6cc6b6bf6b6b16b6a36b6966b68,
        0x96b67b6b66e6b6616b6536b6466b6396b62c6b61f6b6126b6056b5f96b5ec6b5,
        0xdf6b5d26b5c66b5b96b5ad6b5a06b5946b5886b57b6b56f6b5636b5576b54b6b,
        0x53f6b5336b5276b51b6b50f6b5036b4f76b4ec6b4e06b4d56b4c96b4be6b4b26,
        0xb4a76b49c6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42e6b423,
        0x6b4186b40e6b4036b3f86b3ee6b3e46b3d96b3cf6b3c56b3bb6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3756b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1f6b3156b30c6b3036b2fa6b2f16b2e86b2df6b2d66b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2996b2906b2886b27f6b2776b26f6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21f6b2176b20f6b2086b2006b1f96b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cd6b1c66b1be6b1b76b1b06b1aa6b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1556b14e6b1486b1426b13c6b1,
        0x366b1306b12b6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f96b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0ab6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 211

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
        checkHeight grid (reachTick 140 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 211 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P211
