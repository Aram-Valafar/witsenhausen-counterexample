import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3f37b3cc7b38b7b3317b2bf7b2387b1997b0e77b0217af4a7ae637ad6,
        0xe7ac6c7ab5f7aa467a9267a7fe7a6d17a59e7a4667a32b7a1ef7a0b079f6f79e,
        0x2e79cee79bae79a6f79930797f4796b9795817944b79317791e5790b778f8c78,
        0xe6278d3d78c1a78afa789dd788c4787ad78699785887847b7837078269781647,
        0x806377f6477e6977d7077c7a77b8777a96779a8778bd777d5776ef7760c7752b,
        0x7744c7737077297771c0770eb7701876f4776e7976dad76ce376c1b76b5576a9,
        0x1769cf7690f7685176795766db766227656b764b67640376351762a1761f3761,
        0x467609b75ff175f4975ea275dfd75d5a75cb775c1775b7775ad975a3c759a175,
        0x9077586e757d675740756ab7561775584754f375462753d375345752b87522c7,
        0x51a1751177508f7500774f8074efa74e7674df274d6f74ced74c6c74bec74b6d,
        0x74aef74a72749f57497a748ff748857480c747947471c746a574630745ba7454,
        0x6744d374460743ee7437c7430c7429c7422c741be74150740e3740777400b73f,
        0xa073f3573ecb73e6273df973d9173d2a73cc373c5d73bf873b9373b2e73aca73,
        0xa6773a04739a273941738e07387f7381f737c07376173702736a573647735ea7,
        0x358e73532734d77347c73421733c77336e73315732bc732647320d731b57315f,
        0x73108730b27305d7300872fb372f5f72f0b72eb872e6572e1272dc072d6f72d1,
        0xd72ccc72c7c72c2b72bdc72b8c72b3d72aee72aa072a5272a04729b77296a729,
        0x1e728d2728867283a727ef727a47275a72710726c67267c72633725ea725a272,
        0x55972511724ca724837243c723f5723ae7236872323722dd72298722537220e7,
        0x21ca7218672142720ff720bc720797203671ff471fb271f7071f2e71eed71eac,
        0x71e6b71e2b71dea71daa71d6b71d2b71cec71cad71c6e71c2f71bf171bb371b7,
        0x571b3871afb71abd71a8171a4471a08719cc719907195471918718dd718a2718,
        0x677182d717f2717b87177e717457170b716d2716997166071627715ef715b671,
        0x57e715477150f714d7714a07146971432713fc713c57138f7135971323712ed7,
        0x12b8712827124d71218711e4711af7117b7114671112710de710ab7107771044,
        0x7101170fde70fab70f7870f4670f1370ee170eaf70e7e70e4c70e1a70de970db,
        0x870d8770d5670d2670cf570cc570c9570c6570c3570c0570bd670ba670b7770b,
        0x4870b1970aea70abc70a8d70a5f70a3170a03709d5709a7709797094c7091f70,
        0x8f1708c4708987086b7083e70812707e6707b97078d70761707367070a706df7,
        0x06b3706887065d7063270607705dd705b2705887055d7053370509704df704b5,
        0x7048c704627043970410703e6703bd703957036c703437031b702f2702ca702a,
        0x27027a702527022a70202701db701b37018c701657013e70117700f0700c9700,
        0xa27007c700557002f700096ffe36ffbd6ff976ff716ff4c6ff266ff016fedc6f,
        0xeb66fe916fe6c6fe476fe236fdfe6fdd96fdb56fd916fd6c6fd486fd246fd006,
        0xfcdd6fcb96fc956fc726fc4e6fc2b6fc086fbe56fbc26fb9f6fb7c6fb596fb37,
        0x6fb146faf26facf6faad6fa8b6fa696fa476fa256fa046f9e26f9c06f99f6f97,
        0xe6f95c6f93b6f91a6f8f96f8d86f8b76f8976f8766f8556f8356f8156f7f46f7,
        0xd46f7b46f7946f7746f7556f7356f7156f6f66f6d66f6b76f6986f6786f6596f,
        0x63a6f61b6f5fd6f5de6f5bf6f5a06f5826f5646f5456f5276f5096f4eb6f4cd6,
        0xf4af6f4916f4736f4566f4386f41a6f3fd6f3e06f3c26f3a56f3886f36b6f34e,
        0x6f3316f3156f2f86f2db6f2bf6f2a26f2866f2696f24d6f2316f2156f1f96f1d,
        0xd6f1c16f1a56f18a6f16e6f1536f1376f11c6f1006f0e56f0ca6f0af6f0946f0,
        0x796f05e6f0436f0296f00e6eff36efd96efbe6efa46ef8a6ef706ef556ef3b6e,
        0xf216ef076eeee6eed46eeba6eea16ee876ee6d6ee546ee3b6ee216ee086edef6,
        0xedd66edbd6eda46ed8b6ed726ed5a6ed416ed286ed106ecf76ecdf6ecc76ecae,
        0x6ec966ec7e6ec666ec4e6ec366ec1e6ec076ebef6ebd76ebc06eba86eb916eb7,
        0x96eb626eb4b6eb336eb1c6eb056eaee6ead76eac06eaaa6ea936ea7c6ea666ea,
        0x4f6ea396ea226ea0c6e9f56e9df6e9c96e9b36e99d6e9876e9716e95b6e9456e,
        0x9306e91a6e9046e8ef6e8d96e8c46e8ae6e8996e8846e86f6e85a6e8456e8306,
        0xe81b6e8066e7f16e7dc6e7c76e7b36e79e6e78a6e7756e7616e74d6e7386e724,
        0x6e7106e6fc6e6e86e6d46e6c06e6ac6e6986e6846e6716e65d6e6496e6366e62,
        0x36e60f6e5fc6e5e86e5d56e5c26e5af6e59c6e5896e5766e5636e5506e53d6e5,
        0x2b6e5186e5056e4f36e4e06e4ce6e4bc6e4a96e4976e4856e4736e4616e44f6e,
        0x43d6e42b6e4196e4076e3f56e3e36e3d26e3c06e3af6e39d6e38c6e37a6e3696,
        0xe3586e3476e3356e3246e3136e3026e2f16e2e06e2d06e2bf6e2ae6e29d6e28d,
        0x6e27c6e26c6e25b6e24b6e23a6e22a6e21a6e20a6e1fa6e1ea6e1d96e1c96e1b,
        0xa6e1aa6e19a6e18a6e17a6e16b6e15b6e14c6e13c6e12d6e11d6e10e6e0ff6e0,
        0xef6e0e06e0d16e0c26e0b36e0a46e0956e0866e0776e0686e05a6e04b6e03c6e,
        0x02e6e01f6e0116e0036dff46dfe66dfd86dfc96dfbb6dfad6df9f6df916df836,
        0xdf756df676df5a6df4c6df3e6df306df236df156df086defa6deed6dee06ded2,
        0x6dec56deb86deab6de9e6de916de846de776de6a6de5d6de506de446de376de2,
        0xa6de1e6de116de056ddf86ddec6dddf6ddd36ddc76ddbb6ddaf6dda36dd966dd,
        0x8b6dd7f6dd736dd676dd5b6dd4f6dd446dd386dd2c6dd216dd156dd0a6dcff6d,
        0xcf36dce86dcdd6dcd26dcc66dcbb6dcb06dca56dc9a6dc8f6dc856dc7a6dc6f6,
        0xdc646dc5a6dc4f6dc456dc3a6dc306dc256dc1b6dc116dc066dbfc6dbf26dbe8,
        0x6dbde6dbd46dbca6dbc06dbb66dbac6dba36db996db8f6db866db7c6db736db6,
        0x96db606db566db4d6db446db3b6db316db286db1f6db166db0d6db046dafc6da,
        0xf36daea6dae16dad96dad06dac76dabf6dab66daae6daa66da9d6da956da8d6d,
        0xa856da7d6da746da6c6da646da5d6da556da4d6da456da3d6da366da2e6da276,
        0xda1f6da186da106da096da016d9fa6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b46d9ad6d9a76d9a06d99a6d9936d98d6d9866d9806d9796d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9376d9326d92c6d9,
        0x266d9216d91b6d9166d9106d90b6d9066d9006d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8ab6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f97b3df7b3ab7b35e7b2f87b27b7b1e87b13f7b0837afb57aed67ade87ace,
        0xc7abe47aad17a9b57a8917a7667a6367a5007a3c77a28b7a14e7a00e79ecd79d,
        0x8d79c4d79b0d799ce79891797557961c794e4793b07927d7914d7902078ef678,
        0xdce78caa78b8978a6a7894f78837787227861078501783f5782ec781e6780e37,
        0x7fe377ee677deb77cf477bff77b0e77a1e7793277848777617767d7759b774bb,
        0x773de773037722b771547708176faf76ee076e1276d4776c7f76bb876af376a3,
        0x07696f768b0767f3767377667e765c6765107645c763aa762f9762497619c760,
        0xf07604675f9d75ef575e4f75dab75d0875c6775bc775b2875a8a759ee7595375,
        0x8ba758227578b756f575661755cd7553b754aa7541a7538c752fe75272751e67,
        0x515c750d37504b74fc374f3d74eb874e3474db074d2e74cad74c2c74bac74b2e,
        0x74ab074a33749b77493c748c274848747cf74758746e17466a745f5745807450,
        0xc7449974427743b574344742d474264741f57418774119740ad7404073fd573f,
        0x6a73f0073e9673e2e73dc573d5e73cf673c9073c2a73bc573b6073afc73a9973,
        0xa36739d37397173910738af7384f737ef7379073732736d37367673619735bc7,
        0x356073504734a97344f733f47339b73341732e97329073238731e17318a73133,
        0x730dd730887303272fde72f8972f3572ee272e8e72e3c72de972d9772d4672cf,
        0x572ca472c5372c0372bb472b6572b1672ac772a7972a2b729de7299172944728,
        0xf8728ac7286072815727ca7277f72735726eb726a1726587260e725c67257d72,
        0x535724ee724a67245f72418723d27238b7234572300722ba7227572231721ec7,
        0x21a87216472121720dd7209a720577201571fd371f9171f4f71f0d71ecc71e8b,
        0x71e4b71e0a71dca71d8a71d4b71d0b71ccc71c8d71c4f71c1071bd271b9471b5,
        0x771b1971adc71a9f71a6271a26719ea719ae7197271936718fb718c071885718,
        0x4a71810717d57179b7176171728716ee716b57167c716437160b715d37159a71,
        0x5627152b714f3714bc714857144e71417713e0713aa713747133e71308712d27,
        0x129d7126871233711fe711c971195711607112c710f8710c4710917105d7102a,
        0x70ff770fc470f9270f5f70f2d70efa70ec870e9670e6570e3370e0270dd170da,
        0x070d6f70d3e70d0d70cdd70cad70c7d70c4d70c1d70bed70bbe70b8f70b5f70b,
        0x3070b0270ad370aa470a7670a4870a1a709ec709be7099070963709357090870,
        0x8db708ae708817085570828707fc707cf707a3707777074c70720706f4706c97,
        0x069e70672706477061d705f2705c77059d70572705487051e704f4704ca704a1,
        0x704777044e70424703fb703d2703a970380703577032f70306702de702b67028,
        0xe702667023e70216701ee701c7701a070178701517012a70103700dc700b6700,
        0x8f70069700427001c6fff66ffd06ffaa6ff846ff5f6ff396ff136feee6fec96f,
        0xea46fe7f6fe5a6fe356fe106fdec6fdc76fda36fd7f6fd5a6fd366fd126fcee6,
        0xfccb6fca76fc836fc606fc3d6fc196fbf66fbd36fbb06fb8d6fb6b6fb486fb25,
        0x6fb036fae16fabe6fa9c6fa7a6fa586fa366fa146f9f36f9d16f9b06f98e6f96,
        0xd6f94c6f92b6f90a6f8e96f8c86f8a76f8866f8666f8456f8256f8056f7e46f7,
        0xc46f7a46f7846f7646f7456f7256f7056f6e66f6c76f6a76f6886f6696f64a6f,
        0x62b6f60c6f5ed6f5ce6f5b06f5916f5736f5546f5366f5186f4fa6f4dc6f4be6,
        0xf4a06f4826f4646f4476f4296f40c6f3ee6f3d16f3b46f3976f37a6f35d6f340,
        0x6f3236f3066f2e96f2cd6f2b06f2946f2786f25b6f23f6f2236f2076f1eb6f1c,
        0xf6f1b36f1986f17c6f1606f1456f1296f10e6f0f36f0d86f0bc6f0a16f0866f0,
        0x6c6f0516f0366f01b6f0016efe66efcc6efb16ef976ef7d6ef636ef486ef2e6e,
        0xf146eefb6eee16eec76eead6ee946ee7a6ee616ee476ee2e6ee156edfc6ede26,
        0xedc96edb06ed986ed7f6ed666ed4d6ed356ed1c6ed046eceb6ecd36ecbb6eca2,
        0x6ec8a6ec726ec5a6ec426ec2a6ec126ebfb6ebe36ebcb6ebb46eb9c6eb856eb6,
        0xe6eb566eb3f6eb286eb116eafa6eae36eacc6eab56ea9e6ea876ea716ea5a6ea,
        0x446ea2d6ea176ea016e9ea6e9d46e9be6e9a86e9926e97c6e9666e9506e93a6e,
        0x9256e90f6e8fa6e8e46e8cf6e8b96e8a46e88f6e8796e8646e84f6e83a6e8256,
        0xe8106e7fb6e7e76e7d26e7bd6e7a96e7946e77f6e76b6e7576e7426e72e6e71a,
        0x6e7066e6f26e6de6e6ca6e6b66e6a26e68e6e67b6e6676e6536e6406e62c6e61,
        0x96e6056e5f26e5df6e5cc6e5b96e5a56e5926e57f6e56d6e55a6e5476e5346e5,
        0x216e50f6e4fc6e4ea6e4d76e4c56e4b26e4a06e48e6e47c6e46a6e4586e4466e,
        0x4346e4226e4106e3fe6e3ec6e3db6e3c96e3b76e3a66e3946e3836e3726e3606,
        0xe34f6e33e6e32d6e31c6e30b6e2fa6e2e96e2d86e2c76e2b66e2a66e2956e284,
        0x6e2746e2636e2536e2436e2326e2226e2126e2026e1f26e1e16e1d16e1c26e1b,
        0x26e1a26e1926e1826e1736e1636e1536e1446e1346e1256e1166e1066e0f76e0,
        0xe86e0d96e0c96e0ba6e0ab6e09c6e08e6e07f6e0706e0616e0526e0446e0356e,
        0x0276e0186e00a6dffb6dfed6dfdf6dfd06dfc26dfb46dfa66df986df8a6df7c6,
        0xdf6e6df606df536df456df376df2a6df1c6df0f6df016def46dee66ded96decc,
        0x6debf6deb16dea46de976de8a6de7d6de706de636de576de4a6de3d6de316de2,
        0x46de176de0b6ddfe6ddf26dde66ddd96ddcd6ddc16ddb56dda96dd9d6dd916dd,
        0x856dd796dd6d6dd616dd556dd496dd3e6dd326dd276dd1b6dd106dd046dcf96d,
        0xcee6dce26dcd76dccc6dcc16dcb66dcab6dca06dc956dc8a6dc7f6dc746dc6a6,
        0xdc5f6dc546dc4a6dc3f6dc356dc2a6dc206dc166dc0c6dc016dbf76dbed6dbe3,
        0x6dbd96dbcf6dbc56dbbb6dbb16dba86db9e6db946db8a6db816db776db6e6db6,
        0x46db5b6db526db486db3f6db366db2d6db246db1b6db126db096db006daf76da,
        0xee6dae66dadd6dad46dacc6dac36dabb6dab26daaa6daa16da996da916da896d,
        0xa816da796da706da686da616da596da516da496da416da3a6da326da2a6da236,
        0xda1b6da146da0c6da056d9fe6d9f76d9ef6d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9be6d9b86d9b16d9aa6d9a36d99d6d9966d9906d9896d9836d97d6d9766d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9346d92f6d9296d9,
        0x246d91e6d9186d9136d90e6d9086d9036d8fe6d8f96d8f46d8ee6d8e96d8e46d,
        0x8e06d8db6d8d66d8d16d8cc6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86e6d86b6d8686d8646d8616d85e6d85b6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 205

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
        checkHeight grid (reachTick 150 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 205 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 205 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 205 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 205 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P205
