import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bfe84bf784beb84bdb84bc784baf84b9184b7084b4a84b2084af384ac,
        0x184a8b84a5284a14849d48499084949848fe848b0848608480c847b68475d847,
        0x02846a584645845e38457f84519844b284449843de8437284304842958422684,
        0x1b584143840d08405c83fe883f7383efd83e8783e1083d9983d2183caa83c328,
        0x3bba83b4283ac983a51839d983960838e883870837f88378083709836918361a,
        0x835a48352d834b783441833cc83357832e28326e831fa8318783114830a28303,
        0x082fbe82f4d82edd82e6d82dfd82d8e82d2082cb282c4582bd882b6c82b0082a,
        0x9582a2b829c082957828ee828868281e827b782750826ea826848261f825ba82,
        0x556824f3824908242e823cc8236b8230a822aa8224a821eb8218c8212e820d18,
        0x20748201781fbb81f6081f0581eaa81e5081df781d9e81d4581ced81c9681c3f,
        0x81be881b9281b3c81ae781a9281a3e819ea8199781944818f2818a08184e817f,
        0xd817ac8175c8170c816bd8166e8161f815d18158381536814e98149c81450814,
        0x04813b98136e81323812d98128f81246811fd811b48116c81124810dc8109581,
        0x04e8100780fc180f7b80f3680ef080eac80e6780e2380ddf80d9c80d5880d168,
        0x0cd380c9180c4f80c0d80bcc80b8b80b4a80b0a80aca80a8a80a4b80a0c809cd,
        0x8098e8095080912808d4808978085a8081d807e0807a4807688072c806f0806b,
        0x58067a8063f80605805cb80591805578051e804e4804ab804738043a80402803,
        0xca803928035b80324802ed802b68027f8024980213801dd801a7801728013d80,
        0x108800d38009e8006a80036800027ffce7ff9b7ff687ff357ff027fecf7fe9d7,
        0xfe6a7fe387fe077fdd57fda37fd727fd417fd107fce07fcaf7fc7f7fc4f7fc1f,
        0x7fbef7fbc07fb907fb617fb327fb037fad57faa67fa787fa4a7fa1c7f9ee7f9c,
        0x07f9937f9667f9397f90c7f8df7f8b37f8867f85a7f82e7f8027f7d67f7ab7f7,
        0x7f7f7547f7297f6fe7f6d37f6a87f67e7f6537f6297f5ff7f5d57f5ac7f5827f,
        0x5597f52f7f5067f4dd7f4b47f48c7f4637f43b7f4127f3ea7f3c27f39a7f3737,
        0xf34b7f3237f2fc7f2d57f2ae7f2877f2607f23a7f2137f1ed7f1c67f1a07f17a,
        0x7f1547f12f7f1097f0e47f0be7f0997f0747f04f7f02a7f0057efe17efbc7ef9,
        0x87ef747ef4f7ef2b7ef077eee47eec07ee9c7ee797ee567ee337ee0f7edec7ed,
        0xca7eda77ed847ed627ed3f7ed1d7ecfb7ecd97ecb77ec957ec737ec517ec307e,
        0xc0e7ebed7ebcc7ebab7eb8a7eb697eb487eb277eb077eae67eac67eaa57ea857,
        0xea657ea457ea257ea057e9e67e9c67e9a77e9877e9687e9497e92a7e90b7e8ec,
        0x7e8cd7e8ae7e88f7e8717e8527e8347e8167e7f87e7d97e7bb7e79e7e7807e76,
        0x27e7447e7277e7097e6ec7e6cf7e6b17e6947e6777e65a7e63e7e6217e6047e5,
        0xe77e5cb7e5af7e5927e5767e55a7e53e7e5227e5067e4ea7e4ce7e4b27e4977e,
        0x47b7e4607e4457e4297e40e7e3f37e3d87e3bd7e3a27e3877e36c7e3527e3377,
        0xe31d7e3027e2e87e2ce7e2b47e2997e27f7e2657e24c7e2327e2187e1fe7e1e5,
        0x7e1cb7e1b27e1987e17f7e1667e14d7e1347e11b7e1027e0e97e0d07e0b77e09,
        0xf7e0867e06d7e0557e03d7e0247e00c7dff47dfdc7dfc47dfac7df947df7c7df,
        0x647df4d7df357df1d7df067deee7ded77dec07dea97de917de7a7de637de4c7d,
        0xe357de1e7de087ddf17ddda7ddc47ddad7dd977dd807dd6a7dd547dd3e7dd277,
        0xdd117dcfb7dce57dccf7dcba7dca47dc8e7dc787dc637dc4d7dc387dc227dc0d,
        0x7dbf87dbe27dbcd7dbb87dba37db8e7db797db647db4f7db3b7db267db117daf,
        0xd7dae87dad47dabf7daab7da967da827da6e7da5a7da467da327da1e7da0a7d9,
        0xf67d9e27d9ce7d9bb7d9a77d9937d9807d96c7d9597d9467d9327d91f7d90c7d,
        0x8f97d8e67d8d27d8bf7d8ad7d89a7d8877d8747d8617d84f7d83c7d8297d8177,
        0xd8047d7f27d7e07d7cd7d7bb7d7a97d7977d7847d7727d7607d74e7d73d7d72b,
        0x7d7197d7077d6f57d6e47d6d27d6c17d6af7d69e7d68c7d67b7d6697d6587d64,
        0x77d6367d6257d6147d6037d5f27d5e17d5d07d5bf7d5ae7d59d7d58d7d57c7d5,
        0x6b7d55b7d54a7d53a7d52a7d5197d5097d4f97d4e87d4d87d4c87d4b87d4a87d,
        0x4987d4887d4787d4687d4597d4497d4397d4297d41a7d40a7d3fb7d3eb7d3dc7,
        0xd3cc7d3bd7d3ae7d39e7d38f7d3807d3717d3627d3537d3447d3357d3267d317,
        0x7d3087d2fa7d2eb7d2dc7d2cd7d2bf7d2b07d2a27d2937d2857d2777d2687d25,
        0xa7d24c7d23d7d22f7d2217d2137d2057d1f77d1e97d1db7d1cd7d1bf7d1b27d1,
        0xa47d1967d1897d17b7d16d7d1607d1527d1457d1377d12a7d11d7d10f7d1027d,
        0x0f57d0e87d0db7d0ce7d0c17d0b47d0a77d09a7d08d7d0807d0737d0677d05a7,
        0xd04d7d0407d0347d0277d01b7d00e7d0027cff67cfe97cfdd7cfd17cfc47cfb8,
        0x7cfac7cfa07cf947cf887cf7c7cf707cf647cf587cf4c7cf407cf357cf297cf1,
        0xd7cf127cf067cefb7ceef7cee47ced87cecd7cec17ceb67ceab7ce9f7ce947ce,
        0x897ce7e7ce737ce687ce5d7ce527ce477ce3c7ce317ce267ce1b7ce117ce067c,
        0xdfb7cdf17cde67cddb7cdd17cdc67cdbc7cdb27cda77cd9d7cd937cd887cd7e7,
        0xcd747cd6a7cd607cd567cd4c7cd427cd387cd2e7cd247cd1a7cd107cd067ccfd,
        0x7ccf37cce97cce07ccd67cccd7ccc37ccba7ccb07cca77cc9d7cc947cc8b7cc8,
        0x27cc787cc6f7cc667cc5d7cc547cc4b7cc427cc397cc307cc277cc1e7cc157cc,
        0x0d7cc047cbfb7cbf37cbea7cbe17cbd97cbd07cbc87cbbf7cbb77cbaf7cba67c,
        0xb9e7cb967cb8e7cb857cb7d7cb757cb6d7cb657cb5d7cb557cb4d7cb457cb3d7,
        0xcb367cb2e7cb267cb1e7cb177cb0f7cb077cb007caf87caf17cae97cae27cadb,
        0x7cad37cacc7cac57cabd7cab67caaf7caa87caa17ca9a7ca937ca8c7ca857ca7,
        0xe7ca777ca707ca697ca637ca5c7ca557ca4e7ca487ca417ca3b7ca347ca2e7ca,
        0x277ca217ca1a7ca147ca0e7ca087ca017c9fb7c9f57c9ef7c9e97c9e37c9dd7c,
        0x9d77c9d17c9cb7c9c57c9bf7c9b97c9b47c9ae7c9a87c9a37c99d7c9987c9927,
        0xc98d7c9877c9827c97c7c9777c9727c96c7c9677c9627c95d7c9587c9527c94d,
        0x7c9487c9437c93e7c93a7c9357c9307c92b7c9267c9227c91d7c9187c9147c90,
        0xf7c90a7c9067c9017c8fd7c8f97c8f47c8f07c8ec7c8e77c8e37c8df7c8db7c8,
        0xd77c8d37c8cf7c8cb7c8c77c8c37c8bf7c8bb7c8b77c8b47c8b07c8ac7c8a97c,
        0x8a57c8a17c89e7c89a7c8977c8947c8907c88d7c8897c8867c8837c8807c87d7,
        0xc87a7c8767c8737c8707c86d7c86b7c8687c8657c8627c85f7c85c7c85a7c857,
        0x7c8557c8527c84f7c84d7c84a7c8487c8467c8437c8417c83f7c83c7c83a7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8287c8277c8257c8237c8217c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8157c8147c8137c8127c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bff84bfa84bf184be384bd184bbb84ba084b8184b5d84b3584b0984ada84aa,
        0x684a6e84a33849f4849b28496c84923848d78488884836847e18478a84730846,
        0xd38467584614845b18454c844e58447d84413843a88433b842cd8425d841ed84,
        0x17b84109840968402283fad83f3883ec283e4b83dd483d5d83ce583c6e83bf68,
        0x3b7d83b0583a8d83a148399c83924838ac83834837bc83744836cd83656835df,
        0x83568834f28347c83406833918331c832a883234831c08314d830da8306882ff,
        0x782f8582f1582ea582e3582dc682d5782ce982c7b82c0e82ba282b3682aca82a,
        0x60829f58298c82922828ba82852827ea827838271d826b782651825ed8258882,
        0x525824c18245f823fd8239b8233a822da8227a8221a821bc8215d820ff820a28,
        0x204581fe981f8d81f3281ed781e7d81e2381dca81d7181d1981cc181c6a81c13,
        0x81bbd81b6781b1281abd81a6881a14819c08196d8191b818c88187781825817d,
        0x48178481734816e48169581646815f8815aa8155c8150f814c2814768142a813,
        0xde8139381348812fe812b48126a81221811d8811908114881100810b88107181,
        0x02a80fe480f9e80f5880f1380ece80e8980e4580e0180dbd80d7a80d3780cf48,
        0x0cb280c7080c2e80bed80bab80b6b80b2a80aea80aaa80a6a80a2b809ec809ad,
        0x8096f80931808f3808b5808788083b807fe807c2807868074a8070e806d38069,
        0x88065d80622805e8805ae805748053a80501804c88048f804568041e803e6803,
        0xae803778033f80308802d18029a802648022e801f8801c28018d801578012280,
        0x0ed800b980084800508001c7ffe87ffb57ff817ff4e7ff1b7fee87feb67fe837,
        0xfe517fe1f7fdee7fdbc7fd8b7fd5a7fd297fcf87fcc77fc977fc677fc377fc07,
        0x7fbd77fba87fb797fb4a7fb1b7faec7fabd7fa8f7fa617fa337fa057f9d77f9a,
        0xa7f97c7f94f7f9227f8f57f8c97f89c7f8707f8447f8187f7ec7f7c07f7957f7,
        0x697f73e7f7137f6e87f6be7f6937f6697f63e7f6147f5ea7f5c07f5977f56d7f,
        0x5447f51b7f4f27f4c97f4a07f4777f44f7f4267f3fe7f3d67f3ae7f3867f35f7,
        0xf3377f3107f2e97f2c17f29a7f2747f24d7f2267f2007f1da7f1b37f18d7f167,
        0x7f1427f11c7f0f67f0d17f0ac7f0867f0617f03c7f0187eff37efce7efaa7ef8,
        0x67ef617ef3d7ef197eef67eed27eeae7ee8b7ee677ee447ee217edfe7eddb7ed,
        0xb87ed967ed737ed507ed2e7ed0c7ecea7ecc87eca67ec847ec627ec417ec1f7e,
        0xbfe7ebdc7ebbb7eb9a7eb797eb587eb387eb177eaf67ead67eab67ea957ea757,
        0xea557ea357ea157e9f67e9d67e9b67e9977e9787e9587e9397e91a7e8fb7e8dc,
        0x7e8bd7e89f7e8807e8627e8437e8257e8077e7e97e7ca7e7ad7e78f7e7717e75,
        0x37e7367e7187e6fb7e6dd7e6c07e6a37e6867e6697e64c7e62f7e6127e5f67e5,
        0xd97e5bd7e5a07e5847e5687e54c7e5307e5147e4f87e4dc7e4c07e4a57e4897e,
        0x46e7e4527e4377e41c7e4007e3e57e3ca7e3af7e3957e37a7e35f7e3457e32a7,
        0xe3107e2f57e2db7e2c17e2a67e28c7e2727e2587e23f7e2257e20b7e1f17e1d8,
        0x7e1be7e1a57e18c7e1727e1597e1407e1277e10e7e0f57e0dc7e0c47e0ab7e09,
        0x27e07a7e0617e0497e0307e0187e0007dfe87dfd07dfb87dfa07df887df707df,
        0x587df417df297df127defa7dee37decb7deb47de9d7de867de6f7de587de417d,
        0xe2a7de137ddfc7dde67ddcf7ddb87dda27dd8c7dd757dd5f7dd497dd327dd1c7,
        0xdd067dcf07dcda7dcc47dcaf7dc997dc837dc6e7dc587dc427dc2d7dc187dc02,
        0x7dbed7dbd87dbc37dbae7db997db847db6f7db5a7db457db307db1c7db077daf,
        0x27dade7dac97dab57daa17da8c7da787da647da507da3c7da287da147da007d9,
        0xec7d9d87d9c57d9b17d99d7d98a7d9767d9637d94f7d93c7d9297d9157d9027d,
        0x8ef7d8dc7d8c97d8b67d8a37d8907d87d7d86b7d8587d8457d8337d8207d80e7,
        0xd7fb7d7e97d7d67d7c47d7b27d7a07d78e7d77b7d7697d7577d7457d7347d722,
        0x7d7107d6fe7d6ed7d6db7d6c97d6b87d6a67d6957d6837d6727d6617d6507d63,
        0xe7d62d7d61c7d60b7d5fa7d5e97d5d87d5c77d5b77d5a67d5957d5847d5747d5,
        0x637d5537d5427d5327d5217d5117d5017d4f17d4e07d4d07d4c07d4b07d4a07d,
        0x4907d4807d4707d4607d4517d4417d4317d4227d4127d4027d3f37d3e37d3d47,
        0xd3c57d3b57d3a67d3977d3887d3787d3697d35a7d34b7d33c7d32d7d31f7d310,
        0x7d3017d2f27d2e37d2d57d2c67d2b87d2a97d29b7d28c7d27e7d26f7d2617d25,
        0x37d2457d2367d2287d21a7d20c7d1fe7d1f07d1e27d1d47d1c67d1b97d1ab7d1,
        0x9d7d18f7d1827d1747d1677d1597d14c7d13e7d1317d1237d1167d1097d0fc7d,
        0x0ee7d0e17d0d47d0c77d0ba7d0ad7d0a07d0937d0867d07a7d06d7d0607d0537,
        0xd0477d03a7d02e7d0217d0157d0087cffc7cfef7cfe37cfd77cfca7cfbe7cfb2,
        0x7cfa67cf9a7cf8e7cf827cf767cf6a7cf5e7cf527cf467cf3b7cf2f7cf237cf1,
        0x77cf0c7cf007cef57cee97cede7ced27cec77cebc7ceb07cea57ce9a7ce8f7ce,
        0x837ce787ce6d7ce627ce577ce4c7ce417ce367ce2c7ce217ce167ce0b7ce017c,
        0xdf67cdeb7cde17cdd67cdcc7cdc17cdb77cdac7cda27cd987cd8e7cd837cd797,
        0xcd6f7cd657cd5b7cd517cd477cd3d7cd337cd297cd1f7cd157cd0b7cd027ccf8,
        0x7ccee7cce57ccdb7ccd17ccc87ccbe7ccb57ccac7cca27cc997cc8f7cc867cc7,
        0xd7cc747cc6b7cc627cc587cc4f7cc467cc3d7cc347cc2c7cc237cc1a7cc117cc,
        0x087cc007cbf77cbee7cbe67cbdd7cbd57cbcc7cbc47cbbb7cbb37cbaa7cba27c,
        0xb9a7cb927cb897cb817cb797cb717cb697cb617cb597cb517cb497cb417cb397,
        0xcb327cb2a7cb227cb1a7cb137cb0b7cb047cafc7caf57caed7cae67cade7cad7,
        0x7cad07cac87cac17caba7cab37caab7caa47ca9d7ca967ca8f7ca887ca817ca7,
        0xa7ca747ca6d7ca667ca5f7ca587ca527ca4b7ca457ca3e7ca377ca317ca2a7ca,
        0x247ca1e7ca177ca117ca0b7ca047c9fe7c9f87c9f27c9ec7c9e67c9e07c9da7c,
        0x9d47c9ce7c9c87c9c27c9bc7c9b77c9b17c9ab7c9a67c9a07c99a7c9957c98f7,
        0xc98a7c9847c97f7c97a7c9747c96f7c96a7c9647c95f7c95a7c9557c9507c94b,
        0x7c9467c9417c93c7c9377c9327c92d7c9297c9247c91f7c91b7c9167c9117c90,
        0xd7c9087c9047c8ff7c8fb7c8f67c8f27c8ee7c8ea7c8e57c8e17c8dd7c8d97c8,
        0xd57c8d17c8cd7c8c97c8c57c8c17c8bd7c8b97c8b67c8b27c8ae7c8aa7c8a77c,
        0x8a37c8a07c89c7c8997c8957c8927c88e7c88b7c8887c8857c8817c87e7c87b7,
        0xc8787c8757c8727c86f7c86c7c8697c8667c8637c8617c85e7c85b7c8587c856,
        0x7c8537c8517c84e7c84c7c8497c8477c8447c8427c8407c83e7c83b7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8277c8267c8247c8227c8217c8,
        0x1f7c81d7c81c7c81a7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8067c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 243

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
        checkHeight grid (reachTick 210 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P243
