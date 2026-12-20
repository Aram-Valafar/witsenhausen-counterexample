import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfab7ceb07cd1f7cb0e7c8987c5de7c2e47bfd17bca97b9797b64b7b32,
        0xa7b0167ad107aa1b7a73d7a4727a1bd79f1a79c8a79a0e797a67954e79306790,
        0xcf78ea978c9078a86788897869a784b7782e17811577f5577d9e77bf277a5077,
        0x8b6777267759d7741d772a47713476fca76e6876d0b76bb676a677691d767d97,
        0x669c765637643076301761d8760b375f9375e7875d6075c4d75b3e75a337592c,
        0x75828757287562c755337543d7534b7525c751707508674fa074ebd74ddc74cf,
        0xe74c2374b4b74a74749a1748d074801747347466a745a2744dc7441874356742,
        0x97741d97411d7406373fab73ef573e4173d8e73cdd73c2e73b8073ad473a2a73,
        0x981738da7383473790736ed7364c735ac7350d73470733d47333a732a0732087,
        0x3172730dc7304872fb572f2372e9272e0272d7472ce672c5a72bcf72b4572abb,
        0x72a33729ac72926728a17281d727997271772696726157259572517724997241,
        0xc723a072325722aa72230721b872140720c87205271fdc71f6771ef371e8071e,
        0x0d71d9b71d2a71cb971c4971bda71b6c71afe71a9071a24719b87194d718e271,
        0x8787180f717a67173e716d67166f71609715a37153e714d97147571412713af7,
        0x134c712ea7128971228711c87116871109710aa7104c70fee70f9170f3470ed7,
        0x70e7c70e2070dc570d6b70d1170cb770c5e70c0570bad70b5570afe70aa770a5,
        0x1709fb709a570950708fb708a670852707ff707ab7075970706706b470662706,
        0x11705c0705707051f704d07048070431703e27039470346702f8702ab7025e70,
        0x211701c5701797012d700e2700977004c700026ffb86ff6e6ff256fedb6fe936,
        0xfe4a6fe026fdba6fd736fd2b6fce46fc9e6fc576fc116fbcb6fb866fb406fafc,
        0x6fab76fa726fa2e6f9ea6f9a76f9636f9206f8de6f89b6f8596f8176f7d56f79,
        0x36f7526f7116f6d06f6906f6506f6106f5d06f5906f5516f5126f4d36f4956f4,
        0x566f4186f3db6f39d6f3606f3226f2e56f2a96f26c6f2306f1f46f1b86f17c6f,
        0x1416f1066f0cb6f0906f0556f01b6efe16efa76ef6d6ef346eefb6eec16ee896,
        0xee506ee176eddf6eda76ed6f6ed376ed006ecc86ec916ec5a6ec246ebed6ebb7,
        0x6eb806eb4a6eb146eadf6eaa96ea746ea3f6ea0a6e9d56e9a16e96c6e9386e90,
        0x46e8d06e89c6e8696e8356e8026e7cf6e79c6e76a6e7376e7056e6d26e6a06e6,
        0x6f6e63d6e60b6e5da6e5a96e5786e5476e5166e4e56e4b56e4846e4546e4246e,
        0x3f46e3c56e3956e3666e3376e3076e2d96e2aa6e27b6e24d6e21e6e1f06e1c26,
        0xe1946e1666e1396e10b6e0de6e0b06e0836e0566e02a6dffd6dfd06dfa46df78,
        0x6df4c6df206def46dec86de9c6de716de466de1a6ddef6ddc46dd9a6dd6f6dd4,
        0x46dd1a6dcf06dcc56dc9b6dc716dc486dc1e6dbf46dbcb6dba26db786db4f6db,
        0x266dafd6dad56daac6da846da5b6da336da0b6d9e36d9bb6d9936d96c6d9446d,
        0x91d6d8f56d8ce6d8a76d8806d8596d8336d80c6d7e56d7bf6d7996d7726d74c6,
        0xd7266d7016d6db6d6b56d6906d66a6d6456d6206d5fb6d5d66d5b16d58c6d567,
        0x6d5436d51e6d4fa6d4d56d4b16d48d6d4696d4456d4226d3fe6d3da6d3b76d39,
        0x36d3706d34d6d32a6d3076d2e46d2c16d29f6d27c6d2596d2376d2156d1f36d1,
        0xd06d1ae6d18d6d16b6d1496d1276d1066d0e46d0c36d0a26d0816d05f6d03e6d,
        0x01e6cffd6cfdc6cfbb6cf9b6cf7a6cf5a6cf3a6cf1a6cefa6ceda6ceba6ce9a6,
        0xce7a6ce5a6ce3b6ce1b6cdfc6cddd6cdbd6cd9e6cd7f6cd606cd416cd236cd04,
        0x6cce56ccc76cca86cc8a6cc6c6cc4d6cc2f6cc116cbf36cbd56cbb86cb9a6cb7,
        0xc6cb5f6cb416cb246cb076cae96cacc6caaf6ca926ca756ca586ca3c6ca1f6ca,
        0x026c9e66c9ca6c9ad6c9916c9756c9596c93c6c9216c9056c8e96c8cd6c8b16c,
        0x8966c87a6c85f6c8436c8286c80d6c7f26c7d76c7bc6c7a16c7866c76b6c7516,
        0xc7366c71b6c7016c6e76c6cc6c6b26c6986c67e6c6646c64a6c6306c6166c5fc,
        0x6c5e36c5c96c5af6c5966c57d6c5636c54a6c5316c5186c4ff6c4e66c4cd6c4b,
        0x46c49b6c4826c46a6c4516c4396c4206c4086c3f06c3d76c3bf6c3a76c38f6c3,
        0x776c35f6c3486c3306c3186c3016c2e96c2d16c2ba6c2a36c28b6c2746c25d6c,
        0x2466c22f6c2186c2016c1ea6c1d46c1bd6c1a66c1906c1796c1636c14c6c1366,
        0xc1206c10a6c0f46c0dd6c0c76c0b26c09c6c0866c0706c05b6c0456c02f6c01a,
        0x6c0046bfef6bfda6bfc56bfaf6bf9a6bf856bf706bf5b6bf466bf326bf1d6bf0,
        0x86bef46bedf6becb6beb66bea26be8d6be796be656be516be3d6be296be156be,
        0x016bded6bdd96bdc66bdb26bd9e6bd8b6bd776bd646bd516bd3d6bd2a6bd176b,
        0xd046bcf16bcde6bccb6bcb86bca56bc926bc806bc6d6bc5b6bc486bc366bc236,
        0xbc116bbfe6bbec6bbda6bbc86bbb66bba46bb926bb806bb6e6bb5c6bb4b6bb39,
        0x6bb276bb166bb046baf36bae16bad06babf6baae6ba9d6ba8b6ba7a6ba696ba5,
        0x86ba486ba376ba266ba156ba056b9f46b9e36b9d36b9c36b9b26b9a26b9926b9,
        0x816b9716b9616b9516b9416b9316b9216b9126b9026b8f26b8e26b8d36b8c36b,
        0x8b46b8a46b8956b8866b8766b8676b8586b8496b83a6b82b6b81c6b80d6b7fe6,
        0xb7ef6b7e16b7d26b7c36b7b56b7a66b7986b7896b77b6b76d6b75f6b7506b742,
        0x6b7346b7266b7186b70a6b6fc6b6ef6b6e16b6d36b6c56b6b86b6aa6b69d6b68,
        0xf6b6826b6756b6676b65a6b64d6b6406b6336b6266b6196b60c6b5ff6b5f26b5,
        0xe56b5d96b5cc6b5c06b5b36b5a76b59a6b58e6b5816b5756b5696b55d6b5516b,
        0x5456b5396b52d6b5216b5156b5096b4fd6b4f26b4e66b4da6b4cf6b4c36b4b86,
        0xb4ad6b4a16b4966b48b6b4806b4756b4696b45e6b4536b4496b43e6b4336b428,
        0x6b41e6b4136b4086b3fe6b3f36b3e96b3de6b3d46b3ca6b3c06b3b56b3ab6b3a,
        0x16b3976b38d6b3836b37a6b3706b3666b35c6b3536b3496b3406b3366b32d6b3,
        0x236b31a6b3116b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2c06b2b76b,
        0x2ae6b2a66b29d6b2946b28c6b2836b27b6b2736b26b6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1996b1926b18,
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
        0x7cfd57cf2c7cde57cc127c9cd7c7337c4587c1517be327bb077b7d87b4b17b19,
        0x67ae897ab8d7a8a47a5d07a3107a06579dcb79b46798d47967479425791e678f,
        0xb778d9878b87789847878e785a5783c9781f87803277e7777cc577b1e7798077,
        0x7eb7765f774db7735f771ea7707d76f1776db876c5f76b0d769c07687a767397,
        0x65fe764c8763977626b761457602275f0475deb75cd675bc575ab8759af758a9,
        0x757a7756a9755af754b7753c3752d3751e5750fa7501374f2e74e4c74d6d74c9,
        0x074bb674adf74a0a74938748687479a746cf746057453e7447a743b7742f6742,
        0x377417b740c07400773f5073e9a73de773d3573c8573bd773b2a73a7f739d573,
        0x92d73887737e27373e7369c735fb7355c734be7342273387732ed73254731bd7,
        0x31277309272ffe72f6b72eda72e4a72dbb72d2d72ca072c1472b8972b0072a77,
        0x729ef72969728e37285e727db72758726d672655725d572556724d87245a723d,
        0xe72362722e77226d721f47217c721047208d7201771fa271f2d71eb971e4671d,
        0xd471d6271cf171c8171c1171ba371b3471ac771a5a719ee7198271917718ad71,
        0x843717da717727170a716a37163c715d6715717150c714a771443713e07137d7,
        0x131b712ba71259711f87119871138710d97107b7101d70fbf70f6270f0570ea9,
        0x70e4e70df370d9870d3e70ce470c8b70c3270bd970b8170b2a70ad270a7c70a2,
        0x5709d07097a70925708d07087c70828707d5707827072f706dd7068b7063a705,
        0xe97059870547704f7704a8704587040a703bb7036d7031f702d1702847023770,
        0x1eb7019f7015370107700bc70071700276ffdd6ff936ff496ff006feb76fe6e6,
        0xfe266fdde6fd966fd4f6fd086fcc16fc7a6fc346fbee6fba86fb636fb1e6fad9,
        0x6fa956fa506fa0c6f9c96f9856f9426f8ff6f8bc6f87a6f8386f7f66f7b46f77,
        0x36f7326f6f16f6b06f6706f6306f5f06f5b06f5716f5326f4f36f4b46f4766f4,
        0x376f3f96f3bc6f37e6f3416f3046f2c76f28a6f24e6f2126f1d66f19a6f15f6f,
        0x1236f0e86f0ad6f0736f0386effe6efc46ef8a6ef516ef176eede6eea56ee6c6,
        0xee346edfb6edc36ed8b6ed536ed1b6ece46ecad6ec766ec3f6ec086ebd26eb9b,
        0x6eb656eb2f6eafa6eac46ea8f6ea596ea246e9f06e9bb6e9866e9526e91e6e8e,
        0xa6e8b66e8836e84f6e81c6e7e96e7b66e7836e7506e71e6e6ec6e6b96e6876e6,
        0x566e6246e5f36e5c16e5906e55f6e52e6e4fd6e4cd6e49d6e46c6e43c6e40c6e,
        0x3dd6e3ad6e37e6e34e6e31f6e2f06e2c16e2926e2646e2356e2076e1d96e1ab6,
        0xe17d6e14f6e1226e0f46e0c76e09a6e06d6e0406e0136dfe76dfba6df8e6df62,
        0x6df366df0a6dede6deb26de876de5b6de306de056ddda6ddaf6dd846dd5a6dd2,
        0xf6dd056dcda6dcb06dc866dc5c6dc336dc096dbe06dbb66db8d6db646db3b6db,
        0x126dae96dac06da986da706da476da1f6d9f76d9cf6d9a76d97f6d9586d9306d,
        0x9096d8e26d8bb6d8946d86d6d8466d81f6d7f96d7d26d7ac6d7866d75f6d7396,
        0xd7136d6ee6d6c86d6a26d67d6d6586d6326d60d6d5e86d5c36d59e6d5796d555,
        0x6d5306d50c6d4e86d4c36d49f6d47b6d4576d4336d4106d3ec6d3c96d3a56d38,
        0x26d35f6d33b6d3186d2f56d2d36d2b06d28d6d26b6d2486d2266d2046d1e26d1,
        0xbf6d19d6d17c6d15a6d1386d1176d0f56d0d46d0b26d0916d0706d04f6d02e6d,
        0x00d6cfec6cfcc6cfab6cf8b6cf6a6cf4a6cf2a6cf0a6ceea6ceca6ceaa6ce8a6,
        0xce6a6ce4b6ce2b6ce0c6cdec6cdcd6cdae6cd8f6cd706cd516cd326cd136ccf5,
        0x6ccd66ccb86cc996cc7b6cc5d6cc3e6cc206cc026cbe46cbc76cba96cb8b6cb6,
        0xe6cb506cb336cb156caf86cadb6cabe6caa16ca846ca676ca4a6ca2d6ca116c9,
        0xf46c9d86c9bb6c99f6c9836c9676c94b6c92e6c9136c8f76c8db6c8bf6c8a46c,
        0x8886c86d6c8516c8366c81b6c7ff6c7e46c7c96c7ae6c7936c7796c75e6c7436,
        0xc7296c70e6c6f46c6d96c6bf6c6a56c68b6c6716c6576c63d6c6236c6096c5ef,
        0x6c5d66c5bc6c5a36c5896c5706c5576c53d6c5246c50b6c4f26c4d96c4c06c4a,
        0x76c48f6c4766c45d6c4456c42d6c4146c3fc6c3e46c3cb6c3b36c39b6c3836c3,
        0x6b6c3536c33c6c3246c30c6c2f56c2dd6c2c66c2ae6c2976c2806c2696c2526c,
        0x23a6c2236c20d6c1f66c1df6c1c86c1b26c19b6c1846c16e6c1586c1416c12b6,
        0xc1156c0ff6c0e86c0d26c0bd6c0a76c0916c07b6c0656c0506c03a6c0256c00f,
        0x6bffa6bfe46bfcf6bfba6bfa56bf906bf7b6bf666bf516bf3c6bf276bf136bef,
        0xe6bee96bed56bec06beac6be986be836be6f6be5b6be476be336be1f6be0b6bd,
        0xf76bde36bdd06bdbc6bda86bd956bd816bd6e6bd5a6bd476bd346bd216bd0d6b,
        0xcfa6bce76bcd46bcc16bcaf6bc9c6bc896bc766bc646bc516bc3f6bc2c6bc1a6,
        0xbc086bbf56bbe36bbd16bbbf6bbad6bb9b6bb896bb776bb656bb536bb426bb30,
        0x6bb1f6bb0d6bafc6baea6bad96bac86bab66baa56ba946ba836ba726ba616ba5,
        0x06ba3f6ba2e6ba1e6ba0d6b9fc6b9ec6b9db6b9cb6b9ba6b9aa6b99a6b98a6b9,
        0x796b9696b9596b9496b9396b9296b9196b90a6b8fa6b8ea6b8db6b8cb6b8bc6b,
        0x8ac6b89d6b88d6b87e6b86f6b8606b8506b8416b8326b8236b8146b8066b7f76,
        0xb7e86b7d96b7cb6b7bc6b7ae6b79f6b7916b7826b7746b7666b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e86b6da6b6cc6b6bf6b6b16b6a46b6966b68,
        0x96b67b6b66e6b6616b6546b6466b6396b62c6b61f6b6126b6056b5f96b5ec6b5,
        0xdf6b5d26b5c66b5b96b5ad6b5a06b5946b5886b57b6b56f6b5636b5576b54b6b,
        0x53f6b5336b5276b51b6b50f6b5036b4f76b4ec6b4e06b4d56b4c96b4be6b4b26,
        0xb4a76b49c6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42e6b423,
        0x6b4186b40e6b4036b3f96b3ee6b3e46b3d96b3cf6b3c56b3bb6b3b06b3a66b39,
        0xc6b3926b3886b37f6b3756b36b6b3616b3586b34e6b3446b33b6b3316b3286b3,
        0x1f6b3156b30c6b3036b2fa6b2f16b2e86b2df6b2d66b2cd6b2c46b2bb6b2b36b,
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

private def grid := tile 140 212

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
        checkHeight grid (reachTick 140 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 212 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P212
