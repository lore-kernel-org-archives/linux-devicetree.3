Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028609;
	b=twwKOEzuGj7/5Mnrn/hMix4RwKohzjxV+PpeX+JZbpzIyMjuGB78CxUFw0KikahXzfrk
	 pgUXXMIkDwTQZBSyXXR+rvRvNIo5zXcZ5exsbzA/ltUPPE4Ar8E9bND9IKA04K+xgKNR7
	 WXgF3IpefEEyyCSsv+f1983toegW+mdCehp7mOktzyWfZ2K9uSCtLcJS3TXHF2BTuqONN
	 N3A393hJ9e4kDycl8ljDSqoi+XfN1t7Ltev4A9/c/JKZhRiIOUR6nu5T6K7c9fh7JfaOP
	 ooJN7sBXEf7zKN0NPn65AXkJLX1BbeovGSVZx+JTzszx71MTRgXayR9b98m43e6mZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PYLHBALDxvJvmRYwBQYA9PucBWJXOdz4iTLb5RUmX+Y=;
	b=BnFXOj72zXM0K7MKIYafsx1//RtRHn7yULbmsaqCMUnrNvA8iNnpaShT061vndEL5+ja
	 9AGJggBZd3rUMfkwgv6xde5NT8ZgWUhVU6GqNE7JsSXXOJqZyw3UclPKynan6gTVR3qCy
	 1aNcXkG1s6yfk2ZwnsLurbxBsDO6fn0n59p8elwTUiTBljLlgnXmt8VKV976f+ygpPke0
	 VxJTtBSGs83FwNhil6MH9GKbSip2miyEarFLwVYjLbJu5Ao6P9auVtGyNOQktBmaTWBG3
	 0vPKH7rDyQEiBrp/UQ+HYr3l6lCQnwe/8XUO4AKvTwyJah32rn1/jmoIthTo/yx4q+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5AHIngR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5DE606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5AHIngR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75FB1F000D9;
	Wed, 23 Dec 2026 12:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028609;
	bh=PYLHBALDxvJvmRYwBQYA9PucBWJXOdz4iTLb5RUmX+Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b5AHIngRRcnnEmJdPHfy2r4E40aVvn4oioiJx9XuyA7VK1OKil955Z8MTwHP5IjJ7
	 MKOASmseMK0Z0y0KU0DZJQ67hY0AggQTl8aq1HKG/AMsaMdpyRsfOGz7w/BdfrtqCJ
	 jIkMczFaAWW7vrB0KRbJ9amoxAW5E1H/1fiBRgsXBXglKJakhmsNgiCcGV9eyz/K/W
	 eSQd9ALTySiM92JSVNGETZxVkk22PqAs/QQcZmg74nnG5uuEh/bnw55vpjHz46aV85
	 3BX3z7s0mqiqVuTz1tNWllkuMB61yZZAwaTdzzRLiXBMEaJFMmV8vyeOivv+CymaxQ
	 ZLcT8Hg1bLOtQ==
Message-ID: <sashiko-outbox-286078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/13] drm: renesas: rz-du: Support several DU
 instances in one DRM device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <b49d7ced26c2fface55bd2da6c731d0f8ae883ea.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <b49d7ced26c2fface55bd2da6c731d0f8ae883ea.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 12:23:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm: renesas: rz-du: UAF via open DRM fds after unbind in
  rzg2l_du_drm_fini()
- [Medium] drm/renesas/rz-du: UAF via live DT role check in
  rzg2l_du_instance_remove()
- [Medium] drm: renesas: rz-du: UAF racing rzg2l_du_shutdown() with
  component DU unbind
- [Low] drm/renesas/rz-du: overbroad possible_clones across disjoint
  CRTCs
--

commit 213b6892033da1a6140d2dbf8d2b98997f71bf6b
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Support several DU instances in one DRM device

This commit adds an RZG2L_DU_FEATURE_COMPONENT flag so multiple DU
instances can share a single DRM device via the component framework,
with the first available DU instance acting as the master.  It also
assigns each instance a CRTC index offset and links VSP devices to the
DRM device.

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

