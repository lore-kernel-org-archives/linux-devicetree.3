Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612133;
	b=acqApPX3iwzWqujbrE2ToUuwiM+K7ImkkHAXNayN5vuUzAE4ypv+X6CS9tJGUAQ9pRE/
	 a/DogCyNXq/zZznNmJRDktvfMGNxCiCb/zYrMLVABXmu0R0Gfkv1tKw+UV0qHuXd8DqOl
	 BMMnBVWSd3hPf/6IbmLuqioQIn+0YbmbZjx/eNNtAi5FzBEmHCPRWE2LKlkr0djSZcOZT
	 v4yjBwHgjuxGW77Ruy9fJUx18N99P3UYhRDSoH7i43tdVBdyfZG+JkepcKROSQgmP4beF
	 d4u+jHMYyrb0Aj6tmhG3RZx9oOfsC8CnrkNBtyLbNbSHSEt+SYnJ40k8ZTsFUAw8Ptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fkafYfCekME3WuSshZN3KbOoxt4ckGlf8FiAVo/aoGI=;
	b=KKRzXQ7Bh/RX236Ve6WKnhyAMumHe1prOoj1spI95H18Da076g4zG1VQcmPvCUxFLG+q
	 bHfsno2jVl5eOAeOnAW/3gRp13e9q3CohRqE6fY/3BDGebshyZL2b/TYaqravTcf6XqIF
	 GJk8TWjtfjFXG82zieFZ/Vs9ytuIYi2WTNu1Xm7LnZprErXsKYc1mgtSyezeLG80erglX
	 krRJb2tksz4yS4eQyMKRYvL+yc7fwTI8Qziyo1vj3rIHhHz/d5A2LUk825IVLYuj9xZ8V
	 lseymNL4D7RwajvAj1WOS9Hqn+kUbW7bcpRBOOwcetXOjys/3IdrB5/Di/nb6/YC3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jX0Iq2/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE82606A682
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jX0Iq2/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BBD1F000DB;
	Fri, 18 Dec 2026 16:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612132;
	bh=fkafYfCekME3WuSshZN3KbOoxt4ckGlf8FiAVo/aoGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jX0Iq2/LGb5XKRhi01C3Tjtxuembf8a10DobpWumK8VAoUQ4jJSmVf/1zyfwNmGny
	 rtoIHAPq1xPZoanee+g7Xl8pw/AANGaMCqwrRfsTE47qhXQ7IELPpFB5v/6SVTjRid
	 dUmztGut7G5r3JNaYQLzfJMm6mjYOgqekcL6krlh08IlbcbcNjY/S9vBJVaJQKLgGA
	 w2lnITTo3fkTXSrA4F4sa8tEr2fcxjdECqDuui+nt87ShXcHjq3uZYVYjhNL1CSU+n
	 1dwFPAIjXW2msGaIBlpE/HhP+TZ7zx/8CBBWO14lF4fmGWVxYi9BzqzoFmWtMdnJNc
	 a0iLEy+7uUrkA==
Message-ID: <sashiko-outbox-278192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/13] drm: Add MIPI DBI bus support for MIPI DBI
 Type A and B
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-2-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-2-clamor95@gmail.com>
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
Date: Fri, 18 Dec 2026 16:42:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm: module unload UAF of mipi_dbi_device_release() in
  mipi_dbi_bus_exit()
--

commit 3617af2775cfbfe15c09e027017c18036296b681
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm: Add MIPI DBI bus support for MIPI DBI Type A and B

This commit adds a MIPI DBI bus framework for Type A and Type B parallel
interfaces, allowing host drivers to register peripheral devices from
device tree nodes and peripheral drivers to attach and send DCS commands.

> diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
> index 61111d50b1c65..600b9aecbe8a7 100644
> --- a/drivers/gpu/drm/Kconfig
> +++ b/drivers/gpu/drm/Kconfig
> @@ -38,6 +38,13 @@ config DRM_MIPI_DBI
>  	depends on DRM
>  	select DRM_KMS_HELPER
> =20
> +config DRM_MIPI_DBI_BUS
> +	tristate
> +	depends on DRM && OF
> +	select DRM_MIPI_DBI
> +	help
> +	  MIPI DBI bus support for Type A and Type B parallel interfaces.
> +
>  config DRM_MIPI_DSI
>  	bool
>  	depends on DRM

[ ... ]

> diff --git a/drivers/gpu/drm/drm_mipi_dbi_bus.c b/drivers/gpu/drm/drm_mip=
i_dbi_bus.c
> new file mode 100644
> index 0000000000000..d6361bb48261b
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_mipi_dbi_bus.c
> @@ -0,0 +1,272 @@

[ ... ]

> +	dbidev->dev.bus =3D &mipi_dbi_bus_type;
> +	dbidev->dev.release =3D mipi_dbi_device_release;

[ ... ]

> +static void __exit mipi_dbi_bus_exit(void)
> +{
> +	bus_unregister(&mipi_dbi_bus_type);
> +}
> +module_exit(mipi_dbi_bus_exit);

[Severity: Medium]
Can unloading drm_mipi_dbi_bus.ko cause a use-after-free in
mipi_dbi_device_release()?

CONFIG_DRM_MIPI_DBI_BUS is tristate with module_exit(), but
devm_mipi_dbi_device_register() sets dbidev->dev.bus and
dbidev->dev.release without pinning the module for the lifetime of
dbidev->dev, and bus_unregister() does not wait for device_release().

If an external reference to &dbidev->dev outlives host and panel unload,
such as a drm_panel_add_follower() consumer holding
get_device(panel->dev), rmmod frees the module text and rodata.  When
that reference later drops, device_release() jumps into freed text.

Making CONFIG_DRM_MIPI_DBI_BUS bool (like CONFIG_DRM_MIPI_DSI) or
removing module_exit() would prevent unloading the bus module while
devices may still be pending release.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D1
