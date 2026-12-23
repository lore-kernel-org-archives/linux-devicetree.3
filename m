Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005174;
	b=jQgO39cWiZq7zUGI/RGfJDABHGVhy98pzU66A2dwdjAhPbaG5Nf61nHlPO9osTCWjgVY
	 DnMjEUuQf0+8keqVzZZZ0FT4ZyNBA3ijneLpIHFI3x/89wjPXYUFmD0+0iJr6Csqpt7/T
	 0YWbLAtofsIPQALk0BQHwo3xwvAOWU4dfjWyPx4KN3bp0TPSqAStBnljcau8MhCJVUepl
	 yhvnjdvVWYmFZxqzw88DJFjVyxvAmSzFGofWGKUvx1Jncm+9pMOXR9clO7AULM2tPTqY8
	 kRX3aTxVPehJeJGYavkpN/SV1bgDqYmxhWoLbO0Zr2+Tkg+LTQ+0zNvStOTdvxN4kyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DAiuViFMxcsOjp7RjhpMO2bvKSiWHn1tGeuzuhSLryE=;
	b=HUy6rlTw753VyjHrDdV+J+Y3RW1wrgCe7FFcwpIctipa0UhulJWgc2l2uLAvZULfa9M7
	 ZyKrjk+EwU4lP4arJIU69vt03Y5/FfixZ9uD3z2FL43xI9bG8OFVnowVZwenReAG8lJXm
	 v1FXZORVk/i4ZjN8V1szweNkHar8txxxF7lIQzwUi1k4H4uSvro2lUW2NNkrgPnnW6iMy
	 cIYKIk8/JOhGoZVOKQOKifdhdT9NF7oPgKrIrgNFttzamg23qMf9uRTx8CBuULh9IJcDl
	 GtXoqUqTUlabTtQFMmFD0+ttCy8xjDXRbQORXe8jQF8bPb+tpNT4IqledsW4gy7HexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7cZpGdc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB8B606A31A;
	Wed, 23 Dec 2026 05:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7cZpGdc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB6D1F000D9;
	Wed, 23 Dec 2026 05:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005173;
	bh=DAiuViFMxcsOjp7RjhpMO2bvKSiWHn1tGeuzuhSLryE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f7cZpGdcN54ySXP2/xqrPOmGYu6bgr76FgGG3ZZVeUSYNv2eHPl0Ld4m6dyAtHlaK
	 eBNqnRmwKR6cKs5Q29Izh/7Lul7LGoWo+jcvc7XwTiZeBaFNggy64i/ZRRePUxWPv6
	 DPiDWMPHNG8Sda5A119C4pGnCCx98s7ysSk7ZSkTdbhgsSv5zBhevwMOjzVzUr56mP
	 GBZgyXKH9WWIgJd1wv5BiyjGMCyb7Do+p8jsgNpJwlHqNmsODiCpDgwFTc3qwei+4P
	 e2os4NqKysD9dbPNYvmEFwGtLoJvTdj03YepSIKy3vRLAvbyQyxrZS7aC8NwI3kk15
	 WtAO2JcCSLChw==
Message-ID: <sashiko-outbox-285597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/22] arm64: dts: qcom: sm8250: Add interconnect paths
 for PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-4-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-4-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:52:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm8250: cpu-pcie interconnects use
  QCOM_ICC_TAG_ALWAYS
--

commit 2953999fc79b87921d846aa62d20fd1b134bd050
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8250: Add interconnect paths for PCIe controllers

This commit adds the pcie-mem and cpu-pcie interconnect paths to the
pcie0, pcie1, and pcie2 nodes in sm8250.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index f415da478c998..28101b7c68a48 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi

[ ... ]

> @@ -2202,6 +2203,13 @@ pcie0: pcie@1c00000 {
>  			iommu-map =3D <0x0   &apps_smmu 0x1c00 0x0 0x1>,
>  				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre2_noc MASTER_PCIE QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
> +					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
> +					 &system_noc SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";
> +
>  			resets =3D <&gcc GCC_PCIE_0_BCR>;
>  			reset-names =3D "pci";

[Severity: Medium]
Should the cpu-pcie interconnect path in pcie0 (and similarly pcie1 and
pcie2) use QCOM_ICC_TAG_ACTIVE_ONLY instead of QCOM_ICC_TAG_ALWAYS?

QCOM_ICC_TAG_ALWAYS votes in the RPMh sleep bucket as well as the active
and wake buckets.  In drivers/interconnect/qcom/sm8250.c, bcm_sh4, bcm_sn9,
bcm_sn6, and bcm_sn5 all have keepalive =3D false, so matching wake and sle=
ep
votes stop qcom_icc_bcm_voter_commit() from dropping them in sleep.

During CPU power collapse or S2RAM (where qcom_pcie_suspend_noirq() keeps
pcie->icc_cpu enabled while the link is up), MASTER_AMPSS_M0 cannot issue
transactions in the sleep set.  Holding those sleep votes prevents RPMh
from clock-gating the NoC links and increases idle and suspend power draw.

Using QCOM_ICC_TAG_ACTIVE_ONLY keeps the path active for late DBI accesses
and resume while allowing RPMh to drop the votes during sleep, matching
other Qualcomm SoCs such as sm8550 and sm8650.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D4
