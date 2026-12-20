import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7f17b7c57b77b7b7157b6947b5fb7b5487b4807b3a37b2b27b1b17b0a,
        0x27af857ae5b7ad287abed7aaaa7a9627a8167a6c57a5727a41f7a2ca7a1747a0,
        0x1f79ecb79d7879c2779ad77998a79840796f9795b47947479335791fa790c378,
        0xf8f78e5f78d3178c0878ae2789bf788a0787857866c7855878446783387822d7,
        0x81267802177f2077e2277d2777c2e77b3977a47779577786b777817769a775b5,
        0x774d3773f4773177723c771647708f76fbb76eea76e1b76d4f76c8476bbc76af,
        0x676a3276970768af767f1767357667a765c27650b76455763a2762f076241761,
        0x92760e67603b75f9175ee975e4275d9e75cfa75c5875bb775b1875a7a759de75,
        0x943758a97581075779756e37564e755ba75528754977540675378752ea7525d7,
        0x51d175147750bd7503574fad74f2774ea274e1d74d9a74d1774c9674c1574b95,
        0x74b1674a9974a1c7499f74924748aa74830747b77473f746c874652745dc7456,
        0x8744f4744807440e7439c7432b742bb7424b741dc7416e74100740947402773f,
        0xbc73f5173ee773e7d73e1473dac73d4473cdd73c7773c1173bac73b4773ae373,
        0xa7f73a1c739ba73958738f77389673836737d67377773718736ba7365d736007,
        0x35a373547734eb7349073436733db7338273328732d07327773220731c873171,
        0x7311b730c57306f7301a72fc572f7172f1d72ec972e7672e2372dd172d7f72d2,
        0xe72cdc72c8c72c3b72beb72b9c72b4d72afe72aaf72a6172a13729c672979729,
        0x2c728e07289472848727fd727b2727677271d726d37268a72640725f7725af72,
        0x5667251e724d77248f7244872401723bb723757232f722e9722a47225f7221a7,
        0x21d6721927214e7210a720c7720847204171fff71fbc71f7b71f3971ef771eb6,
        0x71e7571e3571df571db471d7571d3571cf671cb771c7871c3971bfb71bbd71b7,
        0xf71b4171b0471ac771a8a71a4d71a11719d5719997195d71921718e6718ab718,
        0x7071835717fb717c1717877174d71713716da716a1716687162f715f7715be71,
        0x5867154e71517714df714a8714717143a71403713cd71396713607132a712f47,
        0x12bf71289712547121f711ea711b6711817114d71119710e5710b17107e7104a,
        0x7101770fe470fb170f7f70f4c70f1a70ee870eb670e8470e5270e2170def70db,
        0xe70d8d70d5c70d2c70cfb70ccb70c9a70c6a70c3b70c0b70bdb70bac70b7d70b,
        0x4d70b1e70af070ac170a9270a6470a3670a08709da709ac7097f709517092470,
        0x8f7708ca7089d708707084370817707ea707be70792707667073a7070f706e37,
        0x06b87068d70662706377060c705e1705b67058c70562705387050d704e4704ba,
        0x70490704677043d70414703eb703c27039970370703477031f702f6702ce702a,
        0x67027e702567022e70206701df701b77019070169701417011a700f4700cd700,
        0xa67008070059700337000d6ffe76ffc16ff9b6ff756ff4f6ff2a6ff046fedf6f,
        0xeba6fe956fe706fe4b6fe266fe016fddd6fdb86fd946fd706fd4c6fd286fd046,
        0xfce06fcbc6fc986fc756fc516fc2e6fc0b6fbe86fbc56fba26fb7f6fb5c6fb3a,
        0x6fb176faf56fad26fab06fa8e6fa6c6fa4a6fa286fa066f9e56f9c36f9a26f98,
        0x06f95f6f93e6f91d6f8fc6f8db6f8ba6f8996f8796f8586f8386f8176f7f76f7,
        0xd76f7b76f7976f7776f7576f7376f7186f6f86f6d96f6b96f69a6f67b6f65c6f,
        0x63d6f61e6f5ff6f5e06f5c16f5a36f5846f5666f5486f5296f50b6f4ed6f4cf6,
        0xf4b16f4936f4756f4586f43a6f41d6f3ff6f3e26f3c56f3a76f38a6f36d6f350,
        0x6f3336f3176f2fa6f2dd6f2c16f2a46f2886f26b6f24f6f2336f2176f1fb6f1d,
        0xf6f1c36f1a76f18c6f1706f1546f1396f11e6f1026f0e76f0cc6f0b16f0966f0,
        0x7b6f0606f0456f02a6f0106eff56efdb6efc06efa66ef8c6ef716ef576ef3d6e,
        0xf236ef096eeef6eed56eebc6eea26ee896ee6f6ee566ee3c6ee236ee0a6edf16,
        0xedd76edbe6eda66ed8d6ed746ed5b6ed426ed2a6ed116ecf96ece06ecc86ecb0,
        0x6ec986ec806ec676ec4f6ec386ec206ec086ebf06ebd86ebc16eba96eb926eb7,
        0xb6eb636eb4c6eb356eb1e6eb066eaef6ead96eac26eaab6ea946ea7d6ea676ea,
        0x506ea3a6ea236ea0d6e9f76e9e06e9ca6e9b46e99e6e9886e9726e95c6e9466e,
        0x9316e91b6e9056e8f06e8da6e8c56e8b06e89a6e8856e8706e85b6e8466e8316,
        0xe81c6e8076e7f26e7dd6e7c86e7b46e79f6e78b6e7766e7626e74e6e7396e725,
        0x6e7116e6fd6e6e96e6d56e6c16e6ad6e6996e6856e6726e65e6e64a6e6376e62,
        0x36e6106e5fd6e5e96e5d66e5c36e5b06e59d6e58a6e5776e5646e5516e53e6e5,
        0x2c6e5196e5066e4f46e4e16e4cf6e4bc6e4aa6e4986e4866e4736e4616e44f6e,
        0x43d6e42b6e41a6e4086e3f66e3e46e3d36e3c16e3af6e39e6e38c6e37b6e36a6,
        0xe3586e3476e3366e3256e3146e3036e2f26e2e16e2d06e2bf6e2af6e29e6e28d,
        0x6e27d6e26c6e25c6e24b6e23b6e22b6e21b6e20a6e1fa6e1ea6e1da6e1ca6e1b,
        0xa6e1aa6e19a6e18b6e17b6e16b6e15c6e14c6e13d6e12d6e11e6e10e6e0ff6e0,
        0xf06e0e16e0d26e0c26e0b36e0a46e0956e0876e0786e0696e05a6e04c6e03d6e,
        0x02e6e0206e0116e0036dff56dfe66dfd86dfca6dfbc6dfae6dfa06df926df846,
        0xdf766df686df5a6df4c6df3f6df316df236df166df086defb6deed6dee06ded3,
        0x6dec66deb86deab6de9e6de916de846de776de6a6de5d6de516de446de376de2,
        0xb6de1e6de116de056ddf96ddec6dde06ddd36ddc76ddbb6ddaf6dda36dd976dd,
        0x8b6dd7f6dd736dd676dd5b6dd506dd446dd386dd2d6dd216dd166dd0a6dcff6d,
        0xcf46dce86dcdd6dcd26dcc76dcbc6dcb16dca66dc9b6dc906dc856dc7a6dc6f6,
        0xdc656dc5a6dc4f6dc456dc3a6dc306dc266dc1b6dc116dc076dbfc6dbf26dbe8,
        0x6dbde6dbd46dbca6dbc06dbb66dbad6dba36db996db8f6db866db7c6db736db6,
        0x96db606db576db4d6db446db3b6db326db296db1f6db166db0e6db056dafc6da,
        0xf36daea6dae16dad96dad06dac86dabf6dab76daae6daa66da9d6da956da8d6d,
        0xa856da7d6da756da6d6da656da5d6da556da4d6da456da3e6da366da2e6da276,
        0xda1f6da186da106da096da026d9fa6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b46d9ae6d9a76d9a06d99a6d9936d98d6d9866d9806d97a6d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9376d9326d92c6d9,
        0x266d9216d91b6d9166d9106d90b6d9066d9016d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f97b7db7b7a07b7487b6d47b6477b5a17b4e37b4117b32a7b2317b1287b01,
        0x27aeef7adc07ac887ab4a7aa047a8ba7a76c7a61a7a4c77a3737a21d7a0c779f,
        0x7379e1f79ccd79b7d79a2f798e37979b7965579512793d3792967915d7902778,
        0xef578dc778c9b78b7378a4f7892f78811786f7785e1784ce783be782b2781a87,
        0x80a277fa077ea077da377caa77bb377abf779ce778e0777f57770d7762777543,
        0x7746377385772a9771d0770f97702476f5276e8276db576ce976c2076b5876a9,
        0x3769d07690f7685076792766d77661d76566764b0763fb7634976298761e9761,
        0x3c7609075fe575f3d75e9575df075d4b75ca975c0775b6775ac975a2c7599075,
        0x8f57585c757c47572d756987560475571754df7544e753bf75330752a3752177,
        0x518c751027507974ff174f6a74ee474e5f74ddb74d5874cd674c5574bd574b56,
        0x74ad774a5a749dd74962748e77486d747f47477b747047468d74617745a27452,
        0xd744ba74447743d574363742f37428374213741a574137740ca7405d73ff273f,
        0x8673f1c73eb273e4973de073d7873d1173caa73c4473bde73b7973b1573ab173,
        0xa4e739eb7398973927738c67386673806737a773748736e97368b7362e735d17,
        0x357573519734be7346373408733ae73355732fc732a47324b731f47319d73146,
        0x730f07309a7304472fef72f9b72f4772ef372ea072e4d72dfa72da872d5672d0,
        0x572cb472c6372c1372bc372b7472b2572ad672a8872a3a729ed7299f72953729,
        0x06728ba7286e72823727d77278d72742726f8726ae726657261c725d37258a72,
        0x542724fa724b37246c72425723de72398723527230c722c6722817223c721f87,
        0x21b4721707212c720e8720a5720627202071fdd71f9b71f5a71f1871ed771e96,
        0x71e5571e1571dd471d9471d5571d1571cd671c9771c5871c1a71bdc71b9e71b6,
        0x071b2371ae571aa871a6b71a2f719f3719b67197b7193f71904718c87188d718,
        0x5371818717de717a47176a71730716f7716bd716847164c71613715da715a271,
        0x56a71532714fb714c37148c714557141e713e8713b17137b713457130f712da7,
        0x12a47126f7123a71205711d07119c7116771133710ff710cb710987106471031,
        0x70ffe70fcb70f9870f6570f3370f0170ecf70e9d70e6b70e3970e0870dd770da,
        0x670d7570d4470d1370ce370cb370c8270c5270c2370bf370bc370b9470b6570b,
        0x3670b0770ad870aaa70a7b70a4d70a1f709f1709c370995709687093a7090d70,
        0x8e0708b3708867085a7082d70801707d4707a87077c7075070725706f9706ce7,
        0x06a2706777064c70621705f6705cc705a1705777054d70522704f8704cf704a5,
        0x7047b7045270428703ff703d6703ad703847035c703337030a702e2702ba7029,
        0x27026a702427021a701f2701cb701a37017c701557012e70107700e0700b9700,
        0x937006c70046700206fffa6ffd46ffae6ff886ff626ff3d6ff176fef26fecc6f,
        0xea76fe826fe5d6fe386fe146fdef6fdcb6fda66fd826fd5e6fd3a6fd166fcf26,
        0xfcce6fcaa6fc876fc636fc406fc1c6fbf96fbd66fbb36fb906fb6e6fb4b6fb28,
        0x6fb066fae36fac16fa9f6fa7d6fa5b6fa396fa176f9f66f9d46f9b26f9916f97,
        0x06f94e6f92d6f90c6f8eb6f8ca6f8aa6f8896f8686f8486f8286f8076f7e76f7,
        0xc76f7a76f7876f7676f7476f7286f7086f6e86f6c96f6aa6f68a6f66b6f64c6f,
        0x62d6f60e6f5ef6f5d16f5b26f5946f5756f5576f5386f51a6f4fc6f4de6f4c06,
        0xf4a26f4846f4676f4496f42b6f40e6f3f06f3d36f3b66f3996f37c6f35f6f342,
        0x6f3256f3086f2ec6f2cf6f2b26f2966f27a6f25d6f2416f2256f2096f1ed6f1d,
        0x16f1b56f19a6f17e6f1626f1476f12b6f1106f0f56f0d96f0be6f0a36f0886f0,
        0x6d6f0526f0386f01d6f0026efe86efcd6efb36ef996ef7e6ef646ef4a6ef306e,
        0xf166eefc6eee26eec96eeaf6ee956ee7c6ee626ee496ee306ee166edfd6ede46,
        0xedcb6edb26ed996ed806ed676ed4f6ed366ed1e6ed056eced6ecd46ecbc6eca4,
        0x6ec8c6ec736ec5b6ec436ec2c6ec146ebfc6ebe46ebcd6ebb56eb9e6eb866eb6,
        0xf6eb586eb406eb296eb126eafb6eae46eacd6eab66ea9f6ea896ea726ea5c6ea,
        0x456ea2f6ea186ea026e9ec6e9d56e9bf6e9a96e9936e97d6e9676e9516e93c6e,
        0x9266e9106e8fb6e8e56e8d06e8ba6e8a56e8906e87a6e8656e8506e83b6e8266,
        0xe8116e7fc6e7e86e7d36e7be6e7aa6e7956e7816e76c6e7586e7436e72f6e71b,
        0x6e7076e6f36e6df6e6cb6e6b76e6a36e68f6e67b6e6686e6546e6416e62d6e61,
        0xa6e6066e5f36e5e06e5cd6e5b96e5a66e5936e5806e56d6e55a6e5486e5356e5,
        0x226e5106e4fd6e4eb6e4d86e4c66e4b36e4a16e48f6e47d6e46a6e4586e4466e,
        0x4346e4226e4116e3ff6e3ed6e3db6e3ca6e3b86e3a76e3956e3846e3726e3616,
        0xe3506e33f6e32e6e31c6e30b6e2fa6e2ea6e2d96e2c86e2b76e2a66e2966e285,
        0x6e2756e2646e2546e2436e2336e2236e2126e2026e1f26e1e26e1d26e1c26e1b,
        0x26e1a26e1936e1836e1736e1636e1546e1446e1356e1256e1166e1076e0f76e0,
        0xe86e0d96e0ca6e0bb6e0ac6e09d6e08e6e07f6e0706e0626e0536e0446e0366e,
        0x0276e0196e00a6dffc6dfed6dfdf6dfd16dfc36dfb56dfa76df996df8b6df7d6,
        0xdf6f6df616df536df456df386df2a6df1d6df0f6df026def46dee76ded96decc,
        0x6debf6deb26dea56de986de8b6de7e6de716de646de576de4a6de3e6de316de2,
        0x46de186de0b6ddff6ddf26dde66ddda6ddcd6ddc16ddb56dda96dd9d6dd916dd,
        0x856dd796dd6d6dd616dd566dd4a6dd3e6dd336dd276dd1b6dd106dd056dcf96d,
        0xcee6dce36dcd76dccc6dcc16dcb66dcab6dca06dc956dc8a6dc7f6dc756dc6a6,
        0xdc5f6dc556dc4a6dc406dc356dc2b6dc206dc166dc0c6dc026dbf76dbed6dbe3,
        0x6dbd96dbcf6dbc56dbbb6dbb26dba86db9e6db946db8b6db816db786db6e6db6,
        0x56db5b6db526db496db3f6db366db2d6db246db1b6db126db096db006daf76da,
        0xef6dae66dadd6dad46dacc6dac36dabb6dab26daaa6daa26da996da916da896d,
        0xa816da796da716da696da616da596da516da496da416da3a6da326da2a6da236,
        0xda1b6da146da0d6da056d9fe6d9f76d9ef6d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9be6d9b86d9b16d9aa6d9a46d99d6d9966d9906d9896d9836d97d6d9766d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9346d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9086d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cc6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 206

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
        checkHeight grid (reachTick 150 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 206 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 206 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 206 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 206 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P206
