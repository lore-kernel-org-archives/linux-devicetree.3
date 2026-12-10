Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905854;
	b=5TOL/C1jEZWpNXlNeaS1DlGA83neXwJx5JEE+9A4DmyZuhQ2cmH9bqz5os+9nsBBqmeP
	 0w5X+1JzNcVpPMVJMbY0a8Xj+t3Ngu7arcIwRYpipgDCLJjEgWPCyHkedr4becxSiBqWe
	 pNfKC05JRZVA9nU+ZaFyy/APB6/Ye19TgyVc+R+o88rrybteh0YiNpXT5b4waHCOuowoT
	 8TKdtZd6TEH453ZADNhpIg7sK7eFkhUATl3LqxxQt+CkCG08qONkUoIjrm/OqNwq+hePR
	 mWd7RXhVCbaZC1UbUUTK56qUuYnMquGyeFyhfTbBsYKuhIvux8nGPrgrKt6gWa1RuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r+U0JqLAoKB4khuarz6+UFmMV2joYwsTC6kKRJAjbUg=;
	b=sVgiEtv1zauCRSdTfTkZnzOxYdjzqQZGgBHOb4c4qeRZqgXr8KuY2RvYI8qeHvqH7KLw
	 e+OPaovKoBOhrCsyIK6XKVyNRnE9Ct2IJb6Piat4gbMTTJE/xgkVJk1fIltZ7ei37LzeJ
	 DwJx64yxLyJeSj4QwbUI+452jNUdpT9QBxaZdtS0UM749tD60XKpbRJqk/jE2KSdOOt1A
	 lVfzo7kDgPPVZYTdRZlIWUVDElN3vPmx0JTECgcQ4S2pbiqtcMkcR1CLIHKz3+IcrIlVq
	 qDGolR6YF5jbv6GXZ1Y4UxcKOzYZVqyFQU+V1Y3YdhiYhv0R7deNZ+8rrjbGbMgbq6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ErW/gcmI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D2F606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErW/gcmI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47781F0092B;
	Thu, 10 Dec 2026 12:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905853;
	bh=r+U0JqLAoKB4khuarz6+UFmMV2joYwsTC6kKRJAjbUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ErW/gcmIjaI4ORdAI7957Eqh7cznZybUnoiuq7vLYB5Tod0MZgWjf8gkvME4+xq96
	 WpONUjmdighLPQJzSeBkg5Fs0AM4deswZjCT3yF/zquasIz9Xhv949HmvKYgSQHAul
	 jg67dkSIZAIbIAm/gdmp2jVzZkgeUsIgjF7tu0+jR0bpkxutsfDRNgWas31yU/Atx0
	 +IAW8tKkwpvmwtMsru1m5HuBT8mbBOd1JGmvqaZFc/Qq7n2VbVpb8lR0zAORu8fGBb
	 zpe0GyrgFTiehh9vxDm76SMoIy3aFW/vQFM9HCnOF1/b/Rd5czGlgANgHQMG+8QtyD
	 RJebKJ0dheLtw==
Message-ID: <sashiko-outbox-261046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anurag Pateriya" <anurag.pateriya@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
References: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 12:30:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: remoteproc_adsp iommus conflicts with
  early_boot attach
- [Low] arm64: dts: qcom: trailing blank line at EOF in nord-el2.dtso
--

commit 6b1458769d0388e73b5682634105a4d1f07775b5
Author: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings

This commit adds the nord-el2.dtso overlay describing the ADSP and CDSP
SMMU stream IDs for direct EL2 boot and applies it to nord-ride-embedded
and nord-rrd to build -el2.dtb variants.

> diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts=
/qcom/nord-el2.dtso
> new file mode 100644
> index 0000000000000..2bd816ef8703b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> @@ -0,0 +1,28 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&remoteproc_adsp {
> +	iommus =3D <&apps_smmu_0 0x09e0 0x0>;
> +};

[Severity: High]
Does adding iommus to remoteproc_adsp break ADSP bringup at EL2?

nord_adsp_resource in drivers/remoteproc/qcom_q6v5_pas.c sets early_boot
and auto_boot.  Because qcom,nord-adsp-pas is not in
qcom_smmu_client_of_match[], qcom_smmu_def_domain_type() returns 0 and the
IOMMU core replaces the bootloader bypass with an empty DMA domain at probe.

Even with passthrough default domains, qcom_pas_probe() sets
rproc->has_iommu and RPROC_DETACHED.  rproc_boot() -> rproc_attach() ->
rproc_enable_iommu() then attaches an empty paging domain to SID 0x09e0
without mapping ADSP carveouts or the resource table, causing SMMU faults.

On stop or crash recovery, qcom_pas_stop() also unmaps carveouts that were
never mapped, and rproc_boot_recovery() calls rproc_start() without
reparsing the resource table.

If EL2 firmware does not pre-boot ADSP, qcom_pas_attach() fails with
-EINVAL on !ready_state after setting RPROC_OFFLINE, and rproc_boot() exits
without falling back to rproc_fw_boot(), leaving ADSP offline.

[ ... ]

> +&remoteproc_cdsp3 {
> +	iommus =3D <&apps_smmu_2 0x0f60 0x0>;
> +};
> +

[Severity: Low]
There is an extra trailing blank line at EOF here, which triggers
whitespace warnings in git diff --check and git am.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-nord_soccp=
_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com?part=3D1
