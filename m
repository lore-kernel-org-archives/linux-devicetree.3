Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536434;
	b=UXj2FA9wMtZ7QhaXktQg9uCOYG0hxTiNPnJjU9dDbvXBm0SuSOCYHJoP/zIxcISBdmgz
	 +LQYyFI+Kjq8kXdl/j/PEh1XNwiGHKKcU/zYCrPECBMeJnXlC922fx6cCjJ+zojIKAbOe
	 IRnQ9GtgYQdGuHrhNNNc1qOqpQWh1lsdw55h/5AOBG1mTqQGnOrY+L/DrgtRFQf8CAmvV
	 VEi/d9pg+Furl/i9RxwMoSKVXRUMlzAKApDXqEDJ6uRJ1Nj3uMJxyCftkkmkMeDc0ybDv
	 +RHOubl4GPtP8IuDXQxmNUYNba85bAFWyZhuBLt43QONUwVbH43MlNyf1r2AirBH+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XLQT9O1EPMZVtnub97HrtUCDjMuYitrxgG5VC6aX4XU=;
	b=F7AlMz2p2B8qrjIaf9Ph4F1b+pNOyVQ3av1w7eHZF5nid94o7DXienV6x/ib8nWn9I/a
	 JqkznIm8liZGme4Y3AoqJ4/OqMWnootK9ai3Pby0V7JyoaUoTAsDe1JPUO5DGPnOso3kd
	 9AY9HJm5EqmVY5w3tYp1hJIkDo3mJZJLHybo/O8TGZvN6oT8gcpkL71IF+q6IDPD5D/y1
	 wK0wYg/j3qHLNHaMT7TcU9r2FJ4IpOWJFxBWehN7S+LXtp7I5xTHR1nrFFXarp+k1bajQ
	 YI84vmffDXE3JksRRB4PFSBHm5IMakWlm1da6VWSEI55ZcqA1c8C+wyl5jZWXRE9C3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJGYeOde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83382606A33D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJGYeOde
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4081F000D9;
	Thu, 17 Dec 2026 19:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536434;
	bh=XLQT9O1EPMZVtnub97HrtUCDjMuYitrxgG5VC6aX4XU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TJGYeOdeSxyo5QTfvpBL1OjDpjS453nSo1GpZkxTQWEPnPAo7UpVsDke6C8sj2Fsm
	 EZyJVqIyoubWXOUdz/ZtbHrLfDV27+gjCoarT8/h3BcItrupr+xVysImjsKFlyUYR+
	 b+FMaB+JcnqkOLxAJRqxwOTuc0HsBfqfiXrN39rw5SQiWj7Hh3EL3PmbH78D2YsOOB
	 DayJa3wXJ6zfu1i/vI8s8fab8duOdjj5Mt6qX3sEpQSct9dtNVE1laWljW/VUITGLX
	 Ian+EsoTiYsnLVWDs8caM0boWAm13w4J3mvsQu57vAhdAPwDEuwl7SWxBAsgK3Agn1
	 u4Xj5yUkvKe6Q==
Message-ID: <sashiko-outbox-276061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/36] media: qcom: av1e: Add the encode sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-20-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-20-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:40:32 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] media: qcom: av1e: missing release-acquire ordering on
  core->state
- [Medium] media: qcom: av1e: av1e_session_start() stops unopened
  session and misreports -ETIMEDOUT
- [Medium] media: qcom: av1e: MsgQ -EBADMSG break leaves rx_req cleared
  and skips tx_req doorbell
- [Medium] media: qcom: av1e: av1e_session_error_locked() overwrites
  non-active states
- [Medium] media: qcom: av1e: synchronize_irq() on freed IRQ in
  av1e_session_destroy()
- [Medium] media: qcom: av1e: unsigned underflow in lockless
  av1e_session_fence_space()
- [Medium] media: qcom: av1e: missing get_device() on core->dev causes
  UAF after remove
- [Low] media: qcom: av1e: missing payload size check for
  HFI_MSG_EVENT_NOTIFY_2
- [Low] media: qcom: av1e: av1e_hfi_process_msg_queue() dispatches
  zero-packet messages
- [Low] media: qcom: av1e: SysInit response handler reads pkt fields
  before size check
--

commit 4d715333312071b46a3f2a74e1e1642ebff54e96
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Add the encode sessions

This patch adds firmware encode session management (struct av1e_session),
fenced CmdQ submissions via av1e_session_submit(), and MsgQ response
dispatch for session lifecycle commands.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index c26244a71e113..bb9a9dbf493fe 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c
> @@ -189,6 +189,7 @@ int av1e_core_init(struct av1e_core *core)
> =20
>  	/* SysInit is polled, the interrupt is only needed from here on */
>  	av1e_core_set_irq(core, true);
> +	WRITE_ONCE(core->boot_id, core->boot_id + 1);
>  	core->state =3D AV1E_CORE_INIT;
> =20
>  	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n=
",

