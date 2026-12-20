import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P124

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066fff66ffd66ff966ff366feb66fe266fd766fcb66fbd66fae66f9d66f8,
        0xa66f7666f6066f4866f2f66f1566ef966edb66ebc66e9b66e7966e5666e3166e,
        0x0b66de366dba66d8f66d6366d3666d0866cd866ca766c7466c4166c0c66bd666,
        0xb9e66b6666b2c66af266ab666a7966a3b669fb669bb6697a66938668f5668b06,
        0x686b66825667de667966674e66704666b96666e66622665d56658866539664ea,
        0x6649a6644a663f9663a76635466301662ad6625966204661af6615966102660a,
        0xb6605465ffc65fa365f4a65ef165e9765e3d65de265d8765d2c65cd065c7465c,
        0x1865bbb65b5e65b0165aa365a45659e7659896592a658cb6586c6580d657ad65,
        0x74e656ee6568e6562e655ce6556d6550d654ac6544b653ea6538965328652c76,
        0x526665204651a365142650e06507f6501d64fbc64f5a64ef964e9764e3564dd4,
        0x64d7264d1164caf64c4e64bec64b8b64b2a64ac864a6764a06649a464943648e,
        0x26488164821647c06475f646fe6469e6463d645dd6457d6451d644bd6445d643,
        0xfd6439d6433e642de6427f64220641c16416264103640a46404663fe763f8963,
        0xf2b63ecd63e6f63e1163db463d5763cf963c9c63c3f63be363b8663b2a63acd6,
        0x3a7163a16639ba6395e63903638a86384d637f2637976373c636e2636886362e,
        0x635d46357a63521634c86346e63416633bd633646330c632b46325c63204631a,
        0xc63155630fd630a66304f62ff962fa262f4c62ef662ea062e4a62df462d9f62d,
        0x4a62cf562ca062c4b62bf762ba262b4e62afa62aa762a5362a00629ad6295a62,
        0x907628b46286262810627be6276c6271a626c96267762626625d562585625346,
        0x24e46249462444623f4623a46235562306622b76226862219621cb6217c6212e,
        0x620e0620926204561ff761faa61f5d61f1061ec461e7761e2b61ddf61d9361d4,
        0x761cfb61cb061c6561c1a61bcf61b8461b3a61aef61aa561a5b61a11619c8619,
        0x7e61935618ec618a36185a61811617c96178161739616f1616a9616616161a61,
        0x5d36158c61545614fe614b7614716142b613e56139f6135961314612ce612896,
        0x1244611ff611ba6117661131610ed610a9610656102160fde60f9a60f5760f14,
        0x60ed160e8e60e4b60e0960dc660d8460d4260d0060cbe60c7d60c3c60bfa60bb,
        0x960b7860b3760af760ab660a7660a36609f6609b66097660936608f7608b8608,
        0x796083a607fb607bc6077d6073f60701606c3606856064760609605cc6058e60,
        0x55160514604d76049a6045e60421603e5603a86036c60330602f4602b96027d6,
        0x024260207601cb60190601566011b600e0600a66006b600315fff75ffbd5ff84,
        0x5ff4a5ff105fed75fe9e5fe655fe2c5fdf35fdba5fd825fd495fd115fcd95fca,
        0x15fc695fc315fbf95fbc25fb8a5fb535fb1c5fae55faae5fa775fa405fa0a5f9,
        0xd45f99d5f9675f9315f8fb5f8c55f8905f85a5f8255f7f05f7bb5f7855f7515f,
        0x71c5f6e75f6b35f67e5f64a5f6165f5e25f5ae5f57a5f5465f5135f4df5f4ac5,
        0xf4795f4465f4135f3e05f3ad5f37a5f3485f3155f2e35f2b15f27f5f24d5f21b,
        0x5f1e95f1b85f1865f1555f1245f0f35f0c25f0915f0605f02f5efff5efce5ef9,
        0xe5ef6d5ef3d5ef0d5eedd5eeae5ee7e5ee4e5ee1f5edf05edc05ed915ed625ed,
        0x335ed045ecd65eca75ec795ec4a5ec1c5ebee5ebc05eb925eb645eb365eb095e,
        0xadb5eaae5ea805ea535ea265e9f95e9cc5e99f5e9735e9465e9195e8ed5e8c15,
        0xe8955e8695e83d5e8115e7e55e7b95e78e5e7625e7375e70c5e6e05e6b55e68a,
        0x5e6605e6355e60a5e5e05e5b55e58b5e5615e5365e50c5e4e25e4b95e48f5e46,
        0x55e43c5e4125e3e95e3bf5e3965e36d5e3445e31b5e2f35e2ca5e2a15e2795e2,
        0x505e2285e2005e1d85e1b05e1885e1605e1385e1115e0e95e0c25e09a5e0735e,
        0x04c5e0255dffe5dfd75dfb05df895df635df3c5df165deef5dec95dea35de7d5,
        0xde575de315de0b5dde65ddc05dd9a5dd755dd505dd2a5dd055dce05dcbb5dc96,
        0x5dc725dc4d5dc285dc045dbdf5dbbb5db975db735db4f5db2b5db075dae35dab,
        0xf5da9c5da785da555da315da0e5d9eb5d9c85d9a55d9825d95f5d93c5d91a5d8,
        0xf75d8d55d8b25d8905d86e5d84b5d8295d8075d7e65d7c45d7a25d7805d75f5d,
        0x73d5d71c5d6fb5d6da5d6b85d6975d6775d6565d6355d6145d5f45d5d35d5b35,
        0xd5925d5725d5525d5325d5125d4f25d4d25d4b25d4935d4735d4535d4345d415,
        0x5d3f55d3d65d3b75d3985d3795d35a5d33c5d31d5d2fe5d2e05d2c15d2a35d28,
        0x55d2675d2495d22a5d20d5d1ef5d1d15d1b35d1965d1785d15b5d13d5d1205d1,
        0x035d0e65d0c95d0ac5d08f5d0725d0555d0395d01c5d0005cfe35cfc75cfab5c,
        0xf8e5cf725cf565cf3a5cf1f5cf035cee75cecc5ceb05ce955ce795ce5e5ce435,
        0xce285ce0d5cdf25cdd75cdbc5cda15cd875cd6c5cd525cd375cd1d5cd035cce8,
        0x5ccce5ccb45cc9a5cc815cc675cc4d5cc345cc1a5cc015cbe75cbce5cbb55cb9,
        0xb5cb825cb695cb505cb385cb1f5cb065caee5cad55cabd5caa45ca8c5ca745ca,
        0x5c5ca445ca2c5ca145c9fc5c9e45c9cd5c9b55c99d5c9865c96f5c9575c9405c,
        0x9295c9125c8fb5c8e45c8cd5c8b75c8a05c8895c8735c85d5c8465c8305c81a5,
        0xc8045c7ee5c7d85c7c25c7ac5c7965c7815c76b5c7555c7405c72b5c7155c700,
        0x5c6eb5c6d65c6c15c6ac5c6975c6835c66e5c65a5c6455c6315c61c5c6085c5f,
        0x45c5e05c5cc5c5b85c5a45c5905c57c5c5695c5555c5425c52e5c51b5c5085c4,
        0xf45c4e15c4ce5c4bb5c4a85c4965c4835c4705c45e5c44b5c4395c4265c4145c,
        0x4025c3f05c3de5c3cc5c3ba5c3a85c3965c3855c3735c3625c3505c33f5c32e5,
        0xc31d5c30b5c2fa5c2e95c2d95c2c85c2b75c2a65c2965c2855c2755c2655c254,
        0x5c2445c2345c2245c2145c2045c1f45c1e55c1d55c1c65c1b65c1a75c1975c18,
        0x85c1795c16a5c15b5c14c5c13d5c12e5c1205c1115c1025c0f45c0e55c0d75c0,
        0xc95c0bb5c0ad5c09f5c0915c0835c0755c0675c05a5c04c5c03f5c0325c0245c,
        0x0175c00a5bffd5bff05bfe35bfd65bfc95bfbd5bfb05bfa45bf975bf8b5bf7f5,
        0xbf725bf665bf5a5bf4e5bf435bf375bf2b5bf1f5bf145bf085befd5bef25bee6,
        0x5bedb5bed05bec55beba5beb05bea55be9a5be905be855be7b5be705be665be5,
        0xc5be525be485be3e5be345be2a5be215be175be0d5be045bdfb5bdf15bde85bd,
        0xdf5bdd65bdcd5bdc45bdbb5bdb35bdaa5bda25bd995bd915bd885bd805bd785b,
        0xd705bd685bd605bd585bd515bd495bd425bd3a5bd335bd2c5bd245bd1d5bd165,
        0xbd0f5bd085bd025bcfb5bcf45bcee5bce75bce15bcdb5bcd55bcce5bcc85bcc3,
        0x5bcbd5bcb75bcb15bcac5bca65bca15bc9b5bc965bc915bc8c5bc875bc825bc7,
        0xd5bc795bc745bc705bc6b5bc675bc625bc5e5bc5a5bc565bc525bc4e5bc4b5bc,
        0x475bc435bc405bc3d5bc395bc365bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6700066ffe66ffb66ff666fef66fe766fdd66fd166fc466fb566fa566f9366f8,
        0x066f6b66f5466f3c66f2266f0766eea66ecb66eac66e8a66e6866e4366e1e66d,
        0xf766dce66da566d7966d4d66d1f66cf066cbf66c8e66c5b66c2666bf166bba66,
        0xb8266b4966b0f66ad466a9766a5a66a1b669db6699b6695966916668d26688e6,
        0x684866802667ba6677266729666df6669466648665fc665ae6656066512664c2,
        0x6647266421663d06637d6632b662d7662836622f661d9661846612d660d76607,
        0xf6602865fcf65f7765f1d65ec465e6a65e0f65db565d5965cfe65ca265c4665b,
        0xe965b8c65b2f65ad265a7465a16659b865959658fb6589c6583c657dd6577e65,
        0x71e656be6565e655fe6559d6553d654dc6547b6541b653ba65359652f7652966,
        0x5235651d46517265111650af6504e64fec64f8b64f2964ec864e6664e0564da3,
        0x64d4164ce064c7e64c1d64bbb64b5a64af964a9764a36649d56497464913648b,
        0x264851647f06478f6472f646ce6466d6460d645ad6454d644ed6448d6442d643,
        0xcd6436d6430e642ae6424f641f06419164132640d3640756401663fb863f5a63,
        0xefc63e9e63e4063de363d8563d2863ccb63c6e63c1163bb463b5863afc63a9f6,
        0x3a43639e86398c63930638d56387a6381f637c46376a6370f636b56365b63601,
        0x635a76354e634f46349b63442633e96339063338632e06328863230631d86318,
        0x063129630d26307b6302462fcd62f7762f2162ecb62e7562e1f62dca62d7462d,
        0x1f62cca62c7562c2162bcc62b7862b2462ad062a7d62a29629d6629836293062,
        0x8de6288b62839627e76279562743626f1626a06264f625fe625ad6255c6250c6,
        0x24bc6246c6241c623cc6237d6232d622de6228f62240621f2621a36215562107,
        0x620b96206c6201e61fd161f8461f3761eea61e9d61e5161e0561db961d6d61d2,
        0x161cd661c8a61c3f61bf461ba961b5f61b1461aca61a8061a36619ec619a3619,
        0x5a61910618c76187e61836617ed617a56175d61715616cd616856163e615f661,
        0x5af6156861521614db614946144e61408613c26137c61336612f1612ac612666,
        0x1221611dd61198611536110f610cb610876104360fff60fbc60f7860f3560ef2,
        0x60eaf60e6c60e2a60de760da560d6360d2160cdf60c9e60c5c60c1b60bda60b9,
        0x960b5860b1760ad660a9660a5660a16609d6609966095660917608d760898608,
        0x596081a607db6079d6075e60720606e2606a46066660628605ea605ad6057060,
        0x532604f5604b96047c6043f60403603c66038a6034e60312602d76029b6025f6,
        0x0224601e9601ae6017360138600fd600c3600896004e600145ffda5ffa05ff67,
        0x5ff2d5fef45feba5fe815fe485fe0f5fdd75fd9e5fd655fd2d5fcf55fcbd5fc8,
        0x55fc4d5fc155fbdd5fba65fb6f5fb375fb005fac95fa935fa5c5fa255f9ef5f9,
        0xb85f9825f94c5f9165f8e05f8ab5f8755f8405f80a5f7d55f7a05f76b5f7365f,
        0x7015f6cd5f6985f6645f6305f5fc5f5c85f5945f5605f52c5f4f95f4c55f4925,
        0xf45f5f42c5f3f95f3c65f3945f3615f32f5f2fc5f2ca5f2985f2665f2345f202,
        0x5f1d15f19f5f16e5f13c5f10b5f0da5f0a95f0785f0475f0175efe65efb65ef8,
        0x65ef555ef255eef55eec55ee965ee665ee375ee075edd85eda95ed7a5ed4b5ed,
        0x1c5eced5ecbe5ec905ec615ec335ec055ebd75eba95eb7b5eb4d5eb1f5eaf25e,
        0xac45ea975ea6a5ea3c5ea0f5e9e25e9b65e9895e95c5e9305e9035e8d75e8ab5,
        0xe87f5e8535e8275e7fb5e7cf5e7a35e7785e74d5e7215e6f65e6cb5e6a05e675,
        0x5e64a5e6205e5f55e5ca5e5a05e5765e54b5e5215e4f75e4cd5e4a45e47a5e45,
        0x05e4275e3fd5e3d45e3ab5e3825e3595e3305e3075e2de5e2b65e28d5e2655e2,
        0x3c5e2145e1ec5e1c45e19c5e1745e14c5e1245e0fd5e0d55e0ae5e0875e05f5e,
        0x0385e0115dfea5dfc35df9d5df765df4f5df295df035dedc5deb65de905de6a5,
        0xde445de1e5ddf85ddd35ddad5dd885dd625dd3d5dd185dcf35dcce5dca95dc84,
        0x5dc5f5dc3b5dc165dbf25dbcd5dba95db855db615db3d5db195daf55dad15daa,
        0xd5da8a5da665da435da205d9fc5d9d95d9b65d9935d9705d94e5d92b5d9085d8,
        0xe65d8c35d8a15d87f5d85c5d83a5d8185d7f65d7d55d7b35d7915d7705d74e5d,
        0x72d5d70b5d6ea5d6c95d6a85d6875d6665d6455d6255d6045d5e35d5c35d5a25,
        0xd5825d5625d5425d5225d5025d4e25d4c25d4a25d4835d4635d4445d4245d405,
        0x5d3e65d3c75d3a85d3895d36a5d34b5d32c5d30e5d2ef5d2d15d2b25d2945d27,
        0x65d2585d2395d21c5d1fe5d1e05d1c25d1a45d1875d1695d14c5d12f5d1115d0,
        0xf45d0d75d0ba5d09d5d0805d0645d0475d02a5d00e5cff15cfd55cfb95cf9d5c,
        0xf805cf645cf485cf2d5cf115cef55ced95cebe5cea25ce875ce6c5ce505ce355,
        0xce1a5cdff5cde45cdc95cdaf5cd945cd795cd5f5cd445cd2a5cd105ccf65ccdb,
        0x5ccc15cca75cc8e5cc745cc5a5cc405cc275cc0d5cbf45cbda5cbc15cba85cb8,
        0xf5cb765cb5d5cb445cb2b5cb135cafa5cae15cac95cab15ca985ca805ca685ca,
        0x505ca385ca205ca085c9f05c9d85c9c15c9a95c9925c97a5c9635c94c5c9355c,
        0x91e5c9075c8f05c8d95c8c25c8ab5c8955c87e5c8685c8515c83b5c8255c80f5,
        0xc7f95c7e35c7cd5c7b75c7a15c78b5c7765c7605c74b5c7355c7205c70b5c6f6,
        0x5c6e15c6cc5c6b75c6a25c68d5c6785c6645c64f5c63b5c6265c6125c5fe5c5e,
        0xa5c5d65c5c25c5ae5c59a5c5865c5725c55f5c54b5c5385c5245c5115c4fe5c4,
        0xeb5c4d85c4c55c4b25c49f5c48c5c47a5c4675c4545c4425c4305c41d5c40b5c,
        0x3f95c3e75c3d55c3c35c3b15c39f5c38e5c37c5c36a5c3595c3485c3365c3255,
        0xc3145c3035c2f25c2e15c2d05c2bf5c2af5c29e5c28e5c27d5c26d5c25c5c24c,
        0x5c23c5c22c5c21c5c20c5c1fc5c1ed5c1dd5c1cd5c1be5c1ae5c19f5c1905c18,
        0x05c1715c1625c1535c1445c1365c1275c1185c10a5c0fb5c0ed5c0de5c0d05c0,
        0xc25c0b45c0a65c0985c08a5c07c5c06e5c0615c0535c0465c0385c02b5c01e5c,
        0x0105c0035bff65bfe95bfdd5bfd05bfc35bfb65bfaa5bf9d5bf915bf855bf795,
        0xbf6c5bf605bf545bf485bf3d5bf315bf255bf1a5bf0e5bf035bef75beec5bee1,
        0x5bed65becb5bec05beb55beaa5bea05be955be8a5be805be765be6b5be615be5,
        0x75be4d5be435be395be2f5be255be1c5be125be095bdff5bdf65bded5bde45bd,
        0xdb5bdd25bdc95bdc05bdb75bdae5bda65bd9d5bd955bd8d5bd845bd7c5bd745b,
        0xd6c5bd645bd5c5bd555bd4d5bd455bd3e5bd365bd2f5bd285bd215bd1a5bd135,
        0xbd0c5bd055bcfe5bcf85bcf15bceb5bce45bcde5bcd85bcd15bccb5bcc55bcc0,
        0x5bcba5bcb45bcae5bca95bca35bc9e5bc995bc945bc8f5bc8a5bc855bc805bc7,
        0xb5bc765bc725bc6d5bc695bc655bc605bc5c5bc585bc545bc505bc4d5bc495bc,
        0x455bc425bc3e5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245bc215b,
        0xc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0f5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 124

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
        checkHeight grid (reachTick 79 124) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 124 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 124 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 124 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 124 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 124 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P124
