import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fa787e8787ca787a17876c7872d786e17868c7862d785c378550784d,
        0x47844f783c27832d78291781ee781457809677fe177f2777e6977da777ce077c,
        0x1677b4a77a7a779a8778d3777fd777257764c7757277497773bb772df7720377,
        0x1267704976f6d76e9076db476cd976bff76b2476a4b769737689b767c5766f07,
        0x661b7654876476763a5762d6762087613b7606f75fa575edc75e1575d4e75c8a,
        0x75bc675b0475a4375984758c67580a7574f75695755dd7552675471753bc7530,
        0xa75258751a8750f97504c74fa074ef574e4b74da374cfc74c5674bb174b0e74a,
        0x6c749cb7492b7488d747ef74753746b87461e74585744ed74457743c17432d74,
        0x2997420774175740e57405673fc773f3a73eae73e2273d9873d0e73c8673bfe7,
        0x3b7773af273a6d739e973965738e373862737e173761736e273664735e77356a,
        0x734ef73474733fa73380733087329073219731a27312c730b77304372fd072f5,
        0xd72eeb72e7972e0872d9872d2972cba72c4b72bde72b7172b0572a9972a2e729,
        0xc37295a728f07288872820727b872751726eb7268572620725bb72557724f372,
        0x4907242d723cb7236a72309722a872248721e97218a7212b720cd7206f720127,
        0x1fb671f5a71efe71ea371e4871dee71d9471d3a71ce171c8971c3171bd971b82,
        0x71b2b71ad471a7e71a29719d47197f7192a718d67188371830717dd7178a7173,
        0x8716e67169571644715f4715a37155471504714b57146671418713ca7137c713,
        0x2e712e17129571248711fc711b1711657111a710cf710857103b70ff170fa770,
        0xf5e70f1570ecd70e8570e3d70df570dae70d6770d2070cd970c9370c4d70c077,
        0x0bc270b7d70b3870af470ab070a6c70a28709e4709a17095e7091c708d970897,
        0x7085570814707d2707917075170710706d0706907065070610705d1705927055,
        0x370514704d670497704597041c703de703a17036470327702eb702ae70272702,
        0x36701fa701bf70184701497010e700d3700997005e700246ffeb6ffb16ff786f,
        0xf3e6ff066fecd6fe946fe5c6fe246fdec6fdb46fd7c6fd456fd0e6fcd76fca06,
        0xfc696fc336fbfc6fbc66fb906fb5b6fb256faf06faba6fa856fa516fa1c6f9e8,
        0x6f9b36f97f6f94b6f9176f8e46f8b06f87d6f84a6f8176f7e46f7b26f77f6f74,
        0xd6f71b6f6e96f6b76f6866f6546f6236f5f26f5c16f5906f55f6f52f6f4ff6f4,
        0xce6f49e6f46e6f43f6f40f6f3e06f3b06f3816f3526f3236f2f56f2c66f2986f,
        0x26a6f23b6f20d6f1e06f1b26f1846f1576f12a6f0fd6f0d06f0a36f0766f04a6,
        0xf01d6eff16efc56ef996ef6d6ef416ef156eeea6eebf6ee936ee686ee3d6ee12,
        0x6ede86edbd6ed936ed686ed3e6ed146ecea6ecc06ec976ec6d6ec446ec1a6ebf,
        0x16ebc86eb9f6eb766eb4d6eb256eafc6ead46eaac6ea846ea5c6ea346ea0c6e9,
        0xe46e9bd6e9956e96e6e9476e9206e8f96e8d26e8ab6e8846e85e6e8376e8116e,
        0x7eb6e7c56e79f6e7796e7536e72e6e7086e6e36e6bd6e6986e6736e64e6e6296,
        0xe6046e5df6e5bb6e5966e5726e54e6e52a6e5056e4e16e4be6e49a6e4766e453,
        0x6e42f6e40c6e3e86e3c56e3a26e37f6e35c6e33a6e3176e2f46e2d26e2af6e28,
        0xd6e26b6e2496e2276e2056e1e36e1c16e1a06e17e6e15d6e13b6e11a6e0f96e0,
        0xd86e0b76e0966e0756e0546e0346e0136dff36dfd26dfb26df926df726df526d,
        0xf326df126def26ded36deb36de946de746de556de366de166ddf76ddd86ddba6,
        0xdd9b6dd7c6dd5d6dd3f6dd206dd026dce46dcc66dca76dc896dc6b6dc4e6dc30,
        0x6dc126dbf46dbd76dbb96db9c6db7f6db616db446db276db0a6daed6dad06dab,
        0x46da976da7a6da5e6da416da256da096d9ec6d9d06d9b46d9986d97c6d9616d9,
        0x456d9296d90e6d8f26d8d76d8bb6d8a06d8856d8696d84e6d8336d8186d7fe6d,
        0x7e36d7c86d7ad6d7936d7786d75e6d7446d7296d70f6d6f56d6db6d6c16d6a76,
        0xd68d6d6736d65a6d6406d6266d60d6d5f46d5da6d5c16d5a86d58f6d5766d55c,
        0x6d5446d52b6d5126d4f96d4e06d4c86d4af6d4976d47f6d4666d44e6d4366d41,
        0xe6d4066d3ee6d3d66d3be6d3a66d38e6d3776d35f6d3486d3306d3196d3016d2,
        0xea6d2d36d2bc6d2a56d28e6d2776d2606d2496d2326d21c6d2056d1ef6d1d86d,
        0x1c26d1ab6d1956d17f6d1696d1526d13c6d1266d1116d0fb6d0e56d0cf6d0b96,
        0xd0a46d08e6d0796d0636d04e6d0396d0246d00e6cff96cfe46cfcf6cfba6cfa5,
        0x6cf916cf7c6cf676cf536cf3e6cf296cf156cf016ceec6ced86cec46ceb06ce9,
        0xc6ce886ce746ce606ce4c6ce386ce246ce116cdfd6cde96cdd66cdc36cdaf6cd,
        0x9c6cd896cd756cd626cd4f6cd3c6cd296cd166cd036ccf16ccde6cccb6ccb86c,
        0xca66cc936cc816cc6f6cc5c6cc4a6cc386cc256cc136cc016cbef6cbdd6cbcb6,
        0xcbba6cba86cb966cb846cb736cb616cb506cb3e6cb2d6cb1c6cb0a6caf96cae8,
        0x6cad76cac66cab56caa46ca936ca826ca716ca616ca506ca3f6ca2f6ca1e6ca0,
        0xe6c9fd6c9ed6c9dd6c9cd6c9bc6c9ac6c99c6c98c6c97c6c96c6c95c6c94d6c9,
        0x3d6c92d6c91e6c90e6c8fe6c8ef6c8e06c8d06c8c16c8b26c8a26c8936c8846c,
        0x8756c8666c8576c8486c8396c82b6c81c6c80d6c7ff6c7f06c7e16c7d36c7c56,
        0xc7b66c7a86c79a6c78b6c77d6c76f6c7616c7536c7456c7376c7296c71c6c70e,
        0x6c7006c6f36c6e56c6d76c6ca6c6bd6c6af6c6a26c6956c6876c67a6c66d6c66,
        0x06c6536c6466c6396c62c6c6206c6136c6066c5f96c5ed6c5e06c5d46c5c76c5,
        0xbb6c5af6c5a26c5966c58a6c57e6c5726c5666c55a6c54e6c5426c5366c52a6c,
        0x51f6c5136c5076c4fc6c4f06c4e56c4d96c4ce6c4c36c4b76c4ac6c4a16c4966,
        0xc48b6c4806c4756c46a6c45f6c4546c44a6c43f6c4346c42a6c41f6c4156c40a,
        0x6c4006c3f66c3eb6c3e16c3d76c3cd6c3c36c3b96c3af6c3a56c39b6c3916c38,
        0x76c37d6c3746c36a6c3616c3576c34e6c3446c33b6c3316c3286c31f6c3166c3,
        0x0d6c3046c2fb6c2f26c2e96c2e06c2d76c2ce6c2c66c2bd6c2b46c2ac6c2a36c,
        0x29b6c2926c28a6c2826c27a6c2716c2696c2616c2596c2516c2496c2416c2396,
        0xc2326c22a6c2226c21b6c2136c20c6c2046c1fd6c1f56c1ee6c1e76c1e06c1d8,
        0x6c1d16c1ca6c1c36c1bc6c1b56c1ae6c1a86c1a16c19a6c1946c18d6c1866c18,
        0x06c17a6c1736c16d6c1676c1606c15a6c1546c14e6c1486c1426c13c6c1366c1,
        0x306c12b6c1256c11f6c11a6c1146c10f6c1096c1046c0ff6c0f96c0f46c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cc6c0c86c0c36c0be6c0ba6c0b56c0b16,
        0xc0ac6c0a86c0a46c09f6c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07b,
        0x6c0786c0746c0716c06d6c0696c0666c0636c05f6c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03e6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fd787f1787d9787b6787877874c78707786b77865c785f878589785127849,
        0x17840878377782df7823f78199780ed7803b77f8477ec877e0877d4377c7b77b,
        0xaf77ae177a107793d7786777790776b8775de77504774287734c772707719377,
        0x0b776fda76efe76e2276d4676c6b76b9176ab7769de76907768307675a766857,
        0x65b1764df7640d7633d7626e761a1760d47600975f4075e7875db175ceb75c27,
        0x75b6575aa3759e37592575868757ac756f27563975581754cb7541675363752b,
        0x07520075150750a274ff574f4a74ea074df774d4f74ca874c0374b5f74abd74a,
        0x1b7497b748dc7483e747a1747057466b745d174539744a27440b74376742e374,
        0x250741be7412d7409d7400e73f8073ef473e6873ddd73d5373cca73c4273bba7,
        0x3b3473aaf73a2a739a773924738a273821737a173722736a373625735a87352c,
        0x734b173437733bd73344732cb73254731dd73167730f27307d7300972f9672f2,
        0x472eb272e4172dd072d6072cf172c8272c1572ba772b3b72acf72a63729f9729,
        0x8e72925728bc72853727ec727847271e726b872652725ed7258972525724c172,
        0x45e723fc7239a72339722d87227872218721b97215a720fc7209e7204171fe47,
        0x1f8871f2c71ed071e7571e1b71dc171d6771d0e71cb571c5d71c0571bad71b56,
        0x71aff71aa971a53719fe719a97195471900718ac7185971806717b3717617170,
        0xf716be7166d7161c715cb7157b7152c714dc7148d7143f713f1713a371355713,
        0x08712bb7126e71222711d67118b71140710f5710aa710607101670fcc70f8370,
        0xf3a70ef170ea970e6170e1970dd170d8a70d4370cfc70cb670c7070c2a70be57,
        0x0ba070b5b70b1670ad270a8d70a4a70a06709c3709807093d708fb708b870876,
        0x70835707f3707b27077170730706f0706b07067070630705f0705b1705727053,
        0x3704f5704b6704787043b703fd703c0703827034670309702cc7029070254702,
        0x18701dd701a1701667012b700f0700b67007c70041700086ffce6ff946ff5b6f,
        0xf226fee96feb06fe786fe406fe086fdd06fd986fd606fd296fcf26fcbb6fc846,
        0xfc4e6fc176fbe16fbab6fb756fb406fb0a6fad56faa06fa6b6fa366fa026f9cd,
        0x6f9996f9656f9316f8fe6f8ca6f8976f8646f8316f7fe6f7cb6f7996f7666f73,
        0x46f7026f6d06f69e6f66d6f63c6f60a6f5d96f5a86f5786f5476f5176f4e66f4,
        0xb66f4866f4576f4276f3f76f3c86f3996f36a6f33b6f30c6f2dd6f2af6f2816f,
        0x2526f2246f1f76f1c96f19b6f16e6f1406f1136f0e66f0b96f08c6f0606f0336,
        0xf0076efdb6efaf6ef836ef576ef2b6ef006eed46eea96ee7e6ee536ee286edfd,
        0x6edd26eda86ed7d6ed536ed296ecff6ecd56ecab6ec826ec586ec2f6ec066ebd,
        0xc6ebb36eb8b6eb626eb396eb116eae86eac06ea986ea706ea486ea206e9f86e9,
        0xd06e9a96e9826e95a6e9336e90c6e8e56e8be6e8986e8716e84b6e8246e7fe6e,
        0x7d86e7b26e78c6e7666e7406e71b6e6f56e6d06e6ab6e6856e6606e63b6e6176,
        0xe5f26e5cd6e5a96e5846e5606e53c6e5176e4f36e4cf6e4ac6e4886e4646e441,
        0x6e41d6e3fa6e3d76e3b46e3916e36e6e34b6e3286e3066e2e36e2c16e29e6e27,
        0xc6e25a6e2386e2166e1f46e1d26e1b06e18f6e16d6e14c6e12b6e1096e0e86e0,
        0xc76e0a66e0856e0656e0446e0236e0036dfe26dfc26dfa26df826df626df426d,
        0xf226df026dee26dec36dea36de846de646de456de266de076dde86ddc96ddaa6,
        0xdd8b6dd6d6dd4e6dd306dd116dcf36dcd56dcb66dc986dc7a6dc5c6dc3f6dc21,
        0x6dc036dbe66dbc86dbab6db8d6db706db536db366db196dafc6dadf6dac26daa,
        0x56da896da6c6da506da336da176d9fb6d9de6d9c26d9a66d98a6d96e6d9536d9,
        0x376d91b6d9006d8e46d8c96d8ad6d8926d8776d85c6d8416d8266d80b6d7f06d,
        0x7d56d7bb6d7a06d7866d76b6d7516d7366d71c6d7026d6e86d6ce6d6b46d69a6,
        0xd6806d6676d64d6d6336d61a6d6006d5e76d5ce6d5b46d59b6d5826d5696d550,
        0x6d5376d51e6d5066d4ed6d4d46d4bc6d4a36d48b6d4726d45a6d4426d42a6d41,
        0x26d3fa6d3e26d3ca6d3b26d39a6d3826d36b6d3536d33c6d3246d30d6d2f66d2,
        0xdf6d2c76d2b06d2996d2826d26b6d2556d23e6d2276d2106d1fa6d1e36d1cd6d,
        0x1b66d1a06d18a6d1746d15d6d1476d1316d11b6d1066d0f06d0da6d0c46d0af6,
        0xd0996d0846d06e6d0596d0436d02e6d0196d0046cfef6cfda6cfc56cfb06cf9b,
        0x6cf866cf716cf5d6cf486cf346cf1f6cf0b6cef66cee26cece6ceba6cea66ce9,
        0x26ce7e6ce6a6ce566ce426ce2e6ce1a6ce076cdf36cde06cdcc6cdb96cda56cd,
        0x926cd7f6cd6c6cd596cd466cd336cd206cd0d6ccfa6cce76ccd46ccc26ccaf6c,
        0xc9d6cc8a6cc786cc656cc536cc416cc2f6cc1c6cc0a6cbf86cbe66cbd46cbc36,
        0xcbb16cb9f6cb8d6cb7c6cb6a6cb596cb476cb366cb246cb136cb026caf16cadf,
        0x6cace6cabd6caac6ca9b6ca8b6ca7a6ca696ca586ca486ca376ca276ca166ca0,
        0x66c9f56c9e56c9d56c9c46c9b46c9a46c9946c9846c9746c9646c9556c9456c9,
        0x356c9256c9166c9066c8f76c8e76c8d86c8c86c8b96c8aa6c89b6c88c6c87d6c,
        0x86e6c85f6c8506c8416c8326c8236c8156c8066c7f76c7e96c7da6c7cc6c7bd6,
        0xc7af6c7a16c7936c7846c7766c7686c75a6c74c6c73e6c7306c7236c7156c707,
        0x6c6f96c6ec6c6de6c6d16c6c36c6b66c6a96c69b6c68e6c6816c6746c6676c65,
        0xa6c64d6c6406c6336c6266c6196c60c6c6006c5f36c5e76c5da6c5ce6c5c16c5,
        0xb56c5a96c59c6c5906c5846c5786c56c6c5606c5546c5486c53c6c5306c5256c,
        0x5196c50d6c5026c4f66c4eb6c4df6c4d46c4c86c4bd6c4b26c4a76c49c6c4906,
        0xc4856c47a6c4706c4656c45a6c44f6c4446c43a6c42f6c4246c41a6c4106c405,
        0x6c3fb6c3f06c3e66c3dc6c3d26c3c86c3be6c3b46c3aa6c3a06c3966c38c6c38,
        0x26c3796c36f6c3656c35c6c3526c3496c33f6c3366c32d6c3246c31a6c3116c3,
        0x086c2ff6c2f66c2ed6c2e46c2dc6c2d36c2ca6c2c16c2b96c2b06c2a86c29f6c,
        0x2976c28e6c2866c27e6c2756c26d6c2656c25d6c2556c24d6c2456c23d6c2366,
        0xc22e6c2266c21e6c2176c20f6c2086c2006c1f96c1f26c1ea6c1e36c1dc6c1d5,
        0x6c1ce6c1c76c1c06c1b96c1b26c1ab6c1a46c19e6c1976c1906c18a6c1836c17,
        0xd6c1766c1706c16a6c1636c15d6c1576c1516c14b6c1456c13f6c1396c1336c1,
        0x2e6c1286c1226c11d6c1176c1116c10c6c1076c1016c0fc6c0f76c0f26c0ec6c,
        0x0e76c0e26c0dd6c0d86c0d36c0cf6c0ca6c0c56c0c16c0bc6c0b76c0b36c0ae6,
        0xc0aa6c0a66c0a16c09d6c0996c0956c0916c08d6c0896c0856c0816c07d6c07a,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03b6c0386c0356c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 194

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
        checkHeight grid (reachTick 144 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 194 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 194 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 194 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 194 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 194 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 194 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P194