[Severity: Medium]
Does publishing core->state here need smp_store_release() paired with
smp_load_acquire() on the lockless readers?

On ARM64, av1e_core_init() increments core->boot_id and writes
core->state =3D AV1E_CORE_INIT while still holding core->lock, and its
lockless fast path (READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT) returns
without taking core->lock.  A concurrent caller taking that fast path can
observe AV1E_CORE_INIT before earlier writes to core->boot_id,
core->hfi.queue_info.max_dma_queue_entries, or core->caps become visible,
causing av1e_session_start() to capture a stale boot_id and fail with -EIO
in av1e_session_submit() (or compute sync_id modulo 1).

av1e_session_alive() also reads core->state with READ_ONCE() before
core->boot_id and needs smp_load_acquire() as well.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drive=
rs/media/platform/qcom/av1e/av1e_hfi_response.c
> index c4f0ccf1993a0..ff0581fa321ed 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
> @@ -124,6 +124,39 @@ int av1e_hfi_handle_sys_init_resp(struct av1e_core *=
core)
>  	return err;
>  }
> =20
> +/* Drain the MsgQ and dispatch each packet */
> +void av1e_hfi_process_msg_queue(struct av1e_core *core)
> +{
> +	struct av1e_hfi_pkt *pkt =3D (struct av1e_hfi_pkt *)core->hfi.msg_scrat=
ch;
> +	u32 read_len;
> +	int ret;
> +
> +	for (;;) {
> +		ret =3D av1e_hfi_msgq_read(core, pkt, AV1E_HFI_SCRATCH_SIZE, &read_len=
);
> +		if (ret =3D=3D -ENODATA)
> +			break;
> +		if (ret) {
> +			dev_err(core->dev, "MsgQ read failed %d\n", ret);
> +			break;
> +		}

[Severity: Medium]
If av1e_hfi_msgq_read() returns -EBADMSG after reading an earlier packet in
the same burst, does breaking out here leave MsgQ interrupts masked?

When av1e_hfi_queue_try_read() reads a packet while more bytes remain
queued, it clears qheader_rx_req to 0 and only re-arms it to 1 on the
empty-queue path.  If the next packet fails the size check,
av1e_hfi_queue_try_read() sets qheader_read_idx =3D write_idx and returns
-EBADMSG without re-arming qheader_rx_req or reporting qheader_tx_req.

Breaking out of the loop leaves qheader_rx_req at 0 (silencing later MsgQ
interrupts and causing session timeouts) and skips ringing
av1e_vpu_host_int_req() if firmware had set qheader_tx_req while stalled on
a full MsgQ.  Continuing the loop on -EBADMSG or re-arming qheader_rx_req
and reporting tx_req in av1e_hfi_queue_try_read() avoids wedging the queue.

> +
> +		/* A short packet would be parsed with the previous message's fields */
> +		if (pkt->header.size < sizeof(pkt->header) + sizeof(pkt->packet) ||
> +		    pkt->header.size > read_len) {
> +			dev_err_ratelimited(core->dev, "MsgQ: bad packet size %u, read %u\n",
> +					    pkt->header.size, read_len);
> +			continue;
> +		}

[Severity: Low]
Does av1e_hfi_sys_init_step() in this same file need the same minimum size
check before calling av1e_hfi_process_sys_init_resp()?

av1e_hfi_queue_try_read() accepts any packet with pkt_size >=3D sizeof(u32)
and copies into the reused msg_scratch buffer without clearing trailing
bytes.  av1e_hfi_process_sys_init_resp() switches on pkt->packet.type
before checking read_len or pkt->header.size, and av1e_hfi_check_sys_resp()
reads pkt->packet.flags and pkt->header.session_id before verifying
pkt->header.size >=3D min_size, so a truncated SysInit packet can be
dispatched using stale bytes from an earlier message.

> +
> +		/* The host only sends single-packet messages and expects the same bac=
k */
> +		if (pkt->header.num_packets !=3D 1)
> +			dev_warn_ratelimited(core->dev, "MsgQ: %u packets, only the first is =
handled\n",
> +					     pkt->header.num_packets);
> +
> +		av1e_session_process_msg_pkt(core, pkt);
> +	}
> +}

