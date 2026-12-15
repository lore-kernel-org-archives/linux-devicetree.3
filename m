Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330437;
	b=Suy/AnIgdIdtCJAichSgvDtc82mIkomq1HMjZSFBcHu420/CwE0TN07jRWmcohOSIWI4
	 4DvsLrA4HBflCsTNfE5lrMIIlfPMGakWJ2F56tdbJjJfhyfKst/pFRpXJVooCipMFiJx5
	 1kFRdFESLseyrYM7MD/LupRjUt18di0IPyNdKKc3CsjidNfopYPsHVkBI35GbfDghwZDg
	 VUfTxCZwLmeqUd1Q6m0trxmhNLNZAXnLkI9K5u2yPHwJNZ/AyYb7K3aKCkFrAR5xhDKGH
	 3lPuiq5GmrGNdM3Sp4u0iuRVk+vtxTGg355ij1/eVtFHFgWgdNjhMXNw/+C7iKwwuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+0h4BZywAo7BfN3iUHzbS8mdxrJ7REglQ4Jn7PMMUhM=;
	b=OrtI2LEisasTfs13z3mzxIRmU6MhiOb1LwjeperBkDxvfS6yCIVJBbtEbWI1tVt8+c2A
	 ZL/0EWVH5+wGfFTpqmcCdkRxQFRj0+Mes8WWoEAkMbZbHB/e8+T9Kq+UNp/Vc+TntZ8nI
	 NBUe+/rdU6TK+KlXA9tiYNrn2q0RjYwc36rl5Ovpm6+a2KN7arung95GERwdNOQMed803
	 arFi77diLwaBdOeGLlbTr9P6ofMtWU7l5+WX4lV8apTFi3kzAVBe8iiVx+nCT+aAbXuM4
	 EkPRIfqGQveZwBWdEbEyoVtvL80Eg37H0fJQ+x800ulZVk7MbyqcEToAFE1lxS/4d4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1vbQ1rY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E29606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1vbQ1rY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3500C1F00936;
	Tue, 15 Dec 2026 10:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330436;
	bh=+0h4BZywAo7BfN3iUHzbS8mdxrJ7REglQ4Jn7PMMUhM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k1vbQ1rYefEF9qjfzBIQ6rnByHwVV0y4STHlvz9kTLGYWtxojOrm2+K2+vZtLyRdX
	 34J8UwrSc7++WvXnRT7hhzhFl38VPYCJqZX6RibFjGMylepfkq+2ygnf6OYXrhMkyp
	 /mMDOcOt/GCOOhTtPQKUXPTnaDfAMo9B6qwikmx0DOZuVR4p1b6JcNlG/nDUq+nvQA
	 RYon4F9Fgnl7glmK7CwyXRdhJp4eUny44Onnn0HDqENjXc5MpC7HRuNpj7ATpdaqZt
	 uOTjFIttuaQR9whpnJ+h9CRU2Tbvby/xeSNGgjHMizZa3mceZyC8x9rYFfToTPl4sf
	 Aa4cUWoY1VLdQ==
Message-ID: <sashiko-outbox-270376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] media: qcom: camss: csid: Add support for CSID
 900
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-nord-v2-2-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
 <20261215-nord-v2-2-eba48ff9413d@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 10:27:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: qcom: camss: csid-900 cumulative AUP/RUP masks
  re-trigger earlier RDIs
- [High] media: qcom: camss: csid_configure_stream() hardcodes
  CAMSS_INIT_BUF_COUNT AUPs
- [High] media: qcom: camss: data race on addr_update and reg_update in
  csid-900
- [Medium] media: qcom: camss: csid_reset() leaves stale addr_update and
  reg_update bits
- [Medium] media: qcom: camss: csid_reset() unmasks IRQs before
  committing IRQ_CMD_CLEAR
- [Low] media: qcom: camss: CSID_BUF_DONE_IRQ_MASK not updated after
  csid_reset()
--

commit 9d56b6cf7afc00a98576d19eea7a9e0e68045e3c
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

