Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594612;
	b=hiwrK9X4RBWTC2sLg/f9IPOI191r/IXMKI/IxV+gcxOO7VbH3029jCIWDQ3ZKt6ORi8T
	 WBjB4fmvvxV2EcuZKBtmEAGwwK9lLntXk1HBQ+ZbmqWxOE+NFcrDm79fPfm067x3AAV/9
	 WJOaHb1IuWgUvoJk06LDLRV4bdA9wltlPxQkK3GWyQsYQwBQtPv771nDjfoc8BkbzSZtI
	 bh3d345NGJEQYjOwvS4xbxlq/EZehC0O0FelCA2D1YJRG/GJqWOFuMaf0k1dayDMpY0r2
	 eaN5UYnhbfvD7s0NbsVJmVpmULr5NGGQC2pGfgEuT0LTku5JI/AAN7+sIixjaHmWxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HrbHVcHC4HFJEUyWgN2P9gDFP4hRTrnx7TDOwvVWjx0=;
	b=x0b7RArTiPAIx3HUYHgF8w3OUIYU1cDuIIPFpAthJg/Io8abwupTNnLoX+velblaRTZF
	 UbGcuHLuZtEvX+jmEUhk2umo0crJBDFgETXXjpS3JNofwGnVq2CU4k0Mov19uHT91B5XJ
	 PEi5RUcQBWCRMp32d6zwRrZ4pne0jLdtt1ivjKoayqNHlAmFfbaGpqIKyPE5JCOw2SYlO
	 E3+AEnNC2WW+KFHuysYJSuH/h927m0/AFibBArhtkaDy9rh9zPC3yZR1wwPmy7GWoDgHA
	 ueKQbfJ5KxmixNQ0G/zg2c5pgfcq+HLlAA59JLZLaeilx+i8vjw970nIn6qAEkIF4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL4MfzMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5A0606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL4MfzMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF251F000D9;
	Fri, 18 Dec 2026 11:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594612;
	bh=HrbHVcHC4HFJEUyWgN2P9gDFP4hRTrnx7TDOwvVWjx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lL4MfzMfW8QrszxcZt9qo+0P+5Uwu27lNYmETIv4p0k7IF4EOGW4iZpmk6T8JYf+o
	 jdxNxBkLOy8HwvDvE5P7FxO8PWNeNyil2RsdT3EXix7pXukF6Mk/pCMJWp+ecGqoyS
	 QzIYi06V3GDUXWWsauRjj3vVv3OVKZVZIXgopaOkD3/sav8W9mJlx1Uzo/Hs1dC/4W
	 Cc2i4nStfq57htnoKlUTVvUYg9GZQoTfX+maZvC0apY2wHVWpWSE5Jacy8CS/uj5EU
	 Usl2mE+yTrmhU/0CVQrYG76DDEKWytO5YTy1Ttaem/LO8czte+vEKeYgQ6iiMKClfq
	 O4ZJ1WWkxjpxQ==
Message-ID: <sashiko-outbox-277512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/13] drm: renesas: rz-du: Support several DU
 instances in one DRM device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <47136b78a9a94a0b68af12553ae8cdec9732a177.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <47136b78a9a94a0b68af12553ae8cdec9732a177.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 11:50:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm: renesas: rz-du: missing PM and shutdown device links for
  component DUs
- [Medium] drm: renesas: rz-du: UAF racing rzg2l_du_shutdown() with
  slave unbind
- [Medium] drm/renesas/rz-du: UAF via TOCTOU in
  rzg2l_du_instance_remove()
- [Medium] drm/renesas/rz-du: overbroad encoder possible_clones across
  disjoint CRTCs
--

commit ddb3d4d07aab6e65d87718978a5f09967acb4f1e
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Support several DU instances in one DRM device

This commit adds the RZG2L_DU_FEATURE_COMPONENT flag and uses the component
framework so multiple DU instances can share a single DRM device, with the
first available DU instance acting as the master.

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_drv.c
> index 1cc1fc9d0bec3..68f30aaf2f35a 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c

[ ... ]

> @@ -178,9 +182,28 @@ static int rzg2l_du_instance_init(struct device *dev=
, struct drm_device *ddev)
>  	if (IS_ERR(rcdu->mmio))
>  		return PTR_ERR(rcdu->mmio);
> =20
> -	return rzg2l_du_modeset_init_du(rcdu);
> +	rcdu->index =3D ddev->mode_config.num_crtc;
> +
> +	ret =3D rzg2l_du_modeset_init_du(rcdu);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (WARN_ON(drm_crtc_index(&rcdu->crtcs[0].crtc) !=3D rcdu->index))
> +		return -EINVAL;
> +
> +	return 0;
>  }

[Severity: Medium]
Does rzg2l_du_modeset_init_finish() now advertise invalid possible_clones
masks when multiple DU instances share a DRM device?

drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c:rzg2l_du_modeset_init_finish()=
 {
	...
		encoder->possible_crtcs |=3D route->possible_outputs << rcdu->index;
		encoder->possible_clones =3D (1 << num_encoders) - 1;
	...
}

With distinct rcdu->index values per DU instance, encoders belonging to
different DU instances have disjoint possible_crtcs masks, yet every encoder
still gets all encoder bits set in possible_clones.  This violates the DRM
encoder contract and tells userspace KMS clients that encoders sharing no
CRTC can clone a CRTC together, causing cloned modesets to fail with -EINVA=
L.
Restricting possible_clones to encoders with overlapping possible_crtcs wou=
ld
avoid this.

