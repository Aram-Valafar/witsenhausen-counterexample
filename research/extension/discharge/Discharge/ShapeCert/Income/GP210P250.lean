import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867f9867e5867c3867958675986712866be8665f865f586580865028647,
        0xb863eb86353862b38620d86161860b085ffa85f3f85e8085dbf85cfa85c3285b,
        0x6985a9e859d185903858358576685697855c8854f88542a8535b8528e851c185,
        0x0f58502b84f6184e9884dd184d0c84c4784b8484ac284a028494484887847cb8,
        0x471184659845a3844ee8443a84389842d98422a8417d840d28402983f8183eda,
        0x83e3583d9283cf083c5083bb183b1383a78839dd83944838ad8381683782836e,
        0xe8365c835cb8353c834ae83421833968330b83282831fa83173830ee8306a82f,
        0xe682f6482ee382e6382de582d6782cea82c6f82bf482b7a82b0282a8a82a1482,
        0x99e82929828b582842827d08275f826ef8268082611825a482537824cb824608,
        0x23f58238c82323822bb82254821ed8218782122820be8205a81ff881f9581f34,
        0x81ed381e7381e1381db581d5681cf981c9c81c4081be481b8981b2e81ad481a7,
        0xb81a22819ca819738191c818c58186f8181a817c5817718171d816ca81677816,
        0x25815d38158281531814e18149181442813f3813a48135681309812bc8126f81,
        0x223811d78118c81141810f7810ad810638101a80fd180f8980f4180ef980eb28,
        0x0e6b80e2580ddf80d9980d5480d0f80cca80c8680c4280bff80bbb80b7980b36,
        0x80af480ab280a7180a30809ef809ae8096e8092e808ef808b08087180832807f,
        0x4807b6807788073b806fe806c180685806488060c805d1805958055a80520804,
        0xe5804ab8047180437803fe803c48038c803538031a802e2802aa802738023b80,
        0x204801cd80197801608012a800f4800be80089800548001f7ffea7ffb57ff817,
        0xff4d7ff197fee57feb27fe7f7fe4c7fe197fde67fdb47fd827fd507fd1e7fcec,
        0x7fcbb7fc8a7fc597fc287fbf87fbc77fb977fb677fb377fb087fad87faa97fa7,
        0xa7fa4b7fa1d7f9ee7f9c07f9927f9647f9367f9097f8db7f8ae7f8817f8547f8,
        0x287f7fb7f7cf7f7a37f7777f74b7f71f7f6f47f6c87f69d7f6727f6477f61c7f,
        0x5f27f5c87f59d7f5737f5497f5207f4f67f4cc7f4a37f47a7f4517f4287f3ff7,
        0xf3d77f3ae7f3867f35e7f3367f30e7f2e67f2bf7f2977f2707f2497f2227f1fb,
        0x7f1d47f1ae7f1877f1617f13b7f1157f0ef7f0c97f0a37f07e7f0587f0337f00,
        0xe7efe97efc47ef9f7ef7a7ef567ef317ef0d7eee97eec57eea17ee7d7ee5a7ee,
        0x367ee137edef7edcc7eda97ed867ed637ed407ed1e7ecfb7ecd97ecb67ec947e,
        0xc727ec507ec2e7ec0d7ebeb7ebc97eba87eb877eb657eb447eb237eb037eae27,
        0xeac17eaa07ea807ea607ea3f7ea1f7e9ff7e9df7e9bf7e9a07e9807e9607e941,
        0x7e9227e9027e8e37e8c47e8a57e8867e8677e8497e82a7e80c7e7ed7e7cf7e7b,
        0x17e7937e7757e7577e7397e71b7e6fd7e6e07e6c27e6a57e6887e66a7e64d7e6,
        0x307e6137e5f67e5da7e5bd7e5a07e5847e5677e54b7e52f7e5137e4f77e4db7e,
        0x4bf7e4a37e4877e46b7e4507e4347e4197e3fe7e3e27e3c77e3ac7e3917e3767,
        0xe35b7e3407e3267e30b7e2f17e2d67e2bc7e2a17e2877e26d7e2537e2397e21f,
        0x7e2057e1eb7e1d27e1b87e19e7e1857e16b7e1527e1397e1207e1077e0ee7e0d,
        0x57e0bc7e0a37e08a7e0717e0597e0407e0287e00f7dff77dfdf7dfc77dfae7df,
        0x967df7e7df667df4f7df377df1f7df077def07ded87dec17deaa7de927de7b7d,
        0xe647de4d7de367de1f7de087ddf17ddda7ddc37ddad7dd967dd807dd697dd537,
        0xdd3c7dd267dd107dcfa7dce47dcce7dcb87dca27dc8c7dc767dc607dc4b7dc35,
        0x7dc207dc0a7dbf57dbdf7dbca7dbb57dba07db8b7db767db617db4c7db377db2,
        0x27db0d7daf87dae47dacf7dabb7daa67da927da7e7da697da557da417da2d7da,
        0x197da057d9f17d9dd7d9c97d9b57d9a17d98e7d97a7d9677d9537d9407d92c7d,
        0x9197d9057d8f27d8df7d8cc7d8b97d8a67d8937d8807d86d7d85a7d8487d8357,
        0xd8227d8107d7fd7d7eb7d7d87d7c67d7b37d7a17d78f7d77d7d76b7d7587d746,
        0x7d7347d7237d7117d6ff7d6ed7d6db7d6ca7d6b87d6a67d6957d6837d6727d66,
        0x17d64f7d63e7d62d7d61c7d60b7d5f97d5e87d5d77d5c77d5b67d5a57d5947d5,
        0x837d5737d5627d5517d5417d5307d5207d50f7d4ff7d4ef7d4df7d4ce7d4be7d,
        0x4ae7d49e7d48e7d47e7d46e7d45e7d44e7d43f7d42f7d41f7d40f7d4007d3f07,
        0xd3e17d3d17d3c27d3b27d3a37d3947d3857d3757d3667d3577d3487d3397d32a,
        0x7d31b7d30c7d2fd7d2ef7d2e07d2d17d2c27d2b47d2a57d2977d2887d27a7d26,
        0xb7d25d7d24f7d2407d2327d2247d2167d2087d1fa7d1ec7d1de7d1d07d1c27d1,
        0xb47d1a67d1987d18b7d17d7d16f7d1627d1547d1477d1397d12c7d11e7d1117d,
        0x1047d0f67d0e97d0dc7d0cf7d0c27d0b57d0a87d09b7d08e7d0817d0747d0677,
        0xd05b7d04e7d0417d0357d0287d01b7d00f7d0027cff67cfea7cfdd7cfd17cfc5,
        0x7cfb87cfac7cfa07cf947cf887cf7c7cf707cf647cf587cf4c7cf407cf347cf2,
        0x97cf1d7cf117cf067cefa7ceee7cee37ced77cecc7cec17ceb57ceaa7ce9f7ce,
        0x937ce887ce7d7ce727ce677ce5c7ce517ce467ce3b7ce307ce257ce1a7ce0f7c,
        0xe057cdfa7cdef7cde57cdda7cdcf7cdc57cdba7cdb07cda67cd9b7cd917cd877,
        0xcd7c7cd727cd687cd5e7cd547cd4a7cd407cd367cd2c7cd227cd187cd0e7cd04,
        0x7ccfb7ccf17cce77ccde7ccd47ccca7ccc17ccb77ccae7cca47cc9b7cc927cc8,
        0x87cc7f7cc767cc6d7cc647cc5a7cc517cc487cc3f7cc367cc2d7cc247cc1c7cc,
        0x137cc0a7cc017cbf97cbf07cbe77cbdf7cbd67cbce7cbc57cbbd7cbb47cbac7c,
        0xba37cb9b7cb937cb8b7cb827cb7a7cb727cb6a7cb627cb5a7cb527cb4a7cb427,
        0xcb3a7cb327cb2b7cb237cb1b7cb147cb0c7cb047cafd7caf57caee7cae67cadf,
        0x7cad77cad07cac97cac17caba7cab37caac7caa57ca9e7ca967ca8f7ca887ca8,
        0x17ca7b7ca747ca6d7ca667ca5f7ca597ca527ca4b7ca457ca3e7ca377ca317ca,
        0x2a7ca247ca1e7ca177ca117ca0b7ca047c9fe7c9f87c9f27c9ec7c9e67c9df7c,
        0x9d97c9d47c9ce7c9c87c9c27c9bc7c9b67c9b07c9ab7c9a57c99f7c99a7c9947,
        0xc98f7c9897c9847c97e7c9797c9747c96e7c9697c9647c95f7c9597c9547c94f,
        0x7c94a7c9457c9407c93b7c9367c9327c92d7c9287c9237c91e7c91a7c9157c91,
        0x17c90c7c9077c9037c8fe7c8fa7c8f67c8f17c8ed7c8e97c8e57c8e07c8dc7c8,
        0xd87c8d47c8d07c8cc7c8c87c8c47c8c07c8bc7c8b87c8b57c8b17c8ad7c8aa7c,
        0x8a67c8a27c89f7c89b7c8987c8947c8917c88e7c88a7c8877c8847c8817c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8637c8607c85d7c85a7c858,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8447c8417c83f7c83d7c83b7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8297c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8097c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867fd867ef867d4867ac8677786735866e88668e8662a865ba86541864be8643,
        0x28639e8630286260861b7861088605485f9c85edf85e1f85d5c85c9585bcd85b,
        0x0285a37859698589b857cc856fd8562e8555f85490853c2852f4852278515b85,
        0x08f84fc584efc84e3484d6e84ca984be584b2284a61849a2848e4848288476e8,
        0x46b5845fd8454884493843e18433084281841d3841278407d83fd483f2d83e87,
        0x83de383d4083c9f83c0083b6283ac583a2a83990838f883861837cc83738836a,
        0x58361383583834f583467833db83350832c68323e831b683130830ab8302882f,
        0xa582f2382ea382e2482da582d2882cac82c3182bb782b3e82ac682a4f829d882,
        0x963828ef8287c828098279882727826b782648825da8256d82501824958242a8,
        0x23c082357822ef8228782220821ba82155820f08208c8202981fc681f6481f03,
        0x81ea381e4381de481d8581d2781cca81c6e81c1281bb681b5b81b0181aa881a4,
        0xf819f68199e81947818f08189a81845817ef8179b81747816f3816a08164e815,
        0xfc815aa8155981509814b9814698141a813cb8137d81330812e2812958124981,
        0x1fd811b2811678111c810d2810888103e80ff580fad80f6580f1d80ed580e8e8,
        0x0e4880e0280dbc80d7680d3180cec80ca880c6480c2080bdd80b9a80b5780b15,
        0x80ad380a9180a5080a0f809ce8098e8094e8090e808cf808908085180813807d,
        0x580797807598071c806df806a3806668062a805ef805b3805788053d80502804,
        0xc88048e804548041a803e1803a88036f80337802fe802c68028f802578022080,
        0x1e9801b28017b801458010f800d9800a48006e80039800047ffd07ff9b7ff677,
        0xff337feff7fecc7fe987fe657fe327fdff7fdcd7fd9b7fd697fd377fd057fcd4,
        0x7fca27fc717fc417fc107fbdf7fbaf7fb7f7fb4f7fb207faf07fac17fa927fa6,
        0x37fa347fa067f9d77f9a97f97b7f94d7f9207f8f27f8c57f8987f86b7f83e7f8,
        0x117f7e57f7b97f78d7f7617f7357f7097f6de7f6b37f6877f65d7f6327f6077f,
        0x5dd7f5b27f5887f55e7f5347f50b7f4e17f4b87f48f7f4657f43c7f4147f3eb7,
        0xf3c37f39a7f3727f34a7f3227f2fa7f2d37f2ab7f2847f25d7f2357f20e7f1e8,
        0x7f1c17f19a7f1747f14e7f1287f1027f0dc7f0b67f0907f06b7f0467f0207eff,
        0xb7efd67efb17ef8d7ef687ef447ef1f7eefb7eed77eeb37ee8f7ee6b7ee487ee,
        0x247ee017edde7edba7ed977ed747ed527ed2f7ed0c7ecea7ecc87eca57ec837e,
        0xc617ec3f7ec1d7ebfc7ebda7ebb97eb977eb767eb557eb347eb137eaf27ead17,
        0xeab17ea907ea707ea4f7ea2f7ea0f7e9ef7e9cf7e9af7e9907e9707e9517e931,
        0x7e9127e8f37e8d47e8b57e8967e8777e8587e8397e81b7e7fc7e7de7e7c07e7a,
        0x27e7847e7667e7487e72a7e70c7e6ef7e6d17e6b47e6967e6797e65c7e63f7e6,
        0x227e6057e5e87e5cb7e5af7e5927e5767e5597e53d7e5217e5057e4e97e4cd7e,
        0x4b17e4957e4797e45e7e4427e4277e40b7e3f07e3d57e3ba7e39e7e3847e3697,
        0xe34e7e3337e3187e2fe7e2e37e2c97e2ae7e2947e27a7e2607e2467e22c7e212,
        0x7e1f87e1de7e1c57e1ab7e1927e1787e15f7e1457e12c7e1137e0fa7e0e17e0c,
        0x87e0af7e0967e07e7e0657e04c7e0347e01c7e0037dfeb7dfd37dfba7dfa27df,
        0x8a7df727df5b7df437df2b7df137defc7dee47decd7deb57de9e7de877de6f7d,
        0xe587de417de2a7de137ddfc7dde57ddcf7ddb87dda17dd8b7dd747dd5e7dd487,
        0xdd317dd1b7dd057dcef7dcd97dcc37dcad7dc977dc817dc6b7dc567dc407dc2a,
        0x7dc157dbff7dbea7dbd57dbc07dbaa7db957db807db6b7db567db417db2c7db1,
        0x87db037daee7dada7dac57dab07da9c7da887da737da5f7da4b7da377da237da,
        0x0f7d9fb7d9e77d9d37d9bf7d9ab7d9987d9847d9707d95d7d9497d9367d9227d,
        0x90f7d8fc7d8e97d8d67d8c27d8af7d89c7d8897d8777d8647d8517d83e7d82b7,
        0xd8197d8067d7f47d7e17d7cf7d7bd7d7aa7d7987d7867d7747d7627d74f7d73d,
        0x7d72c7d71a7d7087d6f67d6e47d6d37d6c17d6af7d69e7d68c7d67b7d6697d65,
        0x87d6477d6357d6247d6137d6027d5f17d5e07d5cf7d5be7d5ad7d59c7d58c7d5,
        0x7b7d56a7d55a7d5497d5397d5287d5187d5077d4f77d4e77d4d67d4c67d4b67d,
        0x4a67d4967d4867d4767d4667d4567d4467d4377d4277d4177d4087d3f87d3e87,
        0xd3d97d3ca7d3ba7d3ab7d39b7d38c7d37d7d36e7d35f7d3507d3407d3317d323,
        0x7d3147d3057d2f67d2e77d2d87d2ca7d2bb7d2ac7d29e7d28f7d2817d2727d26,
        0x47d2567d2477d2397d22b7d21d7d20f7d2017d1f37d1e57d1d77d1c97d1bb7d1,
        0xad7d19f7d1917d1847d1767d1697d15b7d14d7d1407d1327d1257d1187d10a7d,
        0x0fd7d0f07d0e37d0d67d0c87d0bb7d0ae7d0a17d0947d0877d07b7d06e7d0617,
        0xd0547d0487d03b7d02e7d0227d0157d0097cffc7cff07cfe37cfd77cfcb7cfbe,
        0x7cfb27cfa67cf9a7cf8e7cf827cf767cf6a7cf5e7cf527cf467cf3a7cf2e7cf2,
        0x37cf177cf0b7cf007cef47cee97cedd7ced27cec67cebb7ceb07cea47ce997ce,
        0x8e7ce837ce777ce6c7ce617ce567ce4b7ce407ce357ce2a7ce207ce157ce0a7c,
        0xdff7cdf57cdea7cddf7cdd57cdca7cdc07cdb57cdab7cda07cd967cd8c7cd827,
        0xcd777cd6d7cd637cd597cd4f7cd457cd3b7cd317cd277cd1d7cd137cd097ccff,
        0x7ccf67ccec7cce27ccd97cccf7ccc67ccbc7ccb37cca97cca07cc967cc8d7cc8,
        0x47cc7b7cc717cc687cc5f7cc567cc4d7cc447cc3b7cc327cc297cc207cc177cc,
        0x0e7cc067cbfd7cbf47cbec7cbe37cbda7cbd27cbc97cbc17cbb87cbb07cba87c,
        0xb9f7cb977cb8f7cb877cb7e7cb767cb6e7cb667cb5e7cb567cb4e7cb467cb3e7,
        0xcb367cb2f7cb277cb1f7cb177cb107cb087cb007caf97caf17caea7cae27cadb,
        0x7cad47cacc7cac57cabe7cab77caaf7caa87caa17ca9a7ca937ca8c7ca857ca7,
        0xe7ca777ca707ca697ca637ca5c7ca557ca4e7ca487ca417ca3b7ca347ca2e7ca,
        0x277ca217ca1a7ca147ca0e7ca077ca017c9fb7c9f57c9ef7c9e97c9e27c9dc7c,
        0x9d67c9d17c9cb7c9c57c9bf7c9b97c9b37c9ae7c9a87c9a27c99d7c9977c9927,
        0xc98c7c9877c9817c97c7c9767c9717c96c7c9667c9617c95c7c9577c9527c94d,
        0x7c9487c9437c93e7c9397c9347c92f7c92a7c9267c9217c91c7c9177c9137c90,
        0xe7c90a7c9057c9017c8fc7c8f87c8f37c8ef7c8eb7c8e77c8e27c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8ba7c8b77c8b37c8af7c8ab7c8a87c,
        0x8a47c8a17c89d7c89a7c8967c8937c88f7c88c7c8897c8857c8827c87f7c87c7,
        0xc8797c8767c8737c8707c86d7c86a7c8677c8647c8617c85e7c85c7c8597c856,
        0x7c8547c8517c84f7c84c7c84a7c8477c8457c8427c8407c83e7c83c7c83a7c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c82a7c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81b7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 250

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
        checkHeight grid (reachTick 210 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P250
