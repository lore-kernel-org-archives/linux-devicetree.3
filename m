Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604733;
	b=sZgHVjizbBhf1e2qr+UNWw+AAoR2ltsvRlAJaE6zeViPXkZUniQg+xPisW4TW9SLSXsp
	 MSGO1MYk4fPwP94S2cL1MvREnKwpxCn+aEpA1/2QqAI1dvqo+efaABCPfIQj76OyCu15y
	 /7w3/zGPcUt+nXyU0Tf8PdGz52RHwSjfkcnWETchGI7TOqTkVSosy8zbuyyhaRevHKcT9
	 C6FX/6GIe8tdZaJktDJI0AHy9xeNYULmBNSa9kIRALo9CmTDvjb8auORDRL2vdo0XyFXB
	 ZQfwkMQzymUbn6OL2uInsYtGcI1+UaT/y6C1FqwR6nFo1mEVzsHURUuYN3ZEg+LB+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X25MtEoQZixI8UbCtHtIDVLNjezd2GA+aC1LDR0Nf6g=;
	b=WmWGCpujTCAEpSvVBFd9+Xn7H8PL81Q8Ukmv6iIuV+krYJ7/YMUefmg5n1psH5neki1x
	 7LbT4ZTPNKzsH1rBe56Z0fH9fsBpsOXB3BlBBLNiSXoDYziqjSK3Uc2rM4WEZo4WYjOr5
	 sOJGLqxvZAuvJVby61cprZr4agyu9ClsSfZAw8E98Bm/KA1jflBwT8tN+17k04jbcTc3J
	 X3ic8aa7xVsHX+DFYTLJ35J70C00qFn8EzVEFp9GMI1bOcpPOdj27XcueOb9eRZOp46+o
	 OcOJxwrcHC788j/82OyyjBPK6u15eXL1EQ8PC9ZMaNYYV1sE09013DS9Ckbh3NNIwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFONnog8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DB7606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFONnog8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF95D1F000DB;
	Fri, 18 Dec 2026 14:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604733;
	bh=X25MtEoQZixI8UbCtHtIDVLNjezd2GA+aC1LDR0Nf6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OFONnog8CFamWlYSEPBKcMCtvr+IBoyPm07YlsMTDs6kIl03bWDJOOwbHizpGkDYh
	 SOU1vEzBGUwNjELd/kevWvrD7tmMm7hTK/qlGczGrz6z+WICKiLGxu8YmYzzJHbx2U
	 mJH0oG0eHWKa4MTZ3yfQi8CMvCLx4vkkEWgdNgy4JjHATXNbClDVPDu1GTwxltzixJ
	 zqSEc1NCNcK6O9qJk9tHKN/TE8FlQVrGMMVNl0NspEdoapwHvJvB3J9fjyh8iFWV8F
	 8NVLtcbkZApM6z2wahUHMIcsV7mv3SQwkq96CURRu/jOctZB3ohEsVf2s7wimEvKWP
	 o7ikDi/QzFdeA==
Message-ID: <sashiko-outbox-277943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/10] interconnect: qcom: cam-icc: add the Titan
 camera NoC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261218141704.3506896-5-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-5-atanas.filipov@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 14:38:52 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] interconnect: qcom: cam-icc: enabling clocks without OPP rail
  vote
- [Medium] interconnect: qcom: broken error rollback in
  qcom_cam_icc_set_axi_rate()
- [Medium] interconnect: qcom: leaked axi_clk min_rate in
  qcom_cam_icc_config_clks()
- [Medium] interconnect: qcom: cam-icc: leaked OPP/rail votes in
  qcom_cam_icc_remove()
- [Medium] interconnect: qcom: cam-icc: unmasked IRQ and IRQ_HANDLED
  drop while unpowered
- [Medium] interconnect: qcom: cam-icc: missing MMIO readback before
  clock gating
- [Medium] interconnect: qcom: cam-icc: unsynchronized OPP drop in
  qcom_cam_icc_commit()
--

commit 1db54fe4ba0c9d3df277368459acd7b01a0353ce
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

interconnect: qcom: cam-icc: add the Titan camera NoC driver

This commit adds an interconnect provider driver for the Qualcomm Titan
camera NoC, scaling the camera NoC AXI and AHB clocks and rail OPP levels
from aggregated bandwidth votes while programming QoS and error interrupts
on runtime resume.

