import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P136

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000069ffd69ff569fe669fd269fb969f9a69f7569f4b69f1c69ee769ead69e6,
        0xe69e2a69de169d9369d4169ce969c8e69c2e69bc969b6069af469a8369a0f699,
        0x976991c6989c6981a697956970c69681695f369562694cf69439693a16930769,
        0x26b691cd6912c6908a68fe768f4268e9b68df368d4a68c9f68bf368b4768a996,
        0x89eb6893b6888b687da6872968677685c5685126845f683ab682f7682436818f,
        0x680db6802667f7267ebe67e0967d5567ca167bec67b3867a85679d16791e6786,
        0xb677b86770667654675a2674f1674406738f672df6723067181670d26702466f,
        0x7666ec966e1c66d7066cc466c1966b6f66ac566a1c66973668cb668236677c66,
        0x6d6666306658b664e6664426639f662fc6625a661b8661176607765fd765f386,
        0x5e9a65dfc65d5f65cc365c2765b8b65af165a57659bd659256588c657f56575e,
        0x656c8656326559d6550865474653e16534e652bc6522b6519a6510a6507a64fe,
        0xb64f5c64ece64e4164db464d2864c9c64c1164b8764afd64a73649ea64962648,
        0xda64853647cd64747646c16463c645b864534644b06442d643ab64329642a864,
        0x227641a764127640a86402963faa63f2d63eaf63e3363db663d3a63cbf63c446,
        0x3bca63b5063ad663a5d639e56396d638f56387e63807637916371b636a663631,
        0x635bc63548634d563462633ef6337d6330b6329963228631b763147630d76306,
        0x862ff962f8a62f1c62eae62e4162dd462d6762cfb62c8f62c2462bb962b4e62a,
        0xe462a7a62a10629a76293e628d66286e628066279f62738626d16266b6260562,
        0x59f6253a624d5624716240c623a962345622e26227f6221c621ba62158620f76,
        0x20966203561fd461f7461f1461eb461e5561df661d9861d3961cdb61c7d61c20,
        0x61bc361b6661b0961aad61a51619f66199a6193f618e46188a61830617d66177,
        0xc61723616ca6167161618615c06156861511614b9614626140b613b46135e613,
        0x08612b26125d61207611b26115e61109610b5610616100d60fba60f6660f1360,
        0xec160e6e60e1c60dca60d7860d2760cd560c8460c3460be360b9360b4360af36,
        0x0aa360a5460a05609b66096760919608ca6087c6082e607e16079460746606fa,
        0x606ad6066060614605c86057c60531604e56049a6044f60405603ba603706032,
        0x6602dc6029260248601ff601b66016d60125600dc600946004c600045ffbc5ff,
        0x755ff2d5fee65fe9f5fe595fe125fdcc5fd865fd405fcfa5fcb55fc6f5fc2a5f,
        0xbe55fba05fb5c5fb175fad35fa8f5fa4b5fa075f9c45f9805f93d5f8fa5f8b75,
        0xf8755f8325f7f05f7ae5f76c5f72a5f6e95f6a75f6665f6255f5e45f5a35f563,
        0x5f5225f4e25f4a25f4625f4235f3e35f3a45f3655f3255f2e75f2a85f2695f22,
        0xb5f1ed5f1af5f1715f1335f0f55f0b85f07b5f03d5f0005efc45ef875ef4b5ef,
        0x0e5eed25ee965ee5a5ee1e5ede35eda75ed6c5ed315ecf65ecbb5ec805ec465e,
        0xc0b5ebd15eb975eb5d5eb235eaea5eab05ea775ea3e5ea055e9cc5e9935e95a5,
        0xe9225e8e95e8b15e8795e8415e8095e7d25e79a5e7635e72c5e6f45e6bd5e687,
        0x5e6505e6195e5e35e5ad5e5775e5415e50b5e4d55e49f5e46a5e4345e3ff5e3c,
        0xa5e3955e3605e32c5e2f75e2c35e28e5e25a5e2265e1f25e1be5e18b5e1575e1,
        0x245e0f15e0bd5e08a5e0575e0255dff25dfbf5df8d5df5b5df295def75dec55d,
        0xe935de615de305ddfe5ddcd5dd9c5dd6b5dd3a5dd095dcd85dca85dc775dc475,
        0xdc175dbe75dbb75db875db575db275daf85dac85da995da6a5da3b5da0c5d9dd,
        0x5d9ae5d9805d9515d9235d8f55d8c75d8995d86b5d83d5d80f5d7e25d7b45d78,
        0x75d75a5d72d5d7005d6d35d6a65d6795d64d5d6205d5f45d5c85d59b5d56f5d5,
        0x435d5185d4ec5d4c05d4955d46a5d43e5d4135d3e85d3bd5d3925d3685d33d5d,
        0x3125d2e85d2be5d2935d2695d23f5d2165d1ec5d1c25d1985d16f5d1465d11c5,
        0xd0f35d0ca5d0a15d0785d0505d0275cffe5cfd65cfae5cf855cf5d5cf355cf0d,
        0x5cee55cebe5ce965ce6f5ce475ce205cdf95cdd15cdaa5cd835cd5d5cd365cd0,
        0xf5cce95ccc25cc9c5cc765cc4f5cc295cc035cbde5cbb85cb925cb6d5cb475cb,
        0x225cafd5cad75cab25ca8d5ca685ca445ca1f5c9fa5c9d65c9b15c98d5c9695c,
        0x9455c9215c8fd5c8d95c8b55c8925c86e5c84a5c8275c8045c7e15c7be5c79b5,
        0xc7785c7555c7325c70f5c6ed5c6ca5c6a85c6865c6645c6425c6205c5fe5c5dc,
        0x5c5ba5c5995c5775c5565c5345c5135c4f25c4d15c4b05c48f5c46e5c44d5c42,
        0xd5c40c5c3ec5c3cc5c3ab5c38b5c36b5c34b5c32b5c30b5c2ec5c2cc5c2ac5c2,
        0x8d5c26e5c24e5c22f5c2105c1f15c1d25c1b35c1945c1765c1575c1395c11a5c,
        0x0fc5c0de5c0c05c0a25c0845c0665c0485c02a5c00d5bfef5bfd25bfb45bf975,
        0xbf7a5bf5d5bf405bf235bf065bee95becd5beb05be945be775be5b5be3f5be23,
        0x5be075bdeb5bdcf5bdb35bd975bd7c5bd605bd455bd295bd0e5bcf35bcd85bcb,
        0xd5bca25bc875bc6c5bc515bc375bc1c5bc025bbe85bbcd5bbb35bb995bb7f5bb,
        0x655bb4b5bb315bb185bafe5bae55bacb5bab25ba995ba805ba665ba4d5ba355b,
        0xa1c5ba035b9ea5b9d25b9b95b9a15b9885b9705b9585b9405b9285b9105b8f85,
        0xb8e15b8c95b8b15b89a5b8825b86b5b8545b83d5b8265b80f5b7f85b7e15b7ca,
        0x5b7b35b79d5b7865b7705b75a5b7435b72d5b7175b7015b6eb5b6d55b6c05b6a,
        0xa5b6955b67f5b66a5b6545b63f5b62a5b6155b6005b5eb5b5d65b5c15b5ad5b5,
        0x985b5845b56f5b55b5b5475b5325b51e5b50a5b4f65b4e35b4cf5b4bb5b4a85b,
        0x4945b4815b46d5b45a5b4475b4345b4215b40e5b3fb5b3e85b3d65b3c35b3b15,
        0xb39e5b38c5b3795b3675b3555b3435b3315b31f5b30e5b2fc5b2ea5b2d95b2c8,
        0x5b2b65b2a55b2945b2835b2725b2615b2505b23f5b22e5b21e5b20d5b1fd5b1e,
        0xd5b1dc5b1cc5b1bc5b1ac5b19c5b18c5b17d5b16d5b15d5b14e5b13e5b12f5b1,
        0x205b1115b1025b0f35b0e45b0d55b0c65b0b75b0a95b09a5b08c5b07e5b06f5b,
        0x0615b0535b0455b0375b0295b01c5b00e5b0005aff35afe65afd85afcb5afbe5,
        0xafb15afa45af975af8a5af7e5af715af645af585af4c5af3f5af335af275af1b,
        0x5af0f5af035aef75aeec5aee05aed55aec95aebe5aeb35aea75ae9c5ae915ae8,
        0x75ae7c5ae715ae665ae5c5ae515ae475ae3d5ae335ae285ae1e5ae145ae0b5ae,
        0x015adf75adee5ade45addb5add15adc85adbf5adb65adad5ada45ad9b5ad935a,
        0xd8a5ad825ad795ad715ad695ad605ad585ad505ad485ad415ad395ad315ad2a5,
        0xad225ad1b5ad145ad0d5ad055acff5acf85acf15acea5ace35acdd5acd75acd0,
        0x5acca5acc45acbe5acb85acb25acac5aca65aca15ac9b5ac965ac915ac8b5ac8,
        0x65ac815ac7c5ac775ac735ac6e5ac695ac655ac615ac5c5ac585ac545ac505ac,
        0x4c5ac485ac455ac415ac3d5ac3a5ac375ac335ac305ac2d5ac2a5ac275ac255a,
        0xc225ac205ac1d5ac1b5ac185ac165ac145ac125ac105ac0f5ac0d5ac0b5ac0a5,
        0xac095ac075ac065ac055ac045ac035ac035ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x69fff69ff969fed69fdc69fc669fa969f8869f6069f3469f0269eca69e8e69e4,
        0xc69e0669dba69d6a69d1569cbb69c5e69bfb69b9569b2a69abc69a49699d3699,
        0x59698dc6985b697d769750696c66963a695aa6951869484693ed69354692b969,
        0x21b6917c690db6903868f9468eee68e4768d9e68cf468c4968b9d68af068a416,
        0x8993688e36883368781686d06861e6856b684b868405683516829d681e968135,
        0x6808067fcc67f1767e6367daf67cfa67c4667b9267ade67a2b67977678c46781,
        0x16775f676ac675fb6754967498673e76733767287671d8671296707a66fcd66f,
        0x1f66e7266dc666d1a66c6f66bc466b1a66a70669c76691f66877667cf6672966,
        0x682665dd6653866494663f06634d662ab6620966168660c76602765f8865ee96,
        0x5e4b65dad65d1165c7465bd965b3e65aa465a0a65971658d865840657a965712,
        0x6567c655e765552654be6542a653976530565273651e265152650c26503264fa,
        0x364f1564e8764dfa64d6e64ce264c5664bcc64b4164ab864a2f649a66491e648,
        0x976481064789647046467e645fa64575644f26446f643ec6436a642e86426764,
        0x1e764167640e76406863fe963f6b63eee63e7163df463d7863cfd63c8163c076,
        0x3b8d63b1363a9a63a21639a963931638b963842637cc63756636e06366b635f7,
        0x635826350e6349b63428633b663343632d263261631f06317f6310f630a06303,
        0x062fc262f5362ee562e7862e0a62d9e62d3162cc562c5a62bee62b8362b1962a,
        0xaf62a45629dc629736290a628a26283a627d26276b627046269e62638625d262,
        0x56d62508624a36243e623da6237762313622b06224e621eb6218962128620c66,
        0x20656200461fa461f4461ee461e8561e2661dc761d6861d0a61cac61c4f61bf1,
        0x61b9461b3861adb61a7f61a23619c86196d61912618b76185d61803617a96174,
        0xf616f66169d61645615ec615946153c614e56148d61436613e06138961333612,
        0xdd6128761232611dd6118861133610df6108b6103760fe360f9060f3d60eea60,
        0xe9760e4560df360da160d4f60cfe60cad60c5c60c0b60bbb60b6b60b1b60acb6,
        0x0a7b60a2c609dd6098e60940608f1608a36085560808607ba6076d60720606d3,
        0x606876063a605ee605a2605576050b604c0604756042a603df603956034b6030,
        0x1602b76026d60224601db601926014960100600b860070600285ffe05ff985ff,
        0x515ff0a5fec35fe7c5fe355fdef5fda95fd635fd1d5fcd75fc925fc4d5fc075f,
        0xbc35fb7e5fb395faf55fab15fa6d5fa295f9e55f9a25f95f5f91c5f8d95f8965,
        0xf8545f8115f7cf5f78d5f74b5f7095f6c85f6875f6465f6055f5c45f5835f543,
        0x5f5025f4c25f4825f4425f4035f3c35f3845f3455f3065f2c75f2895f24a5f20,
        0xc5f1ce5f1905f1525f1145f0d75f0995f05c5f01f5efe25efa55ef695ef2c5ee,
        0xf05eeb45ee785ee3c5ee015edc55ed8a5ed4e5ed135ecd85ec9e5ec635ec295e,
        0xbee5ebb45eb7a5eb405eb075eacd5ea945ea5a5ea215e9e85e9af5e9775e93e5,
        0xe9065e8cd5e8955e85d5e8255e7ee5e7b65e77e5e7475e7105e6d95e6a25e66b,
        0x5e6355e5fe5e5c85e5925e55c5e5265e4f05e4ba5e4855e44f5e41a5e3e55e3b,
        0x05e37b5e3465e3115e2dd5e2a85e2745e2405e20c5e1d85e1a55e1715e13d5e1,
        0x0a5e0d75e0a45e0715e03e5e00b5dfd95dfa65df745df425df105dede5deac5d,
        0xe7a5de485de175dde65ddb45dd835dd525dd215dcf15dcc05dc8f5dc5f5dc2f5,
        0xdbff5dbcf5db9f5db6f5db3f5db105dae05dab15da825da525da235d9f55d9c6,
        0x5d9975d9695d93a5d90c5d8de5d8b05d8825d8545d8265d7f85d7cb5d79e5d77,
        0x05d7435d7165d6e95d6bc5d68f5d6635d6365d60a5d5de5d5b15d5855d5595d5,
        0x2e5d5025d4d65d4ab5d47f5d4545d4295d3fe5d3d35d3a85d37d5d3525d3285d,
        0x2fd5d2d35d2a95d27e5d2545d22a5d2015d1d75d1ad5d1845d15a5d1315d1085,
        0xd0df5d0b65d08d5d0645d03b5d0135cfea5cfc25cf9a5cf715cf495cf215cef9,
        0x5ced25ceaa5ce825ce5b5ce335ce0c5cde55cdbe5cd975cd705cd495cd235ccf,
        0xc5ccd55ccaf5cc895cc635cc3c5cc165cbf15cbcb5cba55cb7f5cb5a5cb345cb,
        0x0f5caea5cac55caa05ca7b5ca565ca315ca0d5c9e85c9c45c99f5c97b5c9575c,
        0x9335c90f5c8eb5c8c75c8a35c8805c85c5c8395c8155c7f25c7cf5c7ac5c7895,
        0xc7665c7435c7215c6fe5c6dc5c6b95c6975c6755c6535c6315c60f5c5ed5c5cb,
        0x5c5a95c5885c5665c5455c5245c5025c4e15c4c05c49f5c47f5c45e5c43d5c41,
        0xd5c3fc5c3dc5c3bb5c39b5c37b5c35b5c33b5c31b5c2fb5c2dc5c2bc5c29d5c2,
        0x7d5c25e5c23f5c2205c2005c1e25c1c35c1a45c1855c1675c1485c12a5c10b5c,
        0x0ed5c0cf5c0b15c0935c0755c0575c0395c01c5bffe5bfe15bfc35bfa65bf895,
        0xbf6b5bf4e5bf315bf155bef85bedb5bebe5bea25be865be695be4d5be315be15,
        0x5bdf95bddd5bdc15bda55bd895bd6e5bd525bd375bd1c5bd005bce55bcca5bca,
        0xf5bc945bc795bc5f5bc445bc2a5bc0f5bbf55bbda5bbc05bba65bb8c5bb725bb,
        0x585bb3e5bb255bb0b5baf15bad85babf5baa55ba8c5ba735ba5a5ba415ba285b,
        0xa0f5b9f75b9de5b9c55b9ad5b9955b97c5b9645b94c5b9345b91c5b9045b8ec5,
        0xb8d55b8bd5b8a65b88e5b8775b85f5b8485b8315b81a5b8035b7ec5b7d65b7bf,
        0x5b7a85b7925b77b5b7655b74f5b7385b7225b70c5b6f65b6e05b6cb5b6b55b69,
        0xf5b68a5b6745b65f5b64a5b6345b61f5b60a5b5f55b5e05b5cc5b5b75b5a25b5,
        0x8e5b5795b5655b5515b53c5b5285b5145b5005b4ec5b4d95b4c55b4b15b49e5b,
        0x48a5b4775b4645b4505b43d5b42a5b4175b4045b3f25b3df5b3cc5b3ba5b3a75,
        0xb3955b3835b3705b35e5b34c5b33a5b3285b3175b3055b2f35b2e25b2d05b2bf,
        0x5b2ae5b29c5b28b5b27a5b2695b2585b2475b2375b2265b2165b2055b1f55b1e,
        0x45b1d45b1c45b1b45b1a45b1945b1845b1755b1655b1565b1465b1375b1275b1,
        0x185b1095b0fa5b0eb5b0dc5b0cd5b0bf5b0b05b0a25b0935b0855b0765b0685b,
        0x05a5b04c5b03e5b0305b0235b0155b0075affa5afec5afdf5afd25afc45afb75,
        0xafaa5af9d5af915af845af775af6b5af5e5af525af455af395af2d5af215af15,
        0x5af095aefd5aef25aee65aeda5aecf5aec45aeb85aead5aea25ae975ae8c5ae8,
        0x15ae765ae6c5ae615ae575ae4c5ae425ae385ae2d5ae235ae195ae105ae065ad,
        0xfc5adf25ade95addf5add65adcd5adc45adba5adb15ada95ada05ad975ad8e5a,
        0xd865ad7d5ad755ad6d5ad645ad5c5ad545ad4c5ad455ad3d5ad355ad2e5ad265,
        0xad1f5ad175ad105ad095ad025acfb5acf45aced5ace75ace05acda5acd35accd,
        0x5acc75acc15acbb5acb55acaf5aca95aca45ac9e5ac995ac935ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac705ac6c5ac675ac635ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac465ac435ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 136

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
        checkHeight grid (reachTick 75 136) matrix (probes heights) = true := by
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    decide +kernel

theorem valid : ledger.Valid 75 136 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 136 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 136 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P136
