Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611864;
	b=IQQpXeBmf+vXlSqHpZVGhlbk95ETqwF1WIQ3i9I9e5zpgO2K+XQ1nn6OmKJZKPf7CluU
	 EH2o1aJTQXT32+9XQD4yYk3UtZSStFzvC69dUar5YaRJ71XbV0C0FoY1o8N+GROI6P1js
	 U5SUp1Fb5kWmd29UZeckz7J5d4Vi1xSDSGhzE3xQu8yJN/46v12tLFzcmJ7yhD8JX8Q0m
	 pajqTMf4Wfr+MHdi+m4YDiu8ZoO65JhQxVZk9QXdlUdURgq8h/LbmYAZoSw2LcIaEkYip
	 WbuFQ91BGXyDBg53zUgtjQ5cXHSEAbXfb9g+vrVg3e9VHeExOEfX5fann/YpwPaEPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dXGJGnfx6DSngk+0y3z+mxk5VkM4T0U3Y+epVJBiwHU=;
	b=Ita5AZekehAWm4GOIQgKc5KMyxNwGc3QUwan6RAuffwsBZt6DyD0NyJ5yUTr04D47KBx
	 FZmLVsO/X+aOypWcojWhWBAN+noe1KU6e8ilAGhfxdHCoy97JOdvUYEIh+HCapwimy/DB
	 JdbNWUpgYWCpN0rhYZRMKg95xOIWoUbw+f2TywQ40ZiEfUGs3uBKG65wY+xeAW5bZnAvR
	 djaTCZP7dgDxaAv4HhJnvNAodX/SRADAG6/D/LExlgP00Xa1EAialkur5S+34ZOcurTps
	 zY1LWLKfQTEhBKTt7hyWOzkm+AteN2/ujmIkZ6OpoQ+tF3valzPX4Iqq8loAlgrR0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acxnJfeY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6210F606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acxnJfeY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9702E1F00936;
	Mon,  7 Dec 2026 02:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611863;
	bh=dXGJGnfx6DSngk+0y3z+mxk5VkM4T0U3Y+epVJBiwHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=acxnJfeYMmwwC93DpwY/nb+f7bTmfGdM+qJo3GfI6pwlOkI29kQooIDdH/IGkU0bn
	 ESshkqiBEiSztB16XXnVM1hCiW/NJAR2CprWn/CGy5VFQih4Ug6xPXFdhHNPIbBS8T
	 YWuunoH/IauMohu61wmP4iBhmjHOEjQkGCH5Fo0XD0SGMr8sFlM6nOzhCsDamkN/p0
	 NhGIiF5rZ9PvvQZVPhXYZqW4klWT2L0NosOEFY7Uzc46wbEzAtWy54XOT6KB2VhIqy
	 1I+Eedvu9SyeW2mPvYHIckIfK/F4P/CoL02aJme3fC//i/qB9MGUijqp/satUadlpP
	 ETFWXbSToqzgA==
Message-ID: <sashiko-outbox-253140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v10 2/2] phy: cix: add Sky1 USB/DP combo PHY
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207022411.1118675-3-gary.yang@cixtech.com>
References: <20261207022411.1118675-1-gary.yang@cixtech.com>
 <20261207022411.1118675-3-gary.yang@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:51:03 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] phy: cix: udphy_dp_phy_power_off() error wedges dp_phy
  power_count
- [Medium] phy: cix: failed deferred 4-lane DP power-on leaves PHY
  powered
- [Medium] phy: cix: UAF on unbind/probe unwind while Type-C/PHY
  consumers stay bound
- [Low] phy: cix: duplicate common and PLL register entries across mode
  tables
--

commit 4d9a9383c614831e874fa8ac78ad1abba52c0354
Author: Gary Yang <gary.yang@cixtech.com>

phy: cix: add Sky1 USB/DP combo PHY driver

This commit adds a driver for the CIX Sky1 USB/DP combo PHY, exposing
separate USB3 and DisplayPort PHYs along with Type-C orientation switch and
mux support.

> diff --git a/drivers/phy/cix/phy-cix-usbdp.c b/drivers/phy/cix/phy-cix-us=
bdp.c
> new file mode 100644
> index 0000000000000..47cf3a432fcc4
> --- /dev/null
> +++ b/drivers/phy/cix/phy-cix-usbdp.c
> @@ -0,0 +1,1850 @@

