Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040253;
	b=OQ9h3WV8+adZwG/nj/xpvGJ6SnzRoNwspOCvujJqSAdB4OANtS5P/sVdQKqx/38tChRF
	 HNy8ouOOEFg25md0NStvmNfMVrMZaSIesv93CZouUfhTeNc4Le/A9I4qRliSwJePw5i3O
	 bpcCFZbcVcn7iCHclU1ahAD9svFpVb50lfkZtwj/h1WiFB+I/FaDek8cdWI1VwhgJy5H+
	 xSzD2Obmv5RfrDdfB0nxaDNpimGwdQPbjmMMIHjVnK0VBWW8xUR+B3Wr9b4zEHarRZbKR
	 hEu/5hDWWB4Xrsk8Hsgw1j/HtV+eloE4q0PVGcvLXpR2ycYNJwREpol/3LU7DPqVMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nl51ooZ/OAobQORbRYu8WXxDX9RUtJKuJQ6AEGQcrpk=;
	b=XHE1xBZ2Cs2VXd5VD5BgmK7vXD+6oj4Crt82zvzYQJIDIeuZQ6Ay4SfOeoXry1ZrgSmh
	 E+zTSbKDMo+9Sp17Z5MVisrxhiWypHC+/4ENtD9uHgsWOr35spPheHrdcgoz2x0Dxf+Uc
	 JnyPNhdLc1z3EQai0mcjCFbhfhdqDJ3ZoXE3kg7WYrDiPu5zQtti2IxZZKoT7tSEsYb6i
	 Ere7SRheqPYogUsWt9tYOJDilIdm7t3UPBd51Vut5/OpFE6fsOOPLUKZUZlHAF3OSVKTJ
	 SkRgJuga8K99nxGpL0GpRfBESrtL1x9zQrMb02iYuowp+NwWAgEaOWsqx0+XuBjCYZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUL72FeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216EF606A339
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 15:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUL72FeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DED1F000DA;
	Wed, 23 Dec 2026 15:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040252;
	bh=Nl51ooZ/OAobQORbRYu8WXxDX9RUtJKuJQ6AEGQcrpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oUL72FeKgZx4Mwluw4EBd/dApxQWsiD6/FZluhSPPI4iss33q23MjqO5NRMHKeL6e
	 4czg56Uea5X2hBQrNmvt3Tb0jg9VelNV9+dT3eOmBBYNV7jvx1DNo26iL9ZXWpKmIE
	 uyM5OQqm5Fa7VbXoWmERcqGb6kSu8rhN+9fJDciwPwbKV+H9sRT6t6/Cxf3xd+Ksz/
	 6vQxsr91FWXMApPJUEo6C6h6eS6FZ44r6GaEzb7uCb/QEv1tJTc+yIASnslHQfycDm
	 s7BNYXztkfae6P875CIn0be09CCOmAikLYgJnJa1DtgNdbAx6uBDKhz0wBf1iF8uOf
	 PbevOJL0YbEeg==
Message-ID: <sashiko-outbox-286350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: airoha: npu: attach passive
 devfreq scaling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222153711.369425-3-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
 <20261222153711.369425-3-ansuelsmth@gmail.com>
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
Date: Wed, 23 Dec 2026 15:37:32 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: airoha: npu: strict clock rate check fails on fixed-rate
  NPU clock
- [High] net: airoha: npu: optional passive devfreq breaks NPU probe on
  valid configs
- [High] net: airoha: fatal passive devfreq probe stalls NPU without
  cpufreq policies
- [Medium] net: airoha: use-after-free of devres ctx in
  devfreq_dev_release()
- [Medium] net: airoha: devres_find() returns NULL in devfreq callbacks
  during teardown
- [Low] net: airoha: duplicate devm_pm_opp_of_add_table() via custom
  devres wrapper
--

commit eb0ceacdf10ee1227a00e3d170243dbba3ac8ebc
Author: Christian Marangi <ansuelsmth@gmail.com>

net: airoha: npu: attach passive devfreq scaling

This commit retrieves an optional NPU clock during airoha_npu_probe() and
attaches a passive devfreq device driven by CPUfreq using the device's
OPP table.

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index c3dd252b89696..c9f51d629934c 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c

[ ... ]

