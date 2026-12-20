import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3c67c31c7c2077c0947becf7bccf7ba907b8307b5b27b31f7b0817ade,
        0x27ab437a8a67a6107a3877a10779e9679c30799d77978c7955179321790fe78e,
        0xe878ce078ae3788f37870d78532783637819f77fe477e3377c8a77aec7795677,
        0x7c777642774c47734d771dd7707576f1376db776c6276b13769ca76886767487,
        0x660f764db763ad762837615e7603d75f2075e0975cf575be575ad9759d1758cd,
        0x757cc756ce755d4754de753ea752fa7520d751237503c74f5874e7674d9774cb,
        0xb74be174b0a74a367496474894747c6746fb746327456b744a6743e474323742,
        0x64741a8740ed7403473f7d73ec873e1473d6273cb273c0473b5773aac73a0273,
        0x95a738b47380f7376b736c97362873589734eb7344e733b37331973280731e97,
        0x3153730bd7302a72f9772f0672e7572de672d5872ccb72c3f72bb472b2a72aa2,
        0x72a1a729937290d728887280572782727007267f725fe7257f72501724837240,
        0x77238b72310722967221c721a47212c720b57203f71fc971f5571ee171e6d71d,
        0xfb71d8971d1871ca871c3871bc971b5b71aed71a8071a14719a87193d718d371,
        0x86971800717977172f716c871661715fb7159571530714cb7146871404713a17,
        0x133f712dd7127c7121b711bb7115b710fc7109e7103f70fe270f8570f2870ecc,
        0x70e7070e1570dba70d5f70d0570cac70c5370bfa70ba270b4b70af370a9d70a4,
        0x6709f07099b70945708f17089c70849707f5707a27074f706fd706ab70659706,
        0x08705b77056770516704c77047770428703da7038b7033d702f0702a27025670,
        0x209701bd7017170125700da7008f700446fffa6ffb06ff666ff1d6fed46fe8b6,
        0xfe436fdfb6fdb36fd6b6fd246fcdd6fc976fc506fc0a6fbc46fb7f6fb3a6faf5,
        0x6fab06fa6c6fa286f9e46f9a06f95d6f91a6f8d76f8956f8536f8116f7cf6f78,
        0xd6f74c6f70b6f6cb6f68a6f64a6f60a6f5ca6f58b6f54c6f50d6f4ce6f48f6f4,
        0x516f4136f3d56f3986f35a6f31d6f2e06f2a36f2676f22b6f1ef6f1b36f1776f,
        0x13c6f1016f0c66f08b6f0516f0166efdc6efa26ef696ef2f6eef66eebd6ee846,
        0xee4b6ee136eddb6eda26ed6b6ed336ecfb6ecc46ec8d6ec566ec1f6ebe96ebb2,
        0x6eb7c6eb466eb106eadb6eaa56ea706ea3b6ea066e9d16e99d6e9686e9346e90,
        0x06e8cc6e8996e8656e8326e7fe6e7cb6e7996e7666e7336e7016e6cf6e69d6e6,
        0x6b6e6396e6086e5d66e5a56e5746e5436e5126e4e26e4b16e4816e4516e4216e,
        0x3f16e3c26e3926e3636e3336e3046e2d56e2a76e2786e24a6e21b6e1ed6e1bf6,
        0xe1916e1636e1366e1086e0db6e0ae6e0806e0546e0276dffa6dfce6dfa16df75,
        0x6df496df1d6def16dec56de9a6de6e6de436de186dded6ddc26dd976dd6c6dd4,
        0x26dd176dced6dcc36dc996dc6f6dc456dc1b6dbf26dbc86db9f6db766db4d6db,
        0x246dafb6dad26daaa6da816da596da316da096d9e16d9b96d9916d9696d9426d,
        0x91b6d8f36d8cc6d8a56d87e6d8576d8306d80a6d7e36d7bd6d7976d7706d74a6,
        0xd7246d6ff6d6d96d6b36d68e6d6686d6436d61e6d5f96d5d46d5af6d58a6d565,
        0x6d5416d51c6d4f86d4d46d4af6d48b6d4676d4436d4206d3fc6d3d86d3b56d39,
        0x26d36e6d34b6d3286d3056d2e26d2c06d29d6d27a6d2586d2356d2136d1f16d1,
        0xcf6d1ad6d18b6d1696d1476d1266d1046d0e36d0c16d0a06d07f6d05e6d03d6d,
        0x01c6cffb6cfdb6cfba6cf996cf796cf596cf386cf186cef86ced86ceb86ce986,
        0xce796ce596ce396ce1a6cdfb6cddb6cdbc6cd9d6cd7e6cd5f6cd406cd216cd03,
        0x6cce46ccc56cca76cc896cc6a6cc4c6cc2e6cc106cbf26cbd46cbb66cb996cb7,
        0xb6cb5e6cb406cb236cb056cae86cacb6caae6ca916ca746ca576ca3b6ca1e6ca,
        0x016c9e56c9c86c9ac6c9906c9746c9576c93b6c91f6c9046c8e86c8cc6c8b06c,
        0x8956c8796c85e6c8426c8276c80c6c7f16c7d66c7bb6c7a06c7856c76a6c7506,
        0xc7356c71a6c7006c6e66c6cb6c6b16c6976c67d6c6636c6496c62f6c6156c5fb,
        0x6c5e26c5c86c5ae6c5956c57c6c5626c5496c5306c5176c4fe6c4e56c4cc6c4b,
        0x36c49a6c4826c4696c4506c4386c41f6c4076c3ef6c3d76c3be6c3a66c38e6c3,
        0x766c35f6c3476c32f6c3176c3006c2e86c2d16c2b96c2a26c28b6c2736c25c6c,
        0x2456c22e6c2176c2006c1ea6c1d36c1bc6c1a66c18f6c1786c1626c14c6c1356,
        0xc11f6c1096c0f36c0dd6c0c76c0b16c09b6c0856c0706c05a6c0446c02f6c019,
        0x6c0046bfee6bfd96bfc46bfaf6bf9a6bf856bf706bf5b6bf466bf316bf1c6bf0,
        0x86bef36bedf6beca6beb66bea16be8d6be796be656be506be3c6be286be146be,
        0x006bded6bdd96bdc56bdb26bd9e6bd8a6bd776bd646bd506bd3d6bd2a6bd176b,
        0xd036bcf06bcdd6bcca6bcb86bca56bc926bc7f6bc6d6bc5a6bc486bc356bc236,
        0xbc106bbfe6bbec6bbda6bbc76bbb56bba36bb916bb806bb6e6bb5c6bb4a6bb39,
        0x6bb276bb156bb046baf26bae16bad06babe6baad6ba9c6ba8b6ba7a6ba696ba5,
        0x86ba476ba366ba266ba156ba046b9f46b9e36b9d36b9c26b9b26b9a26b9916b9,
        0x816b9716b9616b9516b9416b9316b9216b9116b9016b8f26b8e26b8d26b8c36b,
        0x8b36b8a46b8956b8856b8766b8676b8586b8496b83a6b82b6b81c6b80d6b7fe6,
        0xb7ef6b7e06b7d26b7c36b7b56b7a66b7986b7896b77b6b76d6b75e6b7506b742,
        0x6b7346b7266b7186b70a6b6fc6b6ee6b6e16b6d36b6c56b6b86b6aa6b69d6b68,
        0xf6b6826b6746b6676b65a6b64d6b6406b6336b6266b6196b60c6b5ff6b5f26b5,
        0xe56b5d96b5cc6b5bf6b5b36b5a66b59a6b58e6b5816b5756b5696b55d6b5506b,
        0x5446b5386b52c6b5216b5156b5096b4fd6b4f16b4e66b4da6b4cf6b4c36b4b86,
        0xb4ac6b4a16b4966b48b6b47f6b4746b4696b45e6b4536b4486b43e6b4336b428,
        0x6b41d6b4136b4086b3fe6b3f36b3e96b3de6b3d46b3ca6b3c06b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b3706b3666b35c6b3536b3496b33f6b3366b32d6b3,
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
        0x7c3e37c3717c2907c14c7bfaf7bdcb7bbaa7b95a7b6ea7b4627b1c97af2b7ac8,
        0xb7a9ee7a7557a4c57a24179fc979d5d79afe798ac7966a794347920b78fef78d,
        0xe078bde789e7787fc7861c784487827e780be77f0977d5c77bb977a1e7788c77,
        0x7037758177406772937712776fc276e6376d0b76bb976a6d76927767e6766aa7,
        0x65747644376317761ef760cc75fae75e9375d7e75c6c75b5e75a547594e7584b,
        0x7574c756517555875463753727528375197750af74fc974ee674e0674d2874c4,
        0xe74b7574a9f749cc748fb7482c7476074696745ce745087444574383742c3742,
        0x067414a7409073fd873f2273e6d73dbb73d0a73c5b73bad73b0173a57739ae73,
        0x90673861737bc7371a73678735d87353a7349c7340073366732cc732347319d7,
        0x31087307372fe072f4e72ebd72e2d72d9f72d1172c8572bf972b6f72ae672a5d,
        0x729d672950728cb72846727c372740726bf7263e725bf72540724c272445723c,
        0x87234d722d272259721e072168720f07207a7200471f8f71f1a71ea771e3471d,
        0xc271d5071ce071c7071c0071b9271b2471ab671a4a719de71972719087189e71,
        0x834717cb71763716fb716947162e715c871562714fe7149971436713d3713707,
        0x130e712ac7124b711eb7118b7112c710cd7106e7101070fb370f5670efa70e9e,
        0x70e4270de770d8c70d3270cd970c7f70c2770bce70b7670b1f70ac870a7170a1,
        0xb709c5709707091b708c7708727081f707cb7077870726706d47068270630705,
        0xdf7058f7053e704ef7049f7045070401703b27036470316702c97027c7022f70,
        0x1e3701977014b700ff700b47006a7001f6ffd56ff8b6ff426fef86feb06fe676,
        0xfe1f6fdd76fd8f6fd486fd016fcba6fc736fc2d6fbe76fba26fb5c6fb176fad2,
        0x6fa8e6fa4a6fa066f9c26f97f6f93c6f8f96f8b66f8746f8326f7f06f7ae6f76,
        0xd6f72c6f6eb6f6aa6f66a6f62a6f5ea6f5aa6f56b6f52c6f4ed6f4af6f4706f4,
        0x326f3f46f3b66f3796f33c6f2ff6f2c26f2856f2496f20d6f1d16f1956f15a6f,
        0x11e6f0e36f0a96f06e6f0336eff96efbf6ef856ef4c6ef136eed96eea06ee686,
        0xee2f6edf76edbe6ed866ed4f6ed176ece06eca86ec716ec3b6ec046ebce6eb97,
        0x6eb616eb2b6eaf66eac06ea8b6ea556ea206e9ec6e9b76e9826e94e6e91a6e8e,
        0x66e8b26e87f6e84b6e8186e7e56e7b26e77f6e74d6e71a6e6e86e6b66e6846e6,
        0x526e6216e5ef6e5be6e58d6e55c6e52b6e4fa6e4ca6e4996e4696e4396e4096e,
        0x3d96e3aa6e37a6e34b6e31c6e2ed6e2be6e28f6e2616e2326e2046e1d66e1a86,
        0xe17a6e14c6e11f6e0f16e0c46e0976e06a6e03d6e0106dfe46dfb76df8b6df5f,
        0x6df336df076dedb6deaf6de846de596de2d6de026ddd76ddac6dd826dd576dd2,
        0xc6dd026dcd86dcae6dc846dc5a6dc306dc076dbdd6dbb46db8b6db616db386db,
        0x106dae76dabe6da966da6d6da456da1d6d9f56d9cd6d9a56d97d6d9566d92e6d,
        0x9076d8e06d8b86d8916d86b6d8446d81d6d7f76d7d06d7aa6d7846d75d6d7376,
        0xd7116d6ec6d6c66d6a06d67b6d6566d6306d60b6d5e66d5c16d59c6d5786d553,
        0x6d52e6d50a6d4e66d4c16d49d6d4796d4556d4326d40e6d3ea6d3c76d3a36d38,
        0x06d35d6d33a6d3176d2f46d2d16d2ae6d28c6d2696d2476d2246d2026d1e06d1,
        0xbe6d19c6d17a6d1586d1376d1156d0f36d0d26d0b16d0906d06e6d04d6d02c6d,
        0x00c6cfeb6cfca6cfaa6cf896cf696cf486cf286cf086cee86cec86cea86ce896,
        0xce696ce496ce2a6ce0a6cdeb6cdcc6cdad6cd8d6cd6e6cd506cd316cd126ccf3,
        0x6ccd56ccb66cc986cc7a6cc5b6cc3d6cc1f6cc016cbe36cbc56cba86cb8a6cb6,
        0xc6cb4f6cb316cb146caf76cada6cabd6caa06ca836ca666ca496ca2c6ca106c9,
        0xf36c9d76c9ba6c99e6c9826c9656c9496c92d6c9116c8f66c8da6c8be6c8a36c,
        0x8876c86c6c8506c8356c81a6c7fe6c7e36c7c86c7ad6c7926c7786c75d6c7426,
        0xc7286c70d6c6f36c6d86c6be6c6a46c68a6c6706c6566c63c6c6226c6086c5ee,
        0x6c5d56c5bb6c5a26c5886c56f6c5566c53c6c5236c50a6c4f16c4d86c4bf6c4a,
        0x76c48e6c4756c45d6c4446c42c6c4136c3fb6c3e36c3cb6c3b26c39a6c3826c3,
        0x6b6c3536c33b6c3236c30c6c2f46c2dc6c2c56c2ae6c2966c27f6c2686c2516c,
        0x23a6c2236c20c6c1f56c1de6c1c76c1b16c19a6c1846c16d6c1576c1416c12a6,
        0xc1146c0fe6c0e86c0d26c0bc6c0a66c0906c07a6c0656c04f6c0396c0246c00f,
        0x6bff96bfe46bfcf6bfb96bfa46bf8f6bf7a6bf656bf506bf3b6bf276bf126bef,
        0xd6bee96bed46bec06beab6be976be836be6f6be5a6be466be326be1e6be0a6bd,
        0xf76bde36bdcf6bdbb6bda86bd946bd816bd6d6bd5a6bd476bd336bd206bd0d6b,
        0xcfa6bce76bcd46bcc16bcae6bc9b6bc896bc766bc636bc516bc3e6bc2c6bc196,
        0xbc076bbf56bbe36bbd16bbbe6bbac6bb9a6bb886bb776bb656bb536bb416bb30,
        0x6bb1e6bb0d6bafb6baea6bad86bac76bab66baa56ba946ba826ba716ba616ba5,
        0x06ba3f6ba2e6ba1d6ba0d6b9fc6b9eb6b9db6b9ca6b9ba6b9aa6b9996b9896b9,
        0x796b9696b9596b9496b9396b9296b9196b9096b8fa6b8ea6b8da6b8cb6b8bb6b,
        0x8ac6b89c6b88d6b87e6b86e6b85f6b8506b8416b8326b8236b8146b8056b7f66,
        0xb7e86b7d96b7ca6b7bc6b7ad6b79f6b7906b7826b7746b7656b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e76b6da6b6cc6b6be6b6b16b6a36b6966b68,
        0x86b67b6b66e6b6616b6536b6466b6396b62c6b61f6b6126b6056b5f86b5ec6b5,
        0xdf6b5d26b5c66b5b96b5ad6b5a06b5946b5876b57b6b56f6b5636b5576b54a6b,
        0x53e6b5326b5266b51b6b50f6b5036b4f76b4ec6b4e06b4d46b4c96b4be6b4b26,
        0xb4a76b49b6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42d6b423,
        0x6b4186b40d6b4036b3f86b3ee6b3e46b3d96b3cf6b3c56b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3756b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1f6b3156b30c6b3036b2fa6b2f16b2e86b2df6b2d66b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2996b2906b2886b27f6b2776b26f6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21f6b2176b20f6b2086b2006b1f86b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cd6b1c56b1be6b1b76b1b06b1aa6b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1556b14e6b1486b1426b13c6b1,
        0x366b1306b12b6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 209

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
        checkHeight grid (reachTick 140 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 209 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 209 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 209 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 209 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P209
