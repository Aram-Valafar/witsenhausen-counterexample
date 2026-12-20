import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P125

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000673ff673fc673f8673f2673e9673e0673d4673c7673b8673a7673946738,
        0x06736a67352673396731e67301672e3672c3672a16727e67259672336720b671,
        0xe1671b66718a6715c6712d670fc670ca67096670616702b66ff366fba66f8066,
        0xf4466f0866ec966e8a66e4a66e0866dc666d8266d3d66cf766cb066c6866c1f6,
        0x6bd566b8966b3e66af166aa366a5466a04669b46696366911668be6686a66816,
        0x667c16676b66715666be666666660e665b56655b66501664a66644b663ef6639,
        0x366336662d96627b6621d661bf6616066100660a16604165fe065f7f65f1e65e,
        0xbd65e5b65df965d9765d3465cd165c6f65c0b65ba865b4465ae065a7c65a1865,
        0x9b46594f658eb6588665821657bc65757656f26568d65627655c26555d654f76,
        0x54926542c653c765361652fb6529665230651ca65165650ff6509a6503464fcf,
        0x64f6964f0464e9f64e3964dd464d6f64d0a64ca564c4064bdb64b7664b1264aa,
        0xd64a49649e4649806491c648b864854647f06478d64729646c66466364600645,
        0x9d6453a644d76447564412643b06434e642ec6428a64229641c7641666410564,
        0x0a46404363fe363f8363f2263ec263e6263e0363da363d4463ce563c8663c276,
        0x3bc963b6a63b0c63aae63a50639f36399563938638db6387e63822637c563769,
        0x6370d636b163655635fa6359f63544634e96348e63434633d96337f63325632c,
        0xc6327263219631c0631676310f630b66305e6300662fae62f5762eff62ea862e,
        0x5162dfa62da362d4d62cf762ca162c4b62bf562ba062b4b62af662aa162a4d62,
        0x9f8629a462950628fc628a96285562802627af6275c6270a626b762665626136,
        0x25c2625706251f624cd6247c6242c623db6238b6233a622ea6229b6224b621fc,
        0x621ac6215d6210e620c0620716202361fd561f8761f3961eec61e9f61e5161e0,
        0x461db861d6b61d1f61cd361c8761c3b61bef61ba461b5861b0d61ac261a7861a,
        0x2d619e3619996194f61905618bb6187261828617df617966174e61705616bd61,
        0x6756162d615e56159d615566150e614c76148061439613f3613ac61366613206,
        0x12da612946124e61209611c46117f6113a610f5610b06106c6102860fe360f9f,
        0x60f5c60f1860ed560e9160e4e60e0b60dc860d8660d4360d0160cbf60c7d60c3,
        0xb60bf960bb860b7660b3560af460ab360a7360a32609f1609b16097160931608,
        0xf1608b26087260833607f4607b46077660737606f8606ba6067b6063d605ff60,
        0x5c1605846054660509604cb6048e6045160414603d86039b6035f60322602e66,
        0x02aa6026f60233601f7601bc60181601456010a600d0600956005a600205ffe6,
        0x5ffab5ff715ff375fefe5fec45fe8b5fe515fe185fddf5fda65fd6d5fd355fcf,
        0xc5fcc45fc8b5fc535fc1b5fbe35fbac5fb745fb3c5fb055face5fa975fa605fa,
        0x295f9f25f9bc5f9855f94f5f9195f8e25f8ad5f8775f8415f80b5f7d65f7a15f,
        0x76b5f7365f7015f6cd5f6985f6635f62f5f5fa5f5c65f5925f55e5f52a5f4f75,
        0xf4c35f48f5f45c5f4295f3f65f3c35f3905f35d5f32a5f2f85f2c55f2935f261,
        0x5f22f5f1fd5f1cb5f1995f1685f1365f1055f0d45f0a25f0715f0405f0105efd,
        0xf5efae5ef7e5ef4d5ef1d5eeed5eebd5ee8d5ee5d5ee2e5edfe5edcf5ed9f5ed,
        0x705ed415ed125ece35ecb45ec865ec575ec285ebfa5ebcc5eb9e5eb705eb425e,
        0xb145eae65eab95ea8b5ea5e5ea305ea035e9d65e9a95e97c5e94f5e9235e8f65,
        0xe8ca5e89d5e8715e8455e8195e7ed5e7c15e7955e76a5e73e5e7135e6e85e6bc,
        0x5e6915e6665e63b5e6105e5e65e5bb5e5915e5665e53c5e5125e4e85e4be5e49,
        0x45e46a5e4405e4175e3ed5e3c45e39a5e3715e3485e31f5e2f65e2cd5e2a45e2,
        0x7c5e2535e22b5e2025e1da5e1b25e18a5e1625e13a5e1125e0eb5e0c35e09c5e,
        0x0745e04d5e0265dfff5dfd85dfb15df8a5df635df3d5df165def05dec95dea35,
        0xde7d5de575de315de0b5dde55ddbf5dd9a5dd745dd4f5dd295dd045dcdf5dcba,
        0x5dc955dc705dc4b5dc265dc025dbdd5dbb95db955db705db4c5db285db045dae,
        0x05dabc5da995da755da515da2e5da0b5d9e75d9c45d9a15d97e5d95b5d9385d9,
        0x165d8f35d8d05d8ae5d88b5d8695d8475d8255d8035d7e15d7bf5d79d5d77b5d,
        0x75a5d7385d7175d6f65d6d45d6b35d6925d6715d6505d62f5d60e5d5ee5d5cd5,
        0xd5ad5d58c5d56c5d54c5d52c5d50b5d4eb5d4cc5d4ac5d48c5d46c5d44d5d42d,
        0x5d40e5d3ef5d3cf5d3b05d3915d3725d3535d3345d3165d2f75d2d85d2ba5d29,
        0xc5d27d5d25f5d2415d2235d2055d1e75d1c95d1ab5d18e5d1705d1525d1355d1,
        0x185d0fa5d0dd5d0c05d0a35d0865d0695d04d5d0305d0135cff75cfda5cfbe5c,
        0xfa25cf865cf695cf4d5cf315cf165cefa5cede5cec25cea75ce8b5ce705ce555,
        0xce395ce1e5ce035cde85cdcd5cdb25cd985cd7d5cd625cd485cd2e5cd135ccf9,
        0x5ccdf5ccc55ccab5cc915cc775cc5d5cc435cc2a5cc105cbf65cbdd5cbc45cba,
        0xa5cb915cb785cb5f5cb465cb2d5cb155cafc5cae35cacb5cab25ca9a5ca825ca,
        0x695ca515ca395ca215ca095c9f15c9da5c9c25c9aa5c9935c97b5c9645c94d5c,
        0x9365c91e5c9075c8f05c8d95c8c35c8ac5c8955c87f5c8685c8525c83b5c8255,
        0xc80f5c7f95c7e35c7cd5c7b75c7a15c78b5c7765c7605c74b5c7355c7205c70a,
        0x5c6f55c6e05c6cb5c6b65c6a15c68c5c6785c6635c64f5c63a5c6265c6115c5f,
        0xd5c5e95c5d55c5c15c5ad5c5995c5855c5715c55e5c54a5c5375c5235c5105c4,
        0xfd5c4e95c4d65c4c35c4b05c49d5c48b5c4785c4655c4535c4405c42e5c41c5c,
        0x4095c3f75c3e55c3d35c3c15c3af5c39d5c38c5c37a5c3685c3575c3465c3345,
        0xc3235c3125c3015c2f05c2df5c2ce5c2bd5c2ac5c29c5c28b5c27b5c26a5c25a,
        0x5c24a5c23a5c22a5c21a5c20a5c1fa5c1ea5c1da5c1cb5c1bb5c1ac5c19c5c18,
        0xd5c17e5c16f5c1605c1515c1425c1335c1245c1155c1075c0f85c0ea5c0db5c0,
        0xcd5c0bf5c0b15c0a35c0955c0875c0795c06b5c05e5c0505c0435c0355c0285c,
        0x01b5c00d5c0005bff35bfe65bfda5bfcd5bfc05bfb35bfa75bf9a5bf8e5bf825,
        0xbf765bf695bf5d5bf515bf455bf3a5bf2e5bf225bf175bf0b5bf005bef45bee9,
        0x5bede5bed35bec85bebd5beb25bea75be9c5be925be875be7d5be735be685be5,
        0xe5be545be4a5be405be365be2c5be225be195be0f5be065bdfc5bdf35bdea5bd,
        0xe15bdd85bdcf5bdc65bdbd5bdb45bdac5bda35bd9b5bd925bd8a5bd825bd795b,
        0xd715bd695bd615bd5a5bd525bd4a5bd435bd3b5bd345bd2d5bd255bd1e5bd175,
        0xbd105bd095bd025bcfc5bcf55bcef5bce85bce25bcdb5bcd55bccf5bcc95bcc3,
        0x5bcbd5bcb85bcb25bcac5bca75bca15bc9c5bc975bc925bc8c5bc885bc835bc7,
        0xe5bc795bc745bc705bc6b5bc675bc635bc5f5bc5a5bc565bc535bc4f5bc4b5bc,
        0x475bc445bc405bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1e5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67400673fe673fa673f5673ee673e5673da673cd673bf673af6739d6738a6737,
        0x56735e673456732b6730f672f2672d3672b26728f6726b672466721f671f6671,
        0xcc671a0671736714467114670e3670b06707b670466700f66fd666f9d66f6266,
        0xf2666ee866eaa66e6a66e2966de766da466d5f66d1a66cd366c8c66c4366bfa6,
        0x6baf66b6366b1766aca66a7b66a2c669dc6698b6693a668e76689466840667eb,
        0x6679666740666e9666926663a665e1665886652e664d4664796641d663c16636,
        0x566308662aa6624c661ee6618f66130660d0660706601065fb065f4f65eed65e,
        0x8c65e2a65dc865d6565d0365ca065c3d65bd965b7665b1265aae65a4a659e665,
        0x9826591d658b865854657ef6578a65725656bf6565a655f56558f6552a654c46,
        0x545f653f9653946532e652c865263651fd6519865132650cc650676500164f9c,
        0x64f3664ed164e6c64e0764da164d3c64cd764c7264c0d64ba964b4464adf64a7,
        0xb64a16649b26494e648ea6488664822647be6475b646f76469464631645ce645,
        0x6b64508644a664443643e16437f6431d642bb6425a641f86419764136640d564,
        0x0746401363fb363f5263ef263e9263e3363dd363d7463d1463cb563c5763bf86,
        0x3b9963b3b63add63a7f63a21639c46396763909638ad63850637f3637976373b,
        0x636df6368363627635cc6357163516634bb6346163406633ac63352632f96329,
        0xf63246631ed631946313b630e26308a6303262fda62f8262f2b62ed362e7c62e,
        0x2562dcf62d7862d2262ccc62c7662c2062bcb62b7562b2062acb62a7762a2262,
        0x9ce6297a62926628d26287f6282c627d96278662733626e16268e6263c625ea6,
        0x259962547624f6624a56245462403623b36236262312622c26227362223621d4,
        0x6218562136620e7620986204a61ffc61fae61f6061f1361ec561e7861e2b61dd,
        0xe61d9161d4561cf961cad61c6161c1561bc961b7e61b3361ae861a9d61a5261a,
        0x08619be619746192a618e0618966184d61804617bb6177261729616e16169961,
        0x65161609615c16157961532614eb614a46145d61416613cf6138961343612fd6,
        0x12b7612716122c611e6611a16115c61117610d26108e6104a6100560fc160f7e,
        0x60f3a60ef660eb360e7060e2d60dea60da760d6560d2260ce060c9e60c5c60c1,
        0xa60bd960b9760b5660b1560ad460a9360a5260a12609d1609916095160911608,
        0xd1608926085260813607d4607956075660717606d96069b6065c6061e605e060,
        0x5a26056560527604ea604ad6047060433603f6603b96037d6034160304602c86,
        0x028c6025160215601da6019e6016360128600ed600b2600786003d600035ffc8,
        0x5ff8e5ff545ff1b5fee15fea75fe6e5fe355fdfb5fdc25fd8a5fd515fd185fce,
        0x05fca75fc6f5fc375fbff5fbc75fb905fb585fb215fae95fab25fa7b5fa445fa,
        0x0d5f9d75f9a05f96a5f9345f8fd5f8c75f8925f85c5f8265f7f15f7bb5f7865f,
        0x7515f71c5f6e75f6b25f67e5f6495f6155f5e05f5ac5f5785f5445f5105f4dd5,
        0xf4a95f4765f4425f40f5f3dc5f3a95f3765f3445f3115f2df5f2ac5f27a5f248,
        0x5f2165f1e45f1b25f1805f14f5f11d5f0ec5f0bb5f08a5f0595f0285eff75efc,
        0x75ef965ef665ef355ef055eed55eea55ee755ee465ee165ede65edb75ed885ed,
        0x595ed295ecfa5eccc5ec9d5ec6e5ec405ec115ebe35ebb55eb875eb595eb2b5e,
        0xafd5eacf5eaa25ea745ea475ea1a5e9ed5e9c05e9935e9665e9395e90c5e8e05,
        0xe8b45e8875e85b5e82f5e8035e7d75e7ab5e7805e7545e7295e6fd5e6d25e6a7,
        0x5e67c5e6515e6265e5fb5e5d05e5a65e57b5e5515e5275e4fd5e4d35e4a95e47,
        0xf5e4555e42b5e4025e3d85e3af5e3865e35c5e3335e30a5e2e25e2b95e2905e2,
        0x675e23f5e2175e1ee5e1c65e19e5e1765e14e5e1265e0ff5e0d75e0af5e0885e,
        0x0615e0395e0125dfeb5dfc45df9d5df775df505df295df035dedc5deb65de905,
        0xde6a5de445de1e5ddf85ddd25ddac5dd875dd615dd3c5dd175dcf15dccc5dca7,
        0x5dc825dc5e5dc395dc145dbf05dbcb5dba75db825db5e5db3a5db165daf25dac,
        0xe5daaa5da875da635da405da1c5d9f95d9d65d9b35d9905d96d5d94a5d9275d9,
        0x045d8e25d8bf5d89d5d87a5d8585d8365d8145d7f25d7d05d7ae5d78c5d76b5d,
        0x7495d7285d7065d6e55d6c45d6a35d6815d6605d6405d61f5d5fe5d5dd5d5bd5,
        0xd59c5d57c5d55c5d53c5d51b5d4fb5d4db5d4bc5d49c5d47c5d45d5d43d5d41e,
        0x5d3fe5d3df5d3c05d3a15d3825d3635d3445d3255d3065d2e85d2c95d2ab5d28,
        0xc5d26e5d2505d2325d2145d1f65d1d85d1ba5d19c5d17f5d1615d1445d1265d1,
        0x095d0ec5d0cf5d0b25d0955d0785d05b5d03e5d0225d0055cfe95cfcc5cfb05c,
        0xf945cf785cf5b5cf3f5cf245cf085ceec5ced05ceb55ce995ce7e5ce625ce475,
        0xce2c5ce115cdf65cddb5cdc05cda55cd8a5cd705cd555cd3b5cd205cd065ccec,
        0x5ccd25ccb85cc9e5cc845cc6a5cc505cc365cc1d5cc035cbea5cbd05cbb75cb9,
        0xe5cb855cb6c5cb535cb3a5cb215cb085caf05cad75cabf5caa65ca8e5ca755ca,
        0x5d5ca455ca2d5ca155c9fd5c9e65c9ce5c9b65c99f5c9875c9705c9585c9415c,
        0x92a5c9135c8fc5c8e55c8ce5c8b75c8a15c88a5c8735c85d5c8475c8305c81a5,
        0xc8045c7ee5c7d85c7c25c7ac5c7965c7805c76b5c7555c7405c72a5c7155c700,
        0x5c6eb5c6d65c6c15c6ac5c6975c6825c66d5c6595c6445c6305c61b5c6075c5f,
        0x35c5df5c5cb5c5b75c5a35c58f5c57b5c5685c5545c5405c52d5c51a5c5065c4,
        0xf35c4e05c4cd5c4ba5c4a75c4945c4815c46f5c45c5c4495c4375c4255c4125c,
        0x4005c3ee5c3dc5c3ca5c3b85c3a65c3945c3835c3715c3605c34e5c33d5c32c5,
        0xc31a5c3095c2f85c2e75c2d65c2c65c2b55c2a45c2945c2835c2735c2625c252,
        0x5c2425c2325c2225c2125c2025c1f25c1e25c1d35c1c35c1b35c1a45c1955c18,
        0x55c1765c1675c1585c1495c13a5c12b5c11d5c10e5c1005c0f15c0e35c0d45c0,
        0xc65c0b85c0aa5c09c5c08e5c0805c0725c0655c0575c0495c03c5c02f5c0215c,
        0x0145c0075bffa5bfed5bfe05bfd35bfc65bfba5bfad5bfa15bf945bf885bf7c5,
        0xbf6f5bf635bf575bf4b5bf405bf345bf285bf1c5bf115bf055befa5beef5bee3,
        0x5bed85becd5bec25beb75bead5bea25be975be8d5be825be785be6d5be635be5,
        0x95be4f5be455be3b5be315be275be1e5be145be0b5be015bdf85bdee5bde55bd,
        0xdc5bdd35bdca5bdc15bdb95bdb05bda75bd9f5bd965bd8e5bd865bd7d5bd755b,
        0xd6d5bd655bd5e5bd565bd4e5bd475bd3f5bd385bd305bd295bd225bd1b5bd145,
        0xbd0d5bd065bcff5bcf85bcf25bceb5bce55bcdf5bcd85bcd25bccc5bcc65bcc0,
        0x5bcba5bcb55bcaf5bca95bca45bc9f5bc995bc945bc8f5bc8a5bc855bc805bc7,
        0xb5bc775bc725bc6e5bc695bc655bc615bc5d5bc585bc545bc515bc4d5bc495bc,
        0x465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245bc215b,
        0xc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 125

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
        checkHeight grid (reachTick 79 125) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 125 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 125 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 125 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 125 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 125 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P125
