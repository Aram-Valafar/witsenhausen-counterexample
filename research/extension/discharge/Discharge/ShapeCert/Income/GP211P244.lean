import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ffe84ff784feb84fdb84fc684fad84f8f84f6e84f4784f1d84eee84eb,
        0xc84e8584e4b84e0d84dcb84d8684d3e84cf284ca384c5284bfd84ba684b4c84a,
        0xef84a9184a30849cd8496884901848988482e847c284755846e6846768460584,
        0x59384520844ac84437843c18434b842d58425d841e68416e840f58407d840048,
        0x3f8b83f1283e9983e2083da783d2e83cb583c3c83bc383b4b83ad383a5b839e3,
        0x8396c838f58387e83808837928371c836a783633835be8354b834d783465833f,
        0x2833818330f8329f8322e831bf8314f830e1830738300582f9882f2c82ec082e,
        0x5482dea82d7f82d1682cad82c4482bdc82b7582b0e82aa882a42829dd8297882,
        0x914828b18284e827eb8278982728826c78266782607825a88254a824eb8248e8,
        0x2431823d4823788231d822c2822678220d821b48215b82103820ab8205381ffc,
        0x81fa581f4f81efa81ea581e5081dfc81da881d5581d0281cb081c5e81c0c81bb,
        0xb81b6b81b1a81acb81a7b81a2c819de8199081942818f5818a88185c8180f817,
        0xc4817798172e816e3816998164f81606815bd815748152c814e48149d8145681,
        0x40f813c8813828133d812f7812b28126d81229811e5811a18115e8111b810d88,
        0x1096810548101280fd180f8f80f4f80f0e80ece80e8e80e4e80e0f80dd080d91,
        0x80d5380d1580cd780c9980c5c80c1f80be280ba680b6a80b2e80af280ab780a7,
        0xb80a4180a06809cc80992809588091e808e5808ac808738083b80802807ca807,
        0x928075b80723806ec806b58067f8064880612805dc805a7805718053c8050780,
        0x4d28049d804698043580401803cd80399803668033380300802cd8029b802698,
        0x023780205801d3801a1801708013f8010e800dd800ad8007d8004c8001c7ffed,
        0x7ffbd7ff8e7ff5e7ff2f7ff017fed27fea37fe757fe477fe197fdeb7fdbe7fd9,
        0x07fd637fd367fd097fcdc7fcaf7fc837fc577fc2b7fbff7fbd37fba77fb7c7fb,
        0x517fb257fafb7fad07faa57fa7a7fa507fa267f9fc7f9d27f9a87f97f7f9557f,
        0x92c7f9037f8da7f8b17f8887f8607f8377f80f7f7e77f7bf7f7977f76f7f7477,
        0xf7207f6f97f6d17f6aa7f6837f65d7f6367f6107f5e97f5c37f59d7f5777f551,
        0x7f52b7f5067f4e07f4bb7f4957f4707f44b7f4277f4027f3dd7f3b97f3947f37,
        0x07f34c7f3287f3047f2e07f2bd7f2997f2767f2527f22f7f20c7f1e97f1c67f1,
        0xa37f1817f15e7f13c7f11a7f0f77f0d57f0b37f0927f0707f04e7f02d7f00b7e,
        0xfea7efc97efa87ef877ef667ef457ef247ef047eee37eec37eea27ee827ee627,
        0xee427ee227ee027ede37edc37eda47ed847ed657ed467ed277ed087ece97ecca,
        0x7ecab7ec8d7ec6e7ec507ec317ec137ebf57ebd77ebb97eb9b7eb7d7eb5f7eb4,
        0x27eb247eb077eae97eacc7eaaf7ea927ea757ea587ea3b7ea1e7ea027e9e57e9,
        0xc97e9ac7e9907e9747e9587e93b7e91f7e9047e8e87e8cc7e8b07e8957e8797e,
        0x85e7e8427e8277e80c7e7f17e7d67e7bb7e7a07e7857e76b7e7507e7357e71b7,
        0xe7017e6e67e6cc7e6b27e6987e67e7e6647e64a7e6307e6167e5fd7e5e37e5ca,
        0x7e5b07e5977e57e7e5647e54b7e5327e5197e5007e4e87e4cf7e4b67e49d7e48,
        0x57e46c7e4547e43c7e4237e40b7e3f37e3db7e3c37e3ab7e3937e37b7e3637e3,
        0x4c7e3347e31d7e3057e2ee7e2d67e2bf7e2a87e2917e27a7e2637e24c7e2357e,
        0x21e7e2077e1f17e1da7e1c37e1ad7e1967e1807e16a7e1537e13d7e1277e1117,
        0xe0fb7e0e57e0cf7e0b97e0a47e08e7e0787e0637e04d7e0387e0227e00d7dff8,
        0x7dfe37dfcd7dfb87dfa37df8e7df797df647df507df3b7df267df127defd7dee,
        0x97ded47dec07deab7de977de837de6f7de5a7de467de327de1e7de0b7ddf77dd,
        0xe37ddcf7ddbb7dda87dd947dd817dd6d7dd5a7dd477dd337dd207dd0d7dcfa7d,
        0xce77dcd47dcc17dcae7dc9b7dc887dc757dc637dc507dc3d7dc2b7dc187dc067,
        0xdbf37dbe17dbcf7dbbc7dbaa7db987db867db747db627db507db3e7db2c7db1a,
        0x7db097daf77dae57dad47dac27dab17da9f7da8e7da7d7da6b7da5a7da497da3,
        0x87da277da167da057d9f47d9e37d9d27d9c17d9b07d9a07d98f7d97e7d96e7d9,
        0x5d7d94d7d93c7d92c7d91b7d90b7d8fb7d8eb7d8db7d8cb7d8ba7d8aa7d89a7d,
        0x88b7d87b7d86b7d85b7d84b7d83c7d82c7d81c7d80d7d7fd7d7ee7d7de7d7cf7,
        0xd7c07d7b07d7a17d7927d7837d7747d7657d7567d7477d7387d7297d71a7d70b,
        0x7d6fc7d6ee7d6df7d6d07d6c27d6b37d6a57d6967d6887d67a7d66b7d65d7d64,
        0xf7d6417d6327d6247d6167d6087d5fa7d5ec7d5de7d5d17d5c37d5b57d5a77d5,
        0x9a7d58c7d57e7d5717d5637d5567d5487d53b7d52e7d5207d5137d5067d4f97d,
        0x4eb7d4de7d4d17d4c47d4b77d4aa7d49d7d4907d4847d4777d46a7d45d7d4517,
        0xd4447d4387d42b7d41f7d4127d4067d3f97d3ed7d3e17d3d47d3c87d3bc7d3b0,
        0x7d3a47d3987d38c7d3807d3747d3687d35c7d3507d3447d3397d32d7d3217d31,
        0x67d30a7d2fe7d2f37d2e77d2dc7d2d17d2c57d2ba7d2af7d2a37d2987d28d7d2,
        0x827d2777d26c7d2617d2567d24b7d2407d2357d22a7d2207d2157d20a7d1ff7d,
        0x1f57d1ea7d1e07d1d57d1cb7d1c07d1b67d1ab7d1a17d1977d18d7d1827d1787,
        0xd16e7d1647d15a7d1507d1467d13c7d1327d1287d11e7d1147d10b7d1017d0f7,
        0x7d0ee7d0e47d0da7d0d17d0c77d0be7d0b57d0ab7d0a27d0987d08f7d0867d07,
        0xd7d0747d06a7d0617d0587d04f7d0467d03d7d0347d02b7d0237d01a7d0117d0,
        0x087d0007cff77cfee7cfe67cfdd7cfd57cfcc7cfc47cfbb7cfb37cfab7cfa27c,
        0xf9a7cf927cf8a7cf827cf797cf717cf697cf617cf597cf517cf497cf427cf3a7,
        0xcf327cf2a7cf237cf1b7cf137cf0c7cf047cefd7cef57ceee7cee67cedf7ced7,
        0x7ced07cec97cec27ceba7ceb37ceac7cea57ce9e7ce977ce907ce897ce827ce7,
        0xb7ce747ce6d7ce677ce607ce597ce537ce4c7ce457ce3f7ce387ce327ce2b7ce,
        0x257ce1f7ce187ce127ce0c7ce057cdff7cdf97cdf37cded7cde77cde17cddb7c,
        0xdd57cdcf7cdc97cdc37cdbd7cdb87cdb27cdac7cda77cda17cd9b7cd967cd907,
        0xcd8b7cd857cd807cd7b7cd757cd707cd6b7cd667cd607cd5b7cd567cd517cd4c,
        0x7cd477cd427cd3d7cd387cd337cd2f7cd2a7cd257cd207cd1c7cd177cd127cd0,
        0xe7cd097cd057cd007ccfc7ccf87ccf37ccef7cceb7cce67cce27ccde7ccda7cc,
        0xd67ccd27ccce7ccca7ccc67ccc27ccbe7ccba7ccb77ccb37ccaf7ccac7cca87c,
        0xca47cca17cc9d7cc9a7cc967cc937cc907cc8c7cc897cc867cc827cc7f7cc7c7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc677cc647cc627cc5f7cc5c7cc597cc57,
        0x7cc547cc527cc4f7cc4d7cc4a7cc487cc457cc437cc417cc3e7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc267cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84fff84ffa84ff184fe384fd084fba84f9e84f7e84f5a84f3284f0584ed584ea,
        0x084e6884e2c84dec84da984d6284d1884ccb84c7a84c2784bd184b7984b1d84a,
        0xc084a60849fe8499a84934848cc84863847f78478b8471d846ad8463d845cb84,
        0x559844e584471843fc84386843108429984221841a984131840b98404083fc78,
        0x3f4e83ed583e5c83de383d6a83cf183c7883bff83b8783b0f83a9783a1f839a7,
        0x83930838b983843837cd83757836e28366d835f883584835118349e8342b833b,
        0x983348832d783266831f68318783118830a98303c82fce82f6282ef582e8a82e,
        0x1f82db482d4a82ce182c7882c1082ba882b4182adb82a7582a0f829aa8294682,
        0x8e28287f8281c827ba82759826f78269782637825d8825798251a824bd8245f8,
        0x2402823a68234a822ef822958223a821e1821878212f820d68207f8202781fd1,
        0x81f7a81f2481ecf81e7a81e2681dd281d7e81d2b81cd981c8781c3581be481b9,
        0x381b4281af281aa381a5481a05819b7819698191b818ce8188281835817ea817,
        0x9e8175381708816be816748162b815e1815998155081508814c0814798143281,
        0x3ec813a58135f8131a812d5812908124b81207811c3811808113c810fa810b78,
        0x10758103380ff180fb080f6f80f2e80eee80eae80e6e80e2f80def80db180d72,
        0x80d3480cf680cb880c7a80c3d80c0080bc480b8880b4c80b1080ad480a9980a5,
        0xe80a23809e9809af809758093b80902808c88088f808578081e807e6807ae807,
        0x778073f80708806d18069a806648062d805f7805c18058c8055680521804ec80,
        0x4b8804838044f8041b803e7803b3803808034d8031a802e7802b480282802508,
        0x021e801ec801ba801898015880127800f6800c5800958006480034800057ffd5,
        0x7ffa57ff767ff477ff187fee97febb7fe8c7fe5e7fe307fe027fdd47fda77fd7,
        0xa7fd4c7fd1f7fcf27fcc67fc997fc6d7fc417fc157fbe97fbbd7fb927fb667fb,
        0x3b7fb107fae57faba7fa907fa657fa3b7fa117f9e77f9bd7f9937f96a7f9407f,
        0x9177f8ee7f8c57f89c7f8747f84b7f8237f7fb7f7d37f7ab7f7837f75b7f7347,
        0xf70c7f6e57f6be7f6977f6707f6497f6237f5fc7f5d67f5b07f58a7f5647f53e,
        0x7f5187f4f37f4cd7f4a87f4837f45e7f4397f4147f3ef7f3cb7f3a67f3827f35,
        0xe7f33a7f3167f2f27f2ce7f2ab7f2877f2647f2417f21e7f1fb7f1d87f1b57f1,
        0x927f1707f14d7f12b7f1087f0e67f0c47f0a27f0817f05f7f03d7f01c7effb7e,
        0xfd97efb87ef977ef767ef557ef347ef147eef37eed37eeb37ee927ee727ee527,
        0xee327ee127edf37edd37edb37ed947ed757ed557ed367ed177ecf87ecd97ecbb,
        0x7ec9c7ec7d7ec5f7ec407ec227ec047ebe67ebc87ebaa7eb8c7eb6e7eb517eb3,
        0x37eb157eaf87eadb7eabe7eaa07ea837ea667ea4a7ea2d7ea107e9f37e9d77e9,
        0xba7e99e7e9827e9667e9497e92d7e9117e8f67e8da7e8be7e8a37e8877e86c7e,
        0x8507e8357e81a7e7ff7e7e37e7c87e7ae7e7937e7787e75d7e7437e7287e70e7,
        0xe6f37e6d97e6bf7e6a57e68b7e6717e6577e63d7e6237e60a7e5f07e5d67e5bd,
        0x7e5a47e58a7e5717e5587e53f7e5267e50d7e4f47e4db7e4c27e4aa7e4917e47,
        0x97e4607e4487e42f7e4177e3ff7e3e77e3cf7e3b77e39f7e3877e36f7e3587e3,
        0x407e3287e3117e2f97e2e27e2cb7e2b47e29c7e2857e26e7e2577e2407e2297e,
        0x2137e1fc7e1e57e1cf7e1b87e1a27e18b7e1757e15f7e1487e1327e11c7e1067,
        0xe0f07e0da7e0c47e0af7e0997e0837e06e7e0587e0437e02d7e0187e0027dfed,
        0x7dfd87dfc37dfae7df997df847df6f7df5a7df457df317df1c7df077def37ded,
        0xe7deca7deb57dea17de8d7de797de657de507de3c7de287de147de017dded7dd,
        0xd97ddc57ddb27dd9e7dd8b7dd777dd647dd507dd3d7dd2a7dd167dd037dcf07d,
        0xcdd7dcca7dcb77dca47dc917dc7f7dc6c7dc597dc477dc347dc217dc0f7dbfd7,
        0xdbea7dbd87dbc67dbb37dba17db8f7db7d7db6b7db597db477db357db237db12,
        0x7db007daee7dadd7dacb7daba7daa87da977da857da747da637da517da407da2,
        0xf7da1e7da0d7d9fc7d9eb7d9da7d9c97d9b97d9a87d9977d9877d9767d9657d9,
        0x557d9447d9347d9247d9137d9037d8f37d8e37d8d37d8c27d8b27d8a27d8927d,
        0x8837d8737d8637d8537d8437d8347d8247d8157d8057d7f67d7e67d7d77d7c77,
        0xd7b87d7a97d79a7d78a7d77b7d76c7d75d7d74e7d73f7d7307d7217d7137d704,
        0x7d6f57d6e67d6d87d6c97d6bb7d6ac7d69e7d68f7d6817d6727d6647d6567d64,
        0x87d6397d62b7d61d7d60f7d6017d5f37d5e57d5d77d5ca7d5bc7d5ae7d5a07d5,
        0x937d5857d5777d56a7d55c7d54f7d5427d5347d5277d51a7d50c7d4ff7d4f27d,
        0x4e57d4d87d4cb7d4be7d4b17d4a47d4977d48a7d47d7d4717d4647d4577d44a7,
        0xd43e7d4317d4257d4187d40c7d3ff7d3f37d3e77d3db7d3ce7d3c27d3b67d3aa,
        0x7d39e7d3927d3867d37a7d36e7d3627d3567d34a7d33e7d3337d3277d31b7d31,
        0x07d3047d2f97d2ed7d2e27d2d67d2cb7d2c07d2b47d2a97d29e7d2937d2887d2,
        0x7c7d2717d2667d25b7d2507d2457d23b7d2307d2257d21a7d20f7d2057d1fa7d,
        0x1f07d1e57d1da7d1d07d1c57d1bb7d1b17d1a67d19c7d1927d1877d17d7d1737,
        0xd1697d15f7d1557d14b7d1417d1377d12d7d1237d1197d1107d1067d0fc7d0f2,
        0x7d0e97d0df7d0d67d0cc7d0c37d0b97d0b07d0a67d09d7d0947d08b7d0817d07,
        0x87d06f7d0667d05d7d0547d04b7d0427d0397d0307d0277d01e7d0157d00d7d0,
        0x047cffb7cff37cfea7cfe17cfd97cfd07cfc87cfc07cfb77cfaf7cfa67cf9e7c,
        0xf967cf8e7cf867cf7d7cf757cf6d7cf657cf5d7cf557cf4d7cf467cf3e7cf367,
        0xcf2e7cf267cf1f7cf177cf0f7cf087cf007cef97cef17ceea7cee27cedb7ced4,
        0x7cecc7cec57cebe7ceb77ceb07cea87cea17ce9a7ce937ce8c7ce857ce7f7ce7,
        0x87ce717ce6a7ce637ce5d7ce567ce4f7ce497ce427ce3c7ce357ce2f7ce287ce,
        0x227ce1b7ce157ce0f7ce087ce027cdfc7cdf67cdf07cdea7cde47cdde7cdd87c,
        0xdd27cdcc7cdc67cdc07cdba7cdb57cdaf7cda97cda47cd9e7cd997cd937cd8e7,
        0xcd887cd837cd7d7cd787cd737cd6d7cd687cd637cd5e7cd597cd547cd4e7cd49,
        0x7cd447cd407cd3b7cd367cd317cd2c7cd277cd237cd1e7cd197cd157cd107cd0,
        0xc7cd077cd037ccfe7ccfa7ccf57ccf17cced7cce97cce47cce07ccdc7ccd87cc,
        0xd47ccd07cccc7ccc87ccc47ccc07ccbc7ccb97ccb57ccb17ccad7ccaa7cca67c,
        0xca37cc9f7cc9b7cc987cc957cc917cc8e7cc8b7cc877cc847cc817cc7e7cc7b7,
        0xcc777cc747cc717cc6e7cc6c7cc697cc667cc637cc607cc5d7cc5b7cc587cc55,
        0x7cc537cc507cc4e7cc4b7cc497cc477cc447cc427cc407cc3d7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc207cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc177cc167cc157cc137cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 244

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
        checkHeight grid (reachTick 211 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P244
