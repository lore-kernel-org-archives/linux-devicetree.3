Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153747;
	b=UlyCCXgrfH7J7P4DBSZUa5surpaxl99w4ukx0VsAxl/4ibvGTJpTXSZ49mubmjeY0Ed/
	 N9iy12azN3+Cq/C1TARn5GFRzIyvCa6Uzb3BfrsEbeqjaLXHCfNivQH+NoDULrhQ98F80
	 v+hSUmPVOdHBsCllt4ExSZAYAT0RKPoHxOIwojMM8EHBsdz29mH/s0q5OeL6roSD4Ij1d
	 ZKsRljOn/bwv2Oc5l2/PSTm+MNN5mculXnbxz4KqAVuw+uEKYMw2grTjh1v+va5IucaYS
	 dKKZoXnB16XTWqqBfMpGZgYxSGPihGe7ObYvuVMODvHek9hW5e02pbYFnOuYpaGPPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KQ2v0Q7Os0JDD75KPELQKftrPbn7nMXA1EzA/a3lvvI=;
	b=NhkbokVqiGAh+yyTfNH1DGeVpt6pC1cR4xdHyzjOM564UxsMKyqu3z2Kurfo0xHgisKz
	 aMpK3j/sg3LPkzjeKNL9YDzOkI3pBC4jCTTtX3oGAFt+b7PxCNvBzAoQqnHAofaYd03hF
	 0h9AePeV638wG6Yed8us0zpDFD1/+gP3gczRMnfIQ0H6RQv+wLeRvrmCZrj+6xoSXHs2h
	 n0lteeH6xKcjHSrYSurJflJP+ojSZfbbcsrmMTt15QFRGfwYxem1ECjWxSp9/VDIJtTIz
	 La+oZvHX75yzLGgX7zvQQFXtQHzSn7j9VIHBB2IHMTBuNCWMVEMRSr4mCwvemf/J3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrxcgIoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87191606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrxcgIoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A211F00936;
	Sun, 13 Dec 2026 09:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153747;
	bh=KQ2v0Q7Os0JDD75KPELQKftrPbn7nMXA1EzA/a3lvvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BrxcgIoRGf1ab7ICs+8ewD90B5AfEsdW21/Qi4VsbXP1tiZ25W/RWR9dIviRg1yvt
	 GZJSBZulSUwEvmXa4TrJcPteq7Xv1/6kZ2hz5ZaDrUgBvORdBiWMrfJ7JXgzv1N3xG
	 qVy4MBglaTP2GIyxe5wDVQcNrxixUJXCOvquSNfyLzHUivuQe6BMyxZVWH+7MCgRLP
	 +8crNP1N6/oRd6WG6h6J80vLL8Er7iD9Or7ooBRLASXxfyYzKrPwf6BJi4srMsc+Ho
	 mPXfHDn4sYK5dX+cpxjJCroj/iofkKQejFM0UOYFvbcnX/q1IBVaoxyjJ3vJx9uNrS
	 oQe17jAKEQRPw==
Message-ID: <sashiko-outbox-266546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] iio: common: Add the MediaTek SCP sensor hub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-scp-v1-6-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-6-c971ecd4f07f@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:22:26 +0000

Thank you for your contribution! Sashiko AI review found 24 potential
issues to consider:
- [High] iio: mtk_scp_sensorhub: teardown order in shub_remove() causes
  UAF and stalls
- [High] iio: mtk_scp_sensorhub: race between shub_buffer_predisable()
  and shub_report()
- [Medium] iio: mtk_scp_sensorhub: undocumented display ABI and s16
  truncation
- [Medium] iio: mtk_scp_sensorhub: bogus mount matrix on color channels
  and DT
- [Medium] iio: mtk_scp_sensorhub: shub_boot_work() breaks active
  sensors on repeat READY
- [Medium] iio: mtk_scp_sensorhub: shub_write_raw() drops val2 and keeps
  failed period
- [Medium] iio: mtk_scp_sensorhub: shub_buffer_postenable() leaves stale
  have_sample set
- [Medium] iio: mtk_scp_sensorhub: premature IIO registration in
  shub_add_sensor()
- [Medium] iio: mtk_scp_sensorhub: unchecked alloc and devm leak in
  shub_add_sensor()
