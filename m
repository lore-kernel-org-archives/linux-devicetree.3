Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115759;
	b=yLYVaHkBNsVf9rsy5jvM39VeiHxvpYvcuBU0o4fC3XoSUdXD+2ARQJIsX18CmXJb52GQ
	 4s/10y6+vvYMnEzxSTBB9u3uHfH8aYM1Npx+vsHrvHn2e9F9bsHkLOSnOGS9VxXQ+ZNqi
	 1q5AQojZ3N1HhhZSCbc8KSOPCLPDBpsOy2W7iUYJRv4poTIDPgrN0xYm6dGyVeRavG1x9
	 O9JiFZek3tO2m9Ii4gzUyPhu9S07wqHk2bucYrcNTHaXHbA3rs/7wRyBEz0hjercMlAgz
	 ZEzW54jcBQj7xPEnSp8kroWWRrGceqA3BggM0ctIw83e/jtc5SSJdv83M9Z4Ros4sQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uJONPKrZU98h9FBlY3lZQqdbK/+bcfRaixNJwqcA9ns=;
	b=RraMEaNu172pKkpfB+J3UGZHQ+n/wiMH07XPDQUp1n+Z/4AQbp70qlvqmNaPiY2Ud7Vs
	 cv8bjhPvSNvaiuYbf7Mw+qexN0FeU/qNRPqqrteIZI307l98X1Y65YUuGNpCN6thxsTEK
	 CQITQK2/WeLICoK3mInYyP2RjAZ+HourNoLMfaKd0cSQclfSTJ2zP/Cy0BBV4A5KFYZbt
	 8ygZ24xcLXiy7ttfU/tQHDD9RsaOKK2mfMiJKwKg2iu0mvyQTJYHCeR9SjkW6j+NxlUKt
	 LUJgYX76WsqrFDfc0+igW/Y8asQfSn6ugbSCtLBc5NZn7Ks8nBm7FtSepx41CFBkBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1Y0tAbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DD8606A32F
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1Y0tAbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A991F01564;
	Sat, 12 Dec 2026 22:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115758;
	bh=uJONPKrZU98h9FBlY3lZQqdbK/+bcfRaixNJwqcA9ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d1Y0tAbtevSv+AUBUOroclatCmE5UNX7Wu/g2D5pUi8O4sa+wESPdwyN9mEEf4yfx
	 gS8lEVb+zeJsgB4jMViuKLrWBRzvL6RZ3wJnGswMg5vLE2/pRb1hMDfz/e8YPP/nLq
	 n/7/Xw3aMhuZUs5oxUZiEqIFGWjccuSyBMkokjc2gBDxKZZLa6h+7PC9GcehqcevlO
	 n08Y+a2m5NX6ssB+C98iCXvK23hoRbq7muxBnQVE//uSzCMvaVRwEL8UA5pZ4bTN9A
	 K9JGH6H8iGv+y4WNrBjOaEpzD4hwRCIt38SbtGI5fkyayA2OXP20j8UPgTadHf81HF
	 odWVgwuww8NZw==
Message-ID: <sashiko-outbox-266106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-14-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-14-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dpll: sit9531x: synchronous notify on unread outputs in
  sit9531x_resume()
- [Medium] dpll: sit9531x: INTSYNC getters repeat failing I2C refreshes
  under dpll_lock
--

commit a7bff6ad770458a6b16d872464aca175d9c83e46
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: model the inter-PLL sync line as a pair of pins

This commit models the SiT9531x inter-PLL sync line (INTSYNC) as a source
pin and a destination pin across all DPLLs, adding register sequences to
enable, disable, and detect the PLLB source.  It also updates resume
handling to re-read output states, delays, and the INTSYNC source and
notify changed pins.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 663ca5f7f0bad..f087cb88e3450 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -5097,14 +5686,63 @@ static int sit9531x_resume(struct device *dev)
>  				 "out%u: state not read on resume: %d\n",
>  				 i, rc);
>  			out->state_stale =3D true;
> +			outs_unread |=3D BIT(i);
>  		}

[ ... ]

