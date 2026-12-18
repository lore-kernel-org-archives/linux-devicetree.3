Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602291;
	b=mnuywPqxXbrLRpIzUEDl+PN1HVRV9KVzgosi8xdnOJ9adVDp4P6jW0uAS5oEdF4hzYIX
	 DHvNuiQcP0NjJfTnWWpec75dbOm+WLJlqG76qRq81aed7UK3A0ILukzyRRnZ892Lo1REu
	 nFVSvgE1r52X9NLrVdcUHYfgp6rhArc+5tnr6wT13AZJdpmQo0S9Wrgd8nXQCNGr24C/2
	 if/cguG3nkde5EgFQxO7F/NXz59LIINhbtswCDJs05iWFkFJqBs1PKOOHmswMQjANc7LB
	 C5t9NyT88ifu9J975K0bMqS24lVFvHvnodRhgQZolbwNjVqbDdeKDPTTFPEA1NLDRjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yP4hJlGmkd3PJzBC1J+EwJ2/W+s/vSRKG/ljScE7DYQ=;
	b=FHd9lyapjDwFeoZNeR53H+tMOWh8TiK0UuwYmvCrUu/0omPhB3+1Q+6wm2kDjm2GbEhr
	 Vjfdrzo+VB5507awf6gK+bsU1cyS67QiMrNuvJH2ThYtCRsqX8bzuf4i22nsXIxM8FxoU
	 IUbD0ECEll5ED7Nh9dVgs7XMvKHB0rDgEUwBhUJwofZ28y6Kd3VDWyHZ/rNdiXAwBBamI
	 uQDXcWQKgaWyB6DGtkPwZQc1PWx1GGCXmujFePyEumO4N8Tq3dSlNQSF+ZA5jqwiIC71K
	 kxo5DBI4AxWYIG1DctVCJ90gzAAJr7FY0KexU2CCJWo9bo6jMuwB+GUw8BT+kRdE/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVLSFGmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6DD606A33B
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVLSFGmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262CC1F000E8;
	Fri, 18 Dec 2026 13:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602291;
	bh=yP4hJlGmkd3PJzBC1J+EwJ2/W+s/vSRKG/ljScE7DYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SVLSFGmR/vYFWYRDkefmyxeXd4njsaxcnZ+NAzGq6sHZHNxfVGKVnINTHKMUzgtnj
	 lTLitiChelyruo+VnIFw3y+a7Scxs8on302BapBaEjH3lHhJh6pPB5quEhWOpudrAV
	 caoLu6HfRg6IRYWfQwwwqcruz1lpkAVaYaJgCu1IGZeuC2GUzT8Ypzq/vGWsfIre0s
	 kkkaVacBrdjdfnt6vWVNcuudQP1V0V3ef0tluDMnv2RcGeEWL5AASeFnkLzRFmaQHt
	 2GA6cglnnJJKbVvsExlbDhDqfr/VH1whCefMU4YWDC8p/gRcoATiIcqKsfYPpL8G2m
	 8w5uOQSwy+v9w==
Message-ID: <sashiko-outbox-277825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/20] drm/meson: add common VPU block definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-8-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-8-f693ed1dc1d9@amlogic.com>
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
Date: Fri, 18 Dec 2026 13:58:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/meson: VD_H_START() inner mask GENMASK(13, 0) exceeds 12-bit
  FIELD_PREP
--

commit 6a09b04f5706c9c22f153eddfc42337316916bc9
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add common VPU block definitions

This commit adds meson_block_common.h with shared register field
definitions, format mappings, and hardware configuration macros for the
Meson VPU OSD and video blocks.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_block_common.h b/drivers/=
gpu/drm/meson/blocks/meson_block_common.h
> new file mode 100644
> index 0000000000000..745271caa130e
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_block_common.h

[ ... ]

> +/* VPP_POSTBLEND_VD1_H_START_END */
> +#define VD_H_END(value)			FIELD_PREP(GENMASK(11, 0), value)
> +#define VD_H_START(value)		FIELD_PREP(GENMASK(27, 16), \
> +						   ((value) & GENMASK(13, 0)))

[Severity: Low]
Should the inner mask in VD_H_START() be GENMASK(11, 0) instead of
GENMASK(13, 0)?

The target field GENMASK(27, 16) is 12 bits wide, matching VD_H_END(), while
GENMASK(13, 0) preserves 14 bits.  Any compile-time constant with bit 12 or
13 set will fail the FIELD_PREP() build check, and at runtime those upper
two bits are masked off anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D8
