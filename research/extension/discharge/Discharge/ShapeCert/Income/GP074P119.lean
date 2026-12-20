import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P119

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000065bff65bfd65bf965bf465bed65be565bdb65bd065bc465bb565ba665b9,
        0x565b8265b6f65b5965b4365b2a65b1165af665ada65abc65a9d65a7d65a5b65a,
        0x3965a14659ef659c8659a0659776594c65921658f4658c665897658666583565,
        0x802657ce6579a657646572d656f5656bc65682656476560b655ce65590655516,
        0x5511654d06548f6544c65409653c5653806533a652f4652ad652656521c651d2,
        0x651886513d650f2650a5650586500b64fbd64f6e64f1f64ecf64e7e64e2d64dd,
        0xc64d8a64d3764ce464c9164c3d64be864b9364b3e64ae864a9264a3c649e5649,
        0x8d64936648de648866482d647d46477b64721646c76466d64613645b96455e64,
        0x503644a76444c643f06439464338642dc6428064223641c66416a6410d640af6,
        0x405263ff563f9763f3a63edc63e7e63e2163dc363d6563d0763ca963c4b63bec,
        0x63b8e63b3063ad263a7463a15639b763959638fa6389c6383e637e0637816372,
        0x3636c56366763609635ab6354d634ef6349163433633d5633776331a632bc632,
        0x5e63201631a463146630e96308c6302f62fd262f7562f1862ebc62e5f62e0362,
        0xda662d4a62cee62c9262c3662bda62b7f62b2362ac862a6c62a11629b66295b6,
        0x2901628a66284b627f1627976273d626e3626896262f625d66257d62523624ca,
        0x6247162419623c0623686230f622b76225f62207621b06215862101620aa6205,
        0x261ffc61fa561f4e61ef861ea261e4c61df661da061d4a61cf561ca061c4b61b,
        0xf661ba161b4c61af861aa461a50619fc619a86195461901618ae6185b6180861,
        0x7b56176261710616be6166c6161a615c86157761525614d46148361432613e16,
        0x139161340612f0612a06125061201611b16116261113610c4610756102660fd8,
        0x60f8a60f3b60eed60ea060e5260e0560db760d6a60d1d60cd060c8460c3760be,
        0xb60b9f60b5360b0760abb60a7060a25609da6098f60944608f9608af60864608,
        0x1a607d0607876073d606f3606aa6066160618605cf605876053e604f6604ad60,
        0x4656041e603d66038e6034760300602b9602726022b601e46019e60158601126,
        0x00cc60086600405fffb5ffb55ff705ff2b5fee65fea25fe5d5fe195fdd45fd90,
        0x5fd4c5fd095fcc55fc815fc3e5fbfb5fbb85fb755fb325faf05faad5fa6b5fa2,
        0x95f9e75f9a55f9635f9225f8e05f89f5f85e5f81d5f7dc5f79c5f75b5f71b5f6,
        0xda5f69a5f65a5f61b5f5db5f59b5f55c5f51d5f4de5f49f5f4605f4215f3e35f,
        0x3a45f3665f3285f2ea5f2ac5f26e5f2315f1f35f1b65f1795f13c5f0ff5f0c25,
        0xf0865f0495f00d5efd15ef955ef595ef1d5eee15eea65ee6a5ee2f5edf45edb9,
        0x5ed7e5ed435ed095ecce5ec945ec5a5ec205ebe65ebac5eb725eb395eaff5eac,
        0x65ea8d5ea545ea1b5e9e25e9a95e9715e9385e9005e8c85e8905e8585e8205e7,
        0xe95e7b15e77a5e7425e70b5e6d45e69d5e6665e6305e5f95e5c35e58d5e5565e,
        0x5205e4ea5e4b45e47f5e4495e4145e3de5e3a95e3745e33f5e30a5e2d55e2a15,
        0xe26c5e2385e2045e1cf5e19b5e1675e1345e1005e0cc5e0995e0655e0325dfff,
        0x5dfcc5df995df665df345df015decf5de9c5de6a5de385de065ddd45dda25dd7,
        0x15dd3f5dd0e5dcdc5dcab5dc7a5dc495dc185dbe75dbb75db865db565db255da,
        0xf55dac55da955da655da355da065d9d65d9a75d9775d9485d9195d8ea5d8bb5d,
        0x88c5d85d5d82f5d8005d7d25d7a35d7755d7475d7195d6eb5d6bd5d6905d6625,
        0xd6355d6075d5da5d5ad5d5805d5535d5265d4f95d4cd5d4a05d4745d4475d41b,
        0x5d3ef5d3c35d3975d36b5d33f5d3145d2e85d2bd5d2915d2665d23b5d2105d1e,
        0x55d1ba5d18f5d1655d13a5d1105d0e55d0bb5d0915d0675d03d5d0135cfe95cf,
        0xbf5cf965cf6c5cf435cf1a5cef05cec75ce9e5ce755ce4d5ce245cdfb5cdd35c,
        0xdaa5cd825cd5a5cd325cd0a5cce25ccba5cc925cc6a5cc435cc1b5cbf45cbcc5,
        0xcba55cb7e5cb575cb305cb095cae35cabc5ca955ca6f5ca495ca225c9fc5c9d6,
        0x5c9b05c98a5c9645c93e5c9195c8f35c8ce5c8a85c8835c85e5c8395c8145c7e,
        0xf5c7ca5c7a55c7815c75c5c7385c7135c6ef5c6cb5c6a75c6835c65f5c63b5c6,
        0x175c5f35c5d05c5ac5c5895c5665c5425c51f5c4fc5c4d95c4b65c4935c4715c,
        0x44e5c42c5c4095c3e75c3c45c3a25c3805c35e5c33c5c31a5c2f95c2d75c2b55,
        0xc2945c2735c2515c2305c20f5c1ee5c1cd5c1ac5c18b5c16a5c14a5c1295c109,
        0x5c0e85c0c85c0a85c0885c0685c0485c0285c0085bfe85bfc95bfa95bf8a5bf6,
        0xa5bf4b5bf2c5bf0d5beee5becf5beb05be915be725be545be355be175bdf85bd,
        0xda5bdbc5bd9e5bd805bd625bd445bd265bd085bceb5bccd5bcb05bc925bc755b,
        0xc585bc3b5bc1e5bc015bbe45bbc75bbaa5bb8e5bb715bb555bb385bb1c5bb005,
        0xbae45bac85baac5ba905ba745ba585ba3d5ba215ba065b9ea5b9cf5b9b45b998,
        0x5b97d5b9625b9475b92d5b9125b8f75b8dc5b8c25b8a85b88d5b8735b8595b83,
        0xf5b8255b80b5b7f15b7d75b7bd5b7a45b78a5b7715b7575b73e5b7255b70c5b6,
        0xf25b6d95b6c15b6a85b68f5b6765b65e5b6455b62d5b6145b5fc5b5e45b5cc5b,
        0x5b45b59c5b5845b56c5b5555b53d5b5255b50e5b4f75b4df5b4c85b4b15b49a5,
        0xb4835b46c5b4555b43e5b4285b4115b3fb5b3e45b3ce5b3b75b3a15b38b5b375,
        0x5b35f5b3495b3345b31e5b3085b2f35b2dd5b2c85b2b25b29d5b2885b2735b25,
        0xe5b2495b2345b21f5b20b5b1f65b1e25b1cd5b1b95b1a55b1905b17c5b1685b1,
        0x545b1405b12d5b1195b1055b0f25b0de5b0cb5b0b75b0a45b0915b07e5b06b5b,
        0x0585b0455b0325b0205b00d5affb5afe85afd65afc35afb15af9f5af8d5af7b5,
        0xaf695af575af465af345af225af115aeff5aeee5aedd5aecc5aebb5aeaa5ae99,
        0x5ae885ae775ae665ae565ae455ae355ae245ae145ae045adf45ade45add45adc,
        0x45adb45ada45ad955ad855ad765ad665ad575ad485ad395ad2a5ad1b5ad0c5ac,
        0xfd5acee5acdf5acd15acc25acb45aca65ac975ac895ac7b5ac6d5ac5f5ac515a,
        0xc445ac365ac285ac1b5ac0d5ac005abf35abe65abd85abcb5abbe5abb25aba55,
        0xab985ab8b5ab7f5ab725ab665ab5a5ab4e5ab425ab365ab2a5ab1e5ab125ab06,
        0x5aafb5aaef5aae45aad85aacd5aac25aab75aaac5aaa15aa965aa8b5aa805aa7,
        0x65aa6b5aa615aa565aa4c5aa425aa385aa2e5aa245aa1a5aa105aa075a9fd5a9,
        0xf45a9ea5a9e15a9d85a9ce5a9c55a9bc5a9b35a9ab5a9a25a9995a9915a9885a,
        0x9805a9785a96f5a9675a95f5a9575a94f5a9485a9405a9385a9315a9295a9225,
        0xa91b5a9145a90d5a9065a8ff5a8f85a8f15a8eb5a8e45a8de5a8d75a8d15a8cb,
        0x5a8c55a8bf5a8b95a8b35a8ad5a8a85a8a25a89d5a8975a8925a88d5a8885a88,
        0x35a87e5a8795a8745a8705a86b5a8675a8625a85e5a85a5a8565a8525a84e5a8,
        0x4a5a8465a8435a83f5a83c5a8385a8355a8325a82f5a82c5a8295a8265a8245a,
        0x8215a81f5a81c5a81a5a8185a8165a8145a8125a8105a80e5a80d5a80b5a80a5,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x65c0065bfe65bfb65bf765bf165be965be065bd665bca65bbc65bae65b9d65b8,
        0xc65b7865b6465b4e65b3665b1e65b0465ae865acb65aad65a8d65a6c65a4a65a,
        0x2665a02659dc659b46598b65962659376590a658dd658ae6587e6584d6581b65,
        0x7e8657b46577f6574865711656d86569f6566465629655ec655af65570655316,
        0x54f1654b06546e6542b653e7653a26535d65317652d06528865240651f7651ad,
        0x6516365117650cb6507f6503264fe464f9564f4664ef764ea764e5664e0564db,
        0x364d6064d0e64cba64c6764c1264bbe64b6964b1364abd64a6764a10649b9649,
        0x626490a648b26485964800647a76474e646f46469a64640645e66458b6453064,
        0x4d56447a6441e643c2643666430a642ae64251641f5641986413b640de640816,
        0x402363fc663f6963f0b63ead63e4f63df263d9463d3663cd863c7a63c1b63bbd,
        0x63b5f63b0163aa363a44639e6639886392a638cb6386d6380f637b063752636f,
        0x46369663638635da6357c6351e634c06346263404633a663348632eb6328d632,
        0x30631d26317563118630ba6305d6300062fa362f4762eea62e8d62e3162dd462,
        0xd7862d1c62cc062c6462c0862bac62b5162af562a9a62a3f629e4629896292e6,
        0x28d3628796281e627c46276a62710626b66265c62603625a962550624f76249e,
        0x62445623ec623946233b622e36228b62233621db621846212c620d56207e6202,
        0x761fd061f7a61f2361ecd61e7761e2161dcb61d7561d2061cca61c7561c2061b,
        0xcb61b7761b2261ace61a7a61a26619d26197e6192b618d76188461831617de61,
        0x78c61739616e76169561643615f16159f6154e614fd614ab6145a6140a613b96,
        0x136961318612c86127861229611d96118a6113a610eb6109c6104e60fff60fb1,
        0x60f6260f1460ec660e7960e2b60dde60d9160d4460cf760caa60c5d60c1160bc,
        0x560b7960b2d60ae160a9660a4a609ff609b4609696091f608d46088a6083f607,
        0xf5607ab6076260718606cf606866063c605f4605ab605626051a604d26048960,
        0x441603fa603b26036b60323602dc602956024e60208601c16017b60135600ef6,
        0x00a9600636001d5ffd85ff935ff4e5ff095fec45fe7f5fe3b5fdf75fdb25fd6e,
        0x5fd2a5fce75fca35fc605fc1d5fbd95fb965fb545fb115face5fa8c5fa4a5fa0,
        0x85f9c65f9845f9425f9015f8c05f87f5f83d5f7fd5f7bc5f77b5f73b5f6fa5f6,
        0xba5f67a5f63a5f5fb5f5bb5f57c5f53c5f4fd5f4be5f47f5f4415f4025f3c35f,
        0x3855f3475f3095f2cb5f28d5f2505f2125f1d55f1985f15a5f11e5f0e15f0a45,
        0xf0685f02b5efef5efb35ef775ef3b5eeff5eec45ee885ee4d5ee125edd75ed9c,
        0x5ed615ed265ecec5ecb15ec775ec3d5ec035ebc95eb8f5eb565eb1c5eae35eaa,
        0x95ea705ea375e9fe5e9c65e98d5e9555e91c5e8e45e8ac5e8745e83c5e8045e7,
        0xcd5e7955e75e5e7275e6f05e6b95e6825e64b5e6155e5de5e5a85e5715e53b5e,
        0x5055e4cf5e49a5e4645e42e5e3f95e3c45e38f5e35a5e3255e2f05e2bb5e2865,
        0xe2525e21e5e1e95e1b55e1815e14d5e11a5e0e65e0b35e07f5e04c5e0195dfe6,
        0x5dfb35df805df4d5df1a5dee85deb65de835de515de1f5dded5ddbb5dd8a5dd5,
        0x85dd265dcf55dcc45dc935dc625dc315dc005dbcf5db9e5db6e5db3e5db0d5da,
        0xdd5daad5da7d5da4d5da1d5d9ee5d9be5d98f5d9605d9305d9015d8d25d8a35d,
        0x8755d8465d8175d7e95d7bb5d78c5d75e5d7305d7025d6d45d6a75d6795d64b5,
        0xd61e5d5f15d5c35d5965d5695d53c5d5105d4e35d4b65d48a5d45d5d4315d405,
        0x5d3d95d3ad5d3815d3555d3295d2fe5d2d25d2a75d27c5d2505d2255d1fa5d1c,
        0xf5d1a55d17a5d14f5d1255d0fa5d0d05d0a65d07c5d0525d0285cffe5cfd45cf,
        0xab5cf815cf585cf2e5cf055cedc5ceb35ce8a5ce615ce385ce105cde75cdbf5c,
        0xd965cd6e5cd465cd1e5ccf65ccce5cca65cc7e5cc565cc2f5cc075cbe05cbb95,
        0xcb925cb6b5cb445cb1d5caf65cacf5caa95ca825ca5c5ca355ca0f5c9e95c9c3,
        0x5c99d5c9775c9515c92c5c9065c8e05c8bb5c8965c8715c84b5c8265c8015c7d,
        0xc5c7b85c7935c76e5c74a5c7255c7015c6dd5c6b95c6955c6715c64d5c6295c6,
        0x055c5e25c5be5c59b5c5775c5545c5315c50e5c4eb5c4c85c4a55c4825c45f5c,
        0x43d5c41a5c3f85c3d65c3b35c3915c36f5c34d5c32b5c30a5c2e85c2c65c2a55,
        0xc2835c2625c2415c21f5c1fe5c1dd5c1bc5c19b5c17b5c15a5c1395c1195c0f8,
        0x5c0d85c0b85c0985c0785c0585c0385c0185bff85bfd85bfb95bf995bf7a5bf5,
        0xb5bf3b5bf1c5befd5bede5bebf5bea05be825be635be445be265be085bde95bd,
        0xcb5bdad5bd8f5bd715bd535bd355bd175bcfa5bcdc5bcbf5bca15bc845bc675b,
        0xc495bc2c5bc0f5bbf25bbd65bbb95bb9c5bb805bb635bb475bb2a5bb0e5baf25,
        0xbad65baba5ba9e5ba825ba665ba4a5ba2f5ba135b9f85b9dc5b9c15b9a65b98b,
        0x5b9705b9555b93a5b91f5b9045b8ea5b8cf5b8b55b89a5b8805b8665b84c5b83,
        0x25b8185b7fe5b7e45b7ca5b7b05b7975b77d5b7645b74b5b7315b7185b6ff5b6,
        0xe65b6cd5b6b45b69b5b6835b66a5b6515b6395b6215b6085b5f05b5d85b5c05b,
        0x5a85b5905b5785b5605b5495b5315b51a5b5025b4eb5b4d45b4bc5b4a55b48e5,
        0xb4775b4605b44a5b4335b41c5b4065b3ef5b3d95b3c35b3ac5b3965b3805b36a,
        0x5b3545b33e5b3295b3135b2fd5b2e85b2d25b2bd5b2a85b2935b27e5b2685b25,
        0x45b23f5b22a5b2155b2005b1ec5b1d75b1c35b1af5b19a5b1865b1725b15e5b1,
        0x4a5b1365b1235b10f5b0fb5b0e85b0d45b0c15b0ae5b09b5b0875b0745b0615b,
        0x04f5b03c5b0295b0165b0045aff15afdf5afcd5afba5afa85af965af845af725,
        0xaf605af4e5af3d5af2b5af1a5af085aef75aee65aed45aec35aeb25aea15ae90,
        0x5ae7f5ae6f5ae5e5ae4e5ae3d5ae2d5ae1c5ae0c5adfc5adec5addc5adcc5adb,
        0xc5adac5ad9d5ad8d5ad7e5ad6e5ad5f5ad4f5ad405ad315ad225ad135ad045ac,
        0xf65ace75acd85acca5acbb5acad5ac9f5ac905ac825ac745ac665ac585ac4a5a,
        0xc3d5ac2f5ac225ac145ac075abf95abec5abdf5abd25abc55abb85abab5ab9e5,
        0xab925ab855ab795ab6c5ab605ab545ab485ab3c5ab305ab245ab185ab0c5ab00,
        0x5aaf55aae95aade5aad35aac75aabc5aab15aaa65aa9b5aa905aa865aa7b5aa7,
        0x05aa665aa5c5aa515aa475aa3d5aa335aa295aa1f5aa155aa0c5aa025a9f85a9,
        0xef5a9e65a9dc5a9d35a9ca5a9c15a9b85a9af5a9a65a99e5a9955a98d5a9845a,
        0x97c5a9735a96b5a9635a95b5a9535a94c5a9445a93c5a9355a92d5a9265a91f5,
        0xa9175a9105a9095a9025a8fb5a8f55a8ee5a8e75a8e15a8da5a8d45a8ce5a8c8,
        0x5a8c25a8bc5a8b65a8b05a8ab5a8a55a89f5a89a5a8955a88f5a88a5a8855a88,
        0x05a87b5a8775a8725a86d5a8695a8655a8605a85c5a8585a8545a8505a84c5a8,
        0x485a8455a8415a83e5a83a5a8375a8345a8315a82e5a82b5a8285a8255a8225a,
        0x8205a81e5a81b5a8195a8175a8155a8135a8115a80f5a80d5a80c5a80a5a8095,
        0xa8085a8075a8055a8045a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 119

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
        checkHeight grid (reachTick 74 119) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 119 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 119 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 119 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P119
