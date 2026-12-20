import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863fd863f4863e6863d2863b886399863748634a8631a862e6862ac8626,
        0xe8622b861e38619786147860f28609a8603f85fdf85f7c85f1785eae85e4285d,
        0xd485d6485cf185c7b85c0485b8b85b1085a9485a168599885917858968581485,
        0x7918570d85689856048557f854f985473853ed85366852e085259851d38514c8,
        0x50c68504084fba84f3584eaf84e2b84da684d2284c9e84c1b84b9984b1684a95,
        0x84a1484993849138489484815847978471a8469d84621845a68452b844b18443,
        0x8843bf84347842d084259841e38416e840fa840868401383fa183f2f83ebe83e,
        0x4e83dde83d6f83d0183c9383c2683bba83b4f83ae483a7a83a10839a88394083,
        0x8d8838718380b837a583740836dc8367883615835b383551834f08348f8342f8,
        0x33d08337183313832b583258831fb8319f83144830e98308f8303582fdc82f83,
        0x82f2b82ed382e7c82e2582dcf82d7a82d2482cd082c7c82c2882bd582b8282b3,
        0x082ade82a8d82a3c829ec8299c8294c828fd828af8286182813827c682779827,
        0x2d826e1826958264a825ff825b58256b82521824d88248f82447823ff823b782,
        0x37082329822e28229c8225782211821cc8218782143820ff820bb82078820358,
        0x1ff281fb081f6e81f2c81eeb81eaa81e6981e2981de981da981d6a81d2a81cec,
        0x81cad81c6f81c3181bf381bb681b7981b3c81b0081ac381a8781a4c81a10819d,
        0x58199a8196081926818ec818b2818788183f81806817cd817958175d81725816,
        0xed816b68167e8164781611815da815a48156e8153881502814cd814988146381,
        0x42e813fa813c6813928135e8132a812f7812c4812918125e8122c811fa811c78,
        0x1196811648113281101810d08109f8106f8103e8100e80fde80fae80f7e80f4f,
        0x80f1f80ef080ec180e9280e6480e3580e0780dd980dab80d7e80d5080d2380cf,
        0x680cc980c9c80c6f80c4380c1680bea80bbe80b9380b6780b3b80b1080ae580a,
        0xba80a8f80a6580a3a80a10809e5809bb80992809688093e80915808ec808c280,
        0x89980871808488081f807f7807cf807a78077f807578072f80708806e0806b98,
        0x06928066b806448061d805f7805d0805aa805848055e8053880512804ec804c7,
        0x804a18047c80457804328040d803e8803c48039f8037b80357803328030e802e,
        0xa802c7802a38027f8025c8023980216801f2801cf801ad8018a8016780145801,
        0x2280100800de800bc8009a800788005680035800137fff27ffd17ffaf7ff8e7f,
        0xf6d7ff4c7ff2c7ff0b7feea7feca7feaa7fe897fe697fe497fe297fe097fdea7,
        0xfdca7fdab7fd8b7fd6c7fd4d7fd2d7fd0e7fcef7fcd17fcb27fc937fc757fc56,
        0x7fc387fc197fbfb7fbdd7fbbf7fba17fb837fb667fb487fb2a7fb0d7faf07fad,
        0x27fab57fa987fa7b7fa5e7fa417fa247fa087f9eb7f9cf7f9b27f9967f97a7f9,
        0x5e7f9417f9257f90a7f8ee7f8d27f8b67f89b7f87f7f8647f8497f82d7f8127f,
        0x7f77f7dc7f7c17f7a67f78c7f7717f7567f73c7f7217f7077f6ed7f6d27f6b87,
        0xf69e7f6847f66a7f6507f6377f61d7f6037f5ea7f5d07f5b77f59e7f5847f56b,
        0x7f5527f5397f5207f5077f4ee7f4d67f4bd7f4a47f48c7f4737f45b7f4437f42,
        0xa7f4127f3fa7f3e27f3ca7f3b27f39a7f3827f36b7f3537f33c7f3247f30d7f2,
        0xf57f2de7f2c77f2b07f2987f2817f26a7f2547f23d7f2267f20f7f1f97f1e27f,
        0x1cb7f1b57f19f7f1887f1727f15c7f1467f1307f11a7f1047f0ee7f0d87f0c27,
        0xf0ac7f0977f0817f06c7f0567f0417f02b7f0167f0017efec7efd77efc27efad,
        0x7ef987ef837ef6e7ef597ef447ef307ef1b7ef077eef27eede7eec97eeb57eea,
        0x17ee8d7ee797ee657ee517ee3d7ee297ee157ee017eded7edda7edc67edb27ed,
        0x9f7ed8b7ed787ed657ed517ed3e7ed2b7ed187ed057ecf27ecdf7eccc7ecb97e,
        0xca67ec937ec817ec6e7ec5b7ec497ec367ec247ec117ebff7ebed7ebdb7ebc87,
        0xebb67eba47eb927eb807eb6e7eb5c7eb4a7eb397eb277eb157eb047eaf27eae0,
        0x7eacf7eabd7eaac7ea9b7ea897ea787ea677ea567ea457ea347ea237ea127ea0,
        0x17e9f07e9df7e9ce7e9be7e9ad7e99c7e98c7e97b7e96b7e95a7e94a7e93a7e9,
        0x297e9197e9097e8f97e8e97e8d97e8c97e8b97e8a97e8997e8897e8797e86a7e,
        0x85a7e84a7e83b7e82b7e81c7e80c7e7fd7e7ed7e7de7e7cf7e7bf7e7b07e7a17,
        0xe7927e7837e7747e7657e7567e7477e7387e7297e71b7e70c7e6fd7e6ef7e6e0,
        0x7e6d27e6c37e6b57e6a67e6987e6897e67b7e66d7e65f7e6517e6437e6347e62,
        0x67e6187e60a7e5fd7e5ef7e5e17e5d37e5c57e5b87e5aa7e59c7e58f7e5817e5,
        0x747e5667e5597e54c7e53e7e5317e5247e5177e5097e4fc7e4ef7e4e27e4d57e,
        0x4c87e4bb7e4af7e4a27e4957e4887e47b7e46f7e4627e4567e4497e43c7e4307,
        0xe4247e4177e40b7e3ff7e3f27e3e67e3da7e3ce7e3c27e3b57e3a97e39d7e391,
        0x7e3867e37a7e36e7e3627e3567e34b7e33f7e3337e3287e31c7e3117e3057e2f,
        0xa7e2ee7e2e37e2d77e2cc7e2c17e2b67e2aa7e29f7e2947e2897e27e7e2737e2,
        0x687e25d7e2527e2487e23d7e2327e2277e21d7e2127e2077e1fd7e1f27e1e87e,
        0x1dd7e1d37e1c87e1be7e1b47e1a97e19f7e1957e18b7e1817e1777e16c7e1627,
        0xe1587e14f7e1457e13b7e1317e1277e11d7e1147e10a7e1007e0f77e0ed7e0e4,
        0x7e0da7e0d17e0c77e0be7e0b47e0ab7e0a27e0987e08f7e0867e07d7e0747e06,
        0xb7e0627e0597e0507e0477e03e7e0357e02c7e0247e01b7e0127e0097e0017df,
        0xf87dff07dfe77dfdf7dfd67dfce7dfc57dfbd7dfb57dfac7dfa47df9c7df947d,
        0xf8c7df847df7c7df737df6c7df647df5c7df547df4c7df447df3c7df357df2d7,
        0xdf257df1e7df167df0e7df077deff7def87def17dee97dee27dedb7ded37decc,
        0x7dec57debe7deb77deaf7dea87dea17de9a7de937de8c7de867de7f7de787de7,
        0x17de6a7de647de5d7de567de507de497de437de3c7de367de2f7de297de237de,
        0x1c7de167de107de0a7de037ddfd7ddf77ddf17ddeb7dde57dddf7ddd97ddd37d,
        0xdcd7ddc87ddc27ddbc7ddb67ddb17ddab7dda57dda07dd9a7dd957dd8f7dd8a7,
        0xdd857dd7f7dd7a7dd757dd6f7dd6a7dd657dd607dd5b7dd567dd517dd4c7dd47,
        0x7dd427dd3d7dd387dd337dd2f7dd2a7dd257dd207dd1c7dd177dd137dd0e7dd0,
        0xa7dd057dd017dcfc7dcf87dcf47dcef7dceb7dce77dce37dcdf7dcdb7dcd77dc,
        0xd37dccf7dccb7dcc77dcc37dcbf7dcbb7dcb77dcb47dcb07dcac7dca97dca57d,
        0xca27dc9e7dc9b7dc977dc947dc917dc8d7dc8a7dc877dc847dc807dc7d7dc7a7,
        0xdc777dc747dc717dc6e7dc6b7dc687dc667dc637dc607dc5d7dc5b7dc587dc55,
        0x7dc537dc507dc4e7dc4b7dc497dc477dc447dc427dc407dc3d7dc3b7dc397dc3,
        0x77dc357dc337dc317dc2f7dc2d7dc2b7dc297dc287dc267dc247dc227dc217dc,
        0x1f7dc1e7dc1c7dc1b7dc197dc187dc167dc157dc147dc137dc117dc107dc0f7d,
        0xc0e7dc0d7dc0c7dc0b7dc0a7dc097dc087dc077dc077dc067dc057dc057dc047,
        0xdc047dc037dc037dc027dc027dc017dc017dc017dc017dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863ff863f9863ed863dc863c5863a8863868635f8633286300862c98628d8624,
        0xc86207861bd8616f8611c860c68606c8600f85fae85f4985ee285e7885e0b85d,
        0x9c85d2a85cb685c3f85bc785b4d85ad285a55859d785957858d685855857d285,
        0x74f856cb85646855c18553b854b68542f853a9853238529c852168518f851098,
        0x508384ffd84f7784ef284e6d84de884d6484ce084c5c84bda84b5784ad584a54,
        0x849d384953848d384854847d684758846db8465f845e384568844ee84474843f,
        0xb843838430b842948421e841a984134840c08404c83fd983f6783ef683e8683e,
        0x1683da683d3883cca83c5d83bf083b8483b1983aaf83a45839dc839738390c83,
        0x8a48383e837d8837738370e836aa83647835e48358283520834bf8345f833ff8,
        0x33a083342832e48328683229831cd8317183116830bc830628300882faf82f57,
        0x82eff82ea782e5082dfa82da482d4f82cfa82ca682c5282bfe82bab82b5982b0,
        0x782ab582a6482a14829c48297482925828d6828888283a827ec8279f82753827,
        0x06826bb8266f82624825da8259082546824fc824b38246b82423823db8239382,
        0x34c82306822bf8227982234821ee821aa8216582121820dd8209982056820148,
        0x1fd181f8f81f4d81f0c81eca81e8981e4981e0981dc981d8981d4a81d0b81ccc,
        0x81c8e81c5081c1281bd481b9781b5a81b1e81ae181aa581a6a81a2e819f3819b,
        0x88197d8194381909818cf818958185c81823817ea817b1817798174181709816,
        0xd18169a816638162c815f5815bf81589815538151d814e8814b28147d8144981,
        0x414813e0813ac813788134481311812dd812aa812788124581213811e0811ae8,
        0x117d8114b8111a810e9810b881087810568102680ff680fc680f9680f6680f37,
        0x80f0880ed980eaa80e7b80e4d80e1e80df080dc280d9480d6780d3980d0c80cd,
        0xf80cb280c8680c5980c2d80c0080bd480ba880b7d80b5180b2680afb80ad080a,
        0xa580a7a80a4f80a25809fb809d0809a68097d809538092980900808d7808ae80,
        0x8858085c808348080b807e3807bb807938076b807438071b806f4806cd806a58,
        0x067e80657806318060a805e3805bd80597805718054b80525804ff804da804b4,
        0x8048f8046a8044480420803fb803d6803b18038d803698034480320802fc802d,
        0x9802b5802918026e8024a8022780204801e1801be8019b801798015680134801,
        0x11800ef800cd800ab80089800678004680024800037ffe17ffc07ff9f7ff7e7f,
        0xf5d7ff3c7ff1b7fefb7feda7feba7fe9a7fe797fe597fe397fe197fdfa7fdda7,
        0xfdba7fd9b7fd7b7fd5c7fd3d7fd1e7fcff7fce07fcc17fca27fc847fc657fc47,
        0x7fc297fc0a7fbec7fbce7fbb07fb927fb747fb577fb397fb1c7fafe7fae17fac,
        0x47faa77fa897fa6c7fa507fa337fa167f9f97f9dd7f9c07f9a47f9887f96c7f9,
        0x507f9337f9187f8fc7f8e07f8c47f8a97f88d7f8727f8567f83b7f8207f8057f,
        0x7ea7f7cf7f7b47f7997f77e7f7647f7497f72e7f7147f6fa7f6df7f6c57f6ab7,
        0xf6917f6777f65d7f6437f62a7f6107f5f67f5dd7f5c47f5aa7f5917f5787f55f,
        0x7f5457f52c7f5147f4fb7f4e27f4c97f4b17f4987f47f7f4677f44f7f4367f41,
        0xe7f4067f3ee7f3d67f3be7f3a67f38e7f3777f35f7f3477f3307f3187f3017f2,
        0xea7f2d27f2bb7f2a47f28d7f2767f25f7f2487f2317f21b7f2047f1ed7f1d77f,
        0x1c07f1aa7f1937f17d7f1677f1517f13b7f1257f10f7f0f97f0e37f0cd7f0b77,
        0xf0a27f08c7f0767f0617f04b7f0367f0217f00b7eff67efe17efcc7efb77efa2,
        0x7ef8d7ef787ef647ef4f7ef3a7ef257ef117eefc7eee87eed47eebf7eeab7ee9,
        0x77ee837ee6f7ee5b7ee477ee337ee1f7ee0b7edf77ede37edd07edbc7eda97ed,
        0x957ed827ed6e7ed5b7ed487ed357ed217ed0e7ecfb7ece87ecd57ecc27ecaf7e,
        0xc9d7ec8a7ec777ec657ec527ec407ec2d7ec1b7ec087ebf67ebe47ebd17ebbf7,
        0xebad7eb9b7eb897eb777eb657eb537eb417eb307eb1e7eb0c7eafb7eae97ead8,
        0x7eac67eab57eaa37ea927ea817ea707ea5e7ea4d7ea3c7ea2b7ea1a7ea097e9f,
        0x87e9e87e9d77e9c67e9b57e9a57e9947e9847e9737e9637e9527e9427e9327e9,
        0x217e9117e9017e8f17e8e17e8d17e8c17e8b17e8a17e8917e8817e8717e8627e,
        0x8527e8427e8337e8237e8147e8047e7f57e7e67e7d67e7c77e7b87e7a97e79a7,
        0xe78a7e77b7e76c7e75d7e74f7e7407e7317e7227e7137e7057e6f67e6e77e6d9,
        0x7e6ca7e6bc7e6ad7e69f7e6917e6827e6747e6667e6587e64a7e63b7e62d7e61,
        0xf7e6117e6047e5f67e5e87e5da7e5cc7e5bf7e5b17e5a37e5967e5887e57b7e5,
        0x6d7e5607e5527e5457e5387e52a7e51d7e5107e5037e4f67e4e97e4dc7e4cf7e,
        0x4c27e4b57e4a87e49b7e48f7e4827e4757e4687e45c7e44f7e4437e4367e42a7,
        0xe41d7e4117e4057e3f87e3ec7e3e07e3d47e3c87e3bc7e3af7e3a37e3977e38c,
        0x7e3807e3747e3687e35c7e3507e3457e3397e32d7e3227e3167e30b7e2ff7e2f,
        0x47e2e87e2dd7e2d27e2c77e2bb7e2b07e2a57e29a7e28f7e2847e2797e26e7e2,
        0x637e2587e24d7e2427e2377e22d7e2227e2177e20d7e2027e1f77e1ed7e1e27e,
        0x1d87e1ce7e1c37e1b97e1af7e1a47e19a7e1907e1867e17c7e1717e1677e15d7,
        0xe1537e14a7e1407e1367e12c7e1227e1187e10f7e1057e0fb7e0f27e0e87e0df,
        0x7e0d57e0cc7e0c27e0b97e0b07e0a67e09d7e0947e08b7e0827e0787e06f7e06,
        0x67e05d7e0547e04b7e0427e03a7e0317e0287e01f7e0167e00e7e0057dffc7df,
        0xf47dfeb7dfe37dfda7dfd27dfca7dfc17dfb97dfb17dfa87dfa07df987df907d,
        0xf887df807df787df707df687df607df587df507df487df407df387df317df297,
        0xdf217df1a7df127df0b7df037defc7def47deed7dee67dede7ded77ded07dec8,
        0x7dec17deba7deb37deac7dea57de9e7de977de907de897de827de7b7de757de6,
        0xe7de677de607de5a7de537de4d7de467de3f7de397de337de2c7de267de1f7de,
        0x197de137de0d7de067de007ddfa7ddf47ddee7dde87dde27dddc7ddd67ddd07d,
        0xdcb7ddc57ddbf7ddb97ddb47ddae7dda87dda37dd9d7dd987dd927dd8d7dd877,
        0xdd827dd7d7dd777dd727dd6d7dd687dd627dd5d7dd587dd537dd4e7dd497dd44,
        0x7dd3f7dd3b7dd367dd317dd2c7dd277dd237dd1e7dd197dd157dd107dd0c7dd0,
        0x77dd037dcff7dcfa7dcf67dcf27dced7dce97dce57dce17dcdd7dcd97dcd57dc,
        0xd17dccd7dcc97dcc57dcc17dcbd7dcb97dcb67dcb27dcae7dcab7dca77dca37d,
        0xca07dc9c7dc997dc967dc927dc8f7dc8c7dc887dc857dc827dc7f7dc7c7dc797,
        0xdc767dc737dc707dc6d7dc6a7dc677dc647dc617dc5f7dc5c7dc597dc577dc54,
        0x7dc527dc4f7dc4d7dc4a7dc487dc457dc437dc417dc3f7dc3c7dc3a7dc387dc3,
        0x67dc347dc327dc307dc2e7dc2c7dc2a7dc287dc277dc257dc237dc227dc207dc,
        0x1e7dc1d7dc1b7dc1a7dc187dc177dc167dc147dc137dc127dc117dc107dc0e7d,
        0xc0d7dc0c7dc0b7dc0a7dc0a7dc097dc087dc077dc067dc067dc057dc047dc047,
        0xdc037dc037dc027dc027dc027dc017dc017dc017dc007dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 215 249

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
        checkHeight grid (reachTick 215 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 215 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 215 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P249
