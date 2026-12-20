import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787f6787da787aa7876878713786af78638785b27851d78479783c77830,
        0xa782407816c7808e77fa777eb877dc277cc677bc477abd779b3778a477792776,
        0x7e775697745177339772207710676fed76ed476dbb76ca476b8d76a777696376,
        0x8507673f7663076522764167630c76205760ff75ffb75efa75dfa75cfd75c027,
        0x5b0975a137591f7582d7573d75650755647547b75394752b0751cd750ed7500e,
        0x74f3274e5874d8074caa74bd674b0474a347496574899747cf74706746407457,
        0xb744b8743f67433774279741bd741027404973f9273edc73e2873d7673cc573c,
        0x1573b6773abb73a1073966738bd7381773771736cd7362a73588734e87344973,
        0x3ab7330f73274731da73141730a97301272f7d72ee972e5572dc372d3272ca27,
        0x2c1372b8572af872a6d729e272958728cf72847727c07273a726b572630725ad,
        0x7252b724a972428723a872329722ab7222e721b172136720bb7204071fc771f4,
        0xe71ed771e5f71de971d7371cfe71c8a71c1771ba471b3271ac071a50719e0719,
        0x70719017189371826717b97174d716e1716767160c715a271539714d07146871,
        0x4017139a71334712ce7126971204711a07113c710d9710777101570fb470f537,
        0x0ef270e9270e3370dd470d7570d1770cba70c5d70c0070ba470b4870aed70a93,
        0x70a38709de709857092c708d47087b70824707cd707767071f706c9706747061,
        0xe705ca7057570521704ce7047a70427703d57038370331702e07028f7023e701,
        0xee7019e7014e700ff700b070062700146ffc66ff786ff2b6fede6fe926fe466f,
        0xdfa6fdae6fd636fd186fcce6fc846fc3a6fbf06fba76fb5e6fb156facd6fa856,
        0xfa3d6f9f56f9ae6f9676f9206f8da6f8946f84e6f8096f7c46f77f6f73a6f6f5,
        0x6f6b16f66d6f62a6f5e66f5a36f5616f51e6f4dc6f49a6f4586f4166f3d56f39,
        0x46f3536f3136f2d26f2926f2526f2136f1d46f1946f1566f1176f0d96f09a6f0,
        0x5c6f01f6efe16efa46ef676ef2a6eeed6eeb16ee756ee396edfd6edc26ed866e,
        0xd4b6ed106ecd66ec9b6ec616ec276ebed6ebb36eb7a6eb416eb086eacf6ea966,
        0xea5e6ea256e9ed6e9b56e97e6e9466e90f6e8d86e8a16e86a6e8346e7fd6e7c7,
        0x6e7916e75b6e7256e6f06e6bb6e6866e6516e61c6e5e76e5b36e57f6e54b6e51,
        0x76e4e36e4af6e47c6e4496e4166e3e36e3b06e37d6e34b6e3196e2e76e2b56e2,
        0x836e2516e2206e1ef6e1be6e18d6e15c6e12b6e0fb6e0ca6e09a6e06a6e03a6e,
        0x00a6dfdb6dfab6df7c6df4d6df1e6deef6dec06de926de636de356de076ddd96,
        0xddab6dd7d6dd506dd226dcf56dcc86dc9b6dc6e6dc416dc146dbe86dbbc6db8f,
        0x6db636db376db0c6dae06dab46da896da5e6da326da076d9dc6d9b26d9876d95,
        0xc6d9326d9086d8de6d8b46d88a6d8606d8366d80d6d7e36d7ba6d7916d7686d7,
        0x3f6d7166d6ed6d6c56d69c6d6746d64c6d6246d5fc6d5d46d5ac6d5846d55d6d,
        0x5356d50e6d4e76d4c06d4996d4726d44b6d4256d3fe6d3d86d3b16d38b6d3656,
        0xd33f6d3196d2f36d2ce6d2a86d2836d25d6d2386d2136d1ee6d1c96d1a46d180,
        0x6d15b6d1366d1126d0ee6d0c96d0a56d0816d05d6d03a6d0166cff26cfcf6cfa,
        0xc6cf886cf656cf426cf1f6cefc6ced96ceb66ce946ce716ce4f6ce2d6ce0a6cd,
        0xe86cdc66cda46cd826cd616cd3f6cd1d6ccfc6ccda6ccb96cc986cc776cc566c,
        0xc356cc146cbf36cbd36cbb26cb916cb716cb516cb316cb106caf06cad06cab16,
        0xca916ca716ca516ca326ca126c9f36c9d46c9b56c9966c9776c9586c9396c91a,
        0x6c8fb6c8dd6c8be6c8a06c8826c8636c8456c8276c8096c7eb6c7cd6c7af6c79,
        0x26c7746c7576c7396c71c6c6ff6c6e16c6c46c6a76c68a6c66d6c6516c6346c6,
        0x176c5fb6c5de6c5c26c5a56c5896c56d6c5516c5356c5196c4fd6c4e16c4c66c,
        0x4aa6c48e6c4736c4576c43c6c4216c4066c3ea6c3cf6c3b46c39a6c37f6c3646,
        0xc3496c32f6c3146c2fa6c2df6c2c56c2ab6c2916c2766c25c6c2426c2296c20f,
        0x6c1f56c1db6c1c26c1a86c18f6c1756c15c6c1436c12a6c1116c0f86c0df6c0c,
        0x66c0ad6c0946c07b6c0636c04a6c0326c0196c0016bfe96bfd06bfb86bfa06bf,
        0x886bf706bf586bf416bf296bf116befa6bee26becb6beb36be9c6be856be6d6b,
        0xe566be3f6be286be116bdfa6bde36bdcd6bdb66bd9f6bd896bd726bd5c6bd456,
        0xbd2f6bd196bd036bced6bcd76bcc16bcab6bc956bc7f6bc696bc546bc3e6bc28,
        0x6bc136bbfe6bbe86bbd36bbbe6bba96bb936bb7e6bb696bb546bb406bb2b6bb1,
        0x66bb016baed6bad86bac46baaf6ba9b6ba876ba726ba5e6ba4a6ba366ba226ba,
        0x0e6b9fa6b9e66b9d36b9bf6b9ab6b9986b9846b9716b95d6b94a6b9376b9236b,
        0x9106b8fd6b8ea6b8d76b8c46b8b16b89e6b88c6b8796b8666b8546b8416b82f6,
        0xb81c6b80a6b7f86b7e56b7d36b7c16b7af6b79d6b78b6b7796b7676b7556b744,
        0x6b7326b7206b70f6b6fd6b6ec6b6db6b6c96b6b86b6a76b6966b6846b6736b66,
        0x26b6526b6416b6306b61f6b60e6b5fe6b5ed6b5dd6b5cc6b5bc6b5ab6b59b6b5,
        0x8b6b57a6b56a6b55a6b54a6b53a6b52a6b51a6b50b6b4fb6b4eb6b4db6b4cc6b,
        0x4bc6b4ad6b49d6b48e6b47f6b46f6b4606b4516b4426b4336b4246b4156b4066,
        0xb3f76b3e86b3da6b3cb6b3bc6b3ae6b39f6b3916b3826b3746b3666b3586b349,
        0x6b33b6b32d6b31f6b3116b3036b2f56b2e86b2da6b2cc6b2bf6b2b16b2a36b29,
        0x66b2886b27b6b26e6b2606b2536b2466b2396b22c6b21f6b2126b2056b1f86b1,
        0xeb6b1df6b1d26b1c56b1b96b1ac6b1a06b1936b1876b17b6b16e6b1626b1566b,
        0x14a6b13e6b1326b1266b11a6b10e6b1026b0f76b0eb6b0df6b0d46b0c86b0bd6,
        0xb0b16b0a66b09b6b08f6b0846b0796b06e6b0636b0586b04d6b0426b0376b02c,
        0x6b0226b0176b00c6b0026aff76afed6afe26afd86afce6afc46afb96afaf6afa,
        0x56af9b6af916af876af7d6af736af6a6af606af566af4d6af436af396af306af,
        0x276af1d6af146af0b6af016aef86aeef6aee66aedd6aed46aecb6aec26aeba6a,
        0xeb16aea86aea06ae976ae8f6ae866ae7e6ae756ae6d6ae656ae5d6ae546ae4c6,
        0xae446ae3c6ae346ae2d6ae256ae1d6ae156ae0e6ae066adfe6adf76adef6ade8,
        0x6ade16add96add26adcb6adc46adbd6adb66adaf6ada86ada16ad9a6ad936ad8,
        0xd6ad866ad7f6ad796ad726ad6c6ad666ad5f6ad596ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad236ad1d6ad186ad126ad0d6ad076ad026acfc6acf76a,
        0xcf26acec6ace76ace26acdd6acd86acd36acce6acc96acc56acc06acbb6acb76,
        0xacb26acad6aca96aca56aca06ac9c6ac986ac946ac8f6ac8b6ac876ac836ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac696ac666ac636ac5f6ac5c6ac596ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fb787e8787c2787897873e786e178673785f578567784ca7842078368782a,
        0x5781d6780fc7801977f2f77e3c77d4377c4477b3f77a377792a7781a77707775,
        0xf2774dc773c4772ab771927707876f5f76e4776d2f76c1776b01769ec768d976,
        0x7c7766b6765a87649b7639076287761817607c75f7975e7975d7b75c7f75b857,
        0x5a8d75998758a5757b4756c6755d9754ef75407753217523e7515c7507d74fa0,
        0x74ec474deb74d1474c3f74b6c74a9b749cc748ff748337476a746a2745dd7451,
        0x97445674396742d77421a7415f740a573fed73f3773e8273dcf73d1d73c6d73b,
        0xbe73b1173a65739ba739117386a737c37371f7367b735d97353873498733fa73,
        0x35d732c1732267318d730f47305d72fc772f3272e9f72e0c72d7a72cea72c5a7,
        0x2bcc72b3f72ab272a277299d729137288b728037277d726f772672725ef7256c,
        0x724ea72468723e872369722ea7226c721ef72173720f87207d7200471f8b71f1,
        0x271e9b71e2471dae71d3971cc471c5071bdd71b6b71af971a8871a17719a8719,
        0x39718ca7185c717ef7178371717716ac71641715d77156d715047149c7143471,
        0x3cd71367713017129b71236711d27116e7110b710a87104670fe470f8370f227,
        0x0ec270e6270e0370da470d4670ce870c8b70c2e70bd270b7670b1b70ac070a65,
        0x70a0b709b27095870900708a770850707f8707a17074a706f47069e70649705f,
        0x47059f7054b704f7704a470451703fe703ac7035a70308702b77026670216701,
        0xc67017670127700d8700897003b6ffed6ff9f6ff526ff056feb86fe6c6fe206f,
        0xdd46fd896fd3e6fcf36fca96fc5f6fc156fbcb6fb826fb396faf16faa96fa616,
        0xfa196f9d26f98b6f9446f8fd6f8b76f8716f82b6f7e66f7a16f75c6f7186f6d3,
        0x6f68f6f64c6f6086f5c56f5826f53f6f4fd6f4bb6f4796f4376f3f66f3b46f37,
        0x46f3336f2f26f2b26f2726f2336f1f36f1b46f1756f1366f0f86f0b96f07b6f0,
        0x3d6f0006efc26ef856ef486ef0c6eecf6ee936ee576ee1b6eddf6eda46ed696e,
        0xd2e6ecf36ecb86ec7e6ec446ec0a6ebd06eb976eb5d6eb246eaeb6eab26ea7a6,
        0xea416ea096e9d16e99a6e9626e92b6e8f36e8bc6e8856e84f6e8186e7e26e7ac,
        0x6e7766e7406e70b6e6d56e6a06e66b6e6366e6026e5cd6e5996e5656e5316e4f,
        0xd6e4c96e4966e4626e42f6e3fc6e3c96e3976e3646e3326e3006e2ce6e29c6e2,
        0x6a6e2396e2076e1d66e1a56e1746e1436e1136e0e26e0b26e0826e0526e0226d,
        0xff36dfc36df946df646df356df066ded86dea96de7a6de4c6de1e6ddf06ddc26,
        0xdd946dd666dd396dd0c6dcde6dcb16dc846dc576dc2b6dbfe6dbd26dba56db79,
        0x6db4d6db216daf66daca6da9f6da736da486da1d6d9f26d9c76d99c6d9726d94,
        0x76d91d6d8f36d8c96d89f6d8756d84b6d8216d7f86d7cf6d7a56d77c6d7536d7,
        0x2a6d7026d6d96d6b06d6886d6606d6386d6106d5e86d5c06d5986d5706d5496d,
        0x5226d4fa6d4d36d4ac6d4856d45f6d4386d4116d3eb6d3c46d39e6d3786d3526,
        0xd32c6d3066d2e06d2bb6d2956d2706d24b6d2266d2006d1db6d1b76d1926d16d,
        0x6d1496d1246d1006d0dc6d0b76d0936d06f6d04c6d0286d0046cfe16cfbd6cf9,
        0xa6cf776cf536cf306cf0d6ceeb6cec86cea56ce836ce606ce3e6ce1b6cdf96cd,
        0xd76cdb56cd936cd716cd506cd2e6cd0d6cceb6ccca6cca86cc876cc666cc456c,
        0xc246cc046cbe36cbc26cba26cb816cb616cb416cb206cb006cae06cac06caa16,
        0xca816ca616ca426ca226ca036c9e36c9c46c9a56c9866c9676c9486c9296c90b,
        0x6c8ec6c8ce6c8af6c8916c8726c8546c8366c8186c7fa6c7dc6c7be6c7a16c78,
        0x36c7656c7486c72b6c70d6c6f06c6d36c6b66c6996c67c6c65f6c6426c6266c6,
        0x096c5ec6c5d06c5b46c5976c57b6c55f6c5436c5276c50b6c4ef6c4d36c4b86c,
        0x49c6c4816c4656c44a6c42e6c4136c3f86c3dd6c3c26c3a76c38c6c3716c3576,
        0xc33c6c3216c3076c2ec6c2d26c2b86c29e6c2846c2696c24f6c2366c21c6c202,
        0x6c1e86c1cf6c1b56c19c6c1826c1696c14f6c1366c11d6c1046c0eb6c0d26c0b,
        0x96c0a06c0886c06f6c0566c03e6c0266c00d6bff56bfdd6bfc46bfac6bf946bf,
        0x7c6bf646bf4d6bf356bf1d6bf056beee6bed66bebf6bea76be906be796be626b,
        0xe4b6be346be1d6be066bdef6bdd86bdc16bdab6bd946bd7e6bd676bd516bd3a6,
        0xbd246bd0e6bcf86bce26bccc6bcb66bca06bc8a6bc746bc5e6bc496bc336bc1e,
        0x6bc086bbf36bbde6bbc86bbb36bb9e6bb896bb746bb5f6bb4a6bb356bb206bb0,
        0xc6baf76bae36bace6baba6baa56ba916ba7d6ba686ba546ba406ba2c6ba186ba,
        0x046b9f06b9dc6b9c96b9b56b9a16b98e6b97a6b9676b9546b9406b92d6b91a6b,
        0x9076b8f36b8e06b8cd6b8bb6b8a86b8956b8826b8706b85d6b84a6b8386b8256,
        0xb8136b8016b7ee6b7dc6b7ca6b7b86b7a66b7946b7826b7706b75e6b74d6b73b,
        0x6b7296b7186b7066b6f56b6e36b6d26b6c16b6af6b69e6b68d6b67c6b66b6b65,
        0xa6b6496b6386b6276b6176b6066b5f56b5e56b5d46b5c46b5b36b5a36b5936b5,
        0x836b5726b5626b5526b5426b5326b5226b5126b5036b4f36b4e36b4d46b4c46b,
        0x4b56b4a56b4966b4866b4776b4686b4596b4496b43a6b42b6b41c6b40d6b3ff6,
        0xb3f06b3e16b3d26b3c46b3b56b3a76b3986b38a6b37b6b36d6b35f6b3516b342,
        0x6b3346b3266b3186b30a6b2fc6b2ef6b2e16b2d36b2c56b2b86b2aa6b29d6b28,
        0xf6b2826b2746b2676b25a6b24d6b2406b2326b2256b2186b20c6b1ff6b1f26b1,
        0xe56b1d86b1cc6b1bf6b1b36b1a66b19a6b18d6b1816b1756b1686b15c6b1506b,
        0x1446b1386b12c6b1206b1146b1086b0fd6b0f16b0e56b0da6b0ce6b0c36b0b76,
        0xb0ac6b0a06b0956b08a6b07f6b0746b0686b05d6b0526b0486b03d6b0326b027,
        0x6b01c6b0126b0076affd6aff26afe86afdd6afd36afc96afbe6afb46afaa6afa,
        0x06af966af8c6af826af786af6e6af656af5b6af516af486af3e6af356af2b6af,
        0x226af196af0f6af066aefd6aef46aeeb6aee26aed96aed06aec76aebe6aeb56a,
        0xead6aea46ae9b6ae936ae8a6ae826ae7a6ae716ae696ae616ae596ae506ae486,
        0xae406ae386ae306ae296ae216ae196ae116ae0a6ae026adfb6adf36adec6ade4,
        0x6addd6add66adcf6adc76adc06adb96adb26adab6ada46ad9e6ad976ad906ad8,
        0x96ad836ad7c6ad766ad6f6ad696ad626ad5c6ad566ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad266ad206ad1b6ad156ad0f6ad0a6ad046acff6acfa6acf46a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc26acbd6acb96acb46,
        0xacb06acab6aca76aca26ac9e6ac9a6ac966ac926ac8d6ac896ac856ac826ac7e,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac226ac206ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 194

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
        checkHeight grid (reachTick 139 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 194 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 194 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 194 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 194 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 194 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 194 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P194
