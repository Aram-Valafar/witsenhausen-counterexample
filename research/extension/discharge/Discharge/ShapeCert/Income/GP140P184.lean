import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffd75ff575fe875fd575fbe75fa175f7f75f5875f2c75efb75ec675e8,
        0xb75e4d75e0975dc175d7575d2575cd175c7a75c1e75bbf75b5c75af675a8d75a,
        0x20759b17593f758ca75853757d97575d756df7565f755dd75558754d37544c75,
        0x3c375339752ad7522075192751047507474fe374f5274ec074e2d74d9a74d077,
        0x4c7274bde74b4974ab474a1f7498a748f57485f747ca747357469f7460a74575,
        0x744e07444c743b77432374290741fc74169740d77404473fb373f2173e9073e0,
        0x073d7073ce073c5173bc373b3573aa773a1a7398e7390273877737ed73763736,
        0xd973651735c873541734ba73433733ae73329732a4732207319d7311a7309873,
        0x01772f9672f1672e9772e1872d9972d1c72c9f72c2272ba672b2b72ab172a377,
        0x29bd72945728cc72855727de72768726f27267d726087259472521724ae7243b,
        0x723ca72359722e872278722097219a7212b720be7205071fe371f7771f0c71ea,
        0x171e3671dcc71d6271cf971c9171c2971bc171b5a71af471a8e71a28719c3719,
        0x5f718fa7189771834717d17176f7170d716ac7164b715eb7158b7152b714cc71,
        0x46e71410713b271355712f87129c71240711e4711897112e710d47107a710207,
        0x0fc770f6f70f1670ebe70e6770e1070db970d6370d0d70cb770c6270c0d70bb8,
        0x70b6470b1170abd70a6a70a17709c57097370922708d07087f7082f707de7078,
        0xf7073f706f0706a17065270604705b6705687051b704ce7048170435703e9703,
        0x9d7035270307702bc7027170227701dd701947014a70101700b870070700286f,
        0xfe06ff986ff516ff0a6fec36fe7c6fe366fdf06fdaa6fd656fd206fcdb6fc966,
        0xfc526fc0e6fbca6fb866fb436fb006fabd6fa7a6fa386f9f66f9b46f9726f931,
        0x6f8f06f8af6f86e6f82e6f7ee6f7ae6f76e6f72e6f6ef6f6b06f6716f6336f5f,
        0x46f5b66f5786f53b6f4fd6f4c06f4836f4466f4096f3cd6f3916f3556f3196f2,
        0xdd6f2a26f2676f22c6f1f16f1b66f17c6f1426f1086f0ce6f0956f05b6f0226e,
        0xfe96efb06ef786ef3f6ef076eecf6ee976ee606ee286edf16edba6ed836ed4c6,
        0xed166ecdf6eca96ec736ec3d6ec086ebd26eb9d6eb686eb336eafe6eac96ea95,
        0x6ea616ea2c6e9f96e9c56e9916e95e6e92a6e8f76e8c46e8916e85f6e82c6e7f,
        0xa6e7c86e7966e7646e7326e7016e6cf6e69e6e66d6e63c6e60b6e5db6e5aa6e5,
        0x7a6e54a6e51a6e4ea6e4ba6e48b6e45b6e42c6e3fd6e3ce6e39f6e3706e3426e,
        0x3136e2e56e2b76e2896e25b6e22d6e2006e1d26e1a56e1786e14a6e11e6e0f16,
        0xe0c46e0986e06b6e03f6e0136dfe76dfbb6df8f6df646df386df0d6dee26deb6,
        0x6de8c6de616de366de0b6dde16ddb76dd8c6dd626dd386dd0e6dce56dcbb6dc9,
        0x26dc686dc3f6dc166dbed6dbc46db9b6db726db4a6db216daf96dad16daa96da,
        0x816da596da316da0a6d9e26d9bb6d9936d96c6d9456d91e6d8f76d8d16d8aa6d,
        0x8836d85d6d8376d8106d7ea6d7c46d79e6d7796d7536d72d6d7086d6e36d6bd6,
        0xd6986d6736d64e6d6296d6056d5e06d5bb6d5976d5736d54e6d52a6d5066d4e2,
        0x6d4bf6d49b6d4776d4546d4306d40d6d3ea6d3c66d3a36d3806d35e6d33b6d31,
        0x86d2f66d2d36d2b16d28e6d26c6d24a6d2286d2066d1e46d1c36d1a16d17f6d1,
        0x5e6d13d6d11b6d0fa6d0d96d0b86d0976d0766d0566d0356d0146cff46cfd46c,
        0xfb36cf936cf736cf536cf336cf136cef36ced46ceb46ce946ce756ce566ce366,
        0xce176cdf86cdd96cdba6cd9b6cd7d6cd5e6cd3f6cd216cd026cce46ccc66cca8,
        0x6cc896cc6b6cc4e6cc306cc126cbf46cbd76cbb96cb9c6cb7e6cb616cb446cb2,
        0x76cb096caec6cad06cab36ca966ca796ca5d6ca406ca246ca076c9eb6c9cf6c9,
        0xb36c9976c97b6c95f6c9436c9276c90c6c8f06c8d46c8b96c89e6c8826c8676c,
        0x84c6c8316c8166c7fb6c7e06c7c56c7aa6c7906c7756c75b6c7406c7266c70b6,
        0xc6f16c6d76c6bd6c6a36c6896c66f6c6556c63c6c6226c6086c5ef6c5d56c5bc,
        0x6c5a36c58a6c5706c5576c53e6c5256c50c6c4f46c4db6c4c26c4aa6c4916c47,
        0x86c4606c4486c42f6c4176c3ff6c3e76c3cf6c3b76c39f6c3876c3706c3586c3,
        0x406c3296c3116c2fa6c2e26c2cb6c2b46c29d6c2866c26f6c2586c2416c22a6c,
        0x2136c1fc6c1e66c1cf6c1b96c1a26c18c6c1756c15f6c1496c1336c11d6c1076,
        0xc0f16c0db6c0c56c0af6c09a6c0846c06e6c0596c0436c02e6c0196c0036bfee,
        0x6bfd96bfc46bfaf6bf9a6bf856bf706bf5b6bf476bf326bf1d6bf096bef46bee,
        0x06becc6beb76bea36be8f6be7b6be676be536be3f6be2b6be176be036bdf06bd,
        0xdc6bdc86bdb56bda16bd8e6bd7b6bd676bd546bd416bd2e6bd1b6bd086bcf56b,
        0xce26bccf6bcbc6bca96bc976bc846bc726bc5f6bc4d6bc3a6bc286bc166bc046,
        0xbbf16bbdf6bbcd6bbbb6bba96bb986bb866bb746bb626bb516bb3f6bb2e6bb1c,
        0x6bb0b6baf96bae86bad76bac66bab56baa36ba926ba816ba716ba606ba4f6ba3,
        0xe6ba2d6ba1d6ba0c6b9fc6b9eb6b9db6b9cb6b9ba6b9aa6b99a6b98a6b97a6b9,
        0x6a6b95a6b94a6b93a6b92a6b91a6b90a6b8fb6b8eb6b8dc6b8cc6b8bd6b8ad6b,
        0x89e6b88f6b8806b8706b8616b8526b8436b8346b8256b8176b8086b7f96b7ea6,
        0xb7dc6b7cd6b7bf6b7b06b7a26b7936b7856b7776b7696b75b6b74c6b73e6b730,
        0x6b7226b7156b7076b6f96b6eb6b6de6b6d06b6c26b6b56b6a76b69a6b68d6b67,
        0xf6b6726b6656b6586b64b6b63e6b6316b6246b6176b60a6b5fd6b5f16b5e46b5,
        0xd76b5cb6b5be6b5b26b5a56b5996b58d6b5806b5746b5686b55c6b5506b5446b,
        0x5386b52c6b5206b5146b5096b4fd6b4f16b4e66b4da6b4cf6b4c36b4b86b4ad6,
        0xb4a16b4966b48b6b4806b4756b46a6b45f6b4546b4496b43e6b4346b4296b41e,
        0x6b4146b4096b3ff6b3f46b3ea6b3e06b3d56b3cb6b3c16b3b76b3ad6b3a36b39,
        0x96b38f6b3856b37b6b3716b3686b35e6b3546b34b6b3416b3386b32f6b3256b3,
        0x1c6b3136b30a6b3006b2f76b2ee6b2e56b2dc6b2d46b2cb6b2c26b2b96b2b16b,
        0x2a86b29f6b2976b28e6b2866b27e6b2756b26d6b2656b25d6b2556b24d6b2456,
        0xb23d6b2356b22d6b2256b21e6b2166b20e6b2076b1ff6b1f86b1f06b1e96b1e2,
        0x6b1da6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19c6b1956b18e6b18,
        0x86b1816b17a6b1746b16e6b1676b1616b15b6b1556b14e6b1486b1426b13c6b1,
        0x366b1316b12b6b1256b11f6b11a6b1146b10f6b1096b1046b0fe6b0f96b0f46b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c76b0c26b0bd6b0b96b0b46,
        0xb0b06b0ab6b0a76b0a26b09e6b09a6b0966b0926b08e6b08a6b0866b0826b07e,
        0x6b07a6b0766b0736b06f6b06c6b0686b0656b0616b05e6b05b6b0576b0546b05,
        0x16b04e6b04b6b0486b0456b0426b0406b03d6b03a6b0386b0356b0336b0306b0,
        0x2e6b02c6b0296b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ff975fef75fdf75fca75faf75f9075f6b75f4275f1475ee075ea875e6,
        0xc75e2b75de575d9b75d4d75cfb75ca575c4c75bee75b8d75b2975ac175a56759,
        0xe875978759047588e758167579b7571e7569e7561d7559a755157548f7540775,
        0x37d752f275266751d97514b750bc7502b74f9a74f0974e7774de474d5074cbc7,
        0x4c2874b9374aff74a6a749d47493f748aa748147477f746ea74654745bf7452a,
        0x74496744017436d742d974246741b2741207408d73ffb73f6973ed873e4873db,
        0x773d2873c9873c0a73b7b73aee73a61739d473948738bd73832737a77371e736,
        0x957360c73584734fd73476733f07336b732e673262731de7315b730d97305772,
        0xfd672f5672ed672e5772dd872d5a72cdd72c6072be472b6972aee72a73729fa7,
        0x2981729087289072819727a37272d726b772642725ce7255a724e77247472402,
        0x7239172320722b072240721d172162720f4720877201a71fad71f4171ed671e6,
        0xb71e0171d9771d2e71cc571c5d71bf571b8e71b2771ac171a5b719f571991719,
        0x2c718c97186571802717a07173e716dc7167b7161b715bb7155b714fc7149d71,
        0x43f713e17138371326712ca7126d71212711b67115b71101710a77104d70ff47,
        0x0f9b70f4270eea70e9370e3b70de470d8e70d3870ce270c8c70c3770be370b8e,
        0x70b3a70ae770a9470a41709ee7099c7094a708f9708a87085770807707b67076,
        0x770717706c8706797062b705dd7058f70542704f5704a87045b7040f703c3703,
        0x777032c702e1702977024c70202701b87016f70126700dd700947004c700046f,
        0xfbc6ff746ff2d6fee66fea06fe596fe136fdcd6fd886fd426fcfd6fcb96fc746,
        0xfc306fbec6fba86fb656fb216fade6fa9c6fa596fa176f9d56f9936f9526f910,
        0x6f8cf6f88f6f84e6f80e6f7ce6f78e6f74e6f70f6f6d06f6916f6526f6136f5d,
        0x56f5976f5596f51c6f4de6f4a16f4646f4286f3eb6f3af6f3736f3376f2fb6f2,
        0xc06f2846f2496f20e6f1d46f1996f15f6f1256f0eb6f0b16f0786f03f6f0066e,
        0xfcd6ef946ef5c6ef236eeeb6eeb36ee7c6ee446ee0d6edd56ed9e6ed686ed316,
        0xecfa6ecc46ec8e6ec586ec226ebed6ebb76eb826eb4d6eb186eae46eaaf6ea7b,
        0x6ea466ea126e9df6e9ab6e9776e9446e9116e8de6e8ab6e8786e8466e8136e7e,
        0x16e7af6e77d6e74b6e71a6e6e86e6b76e6866e6556e6246e5f36e5c36e5926e5,
        0x626e5326e5026e4d26e4a26e4736e4446e4146e3e56e3b66e3886e3596e32a6e,
        0x2fc6e2ce6e2a06e2726e2446e2166e1e96e1bb6e18e6e1616e1346e1076e0da6,
        0xe0ae6e0816e0556e0296dffd6dfd16dfa56df796df4e6df226def76decc6dea1,
        0x6de766de4b6de216ddf66ddcc6dda16dd776dd4d6dd236dcf96dcd06dca66dc7,
        0xd6dc546dc2a6dc016dbd86dbaf6db876db5e6db366db0d6dae56dabd6da956da,
        0x6d6da456da1d6d9f66d9ce6d9a76d9806d9596d9326d90b6d8e46d8bd6d8976d,
        0x8706d84a6d8236d7fd6d7d76d7b16d78c6d7666d7406d71b6d6f56d6d06d6ab6,
        0xd6866d6616d63c6d6176d5f26d5ce6d5a96d5856d5616d53c6d5186d4f46d4d0,
        0x6d4ad6d4896d4656d4426d41e6d3fb6d3d86d3b56d3926d36f6d34c6d3296d30,
        0x76d2e46d2c26d2a06d27d6d25b6d2396d2176d1f56d1d36d1b26d1906d16f6d1,
        0x4d6d12c6d10b6d0ea6d0c96d0a86d0876d0666d0456d0256d0046cfe46cfc36c,
        0xfa36cf836cf636cf436cf236cf036cee36cec46cea46ce856ce656ce466ce276,
        0xce086cde96cdca6cdab6cd8c6cd6d6cd4f6cd306cd126ccf36ccd56ccb76cc99,
        0x6cc7a6cc5c6cc3f6cc216cc036cbe56cbc86cbaa6cb8d6cb706cb526cb356cb1,
        0x86cafb6cade6cac16caa46ca886ca6b6ca4e6ca326ca166c9f96c9dd6c9c16c9,
        0xa56c9896c96d6c9516c9356c9196c8fe6c8e26c8c76c8ab6c8906c8756c8596c,
        0x83e6c8236c8086c7ed6c7d26c7b86c79d6c7826c7686c74d6c7336c7196c6fe6,
        0xc6e46c6ca6c6b06c6966c67c6c6626c6496c62f6c6156c5fc6c5e26c5c96c5af,
        0x6c5966c57d6c5646c54b6c5326c5196c5006c4e76c4ce6c4b66c49d6c4856c46,
        0xc6c4546c43c6c4236c40b6c3f36c3db6c3c36c3ab6c3936c37b6c3646c34c6c3,
        0x346c31d6c3056c2ee6c2d76c2bf6c2a86c2916c27a6c2636c24c6c2356c21e6c,
        0x2086c1f16c1da6c1c46c1ad6c1976c1816c16a6c1546c13e6c1286c1126c0fc6,
        0xc0e66c0d06c0ba6c0a46c08f6c0796c0646c04e6c0396c0236c00e6bff96bfe4,
        0x6bfce6bfb96bfa46bf8f6bf7b6bf666bf516bf3c6bf286bf136beff6beea6bed,
        0x66bec16bead6be996be856be716be5d6be496be356be216be0d6bdf96bde66bd,
        0xd26bdbf6bdab6bd986bd846bd716bd5e6bd4a6bd376bd246bd116bcfe6bceb6b,
        0xcd86bcc66bcb36bca06bc8e6bc7b6bc686bc566bc446bc316bc1f6bc0d6bbfb6,
        0xbbe86bbd66bbc46bbb26bba16bb8f6bb7d6bb6b6bb5a6bb486bb366bb256bb13,
        0x6bb026baf16badf6bace6babd6baac6ba9b6ba8a6ba796ba686ba576ba476ba3,
        0x66ba256ba156ba046b9f46b9e36b9d36b9c26b9b26b9a26b9926b9826b9726b9,
        0x626b9526b9426b9326b9226b9126b9036b8f36b8e36b8d46b8c56b8b56b8a66b,
        0x8966b8876b8786b8696b85a6b84b6b83c6b82d6b81e6b80f6b8006b7f26b7e36,
        0xb7d46b7c66b7b76b7a96b79b6b78c6b77e6b7706b7626b7536b7456b7376b729,
        0x6b71c6b70e6b7006b6f26b6e46b6d76b6c96b6bc6b6ae6b6a16b6936b6866b67,
        0x96b66c6b65e6b6516b6446b6376b62a6b61d6b6106b6046b5f76b5ea6b5de6b5,
        0xd16b5c46b5b86b5ab6b59f6b5936b5876b57a6b56e6b5626b5566b54a6b53e6b,
        0x5326b5266b51a6b50f6b5036b4f76b4ec6b4e06b4d56b4c96b4be6b4b26b4a76,
        0xb49c6b4916b4866b47a6b46f6b4646b45a6b44f6b4446b4396b42e6b4246b419,
        0x6b40f6b4046b3fa6b3ef6b3e56b3da6b3d06b3c66b3bc6b3b26b3a86b39e6b39,
        0x46b38a6b3806b3766b36d6b3636b3596b3506b3466b33d6b3336b32a6b3216b3,
        0x176b30e6b3056b2fc6b2f36b2ea6b2e16b2d86b2cf6b2c66b2be6b2b56b2ac6b,
        0x2a46b29b6b2936b28a6b2826b2796b2716b2696b2616b2596b2516b2496b2416,
        0xb2396b2316b2296b2216b21a6b2126b20a6b2036b1fb6b1f46b1ed6b1e56b1de,
        0x6b1d76b1d06b1c96b1c16b1ba6b1b36b1ad6b1a66b19f6b1986b1916b18b6b18,
        0x46b17e6b1776b1716b16a6b1646b15e6b1586b1526b14b6b1456b13f6b1396b1,
        0x346b12e6b1286b1226b11d6b1176b1116b10c6b1066b1016b0fc6b0f66b0f16b,
        0x0ec6b0e76b0e26b0dd6b0d86b0d36b0ce6b0c96b0c46b0c06b0bb6b0b66b0b26,
        0xb0ad6b0a96b0a56b0a06b09c6b0986b0946b0906b08c6b0886b0846b0806b07c,
        0x6b0786b0756b0716b06d6b06a6b0666b0636b0606b05c6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03e6b03c6b0396b0366b0346b0326b02f6b0,
        0x2d6b02b6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 184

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
        checkHeight grid (reachTick 140 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 140 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 140 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 184 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 184 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 184 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P184
