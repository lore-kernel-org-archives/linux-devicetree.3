Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699218;
	b=nPFjtm74wa8rcbyPHApIPJaqGZ2HT5FxrILNSj0s8XFBTEgGAFQ/Ji92JhdGAgVJLP0d
	 dHS/7xkjI6ph7JmBKDnEoI63sVLmrkIwohOVb6O20xBi5lrFKMWZJ9agxe6ilA7DcKRrf
	 duCya1ddEdEu1DyCXr+I+kLSbZA52LRlfqEHaOcsvdH2fWlqzJu1NlQyEZ+V5XDBYdnLN
	 lj3b7cnUstxnIrRS/QalftYJ75I1mOSe6aEGx9edIu6QK2FOpaislPg39nwieA7EFNTw2
	 jA2ksvq3fNj+8aab8e3UnwuYOS7pDO5dmnIgx2MuadEA4jLZP6l2hizWRxIL+MLZxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UL2WwbczCicHKrsBAscHktSZ+6IOSLLWzYK1zA/uezg=;
	b=hf4rG6bzaFF2bv+iX95VCY/owRYRNpMW3YJXFOx4pm52IMtLpDEsny+BtDIC7WzuIf9U
	 Le2vCtT4rnoPKlKtioqfE5V0mBWxL/Sx7nD2tgZP8LvBHmovkINrROC3oZ1Vs2u+nUsG3
	 Qu/JcwgiNUK0q7n+w991zHSP9SBdgmFwkC5EEIiKKLN9LGLdEz5ybUwgHtKrWfD7Kl5IS
	 st8HgY/DNL0U52nr96Eba+sdhiDUEwlzuOGLysJC4t3aGsqIuCgqk04st8J11hdvlUZe6
	 374tCkLAV5ZFOwrC+FSdJF/fUhxrj2y6OUJwXxZA9EI2KSVcdTxs46ojMkeTndzSu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnbRDA4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF47C606A338
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnbRDA4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A363A1F000DC;
	Sat, 19 Dec 2026 16:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699217;
	bh=UL2WwbczCicHKrsBAscHktSZ+6IOSLLWzYK1zA/uezg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GnbRDA4MWetiH0Oqpht7Fcw4uYv8euYPdYVhJykreuql7pdeZhA4Nb1ESMDBAPuJy
	 vy0Omc1phTEsp2DsuDmBBS5STszVTbj1IoK9MWYZUHTHoHLAj4xpLpBTLAV2RvSydm
	 Dch5ebnja3NgWAO2v0GvQ17gCYf9izVD1RsCdHqQ6IOzqzM0AP3VLs0KR1PqbTex+Y
	 ACreo6Aof39VQmwYP1SSlNbfW4ypREiNhadvX+EM0l1nnvS8j6VffYMXdemdmLuHSR
	 Y849vlUYZMZCDtY73cAIWRGASfF4BvDzaIiL7uMiAuz5JYolQzm3rEi2UCgaEb7fEP
	 wV+rsvrPr+U8Q==
Message-ID: <sashiko-outbox-279689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] arm64: dts: qcom: talos: add ethernet controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-qcs615_eth-v6-1-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-1-540d2af629e1@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 16:53:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: talos: ethernet resets ignored without
  reset-names
--

commit 9874e677f849365cb1d1b1e0f3053d8cf5b5d083
Author: Yijie Yang <quic_yijiyang@quicinc.com>

arm64: dts: qcom: talos: add ethernet controller

This commit adds the ethernet@20000 controller node and its RGMII pinctrl
configuration to the Talos SoC devicetree.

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
Will the GCC_EMAC_BCR reset ever be used without a reset-names property?

stmmac_probe_config_dt() looks up the MAC reset strictly by name via
devm_reset_control_get_optional() for "stmmaceth".  Without reset-names,
__fwnode_reset_control_get() returns NULL without reading resets, so
stmmac_dvr_probe() and stmmac_dvr_remove() never pulse GCC_EMAC_BCR.

Either add reset-names =3D "stmmaceth" (after checking whether GCC_EMAC_BCR
clears the RGMII setup from ethqos_set_func_clk_en() in qcom_ethqos_probe())
or drop the unused resets property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-qcs615_eth=
-v6-0-540d2af629e1@oss.qualcomm.com?part=3D1