> +static int rzg2l_du_instance_bind(struct device *dev, struct device *mas=
ter,
> +				  void *data)
> +{
> +	return rzg2l_du_instance_init(dev, data);
> +}

[Severity: High]
Can system suspend, resume, and shutdown run out of order for component DU
pipelines because no device link makes master a consumer of dev?

Only the master DU sets its drvdata to ddev, so rzg2l_du_pm_suspend(),
rzg2l_du_pm_resume(), and rzg2l_du_shutdown() are no-ops on component DU
devices and the master drives PM and shutdown for all CRTCs and VSPs.  The
component framework does not create device links between master and compone=
nt
devices, and rzg2l_du_vsp_init() still passes rcdu->dev instead of
rcdu->ddev->dev to device_link_add().

If a component DU's VSP suspends before the master DU, vsp1_pm_suspend()
force-suspends it and asserts reset while the secondary CRTC is still activ=
e,
causing the master's subsequent drm_mode_config_helper_suspend() to write V=
SP
MMIO registers in reset.  If the master resumes before the VSP,
vsp1_du_enable() fails with -EACCES, which void rzg2l_du_vsp_enable()
ignores, leaving the secondary CRTC non-functional after resume.

Adding a stateless device link with master as consumer of dev in
rzg2l_du_instance_bind() (and deleting it on unbind) would enforce the
required PM and shutdown ordering.

[ ... ]

> @@ -243,13 +274,106 @@ static int rzg2l_du_drm_init(struct device *dev)
>  	return ret;
>  }
> =20
> -static void rzg2l_du_drm_fini(struct device *dev)
> +static void rzg2l_du_drm_fini(struct device *dev, bool has_components)
>  {
>  	struct drm_device *ddev =3D dev_get_drvdata(dev);
> =20
>  	drm_dev_unregister(ddev);
>  	drm_atomic_helper_shutdown(ddev);
>  	drm_kms_helper_poll_fini(ddev);
> +
> +	if (has_components)
> +		component_unbind_all(dev, ddev);
> +
> +	dev_set_drvdata(dev, NULL);
>  }

[Severity: Medium]
Can rzg2l_du_shutdown() on the master DU race with unbinding a component DU
and hit a use-after-free on ddev?

Previously rzg2l_du_drm_fini() only ran from rzg2l_du_remove(master) under
device_lock(master), serializing it against device_shutdown().  When a
component DU is unbound via sysfs, component_del() invokes
rzg2l_du_master_unbind() under device_lock(slave) and component_mutex witho=
ut
holding device_lock(master):

CPU0                              CPU1
device_shutdown(master)           unbind_store(slave)
  device_lock(master)               device_lock(slave)
  rzg2l_du_shutdown(master)         rzg2l_du_remove(slave)
    ddev =3D platform_get_drvdata()     component_del(slave, ...)
                                        lock(&component_mutex)
                                        take_down_aggregate_device()
                                          rzg2l_du_master_unbind(master)
                                            rzg2l_du_drm_fini(master, true)
                                              component_unbind_all(...)
                                              dev_set_drvdata(master, NULL)
                                          devres_release_group(master, ...)
                                            drm_dev_put(ddev) /* frees */
    drm_atomic_helper_shutdown(ddev)
      <-- use-after-free

Because platform_get_drvdata() does not pin ddev and takes no lock shared
with component_del(), CPU0 can call drm_atomic_helper_shutdown() on a freed
drm_device (or after component_unbind_all() has released the component's
devres resources).  Note that rzg2l_du_master_unbind() cannot take
device_lock(master) under component_mutex without creating an ABBA deadlock
against rzg2l_du_remove(master), so a dedicated lock protecting drvdata and
teardown/shutdown (or taking a drm_device reference under such a lock) is
needed.

[ ... ]

> +static void rzg2l_du_instance_remove(struct device *dev)
> +{
> +	const struct rzg2l_du_device_info *info =3D of_device_get_match_data(de=
v);
> +
> +	if (info->features & RZG2L_DU_FEATURE_COMPONENT) {
> +		if (!rzg2l_du_is_master(dev, NULL)) {
> +			component_del(dev, &rzg2l_du_instance_ops);
> +			return;
> +		}
> +
> +		component_master_del(dev, &rzg2l_du_master_ops);
> +	}
> +
> +	if (dev_get_drvdata(dev))
> +		rzg2l_du_drm_fini(dev, false);
>  }

[Severity: Medium]
Can recomputing rzg2l_du_is_master() from live DT state here skip master
teardown and cause a use-after-free when a DT node is removed dynamically?

Under CONFIG_OF_DYNAMIC, __of_changeset_apply() marks a node disabled or
detaches it before of_platform_notify() destroys the platform device and
calls rzg2l_du_remove().  When rzg2l_du_instance_remove() then calls
rzg2l_du_is_master(dev, NULL), for_each_available_child_of_node_scoped() no
longer finds dev->of_node as the first available matching child and returns
false.

The master then takes the component branch, hitting WARN_ON(!component) in
component_del() and returning without calling component_master_del() or
rzg2l_du_drm_fini().  Subsequent devres teardown frees the devm-allocated
component_match and drops the drm_device reference while the DRM device is
still registered and the aggregate_device stays on the global list.
Recording the probe-time role in per-device state instead of re-querying DT
on remove would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797591758.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D11
