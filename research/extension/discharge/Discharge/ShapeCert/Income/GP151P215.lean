import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P215

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dbd47db527da7d7d95d7d7fa7d6647d4977d2a97d09c7ce787cc447ca0,
        0x97c7c87c5857c3437c1087bed17bca47ba7e7b8607b64e7b4467b2487b0537ae,
        0x6a7ac8b7aab67a8eb7a7287a5707a3c17a21c7a07e79eeb79d5d79bd979a5c79,
        0x8e67977979611794b07935679203790b578f6d78e2b78cef78bb878a86789597,
        0x88317870e785ef784d5783bf782ae781a07809777f9177e9077d9277c9777ba0,
        0x77aac779bc778ce777e4776fd7761977538774597737e772a5771cf770fb7702,
        0xa76f5b76e8e76dc476cfd76c3776b7476ab3769f3769367687b767c27670b766,
        0x56765a2764f17644176393762e67623c76193760eb7604575fa175efe75e5d75,
        0xdbd75d1f75c8275be675b4c75ab375a1c75986758f17585d757cb7573a756aa7,
        0x561b7558d7550175475753eb75362752da75253751cd75148750c47504174fbf,
        0x74f3e74ebe74e3e74dc074d4374cc774c4b74bd074b5774ade74a66749ee7497,
        0x8749027488d74819747a674734746c274651745e174571745027449474427743,
        0xba7434e742e3742787420e741a57413c740d47406c7400573f9f73f3a73ed573,
        0xe7073e0c73da973d4673ce473c8373c2273bc173b6173b0273aa373a45739e77,
        0x398a7392d738d1738757381a737bf737657370b736b27365973601735a973551,
        0x734fa734a47344e733f8733a37334e732fa732a673252731ff731ac7315a7310,
        0x8730b7730667301572fc572f7572f2572ed672e8772e3972deb72d9d72d5072d,
        0x0372cb672c6a72c1e72bd372b8772b3d72af272aa872a5e72a15729cb7298272,
        0x93a728f2728aa728627281b727d47278d7274772701726bb7267672631725ec7,
        0x25a7725637251f724db724987245572412723d07238d7234b7230a722c872287,
        0x7224672205721c5721857214572105720c672087720487200971fcb71f8d71f4,
        0xf71f1171ed471e9671e5971e1d71de071da471d6871d2c71cf171cb571c7a71c,
        0x3f71c0571bca71b9071b5671b1c71ae371aa971a7071a37719ff719c67198e71,
        0x9567191e718e6718af718777184071809717d37179c7176671730716fa716c47,
        0x168f7165971624715ef715ba71586715517151d714e9714b5714817144e7141b,
        0x713e7713b5713827134f7131d712ea712b8712867125471223711f1711c07118,
        0xf7115e7112d710fd710cc7109c7106c7103c7100c70fdc70fad70f7d70f4e70f,
        0x1f70ef070ec270e9370e6570e3670e0870dda70dac70d7f70d5170d2470cf670,
        0xcc970c9c70c7070c4370c1670bea70bbe70b9270b6670b3a70b0e70ae370ab77,
        0x0a8c70a6170a3670a0b709e0709b57098b70961709367090c708e2708b87088f,
        0x708657083c70812707e9707c0707977076e707467071d706f5706cc706a47067,
        0xc706547062c70604705dd705b57058e705677054070519704f2704cb704a4704,
        0x7e70457704317040b703e5703bf70399703737034d7032870302702dd702b870,
        0x2937026e7024970224701ff701db701b6701927016e701497012570101700de7,
        0x00ba70096700737004f7002c700096ffe66ffc36ffa06ff7d6ff5a6ff376ff15,
        0x6fef36fed06feae6fe8c6fe6a6fe486fe266fe046fde36fdc16fda06fd7e6fd5,
        0xd6fd3c6fd1b6fcfa6fcd96fcb86fc976fc776fc566fc366fc156fbf56fbd56fb,
        0xb56fb956fb756fb556fb366fb166faf66fad76fab86fa986fa796fa5a6fa3b6f,
        0xa1c6f9fd6f9de6f9c06f9a16f9836f9646f9466f9286f90a6f8ec6f8ce6f8b06,
        0xf8926f8746f8566f8396f81b6f7fe6f7e16f7c36f7a66f7896f76c6f74f6f732,
        0x6f7156f6f96f6dc6f6c06f6a36f6876f66a6f64e6f6326f6166f5fa6f5de6f5c,
        0x26f5a76f58b6f56f6f5546f5386f51d6f5026f4e66f4cb6f4b06f4956f47a6f4,
        0x5f6f4456f42a6f40f6f3f56f3da6f3c06f3a66f38b6f3716f3576f33d6f3236f,
        0x3096f2ef6f2d56f2bc6f2a26f2896f26f6f2566f23c6f2236f20a6f1f16f1d86,
        0xf1bf6f1a66f18d6f1746f15b6f1436f12a6f1126f0f96f0e16f0c96f0b06f098,
        0x6f0806f0686f0506f0386f0206f0096eff16efd96efc26efaa6ef936ef7b6ef6,
        0x46ef4d6ef366ef1f6ef086eef16eeda6eec36eeac6ee956ee7f6ee686ee516ee,
        0x3b6ee256ee0e6edf86ede26edcc6edb66eda06ed8a6ed746ed5e6ed486ed326e,
        0xd1d6ed076ecf26ecdc6ecc76ecb16ec9c6ec876ec726ec5d6ec486ec336ec1e6,
        0xec096ebf46ebdf6ebcb6ebb66eba16eb8d6eb786eb646eb506eb3c6eb276eb13,
        0x6eaff6eaeb6ead76eac36eaaf6ea9c6ea886ea746ea616ea4d6ea3a6ea266ea1,
        0x36e9ff6e9ec6e9d96e9c66e9b36e9a06e98d6e97a6e9676e9546e9416e92f6e9,
        0x1c6e9096e8f76e8e46e8d26e8c06e8ad6e89b6e8896e8776e8656e8536e8416e,
        0x82f6e81d6e80b6e7f96e7e86e7d66e7c46e7b36e7a16e7906e77f6e76d6e75c6,
        0xe74b6e73a6e7296e7186e7076e6f66e6e56e6d46e6c36e6b36e6a26e6916e681,
        0x6e6706e6606e64f6e63f6e62f6e61f6e60e6e5fe6e5ee6e5de6e5ce6e5be6e5a,
        0xe6e59f6e58f6e57f6e5706e5606e5506e5416e5316e5226e5136e5036e4f46e4,
        0xe56e4d66e4c76e4b86e4a96e49a6e48b6e47c6e46d6e45f6e4506e4416e4336e,
        0x4246e4166e4086e3f96e3eb6e3dd6e3ce6e3c06e3b26e3a46e3966e3886e37a6,
        0xe36d6e35f6e3516e3436e3366e3286e31b6e30d6e3006e2f26e2e56e2d86e2ca,
        0x6e2bd6e2b06e2a36e2966e2896e27c6e26f6e2626e2566e2496e23c6e2306e22,
        0x36e2166e20a6e1fe6e1f16e1e56e1d96e1cc6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16c6e1616e1556e1496e13d6e1326e1266e11b6e10f6e1046e0f96e,
        0x0ed6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e07f6e0756e06a6,
        0xe05f6e0556e04a6e0406e0356e02b6e0206e0166e00c6e0026dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbc6dfb26dfa86df9e6df956df8b6df826df786df6f6df6,
        0x56df5c6df526df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea26de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de426de3b6de336de2b6de246,
        0xde1c6de156de0e6de066ddff6ddf86ddf16dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dbea7db937dae77d9ec7d8aa7d72c7d57a7d39c7d19e7cf857cd597cb217c8e,
        0x37c6a17c45f7c2207bfe77bdb67bb8c7b96a7b7527b5467b3437b14a7af5b7ad,
        0x777ab9d7a9cd7a8067a6497a4967a2ec7a14b79fb279e2179c9979b187999f79,
        0x82d796c37955f79401792ab7915a7901078ecb78d8b78c5278b1d789ee788c47,
        0x879e7867d785617844978336782267811b7801377f1077e1077d1377c1a77b25,
        0x77a337794477858777707768a775a8774c8773eb7731177239771647709276fc,
        0x276ef476e2976d6076c9976bd576b1376a5276994768d87681e76766766b0765,
        0xfc7654976498763e97633c76291761e77613f7609875ff375f4f75ead75e0d75,
        0xd6e75cd075c3475b9975b0075a67759d17593b758a77581475782756f1756627,
        0x55d475547754bb75430753a67531e752967520f7518a751057508274fff74f7e,
        0x74efd74e7e74dff74d8174d0574c8974c0e74b9374b1a74aa174a2a749b37493,
        0xd748c874853747e07476d746fb7468974619745a97453a744cb7445d743f0743,
        0x8474318742ad74243741d97417074108740a07403973fd273f6c73f0773ea273,
        0xe3e73ddb73d7873d1573cb373c5273bf173b9173b3273ad373a7473a16739b87,
        0x395b738ff738a373848737ed7379273738736de736857362d735d57357d73526,
        0x734cf7347973423733cd7337873324732d07327c73228731d67318373131730d,
        0xf7308e7303d72fed72f9d72f4d72efd72eae72e6072e1272dc472d7672d2972c,
        0xdc72c9072c4472bf872bad72b6272b1772acd72a8372a39729f0729a77295e72,
        0x916728ce728867283f727f7727b17276a72724726de72699726537260e725ca7,
        0x258572541724fd724ba7247672433723f1723ae7236c7232a722e9722a772266,
        0x72225721e5721a57216572125720e5720a6720677202871fea71fac71f6e71f3,
        0x071ef271eb571e7871e3b71dfe71dc271d8671d4a71d0e71cd371c9871c5d71c,
        0x2271be771bad71b7371b3971aff71ac671a8d71a5471a1b719e2719aa7197271,
        0x93a71902718ca718937185c71825717ee717b7717817174b71715716df716a97,
        0x16747163f7160a715d5715a07156b7153771503714cf7149b714687143471401,
        0x713ce7139b713687133671303712d17129f7126d7123c7120a711d9711a87117,
        0x77114671115710e4710b471084710547102470ff470fc570f9570f6670f3770f,
        0x0870ed970eaa70e7c70e4d70e1f70df170dc370d9570d6870d3a70d0d70ce070,
        0xcb370c8670c5970c2d70c0070bd470ba870b7c70b5070b2470af870acd70aa17,
        0x0a7670a4b70a20709f5709cb709a0709767094b70921708f7708cd708a47087a,
        0x7085070827707fe707d5707ac707837075a7073170709706e0706b8706907066,
        0x87064070618705f1705c9705a27057a705537052c70505704de704b770491704,
        0x6a704447041e703f8703d1703ac70386703607033a70315702f0702ca702a570,
        0x2807025b7023670212701ed701c8701a4701807015b7013770113700ef700cc7,
        0x00a870084700617003e7001a6fff76ffd46ffb16ff8e6ff6b6ff496ff266ff04,
        0x6fee16febf6fe9d6fe7b6fe596fe376fe156fdf36fdd26fdb06fd8f6fd6e6fd4,
        0xc6fd2b6fd0a6fce96fcc86fca86fc876fc666fc466fc266fc056fbe56fbc56fb,
        0xa56fb856fb656fb456fb266fb066fae76fac76faa86fa896fa6a6fa4b6fa2c6f,
        0xa0d6f9ee6f9cf6f9b16f9926f9746f9556f9376f9196f8fb6f8dd6f8bf6f8a16,
        0xf8836f8656f8486f82a6f80d6f7ef6f7d26f7b56f7986f77b6f75e6f7416f724,
        0x6f7076f6ea6f6ce6f6b16f6956f6796f65c6f6406f6246f6086f5ec6f5d06f5b,
        0x46f5996f57d6f5626f5466f52b6f50f6f4f46f4d96f4be6f4a36f4886f46d6f4,
        0x526f4376f41d6f4026f3e76f3cd6f3b36f3986f37e6f3646f34a6f3306f3166f,
        0x2fc6f2e26f2c96f2af6f2956f27c6f2626f2496f2306f2166f1fd6f1e46f1cb6,
        0xf1b26f1996f1816f1686f14f6f1376f11e6f1056f0ed6f0d56f0bc6f0a46f08c,
        0x6f0746f05c6f0446f02c6f0146effd6efe56efcd6efb66ef9e6ef876ef706ef5,
        0x86ef416ef2a6ef136eefc6eee56eece6eeb76eea16ee8a6ee736ee5d6ee466ee,
        0x306ee196ee036eded6edd76edc16edab6ed956ed7f6ed696ed536ed3d6ed286e,
        0xd126ecfc6ece76ecd16ecbc6eca76ec916ec7c6ec676ec526ec3d6ec286ec136,
        0xebfe6ebea6ebd56ebc06ebac6eb976eb836eb6e6eb5a6eb466eb316eb1d6eb09,
        0x6eaf56eae16eacd6eab96eaa56ea926ea7e6ea6a6ea576ea436ea306ea1c6ea0,
        0x96e9f66e9e26e9cf6e9bc6e9a96e9966e9836e9706e95d6e94b6e9386e9256e9,
        0x136e9006e8ee6e8db6e8c96e8b66e8a46e8926e8806e86e6e85c6e84a6e8386e,
        0x8266e8146e8026e7f06e7df6e7cd6e7bc6e7aa6e7996e7876e7766e7656e7536,
        0xe7426e7316e7206e70f6e6fe6e6ed6e6dc6e6cc6e6bb6e6aa6e69a6e6896e678,
        0x6e6686e6586e6476e6376e6276e6166e6066e5f66e5e66e5d66e5c66e5b66e5a,
        0x76e5976e5876e5776e5686e5586e5496e5396e52a6e51a6e50b6e4fc6e4ed6e4,
        0xdd6e4ce6e4bf6e4b06e4a16e4926e4846e4756e4666e4576e4496e43a6e42c6e,
        0x41d6e40f6e4006e3f26e3e46e3d66e3c76e3b96e3ab6e39d6e38f6e3816e3736,
        0xe3666e3586e34a6e33d6e32f6e3216e3146e3066e2f96e2ec6e2de6e2d16e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25c6e24f6e2436e2366e2296e21,
        0xd6e2106e2046e1f76e1eb6e1df6e1d26e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1666e15b6e14f6e1436e1386e12c6e1216e1156e10a6e0fe6e0f36e,
        0x0e86e0dd6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0856e07a6e06f6e0656,
        0xe05a6e04f6e0456e03a6e0306e0266e01b6e0116e0076dffd6dff26dfe86dfde,
        0x6dfd46dfca6dfc16dfb76dfad6dfa36df9a6df906df866df7d6df736df6a6df6,
        0x06df576df4e6df456df3b6df326df296df206df176df0e6df056defc6def46de,
        0xeb6dee26deda6ded16dec86dec06deb76deaf6dea76de9e6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddaf6dda86dda16dd9b6dd946dd8e6dd886dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf86dcf26dced6dce86dce36d,
        0xcdf6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc886dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 215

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
        checkHeight grid (reachTick 151 215) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 215 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 215 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 215 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 215 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 215 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 215 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 215 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 215 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 215 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 215 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P215
