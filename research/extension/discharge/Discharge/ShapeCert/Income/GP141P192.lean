import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffa77fe777fc877f9d77f6577f2377ed577e7c77e1877daa77d3177cb,
        0x077c2677b9377af877a55779ac778fc778467778a776ca776057753b7746e773,
        0x9d772c9771f2771197703d76f6076e8176da276cc076bdf76afc76a1a7693776,
        0x854767717668e765ac764ca763e976309762297614a7606d75f9075eb475dd97,
        0x5d0075c2875b5175a7b759a7758d475803757337566475597754cb7540075337,
        0x75270751aa750e57502274f6074ea074de174d2474c6874bae74af574a3d7498,
        0x7748d27481e7476c746bb7460c7455e744b1744067435c742b37420b74165740,
        0xc07401c73f7a73ed873e3873d9973cfb73c5e73bc373b2973a8f739f77396073,
        0x8ca73835737a17370e7367d735ec7355c734cd73440733b3733277329c732127,
        0x3189731017307a72ff472f6f72eea72e6772de472d6272ce172c6172be172b63,
        0x72ae572a68729ec72971728f67287c728037278b727137269c72626725b17253,
        0xc724c872455723e272370722ff7228e7221e721af72140720d27206571ff871f,
        0x8c71f2071eb571e4b71de171d7871d0f71ca771c4071bd971b7371b0d71aa871,
        0xa43719df7197b71918718b671853717f27179171730716d07167171612715b37,
        0x1555714f77149a7143e713e1713867132a712d0712757121b711c27116971110,
        0x710b8710607100970fb270f5b70f0570eaf70e5a70e0570db070d5c70d0870cb,
        0x570c6270c1070bbd70b6b70b1a70ac970a7870a28709d87098870939708ea708,
        0x9b7084d707ff707b17076470717706ca7067e70632705e77059b705507050670,
        0x4bb7047170428703de703957034c70304702bb702747022c701e57019e701577,
        0x0110700ca700847003f6fff96ffb46ff706ff2b6fee76fea36fe5f6fe1c6fdd9,
        0x6fd966fd536fd116fcce6fc8d6fc4b6fc0a6fbc86fb886fb476fb066fac66fa8,
        0x66fa476fa076f9c86f9896f94b6f90c6f8ce6f8906f8526f8146f7d76f79a6f7,
        0x5d6f7206f6e46f6a86f66c6f6306f5f46f5b96f57e6f5436f5086f4ce6f4936f,
        0x4596f41f6f3e56f3ac6f3736f33a6f3016f2c86f28f6f2576f21f6f1e76f1af6,
        0xf1786f1406f1096f0d26f09b6f0656f02e6eff86efc26ef8c6ef576ef216eeec,
        0x6eeb76ee826ee4d6ee186ede46edaf6ed7b6ed476ed146ece06ecad6ec796ec4,
        0x66ec136ebe16ebae6eb7c6eb496eb176eae56eab46ea826ea506ea1f6e9ee6e9,
        0xbd6e98c6e95b6e92b6e8fb6e8ca6e89a6e86a6e83b6e80b6e7dc6e7ac6e77d6e,
        0x74e6e71f6e6f06e6c26e6936e6656e6376e6096e5db6e5ad6e5806e5526e5256,
        0xe4f86e4cb6e49e6e4716e4446e4186e3ec6e3bf6e3936e3676e33c6e3106e2e4,
        0x6e2b96e28e6e2626e2376e20c6e1e26e1b76e18c6e1626e1386e10e6e0e46e0b,
        0xa6e0906e0666e03d6e0136dfea6dfc16df986df6f6df466df1d6def56decc6de,
        0xa46de7c6de546de2c6de046dddc6ddb46dd8d6dd656dd3e6dd176dcf06dcc96d,
        0xca26dc7b6dc556dc2e6dc086dbe16dbbb6db956db6f6db496db246dafe6dad86,
        0xdab36da8e6da686da436da1e6d9f96d9d56d9b06d98b6d9676d9426d91e6d8fa,
        0x6d8d66d8b26d88e6d86a6d8476d8236d7ff6d7dc6d7b96d7966d7736d7506d72,
        0xd6d70a6d6e76d6c56d6a26d6806d65d6d63b6d6196d5f76d5d56d5b36d5916d5,
        0x706d54e6d52d6d50b6d4ea6d4c96d4a86d4876d4666d4456d4246d4046d3e36d,
        0x3c36d3a26d3826d3626d3426d3226d3026d2e26d2c26d2a26d2836d2636d2446,
        0xd2246d2056d1e66d1c76d1a86d1896d16a6d14b6d12d6d10e6d0f06d0d16d0b3,
        0x6d0956d0776d0596d03b6d01d6cfff6cfe16cfc36cfa66cf886cf6b6cf4d6cf3,
        0x06cf136cef66ced96cebc6ce9f6ce826ce666ce496ce2c6ce106cdf46cdd76cd,
        0xbb6cd9f6cd836cd676cd4b6cd2f6cd136ccf76ccdc6ccc06cca56cc896cc6e6c,
        0xc536cc376cc1c6cc016cbe66cbcb6cbb16cb966cb7b6cb616cb466cb2c6cb116,
        0xcaf76cadd6cac36caa86ca8e6ca756ca5b6ca416ca276ca0d6c9f46c9da6c9c1,
        0x6c9a76c98e6c9756c95c6c9436c92a6c9116c8f86c8df6c8c66c8ad6c8956c87,
        0xc6c8646c84b6c8336c81b6c8036c7ea6c7d26c7ba6c7a26c78b6c7736c75b6c7,
        0x436c72c6c7146c6fd6c6e56c6ce6c6b76c69f6c6886c6716c65a6c6436c62c6c,
        0x6156c5ff6c5e86c5d16c5bb6c5a46c58e6c5776c5616c54b6c5356c51f6c5096,
        0xc4f36c4dd6c4c76c4b16c49b6c4866c4706c45a6c4456c42f6c41a6c4056c3ef,
        0x6c3da6c3c56c3b06c39b6c3866c3716c35c6c3486c3336c31e6c30a6c2f56c2e,
        0x16c2cc6c2b86c2a46c2906c27c6c2676c2536c23f6c22c6c2186c2046c1f06c1,
        0xdc6c1c96c1b56c1a26c18e6c17b6c1686c1546c1416c12e6c11b6c1086c0f56c,
        0x0e26c0cf6c0bc6c0aa6c0976c0846c0726c05f6c04d6c03a6c0286c0166c0046,
        0xbff16bfdf6bfcd6bfbb6bfa96bf986bf866bf746bf626bf516bf3f6bf2d6bf1c,
        0x6bf0b6bef96bee86bed76bec56beb46bea36be926be816be706be5f6be4f6be3,
        0xe6be2d6be1c6be0c6bdfb6bdeb6bdda6bdca6bdba6bda96bd996bd896bd796bd,
        0x696bd596bd496bd396bd296bd1a6bd0a6bcfa6bceb6bcdb6bccc6bcbc6bcad6b,
        0xc9d6bc8e6bc7f6bc706bc616bc526bc436bc346bc256bc166bc076bbf86bbea6,
        0xbbdb6bbcd6bbbe6bbb06bba16bb936bb846bb766bb686bb5a6bb4c6bb3e6bb30,
        0x6bb226bb146bb066baf86baeb6badd6bacf6bac26bab46baa76ba996ba8c6ba7,
        0xf6ba716ba646ba576ba4a6ba3d6ba306ba236ba166ba096b9fd6b9f06b9e36b9,
        0xd76b9ca6b9bd6b9b16b9a56b9986b98c6b9806b9736b9676b95b6b94f6b9436b,
        0x9376b92b6b9206b9146b9086b8fc6b8f16b8e56b8da6b8ce6b8c36b8b76b8ac6,
        0xb8a16b8966b88a6b87f6b8746b8696b85e6b8536b8496b83e6b8336b8286b81e,
        0x6b8136b8096b7fe6b7f46b7e96b7df6b7d56b7ca6b7c06b7b66b7ac6b7a26b79,
        0x86b78e6b7846b77b6b7716b7676b75d6b7546b74a6b7416b7376b72e6b7256b7,
        0x1b6b7126b7096b7006b6f76b6ee6b6e56b6dc6b6d36b6ca6b6c16b6b96b6b06b,
        0x6a76b69f6b6966b68e6b6866b67d6b6756b66d6b6646b65c6b6546b64c6b6446,
        0xb63c6b6346b62d6b6256b61d6b6156b60e6b6066b5ff6b5f76b5f06b5e96b5e1,
        0x6b5da6b5d36b5cc6b5c56b5be6b5b76b5b06b5a96b5a26b59b6b5956b58e6b58,
        0x76b5816b57a6b5746b56d6b5676b5616b55a6b5546b54e6b5486b5426b53c6b5,
        0x366b5306b52b6b5256b51f6b5196b5146b50e6b5096b5036b4fe6b4f96b4f36b,
        0x4ee6b4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c76b4c26b4bd6b4b96b4b46,
        0xb4af6b4ab6b4a76b4a26b49e6b49a6b4966b4926b48d6b4896b4866b4826b47e,
        0x6b47a6b4766b4736b46f6b46b6b4686b4656b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffd77ff077fd877fb277f8177f4477efc77ea877e4a77de177d6d77cf077c6,
        0xb77bdc77b4577aa677a0077954778a1777e87772a77667775a0774d477404773,
        0x327725d77185770aa76fce76ef076e1176d3076c4f76b6d76a8a769a8768c576,
        0x7e2766ff7661d7653a764597637976298761b9760db75ffe75f2175e4675d6c7,
        0x5c9375bbc75ae675a117593d7586b7579a756cb755fd75530754657539b752d3,
        0x7520c751477508374fc174f0074e4074d8274cc674c0a74b5174a98749e17492,
        0xc74878747c57471374663745b5745077445b743b0743077425f741b874112740,
        0x6e73fcb73f2973e8873de873d4a73cac73c1073b7573adc73a43739ab7391573,
        0x87f737eb73757736c573634735a47351573486733f97336d732e173257731ce7,
        0x3145730bd7303772fb172f2c72ea872e2572da372d2172ca172c2172ba272b24,
        0x72aa672a2a729ae72933728b972840727c77274f726d872661725eb725767250,
        0x27248e7241b723a972337722c672256721e672177721097209b7202e71fc271f,
        0x5671eeb71e8071e1671dac71d4371cdb71c7371c0c71ba671b4071ada71a7571,
        0xa11719ad7194a718e77188471823717c17176171700716a071641715e2715847,
        0x1526714c97146c7140f713b371358712fd712a271248711ee711957113c710e4,
        0x7108c7103470fdd70f8670f3070eda70e8470e2f70ddb70d8670d3270cdf70c8,
        0xc70c3970be670b9470b4370af170aa070a5070a00709b07096070911708c2708,
        0x7470826707d87078a7073d706f1706a4706587060c705c1705767052b704e070,
        0x4967044c70403703b97037170328702e0702977025070208701c17017a701347,
        0x00ed700a7700617001c6ffd76ff926ff4d6ff096fec56fe816fe3d6fdfa6fdb7,
        0x6fd746fd326fcef6fcad6fc6c6fc2a6fbe96fba86fb676fb276fae66faa66fa6,
        0x76fa276f9e86f9a96f96a6f92b6f8ed6f8af6f8716f8336f7f66f7b86f77b6f7,
        0x3f6f7026f6c66f68a6f64e6f6126f5d76f59b6f5606f5256f4eb6f4b06f4766f,
        0x43c6f4026f3c96f38f6f3566f31d6f2e46f2ac6f2736f23b6f2036f1cb6f1936,
        0xf15c6f1256f0ee6f0b76f0806f04a6f0136efdd6efa76ef716ef3c6ef066eed1,
        0x6ee9c6ee676ee326edfe6edca6ed956ed616ed2e6ecfa6ecc66ec936ec606ec2,
        0xd6ebfa6ebc76eb956eb626eb306eafe6eacc6ea9b6ea696ea386ea076e9d56e9,
        0xa56e9746e9436e9136e8e26e8b26e8826e8526e8236e7f36e7c46e7956e7666e,
        0x7376e7086e6d96e6ab6e67c6e64e6e6206e5f26e5c46e5966e5696e53c6e50e6,
        0xe4e16e4b46e4876e45b6e42e6e4026e3d56e3a96e37d6e3516e3266e2fa6e2cf,
        0x6e2a36e2786e24d6e2226e1f76e1cc6e1a26e1776e14d6e1236e0f96e0cf6e0a,
        0x56e07b6e0516e0286dfff6dfd56dfac6df836df5a6df326df096dee16deb86de,
        0x906de686de406de186ddf06ddc86dda16dd796dd526dd2b6dd036dcdc6dcb56d,
        0xc8f6dc686dc416dc1b6dbf56dbce6dba86db826db5c6db376db116daeb6dac66,
        0xdaa06da7b6da566da316da0c6d9e76d9c26d99e6d9796d9556d9306d90c6d8e8,
        0x6d8c46d8a06d87c6d8586d8356d8116d7ee6d7ca6d7a76d7846d7616d73e6d71,
        0xb6d6f86d6d66d6b36d6916d66e6d64c6d62a6d6086d5e66d5c46d5a26d5816d5,
        0x5f6d53d6d51c6d4fb6d4d96d4b86d4976d4766d4556d4356d4146d3f36d3d36d,
        0x3b26d3926d3726d3526d3326d3126d2f26d2d26d2b26d2926d2736d2536d2346,
        0xd2156d1f66d1d66d1b76d1986d17a6d15b6d13c6d11d6d0ff6d0e16d0c26d0a4,
        0x6d0866d0686d04a6d02c6d00e6cff06cfd26cfb56cf976cf7a6cf5c6cf3f6cf2,
        0x26cf046cee76ceca6ceae6ce916ce746ce576ce3b6ce1e6ce026cde56cdc96cd,
        0xad6cd916cd756cd596cd3d6cd216cd056ccea6ccce6ccb26cc976cc7c6cc606c,
        0xc456cc2a6cc0f6cbf46cbd96cbbe6cba36cb896cb6e6cb536cb396cb1e6cb046,
        0xcaea6cad06cab66ca9b6ca816ca686ca4e6ca346ca1a6ca016c9e76c9ce6c9b4,
        0x6c99b6c9826c9686c94f6c9366c91d6c9046c8eb6c8d36c8ba6c8a16c8896c87,
        0x06c8586c83f6c8276c80f6c7f66c7de6c7c66c7ae6c7966c77f6c7676c74f6c7,
        0x376c7206c7086c6f16c6da6c6c26c6ab6c6946c67d6c6666c64f6c6386c6216c,
        0x60a6c5f36c5dd6c5c66c5b06c5996c5836c56c6c5566c5406c52a6c5146c4fe6,
        0xc4e86c4d26c4bc6c4a66c4906c47b6c4656c4506c43a6c4256c40f6c3fa6c3e5,
        0x6c3d06c3bb6c3a66c3916c37c6c3676c3526c33d6c3296c3146c3006c2eb6c2d,
        0x76c2c26c2ae6c29a6c2866c2716c25d6c2496c2356c2226c20e6c1fa6c1e66c1,
        0xd36c1bf6c1ac6c1986c1856c1716c15e6c14b6c1386c1246c1116c0fe6c0eb6c,
        0x0d96c0c66c0b36c0a06c08e6c07b6c0696c0566c0446c0316c01f6c00d6bffb6,
        0xbfe86bfd66bfc46bfb26bfa06bf8f6bf7d6bf6b6bf596bf486bf366bf256bf13,
        0x6bf026bef16bedf6bece6bebd6beac6be9b6be8a6be796be686be576be466be3,
        0x56be256be146be046bdf36bde36bdd26bdc26bdb26bda16bd916bd816bd716bd,
        0x616bd516bd416bd316bd226bd126bd026bcf26bce36bcd36bcc46bcb56bca56b,
        0xc966bc876bc776bc686bc596bc4a6bc3b6bc2c6bc1d6bc0f6bc006bbf16bbe26,
        0xbbd46bbc56bbb76bba86bb9a6bb8c6bb7d6bb6f6bb616bb536bb456bb376bb29,
        0x6bb1b6bb0d6baff6baf16bae46bad66bac86babb6baad6baa06ba936ba856ba7,
        0x86ba6b6ba5e6ba516ba436ba366ba296ba1d6ba106ba036b9f66b9e96b9dd6b9,
        0xd06b9c46b9b76b9ab6b99e6b9926b9866b97a6b96d6b9616b9556b9496b93d6b,
        0x9316b9256b91a6b90e6b9026b8f76b8eb6b8df6b8d46b8c86b8bd6b8b26b8a66,
        0xb89b6b8906b8856b87a6b86f6b8646b8596b84e6b8436b8386b82e6b8236b818,
        0x6b80e6b8036b7f96b7ef6b7e46b7da6b7d06b7c56b7bb6b7b16b7a76b79d6b79,
        0x36b7896b7806b7766b76c6b7626b7596b74f6b7466b73c6b7336b7296b7206b7,
        0x176b70e6b7046b6fb6b6f26b6e96b6e06b6d76b6cf6b6c66b6bd6b6b46b6ac6b,
        0x6a36b69b6b6926b68a6b6816b6796b6716b6696b6606b6586b6506b6486b6406,
        0xb6386b6316b6296b6216b6196b6126b60a6b6036b5fb6b5f46b5ec6b5e56b5de,
        0x6b5d66b5cf6b5c86b5c16b5ba6b5b36b5ac6b5a56b59f6b5986b5916b58b6b58,
        0x46b57d6b5776b5716b56a6b5646b55e6b5576b5516b54b6b5456b53f6b5396b5,
        0x336b52d6b5286b5226b51c6b5176b5116b50c6b5066b5016b4fb6b4f66b4f16b,
        0x4ec6b4e76b4e16b4dc6b4d76b4d36b4ce6b4c96b4c46b4bf6b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a46b4a06b49c6b4986b4946b4906b48b6b4886b4846b4806b47c,
        0x6b4786b4746b4716b46d6b46a6b4666b4636b45f6b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4366b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 192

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
        checkHeight grid (reachTick 141 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 192 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 192 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 192 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 192 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 192 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 192 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P192
