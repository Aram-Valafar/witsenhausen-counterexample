import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863fb863ec863d3863b0863838634e8630e862c6862768621d861bc8615,
        0x4860e58606e85ff285f6f85ee885e5b85dc985d3385c9985bfc85b5b85ab785a,
        0x1085968858bd8581185763856b38560385552854a0853ee8533b85289851d685,
        0x1238507184fbf84f0d84e5c84dac84cfc84c4d84b9f84af284a458499a848ef8,
        0x48468479e846f784650845ab8450884465843c48432384285841e78414a840af,
        0x8401583f7c83ee483e4e83db883d2483c9183bff83b6f83ae083a51839c48393,
        0x8838ae838248379b837148368e8360983584835018347f833fe8337e832ff832,
        0x8183205831898310e830948301a82fa282f2b82eb582e4082dcb82d5782ce582,
        0xc7382c0282b9282b2382ab482a46829da8296e82902828988282e827c58275d8,
        0x26f68268f82629825c38255f824fb8249882435823d48237282312822b282253,
        0x821f48219682139820dc820808202581fca81f7081f1681ebd81e6481e0c81db,
        0x581d5e81d0781cb181c5c81c0781bb381b5f81b0c81ab981a6781a15819c4819,
        0x7381923818d38188481835817e7817998174b816fe816b18166581619815ce81,
        0x58381539814ef814a58145c81413813ca813828133a812f3812ac81266812208,
        0x11da811948114f8110b810c6810828103f80ffb80fb880f7680f3480ef280eb0,
        0x80e6f80e2e80ded80dad80d6d80d2e80cee80caf80c7080c3280bf480bb680b7,
        0x980b3b80aff80ac280a8680a4a80a0e809d2809978095c80922808e7808ad808,
        0x738083a80800807c78078e807568071e806e6806ae806768063f80608805d180,
        0x59b805648052e804f8804c38048d8045880423803ef803ba80386803528031e8,
        0x02eb802b780284802518021e801ec801ba801878015680124800f2800c180090,
        0x8005f8002f7fffe7ffce7ff9e7ff6e7ff3e7ff0f7fedf7feb07fe817fe537fe2,
        0x47fdf67fdc77fd997fd6b7fd3e7fd107fce37fcb67fc897fc5c7fc2f7fc037fb,
        0xd77fbab7fb7f7fb537fb277fafc7fad07faa57fa7a7fa507fa257f9fa7f9d07f,
        0x9a67f97c7f9527f9287f8ff7f8d57f8ac7f8837f85a7f8317f8087f7e07f7b77,
        0xf78f7f7677f73f7f7177f6f07f6c87f6a17f67a7f6527f62b7f6057f5de7f5b7,
        0x7f5917f56b7f5447f51e7f4f97f4d37f4ad7f4887f4627f43d7f4187f3f37f3c,
        0xe7f3a97f3857f3607f33c7f3177f2f37f2cf7f2ab7f2887f2647f2407f21d7f1,
        0xfa7f1d77f1b37f1917f16e7f14b7f1287f1067f0e37f0c17f09f7f07d7f05b7f,
        0x0397f0177eff67efd47efb37ef927ef717ef4f7ef2f7ef0e7eeed7eecc7eeac7,
        0xee8b7ee6b7ee4b7ee2b7ee0b7edeb7edcb7edab7ed8b7ed6c7ed4c7ed2d7ed0e,
        0x7ecef7ecd07ecb17ec927ec737ec547ec367ec177ebf97ebdb7ebbd7eb9e7eb8,
        0x07eb637eb457eb277eb097eaec7eace7eab17ea947ea777ea597ea3c7ea1f7ea,
        0x037e9e67e9c97e9ad7e9907e9747e9577e93b7e91f7e9037e8e77e8cb7e8af7e,
        0x8937e8787e85c7e8417e8257e80a7e7ef7e7d47e7b97e79e7e7837e7687e74d7,
        0xe7327e7187e6fd7e6e37e6c87e6ae7e6947e67a7e6607e6467e62c7e6127e5f8,
        0x7e5de7e5c57e5ab7e5927e5787e55f7e5467e52d7e5147e4fa7e4e27e4c97e4b,
        0x07e4977e47e7e4667e44d7e4357e41c7e4047e3ec7e3d47e3bc7e3a47e38c7e3,
        0x747e35c7e3447e32c7e3157e2fd7e2e67e2ce7e2b77e2a07e2887e2717e25a7e,
        0x2437e22c7e2157e1fe7e1e87e1d17e1ba7e1a47e18d7e1777e1607e14a7e1347,
        0xe11d7e1077e0f17e0db7e0c57e0af7e09a7e0847e06e7e0587e0437e02d7e018,
        0x7e0027dfed7dfd87dfc37dfad7df987df837df6e7df597df457df307df1b7df0,
        0x67def27dedd7dec97deb47dea07de8b7de777de637de4f7de3b7de267de127dd,
        0xff7ddeb7ddd77ddc37ddaf7dd9c7dd887dd747dd617dd4d7dd3a7dd277dd137d,
        0xd007dced7dcda7dcc77dcb47dca17dc8e7dc7b7dc687dc567dc437dc307dc1e7,
        0xdc0b7dbf97dbe67dbd47dbc17dbaf7db9d7db8b7db797db677db557db437db31,
        0x7db1f7db0d7dafb7dae97dad87dac67dab57daa37da927da807da6f7da5d7da4,
        0xc7da3b7da2a7da197da087d9f77d9e67d9d57d9c47d9b37d9a27d9917d9817d9,
        0x707d9607d94f7d93e7d92e7d91e7d90d7d8fd7d8ed7d8dc7d8cc7d8bc7d8ac7d,
        0x89c7d88c7d87c7d86c7d85c7d84d7d83d7d82d7d81e7d80e7d7fe7d7ef7d7df7,
        0xd7d07d7c17d7b17d7a27d7937d7837d7747d7657d7567d7477d7387d7297d71a,
        0x7d70b7d6fd7d6ee7d6df7d6d07d6c27d6b37d6a57d6967d6887d6797d66b7d65,
        0xd7d64e7d6407d6327d6247d6167d6087d5fa7d5ec7d5de7d5d07d5c27d5b47d5,
        0xa67d5997d58b7d57d7d5707d5627d5557d5477d53a7d52c7d51f7d5127d5047d,
        0x4f77d4ea7d4dd7d4d07d4c37d4b67d4a97d49c7d48f7d4827d4757d4687d45c7,
        0xd44f7d4427d4367d4297d41d7d4107d4047d3f77d3eb7d3de7d3d27d3c67d3ba,
        0x7d3ae7d3a17d3957d3897d37d7d3717d3657d3597d34e7d3427d3367d32a7d31,
        0xf7d3137d3077d2fc7d2f07d2e57d2d97d2ce7d2c27d2b77d2ac7d2a17d2957d2,
        0x8a7d27f7d2747d2697d25e7d2537d2487d23d7d2327d2277d21c7d2127d2077d,
        0x1fc7d1f27d1e77d1dc7d1d27d1c77d1bd7d1b27d1a87d19e7d1937d1897d17f7,
        0xd1757d16b7d1607d1567d14c7d1427d1387d12e7d1257d11b7d1117d1077d0fd,
        0x7d0f47d0ea7d0e07d0d77d0cd7d0c47d0ba7d0b17d0a77d09e7d0957d08b7d08,
        0x27d0797d0707d0677d05d7d0547d04b7d0427d0397d0307d0287d01f7d0167d0,
        0x0d7d0047cffc7cff37cfea7cfe27cfd97cfd17cfc87cfc07cfb77cfaf7cfa77c,
        0xf9e7cf967cf8e7cf867cf7e7cf757cf6d7cf657cf5d7cf557cf4d7cf467cf3e7,
        0xcf367cf2e7cf267cf1f7cf177cf0f7cf087cf007cef97cef17ceea7cee27cedb,
        0x7ced37cecc7cec57cebe7ceb67ceaf7cea87cea17ce9a7ce937ce8c7ce857ce7,
        0xe7ce777ce707ce697ce637ce5c7ce557ce4f7ce487ce417ce3b7ce347ce2e7ce,
        0x277ce217ce1b7ce147ce0e7ce087ce017cdfb7cdf57cdef7cde97cde37cddd7c,
        0xdd77cdd17cdcb7cdc57cdbf7cdba7cdb47cdae7cda87cda37cd9d7cd987cd927,
        0xcd8d7cd877cd827cd7c7cd777cd727cd6c7cd677cd627cd5d7cd587cd537cd4d,
        0x7cd487cd437cd3f7cd3a7cd357cd307cd2b7cd267cd227cd1d7cd187cd147cd0,
        0xf7cd0b7cd067cd027ccfd7ccf97ccf47ccf07ccec7cce77cce37ccdf7ccdb7cc,
        0xd77ccd37cccf7cccb7ccc77ccc37ccbf7ccbb7ccb77ccb47ccb07ccac7cca97c,
        0xca57cca17cc9e7cc9a7cc977cc947cc907cc8d7cc8a7cc867cc837cc807cc7d7,
        0xcc7a7cc767cc737cc707cc6d7cc6b7cc687cc657cc627cc5f7cc5c7cc5a7cc57,
        0x7cc557cc527cc4f7cc4d7cc4a7cc487cc467cc437cc417cc3f7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc277cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863fd863f3863df863c186399863688632e862ea8629e86249861ec861888611,
        0xc860a98603085fb085f2b85ea185e1285d7e85ce585c4a85bab85b0885a63859,
        0xbc8591285866857b98570a8565b855aa854f88544785394852e18522f8517c85,
        0x0c98501784f6584eb484e0384d5384ca484bf584b4884a9b849ef849448489a8,
        0x47f18474a846a3845fd84559844b68441484373842d48423584198840fc84061,
        0x83fc883f2f83e9883e0283d6e83cda83c4883bb783b2783a9883a0a8397e838f,
        0x383868837df83757836d18364b835c683543834c08343e833be8333e832c0832,
        0x43831c68314b830d08305782fde82f6682ef082e7a82e0582d9182d1e82cac82,
        0xc3a82bca82b5a82aeb82a7d82a10829a382938828cd82863827f982791827298,
        0x26c28265c825f6825918252d824c98246682404823a382342822e28228282223,
        0x821c5821688210b820ae8205281ff781f9d81f4281ee981e9081e3881de081d8,
        0x981d3281cdc81c8781c3281bdd81b8981b3681ae381a9081a3e819ed8199c819,
        0x4b818fb818ab8185c8180e817bf8177281724816d88168b8163f815f4815a881,
        0x55e81513814ca8148081437813ee813a68135e81317812d08128981243811fd8,
        0x11b7811728112d810e8810a4810608101d80fda80f9780f5580f1380ed180e8f,
        0x80e4e80e0e80dcd80d8d80d4d80d0e80ccf80c9080c5180c1380bd580b9780b5,
        0xa80b1d80ae080aa480a6880a2c809f0809b58097a8093f80904808ca80890808,
        0x568081d807e4807ab807728073a80702806ca806928065b80623805ed805b680,
        0x57f8054980513804de804a8804738043e80409803d4803a08036c80338803048,
        0x02d18029e8026b8023880205801d3801a18016f8013d8010b800da800a980078,
        0x80047800167ffe67ffb67ff867ff567ff267fef77fec87fe997fe6a7fe3b7fe0,
        0xd7fdde7fdb07fd827fd557fd277fcfa7fccc7fc9f7fc727fc467fc197fbed7fb,
        0xc17fb957fb697fb3d7fb117fae67fabb7fa907fa657fa3a7fa107f9e57f9bb7f,
        0x9917f9677f93d7f9137f8ea7f8c17f8977f86e7f8457f81d7f7f47f7cc7f7a37,
        0xf77b7f7537f72b7f7047f6dc7f6b47f68d7f6667f63f7f6187f5f17f5cb7f5a4,
        0x7f57e7f5587f5317f50b7f4e67f4c07f49a7f4757f4507f42a7f4057f3e07f3b,
        0xc7f3977f3727f34e7f32a7f3057f2e17f2bd7f2997f2767f2527f22f7f20b7f1,
        0xe87f1c57f1a27f17f7f15c7f13a7f1177f0f57f0d27f0b07f08e7f06c7f04a7f,
        0x0287f0077efe57efc47efa27ef817ef607ef3f7ef1e7eefd7eedd7eebc7ee9b7,
        0xee7b7ee5b7ee3b7ee1b7edfb7eddb7edbb7ed9b7ed7c7ed5c7ed3d7ed1d7ecfe,
        0x7ecdf7ecc07eca17ec827ec647ec457ec277ec087ebea7ebcc7ebae7eb8f7eb7,
        0x17eb547eb367eb187eafb7eadd7eac07eaa27ea857ea687ea4b7ea2e7ea117e9,
        0xf47e9d87e9bb7e99e7e9827e9667e9497e92d7e9117e8f57e8d97e8bd7e8a17e,
        0x8867e86a7e84f7e8337e8187e7fc7e7e17e7c67e7ab7e7907e7757e75a7e7407,
        0xe7257e70a7e6f07e6d67e6bb7e6a17e6877e66d7e6537e6397e61f7e6057e5eb,
        0x7e5d27e5b87e59e7e5857e56c7e5527e5397e5207e5077e4ee7e4d57e4bc7e4a,
        0x37e48b7e4727e45a7e4417e4297e4107e3f87e3e07e3c87e3b07e3987e3807e3,
        0x687e3507e3387e3217e3097e2f17e2da7e2c37e2ab7e2947e27d7e2667e24f7e,
        0x2387e2217e20a7e1f37e1dc7e1c57e1af7e1987e1827e16b7e1557e13f7e1297,
        0xe1127e0fc7e0e67e0d07e0ba7e0a47e08f7e0797e0637e04e7e0387e0237e00d,
        0x7dff87dfe27dfcd7dfb87dfa37df8e7df797df647df4f7df3a7df257df117def,
        0xc7dee77ded37debe7deaa7de957de817de6d7de597de457de307de1c7de087dd,
        0xf57dde17ddcd7ddb97dda57dd927dd7e7dd6b7dd577dd447dd307dd1d7dd0a7d,
        0xcf77dce37dcd07dcbd7dcaa7dc977dc857dc727dc5f7dc4c7dc3a7dc277dc147,
        0xdc027dbef7dbdd7dbcb7dbb87dba67db947db827db707db5e7db4c7db3a7db28,
        0x7db167db047daf27dae17dacf7dabd7daac7da9a7da897da777da667da557da4,
        0x47da327da217da107d9ff7d9ee7d9dd7d9cc7d9bb7d9ab7d99a7d9897d9787d9,
        0x687d9577d9477d9367d9267d9157d9057d8f57d8e57d8d47d8c47d8b47d8a47d,
        0x8947d8847d8747d8647d8557d8457d8357d8257d8167d8067d7f77d7e77d7d87,
        0xd7c87d7b97d7aa7d79a7d78b7d77c7d76d7d75e7d74f7d7407d7317d7227d713,
        0x7d7047d6f57d6e67d6d87d6c97d6ba7d6ac7d69d7d68f7d6807d6727d6647d65,
        0x57d6477d6397d62b7d61d7d60f7d6017d5f37d5e57d5d77d5c97d5bb7d5ad7d5,
        0x9f7d5927d5847d5767d5697d55b7d54e7d5407d5337d5267d5187d50b7d4fe7d,
        0x4f07d4e37d4d67d4c97d4bc7d4af7d4a27d4957d4887d47b7d46f7d4627d4557,
        0xd4497d43c7d42f7d4237d4167d40a7d3fd7d3f17d3e57d3d87d3cc7d3c07d3b4,
        0x7d3a77d39b7d38f7d3837d3777d36b7d35f7d3547d3487d33c7d3307d3247d31,
        0x97d30d7d3027d2f67d2ea7d2df7d2d47d2c87d2bd7d2b17d2a67d29b7d2907d2,
        0x857d2797d26e7d2637d2587d24d7d2427d2377d22d7d2227d2177d20c7d2027d,
        0x1f77d1ec7d1e27d1d77d1cd7d1c27d1b87d1ad7d1a37d1997d18e7d1847d17a7,
        0xd1707d1667d15b7d1517d1477d13d7d1337d12a7d1207d1167d10c7d1027d0f9,
        0x7d0ef7d0e57d0dc7d0d27d0c87d0bf7d0b67d0ac7d0a37d0997d0907d0877d07,
        0xe7d0747d06b7d0627d0597d0507d0477d03e7d0357d02c7d0237d01a7d0127d0,
        0x097d0007cff77cfef7cfe67cfde7cfd57cfcd7cfc47cfbc7cfb37cfab7cfa37c,
        0xf9a7cf927cf8a7cf827cf7a7cf717cf697cf617cf597cf517cf497cf427cf3a7,
        0xcf327cf2a7cf227cf1b7cf137cf0b7cf047cefc7cef57ceed7cee67cede7ced7,
        0x7ced07cec87cec17ceba7ceb37ceac7cea57ce9d7ce967ce8f7ce887ce817ce7,
        0xb7ce747ce6d7ce667ce5f7ce597ce527ce4b7ce457ce3e7ce387ce317ce2b7ce,
        0x247ce1e7ce177ce117ce0b7ce057cdfe7cdf87cdf27cdec7cde67cde07cdda7c,
        0xdd47cdce7cdc87cdc27cdbc7cdb77cdb17cdab7cda67cda07cd9a7cd957cd8f7,
        0xcd8a7cd847cd7f7cd7a7cd747cd6f7cd6a7cd657cd5f7cd5a7cd557cd507cd4b,
        0x7cd467cd417cd3c7cd377cd327cd2d7cd297cd247cd1f7cd1b7cd167cd117cd0,
        0xd7cd087cd047ccff7ccfb7ccf77ccf27ccee7ccea7cce57cce17ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc17ccbd7ccb97ccb67ccb27ccae7ccaa7cca77c,
        0xca37cca07cc9c7cc997cc957cc927cc8e7cc8b7cc887cc857cc817cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc617cc5e7cc5b7cc587cc56,
        0x7cc537cc517cc4e7cc4c7cc497cc477cc447cc427cc407cc3e7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc187cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 249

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
        checkHeight grid (reachTick 211 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P249
