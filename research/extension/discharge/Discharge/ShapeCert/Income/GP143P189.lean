import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fc773f2773e0773c7773a677380773527731e772e3772a27725a7720,
        0xc771b977160771017709d7703376fc676f5376edb76e6076de176d5d76cd676c,
        0x4c76bbe76b2d76a9a76a047696b768d07683376794766f476651765ad7650876,
        0x462763bb7631276269761bf761157606975fbe75f1275e6675dba75d0d75c617,
        0x5bb475b0875a5c759b0759057585a757af757047565b755b17550875460753b8,
        0x753117526a751c47511f7507b74fd774f3474e9274df074d4f74caf74c1074b7,
        0x274ad474a387499c7490174866747cd747347469d7460674570744da74446743,
        0xb3743207428e741fd7416d740dd7404f73fc173f3473ea973e1d73d9373d0973,
        0xc8073bf873b7173aeb73a65739e07395c738d973856737d573754736d3736547,
        0x35d573557734da7345d733e173366732ec73272731f97318073108730917301b,
        0x72fa572f3072ebc72e4872dd572d6372cf172c8072c0f72b9f72b3072ac172a5,
        0x3729e5729787290c728a072835727ca72760726f77268e72625725bd72556724,
        0xef7248972423723be72359722f5722927222e721cc7216a72108720a77204671,
        0xfe671f8671f2771ec871e6a71e0c71daf71d5271cf571c9971c3e71be271b887,
        0x1b2d71ad471a7a71a21719c97197071919718c17186a71814717be7176871713,
        0x716be7166971615715c17156e7151b714c87147671424713d27138171330712d,
        0xf7128f7123f711f0711a17115271104710b6710687101a70fcd70f8170f3470e,
        0xe870e9c70e5170e0670dbb70d7070d2670cdc70c9270c4970c0070bb770b6f70,
        0xb2770adf70a9770a5070a09709c37097c70936708f0708ab7086570820707dc7,
        0x0797707537070f706cb706887064570602705bf7057d7053b704f9704b770476,
        0x70435703f4703b37037370333702f3702b37027470234701f5701b7701787013,
        0xa700fc700be7008070043700066ffc96ff8c6ff506ff146fed86fe9c6fe606fe,
        0x256fde96fdae6fd746fd396fcff6fcc56fc8b6fc516fc176fbde6fba56fb6c6f,
        0xb336fafb6fac26fa8a6fa526fa1a6f9e36f9ab6f9746f93d6f9066f8d06f8996,
        0xf8636f82d6f7f76f7c16f78b6f7566f7216f6ec6f6b76f6826f64e6f6196f5e5,
        0x6f5b16f57d6f54a6f5166f4e36f4b06f47d6f44a6f4176f3e56f3b36f3806f34,
        0xe6f31d6f2eb6f2b96f2886f2576f2266f1f56f1c46f1936f1636f1336f1036f0,
        0xd36f0a36f0736f0446f0146efe56efb66ef876ef586ef2a6eefb6eecd6ee9e6e,
        0xe706ee426ee156ede76edb96ed8c6ed5f6ed326ed056ecd86ecab6ec7f6ec526,
        0xec266ebfa6ebce6eba26eb766eb4b6eb1f6eaf46eac86ea9d6ea726ea486ea1d,
        0x6e9f26e9c86e99d6e9736e9496e91f6e8f56e8cc6e8a26e8786e84f6e8266e7f,
        0xd6e7d46e7ab6e7826e75a6e7316e7096e6e06e6b86e6906e6686e6406e6196e5,
        0xf16e5ca6e5a26e57b6e5546e52d6e5066e4df6e4b86e4926e46b6e4456e41f6e,
        0x3f96e3d36e3ad6e3876e3616e33c6e3166e2f16e2cb6e2a66e2816e25c6e2376,
        0xe2136e1ee6e1c96e1a56e1806e15c6e1386e1146e0f06e0cc6e0a96e0856e061,
        0x6e03e6e01b6dff76dfd46dfb16df8e6df6b6df496df266df036dee16debe6de9,
        0xc6de7a6de586de366de146ddf26ddd06ddaf6dd8d6dd6c6dd4a6dd296dd086dc,
        0xe76dcc66dca56dc846dc646dc436dc226dc026dbe26dbc16dba16db816db616d,
        0xb416db216db026dae26dac26daa36da836da646da456da266da076d9e86d9c96,
        0xd9aa6d98b6d96d6d94e6d9306d9116d8f36d8d56d8b76d8996d87b6d85d6d83f,
        0x6d8216d8046d7e66d7c86d7ab6d78e6d7706d7536d7366d7196d6fc6d6df6d6c,
        0x36d6a66d6896d66d6d6506d6346d6186d5fb6d5df6d5c36d5a76d58b6d56f6d5,
        0x536d5386d51c6d5016d4e56d4ca6d4ae6d4936d4786d45d6d4426d4276d40c6d,
        0x3f16d3d66d3bc6d3a16d3876d36c6d3526d3376d31d6d3036d2e96d2cf6d2b56,
        0xd29b6d2816d2686d24e6d2346d21b6d2016d1e86d1cf6d1b56d19c6d1836d16a,
        0x6d1516d1386d11f6d1076d0ee6d0d56d0bd6d0a46d08c6d0736d05b6d0436d02,
        0xb6d0136cffb6cfe36cfcb6cfb36cf9b6cf846cf6c6cf546cf3d6cf256cf0e6ce,
        0xf76cee06cec86ceb16ce9a6ce836ce6c6ce556ce3f6ce286ce116cdfb6cde46c,
        0xdce6cdb76cda16cd8b6cd756cd5e6cd486cd326cd1c6cd066ccf16ccdb6ccc56,
        0xccaf6cc9a6cc846cc6f6cc5a6cc446cc2f6cc1a6cc056cbef6cbda6cbc56cbb1,
        0x6cb9c6cb876cb726cb5d6cb496cb346cb206cb0b6caf76cae36cace6caba6caa,
        0x66ca926ca7e6ca6a6ca566ca426ca2f6ca1b6ca076c9f46c9e06c9cd6c9b96c9,
        0xa66c9936c97f6c96c6c9596c9466c9336c9206c90d6c8fa6c8e76c8d56c8c26c,
        0x8af6c89d6c88a6c8786c8656c8536c8416c82f6c81c6c80a6c7f86c7e66c7d46,
        0xc7c36c7b16c79f6c78d6c77c6c76a6c7586c7476c7366c7246c7136c7026c6f0,
        0x6c6df6c6ce6c6bd6c6ac6c69b6c68a6c6796c6696c6586c6476c6376c6266c61,
        0x66c6056c5f56c5e46c5d46c5c46c5b46c5a46c5946c5846c5746c5646c5546c5,
        0x446c5346c5256c5156c5066c4f66c4e76c4d76c4c86c4b86c4a96c49a6c48b6c,
        0x47c6c46d6c45e6c44f6c4406c4316c4226c4146c4056c3f66c3e86c3d96c3cb6,
        0xc3bc6c3ae6c3a06c3916c3836c3756c3676c3596c34b6c33d6c32f6c3216c314,
        0x6c3066c2f86c2eb6c2dd6c2d06c2c26c2b56c2a76c29a6c28d6c2806c2726c26,
        0x56c2586c24b6c23e6c2316c2256c2186c20b6c1fe6c1f26c1e56c1d96c1cc6c1,
        0xc06c1b36c1a76c19b6c18f6c1826c1766c16a6c15e6c1526c1466c13a6c12f6c,
        0x1236c1176c10c6c1006c0f46c0e96c0dd6c0d26c0c76c0bb6c0b06c0a56c09a6,
        0xc08f6c0846c0796c06e6c0636c0586c04d6c0436c0386c02d6c0236c0186c00e,
        0x6c0036bff96bfef6bfe46bfda6bfd06bfc66bfbc6bfb26bfa86bf9e6bf946bf8,
        0xa6bf806bf776bf6d6bf636bf5a6bf506bf476bf3e6bf346bf2b6bf226bf186bf,
        0x0f6bf066befd6bef46beeb6bee26beda6bed16bec86bebf6beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be746be6b6be636be5b6be536be4b6be436be3b6,
        0xbe346be2c6be246be1d6be156be0d6be066bdfe6bdf76bdf06bde86bde16bdda,
        0x6bdd36bdcc6bdc56bdbe6bdb76bdb06bda96bda26bd9c6bd956bd8e6bd886bd8,
        0x16bd7b6bd746bd6e6bd686bd626bd5b6bd556bd4f6bd496bd436bd3d6bd376bd,
        0x326bd2c6bd266bd206bd1b6bd156bd106bd0a6bd056bcff6bcfa6bcf56bcf06b,
        0xceb6bce66bce16bcdc6bcd76bcd26bccd6bcc86bcc46bcbf6bcba6bcb66bcb16,
        0xbcad6bca86bca46bca06bc9c6bc976bc936bc8f6bc8b6bc876bc846bc806bc7c,
        0x6bc786bc756bc716bc6d6bc6a6bc666bc636bc606bc5c6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc416bc3f6bc3c6bc396bc376bc346bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc226bc216bc1f6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fe773f7773e9773d3773b677393773697733877300772c27727e77233771e,
        0x37718c77130770ce7706876ffc76f8c76f1776e9d76e2076d9f76d1976c9176c,
        0x0576b7676ae376a4f769b77691d76881767e376744766a2765ff7655b764b576,
        0x40e76366762bd7621376169760bf7601375f6775ebb75e0f75d6375cb775c0a7,
        0x5b5e75ab275a067595a758af7580475759756af756057555c754b47540c75364,
        0x752bd7521775171750cd7502874f8574ee274e4074d9f74cff74c5f74bc174b2,
        0x374a86749e97494e748b37481974780746e874651745ba7452574490743fc743,
        0x69742d774245741b574125740967400873f7b73eee73e6373dd873d4e73cc573,
        0xc3c73bb573b2e73aa873a237399e7391a7389873815737947371373693736147,
        0x3596735187349b7341f733a373329732ae73235731bc73144730cd7305672fe0,
        0x72f6b72ef672e8272e0e72d9c72d2a72cb872c4772bd772b6772af872a8a72a1,
        0xc729af72942728d67286a727ff727957272b726c272659725f17258a72522724,
        0xbc72456723f17238c72327722c372260721fd7219b72139720d7720767201671,
        0xfb671f5671ef771e9971e3b71ddd71d8071d2371cc771c6b71c1071bb571b5a7,
        0x1b0071aa771a4e719f57199c71944718ed718967183f717e9717937173d716e8,
        0x716937163f715eb7159771544714f17149f7144d713fb713a97135871308712b,
        0x77126771218711c8711797112b710dd7108f7104170ff470fa770f5a70f0e70e,
        0xc270e7670e2b70de070d9570d4b70d0170cb770c6e70c2570bdc70b9370b4b70,
        0xb0370abb70a7470a2d709e67099f7095970913708cd7088870843707fe707b97,
        0x077570731706ed706aa7066670623705e07059e7055c7051a704d87049670455,
        0x70414703d3703937035370313702d3702937025470215701d670197701597011,
        0xb700dd7009f70062700246ffe76ffab6ff6e6ff326fef66feba6fe7e6fe426fe,
        0x076fdcc6fd916fd566fd1c6fce26fca86fc6e6fc346fbfb6fbc16fb886fb4f6f,
        0xb176fade6faa66fa6e6fa366f9fe6f9c76f9906f9596f9226f8eb6f8b46f87e6,
        0xf8486f8126f7dc6f7a66f7716f73b6f7066f6d16f69d6f6686f6346f5ff6f5cb,
        0x6f5976f5646f5306f4fd6f4c96f4966f4636f4316f3fe6f3cc6f3996f3676f33,
        0x56f3046f2d26f2a16f26f6f23e6f20d6f1dc6f1ac6f17b6f14b6f11b6f0eb6f0,
        0xbb6f08b6f05b6f02c6effd6efcd6ef9e6ef706ef416ef126eee46eeb66ee876e,
        0xe596ee2b6edfe6edd06eda36ed756ed486ed1b6ecee6ecc26ec956ec686ec3c6,
        0xec106ebe46ebb86eb8c6eb606eb356eb096eade6eab36ea886ea5d6ea326ea07,
        0x6e9dd6e9b36e9886e95e6e9346e90a6e8e06e8b76e88d6e8646e83a6e8116e7e,
        0x86e7bf6e7976e76e6e7456e71d6e6f46e6cc6e6a46e67c6e6546e62c6e6056e5,
        0xdd6e5b66e58f6e5676e5406e5196e4f26e4cc6e4a56e47f6e4586e4326e40c6e,
        0x3e66e3c06e39a6e3746e34e6e3296e3036e2de6e2b96e2946e26f6e24a6e2256,
        0xe2006e1dc6e1b76e1936e16e6e14a6e1266e1026e0de6e0ba6e0976e0736e050,
        0x6e02c6e0096dfe66dfc36dfa06df7d6df5a6df376df156def26ded06dead6de8,
        0xb6de696de476de256de036dde16ddc06dd9e6dd7d6dd5b6dd3a6dd196dcf86dc,
        0xd66dcb66dc956dc746dc536dc336dc126dbf26dbd16dbb16db916db716db516d,
        0xb316db116daf26dad26dab36da936da746da556da356da166d9f76d9d86d9b96,
        0xd99b6d97c6d95d6d93f6d9206d9026d8e46d8c66d8a86d88a6d86c6d84e6d830,
        0x6d8126d7f56d7d76d7ba6d79c6d77f6d7626d7456d7286d70b6d6ee6d6d16d6b,
        0x46d6986d67b6d65e6d6426d6266d6096d5ed6d5d16d5b56d5996d57d6d5616d5,
        0x466d52a6d50e6d4f36d4d76d4bc6d4a16d4866d46a6d44f6d4346d4196d3ff6d,
        0x3e46d3c96d3ae6d3946d3796d35f6d3456d32a6d3106d2f66d2dc6d2c26d2a86,
        0xd28e6d2746d25b6d2416d2286d20e6d1f56d1db6d1c26d1a96d1906d1776d15e,
        0x6d1456d12c6d1136d0fa6d0e26d0c96d0b06d0986d0806d0676d04f6d0376d01,
        0xf6d0076cfef6cfd76cfbf6cfa76cf8f6cf786cf606cf496cf316cf1a6cf026ce,
        0xeb6ced46cebd6cea66ce8f6ce786ce616ce4a6ce336ce1d6ce066cdef6cdd96c,
        0xdc36cdac6cd966cd806cd696cd536cd3d6cd276cd116ccfc6cce66ccd06ccba6,
        0xcca56cc8f6cc7a6cc646cc4f6cc3a6cc246cc0f6cbfa6cbe56cbd06cbbb6cba6,
        0x6cb916cb7d6cb686cb536cb3f6cb2a6cb166cb016caed6cad96cac46cab06ca9,
        0xc6ca886ca746ca606ca4c6ca396ca256ca116c9fd6c9ea6c9d66c9c36c9b06c9,
        0x9c6c9896c9766c9636c94f6c93c6c9296c9166c9046c8f16c8de6c8cb6c8b96c,
        0x8a66c8946c8816c86f6c85c6c84a6c8386c8266c8136c8016c7ef6c7dd6c7cb6,
        0xc7ba6c7a86c7966c7846c7736c7616c7506c73e6c72d6c71b6c70a6c6f96c6e8,
        0x6c6d76c6c66c6b56c6a46c6936c6826c6716c6606c6506c63f6c62e6c61e6c60,
        0xd6c5fd6c5ed6c5dc6c5cc6c5bc6c5ac6c59c6c58c6c57c6c56c6c55c6c54c6c5,
        0x3c6c52d6c51d6c50d6c4fe6c4ee6c4df6c4cf6c4c06c4b16c4a26c4926c4836c,
        0x4746c4656c4566c4476c4396c42a6c41b6c40c6c3fe6c3ef6c3e16c3d26c3c46,
        0xc3b56c3a76c3996c38a6c37c6c36e6c3606c3526c3446c3366c3286c31b6c30d,
        0x6c2ff6c2f16c2e46c2d66c2c96c2bb6c2ae6c2a16c2936c2866c2796c26c6c25,
        0xf6c2526c2456c2386c22b6c21e6c2116c2056c1f86c1eb6c1df6c1d26c1c66c1,
        0xba6c1ad6c1a16c1956c1886c17c6c1706c1646c1586c14c6c1406c1356c1296c,
        0x11d6c1116c1066c0fa6c0ef6c0e36c0d86c0cc6c0c16c0b66c0ab6c09f6c0946,
        0xc0896c07e6c0736c0686c05e6c0536c0486c03d6c0336c0286c01d6c0136c008,
        0x6bffe6bff46bfe96bfdf6bfd56bfcb6bfc16bfb76bfad6bfa36bf996bf8f6bf8,
        0x56bf7c6bf726bf686bf5f6bf556bf4c6bf426bf396bf306bf266bf1d6bf146bf,
        0x0b6bf026bef96bef06bee76bede6bed56becc6bec46bebb6beb26beaa6bea16b,
        0xe996be916be886be806be786be6f6be676be5f6be576be4f6be476be3f6be386,
        0xbe306be286be206be196be116be0a6be026bdfb6bdf36bdec6bde56bdde6bdd6,
        0x6bdcf6bdc86bdc16bdba6bdb36bdad6bda66bd9f6bd986bd926bd8b6bd856bd7,
        0xe6bd786bd716bd6b6bd656bd5e6bd586bd526bd4c6bd466bd406bd3a6bd346bd,
        0x2f6bd296bd236bd1e6bd186bd126bd0d6bd086bd026bcfd6bcf86bcf26bced6b,
        0xce86bce36bcde6bcd96bcd46bccf6bccb6bcc66bcc16bcbd6bcb86bcb46bcaf6,
        0xbcab6bca66bca26bc9e6bc9a6bc956bc916bc8d6bc896bc856bc826bc7e6bc7a,
        0x6bc766bc736bc6f6bc6c6bc686bc656bc616bc5e6bc5b6bc586bc546bc516bc4,
        0xe6bc4b6bc486bc466bc436bc406bc3d6bc3b6bc386bc366bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc266bc246bc216bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc136bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 189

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
        checkHeight grid (reachTick 143 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 189 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 189 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 189 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 189 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 189 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 189 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P189
