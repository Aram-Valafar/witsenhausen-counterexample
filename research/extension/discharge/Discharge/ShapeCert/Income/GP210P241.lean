import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fe843f9843f1843e5843d6843c4843ae843968437a8435b843388431,
        0x3842eb842c084292842628422e841f9841c0841858414884108840c684082840,
        0x3b83ff383fa983f5c83f0e83ebe83e6d83e1a83dc683d7083d1883cc083c6683,
        0xc0b83baf83b5283af483a9583a35839d48397383911838ae8384b837e7837838,
        0x371e836b983654835ee8358883522834bb83454833ee8338783320832b983252,
        0x831eb831848311d830b68304f82fe882f8282f1b82eb582e4f82de982d8482d1,
        0xe82cb982c5482bf082b8b82b2782ac482a60829fd8299a82938828d682874828,
        0x13827b282751826f18269182631825d28257482515824b78245a823fd823a082,
        0x343822e78228c82231821d68217c82122820c88206f8201681fbe81f6681f0f8,
        0x1eb881e6181e0b81db581d5f81d0a81cb681c6181c0e81bba81b6781b1581ac2,
        0x81a7081a1f819ce8197d8192d818dd8188d8183e817f0817a18175381705816b,
        0x88166b8161f815d3815878153b814f0814a68145b81411813c78137e81335812,
        0xed812a48125c81215811cd8118681140810fa810b48106e8102980fe480f9f80,
        0xf5b80f1780ed380e9080e4d80e0a80dc780d8580d4380d0280cc080c7f80c3f8,
        0x0bfe80bbe80b7e80b3f80b0080ac180a8280a4380a05809c78098a8094d8090f,
        0x808d3808968085a8081e807e2807a78076b80731806f6806bb80681806478060,
        0xd805d48059b8056280529804f0804b8804808044880411803d9803a28036b803,
        0x35802fe802c8802928025c80227801f1801bc80187801538011e800ea800b680,
        0x0828004e8001b7ffe87ffb57ff827ff4f7ff1d7feea7feb87fe877fe557fe237,
        0xfdf27fdc17fd907fd5f7fd2f7fcff7fcce7fc9e7fc6f7fc3f7fc107fbe07fbb1,
        0x7fb837fb547fb257faf77fac97fa9b7fa6d7fa3f7fa127f9e47f9b77f98a7f95,
        0xd7f9317f9047f8d87f8ac7f8807f8547f8287f7fc7f7d17f7a67f77b7f7507f7,
        0x257f6fa7f6d07f6a67f67b7f6517f6287f5fe7f5d47f5ab7f5827f5587f52f7f,
        0x5067f4de7f4b57f48d7f4647f43c7f4147f3ec7f3c57f39d7f3767f34e7f3277,
        0xf3007f2d97f2b27f28c7f2657f23f7f2187f1f27f1cc7f1a67f1807f15b7f135,
        0x7f1107f0ea7f0c57f0a07f07b7f0577f0327f00d7efe97efc57efa07ef7c7ef5,
        0x87ef357ef117eeed7eeca7eea67ee837ee607ee3d7ee1a7edf77edd47edb27ed,
        0x8f7ed6d7ed4b7ed287ed067ece47ecc37eca17ec7f7ec5e7ec3c7ec1b7ebfa7e,
        0xbd97ebb87eb977eb767eb557eb357eb147eaf47ead47eab37ea937ea737ea537,
        0xea347ea147e9f47e9d57e9b67e9967e9777e9587e9397e91a7e8fb7e8dc7e8be,
        0x7e89f7e8817e8627e8447e8267e8087e7ea7e7cc7e7ae7e7907e7737e7557e73,
        0x87e71a7e6fd7e6e07e6c27e6a57e6887e66c7e64f7e6327e6167e5f97e5dd7e5,
        0xc07e5a47e5887e56c7e5507e5347e5187e4fc7e4e07e4c57e4a97e48e7e4727e,
        0x4577e43c7e4217e4057e3ea7e3d07e3b57e39a7e37f7e3657e34a7e3307e3157,
        0xe2fb7e2e17e2c77e2ad7e2937e2797e25f7e2457e22b7e2127e1f87e1df7e1c5,
        0x7e1ac7e1937e1797e1607e1477e12e7e1157e0fd7e0e47e0cb7e0b27e09a7e08,
        0x17e0697e0517e0387e0207e0087dff07dfd87dfc07dfa87df907df787df617df,
        0x497df327df1a7df037deeb7ded47debd7dea67de8f7de787de617de4a7de337d,
        0xe1c7de057ddef7ddd87ddc27ddab7dd957dd7f7dd687dd527dd3c7dd267dd107,
        0xdcfa7dce47dcce7dcb87dca37dc8d7dc777dc627dc4c7dc377dc227dc0c7dbf7,
        0x7dbe27dbcd7dbb87dba37db8e7db797db647db4f7db3b7db267db117dafd7dae,
        0x87dad47dac07daab7da977da837da6f7da5b7da467da337da1f7da0b7d9f77d9,
        0xe37d9cf7d9bc7d9a87d9957d9817d96e7d95a7d9477d9347d9217d90d7d8fa7d,
        0x8e77d8d47d8c17d8ae7d89b7d8897d8767d8637d8517d83e7d82b7d8197d8077,
        0xd7f47d7e27d7d07d7bd7d7ab7d7997d7877d7757d7637d7517d73f7d72d7d71c,
        0x7d70a7d6f87d6e77d6d57d6c37d6b27d6a17d68f7d67e7d66d7d65b7d64a7d63,
        0x97d6287d6177d6067d5f57d5e47d5d37d5c27d5b27d5a17d5907d5807d56f7d5,
        0x5f7d54e7d53e7d52d7d51d7d50d7d4fc7d4ec7d4dc7d4cc7d4bc7d4ac7d49c7d,
        0x48c7d47c7d46c7d45d7d44d7d43d7d42e7d41e7d40e7d3ff7d3ef7d3e07d3d17,
        0xd3c17d3b27d3a37d3947d3847d3757d3667d3577d3487d3397d32a7d31c7d30d,
        0x7d2fe7d2ef7d2e17d2d27d2c47d2b57d2a67d2987d28a7d27b7d26d7d25f7d25,
        0x07d2427d2347d2267d2187d20a7d1fc7d1ee7d1e07d1d27d1c47d1b77d1a97d1,
        0x9b7d18e7d1807d1727d1657d1577d14a7d13d7d12f7d1227d1157d1077d0fa7d,
        0x0ed7d0e07d0d37d0c67d0b97d0ac7d09f7d0927d0857d0797d06c7d05f7d0527,
        0xd0467d0397d02d7d0207d0147d0077cffb7cfef7cfe27cfd67cfca7cfbe7cfb1,
        0x7cfa57cf997cf8d7cf817cf757cf697cf5e7cf527cf467cf3a7cf2e7cf237cf1,
        0x77cf0c7cf007cef57cee97cede7ced27cec77cebb7ceb07cea57ce9a7ce8f7ce,
        0x837ce787ce6d7ce627ce577ce4c7ce417ce377ce2c7ce217ce167ce0c7ce017c,
        0xdf67cdec7cde17cdd77cdcc7cdc27cdb77cdad7cda37cd987cd8e7cd847cd7a7,
        0xcd6f7cd657cd5b7cd517cd477cd3d7cd337cd297cd207cd167cd0c7cd027ccf9,
        0x7ccef7cce57ccdc7ccd27ccc97ccbf7ccb67ccac7cca37cc9a7cc907cc877cc7,
        0xe7cc757cc6c7cc627cc597cc507cc477cc3e7cc357cc2d7cc247cc1b7cc127cc,
        0x097cc017cbf87cbef7cbe77cbde7cbd67cbcd7cbc57cbbc7cbb47cbac7cba37c,
        0xb9b7cb937cb8b7cb837cb7a7cb727cb6a7cb627cb5a7cb527cb4a7cb437cb3b7,
        0xcb337cb2b7cb237cb1c7cb147cb0d7cb057cafd7caf67caee7cae77cae07cad8,
        0x7cad17caca7cac27cabb7cab47caad7caa67ca9f7ca987ca917ca8a7ca837ca7,
        0xc7ca757ca6e7ca677ca617ca5a7ca537ca4d7ca467ca3f7ca397ca327ca2c7ca,
        0x267ca1f7ca197ca127ca0c7ca067ca007c9fa7c9f37c9ed7c9e77c9e17c9db7c,
        0x9d57c9cf7c9ca7c9c47c9be7c9b87c9b27c9ad7c9a77c9a17c99c7c9967c9917,
        0xc98b7c9867c9807c97b7c9767c9707c96b7c9667c9617c95c7c9577c9517c94c,
        0x7c9477c9427c93d7c9397c9347c92f7c92a7c9257c9217c91c7c9177c9137c90,
        0xe7c90a7c9057c9017c8fc7c8f87c8f47c8ef7c8eb7c8e77c8e37c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8bb7c8b77c8b37c8af7c8ac7c8a87c,
        0x8a47c8a17c89d7c89a7c8967c8937c8907c88c7c8897c8867c8837c87f7c87c7,
        0xc8797c8767c8737c8707c86d7c86a7c8677c8647c8627c85f7c85c7c85a7c857,
        0x7c8547c8527c84f7c84d7c84a7c8487c8457c8437c8417c83f7c83c7c83a7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8287c8267c8257c8237c8217c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8157c8147c8137c8127c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843ff843fc843f5843eb843de843cd843b9843a2843888436a8434984326842f,
        0xf842d6842a98427a8424884213841dc841a28416684128840e7840a48405e840,
        0x1783fce83f8283f3583ee683e9683e4383df083d9b83d4483cec83c9383c3883,
        0xbdd83b8083b2383ac483a6583a05839a483942838df8387d83819837b5837508,
        0x36ec8368683621835bb83555834ee8348883421833ba83353832ec832858321e,
        0x831b783150830e9830828301b82fb582f4e82ee882e8282e1c82db682d5182ce,
        0xc82c8782c2282bbd82b5982af582a9282a2f829cc8296982907828a582843827,
        0xe28278182721826c18266182602825a382544824e6824888242b823ce8237182,
        0x315822b98225e82203821a98214f820f58209b8204381fea81f9281f3a81ee38,
        0x1e8c81e3681de081d8a81d3581ce081c8b81c3781be481b9181b3e81aeb81a99,
        0x81a48819f6819a58195581905818b58186681817817c88177a8172c816df8169,
        0x281645815f9815ad8156181516814cb8148081436813ec813a38135a81311812,
        0xc88128081238811f1811aa811638111d810d7810918104b8100680fc180f7d80,
        0xf3980ef580eb180e6e80e2b80de880da680d6480d2280ce180ca080c5f80c1e8,
        0x0bde80b9e80b5f80b1f80ae080aa180a6380a24809e6809a98096b8092e808f1,
        0x808b4808788083c80800807c4807898074e80713806d88069e806648062a805f,
        0x1805b78057e805458050d804d48049c804648042c803f5803be8038780350803,
        0x19802e3802ad80277802418020c801d7801a28016d8013880104800d08009c80,
        0x06880035800017ffce7ff9b7ff687ff367ff037fed17fe9f7fe6e7fe3c7fe0b7,
        0xfdda7fda97fd787fd477fd177fce67fcb67fc877fc577fc277fbf87fbc97fb9a,
        0x7fb6b7fb3c7fb0e7fae07fab27fa847fa567fa287f9fb7f9ce7f9a17f9747f94,
        0x77f91a7f8ee7f8c27f8967f86a7f83e7f8127f7e77f7bb7f7907f7657f73a7f7,
        0x107f6e57f6bb7f6917f6667f63c7f6137f5e97f5bf7f5967f56d7f5447f51b7f,
        0x4f27f4c97f4a17f4797f4507f4287f4007f3d87f3b17f3897f3627f33b7f3137,
        0xf2ec7f2c67f29f7f2787f2527f22b7f2057f1df7f1b97f1937f16e7f1487f122,
        0x7f0fd7f0d87f0b37f08e7f0697f0447f0207effb7efd77efb27ef8e7ef6a7ef4,
        0x67ef237eeff7eedb7eeb87ee957ee717ee4e7ee2b7ee087ede67edc37eda17ed,
        0x7e7ed5c7ed3a7ed177ecf57ecd47ecb27ec907ec6f7ec4d7ec2c7ec0a7ebe97e,
        0xbc87eba77eb867eb667eb457eb257eb047eae47eac47eaa37ea837ea637ea447,
        0xea247ea047e9e57e9c57e9a67e9877e9677e9487e9297e90a7e8ec7e8cd7e8ae,
        0x7e8907e8717e8537e8357e8177e7f97e7db7e7bd7e79f7e7817e7647e7467e72,
        0x97e70b7e6ee7e6d17e6b47e6977e67a7e65d7e6407e6247e6077e5eb7e5ce7e5,
        0xb27e5967e57a7e55e7e5427e5267e50a7e4ee7e4d27e4b77e49b7e4807e4657e,
        0x4497e42e7e4137e3f87e3dd7e3c27e3a77e38d7e3727e3577e33d7e3227e3087,
        0xe2ee7e2d47e2ba7e2a07e2867e26c7e2527e2387e21e7e2057e1eb7e1d27e1b9,
        0x7e19f7e1867e16d7e1547e13b7e1227e1097e0f07e0d77e0bf7e0a67e08e7e07,
        0x57e05d7e0447e02c7e0147dffc7dfe47dfcc7dfb47df9c7df847df6d7df557df,
        0x3d7df267df0e7def77dee07dec87deb17de9a7de837de6c7de557de3e7de287d,
        0xe117ddfa7dde47ddcd7ddb77dda07dd8a7dd737dd5d7dd477dd317dd1b7dd057,
        0xdcef7dcd97dcc37dcae7dc987dc827dc6d7dc577dc427dc2c7dc177dc027dbed,
        0x7dbd77dbc27dbad7db987db837db6f7db5a7db457db307db1c7db077daf37dad,
        0xe7daca7dab57daa17da8d7da797da657da507da3c7da297da157da017d9ed7d9,
        0xd97d9c67d9b27d99e7d98b7d9777d9647d9517d93d7d92a7d9177d9047d8f17d,
        0x8de7d8cb7d8b87d8a57d8927d87f7d86d7d85a7d8477d8357d8227d8107d7fd7,
        0xd7eb7d7d97d7c67d7b47d7a27d7907d77e7d76c7d75a7d7487d7367d7247d713,
        0x7d7017d6ef7d6de7d6cc7d6bb7d6a97d6987d6867d6757d6647d6537d6427d63,
        0x07d61f7d60e7d5fd7d5ec7d5dc7d5cb7d5ba7d5a97d5997d5887d5777d5677d5,
        0x567d5467d5357d5257d5157d5057d4f47d4e47d4d47d4c47d4b47d4a47d4947d,
        0x4847d4747d4647d4557d4457d4357d4267d4167d4077d3f77d3e87d3d87d3c97,
        0xd3ba7d3aa7d39b7d38c7d37d7d36e7d35f7d3507d3417d3327d3237d3147d305,
        0x7d2f77d2e87d2d97d2cb7d2bc7d2ae7d29f7d2917d2827d2747d2667d2587d24,
        0x97d23b7d22d7d21f7d2117d2037d1f57d1e77d1d97d1cb7d1be7d1b07d1a27d1,
        0x947d1877d1797d16c7d15e7d1517d1437d1367d1297d11b7d10e7d1017d0f47d,
        0x0e77d0d97d0cc7d0bf7d0b27d0a57d0997d08c7d07f7d0727d0657d0597d04c7,
        0xd0407d0337d0267d01a7d00e7d0017cff57cfe87cfdc7cfd07cfc47cfb87cfab,
        0x7cf9f7cf937cf877cf7b7cf6f7cf637cf587cf4c7cf407cf347cf297cf1d7cf1,
        0x17cf067cefa7ceef7cee37ced87cecd7cec17ceb67ceab7ce9f7ce947ce897ce,
        0x7e7ce737ce687ce5d7ce527ce477ce3c7ce317ce267ce1c7ce117ce067cdfc7c,
        0xdf17cde67cddc7cdd17cdc77cdbc7cdb27cda87cd9d7cd937cd897cd7f7cd747,
        0xcd6a7cd607cd567cd4c7cd427cd387cd2e7cd257cd1b7cd117cd077ccfd7ccf4,
        0x7ccea7cce07ccd77cccd7ccc47ccba7ccb17cca87cc9e7cc957cc8c7cc827cc7,
        0x97cc707cc677cc5e7cc557cc4c7cc437cc3a7cc317cc287cc1f7cc177cc0e7cc,
        0x057cbfc7cbf47cbeb7cbe37cbda7cbd17cbc97cbc17cbb87cbb07cba87cb9f7c,
        0xb977cb8f7cb877cb7e7cb767cb6e7cb667cb5e7cb567cb4e7cb467cb3f7cb377,
        0xcb2f7cb277cb207cb187cb107cb097cb017cafa7caf27caeb7cae37cadc7cad5,
        0x7cacd7cac67cabf7cab87cab07caa97caa27ca9b7ca947ca8d7ca867ca7f7ca7,
        0x87ca727ca6b7ca647ca5d7ca577ca507ca497ca437ca3c7ca367ca2f7ca297ca,
        0x227ca1c7ca167ca0f7ca097ca037c9fd7c9f77c9f07c9ea7c9e47c9de7c9d87c,
        0x9d27c9cc7c9c77c9c17c9bb7c9b57c9b07c9aa7c9a47c99f7c9997c9947c98e7,
        0xc9897c9837c97e7c9787c9737c96e7c9697c9637c95e7c9597c9547c94f7c94a,
        0x7c9457c9407c93b7c9367c9317c92d7c9287c9237c91e7c91a7c9157c9107c90,
        0xc7c9077c9037c8fe7c8fa7c8f67c8f17c8ed7c8e97c8e57c8e07c8dc7c8d87c8,
        0xd47c8d07c8cc7c8c87c8c47c8c07c8bd7c8b97c8b57c8b17c8ae7c8aa7c8a67c,
        0x8a37c89f7c89c7c8987c8957c8917c88e7c88b7c8877c8847c8817c87e7c87b7,
        0xc8787c8757c8727c86f7c86c7c8697c8667c8637c8607c85e7c85b7c8587c856,
        0x7c8537c8507c84e7c84b7c8497c8477c8447c8427c8407c83d7c83b7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8277c8267c8247c8227c8217c8,
        0x1f7c81d7c81c7c81a7c8197c8177c8167c8157c8137c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8067c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 241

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
        checkHeight grid (reachTick 210 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P241
