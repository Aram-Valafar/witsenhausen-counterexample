import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P141

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006b3fc6b3ee6b3d86b3b96b3926b3626b32a6b2ea6b2a16b2516b1f86b19,
        0x86b1316b0c36b04d6afd26af4f6aec76ae386ada46ad0a6ac6c6abc86ab1f6aa,
        0x726a9c16a90b6a8536a7966a6d66a6136a54d6a4846a3b96a2eb6a21c6a14b6a,
        0x07769fa269ecc69df469d1b69c4169b6669a8b699ae698d1697f469716696386,
        0x95596947b6939d692be691e0691026902468f4668e6968d8d68cb068bd468af9,
        0x68a1e689446886b68792686ba685e36850c68436683616828d681ba680e76801,
        0x667f4567e7567da667cd867c0b67b3f67a74679aa678e167818677516768b675,
        0xc5675016743d6737b672b9671f9671396707a66fbd66f0066e4466d8966cd066,
        0xc1766b5f66aa8669f26693d66888667d56672366671665c16651166462663b46,
        0x63086625b661b0661066605d65fb465f0c65e6565dbf65d1a65c7665bd265b2f,
        0x65a8d659ec6594c658ad6580e65770656d3656366559b6550065466653cc6533,
        0x46529c652056516e650d86504364faf64f1c64e8964df764d6564cd464c4464b,
        0xb564b2664a9864a0a6497d648f164866647db64750646c76463e645b56452d64,
        0x4a6644206439a643146428f6420b6418764104640826400063f7e63efe63e7d6,
        0x3dfe63d7e63d0063c8263c0463b8763b0a63a8e63a13639986391d638a46382a,
        0x637b163739636c163649635d26355c634e663470633fb63386633126329e6322,
        0xb631b863146630d46306262ff162f8162f1162ea162e3262dc362d5462ce662c,
        0x7962c0b62b9f62b3262ac662a5b629ef629856291a628b062847627dd6277562,
        0x70c626a46263c625d56256e62508624a16243c623d6623716230c622a8622446,
        0x21e06217d6211a620b76205561ff361f9161f3061ecf61e6e61e0e61dae61d4e,
        0x61cef61c9061c3161bd361b7561b1761aba61a5d61a00619a361947618eb6189,
        0x061835617da6177f61725616ca6167161617615be615656150c614b46145c614,
        0x04613ad61355612fe612a861251611fb611a561150610fa610a56105160ffc60,
        0xfa860f5460f0060ead60e5960e0660db460d6160d0f60cbd60c6b60c1a60bc96,
        0x0b7860b2760ad660a8660a36609e66099760947608f8608aa6085b6080d607be,
        0x6077160723606d5606886063b605ee605a2605566050a604be6047260427603d,
        0xb6039060345602fb602b1602666021c601d36018960140600f7600ae60065600,
        0x1d5ffd45ff8c5ff445fefd5feb55fe6e5fe275fde05fd995fd535fd0d5fcc65f,
        0xc815fc3b5fbf55fbb05fb6b5fb265fae15fa9d5fa585fa145f9d05f98c5f9485,
        0xf9055f8c25f87f5f83c5f7f95f7b65f7745f7325f6f05f6ae5f66c5f62b5f5e9,
        0x5f5a85f5675f5275f4e65f4a55f4655f4255f3e55f3a55f3665f3265f2e75f2a,
        0x85f2695f22a5f1ec5f1ad5f16f5f1315f0f35f0b55f0775f03a5effd5efbf5ef,
        0x825ef465ef095eecc5ee905ee545ee185eddc5eda05ed655ed295ecee5ecb35e,
        0xc785ec3d5ec025ebc85eb8d5eb535eb195eadf5eaa55ea6c5ea325e9f95e9c05,
        0xe9875e94e5e9155e8dc5e8a45e86b5e8335e7fb5e7c35e78b5e7545e71c5e6e5,
        0x5e6ae5e6775e6405e6095e5d25e59c5e5655e52f5e4f95e4c35e48d5e4585e42,
        0x25e3ed5e3b75e3825e34d5e3185e2e35e2af5e27a5e2465e2125e1de5e1aa5e1,
        0x765e1425e10e5e0db5e0a85e0745e0415e00e5dfdc5dfa95df765df445df125d,
        0xedf5dead5de7b5de495de185dde65ddb55dd835dd525dd215dcf05dcbf5dc8f5,
        0xdc5e5dc2d5dbfd5dbcd5db9d5db6d5db3d5db0d5dadd5daae5da7e5da4f5da20,
        0x5d9f15d9c25d9935d9645d9365d9075d8d95d8ab5d87d5d84f5d8215d7f35d7c,
        0x55d7985d76a5d73d5d7105d6e25d6b55d6895d65c5d62f5d6025d5d65d5aa5d5,
        0x7d5d5515d5255d4f95d4ce5d4a25d4765d44b5d4205d3f45d3c95d39e5d3735d,
        0x3485d31e5d2f35d2c95d29e5d2745d24a5d2205d1f65d1cc5d1a25d1795d14f5,
        0xd1265d0fc5d0d35d0aa5d0815d0585d02f5d0065cfde5cfb55cf8d5cf655cf3c,
        0x5cf145ceec5cec45ce9d5ce755ce4d5ce265cdfe5cdd75cdb05cd895cd625cd3,
        0xb5cd145cced5ccc75cca05cc7a5cc545cc2e5cc075cbe15cbbc5cb965cb705cb,
        0x4a5cb255cb005cada5cab55ca905ca6b5ca465ca215c9fc5c9d85c9b35c98f5c,
        0x96a5c9465c9225c8fe5c8da5c8b65c8925c86f5c84b5c8285c8045c7e15c7be5,
        0xc79b5c7785c7555c7325c70f5c6ec5c6ca5c6a75c6855c6635c6415c61e5c5fc,
        0x5c5db5c5b95c5975c5755c5545c5325c5115c4f05c4cf5c4ae5c48d5c46c5c44,
        0xb5c42a5c40a5c3e95c3c95c3a85c3885c3685c3485c3285c3085c2e85c2c85c2,
        0xa95c2895c26a5c24a5c22b5c20c5c1ed5c1ce5c1af5c1905c1715c1535c1345c,
        0x1165c0f75c0d95c0bb5c09d5c07f5c0615c0435c0255c0075bfea5bfcc5bfaf5,
        0xbf915bf745bf575bf3a5bf1d5bf005bee35bec75beaa5be8d5be715be555be38,
        0x5be1c5be005bde45bdc85bdac5bd905bd755bd595bd3e5bd225bd075bcec5bcd,
        0x05bcb55bc9a5bc7f5bc655bc4a5bc2f5bc155bbfa5bbe05bbc65bbab5bb915bb,
        0x775bb5d5bb435bb295bb105baf65badd5bac35baaa5ba905ba775ba5e5ba455b,
        0xa2c5ba135b9fa5b9e25b9c95b9b15b9985b9805b9685b94f5b9375b91f5b9075,
        0xb8ef5b8d85b8c05b8a85b8915b8795b8625b84b5b8345b81c5b8055b7ef5b7d8,
        0x5b7c15b7aa5b7945b77d5b7675b7505b73a5b7245b70e5b6f85b6e25b6cc5b6b,
        0x65b6a15b68b5b6755b6605b64b5b6355b6205b60b5b5f65b5e15b5cc5b5b85b5,
        0xa35b58e5b57a5b5655b5515b53d5b5295b5155b5015b4ed5b4d95b4c55b4b15b,
        0x49e5b48a5b4775b4635b4505b43d5b42a5b4175b4045b3f15b3de5b3cc5b3b95,
        0xb3a75b3945b3825b3705b35d5b34b5b3395b3275b3165b3045b2f25b2e15b2cf,
        0x5b2be5b2ac5b29b5b28a5b2795b2685b2575b2465b2355b2255b2145b2045b1f,
        0x35b1e35b1d35b1c25b1b25b1a25b1925b1835b1735b1635b1545b1445b1355b1,
        0x255b1165b1075b0f85b0e95b0da5b0cb5b0bd5b0ae5b09f5b0915b0825b0745b,
        0x0665b0585b04a5b03c5b02e5b0205b0125b0055aff75afea5afdc5afcf5afc25,
        0xafb55afa85af9b5af8e5af815af755af685af5c5af4f5af435af375af2a5af1e,
        0x5af125af065aefb5aeef5aee35aed85aecc5aec15aeb65aeaa5ae9f5ae945ae8,
        0x95ae7e5ae745ae695ae5e5ae545ae495ae3f5ae355ae2b5ae215ae175ae0d5ae,
        0x035adf95adf05ade65addd5add35adca5adc15adb85adaf5ada65ad9d5ad945a,
        0xd8c5ad835ad7b5ad725ad6a5ad625ad5a5ad525ad4a5ad425ad3a5ad335ad2b5,
        0xad245ad1c5ad155ad0e5ad075ad005acf95acf25aceb5ace45acde5acd75acd1,
        0x5accb5acc55acbf5acb95acb35acad5aca75aca15ac9c5ac975ac915ac8c5ac8,
        0x75ac825ac7d5ac785ac735ac6e5ac6a5ac655ac615ac5d5ac585ac545ac505ac,
        0x4c5ac495ac455ac415ac3e5ac3a5ac375ac345ac305ac2d5ac2a5ac285ac255a,
        0xc225ac205ac1d5ac1b5ac195ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6b3fe6b3f56b3e36b3c96b3a66b37a6b3466b30a6b2c56b2796b2246b1c86b16,
        0x56b0fa6b0886b00f6af906af0b6ae7f6adee6ad576acbb6ac1a6ab736aac86aa,
        0x196a9666a8af6a7f46a7356a6746a5af6a4e86a41e6a3526a2836a1b36a0e06a,
        0x00c69f3769e5f69d8769cae69bd369af869a1c6993f6986269784696a6695c86,
        0x94ea6940b6932d6924f691706909268fb568ed768dfa68d1e68c4268b6668a8b,
        0x689b1688d7687fe687266864e68577684a1683cb682f768223681506807e67fa,
        0xd67edd67e0d67d3f67c7267ba567ad967a0f679456787c677b4676ed67628675,
        0x636749f673dc6731a6725967198670d96701b66f5e66ea266de766d2c66c7366,
        0xbba66b0366a4c66997668e26682e6677c666ca6661966569664b96640b6635e6,
        0x62b1662066615b660b16600865f6065eb865e1265d6c65cc865c2465b8065ade,
        0x65a3d6599c658fc6585d657bf6572165684655e86554d654b26541965380652e,
        0x765250651b9651236508e64ff964f6564ed264e3f64dae64d1c64c8c64bfc64b,
        0x6d64adf64a51649c464937648ab64820647956470b64682645f964571644ea64,
        0x463643dc64357642d26424d641c964146640c36404163fbf63f3e63ebd63e3d6,
        0x3dbe63d3f63cc163c4363bc563b4963acc63a51639d56395b638e063867637ed,
        0x63775636fc636856360d6359763520634ab63435633c06334c632d863264631f,
        0x16317f6310d6309b6302a62fb962f4962ed962e6962dfa62d8b62d1d62caf62c,
        0x4262bd562b6862afc62a9062a25629ba6294f628e56287b62812627a96274062,
        0x6d86267062609625a26253b624d46246e62409623a36233e622da62276622126,
        0x21ae6214b620e8620866202461fc261f6061eff61e9e61e3e61dde61d7e61d1f,
        0x61cbf61c6161c0261ba461b4661ae861a8b61a2e619d26197561919618be6186,
        0x261807617ac61752616f76169d61644615ea6159161539614e06148861430613,
        0xd8613816132a612d36127d61226611d06117b61125610d06107b6102660fd260,
        0xf7e60f2a60ed660e8360e3060ddd60d8a60d3860ce660c9460c4260bf160ba06,
        0x0b4f60aff60aae60a5e60a0e609be6096f60920608d16088260834607e660797,
        0x6074a606fc606af6066260615605c86057c60530604e4604986044c60401603b,
        0x66036b60320602d66028b60241601f8601ae601646011b600d260089600415ff,
        0xf85ffb05ff685ff215fed95fe925fe4a5fe035fdbd5fd765fd305fce95fca35f,
        0xc5e5fc185fbd35fb8d5fb485fb035fabf5fa7a5fa365f9f25f9ae5f96a5f9275,
        0xf8e35f8a05f85d5f81a5f7d85f7955f7535f7115f6cf5f68d5f64b5f60a5f5c9,
        0x5f5885f5475f5065f4c65f4855f4455f4055f3c55f3855f3465f3075f2c75f28,
        0x85f24a5f20b5f1cc5f18e5f1505f1125f0d45f0965f0595f01b5efde5efa15ef,
        0x645ef275eeeb5eeae5ee725ee365edfa5edbe5ed825ed475ed0b5ecd05ec955e,
        0xc5a5ec1f5ebe55ebaa5eb705eb365eafc5eac25ea885ea4f5ea155e9dc5e9a35,
        0xe96a5e9315e8f85e8c05e8885e84f5e8175e7df5e7a75e7705e7385e7015e6c9,
        0x5e6925e65b5e6245e5ee5e5b75e5815e54a5e5145e4de5e4a85e4725e43d5e40,
        0x75e3d25e39d5e3685e3335e2fe5e2c95e2955e2605e22c5e1f85e1c45e1905e1,
        0x5c5e1285e0f55e0c15e08e5e05b5e0285dff55dfc25df905df5d5df2b5def85d,
        0xec65de945de625de315ddff5ddcd5dd9c5dd6b5dd3a5dd095dcd85dca75dc765,
        0xdc465dc155dbe55dbb55db855db555db255daf55dac65da965da675da385da08,
        0x5d9d95d9aa5d97c5d94d5d91f5d8f05d8c25d8945d8665d8385d80a5d7dc5d7a,
        0xe5d7815d7535d7265d6f95d6cc5d69f5d6725d6455d6195d5ec5d5c05d5945d5,
        0x675d53b5d50f5d4e45d4b85d48c5d4615d4355d40a5d3df5d3b45d3895d35e5d,
        0x3335d3085d2de5d2b35d2895d25f5d2355d20b5d1e15d1b75d18d5d1645d13a5,
        0xd1115d0e85d0be5d0955d06c5d0435d01b5cff25cfc95cfa15cf795cf505cf28,
        0x5cf005ced85ceb05ce895ce615ce3a5ce125cdeb5cdc45cd9c5cd755cd4e5cd2,
        0x85cd015ccda5ccb45cc8d5cc675cc415cc1a5cbf45cbce5cba95cb835cb5d5cb,
        0x385cb125caed5cac85caa25ca7d5ca585ca345ca0f5c9ea5c9c55c9a15c97d5c,
        0x9585c9345c9105c8ec5c8c85c8a45c8805c85d5c8395c8165c7f35c7cf5c7ac5,
        0xc7895c7665c7435c7205c6fe5c6db5c6b95c6965c6745c6525c6305c60d5c5ec,
        0x5c5ca5c5a85c5865c5655c5435c5225c5005c4df5c4be5c49d5c47c5c45b5c43,
        0xb5c41a5c3f95c3d95c3b85c3985c3785c3585c3385c3185c2f85c2d85c2b85c2,
        0x995c2795c25a5c23b5c21b5c1fc5c1dd5c1be5c19f5c1815c1625c1435c1255c,
        0x1065c0e85c0ca5c0ac5c08e5c0705c0525c0345c0165bff95bfdb5bfbe5bfa05,
        0xbf835bf665bf495bf2c5bf0f5bef25bed55beb85be9c5be7f5be635be465be2a,
        0x5be0e5bdf25bdd65bdba5bd9e5bd835bd675bd4b5bd305bd155bcf95bcde5bcc,
        0x35bca85bc8d5bc725bc575bc3d5bc225bc075bbed5bbd35bbb85bb9e5bb845bb,
        0x6a5bb505bb365bb1d5bb035bae95bad05bab65ba9d5ba845ba6b5ba525ba395b,
        0xa205ba075b9ee5b9d55b9bd5b9a45b98c5b9745b95b5b9435b92b5b9135b8fb5,
        0xb8e35b8cc5b8b45b89d5b8855b86e5b8565b83f5b8285b8115b7fa5b7e35b7cc,
        0x5b7b65b79f5b7885b7725b75b5b7455b72f5b7195b7035b6ed5b6d75b6c15b6a,
        0xb5b6965b6805b66b5b6555b6405b62b5b6165b6015b5ec5b5d75b5c25b5ad5b5,
        0x995b5845b5705b55b5b5475b5335b51f5b50b5b4f75b4e35b4cf5b4bb5b4a75b,
        0x4945b4805b46d5b45a5b4475b4335b4205b40d5b3fb5b3e85b3d55b3c25b3b05,
        0xb39d5b38b5b3795b3665b3545b3425b3305b31e5b30d5b2fb5b2e95b2d85b2c6,
        0x5b2b55b2a45b2925b2815b2705b25f5b24e5b23e5b22d5b21c5b20c5b1fb5b1e,
        0xb5b1db5b1ca5b1ba5b1aa5b19a5b18a5b17b5b16b5b15b5b14c5b13c5b12d5b1,
        0x1e5b10f5b0ff5b0f05b0e25b0d35b0c45b0b55b0a75b0985b08a5b07b5b06d5b,
        0x05f5b0515b0435b0355b0275b0195b00c5affe5aff15afe35afd65afc95afbb5,
        0xafae5afa15af955af885af7b5af6e5af625af555af495af3d5af305af245af18,
        0x5af0c5af015aef55aee95aedd5aed25aec75aebb5aeb05aea55ae9a5ae8f5ae8,
        0x45ae795ae6e5ae645ae595ae4f5ae445ae3a5ae305ae265ae1c5ae125ae085ad,
        0xfe5adf45adeb5ade15add85adcf5adc55adbc5adb35adaa5ada15ad995ad905a,
        0xd875ad7f5ad765ad6e5ad665ad5e5ad565ad4e5ad465ad3e5ad365ad2f5ad275,
        0xad205ad195ad115ad0a5ad035acfc5acf55acee5ace85ace15acdb5acd45acce,
        0x5acc85acc25acbc5acb65acb05acaa5aca45ac9f5ac995ac945ac8f5ac895ac8,
        0x45ac7f5ac7a5ac755ac715ac6c5ac685ac635ac5f5ac5b5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac3f5ac3c5ac395ac355ac325ac2f5ac2c5ac295ac265ac245a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 141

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
        checkHeight grid (reachTick 75 141) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 141 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 141 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 141 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P141
