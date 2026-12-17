Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538247;
	b=iFJ5Pb+QFBu+94vJgu1VmT+XDKRG+WGgNUuz7v1e0YU/jxGlJ20P9/NzYnPqusTYaFDB
	 Mc10Y8WfMV0lApkZdi0mphNqccDQRtqSlV/FY/ciWz5EsnRK1bfwKWLQDWaZiTreGoQMQ
	 R7PVkw1e6sMMcQO6G/f5VUJcwC0odSedxXsTr4pr7kXLj7T0w6ww8s3w++0T7l+w52r8Q
	 P2hymxwm3hM1gNO1dzPa6HxrvTfDnzK1BJ7omccvkuIIPKTUHlOmU4XQtcO47UB5/xtl1
	 0LqgUMy6CTg0M7NpcGamqztlcNh/tqdTC4vEGuS2YmatEJfRJzrf+a6AAXeUCQJOKSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i3QhXVJB3dmvgeiCjPzfybwvlBqBisaeXiHflf5Sj8U=;
	b=AT60ROK/RQAZuKjVbCYq967Ta+zWyo1BcO+fluENFR+UHZlqMC88QCVXkDkaByTQnPrK
	 Q+xgadZ8HnLLiaLw+MLRxW+WMhQx8tKh3HXxGgaN243mez1UbGEmkOaH3p7+LW43duTg9
	 qZtuHNgLKxmbXb0dWC4t2QxncJoqfWwDM3j0u/hmMG8TPdt0AZOryGn4nowSBQ2gTEr7/
	 VdXL2vZEyDH7oP0D3k7/yxF/leTzeozvE8NjXsOl2PcZkObkFiEbIOnBv3vtu2uJyCUpr
	 zcvW8rGmEh5R9J9Sp0t63GCy1/mvQd/7GKx9wkPMw1pysIZH0niolnZ+eDBp4Bd/rIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZLpr8rp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73413606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZLpr8rp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C175E1F000D9;
	Thu, 17 Dec 2026 20:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538247;
	bh=i3QhXVJB3dmvgeiCjPzfybwvlBqBisaeXiHflf5Sj8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EZLpr8rpp+uBSCDK5gwRFnaf9qzXHYsyYmmRPpgFvXE/7HN8zA5M5Mjf850iVTbi9
	 PpDSLI3+pV/moPKq8vSQlFoS9dZqKO5kshBmd7Yth44QddIX4+VWDb5ygbCcEX7538
	 o8Fj9TiGsAuJJQl34ycuOE2Gw/4DaPf/aeMy2JBLupLbXANwgJBlAM33yNJT4No2iQ
	 kHIkoUG72+XoMnSPBXBGDxvWvPgs/jcm8frfGHCYT8e4EUerSzngxrmRDMliej1rEG
	 +3YqmGKervYCkHWOIUpUBeKdZeNyq5e+wxnTy5h5zVUSFEE1HhCUDWNVn4hiel+Qus
	 UHyx5ZLLgbGxQ==
Message-ID: <sashiko-outbox-276143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 29/36] media: qcom: av1e: Recover from firmware
 exceptions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-30-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-30-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 20:10:46 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] media: qcom: av1e: missing release/acquire barriers on
  core->state publication
- [Medium] media: qcom: av1e: unbounded DbgQ drain before VPU abort in
  av1e_core_reset()
- [Medium] media: qcom: av1e: unmasked IRQ and ungated CMD_DONE after FW
  exception
- [Medium] media: qcom: av1e: av1e_session_error_all() clobbers
  AV1E_SESS_STOPPED
- [Medium] media: qcom: av1e: av1e_session_error_all() poisons
  AV1E_SESS_STARTING queue
- [Medium] media: qcom: av1e: av1e_core_deinit() fails to disable
  reset_work
- [Low] media: qcom: av1e: plain core->state reads race with lockless
  cmpxchg()
- [Low] media: qcom: av1e: av1e_core_init() requests firmware before
  checking gave_up
- [Low] media: qcom: av1e: av1e_vpu_stop_axi_traffic() duplicates FIO
  read helper
--

commit 88f8bd9d38b4a66254b2eec30db5f6e91920e250
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Recover from firmware exceptions

