Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259323;
	b=DsHb5uOgQm0017aOdAWlFuf7blHDyCOa0/MS83HddgLEL4JLdJtblkoiRzrp/A3MSIae
	 RF3JvXXrs5ZO6DQUh4d4D5iPbbYK/7UaSxTh4xc2P5X1rKqU93rWMId9rDCaNKaCBZ4dR
	 Bkm6o4gTvvr+qSFNsObEmuPCqtizIBZF/4ttoWByBpVgq3b+yqLpemv0T4xU4WsJR/YR6
	 LsQtoGFveb08f00XLcVT8rE0qpKVzFoEXaMENV7MXxW2Mbscx12reHcq5CAvVBVhuEdSb
	 TumIKNw0NjAVPcogVZrGt9TYTi57tEjNMQXCg4K7oR8fnrN8BKnvpCMyQPCgwIfITaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WnvCu+O4A/YZoEn8nXDodGsuK6aVtXHBG0icVKi1LvY=;
	b=Yy6It+YqxBEzMuGy/Dp/MuMOVSrTm0LSQWrrHAEXCszaCdCgxpGjdPgA1PAgefZ4slnp
	 17qtKs7vfqaE7G0m9X1MJRijrrh815pQJ107kpWwteAkgxAu+GjnWIqivX8rzDzikb6LB
	 5O2VKiDRku4v4MRWS8I4PMXa+ICFz8cf63HH6nRi7RySttOfJle7hjWVyNnMdJRPoyA5e
	 r8i7MNP/TO03uDe7FlhXRV+rRDRmVa9pB5pOK6BBll9wkfTdDSYcTlt/JZly2ZRhbSTo0
	 /6VkZmiEAv9/k4k8RBKooQeSgCzgI9ccIa3NLOYak59pk6JIlUp+AcI0ebeCCGBGEvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAryDv4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E07606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAryDv4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE391F00936;
	Mon, 14 Dec 2026 14:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259323;
	bh=WnvCu+O4A/YZoEn8nXDodGsuK6aVtXHBG0icVKi1LvY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAryDv4GOE+Oro95uxWP2Ta+QPvexh+ahUdjuy77VS3KMxcNEFViY+XTCeJ4yLWOZ
	 uBrCdyD1mTwLhjZeG7AJO2q8DspM31OiVTYczyjZf9kCWRdZCoZNJYi4dzUS0vCGoW
	 7HxiNVZGMG24Guhk6g75B0gr0vHpCpEfvyeZxfdBKSK2mDwm+30HilP++eMIHmIZuV
	 voOf6ram2kHZZRcm9Slyq6l06osQFDz9NjR6TS0oYPvil+RiKkafNRVMgA9xiKIbsn
	 23/7CXEd91rTTDOM6rpaKZ8NJLK1HCP7dpDS0aht6W8GPj6JPxlRvAkEARXOSeD2aK
	 Z6F/CNXOpW6Uw==
Message-ID: <sashiko-outbox-268735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for
 Lenovo S5 Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Derkach" <gabin278@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214143351.94173-3-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
 <20261214143351.94173-3-gabin278@gmail.com>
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
Date: Mon, 14 Dec 2026 14:42:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: reversed display-on/exit-sleep order in
  tianma_sprout_init_cmds()
--

commit 9eeac46ad2d6c139a7c776e2cf13d436cec75b3f
Author: Andrey Derkach <gabin278@gmail.com>

drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

This commit adds the panel descriptor, mode timings, and initialization
and deinitialization command sequences for the Tianma TL062FVMC32-01
panel used in the Lenovo S5 Pro.

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu=
/drm/panel/panel-novatek-nt36672a.c
> index a5c1b1b8113b9..7550810be019e 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
> @@ -710,6 +710,124 @@ static void txd_x00td_deinit_cmds(struct mipi_dsi_m=
ulti_context *dsi_ctx)
>  	mipi_dsi_msleep(dsi_ctx, 120);
>  }
> =20
> +static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context *dsi_c=
tx)
> +{

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS, =
0xff);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0=
x24);
> +	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
> +	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
> +	mipi_dsi_msleep(dsi_ctx, 70);
> +}

[Severity: Medium]
Should mipi_dsi_dcs_exit_sleep_mode_multi() and the 70 ms delay come
before mipi_dsi_dcs_set_display_on_multi()?

After nt36672a_panel_power_on() pulses reset_gpio, the controller is in
sleep mode.  Every other init sequence in this driver, such as
tianma_fhd_video_send_init_cmds() and txd_x00td_init_cmds(), exits sleep
mode, sleeps for stabilization, and only then turns the display on.

Sending display-on while still in sleep mode risks a blank screen after
reset or resume if the controller ignores it, or visual glitches before
internal rails stabilize.  If this panel actually requires the reversed
order, a comment documenting that quirk would help.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143351.9417=
3-1-gabin278@gmail.com?part=3D2
