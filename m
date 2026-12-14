Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243383;
	b=bYSWkSVxytPAufwW04KXSmgyIw37hl79LC6E7auZDRPM/2fYQWxzs3ogqg64Eoq+t0sf
	 J1c8Iauh622T66sTPuXBvxFD+C5Ab4aDcmE6XM0ge+4jgzpjDEH627ADZ6n+lTBpcAU0v
	 s3CsLozSf+gjAwGk7iOze36+tfYITj1bXorJg6nN9oinenuHf/2U0ZtSjx0dlBzAceB4J
	 GueZsh1gYbwmUt8YYe8THOlPaRIEfR+FnwKGHup0z0F9ifPMP2dKpXx6iKo+9+iKlDSES
	 Kcw8p2l7HtZV2pcjZcYaueUFPZHzyKOTM1g7XABsIzgGqTFGwyXny0xCPgreaGUOWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UW4gwZBPEKv13hLzPT2FgSejYZO5fP5pCQGeVs7inHE=;
	b=HwMYfMlgKII6cvDgNKc9mR19y4e4xB80T3psKzjYaClurAswnOvVfSR63nMnDbSm1AaO
	 MWEzMlZ2bEuIHNHzB/tA/4asEUb7VGNzpBsmy+MzG21zQMRLw6LmyMlDxcS1idxvVmxVs
	 oSGdQpMmT9VjC37daujexDFt8lbotZ1EnKGRnom0bXprAqQecgZr3aTRufqbTOxjKPAKV
	 PZquwyKuuSIWAMZJXO1bbOk5OCgVsidUB3WNbw70gnV/NA9mydydr3Yop79K56GbYPdNp
	 udeps0qtzIISxr9ltXV8Gp1eBiuzSnyxUXUXP/HOq+FlS+gnWR79m74kPQeVFdhbJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bv105Knz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A56606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bv105Knz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48401F00936;
	Mon, 14 Dec 2026 10:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243382;
	bh=UW4gwZBPEKv13hLzPT2FgSejYZO5fP5pCQGeVs7inHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bv105Knzbt6fmJ9ZuwhLGqT50bbv58FD6fYo5oUav/k5vegzqobXVbnFVazSmbug1
	 wd39fSg9m1IT2EKF5cgnihaOPIn1H5sc7g5lKS0eOGBY3LGlzjGOOwYYxOslst8oNv
	 mdy0Bkjr6PJd9kp0MkFFMgfei6cByKYmeB+FsXlGruBOnuTwfq8utB+oIXuc4ZlCeG
	 3CJzgf1qEEGDahKYFjndQu/crhmatbPS8Cgdd9Ji1wFbCRIG+q/UhQDaMdpnq5jByp
	 g2ma6fDh33xCjXgaUWZRdcaMqU+gk/DyZp2lF5i64s/4+MmBZNHQOV5EzpxEVdPcDx
	 A2DXYHAFMHgwg==
Message-ID: <sashiko-outbox-268284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 4/6] arm64: dts: qcom: sm8250-hdk: Enable the
 PCIe ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "ShiTou Hong" <redstone.dcity@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214100225.2115624-5-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-5-dc_redstone@outlook.com>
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
Date: Mon, 14 Dec 2026 10:16:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: commit Author email mismatches Signed-off-by email
- [Low] arm64: dts: qcom: sm8250-hdk: non-generic fixed regulator node
  name
- [Low] arm64: dts: qcom: sm8250-hdk pcie2 uses no-op vreg_3p3 without
  M.2 connector
--

commit 5c64c699b23247df37f8dd6828e6bc9c1d48af79
Author: ShiTou Hong <redstone.dcity@gmail.com>

> arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
>
> The sm8250-hdk has 2 PCIe ports which are not enabled in the dts.
> The pcie0 is for the on-board ath11k WiFi/BT module;
> while the pcie2 is for the M.2 connector.
>
> Add the 3V3 regulator node for pcie2.
> Enable the 2 pcie controllers and phys.
>
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>

[Severity: High]
Should the Author email address (redstone.dcity@gmail.com) match the
Signed-off-by email address (dc_redstone@outlook.com)?  This mismatch
causes checkpatch.pl to warn about a From:/Signed-off-by: email address
mismatch.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dt=
s/qcom/sm8250-hdk.dts
> index 1efa9d53e3f1e..fe89af06770cd 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
> @@ -55,6 +55,15 @@ vph_pwr: vph-pwr-regulator {
>  		regulator-max-microvolt =3D <3700000>;
>  	};
> =20
> +	vreg_3p3: vreg-3p3-regulator {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vreg_3p3";
> +		regulator-min-microvolt =3D <3300000>;
> +		regulator-max-microvolt =3D <3300000>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};

[Severity: Low]
Should vreg-3p3-regulator use a generic regulator-* node name such as
regulator-3v3?  The fixed-regulator binding schema deprecates non-matching
node names, so this triggers a dtbs_check warning.

[ ... ]

> +&pcie2 {
> +	vddpe-3v3-supply =3D <&vreg_3p3>;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
As reported by Konrad Dybcio on v2 [1], is vreg_3p3 missing an enable
GPIO?  Without a GPIO or vin-supply, it performs no hardware power
control, so if the M.2 3.3V rail is GPIO-gated, pcie2 will fail to power
on or power-cycle across suspend/resume.

Can pcie2 also describe the M.2 slot with pcie-m2-m-connector or
pcie-m2-e-connector instead of wiring vreg_3p3 directly via
vddpe-3v3-supply?

[1] https://lore.kernel.org/r/fcdb97d3-58c6-4996-9c66-f0dc99c6f699@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100225.2115=
624-1-dc_redstone@outlook.com?part=3D4
