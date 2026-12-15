Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342303;
	b=o/kPcdJEO/5AWD2gOIlnMCSihVhJAQ+V/A6u9BlZDhuK02F1zTlhu4XkZKpGjstPJEhj
	 RBDF0lPoVHFQ2W8IPqSLIYiieXgXiZ/gbVgjMlPtJLDrzVCKeqKMZC6InHxD6LRjY2pee
	 wOq9L/ZyXlWWpTz4gq1g5jUKvWSTDrgT4vsEJJuK608DO/5BclfVilv2YLjqcKCHpDadS
	 vdiJ6em00G/D6kyy/QOj2pLgtxJvsPhhoeSRcLNC6KY8PcT0Ckreof/j4TcYxhvGNfdBQ
	 Wiaw0aGC0G+SLK7W7ESatA/3vGud2HRXP/80K58M//IZs96tZyCCDPW9RsoMgZYss7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zOppL7uAva++JqrI3pmfhlou0q4TQRTplp7VpLZ9DPE=;
	b=xGxtGcmj8rdpZY7HSl6TeZgZXnJnfBvg7CxuX8VjT63gsdRgkNm0g6vv5jA0eHWJOG0I
	 NDLZhAWDS+4qZC3oO6d7kRMoyMYyz8i931MfojeIBAnL/EapbU5Woj2uuKNWmelLZvM7O
	 SX3o11ijTFaGpe3maxTZ5hWseXmoW+mOaCVm59phkXfSCTwbDlWJdkVun3Ixb5JgoV2Ug
	 o9PtHJ5vRpc7H0KNPSHPzl3yLJmGifULBVJHnAL1t4ROESyDbYJkvikMyw6yXZHTpEsV6
	 kKzi5U7VvJEyFgoD50o2YsUBnhowN0bP0+B/PdkBPf/2Dqt+iST7t772RN2yXLHg0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbFRt+CY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807B6606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbFRt+CY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136841F00936;
	Tue, 15 Dec 2026 13:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342303;
	bh=zOppL7uAva++JqrI3pmfhlou0q4TQRTplp7VpLZ9DPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jbFRt+CYnHA8hvCRxk7Eub82Eq0qOQpJ3JInrxR4Hda+x0ovqUbj1geb2T2bnwlXv
	 hSWklzODIzZjxcwc/9EZK+C0NxrM+KJshQXU4Umnru+g6rgjM/WI8hPxHu0e3hsggg
	 z33E4nFPKshs/fYO+59EnK4msDN13tFvJrY/D1G/xlsHpjuRDocb6r5PPp+z2Bx8MB
	 lUhXQlgljJiUpmXzHvTOjj1ZgI2ArVIOBaCYlHOcuaZ5ZVocXJAieHJDFC+wyhde9P
	 um+NLv7ZbVJbIjj3mG+HM9bYDCZYLWV6vRLzEdl85hzdIbjXCTfdL2T4wCMC5lmP0m
	 AaWSkgWeoyInw==
Message-ID: <sashiko-outbox-270713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/23] media: mali-c720: Add context manager and
 interrupt handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-7-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-7-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:45:02 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] media: mali-c720: update_slot_desc() writes descriptor before
  slot disables
- [Medium] media: mali-c720: check_context_status() skips poll after
  cancelling slot
- [Medium] media: mali-c720: frontend IRQ enabled before input counter
  reset and enable
- [Medium] media: mali-c720: atomic busy-wait in
  mali_c720_ctx_mgr_buffer_request()
- [Low] media: mali-c720: inconsistent spinlock_irq on ctx->state_lock
- [Low] media: mali-c720: duplicate 16-entry IRQ switch boilerplate in
  interrupt helpers
- [Low] media: mali-c720: redundant MMIO readl() calls in
  mali_c720_isr_top()
--

commit 2006031302f9cb4d04dc0dd46dd238be77aa19aa
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add context manager and interrupt handling

