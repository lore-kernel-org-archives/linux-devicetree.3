Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101211;
	b=IqaUHDYACdAbPa0KGyCAkKYEDo7xc6LloP9WMT8IbUTxVz/6D1+TvV5rMwxcsgEmda+v
	 dHxbkhcobaJhaA6mopWi4s0+D8cEvsVzHjYyln/TvUIcu1b7hlrJO4d4SafSjXI4G6E/7
	 Wvblhf9MlXoAWvDOtwqzy3TH0WzD+jl1xQRhsJldCA8l7uxV9cEKtOtIN6HLkZIXb/2CM
	 F2ewwV+wgDkXlgjub2wRY4PKMBdMUJ/40MpnQqiVcsY/6Q4podRMzoQqUIMJ44++fAfb2
	 +hMV4JnGIXOT2ZjB9MGGP6De/eIVNz7FRnlkjVycfvn5J2F2PHA7ZG/K+l0IYUF02nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DjKLhbjrH4Qs3tUjiZPcbNOtCgmjyK4fzVWmEB5HFmA=;
	b=SHCRRs07JqMcLIHe3ABtHdmIgDSjDMUGqG7mLaDX3z5SOpFN1xKmYJRWnYZU+b5XYN6W
	 hXu21apvwact79PvScnfHbKOTH43bwLxVBeA2tcj2ksOSbbOm8V2guOgExnR08JYYTIB2
	 0zwGoX48mH3Unn0BbffvWhdVkfpuB/91wxT+Vghk8WQzHrxJq45hLaoVUxMyzKG41J/WC
	 VHGQ6GF/gchPucsXjtvSPdJkgzNWib8SXVv4RNvz9sC+FYyaK8oLPt6Zarl963OPdVeiW
	 DFoPiAUHGBa3jat2WGL25kpaXO2DbvsjGNuVo9/f2SHz2vBdLxd402DG4Xe2CBX7opQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr2lOHZf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FDB606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr2lOHZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091951F00936;
	Sat, 12 Dec 2026 18:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101211;
	bh=DjKLhbjrH4Qs3tUjiZPcbNOtCgmjyK4fzVWmEB5HFmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fr2lOHZfOdZd3wTzbS3A1Kdjri07JzxxWS5uLcQgFSD/ATfRR+ET1GjJFv9msvub5
	 RGYhycTPHamQoQKSrT8Oj9O9ph7/R4HyjbiaOHAh1GPq2jxHuvFxd408JvDb5ZFSFD
	 Sa0zBS2kmlkiMjdny/KRpSpo79nO4dTHqM9ijX7ixF+zAMYMuvQXd1PzMNpu/X7IYZ
	 u02i5UmQ4+NTBMJ3RAtIcnNwTGQeIR7knf8+0VdmOO0/hnHkmdxXrOjlMyUoxMmOC+
	 wcuLI5e+MpgAie7cejvyg5GTILWPjix0SIjG3Cu6lHLbMc/N77SlWVvvypMHBTsdCL
	 X5scl3ieaG4xg==
Message-ID: <sashiko-outbox-265916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 15/23] drm/rockchip: dw_dp: Add runtime PM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-15-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-15-0570a9844237@collabora.com>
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
Date: Sat, 12 Dec 2026 18:46:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/rockchip: double pm_runtime_disable() via dw_dp_probe()
  devm teardown
- [Medium] drm/rockchip: dw_dp runtime resume stalls 200 ms polling
  HPD_HOT_PLUG
- [Medium] drm/rockchip: unlocked dp->usbc_hpd race on dw_dp runtime
  resume
--

commit 01b3c877a5f6e56928b4eca8be359fd7e9fe3317
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/rockchip: dw_dp: Add runtime PM support

This commit enables runtime PM with a 500 ms autosuspend delay in the
Rockchip Synopsys DesignWare DisplayPort driver and wires up the
runtime_suspend and runtime_resume callbacks.

> diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/=
rockchip/dw_dp-rockchip.c
> index a1e95108b598e..070d2a92e6c51 100644
> --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c

[ ... ]

> @@ -240,6 +241,7 @@ static int dw_dp_rockchip_probe(struct platform_devic=
e *pdev)
>  	if (IS_ERR(dp->vo_grf))
>  		return PTR_ERR(dp->vo_grf);
> =20
> +	plat_data->autosuspend_delay =3D 500;
>  	plat_data->max_link_rate =3D plat_data_const->max_link_rate;
>  	plat_data->pixel_mode =3D plat_data_const->pixel_mode;
>  	plat_data->hpd_sw_sel =3D dw_dp_rockchip_hpd_sw_sel;

