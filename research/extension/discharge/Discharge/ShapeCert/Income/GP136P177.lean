import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P177

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000743fe743f9743f0743e4743d5743c2743ab743927437574355743317430,
        0xa742e1742b474284742517421b741e2741a77416874127740e47409e74055740,
        0x0a73fbd73f6d73f1b73ec773e7173e1973dbf73d6373d0673ca673c4573be373,
        0xb7e73b1973ab273a49739e073975739097389c7382d737be7374e736dd7366b7,
        0x35f973585735117349d73427733b17333b732c47324d731d57315d730e57306c,
        0x72ff372f7a72f0172e8772e0e72d9472d1a72ca072c2672bac72b3272ab872a3,
        0xf729c57294b728d172858727df72766726ed72674725fb725837250a72493724,
        0x1b723a37232c722b57223f721c872152720dd7206771ff271f7e71f0971e9571,
        0xe2271dae71d3b71cc971c5771be571b7371b0271a9271a21719b171942718d37,
        0x1864717f6717887171a716ad71640715d471568714fd7149271427713bd71353,
        0x712e97128071218711b071148710e0710797101370fac70f4770ee170e7c70e1,
        0x870db470d5070cec70c8970c2770bc570b6370b0270aa170a40709e070980709,
        0x20708c17086370804707a770749706ec7068f70633705d77057b70520704c570,
        0x46a70410703b67035d70304702ab70253701fa701a37014b700f47009e700476,
        0xfff26ff9c6ff476fef26fe9d6fe496fdf56fda16fd4e6fcfb6fca86fc566fc04,
        0x6fbb26fb616fb106fabf6fa6f6fa1f6f9cf6f9806f9306f8e26f8936f8456f7f,
        0x76f7a96f75c6f70f6f6c26f6756f6296f5dd6f5926f5466f4fb6f4b06f4666f4,
        0x1c6f3d26f3886f33f6f2f56f2ad6f2646f21c6f1d46f18c6f1446f0fd6f0b66f,
        0x06f6f0296efe36ef9d6ef576ef116eecc6ee876ee426edfe6edba6ed766ed326,
        0xecee6ecab6ec686ec256ebe36eba06eb5e6eb1c6eadb6ea996ea586ea176e9d7,
        0x6e9966e9566e9166e8d66e8966e8576e8186e7d96e79a6e75b6e71d6e6df6e6a,
        0x16e6636e6266e5e96e5ab6e56f6e5326e4f56e4b96e47d6e4416e4066e3ca6e3,
        0x8f6e3546e3196e2de6e2a46e2696e22f6e1f56e1bc6e1826e1496e1106e0d76e,
        0x09e6e0656e02d6dff56dfbd6df856df4d6df156dede6dea76de706de396de026,
        0xddcc6dd966dd5f6dd2a6dcf46dcbe6dc896dc536dc1e6dbe96dbb46db806db4b,
        0x6db176dae36daaf6da7b6da476da146d9e16d9ad6d97a6d9486d9156d8e26d8b,
        0x06d87e6d84b6d8196d7e86d7b66d7856d7536d7226d6f16d6c06d68f6d65f6d6,
        0x2e6d5fe6d5ce6d59e6d56e6d53e6d50e6d4df6d4b06d4806d4516d4226d3f46d,
        0x3c56d3976d3686d33a6d30c6d2de6d2b06d2826d2556d2276d1fa6d1cd6d1a06,
        0xd1736d1466d11a6d0ed6d0c16d0956d0686d03c6d0116cfe56cfb96cf8e6cf62,
        0x6cf376cf0c6cee16ceb66ce8b6ce616ce366ce0c6cde16cdb76cd8d6cd636cd3,
        0xa6cd106cce66ccbd6cc936cc6a6cc416cc186cbef6cbc76cb9e6cb756cb4d6cb,
        0x256cafc6cad46caac6ca856ca5d6ca356ca0e6c9e66c9bf6c9986c9716c94a6c,
        0x9236c8fc6c8d56c8af6c8886c8626c83c6c8166c7f06c7ca6c7a46c77e6c7586,
        0xc7336c70e6c6e86c6c36c69e6c6796c6546c62f6c60b6c5e66c5c16c59d6c579,
        0x6c5546c5306c50c6c4e86c4c56c4a16c47d6c45a6c4366c4136c3f06c3cd6c3a,
        0xa6c3876c3646c3416c31e6c2fc6c2d96c2b76c2946c2726c2506c22e6c20c6c1,
        0xea6c1c96c1a76c1856c1646c1426c1216c1006c0df6c0be6c09d6c07c6c05b6c,
        0x03a6c01a6bff96bfd96bfb96bf986bf786bf586bf386bf186bef86bed96beb96,
        0xbe996be7a6be5a6be3b6be1c6bdfd6bdde6bdbf6bda06bd816bd626bd436bd25,
        0x6bd066bce86bcca6bcab6bc8d6bc6f6bc516bc336bc156bbf76bbda6bbbc6bb9,
        0xf6bb816bb646bb466bb296bb0c6baef6bad26bab56ba986ba7b6ba5f6ba426ba,
        0x266ba096b9ed6b9d06b9b46b9986b97c6b9606b9446b9286b90c6b8f16b8d56b,
        0x8ba6b89e6b8836b8676b84c6b8316b8166b7fb6b7e06b7c56b7aa6b78f6b7746,
        0xb75a6b73f6b7256b70a6b6f06b6d66b6bc6b6a26b6886b66e6b6546b63a6b620,
        0x6b6066b5ed6b5d36b5ba6b5a06b5876b56e6b5546b53b6b5226b5096b4f06b4d,
        0x76b4bf6b4a66b48d6b4756b45c6b4446b42b6b4136b3fb6b3e26b3ca6b3b26b3,
        0x9a6b3826b36a6b3536b33b6b3236b30c6b2f46b2dd6b2c56b2ae6b2976b27f6b,
        0x2686b2516b23a6b2236b20c6b1f56b1df6b1c86b1b16b19b6b1846b16e6b1576,
        0xb1416b12b6b1156b0ff6b0e86b0d26b0bd6b0a76b0916b07b6b0656b0506b03a,
        0x6b0256b00f6affa6afe56afcf6afba6afa56af906af7b6af666af516af3c6af2,
        0x76af136aefe6aee96aed56aec06aeac6ae986ae836ae6f6ae5b6ae476ae336ae,
        0x1f6ae0b6adf76ade36add06adbc6ada86ad956ad816ad6e6ad5a6ad476ad346a,
        0xd206ad0d6acfa6ace76acd46acc16acae6ac9c6ac896ac766ac636ac516ac3e6,
        0xac2c6ac196ac076abf56abe36abd06abbe6abac6ab9a6ab886ab766ab656ab53,
        0x6ab416ab2f6ab1e6ab0c6aafb6aae96aad86aac76aab56aaa46aa936aa826aa7,
        0x16aa606aa4f6aa3e6aa2d6aa1c6aa0c6a9fb6a9ea6a9da6a9c96a9b96a9a96a9,
        0x986a9886a9786a9686a9576a9476a9376a9276a9186a9086a8f86a8e86a8d96a,
        0x8c96a8b96a8aa6a89b6a88b6a87c6a86d6a85d6a84e6a83f6a8306a8216a8126,
        0xa8036a7f46a7e56a7d76a7c86a7b96a7ab6a79c6a78e6a77f6a7716a7636a754,
        0x6a7466a7386a72a6a71c6a70e6a7006a6f26a6e46a6d76a6c96a6bb6a6ae6a6a,
        0x06a6936a6856a6786a66a6a65d6a6506a6436a6366a6296a61c6a60f6a6026a5,
        0xf56a5e86a5db6a5cf6a5c26a5b56a5a96a59c6a5906a5836a5776a56b6a55f6a,
        0x5526a5466a53a6a52e6a5226a5166a50b6a4ff6a4f36a4e76a4dc6a4d06a4c56,
        0xa4b96a4ae6a4a26a4976a48c6a4806a4756a46a6a45f6a4546a4496a43e6a433,
        0x6a4296a41e6a4136a4096a3fe6a3f36a3e96a3de6a3d46a3ca6a3c06a3b56a3a,
        0xb6a3a16a3976a38d6a3836a3796a36f6a3666a35c6a3526a3486a33f6a3356a3,
        0x2c6a3226a3196a3106a3076a2fd6a2f46a2eb6a2e26a2d96a2d06a2c76a2be6a,
        0x2b66a2ad6a2a46a29c6a2936a28a6a2826a27a6a2716a2696a2616a2586a2506,
        0xa2486a2406a2386a2306a2286a2216a2196a2116a2096a2026a1fa6a1f36a1eb,
        0x6a1e46a1dd6a1d56a1ce6a1c76a1c06a1b96a1b26a1ab6a1a46a19d6a1966a18,
        0xf6a1896a1826a17c6a1756a16f6a1686a1626a15b6a1556a14f6a1496a1436a1,
        0x3d6a1376a1316a12b6a1256a11f6a11a6a1146a10e6a1096a1036a0fe6a0f96a,
        0x0f36a0ee6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bc6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07d6a0796a0756a0716a06e6a06a6a0676a0636a0606a05c6a0596a0566a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03e6a03c6a0396a0366a0346a0316a0,
        0x2f6a02d6a02a6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0136a0126a0106a00f6a00e6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x743ff743fc743f5743ea743dc743cb743b77439f7438374365743437431e742f,
        0x6742ca7429c7426a74236741ff741c5741887414874106740c17407a7403073f,
        0xe473f9573f4473ef173e9c73e4573dec73d9173d3573cd673c7673c1473bb073,
        0xb4c73ae573a7d73a14739aa7393f738d273864737f67378673716736a4736327,
        0x35bf7354b734d773462733ec73376732ff73288732117319973121730a873030,
        0x72fb772f3d72ec472e4a72dd172d5772cdd72c6372be972b6f72af572a7b72a0,
        0x1729887290e728957281b727a272729726b072637725bf72546724ce72457723,
        0xdf72368722f17227a722037218d72117720a27202d71fb871f4371ecf71e5b71,
        0xde871d7571d0271c9071c1e71bac71b3b71aca71a59719e9719797190a7189b7,
        0x182d717bf71751716e4716777160a7159e71532714c77145c713f2713887131e,
        0x712b57124c711e37117b71114710ad7104670fdf70f7970f1470eaf70e4a70de,
        0x670d8270d1e70cbb70c5870bf670b9470b3270ad170a7070a10709b070950708,
        0xf17089270833707d5707787071a706bd7066170605705a97054d704f27049770,
        0x43d703e37038970330702d77027f70226701cf7017770120700c9700737001c6,
        0xffc76ff716ff1c6fec76fe736fe1f6fdcb6fd786fd246fcd26fc7f6fc2d6fbdb,
        0x6fb8a6fb386fae86fa976fa476f9f76f9a76f9586f9096f8ba6f86c6f81e6f7d,
        0x06f7826f7356f6e86f69c6f64f6f6036f5b76f56c6f5216f4d66f48b6f4416f3,
        0xf76f3ad6f3636f31a6f2d16f2886f2406f1f86f1b06f1686f1216f0d96f0936f,
        0x04c6f0066efc06ef7a6ef346eeef6eeaa6ee656ee206eddc6ed986ed546ed106,
        0xeccd6ec8a6ec476ec046ebc26eb7f6eb3d6eafc6eaba6ea796ea386e9f76e9b6,
        0x6e9766e9366e8f66e8b66e8766e8376e7f86e7b96e77b6e73c6e6fe6e6c06e68,
        0x26e6456e6076e5ca6e58d6e5506e5146e4d76e49b6e45f6e4236e3e86e3ad6e3,
        0x716e3366e2fc6e2c16e2876e24c6e2126e1d96e19f6e1656e12c6e0f36e0ba6e,
        0x0826e0496e0116dfd96dfa16df696df316defa6dec26de8b6de546de1e6dde76,
        0xddb16dd7b6dd446dd0f6dcd96dca36dc6e6dc396dc046dbcf6db9a6db666db31,
        0x6dafd6dac96da956da616da2e6d9fa6d9c76d9946d9616d92e6d8fb6d8c96d89,
        0x76d8646d8326d8016d7cf6d79d6d76c6d73b6d7096d6d86d6a86d6776d6466d6,
        0x166d5e66d5b66d5866d5566d5266d4f76d4c76d4986d4696d43a6d40b6d3dc6d,
        0x3ae6d37f6d3516d3236d2f56d2c76d2996d26c6d23e6d2116d1e46d1b66d1896,
        0xd15d6d1306d1036d0d76d0ab6d07e6d0526d0266cffb6cfcf6cfa36cf786cf4d,
        0x6cf216cef66cecb6cea16ce766ce4b6ce216cdf76cdcc6cda26cd786cd4e6cd2,
        0x56ccfb6ccd26cca86cc7f6cc566cc2d6cc046cbdb6cbb26cb8a6cb616cb396cb,
        0x116cae86cac06ca986ca716ca496ca216c9fa6c9d36c9ab6c9846c95d6c9366c,
        0x90f6c8e96c8c26c89c6c8756c84f6c8296c8036c7dd6c7b76c7916c76b6c7466,
        0xc7206c6fb6c6d66c6b06c68b6c6666c6426c61d6c5f86c5d46c5af6c58b6c567,
        0x6c5426c51e6c4fa6c4d76c4b36c48f6c46c6c4486c4256c4016c3de6c3bb6c39,
        0x86c3756c3526c3306c30d6c2ea6c2c86c2a66c2836c2616c23f6c21d6c1fb6c1,
        0xd96c1b86c1966c1756c1536c1326c1106c0ef6c0ce6c0ad6c08c6c06b6c04b6c,
        0x02a6c00a6bfe96bfc96bfa86bf886bf686bf486bf286bf086bee86bec96bea96,
        0xbe8a6be6a6be4b6be2b6be0c6bded6bdce6bdaf6bd906bd716bd536bd346bd16,
        0x6bcf76bcd96bcba6bc9c6bc7e6bc606bc426bc246bc066bbe96bbcb6bbad6bb9,
        0x06bb726bb556bb386bb1b6bafe6bae06bac46baa76ba8a6ba6d6ba506ba346ba,
        0x176b9fb6b9df6b9c26b9a66b98a6b96e6b9526b9366b91a6b8ff6b8e36b8c76b,
        0x8ac6b8906b8756b85a6b83e6b8236b8086b7ed6b7d26b7b76b79d6b7826b7676,
        0xb74d6b7326b7186b6fd6b6e36b6c96b6af6b6956b67b6b6616b6476b62d6b613,
        0x6b5fa6b5e06b5c66b5ad6b5946b57a6b5616b5486b52f6b5166b4fd6b4e46b4c,
        0xb6b4b26b49a6b4816b4686b4506b4376b41f6b4076b3ee6b3d66b3be6b3a66b3,
        0x8e6b3766b35e6b3476b32f6b3176b3006b2e86b2d16b2b96b2a26b28b6b2746b,
        0x25d6b2466b22f6b2186b2016b1ea6b1d36b1bd6b1a66b18f6b1796b1636b14c6,
        0xb1366b1206b10a6b0f46b0dd6b0c76b0b26b09c6b0866b0706b05b6b0456b02f,
        0x6b01a6b0056afef6afda6afc56afb06af9a6af856af706af5b6af476af326af1,
        0xd6af086aef46aedf6aecb6aeb66aea26ae8e6ae796ae656ae516ae3d6ae296ae,
        0x156ae016aded6add96adc66adb26ad9e6ad8b6ad776ad646ad516ad3d6ad2a6a,
        0xd176ad046acf16acde6accb6acb86aca56ac926ac7f6ac6d6ac5a6ac486ac356,
        0xac236ac106abfe6abec6abd96abc76abb56aba36ab916ab7f6ab6d6ab5c6ab4a,
        0x6ab386ab276ab156ab036aaf26aae16aacf6aabe6aaad6aa9b6aa8a6aa796aa6,
        0x86aa576aa466aa366aa256aa146aa036a9f36a9e26a9d26a9c16a9b16a9a06a9,
        0x906a9806a9706a9606a94f6a93f6a92f6a9206a9106a9006a8f06a8e06a8d16a,
        0x8c16a8b26a8a26a8936a8836a8746a8656a8566a8476a8376a8286a8196a80b6,
        0xa7fc6a7ed6a7de6a7cf6a7c16a7b26a7a46a7956a7876a7786a76a6a75c6a74d,
        0x6a73f6a7316a7236a7156a7076a6f96a6eb6a6de6a6d06a6c26a6b46a6a76a69,
        0x96a68c6a67e6a6716a6646a6576a6496a63c6a62f6a6226a6156a6086a5fb6a5,
        0xee6a5e26a5d56a5c86a5bc6a5af6a5a26a5966a58a6a57d6a5716a5656a5596a,
        0x54c6a5406a5346a5286a51c6a5106a5056a4f96a4ed6a4e16a4d66a4ca6a4bf6,
        0xa4b36a4a86a49d6a4916a4866a47b6a4706a4656a45a6a44f6a4446a4396a42e,
        0x6a4236a4186a40e6a4036a3f96a3ee6a3e46a3d96a3cf6a3c56a3ba6a3b06a3a,
        0x66a39c6a3926a3886a37e6a3746a36a6a3616a3576a34d6a3446a33a6a3316a3,
        0x276a31e6a3146a30b6a3026a2f96a2f06a2e76a2de6a2d56a2cc6a2c36a2ba6a,
        0x2b16a2a96a2a06a2976a28f6a2866a27e6a2756a26d6a2656a25d6a2546a24c6,
        0xa2446a23c6a2346a22c6a2256a21d6a2156a20d6a2066a1fe6a1f76a1ef6a1e8,
        0x6a1e06a1d96a1d26a1cb6a1c36a1bc6a1b56a1ae6a1a76a1a06a19a6a1936a18,
        0xc6a1856a17f6a1786a1726a16b6a1656a15f6a1586a1526a14c6a1466a1406a1,
        0x3a6a1346a12e6a1286a1226a11d6a1176a1116a10c6a1066a1016a0fb6a0f66a,
        0x0f16a0eb6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c46a0bf6a0ba6a0b56,
        0xa0b16a0ac6a0a86a0a46a09f6a09b6a0976a0936a08e6a08a6a0866a0826a07f,
        0x6a07b6a0776a0736a0706a06c6a0686a0656a0626a05e6a05b6a0586a0546a05,
        0x16a04e6a04b6a0486a0456a0426a0406a03d6a03a6a0386a0356a0336a0306a0,
        0x2e6a02b6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0176a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 177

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
        checkHeight grid (reachTick 136 177) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 177 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 177 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 177 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 177 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 177 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 177 :=
    (Slice.join 139711
        range330_0
        range330_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P177
