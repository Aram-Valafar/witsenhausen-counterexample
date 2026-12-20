import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P115

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000064bff64bfe64bfb64bf864bf364bed64be764bdf64bd664bcc64bc264bb,
        0x664ba964b9b64b8d64b7d64b6c64b5b64b4864b3464b2064b0a64af464adc64a,
        0xc464aab64a9164a7564a5964a3d64a1f64a00649e1649c06499f6497d6495a64,
        0x93664912648ec648c66489f648776484f64825647fb647d0647a5647786474b6,
        0x471d646ef646c0646906465f6462e645fc645c964596645626452e644f9644c3,
        0x6448d644566441e643e6643ae643746433b64300642c66428a6424f64212641d,
        0x5641986415a6411c640dd6409e6405f6401f63fde63f9d63f5c63f1b63ed963e,
        0x9663e5363e1063dcd63d8963d4463d0063cbb63c7663c3063bea63ba463b5e63,
        0xb1763ad063a8963a41639fa639b26396963921638d86388f63846637fd637b36,
        0x37696371f636d56368b63640635f5635aa6355f63514634c96347d63432633e6,
        0x6339a6334e63302632b5632696321d631d06318363136630ea6309d630506300,
        0x362fb562f6862f1b62ecd62e8062e3362de562d9762d4a62cfc62cae62c6162c,
        0x1362bc562b7762b2a62adc62a8e62a40629f2629a46295762909628bb6286d62,
        0x81f627d16278462736626e86269a6264d625ff625b16256462516624c96247b6,
        0x242e623e06239362346622f8622ab6225e62211621c4621776212a620dd62090,
        0x6204461ff761faa61f5e61f1161ec561e7961e2c61de061d9461d4861cfc61cb,
        0x061c6461c1961bcd61b8261b3661aeb61aa061a5461a09619be6197461929618,
        0xde6189361849617ff617b46176a61720616d66168c61642615f9615af6156561,
        0x51c614d36148a61441613f8613af613666131d612d56128d61244611fc611b46,
        0x116c61124610dc610956104d6100660fbf60f7760f3060ee960ea360e5c60e15,
        0x60dcf60d8960d4260cfc60cb660c7060c2b60be560b9f60b5a60b1560ad060a8,
        0xb60a4660a01609bc6097860933608ef608ab6086760823607df6079b60758607,
        0x14606d16068e6064b60608605c5605826053f604fd604bb6047860436603f460,
        0x3b2603716032f602ed602ac6026b6022a601e9601a86016760126600e6600a56,
        0x0065600255ffe55ffa55ff655ff265fee65fea75fe675fe285fde95fdaa5fd6b,
        0x5fd2d5fcee5fcb05fc715fc335fbf55fbb75fb795fb3b5fafe5fac05fa835fa4,
        0x65fa095f9cc5f98f5f9525f9155f8d95f89c5f8605f8245f7e85f7ac5f7705f7,
        0x345f6f95f6bd5f6825f6475f60c5f5d15f5965f55b5f5215f4e65f4ac5f4715f,
        0x4375f3fd5f3c35f3895f3505f3165f2dd5f2a35f26a5f2315f1f85f1bf5f1865,
        0xf14e5f1155f0dd5f0a45f06c5f0345effc5efc45ef8d5ef555ef1d5eee65eeaf,
        0x5ee785ee405ee095edd35ed9c5ed655ed2f5ecf85ecc25ec8c5ec565ec205ebe,
        0xa5ebb45eb7f5eb495eb145eadf5eaa95ea745ea3f5ea0b5e9d65e9a15e96d5e9,
        0x385e9045e8d05e89c5e8685e8345e8005e7cc5e7995e7655e7325e6ff5e6cc5e,
        0x6995e6665e6335e6005e5ce5e59b5e5695e5365e5045e4d25e4a05e46e5e43c5,
        0xe40b5e3d95e3a85e3765e3455e3145e2e35e2b25e2815e2515e2205e1ef5e1bf,
        0x5e18f5e15e5e12e5e0fe5e0ce5e09f5e06f5e03f5e0105dfe05dfb15df825df5,
        0x35df245def55dec65de975de695de3a5de0c5dddd5ddaf5dd815dd535dd255dc,
        0xf75dcca5dc9c5dc6e5dc415dc145dbe65dbb95db8c5db5f5db325db065dad95d,
        0xaac5da805da545da275d9fb5d9cf5d9a35d9775d94b5d9205d8f45d8c95d89d5,
        0xd8725d8475d81b5d7f05d7c55d79b5d7705d7455d71b5d6f05d6c65d69b5d671,
        0x5d6475d61d5d5f35d5c95d5a05d5765d54c5d5235d4fa5d4d05d4a75d47e5d45,
        0x55d42c5d4035d3da5d3b25d3895d3615d3385d3105d2e85d2c05d2985d2705d2,
        0x485d2205d1f95d1d15d1aa5d1825d15b5d1345d10d5d0e55d0bf5d0985d0715d,
        0x04a5d0245cffd5cfd75cfb05cf8a5cf645cf3e5cf185cef25cecc5cea65ce815,
        0xce5b5ce365ce105cdeb5cdc65cda15cd7c5cd575cd325cd0d5cce85ccc45cc9f,
        0x5cc7b5cc575cc325cc0e5cbea5cbc65cba25cb7e5cb5a5cb375cb135caf05cac,
        0xc5caa95ca865ca635ca3f5ca1c5c9fa5c9d75c9b45c9915c96f5c94c5c92a5c9,
        0x075c8e55c8c35c8a15c87f5c85d5c83b5c8195c7f85c7d65c7b55c7935c7725c,
        0x7515c7305c70e5c6ed5c6cc5c6ac5c68b5c66a5c64a5c6295c6095c5e85c5c85,
        0xc5a85c5885c5685c5485c5285c5085c4e85c4c95c4a95c48a5c46a5c44b5c42c,
        0x5c40d5c3ed5c3cf5c3b05c3915c3725c3535c3355c3165c2f85c2d95c2bb5c29,
        0xd5c27f5c2615c2435c2255c2075c1ea5c1cc5c1ae5c1915c1735c1565c1395c1,
        0x1c5c0ff5c0e25c0c55c0a85c08b5c06e5c0525c0355c0195bffd5bfe05bfc45b,
        0xfa85bf8c5bf705bf545bf385bf1c5bf015bee55beca5beae5be935be785be5c5,
        0xbe415be265be0b5bdf05bdd55bdbb5bda05bd855bd6b5bd515bd365bd1c5bd02,
        0x5bce85bcce5bcb45bc9a5bc805bc665bc4d5bc335bc1a5bc005bbe75bbcd5bbb,
        0x45bb9b5bb825bb695bb505bb375bb1f5bb065baee5bad55babd5baa45ba8c5ba,
        0x745ba5c5ba445ba2c5ba145b9fc5b9e45b9cd5b9b55b99e5b9865b96f5b9585b,
        0x9405b9295b9125b8fb5b8e45b8ce5b8b75b8a05b88a5b8735b85d5b8465b8305,
        0xb81a5b8045b7ee5b7d85b7c25b7ac5b7965b7815b76b5b7555b7405b72b5b715,
        0x5b7005b6eb5b6d65b6c15b6ac5b6975b6835b66e5b6595b6455b6305b61c5b60,
        0x85b5f35b5df5b5cb5b5b75b5a35b5905b57c5b5685b5545b5415b52e5b51a5b5,
        0x075b4f45b4e05b4cd5b4ba5b4a85b4955b4825b46f5b45d5b44a5b4385b4255b,
        0x4135b4015b3ef5b3dd5b3cb5b3b95b3a75b3955b3835b3725b3605b34f5b33d5,
        0xb32c5b31b5b30a5b2f95b2e85b2d75b2c65b2b55b2a45b2945b2835b2735b263,
        0x5b2525b2425b2325b2225b2125b2025b1f25b1e25b1d35b1c35b1b45b1a45b19,
        0x55b1855b1765b1675b1585b1495b13a5b12b5b11d5b10e5b0ff5b0f15b0e35b0,
        0xd45b0c65b0b85b0aa5b09c5b08e5b0805b0725b0645b0575b0495b03c5b02e5b,
        0x0215b0145b0065aff95afec5afdf5afd35afc65afb95afac5afa05af945af875,
        0xaf7b5af6f5af635af565af4b5af3f5af335af275af1b5af105af045aef95aeee,
        0x5aee25aed75aecc5aec15aeb65aeab5aea15ae965ae8b5ae815ae765ae6c5ae6,
        0x25ae585ae4e5ae445ae3a5ae305ae265ae1c5ae135ae095ae005adf65aded5ad,
        0xe45addb5add25adc95adc05adb75adae5ada65ad9d5ad955ad8c5ad845ad7c5a,
        0xd745ad6c5ad645ad5c5ad545ad4c5ad455ad3d5ad365ad2f5ad275ad205ad195,
        0xad125ad0b5ad045acfd5acf75acf05acea5ace35acdd5acd75acd15acca5acc4,
        0x5acbf5acb95acb35acad5aca85aca25ac9d5ac985ac935ac8d5ac885ac845ac7,
        0xf5ac7a5ac755ac715ac6c5ac685ac635ac5f5ac5b5ac575ac535ac4f5ac4b5ac,
        0x485ac445ac415ac3d5ac3a5ac375ac345ac315ac2e5ac2b5ac285ac255ac235a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x64c0064bff64bfd64bfa64bf564bf064bea64be364bdb64bd164bc764bbc64bb,
        0x064ba264b9464b8564b7564b6364b5164b3e64b2a64b1564aff64ae864ad064a,
        0xb764a9e64a8364a6764a4b64a2e64a0f649f0649d0649b06498e6496b6494864,
        0x924648ff648d9648b26488b648636483a64810647e6647ba6478e64762647346,
        0x4706646d7646a8646776464764615645e3645b06457c6454864513644de644a8,
        0x644716443a64402643ca64391643586431e642e3642a86426c64230641f4641b,
        0x7641796413b640fd640be6407e6403f63ffe63fbe63f7d63f3b63ef963eb763e,
        0x7563e3263dee63dab63d6763d2263cdd63c9863c5363c0d63bc763b8163b3b63,
        0xaf463aad63a6563a1e639d66398d63945638fc638b46386b63821637d86378e6,
        0x3744636fa636b0636656361b635d0635856353a634ee634a3634576340c633c0,
        0x6337463328632dc6328f63243631f6631aa6315d63110630c3630766302962fd,
        0xc62f8f62f4162ef462ea762e5962e0c62dbe62d7162d2362cd562c8862c3a62b,
        0xec62b9e62b5062b0362ab562a6762a19629cb6297e62930628e2628946284662,
        0x7f8627ab6275d6270f626c16267462626625d86258b6253d624ef624a2624546,
        0x2407623ba6236c6231f622d26228562237621ea6219d6215062103620b76206a,
        0x6201d61fd061f8461f3761eeb61e9f61e5261e0661dba61d6e61d2261cd661c8,
        0xa61c3f61bf361ba761b5c61b1061ac561a7a61a2f619e4619996194e61903618,
        0xb96186e61824617d96178f61745616fb616b1616676161d615d46158a6154161,
        0x4f7614ae614656141c613d36138a61342612f9612b16126861220611d8611906,
        0x114861100610b9610716102a60fe260f9b60f5460f0d60ec660e7f60e3960df2,
        0x60dac60d6560d1f60cd960c9360c4d60c0860bc260b7d60b3760af260aad60a6,
        0x860a23609df6099a6095560911608cd608896084560801607bd6077960736606,
        0xf2606af6066c60629605e6605a3605616051e604dc604996045760415603d360,
        0x391603506030e602cd6028b6024a60209601c8601876014760106600c6600856,
        0x0045600055ffc55ff855ff455ff065fec65fe875fe485fe095fdca5fd8b5fd4c,
        0x5fd0d5fccf5fc905fc525fc145fbd65fb985fb5a5fb1d5fadf5faa25fa645fa2,
        0x75f9ea5f9ad5f9705f9345f8f75f8bb5f87e5f8425f8065f7ca5f78e5f7525f7,
        0x175f6db5f6a05f6645f6295f5ee5f5b35f5795f53e5f5035f4c95f48e5f4545f,
        0x41a5f3e05f3a65f36d5f3335f2f95f2c05f2875f24e5f2145f1dc5f1a35f16a5,
        0xf1315f0f95f0c15f0885f0505f0185efe05efa85ef715ef395ef025eeca5ee93,
        0x5ee5c5ee255edee5edb75ed815ed4a5ed145ecdd5eca75ec715ec3b5ec055ebc,
        0xf5eb9a5eb645eb2f5eaf95eac45ea8f5ea5a5ea255e9f05e9bb5e9875e9525e9,
        0x1e5e8ea5e8b65e8825e84e5e81a5e7e65e7b25e77f5e74c5e7185e6e55e6b25e,
        0x67f5e64c5e6195e5e75e5b45e5825e54f5e51d5e4eb5e4b95e4875e4555e4245,
        0xe3f25e3c15e38f5e35e5e32d5e2fc5e2cb5e29a5e2695e2385e2085e1d75e1a7,
        0x5e1775e1465e1165e0e65e0b65e0875e0575e0285dff85dfc95df995df6a5df3,
        0xb5df0c5dedd5deaf5de805de515de235ddf55ddc65dd985dd6a5dd3c5dd0e5dc,
        0xe05dcb35dc855dc585dc2a5dbfd5dbd05dba35db765db495db1c5daef5dac35d,
        0xa965da6a5da3d5da115d9e55d9b95d98d5d9615d9365d90a5d8de5d8b35d8885,
        0xd85c5d8315d8065d7db5d7b05d7855d75b5d7305d7055d6db5d6b15d6865d65c,
        0x5d6325d6085d5de5d5b45d58b5d5615d5385d50e5d4e55d4bc5d4935d4695d44,
        0x05d4185d3ef5d3c65d39e5d3755d34d5d3245d2fc5d2d45d2ac5d2845d25c5d2,
        0x345d20c5d1e55d1bd5d1965d16f5d1475d1205d0f95d0d25d0ab5d0845d05e5d,
        0x0375d0105cfea5cfc35cf9d5cf775cf515cf2b5cf055cedf5ceb95ce945ce6e5,
        0xce485ce235cdfe5cdd85cdb35cd8e5cd695cd445cd205ccfb5ccd65ccb25cc8d,
        0x5cc695cc445cc205cbfc5cbd85cbb45cb905cb6c5cb495cb255cb015cade5cab,
        0xb5ca975ca745ca515ca2e5ca0b5c9e85c9c55c9a35c9805c95d5c93b5c9195c8,
        0xf65c8d45c8b25c8905c86e5c84c5c82a5c8095c7e75c7c55c7a45c7835c7615c,
        0x7405c71f5c6fe5c6dd5c6bc5c69b5c67b5c65a5c6395c6195c5f85c5d85c5b85,
        0xc5985c5785c5585c5385c5185c4f85c4d85c4b95c4995c47a5c45b5c43b5c41c,
        0x5c3fd5c3de5c3bf5c3a05c3815c3635c3445c3265c3075c2e95c2ca5c2ac5c28,
        0xe5c2705c2525c2345c2165c1f85c1db5c1bd5c1a05c1825c1655c1485c12a5c1,
        0x0d5c0f05c0d35c0b65c09a5c07d5c0605c0445c0275c00b5bfee5bfd25bfb65b,
        0xf9a5bf7e5bf625bf465bf2a5bf0f5bef35bed75bebc5bea05be855be6a5be4f5,
        0xbe345be195bdfe5bde35bdc85bdad5bd935bd785bd5e5bd435bd295bd0f5bcf5,
        0x5bcdb5bcc15bca75bc8d5bc735bc595bc405bc265bc0d5bbf35bbda5bbc15bba,
        0x85bb8f5bb765bb5d5bb445bb2b5bb125bafa5bae15bac95bab05ba985ba805ba,
        0x685ba505ba385ba205ba085b9f05b9d85b9c15b9a95b9925b97a5b9635b94c5b,
        0x9355b91e5b9075b8f05b8d95b8c25b8ab5b8955b87e5b8685b8515b83b5b8255,
        0xb80f5b7f95b7e35b7cd5b7b75b7a15b78b5b7765b7605b74b5b7355b7205b70b,
        0x5b6f65b6e05b6cb5b6b75b6a25b68d5b6785b6645b64f5b63b5b6265b6125b5f,
        0xe5b5e95b5d55b5c15b5ad5b5995b5865b5725b55e5b54b5b5375b5245b5105b4,
        0xfd5b4ea5b4d75b4c45b4b15b49e5b48b5b4795b4665b4535b4415b42e5b41c5b,
        0x40a5b3f85b3e65b3d45b3c25b3b05b39e5b38c5b37b5b3695b3575b3465b3355,
        0xb3235b3125b3015b2f05b2df5b2ce5b2be5b2ad5b29c5b28c5b27b5b26b5b25a,
        0x5b24a5b23a5b22a5b21a5b20a5b1fa5b1ea5b1db5b1cb5b1bb5b1ac5b19c5b18,
        0xd5b17e5b16f5b1605b1515b1425b1335b1245b1155b1075b0f85b0ea5b0db5b0,
        0xcd5b0bf5b0b15b0a35b0955b0875b0795b06b5b05d5b0505b0425b0355b0275b,
        0x01a5b00d5b0005aff35afe65afd95afcc5afbf5afb35afa65af9a5af8d5af815,
        0xaf755af695af5d5af515af455af395af2d5af215af165af0a5aeff5aef35aee8,
        0x5aedd5aed25aec75aebc5aeb15aea65ae9b5ae915ae865ae7c5ae715ae675ae5,
        0xd5ae535ae495ae3f5ae355ae2b5ae215ae175ae0e5ae045adfb5adf25ade85ad,
        0xdf5add65adcd5adc45adbb5adb35adaa5ada15ad995ad915ad885ad805ad785a,
        0xd705ad685ad605ad585ad505ad495ad415ad3a5ad325ad2b5ad245ad1d5ad155,
        0xad0f5ad085ad015acfa5acf35aced5ace65ace05acda5acd45acce5acc75acc2,
        0x5acbc5acb65acb05acab5aca55aca05ac9a5ac955ac905ac8b5ac865ac815ac7,
        0xc5ac785ac735ac6e5ac6a5ac665ac615ac5d5ac595ac555ac515ac4d5ac4a5ac,
        0x465ac425ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac275ac245ac215a,
        0xc1f5ac1d5ac1a5ac185ac165ac145ac125ac105ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac065ac055ac045ac035ac035ac025ac015ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 115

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
        checkHeight grid (reachTick 75 115) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 115 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 115 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 115 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P115
