import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P116

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000064fff64ffe64ffb64ff664ff164feb64fe364fda64fd064fc564fb964fa,
        0xb64f9c64f8d64f7c64f6a64f5764f4264f2d64f1664eff64ee664ecd64eb264e,
        0x9664e7964e5b64e3c64e1c64dfb64dd964db664d9264d6e64d4864d2164cf964,
        0xcd064ca764c7c64c5064c2464bf764bc964b9a64b6a64b3964b0864ad664aa26,
        0x4a6f64a3a64a04649ce649976496064927648ee648b46487a6483f64803647c6,
        0x647896474b6470d646ce6468e6464e6460d645cc6458a6454864505644c16447,
        0xd64438643f3643ae6436864321642db642936424b64203641bb6417264128640,
        0xde640946404a63fff63fb363f6863f1c63ed063e8363e3663de963d9b63d4e63,
        0xd0063cb163c6363c1463bc563b7663b2663ad663a8663a36639e663995639446,
        0x38f4638a26385163800637ae6375c6370b636b96366663614635c26356f6351d,
        0x634ca6347763424633d16337e6332b632d86328563231631de6318a63137630e,
        0x3630906303c62fe862f9562f4162eed62e9962e4662df262d9e62d4a62cf662c,
        0xa362c4f62bfb62ba762b5462b0062aac62a5962a05629b16295e6290a628b762,
        0x86362810627bc6276962716626c3626706261c625c96257762524624d16247e6,
        0x242b623d96238662334622e16228f6223d621eb6219962147620f5620a362051,
        0x6200061fae61f5d61f0c61ebb61e6961e1861dc861d7761d2661cd661c8561c3,
        0x561be461b9461b4461af461aa561a5561a05619b66196761917618c861879618,
        0x2a617dc6178d6173f616f0616a26165461606615b86156a6151d614cf6148261,
        0x435613e76139b6134e61301612b4612686121c611cf6118361137610ec610a06,
        0x10546100960fbe60f7360f2860edd60e9260e4860dfd60db360d6960d1f60cd5,
        0x60c8b60c4160bf860baf60b6560b1c60ad360a8a60a42609f9609b1609696092,
        0x1608d9608916084960801607ba607736072c606e56069e6065760610605ca605,
        0x846053d604f7604b16046c60426603e16039b6035660311602cc602876024360,
        0x1fe601ba6017560131600ed600a960066600225ffdf5ff9b5ff585ff155fed25,
        0xfe8f5fe4d5fe0a5fdc85fd865fd445fd025fcc05fc7e5fc3d5fbfb5fbba5fb79,
        0x5fb385faf75fab65fa765fa355f9f55f9b55f9745f9355f8f55f8b55f8755f83,
        0x65f7f75f7b85f7795f73a5f6fb5f6bc5f67e5f63f5f6015f5c35f5855f5475f5,
        0x095f4cc5f48e5f4515f4145f3d75f39a5f35d5f3205f2e45f2a75f26b5f22f5f,
        0x1f25f1b75f17b5f13f5f1035f0c85f08d5f0515f0165efdb5efa15ef665ef2b5,
        0xeef15eeb65ee7c5ee425ee085edce5ed955ed5b5ed225ece85ecaf5ec765ec3d,
        0x5ec045ebcb5eb935eb5a5eb225eae95eab15ea795ea415ea095e9d25e99a5e96,
        0x35e92b5e8f45e8bd5e8865e84f5e8185e7e25e7ab5e7755e73f5e7085e6d25e6,
        0x9c5e6675e6315e5fb5e5c65e5905e55b5e5265e4f15e4bc5e4875e4535e41e5e,
        0x3ea5e3b55e3815e34d5e3195e2e55e2b15e27d5e24a5e2165e1e35e1b05e17d5,
        0xe14a5e1175e0e45e0b15e07f5e04c5e01a5dfe85dfb55df835df515df205deee,
        0x5debc5de8b5de595de285ddf75ddc65dd955dd645dd335dd025dcd25dca15dc7,
        0x15dc415dc115dbe15dbb15db815db515db225daf25dac35da935da645da355da,
        0x065d9d75d9a85d97a5d94b5d91d5d8ee5d8c05d8925d8645d8365d8085d7da5d,
        0x7ac5d77f5d7515d7245d6f75d6c95d69c5d66f5d6425d6165d5e95d5bc5d5905,
        0xd5635d5375d50b5d4df5d4b35d4875d45b5d42f5d4045d3d85d3ad5d3825d356,
        0x5d32b5d3005d2d55d2aa5d2805d2555d22a5d2005d1d65d1ab5d1815d1575d12,
        0xd5d1035d0d95d0b05d0865d05c5d0335d00a5cfe05cfb75cf8e5cf655cf3c5cf,
        0x145ceeb5cec25ce9a5ce725ce495ce215cdf95cdd15cda95cd815cd595cd325c,
        0xd0a5cce35ccbb5cc945cc6d5cc455cc1e5cbf85cbd15cbaa5cb835cb5d5cb365,
        0xcb105cae95cac35ca9d5ca775ca515ca2b5ca055c9e05c9ba5c9955c96f5c94a,
        0x5c9255c8ff5c8da5c8b55c8905c86c5c8475c8225c7fe5c7d95c7b55c7915c76,
        0xc5c7485c7245c7005c6dc5c6b95c6955c6715c64e5c62a5c6075c5e45c5c15c5,
        0x9e5c57b5c5585c5355c5125c4ef5c4cd5c4aa5c4885c4665c4435c4215c3ff5c,
        0x3dd5c3bb5c39a5c3785c3565c3355c3135c2f25c2d05c2af5c28e5c26d5c24c5,
        0xc22b5c20a5c1ea5c1c95c1a85c1885c1685c1475c1275c1075c0e75c0c75c0a7,
        0x5c0875c0675c0485c0285c0095bfe95bfca5bfab5bf8c5bf6d5bf4e5bf2f5bf1,
        0x05bef15bed25beb45be955be775be595be3a5be1c5bdfe5bde05bdc25bda45bd,
        0x875bd695bd4b5bd2e5bd105bcf35bcd65bcb85bc9b5bc7e5bc615bc445bc285b,
        0xc0b5bbee5bbd25bbb55bb995bb7d5bb605bb445bb285bb0c5baf05bad45bab95,
        0xba9d5ba815ba665ba4a5ba2f5ba145b9f95b9dd5b9c25b9a75b98c5b9725b957,
        0x5b93c5b9225b9075b8ed5b8d35b8b85b89e5b8845b86a5b8505b8365b81c5b80,
        0x35b7e95b7d05b7b65b79d5b7835b76a5b7515b7385b71f5b7065b6ed5b6d45b6,
        0xbc5b6a35b68b5b6725b65a5b6425b6295b6115b5f95b5e15b5c95b5b25b59a5b,
        0x5825b56b5b5535b53c5b5245b50d5b4f65b4df5b4c85b4b15b49a5b4835b46c5,
        0xb4565b43f5b4295b4125b3fc5b3e65b3d05b3b95b3a35b38e5b3785b3625b34c,
        0x5b3375b3215b30c5b2f65b2e15b2cc5b2b65b2a15b28c5b2775b2635b24e5b23,
        0x95b2255b2105b1fc5b1e75b1d35b1bf5b1aa5b1965b1825b16f5b15b5b1475b1,
        0x335b1205b10c5b0f95b0e55b0d25b0bf5b0ac5b0995b0865b0735b0605b04d5b,
        0x03b5b0285b0165b0035aff15afdf5afcc5afba5afa85af965af845af735af615,
        0xaf4f5af3e5af2c5af1b5af0a5aef85aee75aed65aec55aeb45aea35ae925ae82,
        0x5ae715ae615ae505ae405ae305ae1f5ae0f5adff5adef5addf5adcf5adc05adb,
        0x05ada05ad915ad825ad725ad635ad545ad455ad365ad275ad185ad095acfa5ac,
        0xec5acdd5accf5acc05acb25aca45ac965ac885ac7a5ac6c5ac5e5ac505ac435a,
        0xc355ac275ac1a5ac0d5abff5abf25abe55abd85abcb5abbe5abb25aba55ab985,
        0xab8c5ab7f5ab735ab675ab5b5ab4e5ab425ab365ab2b5ab1f5ab135ab075aafc,
        0x5aaf05aae55aada5aacf5aac35aab85aaad5aaa35aa985aa8d5aa825aa785aa6,
        0xd5aa635aa595aa4f5aa445aa3a5aa305aa265aa1d5aa135aa095aa005a9f65a9,
        0xed5a9e45a9da5a9d15a9c85a9bf5a9b75a9ae5a9a55a99c5a9945a98b5a9835a,
        0x97b5a9735a96b5a9635a95b5a9535a94b5a9435a93c5a9345a92d5a9265a91e5,
        0xa9175a9105a9095a9025a8fb5a8f55a8ee5a8e85a8e15a8db5a8d45a8ce5a8c8,
        0x5a8c25a8bc5a8b65a8b15a8ab5a8a55a8a05a89b5a8955a8905a88b5a8865a88,
        0x15a87c5a8775a8735a86e5a86a5a8655a8615a85d5a8595a8555a8515a84d5a8,
        0x495a8455a8425a83e5a83b5a8385a8355a8315a82e5a82c5a8295a8265a8235a,
        0x8215a81e5a81c5a81a5a8185a8155a8135a8125a8105a80e5a80c5a80b5a80a5,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6500064fff64ffc64ff964ff464fee64fe764fde64fd564fca64fbf64fb264fa,
        0x464f9564f8464f7364f6064f4c64f3864f2264f0b64ef364eda64ebf64ea464e,
        0x8864e6a64e4c64e2c64e0c64dea64dc864da464d8064d5a64d3464d0d64ce564,
        0xcbb64c9164c6664c3a64c0d64be064bb164b8264b5264b2164aef64abc64a886,
        0x4a5464a1f649e9649b36497b649436490b648d1648976485c64821647e4647a8,
        0x6476a6472c646ed646ae6466e6462e645ed645ab6456964526644e36449f6445,
        0xb64416643d16438b64345642fe642b76426f64227641df641966414d64103640,
        0xb96406f6402463fd963f8d63f4263ef663ea963e5c63e0f63dc263d7463d2763,
        0xcd863c8a63c3b63bec63b9d63b4e63afe63aae63a5e63a0e639bd6396d6391c6,
        0x38cb6387a63828637d76378563733636e26368f6363d635eb6359863546634f3,
        0x634a16344e633fb633a86335563301632ae6325b63207631b4631616310d630b,
        0x9630666301262fbe62f6b62f1762ec362e6f62e1c62dc862d7462d2062ccd62c,
        0x7962c2562bd162b7d62b2a62ad662a8262a2f629db6298762934628e06288d62,
        0x839627e6627936273f626ec6269962646625f3625a06254d624fa624a7624556,
        0x2402623af6235d6230b622b86226662214621c2621706211e620cc6207a62029,
        0x61fd761f8661f3461ee361e9261e4161df061d9f61d4e61cfe61cad61c5d61c0,
        0xd61bbc61b6c61b1c61acc61a7d61a2d619de6198e6193f618f0618a161852618,
        0x03617b46176661717616c96167b6162d615df6159161543614f6614a86145b61,
        0x40e613c16137461327612db6128e61242611f5611a96115d61112610c66107a6,
        0x102f60fe360f9860f4d60f0260eb860e6d60e2260dd860d8e60d4460cfa60cb0,
        0x60c6660c1d60bd360b8a60b4160af860aaf60a6660a1e609d56098d60945608f,
        0xd608b56086d60825607de607966074f60708606c16067a60634605ed605a7605,
        0x606051a604d46048f6044960403603be6037960333602ee602aa602656022060,
        0x1dc60197601536010f600cb6008760044600005ffbd5ff7a5ff375fef45feb15,
        0xfe6e5fe2c5fde95fda75fd655fd235fce15fc9f5fc5d5fc1c5fbdb5fb995fb58,
        0x5fb175fad75fa965fa555fa155f9d55f9955f9545f9155f8d55f8955f8565f81,
        0x65f7d75f7985f7595f71a5f6dc5f69d5f65f5f6205f5e25f5a45f5665f5285f4,
        0xeb5f4ad5f4705f4325f3f55f3b85f37b5f33e5f3025f2c55f2895f24d5f2115f,
        0x1d45f1995f15d5f1215f0e65f0aa5f06f5f0345eff95efbe5ef835ef495ef0e5,
        0xeed45ee995ee5f5ee255edeb5edb15ed785ed3e5ed055eccc5ec925ec595ec20,
        0x5ebe85ebaf5eb765eb3e5eb055eacd5ea955ea5d5ea255e9ee5e9b65e97e5e94,
        0x75e9105e8d95e8a25e86b5e8345e7fd5e7c75e7905e75a5e7245e6ed5e6b75e6,
        0x825e64c5e6165e5e15e5ab5e5765e5415e50c5e4d75e4a25e46d5e4385e4045e,
        0x3cf5e39b5e3675e3335e2ff5e2cb5e2975e2645e2305e1fd5e1c95e1965e1635,
        0xe1305e0fd5e0cb5e0985e0655e0335e0015dfce5df9c5df6a5df385df075ded5,
        0x5dea35de725de415de0f5ddde5ddad5dd7c5dd4b5dd1b5dcea5dcba5dc895dc5,
        0x95dc295dbf95dbc95db995db695db395db0a5dada5daab5da7c5da4d5da1e5d9,
        0xef5d9c05d9915d9625d9345d9055d8d75d8a95d87b5d84d5d81f5d7f15d7c35d,
        0x7955d7685d73b5d70d5d6e05d6b35d6865d6595d62c5d5ff5d5d35d5a65d57a5,
        0xd54d5d5215d4f55d4c95d49d5d4715d4455d41a5d3ee5d3c35d3975d36c5d341,
        0x5d3165d2eb5d2c05d2955d26a5d2405d2155d1eb5d1c05d1965d16c5d1425d11,
        0x85d0ee5d0c45d09b5d0715d0485d01e5cff55cfcc5cfa35cf7a5cf515cf285ce,
        0xff5ced75ceae5ce865ce5d5ce355ce0d5cde55cdbd5cd955cd6d5cd455cd1e5c,
        0xcf65cccf5cca75cc805cc595cc325cc0b5cbe45cbbd5cb975cb705cb495cb235,
        0xcafd5cad65cab05ca8a5ca645ca3e5ca185c9f35c9cd5c9a75c9825c95c5c937,
        0x5c9125c8ed5c8c85c8a35c87e5c8595c8355c8105c7eb5c7c75c7a35c77e5c75,
        0xa5c7365c7125c6ee5c6ca5c6a75c6835c6605c63c5c6195c5f55c5d25c5af5c5,
        0x8c5c5695c5465c5235c5015c4de5c4bc5c4995c4775c4555c4325c4105c3ee5c,
        0x3cc5c3aa5c3895c3675c3455c3245c3025c2e15c2c05c29f5c27e5c25d5c23c5,
        0xc21b5c1fa5c1d95c1b95c1985c1785c1575c1375c1175c0f75c0d75c0b75c097,
        0x5c0775c0585c0385c0195bff95bfda5bfba5bf9b5bf7c5bf5d5bf3e5bf1f5bf0,
        0x15bee25bec35bea55be865be685be4a5be2b5be0d5bdef5bdd15bdb35bd955bd,
        0x785bd5a5bd3d5bd1f5bd025bce45bcc75bcaa5bc8d5bc705bc535bc365bc195b,
        0xbfd5bbe05bbc45bba75bb8b5bb6e5bb525bb365bb1a5bafe5bae25bac65baab5,
        0xba8f5ba745ba585ba3d5ba215ba065b9eb5b9d05b9b55b99a5b97f5b9645b94a,
        0x5b92f5b9155b8fa5b8e05b8c55b8ab5b8915b8775b85d5b8435b8295b8105b7f,
        0x65b7dc5b7c35b7a95b7905b7775b75e5b7455b72b5b7135b6fa5b6e15b6c85b6,
        0xb05b6975b67e5b6665b64e5b6365b61d5b6055b5ed5b5d55b5bd5b5a65b58e5b,
        0x5765b55f5b5475b5305b5195b5015b4ea5b4d35b4bc5b4a55b48f5b4785b4615,
        0xb44a5b4345b41d5b4075b3f15b3db5b3c45b3ae5b3985b3835b36d5b3575b341,
        0x5b32c5b3165b3015b2eb5b2d65b2c15b2ac5b2975b2825b26d5b2585b2435b22,
        0xf5b21a5b2065b1f15b1dd5b1c95b1b55b1a05b18c5b1785b1655b1515b13d5b1,
        0x295b1165b1025b0ef5b0dc5b0c85b0b55b0a25b08f5b07c5b0695b0575b0445b,
        0x0315b01f5b00c5affa5afe85afd55afc35afb15af9f5af8d5af7c5af6a5af585,
        0xaf465af355af245af125af015aef05aedf5aece5aebd5aeac5ae9b5ae8a5ae79,
        0x5ae695ae585ae485ae385ae275ae175ae075adf75ade75add75adc85adb85ada,
        0x85ad995ad895ad7a5ad6b5ad5b5ad4c5ad3d5ad2e5ad1f5ad105ad025acf35ac,
        0xe45acd65acc85acb95acab5ac9d5ac8f5ac815ac735ac655ac575ac495ac3c5a,
        0xc2e5ac215ac135ac065abf95abec5abdf5abd25abc55abb85abab5ab9f5ab925,
        0xab865ab795ab6d5ab615ab545ab485ab3c5ab315ab255ab195ab0d5ab025aaf6,
        0x5aaeb5aadf5aad45aac95aabe5aab35aaa85aa9d5aa925aa885aa7d5aa735aa6,
        0x85aa5e5aa545aa495aa3f5aa355aa2b5aa225aa185aa0e5aa055a9fb5a9f25a9,
        0xe85a9df5a9d65a9cd5a9c45a9bb5a9b25a9a95a9a15a9985a9905a9875a97f5a,
        0x9775a96f5a9675a95f5a9575a94f5a9475a9405a9385a9315a9295a9225a91b5,
        0xa9145a90d5a9065a8ff5a8f85a8f15a8eb5a8e45a8de5a8d85a8d15a8cb5a8c5,
        0x5a8bf5a8b95a8b45a8ae5a8a85a8a35a89d5a8985a8935a88e5a8895a8845a87,
        0xf5a87a5a8755a8715a86c5a8685a8635a85f5a85b5a8575a8535a84f5a84b5a8,
        0x475a8445a8405a83d5a8395a8365a8335a8305a82d5a82a5a8275a8255a8225a,
        0x8205a81d5a81b5a8195a8165a8145a8135a8115a80f5a80d5a80c5a80a5a8095,
        0xa8085a8065a8055a8045a8045a8035a8025a8015a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 116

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
        checkHeight grid (reachTick 74 116) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 116 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 116 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 116 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P116
