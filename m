Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510426;
	b=EC3tJFgPF9OKNma/iZRj/hz7KtdLyvk4ZmhjaaNUjT6KW+8+7PmnqMNSIMuirz7XoVYp
	 ZPqEGFBNDaTNK4iXvjR82BlfvkIiT2hOTPzuJfHGkyAz5gWOJwnxjo3x3Z1eEGXFMTW1T
	 XN74QUSZu/9yznY+Dt6nvFqUVlqMtSgFaaQkUNPedVH8PWs15WViFv94opaTz2eM6BXGQ
	 yrsjKuVTTNCSDpqs4SJ4oFV+1jYiMfU3OPANTMxDrdx7o6+QnS6ajXQlh7zUvqV8Uk7x+
	 mHrP705LgnZOfgybfMzcRR9/de771BrfRhsUaCno/W0drVpPQKlC7sxGcNuUrOxIsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DemSHM79yzL0NMJ8kLQczOMNh3YpESLovL7qZxvrjK4=;
	b=uTcC8U6fcEVWGnp033xAcVV1FxeEICRFt8M+fIEM8pfyvod8SpRfHCqirpfeJ4WJdv8h
	 MO4iM6BH8C8WOD2FaSawu9/EUpTcN17/OJxq5KzH53CmqIDc8ur1BvShl//NrjaXQg4hJ
	 6IprPHJM9DGEk0KOGjjEbAgCuc0H9s/ehaKg2ykIuO7Wjk5oQVyos1qgGMcjGScoTzl0z
	 kKySQcslcfJPQnpjqtETHRxiBPbfpV6HK/uXq/1lT1AYsVXxNwh4rqGl94zEXPQqcNAW3
	 +dabogXzSUAa0P8OflagdIGxlrtgH564zpTMtnHOc8pCg3BPlJ44KhhayauyevHc1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VCQ/ks2m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9FE606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCQ/ks2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55A81F01564;
	Thu, 17 Dec 2026 12:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510425;
	bh=DemSHM79yzL0NMJ8kLQczOMNh3YpESLovL7qZxvrjK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VCQ/ks2mTSx3rg4CuvvbCGl0XXz4MZQHLo3cbzNUjsMRYLxqjy2kwMeLQnFqawyZZ
	 pWlFo2A6T1aSz2HRGak/iohnEP6v2wkJviCtgjEzusJDEVhSSUrSiOKdkLFEA6UB6B
	 fomc6Ta/Cvw8qwUlJ4Qi7ozd5JRuxRIQLSEPYVz6YqStcboMwt+16yS0dWtzIhV9Ym
	 ImaXnKbbR70yo3MQcRpye5An2i2a1fCJ7KpZ2FmbEZCacZO+AnKNLcwMxllw8v7p/a
	 QTwhhrXQNYCIw43Ah4Ydiz6mu3ap8OE/tbbI9m/VfDrQlAybkYT+zXCX2+70m0Qg4S
	 QUuOQXk3uWv0g==
Message-ID: <sashiko-outbox-275213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/10] arm64: dts: qcom: monaco: Add support for
 TSCSS node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-7-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-7-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ptp: qcom: leak ahb_clk and devm actions on error in
  qcom_tsc_enable_clocks()
--

commit c6a02b0beeec5299d790142298cfcefca402a026
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

arm64: dts: qcom: monaco: Add support for TSCSS node

This commit adds the Timestamp Counter Subsystem (TSCSS) node to the
Qualcomm Monaco devicetree so it binds to the Qualcomm TSC PTP driver.

> diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/q=
com/monaco.dtsi
> index a4943cbcc96c7..c3ccbeb769c57 100644
> --- a/arch/arm64/boot/dts/qcom/monaco.dtsi
> +++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
> @@ -2684,6 +2684,19 @@ pcie1_phy: phy@1c14000 {
>  			status =3D "disabled";
>  		};
> =20
> +		ptp@1c80000 {
> +			compatible =3D "qcom,qcs8300-tscss", "qcom,sa8775p-tscss";
> +			reg =3D <0x0 0x01c80000 0x0 0x2000>,
> +			      <0x0 0x01c90000 0x0 0x10000>;
> +			reg-names =3D "tsc", "etu";
> +			clocks =3D <&gcc GCC_TSCSS_AHB_CLK>,
> +				 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
> +				 <&gcc GCC_TSCSS_ETU_CLK>;
> +			clock-names =3D "ahb", "cntr", "etu";
> +			assigned-clocks =3D <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
> +			assigned-clock-rates =3D <15625000>;
> +		};

[Severity: Medium]
Can qcom_tsc_enable_clocks() in drivers/ptp/ptp_qcom_tsc.c (added in commit
"ptp: qcom: Add PTP driver for the Qualcomm TSC hardware") leak tsc->ahb_clk
enables and devm actions on error?

This node binds to that driver via "qcom,sa8775p-tscss", so clock_settime()
on the PTP device calls qcom_tsc_settime() -> qcom_tsc_enable_clocks():

drivers/ptp/ptp_qcom_tsc.c:qcom_tsc_enable_clocks() {
	...
	ret =3D clk_prepare_enable(tsc->ahb_clk);
	if (ret)
		return ret;

	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->ahb_=
clk);
	if (ret)
		return ret;

	ret =3D clk_prepare_enable(tsc->cntr_clk);
	if (ret)
		return ret;

	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->cntr=
_clk);
	if (ret)
		return ret;

	tsc->clocks_enabled =3D true;
}

If enabling tsc->cntr_clk or registering its devm action fails, the function
returns without releasing the devm action for tsc->ahb_clk while leaving
tsc->clocks_enabled false.  Each subsequent qcom_tsc_settime() retry then
re-enables tsc->ahb_clk and appends another devres action until unbind.

Calling devm_release_action(tsc->dev, qcom_tsc_clk_disable, tsc->ahb_clk) on
the cntr_clk error paths would unwind tsc->ahb_clk cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D7