media: qcom: camss: csid: Add support for CSID 900

Add CSID 900 hardware operations for the Nord SoC, including separate RUP
and AUP command handling, RDI stream configuration, reset, and interrupt
handling.

> diff --git a/drivers/media/platform/qcom/camss/camss-csid-900.c b/drivers=
/media/platform/qcom/camss/camss-csid-900.c
> new file mode 100644
> index 0000000000000..d6619122cc369
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/camss-csid-900.c
> @@ -0,0 +1,428 @@

[ ... ]

> +static void __csid_addr_update(struct csid_device *csid, int port_id)
> +{
> +	csid->addr_update |=3D CSID_RUP_AUP_RDI(port_id);
> +	writel(csid->addr_update, csid->base + CSID_AUP_CMD);
> +
> +	__csid_aup_rup_trigger(csid);
> +}
> +
> +static void __csid_addr_update_clear(struct csid_device *csid, int port_=
id)
> +{
> +	csid->addr_update &=3D ~CSID_RUP_AUP_RDI(port_id);
> +}
> +
> +static void __csid_reg_update(struct csid_device *csid, int port_id)
> +{
> +	csid->reg_update |=3D CSID_RUP_AUP_RDI(port_id);
> +	writel(csid->reg_update, csid->base + CSID_RUP_CMD);
> +
> +	__csid_aup_rup_trigger(csid);
> +}

[Severity: High]
Can accumulating bits in csid->addr_update and csid->reg_update re-trigger
AUP and RUP for earlier RDIs when multiple RDIs are active?

In csid_configure_stream(), earlier RDI bits stay set across iterations, so
configuring RDI 1 strobes RUP_SET with RDI 0's bits still set.  The same
happens in csid_isr() when two RDIs complete in one interrupt and the
second camss_buf_done() re-triggers the first RDI without a new buffer.

The extra strobes desynchronize the hardware write master's latched buffer
count from VFE's queued buffers, causing stale buffer writes or stalled
capture.

[ ... ]

> +static void csid_configure_stream(struct csid_device *csid, u8 enable)
> +{
> +	u8 i, k;
> +
> +	__csid_configure_rx(csid, &csid->phy);
> +
> +	for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
> +		if (csid->phy.en_vc & BIT(i)) {
> +			__csid_configure_rdi_stream(csid, enable, i, 0);
> +			__csid_configure_rx_vc(csid, 0);
> +
> +			/*
> +			 * Latch the write master buffer addresses programmed
> +			 * by the VFE with one AUP per initial buffer, then
> +			 * issue a single RUP before the RDI is started.
> +			 */
> +			for (k =3D 0; k < CAMSS_INIT_BUF_COUNT; k++)
> +				__csid_addr_update(csid, i);
> +
> +			__csid_reg_update(csid, i);
> +
> +			__csid_ctrl_rdi(csid, enable, i);
> +		}
> +	}
> +}

[Severity: High]
Does hardcoding CAMSS_INIT_BUF_COUNT calls to __csid_addr_update() break
when fewer than two buffers are queued before VIDIOC_STREAMON?

msm_video_register() leaves q->min_queued_buffers at 0, so
vfe_enable_output_v2() can program only one buffer before CSID latches two
AUPs; queueing the second buffer then issues a third addr_update in
vfe_queue_buffer_v2(), desynchronizing the hardware and software queues.

With two RDIs linked on one CSID, starting the first video node also
latches two AUPs and starts the sibling RDI before its VFE line is enabled,
and need_vc_update is already cleared when the second node starts.

[ ... ]

> +	for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
> +		if (csid->phy.en_vc & BIT(i)) {
> +			val =3D readl(csid->base + CSID_CSI2_RDIN_IRQ_STATUS(i));
> +			writel(val, csid->base + CSID_CSI2_RDIN_IRQ_CLEAR(i));
> +
> +			if (val & INFO_RUP_DONE) {
> +				__csid_addr_update_clear(csid, i);
> +				__csid_reg_update_clear(csid, i);
> +			}
> +		}
> +	}

