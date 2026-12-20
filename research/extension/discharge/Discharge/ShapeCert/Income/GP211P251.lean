import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bf986be486bc286b9286b5686b0d86ab786a57869eb86974868f38686,
        0x9867d78673c8669a865f2865438648f863d6863198625886194860cc8600285f,
        0x3785e6985d9b85ccb85bfa85b2985a5885988858b7857e785717856488557a85,
        0x4ad853e1853168524c85184850bd84ff884f3484e7184db184cf184c3484b788,
        0x4abd84a058494e84898847e48473284682845d3845268447b843d18432884282,
        0x841dd841398409783ff783f5883eba83e1e83d8483ceb83c5383bbd83b2883a9,
        0x583a0383972838e383855837c88373c836b283629835a18351b8349583411833,
        0x8e8330c8328b8320b8318d8310f830938301782f9d82f2382eab82e3382dbd82,
        0xd4782cd382c5f82bed82b7b82b0a82a9a82a2b829bc8294f828e2828778280c8,
        0x27a182738826cf82668826018259a82535824d08246c82409823a682344822e3,
        0x8228282222821c38216482106820a98204c81ff081f9581f3a81ee081e8681e2,
        0xd81dd481d7d81d2581cce81c7881c2281bcd81b7981b2581ad181a7e81a2b819,
        0xd98198881937818e68189681847817f8817a98175b8170d816c0816738162781,
        0x5db8158f81544814fa814af814658141c813d38138b81342812fb812b38126c8,
        0x1226811df8119a811548110f810ca810868104280ffe80fbb80f7880f3580ef3,
        0x80eb180e7080e2e80ded80dad80d6d80d2d80ced80cae80c6f80c3080bf280bb,
        0x480b7680b3880afb80abe80a8280a4580a09809ce80992809578091c808e2808,
        0xa78086d80834807fa807c1807888074f80717806de806a68066f806378060080,
        0x5c9805928055c80526804f0804ba804848044f8041a803e5803b18037c803488,
        0x0314802e0802ad8027a8024780214801e1801af8017d8014b80119800e7800b6,
        0x8008580054800237fff27ffc27ff927ff627ff327ff037fed37fea47fe757fe4,
        0x67fe177fde97fdbb7fd8c7fd5f7fd317fd037fcd67fca97fc7c7fc4f7fc227fb,
        0xf67fbc97fb9d7fb717fb457fb197faee7fac37fa977fa6c7fa427fa177f9ec7f,
        0x9c27f9987f96e7f9447f91a7f8f07f8c77f89e7f8747f84b7f8237f7fa7f7d17,
        0xf7a97f7817f7587f7307f7097f6e17f6b97f6927f66b7f6437f61c7f5f67f5cf,
        0x7f5a87f5827f55c7f5357f50f7f4e97f4c47f49e7f4787f4537f42e7f4097f3e,
        0x47f3bf7f39a7f3757f3517f32c7f3087f2e47f2c07f29c7f2787f2547f2317f2,
        0x0d7f1ea7f1c77f1a47f1817f15e7f13b7f1197f0f67f0d47f0b27f08f7f06d7f,
        0x04b7f02a7f0087efe67efc57efa37ef827ef617ef407ef1f7eefe7eedd7eebd7,
        0xee9c7ee7c7ee5b7ee3b7ee1b7edfb7eddb7edbb7ed9b7ed7c7ed5c7ed3d7ed1d,
        0x7ecfe7ecdf7ecc07eca17ec827ec637ec457ec267ec087ebe97ebcb7ebad7eb8,
        0xf7eb717eb537eb357eb177eafa7eadc7eabf7eaa17ea847ea677ea4a7ea2d7ea,
        0x107e9f37e9d67e9ba7e99d7e9817e9647e9487e92c7e9107e8f37e8d77e8bc7e,
        0x8a07e8847e8687e84d7e8317e8167e7fb7e7df7e7c47e7a97e78e7e7737e7587,
        0xe73e7e7237e7087e6ee7e6d37e6b97e69f7e6857e66a7e6507e6367e61d7e603,
        0x7e5e97e5cf7e5b67e59c7e5837e5697e5507e5377e51e7e5047e4eb7e4d37e4b,
        0xa7e4a17e4887e46f7e4577e43e7e4267e40e7e3f57e3dd7e3c57e3ad7e3957e3,
        0x7d7e3657e34d7e3357e31e7e3067e2ee7e2d77e2c07e2a87e2917e27a7e2637e,
        0x24b7e2347e21d7e2077e1f07e1d97e1c27e1ac7e1957e17f7e1687e1527e13c7,
        0xe1257e10f7e0f97e0e37e0cd7e0b77e0a17e08b7e0767e0607e04a7e0357e01f,
        0x7e00a7dff47dfdf7dfca7dfb57df9f7df8a7df757df607df4b7df377df227df0,
        0xd7def87dee47decf7debb7dea67de927de7e7de697de557de417de2d7de197de,
        0x057ddf17dddd7ddc97ddb57dda27dd8e7dd7a7dd677dd537dd407dd2d7dd197d,
        0xd067dcf37dce07dccd7dcba7dca77dc947dc817dc6e7dc5b7dc487dc367dc237,
        0xdc107dbfe7dbeb7dbd97dbc77dbb47dba27db907db7e7db6c7db5a7db487db36,
        0x7db247db127db007daee7dadd7dacb7dab97daa87da967da857da747da627da5,
        0x17da407da2e7da1d7da0c7d9fb7d9ea7d9d97d9c87d9b77d9a77d9967d9857d9,
        0x747d9647d9537d9437d9327d9227d9117d9017d8f17d8e17d8d07d8c07d8b07d,
        0x8a07d8907d8807d8707d8607d8517d8417d8317d8217d8127d8027d7f37d7e37,
        0xd7d47d7c47d7b57d7a67d7967d7877d7787d7697d75a7d74b7d73c7d72d7d71e,
        0x7d70f7d7007d6f17d6e27d6d47d6c57d6b67d6a87d6997d68b7d67c7d66e7d66,
        0x07d6517d6437d6357d6277d6197d60b7d5fd7d5ef7d5e17d5d37d5c57d5b77d5,
        0xa97d59b7d58e7d5807d5727d5657d5577d54a7d53c7d52f7d5227d5147d5077d,
        0x4fa7d4ed7d4df7d4d27d4c57d4b87d4ab7d49e7d4917d4847d4787d46b7d45e7,
        0xd4517d4457d4387d42b7d41f7d4127d4067d3f97d3ed7d3e17d3d47d3c87d3bc,
        0x7d3b07d3a47d3987d38b7d37f7d3737d3677d35c7d3507d3447d3387d32c7d32,
        0x17d3157d3097d2fe7d2f27d2e77d2db7d2d07d2c47d2b97d2ae7d2a27d2977d2,
        0x8c7d2817d2767d26b7d2607d2557d24a7d23f7d2347d2297d21e7d2137d2097d,
        0x1fe7d1f37d1e97d1de7d1d37d1c97d1bf7d1b47d1aa7d19f7d1957d18b7d1807,
        0xd1767d16c7d1627d1587d14e7d1447d13a7d1307d1267d11c7d1127d1097d0ff,
        0x7d0f57d0eb7d0e27d0d87d0cf7d0c57d0bc7d0b27d0a97d09f7d0967d08d7d08,
        0x37d07a7d0717d0687d05f7d0567d04d7d0447d03b7d0327d0297d0207d0177d0,
        0x0e7d0067cffd7cff47cfeb7cfe37cfda7cfd27cfc97cfc17cfb87cfb07cfa87c,
        0xf9f7cf977cf8f7cf877cf7f7cf767cf6e7cf667cf5e7cf567cf4e7cf467cf3f7,
        0xcf377cf2f7cf277cf1f7cf187cf107cf087cf017cef97cef27ceea7cee37cedc,
        0x7ced47cecd7cec67cebe7ceb77ceb07cea97cea27ce9b7ce947ce8d7ce867ce7,
        0xf7ce787ce717ce6a7ce637ce5d7ce567ce4f7ce497ce427ce3b7ce357ce2e7ce,
        0x287ce227ce1b7ce157ce0f7ce087ce027cdfc7cdf67cdf07cde97cde37cddd7c,
        0xdd77cdd17cdcc7cdc67cdc07cdba7cdb47cdaf7cda97cda37cd9e7cd987cd937,
        0xcd8d7cd887cd827cd7d7cd777cd727cd6d7cd677cd627cd5d7cd587cd537cd4e,
        0x7cd497cd447cd3f7cd3a7cd357cd307cd2b7cd277cd227cd1d7cd197cd147cd0,
        0xf7cd0b7cd067cd027ccfd7ccf97ccf57ccf07ccec7cce87cce47ccdf7ccdb7cc,
        0xd77ccd37cccf7cccb7ccc77ccc37ccbf7ccbb7ccb87ccb47ccb07ccac7cca97c,
        0xca57cca27cc9e7cc9b7cc977cc947cc907cc8d7cc8a7cc867cc837cc807cc7d7,
        0xcc7a7cc777cc747cc717cc6e7cc6b7cc687cc657cc627cc5f7cc5d7cc5a7cc57,
        0x7cc557cc527cc4f7cc4d7cc4b7cc487cc467cc437cc417cc3f7cc3d7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc277cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc167cc147cc137cc127cc117cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bfd86bef86bd386baa86b7486b3186ae286a8786a20869af86933868ae8682,
        0x086789866eb866458659a864e98643286377862b8861f58612f8606785f9c85e,
        0xcf85e0185d3285c6285b9185ac0859ef8591e8584e8577e856af855e08551385,
        0x4468537b852b0851e7851208505a84f9584ed284e1084d5084c9284bd584b1a8,
        0x4a60849a8848f28483e8478b846d98462a8457c844d0844258437c842d58422f,
        0x8418a840e88404683fa783f0883e6c83dd183d3783c9f83c0883b7283ade83a4,
        0xb839ba8392a8389b8380e83782836f78366d835e58355e834d883453833cf833,
        0x4d832cb8324b831cc8314e830d08305582fda82f6082ee782e6f82df882d8282,
        0xd0d82c9982c2682bb382b4282ad282a62829f38298582918828ac82841827d68,
        0x276d827048269b82634825cd82567825028249e8243a823d78237582313822b2,
        0x82252821f28219382135820d78207a8201e81fc281f6781f0d81eb381e5981e0,
        0x181da881d5181cfa81ca381c4d81bf881ba381b4f81afb81aa781a5581a02819,
        0xb18195f8190e818be8186e8181f817d08178281734816e6816998164d8160181,
        0x5b58156a8151f814d48148a81441813f8813af813668131e812d781290812498,
        0x1202811bc8117781131810ed810a8810648102080fdd80f9980f5780f1480ed2,
        0x80e9080e4f80e0e80dcd80d8d80d4d80d0d80ccd80c8e80c4f80c1180bd380b9,
        0x580b5780b1a80add80aa080a6480a27809ec809b0809758093a808ff808c5808,
        0x8a8085080817807dd807a48076b80733806fa806c28068b806538061c805e580,
        0x5ae80577805418050b804d58049f8046a8043580400803cb80396803628032e8,
        0x02fa802c780293802608022d801fa801c880196801648013280100800cf8009d,
        0x8006c8003b8000b7ffda7ffaa7ff7a7ff4a7ff1a7feeb7febb7fe8c7fe5d7fe2,
        0xf7fe007fdd27fda47fd757fd487fd1a7fced7fcbf7fc927fc657fc387fc0c7fb,
        0xdf7fbb37fb877fb5b7fb2f7fb047fad87faad7fa827fa577fa2c7fa027f9d77f,
        0x9ad7f9837f9597f92f7f9057f8dc7f8b27f8897f8607f8377f80e7f7e57f7bd7,
        0xf7957f76c7f7447f71c7f6f57f6cd7f6a67f67e7f6577f6307f6097f5e27f5bc,
        0x7f5957f56f7f5487f5227f4fc7f4d67f4b17f48b7f4667f4407f41b7f3f67f3d,
        0x17f3ac7f3887f3637f33e7f31a7f2f67f2d27f2ae7f28a7f2667f2437f21f7f1,
        0xfc7f1d97f1b57f1927f16f7f14d7f12a7f1077f0e57f0c37f0a07f07e7f05c7f,
        0x03a7f0197eff77efd57efb47ef937ef717ef507ef2f7ef0e7eeee7eecd7eeac7,
        0xee8c7ee6b7ee4b7ee2b7ee0b7edeb7edcb7edab7ed8b7ed6c7ed4c7ed2d7ed0e,
        0x7ecef7eccf7ecb07ec927ec737ec547ec357ec177ebf97ebda7ebbc7eb9e7eb8,
        0x07eb627eb447eb267eb097eaeb7eacd7eab07ea937ea757ea587ea3b7ea1e7ea,
        0x017e9e57e9c87e9ab7e98f7e9727e9567e93a7e91e7e9017e8e57e8ca7e8ae7e,
        0x8927e8767e85b7e83f7e8247e8087e7ed7e7d27e7b77e79c7e7817e7667e74b7,
        0xe7307e7167e6fb7e6e17e6c67e6ac7e6927e6787e65d7e6437e6297e6107e5f6,
        0x7e5dc7e5c27e5a97e58f7e5767e55d7e5437e52a7e5117e4f87e4df7e4c67e4a,
        0xd7e4947e47c7e4637e44b7e4327e41a7e4017e3e97e3d17e3b97e3a17e3897e3,
        0x717e3597e3417e3297e3127e2fa7e2e37e2cb7e2b47e29d7e2857e26e7e2577e,
        0x2407e2297e2127e1fb7e1e47e1ce7e1b77e1a07e18a7e1737e15d7e1477e1307,
        0xe11a7e1047e0ee7e0d87e0c27e0ac7e0967e0807e06b7e0557e03f7e02a7e014,
        0x7dfff7dfea7dfd47dfbf7dfaa7df957df807df6b7df567df417df2c7df177df0,
        0x37deee7ded97dec57deb07de9c7de887de737de5f7de4b7de377de237de0f7dd,
        0xfb7dde77ddd37ddbf7ddac7dd987dd847dd717dd5d7dd4a7dd367dd237dd107d,
        0xcfc7dce97dcd67dcc37dcb07dc9d7dc8a7dc777dc647dc527dc3f7dc2c7dc1a7,
        0xdc077dbf57dbe27dbd07dbbe7dbab7db997db877db757db637db517db3f7db2d,
        0x7db1b7db097daf77dae67dad47dac27dab17da9f7da8e7da7c7da6b7da5a7da4,
        0x87da377da267da157da047d9f37d9e27d9d17d9c07d9af7d99e7d98d7d97d7d9,
        0x6c7d95c7d94b7d93a7d92a7d91a7d9097d8f97d8e97d8d87d8c87d8b87d8a87d,
        0x8987d8887d8787d8687d8587d8497d8397d8297d81a7d80a7d7fa7d7eb7d7db7,
        0xd7cc7d7bd7d7ad7d79e7d78f7d77f7d7707d7617d7527d7437d7347d7257d716,
        0x7d7077d6f97d6ea7d6db7d6cc7d6be7d6af7d6a17d6927d6847d6757d6677d65,
        0x97d64a7d63c7d62e7d6207d6127d6047d5f67d5e87d5da7d5cc7d5be7d5b07d5,
        0xa27d5957d5877d5797d56c7d55e7d5517d5437d5367d5287d51b7d50e7d5007d,
        0x4f37d4e67d4d97d4cc7d4bf7d4b27d4a57d4987d48b7d47e7d4717d4647d4587,
        0xd44b7d43e7d4327d4257d4197d40c7d4007d3f37d3e77d3db7d3ce7d3c27d3b6,
        0x7d3aa7d39e7d3917d3857d3797d36d7d3627d3567d34a7d33e7d3327d3277d31,
        0xb7d30f7d3047d2f87d2ec7d2e17d2d67d2ca7d2bf7d2b37d2a87d29d7d2927d2,
        0x867d27b7d2707d2657d25a7d24f7d2447d2397d22e7d2247d2197d20e7d2037d,
        0x1f97d1ee7d1e37d1d97d1ce7d1c47d1b97d1af7d1a57d19a7d1907d1867d17b7,
        0xd1717d1677d15d7d1537d1497d13f7d1357d12b7d1217d1177d10d7d1047d0fa,
        0x7d0f07d0e77d0dd7d0d37d0ca7d0c07d0b77d0ad7d0a47d09b7d0917d0887d07,
        0xf7d0767d06c7d0637d05a7d0517d0487d03f7d0367d02d7d0247d01b7d0137d0,
        0x0a7d0017cff87cff07cfe77cfdf7cfd67cfce7cfc57cfbd7cfb47cfac7cfa47c,
        0xf9b7cf937cf8b7cf837cf7a7cf727cf6a7cf627cf5a7cf527cf4a7cf427cf3b7,
        0xcf337cf2b7cf237cf1c7cf147cf0c7cf057cefd7cef67ceee7cee77cedf7ced8,
        0x7ced07cec97cec27cebb7ceb37ceac7cea57ce9e7ce977ce907ce897ce827ce7,
        0xb7ce747ce6e7ce677ce607ce597ce537ce4c7ce457ce3f7ce387ce327ce2b7ce,
        0x257ce1e7ce187ce127ce0b7ce057cdff7cdf97cdf37cdec7cde67cde07cdda7c,
        0xdd47cdcf7cdc97cdc37cdbd7cdb77cdb17cdac7cda67cda07cd9b7cd957cd907,
        0xcd8a7cd857cd7f7cd7a7cd757cd6f7cd6a7cd657cd607cd5b7cd557cd507cd4b,
        0x7cd467cd417cd3c7cd377cd337cd2e7cd297cd247cd207cd1b7cd167cd127cd0,
        0xd7cd097cd047cd007ccfb7ccf77ccf27ccee7ccea7cce67cce17ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc17ccbd7ccba7ccb67ccb27ccae7ccab7cca77c,
        0xca37cca07cc9c7cc997cc957cc927cc8f7cc8b7cc887cc857cc827cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc617cc5e7cc5b7cc597cc56,
        0x7cc537cc517cc4e7cc4c7cc497cc477cc457cc427cc407cc3e7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc287cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc187cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 251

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
        checkHeight grid (reachTick 211 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P251
