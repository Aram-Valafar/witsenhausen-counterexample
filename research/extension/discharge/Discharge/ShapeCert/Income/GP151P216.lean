import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P216

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dfce7df397de477dd017db717d9aa7d7a97d5887d3487d0f37ce917cc2,
        0xb7c9c27c75a7c4f57c29a7c0477be007bbc27b98e7b7687b54e7b3407b13c7af,
        0x447ad597ab777a9a17a7d57a6147a45c7a2af7a10a79f7079ddc79c5279acf79,
        0x954797e27967679511793b37925c7910a78fbf78e7a78d3b78c0178acc7899d7,
        0x88727874d7862d78510783f9782e5781d6780cb77fc477ec177dc177cc577bcd,
        0x77ad7779e6778f77780c777247763f7755d7747d773a1772c7771f07711b7704,
        0x976f7a76ead76de276d1976c5376b8f76acd76a0e7695076894767db76723766,
        0x6d765ba7650776457763a9762fc76251761a7760ff7605975fb475f1175e7075,
        0xdd075d3175c9475bf875b5d75ac475a2c75996759017586d757da75749756b87,
        0x56297559c7550f75483753f97536f752e775260751da75154750d07504d74fcb,
        0x74f4a74ec974e4a74dcc74d4e74cd274c5674bdb74b6174ae874a70749f97498,
        0x27490c7489774823747b07473d746cb7465a745ea7457a7450b7449d7442f743,
        0xc374356742eb7428074216741ad74144740dc740747400d73fa773f4173edc73,
        0xe7773e1473db073d4d73ceb73c8a73c2973bc873b6873b0973aaa73a4b739ee7,
        0x399073933738d77387b73820737c57376b73711736b87365f73606735ae73557,
        0x73500734a973453733fd733a873353732ff732ab7325773204731b17315f7310,
        0xd730bb7306a7301a72fc972f7972f2a72edb72e8c72e3d72def72da172d5472d,
        0x0772cba72c6e72c2272bd772b8b72b4172af672aac72a6272a18729cf7298672,
        0x93e728f6728ae728667281f727d8727917274b72705726bf7267972634725ef7,
        0x25ab7256772523724df7249b7245872415723d3723917234e7230d722cb7228a,
        0x7224972208721c8721887214872108720c9720897204b7200c71fce71f8f71f5,
        0x171f1471ed671e9971e5c71e1f71de371da771d6b71d2f71cf371cb871c7d71c,
        0x4271c0771bcd71b9371b5971b1f71ae571aac71a7371a3a71a01719c87199071,
        0x95871920718e8718b17187a718427180c717d57179e7176871732716fc716c67,
        0x16917165b71626715f1715bc71588715537151f714eb714b771483714507141d,
        0x713e9713b671384713517131e712ec712ba712887125671225711f3711c27119,
        0x1711607112f710fe710ce7109e7106e7103e7100e70fde70fae70f7f70f5070f,
        0x2170ef270ec370e9570e6670e3870e0a70ddc70dae70d8070d5370d2570cf870,
        0xccb70c9e70c7170c4470c1870beb70bbf70b9370b6770b3b70b1070ae470ab97,
        0x0a8d70a6270a3770a0c709e1709b77098c70962709387090e708e4708ba70890,
        0x708667083d70814707ea707c17079870770707477071e706f6706cd706a57067,
        0xd706557062d70606705de705b67058f70568705417051a704f3704cc704a5704,
        0x7f70458704327040c703e6703c07039a703747034e7032970303702de702b970,
        0x2947026f7024a7022570200701dc701b7701937016f7014a7012670102700df7,
        0x00bb7009770074700507002d7000a6ffe76ffc36ffa16ff7e6ff5b6ff386ff16,
        0x6fef36fed16feaf6fe8d6fe6b6fe496fe276fe056fde36fdc26fda06fd7f6fd5,
        0xe6fd3d6fd1c6fcfb6fcda6fcb96fc986fc786fc576fc376fc166fbf66fbd66fb,
        0xb66fb966fb766fb566fb366fb176faf76fad86fab86fa996fa7a6fa5b6fa3c6f,
        0xa1d6f9fe6f9df6f9c16f9a26f9836f9656f9476f9286f90a6f8ec6f8ce6f8b06,
        0xf8926f8756f8576f8396f81c6f7ff6f7e16f7c46f7a76f78a6f76d6f7506f733,
        0x6f7166f6f96f6dd6f6c06f6a46f6876f66b6f64f6f6336f6176f5fb6f5df6f5c,
        0x36f5a76f58b6f5706f5546f5396f51d6f5026f4e76f4cc6f4b16f4966f47b6f4,
        0x606f4456f42a6f4106f3f56f3db6f3c06f3a66f38c6f3726f3576f33d6f3236f,
        0x3096f2f06f2d66f2bc6f2a36f2896f2706f2566f23d6f2246f20a6f1f16f1d86,
        0xf1bf6f1a66f18d6f1756f15c6f1436f12b6f1126f0fa6f0e16f0c96f0b16f099,
        0x6f0816f0686f0516f0396f0216f0096eff16efda6efc26efab6ef936ef7c6ef6,
        0x46ef4d6ef366ef1f6ef086eef16eeda6eec36eeac6ee966ee7f6ee686ee526ee,
        0x3b6ee256ee0f6edf86ede26edcc6edb66eda06ed8a6ed746ed5e6ed486ed336e,
        0xd1d6ed076ecf26ecdc6ecc76ecb26ec9c6ec876ec726ec5d6ec486ec336ec1e6,
        0xec096ebf46ebe06ebcb6ebb66eba26eb8d6eb796eb646eb506eb3c6eb286eb13,
        0x6eaff6eaeb6ead76eac46eab06ea9c6ea886ea746ea616ea4d6ea3a6ea266ea1,
        0x36ea006e9ec6e9d96e9c66e9b36e9a06e98d6e97a6e9676e9546e9426e92f6e9,
        0x1c6e90a6e8f76e8e56e8d26e8c06e8ae6e89b6e8896e8776e8656e8536e8416e,
        0x82f6e81d6e80b6e7fa6e7e86e7d66e7c56e7b36e7a26e7906e77f6e76e6e75c6,
        0xe74b6e73a6e7296e7186e7076e6f66e6e56e6d46e6c36e6b36e6a26e6916e681,
        0x6e6706e6606e6506e63f6e62f6e61f6e60f6e5fe6e5ee6e5de6e5ce6e5be6e5a,
        0xf6e59f6e58f6e57f6e5706e5606e5516e5416e5326e5226e5136e5046e4f46e4,
        0xe56e4d66e4c76e4b86e4a96e49a6e48b6e47c6e46e6e45f6e4506e4426e4336e,
        0x4256e4166e4086e3f96e3eb6e3dd6e3cf6e3c06e3b26e3a46e3966e3886e37b6,
        0xe36d6e35f6e3516e3436e3366e3286e31b6e30d6e3006e2f26e2e56e2d86e2cb,
        0x6e2bd6e2b06e2a36e2966e2896e27c6e26f6e2626e2566e2496e23c6e2306e22,
        0x36e2176e20a6e1fe6e1f16e1e56e1d96e1cc6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16c6e1616e1556e1496e13e6e1326e1266e11b6e1106e1046e0f96e,
        0x0ee6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e07f6e0756e06a6,
        0xe05f6e0556e04a6e0406e0356e02b6e0206e0166e00c6e0026dff86dfed6dfe3,
        0x6dfd96dfcf6dfc66dfbc6dfb26dfa86df9e6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de426de3b6de336de2c6de246,
        0xde1c6de156de0e6de066ddff6ddf86ddf16dde96dde26dddb6ddd46ddcd6ddc7,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc566dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dfe77df837debf7dda27dc367da8a7d8a57d6947d4637d2187cfbc7cd587caf,
        0x07c8887c6217c3c27c16b7bf1e7bcdb7baa37b8767b6577b4437b2397b03c7ae,
        0x4b7ac647aa897a8b87a6f17a5357a3837a1da7a03a79ea379d1479b8e79a1079,
        0x8997972a795c17946079305791b17906378f1b78dd978c9c78b6578a33789067,
        0x87de786bc7859d784837836e7825c7814f7804677f4177e4077d4277c4877b51,
        0x77a5e7796e7788177797776b1775cd774ec7740e773337725b77185770b276fe,
        0x176f1376e4776d7d76cb676bf176b2e76a6d769ae768f2768377677e766c8766,
        0x1376560764af763ff76352762a6761fc76153760ac7600675f6375ec075e1f75,
        0xd8075ce275c4575baa75b1075a78759e17594b758b6758237579175700756717,
        0x55e275555754c97543e753b47532b752a37521c75197751127508e7500c74f8a,
        0x74f0974e8a74e0b74d8d74d1074c9474c1874b9e74b2574aac74a34749bd7494,
        0x7748d27485d747e974776747047469274622745b274542744d474466743f9743,
        0x8c74321742b57424b741e17417874110740a87404073fda73f7473f0e73eaa73,
        0xe4573de273d7f73d1c73cba73c5973bf873b9873b3873ad973a7a73a1c739bf7,
        0x396273905738a97384e737f3737987373e736e47368b73632735da735837352b,
        0x734d47347e73428733d37337e73329732d5732817322e731db7318873136730e,
        0x4730937304272ff172fa172f5172f0272eb372e6472e1672dc872d7b72d2e72c,
        0xe172c9472c4872bfc72bb172b6672b1b72ad172a8772a3d729f4729ab7296272,
        0x91a728d27288a72842727fb727b47276e72728726e27269c7265772612725cd7,
        0x25897254472501724bd7247a72437723f4723b27236f7232e722ec722ab72269,
        0x72229721e8721a87216872128720e8720a97206a7202b71fed71fae71f7071f3,
        0x371ef571eb871e7b71e3e71e0171dc571d8971d4d71d1171cd671c9a71c5f71c,
        0x2571bea71bb071b7671b3c71b0271ac871a8f71a5671a1d719e5719ac7197471,
        0x93c71904718cd718957185e71827717f0717ba717837174d71717716e1716ab7,
        0x1676716417160c715d7715a27156e7153971505714d17149d7146a7143671403,
        0x713d07139d7136a7133871305712d3712a17126f7123d7120c711db711a97117,
        0x87114771117710e6710b671086710557102670ff670fc670f9770f6770f3870f,
        0x0970edb70eac70e7d70e4f70e2170df370dc570d9770d6970d3c70d0f70ce170,
        0xcb470c8770c5b70c2e70c0270bd570ba970b7d70b5170b2570afa70ace70aa37,
        0x0a7870a4d70a22709f7709cc709a1709777094d70923708f9708cf708a57087b,
        0x7085270828707ff707d6707ad707847075b707337070a706e2706b9706917066,
        0x97064170619705f2705ca705a37057b705547052d70506704df704b970492704,
        0x6b704457041f703f9703d3703ad70387703617033b70316702f1702cb702a670,
        0x2817025c7023770213701ee701c9701a5701817015c7013870114700f0700cd7,
        0x00a970085700627003f7001b6fff86ffd56ffb26ff8f6ff6c6ff4a6ff276ff05,
        0x6fee26fec06fe9e6fe7c6fe5a6fe386fe166fdf46fdd36fdb16fd906fd6e6fd4,
        0xd6fd2c6fd0b6fcea6fcc96fca86fc886fc676fc476fc266fc066fbe66fbc66fb,
        0xa66fb866fb666fb466fb266fb076fae76fac86faa96fa896fa6a6fa4b6fa2c6f,
        0xa0d6f9ef6f9d06f9b16f9936f9746f9566f9386f9196f8fb6f8dd6f8bf6f8a16,
        0xf8846f8666f8486f82b6f80d6f7f06f7d36f7b56f7986f77b6f75e6f7416f724,
        0x6f7086f6eb6f6ce6f6b26f6966f6796f65d6f6416f6256f6096f5ed6f5d16f5b,
        0x56f5996f57e6f5626f5476f52b6f5106f4f56f4d96f4be6f4a36f4886f46d6f4,
        0x536f4386f41d6f4036f3e86f3ce6f3b36f3996f37f6f3646f34a6f3306f3166f,
        0x2fd6f2e36f2c96f2af6f2966f27c6f2636f2496f2306f2176f1fe6f1e56f1cc6,
        0xf1b36f19a6f1816f1686f1506f1376f11e6f1066f0ee6f0d56f0bd6f0a56f08d,
        0x6f0756f05d6f0456f02d6f0156effd6efe56efce6efb66ef9f6ef876ef706ef5,
        0x96ef426ef2b6ef136eefc6eee56eecf6eeb86eea16ee8a6ee746ee5d6ee476ee,
        0x306ee1a6ee046eded6edd76edc16edab6ed956ed7f6ed696ed536ed3e6ed286e,
        0xd126ecfd6ece76ecd26ecbc6eca76ec926ec7d6ec676ec526ec3d6ec286ec146,
        0xebff6ebea6ebd56ebc16ebac6eb976eb836eb6f6eb5a6eb466eb326eb1e6eb09,
        0x6eaf56eae16eacd6eaba6eaa66ea926ea7e6ea6b6ea576ea446ea306ea1d6ea0,
        0x96e9f66e9e36e9d06e9bc6e9a96e9966e9836e9716e95e6e94b6e9386e9256e9,
        0x136e9006e8ee6e8db6e8c96e8b76e8a46e8926e8806e86e6e85c6e84a6e8386e,
        0x8266e8146e8026e7f16e7df6e7cd6e7bc6e7aa6e7996e7886e7766e7656e7546,
        0xe7436e7316e7206e70f6e6fe6e6ed6e6dd6e6cc6e6bb6e6aa6e69a6e6896e679,
        0x6e6686e6586e6476e6376e6276e6176e6066e5f66e5e66e5d66e5c66e5b76e5a,
        0x76e5976e5876e5776e5686e5586e5496e5396e52a6e51b6e50b6e4fc6e4ed6e4,
        0xde6e4cf6e4bf6e4b06e4a26e4936e4846e4756e4666e4586e4496e43a6e42c6e,
        0x41d6e40f6e4016e3f26e3e46e3d66e3c86e3b96e3ab6e39d6e38f6e3816e3746,
        0xe3666e3586e34a6e33d6e32f6e3216e3146e3066e2f96e2ec6e2de6e2d16e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25c6e24f6e2436e2366e2296e21,
        0xd6e2106e2046e1f76e1eb6e1df6e1d36e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1666e15b6e14f6e1436e1386e12c6e1216e1156e10a6e0fe6e0f36e,
        0x0e86e0dd6e0d26e0c66e0bb6e0b06e0a56e09a6e0906e0856e07a6e06f6e0656,
        0xe05a6e04f6e0456e03a6e0306e0266e01b6e0116e0076dffd6dff26dfe86dfde,
        0x6dfd46dfca6dfc16dfb76dfad6dfa36df9a6df906df866df7d6df736df6a6df6,
        0x06df576df4e6df456df3b6df326df296df206df176df0e6df056defc6def46de,
        0xeb6dee26deda6ded16dec86dec06deb76deaf6dea76de9e6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb66ddaf6dda86dda26dd9b6dd946dd8e6dd886dd816dd7b6dd756dd6,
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

private def grid := tile 151 216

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
        checkHeight grid (reachTick 151 216) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 216 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 216 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 216 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 216 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 216 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 216 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 216 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 216 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 216 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 216 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P216