- [Medium] iio: mtk_scp_sensorhub: 64-bit shm address truncated in
  shub_send_shm_config()
- [Medium] iio: mtk_scp_sensorhub: unaligned buffer_size stack leak in
  shub_ring_read()
- [Medium] iio: mtk_scp_sensorhub: stale ACK causes cascading retries in
  shub_ctrl()
- [Medium] iio: mtk_scp_sensorhub: concurrent reinit_completion() race
  on s->sample
- [Medium] iio: mtk_scp_sensorhub: unlocked s->last[] race and missing
  barrier
- [Medium] iio: mtk_scp_sensorhub: unlocked hub->ack/list_wp and
  completion races
- [Medium] iio: mtk_scp_sensorhub: wp_fifo drops updates and prevents
  batching
- [Medium] soc: mediatek: duplicate MTK_SCP_EVENT_READY race in notifier
  registration
- [Low] iio: mtk_scp_sensorhub: shub_get_list() truncates 16-byte
  firmware strings
- [Low] iio: mtk_scp_sensorhub: signed overflow scaling s->gain in
  shub_read_raw()
- [Low] iio: mtk_scp_sensorhub: NULL source passed to memcpy() in
  shub_ctrl()
- [Low] iio: mtk_scp_sensorhub: unlocked read of s->period_us in
  shub_read_raw()
- [Low] iio: mtk_scp_sensorhub: unbounded loop re-reading shared-memory
  rp
- [Low] iio: mtk_scp_sensorhub: unconditional complete_all() in
  shub_report()
- [Low] iio: mtk_scp_sensorhub: 5-second stall on reconnect in
  shub_boot_work()
--

commit f89d634f6205b1215f8fc9e78ff060b95eee2391
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

iio: common: Add the MediaTek SCP sensor hub

This commit adds an IIO driver for the MediaTek SCP sensor hub, reading
sensor samples from shared DRAM ring buffers and configuring sensors over
SCP IPI channels.

> diff --git a/drivers/iio/common/mtk_scp_sensorhub/mtk_scp_sensorhub.c b/d=
rivers/iio/common/mtk_scp_sensorhub/mtk_scp_sensorhub.c
> new file mode 100644
> index 0000000000000..c5814a6b1af51
> --- /dev/null
> +++ b/drivers/iio/common/mtk_scp_sensorhub/mtk_scp_sensorhub.c

[ ... ]

