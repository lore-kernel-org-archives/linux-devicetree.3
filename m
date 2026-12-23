Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058718;
	b=TtpP05bYSgNemaqSlO4TG9Ek617cPsaGeES1iEnydyGCFa/pQM3H1wmJQC0O3Rohb79x
	 XGgaMvAS4dfG5DzHxxvue/g512wjjPtagpS+F8G2wdwJnDVTw7bdD9rbtcucakBZYrVtw
	 9JhcLE+9EZ0BwJiUYKIu3pto0ezJSeu2e2qmO9sbyv+MGwYlIPVNW5XuQeLdMTdVDNWfR
	 6bFcR+4b7h72JYKnE/8MRV0+e8k0tr8YiiSHmMRVpdBxlmEfqI3pBOFnuwH7pBo7EWAq0
	 nqd+6rUQjM6H/5Ill7VfnZcIp0srGBuE9vYYDLig5G3t0JVPsWrU3ZxCpzYTkBQWGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jSj3W+VOprxKyeTEPZeFlHzXnXtFV2k44QvS9kNP8Xw=;
	b=4mVdEmuhprnJAurt/O/7lezTZGOoe7+oY1P6O8xAG0U1BYNXsHIX6ZJXiyovbck2Jx1H
	 bi61Lw8WfniyidE8ALxxiSmhVXHotgyhBPTrDuPZEL7QpWUJ1cBC1yIsx9T0TFnEOECfa
	 jUFdZfr0JGu9Qd3JAbyZWDxlAgPZfdARzZhiTWpHRTbz4z1szYv6fn/EV5BgwPO4/ndqo
	 whriaxWPrufVB2U4/st8gnX0kmW2HQFXe+8DFKwvDahQqCdXOWr6CaoZXoHyVtzWoxqQ3
	 95fCvF5nZM1zDFSPipEIAlADTe7sLp/Mtn95bizL6zrlbEy+fCmSq8QBrUYO0CG2IPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSgmMHNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F016D606A31A;
	Wed, 23 Dec 2026 20:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSgmMHNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4991F000D9;
	Wed, 23 Dec 2026 20:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058717;
	bh=jSj3W+VOprxKyeTEPZeFlHzXnXtFV2k44QvS9kNP8Xw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZSgmMHNrRkZa6F7L2xydHKehXGz901DKYwd5p7wSzqOp4j2luCs372W3xdQ2hrErH
	 YN+XanxswOEneQTy8kdf7unGtJlp4Juti2CFE6ydOwJhb13nnhTCNzl4X4W2NKDR4C
	 Kg02Go8t3uJ/tGlBVdnDQ4IpqXrRNoqelYaOQeABz3jAvyeta7HpQHOo5MdNSBVanc
	 nTeCTgw9J+z01sS3XA7pYj1fFnbJjlFJ37lHgq7JbWEQulsqAtsh6UNBnfFWz8yTNe
	 GFDBdP37YFR3rVPoRnYWULyhz3BfumQTpZc4NsS0hEMpY/OTO2+8W3Gp7z/ImAosVq
	 XNkijwvc43bog==
Message-ID: <sashiko-outbox-286587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and
 OPPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223203117.1652562-8-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
 <20261223203117.1652562-8-robimarko@gmail.com>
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
Date: Wed, 23 Dec 2026 20:45:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: ipq8074: hardcode external PMIC s3 supply in
  SoC dtsi
--

commit 81c0e0a0ad7aec976bef112ede00ffc0f3b8e2d0
Author: Robert Marko <robimarko@gmail.com>

arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

This commit adds the APSS CPRv4 power controller, its voltage corner OPP
table, and the CPU OPP table to ipq8074.dtsi, and wires the four Cortex-A53
CPUs to the APSS clock and CPR power domain.

> diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/=
qcom/ipq8074.dtsi
> index 1771130f9d5ec..f7f6d4557d104 100644
> --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi

[ ... ]

> @@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
>  			timeout-sec =3D <30>;
>  		};
>
> +		apc_cpr: power-controller@b018000 {
> +			compatible =3D "qcom,ipq8074-cpr4";
> +			reg =3D <0x0b018000 0x4000>;
> +			interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> +			clocks =3D <&xo>;
> +			vdd-supply =3D <&s3>;

[Severity: Low]
Should ipq8074.dtsi hardcode vdd-supply =3D <&s3> on an enabled-by-default
apc_cpr node?

The unprefixed s3 label is defined only in pmp8074.dtsi under &spmi_bus,
which depends on ipq8074.dtsi.  Referencing &s3 here creates a circular
dependency and breaks compilation for any board DTS that includes
ipq8074.dtsi without pmp8074.dtsi (or misbinds it if the board defines s3).

Leaving apc_cpr disabled without vdd-supply in ipq8074.dtsi and wiring
vdd-supply =3D <&s3> with status =3D "okay" in pmp8074.dtsi or the board DTS
files would keep the SoC dtsi self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.1652=
562-1-robimarko@gmail.com?part=3D7