[Severity: Low]
Now that multiple DU instances can share one DRM device with distinct CRTC
indices, should rzg2l_du_modeset_init_finish() still set
encoder->possible_clones to all encoders?

drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c:rzg2l_du_modeset_init_finish()=
 {
    ...
	encoder->possible_crtcs |=3D route->possible_outputs << rcdu->index;
	encoder->possible_clones =3D (1 << num_encoders) - 1;
    ...
}

When two DU instances expose instance-exclusive outputs on disjoint CRTCs,
this advertises them as mutually cloneable via DRM_IOCTL_MODE_GETENCODER
even though no CRTC can drive both.  Restricting possible_clones to
encoders with overlapping possible_crtcs would match the drm_encoder
contract.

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

[Severity: High]
Can unbinding a DU instance while userspace holds /dev/dri/cardX open
cause a use-after-free on component clocks, reset controls, and MMIO?

rzg2l_du_drm_fini() calls drm_dev_unregister() rather than
drm_dev_unplug(), so open DRM file descriptors can still submit
modesetting ioctls after component_unbind_all() releases the component
devres resources.

Without drm_dev_unplug() and drm_dev_enter()/drm_dev_exit() guards in the
CRTC callbacks, a subsequent atomic commit or close-time teardown enters
rzg2l_du_crtc_get() and dereferences freed clocks and reset controls or
writes unmapped rcdu->mmio.

> +
> +	dev_set_drvdata(dev, NULL);
> +}
> +
> +/* ---------------------------------------------------------------------=
--------
> + * Component master
> + */
> +
> +static int rzg2l_du_master_bind(struct device *dev)
> +{
> +	return rzg2l_du_drm_init(dev, true);
> +}
> +
> +static void rzg2l_du_master_unbind(struct device *dev)
> +{
> +	rzg2l_du_drm_fini(dev, true);
> +}

[Severity: Medium]
Can unbinding a component DU race with rzg2l_du_shutdown() on the master
device and free ddev while drm_atomic_helper_shutdown() is using it?

device_shutdown() holds device_lock(master_dev) when calling
rzg2l_du_shutdown(), which reads platform_get_drvdata(pdev) without
holding component_mutex or taking a drm_dev_get() reference.  Unbinding a
component DU holds only device_lock(comp_dev) and component_mutex:

CPU0                              CPU1
device_shutdown(master)
  device_lock(master)
  rzg2l_du_shutdown(master)
    ddev =3D platform_get_drvdata()
                                  rzg2l_du_remove(comp)
                                    component_del(comp)
                                      take_down_aggregate_device()
                                        rzg2l_du_master_unbind(master)
                                          rzg2l_du_drm_fini(master)
                                        devres_release_group(master)
                                          drm_dev_put(ddev)
                                            kfree(rzgdrm)
    drm_atomic_helper_shutdown(ddev)  <-- use-after-free

Because rzg2l_du_master_unbind() cannot acquire device_lock(master) under
component_mutex without an ABBA deadlock against removing the master
device, a dedicated lock protecting master drvdata and teardown/shutdown
(or pinning ddev under it) is needed.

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
Does re-evaluating rzg2l_du_is_master() at remove time take the wrong
teardown path if DT node availability changes under CONFIG_OF_DYNAMIC?

When a DT overlay is reverted, __of_changeset_revert() marks the master
DU node disabled or detached before of_platform_notify() invokes
rzg2l_du_remove().  for_each_available_child_of_node_scoped() then skips
dev->of_node, so rzg2l_du_is_master() returns false for the master.

Taking the component branch hits WARN_ON(!component) in component_del()
and returns early without calling component_master_del() or
rzg2l_du_drm_fini(), leaving the DRM device registered and
aggregate_device referencing a freed component_match after devres cleanup.

Conversely, removing a remaining component DU after the master node is
disabled makes rzg2l_du_is_master() return true, skipping component_del()
and leaking the component entry on component_list with a dangling dev
pointer.  Recording the role registered at probe time avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D11
