import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P117

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000653ff653fe653fb653f6653f1653ea653e2653d9653cf653c4653b7653a,
        0xa6539b6538b6537965367653546533f6532965312652fa652e1652c7652ac652,
        0x9065272652546523465214651f2651d0651ac65187651626513b65114650eb65,
        0x0c2650986506c650406501364fe564fb664f8764f5664f2564ef264ebf64e8b6,
        0x4e5764e2164deb64db464d7c64d4464d0a64cd064c9664c5a64c1e64be264ba4,
        0x64b6664b2764ae864aa864a6864a27649e5649a3649606491d648d9648946484,
        0xf6480a647c46477e64737646ef646a86465f64617645ce645846453a644f0644,
        0xa56445a6440f643c3643776432a642de6429064243641f5641a7641596410a64,
        0x0bc6406c6401d63fcd63f7e63f2e63edd63e8d63e3c63deb63d9a63d4963cf76,
        0x3ca563c5463c0263baf63b5d63b0b63ab863a6563a13639c06396d63919638c6,
        0x638736381f637cc6377863724636d16367d63629635d5635816352d634d96348,
        0x563431633dc6338863334632e06328b63237631e36318f6313a630e663092630,
        0x3d62fe962f9562f4162eec62e9862e4462df062d9c62d4862cf462ca062c4c62,
        0xbf862ba462b5162afd62aa962a5662a02629af6295b62908628b5628626280f6,
        0x27bc6276962716626c3626706261e625cb6257962527624d46248262430623de,
        0x6238c6233b622e96229862246621f5621a46215362101620b1620606200f61fb,
        0xf61f6e61f1e61ece61e7e61e2e61dde61d8e61d3e61cef61ca061c5061c0161b,
        0xb261b6361b1561ac661a7861a29619db6198d6193f618f1618a3618566180861,
        0x7bb6176e61721616d4616876163a615ee615a26155561509614bd61471614266,
        0x13da6138f61343612f8612ad6126261218611cd6118361138610ee610a46105a,
        0x6101160fc760f7d60f3460eeb60ea260e5960e1060dc760d7f60d3760cee60ca,
        0x660c5e60c1760bcf60b8760b4060af960ab260a6b60a24609dd6099760950609,
        0x0a608c46087e60838607f2607ad6076760722606dd60698606536060f605ca60,
        0x58660541604fd604b96047560431603ee603aa6036760324602e16029e6025b6,
        0x0218601d660194601516010f600cd6008b6004a600085ffc75ff865ff445ff03,
        0x5fec25fe825fe415fe015fdc05fd805fd405fd005fcc05fc815fc415fc025fbc,
        0x25fb835fb445fb055fac75fa885fa4a5fa0b5f9cd5f98f5f9515f9135f8d65f8,
        0x985f85b5f81d5f7e05f7a35f7665f7295f6ed5f6b05f6745f6375f5fb5f5bf5f,
        0x5835f5485f50c5f4d05f4955f45a5f41f5f3e45f3a95f36e5f3335f2f95f2be5,
        0xf2845f24a5f2105f1d65f19c5f1635f1295f0f05f0b65f07d5f0445f00b5efd3,
        0x5ef9a5ef615ef295eef15eeb85ee805ee485ee115edd95eda15ed6a5ed325ecf,
        0xb5ecc45ec8d5ec565ec1f5ebe95ebb25eb7c5eb455eb0f5ead95eaa35ea6d5ea,
        0x385ea025e9cd5e9975e9625e92d5e8f85e8c35e88e5e8595e8255e7f05e7bc5e,
        0x7885e7545e7205e6ec5e6b85e6845e6515e61d5e5ea5e5b75e5835e5505e51e5,
        0xe4eb5e4b85e4855e4535e4215e3ee5e3bc5e38a5e3585e3275e2f55e2c35e292,
        0x5e2605e22f5e1fe5e1cd5e19c5e16b5e13a5e10a5e0d95e0a95e0785e0485e01,
        0x85dfe85dfb85df885df595df295defa5deca5de9b5de6c5de3d5de0e5dddf5dd,
        0xb05dd815dd535dd245dcf65dcc85dc9a5dc6c5dc3e5dc105dbe25dbb45db875d,
        0xb595db2c5daff5dad25daa55da785da4b5da1e5d9f15d9c55d9985d96c5d9405,
        0xd9145d8e85d8bc5d8905d8645d8385d80d5d7e15d7b65d78b5d75f5d7345d709,
        0x5d6de5d6b45d6895d65e5d6345d6095d5df5d5b55d58b5d5615d5375d50d5d4e,
        0x35d4ba5d4905d4665d43d5d4145d3eb5d3c25d3995d3705d3475d31e5d2f55d2,
        0xcd5d2a55d27c5d2545d22c5d2045d1dc5d1b45d18c5d1645d13d5d1155d0ee5d,
        0x0c65d09f5d0785d0515d02a5d0035cfdc5cfb55cf8f5cf685cf425cf1c5cef55,
        0xcecf5cea95ce835ce5d5ce375ce125cdec5cdc65cda15cd7c5cd565cd315cd0c,
        0x5cce75ccc25cc9d5cc785cc545cc2f5cc0b5cbe65cbc25cb9e5cb7a5cb555cb3,
        0x25cb0e5caea5cac65caa25ca7f5ca5b5ca385ca155c9f25c9cf5c9ab5c9895c9,
        0x665c9435c9205c8fe5c8db5c8b95c8965c8745c8525c8305c80e5c7ec5c7ca5c,
        0x7a85c7875c7655c7445c7225c7015c6e05c6be5c69d5c67c5c65b5c63a5c61a5,
        0xc5f95c5d85c5b85c5985c5775c5575c5375c5175c4f75c4d75c4b75c4975c478,
        0x5c4585c4385c4195c3fa5c3da5c3bb5c39c5c37d5c35e5c33f5c3215c3025c2e,
        0x35c2c55c2a65c2885c26a5c24b5c22d5c20f5c1f15c1d35c1b65c1985c17a5c1,
        0x5d5c13f5c1225c1045c0e75c0ca5c0ad5c0905c0735c0565c0395c01d5c0005b,
        0xfe45bfc75bfab5bf8f5bf725bf565bf3a5bf1e5bf025bee75becb5beaf5be945,
        0xbe785be5d5be415be265be0b5bdf05bdd55bdba5bd9f5bd845bd6a5bd4f5bd35,
        0x5bd1a5bd005bce55bccb5bcb15bc975bc7d5bc635bc495bc305bc165bbfc5bbe,
        0x35bbc95bbb05bb975bb7e5bb645bb4b5bb325bb1a5bb015bae85bacf5bab75ba,
        0x9e5ba865ba6e5ba555ba3d5ba255ba0d5b9f55b9dd5b9c55b9ae5b9965b97e5b,
        0x9675b9505b9385b9215b90a5b8f35b8dc5b8c55b8ae5b8975b8805b86a5b8535,
        0xb83d5b8265b8105b7fa5b7e45b7ce5b7b85b7a25b78c5b7765b7605b74b5b735,
        0x5b7205b70a5b6f55b6e05b6cb5b6b65b6a15b68c5b6775b6625b64d5b6395b62,
        0x45b6105b5fb5b5e75b5d35b5bf5b5ab5b5975b5835b56f5b55b5b5485b5345b5,
        0x205b50d5b4fa5b4e65b4d35b4c05b4ad5b49a5b4875b4745b4625b44f5b43c5b,
        0x42a5b4175b4055b3f35b3e05b3ce5b3bc5b3aa5b3985b3875b3755b3635b3525,
        0xb3405b32f5b31d5b30c5b2fb5b2ea5b2d95b2c85b2b75b2a65b2965b2855b274,
        0x5b2645b2535b2435b2335b2235b2135b2035b1f35b1e35b1d35b1c35b1b45b1a,
        0x45b1955b1855b1765b1675b1585b1495b13a5b12b5b11c5b10d5b0ff5b0f05b0,
        0xe25b0d35b0c55b0b65b0a85b09a5b08c5b07e5b0705b0635b0555b0475b03a5b,
        0x02c5b01f5b0115b0045aff75afea5afdd5afd05afc35afb75afaa5af9d5af915,
        0xaf845af785af6c5af605af545af485af3c5af305af245af185af0d5af015aef6,
        0x5aeea5aedf5aed45aec95aebe5aeb35aea85ae9d5ae925ae885ae7d5ae735ae6,
        0x85ae5e5ae545ae4a5ae405ae365ae2c5ae225ae185ae0f5ae055adfc5adf25ad,
        0xe95ade05add75adce5adc55adbc5adb35adaa5ada25ad995ad915ad885ad805a,
        0xd785ad705ad685ad605ad585ad505ad485ad415ad395ad325ad2a5ad235ad1c5,
        0xad155ad0e5ad075ad005acf95acf35acec5ace65acdf5acd95acd35accd5acc7,
        0x5acc15acbb5acb55acaf5acaa5aca45ac9f5ac995ac945ac8f5ac8a5ac855ac8,
        0x05ac7b5ac765ac725ac6d5ac695ac655ac605ac5c5ac585ac545ac505ac4c5ac,
        0x495ac455ac415ac3e5ac3b5ac375ac345ac315ac2e5ac2b5ac285ac265ac235a,
        0xc205ac1e5ac1c5ac195ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x65400653fe653fc653f8653f4653ee653e6653de653d4653ca653be653b0653a,
        0x26539365382653706535d65349653346531e65306652ee652d4652ba6529e652,
        0x8165263652446522465203651e1651be6519a651756514f6512865100650d765,
        0x0ad65082650566502a64ffc64fce64f9e64f6e64f3d64f0b64ed964ea564e716,
        0x4e3c64e0664dcf64d9864d6064d2764ced64cb364c7864c3c64c0064bc364b85,
        0x64b4764b0864ac864a8864a4764a06649c4649816493e648fb648b6648726482,
        0xd647e7647a16475a64713646cb646836463b645f2645a96455f64515644ca644,
        0x8064434643e96439d6435164304642b76426a6421c641ce6418064132640e364,
        0x0946404563ff563fa563f5563f0563eb563e6463e1363dc263d7163d2063cce6,
        0x3c7c63c2b63bd863b8663b3463ae163a8f63a3c639e96399663943638f06389c,
        0x63849637f6637a26374e636fb636a763653635ff635ab6355763503634af6345,
        0xb63406633b26335e6330a632b5632616320d631b96316463110630bc63067630,
        0x1362fbf62f6b62f1662ec262e6e62e1a62dc662d7262d1e62cca62c7662c2262,
        0xbce62b7a62b2762ad362a7f62a2c629d86298562932628de6288b62838627e56,
        0x27926273f626ec6269a62647625f5625a262550624fd624ab6245962407623b5,
        0x6236462312622c06226f6221d621cc6217b6212a620d9620886203761fe761f9,
        0x661f4661ef661ea661e5661e0661db661d6661d1761cc761c7861c2961bda61b,
        0x8b61b3c61aed61a9f61a5061a02619b46196661918618ca6187d6182f617e261,
        0x79461747616fa616ad6166161614615c86157b6152f614e3614976144c614006,
        0x13b4613696131e612d3612886123d611f2611a86115e61113610c96107f61035,
        0x60fec60fa260f5960f0f60ec660e7d60e3460dec60da360d5b60d1260cca60c8,
        0x260c3a60bf360bab60b6460b1c60ad560a8e60a4760a01609ba609746092d608,
        0xe7608a16085b60815607d06078a6074560700606bb6067660631605ec605a860,
        0x5636051f604db604976045360410603cc603896034560302602bf6027c6023a6,
        0x01f7601b56017260130600ee600ac6006b600295ffe75ffa65ff655ff245fee3,
        0x5fea25fe615fe215fde05fda05fd605fd205fce05fca05fc615fc215fbe25fba,
        0x35fb645fb255fae65faa75fa695fa2a5f9ec5f9ae5f9705f9325f8f45f8b75f8,
        0x795f83c5f7ff5f7c15f7845f7485f70b5f6ce5f6925f6565f6195f5dd5f5a15f,
        0x5655f52a5f4ee5f4b35f4775f43c5f4015f3c65f38b5f3515f3165f2dc5f2a15,
        0xf2675f22d5f1f35f1b95f17f5f1465f10c5f0d35f09a5f0615f0285efef5efb6,
        0x5ef7e5ef455ef0d5eed45ee9c5ee645ee2c5edf55edbd5ed855ed4e5ed175ece,
        0x05eca95ec725ec3b5ec045ebcd5eb975eb615eb2a5eaf45eabe5ea885ea535ea,
        0x1d5e9e75e9b25e97d5e9475e9125e8dd5e8a85e8745e83f5e80b5e7d65e7a25e,
        0x76e5e73a5e7065e6d25e69e5e66a5e6375e6035e5d05e59d5e56a5e5375e5045,
        0xe4d15e49f5e46c5e43a5e4085e3d55e3a35e3715e33f5e30e5e2dc5e2aa5e279,
        0x5e2485e2165e1e55e1b45e1835e1535e1225e0f15e0c15e0905e0605e0305e00,
        0x05dfd05dfa05df705df415df115dee25deb25de835de545de255ddf65ddc75dd,
        0x995dd6a5dd3c5dd0d5dcdf5dcb15dc835dc555dc275dbf95dbcb5db9e5db705d,
        0xb435db155dae85dabb5da8e5da615da345da085d9db5d9af5d9825d9565d92a5,
        0xd8fe5d8d25d8a65d87a5d84e5d8235d7f75d7cc5d7a05d7755d74a5d71f5d6f4,
        0x5d6c95d69e5d6745d6495d61f5d5f45d5ca5d5a05d5765d54c5d5225d4f85d4c,
        0xe5d4a55d47b5d4525d4285d3ff5d3d65d3ad5d3845d35b5d3325d30a5d2e15d2,
        0xb95d2905d2685d2405d2185d1f05d1c85d1a05d1785d1505d1295d1015d0da5d,
        0x0b35d08c5d0645d03d5d0165cff05cfc95cfa25cf7c5cf555cf2f5cf085cee25,
        0xcebc5ce965ce705ce4a5ce245cdff5cdd95cdb45cd8e5cd695cd445cd1f5ccf9,
        0x5ccd45ccb05cc8b5cc665cc415cc1d5cbf85cbd45cbb05cb8c5cb685cb435cb2,
        0x05cafc5cad85cab45ca915ca6d5ca4a5ca265ca035c9e05c9bd5c99a5c9775c9,
        0x545c9325c90f5c8ec5c8ca5c8a75c8855c8635c8415c81f5c7fd5c7db5c7b95c,
        0x7975c7765c7545c7335c7115c6f05c6cf5c6ae5c68d5c66c5c64b5c62a5c6095,
        0xc5e95c5c85c5a85c5875c5675c5475c5275c5075c4e75c4c75c4a75c4875c468,
        0x5c4485c4295c4095c3ea5c3cb5c3ac5c38d5c36e5c34f5c3305c3115c2f35c2d,
        0x45c2b55c2975c2795c25a5c23c5c21e5c2005c1e25c1c45c1a75c1895c16b5c1,
        0x4e5c1305c1135c0f65c0d95c0bb5c09e5c0815c0655c0485c02b5c00e5bff25b,
        0xfd55bfb95bf9d5bf805bf645bf485bf2c5bf105bef45bed95bebd5bea15be865,
        0xbe6a5be4f5be345be195bdfe5bde25bdc85bdad5bd925bd775bd5c5bd425bd27,
        0x5bd0d5bcf35bcd85bcbe5bca45bc8a5bc705bc565bc3c5bc235bc095bbf05bbd,
        0x65bbbd5bba35bb8a5bb715bb585bb3f5bb265bb0d5baf45badc5bac35baab5ba,
        0x925ba7a5ba615ba495ba315ba195ba015b9e95b9d15b9ba5b9a25b98a5b9735b,
        0x95b5b9445b92d5b9155b8fe5b8e75b8d05b8b95b8a35b88c5b8755b85f5b8485,
        0xb8325b81b5b8055b7ef5b7d95b7c35b7ad5b7975b7815b76b5b7565b7405b72b,
        0x5b7155b7005b6ea5b6d55b6c05b6ab5b6965b6815b66c5b6585b6435b62f5b61,
        0xa5b6065b5f15b5dd5b5c95b5b55b5a15b58d5b5795b5655b5515b53e5b52a5b5,
        0x175b5035b4f05b4dd5b4ca5b4b65b4a35b4915b47e5b46b5b4585b4465b4335b,
        0x4215b40e5b3fc5b3ea5b3d75b3c55b3b35b3a15b3905b37e5b36c5b35b5b3495,
        0xb3385b3265b3155b3045b2f25b2e15b2d05b2bf5b2af5b29e5b28d5b27d5b26c,
        0x5b25c5b24b5b23b5b22b5b21b5b20b5b1fb5b1eb5b1db5b1cb5b1bc5b1ac5b19,
        0xd5b18d5b17e5b16f5b15f5b1505b1415b1325b1235b1155b1065b0f75b0e95b0,
        0xda5b0cc5b0be5b0af5b0a15b0935b0855b0775b0695b05c5b04e5b0405b0335b,
        0x0255b0185b00b5affe5aff15afe45afd75afca5afbd5afb05afa45af975af8b5,
        0xaf7e5af725af665af5a5af4e5af425af365af2a5af1e5af125af075aefb5aef0,
        0x5aee55aed95aece5aec35aeb85aead5aea25ae985ae8d5ae825ae785ae6e5ae6,
        0x35ae595ae4f5ae455ae3b5ae315ae275ae1d5ae135ae0a5ae005adf75adee5ad,
        0xe45addb5add25adc95adc05adb75adaf5ada65ad9d5ad955ad8c5ad845ad7c5a,
        0xd745ad6c5ad645ad5c5ad545ad4c5ad445ad3d5ad355ad2e5ad275ad205ad185,
        0xad115ad0a5ad045acfd5acf65acef5ace95ace25acdc5acd65acd05acca5acc4,
        0x5acbe5acb85acb25acac5aca75aca15ac9c5ac975ac925ac8c5ac875ac825ac7,
        0xe5ac795ac745ac705ac6b5ac675ac625ac5e5ac5a5ac565ac525ac4e5ac4a5ac,
        0x475ac435ac405ac3c5ac395ac365ac335ac305ac2d5ac2a5ac275ac245ac225a,
        0xc1f5ac1d5ac1b5ac185ac165ac145ac125ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac065ac055ac045ac045ac035ac025ac015ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 117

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
        checkHeight grid (reachTick 75 117) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 117 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 117 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 117 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P117
