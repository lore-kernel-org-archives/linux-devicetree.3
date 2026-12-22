Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968130;
	b=AukHyBWVkH+c7unfOo/a4hLvm6QwPHSaZy1UD1W2DkHrxXB4mWIl3u+QBRP2dCP9+KVs
	 i/lPRYx3MS1YU0jsh0xwCa2tIcs87pFYVIL5Jp97qEVRLG5OTvcGd/yFiut2LKw445BXv
	 LrpDY8KlXJcI/jZCpe/qMePZHCbzSvUF+zl9GvrM5TCWLvV7DDgSQ7wz/mW8pTQSFtMXd
	 fC1+wDv9/9CCT/G25WUh2ki6a8sP1weiSLlH5jXZzniNEAEvi3R9N5/nXxLKMfEq1MpH7
	 JOZSWe0/HGImBAtGtQLDvubl0oX246FBER+vOdeMbqwKXQb/Qq7ZWp4r0w1VmpfzPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+zVVdH+iDd0PYUusWwJJbxuNnXEQwMlELBPDjfFdDzI=;
	b=MEl2Ok6ETCuDsCbWphJAaJYfN7l9hlVKzZrFc+WrbKZuMEzDtX0CkvNoipjh9+96Nuyh
	 hVbGusmpAJnHMDBNr6dJY+v+7RPpFQrxnSyXPMa5hcFRi8w8kD+RXUwjZYYEmT23L43Pr
	 Z3O7h1lFhXW6LfPLh7iog6DPlZeUtdJOQQTPaxFqdHcZKhVM+ibNIIDWuRoIdDnFDDWEb
	 ooreLO/gxPKTASVsg6ZXXvmXannopfurHeCFfheOkZg8t4kQAmnjt1Xxs0vK9A/lK6wen
	 op+UCbews2Qxa+J2D2Y3sGnCJY+b/IAfjGPX8QtInbgdOkFUEWoPwTrjrtWQwtDbwiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l53sFybo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1A2606A31A;
	Tue, 22 Dec 2026 19:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l53sFybo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0271C1F000D9;
	Tue, 22 Dec 2026 19:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968130;
	bh=+zVVdH+iDd0PYUusWwJJbxuNnXEQwMlELBPDjfFdDzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l53sFyboTe1aKT6i4JUQExoyZU9n99m0xzKaYZs8s564QAPz8hyi8G1pa9o6jNfDx
	 UB0bk46vWSPdXqR/QP9++D0TuA3CmtfbuIyBIWAUl6fhcJjUKU5asr7TEHlG5I8tGP
	 flLbLa1IBb2i4rEzLiCOL/3RW3cFgxZJykp1g3nulqUEZ11nvpYQUjiUBaEM7wUS3k
	 nPE6+bXXYsk3BXroYo+0FgND5bdTZ/02ugNhZcTRoOGfUKlkW3lGanKhoR4b2jCWUD
	 Y+PafhwJIIXMQ/LnCIiIKw4E60SdFs7Qr66Og4ZLajJwb7u6UbUPICKYyLiGlYY6zB
	 bNXihCoukpePg==
Message-ID: <sashiko-outbox-284884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] pmdomain: qcom: add CPRv4 power domain driver
 for IPQ8074
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222191825.1086039-3-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-3-robimarko@gmail.com>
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
Date: Tue, 22 Dec 2026 19:35:29 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] pmdomain: qcom: cpr4: missing remove callback causes UAF on
  supplier unbind
- [Medium] pmdomain: qcom: cpr4: 32-bit operands passed to do_div()
  break 32-bit builds
- [Medium] pmdomain: qcom: APM and voltage desync on partial failure in
  cpr_commit_state()
- [Medium] pmdomain: qcom: corner->last_uV mutated before commit in
  cpr_irq_handler()
- [Medium] pmdomain: qcom: unrolled-back corner and loop disable in
  cpr_set_performance_state()
- [Medium] pmdomain: qcom: dev_err_probe() on probed provider leaks
  deferred_probe_reason
- [Medium] pmdomain: qcom: cpr4: TOCTOU UAF between dev_get_regmap() and
  device_link_add()
- [Low] pmdomain: qcom: cpr4: int pointer passed for u32 in
  cpr_populate_fuse_common()