This commit adds the Mali-C720 ISP context manager and interrupt handling,
including hardware descriptor management for contexts, inputs, CDMA, and
buffer pools, as well as frontend frame-start and backend frame-end IRQ
handlers.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c b/d=
rivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c
> new file mode 100644
> index 0000000000000..8b305ee2437e1
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-ctx-mgr.c

[ ... ]

> +static void mali_c720_ctx_mgr_buffer_request(struct mali_c720 *mali_c720=
, u32 base, u32 state)
> +{
> +	const struct mali_c720_cm_buffer_regs *buffer =3D mali_c720->registers.=
cm->buffer;
> +	u32 val;
> +
> +	/* Readback and a small delay to ensure state transition completes */
> +	mali_c720_group_write(mali_c720, base, &buffer->state_request, state);
> +	mali_c720_group_read(mali_c720, base, &buffer->state);
> +	udelay(1);
> +
> +	if (state !=3D MALI_C720_BUFFER_STATE_CANCELLED)
> +		return;
> +
> +	/* Wait for outstanding DMA transactions during cancellation */
> +	(void)poll_timeout_us_atomic(val =3D mali_c720_group_read(mali_c720, ba=
se, &buffer->state),
> +				     val =3D=3D MALI_C720_BUFFER_STATE_CANCELLED, 10, 1000, false);
> +}

[Severity: Medium]
Can poll_timeout_us_atomic() here busy-wait for up to 1 ms per buffer while
holding ctx->state_lock?

On error recovery, mali_c720_ctx_mgr_check_context_status() and
mali_c720_ctx_mgr_check_output_buffer_status() call this with
ctx->state_lock held, which can stall the CPU and concurrent waiters for
several milliseconds if multiple buffers need cancellation.  Sleepable
teardown paths such as mali_c720_ctx_mgr_release_buffer_pool() and
mali_c720_ctx_mgr_stop_input_port() also hit this atomic busy-wait instead
of using poll_timeout_us().

Since mali_c720_isr_top() never takes ctx->state_lock, sleeping
poll_timeout_us() could be used on sleepable paths and multi-millisecond
busy-waits under spinlocks avoided.

[ ... ]

> +static void mali_c720_ctx_mgr_update_slot_desc(struct mali_c720_context =
*ctx)
> +{
> +	struct mali_c720 *mali_c720 =3D ctx->mali_c720;
> +	const struct mali_c720_cm_slot_regs *slot =3D mali_c720->registers.cm->=
slot;
> +	u32 slot_addr =3D mali_c720_group_base(&slot->group, ctx->id);
> +
> +	ctx->slot_desc.crc =3D mali_c720_ctx_mgr_calc_slot_desc_crc(ctx);
> +
> +	/*
> +	 * A running slot must be stopped before modifying descriptor fields
> +	 * to prevent CRC mismatch faults from being raised.
> +	 */
> +	mali_c720_ctx_mgr_set_slot_enabled(ctx, false);
> +
> +	mali_c720_group_write(mali_c720, slot_addr,
> +			      &slot->pool_roi0, ctx->slot_desc.pool_roi0);

[Severity: Medium]
Does mali_c720_ctx_mgr_update_slot_desc() need to wait for slot->status to
reach MALI_C720_SLOT_DISABLED before writing the pool fields?

mali_c720_ctx_mgr_set_slot_enabled(ctx, false) issues
MALI_C720_SCH_COMMAND_DISABLE_SLOT, discards a single status read, and
waits only 1 us.  Unlike mali_c720_ctx_mgr_stop_slot(), which polls
slot->status for MALI_C720_SLOT_DISABLED, this writes the descriptor
immediately; if the slot takes longer than 1 us to disable, the writes can
trigger the CRC mismatch fault the comment warns about and drop frames.

Polling slot->status with poll_timeout_us_atomic() until
MALI_C720_SLOT_DISABLED before modifying the descriptor would avoid this
race.

[ ... ]

> +	mali_c720_set_slot_interrupt(mali_c720, ctx->id, true);
> +	mali_c720_set_frontend_interrupts(ctx, true);
> +
> +	mali_c720_ctx_mgr_cdma_request(mali_c720, cdma_slot_addr,
> +				       MALI_C720_SLOT_CDMA_STATE_CANCELLED);
> +}

