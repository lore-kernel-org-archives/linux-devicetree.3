Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115754;
	b=k8MARBw+6UubFmKQqzxvnFlaJ82pbvmsw5us3UMkylJ0vYt33bax0YqeDRjq4Qxt+2K9
	 iqTYosTluODJ+V1H4M8XwITt5wq/19Nk3bQ72McGKidXJvE6cse0rbDO4/2mYlLkYZtCI
	 Z0XcVmJiSv3TzLUAGTO+NbQYSfY0MYQX7XDc3DjgfpC+JuD/pW4BfwQG16JEP3b/3cpQ+
	 WoKPM2uA3LO0pn6xR3qXOMtPZObBgbpzHEHoogSUYssWuwrTkDW9ku5DXofsGtvN0Sayv
	 vkq0gSt/XNxLMhH9/BW6Zmn/K8GHFLCUk9te33FnFHTOW60mMTRc6FKAMPq02NiVkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eVZTh4xVQzhKgX0z5O2+DA9KsnDRooAkKzghV8eJLzo=;
	b=Z8nlNApny2GDSx0Xxa3SHULtV4SZyyW3C1QMhInxtotyIkBdQQ338HC6YDV9c+GM8peJ
	 zZ/WKcmEfVygn/wbZJJi0puUfeiTqD0I7WBIwq2bs5kEEz8wVG06xWlJml3wn8yb1tvyN
	 49F/jak5+bA95z52j2tYPVHyeHxefxJJtYp4OGYrjee32uqILLXX7JNUZpEarxShUd/bd
	 ywB8phq1JavT/da8gy4wGaUidAzSk+6r/HvW5OtkLIpYRUDkW2d594RDptZBbEnJ+XNk8
	 4kJd0a5rg1fGCRtRvK1IZDMqag6jwzNBy03Sd6tHvRA8mqLvuxwBDcoMD1FlPrndWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hwaj4l4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A97A606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hwaj4l4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041581F01562;
	Sat, 12 Dec 2026 22:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115754;
	bh=eVZTh4xVQzhKgX0z5O2+DA9KsnDRooAkKzghV8eJLzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hwaj4l4zR5KiskX6EpqMasMlO2dIHYaf6fH6dPoqatmsHVGtep/MpKPmFmoqxOi3r
	 DYUESCNLcsBr2NUP6ZEx/V094dni8rbiXvc0Hy34XASAbxcRrF2A4KR5EmSM8qy3dT
	 /WuroJtuf6NhCVS0ffnskGiE19TOy9YUW/GxDed40z7wngMx5UBcIytuma69f7zwvf
	 rgWWWQlFGXKCmceXt3vO2+v0LkBK0y8YZlEA18tkpdYflT8jSKbEJccPbiIJ4eGpEn
	 1o1aLy1duUOWyvL0CEaGcblgHDpeXxpNva2pMX55KnBSwK/O9b1XVSDHkWrdCwoqYr
	 JGBvc3Ca/34yg==
Message-ID: <sashiko-outbox-266099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL
 devices and pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-7-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-7-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dpll: sit9531x: multiop_lock held across I2C poll blocks
  lock_status_get()
- [Medium] dpll: sit9531x_dpll_xo_pin_state_on_dpll_get() always reports
  CONNECTED
- [Low] dpll: sit9531x: free-run PLL reports HOLDOVER on inner_lol and
  ho_freeze
- [Low] dpll: sit9531x: redundant I2C register reads in poll, probe, and
  resume
--

commit 01c072453a4f700099a4544d6f49d139c4c011bb
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: register DPLL devices and pins

