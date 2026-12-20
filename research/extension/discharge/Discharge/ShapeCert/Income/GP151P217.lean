import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P217

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e3c67e31c7e2097e0987ded67dcda7daa27d8497d5d47d34d7d0bb7ce2,
        0x97cb987c90b7c6857c40c7c19d7bf3d7bce87baa07b8677b63c7b41e7b20c7b0,
        0x087ae117ac247aa457a86f7a6a57a4e67a3327a18679fe679e4c79cbd79b3679,
        0x9b67983f796cf7956679404792aa791567900778ebf78d7e78c4178b0a789d97,
        0x88ac7878578662785447842b7831678205780f977ff077eeb77deb77ced77bf4,
        0x77afe77a0b7791b7782f77746776607757d7749d773bf772e57720d771387706,
        0x576f9576ec776dfc76d3376c6c76ba776ae576a2576967768ab767f076738766,
        0x82765ce7651b7646b763bc7630e76263761b9761117606a75fc575f2275e8075,
        0xde075d4175ca375c0775b6c75ad375a3b759a47590f7587b757e875756756c57,
        0x5636755a87551b7548f754057537b752f37526b751e57515f750db7505874fd5,
        0x74f5474ed474e5474dd674d5874cdb74c6074be574b6b74af174a7974a027498,
        0xb74915748a07482c747b874745746d374662745f27458274513744a574437743,
        0xca7435e742f2742877421d741b47414b740e27407b7401473fad73f4873ee273,
        0xe7e73e1a73db673d5473cf173c9073c2f73bce73b6e73b0e73aaf73a51739f37,
        0x399673939738dd7388173825737ca7377073716736bd736647360b735b37355c,
        0x73505734ae7345873402733ad7335873303732af7325c73208731b6731637311,
        0x1730c07306f7301e72fcd72f7d72f2e72ede72e9072e4172df372da572d5872d,
        0x0b72cbe72c7272c2672bda72b8f72b4472afa72aaf72a6572a1c729d37298a72,
        0x941728f9728b17286972822727db727947274e72708726c27267d72637725f27,
        0x25ae7256a72526724e27249e7245b72418723d672393723517230f722ce7228d,
        0x7224c7220b721cb7218a7214a7210b720cb7208c7204d7200e71fd071f9271f5,
        0x471f1671ed971e9c71e5f71e2271de571da971d6d71d3171cf671cba71c7f71c,
        0x4471c0971bcf71b9571b5b71b2171ae771aae71a7571a3c71a03719ca7199271,
        0x95a71922718ea718b37187c718447180e717d7717a07176a71734716fe716c87,
        0x16937165d71628715f3715be7158a7155571521714ed714b971485714527141e,
        0x713eb713b8713857135371320712ee712bc7128a7125871226711f5711c47119,
        0x2711617113171100710cf7109f7106f7103f7100f70fdf70fb070f8170f5170f,
        0x2270ef370ec570e9670e6870e3970e0b70ddd70daf70d8270d5470d2770cf970,
        0xccc70c9f70c7270c4670c1970bed70bc070b9470b6870b3c70b1170ae570aba7,
        0x0a8e70a6370a3870a0d709e3709b87098d70963709397090f708e5708bb70891,
        0x708687083e70815707ec707c27079970771707487071f706f7706cf706a67067,
        0xe706567062e70607705df705b77059070569705427051b704f4704cd704a6704,
        0x8070459704337040d703e7703c17039b703757034f7032a70304702df702ba70,
        0x2947026f7024b7022670201701dc701b8701947016f7014b7012770103700df7,
        0x00bc7009870074700517002e7000a6ffe76ffc46ffa16ff7f6ff5c6ff396ff17,
        0x6fef46fed26feb06fe8d6fe6b6fe496fe286fe066fde46fdc36fda16fd806fd5,
        0xf6fd3d6fd1c6fcfb6fcda6fcba6fc996fc786fc586fc376fc176fbf76fbd66fb,
        0xb66fb966fb766fb576fb376fb176faf86fad86fab96fa9a6fa7a6fa5b6fa3c6f,
        0xa1d6f9ff6f9e06f9c16f9a36f9846f9666f9476f9296f90b6f8ed6f8cf6f8b16,
        0xf8936f8756f8586f83a6f81c6f7ff6f7e26f7c46f7a76f78a6f76d6f7506f733,
        0x6f7176f6fa6f6dd6f6c16f6a46f6886f66c6f64f6f6336f6176f5fb6f5df6f5c,
        0x36f5a86f58c6f5706f5556f5396f51e6f5036f4e76f4cc6f4b16f4966f47b6f4,
        0x606f4466f42b6f4106f3f66f3db6f3c16f3a66f38c6f3726f3586f33e6f3246f,
        0x30a6f2f06f2d66f2bd6f2a36f2896f2706f2576f23d6f2246f20b6f1f26f1d96,
        0xf1c06f1a76f18e6f1756f15c6f1446f12b6f1136f0fa6f0e26f0c96f0b16f099,
        0x6f0816f0696f0516f0396f0216f0096eff26efda6efc26efab6ef946ef7c6ef6,
        0x56ef4e6ef366ef1f6ef086eef16eeda6eec36eead6ee966ee7f6ee696ee526ee,
        0x3c6ee256ee0f6edf96ede26edcc6edb66eda06ed8a6ed746ed5e6ed496ed336e,
        0xd1d6ed086ecf26ecdd6ecc76ecb26ec9d6ec876ec726ec5d6ec486ec336ec1e6,
        0xec096ebf56ebe06ebcb6ebb76eba26eb8d6eb796eb656eb506eb3c6eb286eb14,
        0x6eb006eaec6ead86eac46eab06ea9c6ea886ea756ea616ea4e6ea3a6ea276ea1,
        0x36ea006e9ed6e9d96e9c66e9b36e9a06e98d6e97a6e9676e9546e9426e92f6e9,
        0x1c6e90a6e8f76e8e56e8d26e8c06e8ae6e89b6e8896e8776e8656e8536e8416e,
        0x82f6e81d6e80b6e7fa6e7e86e7d66e7c56e7b36e7a26e7906e77f6e76e6e75c6,
        0xe74b6e73a6e7296e7186e7076e6f66e6e56e6d46e6c46e6b36e6a26e6926e681,
        0x6e6716e6606e6506e63f6e62f6e61f6e60f6e5ff6e5ee6e5de6e5cf6e5bf6e5a,
        0xf6e59f6e58f6e57f6e5706e5606e5516e5416e5326e5226e5136e5046e4f56e4,
        0xe56e4d66e4c76e4b86e4a96e49a6e48b6e47d6e46e6e45f6e4506e4426e4336e,
        0x4256e4166e4086e3f96e3eb6e3dd6e3cf6e3c16e3b26e3a46e3966e3896e37b6,
        0xe36d6e35f6e3516e3446e3366e3286e31b6e30d6e3006e2f26e2e56e2d86e2cb,
        0x6e2bd6e2b06e2a36e2966e2896e27c6e26f6e2636e2566e2496e23c6e2306e22,
        0x36e2176e20a6e1fe6e1f16e1e56e1d96e1cd6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16c6e1616e1556e1496e13e6e1326e1276e11b6e1106e1046e0f96e,
        0x0ee6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e07f6e0756e06a6,
        0xe05f6e0556e04a6e0406e0356e02b6e0216e0166e00c6e0026dff86dfee6dfe3,
        0x6dfd96dfcf6dfc66dfbc6dfb26dfa86df9e6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de426de3b6de336de2c6de246,
        0xde1d6de156de0e6de066ddff6ddf86ddf16dde96dde26dddb6ddd46ddcd6ddc7,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc566dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7e3e37e3717e2927e14e7dfb47ddd47dbb97d9707d7087d48a7d1fd7cf6b7ccd,
        0xa7ca4b7c7c17c5427c2ce7c0677be0d7bbbf7b97e7b74d7b5297b3117b1067af,
        0x087ad177ab317a9577a7877a5c37a4097a2597a0b379f1679d8279bf779a7379,
        0x8f87978579618794b379355791fe790ad78f6278e1d78cde78ba478a70789417,
        0x8817786f2785d2784b67839f7828c7817e7807377f6d77e6a77d6b77c7077b78,
        0x77a8377992778a5777ba776d2775ee7750c7742d7735277278771a2770ce76ff,
        0xc76f2d76e6176d9776ccf76c0976b4676a84769c5769087684d76794766dd766,
        0x2776574764c37641376365762b87620e76165760bd7601875f7375ed175e2f75,
        0xd9075cf175c5575bb975b1f75a87759ef75959758c4758317579f7570d7567e7,
        0x55ef75561754d57544a753c075337752af75228751a27511d750997501674f95,
        0x74f1474e9474e1574d9774d1a74c9d74c2274ba774b2e74ab574a3d749c67495,
        0x0748da74866747f27477f7470c7469b7462a745ba7454a744dc7446e74400743,
        0x9474328742bd74252741e87417f74116740ae7404773fe073f7a73f1573eb073,
        0xe4c73de873d8573d2273cc073c5f73bfe73b9e73b3e73adf73a8073a22739c47,
        0x39677390b738ae73853737f87379d73743736e97369073637735df7358773530,
        0x734d9734837342d733d7733827332d732d97328573232731df7318c7313a730e,
        0x8730977304672ff572fa572f5572f0672eb772e6872e1a72dcc72d7f72d3172c,
        0xe472c9872c4c72c0072bb572b6a72b1f72ad472a8a72a41729f7729ae7296572,
        0x91d728d57288d72846727fe727b8727717272b726e57269f7265a72615725d07,
        0x258c7254772504724c07247d7243a723f7723b47237272330722ef722ad7226c,
        0x7222b721eb721aa7216a7212a720eb720ac7206d7202e71fef71fb171f7371f3,
        0x571ef771eba71e7d71e4071e0371dc771d8b71d4f71d1371cd871c9d71c6271c,
        0x2771bec71bb271b7871b3e71b0471acb71a9171a5871a1f719e7719ae7197671,
        0x93e71906718cf718977186071829717f2717bb717857174f71719716e3716ad7,
        0x1678716437160d715d9715a47156f7153b71507714d37149f7146b7143871405,
        0x713d27139f7136c7133971307712d5712a3712717123f7120e711dc711ab7117,
        0xa7114971118710e8710b771087710577102770ff770fc870f9870f6970f3a70f,
        0x0b70edc70ead70e7f70e5070e2270df470dc670d9870d6b70d3d70d1070ce370,
        0xcb670c8970c5c70c2f70c0370bd770baa70b7e70b5270b2770afb70acf70aa47,
        0x0a7970a4e70a23709f8709cd709a3709787094e70924708fa708d0708a67087c,
        0x708537082970800707d7707ae707857075c707347070b706e3706ba706927066,
        0xa706427061a705f3705cb705a47057c705557052e70507704e0704ba70493704,
        0x6c7044670420703fa703d4703ae70388703627033c70317702f1702cc702a770,
        0x2827025d7023870213701ef701ca701a6701817015d7013970115700f1700cd7,
        0x00aa70086700637003f7001c6fff96ffd66ffb36ff906ff6d6ff4a6ff286ff05,
        0x6fee36fec16fe9f6fe7c6fe5a6fe396fe176fdf56fdd36fdb26fd906fd6f6fd4,
        0xe6fd2d6fd0c6fceb6fcca6fca96fc896fc686fc476fc276fc076fbe76fbc66fb,
        0xa66fb866fb676fb476fb276fb086fae86fac96faa96fa8a6fa6b6fa4c6fa2d6f,
        0xa0e6f9ef6f9d06f9b26f9936f9756f9566f9386f91a6f8fc6f8de6f8c06f8a26,
        0xf8846f8666f8496f82b6f80e6f7f06f7d36f7b66f7996f77c6f75f6f7426f725,
        0x6f7086f6ec6f6cf6f6b36f6966f67a6f65d6f6416f6256f6096f5ed6f5d16f5b,
        0x66f59a6f57e6f5636f5476f52c6f5106f4f56f4da6f4bf6f4a46f4896f46e6f4,
        0x536f4386f41e6f4036f3e86f3ce6f3b46f3996f37f6f3656f34b6f3316f3176f,
        0x2fd6f2e36f2c96f2b06f2966f27d6f2636f24a6f2316f2176f1fe6f1e56f1cc6,
        0xf1b36f19a6f1816f1696f1506f1376f11f6f1066f0ee6f0d66f0bd6f0a56f08d,
        0x6f0756f05d6f0456f02d6f0156effe6efe66efce6efb76ef9f6ef886ef706ef5,
        0x96ef426ef2b6ef146eefd6eee66eecf6eeb86eea16ee8b6ee746ee5d6ee476ee,
        0x316ee1a6ee046edee6edd76edc16edab6ed956ed7f6ed696ed546ed3e6ed286e,
        0xd136ecfd6ece76ecd26ecbd6eca76ec926ec7d6ec686ec536ec3e6ec296ec146,
        0xebff6ebea6ebd66ebc16ebac6eb986eb836eb6f6eb5b6eb466eb326eb1e6eb0a,
        0x6eaf66eae26eace6eaba6eaa66ea926ea7f6ea6b6ea576ea446ea306ea1d6ea0,
        0xa6e9f66e9e36e9d06e9bd6e9aa6e9976e9846e9716e95e6e94b6e9386e9266e9,
        0x136e9016e8ee6e8dc6e8c96e8b76e8a56e8926e8806e86e6e85c6e84a6e8386e,
        0x8266e8146e8036e7f16e7df6e7ce6e7bc6e7ab6e7996e7886e7766e7656e7546,
        0xe7436e7326e7206e70f6e6ff6e6ee6e6dd6e6cc6e6bb6e6ab6e69a6e6896e679,
        0x6e6686e6586e6486e6376e6276e6176e6076e5f76e5e66e5d66e5c76e5b76e5a,
        0x76e5976e5876e5786e5686e5586e5496e5396e52a6e51b6e50b6e4fc6e4ed6e4,
        0xde6e4cf6e4c06e4b16e4a26e4936e4846e4756e4666e4586e4496e43a6e42c6e,
        0x41d6e40f6e4016e3f26e3e46e3d66e3c86e3ba6e3ab6e39d6e38f6e3826e3746,
        0xe3666e3586e34a6e33d6e32f6e3226e3146e3076e2f96e2ec6e2df6e2d16e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25c6e24f6e2436e2366e2296e21,
        0xd6e2106e2046e1f86e1eb6e1df6e1d36e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1676e15b6e14f6e1436e1386e12c6e1216e1156e10a6e0ff6e0f36e,
        0x0e86e0dd6e0d26e0c66e0bb6e0b06e0a56e09b6e0906e0856e07a6e06f6e0656,
        0xe05a6e04f6e0456e03a6e0306e0266e01b6e0116e0076dffd6dff36dfe86dfde,
        0x6dfd46dfcb6dfc16dfb76dfad6dfa36df9a6df906df866df7d6df736df6a6df6,
        0x16df576df4e6df456df3b6df326df296df206df176df0e6df056defd6def46de,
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

private def grid := tile 151 217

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
        checkHeight grid (reachTick 151 217) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 217 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 217 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 217 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 217 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 217 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 217 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 217 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 217 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 217 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 217 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P217
