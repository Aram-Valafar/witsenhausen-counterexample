import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffe75ff875fee75fe075fce75fb975f9f75f8275f6175f3c75f1375ee,
        0x775eb775e8475e4d75e1375dd675d9675d5275d0c75cc275c7675c2775bd575b,
        0x8075b2a75ad075a7475a16759b675954758f07588975821757b77574c756df75,
        0x670756007558f7551c754a875433753bd75346752ce75255751db75160750e57,
        0x506974fec74f6f74ef174e7374df474d7574cf674c7674bf774b7774af674a76,
        0x749f574975748f474874747f374772746f274672745f174571744f174471743f,
        0x274372742f374274741f674177740f97407b73ffe73f8173f0473e8773e0b73d,
        0x9073d1473c9973c1f73ba473b2b73ab173a38739c073948738d073859737e273,
        0x76c736f6736817360c7359773523734af7343c733ca73357732e673275732047,
        0x319473124730b47304572fd772f6972efc72e8f72e2272db672d4a72cdf72c74,
        0x72c0a72ba172b3772ace72a66729fe7299772930728c972863727fd727987273,
        0x3726cf7266b72608725a572542724e07247e7241d723bc7235c722fc7229c722,
        0x3d721de7218072122720c5720677200b71fae71f5371ef771e9c71e4171de771,
        0xd8d71d3371cda71c8271c2971bd171b7a71b2271acb71a7571a1f719c9719737,
        0x191e718ca7187571821717ce7177a71727716d57168271631715df7158e7153d,
        0x714ec7149c7144c713fc713ad7135e7130f712c17127371225711d87118b7113,
        0xe710f2710a67105a7100e70fc370f7870f2d70ee370e9970e4f70e0670dbc70d,
        0x7370d2b70ce270c9a70c5370c0b70bc470b7d70b3670af070aaa70a6470a1e70,
        0x9d9709937094f7090a708c6708827083e707fa707b77077470731706ee706ac7,
        0x066a70628705e7705a57056470523704e2704a27046270422703e2703a370363,
        0x70324702e6702a7702697022a701ec701af7017170134700f7700ba7007d7004,
        0x1700056ffc96ff8d6ff516ff166fedb6fea06fe656fe2a6fdf06fdb66fd7c6fd,
        0x426fd086fccf6fc966fc5d6fc246fbeb6fbb36fb7b6fb436fb0b6fad36fa9c6f,
        0xa646fa2d6f9f66f9bf6f9896f9526f91c6f8e66f8b06f87b6f8456f8106f7da6,
        0xf7a56f7716f73c6f7076f6d36f69f6f66b6f6376f6036f5d06f59d6f5696f536,
        0x6f5046f4d16f49e6f46c6f43a6f4086f3d66f3a46f3736f3416f3106f2df6f2a,
        0xe6f27d6f24c6f21c6f1eb6f1bb6f18b6f15b6f12b6f0fc6f0cc6f09d6f06e6f0,
        0x3f6f0106efe16efb26ef846ef566ef276eef96eecc6ee9e6ee706ee436ee156e,
        0xde86edbb6ed8e6ed616ed346ed086ecdb6ecaf6ec836ec576ec2b6ebff6ebd46,
        0xeba86eb7d6eb516eb266eafb6ead06eaa66ea7b6ea506ea266e9fc6e9d26e9a8,
        0x6e97e6e9546e92a6e9016e8d76e8ae6e8856e85c6e8336e80a6e7e16e7b96e79,
        0x06e7686e7406e7186e6f06e6c86e6a06e6786e6516e6296e6026e5db6e5b46e5,
        0x8d6e5666e53f6e5186e4f26e4cb6e4a56e47f6e4596e4336e40d6e3e76e3c16e,
        0x39b6e3766e3516e32b6e3066e2e16e2bc6e2976e2726e24e6e2296e2056e1e06,
        0xe1bc6e1986e1746e1506e12c6e1086e0e56e0c16e09e6e07a6e0576e0346e011,
        0x6dfee6dfcb6dfa86df856df636df406df1e6defb6ded96deb76de956de736de5,
        0x16de2f6de0e6ddec6ddcb6dda96dd886dd676dd466dd256dd046dce36dcc26dc,
        0xa16dc816dc606dc406dc206dbff6dbdf6dbbf6db9f6db7f6db5f6db406db206d,
        0xb006dae16dac26daa26da836da646da456da266da076d9e86d9ca6d9ab6d98c6,
        0xd96e6d9506d9316d9136d8f56d8d76d8b96d89b6d87d6d85f6d8426d8246d807,
        0x6d7e96d7cc6d7af6d7916d7746d7576d73a6d71e6d7016d6e46d6c76d6ab6d68,
        0xe6d6726d6566d6396d61d6d6016d5e56d5c96d5ad6d5916d5766d55a6d53e6d5,
        0x236d5086d4ec6d4d16d4b66d49b6d47f6d4646d44a6d42f6d4146d3f96d3df6d,
        0x3c46d3aa6d38f6d3756d35b6d3406d3266d30c6d2f26d2d86d2be6d2a56d28b6,
        0xd2716d2586d23e6d2256d20b6d1f26d1d96d1c06d1a76d18e6d1756d15c6d143,
        0x6d12a6d1126d0f96d0e06d0c86d0b06d0976d07f6d0676d04f6d0376d01f6d00,
        0x76cfef6cfd76cfbf6cfa76cf906cf786cf616cf496cf326cf1b6cf036ceec6ce,
        0xd56cebe6cea76ce906ce796ce636ce4c6ce356ce1f6ce086cdf26cddb6cdc56c,
        0xdaf6cd986cd826cd6c6cd566cd406cd2a6cd156ccff6cce96ccd36ccbe6cca86,
        0xcc936cc7d6cc686cc536cc3e6cc286cc136cbfe6cbe96cbd46cbbf6cbab6cb96,
        0x6cb816cb6d6cb586cb436cb2f6cb1b6cb066caf26cade6caca6cab66caa26ca8,
        0xe6ca7a6ca666ca526ca3e6ca2b6ca176ca036c9f06c9dc6c9c96c9b66c9a26c9,
        0x8f6c97c6c9696c9566c9436c9306c91d6c90a6c8f86c8e56c8d26c8c06c8ad6c,
        0x89b6c8886c8766c8636c8516c83f6c82d6c81b6c8096c7f76c7e56c7d36c7c16,
        0xc7af6c79e6c78c6c77b6c7696c7586c7466c7356c7236c7126c7016c6f06c6df,
        0x6c6ce6c6bd6c6ac6c69b6c68a6c6796c6696c6586c6476c6376c6266c6166c60,
        0x66c5f56c5e56c5d56c5c56c5b56c5a46c5946c5856c5756c5656c5556c5456c5,
        0x366c5266c5166c5076c4f76c4e86c4d96c4c96c4ba6c4ab6c49c6c48d6c47e6c,
        0x46f6c4606c4516c4426c4336c4246c4166c4076c3f96c3ea6c3dc6c3cd6c3bf6,
        0xc3b06c3a26c3946c3866c3786c36a6c35c6c34e6c3406c3326c3246c3166c309,
        0x6c2fb6c2ee6c2e06c2d36c2c56c2b86c2aa6c29d6c2906c2836c2766c2696c25,
        0xc6c24f6c2426c2356c2286c21b6c20f6c2026c1f56c1e96c1dc6c1d06c1c36c1,
        0xb76c1ab6c19f6c1926c1866c17a6c16e6c1626c1566c14a6c13e6c1336c1276c,
        0x11b6c1106c1046c0f86c0ed6c0e26c0d66c0cb6c0c06c0b46c0a96c09e6c0936,
        0xc0886c07d6c0726c0676c05c6c0526c0476c03c6c0326c0276c01d6c0126c008,
        0x6bffd6bff36bfe96bfdf6bfd46bfca6bfc06bfb66bfac6bfa26bf996bf8f6bf8,
        0x56bf7b6bf726bf686bf5e6bf556bf4c6bf426bf396bf306bf266bf1d6bf146bf,
        0x0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb36beaa6bea26b,
        0xe996be916be896be806be786be706be686be606be586be506be486be406be386,
        0xbe306be296be216be196be126be0a6be036bdfc6bdf46bded6bde66bdde6bdd7,
        0x6bdd06bdc96bdc26bdbb6bdb46bdae6bda76bda06bd996bd936bd8c6bd866bd7,
        0xf6bd796bd726bd6c6bd666bd606bd596bd536bd4d6bd476bd416bd3b6bd366bd,
        0x306bd2a6bd246bd1f6bd196bd146bd0e6bd096bd036bcfe6bcf96bcf46bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca86bca36bc9f6bc9b6bc976bc936bc8f6bc8b6bc876bc836bc7f6bc7b,
        0x6bc786bc746bc706bc6d6bc696bc666bc626bc5f6bc5c6bc596bc566bc526bc4,
        0xf6bc4c6bc496bc476bc446bc416bc3e6bc3c6bc396bc376bc346bc326bc2f6bc,
        0x2d6bc2b6bc296bc266bc246bc226bc206bc1e6bc1d6bc1b6bc196bc176bc166b,
        0xc146bc136bc116bc106bc0e6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ffb75ff375fe775fd775fc375fac75f9075f7175f4e75f2775efd75ec,
        0xf75e9e75e6975e3075df575db675d7475d2f75ce775c9c75c4e75bfe75bab75b,
        0x5575afd75aa275a45759e67598575921758bc75855757ec7578175715756a775,
        0x638755c775555754e27546d753f8753817530975291752177519d75122750a67,
        0x502a74fad74f3074eb274e3374db474d3574cb674c3674bb674b3674ab674a35,
        0x749b574934748b474833747b374732746b274631745b174531744b174431743b,
        0x274333742b374235741b674138740ba7403c73fbf73f4273ec573e4973dcd73d,
        0x5273cd673c5c73be173b6773aee73a75739fc739847390c738947381d737a773,
        0x731736bb73646735d17355d734e97347673403733907331e732ad7323c731cb7,
        0x315b730ec7307d7300e72fa072f3272ec572e5872dec72d8072d1572caa72c3f,
        0x72bd572b6c72b0372a9a72a32729ca72963728fc7289672830727cb727667270,
        0x17269d72639725d67257372511724af7244e723ed7238c7232c722cc7226d722,
        0x0e721af72151720f3720967203971fdd71f8071f2571ec971e6f71e1471dba71,
        0xd6071d0771cae71c5571bfd71ba571b4e71af771aa071a4a719f47199e719497,
        0x18f47189f7184b717f7717a471751716fe716ab7165971608715b67156571514,
        0x714c47147471424713d57138571337712e87129a7124c711ff711b1711647111,
        0x8710cc710807103470fe870f9d70f5370f0870ebe70e7470e2a70de170d9870d,
        0x4f70d0770cbe70c7670c2f70be770ba070b5970b1370acd70a8770a41709fb70,
        0x9b6709717092c708e8708a4708607081c707d8707957075270710706cd7068b7,
        0x064970607705c6705857054470503704c2704827044270402703c27038370344,
        0x70305702c670288702497020b701ce701907015370115700d87009c7005f7002,
        0x36ffe76ffab6ff6f6ff346fef86febd6fe826fe486fe0d6fdd36fd996fd5f6fd,
        0x256fcec6fcb26fc796fc406fc086fbcf6fb976fb5f6fb276faef6fab76fa806f,
        0xa496fa126f9db6f9a46f96e6f9376f9016f8cb6f8956f8606f82a6f7f56f7c06,
        0xf78b6f7566f7226f6ed6f6b96f6856f6516f61d6f5ea6f5b66f5836f5506f51d,
        0x6f4ea6f4b86f4856f4536f4216f3ef6f3bd6f38b6f35a6f3286f2f76f2c66f29,
        0x56f2656f2346f2046f1d36f1a36f1736f1436f1146f0e46f0b56f0856f0566f0,
        0x276eff86efca6ef9b6ef6d6ef3f6ef106eee26eeb56ee876ee596ee2c6edff6e,
        0xdd16eda46ed776ed4b6ed1e6ecf26ecc56ec996ec6d6ec416ec156ebe96ebbe6,
        0xeb926eb676eb3c6eb116eae66eabb6ea906ea666ea3b6ea116e9e76e9bd6e993,
        0x6e9696e93f6e9166e8ec6e8c36e89a6e8706e8476e81f6e7f66e7cd6e7a56e77,
        0xc6e7546e72c6e7046e6dc6e6b46e68c6e6656e63d6e6166e5ee6e5c76e5a06e5,
        0x796e5526e52c6e5056e4de6e4b86e4926e46c6e4466e4206e3fa6e3d46e3ae6e,
        0x3896e3636e33e6e3196e2f46e2cf6e2aa6e2856e2606e23b6e2176e1f36e1ce6,
        0xe1aa6e1866e1626e13e6e11a6e0f66e0d36e0af6e08c6e0696e0456e0226dfff,
        0x6dfdc6dfb96df976df746df516df2f6df0d6deea6dec86dea66de846de626de4,
        0x06de1f6ddfd6dddb6ddba6dd996dd776dd566dd356dd146dcf36dcd26dcb26dc,
        0x916dc706dc506dc306dc0f6dbef6dbcf6dbaf6db8f6db6f6db4f6db306db106d,
        0xaf16dad16dab26da936da746da546da356da176d9f86d9d96d9ba6d99c6d97d6,
        0xd95f6d9406d9226d9046d8e66d8c86d8aa6d88c6d86e6d8516d8336d8156d7f8,
        0x6d7db6d7bd6d7a06d7836d7666d7496d72c6d70f6d6f26d6d66d6b96d69d6d68,
        0x06d6646d6476d62b6d60f6d5f36d5d76d5bb6d59f6d5846d5686d54c6d5316d5,
        0x156d4fa6d4df6d4c36d4a86d48d6d4726d4576d43c6d4216d4076d3ec6d3d16d,
        0x3b76d39c6d3826d3686d34d6d3336d3196d2ff6d2e56d2cb6d2b26d2986d27e6,
        0xd2656d24b6d2326d2186d1ff6d1e66d1cc6d1b36d19a6d1816d1686d14f6d137,
        0x6d11e6d1056d0ed6d0d46d0bc6d0a36d08b6d0736d05b6d0436d02b6d0136cff,
        0xb6cfe36cfcb6cfb36cf9c6cf846cf6d6cf556cf3e6cf266cf0f6cef86cee16ce,
        0xca6ceb36ce9c6ce856ce6e6ce576ce416ce2a6ce136cdfd6cde76cdd06cdba6c,
        0xda46cd8d6cd776cd616cd4b6cd356cd1f6cd0a6ccf46ccde6ccc96ccb36cc9e6,
        0xcc886cc736cc5d6cc486cc336cc1e6cc096cbf46cbdf6cbca6cbb56cba06cb8c,
        0x6cb776cb626cb4e6cb396cb256cb106cafc6cae86cad46cac06caac6ca986ca8,
        0x46ca706ca5c6ca486ca346ca216ca0d6c9fa6c9e66c9d36c9bf6c9ac6c9996c9,
        0x866c9736c95f6c94c6c9396c9276c9146c9016c8ee6c8dc6c8c96c8b66c8a46c,
        0x8916c87f6c86d6c85a6c8486c8366c8246c8126c8006c7ee6c7dc6c7ca6c7b86,
        0xc7a76c7956c7836c7726c7606c74f6c73d6c72c6c71b6c70a6c6f86c6e76c6d6,
        0x6c6c56c6b46c6a36c6936c6826c6716c6606c6506c63f6c62f6c61e6c60e6c5f,
        0xd6c5ed6c5dd6c5cd6c5bd6c5ad6c59c6c58c6c57d6c56d6c55d6c54d6c53d6c5,
        0x2e6c51e6c50f6c4ff6c4f06c4e06c4d16c4c26c4b26c4a36c4946c4856c4766c,
        0x4676c4586c4496c43a6c42c6c41d6c40e6c4006c3f16c3e36c3d46c3c66c3b86,
        0xc3a96c39b6c38d6c37f6c3716c3636c3556c3476c3396c32b6c31d6c3106c302,
        0x6c2f46c2e76c2d96c2cc6c2be6c2b16c2a46c2976c2896c27c6c26f6c2626c25,
        0x56c2486c23b6c22e6c2226c2156c2086c1fc6c1ef6c1e36c1d66c1ca6c1bd6c1,
        0xb16c1a56c1986c18c6c1806c1746c1686c15c6c1506c1446c1396c12d6c1216c,
        0x1156c10a6c0fe6c0f36c0e76c0dc6c0d16c0c56c0ba6c0af6c0a46c0996c08d6,
        0xc0826c0786c06d6c0626c0576c04c6c0426c0376c02c6c0226c0176c00d6c003,
        0x6bff86bfee6bfe46bfd96bfcf6bfc56bfbb6bfb16bfa76bf9d6bf946bf8a6bf8,
        0x06bf766bf6d6bf636bf5a6bf506bf476bf3d6bf346bf2b6bf226bf186bf0f6bf,
        0x066befd6bef46beeb6bee36beda6bed16bec86bec06beb76beae6bea66be9e6b,
        0xe956be8d6be846be7c6be746be6c6be646be5c6be546be4c6be446be3c6be346,
        0xbe2d6be256be1d6be166be0e6be076bdff6bdf86bdf16bde96bde26bddb6bdd4,
        0x6bdcd6bdc66bdbf6bdb86bdb16bdaa6bda36bd9d6bd966bd8f6bd896bd826bd7,
        0xc6bd766bd6f6bd696bd636bd5c6bd566bd506bd4a6bd446bd3e6bd396bd336bd,
        0x2d6bd276bd226bd1c6bd166bd116bd0b6bd066bd016bcfb6bcf66bcf16bcec6b,
        0xce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbc6bcb76bcb36bcae6,
        0xbcaa6bca56bca16bc9d6bc996bc956bc916bc8d6bc896bc856bc816bc7d6bc79,
        0x6bc766bc726bc6f6bc6b6bc686bc646bc616bc5e6bc5a6bc576bc546bc516bc4,
        0xe6bc4b6bc486bc456bc426bc406bc3d6bc3a6bc386bc356bc336bc306bc2e6bc,
        0x2c6bc2a6bc276bc256bc236bc216bc1f6bc1d6bc1c6bc1a6bc186bc176bc156b,
        0xc136bc126bc106bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc056,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 184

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
        checkHeight grid (reachTick 143 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 143 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 143 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 143 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 184 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 184 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 184 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P184
