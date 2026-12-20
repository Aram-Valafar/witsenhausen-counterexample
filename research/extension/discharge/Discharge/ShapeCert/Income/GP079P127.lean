import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P127

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000067bff67bfc67bf667bef67be567bda67bcc67bbd67bab67b9767b8167b6,
        0x967b4f67b3467b1667af667ad467ab167a8b67a6467a3a67a0f679e3679b4679,
        0x83679516791d678e8678b1678786783d67801677c4677856774467702676be67,
        0x67967633675eb675a2675586750c674c06747167422673d2673806732d672d96,
        0x72856722f671d86718067127670cd670736701766fbb66f5e66f0066ea166e41,
        0x66de166d8066d1e66cbc66c5966bf666b9166b2d66ac766a62669fb669956692,
        0xd668c56685d667f56678c66722666b96664f665e4665796650e664a366437663,
        0xcc66360662f3662876621a661ad66140660d36606665ff865f8b65f1d65eaf65,
        0xe4165dd365d6565cf765c8965c1b65bad65b3e65ad065a62659f465986659176,
        0x58a96583b657cd6575f656f16568365615655a86553a654cc6545f653f265384,
        0x65317652aa6523d651d165164650f76508b6501f64fb364f4764edb64e6f64e0,
        0x464d9964d2e64cc364c5864bed64b8364b1964aaf64a45649db6497264909648,
        0xa064837647ce64766646fd646956462e645c66455f644f7644906442a643c364,
        0x35d642f7642916422b641c664161640fc640976403363fcf63f6b63f0763ea36,
        0x3e4063ddd63d7a63d1763cb563c5363bf163b8f63b2e63acd63a6c63a0b639aa,
        0x6394a638ea6388a6382b637cc6376d6370e636af63651635f36359563537634d,
        0xa6347d63420633c3633666330a632ae63252631f76319c63141630e66308b630,
        0x3162fd762f7d62f2362eca62e7162e1862dbf62d6662d0e62cb662c5e62c0762,
        0xbaf62b5862b0162aab62a54629fe629a862952628fd628a762852627fd627a96,
        0x275462700626ac6265862605625b16255e6250b624b96246662414623c262370,
        0x6231e622cd6227c6222b621da6218962139620e9620996204961ffa61faa61f5,
        0xb61f0c61ebe61e6f61e2161dd361d8561d3761cea61c9c61c4f61c0261bb661b,
        0x6961b1d61ad161a8561a39619ee619a2619576190c618c2618776182d617e361,
        0x7996174f61705616bc616736162a615e1615986155061507614bf61477614306,
        0x13e8613a16135961312612cc612856123e611f8611b26116c61126610e16109b,
        0x610566101160fcc60f8760f4360efe60eba60e7660e3260def60dab60d6860d2,
        0x560ce260c9f60c5c60c1a60bd760b9560b5360b1160acf60a8e60a4d60a0b609,
        0xca609896094960908608c8608876084760807607c8607886074960709606ca60,
        0x68b6064c6060e605cf605916055260514604d7604996045b6041e603e0603a36,
        0x036660329602ed602b06027460237601fb601bf60183601486010c600d160095,
        0x6005a6001f5ffe45ffaa5ff6f5ff355fefb5fec05fe865fe4d5fe135fdd95fda,
        0x05fd675fd2d5fcf45fcbc5fc835fc4a5fc125fbd95fba15fb695fb315faf95fa,
        0xc25fa8a5fa535fa1b5f9e45f9ad5f9765f9405f9095f8d35f89c5f8665f8305f,
        0x7fa5f7c45f78e5f7595f7235f6ee5f6b95f6845f64f5f61a5f5e55f5b15f57c5,
        0xf5485f5145f4e05f4ac5f4785f4445f4115f3dd5f3aa5f3775f3445f3115f2de,
        0x5f2ab5f2785f2465f2145f1e15f1af5f17d5f14b5f1195f0e85f0b65f0855f05,
        0x45f0225eff15efc05ef8f5ef5f5ef2e5eefe5eecd5ee9d5ee6d5ee3d5ee0d5ed,
        0xdd5edad5ed7e5ed4e5ed1f5ecf05ecc05ec915ec635ec345ec055ebd65eba85e,
        0xb7a5eb4b5eb1d5eaef5eac15ea935ea665ea385ea0b5e9dd5e9b05e9835e9565,
        0xe9295e8fc5e8cf5e8a25e8765e84a5e81d5e7f15e7c55e7995e76d5e7415e715,
        0x5e6ea5e6be5e6935e6685e63d5e6115e5e75e5bc5e5915e5665e53c5e5115e4e,
        0x75e4bd5e4925e4685e43e5e4155e3eb5e3c15e3985e36e5e3455e31c5e2f25e2,
        0xc95e2a05e2785e24f5e2265e1fe5e1d55e1ad5e1845e15c5e1345e10c5e0e45e,
        0x0bd5e0955e06d5e0465e01e5dff75dfd05dfa95df825df5b5df345df0d5dee75,
        0xdec05de9a5de735de4d5de275de015dddb5ddb55dd8f5dd6a5dd445dd1e5dcf9,
        0x5dcd45dcae5dc895dc645dc3f5dc1a5dbf65dbd15dbac5db885db635db3f5db1,
        0xb5daf75dad35daaf5da8b5da675da435da205d9fc5d9d95d9b65d9925d96f5d9,
        0x4c5d9295d9065d8e45d8c15d89e5d87c5d8595d8375d8155d7f35d7d05d7ae5d,
        0x78d5d76b5d7495d7275d7065d6e45d6c35d6a25d6805d65f5d63e5d61d5d5fc5,
        0xd5dc5d5bb5d59a5d57a5d5595d5395d5195d4f95d4d95d4b95d4995d4795d459,
        0x5d4395d41a5d3fa5d3db5d3bc5d39c5d37d5d35e5d33f5d3205d3015d2e35d2c,
        0x45d2a55d2875d2695d24a5d22c5d20e5d1f05d1d25d1b45d1965d1785d15b5d1,
        0x3d5d1205d1025d0e55d0c85d0aa5d08d5d0705d0545d0375d01a5cffd5cfe15c,
        0xfc45cfa85cf8b5cf6f5cf535cf375cf1b5ceff5cee35cec75ceac5ce905ce755,
        0xce595ce3e5ce225ce075cdec5cdd15cdb65cd9b5cd805cd665cd4b5cd315cd16,
        0x5ccfc5cce15ccc75ccad5cc935cc795cc5f5cc455cc2b5cc125cbf85cbdf5cbc,
        0x55cbac5cb935cb795cb605cb475cb2e5cb155cafd5cae45cacb5cab35ca9a5ca,
        0x825ca695ca515ca395ca215ca095c9f15c9d95c9c15c9aa5c9925c97b5c9635c,
        0x94c5c9345c91d5c9065c8ef5c8d85c8c15c8aa5c8945c87d5c8665c8505c8395,
        0xc8235c80d5c7f65c7e05c7ca5c7b45c79e5c7895c7735c75d5c7485c7325c71d,
        0x5c7075c6f25c6dd5c6c85c6b35c69e5c6895c6745c6605c64b5c6365c6225c60,
        0xd5c5f95c5e55c5d15c5bd5c5a95c5955c5815c56d5c5595c5465c5325c51f5c5,
        0x0b5c4f85c4e55c4d25c4be5c4ab5c4995c4865c4735c4605c44e5c43b5c4295c,
        0x4165c4045c3f25c3e05c3ce5c3bc5c3aa5c3985c3865c3745c3635c3515c3405,
        0xc32e5c31d5c30c5c2fb5c2ea5c2d95c2c85c2b75c2a65c2965c2855c2755c264,
        0x5c2545c2445c2335c2235c2135c2035c1f35c1e45c1d45c1c45c1b55c1a55c19,
        0x65c1875c1775c1685c1595c14a5c13b5c12c5c11e5c10f5c1005c0f25c0e35c0,
        0xd55c0c75c0b85c0aa5c09c5c08e5c0805c0725c0655c0575c0495c03c5c02f5c,
        0x0215c0145c0075bffa5bfed5bfe05bfd35bfc65bfb95bfad5bfa05bf945bf875,
        0xbf7b5bf6f5bf635bf575bf4b5bf3f5bf335bf275bf1b5bf105bf045bef95beee,
        0x5bee25bed75becc5bec15beb65beab5bea15be965be8b5be815be765be6c5be6,
        0x25be585be4d5be435be395be305be265be1c5be125be095bdff5bdf65bded5bd,
        0xe45bddb5bdd15bdc95bdc05bdb75bdae5bda65bd9d5bd955bd8c5bd845bd7c5b,
        0xd745bd6c5bd645bd5c5bd545bd4c5bd455bd3d5bd365bd2e5bd275bd205bd195,
        0xbd125bd0b5bd045bcfd5bcf75bcf05bcea5bce35bcdd5bcd75bcd05bcca5bcc4,
        0x5bcbe5bcb95bcb35bcad5bca85bca25bc9d5bc985bc925bc8d5bc885bc835bc7,
        0xf5bc7a5bc755bc715bc6c5bc685bc635bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc345bc305bc2e5bc2b5bc285bc255bc235b,
        0xc205bc1e5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67bff67bfd67bf967bf367bea67be067bd367bc467bb467ba167b8c67b7567b5,
        0xc67b4167b2567b0667ae567ac267a9e67a7767a4f67a25679f9679cb6799c679,
        0x6a6793767903678cc678946785a6781f677e2677a46776467723676e06769c67,
        0x6566760f675c76757d67532674e6674986744a673fa673a96735767303672af6,
        0x725a67203671ac67154670fa670a06704566fe966f8c66f2f66ed066e7166e11,
        0x66db166d4f66ced66c8b66c2766bc366b5f66afa66a9466a2e669c866961668f,
        0x96689166829667c066757666ed6668366619665af66544664d96646d66401663,
        0x9666329662bd66250661e4661776610a6609c6602f65fc165f5465ee665e7865,
        0xe0a65d9c65d2e65cc065c5265be465b7565b0765a9965a2b659bd6594e658e06,
        0x5872658046579665728656ba6564c655de65571655036549665428653bb6534e,
        0x652e165274652076519a6512d650c16505564fe964f7d64f1164ea564e3a64dc,
        0xe64d6364cf864c8d64c2264bb864b4e64ae464a7a64a10649a66493d648d4648,
        0x6b648026479a64731646c964661645fa645926452b644c46445d643f66439064,
        0x32a642c46425e641f9641936412e640ca640656400163f9c63f3963ed563e726,
        0x3e0e63dab63d4963ce663c8463c2263bc063b5e63afd63a9c63a3b639db6397a,
        0x6391a638ba6385b637fb6379c6373d636de6368063622635c46356663508634a,
        0xb6344e633f16339563338632dc6328063225631c96316e63113630b86305e630,
        0x0462faa62f5062ef662e9d62e4462deb62d9362d3a62ce262c8a62c3262bdb62,
        0xb8462b2d62ad662a7f62a29629d36297d62927628d26287d62828627d36277e6,
        0x272a626d6626826262e625db6258862535624e26248f6243d623eb6239962347,
        0x622f6622a46225362202621b26216162111620c1620716202161fd261f8361f3,
        0x461ee561e9661e4861dfa61dac61d5e61d1061cc361c7661c2961bdc61b8f61b,
        0x4361af761aab61a5f61a13619c86197d61932618e76189c6185261808617be61,
        0x7746172a616e1616976164e61605615bc615746152b614e36149b614536140c6,
        0x13c46137d61336612ef612a8612626121b611d56118f6114961104610be61079,
        0x6103460fef60faa60f6560f2160edc60e9860e5460e1160dcd60d8960d4660d0,
        0x360cc060c7d60c3b60bf860bb660b7460b3260af060aaf60a6d60a2c609eb609,
        0xaa6096960928608e8608a86086760827607e8607a86076860729606ea606ab60,
        0x66c6062d605ee605b06057260533604f5604b86047a6043c603ff603c2603856,
        0x03486030b602ce602926025560219601dd601a1601656012a600ee600b360078,
        0x6003d600025ffc75ff8c5ff525ff185fedd5fea35fe695fe305fdf65fdbd5fd8,
        0x35fd4a5fd115fcd85fc9f5fc665fc2e5fbf55fbbd5fb855fb4d5fb155fadd5fa,
        0xa65fa6e5fa375fa005f9c95f9925f95b5f9245f8ee5f8b75f8815f84b5f8155f,
        0x7df5f7a95f7745f73e5f7095f6d35f69e5f6695f6345f6005f5cb5f5975f5625,
        0xf52e5f4fa5f4c65f4925f45e5f42a5f3f75f3c45f3905f35d5f32a5f2f75f2c4,
        0x5f2925f25f5f22d5f1fa5f1c85f1965f1645f1325f1015f0cf5f09e5f06c5f03,
        0xb5f00a5efd95efa85ef775ef465ef165eee55eeb55ee855ee555ee255edf55ed,
        0xc55ed955ed665ed375ed075ecd85eca95ec7a5ec4b5ec1c5ebee5ebbf5eb915e,
        0xb625eb345eb065ead85eaaa5ea7d5ea4f5ea215e9f45e9c75e9995e96c5e93f5,
        0xe9125e8e55e8b95e88c5e8605e8335e8075e7db5e7af5e7835e7575e72b5e700,
        0x5e6d45e6a95e67d5e6525e6275e5fc5e5d15e5a65e57c5e5515e5265e4fc5e4d,
        0x25e4a85e47d5e4535e42a5e4005e3d65e3ac5e3835e3595e3305e3075e2de5e2,
        0xb55e28c5e2635e23a5e2125e1e95e1c15e1995e1705e1485e1205e0f85e0d05e,
        0x0a95e0815e05a5e0325e00b5dfe45dfbc5df955df6e5df475df215defa5ded35,
        0xdead5de875de605de3a5de145ddee5ddc85dda25dd7c5dd575dd315dd0c5dce6,
        0x5dcc15dc9c5dc775dc525dc2d5dc085dbe35dbbf5db9a5db765db515db2d5db0,
        0x95dae55dac15da9d5da795da555da325da0e5d9eb5d9c75d9a45d9815d95e5d9,
        0x3b5d9185d8f55d8d25d8b05d88d5d86a5d8485d8265d8045d7e15d7bf5d79d5d,
        0x77c5d75a5d7385d7175d6f55d6d45d6b25d6915d6705d64f5d62e5d60d5d5ec5,
        0xd5cb5d5ab5d58a5d56a5d5495d5295d5095d4e95d4c95d4a95d4895d4695d449,
        0x5d42a5d40a5d3eb5d3cb5d3ac5d38d5d36e5d34f5d3305d3115d2f25d2d35d2b,
        0x55d2965d2785d2595d23b5d21d5d1ff5d1e15d1c35d1a55d1875d1695d14c5d1,
        0x2e5d1115d0f45d0d65d0b95d09c5d07f5d0625d0455d0285d00c5cfef5cfd25c,
        0xfb65cf9a5cf7d5cf615cf455cf295cf0d5cef15ced55ceba5ce9e5ce825ce675,
        0xce4b5ce305ce155cdfa5cddf5cdc45cda95cd8e5cd735cd585cd3e5cd235cd09,
        0x5ccef5ccd45ccba5cca05cc865cc6c5cc525cc385cc1f5cc055cbeb5cbd25cbb,
        0x95cb9f5cb865cb6d5cb545cb3b5cb225cb095caf05cad85cabf5caa65ca8e5ca,
        0x765ca5d5ca455ca2d5ca155c9fd5c9e55c9cd5c9b65c99e5c9865c96f5c9575c,
        0x9405c9295c9125c8fa5c8e35c8cd5c8b65c89f5c8885c8725c85b5c8455c82e5,
        0xc8185c8025c7eb5c7d55c7bf5c7a95c7945c77e5c7685c7525c73d5c7275c712,
        0x5c6fd5c6e85c6d25c6bd5c6a85c6935c67f5c66a5c6555c6415c62c5c6185c60,
        0x35c5ef5c5db5c5c75c5b35c59f5c58b5c5775c5635c54f5c53c5c5285c5155c5,
        0x025c4ee5c4db5c4c85c4b55c4a25c48f5c47c5c46a5c4575c4445c4325c41f5c,
        0x40d5c3fb5c3e95c3d75c3c55c3b35c3a15c38f5c37d5c36c5c35a5c3495c3375,
        0xc3265c3155c3035c2f25c2e15c2d05c2c05c2af5c29e5c28d5c27d5c26c5c25c,
        0x5c24c5c23c5c22b5c21b5c20b5c1fb5c1ec5c1dc5c1cc5c1bd5c1ad5c19e5c18,
        0xe5c17f5c1705c1615c1525c1435c1345c1255c1165c1085c0f95c0ea5c0dc5c0,
        0xce5c0bf5c0b15c0a35c0955c0875c0795c06c5c05e5c0505c0435c0355c0285c,
        0x01b5c00d5c0005bff35bfe65bfd95bfcc5bfc05bfb35bfa65bf9a5bf8d5bf815,
        0xbf755bf695bf5d5bf515bf455bf395bf2d5bf215bf165bf0a5beff5bef35bee8,
        0x5bedd5bed25bec75bebc5beb15bea65be9b5be915be865be7c5be715be675be5,
        0xd5be525be485be3e5be345be2b5be215be175be0e5be045bdfb5bdf15bde85bd,
        0xdf5bdd65bdcd5bdc45bdbb5bdb35bdaa5bda15bd995bd905bd885bd805bd785b,
        0xd705bd685bd605bd585bd505bd485bd415bd395bd325bd2b5bd235bd1c5bd155,
        0xbd0e5bd075bd015bcfa5bcf35bced5bce65bce05bcda5bcd35bccd5bcc75bcc1,
        0x5bcbc5bcb65bcb05bcab5bca55bca05bc9a5bc955bc905bc8b5bc865bc815bc7,
        0xc5bc775bc735bc6e5bc6a5bc665bc615bc5d5bc595bc555bc515bc4d5bc4a5bc,
        0x465bc425bc3f5bc3c5bc385bc355bc325bc2f5bc2c5bc295bc275bc245bc215b,
        0xc1f5bc1d5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 127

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
        checkHeight grid (reachTick 79 127) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 127 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 127 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 127 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 127 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 127 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P127