> +static int shub_ctrl(struct shub *hub, u8 type, u8 cmd, const void *data,
> +		     u8 length)
> +{
> +	struct shub_ctrl c =3D {
> +		.sensor_type =3D type,
> +		.command =3D cmd,
> +		.length =3D length,
> +	};
> +	int ret, retry;
> +
> +	if (length > sizeof(c.data))
> +		return -EINVAL;
> +	memcpy(c.data, data, length);

[Severity: Low]
Can memcpy() be called with a NULL source pointer here?  shub_sensor_set()
passes data =3D NULL and length =3D 0 on every SHUB_CTRL_DISABLE, which is
undefined behavior in C and triggers UBSAN nonnull warnings.  Guarding this
with if (length) avoids it.

> +
> +	mutex_lock(&hub->comm_lock);
> +	for (retry =3D 0; retry < 3; retry++) {
> +		c.sequence =3D hub->seq++;
> +		c.crc8 =3D shub_crc8((u8 *)&c, 4);
> +		reinit_completion(&hub->ack_done);
> +		ret =3D mtk_tinysys_scp_ipi_send(hub->scp,
> +					       MTK_SCP_IPI_OUT_SENSOR_CTRL,
> +					       &c, 8 + length);
> +		if (ret)
> +			continue;
> +		if (!wait_for_completion_timeout(&hub->ack_done,
> +						 msecs_to_jiffies(200))) {
> +			ret =3D -ETIMEDOUT;
> +			continue;
> +		}
> +		if (hub->ack.sequence !=3D c.sequence ||
> +		    hub->ack.sensor_type !=3D type || hub->ack.command !=3D cmd) {
> +			ret =3D -EPROTO;
> +			continue;
> +		}
> +		ret =3D hub->ack.ret_val < 0 ? -EREMOTEIO : 0;
> +		break;
> +	}

[Severity: Medium]
Does a single delayed ACK desynchronize the sequence pipeline across retries
and later calls?

If retry 0 (sequence S) times out and retry 1 sends sequence S+1, the late
ACK for S wakes retry 1, mismatches c.sequence, and immediately retransmits
S+2 instead of waiting for S+1's ACK.  The ACK for S+1 then mismatches S+2
and returns -EPROTO while S+2's ACK remains in flight to fail the next
shub_ctrl() transaction.  Only completing ack_done for the expected sequenc=
e,
or continuing to wait for the remaining timeout on mismatch, would avoid the
cascade.

[ ... ]

> +/* Read up to @count bytes of whole items between rp and the reported wp=
. */
> +static int shub_ring_read(struct shub_ring *r, void *buf, u32 count)
> +{
> +	u32 rp =3D READ_ONCE(r->base->rp);
> +	u32 size =3D READ_ONCE(r->base->buffer_size);
> +	u32 wp =3D r->wp, first, second;
> +
> +	if (wp =3D=3D rp || size > r->size - sizeof(*r->base) ||
> +	    rp >=3D size || wp >=3D size ||
> +	    rp % r->item_size || wp % r->item_size)
> +		return 0;

[Severity: Medium]
Should this check size % r->item_size as well?

If r->base->buffer_size in shared DRAM is not a multiple of r->item_size, a
wrapped read (wp < rp) returns a partial item into the uninitialized stack
buffer buf[] in shub_data_work().  Because shub_data_work() iterates with
i < ret instead of i + ring->item_size <=3D ret, shub_report() then copies
uninitialized stack bytes from d->value into s->last and IIO buffers
readable by userspace, and shub_ring_read() can store a misaligned rp that
stalls all future reads.

[ ... ]

> +static void shub_handle_ack(void *priv, const void *data, unsigned int l=
en)
> +{
> +	struct shub *hub =3D priv;
> +	const struct shub_ack *ack =3D data;
> +
> +	if (ack->crc8 !=3D shub_crc8(data, 4)) {
> +		dev_err(hub->dev, "bad ack crc\n");
> +		return;
> +	}
> +	hub->ack =3D *ack;
> +	complete(&hub->ack_done);
> +}

[Severity: Medium]
What serializes hub->ack and hub->ack_done between shub_handle_ack() and
shub_ctrl()?

shub_handle_ack() runs under scp->handler_lock while shub_ctrl() holds only
hub->comm_lock.  After a 200 ms timeout, a late ACK can execute
hub->ack =3D *ack and complete(&hub->ack_done) concurrently with
reinit_completion(&hub->ack_done) or the field reads in shub_ctrl(), causing
torn reads of hub->ack or lost completion state.  The same unlocked handoff
and retry-loop reinit_completion() race affects hub->list_wp /
hub->list_done between shub_handle_notify() and shub_get_list(), and
hub->ready_done in shub_boot_work().

[ ... ]

> +	case SHUB_NOTIFY_DATA:
> +	case SHUB_NOTIFY_FULL:
> +	case SHUB_NOTIFY_SUPER_DATA:
> +	case SHUB_NOTIFY_SUPER_FULL:
> +		pos.wp =3D n->value[0];
> +		pos.ring =3D n->command >=3D SHUB_NOTIFY_SUPER_DATA ?
> +			   SHUB_SHM_SUPER_DATA : SHUB_SHM_DATA;
> +		spin_lock_irqsave(&hub->fifo_lock, flags);
> +		if (hub->data_ready && kfifo_put(&hub->wp_fifo, pos))
> +			schedule_work(&hub->data_work);
> +		spin_unlock_irqrestore(&hub->fifo_lock, flags);
> +		break;

[Severity: Medium]
Can wp_fifo overflow under multi-sensor streaming bursts and strand unread
samples in the ring?

With multiple sensors running at up to 500 Hz, a short delay on system_wq
fills all 64 slots of wp_fifo and kfifo_put() silently discards the newest
write-pointer update, leaving later samples unread until another notificati=
on
arrives.  Queueing every intermediate wp also prevents coalescing into full
batches, forcing repeated uncached MEMREMAP_WC header reads and barriers per
notification in shub_ring_read().  Tracking the latest wp per ring with a
pending bitmask under fifo_lock avoids overflow and coalesces bursts.

[ ... ]

> +	memcpy(s->last, d->value, sizeof(s->last));
> +	WRITE_ONCE(s->have_sample, true);

[Severity: Medium]
Is there a data race and missing memory ordering between shub_report() and
shub_read_sample() on s->last[] and s->have_sample?

shub_report() writes s->last[] with an unlocked memcpy() and sets
s->have_sample with WRITE_ONCE() rather than smp_store_release(), while
shub_read_sample() checks READ_ONCE(s->have_sample) without an acquire
barrier and reads s->last[index] unlocked.  On ARM64, s->have_sample can
become visible before s->last[] is written, returning zero, stale, or torn
values to userspace.

> +	complete_all(&s->sample);

[Severity: Low]
Does shub_report() need to call complete_all(&s->sample) on every streaming
sample?  complete_all() takes an IRQ-disabling raw spinlock on every call,
whereas shub_read_sample() only waits on s->sample when s->have_sample is
false.  Calling complete_all() only on the false-to-true transition avoids
that overhead on the streaming path.

[ ... ]

> +		ring =3D &hub->ring[pos.ring];
> +		ring->wp =3D pos.wp;
> +		batch =3D rounddown(sizeof(buf), ring->item_size);
> +		/* Extended samples begin with the same data as ordinary samples. */
> +		while ((ret =3D shub_ring_read(ring, buf, batch)) > 0)
> +			for (i =3D 0; i < ret; i +=3D ring->item_size)
> +				shub_report(hub, (struct shub_data *)(buf + i));

[Severity: Low]
Can this loop run forever if the SCP rewrites r->base->rp in shared DRAM?

shub_ring_read() re-reads rp from SCP-writable shared memory on every
iteration even though the AP owns rp.  If malfunctioning firmware keeps
resetting r->base->rp, both this loop and the loop in shub_get_list() never
terminate and wedge cancel_work_sync().  Keeping rp in struct shub_ring
avoids trusting shared memory for the consumer pointer.

[ ... ]

> +static int shub_sensor_set(struct shub_sensor *s, bool on)
> +{
> +	struct shub_batch b =3D {
> +		.delay =3D (s64)s->period_us * NSEC_PER_USEC,
> +		.latency =3D 0,
> +	};
> +
> +	if (!on)
> +		return shub_ctrl(s->hub, s->type, SHUB_CTRL_DISABLE, NULL, 0);
> +	reinit_completion(&s->sample);
> +	return shub_ctrl(s->hub, s->type, SHUB_CTRL_ENABLE, &b, sizeof(b));
> +}

[Severity: Medium]
Can reinit_completion(&s->sample) race with active waiters and
complete_all(&s->sample)?

shub_write_raw() calls shub_sensor_set(s, true) while s->raw_on or
s->buffer_on is already true, so samples are actively arriving and readers
may be waiting on s->sample:

CPU0                              CPU1
shub_write_raw()                  shub_read_sample()
  mutex_lock(&s->lock)              wait_for_completion_timeout(&s->sample)
  shub_sensor_set(s, true)            do_wait_for_common()
    reinit_completion(&s->sample)       if (!x->done) ...
      x->done =3D 0;  <-- races           if (x->done !=3D UINT_MAX)
                                          x->done--;  <-- underflows

The unlocked x->done =3D 0 store can also wipe a completion from shub_repor=
t()
just before a waiter sleeps, causing spurious 1500 ms -ETIMEDOUT failures.

[ ... ]

> +	case IIO_CHAN_INFO_SCALE:
> +		*val =3D 1;
> +		*val2 =3D s->gain;
> +		switch (s->type) {
> +		case SHUB_TYPE_MAGN:		/* uT -> Gauss */
> +			*val2 *=3D 100;
> +			break;
> +		case SHUB_TYPE_PRESSURE:	/* hPa -> kPa */
> +			*val2 *=3D 10;
> +			break;
> +		}
> +		return IIO_VAL_FRACTIONAL;

[Severity: Low]
Can scaling s->gain overflow signed int or wrap *val2 to zero?

shub_get_list() only checks info.gain !=3D 0 and accepts any u32.  Narrowing
s->gain to int and multiplying by 100 or 10 without range checks causes
signed overflow, and values like 0x40000000 (magn) or 0x80000000 (pressure)
wrap *val2 to 0, passing a zero divisor to div_s64() in
__iio_format_value().

> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		*val =3D USEC_PER_SEC / s->period_us;
> +		*val2 =3D 0;
> +		return IIO_VAL_INT;

[Severity: Low]
Is this read of s->period_us missing s->lock or READ_ONCE()/WRITE_ONCE()?
shub_write_raw() updates s->period_us under s->lock concurrently with
shub_read_raw(), which creates a data race.

[ ... ]

> +	if (mask !=3D IIO_CHAN_INFO_SAMP_FREQ || val <=3D 0 || val > 500)
> +		return -EINVAL;
> +
> +	mutex_lock(&s->lock);
> +	s->period_us =3D USEC_PER_SEC / val;
> +	if (s->raw_on || s->buffer_on)
> +		ret =3D shub_sensor_set(s, true);
> +	mutex_unlock(&s->lock);
> +	return ret;

[Severity: Medium]
Should shub_write_raw() reject non-zero val2 and preserve the previous
s->period_us when shub_sensor_set() fails?

Because shub_iio_info leaves write_raw_get_fmt unset, IIO core passes
fractional digits in val2, so writes like 500.9 are silently truncated to
500 Hz instead of returning -EINVAL.  If shub_sensor_set() fails, leaving
the new s->period_us stored makes subsequent reads and enables disagree with
the SCP.

[ ... ]

> +static int shub_buffer_postenable(struct iio_dev *indio)
> +{
> +	struct shub_sensor *s =3D iio_priv(indio);
> +	int ret =3D 0;
> +
> +	mutex_lock(&s->lock);
> +	if (!s->raw_on)
> +		ret =3D shub_sensor_set(s, true);
> +	if (!ret)
> +		WRITE_ONCE(s->buffer_on, true);
> +	mutex_unlock(&s->lock);
> +	return ret;
> +}

[Severity: Medium]
Does enabling a previously used sensor here leave s->have_sample set from
an earlier session?

Neither shub_idle_work() nor shub_buffer_predisable() clears s->have_sample,
and shub_buffer_postenable() does not clear it either.  If userspace reads
in_*_raw before the first fresh sample arrives, shub_read_sample() sees
s->buffer_on and s->have_sample both true and returns the stale s->last[]
immediately instead of waiting.

> +
> +static int shub_buffer_predisable(struct iio_dev *indio)
> +{
> +	struct shub_sensor *s =3D iio_priv(indio);
> +	int ret =3D 0;
> +
> +	mutex_lock(&s->lock);
> +	WRITE_ONCE(s->buffer_on, false);
> +	if (!s->raw_on)
> +		ret =3D shub_sensor_set(s, false);
> +	mutex_unlock(&s->lock);
> +	return ret;
> +}

[Severity: High]
Can shub_buffer_predisable() return while shub_report() is still pushing
samples into the buffer?

shub_report() runs in shub_data_work() without holding s->lock, and IIO core
iterates buffer_list locklessly inside iio_push_to_buffers(), expecting
predisable/postdisable to quiesce all pushers before returning:

CPU0                                  CPU1 (kworker)
                                      shub_report()
                                        READ_ONCE(s->buffer_on) -> true
shub_buffer_predisable()
  WRITE_ONCE(s->buffer_on, false)
  return 0
__iio_update_buffers()
  iio_buffer_deactivate()
    list_del_init(&buf->buffer_list)
    iio_buffer_put(buf)
                                        iio_push_to_buffers_with_ts()
                                          list_for_each_entry(...)  <-- spi=
ns
                                          kfifo_in(...)  <-- use-after-free

Once the buffer is deactivated (and resized or freed via kfifo_free()), the
in-flight shub_report() can spin forever on the self-linked list_head or
write to freed kfifo memory.

[ ... ]

> +static ssize_t shub_write_display(struct iio_dev *indio, uintptr_t priv,
> +				  const struct iio_chan_spec *chan,
> +				  const char *buf, size_t len)
> +{
> +	struct shub_sensor *s =3D iio_priv(indio);
> +	struct shub_als_param p =3D {};
> +	int b, r, g, bl, ret;
> +
> +	if (sscanf(buf, "%d %d %d %d", &bl, &r, &g, &b) !=3D 4)
> +		return -EINVAL;
> +	p.brightness =3D bl;
> +	p.rgb[0] =3D r;
> +	p.rgb[1] =3D g;
> +	p.rgb[2] =3D b;
> +	ret =3D shub_ctrl(s->hub, s->type, SHUB_CTRL_SET_ALS_PARAM, &p,
> +			sizeof(p));
> +	return ret ?: len;
> +}
> +
> +static const struct iio_chan_spec_ext_info shub_light_ext_info[] =3D {
> +	{
> +		.name =3D "display",
> +		.shared =3D IIO_SEPARATE,
> +		.write =3D shub_write_display,
> +	},
> +	{ }
> +};

[Severity: Medium]
Should this custom in_illuminance_display sysfs attribute be documented and
split into standard one-value-per-file attributes (or dropped)?

It introduces an undocumented, undisclosed multi-value sysfs ABI parsing
four space-separated integers from one file, contrary to sysfs conventions.
In addition, shub_write_display() narrows the 32-bit int values directly
into s16 fields of struct shub_als_param without checking S16_MIN..S16_MAX,
silently truncating out-of-range inputs before sending them to the SCP.

> +
> +#define SHUB_CHAN(_type, _mod, _idx) {					\
> +	.type =3D _type,							\
> +	.modified =3D (_mod) !=3D 0,					\
> +	.channel2 =3D _mod,						\
> +	.info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW),			\
> +	.info_mask_shared_by_type =3D BIT(IIO_CHAN_INFO_SCALE),		\
> +	.info_mask_shared_by_all =3D BIT(IIO_CHAN_INFO_SAMP_FREQ),	\
> +	.scan_index =3D _idx,						\
> +	.ext_info =3D (_mod) ? shub_ext_info :				\
> +		    (_type) =3D=3D IIO_LIGHT ? shub_light_ext_info : NULL,	\

[Severity: Medium]
Does (_mod) ? shub_ext_info accidentally attach IIO_MOUNT_MATRIX to the
color sensor's IIO_INTENSITY channels?

shub_color_chans uses non-zero IIO_MOD_LIGHT_* modifiers, so this exposes a
meaningless in_intensity_mount_matrix attribute on optical intensity
channels.  In shub_add_sensor(), formatting "<suffix>-mount-matrix" for all
seven sensor types also queries undocumented DT properties that
Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
explicitly restricts to ^(accel|gyro|magn)-mount-matrix$.

[ ... ]

> +	indio->name =3D devm_kasprintf(hub->dev, GFP_KERNEL, "scp-%s",
> +				     shub_types[i].suffix);
> +	indio->label =3D devm_kasprintf(hub->dev, GFP_KERNEL, "%s %s",
> +				      s->vendor, s->name);
> +	indio->info =3D &shub_iio_info;
> +	indio->channels =3D shub_types[i].chans;
> +	indio->num_channels =3D shub_types[i].num;
> +	indio->modes =3D INDIO_DIRECT_MODE;
> +	indio->available_scan_masks =3D shub_scan_masks[indio->num_channels - 1=
];
> +
> +	ret =3D devm_iio_kfifo_buffer_setup(hub->dev, indio, &shub_buffer_ops);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_iio_device_register(hub->dev, indio);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should the devm_kasprintf() allocations for indio->name and indio->label be
checked for NULL?

On allocation failure, iio_device_register_sysfs() silently omits the name
and label sysfs attributes instead of failing registration.  Also, because
shub_add_sensor() runs asynchronously from shub_boot_work() after probe has
succeeded, any failure in devm_iio_kfifo_buffer_setup() or
devm_iio_device_register() leaves the failed iio_dev, its IDA ID, strings,
and kfifo buffer pinned on hub->dev until driver unbind.

> +
> +	hub->sensor[s->type] =3D s;
> +	return 0;

[Severity: Medium]
Does registering indio before storing hub->sensor[s->type] and setting
hub->data_ready =3D true cause early sensor reads to lose samples?

If userspace opens the IIO device as soon as devm_iio_device_register()
publishes it, incoming SHUB_NOTIFY_DATA notifications are dropped in
shub_handle_notify() while hub->data_ready is still false in
shub_boot_work() (and shub_report() sees hub->sensor[s->type] =3D=3D NULL u=
ntil
the line above runs), causing initial raw reads to fail with -ETIMEDOUT.
Setting hub->sensor[s->type] and enabling hub->data_ready before exposing
devices avoids this window.

[ ... ]

> +	while (shub_ring_read(&hub->ring[SHUB_SHM_LIST], &info, sizeof(info)) =
=3D=3D sizeof(info)) {
> +		if (!info.sensor_type || !info.gain)
> +			continue;
> +		info.name[15] =3D 0;
> +		info.vendor[15] =3D 0;

[Severity: Low]
Do info.name[15] =3D 0 and info.vendor[15] =3D 0 unconditionally truncate t=
he
16th character of 16-byte firmware strings?  struct shub_sensor allocates
17-byte name and vendor buffers specifically to keep all 16 characters plus
a NUL terminator; using memtostr() into s->name/s->vendor and %.16s in
dev_dbg() preserves the last character safely.

[ ... ]

> +	for (try =3D 0; try < 10; try++) {
> +		reinit_completion(&hub->ready_done);
> +		ret =3D shub_notify(hub, 0, SHUB_NOTIFY_READY, 0, 0);
> +		if (!ret && wait_for_completion_timeout(&hub->ready_done,
> +							msecs_to_jiffies(500)))
> +			break;
> +		ret =3D ret ?: -ETIMEDOUT;
> +	}
> +	if (ret && !(ret =3D=3D -ETIMEDOUT && shub_rings_configured(hub))) {
> +		dev_err(hub->dev, "no ready reply from sensor hub: %d\n", ret);
> +		return;
> +	}

[Severity: Low]
Does reconnecting to an already-running SCP always stall for 5 seconds here?
Because shub_rings_configured(hub) is only checked after all 10 x 500 ms
SHUB_NOTIFY_READY attempts time out, every driver rebind against a running
SCP burns 5 seconds before continuing (and blocks cancel_work_sync() in
shub_remove() for up to 5 seconds).

> +	if (ret)
> +		dev_dbg(hub->dev, "reconnecting to the running sensor hub\n");
> +
> +	for (i =3D 0; i < SHUB_SHM_NUM; i++)
> +		shub_ring_init(hub, &hub->ring[i], l->ofs[i], l->size[i],
> +			       shub_item_size[i]);
> +
> +	ret =3D shub_send_shm_config(hub);
> +	if (ret)
> +		return;
> +
> +	if (!hub->booted) {
> +		ret =3D shub_get_list(hub);
> +		if (ret < 0) {
> +			dev_err(hub->dev, "sensor list: %d\n", ret);
> +			return;
> +		}
> +		dev_dbg(hub->dev, "%d sensors\n", ret);
> +		hub->booted =3D true;
> +	}

[Severity: Medium]
Can re-entering shub_boot_work() on a repeat MTK_SCP_EVENT_READY or SCP
restart break already-active sensors?

shub_ring_init() zeroes r->base->wp and r->base->rp directly in shared DRAM
without serializing against a still-running SCP or concurrent IIO callbacks
sending enable/disable commands.  When hub->booted is already true after an
SCP restart, shub_boot_work() also never re-sends SHUB_CTRL_ENABLE for
sensors that still have s->buffer_on or s->raw_on set, leaving active IIO
buffers permanently stalled.

[ ... ]

> +	hub->shm_phys =3D res.start;
> +	hub->shm_size =3D resource_size(&res);
> +	if (hub->shm_size < l->ofs[SHUB_SHM_NUM - 1] + l->size[SHUB_SHM_NUM - 1=
])
> +		return dev_err_probe(dev, -EINVAL, "memory-region too small\n");

[Severity: Medium]
Should shub_probe() verify that res.end fits in 32 bits and check every
layout entry against hub->shm_size?

On ARM64 phys_addr_t is 64 bits, while struct shub_shm_cfg uses u32
payload_base; if the reserved memory region lies at or above 4 GiB,
shub_send_shm_config() silently truncates hub->ring[i].phys and directs the
SCP to write to truncated low-DRAM physical addresses.  Checking only the
last layout entry also fails to validate non-monotonic layouts.

[ ... ]

> +	hub->nb.notifier_call =3D shub_scp_event;
> +	ret =3D mtk_tinysys_scp_register_notifier(hub->scp, &hub->nb);
> +	if (!ret)
> +		return 0;

[Severity: Medium]
Can mtk_tinysys_scp_register_notifier() deliver MTK_SCP_EVENT_READY twice
during boot or rebind?

In drivers/soc/mediatek/mtk-tinysys-scp.c (added in commit "soc: mediatek:
Add the MT6983 tinysys SCP driver"), scp_boot() and scp_handle_ready() set
scp->ready =3D true and schedule scp->ready_work before acquiring
scp->notifier_lock:

CPU0 (shub_probe)                     CPU1 (kworker)
scp_boot()
  xchg(&scp->ready, true)
  schedule_work(&scp->ready_work)
mtk_tinysys_scp_register_notifier()
  mutex_lock(&scp->notifier_lock)
  blocking_notifier_chain_register()
  READ_ONCE(scp->ready) -> true
  nb->notifier_call(READY)  <-- 1st
  mutex_unlock(&scp->notifier_lock)
                                      scp_ready_work()
                                        mutex_lock(&scp->notifier_lock)
                                        blocking_notifier_call_chain(READY)
                                          nb->notifier_call(READY)  <-- 2nd

A second MTK_SCP_EVENT_READY re-runs shub_boot_work() while sensors are
live, stalling data delivery for up to 5 seconds and zeroing the shared
ring pointers.

[ ... ]

> +static void shub_remove(struct platform_device *pdev)
> +{
> +	struct shub *hub =3D platform_get_drvdata(pdev);
> +	unsigned int i;
> +
> +	mtk_tinysys_scp_unregister_notifier(hub->scp, &hub->nb);
> +	mtk_tinysys_scp_ipi_unregister(hub->scp, MTK_SCP_IPI_IN_SENSOR_NOTIFY);
> +	mtk_tinysys_scp_ipi_unregister(hub->scp, MTK_SCP_IPI_IN_SENSOR_CTRL);
> +	cancel_work_sync(&hub->boot_work);
> +	cancel_work_sync(&hub->data_work);
> +	for (i =3D 0; i < SHUB_TYPE_COUNT; i++)
> +		if (hub->sensor[i])
> +			cancel_delayed_work_sync(&hub->sensor[i]->idle_work);
> +}

[Severity: High]
Does tearing down the IPI handlers and cancelling idle_work before the
devm-registered IIO devices are unregistered cause a use-after-free and
multi-second removal stalls?

Because each IIO device is registered with devm_iio_device_register(),
devm_iio_device_unreg() runs in devres_release_all() only after
shub_remove() returns.  While IIO sysfs is still live, a concurrent raw read
can re-arm idle_work after shub_remove() cancelled it:

CPU0 (unbind)                         CPU1 (sysfs)
shub_remove()
  cancel_delayed_work_sync(&s->idle_work)
                                      shub_read_sample()
                                        s->raw_on || s->buffer_on -> true
                                        mod_delayed_work(&s->idle_work, 5s)
devres_release_all()
  devm_iio_device_unreg(indio)
  devm_iio_device_release(indio)
  kfree(hub)
... 5 seconds later ...
shub_idle_work()
  mutex_lock(&s->lock)  <-- use-after-free

In addition, unregistering MTK_SCP_IPI_IN_SENSOR_CTRL before
devm_iio_device_unreg() causes iio_disable_all_buffers() ->
shub_buffer_predisable() -> shub_ctrl() to burn 600 ms of timeouts per
active buffered sensor (and up to 5.6 s if boot_work is in flight), while
sensors with s->raw_on still set never receive SHUB_CTRL_DISABLE and stay
streaming on the SCP.  Unregistering IIO devices and disabling active
sensors before cancelling idle_work and unregistering IPIs avoids both
problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-scp-=
v1-0-c971ecd4f07f@yahoo.com?part=3D6
