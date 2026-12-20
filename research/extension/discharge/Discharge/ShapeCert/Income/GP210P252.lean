import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086ff786fdb86fad86f6d86f1c86ebc86e4b86dcb86d3e86ca386bfc86b4,
        0xb86a90869cc868ff8682c867528667386590864a8863bd862d1861e2860f1860,
        0x0085f0e85e1b85d2985c3785b4685a5685967858798578e856a3855ba854d485,
        0x3ee8530c8522b8514c8506f84f9584ebd84de684d1384c4184b7284aa5849d98,
        0x49118484a84786846c4846038454584489843d08431884262841ae840fc8404c,
        0x83f9e83ef283e4783d9f83cf883c5383bb083b0e83a6e839d08393383898837f,
        0xe83766836d08363b835a78351583485833f583367832db83250831c68313d830,
        0xb68303082fab82f2782ea582e2382da382d2482ca682c2a82bae82b3382aba82,
        0xa41829c982953828dd82869827f58278282711826a082630825c182552824e58,
        0x24798240d823a282338822cf82267821ff8219882132820cd820688200581fa1,
        0x81f3f81edd81e7c81e1c81dbc81d5d81cff81ca181c4481be881b8c81b3181ad,
        0x781a7d81a23819cb819728191b818c48186d81817817c28176d81719816c5816,
        0x728161f815cd8157c8152a814da8148a8143a813eb8139c8134d81300812b281,
        0x26581219811cd8118181136810eb810a1810578100e80fc580f7c80f3480eec8,
        0x0ea580e5d80e1780dd080d8b80d4580d0080cbb80c7780c3380bef80bac80b69,
        0x80b2680ae480aa280a6080a1f809de8099d8095d8091d808dd8089e8085f8082,
        0x0807e2807a48076680729806eb806af8067280636805fa805be8058280547805,
        0x0c804d2804978045d80424803ea803b1803788033f80307802ce802968025f80,
        0x227801f0801b9801828014c80116800e0800aa800748003f8000a7ffd57ffa17,
        0xff6c7ff387ff047fed07fe9d7fe6a7fe377fe047fdd17fd9f7fd6d7fd3b7fd09,
        0x7fcd77fca67fc757fc447fc137fbe27fbb27fb827fb527fb227faf37fac37fa9,
        0x47fa657fa367fa077f9d97f9ab7f97d7f94f7f9217f8f37f8c67f8997f86c7f8,
        0x3f7f8127f7e67f7b97f78d7f7617f7357f70a7f6de7f6b37f6887f65d7f6327f,
        0x6077f5dc7f5b27f5887f55e7f5347f50a7f4e07f4b77f48e7f4657f43c7f4137,
        0xf3ea7f3c17f3997f3717f3497f3217f2f97f2d17f2aa7f2827f25b7f2347f20d,
        0x7f1e67f1bf7f1997f1727f14c7f1267f1007f0da7f0b47f08e7f0697f0437f01,
        0xe7eff97efd47efaf7ef8a7ef667ef417ef1d7eef87eed47eeb07ee8c7ee687ee,
        0x457ee217edfe7eddb7edb77ed947ed717ed4e7ed2c7ed097ece77ecc47eca27e,
        0xc807ec5e7ec3c7ec1a7ebf87ebd77ebb57eb947eb727eb517eb307eb0f7eaee7,
        0xeace7eaad7ea8c7ea6c7ea4c7ea2b7ea0b7e9eb7e9cb7e9ab7e98c7e96c7e94d,
        0x7e92d7e90e7e8ef7e8cf7e8b07e8917e8737e8547e8357e8177e7f87e7da7e7b,
        0xc7e79d7e77f7e7617e7437e7267e7087e6ea7e6cd7e6af7e6927e6757e6577e6,
        0x3a7e61d7e6007e5e47e5c77e5aa7e58e7e5717e5557e5387e51c7e5007e4e47e,
        0x4c87e4ac7e4907e4747e4597e43d7e4227e4067e3eb7e3d07e3b57e39a7e37f7,
        0xe3647e3497e32e7e3137e2f97e2de7e2c47e2aa7e28f7e2757e25b7e2417e227,
        0x7e20d7e1f37e1d97e1c07e1a67e18d7e1737e15a7e1407e1277e10e7e0f57e0d,
        0xc7e0c37e0aa7e0917e0797e0607e0477e02f7e0167dffe7dfe67dfcd7dfb57df,
        0x9d7df857df6d7df557df3d7df267df0e7def67dedf7dec77deb07de997de817d,
        0xe6a7de537de3c7de257de0e7ddf77dde07ddc97ddb37dd9c7dd867dd6f7dd597,
        0xdd427dd2c7dd167dd007dce97dcd37dcbd7dca77dc927dc7c7dc667dc507dc3b,
        0x7dc257dc107dbfa7dbe57dbcf7dbba7dba57db907db7b7db667db517db3c7db2,
        0x77db127dafe7dae97dad47dac07daab7da977da827da6e7da5a7da467da317da,
        0x1d7da097d9f57d9e17d9ce7d9ba7d9a67d9927d97f7d96b7d9577d9447d9317d,
        0x91d7d90a7d8f77d8e37d8d07d8bd7d8aa7d8977d8847d8717d85e7d84c7d8397,
        0xd8267d8147d8017d7ef7d7dc7d7ca7d7b77d7a57d7937d7817d76e7d75c7d74a,
        0x7d7387d7267d7147d7037d6f17d6df7d6cd7d6bc7d6aa7d6997d6877d6767d66,
        0x47d6537d6427d6307d61f7d60e7d5fd7d5ec7d5db7d5ca7d5b97d5a87d5977d5,
        0x877d5767d5657d5557d5447d5337d5237d5137d5027d4f27d4e27d4d17d4c17d,
        0x4b17d4a17d4917d4817d4717d4617d4517d4417d4327d4227d4127d4037d3f37,
        0xd3e37d3d47d3c57d3b57d3a67d3967d3877d3787d3697d35a7d34b7d33c7d32d,
        0x7d31e7d30f7d3007d2f17d2e27d2d47d2c57d2b67d2a87d2997d28b7d27c7d26,
        0xe7d25f7d2517d2437d2347d2267d2187d20a7d1fc7d1ee7d1e07d1d27d1c47d1,
        0xb67d1a87d19a7d18d7d17f7d1717d1647d1567d1497d13b7d12e7d1207d1137d,
        0x1067d0f87d0eb7d0de7d0d17d0c47d0b77d0aa7d09d7d0907d0837d0767d0697,
        0xd05c7d0507d0437d0367d02a7d01d7d0117d0047cff87cfeb7cfdf7cfd37cfc6,
        0x7cfba7cfae7cfa27cf967cf897cf7d7cf717cf657cf597cf4e7cf427cf367cf2,
        0xa7cf1e7cf137cf077cefb7cef07cee47ced97cecd7cec27ceb77ceab7cea07ce,
        0x957ce897ce7e7ce737ce687ce5d7ce527ce477ce3c7ce317ce267ce1b7ce117c,
        0xe067cdfb7cdf07cde67cddb7cdd17cdc67cdbc7cdb17cda77cd9c7cd927cd887,
        0xcd7e7cd737cd697cd5f7cd557cd4b7cd417cd377cd2d7cd237cd197cd0f7cd05,
        0x7ccfc7ccf27cce87ccdf7ccd57cccb7ccc27ccb87ccaf7cca57cc9c7cc937cc8,
        0x97cc807cc777cc6e7cc647cc5b7cc527cc497cc407cc377cc2e7cc257cc1c7cc,
        0x147cc0b7cc027cbf97cbf17cbe87cbdf7cbd77cbce7cbc67cbbd7cbb57cbad7c,
        0xba47cb9c7cb947cb8b7cb837cb7b7cb737cb6b7cb637cb5b7cb537cb4b7cb437,
        0xcb3b7cb337cb2b7cb247cb1c7cb147cb0c7cb057cafd7caf67caee7cae77cadf,
        0x7cad87cad17cac97cac27cabb7cab37caac7caa57ca9e7ca977ca907ca897ca8,
        0x27ca7b7ca747ca6d7ca667ca607ca597ca527ca4c7ca457ca3e7ca387ca317ca,
        0x2b7ca247ca1e7ca187ca117ca0b7ca057c9fe7c9f87c9f27c9ec7c9e67c9e07c,
        0x9da7c9d47c9ce7c9c87c9c27c9bc7c9b77c9b17c9ab7c9a57c9a07c99a7c9957,
        0xc98f7c98a7c9847c97f7c9797c9747c96f7c9697c9647c95f7c95a7c9557c950,
        0x7c94a7c9457c9407c93c7c9377c9327c92d7c9287c9237c91f7c91a7c9157c91,
        0x17c90c7c9087c9037c8ff7c8fa7c8f67c8f27c8ed7c8e97c8e57c8e07c8dc7c8,
        0xd87c8d47c8d07c8cc7c8c87c8c47c8c07c8bc7c8b97c8b57c8b17c8ad7c8aa7c,
        0x8a67c8a27c89f7c89b7c8987c8947c8917c88e7c88a7c8877c8847c8817c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8637c8607c85d7c85a7c858,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8447c8417c83f7c83d7c83b7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8297c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8097c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ffb86fe986fc486f8d86f4586eec86e8386e0b86d8486cf086c4f86ba386ae,
        0xd86a2d8696486894867be866e2866008651b864328634686258861688607785f,
        0x8685e9385da185caf85bbd85acd859de858ef85803857178562e855468546085,
        0x37c8529a851ba850dc8500184f2884e5184d7c84ca984bd984b0a84a3e849748,
        0x48ad847e78472484663845a4844e78442c84373842bc8420784155840a483ff5,
        0x83f4783e9c83df383d4b83ca583c0183b5e83abe83a1e83981838e58384b837b,
        0x28371b83685835f18355e834cd8343d833ae83321832958320a83181830f9830,
        0x7382fed82f6982ee682e6482de382d6382ce582c6882beb82b7082af682a7d82,
        0xa058298e82918828a38282f827bb82749826d882667825f8825898251c824af8,
        0x2443823d78236d823048229b82233821cc82165820ff8209a8203681fd381f70,
        0x81f0e81ead81e4c81dec81d8d81d2e81cd081c7381c1681bba81b5f81b0481aa,
        0x981a50819f78199e81947818ef8189881842817ed8179881743816ef8169c816,
        0x49815f6815a48155381502814b18146281412813c38137581326812d98128c81,
        0x23f811f3811a78115c81111810c68107c8103280fe980fa080f5880f1080ec88,
        0x0e8180e3a80df480dad80d6880d2280cdd80c9980c5580c1180bcd80b8a80b47,
        0x80b0580ac380a8180a3f809fe809be8097d8093d808fd808be8087e808408080,
        0x1807c380785807478070a806cd806908065480618805dc805a0805658052a804,
        0xef804b58047a8044080407803cd803948035b80323802ea802b28027a8024380,
        0x20c801d48019e8016780131800fb800c58008f8005a800247fff07ffbb7ff867,
        0xff527ff1e7feea7feb77fe837fe507fe1d7fdea7fdb87fd867fd547fd227fcf0,
        0x7fcbf7fc8d7fc5c7fc2b7fbfb7fbca7fb9a7fb6a7fb3a7fb0a7fadb7faab7fa7,
        0xc7fa4d7fa1f7f9f07f9c27f9947f9667f9387f90a7f8dd7f8af7f8827f8557f8,
        0x287f7fc7f7cf7f7a37f7777f74b7f71f7f6f47f6c87f69d7f6727f6477f61c7f,
        0x5f27f5c77f59d7f5737f5497f51f7f4f57f4cc7f4a27f4797f4507f4277f3fe7,
        0xf3d67f3ad7f3857f35d7f3357f30d7f2e57f2bd7f2967f26f7f2477f2207f1f9,
        0x7f1d37f1ac7f1857f15f7f1397f1137f0ed7f0c77f0a17f07b7f0567f0317f00,
        0xb7efe67efc17ef9d7ef787ef537ef2f7ef0a7eee67eec27ee9e7ee7a7ee577ee,
        0x337ee107edec7edc97eda67ed837ed607ed3d7ed1a7ecf87ecd57ecb37ec917e,
        0xc6f7ec4d7ec2b7ec097ebe77ebc67eba47eb837eb627eb417eb207eaff7eade7,
        0xeabd7ea9d7ea7c7ea5c7ea3c7ea1b7e9fb7e9db7e9bb7e99c7e97c7e95c7e93d,
        0x7e91d7e8fe7e8df7e8c07e8a17e8827e8637e8457e8267e8077e7e97e7cb7e7a,
        0xc7e78e7e7707e7527e7347e7177e6f97e6db7e6be7e6a07e6837e6667e6497e6,
        0x2c7e60f7e5f27e5d57e5b87e59c7e57f7e5637e5467e52a7e50e7e4f27e4d67e,
        0x4ba7e49e7e4827e4677e44b7e4307e4147e3f97e3dd7e3c27e3a77e38c7e3717,
        0xe3567e33b7e3217e3067e2ec7e2d17e2b77e29c7e2827e2687e24e7e2347e21a,
        0x7e2007e1e67e1cd7e1b37e1997e1807e1667e14d7e1347e11b7e1017e0e87e0c,
        0xf7e0b77e09e7e0857e06c7e0547e03b7e0237e00a7dff27dfda7dfc17dfa97df,
        0x917df797df617df497df327df1a7df027deeb7ded37debc7dea47de8d7de767d,
        0xe5f7de477de307de197de027ddec7ddd57ddbe7dda77dd917dd7a7dd647dd4d7,
        0xdd377dd217dd0b7dcf47dcde7dcc87dcb27dc9c7dc877dc717dc5b7dc457dc30,
        0x7dc1a7dc057dbef7dbda7dbc57dbb07db9a7db857db707db5b7db467db317db1,
        0xd7db087daf37dadf7daca7dab57daa17da8d7da787da647da507da3b7da277da,
        0x137d9ff7d9eb7d9d77d9c47d9b07d99c7d9887d9757d9617d94e7d93a7d9277d,
        0x9147d9007d8ed7d8da7d8c77d8b47d8a17d88e7d87b7d8687d8557d8427d8307,
        0xd81d7d80a7d7f87d7e57d7d37d7c07d7ae7d79c7d78a7d7777d7657d7537d741,
        0x7d72f7d71d7d70b7d6fa7d6e87d6d67d6c47d6b37d6a17d6907d67e7d66d7d65,
        0xc7d64a7d6397d6287d6177d6057d5f47d5e37d5d27d5c17d5b17d5a07d58f7d5,
        0x7e7d56e7d55d7d54c7d53c7d52b7d51b7d50a7d4fa7d4ea7d4d97d4c97d4b97d,
        0x4a97d4997d4897d4797d4697d4597d4497d43a7d42a7d41a7d40a7d3fb7d3eb7,
        0xd3dc7d3cc7d3bd7d3ad7d39e7d38f7d3807d3707d3617d3527d3437d3347d325,
        0x7d3167d3077d2f87d2ea7d2db7d2cc7d2be7d2af7d2a07d2927d2837d2757d26,
        0x67d2587d24a7d23c7d22d7d21f7d2117d2037d1f57d1e77d1d97d1cb7d1bd7d1,
        0xaf7d1a17d1947d1867d1787d16b7d15d7d14f7d1427d1357d1277d11a7d10c7d,
        0x0ff7d0f27d0e57d0d77d0ca7d0bd7d0b07d0a37d0967d0897d07c7d0707d0637,
        0xd0567d0497d03d7d0307d0237d0177d00a7cffe7cff17cfe57cfd97cfcc7cfc0,
        0x7cfb47cfa87cf9c7cf8f7cf837cf777cf6b7cf5f7cf547cf487cf3c7cf307cf2,
        0x47cf197cf0d7cf017cef67ceea7cedf7ced37cec87cebc7ceb17cea67ce9a7ce,
        0x8f7ce847ce797ce6e7ce637ce577ce4c7ce427ce377ce2c7ce217ce167ce0b7c,
        0xe017cdf67cdeb7cde17cdd67cdcb7cdc17cdb67cdac7cda27cd977cd8d7cd837,
        0xcd787cd6e7cd647cd5a7cd507cd467cd3c7cd327cd287cd1e7cd147cd0a7cd01,
        0x7ccf77cced7cce37ccda7ccd07ccc77ccbd7ccb47ccaa7cca17cc977cc8e7cc8,
        0x57cc7b7cc727cc697cc607cc577cc4e7cc457cc3c7cc337cc2a7cc217cc187cc,
        0x0f7cc067cbfe7cbf57cbec7cbe47cbdb7cbd37cbca7cbc27cbb97cbb17cba87c,
        0xba07cb987cb8f7cb877cb7f7cb777cb6f7cb677cb5f7cb577cb4f7cb477cb3f7,
        0xcb377cb2f7cb277cb207cb187cb107cb097cb017caf97caf27caea7cae37cadc,
        0x7cad47cacd7cac67cabe7cab77cab07caa97caa27ca9a7ca937ca8c7ca857ca7,
        0xf7ca787ca717ca6a7ca637ca5c7ca567ca4f7ca487ca427ca3b7ca357ca2e7ca,
        0x287ca217ca1b7ca147ca0e7ca087ca027c9fb7c9f57c9ef7c9e97c9e37c9dd7c,
        0x9d77c9d17c9cb7c9c57c9bf7c9b97c9b47c9ae7c9a87c9a37c99d7c9977c9927,
        0xc98c7c9877c9817c97c7c9777c9717c96c7c9677c9627c95c7c9577c9527c94d,
        0x7c9487c9437c93e7c9397c9347c92f7c92b7c9267c9217c91c7c9187c9137c90,
        0xe7c90a7c9057c9017c8fc7c8f87c8f47c8ef7c8eb7c8e77c8e37c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8ba7c8b77c8b37c8af7c8ac7c8a87c,
        0x8a47c8a17c89d7c89a7c8967c8937c88f7c88c7c8897c8857c8827c87f7c87c7,
        0xc8797c8767c8737c8707c86d7c86a7c8677c8647c8617c85e7c85c7c8597c856,
        0x7c8547c8517c84f7c84c7c84a7c8477c8457c8437c8407c83e7c83c7c83a7c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c82a7c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81b7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 252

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
        checkHeight grid (reachTick 210 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P252
