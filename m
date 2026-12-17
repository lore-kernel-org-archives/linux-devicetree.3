Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489492;
	b=FAI44NFTSEZ0BlFGDR4HDMtFRDuv5D5qBIhFzQInwUfO0e92TNzPnM1YELriQTMP7Coj
	 9L91ulpHq2+N1TOgyROQjpS0BsQhPMB3jF2RKlQsxBvH3o8FFOfBakbebU+v6oYh5d3CW
	 AxS+fxlPK/MH9v6xGOlYDiOnhv+bxCqXk4riZH5iTYxQrPCTgnszp6z8uJImBq8XaZMVw
	 eiqJpxf6VyULBJ0NBMaTzcBOwqwCFiteqD3aTXsEg7JOMf0R4I4VYRTN/6d8ci5QoCPJx
	 FbTAxJ+z3cajvLstotCj/LLjlI2SUzp4N89De7KX+pvtzEK5PXX83TZfn1IhRAOfejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6HAOxRDid4zLvuSyo02vJ60ZNV80hzf5qJlKru3ASXo=;
	b=XkOs1xxUxk0U3BdbfzQKjx4pDo0v9Q158T+a1AcCrTeEydl8qsvsq8t0vHC2pnwFEKCF
	 6mCvnxABV1jgKQoM+1vdVw5qi4mUifDGD7N0vhlUK7EjMfB+/1NjSVhZKt1esznhNcQcV
	 zYZRR1gMJlDuItMgfUA1RUEQIQ6bIdmDvQ+hC5NDRAhP09kIRN1de9a1y3nI3uB5IHusT
	 U7cION9X0N8JTmPEJti/XXlvrJ6Zap09mkFPVCV9jwsDextqwHDzPf2hVw6M5sZSl55jG
	 5fAQqbyLp1Z6l+xxnnKJMUWWzRq61BGkKimq2l6d8E6BFTkPYPrLMmbqkmq8rJnGaww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyR8qZMq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EB8606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyR8qZMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FE31F00936;
	Thu, 17 Dec 2026 06:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489492;
	bh=6HAOxRDid4zLvuSyo02vJ60ZNV80hzf5qJlKru3ASXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IyR8qZMqSgR0Zd+7eJlY14S/+LkN41wyosAzzxztY2FxlrsjO2Sk96NDvsf4Dmdab
	 n2yZLUzfOtvKwUBrhjDedT4AExyEu6QJwkMGkSibLbvPy+GI1Yb5hq+cxuG7yTVOAK
	 5IOnWParbDJ8DDE183N+in76WlAteixZcwdVGGtV4wFxT7w5CaObv3MgusF6giuy3N
	 ffjb2si0JG1LQCFiM9JrSCj61ooX8RW1rK8XuvrJ1Ayuky03rcpF0hDTwicTxSzOK7
	 Cq/6bIevgK12KnzdamNLWnIlpRpVlN163xSNikTxHN59mPIEK6O3vs/76BAvNbtMSs
	 nXsNazkfgtDuw==
Message-ID: <sashiko-outbox-274610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive
 devfreq scaling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216063717.1771359-3-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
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
Date: Thu, 17 Dec 2026 06:38:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: airoha: mandatory devfreq/OPP breaks airoha_npu_probe()
- [High] net: airoha: npu: optional DT/Kconfig absence breaks probe or
  uses NULL clk
- [High] net: airoha: npu: devfreq/clk probe after NPU boot lacks halt
  rollback
- [High] net: airoha: npu: premature drvdata publish before devfreq
  probe causes UAF
- [Medium] net: airoha: npu: target() ignores flags, OPP rounding and
  *freq update
--

commit e0e53b3eb7a1d06a7f91267b1df4850debd13b33
Author: Christian Marangi <ansuelsmth@gmail.com>

net: airoha: npu: attach passive devfreq scaling

This commit acquires the optional NPU clock, parses the device's OPP table,
and attaches a passive devfreq device in airoha_npu_probe() so the NPU
frequency scales with the CPU.

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index edec6b1118956..533c97b74dfdf 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c

[ ... ]

> @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
>  }
>  EXPORT_SYMBOL_GPL(airoha_npu_put);

[ ... ]

> +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *=
freq,
> +				     u32 flags)
> +{
> +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> +
> +	return clk_set_rate(npu->clk, *freq);
> +}

[ ... ]

> +static struct devfreq_dev_profile airoha_npu_devfreq_profile =3D {
> +	.target =3D airoha_npu_devfreq_target,
> +	.get_dev_status =3D airoha_npu_devfreq_get_dev_status,
> +	.get_cur_freq =3D airoha_npu_devfreq_get_cur_freq
> +};

[Severity: Medium]
Should airoha_npu_devfreq_target() use devfreq_recommended_opp() to round
*freq according to flags and update *freq with the chosen or achieved rate?

devfreq_update_target() clamps frequencies against sysfs min_freq/max_freq
using DEVFREQ_FLAG_LEAST_UPPER_BOUND, and governor_passive falls back to
linear interpolation when required-opps are absent.  Without rounding *freq
to a valid OPP, devfreq_set_target() passes an unrounded rate to
devfreq_update_status(), which fails devfreq_get_freq_level(), logs
transition warnings, and stores the unrounded rate in devfreq->previous_fre=
q.

