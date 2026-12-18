Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587712;
	b=B2EJ0UwmWQWGLs9oxHgYkQ/mtSCwC89lxuRgYcpm4Jw4K6F57eH8dWu58ctP712dXEav
	 tWrv6uMykjqwkgEBUHm++Fx7Q9U/ysMOgx3aAicktvRdIoG4nNGZYkR4HaiwbTqua9OMQ
	 xepFKX4/2OCM8GCvi7MG6rfT4vOnpfaX51bLJOMHfuoFBFUNuw1fgtU6giHQZRO5bcMNt
	 i+swoa1uHLAID8LPiyhh0kN/KwxZrv7Vl1CFTbrS1MSv1NDKs5CQGi2EXX6jMAmq14rz0
	 O25LOrmSSJRnnfBx/UrPh27N8f3ewILIJqrYQYHJ/b8fNckQ+jaWBr+Kmib2wV7Ysfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cKAHpt0Xqz1ujv2vDzbFvrRUYbEQi7hwLp/rFPH91gg=;
	b=3qUL/wIB3Zf4RY/9vYCKUX4PXHAMjJwzSdKA40/2ePFYI1v+GOIPqQ9XpeZaoJsMa//J
	 +BB9MYKnt1ZLUBDMhu9M1dCwFtqZvD/bGdTJuouTr4q85oEEOpiAFdDgULMD2zwnCAND+
	 xxqFesqKHqBZo3W+u0o5QvRPBwbGvFEnDn4opIOrYpZVkdLoEcsx3WNDY72j4S5MPLOU0
	 CRZj+zIrKCRl6+KMjTVTFUmibGtBcKOeYdZ3XViCwvtYOEsJVALrCa0pC2giMww1iGq5W
	 Ts9CWTA1CxvGmtrvdg4y8LUdIiLZ8m3nXbXwWAqkJEz7MO7Z7iwjg5ADzHiFQNTEg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDeagQSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57216606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDeagQSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B258A1F000D9;
	Fri, 18 Dec 2026 09:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587711;
	bh=cKAHpt0Xqz1ujv2vDzbFvrRUYbEQi7hwLp/rFPH91gg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FDeagQSKHln2pl6xYBLXIA3bgiqvKotxDINyxRALkhuC428gz5IUoKsgWewFzPkpb
	 TRObltl4pvEzry2v/znHnjBcOMTisBz5ua23sHhzQ5zz29m1+dxALOwNOa7C4jExOL
	 wDgrZAUgBxQmXiUON6EgtDTh5Nf9snmZlzph2KUSCk4IMtalaG00G6UnrAx9K2brUu
	 4b3Y3n3oDqKPNnxLmpfM34HKElWlS2SFdMForX3rQ4XfbQ8VzpNMozimYaUuOuj5bp
	 7yDCfhdWipNHlCWNbRBXsr1RPOXfeOrpk17l9H8ZIUlP0rqkb718avxR0cdjJ6I03k
	 VnFCDqlXiNNlg==
Message-ID: <sashiko-outbox-277245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 7/7] pmdomain: rockchip: Add RK3572 power domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-7-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
 <20261218-add-board-ok3572-c-pmdomain-v7-7-716d4a7448d3@qq.com>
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
Date: Fri, 18 Dec 2026 09:55:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] pmdomain: rockchip: permanent -EBUSY wedge after resume
  power-on timeout
- [Medium] pmdomain: rockchip: zero-delay GRF busy-wait in firmware
  shift-ready poll
- [Medium] pmdomain: rockchip: RK3572_DOMAIN sets mem_status_mask for
  repair-less DSMC
- [Low] pmdomain: rockchip: stale off_at_probe after subtree child
  power-off failure
- [Low] pmdomain: rockchip: unpaired WRITE_ONCE() on mutex-protected
  on_pending
--

commit 91011ffa4a185b6ff603107eb005f010b67238b8
Author: Cunhao Lu <1579567540@qq.com>

pmdomain: rockchip: Add RK3572 power domains

This commit adds RK3572 power-domain support for 13 non-NPU domains,
including system GRF shift-ready polling, incomplete power-on and rollback
tracking, startup keep-on handling, and optional GPU supply control.

> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index e7d4bb8d31361..0066b233efa7a 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c

[ ... ]

> @@ -267,6 +277,38 @@ struct rockchip_pmu {
>  #define DOMAIN_RK3568(name, pwr, req, wakeup, regulator)		\
>  	DOMAIN_M_R(name, pwr, pwr, req, req, req, wakeup, regulator)
> =20
> +#define RK3572_DOMAIN(_name, p_offset, pwr, status, repair, r_offset, re=
q, fw, keepon, regulator) \
> +{							\
> +	.name =3D _name,					\
> +	.pwr_offset =3D p_offset,				\
> +	.pwr_mask =3D (pwr),				\
> +	.pwr_w_mask =3D (pwr) << 16,			\
> +	.status_mask =3D (status),			\
> +	.mem_offset =3D p_offset,				\
> +	.mem_status_mask =3D (pwr),			\
> +	.repair_status_mask =3D (repair),			\

[Severity: Medium]
Does RK3572_PD_DSMC actually implement a memory power-gate bit at BIT(5)
in PMU_MEM_PWR_ST0?

RK3572_PD_DSMC is the only RK3572 domain with repair_status_mask =3D 0 and
status_mask =3D BIT(5), yet RK3572_DOMAIN() unconditionally sets
mem_status_mask =3D pwr.  On sibling RK3576 and RK3588 tables, domains
without a repair status bit set mem_status_mask to 0.  If BIT(5) is
unimplemented and reads 0, rockchip_pmu_domain_is_mem_on() treats it as
on (active-low) and rockchip_pmu_domain_mem_reset() times out with
-ETIMEDOUT on every DSMC power-on.

[ ... ]

> @@ -685,6 +734,22 @@ static void rockchip_pd_power_on_rollback(struct roc=
kchip_pm_domain *pd)
>  		dev_err(pd->pmu->dev,
>  			"failed to power off domain '%s' on rollback: %d\n",
>  			pd->genpd.name, ret);
> +
> +	return ret;
> +}
> +
> +static int rockchip_pmu_wait_fw_shift_ready(struct rockchip_pm_domain *p=
d)
> +{
> +	struct rockchip_pmu *pmu =3D pd->pmu;
> +	u32 mask =3D pd->info->fw_mask;
> +	unsigned int val;
> +
> +	if (!mask)
> +		return 0;
> +
> +	/* The PMU can report ON before the shift interface is ready. */
> +	return regmap_read_poll_timeout(pmu->grf, pmu->info->fw_status_offset,
> +				       val, (val & mask) =3D=3D mask, 0, 10000);
>  }