> @@ -661,6 +670,104 @@ void airoha_npu_put(struct airoha_npu *npu)
>  }
>  EXPORT_SYMBOL_GPL(airoha_npu_put);
> =20
> +static void airoha_npu_devfreq_release(struct device *dev, void *res)
> +{
> +	dev_pm_opp_of_remove_table(dev);
> +}
> +
> +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned =
long *freq)
> +{
> +	struct airoha_npu_devfreq *ctx;
> +
> +	ctx =3D devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
> +	*freq =3D ctx ? clk_get_rate(ctx->clk) : 0;
> +
> +	return ctx ? 0 : -ENODEV;
> +}

[Severity: Medium]
Can devres_find() return NULL here and in airoha_npu_devfreq_target()
while devfreq callbacks are still registered during teardown?

During probe error unwinding (such as airoha_npu_run_firmware() returning
-EPROBE_DEFER) or driver unbind, devres_release_all() moves all devres
nodes off dev->devres_head onto a local todo list before release_nodes()
runs devm_devfreq_dev_release():

CPU0                              CPU1
devres_release_all()
  remove_nodes(..., &todo)
                                  cpufreq_passive_notifier_call()
                                    devfreq_set_target()
                                      airoha_npu_devfreq_get_cur_freq()
                                        devres_find()  <-- NULL (-ENODEV)
  release_nodes(..., &todo)
    devfreq_remove_device()

Concurrent cpufreq or PM QoS notifications in that window fail with
spurious -ENODEV errors, and devfreq_set_target() ignores the error from
get_cur_freq() and broadcasts transition notifiers with freqs.old =3D 0.

[ ... ]

> +	rounded_rate =3D clk_round_rate(ctx->clk, rate);
> +	if (rounded_rate < 0)
> +		return rounded_rate;
> +	if (rounded_rate !=3D rate)
> +		return -EINVAL;
> +
> +	ret =3D clk_set_rate(ctx->clk, rate);
> +	if (ret)
> +		return ret;
> +
> +	*freq =3D clk_get_rate(ctx->clk);
> +	return *freq =3D=3D rate ? 0 : -EIO;
> +}

[Severity: High]
Does this strict clock rate equality check break NPU probing on EN7581?

In drivers/clk/clk-en7523.c, en7581_register_clocks() registers
EN7523_CLK_NPU via clk_hw_register_fixed_rate() with no determine_rate or
set_rate ops, so clk_round_rate() always returns the fixed boot rate.
During devm_devfreq_add_device(), cpufreq_passive_register_notifier()
synchronously calls devfreq_update_target() -> airoha_npu_devfreq_target();
whenever the target OPP differs from the fixed boot rate, rounded_rate !=3D
rate returns -EINVAL (or *freq !=3D rate returns -EIO) and aborts
airoha_npu_probe() before firmware is loaded.

Similarly, assigning ctx->profile.initial_freq =3D clk_get_rate(clk) below
without matching an OPP causes devfreq_update_status() to fail
devfreq_get_freq_level() when the boot rate is not in operating-points-v2.

[ ... ]

> +static int airoha_npu_devfreq_probe(struct device *dev, struct clk *clk)
> +{
> +	struct airoha_npu_devfreq *ctx;
> +	struct devfreq *devfreq;
> +	int ret;
> +
> +	if (!clk || !IS_ENABLED(CONFIG_DEVFREQ_GOV_PASSIVE) ||
> +	    !IS_ENABLED(CONFIG_CPU_FREQ))
> +		return 0;

[Severity: High]
Can this IS_ENABLED() gate break NPU probing on valid kernel configs?

NET_AIROHA_NPU has no Kconfig dependency on DEVFREQ_GOV_PASSIVE or
CPUfreq drivers.  When NET_AIROHA_NPU=3Dy and DEVFREQ_GOV_PASSIVE=3Dm,
IS_ENABLED(CONFIG_DEVFREQ_GOV_PASSIVE) is true, so built-in probe calls
devm_devfreq_add_device() -> try_then_request_governor() before rootfs is
mounted; when request_module("governor_passive") fails, it returns a fatal
error that aborts airoha_npu_probe().

Likewise, IS_ENABLED(CONFIG_CPU_FREQ) does not guarantee an active
cpufreq policy because cpufreq-dt-platdev blocklists airoha,en7581 and
airoha,an7583, leaving policies dependent on optional ARM_AIROHA_SOC_CPUFREQ
and CPUFREQ_DT.  Checking IS_REACHABLE(CONFIG_DEVFREQ_GOV_PASSIVE) and
degrading gracefully instead of failing NPU probe would avoid this.

> +	ctx =3D devres_alloc(airoha_npu_devfreq_release, sizeof(*ctx), GFP_KERN=
EL);
> +	if (!ctx)
> +		return -ENOMEM;
> +
> +	ret =3D dev_pm_opp_of_add_table(dev);
> +	if (ret) {
> +		devres_free(ctx);
> +		if (ret =3D=3D -ENODEV)
> +			return 0;
> +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n"=
);
> +	}

