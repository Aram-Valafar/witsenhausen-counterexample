import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfe76bf876bed76bde76bcb76bb476b9976b7a76b5776b3076b0576ad,
        0x676aa476a6d76a34769f6769b6769727692b768e07689376842767ef76799767,
        0x40766e57668776626765c47655f764f87648f76424763b876349762d97626776,
        0x1f47617f76109760927601975fa075f2575eaa75e2d75db075d3275cb375c337,
        0x5bb375b3275ab175a30759ae7592c758a975826757a3757207569c7561975595,
        0x755127548e7540a753877530375280751fd7517a750f77507574ff274f7074ee,
        0xe74e6c74deb74d6a74ce974c6974be974b6974aea74a6b749ec7496e748f0748,
        0x73747f67477a746fe74682746077458d745127449974420743a77432f742b774,
        0x240741c974152740dd7406773ff373f7e73f0a73e9773e2473db273d4073ccf7,
        0x3c5e73bee73b7e73b0f73aa073a31739c473956738e97387d73811737a67373b,
        0x736d073667735fd735947352c734c47345c733f57338e73328732c37325e731f,
        0x97319473131730cd7306a7300872fa672f4472ee372e8372e2272dc372d6372d,
        0x0472ca672c4872bea72b8d72b3072ad372a7772a1c729c1729667290b728b272,
        0x858727ff727a67274e726f67269e72647725f07259972543724ed72498724437,
        0x23ee7239a72346722f3722a07224d721fa721a87215672105720b47206372013,
        0x71fc271f7371f2371ed471e8571e3771de971d9b71d4e71d0171cb471c6771c1,
        0xb71bcf71b8371b3871aed71aa271a5871a0e719c47197b71932718e9718a0718,
        0x5871810717c87178071739716f2716ac716657161f715d9715947154e7150971,
        0x4c5714807143c713f8713b4713717132e712eb712a87126571223711e1711a07,
        0x115e7111d710dc7109b7105b7101a70fda70f9b70f5b70f1c70edd70e9e70e5f,
        0x70e2170de270da470d6770d2970cec70caf70c7270c3570bf970bbd70b8170b4,
        0x570b0970ace70a9370a5870a1d709e2709a87096e70934708fa708c170887708,
        0x4e70815707dc707a47076c70733706fb706c47068c706557061d705e6705af70,
        0x579705427050c704d6704a07046a70434703ff703ca70395703607032b702f67,
        0x02c27028e7025a70226701f2701bf7018b7015870125700f2700bf7008d7005a,
        0x700286fff66ffc46ff936ff616ff2f6fefe6fecd6fe9c6fe6b6fe3b6fe0a6fdd,
        0xa6fdaa6fd7a6fd4a6fd1a6fcea6fcbb6fc8b6fc5c6fc2d6fbfe6fbd06fba16fb,
        0x736fb446fb166fae86faba6fa8d6fa5f6fa316fa046f9d76f9aa6f97d6f9506f,
        0x9246f8f76f8cb6f89e6f8726f8466f81b6f7ef6f7c36f7986f76c6f7416f7166,
        0xf6eb6f6c06f6966f66b6f6416f6166f5ec6f5c26f5986f56e6f5456f51b6f4f2,
        0x6f4c86f49f6f4766f44d6f4246f3fc6f3d36f3aa6f3826f35a6f3326f30a6f2e,
        0x26f2ba6f2926f26b6f2436f21c6f1f56f1cd6f1a66f1806f1596f1326f10c6f0,
        0xe56f0bf6f0986f0726f04c6f0266f0016efdb6efb56ef906ef6a6ef456ef206e,
        0xefb6eed66eeb16ee8c6ee686ee436ee1f6edfa6edd66edb26ed8e6ed6a6ed466,
        0xed226ecff6ecdb6ecb86ec946ec716ec4e6ec2b6ec086ebe56ebc26eba06eb7d,
        0x6eb5b6eb386eb166eaf46ead26eab06ea8e6ea6c6ea4a6ea286ea076e9e56e9c,
        0x46e9a36e9826e9616e9406e91f6e8fe6e8dd6e8bc6e89c6e87b6e85b6e83b6e8,
        0x1b6e7fa6e7da6e7bb6e79b6e77b6e75b6e73c6e71c6e6fd6e6dd6e6be6e69f6e,
        0x6806e6616e6426e6236e6046e5e66e5c76e5a96e58a6e56c6e54e6e5306e5116,
        0xe4f36e4d56e4b86e49a6e47c6e45f6e4416e4246e4066e3e96e3cc6e3af6e392,
        0x6e3756e3586e33b6e31e6e3026e2e56e2c86e2ac6e2906e2736e2576e23b6e21,
        0xf6e2036e1e76e1cb6e1b06e1946e1786e15d6e1416e1266e10b6e0ef6e0d46e0,
        0xb96e09e6e0836e0686e04e6e0336e0186dffe6dfe36dfc96dfae6df946df7a6d,
        0xf606df466df2c6df126def86dede6dec46deab6de916de786de5e6de456de2c6,
        0xde126ddf96dde06ddc76ddae6dd956dd7c6dd646dd4b6dd326dd1a6dd016dce9,
        0x6dcd06dcb86dca06dc886dc706dc586dc406dc286dc106dbf86dbe16dbc96dbb,
        0x16db9a6db826db6b6db546db3c6db256db0e6daf76dae06dac96dab26da9c6da,
        0x856da6e6da586da416da2b6da146d9fe6d9e76d9d16d9bb6d9a56d98f6d9796d,
        0x9636d94d6d9376d9226d90c6d8f66d8e16d8cb6d8b66d8a16d88b6d8766d8616,
        0xd84c6d8376d8226d80d6d7f86d7e36d7ce6d7b96d7a56d7906d77c6d7676d753,
        0x6d73e6d72a6d7166d7026d6ee6d6da6d6c66d6b26d69e6d68a6d6766d6636d64,
        0xf6d63b6d6286d6146d6016d5ed6d5da6d5c76d5b46d5a16d58e6d57b6d5686d5,
        0x556d5426d52f6d51c6d50a6d4f76d4e46d4d26d4bf6d4ad6d49b6d4886d4766d,
        0x4646d4526d4406d42e6d41c6d40a6d3f86d3e66d3d56d3c36d3b16d3a06d38e6,
        0xd37d6d36b6d35a6d3496d3386d3266d3156d3046d2f36d2e26d2d16d2c06d2b0,
        0x6d29f6d28e6d27d6d26d6d25c6d24c6d23b6d22b6d21b6d20a6d1fa6d1ea6d1d,
        0xa6d1ca6d1ba6d1aa6d19a6d18a6d17a6d16b6d15b6d14b6d13c6d12c6d11d6d1,
        0x0d6d0fe6d0ef6d0df6d0d06d0c16d0b26d0a36d0946d0856d0766d0676d0586d,
        0x04a6d03b6d02c6d01e6d00f6d0016cff26cfe46cfd66cfc76cfb96cfab6cf9d6,
        0xcf8f6cf816cf736cf656cf576cf496cf3b6cf2e6cf206cf126cf056cef76ceea,
        0x6cedd6cecf6cec26ceb56cea76ce9a6ce8d6ce806ce736ce666ce596ce4c6ce4,
        0x06ce336ce266ce1a6ce0d6ce006cdf46cde86cddb6cdcf6cdc36cdb66cdaa6cd,
        0x9e6cd926cd866cd7a6cd6e6cd626cd566cd4a6cd3f6cd336cd276cd1c6cd106c,
        0xd056ccf96ccee6cce36ccd76cccc6ccc16ccb66ccab6cca06cc956cc8a6cc7f6,
        0xcc746cc696cc5f6cc546cc496cc3f6cc346cc2a6cc1f6cc156cc0a6cc006cbf6,
        0x6cbec6cbe26cbd86cbcd6cbc46cbba6cbb06cba66cb9c6cb926cb896cb7f6cb7,
        0x56cb6c6cb626cb596cb506cb466cb3d6cb346cb2b6cb216cb186cb0f6cb066ca,
        0xfd6caf56caec6cae36cada6cad16cac96cac06cab86caaf6caa76ca9e6ca966c,
        0xa8e6ca866ca7d6ca756ca6d6ca656ca5d6ca556ca4d6ca466ca3e6ca366ca2e6,
        0xca276ca1f6ca186ca106ca096ca016c9fa6c9f36c9ec6c9e46c9dd6c9d66c9cf,
        0x6c9c86c9c16c9ba6c9b46c9ad6c9a66c99f6c9996c9926c98c6c9856c97f6c97,
        0x96c9726c96c6c9666c9606c9596c9536c94d6c9476c9426c93c6c9366c9306c9,
        0x2b6c9256c91f6c91a6c9146c90f6c9096c9046c8ff6c8fa6c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d76c8d26c8cd6c8c86c8c46c8bf6c8bb6c8b66c8b26c8ad6,
        0xc8a96c8a56c8a06c89c6c8986c8946c8906c88c6c8886c8846c8816c87d6c879,
        0x6c8756c8726c86e6c86b6c8676c8646c8616c85e6c85a6c8576c8546c8516c84,
        0xe6c84b6c8486c8456c8436c8406c83d6c83b6c8386c8366c8336c8316c82e6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bff76bfb76bf276be676bd576bc076ba776b8976b6876b4376b1a76aed76ab,
        0xd76a8976a5076a15769d6769947694e76905768b97686a76819767c47676c767,
        0x12766b676656765f5765917652b764c376459763ee7638076311762a07622d76,
        0x1b976144760cd7605575fdc75f6275ee775e6b75dee75d7075cf275c7375bf37,
        0x5b7375af275a70759ef7596c758ea75867757e475761756de7565a755d775553,
        0x754d07544c753c875345752c27523e751bb75138750b67503374fb174f2f74ea,
        0xd74e2b74daa74d2974ca974c2874ba974b2974aaa74a2b749ad7492f748b2748,
        0x35747b87473c746c074645745ca7454f744d57445c743e37436b742f37427b74,
        0x2047418d74117740a27402d73fb873f4473ed173e5d73deb73d7973d0773c967,
        0x3c2673bb673b4673ad773a68739fa7398d73920738b373847737db7377073705,
        0x7369b73632735c873560734f77349073428733c27335b732f5732907322b731c,
        0x773162730ff7309c7303972fd772f7572f1472eb372e5272df272d9372d3472c,
        0xd572c7772c1972bbb72b5e72b0272aa572a4a729ee7299372939728de7288572,
        0x82b727d27277a72721726ca726727261b725c47256e72518724c37246d724197,
        0x23c4723707231c722c97227672223721d17217f7212d720dc7208b7203b71fea,
        0x71f9b71f4b71efc71ead71e5e71e1071dc271d7471d2771cda71c8d71c4171bf,
        0x571ba971b5e71b1371ac871a7d71a33719e97199f719567190d718c47187c718,
        0x34717ec717a47175d71716716cf7168871642715fc715b6715717152c714e771,
        0x4a27145e7141a713d6713927134f7130c712c9712877124471202711c07117f7,
        0x113d710fc710bb7107b7103a70ffa70fba70f7b70f3b70efc70ebd70e7e70e40,
        0x70e0170dc370d8670d4870d0a70ccd70c9070c5470c1770bdb70b9f70b6370b2,
        0x770aec70ab070a7570a3a70a00709c57098b7095170917708dd708a47086b708,
        0x32707f9707c0707887074f70717706df706a8706707063970602705cb7059470,
        0x55d70527704f1704bb704857044f7041a703e4703af7037a7034570311702dc7,
        0x02a870274702407020c701d8701a5701727013e7010c700d9700a67007470041,
        0x7000f6ffdd6ffab6ff7a6ff486ff176fee66feb56fe846fe536fe226fdf26fdc,
        0x26fd916fd626fd326fd026fcd26fca36fc746fc456fc166fbe76fbb86fb8a6fb,
        0x5b6fb2d6faff6fad16faa36fa766fa486fa1b6f9ee6f9c06f9936f9676f93a6f,
        0x90d6f8e16f8b56f8886f85c6f8306f8056f7d96f7ad6f7826f7576f72c6f7016,
        0xf6d66f6ab6f6806f6566f62c6f6016f5d76f5ad6f5836f55a6f5306f5066f4dd,
        0x6f4b46f48b6f4626f4396f4106f3e76f3bf6f3966f36e6f3466f31e6f2f66f2c,
        0xe6f2a66f27e6f2576f22f6f2086f1e16f1ba6f1936f16c6f1456f11f6f0f86f0,
        0xd26f0ac6f0856f05f6f0396f0136efee6efc86efa36ef7d6ef586ef336ef0d6e,
        0xee86eec46ee9f6ee7a6ee556ee316ee0c6ede86edc46eda06ed7c6ed586ed346,
        0xed116eced6ecc96eca66ec836ec606ec3c6ec196ebf66ebd46ebb16eb8e6eb6c,
        0x6eb496eb276eb056eae36eac16ea9f6ea7d6ea5b6ea396ea186e9f66e9d56e9b,
        0x36e9926e9716e9506e92f6e90e6e8ed6e8cd6e8ac6e88c6e86b6e84b6e82b6e8,
        0x0b6e7ea6e7ca6e7ab6e78b6e76b6e74b6e72c6e70c6e6ed6e6ce6e6af6e68f6e,
        0x6706e6516e6336e6146e5f56e5d66e5b86e5996e57b6e55d6e53f6e5206e5026,
        0xe4e46e4c76e4a96e48b6e46d6e4506e4326e4156e3f86e3da6e3bd6e3a06e383,
        0x6e3666e3496e32d6e3106e2f36e2d76e2ba6e29e6e2826e2656e2496e22d6e21,
        0x16e1f56e1d96e1bd6e1a26e1866e16b6e14f6e1346e1186e0fd6e0e26e0c76e0,
        0xac6e0916e0766e05b6e0406e0266e00b6dff06dfd66dfbc6dfa16df876df6d6d,
        0xf536df396df1f6df056deeb6ded16deb86de9e6de846de6b6de526de386de1f6,
        0xde066dded6ddd46ddbb6dda26dd896dd706dd576dd3f6dd266dd0d6dcf56dcdd,
        0x6dcc46dcac6dc946dc7c6dc646dc4c6dc346dc1c6dc046dbec6dbd56dbbd6dba,
        0x66db8e6db776db5f6db486db316db1a6db036daec6dad56dabe6daa76da906da,
        0x796da636da4c6da366da1f6da096d9f36d9dc6d9c66d9b06d99a6d9846d96e6d,
        0x9586d9426d92d6d9176d9016d8ec6d8d66d8c16d8ab6d8966d8816d86b6d8566,
        0xd8416d82c6d8176d8026d7ed6d7d96d7c46d7af6d79b6d7866d7716d75d6d749,
        0x6d7346d7206d70c6d6f86d6e46d6d06d6bc6d6a86d6946d6806d66c6d6596d64,
        0x56d6316d61e6d60b6d5f76d5e46d5d16d5bd6d5aa6d5976d5846d5716d55e6d5,
        0x4b6d5386d5266d5136d5006d4ee6d4db6d4c96d4b66d4a46d4926d47f6d46d6d,
        0x45b6d4496d4376d4256d4136d4016d3ef6d3dd6d3cc6d3ba6d3a96d3976d3866,
        0xd3746d3636d3516d3406d32f6d31e6d30d6d2fc6d2eb6d2da6d2c96d2b86d2a7,
        0x6d2966d2866d2756d2656d2546d2446d2336d2236d2136d2026d1f26d1e26d1d,
        0x26d1c26d1b26d1a26d1926d1826d1736d1636d1536d1446d1346d1256d1156d1,
        0x066d0f66d0e76d0d86d0c96d0ba6d0aa6d09b6d08c6d07e6d06f6d0606d0516d,
        0x0426d0346d0256d0176d0086cffa6cfeb6cfdd6cfcf6cfc06cfb26cfa46cf966,
        0xcf886cf7a6cf6c6cf5e6cf506cf426cf356cf276cf196cf0c6cefe6cef16cee3,
        0x6ced66cec96cebb6ceae6cea16ce946ce876ce7a6ce6d6ce606ce536ce466ce3,
        0x96ce2d6ce206ce136ce076cdfa6cdee6cde16cdd56cdc96cdbc6cdb06cda46cd,
        0x986cd8c6cd806cd746cd686cd5c6cd506cd456cd396cd2d6cd226cd166cd0a6c,
        0xcff6ccf46cce86ccdd6ccd26ccc66ccbb6ccb06cca56cc9a6cc8f6cc846cc796,
        0xcc6f6cc646cc596cc4f6cc446cc396cc2f6cc246cc1a6cc106cc056cbfb6cbf1,
        0x6cbe76cbdd6cbd36cbc86cbbf6cbb56cbab6cba16cb976cb8d6cb846cb7a6cb7,
        0x16cb676cb5e6cb546cb4b6cb426cb386cb2f6cb266cb1d6cb146cb0b6cb026ca,
        0xf96caf06cae76cadf6cad66cacd6cac56cabc6cab36caab6caa36ca9a6ca926c,
        0xa8a6ca816ca796ca716ca696ca616ca596ca516ca496ca426ca3a6ca326ca2b6,
        0xca236ca1b6ca146ca0c6ca056c9fe6c9f66c9ef6c9e86c9e16c9da6c9d36c9cc,
        0x6c9c56c9be6c9b76c9b06c9a96c9a36c99c6c9966c98f6c9896c9826c97c6c97,
        0x56c96f6c9696c9636c95d6c9566c9506c94a6c9456c93f6c9396c9336c92d6c9,
        0x286c9226c91d6c9176c9126c90c6c9076c9026c8fc6c8f76c8f26c8ed6c8e86c,
        0x8e36c8de6c8d96c8d46c8cf6c8cb6c8c66c8c16c8bd6c8b86c8b46c8af6c8ab6,
        0xc8a76c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87f6c87b6c877,
        0x6c8746c8706c86d6c8696c8666c8626c85f6c85c6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8416c83f6c83c6c8396c8376c8346c8326c8306c82d6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c8196c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 187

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
        checkHeight grid (reachTick 146 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 187 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 187 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 187 :=
    (Slice.join 149951
        range331_0
        range331_1)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 187 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 187 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 187 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P187
