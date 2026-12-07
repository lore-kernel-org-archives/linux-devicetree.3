Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621137;
	b=QpkjVcr6gflE82++pcn0Xlgb6R/Yn87o9BEWw522b3vsU/ewPFuN5sRM9sgivFZbHsNZ
	 YabrrkqvS5Etsz8HaSSX2BwKfqPb2ny/HZGf879Y0KEdSL0vlHMWRMSfIumnkMvYaKq6J
	 a7mjgnBUCJFUrw19k2BePjvMZPwZzDX0Qoevuc6zslvGMmoC0KNcjp0efILKlYH3vKrkf
	 LtcUik+MohiSq62yODbT2wTJZb9nEBnENAlL34RMLOca5pL0wUXgJzrus6Sb7jA6F9pvk
	 04pwuPLFr5+2vCc8CZx0jpOfnqmUnNcVWmLWlzef7gUTtJzNQT3k2F0D+EwZTsU+3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VfS9aXneIJsBAXVSNMQ2epfne0wfe1hleLEGLNxyRiU=;
	b=yeOXiRl6CFSCv/AmM0enBiCVa5ykxfg5/SyB3W7r4i8fdb9xkNR1szw6uh7ntNguIfhe
	 1rZi5zl1qk6JvtAxk2cu7FrDOJWySg9M+/Pe1xchsU4qGxhKrJ1vgXV+aZtwiBF/fSMaE
	 cflbdd51eb61izaijxVcKJEsWDFQ+S3wT/ja7cI/+2281asbqPe52A9mXdIZD/24DzUrE
	 e8+msW0SY1xeco8lK5D9FWdWbdSuNUYV1u00EOVZKX+RdjKhCqumqOGaaVU+KJfmyCgrQ
	 yLOXUoTO0hEfduAvoe4v74ypsOYwPpshRS4KTSNRxNlPTUnJyJmvtzfFQXpqaAS42fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYnJ6Ydy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A554B606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYnJ6Ydy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B8B1F0093B;
	Mon,  7 Dec 2026 05:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621137;
	bh=VfS9aXneIJsBAXVSNMQ2epfne0wfe1hleLEGLNxyRiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYnJ6YdyQUL8R+kfqvzD8yV0H3DMmFQCJW19g3Q7+7oPhM7R60hL/6zUpyVfBkxJ4
	 YwCcMgj4oeqBKMYYZXrcJXrDwUs3BLDQT+/TAjgwlInsBObH442fzGqg/qkT6ZAy4p
	 VzC8+W560ICLBprBP4wQeULtN4uMOlIjropZLvwkOjdCH05PWPoSV+bWJfjWVymzgC
	 Gf8nhpn01MCG+hJuGoXxQENjXM6Ezv3B6kOtrKT+gEUy72ax4rEbfAtgSFoPLcmngN
	 K2hO0plkt6x+5fj/ZNx5dQ9MsK9MFVgIoAmRv2JoclywJf4Fx6UaMrZtw4i9q0ZfK+
	 HoMcNGvtVW8Aw==
Message-ID: <sashiko-outbox-253352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:25:36 +0000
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
- [Medium] drm/msm/hdmi: unbalanced clk and PHY deinit in
  atomic_post_disable()
- [Medium] drm/msm/hdmi: incomplete audio teardown and power_off() order
  on clk error
- [Medium] drm/msm/hdmi: err_clk_prepare skips audio cleanup and
  busy-waits 20ms
- [Medium] drm/msm/hdmi: unlocked PHY/clk setup and error path race with
  HPD
--

commit 86892c34f188ad6af13ebd5d7874064d19bec8f3
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

drm/msm/hdmi: Split PHY init from power up

This commit separates runtime PM power-on from extp_clk preparation in
the MSM HDMI bridge driver and adds init/deinit callbacks to struct
hdmi_phy_cfg so PHY initialization can run before configuring pixel
clocks.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm=
/hdmi/hdmi_bridge.c
> index 49587927e8a56..760d4721b2015 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c

[ ... ]

> @@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struc=
t drm_bridge *bridge,
> =20
>  	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
> =20
> -	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
> +	msm_hdmi_phy_init(phy, hdmi->pixclock);
> +	/*
> +	 * Re-parent clocks and set rates once phy is properly initialized.
> +	 * OTOH, TX DATA on the phy should not be enabled before clocks are
> +	 * configured.
> +	 */
> +	if (msm_hdmi_clk_prepare(bridge))
> +		goto err_clk_prepare;

[Severity: Medium]
Can msm_hdmi_phy_init() and msm_hdmi_clk_prepare() race with
msm_hdmi_hpd_enable() now that they run outside hdmi->state_mutex?