[Severity: High]
Is there a data race on csid->addr_update and csid->reg_update between
csid_isr() and process context callers?

CPU0 (hardirq)                    CPU1 (VIDIOC_QBUF)
csid_isr()                        vfe_queue_buffer_v2()
  readl(CSID_CSI2_RDIN_IRQ_STATUS)  spin_lock_irqsave(&vfe->output_lock)
  if (val & INFO_RUP_DONE)          ops->addr_update(vfe, line->id)
                                      __csid_addr_update()
    __csid_addr_update_clear()          csid->addr_update |=3D bit
      csid->addr_update &=3D ~bit         writel(csid->addr_update, ...)
                                          <-- lost or stale update bit

vfe_queue_buffer_v2() only holds vfe->output_lock, which csid_isr() does
not take before clearing the bits, and csid_configure_stream() holds no
lock at all.  Interleaved read-modify-writes and two-step MMIO writes can
drop a pending update or re-trigger a retired one, stalling capture.

Protecting csid->addr_update, csid->reg_update, and the CMD/RUP_SET writes
with a CSID spinlock (released before camss_buf_done()) would close this
race.

[ ... ]

> +	reinit_completion(&csid->reset_complete);
> +
> +	val =3D INFO_RST_DONE | BUF_DONE_IRQ_STATUS;
> +	writel(val, csid->base + CSID_TOP_IRQ_CLEAR);
> +	writel(val, csid->base + CSID_TOP_IRQ_MASK);
> +
> +	val =3D 0;
> +	for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS_900; i++) {
> +		if (csid->phy.en_vc & BIT(i)) {
> +			/*
> +			 * Only need to clear buf done IRQ status here,
> +			 * RUP done IRQ status will be cleared once isr
> +			 * strobe generated by CSID_RST_CMD
> +			 */
> +			val |=3D BIT(BUF_DONE_IRQ_STATUS_RDI_OFFSET + i);
> +		}
> +	}
> +	writel(val, csid->base + CSID_BUF_DONE_IRQ_CLEAR);
> +	writel(val, csid->base + CSID_BUF_DONE_IRQ_MASK);

[Severity: Low]
Should CSID_BUF_DONE_IRQ_MASK also be updated in csid_configure_stream()?

csid_reset() only runs when CSID powers on (use_count 0 -> 1).  If a second
RDI link is enabled in the gap between video_prepare_streaming() and
video_device_pipeline_alloc_start(), csid_reset() does not run again, so
the new RDI stays masked and never delivers BUF_DONE interrupts.

> +
> +	/* Clear all IRQ status with CLEAR bits set */
> +	val =3D IRQ_CMD_CLEAR;
> +	writel(val, csid->base + CSID_IRQ_CMD);

[Severity: Medium]
Can unmasking CSID_TOP_IRQ_MASK and CSID_BUF_DONE_IRQ_MASK before writing
IRQ_CMD_CLEAR fire a stale interrupt?

csid_set_power() enables csid->irq before csid_reset(), and the *_IRQ_CLEAR
writes only take effect on CSID_IRQ_CMD.  A latched INFO_RST_DONE bit would
complete reset_complete before CSID_RST_CMD runs; camss-csid-gen3.c commits
IRQ_CMD_CLEAR before unmasking.

> +
> +	val =3D RST_LOCATION | RST_MODE;
> +	writel(val, csid->base + CSID_RST_CFG);
> +
> +	val =3D SELECT_HW_RST | SELECT_IRQ_RST;
> +	writel(val, csid->base + CSID_RST_CMD);

[Severity: Medium]
Should csid_reset() clear csid->addr_update and csid->reg_update?

Stream stop in vfe_disable_output() never clears a stopped RDI's bits from
those shadow masks.  If that RDI is then unlinked and another RDI starts a
new session, csid_isr() skips unlinked RDIs in csid->phy.en_vc, leaving the
stale bits set on every future AUP and RUP write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nord-v2-0-=
eba48ff9413d@oss.qualcomm.com?part=3D2
