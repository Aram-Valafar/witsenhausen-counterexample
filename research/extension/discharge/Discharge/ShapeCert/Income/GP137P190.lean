import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f9777e3777c07778f7774f77704776aa77645775d477557774ce7743,
        0xc773a0772fa7724c77196770d87701476f4976e7876da276cc876be976b0676a,
        0x20769377684c7675e7666e7657d7648b76398762a4761b1760bc75fc775ed375,
        0xddf75cec75bf975b0775a157592675836757487565b75570754857539d752b57,
        0x51cf750eb7500974f2774e4874d6a74c8d74bb374ad974a027492d7485874786,
        0x746b5745e6745197444d74383742ba741f37412e7406a73fa873ee873e2973d6,
        0xb73caf73bf573b3c73a84739ce7391a73867737b57370573656735a8734fc734,
        0x52733a87330073259731b37310f7306c72fca72f2a72e8a72dec72d4f72cb372,
        0xc1872b7f72ae672a4f729b97292472890727fd7276b726da7264a725bb7252d7,
        0x24a07241472389722ff72276721ed72166720e07205a71fd571f5271ecf71e4d,
        0x71dcc71d4b71ccc71c4d71bcf71b5271ad571a5a719df71965718ec71873717f,
        0xb717847170e7169871623715af7153c714c971456713e5713747130471294712,
        0x25711b771149710dc710707100470f9970f2e70ec470e5b70df270d8970d2270,
        0xcba70c5470bee70b8870b2370abf70a5b709f77099470932708d07086f7080e7,
        0x07ae7074e706ee7068f70631705d37057570518704bc7046070404703a97034e,
        0x702f47029a70240701e77018e70136700de70087700306ffda6ff836ff2e6fed,
        0x86fe836fe2f6fddb6fd876fd336fce06fc8e6fc3b6fbe96fb986fb476faf66fa,
        0xa56fa556fa056f9b66f9676f9186f8ca6f87c6f82e6f7e16f7936f7476f6fa6f,
        0x6ae6f6626f6176f5cc6f5816f5376f4ec6f4a26f4596f4106f3c76f37e6f3356,
        0xf2ed6f2a66f25e6f2176f1d06f1896f1436f0fd6f0b76f0716f02c6efe76efa2,
        0x6ef5e6ef1a6eed66ee926ee4e6ee0b6edc86ed866ed436ed016ecbf6ec7e6ec3,
        0xc6ebfb6ebba6eb7a6eb396eaf96eab96ea796ea3a6e9fb6e9bc6e97d6e93e6e9,
        0x006e8c26e8846e8466e8096e7cc6e78f6e7526e7166e6d96e69d6e6616e6266e,
        0x5ea6e5af6e5746e5396e4fe6e4c46e48a6e4506e4166e3dc6e3a36e36a6e3306,
        0xe2f86e2bf6e2876e24e6e2166e1de6e1a76e16f6e1386e1016e0ca6e0936e05c,
        0x6e0266dff06dfba6df846df4e6df196dee36deae6de796de456de106dddb6dda,
        0x76dd736dd3f6dd0b6dcd86dca46dc716dc3e6dc0b6dbd86dba66db736db416db,
        0x0f6dadd6daab6da796da486da166d9e56d9b46d9836d9526d9226d8f16d8c16d,
        0x8916d8616d8316d8026d7d26d7a36d7736d7446d7156d6e76d6b86d6896d65b6,
        0xd62d6d5ff6d5d16d5a36d5756d5486d51a6d4ed6d4c06d4936d4666d4396d40d,
        0x6d3e06d3b46d3886d35c6d3306d3046d2d86d2ad6d2816d2566d22b6d2006d1d,
        0x56d1aa6d1806d1556d12b6d1006d0d66d0ac6d0826d0596d02f6d0056cfdc6cf,
        0xb36cf896cf606cf376cf0f6cee66cebd6ce956ce6c6ce446ce1c6cdf46cdcc6c,
        0xda46cd7d6cd556cd2e6cd076ccdf6ccb86cc916cc6a6cc446cc1d6cbf66cbd06,
        0xcbaa6cb836cb5d6cb376cb116caec6cac66caa06ca7b6ca556ca306ca0b6c9e6,
        0x6c9c16c99c6c9776c9536c92e6c90a6c8e56c8c16c89d6c8796c8556c8316c80,
        0xe6c7ea6c7c66c7a36c7806c75c6c7396c7166c6f36c6d06c6ae6c68b6c6686c6,
        0x466c6246c6016c5df6c5bd6c59b6c5796c5576c5366c5146c4f26c4d16c4b06c,
        0x48e6c46d6c44c6c42b6c40a6c3e96c3c96c3a86c3886c3676c3476c3266c3066,
        0xc2e66c2c66c2a66c2866c2676c2476c2276c2086c1e96c1c96c1aa6c18b6c16c,
        0x6c14d6c12e6c10f6c0f06c0d26c0b36c0956c0766c0586c03a6c01c6bffe6bfe,
        0x06bfc26bfa46bf866bf696bf4b6bf2d6bf106bef36bed56beb86be9b6be7e6be,
        0x616be446be286be0b6bdee6bdd26bdb56bd996bd7d6bd606bd446bd286bd0c6b,
        0xcf06bcd46bcb86bc9d6bc816bc666bc4a6bc2f6bc136bbf86bbdd6bbc26bba76,
        0xbb8c6bb716bb566bb3b6bb216bb066baec6bad16bab76ba9d6ba826ba686ba4e,
        0x6ba346ba1a6ba006b9e66b9cd6b9b36b99a6b9806b9676b94d6b9346b91b6b90,
        0x26b8e86b8cf6b8b66b89e6b8856b86c6b8536b83b6b8226b80a6b7f16b7d96b7,
        0xc16b7a86b7906b7786b7606b7486b7316b7196b7016b6e96b6d26b6ba6b6a36b,
        0x68b6b6746b65d6b6466b62e6b6176b6006b5e96b5d36b5bc6b5a56b58e6b5786,
        0xb5616b54b6b5346b51e6b5086b4f16b4db6b4c56b4af6b4996b4836b46d6b458,
        0x6b4426b42c6b4176b4016b3ec6b3d66b3c16b3ac6b3966b3816b36c6b3576b34,
        0x26b32d6b3186b3046b2ef6b2da6b2c66b2b16b29d6b2886b2746b2606b24b6b2,
        0x376b2236b20f6b1fb6b1e76b1d36b1c06b1ac6b1986b1846b1716b15d6b14a6b,
        0x1376b1236b1106b0fd6b0ea6b0d76b0c36b0b16b09e6b08b6b0786b0656b0536,
        0xb0406b02d6b01b6b0086aff66afe46afd16afbf6afad6af9b6af896af776af65,
        0x6af536af416af306af1e6af0c6aefb6aee96aed86aec66aeb56aea46ae926ae8,
        0x16ae706ae5f6ae4e6ae3d6ae2c6ae1b6ae0b6adfa6ade96add96adc86adb76ad,
        0xa76ad976ad866ad766ad666ad566ad466ad356ad256ad166ad066acf66ace66a,
        0xcd66acc76acb76aca76ac986ac896ac796ac6a6ac5b6ac4b6ac3c6ac2d6ac1e6,
        0xac0f6ac006abf16abe26abd46abc56abb66aba76ab996ab8a6ab7c6ab6e6ab5f,
        0x6ab516ab436ab346ab266ab186ab0a6aafc6aaee6aae16aad36aac56aab76aaa,
        0xa6aa9c6aa8e6aa816aa746aa666aa596aa4c6aa3e6aa316aa246aa176aa0a6a9,
        0xfd6a9f06a9e36a9d76a9ca6a9bd6a9b16a9a46a9986a98b6a97f6a9726a9666a,
        0x95a6a94e6a9416a9356a9296a91d6a9116a9066a8fa6a8ee6a8e26a8d76a8cb6,
        0xa8bf6a8b46a8a96a89d6a8926a8876a87b6a8706a8656a85a6a84f6a8446a839,
        0x6a82e6a8236a8196a80e6a8036a7f96a7ee6a7e46a7d96a7cf6a7c56a7ba6a7b,
        0x06a7a66a79c6a7926a7886a77e6a7746a76a6a7606a7566a74d6a7436a73a6a7,
        0x306a7276a71d6a7146a70a6a7016a6f86a6ef6a6e66a6dd6a6d46a6cb6a6c26a,
        0x6b96a6b06a6a86a69f6a6966a68e6a6856a67d6a6746a66c6a6646a65b6a6536,
        0xa64b6a6436a63b6a6336a62b6a6236a61c6a6146a60c6a6046a5fd6a5f56a5ee,
        0x6a5e66a5df6a5d86a5d06a5c96a5c26a5bb6a5b46a5ad6a5a66a59f6a5986a59,
        0x16a58b6a5846a57d6a5776a5706a56a6a5636a55d6a5576a5516a54a6a5446a5,
        0x3e6a5386a5326a52c6a5276a5216a51b6a5156a5106a50a6a5056a4ff6a4fa6a,
        0x4f46a4ef6a4ea6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c26a4bd6a4b96,
        0xa4b46a4b06a4ab6a4a76a4a26a49e6a49a6a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4766a4726a46e6a46b6a4676a4646a4606a45d6a45a6a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fc777ee777d2777a77776f7772a776d7776787760c775957751277485773e,
        0xe7734d772a3771f0771367707576fae76ee076e0c76d3476c5876b7776a92769,
        0xab768c1767d4766e6765f576503764117631e7622a761357604175f4c75e5875,
        0xd6575c7275b7f75a8d7599d758ad757be756d1755e5754fa7541075328752427,
        0x515d7507974f9774eb774dd874cfb74c1f74b4574a6d74997748c2747ef7471d,
        0x7464d7457f744b2743e77431e7425674190740cc7400973f4773e8873dc973d0,
        0xd73c5173b9873ae073a2973974738c07380d7375c736ad735ff73552734a7733,
        0xfc73354732ac7320673161730bd7301b72f7a72eda72e3b72d9d72d0172c6672,
        0xbcb72b3272a9a72a047296e728d972846727b372722726917260272573724e67,
        0x245a723ce72343722ba72231721a9721237209d7201871f9371f1071e8e71e0c,
        0x71d8b71d0b71c8c71c0e71b9071b1371a9871a1c719a271928718af71837717c,
        0x071749716d37165e715e971575715027148f7141e713ac7133c712cc7125d711,
        0xee7118071113710a67103a70fce70f6370ef970e8f70e2670dbd70d5570cee70,
        0xc8770c2170bbb70b5670af170a8d70a29709c670963709017089f7083e707de7,
        0x077d7071e706bf7066070602705a470547704ea7048e70432703d67037b70321,
        0x702c67026d70214701bb701627010a700b37005c700056ffae6ff586ff036fea,
        0xe6fe596fe056fdb16fd5d6fd0a6fcb76fc646fc126fbc16fb6f6fb1e6facd6fa,
        0x7d6fa2d6f9de6f98e6f93f6f8f16f8a36f8556f8076f7ba6f76d6f7206f6d46f,
        0x6886f63d6f5f16f5a66f55c6f5116f4c76f47e6f4346f3eb6f3a26f35a6f3116,
        0xf2c96f2826f23a6f1f36f1ac6f1666f1206f0da6f0946f04f6f0096efc56ef80,
        0x6ef3c6eef86eeb46ee706ee2d6edea6eda76ed656ed226ece06ec9f6ec5d6ec1,
        0xc6ebdb6eb9a6eb596eb196ead96ea996ea5a6ea1a6e9db6e99c6e95e6e91f6e8,
        0xe16e8a36e8656e8286e7ea6e7ad6e7706e7346e6f76e6bb6e67f6e6436e6086e,
        0x5cc6e5916e5566e51c6e4e16e4a76e46d6e4336e3f96e3bf6e3866e34d6e3146,
        0xe2db6e2a36e26a6e2326e1fa6e1c26e18b6e1536e11c6e0e56e0ae6e0786e041,
        0x6e00b6dfd56df9f6df696df336defe6dec96de946de5f6de2a6ddf66ddc16dd8,
        0xd6dd596dd256dcf16dcbe6dc8b6dc576dc246dbf26dbbf6db8c6db5a6db286da,
        0xf66dac46da926da606da2f6d9fe6d9cd6d99c6d96b6d93a6d90a6d8d96d8a96d,
        0x8796d8496d8196d7ea6d7ba6d78b6d75c6d72d6d6fe6d6cf6d6a16d6726d6446,
        0xd6166d5e86d5ba6d58c6d55e6d5316d5046d4d66d4a96d47c6d4506d4236d3f6,
        0x6d3ca6d39e6d3726d3466d31a6d2ee6d2c26d2976d26c6d2406d2156d1ea6d1c,
        0x06d1956d16a6d1406d1156d0eb6d0c16d0976d06d6d0446d01a6cff16cfc76cf,
        0x9e6cf756cf4c6cf236cefa6ced26cea96ce816ce586ce306ce086cde06cdb86c,
        0xd916cd696cd426cd1a6ccf36cccc6cca56cc7e6cc576cc306cc0a6cbe36cbbd6,
        0xcb966cb706cb4a6cb246cafe6cad96cab36ca8e6ca686ca436ca1e6c9f86c9d3,
        0x6c9af6c98a6c9656c9416c91c6c8f86c8d36c8af6c88b6c8676c8436c81f6c7f,
        0xc6c7d86c7b56c7916c76e6c74b6c7286c7056c6e26c6bf6c69c6c67a6c6576c6,
        0x356c6126c5f06c5ce6c5ac6c58a6c5686c5466c5256c5036c4e26c4c06c49f6c,
        0x47e6c45d6c43c6c41b6c3fa6c3d96c3b86c3986c3776c3576c3376c3166c2f66,
        0xc2d66c2b66c2966c2776c2576c2376c2186c1f86c1d96c1ba6c19a6c17b6c15c,
        0x6c13d6c11f6c1006c0e16c0c26c0a46c0866c0676c0496c02b6c00d6bfef6bfd,
        0x16bfb36bf956bf776bf5a6bf3c6bf1f6bf016bee46bec76beaa6be8d6be706be,
        0x536be366be196bdfd6bde06bdc36bda76bd8b6bd6e6bd526bd366bd1a6bcfe6b,
        0xce26bcc66bcab6bc8f6bc736bc586bc3c6bc216bc066bbeb6bbcf6bbb46bb996,
        0xbb7e6bb646bb496bb2e6bb136baf96bade6bac46baaa6ba8f6ba756ba5b6ba41,
        0x6ba276ba0d6b9f36b9da6b9c06b9a66b98d6b9736b95a6b9416b9276b90e6b8f,
        0x56b8dc6b8c36b8aa6b8916b8786b8606b8476b82e6b8166b7fd6b7e56b7cd6b7,
        0xb56b79c6b7846b76c6b7546b73c6b7256b70d6b6f56b6de6b6c66b6ae6b6976b,
        0x6806b6686b6516b63a6b6236b60c6b5f56b5de6b5c76b5b06b59a6b5836b56c6,
        0xb5566b53f6b5296b5136b4fd6b4e66b4d06b4ba6b4a46b48e6b4786b4636b44d,
        0x6b4376b4216b40c6b3f66b3e16b3cc6b3b66b3a16b38c6b3776b3626b34d6b33,
        0x86b3236b30e6b2f96b2e56b2d06b2bb6b2a76b2936b27e6b26a6b2566b2416b2,
        0x2d6b2196b2056b1f16b1dd6b1c96b1b66b1a26b18e6b17b6b1676b1546b1406b,
        0x12d6b11a6b1066b0f36b0e06b0cd6b0ba6b0a76b0946b0816b06f6b05c6b0496,
        0xb0376b0246b0126afff6afed6afdb6afc86afb66afa46af926af806af6e6af5c,
        0x6af4a6af386af276af156af036aef26aee06aecf6aebe6aeac6ae9b6ae8a6ae7,
        0x96ae686ae576ae466ae356ae246ae136ae026adf16ade16add06adc06adaf6ad,
        0x9f6ad8e6ad7e6ad6e6ad5e6ad4e6ad3e6ad2d6ad1e6ad0e6acfe6acee6acde6a,
        0xcce6acbf6acaf6aca06ac906ac816ac716ac626ac536ac446ac356ac266ac166,
        0xac076abf96abea6abdb6abcc6abbd6abaf6aba06ab926ab836ab756ab666ab58,
        0x6ab4a6ab3c6ab2d6ab1f6ab116ab036aaf56aae76aada6aacc6aabe6aab06aaa,
        0x36aa956aa886aa7a6aa6d6aa606aa526aa456aa386aa2b6aa1e6aa116aa046a9,
        0xf76a9ea6a9dd6a9d06a9c46a9b76a9aa6a99e6a9916a9856a9796a96c6a9606a,
        0x9546a9486a93b6a92f6a9236a9176a90c6a9006a8f46a8e86a8dc6a8d16a8c56,
        0xa8ba6a8ae6a8a36a8976a88c6a8816a8766a86b6a85f6a8546a8496a83e6a834,
        0x6a8296a81e6a8136a8096a7fe6a7f36a7e96a7de6a7d46a7ca6a7bf6a7b56a7a,
        0xb6a7a16a7976a78d6a7836a7796a76f6a7656a75b6a7526a7486a73e6a7356a7,
        0x2b6a7226a7186a70f6a7066a6fd6a6f36a6ea6a6e16a6d86a6cf6a6c66a6bd6a,
        0x6b56a6ac6a6a36a69b6a6926a6896a6816a6796a6706a6686a6606a6576a64f6,
        0xa6476a63f6a6376a62f6a6276a61f6a6186a6106a6086a6016a5f96a5f26a5ea,
        0x6a5e36a5db6a5d46a5cd6a5c66a5be6a5b76a5b06a5a96a5a26a59c6a5956a58,
        0xe6a5876a5816a57a6a5746a56d6a5676a5606a55a6a5546a54e6a5476a5416a5,
        0x3b6a5356a52f6a5296a5246a51e6a5186a5136a50d6a5076a5026a4fd6a4f76a,
        0x4f26a4ed6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c46a4c06a4bb6a4b66,
        0xa4b26a4ad6a4a96a4a46a4a06a49c6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4786a4746a4706a46c6a4696a4656a4626a45f6a45b6a4586a4556a45,
        0x26a44f6a44b6a4496a4466a4436a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 190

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
        checkHeight grid (reachTick 137 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 190 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 190 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 190 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 190 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 190 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 190 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P190
