Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437324;
	b=E66wUv7nicnfQzqZm0w+bS2VTCZZ3iuVFqjDIjx40txVk6yvuN3vefj2eFIWhS/hQzHq
	 6EhNTOVYDSE62jSIfQ6+eKEYdiANSXVNFu24VktHcLSeE3/q5q7vc6bCN8kuhacQeMu83
	 UeVc/y7kPYLsiCaqhEnix+PMntioIwbtHcyw4AbvVw5MfSwkWOvnkObGOfy0c2eZ39Pcr
	 aWIJ22j4VzgCH/AB7SWJFAX7xqNMipvuS2L0Lo8lIYqCHTONltBS6WNXhTnROgG9Wq7bv
	 nKAzMvbK1ihtSVvSF/VkJa/4az4wgj47lPDGm1YvJg5P1KK5qCENvPh/dI3erXNjUPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XuyMUP+FBpmb4cl3ez0/Q8wSl76fywI5tNL7O6KopSk=;
	b=cBgeNLQBdctbNgYuFrbBa7kCBEOHCZ4TaYjJ8UeKhof3HN1a3FLslKZRL3qcw4DjzPLl
	 Ktz6fzbE3H0w5veEW63S1SQ+LnE/XCvSzr74gX3DLlBH+mrgQTpWjbMgrJDIrnBCcyqnY
	 D4u+nwTMlA+ms6GWWXoR5CM8EKiOjAlLGoYHToavWLgUGTtfU+uLzMt6v7e1xZbXuET/G
	 oqOQXU2LdveGBFLgVIn81IqCxeCwgubpANQ5byxNhRmPTLrdX/ikFFqoeAu7F0G5fTePm
	 XTrNpBv+TuwWZSM1txU0Z87RbBoO7STc0+OyJJuQGD6t0yyJi9sgydxXkG26lF5MGoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyFqFRa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA589606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyFqFRa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282B11F00936;
	Wed, 16 Dec 2026 16:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437324;
	bh=XuyMUP+FBpmb4cl3ez0/Q8wSl76fywI5tNL7O6KopSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PyFqFRa+MmNIFM94Vika+1apKVVfqhrARiRIX6Jps7QJzF/VM+x41DBB/jDiwKKMB
	 jEczM4uqtsSwgu1MOfUn2PID+vtOd6wyK3GiV431sA074oPmzNFGdZsxkIIZYSUHOs
	 zG7r2XmopDl76BzTPrdjlt5EK4DBH2s4ZB7weJ/zv5nghcraeytVPctlNtCY+Ma2NG
	 LXirV8QLS45/QAdDHEfht9shWvfrYAArTR5HTwNOIoEIOPZsGQhEtkyNU/W8YQExPV
	 1eb5cpAoUHwXpfSYId1zoAKcjMBMQpb4bT9vTW508CTK6DvFrthacuSBT22s/YdKEw
	 jszXrOysVlm3w==
Message-ID: <sashiko-outbox-273418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/13] drm: Add MIPI DBI bus support for MIPI DBI
 Type A and B
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-2-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-2-clamor95@gmail.com>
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
Date: Wed, 16 Dec 2026 16:08:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm: commit message describes nonexistent DBI host registration
  and ops
- [Low] drm: OF-only drm_mipi_dbi_bus coupled to CONFIG_DRM_MIPI_DBI
- [Low] drm: mipi_dbi_write_buffer_multi() drops cmd from log and uses
  EXPORT_SYMBOL
- [Low] drm: undocumented host->dbi->cmdlock init requirement in MIPI
  DBI bus API
--

commit a24a81bcdbf782bf111bab92e689b7a4a24882a3
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm: Add MIPI DBI bus support for MIPI DBI Type A and B

This commit adds a Linux driver model bus, peripheral registration API,
and multi-command write helpers for MIPI DBI Type A and Type B parallel
display interfaces.

> DBI hosts are registered by their respective drivers. During
> registration, DBI peripherals are created from the device tree nodes
> provided by the host.
>
> DBI hosts expose operations that can be used by peripheral drivers to
> access associated devices.

[Severity: Low]
Does this description match the implemented API?  There is no host
registration API here; host drivers register individual peripheral
devices directly from a device tree node via
devm_mipi_dbi_device_register().  Likewise, struct mipi_dbi_host_ops
only provides attach and detach callbacks, while command transport goes
through host->dbi->command via mipi_dbi_write_buffer_multi().

> diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
> index 2c6bc093a923a..880f0dc930b85 100644
> --- a/drivers/gpu/drm/Makefile
> +++ b/drivers/gpu/drm/Makefile
> @@ -166,7 +166,7 @@ obj-$(CONFIG_DRM_KMS_HELPER) +=3D drm_kms_helper.o
> =20
>  obj-y			+=3D tests/
> =20
> -obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o
> +obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o drm_mipi_dbi_bus.o
>  obj-$(CONFIG_DRM_MIPI_DSI) +=3D drm_mipi_dsi.o

[Severity: Low]
Should drm_mipi_dbi_bus.o have its own Kconfig option depending on OF?
CONFIG_DRM_MIPI_DBI has no OF dependency and selects DRM_KMS_HELPER for
the Type C SPI helpers, whereas drm_mipi_dbi_bus.c relies on
of_driver_match_device and of_device_is_available().

When CONFIG_DRM_MIPI_DBI=3Dy and CONFIG_OF=3Dn, this still runs
mipi_dbi_bus_init() at subsys_initcall and registers a non-functional
mipi-dbi bus.  When CONFIG_DRM_MIPI_DBI=3Dm, a single Kconfig symbol also
produces two separate modules (drm_mipi_dbi.ko and drm_mipi_dbi_bus.ko),
and Type A/B drivers are forced to pull in DRM_KMS_HELPER and the Type C
SPI helpers.  A separate symbol (similar to CONFIG_DRM_DISPLAY_DP_AUX_BUS)
would avoid coupling the two.

> diff --git a/drivers/gpu/drm/drm_mipi_dbi_bus.c b/drivers/gpu/drm/drm_mip=
i_dbi_bus.c
> new file mode 100644
> index 0000000000000..3362b5d4cd5a6
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_mipi_dbi_bus.c

[ ... ]

> +struct mipi_dbi_device *
> +devm_mipi_dbi_device_register(struct device *dev, struct mipi_dbi_host *=
host,
> +			      struct device_node *np)
> +{
> +	struct mipi_dbi_device *dbidev;
> +	int ret;
> +
> +	if (!host || !host->dev || !host->dbi || !host->dbi->command ||
> +	    !host->ops || !host->ops->attach || !host->ops->detach || !np)
> +		return ERR_PTR(-EINVAL);

[Severity: Low]
Should this API provide a host/dbi initialization helper or document
that host drivers must call mutex_init(&host->dbi->cmdlock) before
registering devices?  mipi_dbi_write_buffer_multi() calls
mipi_dbi_command_stackbuf() -> mipi_dbi_command_buf(), which
unconditionally locks dbi->cmdlock around dbi->command().  Previously
only mipi_dbi_spi_init() initialized cmdlock, and neither struct
mipi_dbi_host nor devm_mipi_dbi_device_register() mentions this
requirement.

[ ... ]

> +void mipi_dbi_write_buffer_multi(struct mipi_dbi_multi_context *ctx,
> +				 u8 cmd, const u8 *data, size_t len)
> +{
> +	struct mipi_dbi_device *dbidev =3D ctx->dbidev;
> +	struct device *dev =3D &dbidev->dev;
> +	int ret;
> +
> +	if (ctx->accum_err)
> +		return;
> +
> +	ret =3D mipi_dbi_command_stackbuf(dbidev->dbi, cmd, data, len);
> +	if (ret < 0) {
> +		ctx->accum_err =3D ret;
> +		dev_err(dev, "sending dcs data %*ph failed: %d\n",
> +			(int)len, data, ctx->accum_err);
> +	}
> +}
> +EXPORT_SYMBOL(mipi_dbi_write_buffer_multi);

[Severity: Low]
Should this error message also log cmd?  Unlike
mipi_dsi_dcs_write_buffer_multi(), cmd is passed separately and data
contains only the optional parameters, so parameterless commands such as
MIPI_DCS_EXIT_SLEEP_MODE (len =3D=3D 0) log "sending dcs data  failed: <err=
>"
without identifying which command failed.

Also, should this use EXPORT_SYMBOL_GPL() to match every other export in
this file?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D1
