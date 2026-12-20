import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afe27af877aef37ae287ad2b7ac047aaaf7a93b7a7a97a5fe7a43e7a27,
        0x17a09779eb479cca79adf798f3797097951f793397915878f7d78da678bd578a,
        0x0c788497868d784d87832a7818377fe377e4b77cb977b2f779aa7782d776b677,
        0x545773db772767711876fbf76e6c76d1e76bd676a93769557681c766e7765b77,
        0x648c7636676244761257600b75ef575de375cd575bca75ac4759c0758c0757c3,
        0x756ca755d4754e1753f17530475219751327504e74f6c74e8d74db074cd674bf,
        0xf74b2974a5774986748b8747ec747227465b74595744d2744107435174293741,
        0xd77411e7406673faf73efb73e4873d9773ce873c3a73b8e73ae373a3a7399373,
        0x8ed73848737a57370373663735c4735267348a733ef73355732bd73226731907,
        0x30fb7306772fd572f4472eb472e2472d9672d0a72c7e72bf372b6972ae172a59,
        0x729d27294d728c872844727c17273f726be7263e725bf72540724c372446723c,
        0xa7234f722d57225b721e37216b720f47207e7200871f9471f2071eac71e3a71d,
        0xc871d5771ce671c7671c0771b9971b2b71abe71a52719e67197b71910718a671,
        0x83d717d47176c717057169e71638715d27156d71508714a471440713dd7137b7,
        0x1319712b871257711f77119771137710d97107a7101d70fbf70f6270f0670eaa,
        0x70e4f70df470d9970d3f70ce670c8d70c3470bdc70b8470b2c70ad570a7f70a2,
        0x9709d37097e70929708d4708807082d707d97078770734706e2706907063f705,
        0xee7059d7054d704fd704ae7045e70410703c17037370325702d87028b7023e70,
        0x1f2701a67015a7010f700c3700797002e6ffe46ff9a6ff516ff086febf6fe766,
        0xfe2e6fde66fd9e6fd576fd106fcc96fc836fc3d6fbf76fbb16fb6c6fb276fae2,
        0x6fa9d6fa596fa156f9d26f98e6f94b6f9086f8c66f8836f8416f7ff6f7be6f77,
        0xc6f73b6f6fb6f6ba6f67a6f63a6f5fa6f5ba6f57b6f53c6f4fd6f4be6f4806f4,
        0x426f4046f3c66f3886f34b6f30e6f2d16f2956f2586f21c6f1e06f1a56f1696f,
        0x12e6f0f36f0b86f07d6f0436f0096efcf6ef956ef5b6ef226eee96eeb06ee776,
        0xee3e6ee066edce6ed966ed5e6ed266ecef6ecb86ec816ec4a6ec136ebdd6eba7,
        0x6eb706eb3b6eb056eacf6ea9a6ea656ea306e9fb6e9c66e9926e95d6e9296e8f,
        0x56e8c16e88e6e85a6e8276e7f46e7c16e78e6e75c6e7296e6f76e6c56e6936e6,
        0x616e62f6e5fe6e5cd6e59b6e56a6e53a6e5096e4d86e4a86e4786e4486e4186e,
        0x3e86e3b86e3896e35a6e32a6e2fb6e2cd6e29e6e26f6e2416e2136e1e46e1b66,
        0xe1896e15b6e12d6e1006e0d36e0a56e0786e04b6e01f6dff26dfc66df996df6d,
        0x6df416df156dee96debe6de926de676de3b6de106dde56ddba6dd906dd656dd3,
        0xa6dd106dce66dcbc6dc926dc686dc3e6dc146dbeb6dbc26db986db6f6db466db,
        0x1d6daf46dacc6daa36da7b6da536da2a6da026d9da6d9b26d98b6d9636d93c6d,
        0x9146d8ed6d8c66d89f6d8786d8516d82a6d8046d7dd6d7b76d7916d76b6d7456,
        0xd71f6d6f96d6d36d6ae6d6886d6636d63d6d6186d5f36d5ce6d5a96d5856d560,
        0x6d53b6d5176d4f36d4ce6d4aa6d4866d4626d43e6d41b6d3f76d3d36d3b06d38,
        0xd6d3696d3466d3236d3006d2dd6d2bb6d2986d2766d2536d2316d20e6d1ec6d1,
        0xca6d1a86d1866d1656d1436d1216d1006d0de6d0bd6d09c6d07b6d05a6d0396d,
        0x0186cff76cfd66cfb66cf956cf756cf546cf346cf146cef46ced46ceb46ce946,
        0xce756ce556ce366ce166cdf76cdd76cdb86cd996cd7a6cd5b6cd3c6cd1e6ccff,
        0x6cce06ccc26cca36cc856cc676cc496cc2a6cc0c6cbef6cbd16cbb36cb956cb7,
        0x86cb5a6cb3d6cb1f6cb026cae56cac86caab6ca8e6ca716ca546ca376ca1b6c9,
        0xfe6c9e26c9c56c9a96c98d6c9706c9546c9386c91c6c9006c8e56c8c96c8ad6c,
        0x8926c8766c85b6c8406c8246c8096c7ee6c7d36c7b86c79d6c7826c7676c74d6,
        0xc7326c7186c6fd6c6e36c6c96c6ae6c6946c67a6c6606c6466c62c6c6126c5f9,
        0x6c5df6c5c56c5ac6c5926c5796c5606c5476c52d6c5146c4fb6c4e26c4c96c4b,
        0x16c4986c47f6c4676c44e6c4366c41d6c4056c3ed6c3d46c3bc6c3a46c38c6c3,
        0x746c35c6c3456c32d6c3156c2fe6c2e66c2cf6c2b76c2a06c2896c2716c25a6c,
        0x2436c22c6c2156c1fe6c1e86c1d16c1ba6c1a46c18d6c1776c1606c14a6c1336,
        0xc11d6c1076c0f16c0db6c0c56c0af6c0996c0836c06e6c0586c0426c02d6c017,
        0x6c0026bfed6bfd76bfc26bfad6bf986bf836bf6e6bf596bf446bf2f6bf1b6bf0,
        0x66bef16bedd6bec86beb46bea06be8b6be776be636be4f6be3b6be276be136bd,
        0xff6bdeb6bdd76bdc46bdb06bd9d6bd896bd766bd626bd4f6bd3c6bd286bd156b,
        0xd026bcef6bcdc6bcc96bcb66bca36bc916bc7e6bc6b6bc596bc466bc346bc216,
        0xbc0f6bbfd6bbeb6bbd86bbc66bbb46bba26bb906bb7e6bb6d6bb5b6bb496bb37,
        0x6bb266bb146bb036baf16bae06bacf6babd6baac6ba9b6ba8a6ba796ba686ba5,
        0x76ba466ba356ba256ba146ba036b9f36b9e26b9d26b9c16b9b16b9a16b9906b9,
        0x806b9706b9606b9506b9406b9306b9206b9106b9016b8f16b8e16b8d26b8c26b,
        0x8b36b8a36b8946b8846b8756b8666b8576b8486b8396b82a6b81b6b80c6b7fd6,
        0xb7ee6b7e06b7d16b7c26b7b46b7a56b7976b7886b77a6b76c6b75e6b74f6b741,
        0x6b7336b7256b7176b7096b6fb6b6ee6b6e06b6d26b6c56b6b76b6a96b69c6b68,
        0xe6b6816b6746b6666b6596b64c6b63f6b6326b6256b6186b60b6b5fe6b5f16b5,
        0xe56b5d86b5cb6b5bf6b5b26b5a66b5996b58d6b5816b5746b5686b55c6b5506b,
        0x5446b5386b52c6b5206b5146b5086b4fd6b4f16b4e56b4da6b4ce6b4c36b4b76,
        0xb4ac6b4a16b4956b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4326b428,
        0x6b41d6b4126b4086b3fd6b3f36b3e86b3de6b3d46b3c96b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b36f6b3666b35c6b3526b3496b33f6b3366b32c6b3,
        0x236b31a6b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2726b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21a6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1de6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff17afb47af3d7ae8d7ada97ac967ab587a9f37a8707a6d17a51b7a3547a18,
        0x079fa279dbb79bd1799e6797fa7961079429792457906778e8e78cbb78aed789,
        0x2778768785b0783fe78254780b177f1577d8077bf277a6a778e977770775fc77,
        0x48e77327771c57706a76f1476dc476c7976b33769f2768b7767807664e765217,
        0x63f8762d4761b37609775f7f75e6b75d5b75c4f75b4675a417593f7584175746,
        0x7564e7555975468753797528e751a5750bf74fdc74efc74e1e74d4274c6a74b9,
        0x374abf749ee7491f7485174787746be745f77453374470743b0742f174235741,
        0x7a740c17400a73f5573ea173def73d3f73c9173be473b3873a8e739e67393f73,
        0x89a737f673754736b37361373575734d87343c733a27330973271731da731457,
        0x30b17301e72f8c72efb72e6c72ddd72d5072cc372c3872bae72b2572a9d72a15,
        0x7298f7290a728867280272780726fe7267e725fe7257f7250172484724087238,
        0xc72312722987221f721a77212f720b97204371fce71f5971ee671e7371e0171d,
        0x8f71d1e71cae71c3f71bd071b6271af571a8871a1c719b071945718db7187271,
        0x809717a071738716d17166b716057159f7153a714d6714727140f713ac7134a7,
        0x12e87128771227711c77116771108710a97104b70fee70f9170f3470ed870e7c,
        0x70e2170dc670d6c70d1270cb970c6070c0870bb070b5870b0170aaa70a54709f,
        0xe709a870953708ff708aa7085670803707b07075d7070b706b97066770616705,
        0xc57057570525704d57048670437703e87039a7034c702ff702b1702647021870,
        0x1cc7018070134700e97009e70053700096ffbf6ff766ff2c6fee36fe9b6fe526,
        0xfe0a6fdc26fd7b6fd346fced6fca66fc606fc1a6fbd46fb8e6fb496fb046fac0,
        0x6fa7b6fa376f9f36f9b06f96d6f92a6f8e76f8a46f8626f8206f7de6f79d6f75,
        0xc6f71b6f6da6f69a6f65a6f61a6f5da6f59a6f55b6f51c6f4dd6f49f6f4616f4,
        0x236f3e56f3a76f36a6f32d6f2f06f2b36f2776f23a6f1fe6f1c36f1876f14c6f,
        0x1106f0d56f09b6f0606f0266efec6efb26ef786ef3f6ef056eecc6ee936ee5b6,
        0xee226edea6edb26ed7a6ed426ed0b6ecd36ec9c6ec656ec2f6ebf86ebc26eb8b,
        0x6eb556eb206eaea6eab56ea7f6ea4a6ea156e9e06e9ac6e9776e9436e90f6e8d,
        0xb6e8a86e8746e8416e80e6e7da6e7a86e7756e7426e7106e6de6e6ac6e67a6e6,
        0x486e6176e5e56e5b46e5836e5526e5216e4f16e4c06e4906e4606e4306e4006e,
        0x3d06e3a16e3716e3426e3136e2e46e2b56e2876e2586e22a6e1fb6e1cd6e19f6,
        0xe1726e1446e1176e0e96e0bc6e08f6e0626e0356e0086dfdc6dfaf6df836df57,
        0x6df2b6deff6ded36dea86de7c6de516de266ddfb6ddd06dda56dd7a6dd506dd2,
        0x56dcfb6dcd16dca76dc7d6dc536dc296dc006dbd66dbad6db846db5b6db326db,
        0x096dae06dab86da8f6da676da3e6da166d9ee6d9c66d99f6d9776d94f6d9286d,
        0x9016d8d96d8b26d88b6d8656d83e6d8176d7f16d7ca6d7a46d77e6d7586d7326,
        0xd70c6d6e66d6c06d69b6d6756d6506d62b6d6066d5e16d5bc6d5976d5726d54e,
        0x6d5296d5056d4e06d4bc6d4986d4746d4506d42c6d4096d3e56d3c26d39e6d37,
        0xb6d3586d3356d3126d2ef6d2cc6d2a96d2876d2646d2426d2206d1fd6d1db6d1,
        0xb96d1976d1756d1546d1326d1106d0ef6d0ce6d0ac6d08b6d06a6d0496d0286d,
        0x0076cfe76cfc66cfa56cf856cf656cf446cf246cf046cee46cec46cea46ce846,
        0xce656ce456ce266ce066cde76cdc86cda96cd8a6cd6b6cd4c6cd2d6cd0e6ccf0,
        0x6ccd16ccb36cc946cc766cc586cc3a6cc1b6cbfd6cbe06cbc26cba46cb866cb6,
        0x96cb4b6cb2e6cb116caf36cad66cab96ca9c6ca7f6ca626ca466ca296ca0c6c9,
        0xf06c9d36c9b76c99b6c97f6c9626c9466c92a6c90e6c8f36c8d76c8bb6c8a06c,
        0x8846c8696c84d6c8326c8176c7fc6c7e06c7c56c7aa6c7906c7756c75a6c7406,
        0xc7256c70a6c6f06c6d66c6bb6c6a16c6876c66d6c6536c6396c61f6c6066c5ec,
        0x6c5d26c5b96c59f6c5866c56c6c5536c53a6c5216c5086c4ef6c4d66c4bd6c4a,
        0x46c48c6c4736c45a6c4426c4296c4116c3f96c3e06c3c86c3b06c3986c3806c3,
        0x686c3506c3396c3216c3096c2f26c2da6c2c36c2ac6c2946c27d6c2666c24f6c,
        0x2386c2216c20a6c1f36c1dc6c1c66c1af6c1986c1826c16b6c1556c13f6c1286,
        0xc1126c0fc6c0e66c0d06c0ba6c0a46c08e6c0796c0636c04d6c0386c0226c00d,
        0x6bff76bfe26bfcd6bfb86bfa36bf8d6bf786bf646bf4f6bf3a6bf256bf106bef,
        0xc6bee76bed36bebe6beaa6be966be816be6d6be596be456be316be1d6be096bd,
        0xf56bde16bdce6bdba6bda66bd936bd7f6bd6c6bd586bd456bd326bd1f6bd0c6b,
        0xcf96bce56bcd36bcc06bcad6bc9a6bc876bc756bc626bc4f6bc3d6bc2b6bc186,
        0xbc066bbf46bbe16bbcf6bbbd6bbab6bb996bb876bb756bb646bb526bb406bb2f,
        0x6bb1d6bb0b6bafa6bae96bad76bac66bab56baa46ba926ba816ba706ba5f6ba4,
        0xf6ba3e6ba2d6ba1c6ba0c6b9fb6b9ea6b9da6b9c96b9b96b9a96b9986b9886b9,
        0x786b9686b9586b9486b9386b9286b9186b9086b8f96b8e96b8d96b8ca6b8ba6b,
        0x8ab6b89b6b88c6b87d6b86e6b85e6b84f6b8406b8316b8226b8136b8046b7f66,
        0xb7e76b7d86b7ca6b7bb6b7ac6b79e6b7906b7816b7736b7656b7566b7486b73a,
        0x6b72c6b71e6b7106b7026b6f46b6e76b6d96b6cb6b6be6b6b06b6a36b6956b68,
        0x86b67a6b66d6b6606b6536b6466b6386b62b6b61e6b6126b6056b5f86b5eb6b5,
        0xde6b5d26b5c56b5b96b5ac6b5a06b5936b5876b57b6b56e6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50e6b5036b4f76b4eb6b4e06b4d46b4c96b4bd6b4b26,
        0xb4a66b49b6b4906b4856b4796b46e6b4636b4586b44d6b4436b4386b42d6b422,
        0x6b4186b40d6b4036b3f86b3ee6b3e36b3d96b3cf6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36a6b3616b3576b34d6b3446b33a6b3316b3286b3,
        0x1e6b3156b30c6b3036b2f96b2f06b2e76b2de6b2d56b2cc6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2986b2906b2876b27f6b2776b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2176b20f6b2076b2006b1f86b1f16b1e96b1e2,
        0x6b1db6b1d46b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19c6b1956b18e6b18,
        0x86b1816b17a6b1746b16e6b1676b1616b15b6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 204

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
        checkHeight grid (reachTick 140 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 204 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 204 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 204 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 204 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 204 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 204 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P204
