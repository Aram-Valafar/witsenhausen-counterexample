import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfc77bf177bde77bc477ba277b7a77b4a77b1377ad677a9277a47779f,
        0x67799f77942778df77877778097779777720776a477624775a0775177748b773,
        0xfc7736a772d47723c771a1771037706476fc276f1f76e7a76dd376d2a76c8176,
        0xbd676b2b76a7e769d17692376875767c67671776668765b97650976459763aa7,
        0x62fb7624b7619d760ee7604075f9275ee575e3875d8c75ce075c3575b8b75ae1,
        0x75a3875990758e8758417579b756f575651755ad7550a75468753c7753277528,
        0x7751e97514b750ae7501274f7774edd74e4374dab74d1374c7c74be674b5274a,
        0xbd74a2a749987490674876747e674757746c97463c745b0745247449a7441074,
        0x387742ff74277741f17416b740e67406273fdf73f5c73eda73e5973dd973d5a7,
        0x3cdb73c5d73be073b6373ae873a6d739f2739797390073887738107379973723,
        0x736ad73639735c573551734de7346c733fb7338a73319732aa7323b731cc7315,
        0xe730f1730857301972fad72f4272ed872e6e72e0572d9d72d3572ccd72c6672c,
        0x0072b9a72b3572ad072a6c72a08729a572942728e07287e7281d727bc7275c72,
        0x6fc7269d7263e725e07258272525724c87246c72410723b472359722fe722a47,
        0x224a721f17219872140720e7720907203971fe271f8b71f3571ee071e8a71e36,
        0x71de171d8d71d3971ce671c9371c4171bef71b9d71b4b71afa71aaa71a5971a0,
        0x9719ba7196a7191b718cd7187f71831717e37179671749716fc716b071664716,
        0x19715cd7158271538714ee714a37145a71410713c77137f71336712ee712a671,
        0x25e71217711d07118971143710fd710b7710717102c70fe770fa270f5e70f197,
        0x0ed570e9270e4e70e0b70dc870d8670d4370d0170cbf70c7e70c3c70bfb70bba,
        0x70b7a70b3970af970ab970a7a70a3a709fb709bc7097e7093f70901708c37088,
        0x5708487080a707cd707907075470717706db7069f7066370628705ed705b1705,
        0x767053c70501704c77048d7045370419703e0703a77036e70335702fc702c470,
        0x28b702537021b701e4701ac701757013e70107700d07009a700637002d6fff76,
        0xffc16ff8c6ff566ff216feec6feb76fe826fe4e6fe196fde56fdb16fd7d6fd49,
        0x6fd166fce26fcaf6fc7c6fc496fc176fbe46fbb26fb806fb4e6fb1c6faea6fab,
        0x96fa876fa566fa256f9f46f9c36f9936f9626f9326f9026f8d26f8a26f8726f8,
        0x436f8136f7e46f7b56f7866f7576f7296f6fa6f6cc6f69d6f66f6f6416f6146f,
        0x5e66f5b96f58b6f55e6f5316f5046f4d76f4aa6f47e6f4526f4256f3f96f3cd6,
        0xf3a16f3766f34a6f31e6f2f36f2c86f29d6f2726f2476f21c6f1f26f1c76f19d,
        0x6f1736f1496f11f6f0f56f0cb6f0a26f0786f04f6f0266effd6efd46efab6ef8,
        0x26ef5a6ef316ef096eee16eeb96ee916ee696ee416ee196edf26edca6eda36ed,
        0x7c6ed556ed2e6ed076ece06ecba6ec936ec6d6ec466ec206ebfa6ebd46ebae6e,
        0xb886eb636eb3d6eb186eaf26eacd6eaa86ea836ea5e6ea396ea156e9f06e9cc6,
        0xe9a76e9836e95f6e93b6e9176e8f36e8cf6e8ab6e8886e8646e8416e81e6e7fa,
        0x6e7d76e7b46e7916e76f6e74c6e7296e7076e6e46e6c26e6a06e67e6e65c6e63,
        0xa6e6186e5f66e5d56e5b36e5926e5706e54f6e52e6e50d6e4ec6e4cb6e4aa6e4,
        0x896e4696e4486e4286e4076e3e76e3c76e3a76e3876e3676e3476e3276e3076e,
        0x2e86e2c86e2a96e28a6e26a6e24b6e22c6e20d6e1ee6e1cf6e1b16e1926e1736,
        0xe1556e1376e1186e0fa6e0dc6e0be6e0a06e0826e0646e0466e0296e00b6dfee,
        0x6dfd06dfb36df966df786df5b6df3e6df216df046dee86decb6deae6de926de7,
        0x56de596de3d6de206de046dde86ddcc6ddb06dd946dd796dd5d6dd416dd266dd,
        0x0a6dcef6dcd36dcb86dc9d6dc826dc676dc4c6dc316dc166dbfb6dbe16dbc66d,
        0xbac6db916db776db5d6db426db286db0e6daf46dada6dac06daa66da8d6da736,
        0xda596da406da266da0d6d9f46d9da6d9c16d9a86d98f6d9766d95d6d9446d92c,
        0x6d9136d8fa6d8e26d8c96d8b16d8986d8806d8686d8506d8386d8206d8086d7f,
        0x06d7d86d7c06d7a96d7916d7796d7626d74a6d7336d71c6d7046d6ed6d6d66d6,
        0xbf6d6a86d6916d67a6d6646d64d6d6366d6206d6096d5f36d5dc6d5c66d5b06d,
        0x5996d5836d56d6d5576d5416d52b6d5156d5006d4ea6d4d46d4bf6d4a96d4946,
        0xd47e6d4696d4546d43e6d4296d4146d3ff6d3ea6d3d56d3c06d3ac6d3976d382,
        0x6d36e6d3596d3456d3306d31c6d3076d2f36d2df6d2cb6d2b76d2a36d28f6d27,
        0xb6d2676d2536d2406d22c6d2186d2056d1f16d1de6d1ca6d1b76d1a46d1916d1,
        0x7d6d16a6d1576d1446d1316d11f6d10c6d0f96d0e66d0d46d0c16d0af6d09c6d,
        0x08a6d0776d0656d0536d0416d02f6d01c6d00a6cff96cfe76cfd56cfc36cfb16,
        0xcfa06cf8e6cf7c6cf6b6cf596cf486cf376cf256cf146cf036cef26cee16ced0,
        0x6cebf6ceae6ce9d6ce8c6ce7c6ce6b6ce5a6ce4a6ce396ce296ce186ce086cdf,
        0x86cde76cdd76cdc76cdb76cda76cd976cd876cd776cd676cd576cd486cd386cd,
        0x286cd196cd096ccfa6cceb6ccdb6cccc6ccbd6ccae6cc9e6cc8f6cc806cc716c,
        0xc626cc546cc456cc366cc276cc196cc0a6cbfb6cbed6cbde6cbd06cbc26cbb36,
        0xcba56cb976cb896cb7b6cb6d6cb5f6cb516cb436cb356cb276cb1a6cb0c6cafe,
        0x6caf16cae36cad66cac86cabb6caae6caa16ca936ca866ca796ca6c6ca5f6ca5,
        0x26ca456ca386ca2c6ca1f6ca126ca066c9f96c9ec6c9e06c9d36c9c76c9bb6c9,
        0xae6c9a26c9966c98a6c97e6c9726c9666c95a6c94e6c9426c9366c92b6c91f6c,
        0x9136c9086c8fc6c8f16c8e56c8da6c8cf6c8c46c8b86c8ad6c8a26c8976c88c6,
        0xc8816c8766c86b6c8606c8566c84b6c8406c8366c82b6c8216c8166c80c6c801,
        0x6c7f76c7ed6c7e36c7d96c7ce6c7c46c7ba6c7b06c7a76c79d6c7936c7896c78,
        0x06c7766c76c6c7636c7596c7506c7466c73d6c7346c72b6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6da6c6d16c6c86c6c06c6b76c6ae6c6a66c69e6c,
        0x6956c68d6c6856c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6356,
        0xc62d6c6256c61e6c6166c60f6c6076c6006c5f86c5f16c5ea6c5e36c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b26c5ab6c5a46c59d6c5976c5906c58a6c5836c57,
        0xd6c5766c5706c56a6c5646c55d6c5576c5516c54b6c5456c53f6c5396c5346c5,
        0x2e6c5286c5236c51d6c5176c5126c50c6c5076c5026c4fc6c4f76c4f26c4ed6c,
        0x4e86c4e36c4de6c4d96c4d46c4cf6c4cb6c4c66c4c16c4bd6c4b86c4b46c4af6,
        0xc4ab6c4a66c4a26c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47e6c47a,
        0x6c4776c4736c4706c46c6c4696c4656c4626c45f6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bfe77bf777be877bd177bb377b8e77b6277b2f77af577ab477a6c77a1e779c,
        0xa7797077910778ab77840777d07775b776e177663775e17755b774d177444773,
        0xb37731f77288771ee77152770b37701376f7076ecc76e2676d7e76cd576c2b76,
        0xb8076ad476a277697a768cc7681d7676e766bf7661076560764b176401763527,
        0x62a3761f4761457609775fe975f3b75e8e75de275d3675c8a75be075b3575a8c,
        0x759e37593b75894757ee75748756a3755ff7555b754b97541775377752d77523,
        0x875199750fc7506074fc474f2974e9074df774d5f74cc774c3174b9c74b0774a,
        0x74749e17494f748be7482e7479e7471074682745f67456a744df74455743cb74,
        0x342742bb74234741ae74128740a47402073f9d73f1b73e9a73e1973d9973d1a7,
        0x3c9c73c1e73ba173b2573aaa73a2f739b57393c738c37384b737d47375e736e8,
        0x73673735fe7358b73517734a573433733c273351732e17327273203731957312,
        0x8730bb7304f72fe372f7872f0d72ea372e3a72dd172d6972d0172c9a72c3372b,
        0xcd72b6772b0272a9e72a3a729d67297372911728af7284e727ed7278c7272c72,
        0x6cd7266e7260f725b172554724f67249a7243e723e2723867232c722d1722777,
        0x221e721c47216c72113720bc720647200d71fb671f6071f0a71eb571e6071e0b,
        0x71db771d6371d1071cbd71c6a71c1871bc671b7471b2371ad271a8171a31719e,
        0x17199271943718f4718a6718587180a717bc7176f71723716d67168a7163e715,
        0xf3715a87155d71513714c87147f71435713ec713a37135a71312712ca7128271,
        0x23b711f3711ad7116671120710da710947104f7100970fc470f8070f3b70ef77,
        0x0eb470e7070e2d70dea70da770d6470d2270ce070c9e70c5d70c1c70bdb70b9a,
        0x70b5a70b1970ad970a9a70a5a70a1b709dc7099d7095e70920708e2708a47086,
        0x670829707ec707af7077270736706f9706bd70681706467060a705cf70594705,
        0x597051e704e4704aa7047070436703fd703c37038a7035170318702e0702a770,
        0x26f7023770200701c8701917015970122700eb700b57007e70048700126ffdc6,
        0xffa66ff716ff3b6ff066fed16fe9c6fe686fe336fdff6fdcb6fd976fd636fd30,
        0x6fcfc6fcc96fc966fc636fc306fbfd6fbcb6fb996fb676fb356fb036fad16faa,
        0x06fa6e6fa3d6fa0c6f9dc6f9ab6f97a6f94a6f91a6f8ea6f8ba6f88a6f85a6f8,
        0x2b6f7fc6f7cc6f79d6f76f6f7406f7116f6e36f6b56f6866f6586f62b6f5fd6f,
        0x5cf6f5a26f5756f5476f51a6f4ed6f4c16f4946f4686f43b6f40f6f3e36f3b76,
        0xf38b6f3606f3346f3096f2de6f2b26f2876f25c6f2326f2076f1dd6f1b26f188,
        0x6f15e6f1346f10a6f0e06f0b76f08d6f0646f03b6f0116efe86efbf6ef976ef6,
        0xe6ef466ef1d6eef56eecd6eea56ee7d6ee556ee2d6ee056edde6edb76ed8f6ed,
        0x686ed416ed1a6ecf46eccd6eca66ec806ec596ec336ec0d6ebe76ebc16eb9b6e,
        0xb766eb506eb2a6eb056eae06eabb6ea966ea716ea4c6ea276ea026e9de6e9b96,
        0xe9956e9716e94d6e9296e9056e8e16e8bd6e8996e8766e8536e82f6e80c6e7e9,
        0x6e7c66e7a36e7806e75d6e73b6e7186e6f66e6d36e6b16e68f6e66d6e64b6e62,
        0x96e6076e5e56e5c46e5a26e5816e5606e53e6e51d6e4fc6e4db6e4ba6e49a6e4,
        0x796e4586e4386e4176e3f76e3d76e3b76e3976e3776e3576e3376e3176e2f86e,
        0x2d86e2b96e2996e27a6e25b6e23c6e21d6e1fe6e1df6e1c06e1a16e1836e1646,
        0xe1466e1276e1096e0eb6e0cd6e0af6e0916e0736e0556e0376e01a6dffc6dfdf,
        0x6dfc26dfa46df876df6a6df4d6df306df136def66ded96debd6dea06de846de6,
        0x76de4b6de2f6de126ddf66ddda6ddbe6dda26dd866dd6b6dd4f6dd336dd186dc,
        0xfc6dce16dcc66dcab6dc8f6dc746dc596dc3e6dc246dc096dbee6dbd36dbb96d,
        0xb9e6db846db6a6db4f6db356db1b6db016dae76dacd6dab36da996da806da666,
        0xda4d6da336da1a6da006d9e76d9ce6d9b56d99c6d9836d96a6d9516d9386d91f,
        0x6d9076d8ee6d8d56d8bd6d8a56d88c6d8746d85c6d8446d82c6d8146d7fc6d7e,
        0x46d7cc6d7b46d79d6d7856d76e6d7566d73f6d7276d7106d6f96d6e26d6cb6d6,
        0xb46d69d6d6866d66f6d6586d6426d62b6d6146d5fe6d5e76d5d16d5bb6d5a56d,
        0x58e6d5786d5626d54c6d5366d5206d50b6d4f56d4df6d4ca6d4b46d49e6d4896,
        0xd4746d45e6d4496d4346d41f6d40a6d3f56d3e06d3cb6d3b66d3a16d38d6d378,
        0x6d3636d34f6d33a6d3266d3126d2fd6d2e96d2d56d2c16d2ad6d2996d2856d27,
        0x16d25d6d2496d2366d2226d20e6d1fb6d1e76d1d46d1c16d1ad6d19a6d1876d1,
        0x746d1616d14e6d13b6d1286d1156d1026d0f06d0dd6d0ca6d0b86d0a56d0936d,
        0x0816d06e6d05c6d04a6d0386d0266d0136d0016cff06cfde6cfcc6cfba6cfa86,
        0xcf976cf856cf746cf626cf516cf3f6cf2e6cf1d6cf0c6cefa6cee96ced86cec7,
        0x6ceb66cea56ce956ce846ce736ce636ce526ce416ce316ce206ce106ce006cde,
        0xf6cddf6cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd506cd406cd306cd,
        0x216cd116cd026ccf26cce36ccd46ccc46ccb56cca66cc976cc886cc796cc6a6c,
        0xc5b6cc4c6cc3d6cc2f6cc206cc116cc036cbf46cbe66cbd76cbc96cbbb6cbac6,
        0xcb9e6cb906cb826cb746cb666cb586cb4a6cb3c6cb2e6cb216cb136cb056caf8,
        0x6caea6cadd6cacf6cac26cab46caa76ca9a6ca8d6ca806ca736ca666ca596ca4,
        0xc6ca3f6ca326ca256ca186ca0c6c9ff6c9f36c9e66c9da6c9cd6c9c16c9b56c9,
        0xa86c99c6c9906c9846c9786c96c6c9606c9546c9486c93c6c9316c9256c9196c,
        0x90e6c9026c8f76c8eb6c8e06c8d46c8c96c8be6c8b36c8a86c89d6c8916c8876,
        0xc87c6c8716c8666c85b6c8506c8466c83b6c8306c8266c81b6c8116c8076c7fc,
        0x6c7f26c7e86c7de6c7d46c7c96c7bf6c7b56c7ac6c7a26c7986c78e6c7846c77,
        0xb6c7716c7676c75e6c7556c74b6c7426c7386c72f6c7266c71d6c7146c70b6c7,
        0x026c6f96c6f06c6e76c6de6c6d56c6cd6c6c46c6bb6c6b36c6aa6c6a26c6996c,
        0x6916c6896c6816c6786c6706c6686c6606c6586c6506c6486c6406c6396c6316,
        0xc6296c6216c61a6c6126c60b6c6036c5fc6c5f56c5ed6c5e66c5df6c5d86c5d1,
        0x6c5ca6c5c36c5bc6c5b56c5ae6c5a76c5a16c59a6c5936c58d6c5866c5806c57,
        0xa6c5736c56d6c5676c5606c55a6c5546c54e6c5486c5426c53c6c5376c5316c5,
        0x2b6c5256c5206c51a6c5156c50f6c50a6c5046c4ff6c4fa6c4f56c4ef6c4ea6c,
        0x4e56c4e06c4db6c4d76c4d26c4cd6c4c86c4c46c4bf6c4ba6c4b66c4b16c4ad6,
        0xc4a96c4a46c4a06c49c6c4986c4946c4906c48c6c4886c4846c4806c47c6c479,
        0x6c4756c4716c46e6c46a6c4676c4646c4606c45d6c45a6c4576c4536c4506c44,
        0xd6c44a6c4486c4456c4426c43f6c43d6c43a6c4376c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 191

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
        checkHeight grid (reachTick 145 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 191 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 191 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 191 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 191 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 191 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 191 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 191 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P191
