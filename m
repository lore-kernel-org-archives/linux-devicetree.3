Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131413;
	b=lZpv30izzyQbjnLEtr+Mt+QmCtyU27Cl+O9sHT6gWW5bNoJQzgk56fPxv67J2QJk78hI
	 +M4J8ABhU4mdOaFTn/kN87Vp7QqBqcg3xMiLPfvwZ51DKsxmkUXZbIhxl2uqp4+0GbPqJ
	 p2aS+UuyyKKk5etrp7X7V/W7kZUktFRAapJpp43NIcAtSWIXgN8JWyvKYfin0BuKm/xOW
	 jRecUke1IYHClmPkmQYUeutFIHMy4MzXvzyvPCVvw0NK0VAa5jLbfLTx4E678gkDlreRJ
	 ZVaUK/82EVxbR2FoV52x0otVyBlzanxKOysmCHQU8dFgpee2g363HrM6rPxoWVuSeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P1+0gPAXnzQLFC3WO35v5YVuTFesnhqpVcHK6+TWp74=;
	b=xYGM3HlEfojCOI3G9sw85tYrE9CG5BtAysE8toXOPvbb4rlkG8o7wgHrme4bb4/LbF2W
	 othfx4Jw0t1+5id2UmKon9htd3whdpa52X2SluQbaysnHLOWfNd1d8QW7gAITd9os7dFH
	 h4SzeA+sgkGHY+jPg57PwdSg28tWl1cHzx2BelTW2rFH9rOmF6BQrx8b+Yw5Ih/FGKQr3
	 fZQ6MRKHmTLdQQXSFQbZiz7WM0/kSsZfZVe2GP89Xybq80WFre1jfUvQv8xW5oRaeRNB4
	 6f4xO0+Z5sDFs2iRdg032KfYBuR1z1VH4CfBqtKvk9Sy+vG8b41IqdB+MZohqcu7dng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2ITno6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D82606A31A;
	Thu, 24 Dec 2026 16:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2ITno6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022BC1F000D9;
	Thu, 24 Dec 2026 16:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131413;
	bh=P1+0gPAXnzQLFC3WO35v5YVuTFesnhqpVcHK6+TWp74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K2ITno6gqrmTlUlz8xYioo/mmiHfHAhSUDP9g3SBnKrVPZe1SFMXXi9skt/hk9rvl
	 cz7vwHI2P8cU3SoxQlvrCgAwwZhU9v5jrTDzZ0dL7HOsAuAg6fcZGQZIv8qsIN/wq4
	 1BTDhZ4J53wA/54EPKtWjG1SS0qZoUPpkE3vlqa3MDkKxzUcTyY6HPZ+DRso88H8fm
	 umlw2AU418XJNBHpFasX0CeeExDpabKlJedyjlnl1/QG1hP5MfrCfH27zHXS3mDr3y
	 0sTfyzHsJ5vljqY26TFFv6hnXp+r1G03xI9icwXr3LlqFGcnkJYSFPGotwNx2fvIWZ
	 flOK+EeaAP7+A==
Message-ID: <sashiko-outbox-287537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and
 OPPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224164554.970498-8-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
 <20261224164554.970498-8-robimarko@gmail.com>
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
Date: Thu, 24 Dec 2026 16:56:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: ipq8074: hardcoded external PMIC s3 supply in
  SoC dtsi
--

commit a747c314f90b5332682430d2a3de69b5c52c2a2b
Author: Robert Marko <robimarko@gmail.com>

arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

This commit adds the APSS CPRv4 power-controller node, CPR performance leve=
ls,
and CPU OPP table to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to the
APSS clock and CPR power domain.

> diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/=
qcom/ipq8074.dtsi
> index 1771130f9d5ec..53cf2ef064efd 100644
> --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi

[ ... ]

> @@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
>  			timeout-sec =3D <30>;
>  		};
> =20
> +		apc_cpr: power-controller@b018000 {
> +			compatible =3D "qcom,ipq8074-cpr4";
> +			reg =3D <0x0b018000 0x4000>;
> +			clocks =3D <&xo>;
> +			interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> +			vdd-supply =3D <&s3>;

[Severity: Low]
Should ipq8074.dtsi hardcode vdd-supply =3D <&s3> on an enabled-by-default
apc_cpr node?

The s3 label is defined in pmp8074.dtsi under &spmi_bus, which itself depen=
ds
on ipq8074.dtsi.  Referencing &s3 from ipq8074.dtsi creates a circular
dependency between the SoC and PMIC files, and fails dtc compilation for any
board DTS that includes ipq8074.dtsi without pmp8074.dtsi.

A board using a different PMIC that also defines an unprefixed s3 label wou=
ld
silently bind the wrong supply to apc_cpr.

Leaving apc_cpr disabled without vdd-supply in ipq8074.dtsi and setting
vdd-supply =3D <&s3> with status =3D "okay" in pmp8074.dtsi or the board DT=
S files
(matching ipq8074-hk01.dts and ipq6018-mp5496.dtsi) would keep ipq8074.dtsi
self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.9704=
98-1-robimarko@gmail.com?part=3D7