[Severity: Medium]
Can unmasking frontend interrupts in mali_c720_ctx_mgr_prepare_context()
skew ctx->input_frame_sequence against the hardware frame counter?

When the upstream source is already streaming before
mali_c720_ctx_mgr_prepare_context() and
mali_c720_ctx_mgr_start_context_inputs() run, CMSI active-video interrupts
can arrive while ctx->state is MALI_C720_SLOT_STATE_PREPARED and before
mali_c720_ctx_mgr_start_input_port() issues
MALI_C720_INPUT_COMMAND_RESET_COUNTER and MALI_C720_INPUT_COMMAND_ENABLE.
mali_c720_handle_input_frame_start() accepts interrupts in
MALI_C720_SLOT_STATE_PREPARED, advancing ctx->input_frame_sequence ahead of
pipeline->frame_count and leaving subsequent frame timestamp lookups
permanently skewed or missing.

Enabling frontend interrupts after the input port is reset and enabled, or
ignoring them until input_cfg->started is set, would keep the sequences
aligned.

[ ... ]

> +	/* Slot error state can only be cleared by cancelling the slot. */
> +	mali_c720_ctx_mgr_cancel_slot(ctx);
> +
> +	mali_c720_ctx_mgr_cdma_request(mali_c720, mali_c720_group_base(&cdma_sl=
ot->group, ctx->id),
> +				       MALI_C720_SLOT_CDMA_STATE_CANCELLED);

[Severity: Medium]
Should mali_c720_ctx_mgr_check_context_status() poll slot->status for
MALI_C720_SLOT_DISABLED after mali_c720_ctx_mgr_cancel_slot()?

mali_c720_ctx_mgr_cancel_slot() only waits 1 us after issuing
MALI_C720_SCH_COMMAND_CANCEL_SLOT, whereas mali_c720_ctx_mgr_stop_slot()
polls slot->status for MALI_C720_SLOT_DISABLED so buffer agents and CDMA
drain before cleanup.  If cancellation takes longer than 1 us, the
following CDMA cancel, temper buffer recovery, and slot re-enable race with
the ongoing cancellation and can leave recovery wedged.

Polling slot->status with poll_timeout_us_atomic() here before cancelling
CDMA and re-enabling the slot would match mali_c720_ctx_mgr_stop_slot().

[ ... ]