[Severity: Medium]
Does enabling autosuspend here cause a double pm_runtime_disable() on driver
removal or probe failure?

Setting plat_data->autosuspend_delay > 0 activates the runtime PM setup in
dw_dp_probe(), which calls devm_pm_runtime_enable() and then registers
dw_dp_force_suspend() via devm_add_action_or_reset():

drivers/gpu/drm/bridge/synopsys/dw-dp.c:dw_dp_probe() {
    ...
	if (dp->plat_data.autosuspend_delay > 0) {
		pm_runtime_use_autosuspend(dev);
		pm_runtime_set_autosuspend_delay(dev, dp->plat_data.autosuspend_delay);
		ret =3D devm_pm_runtime_enable(dev);
		if (ret)
			return ret;

		ret =3D devm_add_action_or_reset(dev, dw_dp_force_suspend, dp);
		if (ret)
			return ret;
	}
    ...
}

On module unload, sysfs unbind, or a late probe error, devres unwinds in
reverse order: dw_dp_force_suspend() calls pm_runtime_force_suspend(), which
calls pm_runtime_disable() and leaves runtime PM disabled, and then
pm_runtime_disable_action() calls pm_runtime_disable() a second time,
incrementing dev->power.disable_depth from 0 to 2.

Because pm_runtime_reinit() does not reset disable_depth, a subsequent
re-probe only decrements it from 2 to 1, leaving runtime PM permanently
disabled for the device until reboot.

[ ... ]

> +static int dw_dp_rockchip_runtime_resume(struct device *dev)
> +{
> +	struct rockchip_dw_dp *dp =3D dev_get_drvdata(dev);
> +
> +	return dw_dp_runtime_resume(dp->base);
> +}

[Severity: Medium]
Can dw_dp_runtime_resume() stall for 200 ms on every wake of a suspended
USB-C DisplayPort controller?

With autosuspend active, an idle USB-C DP controller suspends after 500 ms.
On resume, dw_dp_runtime_resume() unconditionally polls DW_DP_HPD_STATUS for
HPD_HOT_PLUG with a 200 ms timeout:

drivers/gpu/drm/bridge/synopsys/dw-dp.c:dw_dp_runtime_resume() {
    ...
	/* Wait for controller HPD debounce */
	regmap_read_poll_timeout(dp->regmap, DW_DP_HPD_STATUS, value,
				 FIELD_GET(HPD_HOT_PLUG, value), 1000, 200000);
	regmap_write(dp->regmap, DW_DP_HPD_STATUS, HPD_HOT_PLUG);
    ...
}

When a USB-C DP port is unplugged (!dp->usbc_hpd), hpd_sw_cfg() drives HPD
low so HPD_HOT_PLUG never asserts.  Because dw_dp_bridge_detect() still
wakes the controller via PM_RUNTIME_ACQUIRE_AUTOSUSPEND(), every
DRM_IOCTL_MODE_GETCONNECTOR probe or sibling HPD event in
drm_helper_hpd_irq_event() stalls for 200 ms per suspended port while
holding dev->mode_config.mutex and dev->mode_config.connection_mutex.

Even when a port is connected, dp0 and dp1 share RK3588_PD_VO0 (and dp
shares RK3576_PD_VO1) with other devices; if the power domain stays powered
across suspend, HPD remains high without generating a new rising edge and
hits the same 200 ms timeout.

[Severity: Medium]
Does dynamic runtime resume introduce an unlocked data race on dp->usbc_hpd
with dw_dp_bridge_oob_notify()?

CPU0                              CPU1
dw_dp_bridge_detect()
  PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
    dw_dp_rockchip_runtime_resume()
      dw_dp_runtime_resume()
                                  dw_dp_bridge_oob_notify()
                                    dp->usbc_hpd =3D hpd_high;
        hpd_sw_cfg(..., dp->usbc_hpd);  <-- data race

Neither dw_dp_bridge_oob_notify() nor dw_dp_runtime_resume() holds a lock
around dp->usbc_hpd, and the PM core drops dev->power.lock before calling
the runtime resume callback.

In addition, dw_dp_bridge_oob_notify() does not serialize updating
dp->usbc_hpd with calling hpd_sw_cfg(), so overlapping OOB notifications
(such as dp_altmode_vdm() racing with dp_altmode_remove()) can write a stale
value to ROCKCHIP_VO_GRF_DP_SINK_HPD_CFG and leave HPD inverted.  Any lock
added to protect dp->usbc_hpd and hpd_sw_cfg() must not be held across
PM_RUNTIME_ACQUIRE_AUTOSUSPEND(), or it would deadlock with
dw_dp_runtime_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D15