This commit registers each SiT9531x PLL as a DPLL device with lock status
and mode callbacks, exposes the XO as an input pin on each, and adds a
500 ms kthread poll worker with optional INTRB IRQ handling and sleep PM
callbacks.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index dd3f8930f2e11..d95e4b5024426 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> +/* Caller must hold sitdev->multiop_lock. */
> +static int sit9531x_prio_table_read(struct sit9531x_dev *sitdev, u8 pll_=
idx,
> +				    u8 *srcs)
> +{
> +	u8 val, slot;
> +	int rc;
> +
> +	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {
> +		rc =3D sit9531x_read_u8(sitdev,
> +				      sit9531x_prio_reg(pll_idx, slot), &val);
> +		if (rc)
> +			return rc;
> +
> +		srcs[slot] =3D sit9531x_prio_slot_get(val, slot);
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
As reported by Jakub Kicinski on v15 [1], are these duplicate register reads
intended?  Slots 2n and 2n + 1 share one priority register, so stepping slot
by 1 reads each of the first five registers twice per PLL (20 duplicate I2C
reads every 500 ms tick).

There are a few similar redundant reads in the same paths:
sit9531x_chan_state_fetch() re-reads the three chip-wide page-0 status
registers (SIT9531X_REG_OUTER_LOL_STATUS, SIT9531X_REG_PLL_INNER_LOL_STATUS,
and SIT9531X_REG_HO_FREEZE_STATUS) once per PLL with extra page switches
instead of once per tick.  sit9531x_dev_ref_states_update() calls
sit9531x_ref_state_fetch() eight times per tick, re-reading shared 4-pair
page-0x02 force and state registers.

During probe and resume, sit9531x_out_state_fetch() re-reads all four PLL
output-enable maps for every output (144 transfers on SiT95316 for 8 bytes),
and sit9531x_ref_pll_mask_fetch() re-reads all four priority tables right
after sit9531x_chan_state_fetch() already populated chan->prio_mask.  On a
100 kHz I2C bus this wastes bus time every 500 ms while holding multiop_lock
and slows down resume.

[ ... ]

> +static void sit9531x_dev_periodic_work(struct kthread_work *work)
> +{
> +	struct sit9531x_dev *sitdev =3D container_of(work, struct sit9531x_dev,
> +						   work.work);
> +	struct sit9531x_dpll *sitdpll;
> +	bool latched;
> +	int rc;
> +
> +	/*
> +	 * Release multiop_lock before the change checks: their notifications
> +	 * take DPLL-subsystem locks, which nest outside it.
> +	 */
> +	mutex_lock(&sitdev->multiop_lock);
> +	/*
> +	 * The latches are W1C; left set, they keep INTRB asserted. Clear them
> +	 * before the state reads: a latch set after the clear is either seen
> +	 * by the reads or asserts INTRB again, and the IRQ queues a tick.
> +	 */
> +	rc =3D sit9531x_clear_notifications(sitdev, &latched);
> +	if (rc)
> +		dev_warn_ratelimited(sitdev->dev,
> +				     "Failed to clear notifications: %d\n",
> +				     rc);
> +	sit9531x_dev_ref_states_update(sitdev);
> +	sit9531x_dev_chan_states_update(sitdev);
> +	mutex_unlock(&sitdev->multiop_lock);

[Severity: Medium]
Does holding multiop_lock across the entire I2C polling burst defeat the
poll cache and stall the DPLL subsystem?

sit9531x_dpll_lock_status_get() acquires the same multiop_lock just to read
the cached chan fields, and the DPLL netlink get and dump handlers
(dpll_pre_doit() and dpll_nl_device_get_dumpit()) call lock_status_get()
while holding the global dpll_lock.  When a netlink query overlaps a 500 ms
poll burst, or an unresponsive I2C bus where the update loops do not abort
early, all other DPLL devices, pins, and notifications in the kernel wait on
dpll_lock until the I2C transfers finish.

Reading the registers into local snapshots during I2C I/O and publishing
them into sitdev->chan under a separate lightweight cache lock would keep
netlink callbacks and dpll_lock off the I2C bus.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> new file mode 100644
> index 0000000000000..e9952e578face
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> +	} else if (chan->inner_lol) {
> +		/*
> +		 * The core reports the error detail only with an unlocked or
> +		 * holdover status.
> +		 */
> +		*status =3D chan->ho_freeze ? DPLL_LOCK_STATUS_HOLDOVER :
> +					    DPLL_LOCK_STATUS_UNLOCKED;
> +	} else if (chan->mode) {
> +		/*
> +		 * In free-run the outer loop is disabled and its loss-of-lock
> +		 * bit is meaningless.
> +		 */
> +		*status =3D DPLL_LOCK_STATUS_UNLOCKED;
> +	} else if (chan->ho_freeze) {
> +		/*
> +		 * Test freeze before lock: a frozen PLL tracks no reference
> +		 * whatever its outer loss-of-lock bit reads.
> +		 */
> +		*status =3D DPLL_LOCK_STATUS_HOLDOVER;

[Severity: Low]
Can checking chan->inner_lol before chan->mode report
DPLL_LOCK_STATUS_HOLDOVER for a free-running PLL?

When chan->mode is set and chan->ho_freeze is asserted, an active PLL
reports DPLL_LOCK_STATUS_UNLOCKED while chan->inner_lol is clear, but
switches to DPLL_LOCK_STATUS_HOLDOVER if chan->inner_lol becomes set.
Checking chan->mode before chan->inner_lol keeps free-run reported as
DPLL_LOCK_STATUS_UNLOCKED, while the trailing chan->inner_lol check still
sets DPLL_LOCK_STATUS_ERROR_UNDEFINED.

[ ... ]

> +/* The XO feeds every PLL and is always connected. */
> +
> +static int
> +sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dpll_pin *pin,
> +				       void *pin_priv,
> +				       const struct dpll_device *dpll,
> +				       void *dpll_priv,
> +				       enum dpll_pin_state *state,
> +				       struct netlink_ext_ack *extack)
> +{
> +	*state =3D DPLL_PIN_STATE_CONNECTED;
> +	return 0;
> +}

[Severity: Medium]
As reported by Jakub Kicinski on v15 [1], is DPLL_PIN_STATE_CONNECTED always
right for the XO pin regardless of what the PLL has selected?

include/uapi/linux/dpll.h defines DPLL_PIN_STATE_CONNECTED as the active
input of the phase locked loop, and sit9531x_hw_src_input() maps
SIT9531X_PRIO_SRC_OCXO to the XO pin so it participates in reference
selection.  Unconditionally returning DPLL_PIN_STATE_CONNECTED makes
userspace see the XO as the active input even when the PLL is inactive,
locked to another reference, or in manual mode with another input connected
(leaving two connected inputs on the same DPLL).

Deriving the XO pin state from the PLL's priority mask and selected
reference would keep it consistent with the other input pins.

[1] https://lore.kernel.org/r/20261117021814.2220156-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D6