> diff --git a/drivers/interconnect/qcom/cam-icc.c b/drivers/interconnect/q=
com/cam-icc.c
> new file mode 100644
> index 0000000000000..9ee547e9d016c
> --- /dev/null
> +++ b/drivers/interconnect/qcom/cam-icc.c

[ ... ]

> +	if (!rate) {
> +		old =3D clk_get_rate(camnoc->axi_clk);
> +
> +		/*
> +		 * Set the lowest OPP before the OPP table is disabled. The OPP
> +		 * core keeps the last OPP as the current one, so the next vote
> +		 * is then handled as a scale up and the rails are voted before
> +		 * the clock is raised.
> +		 */
> +		opp =3D dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
> +		if (IS_ERR(opp))
> +			return PTR_ERR(opp);
> +
> +		ret =3D dev_pm_opp_set_opp(camnoc->dev, opp);
> +		dev_pm_opp_put(opp);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D clk_set_min_rate(camnoc->axi_clk, 0);
> +		if (ret)
> +			goto err_restore_opp;
> +
> +		ret =3D clk_set_rate(camnoc->axi_clk, 0);
> +		if (ret)
> +			goto err_restore_opp;
> +
> +		ret =3D dev_pm_opp_set_rate(camnoc->dev, 0);
> +		if (ret)
> +			goto err_restore_opp;
> +
> +		return 0;
> +	}

[Severity: Medium]
Can dev_pm_opp_set_rate(camnoc->dev, 0) drop the required rail votes while
qcom_cam_icc_irq() is actively clocking the camera NoC?

qcom_cam_icc_commit() runs under icc_commit_lock without acquiring
camnoc->lock, while qcom_cam_icc_irq() holds camnoc->lock and enables
axi_clk across MMIO accesses whenever camnoc->powered is true:

CPU0                                  CPU1
qcom_cam_icc_irq()
  mutex_lock(&camnoc->lock)
  qcom_cam_icc_access_on()
    clk_prepare_enable(axi_clk)
                                      qcom_cam_icc_commit()
                                        qcom_cam_icc_set_axi_rate(0)
                                          clk_set_rate(axi_clk, 0)
                                          dev_pm_opp_set_rate(dev, 0)
                                            <-- drops rail votes to 0
  readl(camnoc->base + ...)
    <-- 400 MHz axi_clk without SVS_L1

On SA8775P, ftbl_cam_cc_camnoc_axi_clk_src has only a 400 MHz PLL entry
and no 19.2 MHz XO entry, so clk_set_rate(axi_clk, 0) leaves the clock at
400 MHz while dev_pm_opp_set_rate(dev, 0) drops the MMCX and MXC votes
from SVS_L1 to MIN_SVS.  Serializing OPP/clock updates with camnoc->lock
would prevent the rail vote from being dropped mid-access.

[ ... ]

