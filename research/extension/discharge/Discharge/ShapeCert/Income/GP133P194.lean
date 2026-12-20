import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787ef787be7876c786fa7866a785c0784f97841b783267821b780fe77fd,
        0x377e9877d5177bfe77aa477941777da7766e774fe7738c77219770a576f3076d,
        0xbd76c4c76adb7696d768017669876532763cf762707611575fbc75e6875d1775,
        0xbca75a827593c757fb756bd755847544f7531d751ee750c474f9d74e7a74d5a7,
        0x4c3e74b2674a11748ff747f0746e5745dd744d8743d6742d7741db740e273fec,
        0x73ef973e0873d1a73c2f73b4673a607397c7389b737bd736e0736067352e7345,
        0x973386732b5731e5731187304d72f8572ebe72df972d3572c7472bb572af772a,
        0x3b72981728c9728127275d726a9725f87254772498723eb7234072295721ed72,
        0x1457209f71ffa71f5771eb571e1571d7571cd771c3b71b9f71b0571a6c719d47,
        0x193d718a7718137177f716ed7165c715cc7153d714af71422713967130b71281,
        0x711f871170710e97106270fdd70f5970ed570e5370dd170d5070cd070c5170bd,
        0x370b5570ad870a5c709e170967708ed70875707fd707857070f7069970624705,
        0xaf7053c704c970456703e570374703037029470225701b670149700db7006f70,
        0x0036ff986ff2d6fec36fe5a6fdf16fd886fd216fcb96fc536fbed6fb876fb226,
        0xfabe6fa5a6f9f66f9946f9316f8cf6f86e6f80d6f7ad6f74d6f6ee6f68f6f630,
        0x6f5d26f5756f5186f4bb6f45f6f4046f3a86f34e6f2f36f2996f2406f1e76f18,
        0xe6f1366f0df6f0876f0306efda6ef846ef2e6eed96ee846ee2f6eddb6ed876ed,
        0x346ece16ec8e6ec3c6ebea6eb986eb476eaf66eaa66ea566ea066e9b66e9676e,
        0x9196e8ca6e87c6e82e6e7e16e7946e7476e6fb6e6af6e6636e6176e5cc6e5816,
        0xe5376e4ed6e4a36e4596e4106e3c76e37e6e3356e2ed6e2a66e25e6e2176e1d0,
        0x6e1896e1426e0fc6e0b66e0716e02b6dfe66dfa26df5d6df196ded56de916de4,
        0xe6de0a6ddc76dd856dd426dd006dcbe6dc7c6dc3b6dbfa6dbb96db786db376da,
        0xf76dab76da776da386d9f86d9b96d97a6d93c6d8fd6d8bf6d8816d8436d8066d,
        0x7c96d78c6d74f6d7126d6d66d6996d65d6d6226d5e66d5ab6d56f6d5346d4fa6,
        0xd4bf6d4856d44b6d4116d3d76d39d6d3646d32b6d2f26d2b96d2806d2486d210,
        0x6d1d86d1a06d1686d1316d0fa6d0c26d08c6d0556d01e6cfe86cfb26cf7c6cf4,
        0x66cf106cedb6cea56ce706ce3b6ce076cdd26cd9e6cd696cd356cd016cccd6cc,
        0x9a6cc666cc336cc006cbcd6cb9a6cb686cb356cb036cad16ca9f6ca6d6ca3b6c,
        0xa0a6c9d86c9a76c9766c9456c9146c8e46c8b36c8836c8536c8236c7f36c7c36,
        0xc7946c7646c7356c7066c6d76c6a86c6796c64b6c61c6c5ee6c5c06c5926c564,
        0x6c5366c5096c4db6c4ae6c4816c4546c4276c3fa6c3cd6c3a16c3756c3486c31,
        0xc6c2f06c2c46c2996c26d6c2426c2166c1eb6c1c06c1956c16a6c13f6c1156c0,
        0xea6c0c06c0966c06c6c0426c0186bfee6bfc46bf9b6bf726bf486bf1f6bef66b,
        0xecd6bea56be7c6be536be2b6be036bdda6bdb26bd8a6bd626bd3b6bd136bcec6,
        0xbcc46bc9d6bc766bc4f6bc286bc016bbda6bbb36bb8d6bb676bb406bb1a6baf4,
        0x6bace6baa86ba826ba5d6ba376ba126b9ec6b9c76b9a26b97d6b9586b9336b90,
        0xe6b8ea6b8c56b8a16b87c6b8586b8346b8106b7ec6b7c86b7a56b7816b75d6b7,
        0x3a6b7176b6f36b6d06b6ad6b68a6b6676b6456b6226b6006b5dd6b5bb6b5986b,
        0x5766b5546b5326b5106b4ee6b4cd6b4ab6b48a6b4686b4476b4256b4046b3e36,
        0xb3c26b3a16b3816b3606b33f6b31f6b2fe6b2de6b2be6b29d6b27d6b25d6b23d,
        0x6b21e6b1fe6b1de6b1bf6b19f6b1806b1606b1416b1226b1036b0e46b0c56b0a,
        0x66b0876b0696b04a6b02c6b00d6afef6afd16afb36af956af776af596af3b6af,
        0x1d6aeff6aee26aec46aea76ae8a6ae6c6ae4f6ae326ae156adf86addb6adbf6a,
        0xda26ad856ad696ad4c6ad306ad136acf76acdb6acbf6aca36ac876ac6b6ac4f6,
        0xac346ac186abfd6abe16abc66abaa6ab8f6ab746ab596ab3e6ab236ab086aaed,
        0x6aad26aab86aa9d6aa836aa686aa4e6aa346aa196a9ff6a9e56a9cb6a9b16a99,
        0x76a97e6a9646a94a6a9316a9176a8fe6a8e46a8cb6a8b26a8996a8806a8676a8,
        0x4e6a8356a81c6a8036a7eb6a7d26a7b96a7a16a7896a7706a7586a7406a7286a,
        0x7106a6f86a6e06a6c86a6b06a6996a6816a6696a6526a63a6a6236a60c6a5f56,
        0xa5dd6a5c66a5af6a5986a5816a56a6a5546a53d6a5266a5106a4f96a4e36a4cc,
        0x6a4b66a4a06a48a6a4746a45d6a4486a4326a41c6a4066a3f06a3da6a3c56a3a,
        0xf6a39a6a3846a36f6a35a6a3456a32f6a31a6a3056a2f06a2db6a2c66a2b26a2,
        0x9d6a2886a2746a25f6a24b6a2366a2226a20e6a1f96a1e56a1d16a1bd6a1a96a,
        0x1956a1816a16d6a15a6a1466a1326a11f6a10b6a0f86a0e56a0d16a0be6a0ab6,
        0xa0986a0856a0726a05f6a04c6a0396a0266a0136a00169fee69fdc69fc969fb7,
        0x69fa469f9269f8069f6e69f5b69f4969f3769f2569f1369f0269ef069ede69ec,
        0xc69ebb69ea969e9869e8669e7569e6469e5369e4169e3069e1f69e0e69dfd69d,
        0xec69ddb69dcb69dba69da969d9969d8869d7869d6769d5769d4669d3669d2669,
        0xd1669d0669cf669ce669cd669cc669cb669ca669c9669c8769c7769c6869c586,
        0x9c4969c3969c2a69c1b69c0c69bfd69bed69bde69bcf69bc169bb269ba369b94,
        0x69b8569b7769b6869b5a69b4b69b3d69b2e69b2069b1269b0469af669ae769ad,
        0x969acc69abe69ab069aa269a9469a8669a7969a6b69a5e69a5069a4369a3669a,
        0x2869a1b69a0e69a01699f4699e7699da699cd699c0699b3699a6699996998d69,
        0x98069974699676995b6994e69942699366992a6991e6991169905698f9698ed6,
        0x98e2698d6698ca698be698b3698a76989c6989069885698796986e6986369857,
        0x6984c69841698366982b69820698156980a69800697f5697ea697e0697d5697c,
        0xb697c0697b6697ab697a1697976978d69783697786976e697656975b69751697,
        0x476973d697346972a69720697176970d69704696fb696f1696e8696df696d669,
        0x6cd696c4696bb696b2696a9696a0696976968f696866967d696756966c696646,
        0x965c696536964b696436963b696336962b696236961b696136960b69603695fc,
        0x695f4695ec695e5695dd695d6695cf695c7695c0695b9695b2695ab695a46959,
        0xd695966958f69588695816957b695746956e69567695616955a695546954d695,
        0x47695416953b695356952f69529695236951d69517695126950c695066950169,
        0x4fb694f6694f1694eb694e6694e1694dc694d6694d1694cc694c8694c3694be6,
        0x94b9694b4694b0694ab694a7694a26949e6949a69495694916948d6948969485,
        0x694816947d6947969475694716946e6946a6946669463694606945c694596945,
        0x6694526944f6944c694496944669443694406943e6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941369411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787f8787d77879578733786b2786157855c784897839f782a07818c7806777f3,
        0x477df377ca677b4f779f17788c77722775b477443772d17715d76fe976e7576d,
        0x0276b9176a22768b57674a765e37647f7631e761c17606775f1075dbe75c6f75,
        0xb24759dd7589a7575b75620754e8753b475284751587502f74f0a74de974ccb7,
        0x4bb174a9a74987748767476974660745597445674355742587415e7406673f71,
        0x73e7f73d9073ca473bba73ad2739ee7390b7382b7374e736737359a734c3733e,
        0xf7331c7324c7317e730b272fe972f2172e5b72d9672cd472c1472b5572a99729,
        0xde729257286d727b772703726507259f724ef7244272395722ea722417219872,
        0x0f27204c71fa971f0671e6571dc571d2671c8971bec71b5271ab871a1f719887,
        0x18f27185d717c971736716a47161471584714f671468713dc71350712c67123c,
        0x711b47112c710a57101f70f9b70f1770e9470e1270d9070d1070c9070c1270b9,
        0x470b1770a9a70a1f709a47092a708b170838707c17074a706d47065e705e9705,
        0x75705027048f7041d703ac7033b702cb7025c701ed7017f70112700a5700396f,
        0xfcd6ff626fef86fe8e6fe256fdbc6fd546fced6fc866fc206fbba6fb556faf06,
        0xfa8c6fa286f9c56f9626f9006f89f6f83d6f7dd6f77d6f71d6f6be6f65f6f601,
        0x6f5a46f5466f4ea6f48d6f4316f3d66f37b6f3206f2c66f26d6f2136f1bb6f16,
        0x26f10a6f0b36f05c6f0056efaf6ef596ef036eeae6ee596ee056edb16ed5d6ed,
        0x0a6ecb76ec656ec136ebc16eb706eb1f6eace6ea7e6ea2e6e9de6e98f6e9406e,
        0x8f16e8a36e8556e8086e7ba6e76d6e7216e6d56e6896e63d6e5f26e5a76e55c6,
        0xe5126e4c86e47e6e4346e3eb6e3a26e35a6e3116e2c96e2826e23a6e1f36e1ac,
        0x6e1666e11f6e0d96e0946e04e6e0096dfc46df7f6df3b6def76deb36de6f6de2,
        0xc6dde96dda66dd636dd216dcdf6dc9d6dc5b6dc1a6dbd96db986db586db176da,
        0xd76da976da576da186d9d96d99a6d95b6d91c6d8de6d8a06d8626d8256d7e76d,
        0x7aa6d76d6d7306d6f46d6b76d67b6d63f6d6046d5c86d58d6d5526d5176d4dc6,
        0xd4a26d4686d42e6d3f46d3ba6d3816d3476d30e6d2d56d29d6d2646d22c6d1f4,
        0x6d1bc6d1846d14d6d1156d0de6d0a76d0706d03a6d0036cfcd6cf976cf616cf2,
        0xb6cef56cec06ce8b6ce566ce216cdec6cdb86cd836cd4f6cd1b6cce76ccb46cc,
        0x806cc4d6cc1a6cbe76cbb46cb816cb4e6cb1c6caea6cab86ca866ca546ca226c,
        0x9f16c9c06c98f6c95e6c92d6c8fc6c8cc6c89b6c86b6c83b6c80b6c7db6c7ab6,
        0xc77c6c74d6c71d6c6ee6c6bf6c6916c6626c6346c6056c5d76c5a96c57b6c54d,
        0x6c5206c4f26c4c56c4976c46a6c43d6c4106c3e46c3b76c38b6c35e6c3326c30,
        0x66c2da6c2ae6c2836c2576c22c6c2016c1d56c1aa6c17f6c1556c12a6c1006c0,
        0xd56c0ab6c0816c0576c02d6c0036bfd96bfb06bf866bf5d6bf346bf0b6bee26b,
        0xeb96be906be686be3f6be176bdee6bdc66bd9e6bd766bd4f6bd276bcff6bcd86,
        0xbcb16bc896bc626bc3b6bc146bbed6bbc76bba06bb7a6bb536bb2d6bb076bae1,
        0x6babb6ba956ba6f6ba4a6ba246b9ff6b9da6b9b46b98f6b96a6b9456b9216b8f,
        0xc6b8d76b8b36b88f6b86a6b8466b8226b7fe6b7da6b7b66b7936b76f6b74c6b7,
        0x286b7056b6e26b6bf6b69c6b6796b6566b6336b6116b5ee6b5cc6b5aa6b5876b,
        0x5656b5436b5216b4ff6b4de6b4bc6b49a6b4796b4576b4366b4156b3f46b3d36,
        0xb3b26b3916b3706b34f6b32f6b30e6b2ee6b2ce6b2ad6b28d6b26d6b24d6b22d,
        0x6b20e6b1ee6b1ce6b1af6b18f6b1706b1516b1316b1126b0f36b0d46b0b66b09,
        0x76b0786b0596b03b6b01d6affe6afe06afc26afa46af866af686af4a6af2c6af,
        0x0e6aef16aed36aeb66ae986ae7b6ae5e6ae416ae246ae076adea6adcd6adb06a,
        0xd936ad776ad5a6ad3e6ad226ad056ace96accd6acb16ac956ac796ac5d6ac426,
        0xac266ac0a6abef6abd36abb86ab9d6ab816ab666ab4b6ab306ab156aafb6aae0,
        0x6aac56aaaa6aa906aa756aa5b6aa416aa266aa0c6a9f26a9d86a9be6a9a46a98,
        0xa6a9716a9576a93d6a9246a90a6a8f16a8d86a8be6a8a56a88c6a8736a85a6a8,
        0x416a8286a8106a7f76a7de6a7c66a7ad6a7956a77c6a7646a74c6a7346a71c6a,
        0x7046a6ec6a6d46a6bc6a6a46a68d6a6756a65e6a6466a62f6a6176a6006a5e96,
        0xa5d26a5bb6a5a46a58d6a5766a55f6a5486a5326a51b6a5056a4ee6a4d86a4c1,
        0x6a4ab6a4956a47f6a4696a4526a43d6a4276a4116a3fb6a3e56a3d06a3ba6a3a,
        0x56a38f6a37a6a3646a34f6a33a6a3256a3106a2fb6a2e66a2d16a2bc6a2a76a2,
        0x936a27e6a2696a2556a2406a22c6a2186a2036a1ef6a1db6a1c76a1b36a19f6a,
        0x18b6a1776a1646a1506a13c6a1296a1156a1026a0ee6a0db6a0c86a0b46a0a16,
        0xa08e6a07b6a0686a0556a0426a02f6a01d6a00a69ff769fe569fd269fc069fad,
        0x69f9b69f8969f7769f6469f5269f4069f2e69f1c69f0b69ef969ee769ed569ec,
        0x469eb269ea169e8f69e7e69e6c69e5b69e4a69e3969e2869e1769e0669df569d,
        0xe469dd369dc269db269da169d9069d8069d6f69d5f69d4f69d3e69d2e69d1e69,
        0xd0e69cfe69cee69cde69cce69cbe69cae69c9e69c8f69c7f69c6f69c6069c516,
        0x9c4169c3269c2269c1369c0469bf569be669bd769bc869bb969baa69b9b69b8d,
        0x69b7e69b6f69b6169b5269b4469b3669b2769b1969b0b69afd69aef69ae069ad,
        0x269ac569ab769aa969a9b69a8d69a8069a7269a6569a5769a4a69a3c69a2f69a,
        0x2269a1469a07699fa699ed699e0699d3699c6699b9699ad699a0699936998769,
        0x97a6996d6996169955699486993c6993069924699176990b698ff698f3698e86,
        0x98dc698d0698c4698b8698ad698a1698966988a6987f69874698686985d69852,
        0x698476983c69831698266981b6981069805697fa697f0697e5697da697d0697c,
        0x5697bb697b1697a66979c69792697886977e697736976a69760697566974c697,
        0x42697386972f697256971c6971269709696ff696f6696ed696e3696da696d169,
        0x6c8696bf696b6696ad696a56969c696936968a69682696796967169668696606,
        0x96586964f696476963f696376962f696276961f696176960f6960769600695f8,
        0x695f0695e9695e1695da695d2695cb695c4695bd695b5695ae695a7695a06959,
        0x9695926958c695856957e69577695716956a695646955d69557695516954a695,
        0x446953e69538695326952c69526695206951a695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e3694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69497694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945a694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 194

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
        checkHeight grid (reachTick 133 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 194 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 194 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 194 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 194 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 194 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 194 :=
    (Slice.join 136639
        range430_0
        range430_1)

theorem paid530 : Done (Earns Charts.extra .late₂ .third false)
        .late₂ .third false 133 194 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P194
