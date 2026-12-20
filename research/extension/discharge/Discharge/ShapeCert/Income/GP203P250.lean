import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867ef867bb86766866f18665e865b1864e786408863148620d860f585fd,
        0x285ea485d6b85c2b85ae78599e8585385706855b78546a8531f851d48508b84f,
        0x4584e0384cc384b8784a4f8491a847ea846be845958447284351842368411e84,
        0x00a83efb83def83ce883be483ae4839e8838ef837fa837098361b835318344a8,
        0x336683285831a8830cd82ff682f2182e4f82d8182cb482beb82b2482a608299e,
        0x828df8282282767826af825f98254582493823e3823368228a821e1821398209,
        0x381fef81f4d81ead81e0f81d7281cd781c3d81ba581b0f81a7a819e781955818,
        0xc581836817a88171c816928160881580814f981474813f08136c812eb8126a81,
        0x1ea8116c810ef8107380ff880f7e80f0580e8d80e1680da080d2b80cb780c448,
        0x0bd280b6180af180a8180a13809a580939808cd80862807f88078e80726806be,
        0x80657805f08058b80526804c28045f803fc8039a80339802d88027880219801b,
        0xb8015d80100800a3800477ffec7ff917ff377fedd7fe847fe2c7fdd47fd7d7fd,
        0x267fcd07fc7a7fc257fbd17fb7d7fb297fad67fa847fa327f9e07f98f7f93f7f,
        0x8ef7f89f7f8507f8027f7b37f7667f7197f6cc7f67f7f6347f5e87f59d7f5527,
        0xf5087f4be7f4757f42c7f3e37f39b7f3547f30c7f2c57f27e7f2387f1f27f1ad,
        0x7f1687f1237f0de7f09a7f0577f0137efd07ef8e7ef4b7ef097eec87ee867ee4,
        0x57ee057edc47ed847ed457ed057ecc67ec877ec497ec0b7ebcd7eb8f7eb527eb,
        0x157ead87ea9c7ea607ea247e9e87e9ad7e9727e9377e8fd7e8c27e8887e84f7e,
        0x8157e7dc7e7a37e76b7e7327e6fa7e6c27e68b7e6537e61c7e5e57e5ae7e5787,
        0xe5427e50c7e4d67e4a17e46b7e4367e4017e3cd7e3987e3647e3307e2fd7e2c9,
        0x7e2967e2637e2307e1fd7e1cb7e1997e1677e1357e1037e0d27e0a17e0707e03,
        0xf7e00e7dfde7dfad7df7d7df4e7df1e7deee7debf7de907de617de327de047dd,
        0xd57dda77dd797dd4b7dd1e7dcf07dcc37dc967dc697dc3c7dc0f7dbe37dbb77d,
        0xb8a7db5e7db337db077dadb7dab07da857da5a7da2f7da047d9da7d9b07d9857,
        0xd95b7d9317d9087d8de7d8b57d88b7d8627d8397d8107d7e77d7bf7d7967d76e,
        0x7d7467d71e7d6f67d6ce7d6a77d67f7d6587d6317d60a7d5e37d5bc7d5957d56,
        0xf7d5497d5227d4fc7d4d67d4b07d48b7d4657d4407d41a7d3f57d3d07d3ab7d3,
        0x867d3617d33d7d3187d2f47d2d07d2ac7d2887d2647d2407d21c7d1f97d1d57d,
        0x1b27d18f7d16c7d1497d1267d1037d0e17d0be7d09c7d07a7d0587d0357d0147,
        0xcff27cfd07cfae7cf8d7cf6b7cf4a7cf297cf087cee77cec67cea57ce857ce64,
        0x7ce447ce237ce037cde37cdc37cda37cd837cd637cd437cd247cd047cce57ccc,
        0x67cca77cc887cc697cc4a7cc2b7cc0c7cbee7cbcf7cbb17cb927cb747cb567cb,
        0x387cb1a7cafc7cade7cac17caa37ca867ca687ca4b7ca2e7ca107c9f37c9d67c,
        0x9b97c99d7c9807c9637c9477c92a7c90e7c8f27c8d57c8b97c89d7c8817c8657,
        0xc84a7c82e7c8127c7f77c7db7c7c07c7a57c7897c76e7c7537c7387c71d7c702,
        0x7c6e87c6cd7c6b27c6987c67d7c6637c6497c62f7c6147c5fa7c5e07c5c67c5a,
        0xd7c5937c5797c5607c5467c52d7c5137c4fa7c4e17c4c77c4ae7c4957c47c7c4,
        0x647c44b7c4327c4197c4017c3e87c3d07c3b77c39f7c3877c36f7c3567c33e7c,
        0x3267c30f7c2f77c2df7c2c77c2b07c2987c2817c2697c2527c23a7c2237c20c7,
        0xc1f57c1de7c1c77c1b07c1997c1827c16c7c1557c13e7c1287c1117c0fb7c0e5,
        0x7c0cf7c0b87c0a27c08c7c0767c0607c04a7c0347c01f7c0097bff37bfde7bfc,
        0x87bfb37bf9d7bf887bf737bf5d7bf487bf337bf1e7bf097bef47bedf7beca7be,
        0xb67bea17be8c7be787be637be4f7be3a7be267be127bdfe7bde97bdd57bdc17b,
        0xdad7bd997bd857bd727bd5e7bd4a7bd367bd237bd0f7bcfc7bce87bcd57bcc27,
        0xbcae7bc9b7bc887bc757bc627bc4f7bc3c7bc297bc167bc037bbf07bbde7bbcb,
        0x7bbb87bba67bb937bb817bb6f7bb5c7bb4a7bb387bb267bb147bb017baef7bad,
        0xd7bacc7baba7baa87ba967ba847ba737ba617ba507ba3e7ba2d7ba1b7ba0a7b9,
        0xf97b9e77b9d67b9c57b9b47b9a37b9927b9817b9707b95f7b94e7b93d7b92d7b,
        0x91c7b90b7b8fb7b8ea7b8da7b8c97b8b97b8a97b8987b8887b8787b8687b8587,
        0xb8487b8387b8287b8187b8087b7f87b7e87b7d97b7c97b7b97b7aa7b79a7b78b,
        0x7b77b7b76c7b75d7b74d7b73e7b72f7b7207b7117b7027b6f27b6e47b6d57b6c,
        0x67b6b77b6a87b6997b68b7b67c7b66d7b65f7b6507b6427b6337b6257b6167b6,
        0x087b5fa7b5ec7b5dd7b5cf7b5c17b5b37b5a57b5977b5897b57b7b56d7b5607b,
        0x5527b5447b5377b5297b51b7b50e7b5007b4f37b4e57b4d87b4cb7b4be7b4b07,
        0xb4a37b4967b4897b47c7b46f7b4627b4557b4487b43b7b42e7b4217b4157b408,
        0x7b3fb7b3ef7b3e27b3d67b3c97b3bd7b3b07b3a47b3987b38b7b37f7b3737b36,
        0x77b35b7b34f7b3427b3377b32b7b31f7b3137b3077b2fb7b2ef7b2e47b2d87b2,
        0xcc7b2c17b2b57b2aa7b29e7b2937b2877b27c7b2717b2667b25a7b24f7b2447b,
        0x2397b22e7b2237b2187b20d7b2027b1f77b1ec7b1e17b1d77b1cc7b1c17b1b77,
        0xb1ac7b1a17b1977b18c7b1827b1787b16d7b1637b1597b14e7b1447b13a7b130,
        0x7b1267b11c7b1127b1087b0fe7b0f47b0ea7b0e07b0d77b0cd7b0c37b0b97b0b,
        0x07b0a67b09d7b0937b08a7b0807b0777b06d7b0647b05b7b0527b0487b03f7b0,
        0x367b02d7b0247b01b7b0127b0097b0007aff77afef7afe67afdd7afd47afcc7a,
        0xfc37afba7afb27afa97afa17af987af907af887af7f7af777af6f7af677af5e7,
        0xaf567af4e7af467af3e7af367af2e7af267af1e7af177af0f7af077aeff7aef8,
        0x7aef07aee87aee17aed97aed27aeca7aec37aebc7aeb47aead7aea67ae9e7ae9,
        0x77ae907ae897ae827ae7b7ae747ae6d7ae667ae5f7ae587ae517ae4b7ae447ae,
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
        0x867f7867d5867918672c866a7866078654b864778638d8628f861808606285f3,
        0x985e0685cc985b8785a40858f6857aa8565c8550f853c2852778512e84fe684e,
        0xa284d6184c2384ae9849b384880847528462884502843e0842c2841a98409383,
        0xf8183e7483d6a83c6483b6383a658396a838748378183691835a5834bc833d78,
        0x32f4832168313a8306182f8b82eb782de782d1a82c4f82b8782ac1829fe8293e,
        0x82880827c48270a826538259e824eb8243b8238c822e0822358218d820e68204,
        0x181f9e81efd81e5d81dc081d2481c8981bf181b5a81ac481a308199d8190c818,
        0x7d817ef81762816d78164c815c48153c814b681431813ae8132b812aa8122a81,
        0x1ab8112d810b08103580fba80f4180ec880e5180ddb80d6580cf180c7d80c0b8,
        0x0b9980b2980ab980a4a809dc8096f80903808978082c807c38075a806f18068a,
        0x80623805bd80558804f4804908042d803cb8036980308802a880249801ea8018,
        0xc8012e800d180075800197ffbe7ff647ff0a7feb17fe587fe007fda87fd517fc,
        0xfb7fca57fc507fbfb7fba67fb537fb007faad7fa5b7fa097f9b87f9677f9177f,
        0x8c77f8787f8297f7da7f78d7f73f7f6f27f6a67f6597f60e7f5c27f5787f52d7,
        0xf4e37f49a7f4507f4087f3bf7f3777f3307f2e97f2a27f25b7f2157f1cf7f18a,
        0x7f1457f1017f0bc7f0787f0357eff27efaf7ef6c7ef2a7eee87eea77ee667ee2,
        0x57ede47eda47ed647ed257ece67eca77ec687ec2a7ebec7ebae7eb707eb337ea,
        0xf67eaba7ea7e7ea427ea067e9ca7e98f7e9547e91a7e8df7e8a57e86c7e8327e,
        0x7f97e7c07e7877e74e7e7167e6de7e6a67e66f7e6387e6007e5ca7e5937e55d7,
        0xe5277e4f17e4bb7e4867e4517e41c7e3e77e3b37e37e7e34a7e3177e2e37e2b0,
        0x7e27c7e2497e2177e1e47e1b27e1807e14e7e11c7e0ea7e0b97e0887e0577e02,
        0x67dff67dfc67df957df657df367df067ded77dea87de787de4a7de1b7dded7dd,
        0xbe7dd907dd627dd347dd077dcd97dcac7dc7f7dc527dc267dbf97dbcd7dba07d,
        0xb747db487db1d7daf17dac67da9b7da6f7da457da1a7d9ef7d9c57d99a7d9707,
        0xd9467d91c7d8f37d8c97d8a07d8777d84e7d8257d7fc7d7d37d7ab7d7827d75a,
        0x7d7327d70a7d6e27d6bb7d6937d66c7d6447d61d7d5f67d5cf7d5a97d5827d55,
        0xc7d5357d50f7d4e97d4c37d49d7d4787d4527d42d7d4087d3e27d3bd7d3997d3,
        0x747d34f7d32b7d3067d2e27d2be7d29a7d2767d2527d22e7d20b7d1e77d1c47d,
        0x1a17d17d7d15a7d1387d1157d0f27d0d07d0ad7d08b7d0697d0467d0247d0037,
        0xcfe17cfbf7cf9e7cf7c7cf5b7cf3a7cf187cef77ced67ceb67ce957ce747ce54,
        0x7ce337ce137cdf37cdd37cdb37cd937cd737cd537cd347cd147ccf57ccd57ccb,
        0x67cc977cc787cc597cc3a7cc1c7cbfd7cbde7cbc07cba17cb837cb657cb477cb,
        0x297cb0b7caed7cacf7cab27ca947ca777ca597ca3c7ca1f7ca027c9e57c9c87c,
        0x9ab7c98e7c9727c9557c9397c91c7c9007c8e47c8c77c8ab7c88f7c8737c8587,
        0xc83c7c8207c8057c7e97c7ce7c7b27c7977c77c7c7617c7467c72b7c7107c6f5,
        0x7c6da7c6c07c6a57c68b7c6707c6567c63c7c6227c6077c5ed7c5d37c5ba7c5a,
        0x07c5867c56c7c5537c5397c5207c5077c4ed7c4d47c4bb7c4a27c4897c4707c4,
        0x577c43e7c4267c40d7c3f47c3dc7c3c47c3ab7c3937c37b7c3637c34a7c3327c,
        0x31b7c3037c2eb7c2d37c2bb7c2a47c28c7c2757c25d7c2467c22f7c2187c2007,
        0xc1e97c1d27c1bb7c1a57c18e7c1777c1607c14a7c1337c11d7c1067c0f07c0da,
        0x7c0c37c0ad7c0977c0817c06b7c0557c03f7c0297c0147bffe7bfe87bfd37bfb,
        0xd7bfa87bf937bf7d7bf687bf537bf3e7bf297bf147beff7beea7bed57bec07be,
        0xab7be977be827be6e7be597be457be307be1c7be087bdf37bddf7bdcb7bdb77b,
        0xda37bd8f7bd7b7bd687bd547bd407bd2d7bd197bd057bcf27bcdf7bccb7bcb87,
        0xbca57bc917bc7e7bc6b7bc587bc457bc327bc1f7bc0c7bbfa7bbe77bbd47bbc2,
        0x7bbaf7bb9d7bb8a7bb787bb657bb537bb417bb2f7bb1d7bb0a7baf87bae67bad,
        0x57bac37bab17ba9f7ba8d7ba7c7ba6a7ba587ba477ba357ba247ba137ba017b9,
        0xf07b9df7b9ce7b9bc7b9ab7b99a7b9897b9787b9677b9577b9467b9357b9247b,
        0x9147b9037b8f37b8e27b8d27b8c17b8b17b8a17b8907b8807b8707b8607b8507,
        0xb8407b8307b8207b8107b8007b7f07b7e17b7d17b7c17b7b27b7a27b7937b783,
        0x7b7747b7647b7557b7467b7367b7277b7187b7097b6fa7b6eb7b6dc7b6cd7b6b,
        0xe7b6af7b6a17b6927b6837b6757b6667b6577b6497b63a7b62c7b61e7b60f7b6,
        0x017b5f37b5e47b5d67b5c87b5ba7b5ac7b59e7b5907b5827b5747b5677b5597b,
        0x54b7b53d7b5307b5227b5157b5077b4fa7b4ec7b4df7b4d17b4c47b4b77b4aa7,
        0xb49c7b48f7b4827b4757b4687b45b7b44e7b4417b4357b4287b41b7b40e7b402,
        0x7b3f57b3e87b3dc7b3cf7b3c37b3b67b3aa7b39e7b3917b3857b3797b36d7b36,
        0x17b3557b3497b33c7b3317b3257b3197b30d7b3017b2f57b2ea7b2de7b2d27b2,
        0xc77b2bb7b2af7b2a47b2997b28d7b2827b2767b26b7b2607b2557b24a7b23e7b,
        0x2337b2287b21d7b2127b2077b1fc7b1f27b1e77b1dc7b1d17b1c77b1bc7b1b17,
        0xb1a77b19c7b1927b1877b17d7b1727b1687b15e7b1547b1497b13f7b1357b12b,
        0x7b1217b1177b10d7b1037b0f97b0ef7b0e57b0db7b0d27b0c87b0be7b0b57b0a,
        0xb7b0a17b0987b08e7b0857b07c7b0727b0697b0607b0567b04d7b0447b03b7b0,
        0x327b0297b0207b0177b00e7b0057affc7aff37afea7afe17afd97afd07afc77a,
        0xfbf7afb67afae7afa57af9d7af947af8c7af847af7b7af737af6b7af637af5a7,
        0xaf527af4a7af427af3a7af327af2a7af227af1b7af137af0b7af037aefb7aef4,
        0x7aeec7aee57aedd7aed67aece7aec77aebf7aeb87aeb17aea97aea27ae9b7ae9,
        0x47ae8d7ae857ae7e7ae777ae707ae697ae637ae5c7ae557ae4e7ae477ae417ae,
        0x3a7ae337ae2d7ae267ae207ae197ae137ae0c7ae067adff7adf97adf37aded7a,
        0xde67ade07adda7add47adce7adc87adc27adbc7adb67adb07adab7ada57ad9f7,
        0xad997ad947ad8e7ad897ad837ad7e7ad787ad737ad6d7ad687ad637ad5d7ad58,
        0x7ad537ad4e7ad497ad437ad3e7ad397ad347ad2f7ad2b7ad267ad217ad1c7ad1,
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

private def grid := tile 203 250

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
        checkHeight grid (reachTick 203 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P250