- [Low] pmdomain: qcom: cpr4: shared static ipq8074_fuse_corners mutated
  during probe
- [Low] pmdomain: qcom: cpr4: kernel-doc errors in
  cpr4_corner_init/cpr_commit_state
- [Low] pmdomain: qcom: cpr4: unused variables and split __free in
  cpr4_corner_init()
- [Low] pmdomain: qcom: split __free(kfree) declaration of cdata in
  cpr4_corner_init()
- [Low] pmdomain: qcom: unshifted fields compared to shifted GENMASK in
  cpr4.c
- [Low] pmdomain: qcom: unchecked ring_osc_idx from NVMEM in
  cpr_populate_ring_osc_idx()
- [Low] pmdomain: qcom: ignore negative errors in
  cpr_check_vreg_constraints()
- [Low] pmdomain: qcom: 32-bit multiplication before s64 cast in
  cpr4_adjust_quot()
- [Low] pmdomain: qcom: cpr4: cpr_thread_init() returns -EINVAL on OOM
- [Low] pmdomain: qcom: cpr4: int pointer passed to
  nvmem_cell_read_variable_le_u32()
--

commit 67488e9e0c4aa4c35ca9579e74782bf62def91c2
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

This commit adds a power domain driver for the Qualcomm CPRv4 controller
on IPQ8074, mapping CPU OPPs to voltage corners and adjusting the APSS
supply in a software closed loop.

Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@lin=
aro.org

> diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.c
> new file mode 100644
> index 0000000000000..ec3a1f1388db6
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr4.c
> @@ -0,0 +1,2268 @@

[ ... ]

> +	for (; fuse_corner < end; fuse_corner++, cpr_fuse++) {
> +		ret =3D nvmem_cell_read_variable_le_u32(dev, cpr_fuse->ring_osc, &data=
);
> +		if (ret)
> +			return ret;
> +		fuse_corner->ring_osc_idx =3D data;
> +	}

[Severity: Low]
Should cpr_populate_ring_osc_idx() validate that data < CPR4_RO_COUNT?

If a device tree nvmem cell is wider than 4 bits and returns a value >=3D 1=
6,
cpr_fuse_corner_init() will read past the 16-entry ro_scaling_factor row,
cpr_corner_restore() will write out-of-range MMIO offsets, and BIT(ro_sel)
can shift past the width of unsigned long.

[ ... ]

> +	/* Populate target quotient by scaling */
> +	ret =3D nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient, &fuse_=
corner->quot);
> +	if (ret)
> +		return ret;

[Severity: Low]
fuse_corner->quot is signed int, while nvmem_cell_read_variable_le_u32()
expects a u32 pointer.  Should this read into a local u32 first like the
other nvmem reads in this file to avoid Sparse and -Wpointer-sign warnings?

[Severity: Low]
Does passing &fuse_corner->quot here cause a pointer signedness mismatch
with nvmem_cell_read_variable_le_u32(struct device *, const char *, u32 *)?
Reading into a temporary u32 variable avoids the type mismatch.

[ ... ]