[Severity: Low]
Should this skip calling av1e_session_process_msg_pkt() when
pkt->header.num_packets is 0?  A zero-packet message currently logs the
warning and still parses unpopulated pkt->packet bytes.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/medi=
a/platform/qcom/av1e/av1e_probe.c
> index cdde5e1f03a59..ffa714179dd92 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_probe.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
> @@ -197,6 +197,7 @@ static void av1e_v4l2_release(struct v4l2_device *v4l=
2_dev)
>  {
>  	struct av1e_core *core =3D container_of(v4l2_dev, struct av1e_core, v4l=
2_dev);
> =20
> +	ida_destroy(&core->sess_ida);
>  	mutex_destroy(&core->lock);
>  	kfree(core);
>  }

[Severity: Medium]
Can core->dev be freed before av1e_v4l2_release() runs, causing a
use-after-free when an open V4L2 file closes after platform device removal?

av1e_probe() stores core->dev =3D dev without taking get_device(dev).  When
av1e_remove() runs, video_unregister_device() -> device_del() immediately
drops vdev->dev's reference on core->dev via put_device(parent), and
v4l2_device_unregister() -> v4l2_device_disconnect() drops v4l2_dev's
reference.  If the platform device is unregistered while a file descriptor
remains open, core->dev is freed before close() runs av1e_session_stop(),
which dereferences core->dev in dev_err() (and in DMA teardown in later
patches).

Taking core->dev =3D get_device(dev) in av1e_probe() and releasing it with
put_device(core->dev) in av1e_v4l2_release() and probe error paths keeps
core->dev valid for the lifetime of av1e_core.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/me=
dia/platform/qcom/av1e/av1e_session.c
> index f48a4be72c2aa..d56834effef69 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_session.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_session.c

[ ... ]

> +static bool av1e_session_fence_space(struct av1e_core *core)
> +{
> +	return READ_ONCE(core->last_fence_id) - READ_ONCE(core->completed_fence=
_id) <
> +	       core->hfi.queue_info.max_dma_queue_entries;
> +}

[Severity: Medium]
Can the unsigned subtraction in av1e_session_fence_space() underflow when
evaluated without core->lock?

av1e_session_submit() drops core->lock around wait_event_timeout(), allowing
another submission and fence completion between the two READ_ONCE() loads:

CPU0 (av1e_session_submit)          CPU1 / IRQ thread
wait_event_timeout(...)
  READ_ONCE(last_fence_id) -> N
                                    IRQ completes fence N
                                    CPU1 submits fence N + 1
                                    IRQ completes fence N + 1
  READ_ONCE(completed_fence_id) -> N + 1
  (u32)(N - (N + 1)) =3D=3D 0xffffffff  <-- falsely full

Because no further fence interrupts will arrive on the empty queue, CPU0
sleeps for the full AV1E_SESS_TIMEOUT_MS (2000 ms) and can fail with
-ETIMEDOUT.  Casting the difference to s32, as av1e_session_fence_done()
does, avoids the underflow.

[ ... ]

> +/* Only after av1e_session_init() */
> +void av1e_session_destroy(struct av1e_session *sess)
> +{
> +	struct av1e_core *core =3D sess->core;
> +
> +	if (!sess->id)
> +		return;
> +
> +	av1e_session_stop(sess);
> +
> +	spin_lock(&core->sess_lock);
> +	list_del_init(&sess->list);
> +	sess->state =3D AV1E_SESS_INACTIVE;
> +	spin_unlock(&core->sess_lock);
> +
> +	/* The IRQ thread may still be using the session it looked up */
> +	synchronize_irq(core->irq);
> +
> +	ida_free(&core->sess_ida, sess->id);
> +	sess->id =3D 0;
> +}

[Severity: Medium]
Can synchronize_irq(core->irq) run here after av1e_remove() and devres have
already freed core->irq?

core->irq is registered with devm_request_threaded_irq(), so when an open
V4L2 file outlives av1e_remove(), devres_release_all() calls free_irq(),
deactivating the IRQ domain and dropping irqchip runtime PM before the file
closes.  Calling synchronize_irq() afterward invokes
__irq_get_irqchip_state() on a deactivated or PM-suspended irqchip and risks
a use-after-free of irq_desc if the device was unregistered.

Since av1e_core_deinit() already calls disable_irq(core->irq) under
core->lock and the IRQ thread never takes core->lock, holding core->lock and
calling synchronize_irq() only when core->irq_on is true avoids touching a
freed IRQ.

