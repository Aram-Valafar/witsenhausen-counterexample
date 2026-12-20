import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7f37b7ca7b7887b72b7b6b67b62b7b5887b4d17b4077b32a7b23d7b14,
        0x37b03c7af287ae0a7ace57abb77aa857a94c7a80f7a6d07a58f7a44c7a3077a1,
        0xc27a07f79f3b79df879cb779b7779a3a798ff797c6796917955d7942c792ff79,
        0x1d4790ad78f8878e6778d4978c2e78b1678a02788f0787e2786d7785cf784c97,
        0x83c7782c8781cc780d377fdd77ee977df877d0a77c1f77b3677a507796d7788c,
        0x777ae776d2775f8775217744c77379772a9771db7710f7704576f7d76eb776df,
        0x476d3276c7276bb476af876a3e76986768cf7681a76767766b67660676558764,
        0xac7640176358762b07620a76165760c17602075f7f75ee075e4275da675d0b75,
        0xc7175bd975b4175aac75a1775983758f175860757d075741756b3756277559b7,
        0x551175487753ff75378752f17526c751e775164750e27506074fe074f6074ee1,
        0x74e6474de774d6b74cef74c7574bfc74b8374b0b74a9474a1e749a874933748c,
        0x07484c747da74768746f77468774618745a97453b744cd74460743f474389743,
        0x1e742b47424a741e27417974112740ab7404573fdf73f7a73f1573eb173e4e73,
        0xdeb73d8873d2773cc573c6573c0573ba573b4673ae773a8973a2c739cf739727,
        0x3916738bb7386073805737ab73752736f9736a073648735f07359973542734eb,
        0x7349573440733eb7339673342732ee7329b73248731f5731a373151730ff730a,
        0xe7305e7300e72fbe72f6e72f1f72ed072e8272e3472de672d9972d4c72d0072c,
        0xb372c6772c1c72bd172b8672b3b72af172aa772a5e72a15729cc729837293b72,
        0x8f3728ac728647281d727d7727907274a72704726bf7267a72635725f0725ac7,
        0x256872524724e17249e7245b72418723d6723947235272310722cf7228e7224d,
        0x7220d721cd7218d7214d7210d720ce7208f720517201271fd471f9671f5871f1,
        0xb71edd71ea071e6471e2771deb71daf71d7371d3771cfc71cc071c8671c4b71c,
        0x1071bd671b9c71b6271b2871aef71ab671a7d71a4471a0b719d37199b7196371,
        0x92b718f3718bc718857184e71817717e0717aa717747173e71708716d27169d7,
        0x166771632715fe715c971594715607152c714f8714c4714907145d7142a713f7,
        0x713c4713917135e7132c712fa712c871296712647123371201711d07119f7116,
        0xe7113d7110d710dc710ac7107c7104c7101c70fed70fbd70f8e70f5f70f3070f,
        0x0170ed270ea470e7570e4770e1970deb70dbd70d9070d6270d3570d0770cda70,
        0xcad70c8170c5470c2870bfb70bcf70ba370b7770b4b70b1f70af470ac970a9d7,
        0x0a7270a4770a1c709f2709c77099c70972709487091e708f4708ca708a070877,
        0x7084d70824707fb707d2707a970780707577072f70706706de706b67068e7066,
        0x67063e70616705ef705c7705a070579705527052b70504704dd704b670490704,
        0x69704437041d703f7703d1703ab703857035f7033a70314702ef702ca702a570,
        0x2807025b7023670211701ed701c8701a4701807015c7013770114700f0700cc7,
        0x00a870085700617003e7001b6fff86ffd56ffb26ff8f6ff6c6ff4a6ff276ff05,
        0x6fee26fec06fe9e6fe7c6fe5a6fe386fe166fdf56fdd36fdb26fd906fd6f6fd4,
        0xe6fd2d6fd0c6fceb6fcca6fca96fc896fc686fc486fc276fc076fbe76fbc76fb,
        0xa76fb876fb676fb476fb286fb086fae96fac96faaa6fa8b6fa6c6fa4d6fa2e6f,
        0xa0f6f9f06f9d26f9b36f9946f9766f9586f9396f91b6f8fd6f8df6f8c16f8a36,
        0xf8866f8686f84a6f82d6f80f6f7f26f7d56f7b86f79b6f77d6f7616f7446f727,
        0x6f70a6f6ee6f6d16f6b56f6986f67c6f6606f6436f6276f60b6f5ef6f5d46f5b,
        0x86f59c6f5806f5656f5496f52e6f5136f4f86f4dc6f4c16f4a66f48b6f4706f4,
        0x566f43b6f4206f4066f3eb6f3d16f3b66f39c6f3826f3686f34e6f3346f31a6f,
        0x3006f2e66f2cc6f2b36f2996f2806f2666f24d6f2346f21a6f2016f1e86f1cf6,
        0xf1b66f19d6f1856f16c6f1536f13b6f1226f10a6f0f16f0d96f0c16f0a86f090,
        0x6f0786f0606f0486f0316f0196f0016efe96efd26efba6efa36ef8b6ef746ef5,
        0xd6ef466ef2f6ef176ef006eee96eed36eebc6eea56ee8e6ee786ee616ee4b6ee,
        0x346ee1e6ee086edf16eddb6edc56edaf6ed996ed836ed6d6ed576ed426ed2c6e,
        0xd166ed016eceb6ecd66ecc16ecab6ec966ec816ec6c6ec576ec426ec2d6ec186,
        0xec036ebee6ebda6ebc56ebb06eb9c6eb876eb736eb5f6eb4a6eb366eb226eb0e,
        0x6eafa6eae66ead26eabe6eaaa6ea966ea836ea6f6ea5c6ea486ea356ea216ea0,
        0xe6e9fa6e9e76e9d46e9c16e9ae6e99b6e9886e9756e9626e94f6e93d6e92a6e9,
        0x176e9056e8f26e8e06e8ce6e8bb6e8a96e8976e8856e8726e8606e84e6e83c6e,
        0x82b6e8196e8076e7f56e7e46e7d26e7c06e7af6e79d6e78c6e77b6e7696e7586,
        0xe7476e7366e7256e7146e7036e6f26e6e16e6d06e6c06e6af6e69e6e68e6e67d,
        0x6e66d6e65c6e64c6e63c6e62b6e61b6e60b6e5fb6e5eb6e5db6e5cb6e5bb6e5a,
        0xb6e59b6e58c6e57c6e56c6e55d6e54d6e53e6e52e6e51f6e5106e5006e4f16e4,
        0xe26e4d36e4c46e4b56e4a66e4976e4886e4796e46b6e45c6e44d6e43f6e4306e,
        0x4226e4136e4056e3f76e3e86e3da6e3cc6e3be6e3b06e3a26e3946e3866e3786,
        0xe36a6e35c6e34f6e3416e3336e3266e3186e30b6e2fd6e2f06e2e36e2d56e2c8,
        0x6e2bb6e2ae6e2a16e2946e2876e27a6e26d6e2606e2546e2476e23a6e22e6e22,
        0x16e2156e2086e1fc6e1ef6e1e36e1d76e1cb6e1be6e1b26e1a66e19a6e18e6e1,
        0x826e1766e16b6e15f6e1536e1476e13c6e1306e1256e1196e10e6e1026e0f76e,
        0x0ec6e0e16e0d56e0ca6e0bf6e0b46e0a96e09e6e0936e0896e07e6e0736e0686,
        0xe05e6e0536e0496e03e6e0346e0296e01f6e0156e00b6e0006dff66dfec6dfe2,
        0x6dfd86dfce6dfc46dfba6dfb16dfa76df9d6df946df8a6df806df776df6d6df6,
        0x46df5b6df516df486df3f6df366df2d6df246df1b6df126df096df006def76de,
        0xee6dee66dedd6ded46decc6dec36debb6deb26deaa6dea26de996de916de896d,
        0xe816de796de716de696de616de596de516de496de426de3a6de326de2b6de236,
        0xde1c6de146de0d6de066ddfe6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb86ddb26ddab6dda46dd9e6dd976dd916dd8a6dd846dd7e6dd776dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd356dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd096dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc586dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc396dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f97b7de7b7a97b7597b6f07b6707b5d97b52c7b46b7b3987b2b37b1bf7b0b,
        0xf7afb17ae987ad767ac4d7ab1d7a9e77a8ac7a76e7a62e7a4ec7a3a87a2637a1,
        0x1f79fdb79e9879d5679c1579ad77999b798617972a795f5794c3793947926879,
        0x13f7901978ef678dd778cba78ba178a8b78978788687875b786527854b784477,
        0x8347782497814f7805777f6277e7077d8077c9477baa77ac3779de778fc7781c,
        0x7773f776647758c774b6773e2773107724177174770a976fe076f1a76e5576d9,
        0x276cd176c1376b5676a9b769e17692a76874767c07670e7665e765af76502764,
        0x56763ac763037625c761b7761137607075fcf75f2f75e9175df475d5875cbe75,
        0xc2575b8d75af675a61759cd7593a758a87581875788756fa7566d755e1755567,
        0x54cc75443753bb75334752ae75229751a675123750a17502074fa074f2174ea2,
        0x74e2574da874d2d74cb274c3874bbf74b4774acf74a59749e37496e748f97488,
        0x674813747a174730746bf7464f745e07457174504744977442a743be74353742,
        0xe97427f74216741ad74146740de740787401173fac73f4773ee373e7f73e1c73,
        0xdb973d5773cf673c9573c3573bd573b7573b1773ab873a5b739fd739a1739447,
        0x38e97388d73832737d87377e73725736cc736747361c735c47356d73516734c0,
        0x7346b73415733c07336c73318732c4732717321e731cc7317a73128730d77308,
        0x67303672fe672f9672f4772ef872ea972e5b72e0d72dc072d7372d2672cd972c,
        0x8d72c4272bf672bab72b6172b1672acc72a8372a39729f0729a77295f7291772,
        0x8cf7288872841727fa727b37276d72727726e27269c7265772613725ce7258a7,
        0x254672502724bf7247c72439723f7723b57237372331722f0722af7226e7222d,
        0x721ed721ad7216d7212d720ee720af720707203171ff371fb571f7771f3971ef,
        0xc71ebf71e8271e4571e0971dcd71d9171d5571d1971cde71ca371c6871c2d71b,
        0xf371bb971b7f71b4571b0c71ad271a9971a6071a27719ef719b77197f7194771,
        0x90f718d7718a07186971832717fc717c57178f7175971723716ed716b7716827,
        0x164d71618715e3715af7157a7154671512714de714aa714777144371410713dd,
        0x713aa713787134571313712e1712af7127d7124b7121a711e9711b7711867115,
        0x671125710f5710c47109471064710347100470fd570fa670f7670f4770f1870e,
        0xea70ebb70e8c70e5e70e3070e0270dd470da670d7970d4b70d1e70cf170cc470,
        0xc9770c6a70c3e70c1170be570bb970b8d70b6170b3570b0a70ade70ab370a887,
        0x0a5d70a3270a07709dc709b2709877095d7093370909708df708b57088c70862,
        0x7083970810707e6707bd707957076c707437071b706f2706ca706a27067a7065,
        0x27062a70603705db705b47058c705657053e70517704f0704c9704a37047c704,
        0x56704307040a703e4703be70398703727034c7032770302702dc702b77029270,
        0x26d7024870224701ff701da701b6701927016e701497012570102700de700ba7,
        0x009770073700507002c700096ffe66ffc36ffa06ff7e6ff5b6ff386ff166fef3,
        0x6fed16feaf6fe8d6fe6b6fe496fe276fe066fde46fdc26fda16fd806fd5e6fd3,
        0xd6fd1c6fcfb6fcda6fcba6fc996fc786fc586fc386fc176fbf76fbd76fbb76fb,
        0x976fb776fb576fb386fb186faf96fad96faba6fa9b6fa7b6fa5c6fa3d6fa1e6f,
        0xa006f9e16f9c26f9a46f9856f9676f9496f92a6f90c6f8ee6f8d06f8b26f8956,
        0xf8776f8596f83c6f81e6f8016f7e36f7c66f7a96f78c6f76f6f7526f7356f719,
        0x6f6fc6f6df6f6c36f6a66f68a6f66e6f6526f6356f6196f5fd6f5e16f5c66f5a,
        0xa6f58e6f5736f5576f53c6f5206f5056f4ea6f4cf6f4b46f4996f47e6f4636f4,
        0x486f42e6f4136f3f86f3de6f3c46f3a96f38f6f3756f35b6f3416f3276f30d6f,
        0x2f36f2d96f2c06f2a66f28c6f2736f25a6f2406f2276f20e6f1f56f1dc6f1c36,
        0xf1aa6f1916f1786f1606f1476f12e6f1166f0fd6f0e56f0cd6f0b56f09c6f084,
        0x6f06c6f0546f03c6f0256f00d6eff56efde6efc66efaf6ef976ef806ef686ef5,
        0x16ef3a6ef236ef0c6eef56eede6eec76eeb06ee9a6ee836ee6c6ee566ee406ee,
        0x296ee136edfd6ede66edd06edba6eda46ed8e6ed786ed626ed4d6ed376ed216e,
        0xd0c6ecf66ece16eccb6ecb66eca16ec8b6ec766ec616ec4c6ec376ec226ec0d6,
        0xebf96ebe46ebcf6ebbb6eba66eb926eb7d6eb696eb546eb406eb2c6eb186eb04,
        0x6eaf06eadc6eac86eab46eaa06ea8d6ea796ea656ea526ea3e6ea2b6ea176ea0,
        0x46e9f16e9de6e9ca6e9b76e9a46e9916e97e6e96c6e9596e9466e9336e9216e9,
        0x0e6e8fc6e8e96e8d76e8c46e8b26e8a06e88e6e87b6e8696e8576e8456e8336e,
        0x8226e8106e7fe6e7ec6e7db6e7c96e7b86e7a66e7956e7836e7726e7616e7506,
        0xe73e6e72d6e71c6e70b6e6fa6e6ea6e6d96e6c86e6b76e6a76e6966e6856e675,
        0x6e6656e6546e6446e6336e6236e6136e6036e5f36e5e36e5d36e5c36e5b36e5a,
        0x36e5946e5846e5746e5656e5556e5466e5366e5276e5176e5086e4f96e4ea6e4,
        0xdb6e4cb6e4bc6e4ad6e49f6e4906e4816e4726e4636e4556e4466e4386e4296e,
        0x41b6e40c6e3fe6e3f06e3e16e3d36e3c56e3b76e3a96e39b6e38d6e37f6e3716,
        0xe3636e3566e3486e33a6e32d6e31f6e3126e3046e2f76e2e96e2dc6e2cf6e2c2,
        0x6e2b56e2a76e29a6e28d6e2806e2746e2676e25a6e24d6e2416e2346e2276e21,
        0xb6e20e6e2026e1f56e1e96e1dd6e1d16e1c46e1b86e1ac6e1a06e1946e1886e1,
        0x7c6e1706e1656e1596e14d6e1426e1366e12a6e11f6e1146e1086e0fd6e0f26e,
        0x0e66e0db6e0d06e0c56e0ba6e0af6e0a46e0996e08e6e0836e0796e06e6e0636,
        0xe0596e04e6e0436e0396e02f6e0246e01a6e0106e0056dffb6dff16dfe76dfdd,
        0x6dfd36dfc96dfbf6dfb66dfac6dfa26df986df8f6df856df7c6df726df696df5,
        0xf6df566df4d6df446df3a6df316df286df1f6df166df0d6df046defc6def36de,
        0xea6dee16ded96ded06dec86debf6deb76deae6dea66de9e6de956de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4d6de466de3e6de366de2f6de276de206,
        0xde186de116de096de026ddfb6ddf46ddec6dde56ddde6ddd76ddd06ddc96ddc3,
        0x6ddbc6ddb56ddae6dda86dda16dd9a6dd946dd8d6dd876dd816dd7a6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd386dd336dd2d6dd276dd,
        0x226dd1c6dd176dd116dd0c6dd076dd026dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd56dcd06dccb6dcc76dcc26dcbd6dcb96dcb56dcb06dcac6dca86,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 206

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
        checkHeight grid (reachTick 151 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 206 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 206 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 206 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 206 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P206
