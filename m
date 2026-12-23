Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058971;
	b=Xz0Kbqbhb2iAveUvc7qDfjjNZmnOIMkZt3MDvPAw6HBFprudUNTgwtNVlvCjPfWRdBIH
	 //PFavjEuLmJi/Q0+d/6SjP7H+/urcJ+FOf16d0ppeRNTTVf+Qr2C1VqaR6K6JVnJMO/e
	 KnnisSjx1uq/4zGTck0JnU5/NHbg9yskmDp2171Ji5PXYWDFIepYN+sJp9vVRZTcda3Rn
	 hE6CWl2ZONv0ovZrW74ASkOIVWiffyP2Nz5Sib5TIdpE8CEDK/1ugisW39Ffy4Fpycbvz
	 aAa1Met/hS9ImE1e4+Xq2xmZF9QcgmFPHLnaCSD1QNyuN8LJarj7r0HoexrG3ZB1RqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tMKwiR4Hod7tcllyTBOANahosFzgmZv5dmD07sJB1UQ=;
	b=AFMLampsecId//y1eahFWkbNIpV2Y634iURnlYGHf6KWwxKvnVr7+PcmHRVq0xnfSUHH
	 nVyGGnHIIFi0WXrGgY0nk08Ckb6aFEnwagZYU3PJIZrZ6cTEfvbTqwo4ZiJysQGtgymiP
	 vxj+h9iu3ZA89R0/H+H7+Db00ekhjIc+FSanprxqXjqVid0JPB4J0r6l0XzGYdaQUfS4z
	 OINZWbqjan67Jm734nkVDCbmBIo3uyTn1jthhn5l+ow7VNqHHPzjXrKYe2KOtFSEm2kl8
	 GBhqEJGgnuj1ejTszLzAjcLcIIc86/nJ347UcUpT/2FK60HVmSHF6x2hPkcXXeYquLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIa+mZQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C000606A31A;
	Wed, 23 Dec 2026 20:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIa+mZQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328071F000D9;
	Wed, 23 Dec 2026 20:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058971;
	bh=tMKwiR4Hod7tcllyTBOANahosFzgmZv5dmD07sJB1UQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIa+mZQ5R5Dnmwx60niT2gcMoxncNO/BcWAtz0xXRRuxfEfRmPBDIV11k1q+y7acK
	 8crSnmUEZAq2r1OVAyqYrP0Egv1FAqDYlsSVnpLDCRgwkA63t7O776ZdnriMYqrV5C
	 eOki3nU2PYEJvie+HQPX0JoeKljkAJm0a4EITLfrcSrHw5iy5qAMfDNMZ+xaQ0FtWe
	 t4CePTV4ulF06qmsNgDxzM3B90Ab1glqw/MVel8e50xoKaAgYXwgHmceERWXRaCV1I
	 1SY4mYr61Tc27Ze95dF88Nq9tmx65R4Gp6UzhxvVas5F1DEiQhK9e4cHpNf6+Dri3N
	 90/o6koqAgnkA==
Message-ID: <sashiko-outbox-286589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] pmdomain: qcom: add CPRv4 power domain driver
 for IPQ8074
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223203117.1652562-3-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
 <20261223203117.1652562-3-robimarko@gmail.com>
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
Date: Wed, 23 Dec 2026 20:49:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pmdomain: qcom: stale IRQ status not cleared before unmasking
  in cpr4
- [Low] pmdomain: qcom: 32-bit truncation and missing bound check in
  cpr_interpolate()
- [Low] pmdomain: qcom: missing enable-state rollback in cpr_enable()
  and cpr_switch()
- [Low] pmdomain: qcom: persistent device link leak in cpr_get_apm() on
  -ENODEV
--

commit 6cf2a087b08703e60453949348bd8b86fbc8c2ce
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

