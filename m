Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436803;
	b=LB7vmfkeR60kaqzibkHVKtZRjdI8HxEaq/9t99Z1+/q1E2TaoRJrmtVg/b+yUmAGzguv
	 6WcAsrTu14VYsiVN202HWhPy12hocp1aq9tYHaZbumhn+ivIivXKZLk/fCcgkJUuHYzFl
	 TummrQ37KDBqYYYddbnVgy76CJMyk7ZCaPMG+8vzWAfPDwQhpmPGgc6BYd0HXX0pi6RcJ
	 mF4R9gmpcfCQCcv3PMxYRVEbwGRD6xYqhcDaqS2pR31QGCAAYbR/y7npOf8iV6vu2tNdb
	 biqe4CQpO93jzFbKifKCcnbK+4LYC69i64yQmBfD8jaWkF0tLCBgUKTJF2gQqUW21PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HOxew2dRR62z52Bc9it4+Q5HioGn9R4ThKcPWn9uE+k=;
	b=0/FX8Dj0Qy/yeEWm5hrXVhzaEg9FpzwnQiygAWRPqT4JAU0PAIQ6aWKkqM3Okawugudy
	 m4Wrt1vfIfaE5jCUVdlueeWHH6adfQZUdgLIlWgsQLZRGjuZjz6F9MHPvKlf5kH75B4WH
	 usBPs4bPp3KAo8ij2CONQtF3KuX0JAiz6n3cOwudSwATY3BuD4ILXHHRl2/DvapGDpKDU
	 r904glDExmNQxs/FSDPmgFjKiDNr8xS92N4zdCg5i7Dv+2zjyHubS6nitFIKR9HKG3TOM
	 nfP/lxq2AWK0d9FOsPKIdQiCBttNp92lz8I+9JpNgQYTzdhkAKXJxnq4hrLepEpSnEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQG3HpW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E79F606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQG3HpW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E9C1F00936;
	Wed, 16 Dec 2026 16:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436803;
	bh=HOxew2dRR62z52Bc9it4+Q5HioGn9R4ThKcPWn9uE+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IQG3HpW1rFjl77oRkGp/YIPuCzSL7foBd1mcWEcZBtiD2IrFG7iH3P6RGb4cpZJYg
	 Uuqi8AaDe5FhTfJXglIE0xWrqLQg6zEskXT/oc30YW8tJKVrbH3X82/Vu8egMbmUrd
	 hJ3Rrl/6326KLkT8JbkeFDvUyrtj74zsKwScN/lijL0azUa40g50YO2vQhItT4kNN3
	 rsa+350jNXK+hlJJ/Hy9gknvwp6Tg/54rz4CHWPxORshZxedr+98DhPEzRLBMV0vBX
	 yFidPEPiV6idcTpuHAVYJNg8vBvC3z17YUAxOvNaP5aHvmb++jwf27hsrtX3EtnGL6
	 wzuepo/mKEVwA==
Message-ID: <sashiko-outbox-273393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on
 Adreno 620
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ishu Brar" <patches@brar.si>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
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
Date: Wed, 16 Dec 2026 16:00:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/a6xx: a6xx_gmu_rpmh_init() leaves new VRM TCS command
  disabled
--

commit 69376ccb2f65c1f6db1853e43dd2bb26af18bd91
Author: Ishu Brar <patches@brar.si>

drm/msm/a6xx: Program the PDC sequencer on Adreno 620

This commit disables the pdc_in_aop shortcut for Adreno 620 so
a6xx_gmu_rpmh_init() programs the PDC sequencer and TCS commands from
the driver, including a VRM command slot when cmd-db provides vrm.soc.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index 3173ab9e77f0e..876a1052e7a11 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c

[ ... ]

> @@ -780,6 +784,12 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 8, pdc_address_offs=
et);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 8, 0x0);
> =20
> +	if (vrm_addr) {
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 12, 0x10108);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 12, vrm_addr + 0x4=
);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 12, 0x0);
> +	}
> +
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK, 7);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_WAIT_FOR_CMPL_BANK, 0);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CONTROL, 0);
> @@ -798,6 +808,12 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 8, pdc_address_offs=
et);
>  	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 8, 0x3);
> =20
> +	if (vrm_addr) {
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID + 12, 0x10108);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 12, vrm_addr + 0x4=
);
> +		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 12, 0x1);
> +	}

[Severity: Medium]
Does this leave the new VRM command slot disabled in both TCS1 and TCS3?

REG_A6XX_PDC_GPU_TCS1_CMD_ENABLE_BANK and
REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK are still programmed with 7
(bits 0..2), so bit 3 is never set when vrm_addr is non-zero.  Without
writing 0xf to both enable registers, the PDC hardware ignores the fourth
command slot and leaves the vrm.soc vote unmanaged across GPU sleep and
wake transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-adreno-a62=
0-v5-0-7c05c2aee974@brar.si?part=3D3
