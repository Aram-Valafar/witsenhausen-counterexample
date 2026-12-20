import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086ffb86fed86fd686fb686f8d86f5b86f2186ede86e9486e4186de786d8,
        0x786d2086cb286c3d86bc486b4586ac286a3a869ad8691d86889867f286758866,
        0xbb8661c8657b864d8864338638d862e68623e86195860ec8604185f9785eed85,
        0xe4285d9885cee85c4485b9a85af185a49859a1858f985853857ad85708856648,
        0x55c18551f8547d853dd8533e852a08520285166850cb8503284f9984f0184e6b,
        0x84dd584d4184cae84c1c84b8b84afb84a6c849df84952848c78483d847b38472,
        0xb846a48461e8459984515844938441184390843108429184214841978411b840,
        0xa08402683fad83f3583ebe83e4883dd283d5e83cea83c7883c0683b9583b2583,
        0xab583a47839d98396d83901838958382b837c183758836f08368883622835bc8,
        0x3557834f28348e8342b833c88336783305832a583245831e68318783129830cc,
        0x830708301382fb882f5d82f0382ea982e5082df882da082d4882cf182c9b82c4,
        0x582bf082b9b82b4782af382aa082a4e829fb829aa8295982908828b882868828,
        0x19827ca8277c8272e826e18269482647825fb825af8256482519824cf8248582,
        0x43b823f2823aa8236182319822d28228b82244821fd821b7821728212d820e88,
        0x20a38205f8201b81fd881f9581f5281f1081ecd81e8c81e4a81e0981dc981d88,
        0x81d4881d0881cc981c8a81c4b81c0c81bce81b9081b5381b1581ad881a9c81a5,
        0xf81a23819e7819ac8197181936818fb818c0818868184c81813817d9817a0817,
        0x678172f816f7816bf816878164f81618815e1815aa815738153d81507814d181,
        0x49c8146681431813fc813c8813938135f8132b812f7812c4812908125d8122a8,
        0x11f7811c581193811618112f810fd810cc8109b8106a810398100880fd880fa8,
        0x80f7880f4880f1880ee980eb980e8a80e5b80e2d80dfe80dd080da280d7480d4,
        0x680d1880ceb80cbe80c9180c6480c3780c0b80bde80bb280b8680b5a80b2e80b,
        0x0380ad880aac80a8180a5680a2c80a01809d7809ad80982809598092f8090580,
        0x8dc808b28088980860808378080f807e6807be807958076d807458071d806f68,
        0x06ce806a78068080658806318060b805e4805bd80597805718054a80524804fe,
        0x804d9804b38048e80468804438041e803f9803d4803af8038b80366803428031,
        0xd802f9802d5802b18028e8026a802468022380200801dd801ba8019780174801,
        0x518012f8010c800ea800c8800a58008380061800408001e7fffc7ffdb7ffba7f,
        0xf987ff777ff567ff357ff147fef47fed37feb37fe927fe727fe527fe327fe127,
        0xfdf27fdd27fdb27fd937fd737fd547fd357fd157fcf67fcd77fcb87fc9a7fc7b,
        0x7fc5c7fc3e7fc1f7fc017fbe37fbc57fba77fb897fb6b7fb4d7fb2f7fb127faf,
        0x47fad77faba7fa9c7fa7f7fa627fa457fa287fa0c7f9ef7f9d27f9b67f9997f9,
        0x7d7f9617f9457f9287f90c7f8f17f8d57f8b97f89d7f8827f8667f84b7f82f7f,
        0x8147f7f97f7de7f7c37f7a87f78d7f7727f7587f73d7f7227f7087f6ee7f6d37,
        0xf6b97f69f7f6857f66b7f6517f6377f61d7f6047f5ea7f5d07f5b77f59e7f584,
        0x7f56b7f5527f5397f5207f5077f4ee7f4d57f4bc7f4a47f48b7f4727f45a7f44,
        0x27f4297f4117f3f97f3e17f3c97f3b17f3997f3817f3697f3527f33a7f3227f3,
        0x0b7f2f37f2dc7f2c57f2ae7f2967f27f7f2687f2517f23a7f2247f20d7f1f67f,
        0x1df7f1c97f1b27f19c7f1867f16f7f1597f1437f12d7f1177f1017f0eb7f0d57,
        0xf0bf7f0a97f0937f07e7f0687f0537f03d7f0287f0137effd7efe87efd37efbe,
        0x7efa97ef947ef7f7ef6a7ef557ef417ef2c7ef177ef037eeee7eeda7eec57eeb,
        0x17ee9d7ee897ee747ee607ee4c7ee387ee247ee107edfd7ede97edd57edc17ed,
        0xae7ed9a7ed877ed737ed607ed4d7ed397ed267ed137ed007eced7ecda7ecc77e,
        0xcb47eca17ec8e7ec7c7ec697ec567ec447ec317ec1f7ec0c7ebfa7ebe87ebd57,
        0xebc37ebb17eb9f7eb8d7eb7b7eb697eb577eb457eb337eb217eb107eafe7eaec,
        0x7eadb7eac97eab87eaa67ea957ea847ea737ea617ea507ea3f7ea2e7ea1d7ea0,
        0xc7e9fb7e9ea7e9d97e9c97e9b87e9a77e9967e9867e9757e9657e9547e9447e9,
        0x347e9237e9137e9037e8f37e8e37e8d37e8c37e8b37e8a37e8937e8837e8737e,
        0x8637e8547e8447e8347e8257e8157e8067e7f67e7e77e7d87e7c87e7b97e7aa7,
        0xe79b7e78c7e77d7e76e7e75f7e7507e7417e7327e7237e7147e7067e6f77e6e8,
        0x7e6da7e6cb7e6bd7e6ae7e6a07e6917e6837e6757e6667e6587e64a7e63c7e62,
        0xe7e6207e6127e6047e5f67e5e87e5da7e5cd7e5bf7e5b17e5a37e5967e5887e5,
        0x7b7e56d7e5607e5527e5457e5387e52a7e51d7e5107e5037e4f67e4e97e4dc7e,
        0x4cf7e4c27e4b57e4a87e49b7e48e7e4827e4757e4687e45b7e44f7e4427e4367,
        0xe4297e41d7e4117e4047e3f87e3ec7e3df7e3d37e3c77e3bb7e3af7e3a37e397,
        0x7e38b7e37f7e3737e3677e35b7e3507e3447e3387e32d7e3217e3157e30a7e2f,
        0xe7e2f37e2e87e2dc7e2d17e2c67e2ba7e2af7e2a47e2997e28e7e2837e2787e2,
        0x6d7e2627e2577e24c7e2417e2367e22b7e2217e2167e20b7e2017e1f67e1ec7e,
        0x1e17e1d77e1cc7e1c27e1b87e1ad7e1a37e1997e18f7e1847e17a7e1707e1667,
        0xe15c7e1527e1487e13e7e1347e12b7e1217e1177e10d7e1047e0fa7e0f07e0e7,
        0x7e0dd7e0d47e0ca7e0c17e0b87e0ae7e0a57e09c7e0927e0897e0807e0777e06,
        0xe7e0657e05c7e0537e04a7e0417e0387e02f7e0267e01e7e0157e00c7e0037df,
        0xfb7dff27dfea7dfe17dfd97dfd07dfc87dfbf7dfb77dfaf7dfa77df9e7df967d,
        0xf8e7df867df7e7df767df6e7df667df5e7df567df4e7df467df3e7df377df2f7,
        0xdf277df207df187df107df097df017defa7def27deeb7dee47dedc7ded57dece,
        0x7dec77debf7deb87deb17deaa7dea37de9c7de957de8e7de877de807de7a7de7,
        0x37de6c7de657de5f7de587de517de4b7de447de3e7de377de317de2a7de247de,
        0x1e7de177de117de0b7de057ddff7ddf87ddf27ddec7dde67dde07ddda7ddd47d,
        0xdcf7ddc97ddc37ddbd7ddb77ddb27ddac7dda77dda17dd9b7dd967dd907dd8b7,
        0xdd867dd807dd7b7dd767dd707dd6b7dd667dd617dd5c7dd577dd527dd4d7dd48,
        0x7dd437dd3e7dd397dd347dd2f7dd2a7dd267dd217dd1c7dd187dd137dd0f7dd0,
        0xa7dd067dd017dcfd7dcf97dcf47dcf07dcec7dce87dce37dcdf7dcdb7dcd77dc,
        0xd37dccf7dccb7dcc77dcc37dcbf7dcbc7dcb87dcb47dcb17dcad7dca97dca67d,
        0xca27dc9f7dc9b7dc987dc947dc917dc8e7dc8a7dc877dc847dc817dc7e7dc7a7,
        0xdc777dc747dc717dc6e7dc6c7dc697dc667dc637dc607dc5e7dc5b7dc587dc56,
        0x7dc537dc507dc4e7dc4c7dc497dc477dc447dc427dc407dc3e7dc3b7dc397dc3,
        0x77dc357dc337dc317dc2f7dc2d7dc2b7dc297dc287dc267dc247dc227dc217dc,
        0x1f7dc1e7dc1c7dc1b7dc197dc187dc167dc157dc147dc137dc117dc107dc0f7d,
        0xc0e7dc0d7dc0c7dc0b7dc0a7dc097dc087dc087dc077dc067dc057dc057dc047,
        0xdc047dc037dc037dc027dc027dc017dc017dc017dc017dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ffe86ff486fe286fc686fa186f7486f3e86eff86eb986e6a86e1486db786d5,
        0x386ce886c7786c0086b8486b0386a7d869f386964868d28683d867a486709866,
        0x6b865cb8652986485863e08633986291861e9861408609685fec85f4285e9785,
        0xded85d4285c9885bee85b4585a9c859f48594c858a6857ff8575a856b6856128,
        0x556f854ce8542d8538d852ee85251851b4851198507e84fe584f4d84eb684e20,
        0x84d8b84cf784c6484bd384b4384ab384a25849988490c84881847f88476f846e,
        0x784661845db84557844d484451843d084350842d084252841d584159840dd840,
        0x6383fe983f7183ef983e8283e0d83d9883d2483cb183c3f83bcd83b5d83aed83,
        0xa7e83a10839a383936838cb83860837f68378c83724836bc83655835ef835898,
        0x3524834c08345c833f98339783336832d58327583215831b683158830fb8309e,
        0x8304182fe682f8a82f3082ed682e7c82e2482dcb82d7482d1d82cc682c7082c1,
        0xa82bc682b7182b1d82aca82a7782a24829d38298182930828e08289082840827,
        0xf1827a38275582707826ba8266d82621825d58258a8253f824f4824aa8246082,
        0x417823ce823858233d822f5822ae8226782221821da821958214f8210a820c58,
        0x20818203d81ff981fb681f7381f3181eee81eac81e6b81e2a81de981da881d68,
        0x81d2881ce881ca981c6a81c2c81bed81baf81b7181b3481af781aba81a7d81a4,
        0x181a05819ca8198e8195381918818de818a3818698182f817f6817bd81784817,
        0x4b81713816db816a38166b81633815fc815c58158f8155881522814ec814b681,
        0x4818144c81417813e2813ad813798134581311812dd812aa8127781244812118,
        0x11de811ac8117a8114881116810e5810b381082810518102080ff080fc080f8f,
        0x80f6080f3080f0080ed180ea280e7380e4480e1580de780db980d8b80d5d80d2,
        0xf80d0280cd480ca780c7a80c4d80c2180bf480bc880b9c80b7080b4480b1980a,
        0xed80ac280a9780a6c80a4180a16809ec809c2809978096d809448091a808f080,
        0x8c78089e808758084c80823807fa807d2807aa8078180759807318070a806e28,
        0x06bb806938066c806458061e805f7805d1805aa805848055d8053780511804ec,
        0x804c6804a08047b80455804308040b803e6803c18039d8037880354803308030,
        0xb802e7802c3802a08027c802588023580211801ee801cb801a88018580162801,
        0x408011d800fb800d9800b68009480072800518002f8000d7ffec7ffca7ffa97f,
        0xf887ff677ff467ff257ff047fee37fec37fea27fe827fe627fe427fe227fe027,
        0xfde27fdc27fda27fd837fd647fd447fd257fd067fce77fcc87fca97fc8a7fc6c,
        0x7fc4d7fc2f7fc107fbf27fbd47fbb67fb987fb7a7fb5c7fb3e7fb217fb037fae,
        0x67fac87faab7fa8e7fa717fa547fa377fa1a7f9fd7f9e17f9c47f9a87f98b7f9,
        0x6f7f9537f9377f91a7f8fe7f8e37f8c77f8ab7f88f7f8747f8587f83d7f8227f,
        0x8077f7eb7f7d07f7b57f79a7f7807f7657f74a7f7307f7157f6fb7f6e07f6c67,
        0xf6ac7f6927f6787f65e7f6447f62a7f6107f5f77f5dd7f5c47f5aa7f5917f578,
        0x7f55e7f5457f52c7f5137f4fa7f4e17f4c97f4b07f4977f47f7f4667f44e7f43,
        0x57f41d7f4057f3ed7f3d57f3bd7f3a57f38d7f3757f35d7f3467f32e7f3177f2,
        0xff7f2e87f2d07f2b97f2a27f28b7f2747f25d7f2467f22f7f2187f2017f1eb7f,
        0x1d47f1be7f1a77f1917f17a7f1647f14e7f1387f1227f10c7f0f67f0e07f0ca7,
        0xf0b47f09e7f0897f0737f05e7f0487f0337f01d7f0087eff37efde7efc87efb3,
        0x7ef9e7ef897ef757ef607ef4b7ef367ef227ef0d7eef87eee47eed07eebb7eea,
        0x77ee937ee7e7ee6a7ee567ee427ee2e7ee1a7ee067edf37eddf7edcb7edb87ed,
        0xa47ed917ed7d7ed6a7ed567ed437ed307ed1d7ed097ecf67ece37ecd07ecbd7e,
        0xcab7ec987ec857ec727ec607ec4d7ec3a7ec287ec157ec037ebf17ebde7ebcc7,
        0xebba7eba87eb967eb847eb727eb607eb4e7eb3c7eb2a7eb197eb077eaf57eae4,
        0x7ead27eac17eaaf7ea9e7ea8c7ea7b7ea6a7ea597ea487ea367ea257ea147ea0,
        0x37e9f37e9e27e9d17e9c07e9af7e99f7e98e7e97e7e96d7e95d7e94c7e93c7e9,
        0x2c7e91b7e90b7e8fb7e8eb7e8db7e8cb7e8bb7e8ab7e89b7e88b7e87b7e86b7e,
        0x85b7e84c7e83c7e82d7e81d7e80e7e7fe7e7ef7e7df7e7d07e7c17e7b17e7a27,
        0xe7937e7847e7757e7667e7577e7487e7397e72a7e71c7e70d7e6fe7e6f07e6e1,
        0x7e6d27e6c47e6b57e6a77e6997e68a7e67c7e66e7e65f7e6517e6437e6357e62,
        0x77e6197e60b7e5fd7e5ef7e5e17e5d37e5c67e5b87e5aa7e59d7e58f7e5827e5,
        0x747e5677e5597e54c7e53e7e5317e5247e5177e5097e4fc7e4ef7e4e27e4d57e,
        0x4c87e4bb7e4ae7e4a17e4957e4887e47b7e46e7e4627e4557e4497e43c7e4307,
        0xe4237e4177e40a7e3fe7e3f27e3e67e3d97e3cd7e3c17e3b57e3a97e39d7e391,
        0x7e3857e3797e36d7e3617e3567e34a7e33e7e3327e3277e31b7e3107e3047e2f,
        0x97e2ed7e2e27e2d77e2cb7e2c07e2b57e2aa7e29e7e2937e2887e27d7e2727e2,
        0x677e25c7e2517e2467e23c7e2317e2267e21b7e2117e2067e1fb7e1f17e1e67e,
        0x1dc7e1d17e1c77e1bd7e1b27e1a87e19e7e1947e1897e17f7e1757e16b7e1617,
        0xe1577e14d7e1437e1397e12f7e1267e11c7e1127e1087e0ff7e0f57e0ec7e0e2,
        0x7e0d97e0cf7e0c67e0bc7e0b37e0a97e0a07e0977e08e7e0857e07b7e0727e06,
        0x97e0607e0577e04e7e0457e03c7e0347e02b7e0227e0197e0107e0087dfff7df,
        0xf77dfee7dfe57dfdd7dfd47dfcc7dfc47dfbb7dfb37dfab7dfa27df9a7df927d,
        0xf8a7df827df7a7df727df6a7df627df5a7df527df4a7df427df3b7df337df2b7,
        0xdf237df1c7df147df0d7df057defe7def67deef7dee77dee07ded97ded17deca,
        0x7dec37debc7deb57deae7dea77dea07de997de927de8b7de847de7d7de767de6,
        0xf7de697de627de5b7de557de4e7de477de417de3a7de347de2e7de277de217de,
        0x1a7de147de0e7de087de027ddfb7ddf57ddef7dde97dde37dddd7ddd77ddd27d,
        0xdcc7ddc67ddc07ddba7ddb57ddaf7dda97dda47dd9e7dd997dd937dd8e7dd887,
        0xdd837dd7e7dd787dd737dd6e7dd697dd637dd5e7dd597dd547dd4f7dd4a7dd45,
        0x7dd407dd3b7dd367dd327dd2d7dd287dd237dd1f7dd1a7dd167dd117dd0c7dd0,
        0x87dd047dcff7dcfb7dcf67dcf27dcee7dcea7dce57dce17dcdd7dcd97dcd57dc,
        0xd17dccd7dcc97dcc57dcc17dcbe7dcba7dcb67dcb27dcaf7dcab7dca77dca47d,
        0xca07dc9d7dc997dc967dc937dc8f7dc8c7dc897dc857dc827dc7f7dc7c7dc797,
        0xdc767dc737dc707dc6d7dc6a7dc677dc647dc627dc5f7dc5c7dc5a7dc577dc54,
        0x7dc527dc4f7dc4d7dc4a7dc487dc467dc437dc417dc3f7dc3d7dc3a7dc387dc3,
        0x67dc347dc327dc307dc2e7dc2c7dc2a7dc297dc277dc257dc237dc227dc207dc,
        0x1e7dc1d7dc1b7dc1a7dc197dc177dc167dc147dc137dc127dc117dc107dc0f7d,
        0xc0d7dc0c7dc0b7dc0b7dc0a7dc097dc087dc077dc067dc067dc057dc047dc047,
        0xdc037dc037dc027dc027dc027dc017dc017dc017dc007dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 215 252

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
        checkHeight grid (reachTick 215 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 215 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 215 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P252
