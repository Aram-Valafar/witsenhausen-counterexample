import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf978be578bc478b9578b5978b1278abd78a5d789f27897c788fa7887,
        0x0787dc7873f7869a785ed785387847e783bd782f67822b7815b7808777fae77e,
        0xd377df577d1477c3177b4c77a657797e77895777ac776c2775d7774ed7740377,
        0x31977230771467705e76f7676e9076daa76cc576be176afe76a1d7693d7685e7,
        0x6781766a5765cb764f27641a76344762707619d760cc75ffc75f2e75e6175d97,
        0x75ccd75c0575b3f75a7a759b7758f67583675777756ba755ff755457548c753d,
        0x5753207526c751b9751087505874faa74efd74e5174da674cfe74c5674baf74b,
        0x0a74a67749c47492374883747e474746746aa7460f74575744dc74444743ad74,
        0x31874283741f07415d740cc7403c73fad73f1f73e9173e0573d7a73cf073c677,
        0x3bde73b5773ad173a4b739c773943738c07383e737bd7373d736bd7363f735c1,
        0x73544734c87344d733d273359732e073267731f073179731037308e7301a72fa,
        0x672f3372ec072e4e72ddd72d6d72cfd72c8e72c2072bb272b4572ad972a6d72a,
        0x02729977292d728c47285b727f37278b72724726bd72658725f27258d7252972,
        0x4c572462724007239d7233c722db7227a7221a721bb7215c720fd7209f720417,
        0x1fe471f8871f2b71ed071e7571e1a71dbf71d6671d0c71cb371c5b71c0371bab,
        0x71b5471afd71aa671a50719fb719a671951718fc718a97185571802717af7175,
        0xd7170b716b97166871617715c67157671526714d77148871439713eb7139c713,
        0x4f71301712b4712687121b711cf7118471138710ed710a3710587100e70fc570,
        0xf7b70f3270ee970ea170e5970e1170dc970d8270d3b70cf470cae70c6770c227,
        0x0bdc70b9770b5270b0d70ac970a8470a41709fd709ba7097770934708f1708af,
        0x7086d7082b707e9707a87076770726706e6706a67066670626705e6705a77056,
        0x870529704eb704ac7046e70430703f3703b5703787033b702fe702c270286702,
        0x497020e701d2701977015b70120700e6700ab70071700376fffd6ffc36ff896f,
        0xf506ff176fede6fea56fe6d6fe356fdfc6fdc56fd8d6fd556fd1e6fce76fcb06,
        0xfc796fc436fc0c6fbd66fba06fb6a6fb346faff6faca6fa956fa606fa2b6f9f6,
        0x6f9c26f98e6f95a6f9266f8f26f8bf6f88b6f8586f8256f7f26f7c06f78d6f75,
        0xb6f7286f6f66f6c56f6936f6616f6306f5ff6f5ce6f59d6f56c6f53c6f50b6f4,
        0xdb6f4ab6f47b6f44b6f41b6f3ec6f3bc6f38d6f35e6f32f6f3006f2d26f2a36f,
        0x2756f2476f2196f1eb6f1bd6f1906f1626f1356f1086f0db6f0ae6f0816f0546,
        0xf0286effb6efcf6efa36ef776ef4b6ef206eef46eec96ee9d6ee726ee476ee1c,
        0x6edf26edc76ed9c6ed726ed486ed1e6ecf46ecca6eca06ec766ec4d6ec236ebf,
        0xa6ebd16eba86eb7f6eb566eb2e6eb056eadd6eab46ea8c6ea646ea3c6ea146e9,
        0xed6e9c56e99e6e9766e94f6e9286e9016e8da6e8b36e88c6e8666e83f6e8196e,
        0x7f36e7cd6e7a76e7816e75b6e7356e7106e6ea6e6c56e69f6e67a6e6556e6306,
        0xe60b6e5e76e5c26e59d6e5796e5556e5316e50c6e4e86e4c46e4a16e47d6e459,
        0x6e4366e4126e3ef6e3cc6e3a96e3866e3636e3406e31d6e2fb6e2d86e2b66e29,
        0x36e2716e24f6e22d6e20b6e1e96e1c76e1a66e1846e1636e1416e1206e0ff6e0,
        0xde6e0bd6e09c6e07b6e05a6e0396e0196dff86dfd86dfb86df976df776df576d,
        0xf376df176def86ded86deb86de996de796de5a6de3b6de1c6ddfd6ddde6ddbf6,
        0xdda06dd816dd626dd446dd256dd076dce96dcca6dcac6dc8e6dc706dc526dc34,
        0x6dc176dbf96dbdb6dbbe6dba16db836db666db496db2c6db0f6daf26dad56dab,
        0x86da9b6da7f6da626da466da296da0d6d9f16d9d56d9b86d99c6d9816d9656d9,
        0x496d92d6d9126d8f66d8db6d8bf6d8a46d8896d86d6d8526d8376d81c6d8016d,
        0x7e76d7cc6d7b16d7976d77c6d7626d7476d72d6d7136d6f96d6de6d6c46d6ab6,
        0xd6916d6776d65d6d6436d62a6d6106d5f76d5de6d5c46d5ab6d5926d5796d560,
        0x6d5476d52e6d5156d4fc6d4e46d4cb6d4b36d49a6d4826d4696d4516d4396d42,
        0x16d4096d3f16d3d96d3c16d3a96d3916d37a6d3626d34a6d3336d31c6d3046d2,
        0xed6d2d66d2bf6d2a76d2906d27a6d2636d24c6d2356d21e6d2086d1f16d1db6d,
        0x1c46d1ae6d1986d1816d16b6d1556d13f6d1296d1136d0fd6d0e76d0d26d0bc6,
        0xd0a66d0916d07b6d0666d0506d03b6d0266d0116cffc6cfe66cfd16cfbd6cfa8,
        0x6cf936cf7e6cf696cf556cf406cf2c6cf176cf036ceee6ceda6cec66ceb26ce9,
        0xe6ce8a6ce766ce626ce4e6ce3a6ce266ce136cdff6cdeb6cdd86cdc46cdb16cd,
        0x9e6cd8a6cd776cd646cd516cd3e6cd2b6cd186cd056ccf26cce06cccd6ccba6c,
        0xca86cc956cc836cc706cc5e6cc4c6cc396cc276cc156cc036cbf16cbdf6cbcd6,
        0xcbbb6cba96cb986cb866cb746cb636cb516cb406cb2e6cb1d6cb0c6cafb6cae9,
        0x6cad86cac76cab66caa56ca946ca846ca736ca626ca516ca416ca306ca206ca0,
        0xf6c9ff6c9ee6c9de6c9ce6c9be6c9ae6c99d6c98d6c97d6c96e6c95e6c94e6c9,
        0x3e6c92e6c91f6c90f6c9006c8f06c8e16c8d16c8c26c8b36c8a36c8946c8856c,
        0x8766c8676c8586c8496c83a6c82c6c81d6c80e6c8006c7f16c7e26c7d46c7c66,
        0xc7b76c7a96c79b6c78c6c77e6c7706c7626c7546c7466c7386c72a6c71d6c70f,
        0x6c7016c6f36c6e66c6d86c6cb6c6bd6c6b06c6a36c6956c6886c67b6c66e6c66,
        0x16c6546c6476c63a6c62d6c6206c6146c6076c5fa6c5ee6c5e16c5d56c5c86c5,
        0xbc6c5af6c5a36c5976c58b6c57f6c5726c5666c55a6c54f6c5436c5376c52b6c,
        0x51f6c5146c5086c4fc6c4f16c4e56c4da6c4cf6c4c36c4b86c4ad6c4a26c4976,
        0xc48c6c4816c4766c46b6c4606c4556c44a6c4406c4356c42a6c4206c4156c40b,
        0x6c4006c3f66c3ec6c3e26c3d76c3cd6c3c36c3b96c3af6c3a56c39b6c3916c38,
        0x86c37e6c3746c36b6c3616c3576c34e6c3456c33b6c3326c3296c31f6c3166c3,
        0x0d6c3046c2fb6c2f26c2e96c2e06c2d76c2cf6c2c66c2bd6c2b56c2ac6c2a46c,
        0x29b6c2936c28a6c2826c27a6c2726c26a6c2616c2596c2516c2496c2426c23a6,
        0xc2326c22a6c2236c21b6c2136c20c6c2046c1fd6c1f66c1ee6c1e76c1e06c1d9,
        0x6c1d16c1ca6c1c36c1bc6c1b66c1af6c1a86c1a16c19a6c1946c18d6c1876c18,
        0x06c17a6c1736c16d6c1676c1616c15a6c1546c14e6c1486c1426c13c6c1366c1,
        0x316c12b6c1256c1206c11a6c1146c10f6c1096c1046c0ff6c0f96c0f46c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cc6c0c86c0c36c0be6c0ba6c0b56c0b16,
        0xc0ac6c0a86c0a46c09f6c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c05f6c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfd78bef78bd478bac78b7778b3578ae778a8d78a28789b77893b788b57882,
        0x67878d786ec7864378592784db7841d7835978290781c2780f07801a77f4077e,
        0x6377d8477ca277bbe77ad8779f17790977820777367764c77562774777738d77,
        0x2a4771ba770d176fe976f0276e1c76d3676c5276b6f76a8d769ac768cd767ef7,
        0x6712766377655e76485763af762d976206761347606375f9575ec775dfb75d31,
        0x75c6975ba275adc75a187595675895757d6757187565c755a1754e8754307537,
        0xa752c57521275160750af7500074f5374ea674dfb74d5274ca974c0274b5d74a,
        0xb874a1574973748d27483374795746f87465c745c1745287448f743f87436274,
        0x2cd74239741a6741147408473ff473f6573ed873e4b73dbf73d3573cab73c227,
        0x3b9b73b1473a8e73a0973985739017387f737fd7377d736fd7367e7360073582,
        0x735067348a7340f733957331c732a37322b731b47313e730c87305472fdf72f6,
        0xc72ef972e8772e1672da572d3572cc672c5772be972b7c72b0f72aa372a37729,
        0xcc72962728f87288f72827727bf72757726f17268a72625725c07255b724f772,
        0x49472431723ce7236d7230b722aa7224a721ea7218b7212c720ce72070720137,
        0x1fb671f5971efe71ea271e4771ded71d9271d3971ce071c8771c2e71bd771b7f,
        0x71b2871ad171a7b71a25719d07197b71927718d27187f7182b717d8717867173,
        0x3716e2716907163f715ee7159e7154e714fe714af7146071412713c371376713,
        0x28712db7128e71242711f5711aa7115e71113710c87107d7103370fe970fa070,
        0xf5770f0e70ec570e7d70e3570ded70da570d5e70d1770cd170c8a70c4470bff7,
        0x0bb970b7470b2f70aeb70aa670a6270a1f709db709987095570912708d07088e,
        0x7084c7080a707c9707887074770706706c6706867064670606705c7705877054,
        0x97050a704cb7048d7044f70411703d4703977035a7031d702e0702a470267702,
        0x2c701f0701b4701797013e70103700c87008e700547001a6ffe06ffa66ff6d6f,
        0xf346fefb6fec26fe896fe516fe186fde06fda96fd716fd3a6fd026fccb6fc946,
        0xfc5e6fc276fbf16fbbb6fb856fb4f6fb1a6fae46faaf6fa7a6fa456fa116f9dc,
        0x6f9a86f9746f9406f90c6f8d86f8a56f8726f83f6f80c6f7d96f7a66f7746f74,
        0x26f70f6f6de6f6ac6f67a6f6496f6176f5e66f5b56f5846f5546f5236f4f36f4,
        0xc36f4936f4636f4336f4046f3d46f3a56f3766f3476f3186f2e96f2bb6f28c6f,
        0x25e6f2306f2026f1d46f1a66f1796f14b6f11e6f0f16f0c46f0976f06b6f03e6,
        0xf0126efe56efb96ef8d6ef616ef356ef0a6eede6eeb36ee886ee5d6ee326ee07,
        0x6eddc6edb26ed876ed5d6ed336ed096ecdf6ecb56ec8b6ec626ec386ec0f6ebe,
        0x66ebbc6eb946eb6b6eb426eb196eaf16eac96eaa06ea786ea506ea286ea006e9,
        0xd96e9b16e98a6e9636e93b6e9146e8ed6e8c66e8a06e8796e8536e82c6e8066e,
        0x7e06e7ba6e7946e76e6e7486e7226e6fd6e6d76e6b26e68d6e6686e6436e61e6,
        0xe5f96e5d46e5b06e58b6e5676e5436e51e6e4fa6e4d66e4b36e48f6e46b6e448,
        0x6e4246e4016e3dd6e3ba6e3976e3746e3516e32f6e30c6e2e96e2c76e2a46e28,
        0x26e2606e23e6e21c6e1fa6e1d86e1b66e1956e1736e1526e1306e10f6e0ee6e0,
        0xcd6e0ac6e08b6e06a6e04a6e0296e0086dfe86dfc86dfa76df876df676df476d,
        0xf276df076dee86dec86dea96de896de6a6de4a6de2b6de0c6dded6ddce6ddaf6,
        0xdd906dd726dd536dd356dd166dcf86dcd96dcbb6dc9d6dc7f6dc616dc436dc26,
        0x6dc086dbea6dbcd6dbaf6db926db756db576db3a6db1d6db006dae36dac66daa,
        0xa6da8d6da706da546da376da1b6d9ff6d9e36d9c66d9aa6d98e6d9736d9576d9,
        0x3b6d91f6d9046d8e86d8cd6d8b16d8966d87b6d8606d8456d82a6d80f6d7f46d,
        0x7d96d7be6d7a46d7896d76f6d7546d73a6d7206d7066d6ec6d6d16d6b86d69e6,
        0xd6846d66a6d6506d6376d61d6d6046d5ea6d5d16d5b86d59e6d5856d56c6d553,
        0x6d53a6d5226d5096d4f06d4d76d4bf6d4a66d48e6d4756d45d6d4456d42d6d41,
        0x56d3fd6d3e56d3cd6d3b56d39d6d3856d36e6d3566d33f6d3276d3106d2f96d2,
        0xe16d2ca6d2b36d29c6d2856d26e6d2576d2406d22a6d2136d1fc6d1e66d1cf6d,
        0x1b96d1a36d18c6d1766d1606d14a6d1346d11e6d1086d0f26d0dc6d0c76d0b16,
        0xd09b6d0866d0706d05b6d0466d0306d01b6d0066cff16cfdc6cfc76cfb26cf9d,
        0x6cf886cf746cf5f6cf4a6cf366cf216cf0d6cef96cee46ced06cebc6cea86ce9,
        0x46ce806ce6c6ce586ce446ce306ce1c6ce096cdf56cde26cdce6cdbb6cda76cd,
        0x946cd816cd6e6cd5b6cd476cd346cd216cd0f6ccfc6cce96ccd66ccc46ccb16c,
        0xc9e6cc8c6cc796cc676cc556cc426cc306cc1e6cc0c6cbfa6cbe86cbd66cbc46,
        0xcbb26cba16cb8f6cb7d6cb6c6cb5a6cb496cb376cb266cb146cb036caf26cae1,
        0x6cad06cabf6caae6ca9d6ca8c6ca7b6ca6a6ca5a6ca496ca386ca286ca176ca0,
        0x76c9f76c9e66c9d66c9c66c9b66c9a56c9956c9856c9756c9666c9566c9466c9,
        0x366c9276c9176c9076c8f86c8e86c8d96c8ca6c8ba6c8ab6c89c6c88d6c87e6c,
        0x86f6c8606c8516c8426c8336c8246c8166c8076c7f86c7ea6c7db6c7cd6c7be6,
        0xc7b06c7a26c7936c7856c7776c7696c75b6c74d6c73f6c7316c7236c7166c708,
        0x6c6fa6c6ed6c6df6c6d26c6c46c6b76c6a96c69c6c68f6c6826c6756c6676c65,
        0xa6c64d6c6406c6346c6276c61a6c60d6c6016c5f46c5e76c5db6c5ce6c5c26c5,
        0xb66c5a96c59d6c5916c5856c5786c56c6c5606c5546c5496c53d6c5316c5256c,
        0x5196c50e6c5026c4f76c4eb6c4e06c4d46c4c96c4be6c4b26c4a76c49c6c4916,
        0xc4866c47b6c4706c4656c45a6c4506c4456c43a6c4306c4256c41a6c4106c406,
        0x6c3fb6c3f16c3e76c3dc6c3d26c3c86c3be6c3b46c3aa6c3a06c3966c38d6c38,
        0x36c3796c36f6c3666c35c6c3536c3496c3406c3376c32d6c3246c31b6c3126c3,
        0x096c3006c2f76c2ee6c2e56c2dc6c2d36c2ca6c2c26c2b96c2b06c2a86c29f6c,
        0x2976c28f6c2866c27e6c2766c26e6c2666c25d6c2556c24d6c2466c23e6c2366,
        0xc22e6c2266c21f6c2176c2106c2086c2016c1f96c1f26c1eb6c1e36c1dc6c1d5,
        0x6c1ce6c1c76c1c06c1b96c1b26c1ab6c1a56c19e6c1976c1916c18a6c1836c17,
        0xd6c1776c1706c16a6c1646c15d6c1576c1516c14b6c1456c13f6c1396c1346c1,
        0x2e6c1286c1226c11d6c1176c1126c10c6c1076c1016c0fc6c0f76c0f26c0ed6c,
        0x0e76c0e26c0dd6c0d86c0d46c0cf6c0ca6c0c56c0c16c0bc6c0b76c0b36c0af6,
        0xc0aa6c0a66c0a26c09d6c0996c0956c0916c08d6c0896c0856c0816c07d6c07a,
        0x6c0766c0726c06f6c06b6c0686c0646c0616c05e6c05b6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03b6c0386c0356c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 195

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
        checkHeight grid (reachTick 144 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 195 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 195 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 195 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 195 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 195 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 195 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P195
