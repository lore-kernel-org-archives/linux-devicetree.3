Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402267;
	b=ZBAPhf9dvW5AUWxDQAtgKNob212fUSfnVgQnX4ke2Gb2UJ1e6ddV1VFK4G/hbf5amwB6
	 LzcRoIFHi+euQlK5STsoxAUETPQvh4gQ+PFnHIx3hiRpTth8Hp2Izcyb+G4OD1KQUOV94
	 xsnBlZjf9o43BHihNmJoWF0zUwAJvGBdjVXAx3ATsPrryIcOyPsTeqI+j8Bzx6mHgyIir
	 wD6TyUwvQBTc6i8/X0Pq0Ny62cVoW7TiWyJBQmmv3bcyp1BXl2j69492gE452FuRzK0Q3
	 HeVlull0f1zNa9/FC7qCMat1JWlq1KUm1THewRg6ldLKq5iuFGl4iJaMBTEmGKA/kaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=17aKzT1vGl29MCmAknby/RLPnlLfSfcsXgG5Njqqhow=;
	b=0Qmtj+pRnIKVBVyQBSbwEPk0BjDB/LVMvaVmI0WSO+36kMkYJYVpsw5k+a1OUlDTn+0p
	 PuYRbrxcHiAuLYh3najIPPkN4QCuJ01hE34o/Kd90gvAUxvL2BdEAwu7TqWZARDch/I0r
	 YynmXuFCSkaRyg6KGor1GSxPAuXmZbJcyRBJvydOvztvu2bXtZgn3WD/SDDgJbe0hMWxg
	 JEZAHdtW3W6JLxBjCZHSJn+CYJWhwSBbeF+0s5gQRGYoHPfCclFmpNPoyhcn4z2+wZspT
	 kiGqYitd4sfoBRX9gE61ehZOKBan24p07Fv+kW6uNK2EyYyv2kLaHuXVC97Ob3WEsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1XIe86X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C60B606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1XIe86X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CAB1F00936;
	Wed, 16 Dec 2026 06:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402267;
	bh=17aKzT1vGl29MCmAknby/RLPnlLfSfcsXgG5Njqqhow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1XIe86X6tXJe6MuJ0Zy//DjPfpWnTyjo3hOSUG7sW2Q9pDBYeujZnxbScG2tQV1X
	 F/IE7S/tghgzOAY0ddkXk4/GxVALGtaLInxPzqjqvpa2gFWIxOPLxnGGHfbW8XCgmk
	 1ghwxyJL+Ot34BmGc15TUUBDlvh0jgBvyDqxMkgfV6jmShpAvpq3QP1nUb4Mq/XuoL
	 K8m7XzIgPISLJiQQUxuPQ8hE5KQ5rcYmz/2cIDptAK9ySs/mK4QANc/IGO0p06CkhL
	 n+hI/Lk5sEUkN2ahvPeN/mkt+XHh78NOI0v1H22NL9ErBII0d2kMV9uo/33R37khsm
	 P3MC0dCNiRvxA==
Message-ID: <sashiko-outbox-272296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:24:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: ethernet@20000 resets ignored without
  reset-names
--

commit a9e82e5f85c3953bc741cd4e325a8894d29329f5
Author: Yijie Yang <quic_yijiyang@quicinc.com>

arm64: dts: qcom: talos: add ethernet controller

This commit adds the ethernet@20000 controller node and its RGMII pinctrl
state to talos.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qc=
om/talos.dtsi
> index 8ed6f2755705c..4d68562d3b8e7 100644
> --- a/arch/arm64/boot/dts/qcom/talos.dtsi
> +++ b/arch/arm64/boot/dts/qcom/talos.dtsi
> @@ -695,6 +695,64 @@ soc: soc@0 {
>  		#address-cells =3D <2>;
>  		#size-cells =3D <2>;
> =20
> +		ethernet: ethernet@20000 {
> +			compatible =3D "qcom,qcs615-ethqos", "qcom,qcs404-ethqos";

[ ... ]

> +			iommus =3D <&apps_smmu 0x1c0 0x0>;
> +			power-domains =3D <&gcc EMAC_GDSC>;
> +			resets =3D <&gcc GCC_EMAC_BCR>;

[Severity: Low]
Will the driver ignore GCC_EMAC_BCR here without a reset-names property?

stmmac_probe_config_dt() requests the reset by name ("stmmaceth") via
devm_reset_control_get_optional(), which returns NULL when reset-names
is absent.  Because plat->stmmac_rst stays NULL, stmmac_dvr_probe() and
stmmac_dvr_remove() never toggle GCC_EMAC_BCR across probe or rebind.

If GCC_EMAC_BCR is meant to be toggled by stmmac, add reset-names =3D
"stmmaceth" after checking that pulsing it in stmmac_dvr_probe() does
not clear the RGMII clock setup enabled earlier by
ethqos_set_func_clk_en() in qcom_ethqos_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-qcs615_eth=
-v5-0-9866182bb24d@oss.qualcomm.com?part=3D1
