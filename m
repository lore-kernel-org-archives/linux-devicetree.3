Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933116;
	b=tIYeIkXfNMqYI836GH2iRXF6/xHvKAFVsCQzEwbHKoK05nJ1XWKp+cNQ7L6HIIuLRIf7
	 IpRf4uNWxpzzSPQaZyUbfAA0h3752UElJEvcWcDUPTC+HMFSULUIbOuKVYscT5oFsvF4i
	 A7gqn6KFY5M7Jpkn8AjZ/9LqyWST7zsfcj/fnCsGX11AFAL7Y1xY91RNVoV/okP1ZsON9
	 YI3NJz4Eo4MBxanmAZTCCdr41Zc1EH3F0VGp3pk8L1jPXH1xBn7YRS/ztYxxA7Y2pSf5A
	 3NEyrvSvJ4mICGb3YrLkmtgb1h7EQEb/D64Zq1p8XUisxoZPXf36oqbW7GQuawosvwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s5dlduGeq1s1gzriElYT9/VGDijwdalb7mLUWExT0yM=;
	b=JKakzpKaPyec6Omr5fgqSfsamZUrkP9QIdVT5kIqs+QvVLjwoAOdPsMDWXBpR4a0vI8t
	 3FTXKkS2QZSoDByJKroPKN3R2iUz23u3/iAfvgcIABRZ7gutGGqdnByfUArU+uXsvbLaK
	 KjFpIyM6jwHddZpU8yGDZs8wft++nT+iTZ2J1Y0X/uxe3CjtwByKb4SI0ZlYnu3gAt5qc
	 Sk2kUd2FiQE/RxldstJkz9MHmIt4IAWjg2dhNo1HrMTXlg5sEBhiANpdj60GmXqvfixlX
	 0uOpGFTxhQHpwTexw+DT5Pd38navxm36zvwLRRkPrTy2PVcLdUmI66TkU/P/enSUH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwXtrjIO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33F7606A685
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwXtrjIO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44ED61F00A07;
	Thu, 10 Dec 2026 20:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933115;
	bh=s5dlduGeq1s1gzriElYT9/VGDijwdalb7mLUWExT0yM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YwXtrjIOMc55JZflOp+s6umjjTJTE1rAF4Km3/8jvrcZqBq4covpbv0uow5G1je+J
	 C6t+RymZL/VSmYCn15zLGlY4d8xs0MhfMH2iFdTroHF8+/YwS/64gi3Xi7OFJigeBp
	 jZWtyf91Wj6fsw29R1IU4E0re15lmBLpfUvTLXOuHnZ4/7sfTR2TJ4N3+kCrO+IG08
	 Bdp3ASQM+CtakW2FsRHCIFdgXYmQ+DIOAMqBDzQyZPo8kQq7s9qhHoqj/C0nno2FR9
	 //yBrMIQo/JCuflJ3XfpfkRwZ1gwjWb3kn5nngD9YCiq9ePk/hjv0qQofLIJfSoRNj
	 +bn4Q8PJEiUog==
Message-ID: <sashiko-outbox-261976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] drm/mipi-dbi: Handle command errors on non-SPI
 buses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-almondplus-drm-gpio-rfc-v1-1-fe9a4d2abd2f@gmail.com>
References: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
 <20261210-b4-almondplus-drm-gpio-rfc-v1-1-fe9a4d2abd2f@gmail.com>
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
Date: Thu, 10 Dec 2026 20:05:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/mipi-dbi: mipi_dbi_command() breaks non-SPI builds and
  drops error logs
- [Low] drm/mipi-dbi: missing Fixes trailers for pre-existing command
  error bugs
--

commit 3b08aea3229c6cc5e34fcbe539864805ab3e8192
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> drm/mipi-dbi: Handle command errors on non-SPI buses
>
> The DBI command callback is independent of SPI. Only use the SPI
> struct device for command error logging when there is a SPI device.
>
> Stop a frame or blanking transfer when a column or page address command
> fails. Writing pixels in that case can corrupt the previous window.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
This fixes two pre-existing command error handling bugs: unchecked window
address commands before MIPI_DCS_WRITE_MEMORY_START and the unconditional
&(dbi)->spi->dev dereference in mipi_dbi_command().  Should this include:

  Fixes: 02dd95fe3169 ("drm/tinydrm: Add MIPI DBI support")
  Fixes: 3f5aa5ac0b0f ("drm/dbi: Print errors for mipi_dbi_command()")

[ ... ]

> diff --git a/include/drm/drm_mipi_dbi.h b/include/drm/drm_mipi_dbi.h
> index d93e25fdc2e1e..e63d0cdb58536 100644
> --- a/include/drm/drm_mipi_dbi.h
> +++ b/include/drm/drm_mipi_dbi.h
> @@ -194,11 +194,11 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *=
src, struct drm_framebuffer *
>  #define mipi_dbi_command(dbi, cmd, seq...) \
>  ({ \
>  	const u8 d[] =3D { seq }; \
> -	struct device *dev =3D &(dbi)->spi->dev;	\
>  	int ret; \
>  	ret =3D mipi_dbi_command_stackbuf(dbi, cmd, d, ARRAY_SIZE(d)); \
> -	if (ret) \
> -		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret,=
 cmd); \
> +	if (ret && (dbi)->spi) \
> +		dev_err_ratelimited(&(dbi)->spi->dev, \
> +				    "error %d when sending command %#02x\n", ret, cmd); \
>  	ret; \
>  })

[Severity: Medium]
Does &(dbi)->spi->dev still break compilation for non-SPI callers of
mipi_dbi_command()?

include/drm/drm_mipi_dbi.h only forward-declares struct spi_device and does
not include linux/spi/spi.h, so any non-SPI caller that omits linux/spi/spi=
.h
fails to compile with an incomplete type error even when dbi->spi is NULL at
runtime.

Skipping dev_err_ratelimited() when dbi->spi is NULL also drops command err=
or
logging on non-SPI buses, leaving callers such as mipi_dbi_blank() silent on
transfer failures.  In addition, the macro now evaluates dbi up to three
times.

Moving the error logging into mipi_dbi_command_stackbuf() in
drivers/gpu/drm/drm_mipi_dbi.c, which already includes linux/spi/spi.h, wou=
ld
avoid the header dependency, evaluate dbi once, and allow consistent logging
on non-SPI buses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-almondp=
lus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com?part=3D1
