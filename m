Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510424;
	b=XmF+EB3oY0aanWn1KPl47VXXPf9x0XzfPgF9LhGbpDzmTwBUGmxBCY7DLEtPnALDq14P
	 RwJQQ7qMxSNElUS5yIxAvy332FXuB5fFkVfuIKRvWw2dIlX8S/SbgLZQ8EMHqy4wOao4B
	 VjGFUpT5FC/NxQChaY/avRjEgqr0ZFkQmUqE4yrtHL54TLxo9dADlRZFe/TdTrzQMlpH0
	 A3RteZAVwuUdw/KczhO+kyhEYq5i7wD54AsiQl1Rhd7LqUZx54/CwZ5MTtZr6cyph+0qj
	 nMuBKpfWn8IAF2XVXRd+ZP+GW3nI2cKEohYR1lVnU73db0Ma1AtovckabZ1V4NMBDnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zx604Bq5yngIPQKbR3mPR7Stof5BUcc7KLupqP3TPOE=;
	b=Fx/FvU8uduqvT2H2J9iPx7tTflV7iP2qMhTZWJwKLupjtN796u4+2UeanCKrSmgR8iGs
	 HXElcF2kktVWfK4lTfhfGI47N1P3ab4GUxQr5bsT8anmoG1CiQSeWS8CKMFIY05ZasCDk
	 rvlM9L/OkmVpp8cX693H01TnsXEmrFOL446BhVtjhbr+9C/dD3z3bQUt71fp81ALsUB3R
	 ozTsCeSBmG5Z+sJBtqbotKI42z5WwdhbqQN/3FK3+nA75vApsCg06Tlr7zyupDkj4G/9c
	 V9/gHjCxJvB2blslU6sRVpLvK5EdpshXA3aG4lFvRqwfZaLEha3hNZidXuOC+L91YWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/6sGdyJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB4A606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/6sGdyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50E51F01564;
	Thu, 17 Dec 2026 12:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510424;
	bh=zx604Bq5yngIPQKbR3mPR7Stof5BUcc7KLupqP3TPOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D/6sGdyJ4RvBn+iu+CFX+VKij1qUzSzFZjj4oYGGBzlrexKrwtt4qCTSe2W/MtWXK
	 qZ5/eNQIveQ39nJmppdnECirRBP0+i4oNYgEyRCCpPxaKN2R/1wPLQS6b3nsHpxBan
	 qlRQ84jcrJk6UgT9aNg9Y3GNAdzFuu4ruTmSJWuL+2OYMqqmGGaYybaDvmWWSvYL+3
	 GMuFHq9gjhokOK9lbZfLwkd/3iQqf4qRbxv6IKc0bbmOOfE9JlH+lLdyR9T2t14ejj
	 Xq7vsTizsgltjWXdm8Uy0OUgYvLKWLrBX8hJsD1Lw6Ie3k4qkyYrLgwOPJ5l+XUef9
	 OZXpItOLGghkA==
Message-ID: <sashiko-outbox-275210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/10] ptp: qcom: Add PTP driver for the Qualcomm TSC
 hardware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-4-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-4-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:03 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] ptp: qcom: one-shot adjfine() burst and over-advertised max_adj
- [High] ptp: qcom: sub-resolution negative ppb truncates period to 0
- [High] ptp: qcom: torn 64-bit counter read in qcom_tsc_read_time()
- [Medium] ptp: qcom: uninitialized PHC at probe and skipped config in
  qcom_tsc_settime()
- [Medium] ptp: qcom: dynamic drift ignores DRIFT_DYNAMIC_EN state
- [Medium] ptp: qcom: zero-margin DRIFT_TIMEOUT_US() and immediate busy
  poll
- [Medium] ptp: qcom: missing DRIFT_STATUS busy check in
  qcom_tsc_drift_correction()
- [Medium] ptp: qcom: ahb_clk and devres leak in
  qcom_tsc_enable_clocks()
- [Medium] ptp: qcom: stale drift and counter state left active on
  driver remove
