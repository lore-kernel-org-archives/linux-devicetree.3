Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728588;
	b=x8y3mXx9+Xd/Myx6Tz3V9kNCxfticmaqgiFW+yiff/qZdIhsQTWmGZNHdojhseAdU6AG
	 +K3S77agL+H3PtXLBN0sSwA6iMQTTfey9LRO3LeqgBvMWuku7jrm8hNLBALz5gXs1Vy2x
	 U/d0c5T/CsTMu3QR/wQ5tW3vvJkO1Au2kkZISidQs8xZYMLQYZqvWAJ0YCpT8wZdU7MJi
	 HFTDmneP7KgU3eieKHQ2GJEnPe1F5CqSm5fJ3j1jn4IyEXSqswaROoiRepfUOJZroBBBl
	 Qz515I/vRKyqhjQYX4UUKBteJveYjcuYsvPBeB8eZGnsuTAMUcY4LENwo6t4CxMR4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HhgmxzgFFZ7+6LYSH2maau4k+c9jSyPLwjVdGgqyL3w=;
	b=oPGBs89MvhVNoojku9++cTqyBc6hLKsVlAjCqB/b4UqBHr+m3gR1mJLwkOQbbq2etLAY
	 8yRp41XUDHrcF6Y4473Z4mpX8d5JVtfbU1yAAEw0Z7BpCMO5bnmjTwWzlts7HLWyTj2SU
	 76wiimx8mj2wjwX/az38hD+k9kSfKqBP01dX6CdAydTwFSfAN1EG1QyoF6GWVFIvR85Mq
	 rUpULCtrMGQJrmgomj0HJUKzdOPGsimOyqDT8Si0Ex0oly6KMAcPtX2pgEBO+g/Mxe0oP
	 Ea8Nkw7P1YOFbNj8S/ExStW0rJVTig6cWYlJ8bBFWdT1EKvdC03yMnbU06QH1v68TPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPBlCz1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B92606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPBlCz1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359851F0092B;
	Tue,  8 Dec 2026 11:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728588;
	bh=HhgmxzgFFZ7+6LYSH2maau4k+c9jSyPLwjVdGgqyL3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZPBlCz1+xzIf7U1aJSUxHF0a5FtKLOmrdB/mmYzdEaFZVlqW2yA/stLHKHuVfyA5/
	 bC8JxXFMQZqMFbK/dREUEs+yw/gWJn3AUc7qD+ak+ShDZN9jXmSgD07idUgCW0KFmJ
	 oJjQViSLOsh+gCy5gvNxMmfPbnZsc+hdzY0BE6vnwzmoEtJgs1KErUmATvqIwirdYR
	 VGH12Br/4pXcWfKNz9VScmvMvIM0yWc95OdOcMiP7OzwPyd/al4efbJ5ltJump+eGq
	 XVOZBf8zrdZOeF20WZPQXtG8tZayF9JLCJ4HgSZm2+gN+DFFrfffdluZtXJfCS9qZL
	 dp2AzYOKtWgMg==
Message-ID: <sashiko-outbox-256257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] pmdomain: rockchip: Add RK3572 power domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-add-board-ok3572-c-pmdomain-v6-7-600a5260268d@qq.com>
References: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
 <20261208-add-board-ok3572-c-pmdomain-v6-7-600a5260268d@qq.com>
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
Date: Tue, 08 Dec 2026 11:16:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pmdomain: rockchip: permanent domain wedge on power-off with
  on_pending
- [Medium] pmdomain: rockchip: RK3572_PD_GPU omits need_regulator for
  VD_GPU
- [Medium] pmdomain: rockchip: RK3572_DOMAIN sets mem_status_mask for
  repair-less DSMC
- [Low] pmdomain: rockchip: unnecessary WRITE_ONCE() on mutex-protected
  on_pending
--

commit ec422c8bcec751af7cf155307d655a46cf5f9bda
Author: Cunhao Lu <1579567540@qq.com>

pmdomain: rockchip: Add RK3572 power domains

This commit adds RK3572 power domain support for the 13 non-NPU domains,
including GRF firmware shift-ready polling, startup keep-on handling,
and incomplete power-on tracking.

> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index c308fa32aca0e..72a3687fb2de4 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c

[ ... ]

> @@ -267,6 +275,36 @@ struct rockchip_pmu {
>  #define DOMAIN_RK3568(name, pwr, req, wakeup, regulator)		\
>  	DOMAIN_M_R(name, pwr, pwr, req, req, req, wakeup, regulator)
> =20
> +#define RK3572_DOMAIN(_name, p_offset, pwr, status, repair, r_offset, re=
q, fw) \
> +	.name =3D _name,					\
> +	.pwr_offset =3D p_offset,				\
> +	.pwr_mask =3D (pwr),				\
> +	.pwr_w_mask =3D (pwr) << 16,			\
> +	.status_mask =3D (status),			\
> +	.mem_offset =3D p_offset,				\
> +	.mem_status_mask =3D (pwr),			\
> +	.repair_status_mask =3D (repair),			\

[Severity: Medium]
Should RK3572_DOMAIN() tie mem_status_mask to repair_status_mask instead
of setting it unconditionally to pwr?

RK3572_PD_DSMC has repair_status_mask =3D 0 and falls back to status_mask,
whereas sibling RK3576 and RK3588 domains without a repair status bit
leave mem_status_mask as 0.  Since rockchip_pmu_domain_is_mem_on() uses
active-low polarity, an unimplemented bit 5 reading 0 causes every DSMC
power-on to invoke rockchip_pmu_domain_mem_reset() and time out with
-ETIMEDOUT waiting for it to read 1.

[ ... ]

