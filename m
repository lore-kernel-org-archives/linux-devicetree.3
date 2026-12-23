Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006079;
	b=HCscaVC1AnHReSIlqs1bJn4UDT4gpHa5b5w1VpQ/JNjNLjLZ2M/9S6w5qq93wpjVfFWi
	 8pTVZ5Djv9Y94a+fv8Ioa/Pdr1DEoBlswI2qXqfBafCBEAdVEmiqT4ajpI5r6K+U3wanr
	 yLwUVbH79C/jYEbnzVSL8g7fPGGTaHsWNHwXTEr6VoGCY4i/G20KlAQSzckP7wFRKN/p5
	 bca5MMKc+RNuet5nsEt+HHOMXLMRcssb6kfI9c179Y47XzHX96N4loNMg4mYfU/uCeF/j
	 Gqd39Gkbhfcd8Lnt3Q+oyB/HgkJDzPMRHiZ00szQqrN50J285PrLYQODQdKWCgtD+sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W3yP1m/ajcDA5xwlGrLOlJZUFE6sETePeSpezqCKR8U=;
	b=AzDfasXv79z+b7Ll7Mmz+1EqGkQ1FMRnkxp9+V5fGEGQ83XHVLXbq3Vax7Gtfl0VdwPZ
	 GTH3ybK+BBnfn+s1tzv5+WvMp6K1X32zRQBfaqGqrbuWdZIQbIWT3UvxvKHSAZdcBZS14
	 8WDD8vJtjJf0Ac/1xd4ZPAj1ianWd4lNBOeHB8qoaRYymn0ueDb41rUQHiukPlmwwo0Xl
	 vwlcqQSmWs54FAXnp28teIojK7/pGOXlxAqjuts74LP5HoWVqtA/XWDUekK/MuOVHWoMk
	 ht7CoU9k/+nyVibEmPoJFsAJF4rqStGxGSOoAJTzC7UPDp6Y9Z0t7ZWqB44txMgnTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9cJtFb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657C2606A31A;
	Wed, 23 Dec 2026 06:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9cJtFb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F5D1F000DB;
	Wed, 23 Dec 2026 06:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006078;
	bh=W3yP1m/ajcDA5xwlGrLOlJZUFE6sETePeSpezqCKR8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f9cJtFb3PUZoYtAC8PRGqbSVkfP0fKSfp42wcQT7AnQZEBc41f2wqHQ0ruKRFKu4Z
	 OVgJ+Yon97zzea9R9S4kUpgVO4+P1bOKgSvBasviKFaT9JsuBmm3t2ZPt7e5RV7bsr
	 R3/evhjDCC4SKpSgJoMkx/gAcNy97V0ToJg/3kbwUeMlP5s8zqEVLy57y70tv7pkq/
	 NWETSXVu0q56SGvQfIhZC17uJvpNFuG4uOn2UTwn5Cq8rCJCFMZmQbfWbw43I9kl+r
	 aWpuZGz3di2S5+ZQE1jjooNX7swNBj3VgkjRxl/Vua5h0b6E51s6w4ekQLUX9ABqUg
	 b55zviXPZ3gbg==
Message-ID: <sashiko-outbox-285627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/22] arm64: dts: qcom: sm8150: Add interconnect paths
 for PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-19-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-19-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:07:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm8150: cpu-pcie targets cfg slave instead
  of AXI slave
--

commit e180222615bbacc386e017aab8a6ace18ee1bbad
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8150: Add interconnect paths for PCIe controllers

This commit adds the pcie-mem and cpu-pcie interconnect paths to the pcie0
and pcie1 nodes in sm8150.dtsi so the PCIe driver can vote for interconnect
bandwidth.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/q=
com/sm8150.dtsi
> index 293fcbacff346..aa76d7ac38023 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi

[ ... ]

> @@ -1898,6 +1899,13 @@ pcie0: pcie@1c00000 {
>  			iommu-map =3D <0x0   &apps_smmu 0x1d80 0x0 0x1>,
>  				    <0x100 &apps_smmu 0x1d81 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre2_noc MASTER_PCIE QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
> +					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
> +					 &config_noc SLAVE_PCIE_0_CFG QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";
> +
>  			resets =3D <&gcc GCC_PCIE_0_BCR>;
>  			reset-names =3D "pci";
> =20
> @@ -2014,6 +2022,13 @@ pcie1: pcie@1c08000 {
>  			iommu-map =3D <0x0   &apps_smmu 0x1e00 0x0 0x1>,
>  				    <0x100 &apps_smmu 0x1e01 0x0 0x1>;
> =20
> +			interconnects =3D <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
> +					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
> +					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
> +					 &config_noc SLAVE_PCIE_1_CFG QCOM_ICC_TAG_ALWAYS>;
> +			interconnect-names =3D "pcie-mem",
> +					     "cpu-pcie";
> +
>  			resets =3D <&gcc GCC_PCIE_1_BCR>;
>  			reset-names =3D "pci";

[Severity: Medium]
Should the cpu-pcie paths target &system_noc SLAVE_PCIE_0 and
&system_noc SLAVE_PCIE_1 instead of the config_noc *_CFG slaves?

In drivers/interconnect/qcom/sm8150.c, qhs_pcie0_cfg and qhs_pcie1_cfg
are 4-byte AHB config slaves in keepalive bcm_cn0, whereas xs_pcie_0
and xs_pcie_1 (SLAVE_PCIE_0 and SLAVE_PCIE_1) are 8-byte AXI PCIe
slaves and the sole members of non-keepalive bcm_sn8.

With cpu-pcie targeting config_noc, neither path traverses xs_pcie_0 or
xs_pcie_1, so bcm_sn8 is never voted.  If the bootloader leaves bcm_sn8
at zero or icc_sync_state() is enabled on qnoc-sm8150, CPU accesses to
PCIe AXI apertures (DBI, Config, BAR space) risk NoC errors or hangs.

Switching to system_noc SLAVE_PCIE_0 and SLAVE_PCIE_1 will also require
adding the missing links from qnm_gemnoc to xs_pcie_0 and xs_pcie_1 in
drivers/interconnect/qcom/sm8150.c so of_icc_get() can resolve the path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D19
