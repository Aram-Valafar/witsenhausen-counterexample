import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffd76ff476fe676fd276fb876f9976f7376f4976f1976ee476eaa76e6,
        0xb76e2776dde76d9076d3e76ce776c8d76c2e76bcb76b6476afb76a8d76a1c769,
        0xa876931768b77683a767bb76739766b57662f765a77651d76491764037637576,
        0x2e476253761c07612c760977600175f6a75ed375e3b75da275d0975c7075bd67,
        0x5b3c75aa275a077596d758d2758387579d7570375668755ce755347549b75401,
        0x75368752d075237751a0751087507174fdb74f4574eaf74e1a74d8674cf274c5,
        0xe74bcc74b3974aa874a1774987748f774868747da7474c746bf74632745a7745,
        0x1c74491744077437e742f67426e741e774161740db7405673fd273f4e73ecb73,
        0xe4973dc773d4773cc673c4773bc873b4a73acc73a4f739d373957738dc738627,
        0x37e87376f736f77367f73608735927351c734a773432733be7334b732d873266,
        0x731f47318373113730a37303472fc572f5772ee972e7c72e1072da472d3972cc,
        0xe72c6472bfa72b9172b2872ac072a59729f27298b72925728c07285b727f6727,
        0x927272f726cc7266972607725a672545724e47248472424723c5723667230872,
        0x2aa7224d721f07219372137720dc720817202671fcb71f7171f1871ebf71e667,
        0x1e0e71db671d5f71d0771cb171c5a71c0571baf71b5a71b0571ab171a5d71a09,
        0x719b67196371911718be7186d7181b717ca7177a71729716d9716897163a715e,
        0xb7159c7154e71500714b27146571418713cb7137f71333712e77129c71251712,
        0x06711bb7117171127710de710957104c7100370fbb70f7270f2b70ee370e9c70,
        0xe5570e0e70dc870d8270d3c70cf670cb170c6c70c2770be370b9f70b5b70b177,
        0x0ad470a9070a4e70a0b709c8709867094470903708c1708807083f707ff707be,
        0x7077e7073e706fe706bf706807064170602705c3705857054770509704cb7048,
        0xe7045170414703d77039b7035e70322702e6702ab7026f70234701f9701be701,
        0x83701497010f700d57009b70061700286ffef6ffb66ff7d6ff446ff0c6fed46f,
        0xe9c6fe646fe2c6fdf56fdbd6fd866fd4f6fd196fce26fcac6fc766fc406fc0a6,
        0xfbd46fb9f6fb696fb346faff6facb6fa966fa626fa2d6f9f96f9c56f9926f95e,
        0x6f92b6f8f86f8c56f8926f85f6f82c6f7fa6f7c86f7966f7646f7326f7006f6c,
        0xf6f69e6f66d6f63c6f60b6f5da6f5aa6f5796f5496f5196f4e96f4b96f48a6f4,
        0x5a6f42b6f3fc6f3cd6f39e6f36f6f3416f3126f2e46f2b66f2886f25a6f22c6f,
        0x1ff6f1d16f1a46f1776f14a6f11d6f0f06f0c36f0976f06b6f03e6f0126efe66,
        0xefba6ef8f6ef636ef386ef0d6eee16eeb66ee8b6ee616ee366ee0b6ede16edb7,
        0x6ed8d6ed636ed396ed0f6ece56ecbc6ec926ec696ec406ec176ebee6ebc56eb9,
        0xc6eb746eb4b6eb236eafb6ead26eaaa6ea836ea5b6ea336ea0c6e9e46e9bd6e9,
        0x966e96f6e9486e9216e8fa6e8d36e8ad6e8866e8606e83a6e8146e7ee6e7c86e,
        0x7a26e77c6e7576e7316e70c6e6e76e6c26e69d6e6786e6536e62e6e60a6e5e56,
        0xe5c16e59c6e5786e5546e5306e50c6e4e86e4c56e4a16e47d6e45a6e4376e414,
        0x6e3f06e3cd6e3aa6e3886e3656e3426e3206e2fd6e2db6e2b96e2976e2746e25,
        0x36e2316e20f6e1ed6e1cc6e1aa6e1896e1676e1466e1256e1046e0e36e0c26e0,
        0xa16e0816e0606e0406e01f6dfff6dfdf6dfbe6df9e6df7e6df5e6df3f6df1f6d,
        0xeff6dee06dec06dea16de826de626de436de246de056dde66ddc86dda96dd8a6,
        0xdd6c6dd4d6dd2f6dd116dcf36dcd46dcb66dc986dc7b6dc5d6dc3f6dc216dc04,
        0x6dbe66dbc96dbac6db8e6db716db546db376db1a6dafd6dae16dac46daa76da8,
        0xb6da6e6da526da366da1a6d9fd6d9e16d9c56d9a96d98e6d9726d9566d93b6d9,
        0x1f6d9046d8e86d8cd6d8b26d8966d87b6d8606d8456d82a6d8106d7f56d7da6d,
        0x7c06d7a56d78b6d7706d7566d73c6d7226d7086d6ee6d6d46d6ba6d6a06d6866,
        0xd66d6d6536d6396d6206d6076d5ed6d5d46d5bb6d5a26d5896d5706d5576d53e,
        0x6d5256d50d6d4f46d4db6d4c36d4ab6d4926d47a6d4626d4496d4316d4196d40,
        0x16d3ea6d3d26d3ba6d3a26d38b6d3736d35c6d3446d32d6d3156d2fe6d2e76d2,
        0xd06d2b96d2a26d28b6d2746d25d6d2476d2306d2196d2036d1ec6d1d66d1c06d,
        0x1a96d1936d17d6d1676d1516d13b6d1256d10f6d0f96d0e46d0ce6d0b96d0a36,
        0xd08e6d0786d0636d04d6d0386d0236d00e6cff96cfe46cfcf6cfba6cfa56cf91,
        0x6cf7c6cf676cf536cf3e6cf2a6cf156cf016ceed6ced96cec56ceb06ce9c6ce8,
        0x86ce756ce616ce4d6ce396ce266ce126cdfe6cdeb6cdd76cdc46cdb16cd9d6cd,
        0x8a6cd776cd646cd516cd3e6cd2b6cd186cd056ccf36cce06cccd6ccbb6cca86c,
        0xc966cc836cc716cc5f6cc4c6cc3a6cc286cc166cc046cbf26cbe06cbce6cbbd6,
        0xcbab6cb996cb886cb766cb646cb536cb426cb306cb1f6cb0e6cafd6caeb6cada,
        0x6cac96cab86caa76ca976ca866ca756ca646ca546ca436ca336ca226ca126ca0,
        0x16c9f16c9e16c9d16c9c06c9b06c9a06c9906c9806c9716c9616c9516c9416c9,
        0x326c9226c9126c9036c8f36c8e46c8d56c8c56c8b66c8a76c8986c8896c87a6c,
        0x86b6c85c6c84d6c83e6c82f6c8216c8126c8036c7f56c7e66c7d86c7ca6c7bb6,
        0xc7ad6c79f6c7906c7826c7746c7666c7586c74a6c73c6c72f6c7216c7136c705,
        0x6c6f86c6ea6c6dd6c6cf6c6c26c6b56c6a76c69a6c68d6c6806c6736c6666c65,
        0x96c64c6c63f6c6326c6256c6186c60c6c5ff6c5f26c5e66c5d96c5cd6c5c16c5,
        0xb46c5a86c59c6c5906c5836c5776c56b6c55f6c5536c5486c53c6c5306c5246c,
        0x5196c50d6c5016c4f66c4eb6c4df6c4d46c4c86c4bd6c4b26c4a76c49c6c4916,
        0xc4866c47b6c4706c4656c45a6c44f6c4456c43a6c42f6c4256c41a6c4106c406,
        0x6c3fb6c3f16c3e76c3dd6c3d26c3c86c3be6c3b46c3aa6c3a06c3976c38d6c38,
        0x36c3796c3706c3666c35d6c3536c34a6c3406c3376c32e6c3256c31b6c3126c3,
        0x096c3006c2f76c2ee6c2e56c2dd6c2d46c2cb6c2c26c2ba6c2b16c2a96c2a06c,
        0x2986c2906c2876c27f6c2776c26f6c2676c25e6c2566c24f6c2476c23f6c2376,
        0xc22f6c2286c2206c2186c2116c2096c2026c1fa6c1f36c1ec6c1e56c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ad6c1a66c19f6c1986c1926c18b6c1856c17,
        0xe6c1786c1726c16b6c1656c15f6c1596c1536c14d6c1476c1416c13b6c1356c1,
        0x2f6c1296c1246c11e6c1196c1136c10e6c1086c1036c0fe6c0f86c0f36c0ee6c,
        0x0e96c0e46c0df6c0da6c0d56c0d06c0cb6c0c76c0c26c0bd6c0b96c0b46c0b06,
        0xc0ab6c0a76c0a36c09f6c09a6c0966c0926c08e6c08a6c0866c0826c07f6c07b,
        0x6c0776c0746c0706c06d6c0696c0666c0626c05f6c05c6c0586c0556c0526c04,
        0xf6c04c6c0496c0466c0446c0416c03e6c03c6c0396c0366c0346c0326c02f6c0,
        0x2d6c02b6c0286c0266c0246c0226c0206c01e6c01c6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76fff76ff976fed76fdc76fc576fa876f8676f5e76f3176eff76ec776e8a76e4,
        0x976e0276db776d6776d1276cba76c5d76bfc76b9876b2f76ac476a54769e2769,
        0x6c768f476878767fa76779766f776672765ea76561764d77644a763bc7632c76,
        0x29b7620976175760e17604b75fb575f1e75e8675dee75d5575cbc75c2375b897,
        0x5aee75a54759ba7591f75885757ea7574f756b57561b75581754e77544e753b5,
        0x7531c75283751eb75154750bc7502674f8f74ef974e6474dd074d3b74ca874c1,
        0x574b8274af074a5f749cf7493f748af74820747927470574678745ec74561744,
        0xd67444c743c37433a742b27422a741a47411e740987401473f9073f0d73e8a73,
        0xe0873d8773d0673c8673c0773b8973b0b73a8d73a11739957391a7389f738257,
        0x37ac73733736bb73644735cd73557734e17346c733f873384733117329f7322d,
        0x731bb7314b730db7306b72ffc72f8e72f2072eb372e4672dda72d6e72d0372c9,
        0x972c2f72bc572b5d72af472a8c72a25729be72958728f27288d72828727c4727,
        0x60726fd7269a72638725d67257572514724b472454723f57239672337722d972,
        0x27b7221e721c27216572109720ae7205371ff871f9e71f4571eeb71e9271e3a7,
        0x1de271d8a71d3371cdc71c8671c2f71bda71b8471b2f71adb71a8771a33719e0,
        0x7198c7193a718e77189571844717f3717a27175171701716b17166271612715c,
        0x47157571527714d97148c7143f713f2713a5713597130d712c2712767122b711,
        0xe1711967114c71103710b9710707102770fdf70f9670f4e70f0770ebf70e7870,
        0xe3270deb70da570d5f70d1970cd470c8f70c4a70c0570bc170b7d70b3970af57,
        0x0ab270a6f70a2c709ea709a77096570924708e2708a1708607081f707de7079e,
        0x7075e7071e706df7069f7066070621705e3705a47056670528704ea704ad7046,
        0xf70432703f5703b97037c7034070304702c87028d7025270216701db701a1701,
        0x667012c700f2700b87007e700457000b6ffd26ff996ff616ff286fef06feb86f,
        0xe806fe486fe106fdd96fda26fd6b6fd346fcfd6fcc76fc916fc5b6fc256fbef6,
        0xfbb96fb846fb4f6fb1a6fae56fab06fa7c6fa476fa136f9df6f9ac6f9786f944,
        0x6f9116f8de6f8ab6f8786f8466f8136f7e16f7af6f77d6f74b6f7196f6e86f6b,
        0x66f6856f6546f6236f5f26f5c26f5916f5616f5316f5016f4d16f4a26f4726f4,
        0x436f4136f3e46f3b56f3876f3586f3296f2fb6f2cd6f29f6f2716f2436f2156f,
        0x1e86f1bb6f18d6f1606f1336f1066f0da6f0ad6f0816f0546f0286effc6efd06,
        0xefa56ef796ef4d6ef226eef76eecc6eea16ee766ee4b6ee216edf66edcc6eda2,
        0x6ed776ed4e6ed246ecfa6ecd06eca76ec7d6ec546ec2b6ec026ebd96ebb06eb8,
        0x86eb5f6eb376eb0f6eae66eabe6ea966ea6f6ea476ea1f6e9f86e9d06e9a96e9,
        0x826e95b6e9346e90d6e8e76e8c06e89a6e8736e84d6e8276e8016e7db6e7b56e,
        0x78f6e76a6e7446e71f6e6f96e6d46e6af6e68a6e6656e6416e61c6e5f76e5d36,
        0xe5ae6e58a6e5666e5426e51e6e4fa6e4d66e4b36e48f6e46c6e4486e4256e402,
        0x6e3df6e3bc6e3996e3766e3546e3316e30e6e2ec6e2ca6e2a86e2856e2636e24,
        0x26e2206e1fe6e1dc6e1bb6e1996e1786e1576e1366e1146e0f36e0d36e0b26e0,
        0x916e0706e0506e02f6e00f6dfef6dfce6dfae6df8e6df6e6df4f6df2f6df0f6d,
        0xef06ded06deb16de916de726de536de346de156ddf66ddd76ddb86dd9a6dd7b6,
        0xdd5d6dd3e6dd206dd026dce36dcc56dca76dc896dc6c6dc4e6dc306dc136dbf5,
        0x6dbd86dbba6db9d6db806db636db466db296db0c6daef6dad26dab66da996da7,
        0xd6da606da446da286da0b6d9ef6d9d36d9b76d99b6d9806d9646d9486d92d6d9,
        0x116d8f66d8da6d8bf6d8a46d8896d86e6d8536d8386d81d6d8026d7e86d7cd6d,
        0x7b26d7986d77e6d7636d7496d72f6d7156d6fb6d6e16d6c76d6ad6d6936d6796,
        0xd6606d6466d62d6d6136d5fa6d5e16d5c76d5ae6d5956d57c6d5636d54a6d532,
        0x6d5196d5006d4e86d4cf6d4b76d49e6d4866d46e6d4566d43d6d4256d40d6d3f,
        0x56d3de6d3c66d3ae6d3966d37f6d3676d3506d3386d3216d30a6d2f36d2dc6d2,
        0xc46d2ad6d2976d2806d2696d2526d23b6d2256d20e6d1f86d1e16d1cb6d1b56d,
        0x19e6d1886d1726d15c6d1466d1306d11a6d1046d0ef6d0d96d0c36d0ae6d0986,
        0xd0836d06d6d0586d0436d02e6d0196d0036cfee6cfd96cfc56cfb06cf9b6cf86,
        0x6cf726cf5d6cf496cf346cf206cf0b6cef76cee36cecf6ceba6cea66ce926ce7,
        0xf6ce6b6ce576ce436ce2f6ce1c6ce086cdf56cde16cdce6cdba6cda76cd946cd,
        0x816cd6e6cd5a6cd476cd356cd226cd0f6ccfc6cce96ccd76ccc46ccb16cc9f6c,
        0xc8d6cc7a6cc686cc566cc436cc316cc1f6cc0d6cbfb6cbe96cbd76cbc56cbb46,
        0xcba26cb906cb7f6cb6d6cb5c6cb4a6cb396cb286cb166cb056caf46cae36cad2,
        0x6cac16cab06ca9f6ca8e6ca7d6ca6d6ca5c6ca4b6ca3b6ca2a6ca1a6ca0a6c9f,
        0x96c9e96c9d96c9c96c9b86c9a86c9986c9886c9786c9696c9596c9496c9396c9,
        0x2a6c91a6c90b6c8fb6c8ec6c8dc6c8cd6c8be6c8af6c89f6c8906c8816c8726c,
        0x8636c8546c8466c8376c8286c8196c80b6c7fc6c7ee6c7df6c7d16c7c26c7b46,
        0xc7a66c7986c7896c77b6c76d6c75f6c7516c7436c7366c7286c71a6c70c6c6ff,
        0x6c6f16c6e46c6d66c6c96c6bb6c6ae6c6a16c6936c6866c6796c66c6c65f6c65,
        0x26c6456c6386c62b6c61f6c6126c6056c5f96c5ec6c5e06c5d36c5c76c5ba6c5,
        0xae6c5a26c5966c58a6c57d6c5716c5656c5596c54e6c5426c5366c52a6c51e6c,
        0x5136c5076c4fc6c4f06c4e56c4d96c4ce6c4c36c4b86c4ac6c4a16c4966c48b6,
        0xc4806c4756c46a6c4606c4556c44a6c43f6c4356c42a6c4206c4156c40b6c400,
        0x6c3f66c3ec6c3e26c3d76c3cd6c3c36c3b96c3af6c3a56c39c6c3926c3886c37,
        0xe6c3756c36b6c3616c3586c34f6c3456c33c6c3326c3296c3206c3176c30e6c3,
        0x056c2fc6c2f36c2ea6c2e16c2d86c2d06c2c76c2be6c2b66c2ad6c2a56c29c6c,
        0x2946c28b6c2836c27b6c2736c26b6c2636c25a6c2526c24b6c2436c23b6c2336,
        0xc22b6c2246c21c6c2156c20d6c2066c1fe6c1f76c1ef6c1e86c1e16c1da6c1d3,
        0x6c1cc6c1c56c1be6c1b76c1b06c1a96c1a26c19c6c1956c18f6c1886c1826c17,
        0xb6c1756c16e6c1686c1626c15c6c1566c1506c14a6c1446c13e6c1386c1326c1,
        0x2c6c1276c1216c11b6c1166c1106c10b6c1056c1006c0fb6c0f66c0f06c0eb6c,
        0x0e66c0e16c0dc6c0d76c0d36c0ce6c0c96c0c46c0c06c0bb6c0b76c0b26c0ae6,
        0xc0a96c0a56c0a16c09d6c0986c0946c0906c08c6c0886c0846c0816c07d6c079,
        0x6c0756c0726c06e6c06b6c0676c0646c0616c05d6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c0406c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c02a6c0276c0256c0236c0216c01f6c01d6c01c6c01a6c0186c0166c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 188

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
        checkHeight grid (reachTick 144 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 188 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 188 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 188 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 188 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 188 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 188 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P188