> @@ -694,7 +748,12 @@ static int rockchip_pd_power(struct rockchip_pm_doma=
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
Can returning -EBUSY here permanently wedge an RK3572 power domain if
rockchip_do_pmu_set_power_domain(pd, true) fails during system resume?

When rockchip_do_pmu_set_power_domain(pd, true) fails, rockchip_pd_power()
returns with pd->on_pending set and pd->rollback_pending cleared.  In
drivers/pmdomain/core.c, genpd_sync_power_on() ignores the error from
_genpd_power_on() and unconditionally sets genpd->status =3D GENPD_STATE_ON.

Once genpd sees the domain as ON, it will not retry power-on until the
domain powers off, while every subsequent power-off hits this -EBUSY
return and leaves genpd->status at GENPD_STATE_ON (keeping any parent
domain active as well) until reboot.  Running
rockchip_pd_power_on_rollback(pd) on !power_on whenever pd->on_pending is
set would avoid QoS accesses while allowing the domain to power off and
clear pd->on_pending.

[ ... ]

> @@ -714,6 +786,10 @@ static int rockchip_pd_power(struct rockchip_pm_doma=
in *pd, bool power_on)
>  			goto out;
>  	}
> =20
> +	/* An ON status alone does not establish readiness. */
> +	if (power_on && pmu->info->track_power_on)
> +		WRITE_ONCE(pd->on_pending, true);
> +
>  	ret =3D rockchip_do_pmu_set_power_domain(pd, power_on);
>  	if (ret < 0)
>  		goto out;

[Severity: Low]
Is WRITE_ONCE() needed for pd->on_pending here (and in the other writes
in rockchip_pd_power())?

All reads and writes of pd->on_pending happen under pmu->mutex, the reads
do not use READ_ONCE(), and the companion pd->rollback_pending flag uses
plain assignments.  Using plain assignments here too would avoid implying
a lockless reader.

[ ... ]

> @@ -1413,6 +1516,22 @@ static const struct rockchip_domain_info rk3568_pm=
_domains[] =3D {
>  	[RK3568_PD_PIPE]	=3D DOMAIN_RK3568("pipe", BIT(8), BIT(11), true, false=
),
>  };
> =20
> +static const struct rockchip_domain_info rk3572_pm_domains[] =3D {
> +	[RK3572_PD_NVM1]	=3D DOMAIN_RK3572("nvm1",      0x0, BIT(4),  0,      B=
IT(3),  0x0, BIT(6),  0),
> +	[RK3572_PD_DSMC]	=3D DOMAIN_RK3572("dsmc",      0x0, BIT(5),  BIT(5), 0=
,       0x0, BIT(7),  0),
> +	[RK3572_PD_AUDIO]	=3D DOMAIN_RK3572("audio",     0x0, BIT(6),  0,      =
BIT(4),  0x0, BIT(8),  0),
> +	[RK3572_PD_PHP]		=3D DOMAIN_RK3572("php",       0x0, BIT(7),  0,      B=
IT(5),  0x0, BIT(9),  BIT(28)),
> +	[RK3572_PD_VDEC]	=3D DOMAIN_RK3572("vdec",      0x0, BIT(8),  0,      B=
IT(6),  0x0, BIT(10), 0),
> +	[RK3572_PD_IMG]		=3D DOMAIN_RK3572_P("img",     0x0, BIT(9),  0,      B=
IT(7),  0x0, BIT(11), 0),
> +	[RK3572_PD_VI]		=3D DOMAIN_RK3572("vi",        0x0, BIT(10), 0,      BI=
T(8),  0x0, BIT(12), 0),
> +	[RK3572_PD_VENC]	=3D DOMAIN_RK3572("venc",      0x0, BIT(11), 0,      B=
IT(9),  0x0, BIT(13), 0),
> +	[RK3572_PD_VOP]		=3D DOMAIN_RK3572_P("vop",     0x0, BIT(12), 0,      B=
IT(10), 0x0, BIT(14), BIT(23)),
> +	[RK3572_PD_VOP_PRE]	=3D DOMAIN_RK3572_P("vop_pre", 0x0, BIT(13), 0,    =
  BIT(11), 0x0, 0,       0),
> +	[RK3572_PD_VO]		=3D DOMAIN_RK3572_P("vo",      0x0, BIT(14), 0,      BI=
T(12), 0x0, BIT(15), 0),
> +	[RK3572_PD_NVM0]	=3D DOMAIN_RK3572("nvm0",      0x0, BIT(15), 0,      B=
IT(13), 0x4, BIT(0),  0),
> +	[RK3572_PD_GPU]		=3D DOMAIN_RK3572("gpu",       0x4, BIT(2),  0,      B=
IT(15), 0x4, BIT(3),  BIT(29)),
> +};

[Severity: Medium]
Should RK3572_PD_GPU set need_regulator =3D true?

The rk3572 power-controller binding header places RK3572_PD_GPU in its own
VD_GPU voltage domain, and both RK3576_PD_GPU (fixed in 8b2e3ed31c3d
("pmdomain: rockchip: Manage the RK3576 GPU domain supply")) and
RK3588_PD_GPU enable need_regulator.

With need_regulator left false, rockchip_pd_regulator_enable() ignores
domain-supply and pd->off_at_probe stays false.  On a board with a
switchable VD_GPU rail, powering on the GPU domain while vdd_gpu is off
or letting regulator_late_cleanup() disable it while the domain is still
on can cause NIU ACK timeouts or bus hangs, whereas devm_of_regulator_get()
falls back to a dummy regulator when domain-supply is omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-add-board-=
ok3572-c-pmdomain-v6-0-600a5260268d@qq.com?part=3D7
