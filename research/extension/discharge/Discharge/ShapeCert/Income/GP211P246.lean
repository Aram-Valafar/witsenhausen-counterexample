import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857fd857f3857e4857ce857b185790857678573985706856cd8568e8564,
        0xa85602855b4855618550b854af85450853ed853868531c852af8523e851ca851,
        0x54850db8506084fe384f6384ee284e5f84ddb84d5584cce84c4584bbc84b3284,
        0xaa784a1c849908490384876847e98475c846ce84641845b484526844998440c8,
        0x437f842f284266841da8414f840c48403a83fb083f2683e9e83e1583d8e83d07,
        0x83c8083bfb83b7683af283a6e839eb83969838e883867837e783768836e98366,
        0xc835ef83573834f78347d834038338a833128329a83223831ad83138830c3830,
        0x5082fdc82f6a82ef982e8882e1882da882d3a82ccc82c5f82bf282b8682b1b82,
        0xab182a47829de829768290e828a782840827db8277682711826ad8264a825e88,
        0x258682524824c48246482404823a582347822e98228c82230821d4821788211d,
        0x820c3820698201081fb781f5f81f0781eb081e5a81e0381dae81d5981d0481cb,
        0x081c5c81c0981bb781b6581b1381ac281a7181a20819d18198181932818e4818,
        0x9681848817fb817ae8176181715816ca8167f81634815ea815a0815568150d81,
        0x4c48147c81434813ec813a58135e81318812d18128c8124681201811bc811788,
        0x1134810f0810ad8106a8102780fe580fa380f6180f2080edf80e9e80e5e80e1d,
        0x80dde80d9e80d5f80d2080ce180ca380c6580c2880bea80bad80b7080b3480af,
        0x780abb80a8080a4480a09809ce80994809598091f808e5808ac8087280839808,
        0x00807c8807908075880720806e8806b18067a806438060c805d6805a08056a80,
        0x534804ff804ca80495804608042b803f7803c38038f8035b80328802f5802c28,
        0x028f8025c8022a801f8801c680194801628013180100800cf8009e8006d8003d,
        0x8000d7ffdd7ffad7ff7d7ff4e7ff1e7feef7fec07fe927fe637fe357fe077fdd,
        0x97fdab7fd7d7fd507fd237fcf57fcc87fc9c7fc6f7fc437fc167fbea7fbbe7fb,
        0x927fb677fb3b7fb107fae57faba7fa8f7fa657fa3a7fa107f9e57f9bb7f9927f,
        0x9687f93e7f9157f8ec7f8c27f8997f8717f8487f81f7f7f77f7cf7f7a67f77f7,
        0xf7577f72f7f7077f6e07f6b97f6927f66b7f6447f61d7f5f67f5d07f5a97f583,
        0x7f55d7f5377f5117f4ec7f4c67f4a17f47b7f4567f4317f40c7f3e77f3c37f39,
        0xe7f37a7f3557f3317f30d7f2e97f2c57f2a27f27e7f25b7f2377f2147f1f17f1,
        0xce7f1ab7f1887f1667f1437f1217f0fe7f0dc7f0ba7f0987f0767f0547f0337f,
        0x0117efef7efce7efad7ef8c7ef6b7ef4a7ef297ef087eee87eec77eea77ee867,
        0xee667ee467ee267ee067ede67edc77eda77ed877ed687ed497ed2a7ed0a7eceb,
        0x7eccc7ecae7ec8f7ec707ec527ec337ec157ebf77ebd87ebba7eb9c7eb7e7eb6,
        0x17eb437eb257eb087eaea7eacd7eab07ea927ea757ea587ea3b7ea1f7ea027e9,
        0xe57e9c97e9ac7e9907e9737e9577e93b7e91f7e9037e8e77e8cb7e8b07e8947e,
        0x8787e85d7e8417e8267e80b7e7f07e7d57e7ba7e79f7e7847e7697e74e7e7347,
        0xe7197e6ff7e6e47e6ca7e6b07e6967e67b7e6617e6487e62e7e6147e5fa7e5e1,
        0x7e5c77e5ae7e5947e57b7e5627e5487e52f7e5167e4fd7e4e47e4cb7e4b37e49,
        0xa7e4817e4697e4507e4387e4207e4077e3ef7e3d77e3bf7e3a77e38f7e3777e3,
        0x5f7e3487e3307e3187e3017e2e97e2d27e2bb7e2a47e28c7e2757e25e7e2477e,
        0x2307e2197e2037e1ec7e1d57e1bf7e1a87e1927e17b7e1657e14f7e1387e1227,
        0xe10c7e0f67e0e07e0ca7e0b47e09e7e0897e0737e05d7e0487e0327e01d7e008,
        0x7dff27dfdd7dfc87dfb37df9e7df897df747df5f7df4a7df357df207df0c7def,
        0x77dee37dece7deba7dea57de917de7d7de697de547de407de2c7de187de047dd,
        0xf17dddd7ddc97ddb57dda27dd8e7dd7a7dd677dd547dd407dd2d7dd1a7dd067d,
        0xcf37dce07dccd7dcba7dca77dc947dc817dc6f7dc5c7dc497dc377dc247dc117,
        0xdbff7dbed7dbda7dbc87dbb67dba37db917db7f7db6d7db5b7db497db377db25,
        0x7db147db027daf07dade7dacd7dabb7daaa7da987da877da767da647da537da4,
        0x27da317da207da0e7d9fd7d9ec7d9dc7d9cb7d9ba7d9a97d9987d9887d9777d9,
        0x667d9567d9457d9357d9257d9147d9047d8f47d8e47d8d37d8c37d8b37d8a37d,
        0x8937d8837d8737d8647d8547d8447d8347d8257d8157d8057d7f67d7e77d7d77,
        0xd7c87d7b87d7a97d79a7d78b7d77b7d76c7d75d7d74e7d73f7d7307d7217d713,
        0x7d7047d6f57d6e67d6d87d6c97d6ba7d6ac7d69d7d68f7d6817d6727d6647d65,
        0x67d6477d6397d62b7d61d7d60f7d6017d5f37d5e57d5d77d5c97d5bb7d5ae7d5,
        0xa07d5927d5847d5777d5697d55c7d54e7d5417d5337d5267d5197d50c7d4fe7d,
        0x4f17d4e47d4d77d4ca7d4bd7d4b07d4a37d4967d4897d47c7d4707d4637d4567,
        0xd4497d43d7d4307d4247d4177d40b7d3fe7d3f27d3e67d3d97d3cd7d3c17d3b5,
        0x7d3a97d39c7d3907d3847d3787d36c7d3617d3557d3497d33d7d3317d3267d31,
        0xa7d30e7d3037d2f77d2ec7d2e07d2d57d2ca7d2be7d2b37d2a87d29c7d2917d2,
        0x867d27b7d2707d2657d25a7d24f7d2447d2397d22e7d2237d2197d20e7d2037d,
        0x1f87d1ee7d1e37d1d97d1ce7d1c47d1b97d1af7d1a57d19a7d1907d1867d17c7,
        0xd1717d1677d15d7d1537d1497d13f7d1357d12b7d1217d1187d10e7d1047d0fa,
        0x7d0f17d0e77d0dd7d0d47d0ca7d0c17d0b77d0ae7d0a57d09b7d0927d0897d07,
        0xf7d0767d06d7d0647d05b7d0527d0497d0407d0377d02e7d0257d01c7d0137d0,
        0x0b7d0027cff97cff17cfe87cfdf7cfd77cfce7cfc67cfbe7cfb57cfad7cfa47c,
        0xf9c7cf947cf8c7cf847cf7b7cf737cf6b7cf637cf5b7cf537cf4b7cf447cf3c7,
        0xcf347cf2c7cf247cf1d7cf157cf0d7cf067cefe7cef77ceef7cee87cee07ced9,
        0x7ced27ceca7cec37cebc7ceb57ceae7cea67ce9f7ce987ce917ce8a7ce837ce7,
        0xd7ce767ce6f7ce687ce617ce5b7ce547ce4d7ce477ce407ce3a7ce337ce2d7ce,
        0x267ce207ce197ce137ce0d7ce077ce007cdfa7cdf47cdee7cde87cde27cddc7c,
        0xdd67cdd07cdca7cdc47cdbe7cdb97cdb37cdad7cda77cda27cd9c7cd977cd917,
        0xcd8c7cd867cd817cd7b7cd767cd717cd6c7cd667cd617cd5c7cd577cd527cd4d,
        0x7cd487cd437cd3e7cd397cd347cd2f7cd2a7cd267cd217cd1c7cd187cd137cd0,
        0xe7cd0a7cd057cd017ccfd7ccf87ccf47ccef7cceb7cce77cce37ccdf7ccda7cc,
        0xd67ccd27ccce7ccca7ccc67ccc37ccbf7ccbb7ccb77ccb37ccb07ccac7cca87c,
        0xca57cca17cc9e7cc9a7cc977cc937cc907cc8c7cc897cc867cc837cc807cc7c7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc677cc657cc627cc5f7cc5c7cc5a7cc57,
        0x7cc547cc527cc4f7cc4d7cc4a7cc487cc457cc437cc417cc3f7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc267cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fe857f8857eb857d9857bf857a08577b8575085720856e9856ad8566c8562,
        0x6855db8558b85536854dd854808541f853ba85351852e585276852048518f851,
        0x178509d8502184fa384f2284ea084e1c84d9784d1184c8984c0084b7784aec84,
        0xa61849d584949848bc8482f847a28471584687845fa8456c844df84452843c58,
        0x4338842ac8422084194841098407f83ff483f6b83ee283e5983dd183d4a83cc3,
        0x83c3d83bb883b3383aaf83a2c839aa83928838a783827837a783728836aa8362,
        0xd835b183535834ba83440833c68334d832d58325e831e883172830fd83089830,
        0x1682fa382f3182ec082e4f82de082d7182d0282c9582c2882bbc82b5082ae682,
        0xa7c82a12829a982941828da828738280d827a882743826df8267c82619825b78,
        0x2555824f48249482434823d58237682318822bb8225e82201821a68214b820f0,
        0x820968203c81fe381f8b81f3381edc81e8581e2e81dd981d8381d2e81cda81c8,
        0x681c3381be081b8d81b3c81aea81a9981a48819f8819a98195a8190b818bd818,
        0x6f81821817d4817888173b816f0816a4816598160f815c58157b81531814e881,
        0x4a08145881410813c8813818133b812f4812ae8126981223811df8119a811568,
        0x1112810ce8108b810488100680fc480f8280f4080eff80ebe80e7e80e3d80dfd,
        0x80dbe80d7e80d3f80d0180cc280c8480c4680c0980bcb80b8f80b5280b1580ad,
        0x980a9d80a6280a27809ec809b1809768093c80902808c88088f808568081d807,
        0xe4807ac807748073c80704806cc806958065e80628805f1805bb805858054f80,
        0x51a804e4804af8047a8044680411803dd803a980375803428030e802db802a88,
        0x02758024380211801df801ad8017b8014a80118800e7800b6800868005580025,
        0x7fff57ffc57ff957ff657ff367ff077fed87fea97fe7a7fe4c7fe1e7fdf07fdc,
        0x27fd947fd667fd397fd0c7fcdf7fcb27fc857fc597fc2c7fc007fbd47fba87fb,
        0x7d7fb517fb267fafb7facf7faa57fa7a7fa4f7fa257f9fb7f9d07f9a67f97d7f,
        0x9537f9297f9007f8d77f8ae7f8857f85c7f8347f80b7f7e37f7bb7f7927f76b7,
        0xf7437f71b7f6f47f6cc7f6a57f67e7f6577f6307f60a7f5e37f5bd7f5967f570,
        0x7f54a7f5247f4ff7f4d97f4b37f48e7f4697f4447f41f7f3fa7f3d57f3b17f38,
        0xc7f3687f3437f31f7f2fb7f2d77f2b47f2907f26c7f2497f2267f2027f1df7f1,
        0xbc7f19a7f1777f1547f1327f10f7f0ed7f0cb7f0a97f0877f0657f0437f0227f,
        0x0007efdf7efbd7ef9c7ef7b7ef5a7ef397ef197eef87eed77eeb77ee967ee767,
        0xee567ee367ee167edf67edd67edb77ed977ed787ed587ed397ed1a7ecfb7ecdc,
        0x7ecbd7ec9e7ec807ec617ec427ec247ec067ebe87ebc97ebab7eb8d7eb707eb5,
        0x27eb347eb177eaf97eadc7eabe7eaa17ea847ea677ea4a7ea2d7ea107e9f47e9,
        0xd77e9ba7e99e7e9827e9657e9497e92d7e9117e8f57e8d97e8bd7e8a27e8867e,
        0x86b7e84f7e8347e8187e7fd7e7e27e7c77e7ac7e7917e7767e75c7e7417e7267,
        0xe70c7e6f17e6d77e6bd7e6a37e6897e66e7e6547e63b7e6217e6077e5ed7e5d4,
        0x7e5ba7e5a17e5877e56e7e5557e53c7e5237e50a7e4f17e4d87e4bf7e4a67e48,
        0xe7e4757e45d7e4447e42c7e4147e3fb7e3e37e3cb7e3b37e39b7e3837e36b7e3,
        0x547e33c7e3247e30d7e2f57e2de7e2c67e2af7e2987e2817e26a7e2537e23c7e,
        0x2257e20e7e1f77e1e17e1ca7e1b37e19d7e1867e1707e15a7e1437e12d7e1177,
        0xe1017e0eb7e0d57e0bf7e0a97e0947e07e7e0687e0537e03d7e0287e0127dffd,
        0x7dfe87dfd27dfbd7dfa87df937df7e7df697df547df407df2b7df167df017dee,
        0xd7ded87dec47deb07de9b7de877de737de5e7de4a7de367de227de0e7ddfa7dd,
        0xe77ddd37ddbf7ddab7dd987dd847dd717dd5d7dd4a7dd377dd237dd107dcfd7d,
        0xcea7dcd77dcc47dcb17dc9e7dc8b7dc787dc657dc537dc407dc2d7dc1b7dc087,
        0xdbf67dbe37dbd17dbbf7dbad7db9a7db887db767db647db527db407db2e7db1c,
        0x7db0b7daf97dae77dad67dac47dab37daa17da907da7e7da6d7da5c7da4a7da3,
        0x97da287da177da067d9f57d9e47d9d37d9c27d9b17d9a17d9907d97f7d96f7d9,
        0x5e7d94e7d93d7d92d7d91c7d90c7d8fc7d8ec7d8db7d8cb7d8bb7d8ab7d89b7d,
        0x88b7d87b7d86b7d85c7d84c7d83c7d82c7d81d7d80d7d7fe7d7ee7d7df7d7cf7,
        0xd7c07d7b17d7a17d7927d7837d7747d7657d7567d7477d7387d7297d71a7d70b,
        0x7d6fc7d6ee7d6df7d6d07d6c27d6b37d6a57d6967d6887d6797d66b7d65d7d64,
        0xe7d6407d6327d6247d6167d6087d5fa7d5ec7d5de7d5d07d5c27d5b47d5a77d5,
        0x997d58b7d57e7d5707d5637d5557d5487d53a7d52d7d51f7d5127d5057d4f87d,
        0x4eb7d4dd7d4d07d4c37d4b67d4a97d49c7d4907d4837d4767d4697d45c7d4507,
        0xd4437d4377d42a7d41d7d4117d4057d3f87d3ec7d3df7d3d37d3c77d3bb7d3af,
        0x7d3a37d3967d38a7d37e7d3727d3677d35b7d34f7d3437d3377d32c7d3207d31,
        0x47d3097d2fd7d2f27d2e67d2db7d2cf7d2c47d2b97d2ad7d2a27d2977d28c7d2,
        0x807d2757d26a7d25f7d2547d2497d23e7d2347d2297d21e7d2137d2087d1fe7d,
        0x1f37d1e97d1de7d1d37d1c97d1bf7d1b47d1aa7d19f7d1957d18b7d1817d1767,
        0xd16c7d1627d1587d14e7d1447d13a7d1307d1267d11c7d1137d1097d0ff7d0f5,
        0x7d0ec7d0e27d0d97d0cf7d0c67d0bc7d0b37d0a97d0a07d0977d08d7d0847d07,
        0xb7d0727d0687d05f7d0567d04d7d0447d03b7d0327d02a7d0217d0187d00f7d0,
        0x067cffe7cff57cfec7cfe47cfdb7cfd37cfca7cfc27cfb97cfb17cfa97cfa07c,
        0xf987cf907cf887cf807cf777cf6f7cf677cf5f7cf577cf4f7cf477cf407cf387,
        0xcf307cf287cf217cf197cf117cf0a7cf027cefb7cef37ceec7cee47cedd7ced5,
        0x7cece7cec77cec07ceb87ceb17ceaa7cea37ce9c7ce957ce8e7ce877ce807ce7,
        0x97ce727ce6b7ce657ce5e7ce577ce517ce4a7ce437ce3d7ce367ce307ce297ce,
        0x237ce1d7ce167ce107ce0a7ce037cdfd7cdf77cdf17cdeb7cde57cddf7cdd97c,
        0xdd37cdcd7cdc77cdc17cdbb7cdb67cdb07cdaa7cda57cd9f7cd997cd947cd8e7,
        0xcd897cd847cd7e7cd797cd737cd6e7cd697cd647cd5f7cd597cd547cd4f7cd4a,
        0x7cd457cd407cd3b7cd367cd327cd2d7cd287cd237cd1f7cd1a7cd157cd117cd0,
        0xc7cd087cd037ccff7ccfa7ccf67ccf27cced7cce97cce57cce17ccdd7ccd87cc,
        0xd47ccd07cccc7ccc87ccc47ccc17ccbd7ccb97ccb57ccb17ccae7ccaa7cca67c,
        0xca37cc9f7cc9c7cc987cc957cc927cc8e7cc8b7cc887cc847cc817cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc607cc5e7cc5b7cc587cc56,
        0x7cc537cc507cc4e7cc4b7cc497cc477cc447cc427cc407cc3d7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc177cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 246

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
        checkHeight grid (reachTick 211 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P246
