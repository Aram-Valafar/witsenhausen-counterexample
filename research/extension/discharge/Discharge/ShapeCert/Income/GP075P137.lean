import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P137

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006a3fd6a3f46a3e46a3ce6a3b26a3916a3696a33b6a3086a2ce6a28f6a24,
        0xb6a2016a1b26a15d6a1036a0a56a04269fda69f6d69efc69e8769e0d69d9069d,
        0x0e69c8969c0169b7569ae669a53699be699266988b697ee6974e696ab6960769,
        0x561694b86940e69362692b46920569155690a368ff068f3c68e8768dd168d196,
        0x8c6268ba968af068a366897c688c1688066874b6868f685d4685186845c683a0,
        0x682e4682286816c680b067ff467f3867e7d67dc267d0767c4d67b9367ad967a2,
        0x067967678ae677f66773f67687675d16751b67465673b0672fc6724867194670,
        0xe26702f66f7e66ecd66e1d66d6d66cbe66c1066b6266ab566a086695c668b166,
        0x8076675d666b46660c66564664bd6641766371662cc6622866184660e16603f6,
        0x5f9d65efc65e5c65dbc65d1d65c7f65be265b4565aa965a0d65972658d86583e,
        0x657a56570d65676655df65548654b36541e65389652f565262651d06513e650a,
        0xd6501c64f8c64efd64e6e64de064d5264cc564c3964bad64b2264a9764a0d649,
        0x83648fa64872647ea64763646dc64656645d16454c644c864444643c06433d64,
        0x2bb64239641b864138640b76403863fb963f3a63ebc63e3e63dc163d4563cc86,
        0x3c4d63bd263b5763add63a63639ea63971638f9638816380a637936371c636a7,
        0x63631635bc63547634d36345f633ec63379633076329563223631b263141630d,
        0x16306162ff262f8362f1462ea662e3862dcb62d5e62cf162c8562c1962bad62b,
        0x4262ad862a6d62a036299a62931628c862860627f76279062728626c16265b62,
        0x5f56258f62529624c46245f623fb6239762333622cf6226c62209621a7621456,
        0x20e3620826202061fc061f5f61eff61e9f61e4061de061d8261d2361cc561c67,
        0x61c0961bac61b4f61af261a9661a39619de6198261927618cc6187161817617b,
        0xd6176361709616b061657615ff615a66154e614f66149f61447613f06139a613,
        0x43612ed6129761241611ec6119761142610ed610996104560ff160f9d60f4a60,
        0xef760ea460e5160dff60dad60d5b60d0a60cb860c6760c1660bc660b7560b256,
        0x0ad560a8560a36609e76099860949608fa608ac6085e60810607c26077560728,
        0x606db6068e60642605f5605a96055d60512604c66047b60430603e56039b6035,
        0x060306602bc6027260229601e0601966014d60105600bc600746002c5ffe45ff,
        0x9c5ff555ff0d5fec65fe7f5fe395fdf25fdac5fd655fd205fcda5fc945fc4f5f,
        0xc0a5fbc55fb805fb3b5faf75fab25fa6e5fa2a5f9e75f9a35f9605f91d5f8da5,
        0xf8975f8545f8125f7cf5f78d5f74b5f7095f6c85f6865f6455f6045f5c35f583,
        0x5f5425f5025f4c15f4815f4415f4025f3c25f3835f3445f3045f2c65f2875f24,
        0x85f20a5f1cc5f18e5f1505f1125f0d45f0975f05a5f01c5efdf5efa35ef665ef,
        0x2a5eeed5eeb15ee755ee395edfd5edc25ed865ed4b5ed105ecd55ec9a5ec5f5e,
        0xc255ebeb5ebb05eb765eb3c5eb035eac95ea8f5ea565ea1d5e9e45e9ab5e9725,
        0xe9395e9015e8c95e8905e8585e8205e7e95e7b15e77a5e7425e70b5e6d45e69d,
        0x5e6665e62f5e5f95e5c25e58c5e5565e5205e4ea5e4b45e47f5e4495e4145e3d,
        0xf5e3aa5e3755e3405e30b5e2d75e2a25e26e5e23a5e2065e1d25e19e5e16b5e1,
        0x375e1045e0d05e09d5e06a5e0375e0055dfd25dfa05df6d5df3b5df095ded75d,
        0xea55de735de415de105dddf5ddad5dd7c5dd4b5dd1a5dce95dcb95dc885dc585,
        0xdc275dbf75dbc75db975db675db385db085dad95daa95da7a5da4b5da1c5d9ed,
        0x5d9be5d98f5d9615d9325d9045d8d65d8a85d87a5d84c5d81e5d7f15d7c35d79,
        0x65d7685d73b5d70e5d6e15d6b45d6875d65b5d62e5d6025d5d55d5a95d57d5d5,
        0x515d5255d4f95d4ce5d4a25d4775d44b5d4205d3f55d3ca5d39f5d3745d34a5d,
        0x31f5d2f55d2ca5d2a05d2765d24c5d2225d1f85d1ce5d1a55d17b5d1525d1285,
        0xd0ff5d0d65d0ad5d0845d05b5d0325d00a5cfe15cfb95cf915cf685cf405cf18,
        0x5cef05cec95cea15ce795ce525ce2a5ce035cddc5cdb55cd8e5cd675cd405cd1,
        0xa5ccf35cccc5cca65cc805cc5a5cc335cc0d5cbe75cbc25cb9c5cb765cb515cb,
        0x2b5cb065cae15cabc5ca975ca725ca4d5ca285ca035c9df5c9ba5c9965c9725c,
        0x94e5c92a5c9065c8e25c8be5c89a5c8775c8535c8305c80c5c7e95c7c65c7a35,
        0xc7805c75d5c73a5c7185c6f55c6d25c6b05c68e5c66c5c6495c6275c6055c5e4,
        0x5c5c25c5a05c57f5c55d5c53c5c51a5c4f95c4d85c4b75c4965c4755c4555c43,
        0x45c4135c3f35c3d25c3b25c3925c3725c3525c3325c3125c2f25c2d35c2b35c2,
        0x935c2745c2555c2365c2165c1f75c1d85c1b95c19b5c17c5c15d5c13f5c1205c,
        0x1025c0e45c0c65c0a85c08a5c06c5c04e5c0305c0125bff55bfd75bfba5bf9d5,
        0xbf805bf625bf455bf285bf0c5beef5bed25beb55be995be7d5be605be445be28,
        0x5be0c5bdf05bdd45bdb85bd9c5bd815bd655bd495bd2e5bd135bcf85bcdc5bcc,
        0x15bca65bc8b5bc715bc565bc3b5bc215bc065bbec5bbd25bbb75bb9d5bb835bb,
        0x695bb4f5bb365bb1c5bb025bae95bacf5bab65ba9d5ba845ba6a5ba515ba385b,
        0xa205ba075b9ee5b9d55b9bd5b9a55b98c5b9745b95c5b9445b92c5b9145b8fc5,
        0xb8e45b8cc5b8b55b89d5b8865b86e5b8575b8405b8295b8125b7fb5b7e45b7cd,
        0x5b7b75b7a05b78a5b7735b75d5b7465b7305b71a5b7045b6ee5b6d85b6c35b6a,
        0xd5b6975b6825b66c5b6575b6425b62d5b6185b6025b5ee5b5d95b5c45b5af5b5,
        0x9b5b5865b5725b55d5b5495b5355b5215b50d5b4f95b4e55b4d15b4bd5b4aa5b,
        0x4965b4835b4705b45c5b4495b4365b4235b4105b3fd5b3ea5b3d85b3c55b3b35,
        0xb3a05b38e5b37b5b3695b3575b3455b3335b3215b3105b2fe5b2ec5b2db5b2c9,
        0x5b2b85b2a75b2955b2845b2735b2625b2525b2415b2305b21f5b20f5b1fe5b1e,
        0xe5b1de5b1ce5b1be5b1ae5b19e5b18e5b17e5b16e5b15f5b14f5b1405b1305b1,
        0x215b1125b1035b0f45b0e55b0d65b0c75b0b95b0aa5b09b5b08d5b07f5b0705b,
        0x0625b0545b0465b0385b02a5b01d5b00f5b0015aff45afe75afd95afcc5afbf5,
        0xafb25afa55af985af8b5af7e5af725af655af595af4c5af405af345af285af1c,
        0x5af105af045aef85aeec5aee15aed55aeca5aebf5aeb35aea85ae9d5ae925ae8,
        0x75ae7c5ae725ae675ae5c5ae525ae485ae3d5ae335ae295ae1f5ae155ae0b5ae,
        0x015adf85adee5ade55addb5add25adc95adbf5adb65adad5ada55ad9c5ad935a,
        0xd8a5ad825ad795ad715ad695ad615ad595ad515ad495ad415ad395ad325ad2a5,
        0xad235ad1b5ad145ad0d5ad065acff5acf85acf15acea5ace45acdd5acd75acd0,
        0x5acca5acc45acbe5acb85acb25acac5aca75aca15ac9b5ac965ac915ac8b5ac8,
        0x65ac815ac7c5ac775ac735ac6e5ac695ac655ac615ac5c5ac585ac545ac505ac,
        0x4c5ac485ac455ac415ac3d5ac3a5ac375ac335ac305ac2d5ac2a5ac275ac255a,
        0xc225ac205ac1d5ac1b5ac185ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6a3fe6a3f86a3ec6a3d96a3c06a3a26a37d6a3526a3216a2eb6a2af6a26d6a22,
        0x66a1d96a1876a1306a0d46a0736a00d69fa369f3469ec169e4a69dce69d4f69c,
        0xcc69c4569bbb69b2d69a9c69a0869972698d86983c6979d696fc69659695b469,
        0x50c69463693b86930b6925d691ad690fc6904968f9668ee168e2b68d7568cbd6,
        0x8c0568b4c68a93689d96891e68863687a8686ed6863168575684b9683fd68341,
        0x68285681c96810d6805267f9667edb67e1f67d6467caa67bf067b3667a7c679c,
        0x36790a678526779a676e36762c67575674c06740a67355672a1671ee6713b670,
        0x8866fd666f2566e7466dc466d1566c6666bb866b0b66a5e669b2669076685c66,
        0x7b26670866660665b8665106646a663c46631e66279661d6661326609065fee6,
        0x5f4c65eac65e0c65d6d65cce65c3065b9365af665a5b659bf659256588b657f2,
        0x65759656c16562a65593654fd65468653d36533f652ac6521965187650f56506,
        0x464fd464f4464eb564e2664d9964d0b64c7f64bf264b6764adc64a52649c8649,
        0x3f648b66482e647a76472064699646146458e6450a64485644026437f642fc64,
        0x27a641f964178640f76407763ff863f7963efb63e7d63e0063d8363d0663c8a6,
        0x3c0f63b9463b1a63aa063a26639ad63935638bd63845637ce63758636e16366c,
        0x635f6635826350d6349963426633b363340632ce6325c631eb6317a631096309,
        0x96302962fba62f4b62edd62e6f62e0162d9462d2762cbb62c4f62be362b7862b,
        0x0d62aa262a38629cf62965628fc628946282b627c46275c626f56268e6262862,
        0x5c26255c624f6624916242d623c962365623016229e6223b621d862176621146,
        0x20b26205161ff061f8f61f2f61ecf61e6f61e1061db161d5261cf461c9661c38,
        0x61bda61b7d61b2061ac461a6761a0b619b061954618f96189e61844617ea6179,
        0x061736616dd616846162b615d26157a61522614ca614736141c613c56136e613,
        0x18612c26126c61217611c16116c61118610c36106f6101b60fc760f7460f2060,
        0xecd60e7b60e2860dd660d8460d3260ce160c9060c3f60bee60b9d60b4d60afd6,
        0x0aad60a5e60a0e609bf6097060922608d36088560837607e96079c6074e60701,
        0x606b4606686061b605cf6058360537604ec604a1604556040b603c0603756032,
        0xb602e1602976024e60204601bb6017260129600e06009860050600085ffc05ff,
        0x785ff315feea5fea35fe5c5fe155fdcf5fd895fd425fcfd5fcb75fc715fc2c5f,
        0xbe75fba25fb5d5fb195fad45fa905fa4c5fa085f9c55f9815f93e5f8fb5f8b85,
        0xf8755f8335f7f05f7ae5f76c5f72a5f6e95f6a75f6665f6255f5e45f5a35f562,
        0x5f5225f4e15f4a15f4615f4225f3e25f3a25f3635f3245f2e55f2a65f2685f22,
        0x95f1eb5f1ad5f16f5f1315f0f35f0b65f0785f03b5effe5efc15ef845ef485ef,
        0x0b5eecf5ee935ee575ee1b5ede05eda45ed695ed2d5ecf25ecb85ec7d5ec425e,
        0xc085ebcd5eb935eb595eb1f5eae65eaac5ea735ea395ea005e9c75e98e5e9565,
        0xe91d5e8e55e8ad5e8745e83c5e8055e7cd5e7955e75e5e7275e6ef5e6b85e681,
        0x5e64b5e6145e5de5e5a75e5715e53b5e5055e4cf5e49a5e4645e42f5e3f95e3c,
        0x45e38f5e35a5e3265e2f15e2bd5e2885e2545e2205e1ec5e1b85e1845e1515e1,
        0x1d5e0ea5e0b75e0845e0515e01e5dfeb5dfb95df865df545df225def05debe5d,
        0xe8c5de5a5de295ddf75ddc65dd955dd645dd335dd025dcd15dca05dc705dc405,
        0xdc0f5dbdf5dbaf5db7f5db4f5db205daf05dac15da925da625da335da045d9d5,
        0x5d9a75d9785d94a5d91b5d8ed5d8bf5d8915d8635d8355d8075d7da5d7ac5d77,
        0xf5d7525d7245d6f75d6cb5d69e5d6715d6445d6185d5ec5d5bf5d5935d5675d5,
        0x3b5d50f5d4e45d4b85d48d5d4615d4365d40b5d3e05d3b55d38a5d35f5d3345d,
        0x30a5d2df5d2b55d28b5d2615d2375d20d5d1e35d1b95d1905d1665d13d5d1145,
        0xd0ea5d0c15d0985d0705d0475d01e5cff65cfcd5cfa55cf7d5cf545cf2c5cf04,
        0x5cedd5ceb55ce8d5ce665ce3e5ce175cdf05cdc85cda15cd7a5cd545cd2d5cd0,
        0x65cce05ccb95cc935cc6d5cc465cc205cbfa5cbd55cbaf5cb895cb645cb3e5cb,
        0x195caf35cace5caa95ca845ca5f5ca3a5ca165c9f15c9cd5c9a85c9845c9605c,
        0x93c5c9185c8f45c8d05c8ac5c8885c8655c8415c81e5c7fb5c7d75c7b45c7915,
        0xc76e5c74c5c7295c7065c6e45c6c15c69f5c67d5c65a5c6385c6165c5f55c5d3,
        0x5c5b15c58f5c56e5c54c5c52b5c50a5c4e95c4c85c4a75c4865c4655c4445c42,
        0x45c4035c3e35c3c25c3a25c3825c3625c3425c3225c3025c2e25c2c35c2a35c2,
        0x845c2645c2455c2265c2075c1e85c1c95c1aa5c18b5c16d5c14e5c1305c1115c,
        0x0f35c0d55c0b75c0995c07b5c05d5c03f5c0215c0045bfe65bfc95bfab5bf8e5,
        0xbf715bf545bf375bf1a5befd5bee05bec45bea75be8b5be6e5be525be365be1a,
        0x5bdfe5bde25bdc65bdaa5bd8e5bd735bd575bd3c5bd205bd055bcea5bccf5bcb,
        0x45bc995bc7e5bc635bc495bc2e5bc145bbf95bbdf5bbc55bbaa5bb905bb765bb,
        0x5c5bb435bb295bb0f5baf65badc5bac35baa95ba905ba775ba5e5ba455ba2c5b,
        0xa135b9fa5b9e25b9c95b9b15b9985b9805b9685b9505b9385b9205b9085b8f05,
        0xb8d85b8c15b8a95b8925b87a5b8635b84c5b8345b81d5b8065b7f05b7d95b7c2,
        0x5b7ab5b7955b77e5b7685b7525b73b5b7255b70f5b6f95b6e35b6ce5b6b85b6a,
        0x25b68d5b6775b6625b64c5b6375b6225b60d5b5f85b5e35b5ce5b5ba5b5a55b5,
        0x905b57c5b5675b5535b53f5b52b5b5175b5035b4ef5b4db5b4c75b4b45b4a05b,
        0x48d5b4795b4665b4535b4405b42c5b4195b4075b3f45b3e15b3ce5b3bc5b3a95,
        0xb3975b3855b3725b3605b34e5b33c5b32a5b3185b3075b2f55b2e35b2d25b2c1,
        0x5b2af5b29e5b28d5b27c5b26b5b25a5b2495b2385b2285b2175b2075b1f65b1e,
        0x65b1d65b1c65b1b65b1a65b1965b1865b1765b1665b1575b1475b1385b1295b1,
        0x195b10a5b0fb5b0ec5b0dd5b0cf5b0c05b0b15b0a35b0945b0865b0785b0695b,
        0x05b5b04d5b03f5b0315b0245b0165b0085affb5afed5afe05afd35afc55afb85,
        0xafab5af9e5af925af855af785af6c5af5f5af535af465af3a5af2e5af225af16,
        0x5af0a5aefe5aef25aee75aedb5aed05aec45aeb95aeae5aea35ae985ae8d5ae8,
        0x25ae775ae6c5ae625ae575ae4d5ae425ae385ae2e5ae245ae1a5ae105ae065ad,
        0xfd5adf35ade95ade05add75adcd5adc45adbb5adb25ada95ada05ad975ad8f5a,
        0xd865ad7e5ad755ad6d5ad655ad5d5ad555ad4d5ad455ad3d5ad355ad2e5ad265,
        0xad1f5ad185ad105ad095ad025acfb5acf45acee5ace75ace05acda5acd45accd,
        0x5acc75acc15acbb5acb55acaf5aca95aca45ac9e5ac995ac935ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac705ac6c5ac675ac635ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac465ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 137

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
        checkHeight grid (reachTick 75 137) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 137 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 137 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 137 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P137