> +void mali_c720_ctx_mgr_stop_context(struct mali_c720_context *ctx)
> +{
> +	struct mali_c720 *mali_c720 =3D ctx->mali_c720;
> +	const struct mali_c720_cm_cdma_slot_regs *cdma_slot =3D mali_c720->regi=
sters.cm->cdma_slot;
> +	u32 cdma_slot_addr =3D mali_c720_group_base(&cdma_slot->group, ctx->id);
> +
> +	lockdep_assert_held(&mali_c720->device_lock);
> +
> +	scoped_guard(spinlock_irq, &ctx->state_lock)
> +		ctx->state =3D MALI_C720_SLOT_STATE_STOPPING;
> +
> +	mali_c720_ctx_mgr_stop_slot(ctx);
> +
> +	scoped_guard(spinlock_irq, &ctx->state_lock) {

[Severity: Low]
Why does mali_c720_ctx_mgr_stop_context() acquire ctx->state_lock with
spinlock_irq when every other caller uses plain spinlock?

mali_c720_isr_top() never acquires ctx->state_lock, and all other users run
in process or threaded-IRQ context.  Using plain scoped_guard(spinlock,
&ctx->state_lock) here would stay consistent and avoid disabling local
interrupts across the CDMA request, interrupt mask writes, and slot
descriptor MMIO writes.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-interrupts.c =
b/drivers/media/platform/arm/mali-c720/mali-c720-interrupts.c
> new file mode 100644
> index 0000000000000..6358998947865
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-interrupts.c

[ ... ]

> +	/* Virtual input ID =3D physical input * num_streams + stream. */
> +	for (virtual_input_id =3D 0; virtual_input_id < mali_c720->ctx_mgr.num_=
virtual_inputs;
> +	     virtual_input_id++) {
> +		unsigned int input =3D virtual_input_id / num_streams;
> +		unsigned int stream =3D virtual_input_id % num_streams;
> +		const struct mali_c720_reg_field *field =3D fields[input][stream];
> +
> +		if (!mali_c720_irq_read(mali_c720, field, MALI_C720_IRQ_STATUS))
> +			continue;
> +
> +		set_bit(virtual_input_id, &irq_data->input_frame_start);
> +		mali_c720_irq_write(mali_c720, field, MALI_C720_IRQ_RAWSTAT, 1);
> +	}
> +}
> +
> +static void mali_c720_isr_set_backend_bits(struct mali_c720 *mali_c720,
> +					   struct mali_c720_interrupt_data *irq_data)
> +{

[ ... ]

> +	for (slot =3D 0; slot < mali_c720->ctx_mgr.num_contexts; slot++) {
> +		if (!mali_c720_irq_read(mali_c720, fields[slot], MALI_C720_IRQ_STATUS))
> +			continue;
> +
> +		set_bit(slot, &irq_data->frame_end);
> +		mali_c720_irq_write(mali_c720, fields[slot], MALI_C720_IRQ_RAWSTAT, 1);
> +	}
> +}

[Severity: Low]
Can mali_c720_isr_set_frontend_bits() and mali_c720_isr_set_backend_bits()
read each shared IRQ status register once instead of per bitfield?

In mali-c720-registers-top.c, the four streams of each physical input share
one status register and all 16 cm_status_slot_* fields share a single
register, so these loops issue 32 readl() calls across 5 registers on every
hardirq.  Both loops also use atomic set_bit() on the stack-local irq_data
where __set_bit() would suffice.

[ ... ]

> +	switch (input * MALI_C720_MAX_STREAMS_PER_INPUT + stream) {
> +	case 0:
> +		mali_c720_irq_write(mali_c720, &irq->cm_input_0_stream_0_cmsi_active_v=
ideo, type0,
> +				    enable);
> +		mali_c720_irq_write(mali_c720, &irq->cm_input_0_stream_0_cmsi_active_v=
ideo, type1,
> +				    1);
> +		break;

[ ... ]

> +void mali_c720_set_slot_interrupt(struct mali_c720 *mali_c720,
> +				  unsigned int slot_id, bool enable)
> +{
> +	const struct mali_c720_irq_regs *irq =3D mali_c720->registers.top->irq;
> +	enum mali_c720_irq_type type0 =3D enable ? MALI_C720_IRQ_RAWSTAT : MALI=
_C720_IRQ_MASK;
> +	enum mali_c720_irq_type type1 =3D enable ? MALI_C720_IRQ_MASK : MALI_C7=
20_IRQ_RAWSTAT;
> +
> +	switch (slot_id) {
> +	case 0:
> +		mali_c720_irq_write(mali_c720, &irq->cm_status_slot_0, type0, enable);
> +		mali_c720_irq_write(mali_c720, &irq->cm_status_slot_0, type1, 1);
> +		break;

[Severity: Low]
Could small lookup helpers return the input and slot register fields
instead of repeating the 16-entry mappings here?

mali_c720_isr_set_frontend_bits() and mali_c720_isr_set_backend_bits()
already map these same fields via lookup tables, while
mali_c720_set_input_interrupt() and mali_c720_set_slot_interrupt() repeat
the 16 cases to run the same two mali_c720_irq_write() calls.  Sharing the
lookup keeps the ISR and mask-control paths in sync and drops ~175 lines of
boilerplate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D7
