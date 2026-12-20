import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f9797e3797bf7978c7974c796ff796a47963d795c97954a794c07942,
        0xc7938d792e6792357917d790be78ff878f2c78e5978d8378ca878bc978ae5789,
        0xff789177882c7873f7865078561784707837f7828d7819c780a977fb877ec677,
        0xdd577ce577bf677b0777a1a7792e7784377759776707758a774a4773c0772dd7,
        0x71fc7711d7704076f6476e8976db176cda76c0476b3176a5f7698f768c1767f4,
        0x767297666076598764d27640d7634b7628a761ca7610c7605075f9675edc75e2,
        0x575d6f75cba75c0775b5675aa6759f77594a7589e757f47574b756a3755fd755,
        0x58754b57541275371752d17523375196750fa7505f74fc574f2d74e9574dff74,
        0xd6a74cd674c4374bb274b2174a9174a0374975748e97485d747d374749746c17,
        0x4639745b37452d744a874425743a2743207429f7421e7419f74121740a374026,
        0x73faa73f2f73eb473e3b73dc273d4a73cd373c5c73be673b7173afd73a8973a1,
        0x6739a473933738c273852737e37377473706736987362c735bf73554734e9734,
        0x7f73415733ac73344732dc732757320e731a873143730de730797301572fb272,
        0xf4f72eed72e8c72e2b72dca72d6a72d0a72cab72c4d72bef72b9172b3472ad77,
        0x2a7b72a20729c47296a7290f728b67285c72803727ab72753726fb726a47264e,
        0x725f7725a17254c724f7724a27244e723fa723a77235472301722af7225d7220,
        0xc721bb7216a7211a720ca7207a7202b71fdc71f8e71f3f71ef271ea471e5771e,
        0x0a71dbe71d7271d2671cdb71c9071c4571bfb71bb071b6771b1d71ad471a8b71,
        0xa43719fb719b37196b71924718dd71896718507180a717c47177e71739716f47,
        0x16af7166b71627715e37159f7155c71519714d6714947145271410713ce7138d,
        0x7134b7130a712ca712897124971209711ca7118a7114b7110c710cd7108f7105,
        0x17101370fd570f9870f5a70f1d70ee070ea470e6870e2b70def70db470d7870d,
        0x3d70d0270cc770c8d70c5270c1870bde70ba470b6b70b3170af870abf70a8770,
        0xa4e70a16709de709a67096e70937708ff708c8708917085a70824707ed707b77,
        0x07817074b70716706e0706ab70676706417060c705d8705a47056f7053b70508,
        0x704d4704a17046d7043a70407703d4703a27036f7033d7030b702d9702a77027,
        0x67024470213701e2701b1701807014f7011f700ee700be7008e7005e7002f6ff,
        0xff6ffd06ffa06ff716ff426ff136fee56feb66fe886fe5a6fe2c6fdfe6fdd06f,
        0xda26fd756fd476fd1a6fced6fcc06fc936fc676fc3a6fc0e6fbe26fbb56fb896,
        0xfb5e6fb326fb066fadb6fab06fa846fa596fa2f6fa046f9d96f9af6f9846f95a,
        0x6f9306f9066f8dc6f8b26f8896f85f6f8366f80c6f7e36f7ba6f7916f7696f74,
        0x06f7186f6ef6f6c76f69f6f6776f64f6f6276f5ff6f5d86f5b06f5896f5626f5,
        0x3b6f5146f4ed6f4c66f49f6f4796f4526f42c6f4066f3e06f3ba6f3946f36e6f,
        0x3486f3236f2fd6f2d86f2b36f28e6f2696f2446f21f6f1fa6f1d66f1b16f18d6,
        0xf1696f1456f1206f0fc6f0d96f0b56f0916f06e6f04a6f0276f0046efe06efbd,
        0x6ef9a6ef786ef556ef326ef106eeed6eecb6eea86ee866ee646ee426ee206edf,
        0xf6eddd6edbb6ed9a6ed786ed576ed366ed156ecf46ecd36ecb26ec916ec706ec,
        0x506ec2f6ec0f6ebee6ebce6ebae6eb8e6eb6e6eb4e6eb2e6eb0f6eaef6ead06e,
        0xab06ea916ea716ea526ea336ea146e9f56e9d66e9b86e9996e97a6e95c6e93e6,
        0xe91f6e9016e8e36e8c56e8a76e8896e86b6e84d6e8306e8126e7f46e7d76e7ba,
        0x6e79c6e77f6e7626e7456e7286e70b6e6ef6e6d26e6b56e6996e67c6e6606e64,
        0x36e6276e60b6e5ef6e5d36e5b76e59b6e57f6e5646e5486e52c6e5116e4f66e4,
        0xda6e4bf6e4a46e4896e46e6e4536e4386e41d6e4026e3e86e3cd6e3b36e3986e,
        0x37e6e3636e3496e32f6e3156e2fb6e2e16e2c76e2ad6e2946e27a6e2606e2476,
        0xe22e6e2146e1fb6e1e26e1c86e1af6e1966e17d6e1656e14c6e1336e11a6e102,
        0x6e0e96e0d16e0b86e0a06e0886e06f6e0576e03f6e0276e00f6dff76dfe06dfc,
        0x86dfb06df996df816df6a6df526df3b6df246df0c6def56dede6dec76deb06de,
        0x996de826de6c6de556de3e6de286de116ddfb6dde46ddce6ddb86dda26dd8c6d,
        0xd756dd5f6dd4a6dd346dd1e6dd086dcf26dcdd6dcc76dcb26dc9c6dc876dc726,
        0xdc5c6dc476dc326dc1d6dc086dbf36dbde6dbc96dbb56dba06db8b6db776db62,
        0x6db4e6db396db256db116dafc6dae86dad46dac06daac6da986da846da706da5,
        0xd6da496da356da226da0e6d9fb6d9e76d9d46d9c16d9ad6d99a6d9876d9746d9,
        0x616d94e6d93b6d9286d9166d9036d8f06d8de6d8cb6d8b96d8a66d8946d8816d,
        0x86f6d85d6d84b6d8396d8276d8156d8036d7f16d7df6d7cd6d7bc6d7aa6d7986,
        0xd7876d7756d7646d7526d7416d7306d71f6d70d6d6fc6d6eb6d6da6d6c96d6b9,
        0x6d6a86d6976d6866d6766d6656d6546d6446d6336d6236d6136d6026d5f26d5e,
        0x26d5d26d5c26d5b26d5a26d5926d5826d5726d5636d5536d5436d5346d5246d5,
        0x156d5056d4f66d4e66d4d76d4c86d4b96d4aa6d49b6d48c6d47d6d46e6d45f6d,
        0x4506d4416d4336d4246d4156d4076d3f86d3ea6d3dc6d3cd6d3bf6d3b16d3a36,
        0xd3946d3866d3786d36a6d35c6d34f6d3416d3336d3256d3186d30a6d2fc6d2ef,
        0x6d2e26d2d46d2c76d2b96d2ac6d29f6d2926d2856d2786d26b6d25e6d2516d24,
        0x46d2376d22b6d21e6d2116d2056d1f86d1ec6d1df6d1d36d1c76d1ba6d1ae6d1,
        0xa26d1966d18a6d17e6d1726d1666d15a6d14e6d1426d1376d12b6d11f6d1146d,
        0x1086d0fd6d0f16d0e66d0db6d0cf6d0c46d0b96d0ae6d0a36d0986d08d6d0826,
        0xd0776d06c6d0616d0576d04c6d0416d0376d02c6d0226d0176d00d6d0036cff8,
        0x6cfee6cfe46cfda6cfd06cfc66cfbc6cfb26cfa86cf9e6cf956cf8b6cf816cf7,
        0x86cf6e6cf656cf5b6cf526cf486cf3f6cf366cf2d6cf236cf1a6cf116cf086ce,
        0xff6cef66ceed6cee56cedc6ced36cecb6cec26ceb96ceb16cea86cea06ce986c,
        0xe8f6ce876ce7f6ce776ce6f6ce676ce5f6ce576ce4f6ce476ce3f6ce376ce306,
        0xce286ce206ce196ce116ce0a6ce036cdfb6cdf46cded6cde56cdde6cdd76cdd0,
        0x6cdc96cdc26cdbb6cdb56cdae6cda76cda06cd9a6cd936cd8d6cd866cd806cd7,
        0x96cd736cd6d6cd676cd606cd5a6cd546cd4e6cd486cd426cd3c6cd376cd316cd,
        0x2b6cd266cd206cd1a6cd156cd0f6cd0a6cd056ccff6ccfa6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26cccd6ccc96ccc46ccbf6ccbb6ccb66ccb26ccae6,
        0xcca96cca56cca16cc9d6cc986cc946cc906cc8c6cc886cc856cc816cc7d6cc79,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fc797ee797d1797a57976c79725796d17967079603795897950579475793d,
        0xc793397928d791d97911d7905a78f9178ec278ded78d1578c3778b5678a72789,
        0x8a788a1787b5786c7785d8784e8783f77830578214781227803077f3e77e4d77,
        0xd5d77c6d77b7e77a90779a3778b8777cd776e4775fc77516774317734e7726c7,
        0x718c770ae76fd176ef676e1c76d4476c6e76b9a76ac7769f6769277685a7678e,
        0x766c4765fb765347646f763ac762ea7622a7616b760ae75ff275f3975e8075dc,
        0x975d1475c6075bae75afd75a4e759a0758f4758497579f756f775650755aa755,
        0x0675463753c17532175282751e475147750ac7501274f7874ee174e4a74db474,
        0xd2074c8c74bfa74b6974ad974a4a749bc7492f748a3748187478e747057467d7,
        0x45f674570744eb74466743e374361742df7425e741df74160740e17406473fe8,
        0x73f6c73ef173e7773dfe73d8673d0e73c9773c2173bac73b3773ac373a50739d,
        0xd7396b738fa7388a7381a737ab7373d736cf73662735f57358a7351e734b4734,
        0x4a733e17337873310732a873241731db7317573110730ab7304772fe472f8172,
        0xf1e72ebc72e5b72dfa72d9a72d3a72cdb72c7c72c1d72bc072b6272b0672aa97,
        0x2a4d729f2729977293c728e27288972830727d77277f72727726d07267972622,
        0x725cc7257772521724cd7247872424723d17237d7232b722d87228672234721e,
        0x37219272142720f2720a2720527200371fb571f6671f1871ecb71e7e71e3171d,
        0xe471d9871d4c71d0071cb571c6a71c2071bd571b8b71b4271af971ab071a6771,
        0xa1f719d67198f7194771900718b9718737182d717e7717a17175c71716716d27,
        0x168d7164971605715c17157e7153b714f8714b57147371431713ef713ad7136c,
        0x7132b712ea712aa7126971229711e9711aa7116b7112c710ed710ae710707103,
        0x270ff470fb670f7970f3c70eff70ec270e8670e4970e0d70dd270d9670d5b70d,
        0x2070ce570caa70c6f70c3570bfb70bc170b8870b4e70b1570adc70aa370a6a70,
        0xa32709fa709c27098a709527091b708e4708ad708767083f70809707d27079c7,
        0x076670731706fb706c6706917065c70627705f2705be7058a7055570522704ee,
        0x704ba704877045470421703ee703bb703887035670324702f2702c07028e7025,
        0xd7022b701fa701c970198701677013770106700d6700a67007670046700176ff,
        0xe76ffb86ff896ff5a6ff2b6fefc6fecd6fe9f6fe716fe436fe156fde76fdb96f,
        0xd8b6fd5e6fd316fd046fcd76fcaa6fc7d6fc506fc246fbf86fbcb6fb9f6fb736,
        0xfb486fb1c6faf16fac56fa9a6fa6f6fa446fa196f9ee6f9c46f9996f96f6f945,
        0x6f91b6f8f16f8c76f89d6f8746f84a6f8216f7f86f7cf6f7a66f77d6f7546f72,
        0xc6f7036f6db6f6b36f68b6f6636f63b6f6136f5eb6f5c46f59d6f5756f54e6f5,
        0x276f5006f4d96f4b36f48c6f4666f43f6f4196f3f36f3cd6f3a76f3816f35b6f,
        0x3366f3106f2eb6f2c66f2a06f27b6f2566f2316f20d6f1e86f1c46f19f6f17b6,
        0xf1576f1326f10e6f0eb6f0c76f0a36f07f6f05c6f0396f0156eff26efcf6efac,
        0x6ef896ef666ef436ef216eefe6eedc6eeba6ee976ee756ee536ee316ee0f6ede,
        0xe6edcc6edaa6ed896ed686ed466ed256ed046ece36ecc26eca16ec816ec606ec,
        0x3f6ec1f6ebff6ebde6ebbe6eb9e6eb7e6eb5e6eb3e6eb1f6eaff6eadf6eac06e,
        0xaa06ea816ea626ea436ea246ea056e9e66e9c76e9a86e98a6e96b6e94d6e92e6,
        0xe9106e8f26e8d46e8b66e8986e87a6e85c6e83e6e8216e8036e7e66e7c86e7ab,
        0x6e78e6e7716e7546e7376e71a6e6fd6e6e06e6c36e6a76e68a6e66e6e6526e63,
        0x56e6196e5fd6e5e16e5c56e5a96e58d6e5726e5566e53a6e51f6e5036e4e86e4,
        0xcd6e4b16e4966e47b6e4606e4456e42a6e4106e3f56e3da6e3c06e3a56e38b6e,
        0x3716e3566e33c6e3226e3086e2ee6e2d46e2ba6e2a16e2876e26d6e2546e23a6,
        0xe2216e2076e1ee6e1d56e1bc6e1a36e18a6e1716e1586e13f6e1276e10e6e0f5,
        0x6e0dd6e0c46e0ac6e0946e07c6e0636e04b6e0336e01b6e0036dfeb6dfd46dfb,
        0xc6dfa46df8d6df756df5e6df466df2f6df186df016deea6ded36debc6dea56de,
        0x8e6de776de606de4a6de336de1c6de066ddf06ddd96ddc36ddad6dd976dd816d,
        0xd6a6dd556dd3f6dd296dd136dcfd6dce86dcd26dcbc6dca76dc926dc7c6dc676,
        0xdc526dc3d6dc276dc126dbfd6dbe96dbd46dbbf6dbaa6db956db816db6c6db58,
        0x6db436db2f6db1b6db066daf26dade6daca6dab66daa26da8e6da7a6da666da5,
        0x36da3f6da2b6da186da046d9f16d9de6d9ca6d9b76d9a46d9916d97e6d96a6d9,
        0x586d9456d9326d91f6d90c6d8f96d8e76d8d46d8c26d8af6d89d6d88b6d8786d,
        0x8666d8546d8426d8306d81e6d80c6d7fa6d7e86d7d66d7c46d7b36d7a16d7906,
        0xd77e6d76d6d75b6d74a6d7386d7276d7166d7056d6f46d6e36d6d26d6c16d6b0,
        0x6d69f6d68f6d67e6d66d6d65d6d64c6d63c6d62b6d61b6d60b6d5fa6d5ea6d5d,
        0xa6d5ca6d5ba6d5aa6d59a6d58a6d57a6d56a6d55b6d54b6d53b6d52c6d51c6d5,
        0x0d6d4fd6d4ee6d4df6d4d06d4c06d4b16d4a26d4936d4846d4756d4666d4576d,
        0x4496d43a6d42b6d41d6d40e6d4006d3f16d3e36d3d46d3c66d3b86d3aa6d39b6,
        0xd38d6d37f6d3716d3636d3566d3486d33a6d32c6d31e6d3116d3036d2f66d2e8,
        0x6d2db6d2cd6d2c06d2b36d2a66d2986d28b6d27e6d2716d2646d2576d24b6d23,
        0xe6d2316d2246d2186d20b6d1fe6d1f26d1e56d1d96d1cd6d1c06d1b46d1a86d1,
        0x9c6d1906d1846d1786d16c6d1606d1546d1486d13c6d1316d1256d1196d10e6d,
        0x1026d0f76d0ec6d0e06d0d56d0ca6d0be6d0b36d0a86d09d6d0926d0876d07c6,
        0xd0726d0676d05c6d0516d0476d03c6d0326d0276d01d6d0126d0086cffe6cff3,
        0x6cfe96cfdf6cfd56cfcb6cfc16cfb76cfad6cfa36cf996cf906cf866cf7c6cf7,
        0x36cf696cf606cf566cf4d6cf446cf3a6cf316cf286cf1f6cf166cf0d6cf046ce,
        0xfb6cef26cee96cee06ced86cecf6cec66cebe6ceb56cead6cea46ce9c6ce946c,
        0xe8b6ce836ce7b6ce736ce6b6ce636ce5b6ce536ce4b6ce436ce3b6ce336ce2c6,
        0xce246ce1d6ce156ce0e6ce066cdff6cdf86cdf06cde96cde26cddb6cdd46cdcd,
        0x6cdc66cdbf6cdb86cdb16cdaa6cda46cd9d6cd966cd906cd896cd836cd7d6cd7,
        0x66cd706cd6a6cd636cd5d6cd576cd516cd4b6cd456cd3f6cd3a6cd346cd2e6cd,
        0x286cd236cd1d6cd186cd126cd0d6cd076cd026ccfd6ccf86ccf26cced6cce86c,
        0xce36ccde6ccd96ccd56ccd06cccb6ccc66ccc26ccbd6ccb96ccb46ccb06ccab6,
        0xcca76cca36cc9f6cc9a6cc966cc926cc8e6cc8a6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc706cc6d6cc696cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 198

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
        checkHeight grid (reachTick 147 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 198 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 198 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 198 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 198 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 198 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 198 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P198
