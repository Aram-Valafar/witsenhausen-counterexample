import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P140

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006affc6aff06afdc6afbf6af9b6af706af3c6af016aebe6ae746ae236adc,
        0xb6ad6c6ad076ac9a6ac286abb06ab326aaae6aa256a9966a9036a86b6a7ce6a7,
        0x2d6a6886a5df6a5326a4826a3ce6a3176a25e6a1a16a0e36a02169f5d69e9869,
        0xdd069d0769c3c69b7069aa2699d46990369832697616968e695bb694e7694136,
        0x933f6926a69195690c068fea68f1568e4068d6b68c9668bc268aed68a1968946,
        0x68872687a0686cd685fc6852b6845a6838a682bb681ec6811e6805167f8567eb,
        0x967dee67d2467c5a67b9267aca67a036793d67877677b3676ef6762c6756b674,
        0xaa673e96732a6726c671ae670f26703666f7b66ec166e0866d5066c9966be266,
        0xb2d66a78669c4669116685f667ae666fe6664e665a0664f26644566399662ee6,
        0x62446619a660f26604a65fa365efc65e5765db265d0f65c6c65bc965b2865a87,
        0x659e765948658aa6580d65770656d4656386559e655046546b653d26533b652a,
        0x46520e65178650e36504f64fbc64f2964e9764e0564d7564ce464c5564bc664b,
        0x3864aab64a1e64992649066487b647f164767646de64656645ce64546644c064,
        0x43a643b46432f642ab64227641a4641216409f6401d63f9c63f1c63e9c63e1d6,
        0x3d9e63d2063ca263c2563ba863b2c63ab063a35639ba63940638c66384d637d5,
        0x6375c636e56366d635f7635806350b6349563420633ac63338632c463251631d,
        0xf6316d630fb6308a6301962fa862f3862ec962e5a62deb62d7d62d0f62ca162c,
        0x3462bc862b5b62af062a8462a19629ae62944628da62871628086279f6273762,
        0x6cf62667626006259962533624cc62467624016239c62338622d36226f6220c6,
        0x21a862145620e3620816201f61fbd61f5c61efb61e9a61e3a61dda61d7b61d1b,
        0x61cbc61c5e61c0061ba261b4461ae661a8961a2d619d06197461918618bd6186,
        0x161807617ac61752616f76169e61644615eb6159261539614e16148961431613,
        0xda613836132c612d56127f61228611d36117d61128610d36107e6102960fd560,
        0xf8160f2d60eda60e8760e3460de160d8e60d3c60cea60c9860c4760bf660ba56,
        0x0b5460b0360ab360a6360a13609c46097460925608d7608886083a607eb6079d,
        0x6075060702606b5606686061b605cf6058260536604ea6049f6045360408603b,
        0xd6037260327602dd6029360249601ff601b66016c60123600da6009160049600,
        0x015ffb85ff705ff295fee15fe9a5fe535fe0c5fdc55fd7f5fd385fcf25fcac5f,
        0xc665fc215fbdc5fb965fb515fb0d5fac85fa845fa3f5f9fb5f9b75f9745f9305,
        0xf8ed5f8aa5f8675f8245f7e15f79f5f75d5f71b5f6d95f6975f6555f6145f5d3,
        0x5f5925f5515f5105f4d05f4905f44f5f40f5f3d05f3905f3505f3115f2d25f29,
        0x35f2545f2165f1d75f1995f15b5f11d5f0df5f0a15f0635f0265efe95efac5ef,
        0x6f5ef325eef65eeb95ee7d5ee415ee055edc95ed8e5ed525ed175ecdb5eca05e,
        0xc665ec2b5ebf05ebb65eb7c5eb415eb075eace5ea945ea5a5ea215e9e85e9af5,
        0xe9765e93d5e9045e8cc5e8935e85b5e8235e7eb5e7b35e77b5e7445e70c5e6d5,
        0x5e69e5e6675e6305e5fa5e5c35e58d5e5565e5205e4ea5e4b45e47e5e4495e41,
        0x35e3de5e3a95e3745e33f5e30a5e2d55e2a15e26c5e2385e2045e1d05e19c5e1,
        0x685e1345e1015e0ce5e09a5e0675e0345e0015dfce5df9c5df695df375df055d,
        0xed35dea15de6f5de3d5de0b5ddda5dda85dd775dd465dd155dce45dcb35dc835,
        0xdc525dc225dbf15dbc15db915db615db315db025dad25daa25da735da445da15,
        0x5d9e65d9b75d9885d9595d92b5d8fc5d8ce5d8a05d8725d8445d8165d7e85d7b,
        0xb5d78d5d7605d7335d7055d6d85d6ab5d67e5d6525d6255d5f95d5cc5d5a05d5,
        0x745d5485d51c5d4f05d4c45d4995d46d5d4425d4165d3eb5d3c05d3955d36a5d,
        0x33f5d3155d2ea5d2c05d2955d26b5d2415d2175d1ed5d1c35d19a5d1705d1475,
        0xd11d5d0f45d0cb5d0a25d0795d0505d0275cffe5cfd65cfad5cf855cf5d5cf34,
        0x5cf0c5cee45cebd5ce955ce6d5ce465ce1e5cdf75cdd05cda85cd815cd5b5cd3,
        0x45cd0d5cce65ccc05cc995cc735cc4d5cc275cc005cbdb5cbb55cb8f5cb695cb,
        0x445cb1e5caf95cad45caae5ca895ca645ca3f5ca1b5c9f65c9d15c9ad5c9885c,
        0x9645c9405c91c5c8f85c8d45c8b05c88c5c8695c8455c8225c7fe5c7db5c7b85,
        0xc7955c7725c74f5c72c5c7095c6e75c6c45c6a25c67f5c65d5c63b5c6195c5f7,
        0x5c5d55c5b35c5925c5705c54f5c52d5c50c5c4eb5c4ca5c4a85c4885c4675c44,
        0x65c4255c4055c3e45c3c45c3a35c3835c3635c3435c3235c3035c2e35c2c45c2,
        0xa45c2855c2655c2465c2275c2075c1e85c1c95c1aa5c18c5c16d5c14e5c1305c,
        0x1115c0f35c0d55c0b75c0985c07a5c05d5c03f5c0215c0035bfe65bfc85bfab5,
        0xbf8e5bf705bf535bf365bf195befc5bee05bec35bea65be8a5be6d5be515be35,
        0x5be195bdfc5bde05bdc55bda95bd8d5bd715bd565bd3a5bd1f5bd045bce85bcc,
        0xd5bcb25bc975bc7c5bc615bc475bc2c5bc125bbf75bbdd5bbc25bba85bb8e5bb,
        0x745bb5a5bb405bb265bb0d5baf35bada5bac05baa75ba8e5ba745ba5b5ba425b,
        0xa295ba115b9f85b9df5b9c65b9ae5b9965b97d5b9655b94d5b9355b91d5b9055,
        0xb8ed5b8d55b8bd5b8a65b88e5b8775b8605b8485b8315b81a5b8035b7ec5b7d5,
        0x5b7bf5b7a85b7915b77b5b7645b74e5b7385b7225b70c5b6f65b6e05b6ca5b6b,
        0x45b69f5b6895b6735b65e5b6495b6335b61e5b6095b5f45b5df5b5cb5b5b65b5,
        0xa15b58d5b5785b5645b54f5b53b5b5275b5135b4ff5b4eb5b4d75b4c35b4b05b,
        0x49c5b4895b4755b4625b44f5b43b5b4285b4155b4025b3f05b3dd5b3ca5b3b85,
        0xb3a55b3935b3805b36e5b35c5b34a5b3385b3265b3145b3025b2f15b2df5b2ce,
        0x5b2bc5b2ab5b29a5b2895b2785b2675b2565b2455b2345b2235b2135b2025b1f,
        0x25b1e25b1d15b1c15b1b15b1a15b1915b1825b1725b1625b1535b1435b1345b1,
        0x245b1155b1065b0f75b0e85b0d95b0ca5b0bc5b0ad5b09e5b0905b0825b0735b,
        0x0655b0575b0495b03b5b02d5b01f5b0125b0045aff75afe95afdc5afcf5afc15,
        0xafb45afa75af9a5af8d5af815af745af675af5b5af4f5af425af365af2a5af1e,
        0x5af125af065aefa5aeee5aee35aed75aecc5aec05aeb55aeaa5ae9f5ae945ae8,
        0x95ae7e5ae735ae695ae5e5ae535ae495ae3f5ae345ae2a5ae205ae165ae0c5ae,
        0x035adf95adef5ade65addc5add35adca5adc15adb75adaf5ada65ad9d5ad945a,
        0xd8b5ad835ad7a5ad725ad6a5ad625ad595ad515ad4a5ad425ad3a5ad325ad2b5,
        0xad235ad1c5ad155ad0e5ad065acff5acf85acf25aceb5ace45acde5acd75acd1,
        0x5accb5acc45acbe5acb85acb25acad5aca75aca15ac9c5ac965ac915ac8c5ac8,
        0x75ac825ac7d5ac785ac735ac6e5ac6a5ac655ac615ac5d5ac585ac545ac505ac,
        0x4c5ac485ac455ac415ac3e5ac3a5ac375ac345ac305ac2d5ac2a5ac285ac255a,
        0xc225ac205ac1d5ac1b5ac195ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6affe6aff66afe66afcd6afad6af856af566af1e6aee06ae996ae4c6adf76ad9,
        0xc6ad3a6acd06ac616abec6ab716aaf06aa696a9dd6a94d6a8b76a81c6a77d6a6,
        0xda6a6336a5886a4da6a4276a3726a2ba6a1ff6a1416a08169fbf69efa69e3469,
        0xd6b69ca169bd669b0869a3a6996b6989b697c9696f769624695516947d693a86,
        0x92d4691ff6912a6905468f7f68eaa68dd568d0068c2b68b5768a83689af688dc,
        0x68809687366866468593684c2683f2683226825368185680b767fea67f1e67e5,
        0x367d8867cbe67bf567b2d67a666799f678da67815677516768d675cb6750a674,
        0x496738a672cb6720d671506709366fd866f1e66e6466dac66cf466c3d66b8766,
        0xad266a1e6696b668b86680666756666a6665f7665496649b663ef66343662996,
        0x61ef661466609d65ff665f4f65ea965e0465d6065cbd65c1a65b7865ad765a37,
        0x65998658f96585b657be6572165686655eb65551654b76541e65386652ef6525,
        0x8651c36512d650996500564f7264ee064e4e64dbd64d2c64c9d64c0d64b7f64a,
        0xf164a64649d86494c648c064836647ac647226469a646116458a645036447c64,
        0x3f764371642ed64269641e564162640e06405e63fdd63f5c63edc63e5c63ddd6,
        0x3d5f63ce163c6363be663b6a63aee63a72639f76397d639036388a6381163798,
        0x63720636a963632635bb63545634d06345b633e663372632fe6328b63218631a,
        0x663134630c26305162fe062f7062f0062e9162e2262db462d4662cd862c6b62b,
        0xfe62b9162b2562aba62a4f629e4629796290f628a56283c627d36276b6270362,
        0x69b62633625cc62566624ff6249a62434623cf6236a62305622a16223d621da6,
        0x217762114620b26205061fee61f8c61f2b61ecb61e6a61e0a61daa61d4b61cec,
        0x61c8d61c2f61bd061b7361b1561ab861a5b619fe619a261946618ea6188f6183,
        0x4617d96177f61724616cb6167161618615bf615666150d614b56145d61406613,
        0xae6135761300612aa61253611fd611a861152610fd610a86105460fff60fab60,
        0xf5760f0360eb060e5d60e0a60db860d6560d1360cc160c7060c1e60bcd60b7c6,
        0x0b2c60adb60a8b60a3b609ec6099c6094d608fe608af6086160812607c460777,
        0x60729606dc6068f60642605f5605a86055c60510604c4604796042d603e26039,
        0x76034d60302602b86026e60224601da6019160148600ff600b66006d600255ff,
        0xdc5ff945ff4d5ff055febe5fe765fe2f5fde85fda25fd5b5fd155fccf5fc895f,
        0xc445fbfe5fbb95fb745fb2f5faea5faa65fa615fa1d5f9d95f9955f9525f90e5,
        0xf8cb5f8885f8455f8035f7c05f77e5f73c5f6fa5f6b85f6765f6355f5f35f5b2,
        0x5f5715f5315f4f05f4b05f46f5f42f5f3ef5f3b05f3705f3315f2f25f2b25f27,
        0x45f2355f1f65f1b85f17a5f13b5f0fe5f0c05f0825f0455f0075efca5ef8d5ef,
        0x515ef145eed75ee9b5ee5f5ee235ede75edab5ed705ed345ecf95ecbe5ec835e,
        0xc485ec0e5ebd35eb995eb5e5eb245eaea5eab15ea775ea3e5ea045e9cb5e9925,
        0xe9595e9205e8e85e8af5e8775e83f5e8075e7cf5e7975e7605e7285e6f15e6ba,
        0x5e6835e64c5e6155e5de5e5a85e5715e53b5e5055e4cf5e4995e4645e42e5e3f,
        0x95e3c35e38e5e3595e3245e2f05e2bb5e2865e2525e21e5e1ea5e1b65e1825e1,
        0x4e5e11b5e0e75e0b45e0815e04e5e01b5dfe85dfb55df835df505df1e5deec5d,
        0xeba5de885de565de245ddf25ddc15dd905dd5e5dd2d5dcfc5dccc5dc9b5dc6a5,
        0xdc3a5dc095dbd95dba95db795db495db195daea5daba5da8b5da5c5da2c5d9fd,
        0x5d9ce5d99f5d9715d9425d9145d8e55d8b75d8895d85b5d82d5d7ff5d7d25d7a,
        0x45d7775d7495d71c5d6ef5d6c25d6955d6685d63b5d60f5d5e25d5b65d58a5d5,
        0x5e5d5325d5065d4da5d4ae5d4835d4575d42c5d4015d3d65d3ab5d3805d3555d,
        0x32a5d2ff5d2d55d2ab5d2805d2565d22c5d2025d1d85d1ae5d1855d15b5d1325,
        0xd1085d0df5d0b65d08d5d0645d03b5d0135cfea5cfc15cf995cf715cf495cf20,
        0x5cef85ced15cea95ce815ce595ce325ce0b5cde35cdbc5cd955cd6e5cd475cd2,
        0x05ccfa5ccd35ccac5cc865cc605cc3a5cc135cbed5cbc85cba25cb7c5cb565cb,
        0x315cb0c5cae65cac15ca9c5ca775ca525ca2d5ca085c9e45c9bf5c99b5c9765c,
        0x9525c92e5c90a5c8e65c8c25c89e5c87a5c8575c8335c8105c7ed5c7c95c7a65,
        0xc7835c7605c73d5c71b5c6f85c6d55c6b35c6915c66e5c64c5c62a5c6085c5e6,
        0x5c5c45c5a35c5815c55f5c53e5c51d5c4fb5c4da5c4b95c4985c4775c4565c43,
        0x65c4155c3f45c3d45c3b45c3935c3735c3535c3335c3135c2f35c2d35c2b45c2,
        0x945c2755c2555c2365c2175c1f85c1d95c1ba5c19b5c17c5c15e5c13f5c1215c,
        0x1025c0e45c0c65c0a75c0895c06b5c04e5c0305c0125bff55bfd75bfba5bf9c5,
        0xbf7f5bf625bf455bf285bf0b5beee5bed15beb55be985be7c5be5f5be435be27,
        0x5be0a5bdee5bdd25bdb75bd9b5bd7f5bd645bd485bd2d5bd115bcf65bcdb5bcc,
        0x05bca55bc8a5bc6f5bc545bc395bc1f5bc045bbea5bbd05bbb55bb9b5bb815bb,
        0x675bb4d5bb335bb1a5bb005bae65bacd5bab45ba9a5ba815ba685ba4f5ba365b,
        0xa1d5ba045b9eb5b9d35b9ba5b9a25b9895b9715b9595b9415b9295b9115b8f95,
        0xb8e15b8c95b8b25b89a5b8835b86b5b8545b83d5b8265b80f5b7f85b7e15b7ca,
        0x5b7b35b79d5b7865b7705b7595b7435b72d5b7175b7015b6eb5b6d55b6bf5b6a,
        0x95b6945b67e5b6695b6535b63e5b6295b6145b5ff5b5ea5b5d55b5c05b5ab5b5,
        0x975b5825b56e5b5595b5455b5315b51d5b5095b4f55b4e15b4cd5b4ba5b4a65b,
        0x4925b47f5b46c5b4585b4455b4325b41f5b40c5b3f95b3e65b3d45b3c15b3ae5,
        0xb39c5b38a5b3775b3655b3535b3415b32f5b31d5b30b5b2fa5b2e85b2d75b2c5,
        0x5b2b45b2a25b2915b2805b26f5b25e5b24d5b23c5b22c5b21b5b20b5b1fa5b1e,
        0xa5b1da5b1c95b1b95b1a95b1995b1895b17a5b16a5b15a5b14b5b13b5b12c5b1,
        0x1d5b10e5b0ff5b0f05b0e15b0d25b0c35b0b45b0a65b0975b0895b07b5b06c5b,
        0x05e5b0505b0425b0345b0265b0195b00b5affd5aff05afe25afd55afc85afbb5,
        0xafae5afa15af945af875af7a5af6e5af615af555af485af3c5af305af245af18,
        0x5af0c5af005aef45aee95aedd5aed15aec65aebb5aeaf5aea45ae995ae8e5ae8,
        0x35ae795ae6e5ae635ae595ae4e5ae445ae3a5ae2f5ae255ae1b5ae115ae085ad,
        0xfe5adf45adeb5ade15add85adce5adc55adbc5adb35adaa5ada15ad985ad905a,
        0xd875ad7f5ad765ad6e5ad665ad5e5ad555ad4e5ad465ad3e5ad365ad2f5ad275,
        0xad205ad185ad115ad0a5ad035acfc5acf55acee5ace85ace15acdb5acd45acce,
        0x5acc85acc15acbb5acb55acb05acaa5aca45ac9f5ac995ac945ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac715ac6c5ac675ac635ac5f5ac5a5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac245a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 140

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
        checkHeight grid (reachTick 75 140) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 140 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 140 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 140 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P140
