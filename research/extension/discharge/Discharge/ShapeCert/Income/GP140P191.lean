import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfa77be877bc977b9f77b6977b2977adc77a8577a24779b877943778c,
        0x47783d777ad7771677677775d17752577472773ba772fd7723c77175770ab76f,
        0xde76f0d76e3a76d6476c8b76bb176ad6769f97691a7683c7675c7667c7659c76,
        0x4bb763da762fa7621a7613a7605b75f7c75e9e75dc175ce575c0a75b3075a577,
        0x597f758a8757d2756fe7562b7555975488753b9752eb7521f751547508a74fc2,
        0x74efb74e3674d7274caf74bee74b2e74a70749b3748f77483d74785746cd7461,
        0x774563744b0743fe7434d7429e741f0741437409873fee73f4573e9e73df773d,
        0x5273caf73c0c73b6b73aca73a2b7398d738f173855737bb7372173689735f273,
        0x55c734c773433733a07330e7327d731ed7315e730d07304372fb772f2c72ea27,
        0x2e1972d9172d0972c8372bfd72b7972af572a72729f07296e728ee7286e727f0,
        0x72772726f472678725fc72581725077248e724157239d72326722b07223a721c,
        0x572151720dd7206a71ff871f8671f1571ea571e3571dc771d5871cea71c7d71c,
        0x1171ba571b3a71acf71a65719fb719937192a718c27185b717f57178e7172971,
        0x6c47165f715fb7159871535714d37147171410713af7134e712ee7128f712307,
        0x11d27117471116710b97105d7100170fa570f4a70eef70e9570e3b70de270d89,
        0x70d3070cd870c8070c2970bd270b7c70b2670ad070a7b70a26709d27097d7092,
        0xa708d67088470831707df7078d7073c706ea7069a70649705f9705aa7055a705,
        0x0b704bd7046f70421703d37038670339702ec702a07025470209701bd7017270,
        0x128700dd700937004a700006ffb76ff6e6ff266fede6fe966fe4e6fe076fdc06,
        0xfd796fd326fcec6fca66fc616fc1b6fbd66fb916fb4d6fb096fac56fa816fa3d,
        0x6f9fa6f9b76f9756f9326f8f06f8ae6f86c6f82b6f7ea6f7a96f7686f7286f6e,
        0x86f6a86f6686f6286f5e96f5aa6f56b6f52d6f4ef6f4b16f4736f4356f3f86f3,
        0xbb6f37e6f3416f3046f2c86f28c6f2506f2146f1d96f19e6f1636f1286f0ed6f,
        0x0b36f0796f03f6f0056efcb6ef926ef596ef206eee76eeaf6ee766ee3e6ee066,
        0xedce6ed976ed5f6ed286ecf16ecba6ec836ec4d6ec166ebe06ebaa6eb756eb3f,
        0x6eb0a6ead46ea9f6ea6a6ea366ea016e9cd6e9996e9656e9316e8fd6e8ca6e89,
        0x66e8636e8306e7fd6e7cb6e7986e7666e7346e7026e6d06e69e6e66c6e63b6e6,
        0x0a6e5d96e5a86e5776e5466e5166e4e66e4b56e4856e4566e4266e3f66e3c76e,
        0x3986e3696e33a6e30b6e2dc6e2ae6e27f6e2516e2236e1f56e1c76e1996e16c6,
        0xe13e6e1116e0e46e0b76e08a6e05e6e0316e0046dfd86dfac6df806df546df28,
        0x6defd6ded16dea66de7a6de4f6de246ddf96ddcf6dda46dd7a6dd4f6dd256dcf,
        0xb6dcd16dca76dc7d6dc546dc2a6dc016dbd76dbae6db856db5c6db346db0b6da,
        0xe26daba6da926da696da416da196d9f16d9ca6d9a26d97b6d9536d92c6d9056d,
        0x8de6d8b76d8906d8696d8436d81c6d7f66d7cf6d7a96d7836d75d6d7376d7126,
        0xd6ec6d6c66d6a16d67c6d6576d6316d60c6d5e86d5c36d59e6d5796d5556d531,
        0x6d50c6d4e86d4c46d4a06d47c6d4586d4356d4116d3ee6d3ca6d3a76d3846d36,
        0x16d33e6d31b6d2f86d2d56d2b36d2906d26e6d24c6d2296d2076d1e56d1c36d1,
        0xa16d1806d15e6d13d6d11b6d0fa6d0d86d0b76d0966d0756d0546d0336d0136c,
        0xff26cfd16cfb16cf916cf706cf506cf306cf106cef06ced06ceb06ce916ce716,
        0xce526ce326ce136cdf46cdd46cdb56cd966cd776cd596cd3a6cd1b6ccfd6ccde,
        0x6ccc06cca16cc836cc656cc476cc296cc0b6cbed6cbcf6cbb26cb946cb776cb5,
        0x96cb3c6cb1f6cb016cae46cac76caaa6ca8d6ca716ca546ca376ca1b6c9fe6c9,
        0xe26c9c56c9a96c98d6c9716c9556c9396c91d6c9016c8e66c8ca6c8ae6c8936c,
        0x8776c85c6c8416c8266c80b6c7f06c7d56c7ba6c79f6c7846c7696c74f6c7346,
        0xc71a6c6ff6c6e56c6cb6c6b16c6976c67d6c6636c6496c62f6c6156c5fc6c5e2,
        0x6c5c86c5af6c5966c57c6c5636c54a6c5316c5186c4ff6c4e66c4cd6c4b46c49,
        0xc6c4836c46a6c4526c4396c4216c4096c3f16c3d86c3c06c3a86c3906c3796c3,
        0x616c3496c3316c31a6c3026c2eb6c2d36c2bc6c2a56c28d6c2766c25f6c2486c,
        0x2316c21a6c2036c1ed6c1d66c1bf6c1a96c1926c17c6c1656c14f6c1396c1236,
        0xc10d6c0f66c0e06c0cb6c0b56c09f6c0896c0736c05e6c0486c0336c01d6c008,
        0x6bff36bfdd6bfc86bfb36bf9e6bf896bf746bf5f6bf4a6bf366bf216bf0c6bef,
        0x86bee36becf6beba6bea66be926be7e6be696be556be416be2d6be196be066bd,
        0xf26bdde6bdca6bdb76bda36bd906bd7c6bd696bd566bd426bd2f6bd1c6bd096b,
        0xcf66bce36bcd06bcbd6bcaa6bc986bc856bc726bc606bc4d6bc3b6bc296bc166,
        0xbc046bbf26bbe06bbcd6bbbb6bba96bb986bb866bb746bb626bb506bb3f6bb2d,
        0x6bb1c6bb0a6baf96bae76bad66bac56bab46baa36ba916ba806ba6f6ba5f6ba4,
        0xe6ba3d6ba2c6ba1b6ba0b6b9fa6b9ea6b9d96b9c96b9b96b9a86b9986b9886b9,
        0x786b9686b9586b9486b9386b9286b9186b9086b8f96b8e96b8d96b8ca6b8ba6b,
        0x8ab6b89c6b88c6b87d6b86e6b85f6b8506b8406b8316b8236b8146b8056b7f66,
        0xb7e76b7d96b7ca6b7bc6b7ad6b79f6b7906b7826b7746b7656b7576b7496b73b,
        0x6b72d6b71f6b7116b7036b6f56b6e86b6da6b6cc6b6bf6b6b16b6a46b6966b68,
        0x96b67b6b66e6b6616b6546b6476b63a6b62d6b6206b6136b6066b5f96b5ec6b5,
        0xe06b5d36b5c66b5ba6b5ad6b5a16b5956b5886b57c6b5706b5646b5576b54b6b,
        0x53f6b5336b5286b51c6b5106b5046b4f86b4ed6b4e16b4d66b4ca6b4bf6b4b36,
        0xb4a86b49d6b4926b4866b47b6b4706b4656b45a6b44f6b4446b43a6b42f6b424,
        0x6b41a6b40f6b4046b3fa6b3ef6b3e56b3db6b3d06b3c66b3bc6b3b26b3a86b39,
        0xe6b3946b38a6b3806b3766b36c6b3636b3596b3506b3466b33c6b3336b32a6b3,
        0x206b3176b30e6b3056b2fb6b2f26b2e96b2e06b2d76b2cf6b2c66b2bd6b2b46b,
        0x2ac6b2a36b29a6b2926b2896b2816b2796b2706b2686b2606b2586b2506b2486,
        0xb2406b2386b2306b2286b2206b2196b2116b2096b2026b1fa6b1f36b1ec6b1e4,
        0x6b1dd6b1d66b1cf6b1c76b1c06b1b96b1b26b1ab6b1a56b19e6b1976b1906b18,
        0xa6b1836b17d6b1766b1706b1696b1636b15d6b1566b1506b14a6b1446b13e6b1,
        0x386b1326b12c6b1276b1216b11b6b1166b1106b10a6b1056b1006b0fa6b0f56b,
        0x0f06b0eb6b0e56b0e06b0db6b0d66b0d16b0cd6b0c86b0c36b0be6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a36b09f6b09b6b0976b0926b08e6b08a6b0866b0826b07f,
        0x6b07b6b0776b0736b0706b06c6b0696b0656b0626b05e6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfd77bf177bd977bb477b8477b4977b0277ab177a54779ee7797d779037788,
        0x1777f577761776c6776237757a774cb774167735b7729c771d8771107704476f,
        0x7576ea376dce76cf776c1e76b4376a6676989768ab767cb766eb7660b7652a76,
        0x44a7636976289761a9760ca75feb75f0d75e2f75d5375c7775b9c75ac3759ea7,
        0x59137583c7576775694755c1754f0754207535175284751b9750ee7502574f5e,
        0x74e9874dd374d1074c4e74b8d74acf74a11749557489a747e17472974672745b,
        0xd7450974456743a5742f57424674199740ed7404373f9973ef173e4a73da573d,
        0x0073c5d73bbb73b1a73a7b739dc7393f738a3738087376e736d57363d735a773,
        0x5117347c733e973356732c573235731a5731177308972ffd72f7172ee772e5d7,
        0x2dd572d4d72cc672c4072bbb72b3672ab372a31729af7292e728ae7282f727b0,
        0x72733726b67263a725bf72544724ca72451723d972362722eb72275721ff7218,
        0xb72117720a47203171fbf71f4e71edd71e6d71dfe71d8f71d2171cb471c4771b,
        0xdb71b6f71b0471a9a71a30719c77195e718f67188f71828717c17175b716f671,
        0x6917162d715ca7156671504714a271440713df7137e7131e712bf71260712017,
        0x11a371145710e87108b7102f70fd370f7770f1d70ec270e6870e0e70db570d5c,
        0x70d0470cac70c5570bfe70ba770b5170afb70aa570a50709fc709a7709537090,
        0x0708ad7085a70808707b67076470713706c27067170621705d17058270533704,
        0xe47049670448703fa703ac7035f70313702c67027a7022e701e3701987014d70,
        0x102700b87006e700256ffdc6ff936ff4a6ff026feba6fe726fe2a6fde36fd9c6,
        0xfd566fd0f6fcc96fc836fc3e6fbf96fbb46fb6f6fb2b6fae76faa36fa5f6fa1c,
        0x6f9d96f9966f9536f9116f8cf6f88d6f84c6f80a6f7c96f7896f7486f7086f6c,
        0x86f6886f6486f6096f5ca6f58b6f54c6f50e6f4d06f4926f4546f4166f3d96f3,
        0x9c6f35f6f3236f2e66f2aa6f26e6f2326f1f76f1bb6f1806f1456f10b6f0d06f,
        0x0966f05c6f0226efe86efaf6ef756ef3c6ef036eecb6ee926ee5a6ee226edea6,
        0xedb26ed7b6ed436ed0c6ecd56ec9f6ec686ec326ebfb6ebc56eb8f6eb5a6eb24,
        0x6eaef6eaba6ea856ea506ea1b6e9e76e9b36e97f6e94b6e9176e8e36e8b06e87,
        0xd6e84a6e8176e7e46e7b16e77f6e74d6e71b6e6e96e6b76e6856e6546e6226e5,
        0xf16e5c06e58f6e55f6e52e6e4fe6e4ce6e49d6e46e6e43e6e40e6e3df6e3af6e,
        0x3806e3516e3226e2f36e2c56e2966e2686e23a6e20c6e1de6e1b06e1836e1556,
        0xe1286e0fb6e0ce6e0a16e0746e0476e01b6dfee6dfc26df966df6a6df3e6df12,
        0x6dee76debb6de906de656de3a6de0f6dde46ddb96dd8f6dd646dd3a6dd106dce,
        0x66dcbc6dc926dc686dc3f6dc156dbec6dbc36db9a6db716db486db1f6daf76da,
        0xce6daa66da7d6da556da2d6da056d9de6d9b66d98e6d9676d9406d9186d8f16d,
        0x8ca6d8a36d87d6d8566d82f6d8096d7e36d7bc6d7966d7706d74a6d7256d6ff6,
        0xd6d96d6b46d68e6d6696d6446d61f6d5fa6d5d56d5b06d58c6d5676d5436d51e,
        0x6d4fa6d4d66d4b26d48e6d46a6d4476d4236d3ff6d3dc6d3b96d3956d3726d34,
        0xf6d32c6d30a6d2e76d2c46d2a26d27f6d25d6d23a6d2186d1f66d1d46d1b26d1,
        0x916d16f6d14d6d12c6d10a6d0e96d0c86d0a76d0866d0656d0446d0236d0026c,
        0xfe26cfc16cfa16cf806cf606cf406cf206cf006cee06cec06cea06ce816ce616,
        0xce426ce226ce036cde46cdc56cda66cd876cd686cd496cd2a6cd0c6cced6cccf,
        0x6ccb06cc926cc746cc566cc386cc1a6cbfc6cbde6cbc16cba36cb856cb686cb4,
        0xa6cb2d6cb106caf36cad66cab96ca9c6ca7f6ca626ca466ca296ca0c6c9f06c9,
        0xd46c9b76c99b6c97f6c9636c9476c92b6c90f6c8f36c8d86c8bc6c8a16c8856c,
        0x86a6c84e6c8336c8186c7fd6c7e26c7c76c7ac6c7916c7776c75c6c7426c7276,
        0xc70d6c6f26c6d86c6be6c6a46c68a6c6706c6566c63c6c6226c6086c5ef6c5d5,
        0x6c5bc6c5a26c5896c5706c5566c53d6c5246c50b6c4f26c4d96c4c16c4a86c48,
        0xf6c4776c45e6c4466c42d6c4156c3fd6c3e56c3cc6c3b46c39c6c3846c36d6c3,
        0x556c33d6c3256c30e6c2f66c2df6c2c86c2b06c2996c2826c26b6c2546c23d6c,
        0x2266c20f6c1f86c1e16c1cb6c1b46c19d6c1876c1716c15a6c1446c12e6c1186,
        0xc1016c0eb6c0d66c0c06c0aa6c0946c07e6c0696c0536c03e6c0286c0136bffd,
        0x6bfe86bfd36bfbe6bfa96bf946bf7f6bf6a6bf556bf406bf2b6bf176bf026bee,
        0xd6bed96bec56beb06be9c6be886be746be5f6be4b6be376be236be106bdfc6bd,
        0xe86bdd46bdc16bdad6bd9a6bd866bd736bd5f6bd4c6bd396bd266bd126bcff6b,
        0xcec6bcda6bcc76bcb46bca16bc8e6bc7c6bc696bc576bc446bc326bc1f6bc0d6,
        0xbbfb6bbe96bbd76bbc46bbb26bba06bb8f6bb7d6bb6b6bb596bb486bb366bb24,
        0x6bb136bb016baf06badf6bacd6babc6baab6ba9a6ba896ba786ba676ba566ba4,
        0x56ba356ba246ba136ba036b9f26b9e16b9d16b9c16b9b06b9a06b9906b9806b9,
        0x706b9606b9506b9406b9306b9206b9106b9006b8f16b8e16b8d26b8c26b8b36b,
        0x8a36b8946b8856b8756b8666b8576b8486b8396b82a6b81b6b80c6b7fd6b7ef6,
        0xb7e06b7d16b7c36b7b46b7a66b7976b7896b77b6b76c6b75e6b7506b7426b734,
        0x6b7266b7186b70a6b6fc6b6ee6b6e16b6d36b6c56b6b86b6aa6b69d6b68f6b68,
        0x26b6756b6686b65a6b64d6b6406b6336b6266b6196b60c6b5ff6b5f36b5e66b5,
        0xd96b5cd6b5c06b5b46b5a76b59b6b58e6b5826b5766b56a6b55e6b5516b5456b,
        0x5396b52e6b5226b5166b50a6b4fe6b4f36b4e76b4db6b4d06b4c46b4b96b4ae6,
        0xb4a26b4976b48c6b4816b4766b46b6b4606b4556b44a6b43f6b4346b42a6b41f,
        0x6b4146b40a6b3ff6b3f56b3ea6b3e06b3d66b3cb6b3c16b3b76b3ad6b3a36b39,
        0x96b38f6b3856b37b6b3716b3686b35e6b3546b34b6b3416b3386b32e6b3256b3,
        0x1c6b3126b3096b3006b2f76b2ee6b2e56b2dc6b2d36b2ca6b2c16b2b96b2b06b,
        0x2a76b29f6b2966b28e6b2856b27d6b2756b26c6b2646b25c6b2546b24c6b2446,
        0xb23c6b2346b22c6b2246b21d6b2156b20d6b2066b1fe6b1f76b1ef6b1e86b1e1,
        0x6b1d96b1d26b1cb6b1c46b1bd6b1b66b1af6b1a86b1a16b19a6b1946b18d6b18,
        0x66b1806b1796b1736b16c6b1666b1606b15a6b1536b14d6b1476b1416b13b6b1,
        0x356b12f6b1296b1246b11e6b1186b1136b10d6b1086b1026b0fd6b0f86b0f26b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c56b0c16b0bc6b0b76b0b36,
        0xb0ae6b0aa6b0a66b0a16b09d6b0996b0956b0906b08c6b0886b0846b0816b07d,
        0x6b0796b0756b0726b06e6b06a6b0676b0636b0606b05d6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 191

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
        checkHeight grid (reachTick 140 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 191 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 191 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 191 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 191 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 191 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 191 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P191
