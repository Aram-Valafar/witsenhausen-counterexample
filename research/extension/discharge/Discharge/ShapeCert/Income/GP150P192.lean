import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffd77ff677fe977fd777fbf77fa477f8277f5d77f3277f0277ece77e9,
        0x677e5877e1777dd177d8777d3977ce877c9377c3977bdd77b7d77b1a77ab477a,
        0x4b779df77970778ff7788b778157779c77722776a677628775a777526774a377,
        0x41e7739977312772897720077176770eb7705f76fd276f4576eb776e2976d9a7,
        0x6d0b76c7c76bec76b5c76acc76a3c769ac7691c7688b767fb7676b766dc7664c,
        0x765bc7652d7649e7640f76381762f376265761d87614b760bf7603275fa775f1,
        0xc75e9175e0775d7d75cf475c6c75be475b5c75ad575a4f759c975944758bf758,
        0x3b757b775735756b275631755af7552f754af75430753b175333752b67523975,
        0x1bd75141750c67504c74fd274f5974ee074e6874df174d7a74d0474c8e74c197,
        0x4ba574b3174abe74a4b749d974968748f77488774817747a874739746cb7465e,
        0x745f17458474518744ad74442743d87436f743057429d74235741cd741667410,
        0x0740997403473fcf73f6a73f0673ea373e4073ddd73d7b73d1a73cb973c5873b,
        0xf873b9873b3973ada73a7c73a1e739c07396373907738ab7384f737f47379973,
        0x73f736e57368b73632735d97358173529734d27347b73424733ce73378733237,
        0x32cd7327973224731d17317d7312a730d7730857303272fe172f8f72f3e72eee,
        0x72e9d72e4e72dfe72daf72d6072d1172cc372c7572c2872bda72b8e72b4172af,
        0x572aa972a5d72a12729c77297c72932728e87289e728557280c727c37277b727,
        0x32726eb726a37265c72615725ce7258772541724fb724b6724707242b723e772,
        0x3a27235e7231a722d672293722507220d721ca721887214672104720c2720817,
        0x204071fff71fbe71f7e71f3d71efe71ebe71e7f71e3f71e0071dc271d8371d45,
        0x71d0771cc971c8c71c4e71c1171bd471b9871b5b71b1f71ae371aa771a6c71a3,
        0x1719f5719bb71980719457190b718d1718977185e71824717eb717b271779717,
        0x4071708716d0716987166071628715f1715b9715827154b71515714de714a871,
        0x4727143c71406713d07139b7136671330712fc712c7712927125e7122a711f67,
        0x11c27118e7115b71128710f4710c17108f7105c7102a70ff770fc570f9370f61,
        0x70f3070efe70ecd70e9c70e6b70e3a70e0970dd970da870d7870d4870d1870ce,
        0x870cb970c8970c5a70c2b70bfc70bcd70b9e70b6f70b4170b1370ae570ab770a,
        0x8970a5b70a2d70a00709d3709a6709797094c7091f708f2708c67089a7086d70,
        0x84170815707ea707be70793707677073c70711706e6706bb70690706667063b7,
        0x0611705e7705bd70593705697053f70515704ec704c37049970470704477041e,
        0x703f6703cd703a57037c703547032c70304702dc702b47028c702657023d7021,
        0x6701ef701c8701a17017a701537012d70106700e0700b9700937006d70047700,
        0x216fffb6ffd66ffb06ff8b6ff656ff406ff1b6fef66fed16feac6fe886fe636f,
        0xe3f6fe1a6fdf66fdd26fdae6fd8a6fd666fd426fd1e6fcfb6fcd76fcb46fc916,
        0xfc6e6fc4a6fc276fc056fbe26fbbf6fb9d6fb7a6fb586fb356fb136faf16facf,
        0x6faad6fa8b6fa6a6fa486fa266fa056f9e46f9c26f9a16f9806f95f6f93e6f91,
        0xd6f8fd6f8dc6f8bb6f89b6f87b6f85a6f83a6f81a6f7fa6f7da6f7ba6f79b6f7,
        0x7b6f75b6f73c6f71d6f6fd6f6de6f6bf6f6a06f6816f6626f6436f6246f6066f,
        0x5e76f5c96f5aa6f58c6f56e6f5506f5326f5146f4f66f4d86f4ba6f49d6f47f6,
        0xf4626f4446f4276f40a6f3ed6f3d06f3b36f3966f3796f35c6f33f6f3236f306,
        0x6f2ea6f2cd6f2b16f2956f2796f25d6f2416f2256f2096f1ed6f1d16f1b66f19,
        0xa6f17f6f1636f1486f12d6f1126f0f76f0db6f0c16f0a66f08b6f0706f0556f0,
        0x3b6f0206f0066efec6efd16efb76ef9d6ef836ef696ef4f6ef356ef1b6ef016e,
        0xee86eece6eeb56ee9b6ee826ee686ee4f6ee366ee1d6ee046edeb6edd26edb96,
        0xeda06ed886ed6f6ed576ed3e6ed266ed0d6ecf56ecdd6ecc56ecac6ec946ec7c,
        0x6ec656ec4d6ec356ec1d6ec066ebee6ebd76ebbf6eba86eb906eb796eb626eb4,
        0xb6eb346eb1d6eb066eaef6ead86eac26eaab6ea946ea7e6ea676ea516ea3a6ea,
        0x246ea0e6e9f86e9e26e9cc6e9b66e9a06e98a6e9746e95e6e9496e9336e91d6e,
        0x9086e8f26e8dd6e8c86e8b36e89d6e8886e8736e85e6e8496e8346e81f6e80b6,
        0xe7f66e7e16e7cd6e7b86e7a46e78f6e77b6e7676e7526e73e6e72a6e7166e702,
        0x6e6ee6e6da6e6c66e6b36e69f6e68b6e6786e6646e6516e63d6e62a6e6166e60,
        0x36e5f06e5dd6e5ca6e5b76e5a46e5916e57e6e56b6e5586e5466e5336e5206e5,
        0x0e6e4fb6e4e96e4d76e4c46e4b26e4a06e48e6e47c6e46a6e4586e4466e4346e,
        0x4226e4106e3ff6e3ed6e3db6e3ca6e3b86e3a76e3966e3846e3736e3626e3516,
        0xe33f6e32e6e31d6e30c6e2fc6e2eb6e2da6e2c96e2b96e2a86e2976e2876e276,
        0x6e2666e2566e2456e2356e2256e2156e2056e1f56e1e56e1d56e1c56e1b56e1a,
        0x56e1956e1866e1766e1676e1576e1486e1386e1296e1196e10a6e0fb6e0ec6e0,
        0xdd6e0ce6e0bf6e0b06e0a16e0926e0836e0746e0666e0576e0496e03a6e02b6e,
        0x01d6e00f6e0006dff26dfe46dfd66dfc76dfb96dfab6df9d6df8f6df826df746,
        0xdf666df586df4b6df3d6df2f6df226df146df076defa6deec6dedf6ded26dec5,
        0x6deb76deaa6de9d6de906de836de776de6a6de5d6de506de446de376de2a6de1,
        0xe6de116de056ddf96ddec6dde06ddd46ddc76ddbb6ddaf6dda36dd976dd8b6dd,
        0x7f6dd746dd686dd5c6dd506dd456dd396dd2e6dd226dd176dd0b6dd006dcf56d,
        0xce96dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7c6dc716dc666,
        0xdc5c6dc516dc476dc3c6dc326dc276dc1d6dc136dc096dbff6dbf46dbea6dbe0,
        0x6dbd66dbcc6dbc36dbb96dbaf6dba56db9c6db926db886db7f6db756db6c6db6,
        0x36db596db506db476db3d6db346db2b6db226db196db106db076daff6daf66da,
        0xed6dae46dadc6dad36dacb6dac26daba6dab16daa96daa16da986da906da886d,
        0xa806da786da706da686da606da586da506da486da416da396da316da2a6da226,
        0xda1b6da146da0c6da056d9fe6d9f66d9ef6d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9be6d9b86d9b16d9aa6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93b6d9356d92f6d92a6d9,
        0x246d91f6d9196d9146d90e6d9096d9046d8ff6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8dc6d8d76d8d26d8cd6d8c96d8c46d8bf6d8bb6d8b76d8b26d8ae6d8a96,
        0xd8a56d8a16d89d6d8996d8956d8916d88d6d8896d8856d8816d87e6d87a6d876,
        0x6d8736d86f6d86c6d8696d8656d8626d85f6d85b6d8586d8556d8526d84f6d84,
        0xc6d8496d8476d8446d8416d83f6d83c6d8396d8376d8346d8326d8306d82d6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81b6d81a6d8186d8166d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8066d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77fff77ffa77fef77fe077fcb77fb277f9377f6f77f4777f1a77ee877eb277e7,
        0x777e3877df477dac77d6077d1177cbd77c6677c0b77bad77b4b77ae777a7f77a,
        0x14779a777937778c47784f777d87775f776e477666775e777566774e47746077,
        0x3db77355772cd77244771bb77130770a57701876f8c76efe76e7076de276d537,
        0x6cc376c3476ba476b1476a84769f476963768d376843767b3767237669376604,
        0x76574764e576456763c87633a762ac7621e76191761057607875fec75f6175ed,
        0x675e4c75dc275d3975cb075c2775ba075b1875a9275a0c75986759017587d757,
        0xf975776756f375671755f07556f754ef7546f753f075372752f475277751fb75,
        0x17f75103750897500e74f9574f1c74ea474e2c74db574d3f74cc974c5474bdf7,
        0x4b6b74af774a8474a12749a07492f748bf7484f747df74770747027469474627,
        0x745ba7454e744e3744787440d743a37433a742d174269742017419974133740c,
        0xc740677400173f9d73f3873ed573e7173e0e73dac73d4a73ce973c8873c2873b,
        0xc873b6873b0973aab73a4d739ef7399273935738d97387d73821737c67376c73,
        0x712736b87365f73606735ad73555734fd734a67344f733f9733a37334d732f87,
        0x32a37324f731fa731a77315373100730ae7305b7300a72fb872f6772f1672ec6,
        0x72e7572e2672dd672d8772d3872cea72c9c72c4e72c0172bb472b6772b1b72ac,
        0xf72a8372a38729ed729a2729577290d728c37287a72830727e87279f72757727,
        0x0e726c77267f72638725f1725ab725647251e724d9724937244e72409723c472,
        0x3807233c722f8722b4722717222e721eb721a97216772125720e3720a1720607,
        0x201f71fde71f9e71f5e71f1e71ede71e9e71e5f71e2071de171da271d6471d26,
        0x71ce871caa71c6d71c3071bf371bb671b7a71b3d71b0171ac571a8a71a4e71a1,
        0x3719d87199d7196371928718ee718b47187a7184171807717ce717957175d717,
        0x24716ec716b47167c716447160c715d57159e7156771530714f9714c37148d71,
        0x45771421713eb713b5713807134b71316712e1712ad712787124471210711dc7,
        0x11a871175711417110e710db710a871075710437101070fde70fac70f7a70f48,
        0x70f1770ee570eb470e8370e5270e2170df170dc070d9070d6070d3070d0070cd,
        0x070ca170c7170c4270c1370be470bb570b8770b5870b2a70afc70ace70aa070a,
        0x7270a4470a17709e9709bc7098f709627093570909708dc708b0708847085770,
        0x82b70800707d4707a87077d7075270726706fb706d0706a67067b70650706267,
        0x05fc705d2705a77057e705547052a70501704d7704ae704857045c704337040a,
        0x703e1703b970390703687034070318702f0702c8702a070279702517022a7020,
        0x3701db701b47018d701677014070119700f3700cc700a6700807005a70034700,
        0x0e6ffe96ffc36ff9d6ff786ff536ff2e6ff096fee46febf6fe9a6fe756fe516f,
        0xe2c6fe086fde46fdc06fd9c6fd786fd546fd306fd0d6fce96fcc66fca26fc7f6,
        0xfc5c6fc396fc166fbf36fbd06fbae6fb8b6fb696fb466fb246fb026fae06fabe,
        0x6fa9c6fa7a6fa596fa376fa166f9f46f9d36f9b26f9916f9706f94f6f92e6f90,
        0xd6f8ec6f8cc6f8ab6f88b6f86b6f84a6f82a6f80a6f7ea6f7ca6f7ab6f78b6f7,
        0x6b6f74c6f72c6f70d6f6ee6f6ce6f6af6f6906f6716f6536f6346f6156f5f76f,
        0x5d86f5ba6f59b6f57d6f55f6f5416f5236f5056f4e76f4c96f4ac6f48e6f4706,
        0xf4536f4366f4186f3fb6f3de6f3c16f3a46f3876f36a6f34e6f3316f3146f2f8,
        0x6f2dc6f2bf6f2a36f2876f26b6f24f6f2336f2176f1fb6f1df6f1c46f1a86f18,
        0xc6f1716f1566f13a6f11f6f1046f0e96f0ce6f0b36f0986f07d6f0636f0486f0,
        0x2e6f0136eff96efde6efc46efaa6ef906ef766ef5c6ef426ef286ef0e6eef56e,
        0xedb6eec16eea86ee8e6ee756ee5c6ee436ee296ee106edf76edde6edc66edad6,
        0xed946ed7b6ed636ed4a6ed326ed196ed016ece96ecd16ecb96eca06ec886ec71,
        0x6ec596ec416ec296ec116ebfa6ebe26ebcb6ebb36eb9c6eb856eb6e6eb566eb3,
        0xf6eb286eb116eafa6eae46eacd6eab66eaa06ea896ea726ea5c6ea466ea2f6ea,
        0x196ea036e9ed6e9d76e9c16e9ab6e9956e97f6e9696e9536e93e6e9286e9136e,
        0x8fd6e8e86e8d26e8bd6e8a86e8936e87e6e8696e8546e83f6e82a6e8156e8006,
        0xe7ec6e7d76e7c26e7ae6e7996e7856e7716e75d6e7486e7346e7206e70c6e6f8,
        0x6e6e46e6d06e6bc6e6a96e6956e6816e66e6e65a6e6476e6336e6206e60d6e5f,
        0xa6e5e66e5d36e5c06e5ad6e59a6e5876e5746e5626e54f6e53c6e52a6e5176e5,
        0x056e4f26e4e06e4cd6e4bb6e4a96e4976e4856e4736e4616e44f6e43d6e42b6e,
        0x4196e4076e3f66e3e46e3d36e3c16e3b06e39e6e38d6e37c6e36a6e3596e3486,
        0xe3376e3266e3156e3046e2f36e2e26e2d26e2c16e2b06e2a06e28f6e27f6e26e,
        0x6e25e6e24d6e23d6e22d6e21d6e20d6e1fd6e1ed6e1dd6e1cd6e1bd6e1ad6e19,
        0xd6e18e6e17e6e16e6e15f6e14f6e1406e1306e1216e1126e1036e0f36e0e46e0,
        0xd56e0c66e0b76e0a86e0996e08b6e07c6e06d6e05e6e0506e0416e0336e0246e,
        0x0166e0076dff96dfeb6dfdd6dfcf6dfc06dfb26dfa46df966df896df7b6df6d6,
        0xdf5f6df516df446df366df296df1b6df0e6df006def36dee66ded86decb6debe,
        0x6deb16dea46de976de8a6de7d6de706de636de576de4a6de3d6de316de246de1,
        0x86de0b6ddff6ddf26dde66ddda6ddce6ddc16ddb56dda96dd9d6dd916dd856dd,
        0x7a6dd6e6dd626dd566dd4b6dd3f6dd336dd286dd1c6dd116dd066dcfa6dcef6d,
        0xce46dcd96dcce6dcc26dcb76dcac6dca26dc976dc8c6dc816dc766dc6c6dc616,
        0xdc566dc4c6dc416dc376dc2d6dc226dc186dc0e6dc046dbf96dbef6dbe56dbdb,
        0x6dbd16dbc76dbbe6dbb46dbaa6dba06db976db8d6db846db7a6db716db676db5,
        0xe6db556db4b6db426db396db306db276db1e6db156db0c6db036dafa6daf16da,
        0xe96dae06dad76dacf6dac66dabe6dab56daad6daa56da9c6da946da8c6da846d,
        0xa7c6da746da6c6da646da5c6da546da4c6da456da3d6da356da2e6da266da1f6,
        0xda176da106da086da016d9fa6d9f36d9ec6d9e56d9dd6d9d66d9d06d9c96d9c2,
        0x6d9bb6d9b46d9ae6d9a76d9a06d99a6d9936d98d6d9866d9806d97a6d9746d96,
        0xd6d9676d9616d95b6d9556d94f6d9496d9436d93e6d9386d9326d92c6d9276d9,
        0x216d91c6d9166d9116d90c6d9066d9016d8fc6d8f76d8f26d8ed6d8e86d8e36d,
        0x8de6d8d96d8d46d8d06d8cb6d8c66d8c26d8bd6d8b96d8b46d8b06d8ac6d8a76,
        0xd8a36d89f6d89b6d8976d8936d88f6d88b6d8876d8836d8806d87c6d8786d875,
        0x6d8716d86e6d86a6d8676d8646d8606d85d6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8456d8436d8406d83d6d83b6d8386d8366d8336d8316d82f6d82c6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 192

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
        checkHeight grid (reachTick 150 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 192 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 192 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 192 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 192 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P192
