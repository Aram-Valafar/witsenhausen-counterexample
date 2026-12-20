import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bec86bb086b4d86ac586a1a869528686a8676b866548652b863f0862a,
        0xa8615985fff85e9e85d3a85bd385a6c859038579b85635854d38537385215850,
        0xbc84f6884e1784ccb84b8384a4184903847cb84696845688443d84317841f784,
        0x0da83fc283eaf83da083c9583b8f83a8c8398e838938379d836aa835ba834ce8,
        0x33e68330183220831428306782f8f82eb982de782d1882c4c82b8282abb829f7,
        0x8293582876827b9826ff8264682590824dd8242b8237c822cf822248217a820d,
        0x38202e81f8a81ee881e4981daa81d0e81c7381bda81b4381aad81a1881986818,
        0xf481865817d681749816bd81633815aa815238149c8141781394813118129081,
        0x20f8119081112810968101a80f9f80f2680ead80e3680dbf80d4a80cd680c628,
        0x0bf080b7e80b0d80a9e80a2f809c180953808e78087c80811807a78073e806d6,
        0x8066f80608805a28053d804d98047580412803b08034e802ee8028d8022e801c,
        0xf8017180113800b78005a7ffff7ffa47ff497feef7fe967fe3e7fde67fd8e7fd,
        0x377fce17fc8b7fc367fbe17fb8d7fb397fae67fa937fa417f9ef7f99e7f94e7f,
        0x8fd7f8ae7f85f7f8107f7c17f7747f7267f6d97f68d7f6417f5f57f5aa7f55f7,
        0xf5157f4cb7f4817f4387f3f07f3a77f35f7f3187f2d17f28a7f2447f1fe7f1b8,
        0x7f1737f12e7f0e97f0a57f0617f01e7efdb7ef987ef557ef137eed27ee907ee4,
        0xf7ee0e7edce7ed8e7ed4e7ed0e7eccf7ec907ec527ec147ebd67eb987eb5b7eb,
        0x1d7eae17eaa47ea687ea2c7e9f07e9b57e97a7e93f7e9057e8ca7e8907e8567e,
        0x81d7e7e47e7ab7e7727e73a7e7017e6c97e6927e65a7e6237e5ec7e5b57e57f7,
        0xe5497e5137e4dd7e4a77e4727e43d7e4087e3d37e39f7e36b7e3377e3037e2cf,
        0x7e29c7e2697e2367e2037e1d17e19f7e16d7e13b7e1097e0d87e0a67e0757e04,
        0x47e0147dfe37dfb37df837df537df237def47dec47de957de667de387de097dd,
        0xda7ddac7dd7e7dd507dd237dcf57dcc87dc9b7dc6e7dc417dc147dbe77dbbb7d,
        0xb8f7db637db377db0b7dae07dab57da897da5e7da347da097d9de7d9b47d98a7,
        0xd95f7d9367d90c7d8e27d8b97d88f7d8667d83d7d8147d7eb7d7c37d79a7d772,
        0x7d74a7d7227d6fa7d6d27d6aa7d6837d65c7d6347d60d7d5e67d5c07d5997d57,
        0x27d54c7d5267d5007d4da7d4b47d48e7d4687d4437d41e7d3f87d3d37d3ae7d3,
        0x897d3657d3407d31c7d2f77d2d37d2af7d28b7d2677d2437d21f7d1fc7d1d87d,
        0x1b57d1927d16f7d14c7d1297d1067d0e47d0c17d09f7d07c7d05a7d0387d0167,
        0xcff47cfd37cfb17cf907cf6e7cf4d7cf2c7cf0a7ceea7cec97cea87ce877ce67,
        0x7ce467ce267ce057cde57cdc57cda57cd857cd667cd467cd267cd077cce77ccc,
        0x87cca97cc8a7cc6b7cc4c7cc2d7cc0e7cbf07cbd17cbb37cb957cb767cb587cb,
        0x3a7cb1c7cafe7cae07cac37caa57ca887ca6a7ca4d7ca307ca127c9f57c9d87c,
        0x9bb7c99f7c9827c9657c9497c92c7c9107c8f47c8d77c8bb7c89f7c8837c8677,
        0xc84b7c8307c8147c7f97c7dd7c7c27c7a67c78b7c7707c7557c73a7c71f7c704,
        0x7c6e97c6cf7c6b47c69a7c67f7c6657c64a7c6307c6167c5fc7c5e27c5c87c5a,
        0xe7c5957c57b7c5617c5487c52e7c5157c4fb7c4e27c4c97c4b07c4977c47e7c4,
        0x657c44c7c4337c41b7c4027c3ea7c3d17c3b97c3a07c3887c3707c3587c3407c,
        0x3287c3107c2f87c2e07c2c97c2b17c2997c2827c26a7c2537c23c7c2257c20d7,
        0xc1f67c1df7c1c87c1b17c19a7c1847c16d7c1567c1407c1297c1137c0fc7c0e6,
        0x7c0d07c0b97c0a37c08d7c0777c0617c04b7c0367c0207c00a7bff47bfdf7bfc,
        0x97bfb47bf9e7bf897bf747bf5e7bf497bf347bf1f7bf0a7bef57bee07becc7be,
        0xb77bea27be8d7be797be647be507be3b7be277be137bdff7bdea7bdd67bdc27b,
        0xdae7bd9a7bd867bd727bd5f7bd4b7bd377bd247bd107bcfd7bce97bcd67bcc27,
        0xbcaf7bc9c7bc897bc767bc627bc4f7bc3d7bc2a7bc177bc047bbf17bbde7bbcc,
        0x7bbb97bba77bb947bb827bb6f7bb5d7bb4b7bb397bb267bb147bb027baf07bad,
        0xe7bacc7baba7baa97ba977ba857ba747ba627ba507ba3f7ba2d7ba1c7ba0b7b9,
        0xf97b9e87b9d77b9c67b9b57b9a37b9927b9817b9717b9607b94f7b93e7b92d7b,
        0x91d7b90c7b8fc7b8eb7b8db7b8ca7b8ba7b8a97b8997b8897b8797b8697b8587,
        0xb8487b8387b8287b8197b8097b7f97b7e97b7d97b7ca7b7ba7b7aa7b79b7b78b,
        0x7b77c7b76d7b75d7b74e7b73f7b72f7b7207b7117b7027b6f37b6e47b6d57b6c,
        0x67b6b77b6a97b69a7b68b7b67c7b66e7b65f7b6517b6427b6347b6257b6177b6,
        0x097b5fa7b5ec7b5de7b5d07b5c27b5b47b5a67b5987b58a7b57c7b56e7b5607b,
        0x5527b5457b5377b5297b51c7b50e7b5017b4f37b4e67b4d97b4cb7b4be7b4b17,
        0xb4a37b4967b4897b47c7b46f7b4627b4557b4487b43b7b42f7b4227b4157b408,
        0x7b3fc7b3ef7b3e37b3d67b3c97b3bd7b3b17b3a47b3987b38c7b37f7b3737b36,
        0x77b35b7b34f7b3437b3377b32b7b31f7b3137b3077b2fb7b2f07b2e47b2d87b2,
        0xcd7b2c17b2b67b2aa7b29f7b2937b2887b27c7b2717b2667b25b7b24f7b2447b,
        0x2397b22e7b2237b2187b20d7b2027b1f77b1ec7b1e27b1d77b1cc7b1c17b1b77,
        0xb1ac7b1a27b1977b18d7b1827b1787b16d7b1637b1597b14f7b1447b13a7b130,
        0x7b1267b11c7b1127b1087b0fe7b0f47b0ea7b0e07b0d77b0cd7b0c37b0ba7b0b,
        0x07b0a67b09d7b0937b08a7b0807b0777b06e7b0647b05b7b0527b0497b03f7b0,
        0x367b02d7b0247b01b7b0127b0097b0007aff87afef7afe67afdd7afd47afcc7a,
        0xfc37afbb7afb27afaa7afa17af997af907af887af807af777af6f7af677af5f7,
        0xaf567af4e7af467af3e7af367af2e7af267af1f7af177af0f7af077aeff7aef8,
        0x7aef07aee97aee17aed97aed27aeca7aec37aebc7aeb47aead7aea67ae9f7ae9,
        0x77ae907ae897ae827ae7b7ae747ae6d7ae667ae5f7ae587ae527ae4b7ae447ae,
        0x3d7ae377ae307ae297ae237ae1c7ae167ae0f7ae097ae037adfc7adf67adf07a,
        0xdea7ade37addd7add77add17adcb7adc57adbf7adb97adb37adae7ada87ada27,
        0xad9c7ad977ad917ad8b7ad867ad807ad7b7ad757ad707ad6b7ad657ad607ad5b,
        0x7ad557ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1f7ad1,
        0xa7ad157ad107ad0c7ad077ad037acfe7acfa7acf57acf17acec7ace87ace47ac,
        0xdf7acdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acaf7a,
        0xcac7aca87aca47aca17ac9d7ac997ac967ac927ac8f7ac8c7ac887ac857ac827,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5b,
        0x7ac587ac557ac537ac507ac4d7ac4b7ac487ac467ac447ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac257ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bf686bce86b7e86b0886a6f869b5868dd867e9866de865be8648c8634b8620,
        0x0860aa85f4c85dea85c8485b1d859b58584d856e68558285420852c285166850,
        0x1084ebd84d6f84c2584ae0849a0848658472f845fd844d1843a8842858416784,
        0x04d83f3783e2683d1983c1183b0c83a0c8390f83817837228363183543834598,
        0x337383290831b0830d382ffa82f2382e5082d7f82cb182be682b1e82a5982995,
        0x828d5828178275b826a2825eb8253682484823d38232582279821ce821268208,
        0x081fdb81f3981e9881df981d5c81cc081c2681b8e81af781a62819cf8193d818,
        0xac8181d8178f8170381678815ee81566814df8145a813d581352812d08124f81,
        0x1d081151810d48105880fdc80f6280ee980e7180dfa80d8580d1080c9c80c298,
        0x0bb780b4580ad580a66809f78098a8091d808b180846807dc807738070a806a2,
        0x8063b805d5805708050b804a780443803e18037f8031e802bd8025e801fe801a,
        0x080142800e5800888002c7ffd17ff767ff1c7fec37fe6a7fe117fdba7fd627fd,
        0x0c7fcb67fc607fc0b7fbb77fb637fb0f7fabc7fa6a7fa187f9c77f9767f9257f,
        0x8d57f8867f8377f7e97f79a7f74d7f7007f6b37f6677f61b7f5cf7f5847f53a7,
        0xf4f07f4a67f45d7f4147f3cb7f3837f33c7f2f47f2ad7f2677f2207f1db7f195,
        0x7f1507f10b7f0c77f0837f03f7effc7efb97ef777ef347eef27eeb17ee707ee2,
        0xf7edee7edae7ed6e7ed2e7ecef7ecb07ec717ec337ebf57ebb77eb797eb3c7ea,
        0xff7eac27ea867ea4a7ea0e7e9d37e9977e95c7e9227e8e77e8ad7e8737e83a7e,
        0x8007e7c77e78e7e7567e71d7e6e57e6ae7e6767e63f7e6087e5d17e59a7e5647,
        0xe52e7e4f87e4c27e48d7e4577e4227e3ee7e3b97e3857e3517e31d7e2e97e2b6,
        0x7e2827e24f7e21d7e1ea7e1b87e1867e1547e1227e0f07e0bf7e08e7e05d7e02,
        0xc7dffb7dfcb7df9b7df6b7df3b7df0b7dedc7dead7de7e7de4f7de207ddf27dd,
        0xc37dd957dd677dd397dd0c7dcde7dcb17dc847dc577dc2a7dbfe7dbd17dba57d,
        0xb797db4d7db217daf67daca7da9f7da747da497da1e7d9f37d9c97d99f7d9757,
        0xd94a7d9217d8f77d8cd7d8a47d87b7d8527d8297d8007d7d77d7af7d7867d75e,
        0x7d7367d70e7d6e67d6be7d6977d66f7d6487d6217d5fa7d5d37d5ac7d5867d55,
        0xf7d5397d5137d4ed7d4c77d4a17d47b7d4567d4307d40b7d3e67d3c17d39c7d3,
        0x777d3527d32e7d3097d2e57d2c17d29d7d2797d2557d2317d20e7d1ea7d1c77d,
        0x1a47d1807d15d7d13a7d1187d0f57d0d27d0b07d08e7d06b7d0497d0277d0057,
        0xcfe47cfc27cfa07cf7f7cf5d7cf3c7cf1b7cefa7ced97ceb87ce977ce777ce56,
        0x7ce367ce167cdf57cdd57cdb57cd957cd757cd567cd367cd177ccf77ccd87ccb,
        0x97cc997cc7a7cc5b7cc3d7cc1e7cbff7cbe17cbc27cba47cb857cb677cb497cb,
        0x2b7cb0d7caef7cad27cab47ca967ca797ca5c7ca3e7ca217ca047c9e77c9ca7c,
        0x9ad7c9907c9747c9577c93a7c91e7c9027c8e57c8c97c8ad7c8917c8757c8597,
        0xc83e7c8227c8067c7eb7c7cf7c7b47c7997c77e7c7627c7477c72c7c7127c6f7,
        0x7c6dc7c6c17c6a77c68c7c6727c6587c63d7c6237c6097c5ef7c5d57c5bb7c5a,
        0x17c5887c56e7c5547c53b7c5217c5087c4ef7c4d67c4bc7c4a37c48a7c4717c4,
        0x597c4407c4277c40e7c3f67c3dd7c3c57c3ad7c3947c37c7c3647c34c7c3347c,
        0x31c7c3047c2ec7c2d47c2bd7c2a57c28e7c2767c25f7c2477c2307c2197c2027,
        0xc1eb7c1d47c1bd7c1a67c18f7c1787c1627c14b7c1347c11e7c1087c0f17c0db,
        0x7c0c57c0ae7c0987c0827c06c7c0567c0407c02b7c0157bfff7bfea7bfd47bfb,
        0xf7bfa97bf947bf7e7bf697bf547bf3f7bf2a7bf157bf007beeb7bed67bec17be,
        0xac7be987be837be6f7be5a7be467be317be1d7be097bdf47bde07bdcc7bdb87b,
        0xda47bd907bd7c7bd697bd557bd417bd2d7bd1a7bd067bcf37bcdf7bccc7bcb97,
        0xbca57bc927bc7f7bc6c7bc597bc467bc337bc207bc0d7bbfb7bbe87bbd57bbc3,
        0x7bbb07bb9d7bb8b7bb797bb667bb547bb427bb2f7bb1d7bb0b7baf97bae77bad,
        0x57bac37bab27baa07ba8e7ba7c7ba6b7ba597ba487ba367ba257ba137ba027b9,
        0xf17b9df7b9ce7b9bd7b9ac7b99b7b98a7b9797b9687b9577b9477b9367b9257b,
        0x9147b9047b8f37b8e37b8d27b8c27b8b27b8a17b8917b8817b8717b8607b8507,
        0xb8407b8307b8207b8117b8017b7f17b7e17b7d17b7c27b7b27b7a37b7937b784,
        0x7b7747b7657b7567b7467b7377b7287b7197b70a7b6fb7b6ec7b6dd7b6ce7b6b,
        0xf7b6b07b6a17b6927b6847b6757b6667b6587b6497b63b7b62c7b61e7b6107b6,
        0x017b5f37b5e57b5d77b5c97b5bb7b5ad7b59f7b5917b5837b5757b5677b5597b,
        0x54c7b53e7b5307b5237b5157b5077b4fa7b4ed7b4df7b4d27b4c57b4b77b4aa7,
        0xb49d7b4907b4837b4767b4697b45c7b44f7b4427b4357b4287b41b7b40f7b402,
        0x7b3f57b3e97b3dc7b3d07b3c37b3b77b3aa7b39e7b3927b3867b3797b36d7b36,
        0x17b3557b3497b33d7b3317b3257b3197b30d7b3017b2f67b2ea7b2de7b2d27b2,
        0xc77b2bb7b2b07b2a47b2997b28d7b2827b2777b26b7b2607b2557b24a7b23f7b,
        0x2347b2297b21e7b2137b2087b1fd7b1f27b1e77b1dc7b1d27b1c77b1bc7b1b27,
        0xb1a77b19c7b1927b1877b17d7b1737b1687b15e7b1547b14a7b13f7b1357b12b,
        0x7b1217b1177b10d7b1037b0f97b0ef7b0e57b0dc7b0d27b0c87b0be7b0b57b0a,
        0xb7b0a27b0987b08f7b0857b07c7b0727b0697b0607b0567b04d7b0447b03b7b0,
        0x327b0297b0207b0177b00e7b0057affc7aff37afea7afe27afd97afd07afc87a,
        0xfbf7afb67afae7afa57af9d7af947af8c7af847af7b7af737af6b7af637af5b7,
        0xaf527af4a7af427af3a7af327af2a7af227af1b7af137af0b7af037aefc7aef4,
        0x7aeec7aee57aedd7aed67aece7aec77aebf7aeb87aeb17aea97aea27ae9b7ae9,
        0x47ae8d7ae867ae7e7ae777ae707ae6a7ae637ae5c7ae557ae4e7ae477ae417ae,
        0x3a7ae337ae2d7ae267ae207ae197ae137ae0c7ae067ae007adf97adf37aded7a,
        0xde77ade07adda7add47adce7adc87adc27adbc7adb67adb17adab7ada57ad9f7,
        0xad997ad947ad8e7ad897ad837ad7e7ad787ad737ad6d7ad687ad637ad5d7ad58,
        0x7ad537ad4e7ad497ad447ad3e7ad397ad347ad307ad2b7ad267ad217ad1c7ad1,
        0x77ad137ad0e7ad097ad057ad007acfc7acf77acf37acee7acea7ace67ace27ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac987ac947ac917ac8d7ac8a7ac877ac837ac807,
        0xac7d7ac7a7ac767ac737ac707ac6d7ac6a7ac677ac647ac627ac5f7ac5c7ac59,
        0x7ac577ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 251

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
        checkHeight grid (reachTick 203 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P251