Previously, clk_set_rate() and clk_prepare_enable() on hdmi->extp_clk
ran inside msm_hdmi_power_on() under hdmi->state_mutex.  In a
nonblocking atomic modeset commit, msm_hdmi_bridge_atomic_pre_enable()
executes in commit_work without modeset locks, while
drm_helper_probe_single_connector_modes() -> msm_hdmi_hpd_enable() can
run concurrently:

CPU0                                    CPU1
msm_hdmi_bridge_atomic_pre_enable()
  mutex_lock(&hdmi->state_mutex)
  hdmi->power_on =3D true
  mutex_unlock(&hdmi->state_mutex)
  msm_hdmi_phy_init(phy, ...)
                                        msm_hdmi_hpd_enable()
                                          mutex_lock(&hdmi->state_mutex)
  msm_hdmi_clk_prepare(bridge)
                                          msm_hdmi_phy_reset(hdmi)
                                            <-- PHY/PLL reset mid-setup

Because msm_hdmi_hpd_enable() asserts the PHY and PLL software reset for
100 ms, this can corrupt PHY/PLL configuration during bring-up.

Similarly, if msm_hdmi_hpd_disable() runs in this unlocked window before
msm_hdmi_clk_prepare() fails, it observes hdmi->power_on =3D=3D true and
leaves REG_HDMI_CTRL enabled; err_clk_prepare then clears hdmi->power_on
and drops runtime PM without calling msm_hdmi_set_mode(hdmi,
hdmi->hpd_enabled), leaving REG_HDMI_CTRL enabled.

> +	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>  	msm_hdmi_set_mode(hdmi, true);
> =20
>  	if (hdmi->hdcp_ctrl)
>  		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
> +
> +	return;
> +
> +err_clk_prepare:
> +	msm_hdmi_phy_deinit(phy);
> +	mutex_lock(&hdmi->state_mutex);
> +
> +	if (hdmi->power_on) {
> +		power_off(bridge);
> +		hdmi->power_on =3D false;
> +		msm_hdmi_phy_resource_disable(phy);
> +	}
> +	mutex_unlock(&hdmi->state_mutex);
>  }

[Severity: Medium]
Does err_clk_prepare leave HDMI audio enabled and call power_off()
before clearing hdmi->power_on?

msm_hdmi_audio_update(hdmi) was already called earlier while
hdmi->power_on was true, enabling the audio engine and audio FIFO
interrupts.  Clearing hdmi->power_on =3D false here without calling
msm_hdmi_audio_update(hdmi) also causes the subsequent
msm_hdmi_bridge_atomic_post_disable() to skip audio teardown.

Calling power_off(bridge) before setting hdmi->power_on =3D false also
leaves hdmi->power_on true while runtime PM is dropped, letting
concurrent ALSA callbacks access powered-off registers.  Clearing
hdmi->power_on and calling msm_hdmi_audio_update(hdmi) before
power_off(bridge) would match msm_hdmi_bridge_atomic_post_disable()
after 0499f0576e44 ("drm/msm/hdmi_bridge: Correct poweroff/audio cleanup
order in post_disable").

[Severity: Medium]
Is calling power_off(bridge) here necessary when neither
msm_hdmi_phy_powerup() nor msm_hdmi_set_mode(hdmi, true) has run?

power_off() executes a 20 ms mdelay(16 + 4) busy-wait intended to wait
for a final vblank before calling pm_runtime_put().  Before this patch,
an extp_clk enable failure called pm_runtime_put() directly without
busy-waiting under hdmi->state_mutex or enabling HDMI audio.

[ ... ]

> @@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struc=
t drm_bridge *bridge,
>  	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
> =20
>  	msm_hdmi_phy_powerdown(phy);
> +	msm_hdmi_clk_unprepare(bridge);
> +	msm_hdmi_phy_deinit(phy);
> =20
>  	if (hdmi->power_on) {
>  		hdmi->power_on =3D false;

[Severity: Medium]
Can msm_hdmi_clk_unprepare() and msm_hdmi_phy_deinit() run unbalanced
here when msm_hdmi_bridge_atomic_pre_enable() failed earlier?

Since atomic_pre_enable returns void, DRM core still calls
msm_hdmi_bridge_atomic_post_disable() on teardown even if
msm_hdmi_bridge_atomic_pre_enable() aborted in
msm_hdmi_phy_resource_enable(), msm_hdmi_power_on(), or
msm_hdmi_clk_prepare().  In those cases hdmi->power_on is false,
hdmi->extp_clk was never enabled, and PHY resources are already disabled
(with err_clk_prepare having already called msm_hdmi_phy_deinit()).

Running these calls outside if (hdmi->power_on) underflows
hdmi->extp_clk with clk_disable_unprepare() warnings and invokes
msm_hdmi_phy_deinit() on an unpowered PHY.  Moving
msm_hdmi_phy_powerdown(), msm_hdmi_clk_unprepare(), and
msm_hdmi_phy_deinit() inside if (hdmi->power_on) would keep teardown
balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D3
