import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867fa867e8867cb867a28676e86730866e68669386635865cf8655f864e,
        0x786467863e086351862bd8622386183860df8603685f8985ed985e2585d6f85c,
        0xb685bfc85b3f85a82859c2859028584285781856c0855ff8553d8547c853bc85,
        0x2fc8523d8517e850c08500384f4884e8d84dd384d1b84c6384bad84af984a458,
        0x4993848e28483384785846d88462d84583844db844348438f842ea84248841a6,
        0x841078406883fcb83f2f83e9583dfc83d6483cce83c3983ba583b1383a82839f,
        0x283963838d68384a837bf83735836ad836258359f8351a834968341383391833,
        0x11832918321383195831198309d8302382fa982f3182eb982e4382dcd82d5882,
        0xce582c7282c0082b8f82b1e82aaf82a41829d382966828fa8288f82824827bb8,
        0x2752826ea826828261c825b682550824ec8248882425823c38236182300822a0,
        0x82240821e18218382125820c88206c8201081fb581f5a81f0081ea681e4d81df,
        0x581d9d81d4681cf081c9981c4481bef81b9a81b4681af381aa081a4e819fc819,
        0xaa8195981909818b9818698181a817cc8177e81730816e3816968164a815fe81,
        0x5b2815678151d814d2814898143f813f6813ae813668131e812d68128f812498,
        0x1203811bd8117781132810ed810a9810658102180fde80f9b80f5880f1680ed4,
        0x80e9380e5180e1080dd080d8f80d4f80d1080cd080c9180c5380c1480bd680b9,
        0x880b5b80b1e80ae180aa480a6880a2c809f0809b5809798093e80904808c9808,
        0x8f808558081c807e3807aa807718073880700806c8806908065980621805ea80,
        0x5b48057d8054780511804db804a5804708043b80406803d18039d80369803358,
        0x0301802cd8029a802678023480201801cf8019d8016b8013980107800d6800a4,
        0x8007380043800127ffe27ffb17ff817ff517ff227fef27fec37fe947fe657fe3,
        0x67fe087fdd97fdab7fd7d7fd4f7fd227fcf47fcc77fc9a7fc6d7fc407fc147fb,
        0xe77fbbb7fb8f7fb637fb377fb0c7fae07fab57fa8a7fa5f7fa347fa0a7f9df7f,
        0x9b57f98b7f9617f9377f90d7f8e47f8ba7f8917f8687f83f7f8167f7ee7f7c57,
        0xf79d7f7757f74d7f7257f6fd7f6d57f6ae7f6877f65f7f6387f6117f5eb7f5c4,
        0x7f59e7f5777f5517f52b7f5057f4df7f4b97f4947f46e7f4497f4247f3ff7f3d,
        0xa7f3b57f3907f36b7f3477f3237f2fe7f2da7f2b67f2937f26f7f24b7f2287f2,
        0x047f1e17f1be7f19b7f1787f1557f1337f1107f0ee7f0cb7f0a97f0877f0657f,
        0x0437f0217f0007efde7efbd7ef9b7ef7a7ef597ef387ef177eef67eed57eeb57,
        0xee947ee747ee547ee337ee137edf37edd37edb47ed947ed747ed557ed367ed16,
        0x7ecf77ecd87ecb97ec9a7ec7b7ec5d7ec3e7ec1f7ec017ebe37ebc47eba67eb8,
        0x87eb6a7eb4c7eb2f7eb117eaf37ead67eab87ea9b7ea7e7ea617ea447ea277ea,
        0x0a7e9ed7e9d07e9b47e9977e97b7e95e7e9427e9267e90a7e8ee7e8d27e8b67e,
        0x89a7e87e7e8637e8477e82c7e8107e7f57e7da7e7bf7e7a47e7897e76e7e7537,
        0xe7387e71e7e7037e6e97e6ce7e6b47e69a7e6807e6657e64b7e6317e6187e5fe,
        0x7e5e47e5ca7e5b17e5977e57e7e5657e54b7e5327e5197e5007e4e77e4ce7e4b,
        0x57e49c7e4847e46b7e4527e43a7e4227e4097e3f17e3d97e3c17e3a87e3907e3,
        0x797e3617e3497e3317e31a7e3027e2ea7e2d37e2bc7e2a47e28d7e2767e25f7e,
        0x2487e2317e21a7e2037e1ec7e1d57e1bf7e1a87e1917e17b7e1657e14e7e1387,
        0xe1227e10b7e0f57e0df7e0c97e0b37e09e7e0887e0727e05c7e0477e0317e01c,
        0x7e0067dff17dfdc7dfc67dfb17df9c7df877df727df5d7df487df337df1f7df0,
        0xa7def57dee17decc7deb87dea37de8f7de7b7de667de527de3e7de2a7de167de,
        0x027ddee7ddda7ddc67ddb37dd9f7dd8b7dd787dd647dd517dd3d7dd2a7dd177d,
        0xd037dcf07dcdd7dcca7dcb77dca47dc917dc7e7dc6b7dc597dc467dc337dc217,
        0xdc0e7dbfb7dbe97dbd77dbc47dbb27dba07db8e7db7b7db697db577db457db33,
        0x7db217db107dafe7daec7dada7dac97dab77daa67da947da837da717da607da4,
        0xf7da3d7da2c7da1b7da0a7d9f97d9e87d9d77d9c67d9b57d9a57d9947d9837d9,
        0x727d9627d9517d9417d9307d9207d9107d8ff7d8ef7d8df7d8ce7d8be7d8ae7d,
        0x89e7d88e7d87e7d86e7d85f7d84f7d83f7d82f7d8207d8107d8007d7f17d7e17,
        0xd7d27d7c27d7b37d7a47d7957d7857d7767d7677d7587d7497d73a7d72b7d71c,
        0x7d70d7d6fe7d6f07d6e17d6d27d6c47d6b57d6a67d6987d6897d67b7d66d7d65,
        0xe7d6507d6427d6347d6257d6177d6097d5fb7d5ed7d5df7d5d17d5c37d5b67d5,
        0xa87d59a7d58c7d57f7d5717d5647d5567d5497d53b7d52e7d5207d5137d5067d,
        0x4f97d4eb7d4de7d4d17d4c47d4b77d4aa7d49d7d4907d4837d4767d46a7d45d7,
        0xd4507d4447d4377d42a7d41e7d4117d4057d3f87d3ec7d3e07d3d37d3c77d3bb,
        0x7d3af7d3a37d3977d38a7d37e7d3727d3677d35b7d34f7d3437d3377d32b7d32,
        0x07d3147d3087d2fd7d2f17d2e67d2da7d2cf7d2c37d2b87d2ad7d2a27d2967d2,
        0x8b7d2807d2757d26a7d25f7d2547d2497d23e7d2337d2287d21d7d2137d2087d,
        0x1fd7d1f27d1e87d1dd7d1d37d1c87d1be7d1b37d1a97d19f7d1947d18a7d1807,
        0xd1767d16b7d1617d1577d14d7d1437d1397d12f7d1257d11b7d1127d1087d0fe,
        0x7d0f47d0eb7d0e17d0d87d0ce7d0c47d0bb7d0b17d0a87d09f7d0957d08c7d08,
        0x37d07a7d0707d0677d05e7d0557d04c7d0437d03a7d0317d0287d01f7d0177d0,
        0x0e7d0057cffc7cff47cfeb7cfe27cfda7cfd17cfc97cfc07cfb87cfb07cfa77c,
        0xf9f7cf977cf8e7cf867cf7e7cf767cf6e7cf667cf5e7cf567cf4e7cf467cf3e7,
        0xcf367cf2e7cf277cf1f7cf177cf107cf087cf007cef97cef17ceea7cee37cedb,
        0x7ced47cecc7cec57cebe7ceb77ceb07cea87cea17ce9a7ce937ce8c7ce857ce7,
        0xe7ce777ce717ce6a7ce637ce5c7ce567ce4f7ce487ce427ce3b7ce357ce2e7ce,
        0x287ce217ce1b7ce157ce0e7ce087ce027cdfc7cdf57cdef7cde97cde37cddd7c,
        0xdd77cdd17cdcb7cdc57cdc07cdba7cdb47cdae7cda97cda37cd9d7cd987cd927,
        0xcd8d7cd877cd827cd7d7cd777cd727cd6d7cd677cd627cd5d7cd587cd537cd4e,
        0x7cd497cd447cd3f7cd3a7cd357cd307cd2b7cd267cd227cd1d7cd187cd147cd0,
        0xf7cd0b7cd067cd027ccfd7ccf97ccf47ccf07ccec7cce87cce37ccdf7ccdb7cc,
        0xd77ccd37cccf7cccb7ccc77ccc37ccbf7ccbb7ccb87ccb47ccb07ccac7cca97c,
        0xca57cca27cc9e7cc9b7cc977cc947cc907cc8d7cc8a7cc867cc837cc807cc7d7,
        0xcc7a7cc777cc737cc707cc6e7cc6b7cc687cc657cc627cc5f7cc5d7cc5a7cc57,
        0x7cc557cc527cc4f7cc4d7cc4a7cc487cc467cc437cc417cc3f7cc3d7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc277cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc167cc147cc137cc127cc117cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867fd867f1867da867b7867888674f8670b866bc86664866028659686523864a,
        0x78642386398863078626f861d3861318608a85fdf85f3085e7f85dca85d1285c,
        0x5885b9d85ae085a2185962858a1857e1857208565f8559d854dc8541c8535b85,
        0x29c851dd8511f8506184fa584eea84e2f84d7684cbe84c0884b5284a9e849eb8,
        0x493a8488a847db8472e84682845d88452e84487843e18433c84299841f784156,
        0x840b78401983f7d83ee283e4883db083d1983c8383bef83b5c83aca83a3a839a,
        0xa8391c83890838048377a836f183669835e28355c834d883454833d283351832,
        0xd183252831d483157830db8306082fe682f6d82ef582e7e82e0882d9382d1e82,
        0xcab82c3982bc782b5682ae682a7882a098299c82930828c482859827ef827868,
        0x271d826b68264f825e8825838251e824ba82457823f48239282331822d082270,
        0x82211821b282154820f78209a8203e81fe281f8781f2d81ed381e7a81e2181dc,
        0x981d7281d1b81cc481c6f81c1981bc481b7081b1d81ac981a7781a24819d3819,
        0x8281931818e18189181842817f3817a48175781709816bc8167081623815d881,
        0x58d81542814f7814ad814648141b813d28138a81342812fa812b38126c812268,
        0x11e08119a8115581110810cb81087810438100080fbc80f7a80f3780ef580eb3,
        0x80e7280e3180df080daf80d6f80d3080cf080cb180c7280c3380bf580bb780b7,
        0xa80b3c80aff80ac280a8680a4a80a0e809d2809978095c80921808e7808ac808,
        0x7280839807ff807c68078d807548071c806e4806ac806748063d80606805cf80,
        0x598805628052c804f6804c08048b8045580420803ec803b7803838034f8031b8,
        0x02e7802b4802808024d8021b801e8801b6801848015280120800ee800bd8008c,
        0x8005b8002a7fffa7ffc97ff997ff697ff3a7ff0a7fedb7feab7fe7c7fe4e7fe1,
        0xf7fdf17fdc27fd947fd667fd397fd0b7fcde7fcb07fc837fc577fc2a7fbfd7fb,
        0xd17fba57fb797fb4d7fb217faf67facb7fa9f7fa747fa4a7fa1f7f9f47f9ca7f,
        0x9a07f9767f94c7f9227f8f97f8cf7f8a67f87d7f8547f82b7f8027f7da7f7b17,
        0xf7897f7617f7397f7117f6e97f6c27f69a7f6737f64c7f6257f5fe7f5d77f5b1,
        0x7f58a7f5647f53e7f5187f4f27f4cc7f4a67f4817f45b7f4367f4117f3ec7f3c,
        0x77f3a27f37e7f3597f3357f3117f2ec7f2c87f2a47f2817f25d7f2397f2167f1,
        0xf37f1d07f1ac7f1897f1677f1447f1217f0ff7f0dc7f0ba7f0987f0767f0547f,
        0x0327f0107efef7efcd7efac7ef8b7ef697ef487ef277ef067eee67eec57eea57,
        0xee847ee647ee437ee237ee037ede37edc47eda47ed847ed657ed457ed267ed07,
        0x7ece77ecc87eca97ec8b7ec6c7ec4d7ec2f7ec107ebf27ebd37ebb57eb977eb7,
        0x97eb5b7eb3d7eb207eb027eae57eac77eaaa7ea8c7ea6f7ea527ea357ea187e9,
        0xfb7e9df7e9c27e9a57e9897e96c7e9507e9347e9187e8fc7e8e07e8c47e8a87e,
        0x88c7e8717e8557e83a7e81e7e8037e7e87e7cc7e7b17e7967e77b7e7617e7467,
        0xe72b7e7107e6f67e6dc7e6c17e6a77e68d7e6727e6587e63e7e6257e60b7e5f1,
        0x7e5d77e5be7e5a47e58b7e5717e5587e53f7e5257e50c7e4f37e4da7e4c27e4a,
        0x97e4907e4777e45f7e4467e42e7e4157e3fd7e3e57e3cd7e3b57e39c7e3857e3,
        0x6d7e3557e33d7e3257e30e7e2f67e2df7e2c77e2b07e2997e2817e26a7e2537e,
        0x23c7e2257e20e7e1f77e1e17e1ca7e1b37e19d7e1867e1707e1597e1437e12d7,
        0xe1177e1007e0ea7e0d47e0be7e0a97e0937e07d7e0677e0527e03c7e0277e011,
        0x7dffc7dfe67dfd17dfbc7dfa77df927df7d7df687df537df3e7df297df147df0,
        0x07deeb7ded67dec27dead7de997de857de707de5c7de487de347de207de0c7dd,
        0xf87dde47ddd07ddbc7dda97dd957dd817dd6e7dd5a7dd477dd347dd207dd0d7d,
        0xcfa7dce77dcd37dcc07dcad7dc9a7dc887dc757dc627dc4f7dc3c7dc2a7dc177,
        0xdc057dbf27dbe07dbcd7dbbb7dba97db977db847db727db607db4e7db3c7db2a,
        0x7db197db077daf57dae37dad27dac07daae7da9d7da8b7da7a7da697da577da4,
        0x67da357da247da137da027d9f17d9e07d9cf7d9be7d9ad7d99c7d98b7d97b7d9,
        0x6a7d95a7d9497d9397d9287d9187d9077d8f77d8e77d8d77d8c67d8b67d8a67d,
        0x8967d8867d8767d8667d8577d8477d8377d8277d8187d8087d7f97d7e97d7da7,
        0xd7ca7d7bb7d7ab7d79c7d78d7d77e7d76f7d7607d7507d7417d7327d7247d715,
        0x7d7067d6f77d6e87d6da7d6cb7d6bc7d6ae7d69f7d6917d6827d6747d6657d65,
        0x77d6497d63b7d62c7d61e7d6107d6027d5f47d5e67d5d87d5ca7d5bd7d5af7d5,
        0xa17d5937d5867d5787d56a7d55d7d54f7d5427d5347d5277d51a7d50c7d4ff7d,
        0x4f27d4e57d4d87d4cb7d4bd7d4b07d4a37d4977d48a7d47d7d4707d4637d4577,
        0xd44a7d43d7d4317d4247d4187d40b7d3ff7d3f27d3e67d3da7d3cd7d3c17d3b5,
        0x7d3a97d39d7d3907d3847d3787d36c7d3617d3557d3497d33d7d3317d3267d31,
        0xa7d30e7d3037d2f77d2ec7d2e07d2d57d2c97d2be7d2b27d2a77d29c7d2917d2,
        0x867d27a7d26f7d2647d2597d24e7d2437d2387d22e7d2237d2187d20d7d2027d,
        0x1f87d1ed7d1e37d1d87d1cd7d1c37d1b97d1ae7d1a47d1997d18f7d1857d17b7,
        0xd1707d1667d15c7d1527d1487d13e7d1347d12a7d1207d1177d10d7d1037d0f9,
        0x7d0f07d0e67d0dc7d0d37d0c97d0c07d0b67d0ad7d0a37d09a7d0917d0877d07,
        0xe7d0757d06c7d0637d05a7d0517d0487d03f7d0367d02d7d0247d01b7d0127d0,
        0x097d0017cff87cfef7cfe77cfde7cfd67cfcd7cfc57cfbc7cfb47cfab7cfa37c,
        0xf9b7cf937cf8a7cf827cf7a7cf727cf6a7cf627cf5a7cf527cf4a7cf427cf3a7,
        0xcf327cf2b7cf237cf1b7cf147cf0c7cf047cefd7cef57ceee7cee67cedf7ced7,
        0x7ced07cec97cec27ceba7ceb37ceac7cea57ce9e7ce977ce907ce897ce827ce7,
        0xb7ce747ce6d7ce667ce607ce597ce527ce4c7ce457ce3e7ce387ce317ce2b7ce,
        0x247ce1e7ce187ce117ce0b7ce057cdff7cdf87cdf27cdec7cde67cde07cdda7c,
        0xdd47cdce7cdc87cdc37cdbd7cdb77cdb17cdac7cda67cda07cd9b7cd957cd907,
        0xcd8a7cd857cd7f7cd7a7cd757cd6f7cd6a7cd657cd607cd5a7cd557cd507cd4b,
        0x7cd467cd417cd3c7cd377cd327cd2e7cd297cd247cd1f7cd1b7cd167cd117cd0,
        0xd7cd087cd047ccff7ccfb7ccf77ccf27ccee7ccea7cce67cce17ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc17ccbd7ccb97ccb67ccb27ccae7ccab7cca77c,
        0xca37cca07cc9c7cc997cc957cc927cc8f7cc8b7cc887cc857cc817cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc617cc5e7cc5b7cc597cc56,
        0x7cc537cc517cc4e7cc4c7cc497cc477cc447cc427cc407cc3e7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc187cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 250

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
        checkHeight grid (reachTick 211 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P250
