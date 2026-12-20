import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853fd853f5853e8853d5853bd8539f8537d8535585329852f8852c28528,
        0x78524885205851bd8517285122850cf850798501e84fc184f6184efe84e9784e,
        0x2f84dc384d5684ce684c7484c0184b8b84b1584a9c84a22849a78492b848ae84,
        0x82f847b184731846b08462f845ae8452c844aa84427843a5843228429f8421c8,
        0x419984116840948401183f8f83f0d83e8b83e0983d8883d0883c8783c0783b88,
        0x83b0983a8b83a0d8398f83912838968381a8379f83724836aa83631835b88354,
        0x0834c883452833db83366832f18327d832098319683124830b28304182fd082f,
        0x6182ef282e8382e1582da882d3c82cd082c6582bfa82b9082b2782abe82a5782,
        0x9ef8298882922828bd82858827f3827908272d826ca8266882607825a6825468,
        0x24e68248782429823cb8236e82311822b482259821fe821a382149820ef82096,
        0x8203e81fe681f8e81f3781ee181e8b81e3581de081d8b81d3781ce481c9181c3,
        0xe81bec81b9a81b4981af881aa781a5781a08819b98196a8191c818ce81881818,
        0x34817e78179b8175081704816b98166f81625815db815928154981500814b881,
        0x47081428813e18139b813548130e812c9812838123e811fa811b5811718112e8,
        0x10ea810a8810658102380fe180f9f80f5e80f1d80edc80e9c80e5c80e1c80ddc,
        0x80d9d80d5e80d2080ce180ca380c6680c2880beb80bae80b7280b3680afa80ab,
        0xe80a8280a4780a0c809d2809978095d80923808ea808b0808778083e80806807,
        0xcd807958075d80726806ee806b7806808064a80613805dd805a7805718053c80,
        0x507804d28049d804688043480400803cc803988036480331802fe802cb802988,
        0x02668023480202801d08019e8016d8013b8010a800d9800a9800788004880018,
        0x7ffe87ffb87ff897ff597ff2a7fefb7fecc7fe9e7fe6f7fe417fe137fde57fdb,
        0x77fd8a7fd5c7fd2f7fd027fcd57fca87fc7c7fc4f7fc237fbf77fbcb7fba07fb,
        0x747fb497fb1d7faf27fac77fa9d7fa727fa487fa1d7f9f37f9c97f99f7f9767f,
        0x94c7f9237f8f97f8d07f8a77f87f7f8567f82d7f8057f7dd7f7b57f78d7f7657,
        0xf73d7f7167f6ee7f6c77f6a07f6797f6527f62c7f6057f5df7f5b87f5927f56c,
        0x7f5467f5207f4fb7f4d57f4b07f48a7f4657f4407f41b7f3f67f3d27f3ad7f38,
        0x97f3657f3407f31c7f2f87f2d57f2b17f28d7f26a7f2477f2237f2007f1dd7f1,
        0xba7f1977f1757f1527f1307f10e7f0eb7f0c97f0a77f0857f0647f0427f0207e,
        0xfff7efde7efbc7ef9b7ef7a7ef597ef387ef187eef77eed77eeb67ee967ee767,
        0xee567ee357ee167edf67edd67edb67ed977ed787ed587ed397ed1a7ecfb7ecdc,
        0x7ecbd7ec9e7ec807ec617ec437ec247ec067ebe87ebca7ebac7eb8e7eb707eb5,
        0x27eb357eb177eafa7eadc7eabf7eaa27ea857ea687ea4b7ea2e7ea117e9f57e9,
        0xd87e9bc7e99f7e9837e9677e94a7e92e7e9127e8f67e8db7e8bf7e8a37e8887e,
        0x86c7e8517e8357e81a7e7ff7e7e47e7c97e7ae7e7937e7787e75d7e7437e7287,
        0xe70e7e6f37e6d97e6bf7e6a57e68b7e6717e6577e63d7e6237e6097e5f07e5d6,
        0x7e5bd7e5a37e58a7e5707e5577e53e7e5257e50c7e4f37e4da7e4c27e4a97e49,
        0x07e4787e45f7e4477e42e7e4167e3fe7e3e67e3ce7e3b67e39e7e3867e36e7e3,
        0x567e33f7e3277e3107e2f87e2e17e2c97e2b27e29b7e2847e26d7e2567e23f7e,
        0x2287e2117e1fa7e1e47e1cd7e1b67e1a07e1897e1737e15d7e1477e1307e11a7,
        0xe1047e0ee7e0d87e0c27e0ad7e0977e0817e06c7e0567e0407e02b7e0167e000,
        0x7dfeb7dfd67dfc17dfac7df977df827df6d7df587df437df2e7df1a7df057def,
        0x07dedc7dec77deb37de9f7de8a7de767de627de4e7de3a7de267de127ddfe7dd,
        0xea7ddd67ddc37ddaf7dd9b7dd887dd747dd617dd4e7dd3a7dd277dd147dd017d,
        0xced7dcda7dcc77dcb47dca17dc8f7dc7c7dc697dc567dc447dc317dc1f7dc0c7,
        0xdbfa7dbe77dbd57dbc37dbb07db9e7db8c7db7a7db687db567db447db327db20,
        0x7db0f7dafd7daeb7dada7dac87dab67daa57da947da827da717da607da4e7da3,
        0xd7da2c7da1b7da0a7d9f97d9e87d9d77d9c67d9b57d9a57d9947d9837d9737d9,
        0x627d9527d9417d9317d9207d9107d9007d8f07d8df7d8cf7d8bf7d8af7d89f7d,
        0x88f7d87f7d86f7d8607d8507d8407d8307d8217d8117d8027d7f27d7e37d7d37,
        0xd7c47d7b57d7a57d7967d7877d7787d7697d75a7d74b7d73c7d72d7d71e7d70f,
        0x7d7007d6f27d6e37d6d47d6c67d6b77d6a97d69a7d68c7d67d7d66f7d6617d65,
        0x27d6447d6367d6287d61a7d60c7d5fe7d5f07d5e27d5d47d5c67d5b87d5ab7d5,
        0x9d7d58f7d5827d5747d5667d5597d54c7d53e7d5317d5237d5167d5097d4fc7d,
        0x4ee7d4e17d4d47d4c77d4ba7d4ad7d4a07d4937d4877d47a7d46d7d4607d4547,
        0xd4477d43a7d42e7d4217d4157d4087d3fc7d3f07d3e37d3d77d3cb7d3bf7d3b2,
        0x7d3a67d39a7d38e7d3827d3767d36a7d35e7d3537d3477d33b7d32f7d3247d31,
        0x87d30c7d3017d2f57d2ea7d2de7d2d37d2c87d2bc7d2b17d2a67d29a7d28f7d2,
        0x847d2797d26e7d2637d2587d24d7d2427d2377d22c7d2227d2177d20c7d2017d,
        0x1f77d1ec7d1e27d1d77d1cd7d1c27d1b87d1ad7d1a37d1997d18e7d1847d17a7,
        0xd1707d1667d15c7d1527d1487d13e7d1347d12a7d1207d1167d10c7d1037d0f9,
        0x7d0ef7d0e67d0dc7d0d27d0c97d0bf7d0b67d0ad7d0a37d09a7d0917d0877d07,
        0xe7d0757d06c7d0637d05a7d0517d0487d03f7d0367d02d7d0247d01b7d0127d0,
        0x0a7d0017cff87cff07cfe77cfde7cfd67cfcd7cfc57cfbd7cfb47cfac7cfa47c,
        0xf9b7cf937cf8b7cf837cf7b7cf727cf6a7cf627cf5a7cf527cf4b7cf437cf3b7,
        0xcf337cf2b7cf247cf1c7cf147cf0d7cf057cefd7cef67ceee7cee77cee07ced8,
        0x7ced17ceca7cec27cebb7ceb47cead7cea67ce9f7ce987ce917ce8a7ce837ce7,
        0xc7ce757ce6e7ce677ce617ce5a7ce537ce4d7ce467ce3f7ce397ce327ce2c7ce,
        0x267ce1f7ce197ce137ce0c7ce067ce007cdfa7cdf37cded7cde77cde17cddb7c,
        0xdd57cdcf7cdca7cdc47cdbe7cdb87cdb27cdad7cda77cda17cd9c7cd967cd917,
        0xcd8b7cd867cd807cd7b7cd767cd707cd6b7cd667cd617cd5c7cd567cd517cd4c,
        0x7cd477cd427cd3d7cd397cd347cd2f7cd2a7cd257cd217cd1c7cd177cd137cd0,
        0xe7cd0a7cd057cd017ccfc7ccf87ccf47ccef7cceb7cce77cce37ccde7ccda7cc,
        0xd67ccd27ccce7ccca7ccc67ccc27ccbe7ccbb7ccb77ccb37ccaf7ccac7cca87c,
        0xca47cca17cc9d7cc9a7cc967cc937cc907cc8c7cc897cc867cc837cc7f7cc7c7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc677cc647cc627cc5f7cc5c7cc597cc57,
        0x7cc547cc527cc4f7cc4d7cc4a7cc487cc457cc437cc417cc3f7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc267cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853ff853f9853ee853de853c9853ae8538e853698533f85310852dd852a48526,
        0x885227851e1851978514a850f9850a48504b84ff084f9184f2f84eca84e6384d,
        0xf984d8c84d1e84cad84c3a84bc684b5084ad884a5f849e484969848ec8486e84,
        0x7f084770846f08466f845ee8456d844ea84468843e584363842e08425d841da8,
        0x4157840d58405283fd083f4d83ecb83e4a83dc983d4883cc783c4783bc783b48,
        0x83ac983a4b839ce83950838d483858837dc83761836e78366d835f48357c8350,
        0x48348d83416833a08332b832b683243831cf8315c830ea830798300882f9882f,
        0x2982eba82e4c82ddf82d7282d0682c9a82c2f82bc582b5c82af382a8a82a2382,
        0x9bb82955828ef8288a82825827c18275e826fb8269982637825d682576825168,
        0x24b782458823fa8239c8233f822e2822868222b821d0821768211c820c38206a,
        0x8201281fba81f6281f0c81eb581e6081e0a81db681d6181d0d81cba81c6781c1,
        0x581bc381b7181b2081ad081a7f81a30819e08199181943818f5818a78185a818,
        0x0e817c1817758172a816df816948164a81600815b68156d81524814dc8149481,
        0x44c81405813be8137781331812eb812a6812618121c811d7811938114f8110c8,
        0x10c981086810448100280fc080f7e80f3d80efc80ebc80e7c80e3c80dfc80dbd,
        0x80d7e80d3f80d0180cc280c8580c4780c0a80bcd80b9080b5480b1880adc80aa,
        0x080a6580a2a809ef809b48097a8094080906808cd808948085b80822807ea807,
        0xb180779807428070a806d38069c806658062f805f8805c28058c805578052180,
        0x4ec804b7804828044e8041a803e6803b28037e8034b80317802e4802b28027f8,
        0x024d8021b801e9801b7801858015480123800f2800c180090800608003080000,
        0x7ffd07ffa07ff717ff427ff127fee47feb57fe867fe587fe2a7fdfc7fdce7fda,
        0x07fd737fd467fd187fceb7fcbf7fc927fc667fc397fc0d7fbe17fbb57fb8a7fb,
        0x5e7fb337fb087fadd7fab27fa877fa5d7fa327fa087f9de7f9b47f98a7f9617f,
        0x9377f90e7f8e57f8bc7f8937f86a7f8427f8197f7f17f7c97f7a17f7797f7517,
        0xf72a7f7027f6db7f6b47f68d7f6667f63f7f6187f5f27f5cb7f5a57f57f7f559,
        0x7f5337f50d7f4e87f4c27f49d7f4787f4537f42e7f4097f3e47f3c07f39b7f37,
        0x77f3527f32e7f30a7f2e67f2c37f29f7f27c7f2587f2357f2127f1ef7f1cc7f1,
        0xa97f1867f1647f1417f11f7f0fc7f0da7f0b87f0967f0747f0537f0317f0107e,
        0xfee7efcd7efac7ef8b7ef6a7ef497ef287ef077eee77eec67eea67ee867ee667,
        0xee457ee267ee067ede67edc67eda77ed877ed687ed497ed297ed0a7eceb7eccd,
        0x7ecae7ec8f7ec707ec527ec347ec157ebf77ebd97ebbb7eb9d7eb7f7eb617eb4,
        0x47eb267eb087eaeb7eace7eab07ea937ea767ea597ea3c7ea207ea037e9e67e9,
        0xca7e9ad7e9917e9757e9587e93c7e9207e9047e8e87e8cd7e8b17e8957e87a7e,
        0x85e7e8437e8287e80c7e7f17e7d67e7bb7e7a07e7867e76b7e7507e7367e71b7,
        0xe7017e6e67e6cc7e6b27e6987e67e7e6647e64a7e6307e6167e5fc7e5e37e5c9,
        0x7e5b07e5967e57d7e5647e54b7e5327e5197e5007e4e77e4ce7e4b57e49d7e48,
        0x47e46b7e4537e43b7e4227e40a7e3f27e3da7e3c27e3aa7e3927e37a7e3627e3,
        0x4b7e3337e31b7e3047e2ec7e2d57e2be7e2a67e28f7e2787e2617e24a7e2337e,
        0x21c7e2067e1ef7e1d87e1c27e1ab7e1957e17e7e1687e1527e13b7e1257e10f7,
        0xe0f97e0e37e0cd7e0b77e0a27e08c7e0767e0617e04b7e0367e0207e00b7dff6,
        0x7dfe07dfcb7dfb67dfa17df8c7df777df627df4d7df397df247df0f7defb7dee,
        0x67ded27debd7dea97de957de807de6c7de587de447de307de1c7de087ddf47dd,
        0xe07ddcd7ddb97dda57dd927dd7e7dd6b7dd577dd447dd317dd1d7dd0a7dcf77d,
        0xce47dcd17dcbe7dcab7dc987dc857dc727dc607dc4d7dc3a7dc287dc157dc037,
        0xdbf07dbde7dbcc7dbb97dba77db957db837db717db5f7db4d7db3b7db297db17,
        0x7db067daf47dae27dad17dabf7daae7da9c7da8b7da797da687da577da467da3,
        0x57da237da127da017d9f07d9e07d9cf7d9be7d9ad7d99c7d98c7d97b7d96a7d9,
        0x5a7d9497d9397d9297d9187d9087d8f87d8e77d8d77d8c77d8b77d8a77d8977d,
        0x8877d8777d8687d8587d8487d8387d8297d8197d8097d7fa7d7ea7d7db7d7cc7,
        0xd7bc7d7ad7d79e7d78f7d77f7d7707d7617d7527d7437d7347d7257d7177d708,
        0x7d6f97d6ea7d6dc7d6cd7d6be7d6b07d6a17d6937d6857d6767d6687d65a7d64,
        0xb7d63d7d62f7d6217d6137d6057d5f77d5e97d5db7d5cd7d5bf7d5b17d5a47d5,
        0x967d5887d57b7d56d7d5607d5527d5457d5377d52a7d51d7d50f7d5027d4f57d,
        0x4e87d4db7d4ce7d4c17d4b47d4a77d49a7d48d7d4807d4737d4677d45a7d44d7,
        0xd4417d4347d4287d41b7d40f7d4027d3f67d3e97d3dd7d3d17d3c57d3b97d3ac,
        0x7d3a07d3947d3887d37c7d3707d3647d3597d34d7d3417d3357d3297d31e7d31,
        0x27d3077d2fb7d2f07d2e47d2d97d2cd7d2c27d2b77d2ab7d2a07d2957d28a7d2,
        0x7f7d2737d2687d25d7d2527d2487d23d7d2327d2277d21c7d2117d2077d1fc7d,
        0x1f17d1e77d1dc7d1d27d1c77d1bd7d1b37d1a87d19e7d1947d1897d17f7d1757,
        0xd16b7d1617d1577d14d7d1437d1397d12f7d1257d11b7d1117d1077d0fe7d0f4,
        0x7d0ea7d0e17d0d77d0ce7d0c47d0bb7d0b17d0a87d09f7d0957d08c7d0837d07,
        0xa7d0707d0677d05e7d0557d04c7d0437d03a7d0317d0287d0207d0177d00e7d0,
        0x057cffd7cff47cfeb7cfe37cfda7cfd27cfc97cfc17cfb87cfb07cfa87cf9f7c,
        0xf977cf8f7cf877cf7f7cf767cf6e7cf667cf5e7cf567cf4e7cf477cf3f7cf377,
        0xcf2f7cf277cf207cf187cf107cf097cf017cefa7cef27ceeb7cee37cedc7ced5,
        0x7cecd7cec67cebf7ceb87ceb07cea97cea27ce9b7ce947ce8d7ce867ce7f7ce7,
        0x87ce727ce6b7ce647ce5d7ce577ce507ce497ce437ce3c7ce367ce2f7ce297ce,
        0x227ce1c7ce167ce0f7ce097ce037cdfd7cdf77cdf07cdea7cde47cdde7cdd87c,
        0xdd27cdcd7cdc77cdc17cdbb7cdb57cdb07cdaa7cda47cd9f7cd997cd947cd8e7,
        0xcd897cd837cd7e7cd787cd737cd6e7cd697cd637cd5e7cd597cd547cd4f7cd4a,
        0x7cd457cd407cd3b7cd367cd317cd2c7cd287cd237cd1e7cd1a7cd157cd107cd0,
        0xc7cd077cd037ccfe7ccfa7ccf67ccf17cced7cce97cce57cce07ccdc7ccd87cc,
        0xd47ccd07cccc7ccc87ccc47ccc07ccbd7ccb97ccb57ccb17ccae7ccaa7cca67c,
        0xca37cc9f7cc9c7cc987cc957cc917cc8e7cc8b7cc877cc847cc817cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc607cc5e7cc5b7cc587cc56,
        0x7cc537cc507cc4e7cc4b7cc497cc477cc447cc427cc407cc3d7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc177cc167cc157cc137cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 245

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
        checkHeight grid (reachTick 211 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P245
