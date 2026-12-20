import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ffb85fec85fd485fb185f8585f5185f1385ecc85e7d85e2685dc685d6,
        0x085cf385c7f85c0485b8485afe85a73859e48594f858b88581d8577e856dc856,
        0x3785591854e88543e85391852e48523585186850d58502584f7484ec384e1184,
        0xd6084caf84bfe84b4e84a9e849ef8494084892847e4847388468c845e2845388,
        0x448f843e8843428429c841f884154840b28401183f7283ed383e3683d9a83cff,
        0x83c6583bcc83b3583a9e83a0983975838e383851837c183732836a4836178358,
        0xb8350083477833ee83367832e18325b831d783154830d28305182fd182f5282e,
        0xd482e5782ddb82d6082ce682c6d82bf582b7e82b0782a9282a1d829aa8293782,
        0x8c582854827e38277482705826988262b825bf82553824e88247f82416823ad8,
        0x2346822df8227982213821ae8214a820e7820848202281fc181f6081f0081ea1,
        0x81e4281de481d8681d2a81ccd81c7281c1781bbc81b6281b0981ab081a5881a0,
        0x0819a981952818fc818a781852817fd817a98175681703816b18165f8160d815,
        0xbc8156c8151c814cc8147d8142f813e08139381345812f9812ac812608121581,
        0x1c98117f81135810eb810a1810588100f80fc780f7f80f3880ef180eaa80e638,
        0x0e1e80dd880d9380d4e80d0980cc580c8180c3e80bfb80bb880b7580b3380af2,
        0x80ab080a6f80a2e809ee809ae8096e8092e808ef808b08087180833807f5807b,
        0x88077a8073d80700806c4806878064c80610805d4805998055f80524804ea804,
        0xb0804768043c80403803ca803918035980321802e9802b18027a802428020b80,
        0x1d58019e8016880132800fc800c6800918005c800277fff37ffbe7ff8a7ff567,
        0xff227feef7febb7fe887fe557fe237fdf07fdbe7fd8c7fd5a7fd287fcf77fcc6,
        0x7fc957fc647fc337fc037fbd37fba27fb737fb437fb137fae47fab57fa867fa5,
        0x77fa297f9fa7f9cc7f99e7f9707f9437f9157f8e87f8bb7f88e7f8617f8347f8,
        0x087f7dc7f7b07f7847f7587f72c7f7017f6d67f6aa7f67f7f6557f62a7f5ff7f,
        0x5d57f5ab7f5817f5577f52d7f5047f4da7f4b17f4887f45f7f4367f40e7f3e57,
        0xf3bd7f3947f36c7f3447f31c7f2f57f2cd7f2a67f27f7f2587f2317f20a7f1e3,
        0x7f1bc7f1967f1707f1497f1237f0fe7f0d87f0b27f08d7f0677f0427f01d7eff,
        0x87efd37efae7ef897ef657ef417ef1c7eef87eed47eeb07ee8c7ee697ee457ee,
        0x227edfe7eddb7edb87ed957ed727ed507ed2d7ed0a7ece87ecc67eca47ec817e,
        0xc607ec3e7ec1c7ebfa7ebd97ebb77eb967eb757eb547eb337eb127eaf17ead07,
        0xeab07ea8f7ea6f7ea4f7ea2f7ea0f7e9ef7e9cf7e9af7e98f7e9707e9507e931,
        0x7e9127e8f37e8d47e8b57e8967e8777e8587e83a7e81b7e7fd7e7de7e7c07e7a,
        0x27e7847e7667e7487e72a7e70d7e6ef7e6d27e6b47e6977e67a7e65d7e6407e6,
        0x237e6067e5e97e5cc7e5b07e5937e5777e55a7e53e7e5227e5067e4ea7e4ce7e,
        0x4b27e4967e47b7e45f7e4447e4287e40d7e3f27e3d67e3bb7e3a07e3857e36a7,
        0xe3507e3357e31a7e3007e2e57e2cb7e2b07e2967e27c7e2627e2487e22e7e214,
        0x7e1fa7e1e17e1c77e1ad7e1947e17a7e1617e1487e12f7e1157e0fc7e0e37e0c,
        0xa7e0b27e0997e0807e0687e04f7e0367e01e7e0067dfed7dfd57dfbd7dfa57df,
        0x8d7df757df5d7df457df2e7df167defe7dee77decf7deb87dea17de897de727d,
        0xe5b7de447de2d7de167ddff7dde87ddd27ddbb7dda47dd8e7dd777dd617dd4b7,
        0xdd347dd1e7dd087dcf27dcdc7dcc67dcb07dc9a7dc847dc6f7dc597dc437dc2e,
        0x7dc187dc037dbed7dbd87dbc37dbae7db997db837db6e7db597db457db307db1,
        0xb7db067daf27dadd7dac87dab47daa07da8b7da777da637da4e7da3a7da267da,
        0x127d9fe7d9ea7d9d67d9c37d9af7d99b7d9877d9747d9607d94d7d9397d9267d,
        0x9137d9007d8ec7d8d97d8c67d8b37d8a07d88d7d87a7d8677d8557d8427d82f7,
        0xd81d7d80a7d7f87d7e57d7d37d7c07d7ae7d79c7d78a7d7777d7657d7537d741,
        0x7d72f7d71d7d70c7d6fa7d6e87d6d67d6c57d6b37d6a27d6907d67f7d66d7d65,
        0xc7d64b7d6397d6287d6177d6067d5f57d5e47d5d37d5c27d5b17d5a07d5907d5,
        0x7f7d56e7d55e7d54d7d53d7d52c7d51c7d50b7d4fb7d4eb7d4da7d4ca7d4ba7d,
        0x4aa7d49a7d48a7d47a7d46a7d45a7d44a7d43b7d42b7d41b7d40c7d3fc7d3ec7,
        0xd3dd7d3cd7d3be7d3af7d39f7d3907d3817d3727d3637d3537d3447d3357d326,
        0x7d3187d3097d2fa7d2eb7d2dc7d2ce7d2bf7d2b07d2a27d2937d2857d2767d26,
        0x87d25a7d24b7d23d7d22f7d2217d2137d2057d1f77d1e97d1db7d1cd7d1bf7d1,
        0xb17d1a37d1957d1887d17a7d16c7d15f7d1517d1447d1367d1297d11c7d10e7d,
        0x1017d0f47d0e77d0d97d0cc7d0bf7d0b27d0a57d0987d08b7d07e7d0727d0657,
        0xd0587d04b7d03f7d0327d0257d0197d00c7d0007cff47cfe77cfdb7cfcf7cfc2,
        0x7cfb67cfaa7cf9e7cf927cf867cf7a7cf6e7cf627cf567cf4a7cf3e7cf327cf2,
        0x77cf1b7cf0f7cf047cef87ceec7cee17ced57ceca7cebf7ceb37cea87ce9d7ce,
        0x917ce867ce7b7ce707ce657ce5a7ce4f7ce447ce397ce2e7ce237ce187ce0e7c,
        0xe037cdf87cdee7cde37cdd87cdce7cdc37cdb97cdae7cda47cd9a7cd8f7cd857,
        0xcd7b7cd717cd667cd5c7cd527cd487cd3e7cd347cd2a7cd207cd177cd0d7cd03,
        0x7ccf97ccef7cce67ccdc7ccd37ccc97ccc07ccb67ccad7cca37cc9a7cc907cc8,
        0x77cc7e7cc757cc6b7cc627cc597cc507cc477cc3e7cc357cc2c7cc237cc1a7cc,
        0x127cc097cc007cbf77cbef7cbe67cbde7cbd57cbcc7cbc47cbbc7cbb37cbab7c,
        0xba27cb9a7cb927cb8a7cb817cb797cb717cb697cb617cb597cb517cb497cb417,
        0xcb397cb327cb2a7cb227cb1a7cb137cb0b7cb037cafc7caf47caed7cae57cade,
        0x7cad77cacf7cac87cac17cab97cab27caab7caa47ca9d7ca967ca8f7ca887ca8,
        0x17ca7a7ca737ca6c7ca657ca5f7ca587ca517ca4b7ca447ca3d7ca377ca307ca,
        0x2a7ca237ca1d7ca177ca107ca0a7ca047c9fe7c9f77c9f17c9eb7c9e57c9df7c,
        0x9d97c9d37c9cd7c9c77c9c17c9bc7c9b67c9b07c9aa7c9a57c99f7c9997c9947,
        0xc98e7c9897c9837c97e7c9797c9737c96e7c9697c9637c95e7c9597c9547c94f,
        0x7c94a7c9457c9407c93b7c9367c9317c92c7c9287c9237c91e7c9197c9157c91,
        0x07c90c7c9077c9037c8fe7c8fa7c8f57c8f17c8ed7c8e97c8e47c8e07c8dc7c8,
        0xd87c8d47c8d07c8cc7c8c87c8c47c8c07c8bc7c8b87c8b47c8b17c8ad7c8a97c,
        0x8a67c8a27c89f7c89b7c8987c8947c8917c88d7c88a7c8877c8847c8807c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8627c8607c85d7c85a7c858,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8447c8417c83f7c83d7c83b7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8297c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffe85ff485fe085fc285f9b85f6b85f3285eef85ea485e5185df685d9385d2,
        0x985cb985c4185bc385b4085ab885a2b85999859038586a857cd8572c85689855,
        0xe48553c85492853e78533a8528c851dd8512d8507d84fcc84f1b84e6984db884,
        0xd0784c5684ba584af584a4584997848e88483a8478e846e2846378458c844e38,
        0x443b84394842ee84249841a6841038406183fc183f2283e8483de783d4c83cb1,
        0x83c1883b8083ae983a54839bf8392c8389a8380983779836ea8365d835d08354,
        0x5834bb83432833aa833238329e832198319583113830918301182f9182f1382e,
        0x9682e1982d9e82d2382ca982c3182bb982b4282acc82a57829e382970828fe82,
        0x88c8281b827ac8273d826ce82661825f4825898251e824b38244a823e1823798,
        0x2312822ab82246821e18217c82118820b58205381ff181f9081f3081ed081e71,
        0x81e1381db581d5881cfb81c9f81c4481be981b8f81b3581adc81a8481a2c819d,
        0x48197e81927818d28187c81828817d3817808172c816da8168881636815e5815,
        0x9481544814f4814a58145681407813b98136c8131f812d2812868123a811ef81,
        0x1a48115a8110f810c68107d8103480feb80fa380f5b80f1480ecd80e8780e408,
        0x0dfb80db580d7080d2b80ce780ca380c5f80c1c80bd980b9780b5480b1280ad1,
        0x80a8f80a4e80a0e809ce8098e8094e8090f808cf808918085280814807d68079,
        0x98075c8071f806e2806a6806698062e805f2805b78057c8054180507804cd804,
        0x938045980420803e7803ae803758033d80305802cd802958025e80227801f080,
        0x1b9801838014d80117800e1800ac80077800428000d7ffd87ffa47ff707ff3c7,
        0xff087fed57fea27fe6f7fe3c7fe097fdd77fda57fd737fd417fd107fcde7fcad,
        0x7fc7c7fc4c7fc1b7fbeb7fbba7fb8b7fb5b7fb2b7fafc7facd7fa9e7fa6f7fa4,
        0x07fa127f9e37f9b57f9877f95a7f92c7f8ff7f8d17f8a47f8777f84b7f81e7f7,
        0xf27f7c67f79a7f76e7f7427f7177f6eb7f6c07f6957f66a7f63f7f6157f5ea7f,
        0x5c07f5967f56c7f5427f5197f4ef7f4c67f49d7f4737f44b7f4227f3f97f3d17,
        0xf3a87f3807f3587f3307f3097f2e17f2ba7f2927f26b7f2447f21d7f1f67f1d0,
        0x7f1a97f1837f15d7f1367f1107f0eb7f0c57f09f7f07a7f0557f02f7f00a7efe,
        0x57efc07ef9c7ef777ef537ef2e7ef0a7eee67eec27ee9e7ee7b7ee577ee337ee,
        0x107eded7edca7eda77ed847ed617ed3e7ed1c7ecf97ecd77ecb57ec927ec707e,
        0xc4f7ec2d7ec0b7ebea7ebc87eba77eb857eb647eb437eb227eb017eae17eac07,
        0xeaa07ea7f7ea5f7ea3f7ea1f7e9ff7e9df7e9bf7e99f7e9807e9607e9417e921,
        0x7e9027e8e37e8c47e8a57e8867e8687e8497e82a7e80c7e7ee7e7cf7e7b17e79,
        0x37e7757e7577e7397e71c7e6fe7e6e07e6c37e6a67e6887e66b7e64e7e6317e6,
        0x147e5f77e5db7e5be7e5a17e5857e5697e54c7e5307e5147e4f87e4dc7e4c07e,
        0x4a47e4897e46d7e4517e4367e41a7e3ff7e3e47e3c97e3ae7e3937e3787e35d7,
        0xe3427e3277e30d7e2f27e2d87e2be7e2a37e2897e26f7e2557e23b7e2217e207,
        0x7e1ed7e1d47e1ba7e1a17e1877e16e7e1547e13b7e1227e1097e0f07e0d77e0b,
        0xe7e0a57e08c7e0747e05b7e0437e02a7e0127dffa7dfe17dfc97dfb17df997df,
        0x817df697df517df3a7df227df0a7def37dedb7dec47deac7de957de7e7de677d,
        0xe507de397de227de0b7ddf47dddd7ddc67ddb07dd997dd837dd6c7dd567dd3f7,
        0xdd297dd137dcfd7dce77dcd17dcbb7dca57dc8f7dc797dc647dc4e7dc387dc23,
        0x7dc0d7dbf87dbe37dbcd7dbb87dba37db8e7db797db647db4f7db3a7db257db1,
        0x17dafc7dae77dad37dabe7daaa7da957da817da6d7da587da447da307da1c7da,
        0x087d9f47d9e07d9cc7d9b97d9a57d9917d97e7d96a7d9577d9437d9307d91c7d,
        0x9097d8f67d8e37d8d07d8bd7d8aa7d8977d8847d8717d85e7d84b7d8397d8267,
        0xd8137d8017d7ee7d7dc7d7c97d7b77d7a57d7937d7807d76e7d75c7d74a7d738,
        0x7d7267d7157d7037d6f17d6df7d6ce7d6bc7d6aa7d6997d6877d6767d6657d65,
        0x37d6427d6317d6207d60e7d5fd7d5ec7d5db7d5ca7d5ba7d5a97d5987d5877d5,
        0x777d5667d5557d5457d5347d5247d5137d5037d4f37d4e37d4d27d4c27d4b27d,
        0x4a27d4927d4827d4727d4627d4527d4427d4337d4237d4137d4047d3f47d3e57,
        0xd3d57d3c67d3b67d3a77d3987d3897d3797d36a7d35b7d34c7d33d7d32e7d31f,
        0x7d3107d3017d2f27d2e47d2d57d2c67d2b87d2a97d29b7d28c7d27e7d26f7d26,
        0x17d2537d2447d2367d2287d21a7d20c7d1fe7d1f07d1e27d1d47d1c67d1b87d1,
        0xaa7d19c7d18f7d1817d1737d1667d1587d14b7d13d7d1307d1227d1157d1087d,
        0x0fa7d0ed7d0e07d0d37d0c67d0b97d0ac7d09f7d0927d0857d0787d06b7d05e7,
        0xd0527d0457d0387d02c7d01f7d0137d0067cffa7cfed7cfe17cfd57cfc87cfbc,
        0x7cfb07cfa47cf987cf8c7cf807cf747cf687cf5c7cf507cf447cf387cf2c7cf2,
        0x17cf157cf097cefe7cef27cee77cedb7ced07cec47ceb97ceae7cea27ce977ce,
        0x8c7ce817ce757ce6a7ce5f7ce547ce497ce3e7ce337ce297ce1e7ce137ce087c,
        0xdfe7cdf37cde87cdde7cdd37cdc97cdbe7cdb47cda97cd9f7cd947cd8a7cd807,
        0xcd767cd6c7cd617cd577cd4d7cd437cd397cd2f7cd257cd1b7cd127cd087ccfe,
        0x7ccf47cceb7cce17ccd77ccce7ccc47ccbb7ccb17cca87cc9e7cc957cc8c7cc8,
        0x37cc797cc707cc677cc5e7cc557cc4c7cc437cc3a7cc317cc287cc1f7cc167cc,
        0x0d7cc057cbfc7cbf37cbea7cbe27cbd97cbd17cbc87cbc07cbb77cbaf7cba77c,
        0xb9e7cb967cb8e7cb867cb7d7cb757cb6d7cb657cb5d7cb557cb4d7cb457cb3d7,
        0xcb357cb2e7cb267cb1e7cb167cb0f7cb077cb007caf87caf17cae97cae27cada,
        0x7cad37cacc7cac47cabd7cab67caaf7caa77caa07ca997ca927ca8b7ca847ca7,
        0xd7ca767ca707ca697ca627ca5b7ca557ca4e7ca477ca417ca3a7ca347ca2d7ca,
        0x277ca207ca1a7ca137ca0d7ca077ca017c9fa7c9f47c9ee7c9e87c9e27c9dc7c,
        0x9d67c9d07c9ca7c9c47c9be7c9b97c9b37c9ad7c9a77c9a27c99c7c9977c9917,
        0xc98c7c9867c9817c97b7c9767c9717c96b7c9667c9617c95c7c9577c9517c94c,
        0x7c9477c9427c93d7c9397c9347c92f7c92a7c9257c9217c91c7c9177c9137c90,
        0xe7c9097c9057c9007c8fc7c8f87c8f37c8ef7c8eb7c8e67c8e27c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8ba7c8b67c8b37c8af7c8ab7c8a87c,
        0x8a47c8a07c89d7c8997c8967c8927c88f7c88c7c8887c8857c8827c87f7c87c7,
        0xc8797c8757c8727c86f7c86c7c86a7c8677c8647c8617c85e7c85c7c8597c856,
        0x7c8547c8517c84e7c84c7c84a7c8477c8457c8427c8407c83e7c83c7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81b7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 248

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
        checkHeight grid (reachTick 210 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P248