> +
> +static bool av1e_session_state_left(struct av1e_session *sess, enum av1e=
_session_state state)
> +{
> +	return av1e_session_get_state(sess) !=3D state || !av1e_session_alive(s=
ess);
> +}
> +
> +int av1e_session_start(struct av1e_session *sess)
> +{
> +	struct av1e_core *core =3D sess->core;
> +	enum av1e_session_state state;
> +	int ret;
> +
> +	state =3D av1e_session_get_state(sess);
> +	if (state !=3D AV1E_SESS_CREATED) {
> +		dev_err(core->dev, "session %u: start in state %d\n", sess->id, state);
> +		return -EINVAL;
> +	}
> +
> +	/* Before submitting, the OPEN response moves the session on */
> +	sess->boot_id =3D READ_ONCE(core->boot_id);
> +	av1e_session_set_state(sess, AV1E_SESS_STARTING);
> +
> +	ret =3D av1e_session_submit(sess, av1e_session_cmd_start, NULL);
> +	if (ret)
> +		goto err_stop;
> +
> +	wait_event_timeout(sess->state_wq, av1e_session_state_left(sess, AV1E_S=
ESS_STARTING),
> +			   msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
> +
> +	state =3D av1e_session_get_state(sess);
> +	if (state !=3D AV1E_SESS_STARTED) {
> +		dev_err(core->dev, "session %u: start failed, state %d\n", sess->id, s=
tate);
> +		ret =3D -EIO;
> +		if (state =3D=3D AV1E_SESS_STARTING)
> +			ret =3D -ETIMEDOUT;
> +		goto err_stop;
> +	}
> +
> +	return 0;
> +
> +err_stop:
> +	av1e_session_stop(sess);
> +
> +	return ret;
> +}

[Severity: Medium]
Does jumping to err_stop here send HFI_CMD_STOP and HFI_CMD_CLOSE for a
session that was never opened in firmware?

If av1e_session_submit() fails before queueing HFI_CMD_OPEN (for example
-ENOSPC when CmdQ is full) or firmware rejects HFI_CMD_OPEN (moving state to
AV1E_SESS_ERROR), av1e_session_stop() still sees fw_alive true and state
neither STOPPING nor STOPPED, so it submits HFI_CMD_STOP and HFI_CMD_CLOSE
for an unopened session and can block for another 2-second timeout.

Separately, ignoring the return value of wait_event_timeout() causes a core
teardown or reset (!av1e_session_alive(sess) while state is still
AV1E_SESS_STARTING) to overwrite ret =3D -EIO with -ETIMEDOUT.

[ ... ]

> +/* Called with core->sess_lock held */
> +static void av1e_session_error_locked(struct av1e_session *sess)
> +{
> +	if (sess->state =3D=3D AV1E_SESS_ERROR)
> +		return;
> +
> +	sess->state =3D AV1E_SESS_ERROR;
> +	if (sess->ops && sess->ops->error)
> +		sess->ops->error(sess);
> +	wake_up_all(&sess->state_wq);
> +}

[Severity: Medium]
Can av1e_session_error_locked() overwrite non-active states
(AV1E_SESS_STOPPING, AV1E_SESS_STOPPED, AV1E_SESS_CREATED, or
AV1E_SESS_INACTIVE) and fire sess->ops->error() on a stopping or closed
session?

av1e_session_process_msg_pkt() releases core->sess_lock right after looking
up sess, so an in-flight error response can race with av1e_session_stop() or
av1e_session_destroy():

CPU0 (av1e_session_stop)            IRQ thread (av1e_session_process_msg_pk=
t)
                                    lookup sess under sess_lock, unlock
av1e_session_set_state(CREATED)
                                    av1e_session_error(sess)
                                      sess->state =3D AV1E_SESS_ERROR  <-- =
wedges
                                      sess->ops->error(sess)

Overwriting AV1E_SESS_CREATED permanently wedges the session in
AV1E_SESS_ERROR so later av1e_session_start() calls fail with -EINVAL;
overwriting AV1E_SESS_STOPPING or AV1E_SESS_STOPPED causes
av1e_session_stop() to report a spurious -EIO, and overwriting
AV1E_SESS_INACTIVE fires ops->error() after av1e_session_destroy() has
unlinked the session.  Only transitioning to AV1E_SESS_ERROR from active
states (AV1E_SESS_STARTING and AV1E_SESS_STARTED) avoids these races.

[ ... ]

> +	case HFI_MSG_EVENT_NOTIFY_2:
> +		dev_info(core->dev, "session %u: event 0x%x data 0x%x 0x%x\n", sess_id,
> +			 pkt->event_notify.event_id, pkt->event_notify.data1,
> +			 pkt->event_notify.data2);
> +		break;

[Severity: Low]
Should this check that pkt->header.size covers struct av1e_hfi_event_notify
before reading pkt->event_notify?  av1e_hfi_process_msg_queue() only checks
sizeof(pkt->header) + sizeof(pkt->packet) on the reused msg_scratch buffer,
so a truncated event packet logs stale data from earlier messages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D19
