import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853fd853f4853e4853ce853b3853918536a8533d8530a852d2852948525,
        0x28520a851be8516c85117850bd8505f84ffe84f9884f2f84ec484e5484de284d,
        0x6d84cf684c7c84c0184b8284b0384a81849fe8497a848f48486d847e58475d84,
        0x6d384649845be84533844a78441b8438f8430284276841e98415d840d0840448,
        0x3fb883f2c83ea183e1683d8b83d0183c7783bee83b6583add83a56839cf83948,
        0x838c28383d837b983735836b28362f835ad8352c834ac8342d833ae8332f832b,
        0x283235831ba8313e830c48304a82fd182f5982ee282e6b82df582d8082d0c82c,
        0x9882c2582bb382b4282ad182a61829f18298382915828a88283b827cf8276482,
        0x6fa8269082627825bf82557824f08248a82424823bf8235a822f682293822318,
        0x21cf8216d8210c820ac8204d81fee81f8f81f3281ed481e7881e1c81dc081d65,
        0x81d0b81cb181c5781bff81ba681b4e81af781aa081a4a819f48199f8194b818f,
        0x6818a38184f817fd817aa8175881707816b68166681616815c68157781528814,
        0xda8148c8143f813f2813a5813598130d812c2812778122d811e3811998114f81,
        0x107810be810768102e80fe780fa080f5980f1380ecd80e8780e4280dfd80db88,
        0x0d7480d3080ced80caa80c6780c2480be280ba080b5f80b1d80add80a9c80a5c,
        0x80a1c809dc8099d8095e8091f808e0808a28086480827807ea807ad807708073,
        0x3806f7806bb806808064480609805cf805948055a80520804e6804ad80473804,
        0x3a80402803c9803918035980321802ea802b38027c802458020e801d8801a280,
        0x16c8013680101800cc80097800628002e7fffa7ffc67ff927ff5e7ff2b7fef77,
        0xfec47fe927fe5f7fe2d7fdfb7fdc97fd977fd657fd347fd037fcd27fca17fc71,
        0x7fc407fc107fbe07fbb07fb817fb517fb227faf37fac47fa967fa677fa397fa0,
        0xb7f9dd7f9af7f9817f9547f9267f8f97f8cc7f8a07f8737f8477f81a7f7ee7f7,
        0xc27f7977f76b7f7407f7147f6e97f6be7f6937f6697f63e7f6147f5ea7f5c07f,
        0x5967f56c7f5427f5197f4f07f4c77f49e7f4757f44c7f4247f3fb7f3d37f3ab7,
        0xf3837f35b7f3337f30c7f2e47f2bd7f2967f26f7f2487f2217f1fb7f1d47f1ae,
        0x7f1887f1617f13b7f1167f0f07f0ca7f0a57f0807f05a7f0357f0107efec7efc,
        0x77efa27ef7e7ef5a7ef357ef117eeed7eeca7eea67ee827ee5f7ee3b7ee187ed,
        0xf57edd27edaf7ed8c7ed697ed477ed247ed027ece07ecbe7ec9c7ec7a7ec587e,
        0xc367ec157ebf37ebd27ebb17eb8f7eb6e7eb4d7eb2d7eb0c7eaeb7eacb7eaaa7,
        0xea8a7ea6a7ea4a7ea2a7ea0a7e9ea7e9ca7e9aa7e98b7e96b7e94c7e92d7e90e,
        0x7e8ef7e8d07e8b17e8927e8737e8557e8367e8187e7fa7e7dc7e7bd7e79f7e78,
        0x27e7647e7467e7287e70b7e6ed7e6d07e6b37e6957e6787e65b7e63e7e6217e6,
        0x057e5e87e5cb7e5af7e5927e5767e55a7e53e7e5227e5067e4ea7e4ce7e4b27e,
        0x4967e47b7e45f7e4447e4287e40d7e3f27e3d77e3bc7e3a17e3867e36b7e3507,
        0xe3367e31b7e3017e2e67e2cc7e2b27e2987e27d7e2637e2497e2307e2167e1fc,
        0x7e1e27e1c97e1af7e1967e17c7e1637e14a7e1317e1187e0ff7e0e67e0cd7e0b,
        0x47e09b7e0837e06a7e0527e0397e0217e0097dff07dfd87dfc07dfa87df907df,
        0x787df617df497df317df197df027deea7ded37debc7dea47de8d7de767de5f7d,
        0xe487de317de1a7de037dded7ddd67ddbf7dda97dd927dd7c7dd657dd4f7dd397,
        0xdd237dd0c7dcf67dce07dcca7dcb57dc9f7dc897dc737dc5e7dc487dc337dc1d,
        0x7dc087dbf27dbdd7dbc87dbb37db9e7db897db747db5f7db4a7db357db207db0,
        0xc7daf77dae27dace7dab97daa57da917da7c7da687da547da407da2c7da187da,
        0x047d9f07d9dc7d9c87d9b57d9a17d98d7d97a7d9667d9537d93f7d92c7d9197d,
        0x9067d8f27d8df7d8cc7d8b97d8a67d8937d8807d86e7d85b7d8487d8357d8237,
        0xd8107d7fe7d7eb7d7d97d7c77d7b47d7a27d7907d77e7d76c7d75a7d7487d736,
        0x7d7247d7127d7007d6ef7d6dd7d6cb7d6ba7d6a87d6977d6857d6747d6637d65,
        0x17d6407d62f7d61e7d60d7d5fc7d5eb7d5da7d5c97d5b87d5a77d5967d5867d5,
        0x757d5647d5547d5437d5337d5227d5127d5027d4f27d4e17d4d17d4c17d4b17d,
        0x4a17d4917d4817d4717d4617d4517d4427d4327d4227d4137d4037d3f37d3e47,
        0xd3d57d3c57d3b67d3a67d3977d3887d3797d36a7d35b7d34c7d33d7d32e7d31f,
        0x7d3107d3017d2f27d2e37d2d57d2c67d2b87d2a97d29a7d28c7d27e7d26f7d26,
        0x17d2537d2447d2367d2287d21a7d20c7d1fe7d1f07d1e27d1d47d1c67d1b87d1,
        0xaa7d19d7d18f7d1817d1747d1667d1597d14b7d13e7d1307d1237d1157d1087d,
        0x0fb7d0ee7d0e17d0d37d0c67d0b97d0ac7d09f7d0927d0867d0797d06c7d05f7,
        0xd0537d0467d0397d02d7d0207d0147d0077cffb7cfee7cfe27cfd67cfc97cfbd,
        0x7cfb17cfa57cf997cf8d7cf817cf757cf697cf5d7cf517cf457cf397cf2e7cf2,
        0x27cf167cf0b7ceff7cef37cee87cedc7ced17cec67ceba7ceaf7cea47ce987ce,
        0x8d7ce827ce777ce6c7ce617ce567ce4b7ce407ce357ce2a7ce1f7ce147ce0a7c,
        0xdff7cdf47cdea7cddf7cdd57cdca7cdc07cdb57cdab7cda07cd967cd8c7cd827,
        0xcd777cd6d7cd637cd597cd4f7cd457cd3b7cd317cd277cd1d7cd137cd0a7cd00,
        0x7ccf67ccec7cce37ccd97ccd07ccc67ccbd7ccb37ccaa7cca07cc977cc8e7cc8,
        0x47cc7b7cc727cc697cc607cc577cc4d7cc447cc3b7cc337cc2a7cc217cc187cc,
        0x0f7cc067cbfe7cbf57cbec7cbe47cbdb7cbd37cbca7cbc27cbb97cbb17cba97c,
        0xba07cb987cb907cb877cb7f7cb777cb6f7cb677cb5f7cb577cb4f7cb477cb3f7,
        0xcb377cb307cb287cb207cb187cb117cb097cb027cafa7caf37caeb7cae47cadc,
        0x7cad57cace7cac67cabf7cab87cab17caa97caa27ca9b7ca947ca8d7ca867ca7,
        0xf7ca787ca727ca6b7ca647ca5d7ca567ca507ca497ca437ca3c7ca357ca2f7ca,
        0x297ca227ca1c7ca157ca0f7ca097ca037c9fc7c9f67c9f07c9ea7c9e47c9de7c,
        0x9d87c9d27c9cc7c9c67c9c07c9bb7c9b57c9af7c9a97c9a47c99e7c9987c9937,
        0xc98d7c9887c9827c97d7c9787c9727c96d7c9687c9637c95d7c9587c9537c94e,
        0x7c9497c9447c93f7c93a7c9357c9317c92c7c9277c9227c91d7c9197c9147c91,
        0x07c90b7c9077c9027c8fe7c8f97c8f57c8f17c8ec7c8e87c8e47c8e07c8db7c8,
        0xd77c8d37c8cf7c8cb7c8c77c8c37c8bf7c8bc7c8b87c8b47c8b07c8ad7c8a97c,
        0x8a57c8a27c89e7c89b7c8977c8947c8907c88d7c88a7c8877c8837c8807c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8627c85f7c85d7c85a7c857,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8437c8417c83f7c83d7c83a7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8287c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fe853f8853ec853d9853c1853a28537e8535385323852ee852b3852738522,
        0xe851e48519585142850ea8508e8502e84fcb84f6484ef984e8c84e1b84da884d,
        0x3284cb984c3e84bc184b4284ac284a3f849bc84937848b084829847a18471784,
        0x68e8460384578844ec84461843d484348842bc8422f841a3841168408a83ffe8,
        0x3f7283ee783e5b83dd083d4683cbc83c3283ba983b2183a9983a128398b83905,
        0x8387f837fb83776836f383670835ee8356d834ec8346c833ed8336e832f18327,
        0x3831f78317c83101830878300e82f9582f1d82ea682e3082dbb82d4682cd282c,
        0x5e82bec82b7a82b0982a9882a29829ba8294c828de82871828058279a8272f82,
        0x6c58265b825f38258b82523824bd82457823f18238c82328822c582262821ff8,
        0x219e8213d820dc8207c8201d81fbe81f6081f0381ea681e4981dee81d9281d38,
        0x81cde81c8481c2b81bd281b7a81b2381acc81a7581a1f819ca8197581920818c,
        0xc8187981826817d38178181730816de8168e8163d815ee8159e8154f81501814,
        0xb38146581418813cb8137f81333812e88129c8125281207811be811748112b81,
        0x0e28109a810528100a80fc380f7c80f3680eef80eaa80e6480e1f80ddb80d968,
        0x0d5280d0e80ccb80c8880c4580c0380bc180b7f80b3e80afd80abc80a7c80a3c,
        0x809fc809bc8097d8093e80900808c1808838084680808807cb8078e807528071,
        0x5806d98069e8066280627805ec805b1805778053d80503804c98049080457804,
        0x1e803e5803ad803758033d80305802ce802978026080229801f3801bd8018780,
        0x1518011c800e6800b18007d80048800147ffdf7ffac7ff787ff447ff117fede7,
        0xfeab7fe787fe467fe147fde27fdb07fd7e7fd4d7fd1b7fcea7fcba7fc897fc58,
        0x7fc287fbf87fbc87fb997fb697fb3a7fb0b7fadc7faad7fa7e7fa507fa227f9f,
        0x47f9c67f9987f96a7f93d7f9107f8e37f8b67f8897f85d7f8307f8047f7d87f7,
        0xac7f7817f7557f72a7f6ff7f6d47f6a97f67e7f6537f6297f5ff7f5d57f5ab7f,
        0x5817f5577f52e7f5047f4db7f4b27f4897f4607f4387f40f7f3e77f3bf7f3977,
        0xf36f7f3477f31f7f2f87f2d17f2a97f2827f25b7f2357f20e7f1e77f1c17f19b,
        0x7f1747f14e7f1297f1037f0dd7f0b87f0927f06d7f0487f0237effe7efd97efb,
        0x57ef907ef6c7ef477ef237eeff7eedb7eeb87ee947ee707ee4d7ee2a7ee067ed,
        0xe37edc07ed9e7ed7b7ed587ed367ed137ecf17eccf7ecad7ec8b7ec697ec477e,
        0xc267ec047ebe37ebc17eba07eb7f7eb5e7eb3d7eb1c7eafc7eadb7eaba7ea9a7,
        0xea7a7ea5a7ea3a7ea1a7e9fa7e9da7e9ba7e99b7e97b7e95c7e93d7e91d7e8fe,
        0x7e8df7e8c07e8a27e8837e8647e8467e8277e8097e7eb7e7cd7e7ae7e7907e77,
        0x37e7557e7377e71a7e6fc7e6df7e6c17e6a47e6877e66a7e64d7e6307e6137e5,
        0xf67e5da7e5bd7e5a17e5847e5687e54c7e5307e5147e4f87e4dc7e4c07e4a47e,
        0x4887e46d7e4517e4367e41b7e4007e3e47e3c97e3ae7e3937e3797e35e7e3437,
        0xe3287e30e7e2f37e2d97e2bf7e2a57e28a7e2707e2567e23c7e2237e2097e1ef,
        0x7e1d67e1bc7e1a37e1897e1707e1577e13d7e1247e10b7e0f27e0d97e0c17e0a,
        0x87e08f7e0777e05e7e0467e02d7e0157dffd7dfe47dfcc7dfb47df9c7df847df,
        0x6c7df557df3d7df257df0e7def67dedf7dec77deb07de997de827de6b7de537d,
        0xe3c7de267de0f7ddf87dde17ddcb7ddb47dd9d7dd877dd707dd5a7dd447dd2e7,
        0xdd177dd017dceb7dcd57dcbf7dcaa7dc947dc7e7dc687dc537dc3d7dc287dc12,
        0x7dbfd7dbe87dbd27dbbd7dba87db937db7e7db697db547db3f7db2b7db167db0,
        0x17daed7dad87dac47daaf7da9b7da877da727da5e7da4a7da367da227da0e7d9,
        0xfa7d9e67d9d27d9be7d9ab7d9977d9847d9707d95d7d9497d9367d9227d90f7d,
        0x8fc7d8e97d8d67d8c37d8b07d89d7d88a7d8777d8647d8517d83f7d82c7d81a7,
        0xd8077d7f57d7e27d7d07d7be7d7ab7d7997d7877d7757d7637d7517d73f7d72d,
        0x7d71b7d7097d6f77d6e67d6d47d6c27d6b17d69f7d68e7d67d7d66b7d65a7d64,
        0x97d6377d6267d6157d6047d5f37d5e27d5d17d5c07d5b07d59f7d58e7d57d7d5,
        0x6d7d55c7d54c7d53b7d52b7d51a7d50a7d4fa7d4e97d4d97d4c97d4b97d4a97d,
        0x4997d4897d4797d4697d4597d4497d43a7d42a7d41a7d40b7d3fb7d3ec7d3dc7,
        0xd3cd7d3bd7d3ae7d39f7d3907d3807d3717d3627d3537d3447d3357d3267d317,
        0x7d3087d2fa7d2eb7d2dc7d2cd7d2bf7d2b07d2a27d2937d2857d2767d2687d25,
        0xa7d24b7d23d7d22f7d2217d2137d2057d1f77d1e97d1db7d1cd7d1bf7d1b17d1,
        0xa37d1967d1887d17a7d16d7d15f7d1527d1447d1377d1297d11c7d10f7d1027d,
        0x0f47d0e77d0da7d0cd7d0c07d0b37d0a67d0997d08c7d07f7d0727d0667d0597,
        0xd04c7d0407d0337d0267d01a7d00d7d0017cff47cfe87cfdc7cfd07cfc37cfb7,
        0x7cfab7cf9f7cf937cf877cf7b7cf6f7cf637cf577cf4b7cf3f7cf337cf287cf1,
        0xc7cf107cf057cef97ceee7cee27ced77cecb7cec07ceb57cea97ce9e7ce937ce,
        0x887ce7c7ce717ce667ce5b7ce507ce457ce3a7ce2f7ce257ce1a7ce0f7ce047c,
        0xdfa7cdef7cde47cdda7cdcf7cdc57cdba7cdb07cda67cd9b7cd917cd877cd7c7,
        0xcd727cd687cd5e7cd547cd4a7cd407cd367cd2c7cd227cd187cd0e7cd057ccfb,
        0x7ccf17cce87ccde7ccd47cccb7ccc17ccb87ccae7cca57cc9c7cc927cc897cc8,
        0x07cc777cc6d7cc647cc5b7cc527cc497cc407cc377cc2e7cc257cc1c7cc147cc,
        0x0b7cc027cbf97cbf17cbe87cbdf7cbd77cbce7cbc67cbbd7cbb57cbad7cba47c,
        0xb9c7cb947cb8c7cb837cb7b7cb737cb6b7cb637cb5b7cb537cb4b7cb437cb3b7,
        0xcb347cb2c7cb247cb1c7cb157cb0d7cb057cafe7caf67caef7cae77cae07cad9,
        0x7cad17caca7cac37cabb7cab47caad7caa67ca9f7ca987ca917ca8a7ca837ca7,
        0xc7ca757ca6e7ca677ca617ca5a7ca537ca4c7ca467ca3f7ca397ca327ca2c7ca,
        0x257ca1f7ca197ca127ca0c7ca067c9ff7c9f97c9f37c9ed7c9e77c9e17c9db7c,
        0x9d57c9cf7c9c97c9c37c9bd7c9b87c9b27c9ac7c9a67c9a17c99b7c9967c9907,
        0xc98b7c9857c9807c97a7c9757c9707c96a7c9657c9607c95b7c9567c9517c94c,
        0x7c9477c9427c93d7c9387c9337c92e7c9297c9257c9207c91b7c9177c9127c90,
        0xd7c9097c9047c9007c8fb7c8f77c8f37c8ee7c8ea7c8e67c8e27c8de7c8d97c8,
        0xd57c8d17c8cd7c8c97c8c57c8c17c8be7c8ba7c8b67c8b27c8ae7c8ab7c8a77c,
        0x8a47c8a07c89c7c8997c8967c8927c88f7c88b7c8887c8857c8827c87e7c87b7,
        0xc8787c8757c8727c86f7c86c7c8697c8667c8647c8617c85e7c85b7c8597c856,
        0x7c8537c8517c84e7c84c7c8497c8477c8457c8427c8407c83e7c83c7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8287c8267c8247c8227c8217c8,
        0x1f7c81d7c81c7c81a7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 245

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
        checkHeight grid (reachTick 210 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P245
