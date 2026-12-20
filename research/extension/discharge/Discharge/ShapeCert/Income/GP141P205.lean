import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3e17b3837b2ea7b2197b1137afe37ae857ad077ab6b7a9b57a7ea7a61,
        0x47a4307a2447a05379e6079c6d79a7c7988c796a0794ba792db7910078f2b78d,
        0x5e78b99789da7882278672784c9783277818e77ffa77e6f77ce977b6b779f377,
        0x88177717775b177452772f9771a67705876f1076dcc76c8e76b5576a21768f17,
        0x67c6766a07657e7646076346762307611e7601175f0675e0075cfd75bfd75b01,
        0x75a08759127582075730756437555a754737538f752ae751cf750f37501a74f4,
        0x374e6e74d9c74ccc74bfe74b3374a6a749a3748dd7481b7475a7469b745de745,
        0x2374469743b2742fc7424874196740e67403773f8a73ede73e3473d8c73ce573,
        0xc3f73b9b73af973a57739b8739197387c737e173746736ad736157357e734e97,
        0x3455733c2733307329f7320f73181730f37306772fdc72f5272ec872e4072db9,
        0x72d3372cae72c2972ba672b2472aa272a22729a272923728a572828727ac7273,
        0x1726b67263d725c47254c724d47245e723e872373722ff7228b72218721a6721,
        0x35720c47205471fe571f7671f0871e9b71e2e71dc271d5771cec71c8271c1971,
        0xbb071b4871ae071a7971a13719ad71948718e37187f7181b717b871755716f37,
        0x169271631715d17157171511714b271454713f6713997133c712df7128471228,
        0x711cd7117271118710bf710667100d70fb570f5d70f0570eae70e5870e0270da,
        0xc70d5770d0270cad70c5970c0570bb270b5f70b0d70abb70a6970a18709c7709,
        0x7670926708d67088670837707e87079a7074c706fe706b17066470617705cb70,
        0x57f70533704e87049d7045270407703bd703747032a702e17029870250702087,
        0x01c07017870131700ea700a37005d700166ffd16ff8b6ff466ff016febc6fe78,
        0x6fe346fdf06fdac6fd696fd266fce36fca06fc5e6fc1c6fbda6fb996fb576fb1,
        0x66fad66fa956fa556fa156f9d56f9966f9566f9176f8d86f89a6f85c6f81e6f7,
        0xe06f7a26f7656f7276f6eb6f6ae6f6716f6356f5f96f5bd6f5826f5466f50b6f,
        0x4d06f4956f45b6f4206f3e66f3ac6f3736f3396f3006f2c76f28e6f2556f21d6,
        0xf1e46f1ac6f1746f13d6f1056f0ce6f0976f0606f0296eff26efbc6ef866ef50,
        0x6ef1a6eee46eeaf6ee7a6ee456ee106eddb6eda66ed726ed3e6ed0a6ecd66eca,
        0x26ec6f6ec3b6ec086ebd56eba26eb706eb3d6eb0b6ead86eaa66ea756ea436ea,
        0x116e9e06e9af6e97e6e94d6e91c6e8eb6e8bb6e88b6e85b6e82b6e7fb6e7cb6e,
        0x79c6e76c6e73d6e70e6e6df6e6b06e6826e6536e6256e5f76e5c96e59b6e56d6,
        0xe53f6e5126e4e56e4b76e48a6e45d6e4316e4046e3d86e3ab6e37f6e3536e327,
        0x6e2fb6e2cf6e2a46e2786e24d6e2226e1f76e1cc6e1a16e1766e14c6e1216e0f,
        0x76e0cd6e0a36e0796e04f6e0266dffc6dfd36dfaa6df806df576df2e6df066de,
        0xdd6deb46de8c6de646de3b6de136ddeb6ddc46dd9c6dd746dd4d6dd256dcfe6d,
        0xcd76dcb06dc896dc626dc3b6dc156dbee6dbc86dba26db7b6db556db2f6db0a6,
        0xdae46dabe6da996da736da4e6da296da046d9df6d9ba6d9956d9716d94c6d928,
        0x6d9036d8df6d8bb6d8976d8736d84f6d82b6d8086d7e46d7c16d79d6d77a6d75,
        0x76d7346d7116d6ee6d6cb6d6a96d6866d6646d6416d61f6d5fd6d5db6d5b96d5,
        0x976d5756d5546d5326d5116d4ef6d4ce6d4ad6d48b6d46a6d4496d4296d4086d,
        0x3e76d3c76d3a66d3866d3656d3456d3256d3056d2e56d2c56d2a56d2866d2666,
        0xd2466d2276d2086d1e86d1c96d1aa6d18b6d16c6d14d6d12e6d1106d0f16d0d3,
        0x6d0b46d0966d0786d05a6d03b6d01d6d0006cfe26cfc46cfa66cf896cf6b6cf4,
        0xe6cf306cf136cef66ced96cebc6ce9f6ce826ce656ce486ce2c6ce0f6cdf36cd,
        0xd66cdba6cd9e6cd826cd656cd496cd2e6cd126ccf66ccda6ccbf6cca36cc876c,
        0xc6c6cc516cc356cc1a6cbff6cbe46cbc96cbae6cb946cb796cb5e6cb446cb296,
        0xcb0f6caf46cada6cac06caa66ca8b6ca716ca576ca3e6ca246ca0a6c9f06c9d7,
        0x6c9bd6c9a46c98b6c9716c9586c93f6c9266c90d6c8f46c8db6c8c26c8a96c89,
        0x16c8786c8606c8476c82f6c8166c7fe6c7e66c7ce6c7b66c79e6c7866c76e6c7,
        0x566c73e6c7276c70f6c6f86c6e06c6c96c6b16c69a6c6836c66c6c6556c63e6c,
        0x6276c6106c5f96c5e36c5cc6c5b56c59f6c5886c5726c55b6c5456c52f6c5196,
        0xc5036c4ed6c4d76c4c16c4ab6c4956c47f6c46a6c4546c43f6c4296c4146c3fe,
        0x6c3e96c3d46c3bf6c3aa6c3956c3806c36b6c3566c3416c32c6c3186c3036c2e,
        0xf6c2da6c2c66c2b16c29d6c2896c2756c2616c24d6c2396c2256c2116c1fd6c1,
        0xe96c1d56c1c26c1ae6c19b6c1876c1746c1616c14d6c13a6c1276c1146c1016c,
        0x0ee6c0db6c0c86c0b56c0a26c0906c07d6c06a6c0586c0456c0336c0216c00e6,
        0xbffc6bfea6bfd86bfc66bfb46bfa26bf906bf7e6bf6c6bf5b6bf496bf376bf26,
        0x6bf146bf036bef26bee06becf6bebe6bead6be9b6be8a6be796be686be586be4,
        0x76be366be256be156be046bdf46bde36bdd36bdc26bdb26bda26bd916bd816bd,
        0x716bd616bd516bd416bd316bd226bd126bd026bcf26bce36bcd36bcc46bcb46b,
        0xca56bc966bc866bc776bc686bc596bc4a6bc3b6bc2c6bc1d6bc0e6bbff6bbf16,
        0xbbe26bbd36bbc56bbb66bba86bb996bb8b6bb7d6bb6e6bb606bb526bb446bb36,
        0x6bb286bb1a6bb0c6bafe6baf06bae36bad56bac76baba6baac6ba9f6ba916ba8,
        0x46ba776ba6a6ba5c6ba4f6ba426ba356ba286ba1b6ba0e6ba026b9f56b9e86b9,
        0xdb6b9cf6b9c26b9b66b9a96b99d6b9916b9846b9786b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90c6b9006b8f56b8e96b8de6b8d26b8c76b8bb6b8b06,
        0xb8a56b8996b88e6b8836b8786b86d6b8626b8576b84c6b8416b8366b82c6b821,
        0x6b8166b80c6b8016b7f76b7ed6b7e26b7d86b7ce6b7c36b7b96b7af6b7a56b79,
        0xb6b7916b7876b77d6b7746b76a6b7606b7576b74d6b7436b73a6b7316b7276b7,
        0x1e6b7156b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6986b6906b6886b67f6b6776b66f6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6276b61f6b6176b60f6b6086b6006b5f96b5f16b5ea6b5e3,
        0x6b5dc6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f07b3b27b3367b2817b1957b07a7af327adc47ac367aa8d7a8cc7a6fc7a51,
        0xe7a3377a14879f5679d6379b707998079793795aa793c7791ea7901278e4178c,
        0x7878ab6788fb787477859a783f578258780c277f3277daa77c2877aad7793877,
        0x7ca7766277500773a47724e770fe76fb276e6c76d2c76bf076aba769887685a7,
        0x67327660e764ee763d2762ba761a67609675f8a75e8275d7d75c7c75b7e75a84,
        0x7598c75898757a7756b9755ce754e6754007531e7523e751617508674fad74ed,
        0x874e0474d3374c6474b9874ace74a06749407487c747ba746fa7463c74580744,
        0xc67440d74357742a2741ef7413e7408e73fe073f3473e8973ddf73d3873c9273,
        0xbed73b4a73aa873a0773968738ca7382e73793736f973661735c9735337349e7,
        0x340b73378732e773257731c87313a730ad7302172f9672f0d72e8472dfc72d76,
        0x72cf072c6b72be772b6572ae372a62729e272962728e472867727ea7276e726f,
        0x3726797260072587725107249972423723ad72339722c572252721df7216d720,
        0xfc7208c7201c71fad71f3f71ed271e6571df871d8d71d2271cb771c4d71be471,
        0xb7c71b1471aad71a46719e07197a71915718b17184d717e97178771724716c37,
        0x166171601715a171541714e27148371425713c77136a7130e712b171256711fa,
        0x711a071145710ec710927103970fe170f8970f3170eda70e8370e2d70dd770d8,
        0x170d2c70cd770c8370c2f70bdc70b8970b3670ae470a9270a40709ef7099e709,
        0x4e708fe708ae7085f70810707c17077370725706d77068a7063d705f1705a570,
        0x5597050d704c2704777042d703e2703987034f70306702bd702747022c701e47,
        0x019c701547010d700c670080700396fff46ffae6ff686ff236fede6fe9a6fe56,
        0x6fe126fdce6fd8a6fd476fd046fcc16fc7f6fc3d6fbfb6fbb96fb786fb376faf,
        0x66fab56fa756fa356f9f56f9b56f9766f9376f8f86f8b96f87b6f83d6f7ff6f7,
        0xc16f7836f7466f7096f6cc6f6906f6536f6176f5db6f59f6f5646f5296f4ed6f,
        0x4b36f4786f43d6f4036f3c96f38f6f3566f31c6f2e36f2aa6f2716f2396f2006,
        0xf1c86f1906f1586f1216f0e96f0b26f07b6f0446f00e6efd76efa16ef6b6ef35,
        0x6eeff6eeca6ee946ee5f6ee2a6edf56edc16ed8c6ed586ed246ecf06ecbc6ec8,
        0x86ec556ec226ebef6ebbc6eb896eb566eb246eaf26eabf6ea8d6ea5c6ea2a6e9,
        0xf96e9c76e9966e9656e9346e9046e8d36e8a36e8736e8436e8136e7e36e7b36e,
        0x7846e7556e7266e6f76e6c86e6996e66a6e63c6e60e6e5e06e5b26e5846e5566,
        0xe5296e4fb6e4ce6e4a16e4746e4476e41a6e3ee6e3c16e3956e3696e33d6e311,
        0x6e2e56e2b96e28e6e2636e2376e20c6e1e16e1b66e18c6e1616e1376e10c6e0e,
        0x26e0b86e08e6e0646e03b6e0116dfe76dfbe6df956df6c6df436df1a6def16de,
        0xc96dea06de786de506de276ddff6ddd76ddb06dd886dd606dd396dd126dcea6d,
        0xcc36dc9c6dc756dc4f6dc286dc016dbdb6dbb56db8f6db686db426db1d6daf76,
        0xdad16daac6da866da616da3c6da166d9f16d9cc6d9a86d9836d95e6d93a6d915,
        0x6d8f16d8cd6d8a96d8856d8616d83d6d81a6d7f66d7d26d7af6d78c6d7696d74,
        0x66d7236d7006d6dd6d6ba6d6986d6756d6536d6306d60e6d5ec6d5ca6d5a86d5,
        0x866d5646d5436d5216d5006d4de6d4bd6d49c6d47b6d45a6d4396d4186d3f76d,
        0x3d76d3b66d3966d3756d3556d3356d3156d2f56d2d56d2b56d2956d2766d2566,
        0xd2376d2176d1f86d1d96d1ba6d19b6d17c6d15d6d13e6d11f6d1016d0e26d0c3,
        0x6d0a56d0876d0696d04a6d02c6d00e6cff16cfd36cfb56cf976cf7a6cf5c6cf3,
        0xf6cf226cf046cee76ceca6cead6ce906ce736ce576ce3a6ce1d6ce016cde56cd,
        0xc86cdac6cd906cd746cd576cd3b6cd206cd046cce86cccc6ccb16cc956cc7a6c,
        0xc5e6cc436cc286cc0d6cbf26cbd76cbbc6cba16cb866cb6b6cb516cb366cb1c6,
        0xcb016cae76cacd6cab36ca986ca7e6ca646ca4b6ca316ca176c9fd6c9e46c9ca,
        0x6c9b16c9976c97e6c9656c94b6c9326c9196c9006c8e76c8cf6c8b66c89d6c88,
        0x46c86c6c8536c83b6c8236c80a6c7f26c7da6c7c26c7aa6c7926c77a6c7626c7,
        0x4a6c7336c71b6c7036c6ec6c6d56c6bd6c6a66c68f6c6776c6606c6496c6326c,
        0x61b6c6056c5ee6c5d76c5c16c5aa6c5936c57d6c5676c5506c53a6c5246c50e6,
        0xc4f86c4e26c4cc6c4b66c4a06c48a6c4756c45f6c4496c4346c41f6c4096c3f4,
        0x6c3df6c3c96c3b46c39f6c38a6c3756c3606c34c6c3376c3226c30e6c2f96c2e,
        0x46c2d06c2bc6c2a76c2936c27f6c26b6c2576c2436c22f6c21b6c2076c1f36c1,
        0xdf6c1cc6c1b86c1a46c1916c17e6c16a6c1576c1446c1306c11d6c10a6c0f76c,
        0x0e46c0d16c0bf6c0ac6c0996c0866c0746c0616c04f6c03c6c02a6c0186c0056,
        0xbff36bfe16bfcf6bfbd6bfab6bf996bf876bf756bf646bf526bf406bf2f6bf1d,
        0x6bf0c6befa6bee96bed86bec66beb56bea46be936be826be716be606be4f6be3,
        0xe6be2e6be1d6be0c6bdfc6bdeb6bddb6bdca6bdba6bdaa6bd9a6bd896bd796bd,
        0x696bd596bd496bd396bd296bd1a6bd0a6bcfa6bceb6bcdb6bccb6bcbc6bcad6b,
        0xc9d6bc8e6bc7f6bc6f6bc606bc516bc426bc336bc246bc156bc076bbf86bbe96,
        0xbbdb6bbcc6bbbd6bbaf6bba06bb926bb846bb756bb676bb596bb4b6bb3d6bb2f,
        0x6bb216bb136bb056baf76baea6badc6bace6bac16bab36baa66ba986ba8b6ba7,
        0xd6ba706ba636ba566ba496ba3c6ba2f6ba226ba156ba086b9fb6b9ee6b9e26b9,
        0xd56b9c96b9bc6b9b06b9a36b9976b98a6b97e6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9126b9066b8fb6b8ef6b8e36b8d86b8cc6b8c16b8b66b8aa6,
        0xb89f6b8946b8896b87d6b8726b8676b85c6b8526b8476b83c6b8316b8266b81c,
        0x6b8116b8076b7fc6b7f26b7e76b7dd6b7d36b7c86b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7796b76f6b7656b75b6b7526b7486b73f6b7356b72c6b7236b7,
        0x196b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6bf6b6b76b6ae6b,
        0x6a56b69d6b6946b68c6b6836b67b6b6736b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e66b5df,
        0x6b5d86b5d16b5ca6b5c36b5bb6b5b56b5ae6b5a76b5a06b5996b5926b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50c6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 205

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
        checkHeight grid (reachTick 141 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 205 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 205 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 205 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 205 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 205 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 205 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P205
