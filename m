Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797875;
	b=ftf0b5c2RdDef+bFRhfhgP4yjoAWTltGJn1PANoZZVB6++BUpXvA3Ld62gI6gLvX3bcC
	 ciJh2ae4jAKwr80mqo1foAfDdvGRXbC2kvs2H51mHZtDPG2P5mbe5EthMxyWcZpoqffUP
	 fDgo5qcq+bqC9jWFDYialH5VCCpolM47hvmAu8T0Robc19HpEJiL4Mpsz6ebaC6kRYr/o
	 7tU0dPSOZDyAczgSZswj17EUfPnaGTX847sjZ2fDTq+ODcVEpv6VVpAv8/BqDyG3HL8Dm
	 Y3NkbdLo6WwOrJtKMoRDW6qUjLs0DcmY1lyhgrNW+4OBdvb050mJqnRsp04hjru32og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CGm6D5g41s9ox0RjoCWHZMlYttbeBz1Ov5IXZfBF49M=;
	b=yXqxbE+IofLfZM0OTWKZw6GNef6KjTiu4sUmxWquOCuCPIsygFbcBwSFa55OUb17FnL9
	 4Btr9RZRKqeZD9AeJ2KO1w3JQUrh1lnQe89gekEgyaeQcuYi/dB5DYr/iTIqnGUMN2yT/
	 TVeIzcDcBGwZUD5F97Cw7xTus8xB3o9enK11FMhIqiInha2mpunzJg/LS/FgzCsyJ4wzl
	 mPArBZLmrmzHMICNCp+apgzNtEGz7lYdm10ss5Dw0K3h7RGT9P9sJRd3LxHErlmoZ2+c5
	 pFuqxmRt2/B4tK+vRZ/HpD+YhrxlKDUDAtd1AvJuay7+OdNxwXPZ7yf5Y0F6RNcGM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5TX44K+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CBD606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5TX44K+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04251F0092B;
	Wed,  9 Dec 2026 06:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797875;
	bh=CGm6D5g41s9ox0RjoCWHZMlYttbeBz1Ov5IXZfBF49M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d5TX44K+WK5ZHHtzG3pkTsc2k5r9AD6JS4aQtY/swfJwJdQUko6xvHjDHsMo9o+Qj
	 +LE6lXzmeUoo2z+BKj0wNg6zvPzUYnvKsfwQcLoHGvxbY+Xhuzpb2rJFfzBAgv6Pij
	 R4lU7iZTSjJBgQP2ue+Bp8AVoCfzO7Y1nh15jdp4Mt67ijuWaNn2/zZlxg+k721BSG
	 cCR/FPnwvQXViA8PEdFW3D4JbztSPjURp3kXuqnF3TbP1sagpikk2HJ2P0I9qWYAiY
	 4uO77GEg9U4qb6GlVXQbswZmxO2vNACRG82WpQnqrTQ+TXFHFJ/RVmCmYKGh/uKtzm
	 tA3I6zGlT6XWg==
Message-ID: <sashiko-outbox-258126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] clocksource/drivers/spacemit: Add K1 timer
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-spacemit-soc-timer-v6-2-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
 <20261209-spacemit-soc-timer-v6-2-88c540359468@linux.spacemit.com>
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
Date: Wed, 09 Dec 2026 06:31:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] clocksource/spacemit: devm-managed clkevt freed on CCU supplier
  unbind
- [Medium] clocksource/spacemit: redundant quiesce udelay in
  spacemit_timer_next_event()
- [Medium] clocksource: spacemit_ccr_cs() may omit bit 4 of counter 1
  clock select
- [Low] clocksource/drivers/spacemit: missing set_state_oneshot_stopped
  callback
--

commit d31b5b12ec9d8e164731639806162742d6514461
Author: Troy Mitchell <troy.mitchell@linux.spacemit.com>

clocksource/drivers/spacemit: Add K1 timer support

This commit adds a platform clockevent driver for the SpacemiT K1/K3 APB
timers to provide a shared oneshot timer for tick broadcast alongside the
per-CPU RISC-V timer.

> diff --git a/drivers/clocksource/timer-spacemit.c b/drivers/clocksource/t=
imer-spacemit.c
> new file mode 100644
> index 0000000000000..1bddd2f3b6649
> --- /dev/null
> +++ b/drivers/clocksource/timer-spacemit.c
> @@ -0,0 +1,341 @@

[ ... ]

> +/* The counter clock select field is two bits wide; counter 2 is at bit =
5. */
> +static inline u32 spacemit_ccr_cs(unsigned int cid)
> +{
> +	return GENMASK(1, 0) << (cid =3D=3D 2 ? 5 : cid * 2);
> +}

[Severity: Medium]
Should spacemit_ccr_cs() also mask bit 4 when cid is 1?

Counter 2 starts at bit 5, leaving bit 4 unmasked between counter 1
(bits [3:2]) and counter 2 (bits [6:5]).  In the related Marvell MMP
timer register layout, CS_1 is a 3-bit field:

