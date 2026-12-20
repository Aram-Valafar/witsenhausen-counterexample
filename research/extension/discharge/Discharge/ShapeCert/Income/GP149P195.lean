import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfc78bef78bdb78bbe78b9978b6d78b3978afd78aba78a7078a1e789c,
        0x678967789027889778826787af78734786b37862e785a47851678484783ee783,
        0x55782b87821978177780d27802a77f8177ed677e2977d7b77ccb77c1a77b6877,
        0xab577a017794d77898777e27772c77676775c07750a774547739e772e8772337,
        0x717e770c97701576f6176eae76dfb76d4976c9876be776b3876a89769da7692d,
        0x76880767d47672a76680765d67652e76487763e17633b76297761f376151760a,
        0xf7600f75f6f75ed175e3375d9675cfa75c6075bc675b2d75a95759fe75968758,
        0xd37583f757ac7571a75689755f875569754da7544d753c075334752a97521f75,
        0x1967510d7508674fff74f7a74ef574e7174ded74d6b74ce974c6974be874b697,
        0x4aeb74a6d749f074974748f97487e748047478b747137469b74624745ad74538,
        0x744c37444f743db74368742f67428574214741a474134740c57405773fe973f7,
        0xc73f1073ea473e3973dce73d6473cfb73c9273c2973bc273b5b73af473a8e73a,
        0x29739c47395f738fb7389873835737d37377173710736af7364f735ef7359073,
        0x531734d37347573418733bb7335f73303732a77324c731f2731987313e730e57,
        0x308c7303472fdc72f8472f2d72ed772e8172e2b72dd572d8072d2c72cd872c84,
        0x72c3172bde72b8b72b3972ae772a9572a44729f4729a37295372904728b47286,
        0x572817727c97277b7272d726e07269372647725fa725af7256372518724cd724,
        0x8372438723ee723a57235c72313722ca722827223a721f2721ab721637211d72,
        0x0d6720907204a7200471fbf71f7a71f3571ef071eac71e6871e2471de171d9e7,
        0x1d5b71d1871cd671c9471c5271c1071bcf71b8e71b4d71b0c71acc71a8c71a4c,
        0x71a0d719cd7198e7194f71911718d2718947185671819717db7179e717617172,
        0x4716e8716ab7166f71633715f8715bc71581715467150b714d1714967145c714,
        0x22713e9713af713767133d71304712cb712937125a71222711ea711b37117b71,
        0x1447110d710d67109f710697103270ffc70fc670f9070f5b70f2570ef070ebb7,
        0x0e8670e5170e1d70de970db470d8070d4d70d1970ce670cb270c7f70c4c70c19,
        0x70be770bb470b8270b5070b1e70aec70abb70a8970a5870a27709f6709c57099,
        0x4709647093470903708d3708a4708747084470815707e6707b67078870759707,
        0x2a706fc706cd7069f706717064370615705e8705ba7058d7055f705327050570,
        0x4d9704ac704807045370427703fb703cf703a3703777034c70320702f5702ca7,
        0x029f70274702497021f701f4701ca7019f701757014b70121700f8700ce700a4,
        0x7007b7005270029700006ffd76ffae6ff856ff5d6ff356ff0c6fee46febc6fe9,
        0x46fe6c6fe456fe1d6fdf66fdce6fda76fd806fd596fd326fd0b6fce56fcbe6fc,
        0x986fc716fc4b6fc256fbff6fbd96fbb36fb8e6fb686fb436fb1d6faf86fad36f,
        0xaae6fa896fa646fa406fa1b6f9f76f9d26f9ae6f98a6f9666f9426f91e6f8fa6,
        0xf8d66f8b36f88f6f86c6f8496f8266f8036f7e06f7bd6f79a6f7776f7556f732,
        0x6f7106f6ee6f6cb6f6a96f6876f6656f6446f6226f6006f5df6f5bd6f59c6f57,
        0xb6f55a6f5396f5186f4f76f4d66f4b56f4956f4746f4546f4336f4136f3f36f3,
        0xd36f3b36f3936f3736f3546f3346f3146f2f56f2d66f2b66f2976f2786f2596f,
        0x23a6f21b6f1fc6f1de6f1bf6f1a16f1826f1646f1466f1276f1096f0eb6f0cd6,
        0xf0b06f0926f0746f0576f0396f01c6effe6efe16efc46efa76ef8a6ef6d6ef50,
        0x6ef336ef166eefa6eedd6eec06eea46ee886ee6b6ee4f6ee336ee176edfb6edd,
        0xf6edc46eda86ed8c6ed716ed556ed3a6ed1e6ed036ece86eccd6ecb26ec976ec,
        0x7c6ec616ec466ec2c6ec116ebf66ebdc6ebc26eba76eb8d6eb736eb596eb3f6e,
        0xb256eb0b6eaf16ead76eabe6eaa46ea8a6ea716ea586ea3e6ea256ea0c6e9f36,
        0xe9da6e9c16e9a86e98f6e9766e95d6e9456e92c6e9146e8fb6e8e36e8cb6e8b2,
        0x6e89a6e8826e86a6e8526e83a6e8226e80b6e7f36e7db6e7c46e7ac6e7956e77,
        0xd6e7666e74f6e7386e7206e7096e6f26e6dc6e6c56e6ae6e6976e6806e66a6e6,
        0x536e63d6e6266e6106e5fa6e5e46e5cd6e5b76e5a16e58b6e5756e55f6e54a6e,
        0x5346e51e6e5096e4f36e4de6e4c86e4b36e49e6e4886e4736e45e6e4496e4346,
        0xe41f6e40a6e3f56e3e16e3cc6e3b76e3a36e38e6e37a6e3656e3516e33d6e328,
        0x6e3146e3006e2ec6e2d86e2c46e2b06e29d6e2896e2756e2616e24e6e23a6e22,
        0x76e2136e2006e1ed6e1da6e1c66e1b36e1a06e18d6e17a6e1676e1556e1426e1,
        0x2f6e11c6e10a6e0f76e0e56e0d26e0c06e0ae6e09b6e0896e0776e0656e0536e,
        0x0416e02f6e01d6e00b6dff96dfe86dfd66dfc46dfb36dfa16df906df7e6df6d6,
        0xdf5c6df4b6df396df286df176df066def56dee46ded46dec36deb26dea16de91,
        0x6de806de706de5f6de4f6de3e6de2e6de1e6de0e6ddfd6dded6dddd6ddcd6ddb,
        0xd6ddad6dd9e6dd8e6dd7e6dd6e6dd5f6dd4f6dd406dd306dd216dd116dd026dc,
        0xf36dce46dcd56dcc56dcb66dca76dc986dc8a6dc7b6dc6c6dc5d6dc4e6dc406d,
        0xc316dc236dc146dc066dbf76dbe96dbdb6dbcd6dbbe6dbb06dba26db946db866,
        0xdb786db6a6db5d6db4f6db416db346db266db186db0b6dafd6daf06dae36dad5,
        0x6dac86dabb6daae6daa16da946da876da7a6da6d6da606da536da466da3a6da2,
        0xd6da206da146da076d9fb6d9ee6d9e26d9d66d9c96d9bd6d9b16d9a56d9996d9,
        0x8d6d9816d9756d9696d95d6d9526d9466d93a6d92f6d9236d9186d90c6d9016d,
        0x8f66d8ea6d8df6d8d46d8c96d8bd6d8b26d8a76d89c6d8926d8876d87c6d8716,
        0xd8666d85c6d8516d8476d83c6d8326d8276d81d6d8136d8086d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a46d79b6d7916d7876d77e6d7746d76,
        0xb6d7616d7586d74f6d7456d73c6d7336d72a6d7216d7186d70f6d7066d6fd6d6,
        0xf46d6eb6d6e36d6da6d6d16d6c96d6c06d6b86d6af6d6a76d69f6d6966d68e6d,
        0x6866d67e6d6766d66e6d6666d65e6d6566d64e6d6466d63e6d6376d62f6d6286,
        0xd6206d6196d6116d60a6d6026d5fb6d5f46d5ed6d5e66d5de6d5d76d5d06d5ca,
        0x6d5c36d5bc6d5b56d5ae6d5a86d5a16d59a6d5946d58d6d5876d5816d57a6d57,
        0x46d56e6d5686d5616d55b6d5556d54f6d5496d5436d53e6d5386d5326d52d6d5,
        0x276d5216d51c6d5166d5116d50c6d5066d5016d4fc6d4f76d4f16d4ec6d4e76d,
        0x4e26d4de6d4d96d4d46d4cf6d4ca6d4c66d4c16d4bd6d4b86d4b46d4af6d4ab6,
        0xd4a76d4a36d49e6d49a6d4966d4926d48e6d48a6d4866d4836d47f6d47b6d478,
        0x6d4746d4706d46d6d46a6d4666d4636d4606d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4456d4426d43f6d43d6d43a6d4376d4356d4336d4306d42e6d4,
        0x2c6d4296d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfe78bf678be578bcd78bac78b8378b5378b1b78adb78a9578a47789f27899,
        0x678935788cc7885e787ea78771786f378670785e87855c784cd78438783a1783,
        0x0678268781c7781247807e77fd577f2b77e7f77dd277d2377c7277bc177b0e77,
        0xa5b779a6778f27783c77787776d17761b77565774af773f9773437728d771d87,
        0x71237706e76fbb76f0776e5476da276cf076c3f76b8f76ae076a3176983768d6,
        0x7682a7677f766d47662b76582764da764337638e762e976245761a2761007605,
        0xf75fbf75f2075e8175de475d4875cad75c1275b7975ae175a49759b37591d758,
        0x89757f575763756d175640755b07552175493754067537a752ee75264751da75,
        0x151750ca7504374fbc74f3774eb374e2f74dac74d2a74ca974c2874ba974b2a7,
        0x4aac74a2e749b274936748bb74841747c77474f746d67465f745e874572744fd,
        0x7448974415743a27432f742bd7424c741dc7416c740fc7408e7402073fb273f4,
        0x673eda73e6e73e0373d9973d2f73cc673c5d73bf573b8e73b2773ac173a5b739,
        0xf6739917392d738ca7386673804737a273740736df7367f7361f735bf7356073,
        0x502734a473446733e97338d73331732d57327a7321f731c57316b73111730b87,
        0x30607300872fb072f5972f0272eac72e5672e0072dab72d5672d0272cae72c5a,
        0x72c0772bb472b6272b1072abe72a6d72a1c729cb7297b7292b728dc7288d7283,
        0xe727f0727a27275472706726b97266d72620725d4725897253d724f2724a8724,
        0x5d72413723ca7238072337722ee722a67225e72216721ce7218772140720f972,
        0x0b37206d7202771fe171f9c71f5771f1271ece71e8a71e4671e0371dbf71d7c7,
        0x1d3971cf771cb571c7371c3171bef71bae71b6d71b2d71aec71aac71a6c71a2c,
        0x719ed719ae7196f71930718f1718b37187571837717fa717bc7177f717427170,
        0x6716c97168d7165171615715da7159f7156471529714ee714b4714797143f714,
        0x05713cc713927135971320712e7712af712767123e71206711ce711977115f71,
        0x128710f1710ba710847104d7101770fe170fab70f7570f4070f0b70ed670ea17,
        0x0e6c70e3770e0370dcf70d9a70d6770d3370cff70ccc70c9970c6670c3370c00,
        0x70bce70b9b70b6970b3770b0570ad370aa270a7170a3f70a0e709dd709ad7097,
        0xc7094c7091b708eb708bb7088c7085c7082d707fd707ce7079f7077070741707,
        0x13706e4706b6706887065a7062c705fe705d1705a370576705497051c704ef70,
        0x4c270496704697043d70411703e5703b97038d70362703367030b702df702b47,
        0x02897025f7023470209701df701b47018a70160701367010c700e3700b970090,
        0x700667003d700146ffeb6ffc26ff9a6ff716ff496ff206fef86fed06fea86fe8,
        0x06fe586fe316fe096fde26fdbb6fd936fd6c6fd456fd1f6fcf86fcd16fcab6fc,
        0x856fc5e6fc386fc126fbec6fbc66fba16fb7b6fb556fb306fb0b6fae66fac16f,
        0xa9c6fa776fa526fa2d6fa096f9e46f9c06f99c6f9786f9546f9306f90c6f8e86,
        0xf8c56f8a16f87e6f85a6f8376f8146f7f16f7ce6f7ab6f7896f7666f7436f721,
        0x6f6ff6f6dc6f6ba6f6986f6766f6556f6336f6116f5f06f5ce6f5ad6f58b6f56,
        0xa6f5496f5286f5076f4e66f4c66f4a56f4846f4646f4446f4236f4036f3e36f3,
        0xc36f3a36f3836f3636f3446f3246f3056f2e56f2c66f2a76f2886f2686f24a6f,
        0x22b6f20c6f1ed6f1ce6f1b06f1916f1736f1556f1376f1186f0fa6f0dc6f0be6,
        0xf0a16f0836f0656f0486f02a6f00d6eff06efd26efb56ef986ef7b6ef5e6ef41,
        0x6ef256ef086eeeb6eecf6eeb26ee966ee7a6ee5d6ee416ee256ee096eded6edd,
        0x16edb66ed9a6ed7e6ed636ed476ed2c6ed116ecf56ecda6ecbf6eca46ec896ec,
        0x6e6ec546ec396ec1e6ec046ebe96ebcf6ebb46eb9a6eb806eb666eb4c6eb326e,
        0xb186eafe6eae46eaca6eab16ea976ea7e6ea646ea4b6ea326ea186e9ff6e9e66,
        0xe9cd6e9b46e99b6e9826e96a6e9516e9386e9206e9076e8ef6e8d76e8be6e8a6,
        0x6e88e6e8766e85e6e8466e82e6e8166e7ff6e7e76e7cf6e7b86e7a06e7896e77,
        0x26e75a6e7436e72c6e7156e6fe6e6e76e6d06e6b96e6a26e68c6e6756e65f6e6,
        0x486e6326e61b6e6056e5ef6e5d86e5c26e5ac6e5966e5806e56a6e5556e53f6e,
        0x5296e5136e4fe6e4e86e4d36e4be6e4a86e4936e47e6e4696e4546e43e6e42a6,
        0xe4156e4006e3eb6e3d66e3c26e3ad6e3986e3846e36f6e35b6e3476e3336e31e,
        0x6e30a6e2f66e2e26e2ce6e2ba6e2a66e2936e27f6e26b6e2586e2446e2316e21,
        0xd6e20a6e1f66e1e36e1d06e1bd6e1aa6e1976e1846e1716e15e6e14b6e1386e1,
        0x266e1136e1006e0ee6e0db6e0c96e0b76e0a46e0926e0806e06e6e05c6e04a6e,
        0x0386e0266e0146e0026dff06dfdf6dfcd6dfbc6dfaa6df996df876df766df646,
        0xdf536df426df316df206df0f6defe6deed6dedc6decb6deba6deaa6de996de88,
        0x6de786de676de576de466de366de266de166de056ddf56dde56ddd56ddc56ddb,
        0x56dda56dd966dd866dd766dd676dd576dd476dd386dd286dd196dd0a6dcfa6dc,
        0xeb6dcdc6dccd6dcbe6dcaf6dca06dc916dc826dc736dc656dc566dc476dc396d,
        0xc2a6dc1b6dc0d6dbff6dbf06dbe26dbd46dbc66dbb76dba96db9b6db8d6db7f6,
        0xdb716db646db566db486db3a6db2d6db1f6db126db046daf76dae96dadc6dacf,
        0x6dac16dab46daa76da9a6da8d6da806da736da666da596da4d6da406da336da2,
        0x76da1a6da0d6da016d9f56d9e86d9dc6d9d06d9c36d9b76d9ab6d99f6d9936d9,
        0x876d97b6d96f6d9636d9586d94c6d9406d9356d9296d91d6d9126d9076d8fb6d,
        0x8f06d8e56d8d96d8ce6d8c36d8b86d8ad6d8a26d8976d88c6d8816d8776d86c6,
        0xd8616d8566d84c6d8416d8376d82c6d8226d8186d80d6d8036d7f96d7ef6d7e5,
        0x6d7db6d7d16d7c76d7bd6d7b36d7a96d7a06d7966d78c6d7836d7796d7706d76,
        0x66d75d6d7536d74a6d7416d7386d72e6d7256d71c6d7136d70a6d7016d6f96d6,
        0xf06d6e76d6de6d6d66d6cd6d6c56d6bc6d6b46d6ab6d6a36d69a6d6926d68a6d,
        0x6826d67a6d6726d66a6d6626d65a6d6526d64a6d6426d63b6d6336d62b6d6246,
        0xd61c6d6156d60d6d6066d5ff6d5f76d5f06d5e96d5e26d5db6d5d46d5cd6d5c6,
        0x6d5bf6d5b86d5b26d5ab6d5a46d59e6d5976d5916d58a6d5846d57d6d5776d57,
        0x16d56b6d5646d55e6d5586d5526d54c6d5466d5416d53b6d5356d52f6d52a6d5,
        0x246d51f6d5196d5146d50e6d5096d5046d4fe6d4f96d4f46d4ef6d4ea6d4e56d,
        0x4e06d4db6d4d66d4d26d4cd6d4c86d4c46d4bf6d4ba6d4b66d4b26d4ad6d4a96,
        0xd4a56d4a16d49c6d4986d4946d4906d48c6d4886d4856d4816d47d6d4796d476,
        0x6d4726d46f6d46b6d4686d4656d4616d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4406d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 195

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
        checkHeight grid (reachTick 149 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 195 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 195 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 195 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 195 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 195 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P195