[Severity: Low]
This manually reimplements devm_pm_opp_of_add_table() with a custom
devres release callback, and forces every devfreq callback to acquire
dev->devres_lock and walk the devres list via devres_find().  Using
devm_pm_opp_of_add_table() and storing the context in driver data for
dev_get_drvdata() would be simpler and avoid the repeated lookups.

> +	ctx->clk =3D clk;
> +	ctx->profile =3D airoha_npu_devfreq_profile;
> +	ctx->profile.initial_freq =3D clk_get_rate(clk);
> +	ctx->gov_data.parent_type =3D CPUFREQ_PARENT_DEV;
> +	/* The governor can invoke the callbacks during registration. */
> +	devres_add(dev, ctx);
> +	devfreq =3D devm_devfreq_add_device(dev, &ctx->profile, DEVFREQ_GOV_PAS=
SIVE,
> +					  &ctx->gov_data);
> +	if (IS_ERR(devfreq))
> +		return dev_err_probe(dev, PTR_ERR(devfreq), "failed to add devfreq\n");

[Severity: Medium]
Can passing devres-allocated &ctx->profile and &ctx->gov_data to
devm_devfreq_add_device() cause a use-after-free in devfreq_dev_release()?

On probe failure (for example, airoha_npu_run_firmware() returning
-EPROBE_DEFER) or driver unbind, devres_release_all() unregisters
devfreq->dev and immediately frees ctx, without waiting for
devfreq_dev_release() if another reference holds &devfreq->dev (or
unconditionally under CONFIG_DEBUG_KOBJECT_RELEASE):

CPU0                              CPU1
                                  get_device(&devfreq->dev)
devres_release_all()
  devfreq_remove_device()
    device_unregister(...)
  airoha_npu_devfreq_release()
    free_node(ctx)
                                  put_device(&devfreq->dev)
                                    devfreq_dev_release()
                                      devfreq->profile->exit
                                        <-- use-after-free

Because devfreq->node and the PM QoS notifiers are only removed inside
devfreq_dev_release(), concurrent devfreq_summary_show() or PM QoS
callbacks before final release can also dereference freed ctx->profile
and ctx->gov_data.

[ ... ]

> @@ -781,6 +893,10 @@ static int airoha_npu_probe(struct platform_device *=
pdev)
>  	if (err)
>  		return err;
> =20
> +	err =3D airoha_npu_devfreq_probe(dev, clk);
> +	if (err)
> +		return err;
> +
>  	err =3D airoha_npu_run_firmware(dev, base, &res);

[Severity: High]
Should a probe deferral from optional passive devfreq abort
airoha_npu_probe() before firmware boot and platform_set_drvdata()?

cpufreq_passive_register_notifier() returns -EPROBE_DEFER whenever any
possible CPU lacks a cpufreq policy.  If no cpufreq driver binds (such as
cpufreq.off=3D1 or ARM_AIROHA_SOC_CPUFREQ=3Dn), airoha_npu_probe() stays
deferred forever and never brings up the NPU.

Even when both NET_AIROHA_NPU=3Dy and ARM_AIROHA_SOC_CPUFREQ=3Dy are built
in, drivers/net/ initializes before drivers/cpufreq/, so airoha_npu_probe()
defers on its first attempt leaving platform drvdata NULL.  Consumers
calling airoha_npu_get() during that window receive -ENODEV instead of
-EPROBE_DEFER; mt7996_pci_probe() ignores that failure in mt76_npu_init(),
permanently losing WLAN NPU offload on boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153711.3694=
25-1-ansuelsmth@gmail.com?part=3D2
