import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P191

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077bfd77bf677be977bd777bc177ba577b8577b6077b3677b0777ad477a9,
        0xd77a6177a21779dc7799477947778f7778a37784c777f17779377731776cd776,
        0x65775fb7758e7751f774ad77438773c277349772cf77252771d477154770d377,
        0x05076fcc76f4776ec076e3876db076d2776c9c76c1176b8676af976a6c769df7,
        0x6951768c376835767a67671876689765f97656a764db7644d763be7632f762a0,
        0x7621276183760f57606775fda75f4d75ec075e3375da775d1b75c9075c0575b7,
        0xb75af175a67759de75956758ce75846757bf75739756b37562d755a975524754,
        0xa17541e7539b7531975298752177519775117750987501a74f9c74f1f74ea274,
        0xe2674dab74d3074cb674c3c74bc374b4b74ad374a5c749e57496f748fa748857,
        0x48107479d7472a746b774645745d474563744f27448374414743a574337742c9,
        0x7425c741f07418474119740ae7404473fda73f7173f0873ea073e3873dd173d6,
        0xb73d0573c9f73c3a73bd573b7173b0e73aaa73a48739e67398473923738c2738,
        0x6273802737a273743736e57368773629735cc7357073513734b77345c7340173,
        0x3a77334d732f37329a73241731e87319073139730e17308b7303472fde72f887,
        0x2f3372ede72e8a72e3672de272d8e72d3b72ce972c9772c4572bf372ba272b51,
        0x72b0172ab072a6172a11729c27297372925728d7728897283c727ef727a27275,
        0x572709726be7267272627725dc7259272547724fd724b47246a72421723d9723,
        0x907234872300722b9722727222b721e47219e7215772112720cc720877204271,
        0xffd71fb971f7471f3071eed71ea971e6671e2371de171d9e71d5c71d1b71cd97,
        0x1c9871c5671c1671bd571b9571b5571b1571ad571a9671a5671a18719d97199a,
        0x7195c7191e718e0718a37186671828717ec717af7177371736716fa716bf7168,
        0x3716487160d715d2715977155c71522714e8714ae714757143b71402713c9713,
        0x90713577131f712e7712ae712777123f71207711d071199711627112b710f571,
        0x0be71088710527101c70fe770fb170f7c70f4770f1270edd70ea970e7470e407,
        0x0e0c70dd870da570d7170d3e70d0a70cd770ca570c7270c3f70c0d70bdb70ba9,
        0x70b7770b4570b1470ae270ab170a8070a4f70a1e709ee709bd7098d7095d7092,
        0xd708fd708cd7089e7086f7083f70810707e1707b3707847075570727706f9706,
        0xcb7069d7066f7064270614705e7705ba7058c705607053370506704da704ad70,
        0x4817045570429703fd703d1703a67037a7034f70324702f9702ce702a3702787,
        0x024e70223701f9701cf701a57017b7015170128700fe700d5700ab7008270059,
        0x70030700086ffdf6ffb66ff8e6ff666ff3d6ff156feed6fec56fe9e6fe766fe4,
        0xf6fe276fe006fdd96fdb26fd8b6fd646fd3d6fd176fcf06fcca6fca36fc7d6fc,
        0x576fc316fc0b6fbe66fbc06fb9b6fb756fb506fb2b6fb066fae16fabc6fa976f,
        0xa726fa4e6fa296fa056f9e16f9bd6f9996f9756f9516f92d6f9096f8e66f8c26,
        0xf89f6f87c6f8596f8366f8136f7f06f7cd6f7aa6f7886f7656f7436f7216f6ff,
        0x6f6dc6f6ba6f6996f6776f6556f6336f6126f5f06f5cf6f5ae6f58d6f56c6f54,
        0xb6f52a6f5096f4e86f4c86f4a76f4876f4666f4466f4266f4066f3e66f3c66f3,
        0xa66f3876f3676f3476f3286f3096f2e96f2ca6f2ab6f28c6f26d6f24e6f22f6f,
        0x2116f1f26f1d36f1b56f1976f1786f15a6f13c6f11e6f1006f0e26f0c46f0a76,
        0xf0896f06c6f04e6f0316f0136eff66efd96efbc6ef9f6ef826ef656ef486ef2c,
        0x6ef0f6eef36eed66eeba6ee9d6ee816ee656ee496ee2d6ee116edf56edda6edb,
        0xe6eda26ed876ed6b6ed506ed356ed196ecfe6ece36ecc86ecad6ec926ec776ec,
        0x5d6ec426ec286ec0d6ebf36ebd86ebbe6eba46eb8a6eb6f6eb556eb3c6eb226e,
        0xb086eaee6ead56eabb6eaa16ea886ea6f6ea556ea3c6ea236ea0a6e9f16e9d86,
        0xe9bf6e9a66e98d6e9756e95c6e9436e92b6e9126e8fa6e8e26e8ca6e8b16e899,
        0x6e8816e8696e8526e83a6e8226e80a6e7f36e7db6e7c46e7ac6e7956e77d6e76,
        0x66e74f6e7386e7216e70a6e6f36e6dc6e6c56e6af6e6986e6816e66b6e6546e6,
        0x3e6e6286e6116e5fb6e5e56e5cf6e5b96e5a36e58d6e5776e5616e54b6e5366e,
        0x5206e50b6e4f56e4e06e4ca6e4b56e4a06e48b6e4756e4606e44b6e4366e4226,
        0xe40d6e3f86e3e36e3cf6e3ba6e3a56e3916e37d6e3686e3546e3406e32c6e317,
        0x6e3036e2ef6e2db6e2c86e2b46e2a06e28c6e2796e2656e2516e23e6e22b6e21,
        0x76e2046e1f16e1dd6e1ca6e1b76e1a46e1916e17e6e16b6e1596e1466e1336e1,
        0x216e10e6e0fc6e0e96e0d76e0c46e0b26e0a06e08e6e07b6e0696e0576e0456e,
        0x0336e0226e0106dffe6dfec6dfdb6dfc96dfb86dfa66df956df836df726df616,
        0xdf506df3f6df2d6df1c6df0b6defa6deea6ded96dec86deb76dea76de966de85,
        0x6de756de656de546de446de336de236de136de036ddf36dde36ddd36ddc36ddb,
        0x36dda36dd936dd846dd746dd656dd556dd456dd366dd276dd176dd086dcf96dc,
        0xea6dcda6dccb6dcbc6dcad6dc9e6dc906dc816dc726dc636dc556dc466dc376d,
        0xc296dc1a6dc0c6dbfe6dbef6dbe16dbd36dbc56dbb66dba86db9a6db8c6db7f6,
        0xdb716db636db556db476db3a6db2c6db1f6db116db046daf66dae96dadc6dace,
        0x6dac16dab46daa76da9a6da8d6da806da736da666da596da4d6da406da336da2,
        0x76da1a6da0e6da016d9f56d9e86d9dc6d9d06d9c46d9b86d9ab6d99f6d9936d9,
        0x876d97c6d9706d9646d9586d94c6d9416d9356d92a6d91e6d9136d9076d8fc6d,
        0x8f16d8e56d8da6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776d86d6,
        0xd8626d8576d84d6d8426d8386d82e6d8236d8196d80f6d8046d7fa6d7f06d7e6,
        0x6d7dc6d7d26d7c86d7be6d7b46d7ab6d7a16d7976d78e6d7846d77a6d7716d76,
        0x76d75e6d7556d74b6d7426d7396d7306d7276d71e6d7156d70c6d7036d6fa6d6,
        0xf16d6e96d6e06d6d76d6cf6d6c66d6be6d6b56d6ad6d6a46d69c6d6946d68c6d,
        0x6836d67b6d6736d66b6d6636d65b6d6546d64c6d6446d63c6d6356d62d6d6266,
        0xd61e6d6176d60f6d6086d6006d5f96d5f26d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b36d5ad6d5a66d59f6d5996d5926d58c6d5856d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51b6d5156d5106d50b6d5056d5006d4fb6d4f66d4f16d4ec6d4e76d,
        0x4e26d4dd6d4d86d4d36d4ce6d4ca6d4c56d4c16d4bc6d4b86d4b36d4af6d4aa6,
        0xd4a66d4a26d49e6d49a6d4966d4926d48e6d48a6d4866d4826d47e6d47b6d477,
        0x6d4746d4706d46d6d4696d4666d4626d45f6d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4446d4426d43f6d43c6d43a6d4376d4356d4326d4306d42e6d4,
        0x2c6d4296d4276d4256d4236d4216d41f6d41d6d41c6d41a6d4186d4176d4156d,
        0x4136d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77bff77bfa77bf077be077bcc77bb377b9577b7277b4b77b1f77aee77ab877a7,
        0xf77a41779fe779b87796d7791f778cd778777781e777c277762776ff77699776,
        0x30775c477556774e577472773fd773857730c772907721377194771137709177,
        0x00e76f8976f0376e7c76df476d6b76ce176c5676bcb76b3f76ab376a25769987,
        0x690a7687c767ed7675f766d076641765b276523764947640576376762e776258,
        0x761ca7613c760ae7602075f9375f0675e7975ded75d6175cd575c4a75bc075b3,
        0x575aac75a227599a759117588a758027577c756f575670755eb75566754e2754,
        0x5f753dc7535a752d875257751d775157750d87505974fdb74f5d74ee074e6474,
        0xde874d6d74cf374c7974c0074b8774b0f74a9774a20749aa74934748bf7484a7,
        0x47d674763746f07467e7460c7459b7452a744ba7444b743dc7436e7430074293,
        0x74226741ba7414e740e3740797400f73fa573f3c73ed473e6c73e0573d9e73d3,
        0x873cd273c6c73c0773ba373b3f73adc73a7973a16739b573953738f273892738,
        0x32737d27377373714736b673658735fb7359e73541734e57348a7342e733d473,
        0x37973320732c67326d73214731bc731647310d730b67305f7300972fb372f5e7,
        0x2f0972eb472e6072e0c72db872d6572d1272cc072c6d72c1c72bca72b7972b29,
        0x72ad872a8872a39729ea7299b7294c728fe728b07286272815727c87277c7272,
        0xf726e3726987264c72601725b77256c72522724d87248f72446723fd723b4723,
        0x6c72324722dd722957224e72207721c17217a72134720ef720a9720647201f71,
        0xfdb71f9671f5271f0f71ecb71e8871e4571e0271dc071d7d71d3b71cfa71cb87,
        0x1c7771c3671bf571bb571b7571b3571af571ab571a7671a37719f8719ba7197b,
        0x7193d718ff718c271884718477180a717cd717917175471718716dc716a17166,
        0x57162a715ef715b47157a7153f71505714cb71491714587141e713e5713ac713,
        0x747133b71303712ca712927125b71223711ec711b47117d7114771110710d971,
        0x0a37106d710377100170fcc70f9770f6170f2c70ef870ec370e8e70e5a70e267,
        0x0df270dbe70d8b70d5770d2470cf170cbe70c8b70c5970c2670bf470bc270b90,
        0x70b5e70b2c70afb70aca70a9970a6870a3770a06709d6709a570975709457091,
        0x5708e5708b6708867085770828707f9707ca7079b7076d7073e70710706e2706,
        0xb470686706587062b705fd705d0705a370576705497051c704f0704c37049770,
        0x46b7043f70413703e7703bc7039070365703397030e702e3702b87028e702637,
        0x02397020e701e4701ba70190701667013c70113700e9700c0700977006e70045,
        0x7001c6fff36ffcb6ffa26ff7a6ff516ff296ff016fed96feb26fe8a6fe626fe3,
        0xb6fe136fdec6fdc56fd9e6fd776fd516fd2a6fd036fcdd6fcb76fc906fc6a6fc,
        0x446fc1e6fbf96fbd36fbad6fb886fb636fb3d6fb186faf36face6faa96fa856f,
        0xa606fa3c6fa176f9f36f9cf6f9ab6f9876f9636f93f6f91b6f8f86f8d46f8b16,
        0xf88d6f86a6f8476f8246f8016f7de6f7bc6f7996f7776f7546f7326f7106f6ed,
        0x6f6cb6f6a96f6886f6666f6446f6236f6016f5e06f5bf6f59d6f57c6f55b6f53,
        0xa6f5196f4f96f4d86f4b76f4976f4776f4566f4366f4166f3f66f3d66f3b66f3,
        0x966f3776f3576f3386f3186f2f96f2da6f2ba6f29b6f27c6f25e6f23f6f2206f,
        0x2016f1e36f1c46f1a66f1886f1696f14b6f12d6f10f6f0f16f0d36f0b66f0986,
        0xf07a6f05d6f03f6f0226f0056efe86efca6efad6ef906ef746ef576ef3a6ef1d,
        0x6ef016eee46eec86eeac6ee8f6ee736ee576ee3b6ee1f6ee036ede76edcc6edb,
        0x06ed956ed796ed5e6ed426ed276ed0c6ecf16ecd66ecbb6eca06ec856ec6a6ec,
        0x4f6ec356ec1a6ec006ebe56ebcb6ebb16eb976eb7d6eb626eb496eb2f6eb156e,
        0xafb6eae16eac86eaae6ea956ea7b6ea626ea496ea2f6ea166e9fd6e9e46e9cb6,
        0xe9b26e99a6e9816e9686e9506e9376e91f6e9066e8ee6e8d66e8be6e8a56e88d,
        0x6e8756e85d6e8466e82e6e8166e7fe6e7e76e7cf6e7b86e7a06e7896e7726e75,
        0xb6e7436e72c6e7156e6fe6e6e86e6d16e6ba6e6a36e68d6e6766e6606e6496e6,
        0x336e61c6e6066e5f06e5da6e5c46e5ae6e5986e5826e56c6e5566e5416e52b6e,
        0x5156e5006e4ea6e4d56e4c06e4aa6e4956e4806e46b6e4566e4416e42c6e4176,
        0xe4026e3ee6e3d96e3c46e3b06e39b6e3876e3726e35e6e34a6e3366e3216e30d,
        0x6e2f96e2e56e2d16e2be6e2aa6e2966e2826e26f6e25b6e2486e2346e2216e20,
        0xe6e1fa6e1e76e1d46e1c16e1ae6e19b6e1886e1756e1626e14f6e13d6e12a6e1,
        0x176e1056e0f26e0e06e0cd6e0bb6e0a96e0976e0856e0726e0606e04e6e03c6e,
        0x02b6e0196e0076dff56dfe46dfd26dfc06dfaf6df9d6df8c6df7b6df696df586,
        0xdf476df366df256df146df036def26dee16ded06dec06deaf6de9e6de8e6de7d,
        0x6de6d6de5c6de4c6de3c6de2b6de1b6de0b6ddfb6ddeb6dddb6ddcb6ddbb6dda,
        0xb6dd9b6dd8c6dd7c6dd6c6dd5d6dd4d6dd3e6dd2e6dd1f6dd106dd006dcf16dc,
        0xe26dcd36dcc46dcb56dca66dc976dc886dc796dc6b6dc5c6dc4d6dc3f6dc306d,
        0xc226dc136dc056dbf66dbe86dbda6dbcc6dbbe6dbaf6dba16db936db866db786,
        0xdb6a6db5c6db4e6db416db336db256db186db0a6dafd6daf06dae26dad56dac8,
        0x6dabb6daad6daa06da936da866da796da6d6da606da536da466da3a6da2d6da2,
        0x06da146da076d9fb6d9ef6d9e26d9d66d9ca6d9be6d9b26d9a56d9996d98d6d9,
        0x826d9766d96a6d95e6d9526d9476d93b6d92f6d9246d9186d90d6d9026d8f66d,
        0x8eb6d8e06d8d56d8c96d8be6d8b36d8a86d89d6d8926d8886d87d6d8726d8676,
        0xd85d6d8526d8486d83d6d8336d8286d81e6d8146d8096d7ff6d7f56d7eb6d7e1,
        0x6d7d76d7cd6d7c36d7b96d7af6d7a66d79c6d7926d7896d77f6d7766d76c6d76,
        0x36d7596d7506d7476d73e6d7346d72b6d7226d7196d7106d7076d6ff6d6f66d6,
        0xed6d6e46d6dc6d6d36d6ca6d6c26d6b96d6b16d6a96d6a06d6986d6906d6886d,
        0x67f6d6776d66f6d6676d65f6d6586d6506d6486d6406d6396d6316d6296d6226,
        0xd61a6d6136d60b6d6046d5fd6d5f66d5ee6d5e76d5e06d5d96d5d26d5cb6d5c4,
        0x6d5be6d5b76d5b06d5a96d5a36d59c6d5966d58f6d5896d5826d57c6d5766d56,
        0xf6d5696d5636d55d6d5576d5516d54b6d5456d53f6d53a6d5346d52e6d5296d5,
        0x236d51d6d5186d5136d50d6d5086d5036d4fd6d4f86d4f36d4ee6d4e96d4e46d,
        0x4df6d4da6d4d66d4d16d4cc6d4c76d4c36d4be6d4ba6d4b56d4b16d4ad6d4a86,
        0xd4a46d4a06d49c6d4986d4946d4906d48c6d4886d4846d4806d47d6d4796d475,
        0x6d4726d46e6d46b6d4676d4646d4616d45e6d45a6d4576d4546d4516d44e6d44,
        0xb6d4486d4466d4436d4406d43e6d43b6d4386d4366d4346d4316d42f6d42d6d4,
        0x2a6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 191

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
        checkHeight grid (reachTick 149 191) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 191 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 191 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 191 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 191 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 191 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 191 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 191 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 191 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 191 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 191 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 191 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P191
