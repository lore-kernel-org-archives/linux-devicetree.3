Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005225;
	b=hu1NH9j5UVEnWinAQ0vEYnZIwNQgCG2+PQZI9IEC1sMGqjseABLCGXkZMY+LQRzggiv5
	 UcDu4VJnencuUm7WU/2fzdz3lcDEsIzW9Yp3xfJDRERCIQYI17k94FRkbTIUFHj16ttjD
	 /xDIRlkdLog0Oa9pMwJ86SVBECk447k8ru8cnAhRhNg+z/EBNFU+OtB7GzbtkdHkyLunW
	 cHqg3mh1+3awo7J+ViNbfSCtQg5l1NZR9ZlfH7BI9v9WDv7iatEjtdnZQt1DMUW2MYL0p
	 TlDlqJF9rYTyKnv98ACF9BLbCBuOEzL/VVJVZcbBNI+taOh3e7BiISN3R4DvB40bReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GPV6thca/5DF5HZEP7DMlNZp2h6h7WIOTVsE3lVj0xU=;
	b=xOlkv1rroTwU+2qq9sMnlKptKtar5cDdP5130Pi5ri3e4wVUoPo/Vi2ncXvEmq0ed85U
	 Lk7P/gk5Tb1+R/3dE4YB4/gbEVhftS5OBeru0Jx0NYNgUV2tCkvW/1Tnw8+Swfdtx9jFQ
	 alCA9Ln21frMINbTolNxXLQssffmvgvOWFevzA107SSzd9R+nqgl/6YWL5yYDkvIxIkjq
	 +vEbMZYbfSrdMxq5cKRtds53W/lzE1ihNXa/OaGklR7rWAZNXLuL1mWAYfDceoGrF6baS
	 CKdLec0RUUSjRhH2LNJ0tS2AMBlOFlRKTPFlcdDqca+n0NRWWgMdTnwTSYQT4r0tPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTHU49F9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7618C606A31A;
	Wed, 23 Dec 2026 05:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTHU49F9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0AE71F000D9;
	Wed, 23 Dec 2026 05:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005225;
	bh=GPV6thca/5DF5HZEP7DMlNZp2h6h7WIOTVsE3lVj0xU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LTHU49F9hnm7ZjlnzXsKnP6DsnLxPPSHmXDjxWPBW2WSBfUiZ9upJtWMSThxsfcZ3
	 UBG9D9qGoR88bxTZjjhmGsYWJyzx7xe8TuiUdIsJXFl3QbLKNTVWGE30vFSaoOujM6
	 CWX9zDRdj47LurAW76n4dTtirC4Rt0D40glGx6612VITRulFowzvsgUFpl1YbrCPei
	 ZOF3WO1rQ0KvBlith3t5Hkd2hT5waQvARvWzj7Z2GPkSMHcG0hP4YNpERBmyd0w+ou
	 PsQPGOEveTyhM27OKMpACzDpeZHPbgNQ/ljwjEe31nNiTAZE5LGaZ9a5G76I2KaGe/
	 KhXc96wrzVmdw==
Message-ID: <sashiko-outbox-285599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/22] arm64: dts: qcom: sm8350: Add interconnect paths
 for PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-6-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-6-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:53:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8350: cpu-pcie uses QCOM_ICC_TAG_ALWAYS
- [Medium] arm64: dts: qcom: sm8350: cpu-pcie targets SLAVE_PCIE_*_CFG
--

commit 903d8a6393b01e833cbaed68470d0009dfbf4249
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8350: Add interconnect paths for PCIe controllers

This commit adds the pcie-mem and cpu-pcie interconnect paths to the pcie0
and pcie1 nodes in sm8350.dtsi so the PCIe driver can vote for interconnect
bandwidth.

> diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/q=
com/sm8350.dtsi
> index 55b32050ce9c8..73b6b8d2d8ee6 100644
> --- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
> @@ -1581,6 +1581,13 @@ pcie0: pcie@1c00000 {
>  			iommu-map =3D <0x0   &apps_smmu 0x1c00 0x0 0x1>,
>  				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre2_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> +					 &config_noc SLAVE_PCIE_0_CFG QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";

[Severity: Medium]
Should the cpu-pcie path here (and in pcie1) use QCOM_ICC_TAG_ACTIVE_ONLY
instead of QCOM_ICC_TAG_ALWAYS?

qcom_pcie_icc_init() sets a persistent 1 kBps peak vote on icc_cpu that
stays active during CPU idle and across S2RAM (qcom_pcie_suspend_noirq()
skips icc_disable() for PM_SUSPEND_MEM).

With QCOM_ICC_TAG_ALWAYS, qcom_icc_aggregate() propagates that vote into
QCOM_ICC_BUCKET_SLEEP, keeping non-zero RPMh sleep-state votes on bcm_sh4,
bcm_cn0, and bcm_cn1 while APSS is asleep and cannot issue PCIe accesses.

[Severity: Medium]
Should cpu-pcie here (and in pcie1) target SLAVE_PCIE_0 and SLAVE_PCIE_1
instead of SLAVE_PCIE_0_CFG and SLAVE_PCIE_1_CFG?

In drivers/interconnect/qcom/sm8350.c, SLAVE_PCIE_*_CFG are 4-byte AHB
config slaves in the non-keepalive bcm_cn1 domain (47 peripheral slaves),
whereas SLAVE_PCIE_0 and SLAVE_PCIE_1 (xs_pcie_0, xs_pcie_1) are the 8-byte
AXI PCIe slaves in bcm_cn0.

Targeting the config slaves votes on the wrong NoC path with buswidth 4
instead of 8 and pins bcm_cn1 active whenever PCIe is enabled.  Switching
to SLAVE_PCIE_0 and SLAVE_PCIE_1 also requires adding the missing
qns_pcie -> qnm_gemnoc_pcie link in sm8350.c to avoid -EPROBE_DEFER.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D6
