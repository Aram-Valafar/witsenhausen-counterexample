import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086ff886fe086fb886f8086f3986ee586e8186e1186d9486d0b86c7786bd,
        0x986b3286a82869ca8690b868468677c866ad865da865038642a8634e86270861,
        0x90860af85fce85eec85e0a85d2885c4685b6585a85859a6858c8857eb8571085,
        0x6368555e85487853b2852df8520e8513e8507184fa584edb84e1384d4e84c898,
        0x4bc784b0784a498498d848d28481a84763846af845fc8454b8449c843ee84343,
        0x84299841f18414a840a68400383f6183ec183e2383d8683ceb83c5283bba83b2,
        0x383a8e839fa83968838d783848837b98372d836a1836178358e8350683480833,
        0xfb83377832f483272831f183172830f48307682ffa82f7f82f0582e8c82e1482,
        0xd9d82d2782cb282c3e82bcb82b5882ae782a7782a07829988292b828be828528,
        0x27e68277c82712826a982641825da825748250e824a982445823e18237e8231c,
        0x822bb8225a821fa8219b8213c820de820808202481fc781f6c81f1181eb781e5,
        0xd81e0481dab81d5381cfc81ca581c4f81bf981ba481b4f81afb81aa881a5581a,
        0x02819b08195f8190e818bd8186d8181d817ce8178081732816e4816978164a81,
        0x5fe815b2815668151b814d1814868143d813f3813aa813628131a812d28128b8,
        0x1244811fd811b7811718112c810e7810a28105e8101a80fd680f9380f5080f0e,
        0x80ecb80e8a80e4880e0780dc680d8680d4580d0680cc680c8780c4880c0980bc,
        0xb80b8d80b4f80b1280ad580a9880a5c80a1f809e3809a88096c80931808f7808,
        0xbc80882808488080e807d58079c807638072a806f2806ba806828064a8061380,
        0x5dc805a58056e8053880501804cc80496804608042b803f6803c28038d803598,
        0x0325802f1802bd8028a8025780224801f1801be8018c8015a80128800f6800c5,
        0x800948006280032800017ffd07ffa07ff707ff407ff107fee17feb27fe827fe5,
        0x37fe257fdf67fdc87fd9a7fd6c7fd3e7fd107fce37fcb57fc887fc5b7fc2e7fc,
        0x027fbd57fba97fb7d7fb517fb257fafa7face7faa37fa787fa4d7fa227f9f77f,
        0x9cd7f9a37f9797f94f7f9257f8fb7f8d17f8a87f87f7f8567f82d7f8047f7db7,
        0xf7b37f78b7f7627f73a7f7127f6eb7f6c37f69c7f6747f64d7f6267f5ff7f5d8,
        0x7f5b27f58b7f5657f53e7f5187f4f27f4cc7f4a77f4817f45c7f4367f4117f3e,
        0xc7f3c77f3a27f37e7f3597f3357f3107f2ec7f2c87f2a47f2807f25c7f2397f2,
        0x157f1f27f1cf7f1ac7f1897f1667f1437f1207f0fe7f0db7f0b97f0977f0757f,
        0x0537f0317f00f7efed7efcc7efaa7ef897ef687ef477ef267ef057eee47eec37,
        0xeea37ee827ee627ee417ee217ee017ede17edc17eda27ed827ed627ed437ed24,
        0x7ed047ece57ecc67eca77ec887ec697ec4b7ec2c7ec0e7ebef7ebd17ebb37eb9,
        0x47eb767eb597eb3b7eb1d7eaff7eae27eac47eaa77ea897ea6c7ea4f7ea327ea,
        0x157e9f87e9db7e9bf7e9a27e9867e9697e94d7e9317e9147e8f87e8dc7e8c07e,
        0x8a57e8897e86d7e8527e8367e81b7e7ff7e7e47e7c97e7ae7e7937e7787e75d7,
        0xe7427e7277e70d7e6f27e6d87e6bd7e6a37e6897e66f7e6557e63b7e6217e607,
        0x7e5ed7e5d37e5ba7e5a07e5877e56d7e5547e53b7e5227e5087e4ef7e4d67e4b,
        0xe7e4a57e48c7e4737e45b7e4427e42a7e4117e3f97e3e17e3c87e3b07e3987e3,
        0x807e3687e3517e3397e3217e3097e2f27e2da7e2c37e2ac7e2947e27d7e2667e,
        0x24f7e2387e2217e20a7e1f37e1dc7e1c67e1af7e1987e1827e16b7e1557e13f7,
        0xe1287e1127e0fc7e0e67e0d07e0ba7e0a47e08e7e0787e0637e04d7e0387e022,
        0x7e00d7dff77dfe27dfcd7dfb77dfa27df8d7df787df637df4e7df397df247df1,
        0x07defb7dee67ded27debd7dea97de947de807de6c7de587de437de2f7de1b7de,
        0x077ddf37dddf7ddcc7ddb87dda47dd907dd7d7dd697dd567dd427dd2f7dd1c7d,
        0xd087dcf57dce27dccf7dcbc7dca97dc967dc837dc707dc5d7dc4b7dc387dc257,
        0xdc137dc007dbee7dbdb7dbc97dbb67dba47db927db807db6e7db5c7db4a7db38,
        0x7db267db147db027daf07dadf7dacd7dabb7daaa7da987da877da757da647da5,
        0x37da417da307da1f7da0e7d9fd7d9ec7d9db7d9ca7d9b97d9a87d9987d9877d9,
        0x767d9667d9557d9447d9347d9237d9137d9037d8f27d8e27d8d27d8c27d8b27d,
        0x8a27d8927d8827d8727d8627d8527d8427d8337d8237d8137d8047d7f47d7e57,
        0xd7d57d7c67d7b67d7a77d7987d7887d7797d76a7d75b7d74c7d73d7d72e7d71f,
        0x7d7107d7017d6f37d6e47d6d57d6c67d6b87d6a97d69b7d68c7d67e7d66f7d66,
        0x17d6537d6447d6367d6287d61a7d60c7d5fe7d5f07d5e27d5d47d5c67d5b87d5,
        0xaa7d59d7d58f7d5817d5747d5667d5587d54b7d53d7d5307d5237d5157d5087d,
        0x4fb7d4ee7d4e07d4d37d4c67d4b97d4ac7d49f7d4927d4857d4797d46c7d45f7,
        0xd4527d4467d4397d42c7d4207d4137d4077d3fa7d3ee7d3e27d3d57d3c97d3bd,
        0x7d3b17d3a47d3987d38c7d3807d3747d3687d35c7d3517d3457d3397d32d7d32,
        0x17d3167d30a7d2ff7d2f37d2e77d2dc7d2d17d2c57d2ba7d2ae7d2a37d2987d2,
        0x8d7d2827d2767d26b7d2607d2557d24a7d23f7d2347d22a7d21f7d2147d2097d,
        0x1ff7d1f47d1e97d1df7d1d47d1ca7d1bf7d1b57d1aa7d1a07d1967d18b7d1817,
        0xd1777d16d7d1637d1587d14e7d1447d13a7d1307d1277d11d7d1137d1097d0ff,
        0x7d0f67d0ec7d0e27d0d97d0cf7d0c67d0bc7d0b37d0a97d0a07d0967d08d7d08,
        0x47d07b7d0717d0687d05f7d0567d04d7d0447d03b7d0327d0297d0207d0177d0,
        0x0f7d0067cffd7cff57cfec7cfe37cfdb7cfd27cfca7cfc17cfb97cfb07cfa87c,
        0xfa07cf977cf8f7cf877cf7f7cf777cf6f7cf677cf5f7cf577cf4f7cf477cf3f7,
        0xcf377cf2f7cf277cf207cf187cf107cf097cf017cefa7cef27ceeb7cee37cedc,
        0x7ced47cecd7cec67cebf7ceb77ceb07cea97cea27ce9b7ce947ce8d7ce867ce7,
        0xf7ce787ce717ce6a7ce647ce5d7ce567ce4f7ce497ce427ce3c7ce357ce2f7ce,
        0x287ce227ce1b7ce157ce0f7ce087ce027cdfc7cdf67cdf07cdea7cde47cdde7c,
        0xdd87cdd27cdcc7cdc67cdc07cdba7cdb47cdaf7cda97cda37cd9e7cd987cd937,
        0xcd8d7cd887cd827cd7d7cd787cd727cd6d7cd687cd627cd5d7cd587cd537cd4e,
        0x7cd497cd447cd3f7cd3a7cd357cd307cd2c7cd277cd227cd1d7cd197cd147cd0,
        0xf7cd0b7cd067cd027ccfd7ccf97ccf57ccf07ccec7cce87cce47ccdf7ccdb7cc,
        0xd77ccd37cccf7cccb7ccc77ccc37ccbf7ccbc7ccb87ccb47ccb07ccad7cca97c,
        0xca57cca27cc9e7cc9b7cc977cc947cc907cc8d7cc8a7cc867cc837cc807cc7d7,
        0xcc7a7cc777cc747cc717cc6e7cc6b7cc687cc657cc627cc5f7cc5d7cc5a7cc57,
        0x7cc557cc527cc507cc4d7cc4b7cc487cc467cc437cc417cc3f7cc3d7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc277cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc167cc147cc137cc127cc117cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ffc86fec86fcc86f9c86f5c86f0f86eb286e4886dd286d4f86cc086c2786b8,
        0x586ad986a258696a868a8867e186714866438656e86496863bb862de861ff861,
        0x1f8603e85f5c85e7a85d9885cb685bd585af485a1585936858598577d856a285,
        0x5c9854f28541c8534885276851a5850d78500a84f3f84e7784db084ceb84c288,
        0x4b6784aa8849ea8492f84876847be8470884655845a3844f38444584398842ed,
        0x842448419d840f88405483fb183f1183e7283dd483d3983c9e83c0583b6e83ad,
        0x883a44839b18391f8388f8380083773836e78365c835d28354a834c38343d833,
        0xb883335832b283231831b183132830b58303882fbc82f4282ec882e5082dd882,
        0xd6282cec82c7882c0482b9182b1f82aaf82a3f829d082961828f4828878281c8,
        0x27b182747826de826758260e825a782541824db8247782413823af8234d822eb,
        0x8228a8222a821ca8216b8210d820af8205281ff581f9981f3e81ee481e8a81e3,
        0x081dd781d7f81d2781cd081c7a81c2481bce81b7981b2581ad181a7e81a2b819,
        0xd98198781936818e58189581845817f6817a7817598170b816bd816708162481,
        0x5d78158c81541814f6814ab8146181418813cf813868133e812f6812ae812678,
        0x1220811da811948114e81109810c4810808103c80ff880fb580f7280f2f80eed,
        0x80eaa80e6980e2780de680da680d6580d2580ce680ca680c6780c2880bea80ba,
        0xc80b6e80b3180af380ab680a7a80a3d80a01809c68098a8094f80914808d9808,
        0x9f808658082b807f1807b88077f807468070e806d68069e806668062e805f780,
        0x5c080589805538051c804e6804b18047b8044680411803dc803a7803738033f8,
        0x030b802d7802a3802708023d8020a801d8801a580173801418010f800de800ac,
        0x8007b8004a800197ffe97ffb87ff887ff587ff287fef97fec97fe9a7fe6b7fe3,
        0xc7fe0d7fddf7fdb17fd837fd557fd277fcf97fccc7fc9f7fc727fc457fc187fb,
        0xeb7fbbf7fb937fb677fb3b7fb0f7fae47fab97fa8d7fa627fa377fa0d7f9e27f,
        0x9b87f98e7f9637f93a7f9107f8e67f8bd7f8937f86a7f8417f8187f7f07f7c77,
        0xf79f7f7767f74e7f7267f6ff7f6d77f6af7f6887f6617f6397f6127f5ec7f5c5,
        0x7f59e7f5787f5517f52b7f5057f4df7f4ba7f4947f46e7f4497f4247f3ff7f3d,
        0xa7f3b57f3907f36b7f3477f3227f2fe7f2da7f2b67f2927f26e7f24b7f2277f2,
        0x047f1e07f1bd7f19a7f1777f1547f1327f10f7f0ec7f0ca7f0a87f0867f0647f,
        0x0427f0207effe7efdc7efbb7ef9a7ef787ef577ef367ef157eef47eed47eeb37,
        0xee927ee727ee527ee317ee117edf17edd17edb17ed927ed727ed537ed337ed14,
        0x7ecf57ecd67ecb67ec987ec797ec5a7ec3b7ec1d7ebfe7ebe07ebc27eba47eb8,
        0x57eb677eb4a7eb2c7eb0e7eaf07ead37eab57ea987ea7b7ea5e7ea417ea247ea,
        0x077e9ea7e9cd7e9b07e9947e9777e95b7e93f7e9237e9067e8ea7e8ce7e8b37e,
        0x8977e87b7e85f7e8447e8287e80d7e7f27e7d67e7bb7e7a07e7857e76a7e7507,
        0xe7357e71a7e7007e6e57e6cb7e6b07e6967e67c7e6627e6487e62e7e6147e5fa,
        0x7e5e07e5c77e5ad7e5937e57a7e5617e5477e52e7e5157e4fc7e4e37e4ca7e4b,
        0x17e4987e4807e4677e44e7e4367e41d7e4057e3ed7e3d57e3bc7e3a47e38c7e3,
        0x747e35d7e3457e32d7e3157e2fe7e2e67e2cf7e2b77e2a07e2897e2717e25a7e,
        0x2437e22c7e2157e1fe7e1e87e1d17e1ba7e1a47e18d7e1777e1607e14a7e1337,
        0xe11d7e1077e0f17e0db7e0c57e0af7e0997e0837e06e7e0587e0427e02d7e017,
        0x7e0027dfed7dfd77dfc27dfad7df987df837df6e7df597df447df2f7df1a7df0,
        0x57def17dedc7dec87deb37de9f7de8a7de767de627de4e7de397de257de117dd,
        0xfd7dde97ddd67ddc27ddae7dd9a7dd877dd737dd607dd4c7dd397dd257dd127d,
        0xcff7dcec7dcd87dcc57dcb27dc9f7dc8c7dc797dc677dc547dc417dc2f7dc1c7,
        0xdc097dbf77dbe47dbd27dbc07dbad7db9b7db897db777db657db537db417db2f,
        0x7db1d7db0b7daf97dae77dad67dac47dab37daa17da907da7e7da6d7da5b7da4,
        0xa7da397da287da177da057d9f47d9e37d9d27d9c27d9b17d9a07d98f7d97e7d9,
        0x6e7d95d7d94d7d93c7d92c7d91b7d90b7d8fb7d8ea7d8da7d8ca7d8ba7d8aa7d,
        0x89a7d88a7d87a7d86a7d85a7d84a7d83a7d82b7d81b7d80b7d7fc7d7ec7d7dd7,
        0xd7cd7d7be7d7af7d79f7d7907d7817d7727d7637d7537d7447d7357d7267d718,
        0x7d7097d6fa7d6eb7d6dc7d6ce7d6bf7d6b07d6a27d6937d6857d6777d6687d65,
        0xa7d64c7d63d7d62f7d6217d6137d6057d5f77d5e97d5db7d5cd7d5bf7d5b17d5,
        0xa37d5967d5887d57a7d56d7d55f7d5527d5447d5377d5297d51c7d50f7d5017d,
        0x4f47d4e77d4da7d4cd7d4c07d4b37d4a67d4997d48c7d47f7d4727d4657d4597,
        0xd44c7d43f7d4337d4267d41a7d40d7d4017d3f47d3e87d3db7d3cf7d3c37d3b7,
        0x7d3ab7d39e7d3927d3867d37a7d36e7d3627d3567d34b7d33f7d3337d3277d31,
        0xc7d3107d3047d2f97d2ed7d2e27d2d67d2cb7d2bf7d2b47d2a97d29e7d2927d2,
        0x877d27c7d2717d2667d25b7d2507d2457d23a7d22f7d2247d2197d20f7d2047d,
        0x1f97d1ef7d1e47d1d97d1cf7d1c47d1ba7d1b07d1a57d19b7d1907d1867d17c7,
        0xd1727d1687d15e7d1537d1497d13f7d1357d12c7d1227d1187d10e7d1047d0fa,
        0x7d0f17d0e77d0dd7d0d47d0ca7d0c17d0b77d0ae7d0a47d09b7d0927d0897d07,
        0xf7d0767d06d7d0647d05b7d0527d0497d0407d0377d02e7d0257d01c7d0137d0,
        0x0a7d0027cff97cff07cfe87cfdf7cfd67cfce7cfc57cfbd7cfb57cfac7cfa47c,
        0xf9c7cf937cf8b7cf837cf7b7cf737cf6b7cf637cf5b7cf537cf4b7cf437cf3b7,
        0xcf337cf2b7cf247cf1c7cf147cf0d7cf057cefd7cef67ceee7cee77cee07ced8,
        0x7ced17cec97cec27cebb7ceb47cead7cea57ce9e7ce977ce907ce897ce827ce7,
        0xb7ce757ce6e7ce677ce607ce597ce537ce4c7ce467ce3f7ce387ce327ce2b7ce,
        0x257ce1f7ce187ce127ce0c7ce057cdff7cdf97cdf37cded7cde77cde17cddb7c,
        0xdd57cdcf7cdc97cdc37cdbd7cdb77cdb27cdac7cda67cda17cd9b7cd957cd907,
        0xcd8a7cd857cd807cd7a7cd757cd707cd6a7cd657cd607cd5b7cd567cd507cd4b,
        0x7cd467cd417cd3d7cd387cd337cd2e7cd297cd247cd207cd1b7cd167cd127cd0,
        0xd7cd097cd047cd007ccfb7ccf77ccf37ccee7ccea7cce67cce27ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc17ccbd7ccba7ccb67ccb27ccae7ccab7cca77c,
        0xca37cca07cc9c7cc997cc957cc927cc8f7cc8b7cc887cc857cc827cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc647cc617cc5e7cc5b7cc597cc56,
        0x7cc537cc517cc4e7cc4c7cc497cc477cc457cc427cc407cc3e7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc287cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc187cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 252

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
        checkHeight grid (reachTick 211 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P252