This commit adds recovery from firmware exceptions by moving the core to
AV1E_CORE_ERROR, failing active sessions, and resetting the core so the
next open cold boots it.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index a04885ad345e9..809d914dc18e3 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c
> @@ -151,9 +151,102 @@ static void av1e_core_set_irq(struct av1e_core *cor=
e, bool on)
>  	core->irq_on =3D on;
>  }
> =20
[ ... ]
> +	av1e_core_set_irq(core, false);
> +	if (core->powered) {
> +		av1e_vpu_dump_status(core);
> +		av1e_hfi_process_dbg_queue(core);
> +		if (av1e_vpu_abort_vpu(core))
> +			dev_err(core->dev, "VPU abort failed\n");
> +	}

[Severity: Medium]
Can av1e_hfi_process_dbg_queue() loop indefinitely here while holding
core->lock?

av1e_hfi_process_dbg_queue() drains DbgQ in an unbounded loop until
-ENODATA, and av1e_hfi_iface_read() rings av1e_vpu_host_int_req() when
tx_req_set is set.  Because this runs before av1e_vpu_abort_vpu() stops
the VPU, misbehaving firmware that keeps advancing qheader_write_idx
will wedge reset_work on system_freezable_wq and stall all callers of
core->lock (including av1e_core_deinit() and av1e_session_stop()).

Since DbgQ lives in host DMA memory until av1e_hfi_queues_deallocate(),
aborting the VPU before draining DbgQ and bounding the drain loop would
avoid this.

[ ... ]

> @@ -176,6 +269,13 @@ int av1e_core_init(struct av1e_core *core)
>  		goto exit;
>  	} else if (core->state =3D=3D AV1E_CORE_INIT) {
>  		goto exit;
> +	} else if (core->state =3D=3D AV1E_CORE_ERROR) {
> +		av1e_core_reset(core);
> +	}

[Severity: Low]
Do these plain reads of core->state race with the lockless cmpxchg() in
av1e_core_fatal()?

av1e_core_fatal() updates core->state from AV1E_CORE_INIT to
AV1E_CORE_ERROR without holding core->lock, while av1e_core_init(),
av1e_core_reset_failed(), and av1e_session_stop() perform unmarked loads
of core->state under core->lock.  Sampling READ_ONCE(core->state) once
into a local variable here, and using READ_ONCE(core->state) in
av1e_core_reset_failed() and av1e_session_stop(), avoids the data race
and prevents compiler reordering from falling through both branches.

> +
> +	if (core->gave_up) {
> +		ret =3D -EIO;
> +		goto exit;
>  	}

[Severity: Low]
Should core->gave_up be checked before av1e_fw_request()?

Once the core exceeds AV1E_MAX_RESETS and sets core->gave_up, it stays
in AV1E_CORE_DEINIT until the next probe.  Every later open() or
STREAMON will miss the AV1E_CORE_INIT fast path, run request_firmware()
to load the firmware image from storage, acquire core->lock, and then
immediately release the firmware and return -EIO.

Checking READ_ONCE(core->gave_up) before av1e_fw_request() (paired with
WRITE_ONCE(core->gave_up, true) in av1e_core_reset()) would avoid the
repeated firmware I/O and allocation overhead.

[ ... ]

> @@ -199,10 +299,12 @@ int av1e_core_init(struct av1e_core *core)
> =20
>  	release_firmware(fw);
> =20
> +	/* Before the interrupt, so that av1e_core_fatal() takes an early excep=
tion */
> +	WRITE_ONCE(core->boot_id, core->boot_id + 1);
> +	WRITE_ONCE(core->state, AV1E_CORE_INIT);
> +
>  	/* SysInit is polled, the interrupt is only needed from here on */
>  	av1e_core_set_irq(core, true);
> -	WRITE_ONCE(core->boot_id, core->boot_id + 1);
> -	core->state =3D AV1E_CORE_INIT;

[Severity: Medium]
Does publishing AV1E_CORE_INIT with plain WRITE_ONCE() miss release and
acquire ordering against core->caps and core->boot_id?

On ARM64, the unlocked fast path in av1e_core_init() uses plain
READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT before returning to av1e_open()
and av1e_start_streaming(), and av1e_session_alive() performs two plain
READ_ONCE() loads of core->state and core->boot_id.  Without release and
acquire barriers, a concurrent reader can observe AV1E_CORE_INIT with
zeroed core->caps on first boot or a stale core->boot_id after a reset,
causing wrong V4L2 limits or spurious -EIO failures on STREAMON.

Pairing smp_store_release(&core->state, AV1E_CORE_INIT) here with
smp_load_acquire(&core->state) in the av1e_core_init() fast path and
av1e_session_alive() would order those updates.

