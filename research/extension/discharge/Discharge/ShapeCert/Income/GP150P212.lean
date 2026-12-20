import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfdf7cf7e7cee07ce067ccf87cbbe7ca567c8ce7c7297c56a7c3987c1b,
        0xb7bfd27bde27bbed7b9f97b8057b6147b4277b23d7b05a7ae7e7aca87aad87a9,
        0x117a7517a5997a3e87a23f7a09d79f0479d7279be679a63798e57976f7960079,
        0x49779335791d87908278f3178de778ca178b6178a27788f1787c1786957856e7,
        0x844b7832d78214780fe77fec77edf77dd577ccf77bcd77acf779d4778dc777e8,
        0x776f6776087751d77435773507726e7718f770b276fd876f0176e2c76d5a76c8,
        0xa76bbc76af176a28769627689d767db7671b7665c765a0764e67642e76377762,
        0xc3762107615f760b07600275f5675eac75e0375d5c75cb775c1375b7075acf75,
        0xa3075992758f57585a757c07572775690755fa75565754d27543f753ae7531e7,
        0x52907520275176750ea7506074fd774f4f74ec874e4274dbd74d3974cb674c33,
        0x74bb274b3274ab374a35749b77493b748bf74844747cb74752746d974662745e,
        0xb74576745017448c74419743a674334742c374253741e3741747410674098740,
        0x2b73fbf73f5473ee973e7f73e1573dac73d4473cdc73c7573c0f73ba973b4373,
        0xadf73a7b73a17739b473952738f07388f7382e737ce7376f73710736b1736537,
        0x35f6735997353c734e0734857342a733cf733757331c732c37326a73212731ba,
        0x731637310c730b6730607300a72fb572f6172f0d72eb972e6572e1272dc072d6,
        0xe72d1c72ccb72c7a72c2972bd972b8972b3a72aeb72a9c72a4e72a00729b2729,
        0x6572918728cc7288072834727e87279d7275272708726be726747262b725e272,
        0x5997255072508724c07247972432723eb723a47235e72318722d27228d722487,
        0x2203721bf7217a72136720f3720af7206c7202971fe771fa571f6371f2171ee0,
        0x71e9e71e5d71e1d71ddc71d9c71d5c71d1d71cdd71c9e71c5f71c2171be271ba,
        0x471b6671b2971aeb71aae71a7171a34719f8719bc7197f7194471908718cd718,
        0x92718577181c717e2717a77176d71734716fa716c1716887164f71616715dd71,
        0x5a57156d71535714fd714c67148e7145771420713ea713b37137d71347713117,
        0x12db712a5712707123b71206711d17119c7116871133710ff710cb7109871064,
        0x7103170ffe70fcb70f9870f6570f3370f0070ece70e9c70e6a70e3970e0770dd,
        0x670da570d7470d4370d1270ce270cb170c8170c5170c2170bf170bc270b9270b,
        0x6370b3470b0570ad670aa870a7970a4b70a1d709ef709c170993709657093870,
        0x90b708dd708b070883708577082a707fe707d1707a5707797074d70721706f67,
        0x06ca7069f70674706497061e705f3705c87059e70573705497051f704f5704cb,
        0x704a1704777044e70425703fb703d2703a970380703577032f70306702de702b,
        0x67028d702657023d70216701ee701c67019f70178701507012970102700db700,
        0xb57008e70068700417001b6fff56ffcf6ffa96ff836ff5d6ff386ff126feed6f,
        0xec76fea26fe7d6fe586fe336fe0e6fdea6fdc56fda16fd7d6fd586fd346fd106,
        0xfcec6fcc86fca56fc816fc5e6fc3a6fc176fbf46fbd16fbae6fb8b6fb686fb45,
        0x6fb236fb006fade6fabc6fa996fa776fa556fa336fa116f9f06f9ce6f9ad6f98,
        0xb6f96a6f9496f9276f9066f8e56f8c56f8a46f8836f8626f8426f8226f8016f7,
        0xe16f7c16f7a16f7816f7616f7416f7216f7026f6e26f6c36f6a46f6846f6656f,
        0x6466f6276f6086f5e96f5cb6f5ac6f58d6f56f6f5506f5326f5146f4f66f4d86,
        0xf4ba6f49c6f47e6f4606f4436f4256f4086f3ea6f3cd6f3b06f3926f3756f358,
        0x6f33b6f31f6f3026f2e56f2c96f2ac6f2906f2736f2576f23b6f21f6f2036f1e,
        0x76f1cb6f1af6f1936f1776f15c6f1406f1256f1096f0ee6f0d36f0b86f09d6f0,
        0x826f0676f04c6f0316f0176effc6efe16efc76efac6ef926ef786ef5e6ef446e,
        0xf2a6ef106eef66eedc6eec26eea86ee8f6ee756ee5c6ee426ee296ee106edf76,
        0xedde6edc46edab6ed936ed7a6ed616ed486ed306ed176ecff6ece66ecce6ecb5,
        0x6ec9d6ec856ec6d6ec556ec3d6ec256ec0d6ebf66ebde6ebc66ebaf6eb976eb8,
        0x06eb686eb516eb3a6eb236eb0c6eaf56eade6eac76eab06ea996ea826ea6c6ea,
        0x556ea3f6ea286ea126e9fb6e9e56e9cf6e9b96e9a36e98d6e9776e9616e94b6e,
        0x9356e91f6e90a6e8f46e8df6e8c96e8b46e89f6e8896e8746e85f6e84a6e8356,
        0xe8206e80b6e7f66e7e16e7cd6e7b86e7a36e78f6e77a6e7666e7516e73d6e729,
        0x6e7156e7016e6ec6e6d86e6c46e6b16e69d6e6896e6756e6626e64e6e63a6e62,
        0x76e6146e6006e5ed6e5da6e5c66e5b36e5a06e58d6e57a6e5676e5546e5426e5,
        0x2f6e51c6e50a6e4f76e4e46e4d26e4c06e4ad6e49b6e4896e4776e4646e4526e,
        0x4406e42e6e41c6e40b6e3f96e3e76e3d56e3c46e3b26e3a16e38f6e37e6e36c6,
        0xe35b6e34a6e3396e3286e3176e3066e2f56e2e46e2d36e2c26e2b16e2a16e290,
        0x6e27f6e26f6e25e6e24e6e23e6e22d6e21d6e20d6e1fd6e1ec6e1dc6e1cc6e1b,
        0xc6e1ad6e19d6e18d6e17d6e16e6e15e6e14e6e13f6e12f6e1206e1116e1016e0,
        0xf26e0e36e0d46e0c46e0b56e0a66e0976e0896e07a6e06b6e05c6e04e6e03f6e,
        0x0306e0226e0136e0056dff66dfe86dfda6dfcc6dfbd6dfaf6dfa16df936df856,
        0xdf776df696df5c6df4e6df406df336df256df176df0a6defc6deef6dee26ded4,
        0x6dec76deba6dead6dea06de936de866de796de6c6de5f6de526de456de396de2,
        0xc6de1f6de136de066ddfa6dded6dde16ddd56ddc96ddbc6ddb06dda46dd986dd,
        0x8c6dd806dd746dd686dd5d6dd516dd456dd396dd2e6dd226dd176dd0b6dd006d,
        0xcf56dce96dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc706,
        0xdc666dc5b6dc506dc466dc3b6dc316dc266dc1c6dc126dc086dbfd6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbad6dba46db9a6db906db876db7d6db746db6,
        0xa6db616db576db4e6db456db3c6db326db296db206db176db0e6db056dafc6da,
        0xf46daeb6dae26dad96dad16dac86dac06dab76daaf6daa66da9e6da966da8e6d,
        0xa856da7d6da756da6d6da656da5d6da556da4e6da466da3e6da366da2f6da276,
        0xda206da186da116da096da026d9fb6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b56d9ae6d9a76d9a16d99a6d9936d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91c6d9166d9116d90b6d9066d9016d8fc6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d96d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cff07cfaf7cf2f7ce727cd7e7cc5a7cb087c9907c7f97c6467c47e7c2a67c0c,
        0x37bed67bce47baef7b8fb7b7097b51a7b32e7b1487af687ad907abbd7a9f17a8,
        0x2e7a6727a4be7a3117a16b79fce79e3879caa79b22799a279828796b67954a79,
        0x3e4792857912b78fd878e8a78d4278c0078ac27898b788587872978600784db7,
        0x83bb7829f781887807477f6577e5977d5177c4d77b4d77a5077957778617776e,
        0x7767f77592774a9773c2772df771fe771207704576f6c76e9676dc276cf176c2,
        0x376b5676a8c769c5768ff7683c7677a766bb765fe7654376489763d27631c762,
        0x69761b7761077605875fac75f0175e5775daf75d0975c6475bc175b2075a7f75,
        0x9e075943758a77580d75773756db75645755af7551b75488753f675366752d77,
        0x5249751bb75130750a57501b74f9274f0b74e8474dff74d7a74cf774c7474bf3,
        0x74b7274af274a74749f674979748fd74882748077478e747157469d74627745b,
        0x07453b744c674453743e07436d742fc7428b7421b741ac7413d740cf7406273f,
        0xf573f8973f1e73eb373e4a73de073d7873d1073ca873c4273bdc73b7673b1173,
        0xaad73a49739e67398373921738c07385f737fe7379e7373f736e073682736247,
        0x35c77356a7350e734b273457733fc733a273348732ef732967323e731e67318e,
        0x73137730e17308b7303572fe072f8b72f3772ee372e8f72e3c72de972d9772d4,
        0x572cf372ca272c5172c0172bb172b6172b1272ac372a7572a27729d97298c729,
        0x3f728f2728a67285a7280e727c3727787272d726e3726997264f72606725bd72,
        0x5757252c724e47249d724557240e723c8723817233b722f5722b07226a722257,
        0x21e17219c7215872115720d17208e7204b7200871fc671f8471f4271f0071ebf,
        0x71e7e71e3d71dfc71dbc71d7c71d3c71cfd71cbe71c7f71c4071c0171bc371b8,
        0x571b4771b0a71acc71a8f71a5371a16719da7199d7196271926718ea718af718,
        0x7471839717ff717c57178a7175071717716dd716a47166b71632715f9715c171,
        0x5897155171519714e1714aa714737143c71405713ce71398713627132c712f67,
        0x12c07128b7125571220711eb711b6711827114e71119710e5710b27107e7104a,
        0x7101770fe470fb170f7e70f4c70f1970ee770eb570e8370e5170e2070dee70db,
        0xd70d8c70d5b70d2a70cfa70cc970c9970c6970c3970c0970bda70baa70b7b70b,
        0x4c70b1c70aee70abf70a9070a6270a3470a06709d8709aa7097c7094f7092170,
        0x8f4708c77089a7086d7084070814707e7707bb7078f70763707377070c706e07,
        0x06b5706897065e7063370608705de705b3705887055e705347050a704e0704b6,
        0x7048c704637043970410703e7703be703957036c703437031a702f2702ca702a,
        0x170279702517022a70202701da701b37018b701647013d70116700ef700c8700,
        0xa17007b700547002e700086ffe26ffbc6ff966ff706ff4a6ff256feff6feda6f,
        0xeb56fe906fe6b6fe466fe216fdfc6fdd86fdb36fd8f6fd6a6fd466fd226fcfe6,
        0xfcda6fcb76fc936fc6f6fc4c6fc296fc056fbe26fbbf6fb9c6fb796fb576fb34,
        0x6fb116faef6facd6faaa6fa886fa666fa446fa226fa016f9df6f9bd6f99c6f97,
        0xa6f9596f9386f9176f8f66f8d56f8b46f8936f8736f8526f8326f8116f7f16f7,
        0xd16f7b16f7916f7716f7516f7316f7126f6f26f6d36f6b36f6946f6756f6566f,
        0x6376f6186f5f96f5da6f5bb6f59d6f57e6f5606f5416f5236f5056f4e76f4c96,
        0xf4ab6f48d6f46f6f4516f4346f4166f3f96f3db6f3be6f3a16f3846f3676f34a,
        0x6f32d6f3106f2f36f2d76f2ba6f29e6f2816f2656f2496f22d6f2116f1f56f1d,
        0x96f1bd6f1a16f1856f16a6f14e6f1336f1176f0fc6f0e16f0c56f0aa6f08f6f0,
        0x746f0596f03f6f0246f0096efef6efd46efba6ef9f6ef856ef6b6ef516ef376e,
        0xf1d6ef036eee96eecf6eeb56ee9c6ee826ee696ee4f6ee366ee1c6ee036edea6,
        0xedd16edb86ed9f6ed866ed6d6ed556ed3c6ed236ed0b6ecf26ecda6ecc26eca9,
        0x6ec916ec796ec616ec496ec316ec196ec016ebea6ebd26ebba6eba36eb8b6eb7,
        0x46eb5d6eb456eb2e6eb176eb006eae96ead26eabb6eaa46ea8e6ea776ea606ea,
        0x4a6ea336ea1d6ea066e9f06e9da6e9c46e9ae6e9986e9826e96c6e9566e9406e,
        0x92a6e9156e8ff6e8e96e8d46e8bf6e8a96e8946e87f6e8696e8546e83f6e82a6,
        0xe8156e8006e7ec6e7d76e7c26e7ae6e7996e7846e7706e75c6e7476e7336e71f,
        0x6e70b6e6f66e6e26e6ce6e6bb6e6a76e6936e67f6e66b6e6586e6446e6316e61,
        0xd6e60a6e5f66e5e36e5d06e5bd6e5aa6e5976e5846e5716e55e6e54b6e5386e5,
        0x256e5136e5006e4ee6e4db6e4c96e4b66e4a46e4926e4806e46d6e45b6e4496e,
        0x4376e4256e4146e4026e3f06e3de6e3cd6e3bb6e3a96e3986e3876e3756e3646,
        0xe3536e3416e3306e31f6e30e6e2fd6e2ec6e2db6e2ca6e2ba6e2a96e2986e288,
        0x6e2776e2676e2566e2466e2356e2256e2156e2056e1f56e1e46e1d46e1c46e1b,
        0x56e1a56e1956e1856e1756e1666e1566e1476e1376e1286e1186e1096e0fa6e0,
        0xea6e0db6e0cc6e0bd6e0ae6e09f6e0906e0816e0726e0646e0556e0466e0386e,
        0x0296e01b6e00c6dffe6dfef6dfe16dfd36dfc56dfb66dfa86df9a6df8c6df7e6,
        0xdf706df636df556df476df396df2c6df1e6df116df036def66dee86dedb6dece,
        0x6dec06deb36dea66de996de8c6de7f6de726de656de586de4c6de3f6de326de2,
        0x66de196de0d6de006ddf46dde76dddb6ddcf6ddc26ddb66ddaa6dd9e6dd926dd,
        0x866dd7a6dd6e6dd626dd576dd4b6dd3f6dd346dd286dd1d6dd116dd066dcfa6d,
        0xcef6dce46dcd86dccd6dcc26dcb76dcac6dca16dc966dc8b6dc806dc766dc6b6,
        0xdc606dc566dc4b6dc416dc366dc2c6dc216dc176dc0d6dc026dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba96db9f6db956db8b6db826db786db6f6db6,
        0x56db5c6db536db496db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae66dade6dad56dacc6dac46dabb6dab36daab6daa26da9a6da926da896d,
        0xa816da796da716da696da616da596da516da4a6da426da3a6da326da2b6da236,
        0xda1c6da146da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 212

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
        checkHeight grid (reachTick 150 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 212 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 212 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 212 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P212
