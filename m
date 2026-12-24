Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102406;
	b=su9chJpZq/CItX6s8Lt5Ax8YvtOi3s4v2RzSBsQrbdkw+pgf37OFx9D4vORelWZg38fx
	 XCbV5oiX+L3/pxjx5cy/vdcCLTsAs4ZUpNZg3HfPjV5G37fFpXlM1r7hEqcNBDi5DA2d1
	 xowSHFY6Si8QFW43xfKELmgZ8y0es4uBHefZdVnXNjE7X+YKAEkx2TauGSmhExdWWYAgs
	 Ls3m2XmhhZbgl9Ov62vOyYibBktqiAn9F3Rd9OkaReULBv0VTk1Mr08p6dKm/L6i9Db2x
	 gz2XhcOwE/AMSwCgJd3t62gA+cgmrAnma5DeqlMBwPvB7rBLhNxojp9vq4+PHuSgk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N8ui1OpmO1ULR5tEx6qqjmrPBddg87Emc5M7lrUkgKM=;
	b=RoVXq4d29uOGtYkN0qlcCbueUmh3+CT0t/wvpsdZlc2gbQDKRGKN5QsCWmSwjw1JdVZB
	 NObj2ONRmG9pHSuNAi/DDCVnYopqOoNchB+ZZLfGxTW9OoW0PKqAVC8msrxa5/HAkCPcK
	 9VtsVly/kaYP0tPxScNye1mL+kf8dwpKfX2dNOPgAxEJPRJsmw8JR52dejpgtt0jv1S9l
	 mFePXMvDl4fHJsczDgJY4hlA+usYLI66iuPd+8EMvVLLR6lsgSz4tWGc7NNod+bIUjpRx
	 roAjvu3GmiwZKIKj+V8s2WQv6ffFbI+MpLw+Zz/4qvue3rom0MrLA7fk9CVH5bKnJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnEivnfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B598606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnEivnfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93D41F000D9;
	Thu, 24 Dec 2026 08:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102406;
	bh=N8ui1OpmO1ULR5tEx6qqjmrPBddg87Emc5M7lrUkgKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HnEivnfis0Qf9ifgXnnb6cJsPyNhk1TODINkdr+zWv/u35Jw2blMQaHM/G4/+X05d
	 u5NGY2L4R0ncNdhnNpTNvHq8S0nlOcI9sUigfQUYrAAWLRJQjaaVrOTQbJ5y1TatoE
	 wORTpg+IJD8Hh1IP6Z/80ZJgjmesW4diBP5zQ/FPFECU2S9em9fiW48BPVfDNHrgP+
	 j+qmeRYoMDqgZb5v+jzmbJJK5UQwzoCMz0bgJi9bId0LAr/m8Kk224dW/15AUDeyRb
	 eJUxuSK9CDLjvuQsmr/ls+LzxqTnG2SjXBlwITNf1McvvJYhaE0NcmUy6+TVU5hKWz
	 e41yvUVlirYFg==
Message-ID: <sashiko-outbox-287083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/panel: himax-hx83112a: Modularize panel config
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-duolite-top-panel-v1-3-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
 <20261224-duolite-top-panel-v1-3-a06d7cbf8022@gmail.com>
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
Date: Thu, 24 Dec 2026 08:53:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: himax-hx83112a: non-const panel descriptor casts away
  const
--

commit ed27c14ae8ed7ce69eedab30105cd0918154e686
Author: Aaron Kling <webgeek1234@gmail.com>

drm/panel: himax-hx83112a: Modularize panel config

This commit moves the panel display mode, DSI mode flags, and init sequence
into a struct hx83112a_desc looked up via OF match data so the driver can
support additional HX83112A-based panels.

> diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/d=
rm/panel/panel-himax-hx83112a.c
> index bcc318b5e79f3..619a71da17e6d 100644
> --- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
> +++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
> @@ -41,6 +41,14 @@ struct hx83112a_panel {
>  	struct regulator_bulk_data supplies[3];
>  	struct gpio_desc *reset_gpio;
>  	enum drm_panel_orientation orientation;
> +	struct hx83112a_desc *desc;
> +};
> +
> +struct hx83112a_desc {
> +	unsigned long mode_flags;
> +
> +	const struct drm_display_mode *mode;
> +	int (*init_sequence)(struct mipi_dsi_device *dsi);
>  };

[ ... ]

> @@ -252,10 +260,20 @@ static const struct drm_display_mode hx83112a_mode =
=3D {
>  	.type =3D DRM_MODE_TYPE_DRIVER,
>  };
> =20
> +static struct hx83112a_desc hx83112a_panel_desc =3D {
> +	.mode =3D &hx83112a_mode,
> +	.mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
> +		      MIPI_DSI_MODE_VIDEO_HSE |
> +		      MIPI_DSI_CLOCK_NON_CONTINUOUS,
> +	.init_sequence =3D hx83112a_on,
> +};

[ ... ]

> @@ -298,14 +316,16 @@ static int hx83112a_probe(struct mipi_dsi_device *d=
si)
>  		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
>  				     "Failed to get reset-gpios\n");
> =20
> +	ctx->desc =3D (struct hx83112a_desc *)of_device_get_match_data(dev);
> +	if (!ctx->desc)
> +		return -ENODEV;

[Severity: Low]
Can hx83112a_panel_desc and struct hx83112a_panel::desc be const?

of_device_get_match_data() returns const void *, so the cast in
hx83112a_probe() discards const (-Wcast-qual).  Leaving hx83112a_panel_desc
non-const also puts its init_sequence function pointer in writable .data
instead of read-only .rodata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-duolite-to=
p-panel-v1-0-a06d7cbf8022@gmail.com?part=3D3