[ ... ]

> +static const struct reg_sequence sky1_udphy_usbdp_conf_normal[] =3D {
> +	{CMN_SSM_BIAS_TMR,              0x0018},
> +	{CMN_PLLSM0_PLLPRE_TMR,         0x0030},
> +	{CMN_PLLSM0_PLLLOCK_TMR,        0x00f0},
> +	{CMN_PLLSM1_PLLPRE_TMR,         0x0030},

[Severity: Low]
This isn't a bug, but sky1_udphy_usbdp_conf_normal[], sky1_udphy_dp_conf[],
and sky1_udphy_usbdp_conf_flip[] repeat 87 identical common timer, PLL0/PLL=
1,
PIPE, and PMA register entries verbatim, and expand identical per-lane writ=
es
four times despite PHY_LANE_STRIDE being defined.

Factoring out a shared common table with smaller mode/orientation deltas (or
using a per-lane helper like drivers/phy/cix/phy-cix-dp.c does with
struct cix_dp_reg) would remove substantial duplication and reduce the risk
of the tables drifting out of sync.

[ ... ]

> +	if (udphy->dp_powered && (udphy->next_mode & UDPHY_MODE_DP) &&
> +	    !(udphy->cur_mode & UDPHY_MODE_DP)) {
> +		ret =3D udphy_dp_phy_power_on_locked(udphy);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	/*
> +	 * A previous 4-lane DP configuration may have powered the PHY down
> +	 * while the USB3 controller still holds it initialized. Power it back
> +	 * up as soon as any mux event asks for USB again.
> +	 */
> +	ret =3D udphy_restore_usb(udphy);
> +	if (ret)
> +		return ret;
> +
> +	return udphy_sync_mode(udphy);

[Severity: Medium]
Can a failed deferred 4-lane DP power-on here leave the PHY powered with
UDPHY_MODE_USB set after the 4-lane DP table has disconnected USB3?

If USB3 is active in USB-only mode when DP sets dp_powered, a 4-lane mux
event calls udphy_dp_phy_power_on_locked() -> sky1_udphy_reinit().  If
sky1_udphy_wait_common_ready() times out after writing sky1_udphy_dp_conf,
returning early leaves UDPHY_MODE_USB set and skips udphy_sync_mode().

When DP later calls udphy_dp_phy_power_off(), it clears dp_powered and
returns 0 early since UDPHY_MODE_DP is unset, leaving apb_clk enabled with
cur_mode =3D=3D UDPHY_MODE_USB while next_mode is UDPHY_MODE_DP.  Calling
udphy_sync_mode() on that early return would power the PHY down.

[ ... ]

> +static int udphy_dp_phy_power_off(struct phy *phy)
> +{
> +	struct cix_udphy *udphy =3D phy_get_drvdata(phy);
> +
> +	guard(mutex)(&udphy->mutex);
> +
> +	udphy->dp_powered =3D false;
> +
> +	if (!(udphy->cur_mode & UDPHY_MODE_DP))
> +		return 0;
> +
> +	udphy->cur_mode &=3D ~UDPHY_MODE_DP;
> +	phy_set_bus_width(phy, 0);
> +
> +	if (udphy->cur_mode !=3D UDPHY_MODE_NONE)
> +		return udphy_sync_mode(udphy);
> +
> +	/*
> +	 * The DP PHY was the last user, but the USB3 controller may still hold
> +	 * the PHY initialized. The PHY is still powered here, so account the
> +	 * USB mode again and only apply a deferred reprogramming instead of
> +	 * running the power-on sequence a second time.
> +	 */
> +	if (udphy->u3_initialized && (udphy->next_mode & UDPHY_MODE_USB)) {
> +		udphy->cur_mode |=3D UDPHY_MODE_USB;
> +		return udphy_sync_mode(udphy);
> +	}
> +
> +	return cix_usbdp_phy_power_off(udphy);
> +}

[Severity: Medium]
Will returning an error from udphy_sync_mode() here wedge
dp_phy->power_count and permanently disable DisplayPort on this port?

dp_powered, UDPHY_MODE_DP, and the bus width are already cleared before
udphy_sync_mode() runs.  If needs_reinit is set (for example after a plug
flip while DP was active), udphy_sync_mode() calls sky1_udphy_reinit(),
which can return -ETIMEDOUT from sky1_udphy_wait_common_ready().

In drivers/phy/phy-core.c, phy_power_off() aborts on a negative return
without decrementing phy->power_count, calling phy_pm_runtime_put(), or
disabling phy->pwr.  DP bridge callers such as dw_dp_link_disable() ignore
the return value, so power_count stays stuck at 1.

Subsequent phy_power_on() calls then skip udphy_dp_phy_power_on(), leaving
DisplayPort unusable until unbind or reboot.  Since DP has already released
the lanes and udphy_sync_mode() logs the error while keeping needs_reinit
set, returning 0 here avoids wedging dp_phy.

[ ... ]

> +static void cix_udphy_exit_action(void *data)
> +{
> +	struct cix_udphy *udphy =3D data;
> +
> +	guard(mutex)(&udphy->mutex);
> +
> +	if (udphy->cur_mode !=3D UDPHY_MODE_NONE)
> +		udphy->cfg->udphy_exit(udphy);
> +}

[ ... ]

> +	ret =3D devm_add_action_or_reset(dev, cix_udphy_exit_action, udphy);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to add power-down action\n");
> +
> +	/*
> +	 * Register with the Type-C class before publishing the PHY provider.
> +	 * The switch and mux callbacks only need the PHYs created above, and
> +	 * a consumer can obtain a PHY as soon as the provider is published, so
> +	 * nothing that can fail may follow the publication.
> +	 */
> +	if (device_property_present(dev, "orientation-switch")) {
> +		ret =3D udphy_setup_orien_switch(udphy);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D devm_add_action_or_reset(dev,
> +					       udphy_orien_switch_unregister,
> +					       udphy);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	if (device_property_present(dev, "mode-switch")) {
> +		ret =3D udphy_setup_typec_mux(udphy);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D devm_add_action_or_reset(dev, udphy_typec_mux_unregister,
> +					       udphy);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	phy_provider =3D devm_of_phy_provider_register(dev, cix_udphy_phy_xlate=
);
> +	if (IS_ERR(phy_provider))
> +		return dev_err_probe(dev, PTR_ERR(phy_provider),
> +				     "failed to register PHY provider\n");
> +
> +	return 0;
> +}

[ ... ]

> +static struct platform_driver cix_udphy_driver =3D {
> +	.probe		=3D cix_udphy_probe,
> +	.driver		=3D {
> +		.name	=3D "cix-usbdp-phy",
> +		.of_match_table =3D cix_udphy_dt_match,
> +	},
> +};

[Severity: Medium]
Can unbinding cix-usbdp-phy via sysfs cause a use-after-free on udphy
while Type-C and PHY consumers are still bound?

Unregistering the switch, mux, and PHY provider before
cix_udphy_exit_action() does not stop existing holders from calling into
the driver: typec_{switch,mux}_unregister() only call device_unregister(),
and phy_destroy() leaves existing struct phy handles usable.

Because the OF graph links form cycles, fw_devlink drops them after
consumers bind, while phy_get() only adds a stateless link and
fwnode_typec_{switch,mux}_get() add none.  With suppress_bind_attrs unset,
sysfs unbind frees udphy without unbinding consumers:

CPU0 (sysfs unbind)               CPU1 (Type-C consumer)
device_driver_detach()
  devres_release_all()
    typec_mux_unregister()
    cix_udphy_exit_action()
    devm_mutex_release()
    kfree(udphy)
                                  typec_mux_set()
                                    usbdp_typec_mux_set()
                                      guard(mutex)(&udphy->mutex)
                                        <-- use-after-free

The next Type-C event or PHY call then locks the freed udphy->mutex and
accesses the unmapped udphy->base, and typec_{switch,mux}_put()
dereference NULL dev->parent->driver->owner after unbind clears
dev->driver.  Setting .suppress_bind_attrs =3D true prevents sysfs unbind.

In addition, cix_udphy_exit_action() disables apb_clk without clearing
udphy->cur_mode, letting a racing callback before kfree(udphy) touch
unclocked registers.  Similarly, cix_udphy_probe() publishes udphy->sw and
udphy->mux before later fallible calls like devm_of_phy_provider_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207022411.1118=
675-1-gary.yang@cixtech.com?part=3D2