- [Medium] ptp: qcom: multi-ms polling under tsc->lock stalls
  gettime64() readers
- [Low] ptp: qcom: deprecated gettime64() used instead of gettimex64()
- [Low] ptp: qcom: 64-bit tv_sec truncated to u32 in qcom_tsc_split_ts()
- [Low] ptp: qcom: unchecked qcom_tsc_read_time() return in
  qcom_tsc_settime()
--

commit f6795c9a8a124698cab83d6fbb04b113635bd84e
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

ptp: qcom: Add PTP driver for the Qualcomm TSC hardware

Add a PTP Hardware Clock driver for the Qualcomm Timestamp Counter (TSC)
hardware found on Qualcomm SA8775P, QDU1000, and Nord SoCs.

> diff --git a/drivers/ptp/ptp_qcom_tsc.c b/drivers/ptp/ptp_qcom_tsc.c
> new file mode 100644
> index 0000000000000..82ddbdd63389d
> --- /dev/null
> +++ b/drivers/ptp/ptp_qcom_tsc.c

[ ... ]

> +static int qcom_tsc_read_time(struct qcom_tsc *tsc, struct timespec64 *t=
s)
> +{
> +	const struct qcom_tsc_regs *regs =3D tsc->soc->reg_layout;
> +	u32 hi, lo;
> +
> +	if (!qcom_tsc_is_enabled(tsc))
> +		return -EINVAL;
> +
> +	hi =3D readl_relaxed(tsc->base + regs->read_cntcv_hi);
> +	lo =3D readl_relaxed(tsc->base + regs->read_cntcv_lo);

[Severity: High]
Can these two 32-bit reads tear across a counter rollover?

Without a hi-lo-hi retry loop, a rollover of read_cntcv_lo between the two
MMIO reads produces a timestamp off by 1 second on QDU1000 or ~4.295 seconds
on SA8775P and Nord.  Because qcom_tsc_settime() and qcom_tsc_update_offset=
()
feed this value back into hardware offset or counter reload writes, a single
torn read can permanently shift the hardware clock.

[ ... ]

> +static void qcom_tsc_split_ts(struct qcom_tsc *tsc, struct timespec64 ts=
, u32 *hi, u32 *lo)
> +{
> +	if (tsc->soc->rollover) {
> +		*hi =3D ts.tv_sec;
> +		*lo =3D ts.tv_nsec;

[Severity: Low]
Does *hi =3D ts.tv_sec silently truncate 64-bit seconds on QDU1000?

ptp_clock_settime() and ADJ_SETOFFSET validate timestamps with
timespec64_valid_settod(), which permits tv_sec above U32_MAX, so values
past U32_MAX wrap modulo 2^32 and return 0 instead of -ERANGE or -EINVAL.

[ ... ]

> +static int qcom_tsc_enable_clocks(struct qcom_tsc *tsc)
> +{
> +	int ret;
> +
> +	if (tsc->clocks_enabled)
> +		return 0;
> +
> +	ret =3D clk_prepare_enable(tsc->ahb_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->a=
hb_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(tsc->cntr_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->c=
ntr_clk);
> +	if (ret)
> +		return ret;
> +
> +	tsc->clocks_enabled =3D true;

[Severity: Medium]
Can a failure enabling cntr_clk leak ahb_clk enable counts and devres nodes?

Because qcom_tsc_enable_clocks() is called at runtime from qcom_tsc_settime=
()
rather than probe, returning an error after enabling ahb_clk does not unwind
devres while tsc->clocks_enabled remains false.  Each subsequent
clock_settime() retry re-enables ahb_clk and allocates another devres action
until driver unbind.  Disabling ahb_clk on the error path and managing clock
teardown in qcom_ptp_tsc_remove() would avoid both leaks.

[ ... ]

> +	if (qcom_tsc_is_enabled(tsc)) {
> +		qcom_tsc_read_time(tsc, &tod);
> +		ret =3D qcom_tsc_update_offset(tsc, timespec64_sub(*ts, tod));
> +		mutex_unlock(&tsc->lock);
> +		return ret;
> +	}

[Severity: Low]
Should the return value of qcom_tsc_read_time() be checked here?

qcom_tsc_read_time() re-reads control_cntcr and returns -EINVAL without
initializing tod if BIT(0) is clear, which would pass uninitialized stack
data into timespec64_sub() and write a corrupted offset on QDU1000 and Nord.

[ ... ]

> +static int qcom_tsc_drift_correction(struct qcom_tsc *tsc, long scaled_p=
pm)
> +{
> +	const struct qcom_tsc_soc_data *soc =3D tsc->soc;
> +	const struct qcom_tsc_regs *regs =3D soc->reg_layout;
> +	long ppb =3D scaled_ppm_to_ppb(scaled_ppm);
> +	u64 period, incval =3D 0;
> +	u32 regval =3D 0, subperiod;
> +
> +	if (ppb =3D=3D 0)
> +		return 0;

[Severity: High]
Does qcom_tsc_drift_correction() violate the adjfine() contract on SA8775P
and QDU1000?

Triggering BIT(0) of drift_correct_cmd runs a blocking one-shot jump/swallow
burst and returns the counter to nominal 0 ppb once complete, while
ptp_clock_adjtime() saves ptp->dialed_frequency =3D tx->freq assuming a
persistent frequency change.  A single adjfine() therefore fails to sustain
frequency lock, and servos calling adjfine() faster than 1 Hz apply a full
1-second-equivalent shift on every call.

In addition, qcom_ptp_info.max_adj is hardcoded to 9999999 ppb for all SoCs,
but clamping period to DRIFT_MAX_RES (0x1FFFF) saturates QDU1000 at 262142
ppb and SA8775P at 8388544 ppb instead of rejecting larger requests with
-ERANGE.

> +	if (ppb < 0) {
> +		ppb =3D -ppb;
> +		regval &=3D ~DRIFT_JUMP_SWALLOW;
> +
> +		period =3D div_u64(ppb, soc->cntr_res);
> +		if (period >=3D DRIFT_MAX_RES)
> +			period =3D DRIFT_MAX_RES;
> +	} else {
> +		regval |=3D DRIFT_JUMP_SWALLOW;
> +
> +		period =3D div_u64(ppb, soc->cntr_res);
> +		if (period >=3D DRIFT_MAX_RES) {
> +			period =3D DRIFT_MAX_RES;
> +			incval =3D soc->cntr_res * 2;
> +		} else if (ppb < soc->cntr_res) {
> +			incval =3D soc->cntr_res + ppb;
> +			period =3D 1;
> +		} else {
> +			incval =3D soc->cntr_res * 2;
> +		}
> +	}

[Severity: High]
What happens in the negative branch when 0 < -ppb < soc->cntr_res?

For fine negative adjustments such as -63..-1 ppb on SA8775P (cntr_res =3D =
64)
or -1 ppb on QDU1000 (cntr_res =3D 2), div_u64(ppb, soc->cntr_res) truncates
period to 0 while incval stays 0, yet the function still writes period =3D 0
and asserts BIT(0) in drift_correct_cmd.  This drops fine negative frequency
steering during steady-state discipline and triggers a zero-period hardware
drift command that may hang until readl_poll_timeout() returns -ETIMEDOUT.

[ ... ]

> +	/* Update jump/swallow, period, subperiod */
> +	writel_relaxed(regval, tsc->base + regs->drift_correct_duration);
> +
> +	writel_relaxed(incval, tsc->base + regs->drift_correct_incr_val);
> +
> +	/* Trigger the drift correction */
> +	regval =3D readl_relaxed(tsc->base + regs->drift_correct_cmd);
> +	regval |=3D BIT(0);
> +	writel_relaxed(regval, tsc->base + regs->drift_correct_cmd);

[Severity: Medium]
Should qcom_tsc_drift_correction() check that BIT(1) (DRIFT_STATUS) is clear
before modifying drift registers and asserting BIT(0)?

If a previous adjfine() timed out or returned while the hardware drift
operation was still running, the next call clobbers drift_correct_duration
and drift_correct_incr_val and re-triggers BIT(0) mid-operation.

> +	return readl_poll_timeout(tsc->base + regs->drift_correct_cmd, regval,
> +				  !(regval & BIT(1)), DRIFT_INTERVAL_US,
> +				  DRIFT_TIMEOUT_US(period, subperiod, soc->cntr_res));
> +}

[Severity: Medium]
Can DRIFT_TIMEOUT_US() time out spuriously on SA8775P, and can this poll
return before hardware starts?

DRIFT_TIMEOUT_US() computes div_u64((u64)(period) * (subperiod) * (cntr_res=
),
NSEC_PER_USEC) with a 5000 us floor, truncating the nominal duration downwa=
rd
with zero margin once it exceeds 5 ms (at DRIFT_MAX_RES on SA8775P,
33,554,176 ns truncates to 33,554 us).  In addition, readl_poll_timeout()
reads drift_correct_cmd immediately after writel_relaxed(BIT(0)) with no
initial delay, so it can observe BIT(1) still clear before it asserts across
the clock domain crossing and return 0 prematurely.

[ ... ]

> +	cmd =3D readl_relaxed(tsc->base + regs->drift_correct_cmd);
> +
> +	if (ppb =3D=3D 0) {
> +		if (cmd & DRIFT_STATUS)
> +			return qcom_tsc_disable_dynamic_drift(tsc, cmd);
> +
> +		return 0;
> +	}
> +
> +	subperiod =3D NSEC_PER_SEC / ppb;
> +	subperiod =3D clamp_val(subperiod, DYNAMIC_DRIFT_MIN_SUBPERIOD, DYNAMIC=
_DRIFT_SUBPERIOD_MASK);
> +
> +	duration =3D readl_relaxed(tsc->base + regs->drift_correct_duration);
> +
> +	if ((cmd & DRIFT_STATUS) && qcom_tsc_dynamic_drift_type_matches(duratio=
n, neg_adj)) {
> +		writel_relaxed(FIELD_PREP(DYNAMIC_DRIFT_SUBPERIOD_MASK, subperiod),
> +			       tsc->base + regs->drift_correct_duration_2);
> +		return 0;
> +	}
> +
> +	if (cmd & DRIFT_STATUS) {
> +		ret =3D qcom_tsc_disable_dynamic_drift(tsc, cmd);
> +		if (ret)
> +			return ret;
> +
> +		cmd =3D readl_relaxed(tsc->base + regs->drift_correct_cmd);
> +	}
> +
> +	qcom_tsc_program_dynamic_drift(tsc, duration, neg_adj, subperiod);
> +	qcom_tsc_set_dynamic_drift_enable(tsc, cmd, true);

[Severity: Medium]
What happens if a second adjfine() arrives after DRIFT_DYNAMIC_EN is set but
before DRIFT_STATUS asserts across the clock domain crossing?

qcom_tsc_set_dynamic_drift_enable(..., true) returns without waiting for
DRIFT_STATUS, yet subsequent calls only test cmd & DRIFT_STATUS.  In that
window, adjfine(0) returns without clearing DRIFT_DYNAMIC_EN (leaving the
clock drifting indefinitely), and a direction-changing call reprograms the
drift registers while DRIFT_DYNAMIC_EN is still active.  Testing
DRIFT_STATUS | DRIFT_DYNAMIC_EN avoids both cases.

[ ... ]

> +static int qcom_tsc_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
> +{
> +	struct qcom_tsc *tsc =3D container_of(ptp, struct qcom_tsc, ptp_info);
> +	int ret;
> +
> +	mutex_lock(&tsc->lock);
> +
> +	if (!tsc->clocks_enabled) {
> +		mutex_unlock(&tsc->lock);
> +		return -EINVAL;
> +	}
> +
> +	if (tsc->soc->dynamic_drift_correction)
> +		ret =3D qcom_tsc_dynamic_drift_correction(tsc, scaled_ppm);
> +	else
> +		ret =3D qcom_tsc_drift_correction(tsc, scaled_ppm);
> +	mutex_unlock(&tsc->lock);

[Severity: Medium]
Does holding tsc->lock across the multi-millisecond polling waits stall
concurrent clock readers?

qcom_tsc_drift_correction() can poll for up to 33.55 ms on SA8775P (1.57 ms
on QDU1000) and qcom_tsc_disable_dynamic_drift() for up to 1 ms on Nord.
Concurrent qcom_tsc_gettime() calls block on tsc->lock for the entire wait,
inflating the ktime_get_real_ts64() sample window in ptp_sys_offset().
Polling with DRIFT_INTERVAL_US =3D 10 also expands to usleep_range(3, 10),
producing thousands of hrtimer wakeups over a multi-millisecond wait.

[ ... ]

> +static struct ptp_clock_info qcom_ptp_info =3D {
> +	.owner		=3D THIS_MODULE,
> +	.name		=3D "PTP_QCOM_TSC",
> +	.max_adj	=3D 9999999,
> +	.adjfine	=3D qcom_tsc_adjfine,
> +	.adjtime	=3D qcom_tsc_adjtime,
> +	.gettime64      =3D qcom_tsc_gettime,
> +	.settime64      =3D qcom_tsc_settime,
> +};

[Severity: Low]
Can this implement gettimex64 instead of the deprecated gettime64 callback?

Leaving gettimex64 NULL causes PTP_SYS_OFFSET_EXTENDED and
PTP_SYS_OFFSET_EXTENDED2 ioctls to return -EOPNOTSUPP.

[ ... ]

> +	/* Both clocks are enabled on first use, when the counter is set */
> +	tsc->ahb_clk =3D devm_clk_get(&pdev->dev, "ahb");
> +	if (IS_ERR(tsc->ahb_clk))
> +		return PTR_ERR(tsc->ahb_clk);
> +
> +	tsc->cntr_clk =3D devm_clk_get(&pdev->dev, "cntr");
> +	if (IS_ERR(tsc->cntr_clk))
> +		return PTR_ERR(tsc->cntr_clk);
> +
> +	tsc->ptp_info =3D qcom_ptp_info;
> +
> +	tsc->ptp =3D ptp_clock_register(&tsc->ptp_info, &pdev->dev);

[Severity: Medium]
Should the clocks and counter be usable immediately after probe instead of
requiring a prior clock_settime()?

Exposing /dev/ptpN while tsc->clocks_enabled is false causes gettime64(),
adjtime(), adjfine(), and virtual clock creation (ptp_vclock_register() ->
ptp_vclock_sample()) to fail with -EINVAL until userspace calls
clock_settime().  Additionally, if control_cntcr BIT(0) is already set at
probe time (e.g., from firmware), the first qcom_tsc_settime() takes the
qcom_tsc_is_enabled() early return and skips PULSE_WIDTH_MASK and
ROLLOVER_VAL configuration.

[ ... ]

> +static void qcom_ptp_tsc_remove(struct platform_device *pdev)
> +{
> +	struct qcom_tsc *tsc =3D platform_get_drvdata(pdev);
> +
> +	if (tsc && tsc->ptp) {
> +		ptp_clock_unregister(tsc->ptp);
> +		tsc->ptp =3D NULL;
> +	}
> +}

[Severity: Medium]
Does qcom_ptp_tsc_remove() leave DRIFT_DYNAMIC_EN and control_cntcr BIT(0)
latched across unbind/rebind or module reload?

When the clocks are re-enabled after re-probe on Nord, any latched
DRIFT_DYNAMIC_EN resumes slewing the hardware counter while the new PTP
clock reports dialed_frequency =3D=3D 0, and qcom_tsc_settime() skips
PULSE_WIDTH_MASK and ROLLOVER_VAL setup because control_cntcr BIT(0) is
still set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D4