arch/arm/mach-mmp/regs-timers.h:
	#define TMR_CCR_CS_0(x)	(((x) & 0x3) << 0)
	#define TMR_CCR_CS_1(x)	(((x) & 0x7) << 2)
	#define TMR_CCR_CS_2(x)	(((x) & 0x3) << 5)

If K1/K3 retains that 3-bit CS_1 field, spacemit_timer_resume()'s
read-modify-write of TMR_CCR would leave bit 4 set when spacemit,counter
is 1 (for example across suspend/resume without a reset), selecting the
wrong clock source instead of the functional clock.

[ ... ]

> +static int spacemit_timer_next_event(unsigned long delta,
> +				     struct clock_event_device *evt)
> +{
> +	struct spacemit_timer *timer =3D to_spacemit_timer(evt);
> +	unsigned long flags;
> +	u32 val;
> +	int ret;
> +
> +	raw_spin_lock_irqsave(&timer->lock, flags);
> +
> +	ret =3D spacemit_timer_quiesce(timer);

[Severity: Medium]
Can spacemit_timer_next_event() avoid calling spacemit_timer_quiesce()
when the counter is already stopped and synchronized?

spacemit_timer_interrupt() already quiesces the counter before invoking
clkevt.event_handler(), which immediately reprograms the next broadcast
event via tick_handle_oneshot_broadcast() -> tick_broadcast_set_event()
-> spacemit_timer_next_event() while holding tick_broadcast_lock with
interrupts disabled.  Because spacemit_timer_stop() always executes at
least one udelay(timer->sync_us), this adds an unnecessary busy-wait (up
to 92 us at 32.768 kHz) under the global tick_broadcast_lock and delays
the wakeup after clockevents_program_event() has already computed delta.

Tracking whether the counter is already quiesced under timer->lock would
skip the redundant polling and udelay().

[ ... ]

> +	timer->clkevt.rating =3D 200;
> +	timer->clkevt.features =3D CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNI=
RQ;
> +	timer->clkevt.cpumask =3D cpu_possible_mask;
> +	timer->clkevt.irq =3D irq;
> +	timer->clkevt.set_next_event =3D spacemit_timer_next_event;
> +	timer->clkevt.set_state_shutdown =3D spacemit_timer_shutdown;
> +	timer->clkevt.set_state_oneshot =3D spacemit_timer_shutdown;
> +	timer->clkevt.tick_resume =3D spacemit_timer_resume;

[Severity: Low]
Should set_state_oneshot_stopped also be set to spacemit_timer_shutdown?

When booted with CONFIG_SMP=3Dn or nr_cpus=3D1 and without SSTC (where
riscv_clock_event has rating 100), this timer can be selected as CPU 0's
local tick device.  With set_state_oneshot_stopped left NULL,
tick_program_event(KTIME_MAX, ...) fails to switch to
CLOCK_EVT_STATE_ONESHOT_STOPPED (-ENOSYS), leaving TMR_CER enabled and
TMR_MATCH0 unmasked until a spurious wakeup interrupt fires.

[ ... ]

> +	ret =3D devm_request_irq(dev, irq, spacemit_timer_interrupt, IRQF_TIMER,
> +			       dev_name(dev), timer);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to request timer interrupt\n");
> +
> +	clockevents_config_and_register(&timer->clkevt, rate, TMR_MIN_DELTA,
> +					U32_MAX - 1);
> +	return 0;
> +}
> +
> +static const struct of_device_id spacemit_timer_match[] =3D {
> +	{ .compatible =3D "spacemit,k1-timer" },
> +	{ }
> +};
> +
> +static struct platform_driver spacemit_timer_driver =3D {
> +	.probe =3D spacemit_timer_probe,
> +	.driver =3D {
> +		.name =3D "spacemit-timer",
> +		.of_match_table =3D spacemit_timer_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: High]
Can unbinding the CCU supplier free struct spacemit_timer while
timer->clkevt is still registered with the clockevent core?

Setting suppress_bind_attrs only hides spacemit-timer's own sysfs
bind/unbind attributes.  Because k1_ccu_driver and k3_ccu_driver do not
set suppress_bind_attrs, unbinding the clock/reset supplier via sysfs
triggers device_links_unbind_consumers() -> device_unbind_cleanup() ->
devres_release_all() on spacemit-timer.

That frees struct spacemit_timer, unmaps timer->base, disables both
clocks, and frees the IRQ while &timer->clkevt remains permanently
linked in clockevent_devices and tick_broadcast_device.evtdev, causing a
use-after-free on the next tick broadcast or /proc/timer_list read.
Using non-devm allocations and resource acquisitions with explicit
error-path cleanup before clockevents_config_and_register() would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-spacemit-s=
oc-timer-v6-0-88c540359468@linux.spacemit.com?part=3D2