> +err_restore_opp:
> +	if (!dev_pm_opp_set_rate(camnoc->dev, old)) {
> +		clk_set_min_rate(camnoc->axi_clk, old);
> +		clk_set_rate(camnoc->axi_clk, old);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can this rollback leave the OPP table and axi_clk out of sync with
camnoc->axi_rate?

If old is 0, dev_pm_opp_set_rate(camnoc->dev, 0) disables the OPP table
and returns 0, finishing the teardown on an error path.  If another
consumer raised the shared axi_clk above the max OPP, dev_pm_opp_set_rate()
returns -ERANGE with no floor fallback and skips clock restoration.

Because old is read via clk_get_rate() instead of camnoc->axi_rate, it can
also pin axi_clk to another consumer's rate and overwrite what
qcom_cam_icc_config_clks() programmed.

On error, qcom_cam_icc_update() leaves camnoc->axi_rate unchanged, so the
rollback commit from icc_set_bw() returns early without repairing the
hardware.  Restoring from camnoc->axi_rate using the ceil/floor OPP lookup
would keep hardware and software state aligned.

[ ... ]

> +static int qcom_cam_icc_access_on(struct qcom_cam_icc *camnoc)
> +{
> +	int ret;
> +
> +	ret =3D clk_prepare_enable(camnoc->ahb_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(camnoc->axi_clk);
> +	if (ret)
> +		clk_disable_unprepare(camnoc->ahb_clk);
> +
> +	return ret;
> +}

[Severity: High]
Does qcom_cam_icc_access_on() enable PLL-sourced clocks without holding an
OPP rail voltage vote?

Via fw_devlink, consumers such as camss runtime-resume camnoc->dev before
casting bandwidth votes, and drop votes to zero before suspend.  On
SA8775P, cam_cc_camnoc_axi_clk_src and cam_cc_slow_ahb_clk_src have no
19.2 MHz XO entry (400 MHz and 80 MHz only) and require SVS_L1 on MMCX and
MXC.

After a zero-bandwidth vote disables the OPP table, the next runtime resume
calls qcom_cam_icc_program() -> qcom_cam_icc_access_on() while no SVS_L1
vote is active, unparking those RCGs at 400 MHz and 80 MHz off CAM_CC_PLL0.
That violates voltage-before-frequency requirements and risks clock halt
timeouts or bus hangs.

[ ... ]

> +	qcom_cam_icc_qos_init(camnoc);
> +	qcom_cam_icc_irq_init(camnoc);
> +	camnoc->powered =3D true;
> +
> +	qcom_cam_icc_access_off(camnoc);

[Severity: Medium]
Should a readl() from camnoc->base flush the posted MMIO writes before
qcom_cam_icc_access_off() gates the clocks?

On ARM64, writel() has no post-write barrier on Device-nGnRE mappings, so
clock-gating writes to the separate camcc peripheral can race ahead of the
last writes to camnoc->base in qcom_cam_icc_irq_init() (and similarly after
writing sbm->clear_reg in qcom_cam_icc_irq()).  That risks dropping the
SBM enable/clear writes or stalling the AHB transaction.

[ ... ]

> +	mutex_lock(&camnoc->lock);
> +
> +	if (!camnoc->powered) {
> +		ret =3D IRQ_HANDLED;
> +		goto out;
> +	}

[Severity: Medium]
Can returning IRQ_HANDLED without clearing the hardware status drop faults
or livelock when !camnoc->powered?

qcom_cam_icc_irq_request() leaves the IRQ enabled while camnoc->powered is
false, and qcom_cam_icc_runtime_suspend() clears camnoc->powered without
masking SBM interrupts or disabling the IRQ.  Since the top GDSC is shared
with other camera blocks, CAMNOC can still raise faults while suspended.

On edge-triggered setups, leaving ERL and SBM uncleared keeps the fault
line latched high and blocks further rising-edge interrupts until resume.
On a level-triggered line, returning IRQ_HANDLED defeats spurious-IRQ
detection and unmasks the IRQF_ONESHOT IRQ, causing an IRQ storm.

[ ... ]

> +static int qcom_cam_icc_config_clks(struct device *dev, struct opp_table=
 *opp_table,
> +				    struct dev_pm_opp *opp, void *data, bool scaling_down)
> +{
> +	struct qcom_cam_icc *camnoc =3D dev_get_drvdata(dev);
> +	unsigned long freq =3D dev_pm_opp_get_freq(opp);
> +	int ret;
> +
> +	ret =3D clk_set_min_rate(camnoc->axi_clk, freq);
> +	if (ret)
> +		return ret;
> +
> +	return clk_set_rate(camnoc->axi_clk, freq);
> +}

[Severity: Medium]
Does this leak the new axi_clk min_rate floor if clk_set_rate() fails?

Unlike the ahb_clk path in qcom_cam_icc_update(), this returns the error
without restoring the previous min_rate.  Since qcom_cam_icc_update() leaves
camnoc->axi_rate unchanged on failure, icc_set_bw()'s rollback returns early
and leaves the stale min_rate and raised rail OPPs applied.

[ ... ]

> +static void qcom_cam_icc_remove(struct platform_device *pdev)
> +{
> +	struct qcom_cam_icc *camnoc =3D platform_get_drvdata(pdev);
> +
> +	icc_provider_deregister(&camnoc->provider);
> +	icc_nodes_remove(&camnoc->provider);
> +}

[Severity: Medium]
Does qcom_cam_icc_remove() leak active OPP rail performance-state votes?

If the driver is unbound while a vote is still active (for example, via the
interconnect debugfs client or if icc_put() fails to clear bandwidth),
devres removes the OPP table and detaches the rail power domains without
calling _disable_opp_table().

genpd_dev_pm_detach() only clears default_pstate, leaving the rail genpd
pinned at the elevated performance state until another consumer updates it.
Calling qcom_cam_icc_update(camnoc, 0, 0) here would drop the active vote.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141704.3506=
896-1-atanas.filipov@oss.qualcomm.com?part=3D4