This commit adds the Qualcomm CPRv4 power domain driver for IPQ8074, derivi=
ng
voltage limits and ring oscillator targets from SoC fuses and exposing them=
 as
genpd performance states with software closed-loop voltage scaling and array
power mux switching.

Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@lin=
aro.org

> diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.c
> new file mode 100644
> index 0000000000000..fcb64402981bc
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr4.c

[ ... ]

> +static int cpr_interpolate(const struct corner *corner, int step_volt)
> +{
> +	u64 f_high, f_low, f_diff;
> +	int uV_high, uV_low, uV;
> +	u64 temp;
> +	const struct fuse_corner *fuse, *prev_fuse;
> +
> +	fuse =3D corner->fuse_corner;
> +	prev_fuse =3D fuse - 1;
> +
> +	f_high =3D fuse->max_freq;
> +	f_low =3D prev_fuse->max_freq;
> +	/*
> +	 * Interpolate between the fused voltages, not between their clamps:
> +	 * the corner's own limits are applied to the result.
> +	 */
> +	uV_high =3D fuse->ol_uV;
> +	uV_low =3D prev_fuse->ol_uV;
> +	f_diff =3D fuse->max_freq - corner->freq;
> +
> +	/*
> +	 * Don't interpolate in the wrong direction. This could happen
> +	 * if the adjusted fuse voltage overlaps with the previous fuse's
> +	 * adjusted voltage.
> +	 */
> +	if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corner->fre=
q)
> +		return corner->uV;
> +
> +	temp =3D f_diff * (uV_high - uV_low);
> +	temp =3D div64_ul(temp, f_high - f_low);
> +
> +	uV =3D uV_high - temp;
> +	return roundup(uV, step_volt);
> +}

[Severity: Low]
Can div64_ul() truncate the frequency span on 32-bit builds, and should
cpr_interpolate() also check corner->freq < f_low?

On 32-bit architectures, div64_ul() maps to div_u64() and narrows the u64
divisor (f_high - f_low) to 32 bits, unlike cpr_quot_adjust() right above
which uses div64_u64().  Also, omitting the corner->freq < f_low check lets=
 a
corner below prev_fuse->max_freq extrapolate uV below prev_fuse->ol_uV.

[ ... ]

> +static void cpr_ctl_disable(struct cpr_thread *thread)
> +{
> +	cpr_irq_set(thread, 0);
> +	cpr_irq_clr(thread);
> +
> +	cpr_masked_write(thread, CPR4_REG_CPR_CTL,
> +			 CPR4_CPR_CTL_LOOP_EN_MASK, 0);
> +}

[Severity: Medium]
Can a stale CPR interrupt from the previous corner fire after a corner
transition and apply a spurious voltage step?

cpr_ctl_disable() writes CPR4_REG_IRQ_CLEAR before clearing
CPR4_CPR_CTL_LOOP_EN_MASK and without waiting for an in-flight measurement =
to
stop, so a measurement can still finish and latch CPR4_REG_IRQ_STATUS and
CPR4_REG_RESULT0 for the old corner.

When cpr_set_performance_state() or cpr4_find_initial_corner() then calls
cpr_commit_state(), cpr_irq_set() unmasks interrupts without clearing stale
status first.  Once cpr_ctl_enable() runs, cpr_irq_handler() can apply a
spurious step (even stepping down on an upward transition) from stale RESUL=
T0.

Clearing the interrupt status after disabling the loop and before unmasking,
as cpr_switch() and drivers/pmdomain/qcom/cpr.c do, would avoid this.

[ ... ]

