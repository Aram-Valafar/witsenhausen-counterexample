import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ff677fd877fa777f6277f0b77ea377e2877d9d77d0377c5977ba277ad,
        0xe77a0e779337784d77760776697756d774697735f772517713f7702976f1076d,
        0xf576cd976bba76a9b7697b7685a7673a7661b764fc763df762c1761a67608c75,
        0xf7375e5c75d4775c3475b2275a1475906757fc756f3755ed754e8753e7752e77,
        0x51ea750ef74ff674f0074e0c74d1a74c2b74b3e74a537496a74884747a0746be,
        0x745de74500744247434b742737419d740ca73ff873f2973e5b73d9073cc673bf,
        0xe73b3773a73739b0738f07383073773736b7735fd735457348e733d873325732,
        0x73731c2731137306572fb972f0e72e6472dbc72d1572c7072bcc72b2972a8872,
        0x9e872949728ab7280f72774726da72641725a9725127247d723e972355722c37,
        0x2232721a2721137208571ff871f6c71ee171e5771dce71d4671cbf71c3971bb3,
        0x71b2f71aac71a29719a771926718a671827717a87172b716ae71632715b77153,
        0xc714c37144a713d27135a712e47126e711f871184711107109d7102a70fb970f,
        0x4870ed770e6770df870d8a70d1c70caf70c4270bd670b6b70b0070a9670a2c70,
        0x9c37095b708f37088c70825707bf70759706f4706907062c705c870565705037,
        0x04a17043f703df7037e7031e702bf7026070201701a370146700e97008c70030,
        0x6ffd46ff796ff1f6fec46fe6a6fe116fdb86fd5f6fd076fcaf6fc586fc016fba,
        0xa6fb546faff6faa96fa546fa006f9ac6f9586f9056f8b26f85f6f80d6f7bb6f7,
        0x696f7186f6c76f6776f6276f5d76f5886f5396f4ea6f49c6f44e6f4006f3b36f,
        0x3666f3196f2cd6f2806f2356f1e96f19e6f1546f1096f0bf6f0756f02c6efe26,
        0xef996ef516ef086eec06ee796ee316edea6eda36ed5c6ed166ecd06ec8a6ec45,
        0x6ec006ebbb6eb766eb326eaed6eaa96ea666ea236e9df6e99d6e95a6e9186e8d,
        0x66e8946e8526e8116e7d06e78f6e74e6e70e6e6ce6e68e6e64e6e60f6e5d06e5,
        0x916e5526e5146e4d56e4976e4596e41c6e3de6e3a16e3646e3286e2eb6e2af6e,
        0x2736e2376e1fb6e1c06e1856e14a6e10f6e0d46e09a6e0606e0266dfec6dfb26,
        0xdf796df406df076dece6de956de5d6de256dded6ddb56dd7d6dd466dd0f6dcd8,
        0x6dca16dc6a6dc336dbfd6dbc76db916db5b6db256daf06dabb6da866da516da1,
        0xc6d9e76d9b36d97f6d94b6d9176d8e36d8af6d87c6d8496d8166d7e36d7b06d7,
        0x7d6d74b6d7196d6e76d6b56d6836d6516d6206d5ee6d5bd6d58c6d55b6d52b6d,
        0x4fa6d4ca6d4996d4696d4396d40a6d3da6d3aa6d37b6d34c6d31d6d2ee6d2bf6,
        0xd2906d2626d2346d2056d1d76d1a96d17c6d14e6d1206d0f36d0c66d0996d06c,
        0x6d03f6d0126cfe66cfb96cf8d6cf616cf356cf096cedd6ceb16ce866ce5b6ce2,
        0xf6ce046cdd96cdae6cd846cd596cd2e6cd046ccda6ccb06cc866cc5c6cc326cc,
        0x086cbdf6cbb56cb8c6cb636cb3a6cb116cae86cac06ca976ca6f6ca466ca1e6c,
        0x9f66c9ce6c9a66c97e6c9576c92f6c9086c8e06c8b96c8926c86b6c8446c81e6,
        0xc7f76c7d06c7aa6c7846c75d6c7376c7116c6eb6c6c66c6a06c67a6c6556c630,
        0x6c60a6c5e56c5c06c59b6c5766c5526c52d6c5096c4e46c4c06c49c6c4786c45,
        0x46c4306c40c6c3e86c3c46c3a16c37d6c35a6c3376c3146c2f16c2ce6c2ab6c2,
        0x886c2666c2436c2216c1fe6c1dc6c1ba6c1986c1766c1546c1326c1106c0ef6c,
        0x0cd6c0ac6c08a6c0696c0486c0276c0066bfe56bfc46bfa46bf836bf636bf426,
        0xbf226bf016bee16bec16bea16be816be626be426be226be036bde36bdc46bda4,
        0x6bd856bd666bd476bd286bd096bcea6bccc6bcad6bc8e6bc706bc526bc336bc1,
        0x56bbf76bbd96bbbb6bb9d6bb7f6bb626bb446bb266bb096baec6bace6bab16ba,
        0x946ba776ba5a6ba3d6ba206ba036b9e66b9ca6b9ad6b9916b9746b9586b93c6b,
        0x9206b9046b8e86b8cc6b8b06b8946b8796b85d6b8416b8266b80b6b7ef6b7d46,
        0xb7b96b79e6b7836b7686b74d6b7326b7176b6fd6b6e26b6c86b6ad6b6936b679,
        0x6b65e6b6446b62a6b6106b5f66b5dd6b5c36b5a96b58f6b5766b55c6b5436b52,
        0xa6b5106b4f76b4de6b4c56b4ac6b4936b47a6b4616b4496b4306b4176b3ff6b3,
        0xe66b3ce6b3b66b39d6b3856b36d6b3556b33d6b3256b30d6b2f66b2de6b2c66b,
        0x2af6b2976b2806b2686b2516b23a6b2236b20c6b1f56b1de6b1c76b1b06b1996,
        0xb1826b16c6b1556b13f6b1286b1126b0fb6b0e56b0cf6b0b96b0a36b08d6b077,
        0x6b0616b04b6b0356b0206b00a6aff46afdf6afc96afb46af9f6af8a6af746af5,
        0xf6af4a6af356af206af0b6aef76aee26aecd6aeb96aea46ae8f6ae7b6ae676ae,
        0x526ae3e6ae2a6ae166ae026adee6adda6adc66adb26ad9e6ad8a6ad776ad636a,
        0xd506ad3c6ad296ad156ad026acef6acdc6acc96acb66aca36ac906ac7d6ac6a6,
        0xac576ac446ac326ac1f6ac0d6abfa6abe86abd66abc36abb16ab9f6ab8d6ab7b,
        0x6ab696ab576ab456ab336ab216ab106aafe6aaec6aadb6aac96aab86aaa66aa9,
        0x56aa846aa736aa626aa506aa3f6aa2f6aa1e6aa0d6a9fc6a9eb6a9db6a9ca6a9,
        0xb96a9a96a9986a9886a9786a9676a9576a9476a9376a9276a9176a9076a8f76a,
        0x8e76a8d76a8c86a8b86a8a86a8996a8896a87a6a86a6a85b6a84c6a83d6a82d6,
        0xa81e6a80f6a8006a7f16a7e26a7d46a7c56a7b66a7a76a7996a78a6a77c6a76d,
        0x6a75f6a7506a7426a7346a7266a7186a70a6a6fc6a6ee6a6e06a6d26a6c46a6b,
        0x66a6a96a69b6a68d6a6806a6726a6656a6586a64a6a63d6a6306a6236a6166a6,
        0x096a5fc6a5ef6a5e26a5d56a5c86a5bb6a5af6a5a26a5966a5896a57d6a5706a,
        0x5646a5586a54b6a53f6a5336a5276a51b6a50f6a5036a4f76a4ec6a4e06a4d46,
        0xa4c86a4bd6a4b16a4a66a49a6a48f6a4846a4796a46d6a4626a4576a44c6a441,
        0x6a4366a42b6a4206a4166a40b6a4006a3f66a3eb6a3e16a3d66a3cc6a3c16a3b,
        0x76a3ad6a3a36a3986a38e6a3846a37a6a3706a3676a35d6a3536a3496a3406a3,
        0x366a32d6a3236a31a6a3106a3076a2fe6a2f46a2eb6a2e26a2d96a2d06a2c76a,
        0x2be6a2b56a2ad6a2a46a29b6a2936a28a6a2816a2796a2716a2686a2606a2586,
        0xa2506a2476a23f6a2376a22f6a2276a21f6a2186a2106a2086a2016a1f96a1f1,
        0x6a1ea6a1e36a1db6a1d46a1cd6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a19,
        0x46a18e6a1876a1806a17a6a1736a16d6a1666a1606a1596a1536a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11d6a1176a1126a10c6a1076a1016a0fc6a,
        0x0f66a0f16a0ec6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c46a0bf6a0ba6,
        0xa0b56a0b16a0ac6a0a86a0a36a09f6a09b6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0776a0736a06f6a06b6a0686a0646a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x2f6a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffb77fe777fc077f8577f3777ed777e6577de277d5077cae77bfd77b3f77a7,
        0x5779a0778bf777d6776e4775ea774ea773e3772d7771c7770b376f9c76e8276d,
        0x6676c4876b2976a09768e9767c9766aa7658a7646c7634f762327611875ffe75,
        0xee675dd075cbc75baa75a9a7598c75880757767566f7556a7546775366752677,
        0x516b7507274f7a74e8574d9274ca274bb374ac7749de748f6748117472e7464d,
        0x7456e74491743b7742de74208741337406173f9073ec273df573d2a73c6173b9,
        0xa73ad573a117395073890737d1737157365a735a0734e9734337337e732cb732,
        0x1a7316a730bb7300e72f6372eb972e1072d6872cc272c1e72b7a72ad872a3872,
        0x998728fa7285d727c1727267268d725f57255e724c7724337239f7230c7227b7,
        0x21ea7215a720cc7203f71fb271f2771e9c71e1371d8a71d0271c7c71bf671b71,
        0x71aed71a6a719e871966718e671866717e771769716ec71670715f471579714f,
        0xf714867140e713967131f712a871233711be7114a710d67106370ff170f8070f,
        0x0f70e9f70e3070dc170d5370ce570c7870c0c70ba070b3570acb70a61709f870,
        0x98f70927708bf70858707f27078c70727706c27065d705fa7059770534704d27,
        0x04707040f703ae7034e702ee7028f70231701d27017570117700ba7005e70002,
        0x6ffa76ff4c6fef16fe976fe3d6fde46fd8b6fd336fcdb6fc836fc2c6fbd66fb7,
        0xf6fb296fad46fa7f6fa2a6f9d66f9826f92e6f8db6f8886f8366f7e46f7926f7,
        0x416f6f06f69f6f64f6f5ff6f5af6f5606f5116f4c36f4756f4276f3d96f38c6f,
        0x33f6f2f36f2a66f25b6f20f6f1c46f1796f12e6f0e46f09a6f0506f0076efbe6,
        0xef756ef2d6eee46ee9c6ee556ee0d6edc66ed806ed396ecf36ecad6ec686ec22,
        0x6ebdd6eb986eb546eb0f6eacb6ea886ea446ea016e9be6e97b6e9396e8f76e8b,
        0x56e8736e8316e7f06e7af6e76f6e72e6e6ee6e6ae6e66e6e62f6e5ef6e5b06e5,
        0x716e5336e4f46e4b66e4786e43b6e3fd6e3c06e3836e3466e3096e2cd6e2916e,
        0x2556e2196e1de6e1a26e1676e12c6e0f26e0b76e07d6e0436e0096dfcf6df966,
        0xdf5c6df236deea6deb26de796de416de096ddd16dd996dd626dd2a6dcf36dcbc,
        0x6dc856dc4f6dc186dbe26dbac6db766db406db0b6dad56daa06da6b6da366da0,
        0x26d9cd6d9996d9656d9316d8fd6d8c96d8966d8626d82f6d7fc6d7c96d7976d7,
        0x646d7326d7006d6ce6d69c6d66a6d6386d6076d5d66d5a56d5746d5436d5126d,
        0x4e26d4b26d4816d4516d4216d3f26d3c26d3936d3636d3346d3056d2d66d2a86,
        0xd2796d24b6d21c6d1ee6d1c06d1926d1656d1376d10a6d0dc6d0af6d0826d055,
        0x6d0296cffc6cfcf6cfa36cf776cf4b6cf1f6cef36cec76ce9c6ce706ce456ce1,
        0xa6cdef6cdc46cd996cd6e6cd446cd196ccef6ccc56cc9b6cc716cc476cc1d6cb,
        0xf46cbca6cba16cb786cb4e6cb266cafd6cad46caab6ca836ca5a6ca326ca0a6c,
        0x9e26c9ba6c9926c96a6c9436c91b6c8f46c8cd6c8a66c87f6c8586c8316c80a6,
        0xc7e46c7bd6c7976c7716c74a6c7246c6fe6c6d96c6b36c68d6c6686c6426c61d,
        0x6c5f86c5d36c5ae6c5896c5646c53f6c51b6c4f66c4d26c4ae6c48a6c4656c44,
        0x26c41e6c3fa6c3d66c3b36c38f6c36c6c3496c3256c3026c2df6c2bc6c29a6c2,
        0x776c2546c2326c20f6c1ed6c1cb6c1a96c1876c1656c1436c1216c1006c0de6c,
        0x0bc6c09b6c07a6c0596c0386c0176bff66bfd56bfb46bf936bf736bf526bf326,
        0xbf126bef16bed16beb16be916be716be526be326be126bdf36bdd36bdb46bd95,
        0x6bd766bd576bd386bd196bcfa6bcdb6bcbc6bc9e6bc7f6bc616bc426bc246bc0,
        0x66bbe86bbca6bbac6bb8e6bb706bb536bb356bb186bafa6badd6bac06baa26ba,
        0x856ba686ba4b6ba2e6ba126b9f56b9d86b9bc6b99f6b9836b9666b94a6b92e6b,
        0x9126b8f66b8da6b8be6b8a26b8866b86b6b84f6b8346b8186b7fd6b7e26b7c66,
        0xb7ab6b7906b7756b75a6b7406b7256b70a6b6f06b6d56b6bb6b6a06b6866b66c,
        0x6b6516b6376b61d6b6036b5e96b5d06b5b66b59c6b5836b5696b5506b5366b51,
        0xd6b5046b4eb6b4d16b4b86b49f6b4876b46e6b4556b43c6b4246b40b6b3f36b3,
        0xda6b3c26b3aa6b3916b3796b3616b3496b3316b3196b3016b2ea6b2d26b2ba6b,
        0x2a36b28b6b2746b25d6b2456b22e6b2176b2006b1e96b1d26b1bb6b1a46b18e6,
        0xb1776b1606b14a6b1336b11d6b1076b0f06b0da6b0c46b0ae6b0986b0826b06c,
        0x6b0566b0406b02a6b0156afff6afea6afd46afbf6afa96af946af7f6af6a6af5,
        0x56af406af2b6af166af016aeec6aed76aec36aeae6ae9a6ae856ae716ae5c6ae,
        0x486ae346ae206ae0c6adf86ade46add06adbc6ada86ad946ad816ad6d6ad596a,
        0xd466ad326ad1f6ad0c6acf96ace56acd26acbf6acac6ac996ac866ac736ac616,
        0xac4e6ac3b6ac296ac166ac036abf16abdf6abcc6abba6aba86ab966ab846ab72,
        0x6ab606ab4e6ab3c6ab2a6ab186ab076aaf56aae36aad26aac16aaaf6aa9e6aa8,
        0xd6aa7b6aa6a6aa596aa486aa376aa266aa156aa046a9f46a9e36a9d26a9c26a9,
        0xb16a9a16a9906a9806a96f6a95f6a94f6a93f6a92f6a91f6a90f6a8ff6a8ef6a,
        0x8df6a8cf6a8c06a8b06a8a16a8916a8816a8726a8636a8536a8446a8356a8266,
        0xa8176a8086a7f96a7ea6a7db6a7cc6a7bd6a7af6a7a06a7916a7836a7746a766,
        0x6a7586a7496a73b6a72d6a71f6a7116a7036a6f56a6e76a6d96a6cb6a6bd6a6a,
        0xf6a6a26a6946a6876a6796a66c6a65e6a6516a6446a6366a6296a61c6a60f6a6,
        0x026a5f56a5e86a5db6a5cf6a5c26a5b56a5a86a59c6a58f6a5836a5766a56a6a,
        0x55e6a5526a5456a5396a52d6a5216a5156a5096a4fd6a4f16a4e66a4da6a4ce6,
        0xa4c36a4b76a4ac6a4a06a4956a4896a47e6a4736a4686a45d6a4526a4476a43c,
        0x6a4316a4266a41b6a4106a4066a3fb6a3f06a3e66a3db6a3d16a3c66a3bc6a3b,
        0x26a3a86a39e6a3936a3896a37f6a3756a36c6a3626a3586a34e6a3456a33b6a3,
        0x316a3286a31e6a3156a30c6a3026a2f96a2f06a2e76a2de6a2d56a2cc6a2c36a,
        0x2ba6a2b16a2a86a2a06a2976a28e6a2866a27d6a2756a26c6a2646a25c6a2546,
        0xa24b6a2436a23b6a2336a22b6a2236a21c6a2146a20c6a2046a1fd6a1f56a1ee,
        0x6a1e66a1df6a1d76a1d06a1c96a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x16a18a6a1846a17d6a1766a1706a1696a1636a15d6a1566a1506a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11a6a1156a10f6a1096a1046a0fe6a0f96a,
        0x0f46a0ee6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bc6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 192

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
        checkHeight grid (reachTick 136 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 192 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 192 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 192 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 192 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 192 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 192 :=
    (Slice.join 139711
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 136 192 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P192