Also, airoha_npu_devfreq_profile.initial_freq is left at 0, so previous_freq
and last_status.current_frequency start at 0 instead of the initial clock
rate.  In addition, EN7523_CLK_NPU is registered as a fixed-rate clock in
drivers/clk/clk-en7523.c, so clk_set_rate() returns 0 without changing the
hardware rate, causing devfreq to report transitions that did not happen
unless *freq is updated from the actual rate.

> +static int airoha_npu_devfreq_probe(struct device *dev)
> +{
> +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> +	struct devfreq *devfreq;
> +	int ret;
> +
> +	npu->clk =3D devm_clk_get_optional_enabled(dev, NULL);
> +	if (IS_ERR(npu->clk))
> +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");

[Severity: High]
Should this return early when npu->clk is NULL instead of continuing to
register devfreq?

Both clocks and operating-points-v2 are optional in
Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml.  If a DTB
provides operating-points-v2 without clocks, devm_clk_get_optional_enabled()
returns NULL and devfreq registers on a NULL clock where clk_get_rate(NULL)
always returns 0 and clk_set_rate(NULL, *freq) silently succeeds as a no-op.

Conversely, on existing DTBs that omit operating-points-v2,
devm_pm_opp_of_add_table() returns -ENODEV and aborts airoha_npu_probe(),
breaking DT backwards compatibility and Ethernet PPE / mt76 WLAN offload.

> +	ret =3D devm_pm_opp_of_add_table(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n"=
);
> +
> +	npu->gov_data.parent_type =3D CPUFREQ_PARENT_DEV;
> +	devfreq =3D devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> +
> +	return PTR_ERR_OR_ZERO(devfreq);
> +}

[Severity: High]
Can missing Kconfig options or CPUfreq policies prevent airoha_npu_probe()
from binding at all?

NET_AIROHA_NPU does not select or depend on PM_OPP, PM_DEVFREQ,
DEVFREQ_GOV_PASSIVE, CPU_FREQ, or ARM_AIROHA_SOC_CPUFREQ.  When
CONFIG_PM_OPP or CONFIG_PM_DEVFREQ is disabled, devm_pm_opp_of_add_table()
returns -EOPNOTSUPP and devm_devfreq_add_device() returns -ENOSYS; when
CONFIG_DEVFREQ_GOV_PASSIVE is disabled, governor lookup fails; and when
CONFIG_CPU_FREQ or CONFIG_ARM_AIROHA_SOC_CPUFREQ is disabled,
cpufreq_passive_register_notifier() permanently returns -EPROBE_DEFER
because airoha,en7581 and airoha,an7583 are blocklisted in
drivers/cpufreq/cpufreq-dt-platdev.c.

Because airoha_npu_probe() propagates these errors, the NPU never binds and
both airoha_ppe_offload_setup() and mt76_npu_init() fail to acquire it,
demoting hardware-offloaded traffic to the CPU software path.  Making
passive devfreq attachment optional or aligning Kconfig and degrading
gracefully would avoid breaking core NPU probing.

[ ... ]

> @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *p=
dev)
> =20
>  	platform_set_drvdata(pdev, npu);
> =20
> -	return 0;
> +	return airoha_npu_devfreq_probe(dev);
>  }

[Severity: High]
Does running airoha_npu_devfreq_probe() after booting the NPU cores leave
them running without rollback on failure or deferred probe?

By this point airoha_npu_probe() has already uploaded firmware into DRAM
and REG_NPU_LOCAL_SRAM, slept over 200ms, started all 8 NPU cores via
REG_CR_BOOT_TRIGGER, and issued a mailbox command, all before npu->clk is
acquired and enabled.  During normal boot,
cpufreq_passive_register_notifier() routinely returns -EPROBE_DEFER while
airoha-cpufreq asynchronously registers cpufreq-dt.

On error or deferral, devres tears down IRQs, MMIO mappings, and npu
without halting or resetting the 8 running cores.  Each deferred probe retry
then overwrites live instruction DRAM and local SRAM via memcpy_toio()
while the cores are executing, and repeats the firmware upload and sleeps.
Acquiring npu->clk before MMIO/firmware setup and halting the cores on
rollback (or decoupling deferrable devfreq setup from NPU boot) would avoid
this.

[Severity: High]
Can calling platform_set_drvdata() before airoha_npu_devfreq_probe() cause a
use-after-free on struct airoha_npu?

CPU0                                CPU1
airoha_npu_probe()
  platform_set_drvdata(pdev, npu)
  airoha_npu_devfreq_probe()
    /* sleeps, then returns err */
                                    mt76_npu_init()
                                      airoha_npu_get()
                                        platform_get_drvdata(pdev)
                                        device_link_add(...)
  really_probe()
    device_links_no_driver()
    device_unbind_cleanup()
      devres_release_all()
        /* frees npu */
                                      npu->ops.*()  <-- use-after-free

airoha_npu_get() reads platform_get_drvdata(pdev) without holding
device_lock(&pdev->dev) or checking device_is_bound(&pdev->dev), and
device_link_add() succeeds while the supplier is still probing.  When
airoha_npu_devfreq_probe() then fails or returns -EPROBE_DEFER,
device_links_no_driver() only marks the link DL_STATE_DORMANT without
unbinding consumers, and devres_release_all() frees npu and its regmap and
MMIO mappings while the consumer still holds and dereferences npu.

Since devfreq callbacks also use dev_get_drvdata(), airoha_npu_get() needs
to serialize with probe (for example via device_lock() and
device_is_bound()) or separate consumer publication from internal drvdata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216063717.1771=
359-1-ansuelsmth@gmail.com?part=3D2
