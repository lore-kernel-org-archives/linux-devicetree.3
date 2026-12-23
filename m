Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005157;
	b=GI6BL0B9QM3y8shEABsqfvHPcgHRm5DEUr+DEcJjKFvYeJKpWqJ2E2847HNWgW5WuoDI
	 8YHM+HAF6rXCQmQY34fggg/dndTl2g2dchjHdzYpn1rTRl2ermow2WNGnYZNe/p/yBLtF
	 JdYCgyjUXpufUZuX4YlKbiO1vOBghDj7TQ15fCm9HXgwt31VnLktsSjqo8RIayhrYwiXi
	 J2KyQOKYhzJ8c44jcSF8iuZhNaIbL+rQgGXYBWO1cBycxbayx5wb+baQrTmO08KtEIW2o
	 mE2OyezK6slpd2h65gyGRwz7Hot/HK/7rEnzzxLsEjtvMoWdDVjf41s6f7nmkdyERBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0U3Dx1yACyuoGoARPcEae89LizFp9zbfvsAKiNNPu5E=;
	b=qYWnIQeXTTZD8PiasCxAk/0eehMbgf0VyHfrpV+qE0/DI1PUIUt5tmPj7Jgl6rKLKjXC
	 5BLjypIs1kdOLAsHaRm6Om+oMvQErduh3u4frBXKNqxcxczr2gIqNVkgdXg2DiaOlVbxZ
	 1kvxxVpVUtWE4RjqFPT6bYmUH6IFTB4bgkRrCrj7dJ6mBKFDYP1y+308VfRa5bcWV+Jlc
	 4EzVf+2TcRQsUZdaqHx8dnenUdZnJ9e7Ee8BQHlLoeMq1re4HMNr4a6wGxklC8V0UGBQ5
	 k3ZdI+4TWfvzC8mUfmOqEfOzbFocN/R6TtyZsUgg7l2xLFjSO1W1sGhRngJ8uyFy27A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2s30hUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9F6606A31A;
	Wed, 23 Dec 2026 05:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2s30hUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9061F000D9;
	Wed, 23 Dec 2026 05:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005156;
	bh=0U3Dx1yACyuoGoARPcEae89LizFp9zbfvsAKiNNPu5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k2s30hUKQ8g/bQ4zECO54LG85Xo7c5ZZK0DFP7CKorNfuDaK0TATkuXbaMnxap7Fu
	 4LgS7mpt9lueU3CgPpMcrQAfvjvqshNG7zIC7ODxa9Xt6Ir8izWkD/4j+v/Uw7N0Ee
	 XrHTpjvuSsodgjkeVXoi55r++e4EKvXjEbshBpz2zYranFDN2+z7ROH7uMuProQP9P
	 AdPiUGrLzyFIg7E4QWHbwptTCGmaqwCn1gK+UgT8mjAg5eTOLhJVlHPjaAI0i86N7D
	 HQq8d2g4OoaqLPxQBnGWbgl4/sv7aUfElmBjrQqoC+1oMFIMxq4kfS+uogg44pRQWc
	 KmhXZMSrDz1YA==
Message-ID: <sashiko-outbox-285596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/22] arm64: dts: qcom: kodiak: Add interconnect paths
 for PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-1-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-1-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:52:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: kodiak: cpu-pcie paths use
  QCOM_ICC_TAG_ALWAYS
--

commit e8032b198e8a7576696a1313f6846bf2be93bdfb
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: kodiak: Add interconnect paths for PCIe controllers

This commit adds the pcie-mem and cpu-pcie interconnect paths to the
pcie0 and pcie1 controller nodes in kodiak.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 057d7e62b2ddc..47c8bdba66484 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
> @@ -2298,6 +2298,13 @@ pcie0: pcie@1c00000 {
>  			iommu-map =3D <0x0   &apps_smmu 0x1c00 0x0 0x1>,
>  				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre1_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> +					 &cnoc3 SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";
> +
>  			resets =3D <&gcc GCC_PCIE_0_BCR>;
>  			reset-names =3D "pci";
> =20
> @@ -2427,6 +2434,13 @@ pcie1: pcie@1c08000 {
>  			assigned-clocks =3D <&gcc GCC_PCIE_1_AUX_CLK>;
>  			assigned-clock-rates =3D <19200000>;
> =20
> +			interconnects =3D <&aggre1_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> +					 &cnoc3 SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";
> +
>  			resets =3D <&gcc GCC_PCIE_1_BCR>;
>  			reset-names =3D "pci";

[Severity: Medium]
Should the cpu-pcie paths in pcie0 and pcie1 use QCOM_ICC_TAG_ACTIVE_ONLY
instead of QCOM_ICC_TAG_ALWAYS?

qcom_pcie_icc_init() sets a persistent 1 kBps peak vote on pcie->icc_cpu
with no runtime PM suspend to drop it.  With QCOM_ICC_TAG_ALWAYS,
qcom_icc_aggregate() propagates that vote into QCOM_ICC_BUCKET_SLEEP,
keeping bcm_sh4 and bcm_cn0 voted non-zero in the sleep bucket.

qcom_icc_bcm_voter_commit() then cannot drop those bus votes when the
CPUs enter idle or sleep, regressing idle and suspend power whenever
pcie0 or pcie1 is enabled.  Since MASTER_APPSS_PROC cannot access PCIe
while asleep, cpu-pcie can use QCOM_ICC_TAG_ACTIVE_ONLY instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D1