[Severity: Medium]
Should regmap_read_poll_timeout() use a non-zero sleep_us here?

rockchip_pd_power() runs in sleepable context with pmu->mutex held, and
passing sleep_us =3D 0 turns this 10 ms wait into a tight busy-wait loop.
Because pmu->grf is an MMIO syscon regmap using spin_lock_irqsave(), every
iteration also contends on the shared system GRF spinlock with IRQs
disabled.  Passing a small non-zero sleep_us (such as 10 us) adds no delay
when the bit is already set on the first read while avoiding the busy-wait
when waiting for the shift interface.

>  static int rockchip_pd_power(struct rockchip_pm_domain *pd, bool power_o=
n)
> @@ -694,7 +759,12 @@ static int rockchip_pd_power(struct rockchip_pm_doma=
in *pd, bool power_on)
> =20
>  	guard(mutex)(&pmu->mutex);
> =20
> -	if (rockchip_pmu_domain_is_on(pd) =3D=3D power_on)
> +	/* An unresolved ON can leave the QoS registers inaccessible. */
> +	if (!power_on && pd->on_pending && !pd->rollback_pending)
> +		return -EBUSY;
> +
> +	if (!pd->on_pending && !pd->rollback_pending &&
> +	    rockchip_pmu_domain_is_on(pd) =3D=3D power_on)
>  		return 0;

[Severity: Medium]
Can this -EBUSY guard permanently wedge a domain in GENPD_STATE_ON after a
power-on timeout during system resume?

If rockchip_do_pmu_set_power_domain(pd, true) fails during
genpd_sync_power_on(), rockchip_pd_power() exits with pd->on_pending true
and pd->rollback_pending false, while genpd_sync_power_on() ignores the
error and unconditionally sets genpd->status =3D GENPD_STATE_ON.  Because
genpd now considers the domain on, it will not call rockchip_pd_power_on()
again, and every subsequent runtime or system-suspend power-off fails here
with -EBUSY.  No reachable path can clear pd->on_pending, leaving the
domain, any parent domain, and the GPU supply stuck on until reboot.

[ ... ]

> @@ -705,6 +775,19 @@ static int rockchip_pd_power(struct rockchip_pm_doma=
in *pd, bool power_on)
> =20
>  	rockchip_pmu_ungate_clk(pd, true);
> =20
> +	/* Finish the rollback before issuing another ON request. */
> +	if (pd->rollback_pending) {
> +		ret =3D rockchip_pd_power_on_rollback(pd);
> +		if (ret)
> +			goto out;
> +
> +		pd->rollback_pending =3D false;
> +		if (!power_on) {
> +			WRITE_ONCE(pd->on_pending, false);
> +			goto out;
> +		}
> +	}

[Severity: Low]
Why does pd->on_pending use WRITE_ONCE() here and elsewhere in
rockchip_pd_power()?

All five writes hold pmu->mutex, and every reader uses a plain load either
under pmu->mutex, on the same thread under genpd_lock() in
rockchip_pd_power_on(), or during serialized probe under dmc_pmu_mutex.
Using plain assignments would match pd->rollback_pending and the other
state flags instead of implying lockless access.

[ ... ]

> @@ -1108,6 +1237,9 @@ static int rockchip_pm_power_off_subtree(struct roc=
kchip_pmu *pmu,
>  		return 0;
> =20
>  	ret =3D rockchip_pd_power(pd, false);
> +	if (pmu->info->track_power_on && !pd->on_pending)
> +		pd->off_at_probe =3D false;
> +
>  	if (ret)
>  		dev_warn(pmu->dev, "failed to switch off %s at probe: %d\n",
>  			 pd->genpd.name, ret);

[Severity: Low]
Can a child power-off failure in rockchip_pm_power_off_subtree() leave
pd->off_at_probe stale on ancestors and remaining siblings?

When a recursive call on a child returns an error,
rockchip_pm_power_off_subtree() returns early before clearing
pd->off_at_probe on the parent or unvisited siblings, leaving them on in
hardware with pd->off_at_probe true and pd->on_pending false.  Their first
rockchip_pd_power(pd, true) then short-circuits on
rockchip_pmu_domain_is_on(pd) =3D=3D power_on without clearing
pd->off_at_probe.  If a later runtime power-off fails on such a domain,
rockchip_pd_power() mistakes it for a probe failure and sets
pd->on_pending =3D true while genpd stays GENPD_STATE_ON, causing all future
power-offs to fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-add-board-=
ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com?part=3D7
