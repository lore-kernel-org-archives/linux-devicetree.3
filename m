Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005741;
	b=jWXqeVqsPOu0mgyohmRjoc5o/3mhsEf1Do15BdN/3hPNw33U1Ns6YkqK3kF2IG6Ih0Rq
	 8AyDmQSVp++1/ZPfL5TekaQint1dxMMYMrGtaCMNCDoYUXc0ezdP2yywOcRCd86qstWvn
	 vNGxoOI5N4edSbQSgHMJVAABcp8ib7Uh/SEm7qiubLr7pOsOb8/VBPhBbVZKXFQ4z+rzf
	 n2IFOldTE43HhNzK9vGf8Z6T0a1rG6mfPPnph+o45MHA37MG7vNr36Y5tppQfv1QCnXWw
	 mZ+uSnEa7Sl6kpo33L0srqTiLhu451wA1p38WX04SfGAbTe/bbKVqG10vvuY6BoYWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xdwi3jDKYnBuV1nN1Y38zh1wCGygIN2+HlLA/hPesMQ=;
	b=ypn+9d9IxOTOZGQ1h/C5Kd5cXm6Fcg7JHn3zPYZd8oQwaM03VN1xxb1lSZquCp3/3HBo
	 /X3S0oCfEd/Nsy1bYdpd9ZUE9GyT4SyPDCT8V5I94IVn6selireaUd5NgX+873raK3FeI
	 DwUdnfkSTu4ZQbRQjU+5CUTODSe19N/FicF/mt3/37zv4d4p1LukxeP3fzyCnPd+y4t/r
	 F1OHwAuxqgXT2t4lHfGhbV3JKxojR84oXcaO2fP8pBCZOhDhyyknLSbqNuhdWRF5uJ2t+
	 SA8vApgD7Ih7ZW7d37WOVdWIqAEcg5q9RIZ6XQyVG7WnY8LM491aoutdxhxgmS4Q+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HQx/bI+5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1DE606A31A;
	Wed, 23 Dec 2026 06:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQx/bI+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B711F000D9;
	Wed, 23 Dec 2026 06:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005741;
	bh=Xdwi3jDKYnBuV1nN1Y38zh1wCGygIN2+HlLA/hPesMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HQx/bI+5Ch6ewDTZOGmkw2+WvT8uvL4ZcEzzYGqCnfvPIxXDouzAuUt9wdeeQH6nV
	 1wwBcu5+pNzdxT17/QvM53Ssj5onx5qSnVTtrl5FixI06+AbGwf4SDDfv1Ws0VawSa
	 T5XsO3WRFVYCSrlzpgSKSuyqVDmJ8ImIKpo9hHbSPb9/MQ7OGF9YIL2sdlbFaG+4ac
	 aj0CxjGFgCweHVpTAOVh51d/i24WGrVtGr/IA1IfyZSohgUorr+C3rpt7BRI2INhs8
	 6scM9qS2HPfuXW6k4zbkGR9+U3jt9AVVDysnSQbuCXkzJXZJ9TI4sZ8GfqwimmfsDo
	 7Dl1Pwa7kY27w==
Message-ID: <sashiko-outbox-285617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/22] arm64: dts: qcom: sdm845: Add interconnect paths
 for PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-17-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-17-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:02:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sdm845: cpu-pcie paths keep BCMs active in
  RPMh SLEEP set
--

commit 392b9ffdf87e0c6763daa6e7b75a4631e5eb9967
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sdm845: Add interconnect paths for PCIe controllers

This commit adds the pcie-mem and cpu-pcie interconnect paths to the
pcie0 and pcie1 nodes in sdm845.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/q=
com/sdm845.dtsi
> index 844b840bc5468..ca706f5a5f38e 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> @@ -2390,6 +2390,13 @@ pcie0: pcie@1c00000 {
>  				    <0xe00 &apps_smmu 0x1c1e 0x0 0x1>,
>  				    <0xf00 &apps_smmu 0x1c1f 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre1_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
> +					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +					<&gladiator_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> +					 &system_noc SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";
> +
>  			resets =3D <&gcc GCC_PCIE_0_BCR>;
>  			reset-names =3D "pci";
> =20
> @@ -2519,6 +2526,13 @@ pcie1: pcie@1c08000 {
>  				    <0xe00 &apps_smmu 0x1c0e 0x0 0x1>,
>  				    <0xf00 &apps_smmu 0x1c0f 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
> +					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +					<&gladiator_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> +					 &system_noc SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";

[Severity: Medium]
Should the cpu-pcie paths for pcie0 and pcie1 use QCOM_ICC_TAG_ACTIVE_ONLY
instead of QCOM_ICC_TAG_ALWAYS?

qcom_pcie_icc_init() places a persistent 1 kBps vote on pcie->icc_cpu, and
qcom_pcie_suspend_noirq() skips disabling it during PM_SUSPEND_MEM when the
link stays up.  With QCOM_ICC_TAG_ALWAYS, that vote propagates into the
RPMh sleep bucket.

On SDM845, these paths traverse non-keepalive BCMs (bcm_sn12 plus bcm_sn7
for pcie0 and bcm_sn8 for pcie1).  They remain voted active in the RPMh
sleep set during CPU cluster idle and suspend even though MASTER_APPSS_PROC
cannot issue transactions while the CPUs are asleep.

Tagging them QCOM_ICC_TAG_ACTIVE_ONLY keeps them voted while CPUs are
running and lets RPMh clear the sleep vote once the CPUs power down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D17
