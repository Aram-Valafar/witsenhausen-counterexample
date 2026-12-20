import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ffc84ff084fdc84fc084f9d84f7284f3f84f0684ec584e7d84e2f84dd,
        0xb84d8084d2084cba84c4f84bdf84b6a84af184a73849f28496e848e68485b847,
        0xcd8473d846aa846158457e844e68444c843b18431484277841d98413a8409b83,
        0xffb83f5b83ebb83e1a83d7a83cda83c3983b9a83afa83a5b839bc8391e838818,
        0x37e483747836ac8361183577834de83445833ad8331683281831ec83157830c4,
        0x8303282fa082f1082e8182df282d6482cd882c4c82bc282b3882aaf82a27829a,
        0x18291b82896828128278f8270d8268c8260b8258c8250e824908241482398823,
        0x1d822a38222a821b28213b820c48204f81fda81f6681ef381e8181e0f81d9f81,
        0xd2f81cbf81c5181be481b7781b0b81a9f81a35819cb81962818f9818928182b8,
        0x17c48175f816fa8169681632815cf8156d8150b814aa8144a813ea8138b8132c,
        0x812ce8127181214811b88115c81101810a78104d80ff480f9b80f4280eeb80e9,
        0x480e3d80de780d9180d3c80ce880c9380c4080bed80b9a80b4880af680aa580a,
        0x5480a04809b48096580916808c88087a8082c807df8079280746806fa806ae80,
        0x66380619805ce805858053b804f2804a98046180419803d28038b80344802fd8,
        0x02b7802728022c801e7801a38015f8011b800d780094800518000e7ffcc7ff8a,
        0x7ff497ff077fec67fe867fe467fe067fdc67fd877fd477fd097fcca7fc8c7fc4,
        0xe7fc117fbd37fb967fb597fb1d7fae17faa57fa697fa2e7f9f37f9b87f97e7f9,
        0x437f9097f8d07f8967f85d7f8247f7eb7f7b37f77a7f7437f70b7f6d37f69c7f,
        0x6657f62e7f5f87f5c17f58b7f5567f5207f4eb7f4b57f4807f44c7f4177f3e37,
        0xf3af7f37b7f3487f3147f2e17f2ae7f27b7f2497f2167f1e47f1b27f1807f14f,
        0x7f11e7f0ec7f0bb7f08b7f05a7f02a7effa7efca7ef9a7ef6a7ef3b7ef0b7eed,
        0xc7eeae7ee7f7ee507ee227edf47edc67ed987ed6a7ed3d7ed107ece37ecb67ec,
        0x897ec5c7ec307ec047ebd77ebac7eb807eb547eb297eafd7ead27eaa77ea7c7e,
        0xa527ea277e9fd7e9d37e9a97e97f7e9557e92b7e9027e8d97e8b07e8877e85e7,
        0xe8357e80c7e7e47e7bc7e7947e76c7e7447e71c7e6f47e6cd7e6a67e67f7e657,
        0x7e6317e60a7e5e37e5bd7e5967e5707e54a7e5247e4fe7e4d87e4b37e48d7e46,
        0x87e4437e41e7e3f97e3d47e3af7e38b7e3667e3427e31e7e2f97e2d57e2b27e2,
        0x8e7e26a7e2477e2237e2007e1dd7e1ba7e1977e1747e1517e12f7e10c7e0ea7e,
        0x0c87e0a57e0837e0617e0407e01e7dffc7dfdb7dfb97df987df777df567df357,
        0xdf147def37ded27deb27de917de717de517de317de117ddf17ddd17ddb17dd91,
        0x7dd727dd527dd337dd147dcf47dcd57dcb67dc987dc797dc5a7dc3b7dc1d7dbf,
        0xe7dbe07dbc27dba47db867db687db4a7db2c7db0e7daf17dad37dab67da997da,
        0x7b7da5e7da417da247da077d9ea7d9ce7d9b17d9947d9787d95c7d93f7d9237d,
        0x9077d8eb7d8cf7d8b37d8977d87c7d8607d8447d8297d80e7d7f27d7d77d7bc7,
        0xd7a17d7867d76b7d7507d7357d71b7d7007d6e57d6cb7d6b17d6967d67c7d662,
        0x7d6487d62e7d6147d5fa7d5e07d5c77d5ad7d5947d57a7d5617d5477d52e7d51,
        0x57d4fc7d4e37d4ca7d4b17d4987d47f7d4677d44e7d4357d41d7d4057d3ec7d3,
        0xd47d3bc7d3a47d38c7d3747d35c7d3447d32c7d3147d2fd7d2e57d2ce7d2b67d,
        0x29f7d2887d2707d2597d2427d22b7d2147d1fd7d1e67d1cf7d1b97d1a27d18b7,
        0xd1757d15e7d1487d1327d11b7d1057d0ef7d0d97d0c37d0ad7d0977d0817d06b,
        0x7d0567d0407d02a7d0157cfff7cfea7cfd47cfbf7cfaa7cf957cf807cf6a7cf5,
        0x57cf417cf2c7cf177cf027ceed7ced97cec47ceaf7ce9b7ce877ce727ce5e7ce,
        0x4a7ce357ce217ce0d7cdf97cde57cdd17cdbd7cdaa7cd967cd827cd6f7cd5b7c,
        0xd477cd347cd217cd0d7ccfa7cce77ccd37ccc07ccad7cc9a7cc877cc747cc617,
        0xcc4e7cc3c7cc297cc167cc047cbf17cbdf7cbcc7cbba7cba77cb957cb837cb71,
        0x7cb5e7cb4c7cb3a7cb287cb167cb047caf37cae17cacf7cabd7caac7ca9a7ca8,
        0x97ca777ca667ca547ca437ca327ca207ca0f7c9fe7c9ed7c9dc7c9cb7c9ba7c9,
        0xa97c9987c9877c9767c9667c9557c9447c9347c9237c9137c9037c8f27c8e27c,
        0x8d27c8c17c8b17c8a17c8917c8817c8717c8617c8517c8417c8317c8217c8127,
        0xc8027c7f27c7e37c7d37c7c47c7b47c7a57c7967c7867c7777c7687c7597c749,
        0x7c73a7c72b7c71c7c70d7c6fe7c6f07c6e17c6d27c6c37c6b57c6a67c6977c68,
        0x97c67a7c66c7c65d7c64f7c6417c6327c6247c6167c6087c5fa7c5eb7c5dd7c5,
        0xcf7c5c27c5b47c5a67c5987c58a7c57c7c56f7c5617c5537c5467c5387c52b7c,
        0x51d7c5107c5037c4f57c4e87c4db7c4ce7c4c07c4b37c4a67c4997c48c7c47f7,
        0xc4727c4667c4597c44c7c43f7c4337c4267c4197c40d7c4007c3f47c3e77c3db,
        0x7c3ce7c3c27c3b67c3aa7c39d7c3917c3857c3797c36d7c3617c3557c3497c33,
        0xd7c3317c3267c31a7c30e7c3027c2f77c2eb7c2e07c2d47c2c97c2bd7c2b27c2,
        0xa67c29b7c2907c2847c2797c26e7c2637c2587c24d7c2427c2377c22c7c2217c,
        0x2167c20b7c2007c1f67c1eb7c1e07c1d67c1cb7c1c07c1b67c1ab7c1a17c1977,
        0xc18c7c1827c1787c16d7c1637c1597c14f7c1457c13b7c1317c1277c11d7c113,
        0x7c1097c0ff7c0f57c0ec7c0e27c0d87c0cf7c0c57c0bb7c0b27c0a87c09f7c09,
        0x67c08c7c0837c07a7c0707c0677c05e7c0557c04c7c0437c03a7c0317c0287c0,
        0x1f7c0167c00d7c0047bffb7bff37bfea7bfe17bfd97bfd07bfc77bfbf7bfb77b,
        0xfae7bfa67bf9d7bf957bf8d7bf847bf7c7bf747bf6c7bf647bf5c7bf547bf4c7,
        0xbf447bf3c7bf347bf2c7bf247bf1d7bf157bf0d7bf057befe7bef67beef7bee7,
        0x7bee07bed87bed17bec97bec27bebb7beb47beac7bea57be9e7be977be907be8,
        0x97be827be7b7be747be6d7be667be5f7be597be527be4b7be457be3e7be377be,
        0x317be2a7be247be1d7be177be117be0a7be047bdfe7bdf77bdf17bdeb7bde57b,
        0xddf7bdd97bdd37bdcd7bdc77bdc17bdbb7bdb57bdb07bdaa7bda47bd9f7bd997,
        0xbd937bd8e7bd887bd837bd7d7bd787bd737bd6d7bd687bd637bd5d7bd587bd53,
        0x7bd4e7bd497bd447bd3f7bd3a7bd357bd307bd2b7bd277bd227bd1d7bd187bd1,
        0x47bd0f7bd0a7bd067bd017bcfd7bcf97bcf47bcf07bceb7bce77bce37bcdf7bc,
        0xdb7bcd67bcd27bcce7bcca7bcc67bcc27bcbe7bcbb7bcb77bcb37bcaf7bcac7b,
        0xca87bca47bca17bc9d7bc9a7bc967bc937bc8f7bc8c7bc897bc857bc827bc7f7,
        0xbc7c7bc787bc757bc727bc6f7bc6c7bc697bc677bc647bc617bc5e7bc5b7bc59,
        0x7bc567bc537bc517bc4e7bc4c7bc497bc477bc447bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffe84ff684fe684fce84fae84f8784f5984f2284ee584ea184e5684e0584da,
        0xd84d5084ced84c8484c1684ba484b2d84ab284a33849b08492a848a084813847,
        0x84846f38465f845c98453184498843fe84362842c58422884189840ea8404a83,
        0xfaa83f0a83e6a83dc983d2983c8983be983b4983aaa83a0b8396d838cf838328,
        0x3795836f98365e835c38352a83491833f983361832cb83236831a18310d8307b,
        0x82fe982f5882ec882e3982dab82d1e82c9282c0782b7c82af382a6b829e48295,
        0xd828d882853827d08274d826cc8264b825cb8254d824cf82452823d58235a822,
        0xe082267821ee82176820ff820898201481fa081f2c81eba81e4881dd781d6681,
        0xcf781c8881c1a81bad81b4181ad581a6a81a00819968192d818c58185e817f78,
        0x17918172c816c881664816008159e8153c814da8147a8141a813ba8135b812fd,
        0x8129f81242811e68118a8112f810d48107a8102080fc780f6e80f1780ebf80e6,
        0x880e1280dbc80d6780d1280cbd80c6980c1680bc380b7180b1f80ace80a7d80a,
        0x2c809dc8098c8093d808ef808a08085380805807b88076c80720806d48068980,
        0x63e805f3805a98056080517804ce804858043d803f5803ae8036780321802da8,
        0x02948024f8020a801c5801818013d800f9800b580072800307ffed7ffab7ff69,
        0x7ff287fee77fea67fe667fe257fde67fda67fd677fd287fce97fcab7fc6d7fc2,
        0xf7fbf27fbb57fb787fb3b7faff7fac37fa877fa4c7fa107f9d57f99b7f9607f9,
        0x267f8ec7f8b37f8797f8407f8077f7cf7f7977f75e7f7277f6ef7f6b87f6807f,
        0x64a7f6137f5dd7f5a67f5707f53b7f5057f4d07f49b7f4667f4317f3fd7f3c97,
        0xf3957f3617f32e7f2fa7f2c77f2957f2627f22f7f1fd7f1cb7f1997f1687f136,
        0x7f1057f0d47f0a37f0727f0427f0127efe27efb27ef827ef527ef237eef47eec,
        0x57ee967ee687ee397ee0b7eddd7edaf7ed817ed547ed267ecf97eccc7ec9f7ec,
        0x737ec467ec1a7ebee7ebc17eb967eb6a7eb3e7eb137eae87eabd7ea927ea677e,
        0xa3d7ea127e9e87e9be7e9947e96a7e9407e9177e8ed7e8c47e89b7e8727e8497,
        0xe8217e7f87e7d07e7a87e7807e7587e7307e7087e6e17e6b97e6927e66b7e644,
        0x7e61d7e5f67e5d07e5a97e5837e55d7e5377e5117e4eb7e4c67e4a07e47b7e45,
        0x57e4307e40b7e3e67e3c27e39d7e3787e3547e3307e30c7e2e77e2c47e2a07e2,
        0x7c7e2587e2357e2127e1ee7e1cb7e1a87e1857e1637e1407e11d7e0fb7e0d97e,
        0x0b67e0947e0727e0507e02f7e00d7dfeb7dfca7dfa97df877df667df457df247,
        0xdf037dee37dec27dea27de817de617de417de217de017dde17ddc17dda17dd82,
        0x7dd627dd437dd237dd047dce57dcc67dca77dc887dc697dc4b7dc2c7dc0e7dbe,
        0xf7dbd17dbb37db957db777db597db3b7db1d7db007dae27dac57daa77da8a7da,
        0x6d7da507da337da167d9f97d9dc7d9bf7d9a37d9867d96a7d94d7d9317d9157d,
        0x8f97d8dd7d8c17d8a57d8897d86e7d8527d8377d81b7d8007d7e57d7c97d7ae7,
        0xd7937d7787d75d7d7437d7287d70d7d6f37d6d87d6be7d6a37d6897d66f7d655,
        0x7d63b7d6217d6077d5ed7d5d47d5ba7d5a07d5877d56d7d5547d53b7d5217d50,
        0x87d4ef7d4d67d4bd7d4a47d48c7d4737d45a7d4427d4297d4117d3f87d3e07d3,
        0xc87d3b07d3987d3807d3687d3507d3387d3207d3097d2f17d2d97d2c27d2ab7d,
        0x2937d27c7d2657d24e7d2367d21f7d2087d1f27d1db7d1c47d1ad7d1977d1807,
        0xd16a7d1537d13d7d1267d1107d0fa7d0e47d0ce7d0b87d0a27d08c7d0767d060,
        0x7d04b7d0357d01f7d00a7cff47cfdf7cfca7cfb47cf9f7cf8a7cf757cf607cf4,
        0xb7cf367cf217cf0c7cef87cee37cece7ceba7cea57ce917ce7c7ce687ce547ce,
        0x407ce2b7ce177ce037cdef7cddb7cdc77cdb47cda07cd8c7cd787cd657cd517c,
        0xd3e7cd2a7cd177cd037ccf07ccdd7ccca7ccb77cca47cc917cc7e7cc6b7cc587,
        0xcc457cc327cc207cc0d7cbfa7cbe87cbd57cbc37cbb07cb9e7cb8c7cb7a7cb67,
        0x7cb557cb437cb317cb1f7cb0d7cafb7caea7cad87cac67cab47caa37ca917ca8,
        0x07ca6e7ca5d7ca4c7ca3a7ca297ca187ca077c9f57c9e47c9d37c9c27c9b17c9,
        0xa07c9907c97f7c96e7c95d7c94d7c93c7c92c7c91b7c90b7c8fa7c8ea7c8da7c,
        0x8c97c8b97c8a97c8997c8897c8797c8697c8597c8497c8397c8297c81a7c80a7,
        0xc7fa7c7eb7c7db7c7cc7c7bc7c7ad7c79d7c78e7c77f7c76f7c7607c7517c742,
        0x7c7337c7247c7157c7067c6f77c6e87c6d97c6cb7c6bc7c6ad7c69f7c6907c68,
        0x17c6737c6657c6567c6487c6397c62b7c61d7c60f7c6017c5f37c5e47c5d67c5,
        0xc87c5bb7c5ad7c59f7c5917c5837c5767c5687c55a7c54d7c53f7c5327c5247c,
        0x5177c5097c4fc7c4ef7c4e17c4d47c4c77c4ba7c4ad7c4a07c4937c4867c4797,
        0xc46c7c45f7c4527c4467c4397c42c7c4207c4137c4067c3fa7c3ed7c3e17c3d5,
        0x7c3c87c3bc7c3b07c3a37c3977c38b7c37f7c3737c3677c35b7c34f7c3437c33,
        0x77c32b7c3207c3147c3087c2fd7c2f17c2e57c2da7c2ce7c2c37c2b77c2ac7c2,
        0xa17c2957c28a7c27f7c2747c2687c25d7c2527c2477c23c7c2317c2267c21b7c,
        0x2117c2067c1fb7c1f07c1e67c1db7c1d07c1c67c1bb7c1b17c1a67c19c7c1917,
        0xc1877c17d7c1737c1687c15e7c1547c14a7c1407c1367c12c7c1227c1187c10e,
        0x7c1047c0fa7c0f17c0e77c0dd7c0d37c0ca7c0c07c0b77c0ad7c0a47c09a7c09,
        0x17c0887c07e7c0757c06c7c0637c0597c0507c0477c03e7c0357c02c7c0237c0,
        0x1a7c0117c0097c0007bff77bfee7bfe67bfdd7bfd47bfcc7bfc37bfbb7bfb27b,
        0xfaa7bfa17bf997bf917bf897bf807bf787bf707bf687bf607bf587bf507bf487,
        0xbf407bf387bf307bf287bf207bf197bf117bf097bf027befa7bef27beeb7bee3,
        0x7bedc7bed57becd7bec67bebe7beb77beb07bea97bea27be9a7be937be8c7be8,
        0x57be7e7be777be717be6a7be637be5c7be557be4f7be487be417be3b7be347be,
        0x2d7be277be217be1a7be147be0d7be077be017bdfb7bdf47bdee7bde87bde27b,
        0xddc7bdd67bdd07bdca7bdc47bdbe7bdb87bdb37bdad7bda77bda17bd9c7bd967,
        0xbd917bd8b7bd867bd807bd7b7bd757bd707bd6b7bd657bd607bd5b7bd567bd51,
        0x7bd4b7bd467bd417bd3c7bd387bd337bd2e7bd297bd247bd1f7bd1b7bd167bd1,
        0x17bd0d7bd087bd047bcff7bcfb7bcf67bcf27bcee7bce97bce57bce17bcdd7bc,
        0xd87bcd47bcd07bccc7bcc87bcc47bcc07bcbd7bcb97bcb57bcb17bcad7bcaa7b,
        0xca67bca27bc9f7bc9b7bc987bc947bc917bc8e7bc8a7bc877bc847bc807bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc5f7bc5d7bc5a7bc57,
        0x7bc557bc527bc4f7bc4d7bc4a7bc487bc467bc437bc417bc3f7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 244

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
        checkHeight grid (reachTick 207 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P244