> +static int cpr_switch(struct cpr_drv *drv)
> +{
> +	int i, ret;
> +	bool enabled =3D false;
> +
> +	for (i =3D 0; i < drv->desc->num_threads && !enabled; i++)
> +		enabled =3D drv->threads[i].enabled;
> +
> +	dev_vdbg(drv->dev, "%s: enabled =3D %d\n", __func__, enabled);
> +
> +	if (enabled =3D=3D drv->enabled)
> +		return 0;
> +
> +	if (enabled) {
> +		ret =3D regulator_enable(drv->vreg);
> +		if (ret)
> +			return ret;
> +
> +		drv->enabled =3D enabled;
> +
> +		for (i =3D 0; i < drv->desc->num_threads; i++)
> +			if (drv->threads[i].corner)
> +				break;
> +
> +		if (i < drv->desc->num_threads) {
> +			cpr_irq_clr(&drv->threads[i]);
> +
> +			ret =3D cpr_commit_state(&drv->threads[i], false);
> +			if (ret) {
> +				drv->enabled =3D false;
> +				regulator_disable(drv->vreg);
> +				return ret;
> +			}
> +			cpr_ctl_enable(&drv->threads[i]);
> +		}
> +	} else {
> +		for (i =3D 0; i < drv->desc->num_threads && !enabled; i++)
> +			cpr_ctl_disable(&drv->threads[i]);
> +
> +		drv->enabled =3D enabled;
> +
> +		ret =3D regulator_disable(drv->vreg);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * cpr_enable() - Enables a CPR thread
> + * @thread: Structure holding CPR thread-specific parameters
> + *
> + * Return: Zero for success or negative number on errors.
> + */
> +static int cpr_enable(struct cpr_thread *thread)
> +{
> +	struct cpr_drv *drv =3D thread->drv;
> +	int ret;
> +
> +	dev_dbg(drv->dev, "Enabling thread %d\n", thread->id);
> +
> +	mutex_lock(&drv->lock);
> +
> +	thread->enabled =3D true;
> +	ret =3D cpr_switch(thread->drv);
> +
> +	mutex_unlock(&drv->lock);
> +
> +	return ret;
> +}
> +
> +/**
> + * cpr_disable() - Disables a CPR thread
> + * @thread: Structure holding CPR thread-specific parameters
> + *
> + * Return: Zero for success or negative number on errors.
> + */
> +static int cpr_disable(struct cpr_thread *thread)
> +{
> +	struct cpr_drv *drv =3D thread->drv;
> +	int ret;
> +
> +	dev_dbg(drv->dev, "Disabling thread %d\n", thread->id);
> +
> +	mutex_lock(&drv->lock);
> +
> +	thread->enabled =3D false;
> +	ret =3D cpr_switch(thread->drv);
> +
> +	mutex_unlock(&drv->lock);
> +
> +	return ret;
> +}

[Severity: Low]
Should thread->enabled and drv->enabled be rolled back when cpr_switch() or
regulator_disable() fails?

cpr_enable() leaves thread->enabled set if cpr_switch() fails, and
cpr_disable() and cpr_switch() clear thread->enabled and drv->enabled before
regulator_disable() succeeds.  After a failed disable, a retry exits early
while a later cpr_enable() imbalances the regulator enable count.

Separately, the enable path in cpr_switch() breaks on the first thread with=
 a
non-NULL corner, so multi-thread setups would only enable that one thread.

[ ... ]

> +	/* Exclude APCS unbind until the link protects its managed regmap. */
> +	guard(device)(&apcs->dev);
> +	if (apcs->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> +		return -EPROBE_DEFER;
> +
> +	if (!device_link_add(dev, &apcs->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> +		return -EINVAL;
> +
> +	drv->apm =3D dev_get_regmap(&apcs->dev, NULL);
> +	if (!drv->apm)
> +		return -ENODEV;

[Severity: Low]
Does cpr_get_apm() leak the device link when dev_get_regmap() returns NULL?

DL_FLAG_AUTOPROBE_CONSUMER creates a persistent managed link that probe
failure does not auto-remove.  Checking dev_get_regmap() before
device_link_add() while holding guard(device)(&apcs->dev) avoids leaving the
link behind on the -ENODEV error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.1652=
562-1-robimarko@gmail.com?part=3D2
