import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abf57abd37ab9c7ab4f7aaed7aa787a9ee7a9547a8a97a7ed7a7227a64,
        0xb7a5677a4787a37f7a27e7a1747a06579f4f79e3379d1579bf379acf799a7798,
        0x7f797567962d79503793d9792b1791897906378f3d78e1b78cf878bd978abc78,
        0x9a078888787717865c7854b7843c7832f782257811e7801a77f1777e1877d1b7,
        0x7c2177b2977a357794277852777657767a77591774ab773c8772e7772087712b,
        0x7705176f7976ea376dcf76cfe76c2e76b6176a96769cd76905768407677d766b,
        0xb765fc7653e76482763c87630f76259761a4760f17603f75f8f75ee075e3475d,
        0x8875cdf75c3675b9075aea75a46759a47590375863757c4757277568b755f175,
        0x558754c07542975393752ff7526c751da75149750b97502a74f9d74f1074e857,
        0x4dfb74d7174ce974c6274bdb74b5674ad274a4e749cc7494a748ca7484a747cb,
        0x7474d746d074654745d97455e744e47446b743f37437c74305742907421b741a,
        0x774133740c07404e73fdd73f6d73efd73e8e73e1f73db173d4473cd873c6c73c,
        0x0173b9673b2c73ac373a5b739f37398b73924738be73859737f47378f7372b73,
        0x6c87366573603735a273540734e07348073420733c17336373305732a77324a7,
        0x31ee7319273136730db730817302772fcd72f7472f1b72ec372e6b72e1472dbd,
        0x72d6772d1172cbb72c6672c1172bbd72b6972b1572ac272a6f72a1d729cb7297,
        0xa72929728d87288772837727e8727997274a726fb726ad7265f72612725c5725,
        0x787252c724e07249472449723fe723b3723697231f722d57228b72242721fa72,
        0x1b17216972121720da720937204c7200571fbf71f7971f3371eee71ea971e647,
        0x1e2071ddb71d9771d5471d1071ccd71c8a71c4871c0571bc371b8271b4071aff,
        0x71abe71a7d71a3d719fd719bd7197d7193d718fe718bf718817184271804717c,
        0x6717887174b7170d716d071693716577161b715de715a3715677152b714f0714,
        0xb57147a7144071405713cb71391713587131e712e5712ac712737123a7120271,
        0x1ca711927115a71122710eb710b37107c710457100f70fd870fa270f6c70f367,
        0x0f0070ecb70e9570e6070e2b70df670dc270d8d70d5970d2570cf170cbe70c8a,
        0x70c5770c2370bf070bbe70b8b70b5870b2670af470ac270a9070a5f70a2d709f,
        0xc709cb7099a709697093870907708d7708a7708777084770817707e8707b8707,
        0x897075a7072b706fc706cd7069f706717064270614705e6705b97058b7055d70,
        0x53070503704d6704a97047c7045070423703f7703ca7039e70372703477031b7,
        0x02ef702c4702997026e7024370218701ed701c2701987016e7014370119700ef,
        0x700c67009c7007270049700206fff66ffcd6ffa46ff7b6ff536ff2a6ff026fed,
        0x96feb16fe896fe616fe396fe116fdea6fdc26fd9b6fd746fd4d6fd266fcff6fc,
        0xd86fcb16fc8a6fc646fc3e6fc176fbf16fbcb6fba56fb806fb5a6fb346fb0f6f,
        0xae96fac46fa9f6fa7a6fa556fa306fa0c6f9e76f9c26f99e6f97a6f9566f9316,
        0xf90d6f8ea6f8c66f8a26f87f6f85b6f8386f8146f7f16f7ce6f7ab6f7886f766,
        0x6f7436f7206f6fe6f6dc6f6b96f6976f6756f6536f6316f60f6f5ee6f5cc6f5a,
        0xa6f5896f5686f5466f5256f5046f4e36f4c26f4a26f4816f4606f4406f4206f3,
        0xff6f3df6f3bf6f39f6f37f6f35f6f33f6f31f6f3006f2e06f2c16f2a26f2826f,
        0x2636f2446f2256f2066f1e76f1c96f1aa6f18b6f16d6f14f6f1306f1126f0f46,
        0xf0d66f0b86f09a6f07c6f05e6f0416f0236f0066efe86efcb6efae6ef906ef73,
        0x6ef566ef396ef1d6ef006eee36eec76eeaa6ee8e6ee716ee556ee396ee1d6ee0,
        0x06ede46edc96edad6ed916ed756ed5a6ed3e6ed236ed076ecec6ecd16ecb66ec,
        0x9b6ec806ec656ec4a6ec2f6ec146ebfa6ebdf6ebc56ebaa6eb906eb766eb5b6e,
        0xb416eb276eb0d6eaf36eada6eac06eaa66ea8c6ea736ea596ea406ea276ea0d6,
        0xe9f46e9db6e9c26e9a96e9906e9776e95e6e9466e92d6e9146e8fc6e8e36e8cb,
        0x6e8b36e89b6e8826e86a6e8526e83a6e8226e80a6e7f36e7db6e7c36e7ac6e79,
        0x46e77d6e7656e74e6e7376e7206e7096e6f26e6db6e6c46e6ad6e6966e67f6e6,
        0x696e6526e63b6e6256e60e6e5f86e5e26e5cc6e5b56e59f6e5896e5736e55d6e,
        0x5486e5326e51c6e5066e4f16e4db6e4c66e4b06e49b6e4866e4716e45b6e4466,
        0xe4316e41c6e4076e3f26e3de6e3c96e3b46e3a06e38b6e3766e3626e34e6e339,
        0x6e3256e3116e2fd6e2e96e2d56e2c16e2ad6e2996e2856e2716e25e6e24a6e23,
        0x66e2236e20f6e1fc6e1e96e1d56e1c26e1af6e19c6e1896e1766e1636e1506e1,
        0x3d6e12b6e1186e1056e0f36e0e06e0ce6e0bb6e0a96e0976e0846e0726e0606e,
        0x04e6e03c6e02a6e0186e0066dff46dfe36dfd16dfbf6dfae6df9c6df8b6df796,
        0xdf686df576df456df346df236df126df016def06dedf6dece6debd6deac6de9c,
        0x6de8b6de7a6de6a6de596de496de396de286de186de086ddf86dde76ddd76ddc,
        0x76ddb76dda86dd986dd886dd786dd686dd596dd496dd3a6dd2a6dd1b6dd0b6dc,
        0xfc6dced6dcde6dcce6dcbf6dcb06dca16dc926dc836dc746dc666dc576dc486d,
        0xc3a6dc2b6dc1c6dc0e6dc006dbf16dbe36dbd56dbc66dbb86dbaa6db9c6db8e6,
        0xdb806db726db646db566db486db3b6db2d6db1f6db126db046daf76daea6dadc,
        0x6dacf6dac26dab46daa76da9a6da8d6da806da736da666da596da4d6da406da3,
        0x36da266da1a6da0d6da016d9f46d9e86d9dc6d9cf6d9c36d9b76d9ab6d99f6d9,
        0x926d9866d97b6d96f6d9636d9576d94b6d9406d9346d9286d91d6d9116d9066d,
        0x8fa6d8ef6d8e46d8d86d8cd6d8c26d8b76d8ac6d8a16d8966d88b6d8806d8756,
        0xd86b6d8606d8556d84b6d8406d8366d82b6d8216d8166d80c6d8026d7f86d7ee,
        0x6d7e36d7d96d7cf6d7c56d7bc6d7b26d7a86d79e6d7946d78b6d7816d7786d76,
        0xe6d7656d75b6d7526d7496d73f6d7366d72d6d7246d71b6d7126d7096d7006d6,
        0xf76d6ee6d6e56d6dd6d6d46d6cb6d6c36d6ba6d6b26d6a96d6a16d6996d6916d,
        0x6886d6806d6786d6706d6686d6606d6586d6506d6486d6416d6396d6316d62a6,
        0xd6226d61b6d6136d60c6d6046d5fd6d5f66d5ef6d5e76d5e06d5d96d5d26d5cb,
        0x6d5c46d5bd6d5b76d5b06d5a96d5a26d59c6d5956d58f6d5886d5826d57c6d57,
        0x56d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5336d52e6d5,
        0x286d5226d51d6d5176d5126d50d6d5076d5026d4fd6d4f86d4f26d4ed6d4e86d,
        0x4e36d4de6d4da6d4d56d4d06d4cb6d4c76d4c26d4bd6d4b96d4b46d4b06d4ac6,
        0xd4a76d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abfa7abe47abb77ab757ab1d7aab27aa337a9a17a8fe7a84a7a7877a6b67a5d,
        0x97a4ef7a3fb7a2fd7a1f87a0eb79fd879ec079da379c8379b6079a3a79912797,
        0xe9796c0795977946d793447921b790f578fcf78eab78d8878c6778b4978a2d78,
        0x913787fb786e5785d3784c2783b5782a9781a17809b77f9877e9777d9977c9d7,
        0x7ba477aae779ba778c9777db776ee776057751d77439773567727677199770bd,
        0x76fe476f0d76e3876d6676c9576bc776afb76a3176968768a2767de7671b7665,
        0xb7659c764df764247636b762b4761fe7614a7609775fe775f3775e8a75dde75d,
        0x3375c8a75be375b3c75a98759f575953758b27581375775756d97563e755a475,
        0x50b75474753de75349752b57522275191751017507174fe374f5674eca74e407,
        0x4db674d2d74ca574c1e74b9974b1474a9074a0d7498b7490a7488a7480a7478c,
        0x7470e74692746167459b74521744a87442f743b774341742ca74255741e07416,
        0xd740fa740877401673fa573f3473ec573e5673de873d7b73d0e73ca273c3673b,
        0xcb73b6173af873a8f73a26739bf73958738f17388b73826737c17375d736fa73,
        0x69773634735d27357173510734b073450733f17339273334732d6732797321c7,
        0x31c07316473109730ae7305472ffa72fa172f4872eef72e9772e4072de872d92,
        0x72d3c72ce672c9072c3b72be772b9372b3f72aec72a9972a46729f4729a27295,
        0x172900728b07285f72810727c07277172722726d47268672639725eb7259e725,
        0x5272506724ba7246e72423723d87238e72343722fa722b0722677221e721d572,
        0x18d72145720fe720b67206f7202971fe271f9c71f5671f1171ecb71e8671e427,
        0x1dfd71db971d7571d3271cef71cac71c6971c2771be471ba271b6171b1f71ade,
        0x71a9e71a5d71a1d719dc7199d7195d7191e718df718a07186171823717e5717a,
        0x7717697172c716ef716b27167571639715fc715c071585715497150e714d3714,
        0x987145d71423713e8713ae713757133b71302712c87128f712577121e711e671,
        0x1ae711767113e71106710cf71098710617102a70ff370fbd70f8770f5170f1b7,
        0x0ee570eb070e7b70e4670e1170ddc70da870d7370d3f70d0b70cd770ca470c70,
        0x70c3d70c0a70bd770ba470b7270b3f70b0d70adb70aa970a7770a4670a14709e,
        0x3709b2709817095070920708ef708bf7088f7085f7082f707ff707d0707a1707,
        0x717074270713706e5706b670688706597062b705fd705cf705a2705747054770,
        0x519704ec704bf7049370466704397040d703e1703b4703887035d70331703057,
        0x02da702ae70283702587022d70202701d8701ad70183701597012e70104700da,
        0x700b1700877005e700347000b6ffe26ffb96ff906ff676ff3e6ff166feee6fec,
        0x56fe9d6fe756fe4d6fe256fdfe6fdd66fdaf6fd876fd606fd396fd126fceb6fc,
        0xc46fc9e6fc776fc516fc2b6fc046fbde6fbb86fb926fb6d6fb476fb226fafc6f,
        0xad76fab26fa8d6fa686fa436fa1e6f9f96f9d56f9b06f98c6f9686f9446f91f6,
        0xf8fc6f8d86f8b46f8906f86d6f8496f8266f8036f7e06f7bd6f79a6f7776f754,
        0x6f7326f70f6f6ed6f6ca6f6a86f6866f6646f6426f6206f5fe6f5dd6f5bb6f59,
        0xa6f5786f5576f5366f5156f4f46f4d36f4b26f4916f4716f4506f4306f40f6f3,
        0xef6f3cf6f3af6f38f6f36f6f34f6f32f6f3106f2f06f2d16f2b16f2926f2736f,
        0x2546f2356f2166f1f76f1d86f1b96f19b6f17c6f15e6f13f6f1216f1036f0e56,
        0xf0c76f0a96f08b6f06d6f04f6f0326f0146eff76efda6efbc6ef9f6ef826ef65,
        0x6ef486ef2b6ef0e6eef16eed56eeb86ee9c6ee7f6ee636ee476ee2b6ee0e6edf,
        0x26edd76edbb6ed9f6ed836ed676ed4c6ed306ed156ecfa6ecde6ecc36eca86ec,
        0x8d6ec726ec576ec3c6ec226ec076ebec6ebd26ebb76eb9d6eb836eb696eb4e6e,
        0xb346eb1a6eb006eae66eacd6eab36ea996ea806ea666ea4d6ea336ea1a6ea016,
        0xe9e86e9ce6e9b56e99c6e9846e96b6e9526e9396e9216e9086e8f06e8d76e8bf,
        0x6e8a76e88e6e8766e85e6e8466e82e6e8166e7ff6e7e76e7cf6e7b86e7a06e78,
        0x96e7716e75a6e7426e72b6e7146e6fd6e6e66e6cf6e6b86e6a16e68b6e6746e6,
        0x5d6e6476e6306e61a6e6036e5ed6e5d76e5c16e5aa6e5946e57e6e5686e5536e,
        0x53d6e5276e5116e4fc6e4e66e4d16e4bb6e4a66e4906e47b6e4666e4516e43c6,
        0xe4276e4126e3fd6e3e86e3d36e3bf6e3aa6e3956e3816e36c6e3586e3436e32f,
        0x6e31b6e3076e2f36e2df6e2cb6e2b76e2a36e28f6e27b6e2676e2546e2406e22,
        0xd6e2196e2066e1f26e1df6e1cc6e1b96e1a66e1926e17f6e16c6e15a6e1476e1,
        0x346e1216e10f6e0fc6e0e96e0d76e0c46e0b26e0a06e08d6e07b6e0696e0576e,
        0x0456e0336e0216e00f6dffd6dfeb6dfda6dfc86dfb66dfa56df936df826df716,
        0xdf5f6df4e6df3d6df2c6df1a6df096def86dee76ded66dec66deb56dea46de93,
        0x6de836de726de626de516de416de306de206de106de006ddf06dddf6ddcf6ddb,
        0xf6ddaf6dda06dd906dd806dd706dd616dd516dd416dd326dd226dd136dd046dc,
        0xf46dce56dcd66dcc76dcb86dca96dc9a6dc8b6dc7c6dc6d6dc5e6dc506dc416d,
        0xc326dc246dc156dc076dbf86dbea6dbdc6dbcd6dbbf6dbb16dba36db956db876,
        0xdb796db6b6db5d6db4f6db426db346db266db196db0b6dafe6daf06dae36dad5,
        0x6dac86dabb6daae6daa16da946da876da7a6da6d6da606da536da466da396da2,
        0xd6da206da146da076d9fa6d9ee6d9e26d9d56d9c96d9bd6d9b16d9a56d9986d9,
        0x8c6d9806d9756d9696d95d6d9516d9456d93a6d92e6d9226d9176d90b6d9006d,
        0x8f56d8e96d8de6d8d36d8c86d8bd6d8b16d8a66d89b6d8916d8866d87b6d8706,
        0xd8656d85b6d8506d8456d83b6d8306d8266d81c6d8116d8076d7fd6d7f36d7e9,
        0x6d7de6d7d46d7ca6d7c16d7b76d7ad6d7a36d7996d7906d7866d77c6d7736d76,
        0x96d7606d7576d74d6d7446d73b6d7326d7286d71f6d7166d70d6d7046d6fb6d6,
        0xf36d6ea6d6e16d6d86d6d06d6c76d6bf6d6b66d6ae6d6a56d69d6d6956d68c6d,
        0x6846d67c6d6746d66c6d6646d65c6d6546d64c6d6456d63d6d6356d62d6d6266,
        0xd61e6d6176d60f6d6086d6016d5f96d5f26d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b36d5ac6d5a66d59f6d5996d5926d58c6d5856d57f6d5786d57,
        0x26d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5366d5306d52b6d5,
        0x256d5206d51a6d5156d50f6d50a6d5056d4ff6d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 203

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
        checkHeight grid (reachTick 149 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 203 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 203 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 203 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 203 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 203 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P203
