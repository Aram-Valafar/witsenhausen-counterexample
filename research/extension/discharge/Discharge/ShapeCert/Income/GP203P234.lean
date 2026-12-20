import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P234

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000827fe827fa827f2827e8827da827ca827b6827a0827878276b8274c8272,
        0xb82706826df826b68268a8265b8262a825f7825c1825898254f82513824d5824,
        0x94824528240e823c88238082337822ec8229f8225182202821b18215f8210b82,
        0x0b7820618200a81fb381f5a81f0081ea681e4a81dee81d9281d3481cd681c778,
        0x1c1881bb981b5981af881a9781a36819d48197381911818ae8184c817e981787,
        0x81724816c18165e815fb8159881535814d3814708140d813aa81348812e58128,
        0x381221811bf8115d810fc8109a8103980fd980f7880f1780eb780e5780df880d,
        0x9880d3980cdb80c7c80c1e80bc080b6380b0680aa980a4c809f0809948093980,
        0x8de8088380828807ce807758071b806c28066a80611805b9805628050b804b48,
        0x045d80407803b18035c80307802b28025e8020a801b78016480111800be8006c,
        0x8001b7ffc97ff787ff287fed87fe887fe387fde97fd9a7fd4c7fcfe7fcb07fc6,
        0x27fc157fbc97fb7c7fb307fae47fa997fa4e7fa037f9b97f96f7f9257f8dc7f8,
        0x937f84a7f8027f7ba7f7727f72b7f6e47f69d7f6577f6107f5cb7f5857f5407f,
        0x4fb7f4b67f4727f42e7f3ea7f3a77f3647f3217f2df7f29c7f25a7f2197f1d77,
        0xf1967f1557f1157f0d57f0957f0557f0167efd67ef987ef597ef1b7eedd7ee9f,
        0x7ee617ee247ede77edaa7ed6e7ed317ecf57ecba7ec7e7ec437ec087ebcd7eb9,
        0x27eb587eb1e7eae47eaab7ea717ea387e9ff7e9c77e98e7e9567e91e7e8e67e8,
        0xaf7e8777e8407e8097e7d37e79c7e7667e7307e6fa7e6c57e68f7e65a7e6257e,
        0x5f07e5bc7e5887e5537e5207e4ec7e4b87e4857e4527e41f7e3ec7e3ba7e3877,
        0xe3557e3237e2f17e2c07e28e7e25d7e22c7e1fb7e1ca7e19a7e16a7e13a7e10a,
        0x7e0da7e0aa7e07b7e04b7e01c7dfed7dfbf7df907df627df347df057ded87dea,
        0xa7de7c7de4f7de227ddf57ddc87dd9b7dd6e7dd427dd157dce97dcbd7dc927dc,
        0x667dc3a7dc0f7dbe47dbb97db8e7db637db387db0e7dae47dab97da8f7da667d,
        0xa3c7da127d9e97d9bf7d9967d96d7d9447d91c7d8f37d8ca7d8a27d87a7d8527,
        0xd82a7d8027d7da7d7b37d78b7d7647d73d7d7167d6ef7d6c87d6a27d67b7d655,
        0x7d62e7d6087d5e27d5bc7d5977d5717d54c7d5267d5017d4dc7d4b77d4927d46,
        0xd7d4487d4247d3ff7d3db7d3b77d3937d36f7d34b7d3277d3037d2e07d2bc7d2,
        0x997d2767d2537d2307d20d7d1ea7d1c87d1a57d1837d1607d13e7d11c7d0fa7d,
        0x0d87d0b67d0957d0737d0517d0307d00f7cfee7cfcd7cfac7cf8b7cf6a7cf497,
        0xcf297cf087cee87cec87cea77ce877ce677ce477ce287ce087cde87cdc97cda9,
        0x7cd8a7cd6b7cd4c7cd2d7cd0e7ccef7ccd07ccb17cc937cc747cc567cc387cc1,
        0x97cbfb7cbdd7cbbf7cba17cb847cb667cb487cb2b7cb0d7caf07cad37cab57ca,
        0x987ca7b7ca5e7ca427ca257ca087c9ec7c9cf7c9b37c9967c97a7c95e7c9427c,
        0x9267c90a7c8ee7c8d27c8b67c89b7c87f7c8647c8497c82d7c8127c7f77c7dc7,
        0xc7c17c7a67c78b7c7707c7567c73b7c7207c7067c6ec7c6d17c6b77c69d7c683,
        0x7c6697c64f7c6357c61b7c6017c5e87c5ce7c5b57c59b7c5827c5697c54f7c53,
        0x67c51d7c5047c4eb7c4d27c4ba7c4a17c4887c4707c4577c43f7c4267c40e7c3,
        0xf67c3de7c3c57c3ad7c3957c37d7c3667c34e7c3367c31e7c3077c2ef7c2d87c,
        0x2c17c2a97c2927c27b7c2647c24d7c2367c21f7c2087c1f17c1da7c1c47c1ad7,
        0xc1967c1807c1697c1537c13d7c1267c1107c0fa7c0e47c0ce7c0b87c0a27c08c,
        0x7c0777c0617c04b7c0367c0207c00b7bff57bfe07bfcb7bfb57bfa07bf8b7bf7,
        0x67bf617bf4c7bf377bf227bf0e7bef97bee47bed07bebb7bea77be927be7e7be,
        0x6a7be557be417be2d7be197be057bdf17bddd7bdc97bdb57bda27bd8e7bd7a7b,
        0xd677bd537bd407bd2c7bd197bd057bcf27bcdf7bccc7bcb97bca67bc937bc807,
        0xbc6d7bc5a7bc477bc347bc227bc0f7bbfc7bbea7bbd77bbc57bbb37bba07bb8e,
        0x7bb7c7bb6a7bb577bb457bb337bb217bb0f7bafe7baec7bada7bac87bab77baa,
        0x57ba937ba827ba707ba5f7ba4e7ba3c7ba2b7ba1a7ba087b9f77b9e67b9d57b9,
        0xc47b9b37b9a27b9927b9817b9707b95f7b94f7b93e7b92d7b91d7b90c7b8fc7b,
        0x8ec7b8db7b8cb7b8bb7b8ab7b89b7b88a7b87a7b86a7b85a7b84b7b83b7b82b7,
        0xb81b7b80b7b7fc7b7ec7b7dc7b7cd7b7bd7b7ae7b79f7b78f7b7807b7717b761,
        0x7b7527b7437b7347b7257b7167b7077b6f87b6e97b6da7b6cc7b6bd7b6ae7b69,
        0xf7b6917b6827b6747b6657b6577b6487b63a7b62c7b61e7b60f7b6017b5f37b5,
        0xe57b5d77b5c97b5bb7b5ad7b59f7b5917b5847b5767b5687b55a7b54d7b53f7b,
        0x5327b5247b5177b5097b4fc7b4ef7b4e17b4d47b4c77b4ba7b4ad7b4a07b4927,
        0xb4857b4797b46c7b45f7b4527b4457b4387b42c7b41f7b4127b4067b3f97b3ed,
        0x7b3e07b3d47b3c77b3bb7b3af7b3a37b3967b38a7b37e7b3727b3667b35a7b34,
        0xe7b3427b3367b32a7b31e7b3137b3077b2fb7b2ef7b2e47b2d87b2cd7b2c17b2,
        0xb67b2aa7b29f7b2947b2887b27d7b2727b2677b25c7b2507b2457b23a7b22f7b,
        0x2247b2197b20f7b2047b1f97b1ee7b1e37b1d97b1ce7b1c47b1b97b1ae7b1a47,
        0xb19a7b18f7b1857b17a7b1707b1667b15c7b1517b1477b13d7b1337b1297b11f,
        0x7b1157b10b7b1017b0f87b0ee7b0e47b0da7b0d17b0c77b0bd7b0b47b0aa7b0a,
        0x17b0977b08e7b0847b07b7b0727b0697b05f7b0567b04d7b0447b03b7b0327b0,
        0x297b0207b0177b00e7b0057affc7aff47afeb7afe27afd97afd17afc87afc07a,
        0xfb77afaf7afa67af9e7af957af8d7af857af7d7af747af6c7af647af5c7af547,
        0xaf4c7af447af3c7af347af2c7af247af1c7af157af0d7af057aefe7aef67aeee,
        0x7aee77aedf7aed87aed07aec97aec27aeba7aeb37aeac7aea57ae9d7ae967ae8,
        0xf7ae887ae817ae7a7ae737ae6c7ae657ae5f7ae587ae517ae4a7ae447ae3d7ae,
        0x367ae307ae297ae237ae1c7ae167ae0f7ae097ae037adfc7adf67adf07adea7a,
        0xde47adde7add87add17adcc7adc67adc07adba7adb47adae7ada87ada37ad9d7,
        0xad977ad927ad8c7ad877ad817ad7c7ad767ad717ad6c7ad667ad617ad5c7ad57,
        0x7ad517ad4c7ad477ad427ad3d7ad387ad337ad2e7ad297ad257ad207ad1b7ad1,
        0x67ad127ad0d7ad097ad047acff7acfb7acf77acf27acee7ace97ace57ace17ac,
        0xdd7acd97acd47acd07accc7acc87acc47acc07acbc7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac987ac947ac917ac8d7ac8a7ac877ac837ac807,
        0xac7d7ac7a7ac777ac737ac707ac6d7ac6a7ac687ac657ac627ac5f7ac5c7ac5a,
        0x7ac577ac547ac527ac4f7ac4c7ac4a7ac487ac457ac437ac407ac3e7ac3c7ac3,
        0xa7ac387ac357ac337ac317ac2f7ac2d7ac2b7ac297ac287ac267ac247ac227ac,
        0x217ac1f7ac1d7ac1c7ac1a7ac197ac177ac167ac157ac137ac127ac117ac107a,
        0xc0f7ac0e7ac0c7ac0b7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x827ff827fc827f6827ed827e1827d2827c0827ab82793827798275b8273b8271,
        0x8826f3826cb826a0826738264382611825dc825a58256c82531824f4824b4824,
        0x7382430823eb823a48235b82311822c58227882229821d98218882135820e182,
        0x08c8203681fde81f8681f2d81ed381e7881e1c81dc081d6381d0581ca781c488,
        0x1be881b8981b2881ac881a6681a05819a381942818df8187d8181b817b881755,
        0x816f2816908162d815ca8156781504814a18143e813dc8137981316812b48125,
        0x2811f08118e8112c810cb8106a8100980fa880f4780ee780e8780e2780dc880d,
        0x6980d0a80cab80c4d80bef80b9180b3480ad780a7a80a1e809c2809668090b80,
        0x8b080855807fb807a180748806ef806968063d805e58058d80536804df804888,
        0x0432803dc8038780331802dd8028880234801e08018d8013a800e88009580043,
        0x7fff27ffa17ff507ff007feaf7fe607fe107fdc17fd737fd247fcd77fc897fc3,
        0xc7fbef7fba27fb567fb0a7fabf7fa737fa297f9de7f9947f94a7f9017f8b77f8,
        0x6f7f8267f7de7f7967f74e7f7077f6c07f67a7f6337f5ed7f5a87f5627f51d7f,
        0x4d97f4947f4507f40c7f3c97f3857f3427f3007f2bd7f27b7f2397f1f87f1b77,
        0xf1767f1357f0f57f0b57f0757f0357eff67efb77ef787ef3a7eefc7eebe7ee80,
        0x7ee427ee057edc87ed8c7ed4f7ed137ecd77ec9c7ec607ec257ebea7ebb07eb7,
        0x57eb3b7eb017eac77ea8e7ea557ea1c7e9e37e9aa7e9727e93a7e9027e8ca7e8,
        0x937e85c7e8257e7ee7e7b77e7817e74b7e7157e6df7e6aa7e6757e6407e60b7e,
        0x5d67e5a27e56e7e5397e5067e4d27e49f7e46b7e4387e4057e3d37e3a07e36e7,
        0xe33c7e30a7e2d87e2a77e2767e2457e2147e1e37e1b27e1827e1527e1227e0f2,
        0x7e0c27e0927e0637e0347e0057dfd67dfa77df797df4b7df1c7deee7dec17de9,
        0x37de667de387de0b7ddde7ddb17dd847dd587dd2c7dcff7dcd37dca77dc7c7dc,
        0x507dc257dbf97dbce7dba37db787db4e7db237daf97dacf7daa47da7a7da517d,
        0xa277d9fd7d9d47d9ab7d9827d9597d9307d9077d8df7d8b67d88e7d8667d83e7,
        0xd8167d7ee7d7c77d79f7d7787d7517d7297d7027d6dc7d6b57d68e7d6687d642,
        0x7d61b7d5f57d5cf7d5aa7d5847d55e7d5397d5137d4ee7d4c97d4a47d47f7d45,
        0xb7d4367d4117d3ed7d3c97d3a57d3817d35d7d3397d3157d2f27d2ce7d2ab7d2,
        0x877d2647d2417d21e7d1fc7d1d97d1b67d1947d1717d14f7d12d7d10b7d0e97d,
        0x0c77d0a57d0847d0627d0417d01f7cffe7cfdd7cfbc7cf9b7cf7a7cf5a7cf397,
        0xcf187cef87ced87ceb77ce977ce777ce577ce377ce187cdf87cdd87cdb97cd9a,
        0x7cd7a7cd5b7cd3c7cd1d7ccfe7ccdf7ccc17cca27cc837cc657cc477cc287cc0,
        0xa7cbec7cbce7cbb07cb927cb757cb577cb397cb1c7caff7cae17cac47caa77ca,
        0x8a7ca6d7ca507ca337ca167c9fa7c9dd7c9c17c9a47c9887c96c7c9507c9347c,
        0x9187c8fc7c8e07c8c47c8a97c88d7c8727c8567c83b7c8207c8047c7e97c7ce7,
        0xc7b37c7987c77e7c7637c7487c72e7c7137c6f97c6de7c6c47c6aa7c6907c676,
        0x7c65c7c6427c6287c60e7c5f57c5db7c5c17c5a87c58f7c5757c55c7c5437c52,
        0xa7c5117c4f87c4df7c4c67c4ad7c4957c47c7c4637c44b7c4327c41a7c4027c3,
        0xea7c3d17c3b97c3a17c3897c3727c35a7c3427c32a7c3137c2fb7c2e47c2cc7c,
        0x2b57c29e7c2867c26f7c2587c2417c22a7c2137c1fc7c1e67c1cf7c1b87c1a27,
        0xc18b7c1757c15e7c1487c1327c11b7c1057c0ef7c0d97c0c37c0ad7c0977c082,
        0x7c06c7c0567c0417c02b7c0157c0007bfeb7bfd57bfc07bfab7bf967bf817bf6,
        0xc7bf577bf427bf2d7bf187bf037beef7beda7bec57beb17be9d7be887be747be,
        0x5f7be4b7be377be237be0f7bdfb7bde77bdd37bdbf7bdab7bd987bd847bd707b,
        0xd5d7bd497bd367bd227bd0f7bcfc7bce97bcd57bcc27bcaf7bc9c7bc897bc767,
        0xbc637bc507bc3e7bc2b7bc187bc067bbf37bbe17bbce7bbbc7bba97bb977bb85,
        0x7bb737bb607bb4e7bb3c7bb2a7bb187bb067baf57bae37bad17babf7baae7ba9,
        0xc7ba8b7ba797ba687ba567ba457ba347ba227ba117ba007b9ef7b9de7b9cd7b9,
        0xbc7b9ab7b99a7b9897b9787b9687b9577b9467b9367b9257b9157b9047b8f47b,
        0x8e47b8d37b8c37b8b37b8a37b8927b8827b8727b8627b8527b8437b8337b8237,
        0xb8137b8037b7f47b7e47b7d57b7c57b7b67b7a67b7977b7887b7787b7697b75a,
        0x7b74b7b73b7b72c7b71d7b70e7b6ff7b6f17b6e27b6d37b6c47b6b57b6a77b69,
        0x87b68a7b67b7b66d7b65e7b6507b6417b6337b6257b6167b6087b5fa7b5ec7b5,
        0xde7b5d07b5c27b5b47b5a67b5987b58a7b57d7b56f7b5617b5547b5467b5387b,
        0x52b7b51d7b5107b5037b4f57b4e87b4db7b4cd7b4c07b4b37b4a67b4997b48c7,
        0xb47f7b4727b4657b4587b44c7b43f7b4327b4257b4197b40c7b4007b3f37b3e7,
        0x7b3da7b3ce7b3c17b3b57b3a97b39c7b3907b3847b3787b36c7b3607b3547b34,
        0x87b33c7b3307b3247b3187b30d7b3017b2f57b2ea7b2de7b2d37b2c77b2bc7b2,
        0xb07b2a57b2997b28e7b2837b2777b26c7b2617b2567b24b7b2407b2357b22a7b,
        0x21f7b2147b2097b1fe7b1f47b1e97b1de7b1d37b1c97b1be7b1b47b1a97b19f7,
        0xb1947b18a7b1807b1757b16b7b1617b1577b14c7b1427b1387b12e7b1247b11a,
        0x7b1107b1067b0fc7b0f37b0e97b0df7b0d57b0cc7b0c27b0b97b0af7b0a57b09,
        0xc7b0937b0897b0807b0767b06d7b0647b05b7b0527b0487b03f7b0367b02d7b0,
        0x247b01b7b0127b00a7b0017aff87afef7afe67afde7afd57afcc7afc47afbb7a,
        0xfb37afaa7afa27af9a7af917af897af817af787af707af687af607af587af507,
        0xaf487af407af387af307af287af207af197af117af097af017aefa7aef27aeeb,
        0x7aee37aedc7aed47aecd7aec57aebe7aeb77aeaf7aea87aea17ae9a7ae937ae8,
        0xc7ae857ae7e7ae777ae707ae697ae627ae5b7ae547ae4e7ae477ae407ae3a7ae,
        0x337ae2c7ae267ae1f7ae197ae137ae0c7ae067ae007adf97adf37aded7ade77a,
        0xde17addb7add57adce7adc97adc37adbd7adb77adb17adab7ada67ada07ad9a7,
        0xad957ad8f7ad897ad847ad7e7ad797ad747ad6e7ad697ad647ad5e7ad597ad54,
        0x7ad4f7ad4a7ad457ad407ad3b7ad367ad317ad2c7ad277ad227ad1e7ad197ad1,
        0x47ad0f7ad0b7ad067ad027acfd7acf97acf47acf07acec7ace77ace37acdf7ac,
        0xdb7acd77acd27acce7acca7acc67acc27acbe7acbb7acb77acb37acaf7acab7a,
        0xca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8c7ac887ac857ac827ac7e7,
        0xac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5e7ac5b7ac58,
        0x7ac557ac537ac507ac4e7ac4b7ac497ac467ac447ac427ac3f7ac3d7ac3b7ac3,
        0x97ac367ac347ac327ac307ac2e7ac2c7ac2a7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac157ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 234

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
        checkHeight grid (reachTick 203 234) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 234 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 234 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P234