[ ... ]

> @@ -225,19 +327,44 @@ int av1e_core_init(struct av1e_core *core)
[ ... ]
>  void av1e_core_deinit(struct av1e_core *core)
>  {
> +	enum av1e_core_state state;
> +
>  	mutex_lock(&core->lock);
>  	core->removed =3D true;
> -	if (core->state !=3D AV1E_CORE_DEINIT) {
> -		av1e_core_set_irq(core, false);
> -		av1e_core_vpu_deinit(core);
> -		av1e_core_power_off(core);
> -		/* The core is in reset, nothing writes to these anymore */
> -		av1e_session_free_dead_bufs(core);
> -		av1e_hfi_queues_deallocate(core);
> -		core->state =3D AV1E_CORE_DEINIT;
> -	}
> +	/*
> +	 * Claimed from INIT with the interrupt off, a later av1e_core_fatal()
> +	 * does nothing. A failed core is reset as av1e_core_reset_work() would.
> +	 */
> +	av1e_core_set_irq(core, false);
> +	state =3D cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_DEINIT);
> +	if (state =3D=3D AV1E_CORE_ERROR)
> +		av1e_core_reset(core);
> +	else if (state =3D=3D AV1E_CORE_INIT)
> +		av1e_core_teardown(core, true);
>  	mutex_unlock(&core->lock);
> +
> +	/* A reset queued meanwhile sees @removed and does nothing */
> +	cancel_work_sync(&core->reset_work);
> +}

[Severity: Medium]
Can a non-IRQ caller of av1e_core_fatal() queue core->reset_work after
cancel_work_sync() returns, causing a use-after-free of core?

av1e_core_fatal() is documented as callable from process context or a
work item without core->lock (and commit "media: qcom: av1e: Detect a
hung firmware" adds such callers).  disable_irq() only synchronizes with
the IRQ thread, and cancel_work_sync() does not prevent a late
queue_work():

CPU0                          CPU1
av1e_core_fatal()
  cmpxchg(state, INIT, ERROR)
  /* preempted */
                              av1e_remove()
                                av1e_core_deinit()
                                  core->removed =3D true
                                  av1e_core_reset(core)
                                  cancel_work_sync(&core->reset_work)
                                v4l2_device_put(&core->v4l2_dev)
  queue_work(..., &reset_work)
                              /* last fd closes */
                              av1e_v4l2_release()
                                mutex_destroy(&core->lock)
                                kfree(core)
                              av1e_core_reset_work()
                                mutex_lock(&core->lock) <-- use-after-free

Using disable_work_sync(&core->reset_work) here instead of
cancel_work_sync() would suppress any late queue_work() from an
in-flight av1e_core_fatal().

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drive=
rs/media/platform/qcom/av1e/av1e_hfi_response.c
> index 359e267ac1e58..7e45d7297b8d1 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
> @@ -219,6 +227,9 @@ irqreturn_t av1e_hfi_isr_handler(int irq, void *data)
>  	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events)) {
>  		av1e_vpu_handle_sfr(core);
>  		av1e_hfi_process_dbg_queue(core);
> +		/* Does not take core->lock, which is held around disable_irq() */
> +		av1e_core_fatal(core, "FW exception");
> +		return IRQ_HANDLED;
>  	}
> =20
>  	if (test_and_clear_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events)) {

[Severity: Medium]
Can the VPU keep firing interrupts and running the CMD_DONE path after
av1e_core_fatal() moves the core to AV1E_CORE_ERROR?

av1e_core_fatal() defers disable_irq() to reset_work, while the
exception path returns without masking the VPU interrupt or clearing
AV1E_IRQ_EVT_CMD_DONE, and the CMD_DONE branch does not check
READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT.  Until reset_work acquires
core->lock and disables the IRQ, a faulting VPU can re-trigger the
interrupt repeatedly or drain MsgQ against the crashed core, causing
HFI_CMD_DRAIN to emit a spurious V4L2_EVENT_EOS and HFI_CMD_CLOSE to
overwrite AV1E_SESS_ERROR back to AV1E_SESS_STOPPED.

Masking the VPU interrupt and clearing AV1E_IRQ_EVT_CMD_DONE on
exception, and gating the CMD_DONE branch on
READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT, would prevent post-fatal IRQ
and MsgQ processing.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/me=
dia/platform/qcom/av1e/av1e_session.c
> index 2fcd626aabbc9..fd52d2e126f6e 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_session.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_session.c
> @@ -933,6 +941,23 @@ static void av1e_session_error(struct av1e_session *=
sess)
>  	spin_unlock(&sess->core->sess_lock);
>  }
> =20
> +/*
> + * Fail every session on a FW failure and at remove. A session that is n=
ot
> + * started has nothing in the FW, it starts again on the next boot.
> + */
> +void av1e_session_error_all(struct av1e_core *core)
> +{
> +	struct av1e_session *sess;
> +
> +	spin_lock(&core->sess_lock);
> +	list_for_each_entry(sess, &core->sessions, list)
> +		if (sess->state !=3D AV1E_SESS_INACTIVE && sess->state !=3D AV1E_SESS_=
CREATED)
> +			av1e_session_error_locked(sess);
> +	spin_unlock(&core->sess_lock);
> +
> +	wake_up_all(&core->fence_wq);
> +}

