Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101924;
	b=PKYTdrs3F2yiIBcuHCO1Z6r6lqqKbi9oHtNP9Y8rmPPg9EypJQ+4bAe7WfAJH1vndT8p
	 /aVPH7ir22I9wXyCI71p8nkR+qaMqR6SkI2PbII+1DCFr6ie5jgswLWkpgHDDjbtMkli/
	 RnBx7kpdl3Os0p3e9IGBD/33W6EzLNTT4VmLEWeUODSRq90b021utytQRABECDYb1qkzU
	 i0yppa8Z9c8Tpri5wTyODu8BBaapH4CO70/EkOb2bzbmGHMn9QcMXTQzpIGVuOzlSg7Td
	 1jOGME7L7O6weGjWTCIdv4IbFdbzmT0/TmndgzGxloyl2dgr9JyD2k3hsOwkTSFHjUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UuIP6EvZVVFGwpnqdZE7gkArnB0LCe5B03V1LZWeLE8=;
	b=3OGRLvczw6kbapB7GOONBllt3JtEyF1/wwTBCkOZf/TRgcHixqNpZmajoBTHgqQAQYdt
	 VQvsXn9TUiVyo1DLlpy2VETTSDL8q3tva+zxdr0IoiuoIV0uV6KulzWYbrWb/d2dyEo5/
	 Ua1stK5vI5fk17c9+fmAJCu9EgENaGRbl8ovGKFxbMrDmO2fFAEGZqeOrBuO3JwE8FYU8
	 c49xf7DjqmUof/Lj0daQRFz+UgGHRAWao7GultT4mZWm98Vdu47XA3AdNpmI9qswWejpE
	 /isTwVVtJ+BA8yjVFF1G19So7Yy77fbo6gYvDeZf9BJrQ3OueuLnRmJV9kyrIyVXVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7loQNRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A584C606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7loQNRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099201F01562;
	Sat, 12 Dec 2026 18:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101924;
	bh=UuIP6EvZVVFGwpnqdZE7gkArnB0LCe5B03V1LZWeLE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C7loQNRBvx85q7Vg5GgGHgJheuQbtCm8PODm6gV74kLqHZEm4z5Eros5iO5Vlso6n
	 iyNCb2+wW5otkMmgyewbRaDDAdGZqwe+Ntj3KguSiCZnZPe7T+p7/9hXUkPhzU4AHU
	 I8SHP3uLK5Uq5SXczcb+OFsaEZA9CYHHI71yrkaPZz0Vg7g0sY47N0uTMTt1VF1Trq
	 YOA4JWLCSd6pFo71VH+p7R6p9bU83akwM51MyAI/LkHrbZCRcH367ZdV/MrPqpr/S8
	 hdnc4PAW9CZokJiv7M5sVXIxhTwuZUmTt83/mvRLSmP3hBeYjGLHbl84suxPBmaIG0
	 qlAPN8BemNr5w==
Message-ID: <sashiko-outbox-265930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 23/23] drm/bridge: synopsys: dw-dp: Retrain on
 hotplug with pre-enabled link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-23-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-23-0570a9844237@collabora.com>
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
Date: Sat, 12 Dec 2026 18:58:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/bridge: dw-dp: long-HPD retrain runs before detect and
  misses link-status
- [Medium] drm/bridge: dw-dp: long-HPD retrain omits
  drm_dp_link_power_up()
- [Medium] drm/bridge: dw-dp: unlocked link checks and TOCTOU in
  dw_dp_link_retrain()
- [Medium] drm/bridge: dw-dp: retrain races with nonblocking
  atomic_disable()/enable()
- [Low] drm/bridge: dw-dp: missing Fixes trailer on bug-fix commit
--

commit 67365d6d81fc98c7a45083f571e084d878c85f08
Author: Yury Smirnov <yurymonzon@gmail.com>

> drm/bridge: synopsys: dw-dp: Retrain on hotplug with pre-enabled link
>
> A long HPD pulse only sends a hotplug event. When the sink is replugged
> while the output stays enabled with an unchanged mode, the compositor
> might not do any modeset and the link is never trained again, so the
> sink shows no signal.
>
> On a long pulse with the link enabled and the sink present, retrain
> the link if its status shows it lost. The retrain uses the link
> parameters from the previous detection. If they were reset by a failed
> detection (e.g. a branch device reporting no sink), the retrain is
> skipped and left to the modeset following the hotplug event.
>
> Signed-off-by: Yury Smirnov <yurymonzon@gmail.com>
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

[Severity: Low]
This fixes a functional bug in long-HPD handling introduced when the driver
was added.  Should this include:

  Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller suppor=
