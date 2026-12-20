import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fd767f6767e9767d8767c1767a676786767617673776709766d67669,
        0xe7666376623765de765967654a764fa764a77644f763f47639776335762d1762,
        0x69761ff7619276123760b17603c75fc675f4d75ed275e5675dd775d5775cd575,
        0xc5275bcd75b4775ac075a37759ae75924758997580d75780756f375665755d67,
        0x5548754b875429753997530975279751e875158750c77503774fa674f1674e85,
        0x74df574d6574cd574c4674bb674b2774a9974a0a7497c748ef74861747d47474,
        0x8746bc74630745a57451b74491744077437e742f57426d741e67415e740d8740,
        0x5273fcd73f4873ec473e4073dbd73d3b73cb973c3773bb773b3773ab773a3873,
        0x9ba7393c738bf73842737c67374b736d073656735dc73563734eb73473733fc7,
        0x33857330f7329973224731b07313c730c97305672fe472f7272f0172e9172e21,
        0x72db272d4372cd572c6772bfa72b8d72b2172ab572a4a729e0729767290c728a,
        0x37283b727d37276c727057269e72638725d37256e72509724a572442723de723,
        0x7c7231a722b872257721f67219672136720d6720787201971fbb71f5d71f0071,
        0xea371e4771deb71d9071d3471cda71c7f71c2671bcc71b7371b1a71ac271a6a7,
        0x1a13719bc719657190f718b9718637180e717ba7176571711716bd7166a71617,
        0x715c57157271520714cf7147e7142d713dc7138c7133c712ed7129e7124f7120,
        0x0711b27116471117710ca7107d7103070fe470f9870f4c70f0170eb670e6b70e,
        0x2170dd770d8d70d4470cfb70cb270c6970c2170bd970b9170b4970b0270abb70,
        0xa7570a2e709e8709a27095d70917708d27088e7084970805707c17077d7073a7,
        0x06f7706b4706717062f705ec705aa7056970527704e6704a57046470424703e4,
        0x703a47036470324702e5702a67026770228701ea701ac7016e70130700f3700b,
        0x5700787003b6ffff6ffc26ff866ff4a6ff0e6fed36fe976fe5c6fe216fde76fd,
        0xac6fd726fd386fcfe6fcc46fc8a6fc516fc186fbdf6fba66fb6e6fb356fafd6f,
        0xac56fa8d6fa566fa1e6f9e76f9b06f9796f9426f90c6f8d66f89f6f86a6f8346,
        0xf7fe6f7c96f7936f75e6f7296f6f56f6c06f68c6f6586f6236f5f06f5bc6f588,
        0x6f5556f5226f4ef6f4bc6f4896f4576f4246f3f26f3c06f38e6f35c6f32b6f2f,
        0x96f2c86f2976f2666f2356f2046f1d46f1a36f1736f1436f1136f0e36f0b46f0,
        0x846f0556f0266eff76efc86ef996ef6a6ef3c6ef0d6eedf6eeb16ee836ee566e,
        0xe286edfa6edcd6eda06ed736ed466ed196ecec6ecc06ec936ec676ec3b6ec0f6,
        0xebe36ebb76eb8c6eb606eb356eb0a6eadf6eab46ea896ea5e6ea336ea096e9df,
        0x6e9b46e98a6e9606e9376e90d6e8e36e8ba6e8906e8676e83e6e8156e7ec6e7c,
        0x36e79b6e7726e74a6e7216e6f96e6d16e6a96e6816e65a6e6326e60a6e5e36e5,
        0xbc6e5956e56e6e5476e5206e4f96e4d26e4ac6e4866e45f6e4396e4136e3ed6e,
        0x3c76e3a16e37c6e3566e3316e30c6e2e66e2c16e29c6e2776e2526e22e6e2096,
        0xe1e56e1c06e19c6e1786e1546e1306e10c6e0e86e0c46e0a16e07d6e05a6e037,
        0x6e0136dff06dfcd6dfaa6df886df656df426df206defd6dedb6deb96de966de7,
        0x46de526de316de0f6dded6ddcc6ddaa6dd896dd676dd466dd256dd046dce36dc,
        0xc26dca16dc816dc606dc406dc1f6dbff6dbde6dbbe6db9e6db7e6db5e6db3f6d,
        0xb1f6daff6dae06dac06daa16da826da626da436da246da056d9e66d9c86d9a96,
        0xd98a6d96c6d94d6d92f6d9116d8f26d8d46d8b66d8986d87a6d85c6d83f6d821,
        0x6d8046d7e66d7c96d7ab6d78e6d7716d7546d7376d71a6d6fd6d6e06d6c46d6a,
        0x76d68a6d66e6d6526d6356d6196d5fd6d5e16d5c56d5a96d58d6d5716d5556d5,
        0x3a6d51e6d5036d4e76d4cc6d4b16d4966d47a6d45f6d4446d42a6d40f6d3f46d,
        0x3d96d3bf6d3a46d38a6d36f6d3556d33b6d3216d3066d2ec6d2d26d2b96d29f6,
        0xd2856d26b6d2526d2386d21f6d2056d1ec6d1d36d1b96d1a06d1876d16e6d155,
        0x6d13d6d1246d10b6d0f26d0da6d0c16d0a96d0906d0786d0606d0486d0306d01,
        0x86d0006cfe86cfd06cfb86cfa06cf896cf716cf5a6cf426cf2b6cf136cefc6ce,
        0xe56cece6ceb76cea06ce896ce726ce5b6ce446ce2e6ce176ce016cdea6cdd46c,
        0xdbd6cda76cd916cd7b6cd646cd4e6cd386cd236cd0d6ccf76cce16cccb6ccb66,
        0xcca06cc8b6cc756cc606cc4b6cc356cc206cc0b6cbf66cbe16cbcc6cbb76cba2,
        0x6cb8e6cb796cb646cb506cb3b6cb276cb126cafe6caea6cad56cac16caad6ca9,
        0x96ca856ca716ca5d6ca4a6ca366ca226ca0e6c9fb6c9e76c9d46c9c06c9ad6c9,
        0x9a6c9876c9736c9606c94d6c93a6c9276c9146c9026c8ef6c8dc6c8c96c8b76c,
        0x8a46c8926c87f6c86d6c85b6c8486c8366c8246c8126c8006c7ee6c7dc6c7ca6,
        0xc7b86c7a76c7956c7836c7726c7606c74f6c73d6c72c6c71b6c7096c6f86c6e7,
        0x6c6d66c6c56c6b46c6a36c6926c6816c6716c6606c64f6c63f6c62e6c61e6c60,
        0xd6c5fd6c5ec6c5dc6c5cc6c5bc6c5ac6c59c6c58c6c57c6c56c6c55c6c54c6c5,
        0x3c6c52d6c51d6c50e6c4fe6c4ef6c4df6c4d06c4c16c4b16c4a26c4936c4846c,
        0x4756c4666c4576c4486c4396c42a6c41c6c40d6c3fe6c3f06c3e16c3d36c3c46,
        0xc3b66c3a86c39a6c38b6c37d6c36f6c3616c3536c3456c3376c3296c31c6c30e,
        0x6c3006c2f36c2e56c2d76c2ca6c2bd6c2af6c2a26c2956c2876c27a6c26d6c26,
        0x06c2536c2466c2396c22c6c2206c2136c2066c1fa6c1ed6c1e06c1d46c1c86c1,
        0xbb6c1af6c1a36c1966c18a6c17e6c1726c1666c15a6c14e6c1426c1366c12b6c,
        0x11f6c1136c1086c0fc6c0f06c0e56c0da6c0ce6c0c36c0b86c0ac6c0a16c0966,
        0xc08b6c0806c0756c06a6c05f6c0556c04a6c03f6c0356c02a6c01f6c0156c00b,
        0x6c0006bff66bfeb6bfe16bfd76bfcd6bfc36bfb96bfaf6bfa56bf9b6bf916bf8,
        0x76bf7e6bf746bf6a6bf616bf576bf4e6bf446bf3b6bf326bf286bf1f6bf166bf,
        0x0d6bf046befb6bef26bee96bee06bed76becf6bec66bebd6beb56beac6bea46b,
        0xe9b6be936be8a6be826be7a6be726be696be616be596be516be496be426be3a6,
        0xbe326be2a6be236be1b6be136be0c6be046bdfd6bdf66bdee6bde76bde06bdd9,
        0x6bdd16bdca6bdc36bdbc6bdb66bdaf6bda86bda16bd9a6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x316bd2b6bd256bd206bd1a6bd146bd0f6bd096bd046bcff6bcf96bcf46bcef6b,
        0xcea6bce56bce06bcdb6bcd66bcd16bccc6bcc86bcc36bcbe6bcba6bcb56bcb16,
        0xbcac6bca86bca46bc9f6bc9b6bc976bc936bc8f6bc8b6bc876bc836bc7f6bc7c,
        0x6bc786bc746bc716bc6d6bc6a6bc666bc636bc5f6bc5c6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc416bc3f6bc3c6bc396bc376bc346bc326bc2f6bc,
        0x2d6bc2b6bc296bc276bc246bc226bc206bc1e6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0e6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767ff767fa767f0767e0767cc767b476796767737674c76720766ef766ba7668,
        0x17664376600765ba7657076522764d07647b76422763c576366763037629d762,
        0x34761c97615a760e9760767600175f8975f0f75e9475e1675d9675d1675c9375,
        0xc0f75b8a75b0375a7b759f375969758de75853757c675739756ac7561e7558f7,
        0x550075470753e175351752c075230751a07510f7507f74fee74f5e74ecd74e3d,
        0x74dad74d1d74c8d74bfe74b6f74ae074a51749c374935748a87481b7478e7470,
        0x274676745eb74560744d57444b743c274339742b174229741a27411b74095740,
        0x0f73f8a73f0673e8273dfe73d7c73cf973c7873bf773b7673af773a77739f973,
        0x97b738fd7388073804737887370d73693736197359f73527734af73437733c07,
        0x334a732d47325f731ea73176731027308f7301d72fab72f3a72ec972e5972de9,
        0x72d7a72d0c72c9e72c3072bc372b5772aeb72a8072a15729ab72941728d87286,
        0xf728077279f72738726d17266b72605725a07253b724d77247372410723ad723,
        0x4b722e97228772226721c67216672106720a77204871fea71f8c71f2f71ed271,
        0xe7571e1971dbd71d6271d0771cad71c5271bf971ba071b4771aee71a9671a3f7,
        0x19e7719907193a718e47188e71839717e47178f7173b716e77169471641715ee,
        0x7159b71549714f8714a67145571404713b47136471315712c57127671228711d,
        0x97118b7113e710f0710a3710567100a70fbe70f7270f2770edc70e9170e4670d,
        0xfc70db270d6870d1f70cd670c8d70c4570bfd70bb570b6d70b2670adf70a9870,
        0xa5170a0b709c57097f7093a708f5708b07086b70827707e37079f7075b707187,
        0x06d570692706507060d705cb7058a7054870507704c6704857044470404703c4,
        0x703847034470305702c5702867024870209701cb7018d7014f70111700d47009,
        0x77005a7001d6ffe16ffa46ff686ff2c6fef16feb56fe7a6fe3f6fe046fdc96fd,
        0x8f6fd556fd1b6fce16fca76fc6e6fc346fbfb6fbc36fb8a6fb516fb196fae16f,
        0xaa96fa716fa3a6fa036f9cb6f9956f95e6f9276f8f16f8bb6f8846f84f6f8196,
        0xf7e36f7ae6f7796f7446f70f6f6da6f6a66f6726f63d6f60a6f5d66f5a26f56f,
        0x6f53b6f5086f4d56f4a26f4706f43d6f40b6f3d96f3a76f3756f3436f3126f2e,
        0x06f2af6f27e6f24d6f21c6f1ec6f1bb6f18b6f15b6f12b6f0fb6f0cb6f09c6f0,
        0x6c6f03d6f00e6efdf6efb06ef826ef536ef256eef66eec86ee9a6ee6c6ee3f6e,
        0xe116ede46edb66ed896ed5c6ed2f6ed036ecd66ecaa6ec7d6ec516ec256ebf96,
        0xebcd6eba26eb766eb4b6eb1f6eaf46eac96ea9e6ea736ea496ea1e6e9f46e9ca,
        0x6e99f6e9756e94b6e9226e8f86e8ce6e8a56e87c6e8526e8296e8006e7d86e7a,
        0xf6e7866e75e6e7356e70d6e6e56e6bd6e6956e66d6e6466e61e6e5f76e5cf6e5,
        0xa86e5816e55a6e5336e50c6e4e66e4bf6e4996e4726e44c6e4266e4006e3da6e,
        0x3b46e38f6e3696e3446e31e6e2f96e2d46e2af6e28a6e2656e2406e21b6e1f76,
        0xe1d26e1ae6e18a6e1666e1426e11e6e0fa6e0d66e0b36e08f6e06c6e0486e025,
        0x6e0026dfdf6dfbc6df996df766df536df316df0e6deec6deca6dea86de856de6,
        0x36de426de206ddfe6dddc6ddbb6dd996dd786dd576dd356dd146dcf36dcd26dc,
        0xb26dc916dc706dc506dc2f6dc0f6dbef6dbce6dbae6db8e6db6e6db4e6db2f6d,
        0xb0f6daef6dad06dab16da916da726da536da346da156d9f66d9d76d9b86d9996,
        0xd97b6d95c6d93e6d9206d9016d8e36d8c56d8a76d8896d86b6d84e6d8306d812,
        0x6d7f56d7d76d7ba6d79d6d77f6d7626d7456d7286d70b6d6ef6d6d26d6b56d69,
        0x96d67c6d6606d6436d6276d60b6d5ef6d5d36d5b76d59b6d57f6d5636d5486d5,
        0x2c6d5106d4f56d4da6d4be6d4a36d4886d46d6d4526d4376d41c6d4016d3e76d,
        0x3cc6d3b16d3976d37c6d3626d3486d32e6d3136d2f96d2df6d2c56d2ac6d2926,
        0xd2786d25e6d2456d22b6d2126d1f96d1df6d1c66d1ad6d1946d17b6d1626d149,
        0x6d1306d1176d0ff6d0e66d0ce6d0b56d09d6d0846d06c6d0546d03c6d0246d00,
        0xc6cff46cfdc6cfc46cfac6cf956cf7d6cf656cf4e6cf366cf1f6cf086cef16ce,
        0xd96cec26ceab6ce946ce7d6ce676ce506ce396ce226ce0c6cdf56cddf6cdc86c,
        0xdb26cd9c6cd866cd706cd596cd436cd2d6cd186cd026ccec6ccd66ccc16ccab6,
        0xcc966cc806cc6b6cc556cc406cc2b6cc166cc016cbec6cbd76cbc26cbad6cb98,
        0x6cb836cb6f6cb5a6cb456cb316cb1d6cb086caf46cae06cacb6cab76caa36ca8,
        0xf6ca7b6ca676ca536ca406ca2c6ca186ca056c9f16c9de6c9ca6c9b76c9a46c9,
        0x906c97d6c96a6c9576c9446c9316c91e6c90b6c8f86c8e66c8d36c8c06c8ae6c,
        0x89b6c8896c8766c8646c8526c83f6c82d6c81b6c8096c7f76c7e56c7d36c7c16,
        0xc7b06c79e6c78c6c77b6c7696c7576c7466c7356c7236c7126c7016c6f06c6df,
        0x6c6cd6c6bc6c6ab6c69b6c68a6c6796c6686c6586c6476c6366c6266c6156c60,
        0x56c5f56c5e46c5d46c5c46c5b46c5a46c5946c5846c5746c5646c5546c5446c5,
        0x356c5256c5156c5066c4f66c4e76c4d76c4c86c4b96c4aa6c49a6c48b6c47c6c,
        0x46d6c45e6c44f6c4416c4326c4236c4146c4066c3f76c3e96c3da6c3cc6c3bd6,
        0xc3af6c3a16c3926c3846c3766c3686c35a6c34c6c33e6c3306c3236c3156c307,
        0x6c2f96c2ec6c2de6c2d16c2c36c2b66c2a96c29b6c28e6c2816c2746c2676c25,
        0xa6c24d6c2406c2336c2266c2196c20d6c2006c1f36c1e76c1da6c1ce6c1c16c1,
        0xb56c1a96c19c6c1906c1846c1786c16c6c1606c1546c1486c13c6c1306c1256c,
        0x1196c10d6c1026c0f66c0eb6c0df6c0d46c0c96c0bd6c0b26c0a76c09c6c0916,
        0xc0866c07b6c0706c0656c05a6c04f6c0456c03a6c02f6c0256c01a6c0106c005,
        0x6bffb6bff16bfe66bfdc6bfd26bfc86bfbe6bfb46bfaa6bfa06bf966bf8c6bf8,
        0x36bf796bf6f6bf666bf5c6bf536bf496bf406bf366bf2d6bf246bf1b6bf126bf,
        0x086beff6bef66beed6bee56bedc6bed36beca6bec26beb96beb06bea86be9f6b,
        0xe976be8f6be866be7e6be766be6e6be656be5d6be556be4d6be456be3e6be366,
        0xbe2e6be266be1f6be176be106be086be016bdf96bdf26bdeb6bde36bddc6bdd5,
        0x6bdce6bdc76bdc06bdb96bdb26bdab6bda46bd9e6bd976bd906bd8a6bd836bd7,
        0xd6bd776bd706bd6a6bd646bd5d6bd576bd516bd4b6bd456bd3f6bd396bd346bd,
        0x2e6bd286bd226bd1d6bd176bd126bd0c6bd076bd016bcfc6bcf76bcf26bced6b,
        0xce76bce26bcdd6bcd86bcd46bccf6bcca6bcc56bcc16bcbc6bcb76bcb36bcaf6,
        0xbcaa6bca66bca26bc9d6bc996bc956bc916bc8d6bc896bc856bc816bc7d6bc7a,
        0x6bc766bc726bc6f6bc6b6bc686bc646bc616bc5e6bc5b6bc576bc546bc516bc4,
        0xe6bc4b6bc486bc456bc436bc406bc3d6bc3b6bc386bc356bc336bc316bc2e6bc,
        0x2c6bc2a6bc286bc256bc236bc216bc1f6bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc136bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc056,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 186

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
        checkHeight grid (reachTick 143 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 186 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 186 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 186 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 186 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 186 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 186 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P186