> +		if (rc) {
> +			dev_warn(sitdev->dev,
> +				 "out%u: delay not read on resume: %d\n",
> +				 i, rc);
> +			out->phase_stale =3D true;
> +			outs_unread |=3D BIT(i);
> +			continue;
> +		}

[ ... ]

> +	sit9531x_drive_pins_ntf(sitdev,
> +				(outs_was ^ outs_now) | outs_unread |
> +				outs_moved, src_moved);

[Severity: Medium]
Should unread outputs in outs_unread be notified synchronously during
sit9531x_resume()?

When sit9531x_out_state_fetch() or sit9531x_output_phase_read() fails on
resume, sit9531x_drive_pins_ntf() calls dpll_pin_change_ntf() under the
global dpll_lock for each failed output.  The getters see state_stale or
phase_stale and immediately retry those failing I2C reads for up to 12
outputs, stalling resume and blocking other DPLL operations right before
the poll worker is queued with delay 0.

In addition, when the state read succeeds and only the delay read fails,
sit9531x_dpll_output_pin_phase_adjust_get() sets out->ntf_pending =3D true
and returns -ENODATA, which dpll_msg_add_pin_phase_adjust() treats as
non-fatal.  That sends an incomplete notification omitting
DPLL_A_PIN_PHASE_ADJUST during resume, followed by a duplicate once the
poll worker recovers.

Setting out->ntf_pending =3D true on read failure and excluding still-stale
outputs from the immediate sit9531x_drive_pins_ntf() call would let
sit9531x_dpll_output_ntf_pending() retry and notify once the reads
succeed, matching how intsync_stale is deferred.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 8561bb48a5785..08a053bf532e2 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -687,6 +717,338 @@ static const struct dpll_pin_ops sit9531x_dpll_inpu=
t_pin_norate_manual_ops =3D {

[ ... ]

> +static int
> +sit9531x_dpll_intsync_src_state_on_dpll_get(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state *state,
> +					    struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll *sitdpll =3D dpll_priv;
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_intsync_refresh(sitdev);
> +	if (sit9531x_dpll_intsync_src_connected(sitdev, sitdpll))
> +		*state =3D DPLL_PIN_STATE_CONNECTED;
> +	else
> +		*state =3D DPLL_PIN_STATE_DISCONNECTED;
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return 0;
> +}

[ ... ]

> +static int
> +sit9531x_dpll_intsync_dst_state_on_dpll_get(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state *state,
> +					    struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll *sitdpll =3D dpll_priv;
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_intsync_refresh(sitdev);

[ ... ]

> +static int
> +sit9531x_dpll_intsync_dst_operstate_on_dpll_get(const struct dpll_pin *p=
in,
> +						void *pin_priv,
> +						const struct dpll_device *dpll,
> +						void *dpll_priv,
> +						enum dpll_pin_operstate *state,
> +						struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll *sitdpll =3D dpll_priv;
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_intsync_refresh(sitdev);

[Severity: Medium]
Can calling sit9531x_intsync_refresh() and ignoring its error in these
three getters repeat failing I2C sequences under dpll_lock?

Both INTSYNC pins are registered on all four DPLLs.  When
sitdev->intsync_stale is set and the bus keeps failing, a
DPLL_CMD_PIN_GET dump holds the global dpll_lock while
dpll_msg_add_pin_dplls() invokes state_on_dpll_get and
operstate_on_dpll_get across all four DPLLs.  Because each getter returns
0 and leaves intsync_stale set, one dump runs sit9531x_intsync_src_detect()
12 times in a row (8 times for a single destination pin query or
notification).

When the page-0 read succeeds and EXT-page access fails, each attempt
also runs sit9531x_intsync_debug_lock() -> sit9531x_write_close() with
three retries and usleep_range(1000, 2000) sleeps, stalling all DPLL
netlink clients across the system.

Since sit9531x_dev_periodic_work() already refreshes intsync_stale via
sit9531x_intsync_stale_retry() with backoff, serving cached state in
these read-only getters (like the other input pin getters) would avoid
repeated failing I2C transfers under dpll_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D13