t library")

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index af54f74781e36..18d65c33ef22a 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> @@ -2437,6 +2437,13 @@ static void dw_dp_hpd_work(struct work_struct *wor=
k)
>  				dev_warn(dp->dev, "Retrain link failed\n");
>  		}
>  	} else {
> +		if (dp->link.enabled && dp->link.rate && dp->link.lanes &&
> +		    dw_dp_hpd_detect(dp)) {

[Severity: Medium]
Can this unlocked check race with concurrent connector detection?

dw_dp_hpd_work() reads dp->link.rate and dp->link.lanes without holding
dev->mode_config.connection_mutex, and dw_dp_link_retrain() calls
dw_dp_needs_link_retrain() before locking connection_mutex without
revalidating dp->link after acquiring the lock:

CPU0 (hpd_work)                   CPU1 (probe_detect)
check link.rate && link.lanes
dw_dp_link_retrain()
  dw_dp_needs_link_retrain()
                                  lock(connection_mutex)
                                  dw_dp_bridge_detect()
                                    dw_dp_link_parse()
                                      dw_dp_link_reset()
                                      /* rate=3D0, lanes=3D0, fails */
                                  unlock(connection_mutex)
  lock(connection_mutex)
  dw_dp_link_train()              <-- trains with rate=3D0, lanes=3D0

When this happens, dw_dp_phy_configure(dp, 0, 0, false) moves the PHY into
P3 powerdown and fails phy_configure(), leaving the PHY stuck in P3 with
link->train cleared.  In the opposite order, hpd_work can observe rate =3D=
=3D 0
mid-probe and spuriously skip retraining.

Acquiring connection_mutex before checking dp->link and
dw_dp_needs_link_retrain() would close this window.

[Severity: Medium]
Does reading dp->link.enabled and retraining here race with nonblocking
atomic commits?

dw_dp_link_retrain() only acquires connection_mutex, whereas nonblocking
commits (such as rockchip's drm_atomic_helper_commit()) run
dw_dp_bridge_atomic_disable() and dw_dp_bridge_atomic_enable() from
commit_work after all modeset locks have been dropped:

CPU0 (hpd_work)                   CPU1 (commit_work)
read dp->link.enabled (true)
dw_dp_link_retrain()
  lock(connection_mutex)
  dw_dp_link_train()
                                  dw_dp_bridge_atomic_disable()
                                    dw_dp_link_disable()
                                      phy_power_off(dp->phy)
                                      link->enabled =3D false
                                    dw_dp_reset()
                                      disable_irq(dp->irq)
    dw_dp_aux_transfer()          <-- races with reset and disabled IRQ

Link training can run AUX transfers while dw_dp_reset() holds dp->irq
disabled and resets the controller, or re-enable XMIT_ENABLE on a
powered-off PHY.  Racing with dw_dp_bridge_atomic_enable() can also
downgrade dp->link.rate while dw_dp_video_enable() programs timings.

Serializing link enable, disable, and retrain with a driver mutex would
prevent this race.

> +			ret =3D dw_dp_link_retrain(dp);
> +			if (ret)
> +				dev_warn(dp->dev, "Retrain link failed\n");
> +		}

[Severity: Medium]
Should dw_dp_link_retrain() call drm_dp_link_power_up() before training on
a long HPD?

Previously dw_dp_link_retrain() only ran on short HPD pulses from an active
sink, while dw_dp_link_enable() calls drm_dp_link_power_up() first.  On a
long HPD from a replugged or waking DPCD v1.1+ sink still in D3, training
without writing DP_SET_POWER_D0 can fail and leave the display dark.

> +
>  		drm_helper_hpd_irq_event(dp->bridge.dev);

[Severity: High]
Isn't retraining before drm_helper_hpd_irq_event() using stale DPCD
parameters and leaving link-status unset on failure?

On unplug, dw_dp_bridge_detect() returns disconnected without resetting
dp->link, so on replug dw_dp_link_retrain() runs before
drm_helper_hpd_irq_event() refreshes capabilities via dw_dp_link_parse().
Plugging a different sink or dongle therefore trains with the previous
sink's rate, lanes, and DPCD caps, failing or misconfiguring the link.

Even with the same sink, if dw_dp_link_train_full() downgrades
dp->link.rate, the following drm_helper_hpd_irq_event() runs
dw_dp_link_parse() and resets link->rate back to the sink maximum without
reconfiguring the PHY.

Finally, when a prior failed detection left rate and lanes zeroed or
retraining fails, the hotplug event is sent with link-status still
DRM_MODE_LINK_STATUS_GOOD instead of setting DRM_MODE_LINK_STATUS_BAD
via drm_connector_set_link_status_property(), leaving no signal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D23