[Severity: Medium]
Can av1e_session_error_all() clobber a session that is already in
AV1E_SESS_STOPPED?

If a firmware exception or device removal runs after HFI_CMD_CLOSE sets
sess->state to AV1E_SESS_STOPPED but before av1e_session_stop() checks
the state, av1e_session_error_locked() overwrites it to AV1E_SESS_ERROR
and calls av1e_session_err().  That makes av1e_session_stop() report a
spurious -EIO failure and calls vb2_queue_error() on both queues,
leaving a still-streaming sibling queue stuck with q->error set during a
single-queue STREAMOFF.

Excluding AV1E_SESS_STOPPED here would avoid failing already-closed
sessions.

[Severity: Medium]
Does calling av1e_session_error_locked() on a session in
AV1E_SESS_STARTING leave q->error permanently set on the non-streaming
queue?

When a firmware exception fires while another instance is waiting in
av1e_start_streaming() -> av1e_session_start(), av1e_session_err() calls
vb2_queue_error() on both queues while the starting queue still has
q->streaming =3D=3D 0.  av1e_start_streaming() then fails STREAMON without
clearing q->error, and vb2_core_streamon() never clears q->error on a
later retry, so QBUF, DQBUF, and poll keep failing with -EIO or EPOLLERR
until userspace explicitly issues STREAMOFF on that queue or closes the
fd.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers=
/media/platform/qcom/av1e/av1e_vpu_common.c
> index 1eb18222006f2..8764d321d93ab 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> @@ -150,6 +150,53 @@ static int av1e_vpu_wait_fio_ready(struct av1e_core =
*core)
>  				  AV1E_REG_READ_SLEEP_US, AV1E_REG_POLL_TIMEOUT_US);
>  }
> =20
> +/*
> + * Request to stop initiation of new AXI traffic and acknowledge abort o=
f any
> + * ongoing AXI traffic.
> + */
> +static int av1e_vpu_stop_axi_traffic(struct av1e_core *core)
> +{
[ ... ]
> +	while (true) {
> +		writel(AV1E_VCORE_BUS_STATUS &
> +		       AV1E_CONTROL_REG_VPU_FIO_ADDR_FIO_ADDR_BMSK,
> +		       av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_ADDR));
> +		ret =3D av1e_vpu_wait_fio_ready(core);
> +		if (ret) {
> +			dev_err(core->dev, "read access of indirect FIO failed\n");
> +			return ret;
> +		}
> +
> +		fio_data =3D readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_DATA));
> +		if (!fio_data)
> +			break;
> +
> +		if (count >=3D AV1E_REG_READ_010_TRIES) {
> +			/* Not fatal, the PAS shutdown and the ARES pulse reset the core */
> +			dev_warn(core->dev, "AXI transactions did not stop (0x%x)\n", fio_dat=
a);
> +			break;
> +		}
> +		usleep_range(AV1E_REG_READ_SLEEP_US, AV1E_REG_READ_SLEEP_US * 2);
> +		count++;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Could this reuse av1e_vpu_read_fio_data() instead of open-coding the
indirect FIO read of AV1E_VCORE_BUS_STATUS?

Moving av1e_vpu_read_fio_data() above av1e_vpu_stop_axi_traffic() would
avoid duplicating the FIO read sequence.  Also, checking count >=3D
AV1E_REG_READ_010_TRIES before incrementing count executes 11 reads
instead of 10, and av1e_vpu_stop_axi_traffic() can return void since its
only caller, av1e_vpu_abort_vpu(), ignores the return value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D29
