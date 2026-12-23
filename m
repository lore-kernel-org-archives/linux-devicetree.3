Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003835;
	b=4JUzW9uIRDNvnWcAJmS3N7x6+9Eg3swJVZRix42JhaXrHkWh75bUIq60O3A5M2yKty8Z
	 /Ic0IrDhAaox4X8JHcz39bGmYNDOu9UlzHCBjIsQKR4Wt6eFUzU7wGo6nlfIyJkqQ0L0U
	 B6Y3r+udbIpGcUKs44h0aAZbJkI8nqt2RmJZurKXAMwBa4eZ1CFSEiItVurTJFkDiHSVN
	 zfd3BhY7FfUFY2VDOB9MgF+H6lTTPCNxU+2GuV5P97zXMgz1+fOcWGddqvt+OCr37bnWL
	 ZfipdipJdpzTlSMQWk9jvBGLUlVzxft+RPF0hpPeviWWGenNDjpleiznYKmtxcQhJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=30qm2nTTcXvcAEWotzzPVgD5HO7lBscMdFUnnBjUfj4=;
	b=BscmXYqZQ4bCVahfZ2Q4TqDxJ633iqfzUuYynXWOzFeFb5GG8d+Gs6+hejcBz1S+5TCf
	 loWnwzheLDiN/NjT6B4lR4fz2pjGi4eA+/yevqw6e2tToRe96FG+A2Nh3BfMVDapOvPL1
	 Tbfp1AeeMnmv/3/9C2VZRHxaJW9esScaAqR1x/CaxcaxFXl0C6mr9Ntx6xHaygfDHYdM9
	 pSc+LW4N+ZQZGxwrJM548bLIUdb6MglquOxRLENF9+iBt63U+2JPDGKOkbjjBafyLdI65
	 10WCP3rxLwylGPBBrPJsFwtCsnhZY/FP4uN0M+5JaVHk46AQxAUOsuURj0dYwltlofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B16PGeDR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64887606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B16PGeDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1E51F000D9;
	Wed, 23 Dec 2026 05:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003834;
	bh=30qm2nTTcXvcAEWotzzPVgD5HO7lBscMdFUnnBjUfj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B16PGeDRvtQUI5XYtx0ANOuuXZ9+WcbDWcl7r8e3E0mjzf/6F6/LDNdE7B3CeHkYz
	 qvXU/Y7WNC3FIUaQ1u6RrSU1b2s5FoXLY9d6z9UAyEc8K4nffgmtot49baJ7oxR//4
	 jDvAjGWy54b/F0BElf4WH7rmO5JYoMmMoXsuKOOoI9DzdKe/CKtWrvy6jndJvceSVE
	 YKYMubI71x5Q+paxYe1X4+wIXCwo51qkdtz9DH6T1eXX1Z6hjxs7TDcn0wqGOEqGJd
	 lYQpr8QglSWxB3evUVMyKk5TVYcprwwipGB0M/SG4/WmXelgHor3gWix8uPOpTHFq5
	 TanTRxUL+FvPQ==
Message-ID: <sashiko-outbox-285577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 2/5] arm64: dts: socfpga: agilex5: enable eMMC
 1.8V DDR on SoCDK eMMC
Reply-To: sashiko-reviews@lists.linux.dev
To: tze.yee.ng@altera.com, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223052150.441213-3-tze.yee.ng@altera.com>
References: <20261223052150.441213-1-tze.yee.ng@altera.com>
 <20261223052150.441213-3-tze.yee.ng@altera.com>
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
Date: Wed, 23 Dec 2026 05:30:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: altera: false strobe rationale omits
  cdns,ddr-no-lpbk-dqs
--

commit d1819fc11c8d263e66ea61e469b522592a191a2c
Author: Tze Yee Ng <tze.yee.ng@altera.com>

arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC

This commit enables 1.8V eMMC DDR52 mode (mmc-ddr-1_8v) on the Agilex5
SoCDK eMMC board and sets cdns,ddr-read-dqs-delay to 96.

> diff --git a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts b/=
arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
> index beb4f444c471f..5652400601c07 100644
> --- a/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
> +++ b/arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emmc.dts
> @@ -63,6 +63,8 @@ &sdmmc {
>  	max-frequency =3D <200000000>;
>  	mmc-hs200-1_8v;
>  	mmc-hs400-1_8v;
> +	mmc-ddr-1_8v;
> +	cdns,ddr-read-dqs-delay =3D <96>;
>  	no-sd;
>  	no-sdio;
>  	non-removable;

[Severity: Medium]
Should this node also set cdns,ddr-no-lpbk-dqs, and is the commit message
rationale about the eMMC data strobe accurate?

The eMMC Data Strobe pin is only driven in HS400/HS400ES, not in DDR52.
In sdhci_cdns6_phy_calc_dat_in(), strobe_dat is true only for
MMC_TIMING_MMC_HS400, while MMC_TIMING_MMC_DDR52 sets cp_use_phony_dqs =3D
true just like MMC_TIMING_UHS_DDR50.

Omitting cdns,ddr-no-lpbk-dqs keeps cp_use_lpbk_dqs =3D true (internal
loopback DQS), where PHONY_DQS_TIMING has no effect per commit
7f9c99cc1306 ("mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read path").
Sibling boards (e.g. socfpga_agilex5_socdk.dts) also set cdns,ddr-no-lpbk-d=
qs.

Because mmc-hs200-1_8v and mmc-hs400-1_8v are also set, HS400-capable eMMC
devices pick HS200/HS400 first, which can hide DDR52 issues on boot.  If
eMMC runs in or falls back to DDR52 and the controller needs the fabricated
phony DQS path, reads can fail or return corrupted data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223052150.4412=
13-1-tze.yee.ng@altera.com?part=3D2
