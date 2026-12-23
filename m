Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005376;
	b=S65OIBRnZsnzkxIFcses7yjR8gBOj6cJ7Vyzn3Qj6kOOtu51loWPLo7sB43hpFz10dV1
	 6FOLs5gNx54hmJHPnNpJqRlstbwcypJO8XMXbP0G5iZ/T1N+zoKm2akq6PapelC4iPU6I
	 +lszpX5/YKXFJcjBsQ9+weLOkSuo6QxZp74ktkdXy84/qlOvdRhYakSbi/NrmF28VGz01
	 b2bDA7LwsKoCfuzK1AYv41nvYdptr+KFNf4CaeEcuUNSHS4AN6hq4ZSzAbhVbSR9AiEnS
	 Stkl1S/N40fdgIVIMBulGz2TYosffiGFvP/Jl5I11pHePtW3ZbT7rAlUbdXUcUTZlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LC91VOknPQma8l2nos7f4fWilExOGJqLkbVWZ9uvKdE=;
	b=I7/5dEZsPt63tAihnAavbH/4BC0Zd3h+JNcJKs0KhLkq6J0awgS9kqjH+wHZpEH9N2DL
	 cloeR3ehih8trnSXZtxPAzsbD0ywR2FOxNjfa2HW/m6NEToe+zFB1CwpMIC+jszwND4Y3
	 YV/FHheTWdED3fN74QGw8BPGWjt/gbHJZZcIVayNcdZh+X7j7A0b645XKT0GDUbpWidSd
	 TGwUdy7Yc0b4nTIayaL7uw6G/utKutYhtBTj50x9LjPgu+PLoF9pLpOjXsA3pY9sw3S21
	 DdF3tOdAsdatmzeFNTSS6Zm3s9qN2q64pmdM8EsaKd38npesmsPV1drDcZbK4NotO2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bzk0XsJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B3C606A31A;
	Wed, 23 Dec 2026 05:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bzk0XsJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05BF1F000D9;
	Wed, 23 Dec 2026 05:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005376;
	bh=LC91VOknPQma8l2nos7f4fWilExOGJqLkbVWZ9uvKdE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bzk0XsJwo1ohBln7HIJJd6BhtiFyLoRhICNpAzfvkSiDg4tvQS77G9lHcOZOxddRl
	 5m0UNbKia1fJHk+LW5gWNMe9SbB33bC+K2sI6XbU0nkiYuZz302+U8+nD4KBO322Qf
	 YUqely7tQu/DUhdvGtZgFgh2MJM2QE5G/60XcTKwHuXC97yoM+fGTWTMjsTMNAW2Y6
	 e2vQLxexfHhE6ceH6bA3IfkRnmiQeyIDmuFHWmwYp3RZBz4lhW8qU+vu84IAJisvoY
	 GRIJi+H/c7TwhuqyewAVTk62Co/e5OWn4Bmp7uyiRG42r9rrQLC5iG554sUMlokArs
	 zXBqxwHs9zU7Q==
Message-ID: <sashiko-outbox-285606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/22] arm64: dts: qcom: sar2130p: Add OPP tables for
 PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-9-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-9-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:56:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sar2130p: opp-level clobbers RPMHPD_CX
  performance state
--

commit 3c5505700ace934f876e4d94eedb5b4dda5357e8
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sar2130p: Add OPP tables for PCIe controllers

This commit adds operating-points-v2 tables for pcie0 and pcie1 on
SAR2130P, mapping PCIe link speeds and lane widths to RPMHPD_CX
required-opps, interconnect peak bandwidths, and opp-level values.

> diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts=
/qcom/sar2130p.dtsi
> index cc4077005e666..f30bfb7ddafcc 100644
> --- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi

[ ... ]

> @@ -1339,6 +1341,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> =20
>  			status =3D "disabled";
> =20
> +			pcie0_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
> +					opp-hz =3D /bits/ 64 <2500000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
> +				};

[Severity: High]
Does setting opp-level alongside required-opps in pcie0_opp_table and
pcie1_opp_table clobber the RPMHPD_CX performance state vote?

Both pcie0 and pcie1 attach to a single power domain (PCIE_0_GDSC and
PCIE_1_GDSC), which are subdomains of RPMHPD_CX with no OPP table.
__genpd_dev_pm_attach() therefore sets opp_table->required_devs[0] to
the PCIe device itself, so both votes target the same device.

On scale-up transitions such as qcom_pcie_set_max_opp() during probe,
_set_opp() calls _set_opp_level() right after _set_required_opps():

drivers/opp/core.c:_set_opp() {
	...
	if (!scaling_down) {
		ret =3D _set_required_opps(dev, opp_table, opp, true);
		if (ret) {
			dev_err(dev, "Failed to set required opps: %d\n", ret);
			return ret;
		}

		ret =3D _set_opp_level(dev, opp);
		if (ret)
			return ret;
	...
}

_set_required_opps() votes for rpmhpd_opp_svs (level 128), and
_set_opp_level() immediately overwrites it with opp-level (3).  Level 3
propagates verbatim through the GDSC to rpmhpd_set_performance_state(),
which maps it to the minimum enabled corner instead of SVS.

This leaves PCIe link training and steady-state Gen3 x2 operation
under-volted on RPMHPD_CX whenever no other consumer holds CX at SVS or
higher.

Since the only shared opp-hz value on SAR2130P (5000000) has identical
required-opps and opp-peak-kBps and pcie-qcom supports frequency-only
OPP lookup, can opp-level be dropped from both tables?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D9