> +	ret =3D regulator_is_supported_voltage(vreg, f->min_uV, f->min_uV);
> +	if (!ret) {
> +		dev_err(dev, "min uV: %d not supported by regulator\n",
> +			f->min_uV);
> +		return -EINVAL;
> +	}
> +
> +	ret =3D regulator_is_supported_voltage(vreg, f->max_uV, f->max_uV);
> +	if (!ret) {
> +		dev_err(dev, "max uV: %d not supported by regulator\n",
> +			f->max_uV);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should cpr_check_vreg_constraints() check ret <=3D 0 instead of !ret?

regulator_is_supported_voltage() can return a negative errno when the
regulator lacks REGULATOR_CHANGE_VOLTAGE and regulator_get_voltage() fails,
which !ret silently treats as supported.

[ ... ]

> +	if (drv->apm &&
> +	    ((drv->last_uV < drv->desc->apm_threshold &&
> +	      new_uV >=3D drv->desc->apm_threshold) ||
> +	     (drv->last_uV >=3D drv->desc->apm_threshold &&
> +	      new_uV < drv->desc->apm_threshold))) {
> +		ret =3D regulator_set_voltage(drv->vreg,
> +					    drv->desc->apm_threshold,
> +					    drv->desc->apm_threshold);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D drv->desc->apm_switch(drv,
> +					 new_uV >=3D drv->desc->apm_threshold);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D regulator_set_voltage(drv->vreg, new_uV, new_uV);
> +	if (ret) {
> +		dev_err_ratelimited(drv->dev, "failed to set voltage %d: %d\n", new_uV=
, ret);
> +		return ret;
> +	}
> +
> +	drv->last_uV =3D new_uV;

[Severity: Medium]
Can a partial failure while crossing apm_threshold leave drv->last_uV and
the hardware APM mux out of sync?

If regulator_set_voltage(drv->vreg, apm_threshold, apm_threshold) and
apm_switch() succeed, and the final regulator_set_voltage(drv->vreg,
new_uV, new_uV) fails, the hardware is at apm_threshold with APM already
switched to the destination rail while drv->last_uV still holds the old
voltage.  Because cpr_commit_state() infers the APM state solely from
drv->last_uV, a later transition back to the old side can skip switching
APM back and drive VDD_APCC across the threshold while SRAM stays powered
by the wrong rail.

[ ... ]

> +	for (i =3D 0; i < drv->desc->num_threads; i++)
> +		cpr_scale(&drv->threads[i], dir);
> +
> +	/* ACK only when the regulator moved by a voltage step. */
> +	ret =3D cpr_commit_state(thread);
> +	if (ret || drv->last_uV =3D=3D last_uV)
> +		cpr_irq_clr_nack(thread);
> +	else
> +		cpr_irq_clr_ack(thread);

[Severity: Medium]
Should corner->last_uV be rolled back when cpr_commit_state() fails in
cpr_irq_handler()?

cpr_scale() overwrites corner->last_uV before cpr_commit_state() runs.  If
cpr_commit_state() returns an error, the handler NACKs the controller while
leaving corner->last_uV shifted by drv->vreg_step, so later interrupts or
OPP changes step from or restore an unapplied voltage.

[ ... ]

> +	/* Init and save gcnt */
> +	drv->gcnt =3D drv->ref_clk_khz * desc->gcnt_us;
> +	do_div(drv->gcnt, 1000);
> +
> +	/* Program the delay count for the timer */
> +	val =3D drv->ref_clk_khz * desc->timer_delay_us;
> +	do_div(val, 1000);

[Severity: Medium]
Does passing 32-bit operands to do_div() break 32-bit builds?

CONFIG_QCOM_CPR4 depends on ARCH_QCOM || COMPILE_TEST without restricting
to 64-bit, but do_div() requires a 64-bit uint64_t dividend on 32-bit
architectures.  Here drv->gcnt and val are u32, and cpr4_init_parameters()
similarly passes unsigned int drv->ref_clk_khz to do_div().

In addition, cpr4_init_parameters() truncates clk_get_rate(clk) to unsigned
int before dividing by 1000, and drv->ref_clk_khz * desc->timer_delay_us
multiplies in 32-bit arithmetic before dividing.  Using plain division or
64-bit div_u64() fixes both the build failure and the pre-division
overflow.

[ ... ]

> +	cpr_ctl_disable(thread);
> +
> +	cpr_irq_clr(thread);
> +	if (thread->corner !=3D corner)
> +		cpr_corner_restore(thread, corner);
> +
> +	ret =3D cpr_commit_state(thread);
> +	if (ret)
> +		goto unlock;
> +
> +	cpr_ctl_enable(thread);
> +unlock:

[Severity: Medium]
If cpr_commit_state() fails in cpr_set_performance_state(), should the
previous corner and CPR loop state be restored?

As written, cpr_ctl_disable() clears LOOP_EN and IRQ_EN and
cpr_corner_restore() updates thread->corner and the GCNT, RO_MASK, and
TARGET_QUOT registers before cpr_commit_state().  On error, the hardware
stays programmed for the failed target corner with closed-loop regulation
disabled until another transition succeeds.

[ ... ]

> +	temp =3D (s64)(ring_osc_factor * volt_closed_loop);
> +	return (int)div_s64(temp, 1000000);

[Severity: Low]
Does parenthesizing (ring_osc_factor * volt_closed_loop) evaluate the
product in 32-bit signed int arithmetic before casting to s64?

Casting an operand before multiplying ((s64)ring_osc_factor *
volt_closed_loop) avoids 32-bit overflow for larger adjustment values.

[ ... ]

> +/**
> + * cpr4_corner_init() - Calculate and set-up corners for the CPR HW
> + * @thread: Structure holding CPR thread-specific parameters
> + *
> + * This function calculates all the corner parameters by comparing
> + * and interpolating the values read from the various set-points
> + * read from the fuses (also called "fuse corners") to generate and
> + * program to the CPR a lookup table that describes each voltage
> + * step, mapped to a performance level (or corner number).
> + *
> + * Return: Zero for success, negative number on error
> + */
> +static int cpr4_corner_init(struct cpr_thread *thread, struct device *cp=
u_dev)

[Severity: Low]
This kernel-doc comment omits the @cpu_dev parameter, which triggers a W=3D1
kernel-doc warning.  Also, the kernel-doc comment for cpr_commit_state()
documents non-existent IRQ_SUCCESS and IRQ_NONE return values instead of 0
or a negative errno.

[ ... ]

> +	struct corner_data *cdata __free(kfree) =3D NULL;
> +	struct dev_pm_opp *opp;
> +	u32 ring_osc_mask =3D CPR4_RO_MASK, min_quotient =3D U32_MAX;
> +	u64 freq;
> +
> +	if (thread->num_corners > tdesc->num_corner_levels)
> +		return dev_err_probe(drv->dev, -EINVAL,
> +				     "too many CPR performance levels\n");
> +
> +	corner =3D thread->corners;
> +	prev_corner =3D &thread->corners[0];
> +
> +	cdata =3D kcalloc(thread->num_corners, sizeof(*cdata), GFP_KERNEL);

[Severity: Low]
This isn't a bug, but cdata is allocated unconditionally outside any loop
or branch, so per cleanup.h conventions it can be declared and initialized
in a single statement at the kcalloc() call.

[ ... ]

> +		ring_osc_mask &=3D (u16)(~BIT(fuse->ring_osc_idx));

[Severity: Low]
Are ring_osc_mask and min_quotient in cpr4_corner_init() dead variables?
Both are updated in the corner loop but never read afterwards, which
triggers W=3D1 -Wunused-but-set-variable warnings.

[ ... ]

> +	if (desc->timer_cons_up > CPR4_THRESH_CONS_UP_MASK ||
> +	    desc->timer_cons_down > CPR4_THRESH_CONS_DOWN_MASK ||
> +	    desc->up_threshold > CPR4_THRESH_UP_THRESH_MASK ||
> +	    desc->down_threshold > CPR4_THRESH_DOWN_THRESH_MASK ||
> +	    desc->idle_clocks > CPR4_CPR_CTL_IDLE_CLOCKS_MASK ||
> +	    desc->count_mode > CPR4_CPR_CTL_COUNT_MODE_MASK ||
> +	    desc->count_repeat > CPR4_CPR_CTL_COUNT_REPEAT_MASK)
> +		return -EINVAL;

[Severity: Low]
Should these checks compare against FIELD_MAX() (or use !FIELD_FIT())
instead of the shifted register masks?

Comparing unshifted u8 fields against shifted GENMASK values makes the
checks against masks above 255 tautologically false (triggering W=3D1
warnings) and allows out-of-range values to be silently truncated by
FIELD_PREP() in cpr_configure().  cpr_thread_init() has the same issue for
tdesc->step_quot_init_max against CPR4_CPR_STEP_QUOT_MAX_MASK.

[ ... ]

> +	cpu_clk =3D clk_get(cpu_dev, NULL);
> +	if (IS_ERR(cpu_clk))
> +		return dev_err_probe(drv->dev, PTR_ERR(cpu_clk), "could not get CPU cl=
ock\n");

[Severity: Medium]
Does calling dev_err_probe(drv->dev, ...) here leak
drv->dev->p->deferred_probe_reason?

cpr4_find_initial_corner() (as well as cpr_pd_attach_dev() and
cpr4_corner_init()) runs from genpd->attach_dev() after cpr_probe() for
drv->dev has already succeeded.  When clk_get(cpu_dev, NULL) returns
-EPROBE_DEFER because the APSS clock device has not probed yet,
dev_err_probe() stores a kasprintf() string on drv->dev, which is already
bound and not on deferred_probe_pending_list, so it is never freed and the
reason is not recorded on the attaching consumer device.  Using dev_err()
(or dev_dbg() for -EPROBE_DEFER) avoids this.

[ ... ]

> +	thread->pd.name =3D devm_kasprintf(drv->dev, GFP_KERNEL,
> +					 "%s_thread%d",
> +					 drv->dev->of_node->full_name,
> +					 thread->id);
> +	if (!thread->pd.name)
> +		return -EINVAL;

[Severity: Low]
Should this return -ENOMEM instead of -EINVAL when devm_kasprintf() fails?

[ ... ]

> +		drv->apm =3D dev_get_regmap(&apcs_pdev->dev, NULL);
> +		if (!drv->apm) {
> +			put_device(&apcs_pdev->dev);
> +			return -EPROBE_DEFER;
> +		}
> +
> +		link =3D device_link_add(dev, &apcs_pdev->dev,
> +				       DL_FLAG_AUTOREMOVE_CONSUMER);
> +		put_device(&apcs_pdev->dev);
> +		if (!link)
> +			return -ENOMEM;
> +
> +		if (!desc->apm_switch)
> +			return -EINVAL;
> +
> +		if (desc->apm_init) {
> +			ret =3D desc->apm_init(drv);
> +			if (ret)
> +				return ret;
> +		}

[Severity: Medium]
Can qcom_apcs_ipc unbind between dev_get_regmap() and device_link_add(),
causing a use-after-free in desc->apm_init()?

CPU0                              CPU1
cpr_probe()
  dev_get_regmap(&apcs_pdev->dev)
                                  qcom_apcs_ipc unbind
                                    devres_release_all()
                                      /* frees drv->apm */
  device_link_add(...)
  desc->apm_init(drv)
    regmap_write(drv->apm, ...)   <-- use-after-free

dev_get_regmap() returns a borrowed pointer without taking a reference or
blocking supplier unbind, and device_link_add() still succeeds with a
dormant or unbinding link if the supplier has already started unbinding.
Adding and verifying the managed device link before borrowing the regmap
closes this window.

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(ipq8074_fuse_corners); i++) {
> +		ipq8074_fuse_corners[i].volt_oloop_adjust =3D
> +			adj ? ipq8074_oloop_adj_uV[i] : 0;
> +		ipq8074_fuse_corners[i].volt_cloop_adjust =3D
> +			adj ? ipq8074_cloop_adj_uV[i] : 0;
> +	}

[Severity: Low]
Should ipq8074_fuse_corners[] be kept const rather than mutated in place
during probe?

Both ipq8074_cpr_init_fuse_data() here and cpr_populate_fuse_common()
(rounding fdata->min_uV and fdata->max_uV) write to this shared static
match-data array without synchronization.  Storing per-instance adjustments
and rounded limits in per-device state avoids mutating shared match data.

[ ... ]

> +static struct platform_driver cpr4_driver =3D {
> +	.probe		=3D cpr_probe,
> +	.driver		=3D {
> +		.name	=3D "qcom-cpr4",
> +		.of_match_table =3D cpr4_match_table,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: High]
As reported by Julius Bairaktaris on v1 [1], can unbinding qcom_apcs_ipc
still unbind qcom-cpr4 and cause a use-after-free?

cpr_probe() creates a managed device link (DL_FLAG_AUTOREMOVE_CONSUMER) to
the APCS device, whose driver qcom_apcs_ipc_driver has a .remove callback
and does not suppress sysfs unbind.  Unbinding qcom_apcs_ipc calls
device_links_unbind_consumers() -> device_release_driver_internal() on
qcom-cpr4, bypassing suppress_bind_attrs.

Because cpr4_driver has no .remove callback and no devm teardown for
of_genpd_add_provider_onecell(), pm_genpd_init(), debugfs, the CPR loop,
or regulator_enable(), devres frees drv->threads (embedding struct
generic_pm_domain) while it remains in gpd_list and attached to CPU
devices, causing a use-after-free on the next OPP transition or genpd
traversal.

[1] https://lore.kernel.org/r/20261205140000.cpr4-unbind.julius@bairaktaris=
.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222191825.1086=
039-1-robimarko@gmail.com?part=3D2
