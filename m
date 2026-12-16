Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436841;
	b=WWDslURW7LQfTPMdvxAoGi2VEfyUe4Pzx/90+lmUSPDDK4/QAvLXBW8bx+PS+cjDgz2F
	 2hs7krzaWTss8wpTsyacek5PS2N6GAg+5+rNnu3bA1qyIfw7jdc+H2S7t5YB/QMxQMz7a
	 0OuPZRH+6JdSwenKUJUZ9sRLUkSgRsIstdeq1HTGNNGsuConPrJnmlPt5uu+wDxMN6VK8
	 aBZi4s+raG+7qXogghajlVqNS0ooWwyDr4mCc4j8FsaL92jRm831rQrPk14IcE1ShEmgl
	 8823iYmZvpndmEyrGzpFehnRw0RJb4Xe7zuoAG9PTDLd37+J3yza8QaZmUeu3lmoMdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dPh0X1yXPGCCZx/YGLzCQKellkNYnnmCYXbvVO23rmU=;
	b=QUFanu6WSix9L6Fae4J/qY5sWWHfYZYhn/FWFnHtIrte9rZ+d3MR2BejdtGKTVLrUOUG
	 kSFmAzgY1kizNWiyzJecAT/wT8ccRilmHbigVTbZJAR2Y1haeiJYpVK1ZjqnxrwwSJElb
	 ATCfbYvZ5qqRtM+Nq6QRZvxJPpMEsvNG83Td1IdTT5Jg3luvucKptjVHI/DIl9VLu6JII
	 oYnIscFH9Mj7trHHdXcyNTAFUZVdvleGritwmUHHvAHfKvuaeDsBYI8GyWgK7qVaffkK8
	 hF/Bz3wc7Zy0pHfbxOgN/QF44eOcm471q3PCq7GZte+bLVg/1oAyFQW1hJ0HsfhxmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgRHeE1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF77606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgRHeE1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930DC1F00936;
	Wed, 16 Dec 2026 16:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436840;
	bh=dPh0X1yXPGCCZx/YGLzCQKellkNYnnmCYXbvVO23rmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UgRHeE1C48Bc00ScROk243TZrdEpPy7gAnhMKJddx5fpS1Nnp1m17wOgQxMa+qIsC
	 P5/rCqriRuSB6jvx5GZmIAzY9XDr0vwskU8V75YH8eHyupv7drPtLOU0FhJCd+Z1za
	 G3+wjSfJGOck06jZH4NUl8JEr9jvlm3FLBc3rQF0wqn/VrLWZpUshVrd46YoU3sM6p
	 loZQTMOF0zN67+hUBARFPIpIiRHntC+9ACfjbUN/w79MIzlZRTeXL8oT6jnPVJH1QI
	 BZNaGKXwcWFWPo6/Xwm54fv1JdDxNeat9+v3YKFqXnJPY9sKC2gpfe1KodcLRLT0XM
	 nr+ItfesxZFFg==
Message-ID: <sashiko-outbox-273396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] drm/msm/adreno: Add Adreno 620
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ishu Brar" <patches@brar.si>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-adreno-a620-v5-5-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-5-7c05c2aee974@brar.si>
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
Date: Wed, 16 Dec 2026 16:00:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/adreno: a6xx_gmu_rpmh_init() leaves PDC CMD3 disabled
  on A620
--

commit 41d13bc427d95e179e3e2040e913c85ab64d86b6
Author: Ishu Brar <patches@brar.si>

drm/msm/adreno: Add Adreno 620

This commit adds the catalog entry for the Adreno 620 GPU (chip IDs
0x06020000 and 0x06020001), enabling it with the A650 SQE/GMU firmware,
A620 zap shader, speedbins, and shared BCM list.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index 62b4a55f05b31..f1757da6266f6 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -955,6 +955,32 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			{ 169, 2 },
>  			{ 180, 1 },
>  		),
> +	}, {
> +		.chip_ids =3D ADRENO_CHIP_IDS(0x06020000, 0x06020001),

[Severity: Medium]
Will a6xx_gmu_rpmh_init() execute the CMD3 vrm.soc sleep and wake commands
once this entry makes adreno_is_a620() reachable?

Commit "drm/msm/a6xx: Program the PDC sequencer on Adreno 620" added a
fourth command slot (CMD3 at +12) in both TCS1 and TCS3 when vrm_addr is
non-zero, but left both CMD_ENABLE_BANK registers hardcoded to 7:

drivers/gpu/drm/msm/adreno/a6xx_gmu.c:a6xx_gmu_rpmh_init() {
	...
	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD_ENABLE_BANK, 7);
	...
	if (vrm_addr) {
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 12, 0x10108);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 12, vrm_addr + 0x4);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 12, 0x0);
	}

	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK, 7);
	...
	if (vrm_addr) {
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID + 12, 0x10108);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 12, vrm_addr + 0x4);
		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 12, 0x1);
	}
	...
}

CMD_ENABLE_BANK is a per-slot bitmask, so writing 7 enables only CMD0..CMD2
and leaves BIT(3) clear.  On Adreno 620 systems with vrm.soc in cmd-db, the
PDC will ignore the vrm.soc commands, breaking VRM power collapse and
risking GPU wake failure if no other client keeps the rail enabled.

Should both CMD_ENABLE_BANK writes use 0xf when vrm_addr is non-zero?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-adreno-a62=
0-v5-0-7c05c2aee974@brar.si?part=3D5
