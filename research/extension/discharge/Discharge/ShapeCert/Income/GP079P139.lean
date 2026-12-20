import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P139

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006abfd6abf46abe66abd16abb76ab976ab716ab466ab166aae06aaa46aa6,
        0x46aa1e6a9d36a9836a92e6a8d56a8776a8146a7ad6a7426a6d36a6606a5e96a5,
        0x6e6a4f06a46f6a3ea6a3626a2d76a2496a1b86a1256a08f69ff769f5c69ec069,
        0xe2169d8069cde69c3969b9369aec69a4469999698ee6984269794696e6696366,
        0x9586694d56942469372692bf6920c69158690a468ff068f3b68e8768dd268d1d,
        0x68c6868bb368afe68a4968994688df6882a68776686c26860e6855a684a7683f,
        0x4683416828f681dd6812c6807b67fca67f1a67e6b67dbb67d0d67c5f67bb167b,
        0x0467a58679ac6790067856677ab6770267659675b16750967462673bb6731567,
        0x270671cb671276708466fe166f3f66e9e66dfd66d5d66cbd66c1e66b8066ae26,
        0x6a45669a96690d66873667d86673e666a56660d66575664de66447663b26631c,
        0x66288661f466160660ce6603b65faa65f1965e8965df965d6a65cdb65c4d65bc,
        0x065b3365aa765a1c65991659076587d657f46576b656e36565c655d56554e654,
        0xc965443653bf6533b652b765234651b265130650ae6502d64fad64f2d64eae64,
        0xe2f64db164d3364cb664c3964bbd64b4164ac564a4b649d064957648dd648656,
        0x47ec64774646fd646866460f6459964524644af6443a643c664352642df6426c,
        0x641fa6418864116640a56403463fc463f5463ee563e7663e0763d9963d2c63cb,
        0xe63c5163be563b7963b0d63aa263a37639cc63962638f86388f63826637bd637,
        0x55636ed636866361f635b863551634eb6348663420633bc63357632f36328f63,
        0x22b631c86316563103630a16303f62fdd62f7c62f1b62ebb62e5b62dfb62d9b6,
        0x2d3c62cdd62c7f62c2162bc362b6562b0862aab62a4e629f2629966293a628df,
        0x6288462829627ce627746271a626c0626676260e625b56255d62505624ad6245,
        0x5623fe623a762350622f9622a36224d621f7621a26214d620f8620a36204f61f,
        0xfb61fa761f5361f0061ead61e5a61e0761db561d6361d1161cc061c6e61c1d61,
        0xbcd61b7c61b2c61adc61a8c61a3c619ed6199e6194f61900618b261864618166,
        0x17c86177a6172d616e06169361647615fa615ae6156261517614cb6148061435,
        0x613ea613a0613556130b612c1612776122e611e56119b611536110a610c16107,
        0x96103160fe960fa260f5a60f1360ecc60e8560e3e60df860db260d6c60d2660c,
        0xe060c9b60c5560c1060bcb60b8760b4260afe60aba60a7660a32609ee609ab60,
        0x96860925608e26089f6085d6081a607d8607966075460713606d1606906064f6,
        0x060e605ce6058d6054d6050d604cd6048d6044d6040d603ce6038f6035060311,
        0x602d2602946025660218601d96019c6015e60120600e3600a6600696002c5ffe,
        0xf5ffb35ff765ff3a5fefe5fec25fe865fe4b5fe0f5fdd45fd995fd5e5fd235fc,
        0xe85fcae5fc735fc395fbff5fbc55fb8b5fb525fb185fadf5faa65fa6d5fa345f,
        0x9fb5f9c25f98a5f9525f9195f8e15f8a95f8725f83a5f8035f7cb5f7945f75d5,
        0xf7265f6ef5f6b95f6825f64c5f6165f5e05f5aa5f5745f53e5f5095f4d35f49e,
        0x5f4695f4345f3ff5f3ca5f3965f3615f32d5f2f95f2c55f2915f25d5f2295f1f,
        0x65f1c25f18f5f15c5f1295f0f65f0c35f0905f05e5f02b5eff95efc75ef955ef,
        0x635ef315eeff5eece5ee9d5ee6b5ee3a5ee095edd85eda75ed775ed465ed165e,
        0xce55ecb55ec855ec555ec255ebf65ebc65eb965eb675eb385eb095eada5eaab5,
        0xea7c5ea4d5ea1f5e9f05e9c25e9945e9665e9385e90a5e8dc5e8af5e8815e854,
        0x5e8265e7f95e7cc5e79f5e7725e7465e7195e6ec5e6c05e6945e6685e63c5e61,
        0x05e5e45e5b85e58c5e5615e5355e50a5e4df5e4b45e4895e45e5e4335e4095e3,
        0xde5e3b45e3895e35f5e3355e30b5e2e15e2b75e28d5e2645e23a5e2115e1e85e,
        0x1be5e1955e16c5e1435e11b5e0f25e0c95e0a15e0785e0505e0285e0005dfd85,
        0xdfb05df885df615df395df125deea5dec35de9c5de755de4e5de275de005ddda,
        0x5ddb35dd8d5dd665dd405dd1a5dcf45dcce5dca85dc825dc5c5dc375dc115dbe,
        0xc5dbc65dba15db7c5db575db325db0d5dae95dac45da9f5da7b5da575da325da,
        0x0e5d9ea5d9c65d9a25d97e5d95b5d9375d9145d8f05d8cd5d8aa5d8875d8645d,
        0x8415d81e5d7fb5d7d85d7b65d7935d7715d74e5d72c5d70a5d6e85d6c65d6a45,
        0xd6835d6615d63f5d61e5d5fc5d5db5d5ba5d5995d5785d5575d5365d5155d4f4,
        0x5d4d45d4b35d4935d4735d4525d4325d4125d3f25d3d25d3b25d3935d3735d35,
        0x45d3345d3155d2f65d2d65d2b75d2985d2795d25a5d23c5d21d5d1fe5d1e05d1,
        0xc25d1a35d1855d1675d1495d12b5d10d5d0ef5d0d15d0b45d0965d0795d05b5d,
        0x03e5d0215d0045cfe75cfca5cfad5cf905cf745cf575cf3a5cf1e5cf025cee55,
        0xcec95cead5ce915ce755ce595ce3e5ce225ce065cdeb5cdcf5cdb45cd995cd7e,
        0x5cd625cd475cd2d5cd125ccf75ccdc5ccc25cca75cc8d5cc725cc585cc3e5cc2,
        0x45cc0a5cbf05cbd65cbbc5cba35cb895cb6f5cb565cb3d5cb235cb0a5caf15ca,
        0xd85cabf5caa65ca8d5ca755ca5c5ca445ca2b5ca135c9fa5c9e25c9ca5c9b25c,
        0x99a5c9825c96a5c9535c93b5c9245c90c5c8f55c8dd5c8c65c8af5c8985c8815,
        0xc86a5c8535c83c5c8265c80f5c7f95c7e25c7cc5c7b65c79f5c7895c7735c75d,
        0x5c7475c7325c71c5c7065c6f15c6db5c6c65c6b15c69b5c6865c6715c65c5c64,
        0x75c6335c61e5c6095c5f55c5e05c5cc5c5b75c5a35c58f5c57b5c5675c5535c5,
        0x3f5c52b5c5185c5045c4f15c4dd5c4ca5c4b65c4a35c4905c47d5c46a5c4575c,
        0x4445c4325c41f5c40c5c3fa5c3e85c3d55c3c35c3b15c39f5c38d5c37b5c3695,
        0xc3575c3455c3345c3225c3115c3005c2ee5c2dd5c2cc5c2bb5c2aa5c2995c288,
        0x5c2785c2675c2565c2465c2355c2255c2155c2055c1f55c1e55c1d55c1c55c1b,
        0x55c1a65c1965c1865c1775c1685c1585c1495c13a5c12b5c11c5c10d5c0fe5c0,
        0xf05c0e15c0d35c0c45c0b65c0a75c0995c08b5c07d5c06f5c0615c0535c0465c,
        0x0385c02b5c01d5c0105c0025bff55bfe85bfdb5bfce5bfc15bfb45bfa75bf9b5,
        0xbf8e5bf825bf755bf695bf5d5bf515bf445bf385bf2d5bf215bf155bf095befe,
        0x5bef25bee75bedc5bed05bec55beba5beaf5bea45be995be8f5be845be795be6,
        0xf5be645be5a5be505be465be3c5be325be285be1e5be145be0a5be015bdf75bd,
        0xee5bde55bddb5bdd25bdc95bdc05bdb75bdaf5bda65bd9d5bd955bd8c5bd845b,
        0xd7c5bd735bd6b5bd635bd5b5bd535bd4c5bd445bd3c5bd355bd2d5bd265bd1f5,
        0xbd185bd115bd0a5bd035bcfc5bcf55bcee5bce85bce15bcdb5bcd55bccf5bcc9,
        0x5bcc25bcbd5bcb75bcb15bcab5bca65bca05bc9b5bc965bc905bc8b5bc865bc8,
        0x15bc7c5bc785bc735bc6e5bc6a5bc655bc615bc5d5bc595bc555bc515bc4d5bc,
        0x495bc465bc425bc3f5bc3b5bc385bc355bc325bc2e5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc155bc135bc125bc105bc0e5bc0c5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6abff6abf96abed6abdb6abc46aba76ab846ab5c6ab2e6aafb6aac26aa846aa4,
        0x16a9f86a9ab6a9586a9016a8a66a8456a7e16a7786a70b6a69a6a6246a5ac6a5,
        0x2f6a4af6a42c6a3a66a31c6a28f6a2006a16e6a0da6a04369fa969f0e69e7069,
        0xdd069d2f69c8b69be669b4069a98699ee6994469898697eb6973d6968e695de6,
        0x952d6947c693ca6931869265691b2690fe6904a68f9568ee168e2c68d7768cc2,
        0x68c0d68b5868aa3689ee6893968884687d06871c68668685b4685006844d6839,
        0xa682e86823668184680d36802267f7267ec267e1367d6467cb667c0867b5a67a,
        0xae67a0167956678ab6780067756676ad676046755c674b56740e67368672c267,
        0x21d67179670d56703266f9066eee66e4d66dac66d0d66c6d66bcf66b3166a946,
        0x69f76695b668c0668256678b666f266659665c16652966492663fc66367662d2,
        0x6623d661aa661176608465ff265f6165ed165e4165db165d2265c9465c0765b7,
        0xa65aed65a62659d66594c658c265838657af657276569f65618655916550b654,
        0x86654016537c652f965275651f365170650ef6506e64fed64f6d64eed64e6e64,
        0xdf064d7264cf464c7764bfb64b7f64b0364a8864a0d649936491a648a1648286,
        0x47b064738646c16464b645d46455f644e964474644006438c64319642a564233,
        0x641c16414f640de6406d63ffc63f8c63f1d63ead63e3f63dd063d6263cf563c8,
        0x863c1b63baf63b4363ad763a6c63a01639976392d638c36385a637f163789637,
        0x21636b963652635eb635856351e634b963453633ee6338963325632c16325d63,
        0x1fa6319763134630d2630706300e62fad62f4c62eeb62e8b62e2b62dcb62d6c6,
        0x2d0d62cae62c5062bf262b9462b3662ad962a7d62a20629c4629686290c628b1,
        0x62856627fb627a162747626ed626946263b625e26258962531624d9624816242,
        0x9623d26237b62324622ce6227862222621cc6217762122620cd620796202561f,
        0xd161f7d61f2961ed661e8361e3161dde61d8c61d3a61ce861c9761c4661bf561,
        0xba461b5461b0461ab461a6461a14619c56197661927618d96188b6183d617ef6,
        0x17a16175461707616ba6166d61621615d4615886153d614f1614a66145a61410,
        0x613c56137a61330612e66129c6125361209611c0611776112e610e66109d6105,
        0x56100d60fc560f7e60f3660eef60ea860e6260e1b60dd560d8f60d4960d0360c,
        0xbd60c7860c3360bee60ba960b6460b2060adc60a9860a5460a10609cc6098960,
        0x94660903608c06087e6083b607f9607b76077560734606f2606b1606706062f6,
        0x05ee605ad6056d6052d604ec604ad6046d6042d603ee603af6036f60331602f2,
        0x602b36027560237601f8601bb6017d6013f60102600c4600876004a6000e5ffd,
        0x15ff955ff585ff1c5fee05fea45fe695fe2d5fdf25fdb65fd7b5fd405fd065fc,
        0xcb5fc915fc565fc1c5fbe25fba85fb6e5fb355fafb5fac25fa895fa505fa175f,
        0x9df5f9a65f96e5f9355f8fd5f8c55f88d5f8565f81e5f7e75f7b05f7785f7425,
        0xf70b5f6d45f69d5f6675f6315f5fb5f5c55f58f5f5595f5235f4ee5f4b95f483,
        0x5f44e5f4195f3e55f3b05f37b5f3475f3135f2df5f2ab5f2775f2435f20f5f1d,
        0xc5f1a85f1755f1425f10f5f0dc5f0aa5f0775f0445f0125efe05efae5ef7c5ef,
        0x4a5ef185eee75eeb55ee845ee535ee225edf15edc05ed8f5ed5e5ed2e5ecfd5e,
        0xccd5ec9d5ec6d5ec3d5ec0d5ebde5ebae5eb7f5eb4f5eb205eaf15eac25ea935,
        0xea655ea365ea085e9d95e9ab5e97d5e94f5e9215e8f35e8c55e8985e86a5e83d,
        0x5e8105e7e35e7b65e7895e75c5e72f5e7035e6d65e6aa5e67e5e6525e6265e5f,
        0xa5e5ce5e5a25e5775e54b5e5205e4f55e4c95e49e5e4735e4495e41e5e3f35e3,
        0xc95e39e5e3745e34a5e3205e2f65e2cc5e2a25e2795e24f5e2265e1fc5e1d35e,
        0x1aa5e1815e1585e12f5e1065e0de5e0b55e08d5e0645e03c5e0145dfec5dfc45,
        0xdf9c5df755df4d5df255defe5ded75deaf5de885de615de3a5de145dded5ddc6,
        0x5dda05dd795dd535dd2d5dd075dce15dcbb5dc955dc6f5dc495dc245dbfe5dbd,
        0x95dbb45db8f5db6a5db455db205dafb5dad65dab25da8d5da695da445da205d9,
        0xfc5d9d85d9b45d9905d96d5d9495d9255d9025d8df5d8bb5d8985d8755d8525d,
        0x82f5d80c5d7ea5d7c75d7a45d7825d7605d73d5d71b5d6f95d6d75d6b55d6935,
        0xd6725d6505d62f5d60d5d5ec5d5ca5d5a95d5885d5675d5465d5255d5055d4e4,
        0x5d4c45d4a35d4835d4625d4425d4225d4025d3e25d3c25d3a35d3835d3635d34,
        0x45d3245d3055d2e65d2c75d2a85d2895d26a5d24b5d22c5d20e5d1ef5d1d15d1,
        0xb25d1945d1765d1585d13a5d11c5d0fe5d0e05d0c35d0a55d0885d06a5d04d5d,
        0x0305d0125cff55cfd85cfbb5cf9f5cf825cf655cf495cf2c5cf105cef45ced75,
        0xcebb5ce9f5ce835ce675ce4b5ce305ce145cdf95cddd5cdc25cda65cd8b5cd70,
        0x5cd555cd3a5cd1f5cd045ccea5cccf5ccb45cc9a5cc805cc655cc4b5cc315cc1,
        0x75cbfd5cbe35cbc95cbaf5cb965cb7c5cb635cb495cb305cb175cafe5cae55ca,
        0xcc5cab35ca9a5ca815ca685ca505ca375ca1f5ca075c9ee5c9d65c9be5c9a65c,
        0x98e5c9765c95f5c9475c92f5c9185c9005c8e95c8d25c8bb5c8a35c88c5c8755,
        0xc85f5c8485c8315c81a5c8045c7ed5c7d75c7c15c7aa5c7945c77e5c7685c752,
        0x5c73d5c7275c7115c6fc5c6e65c6d15c6bb5c6a65c6915c67c5c6675c6525c63,
        0xd5c6285c6145c5ff5c5ea5c5d65c5c25c5ad5c5995c5855c5715c55d5c5495c5,
        0x355c5215c50e5c4fa5c4e75c4d35c4c05c4ad5c49a5c4875c4745c4615c44e5c,
        0x43b5c4285c4165c4035c3f15c3de5c3cc5c3ba5c3a85c3965c3845c3725c3605,
        0xc34e5c33d5c32b5c31a5c3085c2f75c2e65c2d45c2c35c2b25c2a15c2915c280,
        0x5c26f5c25f5c24e5c23e5c22d5c21d5c20d5c1fd5c1ed5c1dd5c1cd5c1bd5c1a,
        0xd5c19e5c18e5c17f5c16f5c1605c1515c1425c1335c1245c1155c1065c0f75c0,
        0xe85c0da5c0cb5c0bd5c0af5c0a05c0925c0845c0765c0685c05a5c04d5c03f5c,
        0x0315c0245c0165c0095bffc5bfef5bfe15bfd45bfc75bfbb5bfae5bfa15bf945,
        0xbf885bf7c5bf6f5bf635bf575bf4b5bf3e5bf335bf275bf1b5bf0f5bf045bef8,
        0x5beed5bee15bed65becb5bec05beb55beaa5be9f5be945be895be7f5be745be6,
        0xa5be5f5be555be4b5be415be375be2d5be235be195be0f5be065bdfc5bdf35bd,
        0xe95bde05bdd75bdce5bdc55bdbc5bdb35bdaa5bda25bd995bd905bd885bd805b,
        0xd775bd6f5bd675bd5f5bd575bd4f5bd485bd405bd395bd315bd2a5bd225bd1b5,
        0xbd145bd0d5bd065bcff5bcf85bcf25bceb5bce55bcde5bcd85bcd25bccc5bcc6,
        0x5bcc05bcba5bcb45bcae5bca95bca35bc9e5bc985bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc755bc715bc6c5bc685bc635bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x475bc445bc405bc3d5bc395bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc145bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 139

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
        checkHeight grid (reachTick 79 139) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 139 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 139 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 139 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 139 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 139 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P139
