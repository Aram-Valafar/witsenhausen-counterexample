import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3c37d3107d1ee7d06a7ce927cc7d7ca2a7c7b77c5287c2867bfdb7bd3,
        0x17ba887b7e57b5497b2bb7b0397adc67ab5f7a9067a6bc7a4827a2557a03479e,
        0x2179c1d79a2379837796557947f792b5790f578f3f78d9378bef78a56788c578,
        0x73b785bb78442782d0781657800277ea577d4f77bff77ab57797177832776f97,
        0x75c5774967736d77247771277700b76ef376de076cd176bc676abf769bb768bb,
        0x767bf766c6765d1764df763f0763047621b761357605275f7275e9575dba75ce,
        0x275c0c75b3a75a697599b758cf758057573e75679755b6754f57543675379752,
        0xbe752057514e7509974fe674f3474e8474dd674d2974c7e74bd574b2d74a8774,
        0x9e27493f7489e747fd7475f746c1746257458a744f174459743c27432d742987,
        0x420574173740e37405373fc573f3873eab73e2073d9673d0d73c8573bff73b79,
        0x73af473a70739ed7396b738ea7386a737eb7376d736ef73673735f77357c7350,
        0x273489734117339973323732ad73238731c373150730dd7306b72ff972f8972f,
        0x1972eaa72e3b72dcd72d6072cf472c8872c1d72bb272b4872adf72a7672a0e72,
        0x9a772940728da728747280f727ab72747726e4726817261f725bd7255c724fb7,
        0x249b7243c723dd7237e72320722c37226672209721ae72152720f77209c72042,
        0x71fe971f9071f3771edf71e8771e3071dd971d8271d2c71cd671c8171c2d71bd,
        0x871b8471b3171ade71a8b71a38719e77199571944718f3718a37185371803717,
        0xb47176571716716c87167a7162d715e07159371546714fa714af714637141871,
        0x3cd7138371339712ef712a67125d71214711cb711837113b710f4710ac710657,
        0x101f70fd870f9270f4d70f0770ec270e7d70e3870df470db070d6c70d2970ce6,
        0x70ca370c6070c1e70bdb70b9a70b5870b1770ad570a9570a5470a14709d47099,
        0x47095470915708d670897708587081a707dc7079e7076070723706e6706a9706,
        0x6c70630705f3705b77057c7054070505704c97048f7045470419703df703a570,
        0x36b70331702f8702bf702867024d70214701dc701a47016c70134700fc700c57,
        0x008e70057700206ffe96ffb36ff7c6ff466ff106fedb6fea56fe706fe3b6fe06,
        0x6fdd16fd9c6fd686fd346fd006fccc6fc986fc646fc316fbfe6fbcb6fb986fb6,
        0x56fb336fb006face6fa9c6fa6a6fa396fa076f9d66f9a56f9746f9436f9126f8,
        0xe16f8b16f8816f8516f8216f7f16f7c16f7926f7636f7336f7046f6d66f6a76f,
        0x6786f64a6f61c6f5ed6f5bf6f5926f5646f5366f5096f4dc6f4af6f4826f4556,
        0xf4286f3fc6f3cf6f3a36f3776f34b6f31f6f2f36f2c86f29c6f2716f2456f21a,
        0x6f1ef6f1c56f19a6f16f6f1456f11b6f0f16f0c76f09d6f0736f0496f0206eff,
        0x66efcd6efa46ef7b6ef526ef296ef006eed86eeaf6ee876ee5f6ee376ee0f6ed,
        0xe76edbf6ed986ed706ed496ed226ecfb6ecd46ecad6ec866ec5f6ec396ec126e,
        0xbec6ebc66eb9f6eb796eb546eb2e6eb086eae26eabd6ea986ea726ea4d6ea286,
        0xea036e9de6e9ba6e9956e9716e94c6e9286e9046e8e06e8bc6e8986e8746e850,
        0x6e82d6e8096e7e66e7c36e79f6e77c6e7596e7376e7146e6f16e6cf6e6ac6e68,
        0xa6e6676e6456e6236e6016e5df6e5bd6e59c6e57a6e5586e5376e5166e4f46e4,
        0xd36e4b26e4916e4706e4506e42f6e40e6e3ee6e3cd6e3ad6e38d6e36d6e34d6e,
        0x32d6e30d6e2ed6e2cd6e2ae6e28e6e26f6e24f6e2306e2116e1f26e1d36e1b46,
        0xe1956e1766e1576e1396e11a6e0fc6e0de6e0bf6e0a16e0836e0656e0476e029,
        0x6e00c6dfee6dfd06dfb36df956df786df5b6df3e6df206df036dee66deca6dea,
        0xd6de906de736de576de3a6de1e6de026dde66ddc96ddad6dd916dd756dd596dd,
        0x3e6dd226dd066dceb6dccf6dcb46dc996dc7d6dc626dc476dc2c6dc116dbf66d,
        0xbdb6dbc16dba66db8c6db716db576db3c6db226db086daee6dad46daba6daa06,
        0xda866da6c6da526da396da1f6da066d9ec6d9d36d9b96d9a06d9876d96e6d955,
        0x6d93c6d9236d90a6d8f26d8d96d8c06d8a86d88f6d8776d85f6d8466d82e6d81,
        0x66d7fe6d7e66d7ce6d7b66d79f6d7876d76f6d7586d7406d7296d7116d6fa6d6,
        0xe36d6cc6d6b46d69d6d6866d66f6d6596d6426d62b6d6146d5fe6d5e76d5d16d,
        0x5ba6d5a46d58e6d5776d5616d54b6d5356d51f6d5096d4f36d4de6d4c86d4b26,
        0xd49d6d4876d4726d45c6d4476d4326d41c6d4076d3f26d3dd6d3c86d3b36d39e,
        0x6d38a6d3756d3606d34c6d3376d3236d30e6d2fa6d2e66d2d16d2bd6d2a96d29,
        0x56d2816d26d6d2596d2456d2316d21e6d20a6d1f66d1e36d1cf6d1bc6d1a96d1,
        0x956d1826d16f6d15c6d1496d1366d1236d1106d0fd6d0ea6d0d86d0c56d0b26d,
        0x0a06d08d6d07b6d0686d0566d0446d0326d01f6d00d6cffb6cfe96cfd76cfc66,
        0xcfb46cfa26cf906cf7f6cf6d6cf5c6cf4a6cf396cf276cf166cf056cef46cee2,
        0x6ced16cec06ceaf6ce9e6ce8d6ce7d6ce6c6ce5b6ce4b6ce3a6ce296ce196ce0,
        0x96cdf86cde86cdd86cdc76cdb76cda76cd976cd876cd776cd676cd576cd486cd,
        0x386cd286cd196cd096ccfa6ccea6ccdb6cccb6ccbc6ccad6cc9e6cc8e6cc7f6c,
        0xc706cc616cc526cc446cc356cc266cc176cc096cbfa6cbec6cbdd6cbcf6cbc06,
        0xcbb26cba46cb956cb876cb796cb6b6cb5d6cb4f6cb416cb336cb256cb186cb0a,
        0x6cafc6caef6cae16cad46cac66cab96caab6ca9e6ca916ca846ca776ca696ca5,
        0xc6ca4f6ca426ca366ca296ca1c6ca0f6ca036c9f66c9e96c9dd6c9d06c9c46c9,
        0xb86c9ab6c99f6c9936c9876c97b6c96f6c9636c9576c94b6c93f6c9336c9276c,
        0x91c6c9106c9046c8f96c8ed6c8e26c8d76c8cb6c8c06c8b56c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85d6c8526c8476c83c6c8326c8276c81d6c8126c808,
        0x6c7fd6c7f36c7e96c7df6c7d46c7ca6c7c06c7b66c7ac6c7a26c7996c78f6c78,
        0x56c77b6c7726c7686c75e6c7556c74c6c7426c7396c72f6c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cd6c6c46c6bb6c6b36c6aa6c6a26c,
        0x6996c6916c6896c6806c6786c6706c6686c6606c6586c6506c6486c6406c6386,
        0xc6306c6296c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e66c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5866c57,
        0xf6c5796c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5146c50e6c5096c5036c4fe6c4f96c4f46c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4936c48e6c48b6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4566c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3e27d3697d27e7d1297cf7a7cd837cb4e7c8eb7c6697c3d07c1297be7f7bbd,
        0x57b92f7b6907b3fb7b1747aef97ac8d7aa2d7a7dc7a59a7a3677a14079f2679d,
        0x1b79b1c7992a797437956779397791d27901778e6678cbf78b207898b787fe78,
        0x679784fc7838778219780b277f5277df877ca577b5877a11778d0777947765d7,
        0x752c77400772d9771b67709876f7e76e6976d5876c4b76b4176a3c7693a7683c,
        0x767427664b7655776466763797628f761a7760c375fe275f0375e2775d4d75c7,
        0x775ba275ad175a01759347586a757a1756db756177555575495753d77531b752,
        0x61751a9750f37503f74f8c74edb74e2c74d7f74cd374c2974b8174ada74a3474,
        0x990748ee7484d747ae7471074673745d77453d744a57440d74377742e27424f7,
        0x41bc7412b7409b7400c73f7e73ef173e6673ddb73d5273cc973c4273bbb73b36,
        0x73ab273a2e739ac7392a738aa7382a737ac7372e736b173635735b97353f734c,
        0x67344d733d57335e732e873272731fd7318973116730a47303272fc172f5172e,
        0xe172e7272e0472d9772d2a72cbe72c5272be772b7d72b1372aaa72a42729da72,
        0x9737290d728a772842727dd7277972715726b272650725ee7258c7252c724cb7,
        0x246b7240c723ad7234f722f27229472238721db7218072124720ca7206f72015,
        0x71fbc71f6371f0b71eb371e5b71e0471dad71d5771d0171cac71c5771c0271ba,
        0xe71b5a71b0771ab471a6271a0f719be7196c7191b718cb7187b7182b717db717,
        0x8c7173d716ef716a17165371606715b97156d71520714d4714897143e713f371,
        0x3a87135e71314712ca7128171238711ef711a77115f71117710d071089710427,
        0x0ffc70fb570f6f70f2a70ee570e9f70e5b70e1670dd270d8e70d4b70d0770cc4,
        0x70c8170c3f70bfc70bba70b7970b3770af670ab570a7470a34709f4709b47097,
        0x470935708f5708b67087870839707fb707bd7077f7074270704706c77068a706,
        0x4e70612705d5705997055e70522704e7704ac7047170437703fc703c27038870,
        0x34e70315702db702a27026970231701f8701c0701887015070118700e0700a97,
        0x00727003b700046ffce6ff976ff616ff2b6fef56fec06fe8a6fe556fe206fdeb,
        0x6fdb76fd826fd4e6fd1a6fce66fcb26fc7e6fc4b6fc176fbe46fbb16fb7f6fb4,
        0xc6fb1a6fae76fab56fa836fa526fa206f9ee6f9bd6f98c6f95b6f92a6f8fa6f8,
        0xc96f8996f8696f8396f8096f7d96f7aa6f77a6f74b6f71c6f6ed6f6be6f6906f,
        0x6616f6336f6056f5d66f5a96f57b6f54d6f5206f4f26f4c56f4986f46b6f43e6,
        0xf4126f3e56f3b96f38d6f3616f3356f3096f2dd6f2b26f2866f25b6f2306f205,
        0x6f1da6f1af6f1856f15a6f1306f1066f0dc6f0b26f0886f05e6f0346f00b6efe,
        0x26efb86ef8f6ef666ef3d6ef156eeec6eec46ee9b6ee736ee4b6ee236edfb6ed,
        0xd36edac6ed846ed5d6ed356ed0e6ece76ecc06ec996ec726ec4c6ec256ebff6e,
        0xbd96ebb26eb8c6eb666eb416eb1b6eaf56ead06eaaa6ea856ea606ea3b6ea166,
        0xe9f16e9cc6e9a76e9836e95e6e93a6e9166e8f26e8ce6e8aa6e8866e8626e83f,
        0x6e81b6e7f86e7d46e7b16e78e6e76b6e7486e7256e7026e6e06e6bd6e69b6e67,
        0x86e6566e6346e6126e5f06e5ce6e5ac6e58b6e5696e5486e5266e5056e4e46e4,
        0xc36e4a26e4816e4606e43f6e41f6e3fe6e3de6e3bd6e39d6e37d6e35d6e33d6e,
        0x31d6e2fd6e2dd6e2bd6e29e6e27e6e25f6e2406e2206e2016e1e26e1c36e1a46,
        0xe1856e1676e1486e12a6e10b6e0ed6e0ce6e0b06e0926e0746e0566e0386e01a,
        0x6dffd6dfdf6dfc26dfa46df876df696df4c6df2f6df126def56ded86debb6de9,
        0xe6de826de656de496de2c6de106ddf46ddd76ddbb6dd9f6dd836dd676dd4c6dd,
        0x306dd146dcf96dcdd6dcc26dca66dc8b6dc706dc556dc3a6dc1f6dc046dbe96d,
        0xbce6dbb36db996db7e6db646db496db2f6db156dafb6dae16dac76daad6da936,
        0xda796da5f6da456da2c6da126d9f96d9df6d9c66d9ad6d9946d97b6d9626d949,
        0x6d9306d9176d8fe6d8e56d8cd6d8b46d89c6d8836d86b6d8536d83a6d8226d80,
        0xa6d7f26d7da6d7c26d7aa6d7936d77b6d7636d74c6d7346d71d6d7066d6ee6d6,
        0xd76d6c06d6a96d6926d67b6d6646d64d6d6366d6206d6096d5f26d5dc6d5c66d,
        0x5af6d5996d5836d56c6d5566d5406d52a6d5146d4fe6d4e96d4d36d4bd6d4a86,
        0xd4926d47c6d4676d4526d43c6d4276d4126d3fd6d3e86d3d36d3be6d3a96d394,
        0x6d37f6d36b6d3566d3416d32d6d3186d3046d2f06d2db6d2c76d2b36d29f6d28,
        0xb6d2776d2636d24f6d23b6d2286d2146d2006d1ed6d1d96d1c66d1b26d19f6d1,
        0x8c6d1796d1656d1526d13f6d12c6d1196d1066d0f46d0e16d0ce6d0bc6d0a96d,
        0x0966d0846d0726d05f6d04d6d03b6d0296d0166d0046cff26cfe06cfce6cfbd6,
        0xcfab6cf996cf876cf766cf646cf536cf416cf306cf1f6cf0d6cefc6ceeb6ceda,
        0x6cec96ceb86cea76ce966ce856ce746ce646ce536ce426ce326ce216ce116ce0,
        0x06cdf06cde06cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd506cd406cd,
        0x306cd206cd116cd016ccf26cce26ccd36ccc46ccb46cca56cc966cc876cc786c,
        0xc696cc5a6cc4b6cc3c6cc2d6cc1f6cc106cc016cbf36cbe46cbd66cbc76cbb96,
        0xcbab6cb9c6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1e6cb116cb03,
        0x6caf56cae86cada6cacd6cabf6cab26caa56ca976ca8a6ca7d6ca706ca636ca5,
        0x66ca496ca3c6ca2f6ca226ca166ca096c9fc6c9f06c9e36c9d76c9ca6c9be6c9,
        0xb16c9a56c9996c98d6c9816c9756c9696c95d6c9516c9456c9396c92d6c9216c,
        0x9166c90a6c8ff6c8f36c8e86c8dc6c8d16c8c66c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84c6c8426c8376c82d6c8226c8176c80d6c803,
        0x6c7f86c7ee6c7e46c7da6c7cf6c7c56c7bb6c7b16c7a76c79e6c7946c78a6c78,
        0x06c7766c76d6c7636c75a6c7506c7476c73d6c7346c72b6c7226c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e36c6da6c6d16c6c86c6c06c6b76c6ae6c6a66c69d6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6166c60e6c6076c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b16c5aa6c5a36c59d6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4686c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 213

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
        checkHeight grid (reachTick 145 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 213 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 213 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 213 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 213 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 213 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 213 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 213 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P213
