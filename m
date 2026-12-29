Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529255;
	b=MnduF5eSvvgOCjC7hMWH9ym/OV3X+BbtESYpKz/iUTCslXTNiWYGXAxraXqMWz0EG64c
	 40vyE1BRixKHYnOPuFyGJkAKsKzG2bOp7RpjsSPgy0zRZ+eaWRl90ZrJ/4dqMc06z60pm
	 f7KmMlMweNJT0S0RNUbjKKO74YWxP3XS9dpzUciWenQ/LaFhSoyRS8oBKXSu/ywYDfZpd
	 9w+OnXyHFeGxVMxxqDMbzfbaQxKApXGh+fbHhAl3QByDSI+xK2H6xX/DcNE8VnadZ1Tlr
	 K9eHNaiWK6wnSNr1vlXccrwknS8IAdVKj9kVpTY3fXgdlPqM5/Fj7i/cDSptNI55NAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b4MRUuOlfiaEpSYqcYkYkWQuyJPfE1PAlI8/nirdMug=;
	b=lT3ZtCbFxT2lVZCfRg+40J2J5U10qpTneW89UI2R5euMX25wePsWiJdGN2/oKtgcSdTu
	 Om2M5qSt+ZbPdR3q5Yssk4Y5LpC76/kAd92omJIgla6dSf3PXAofCOAmlFq/mBQygfW1c
	 VCWW1gH/8CQ+82oQUY0VC/cdStJARyRnnrfQ3NfdF6MM3kIswrQUPedBYe5qbHDl2Sjka
	 qCHdpC2t4ZIiMRpyT5mYbQopys14EX7upHwWLgdj6CBHVvg0hUTnmMoqQbDwEBBYiN5du
	 miDMfXZ3F8ehj2OXH41hyeAQ15eoLXJqvcL/4rtEW1melAyqeC62KTcr9pilCbuUdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEcC297o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F53606A330;
	Tue, 29 Dec 2026 07:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEcC297o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D1E1F000D9;
	Tue, 29 Dec 2026 07:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529255;
	bh=b4MRUuOlfiaEpSYqcYkYkWQuyJPfE1PAlI8/nirdMug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UEcC297o4f+8YeEot20eBNMLBe4IRLZSPrZCYJrzF1gcpKUUWT/jHgXSU6uHhcuSu
	 JSCXOS6z3eIMxUgyodWvP7kM7CUi1/X1ULJ/kaZwhBflBcslYk8S7wUbkpmjTb+2Dk
	 RJZQ/bwi0hEIgvCfXLgY+h4MzrufB+ZjBPpLyU3clkf+DD4XERSOlMQdjnv91qtD8/
	 nd5YW+onn5cpzEp7V+yUJr7U91WYtdItRdFj7A+OMYbksc7pKLf8dFwFuiLDjgXZ18
	 0r6l+R29KuSJxX3yr6KdKt7qoenxxs38yvuapGYRwUrV+2ZnTDETeQPdzLM21H/rnb
	 x7oA+qR5I7vCw==
Message-ID: <sashiko-outbox-291249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 6/6] firmware: qcom: Add TrustZone and QSEE log
 tracing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-6-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
 <20261229-qcom_secure_log_rfc-v2-6-e04302779d2d@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 07:27:34 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] firmware: qcom: ignore HLOS-unmapping flag in
  qcom_secure_log_query_status()
- [Medium] firmware: qcom: unbind/rebind orphans QSEE buffer and fails
  with -EBUSY
- [Medium] firmware: qcom: non-atomic cursor reads tear in
  qcom_log_read_position()
- [Medium] firmware: qcom: per-poll kvmalloc()/kvfree() churn in
  qcom_log_read_log()
- [Low] firmware: qcom: qcom_secure_log_get_layout() falls back to
  legacy on >9.4
- [Low] firmware: qcom: mix guard(mutex) and goto unwind in
  qcom_secure_log_qsee_init()
- [Low] firmware: qcom: one-shot IMEM slot kept mapped in
  qcom_secure_log_tz_init()
- [Low] firmware: qcom: separate 50 ms pollers in qcom_log_collect()
  double wakeups
--

commit 508e9fc9451c83abae63629b370eb7b12b453cc1
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

firmware: qcom: Add TrustZone and QSEE log tracing

This commit adds the qcom_secure_log driver to poll plaintext TrustZone
and QSEE diagnostic ring buffers and emit complete log lines through the
qcom_secure_log:qcom_log trace event.

> diff --git a/drivers/firmware/qcom/qcom_secure_log.c b/drivers/firmware/q=
com/qcom_secure_log.c
> new file mode 100644
> index 0000000000000..efb58c23a6a36
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_secure_log.c

[ ... ]

> +static int qcom_secure_log_get_layout(struct device *dev, bool *enlarged)
> +{
> +	u64 version;
> +	u32 major, minor;
> +	int ret;
> +
> +	ret =3D qcom_scm_get_feat_version(QCOM_SCM_FEAT_DIAG_ID, &version);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Cannot query TZ diagnostic feature ver=
sion\n");
> +
> +	major =3D FIELD_GET(GENMASK_ULL(31, 22), version);
> +	minor =3D FIELD_GET(GENMASK_ULL(21, 12), version);
> +	/* Diagnostic feature versions 9.2, 9.3 and 9.4 use 32-bit positions. */
> +	*enlarged =3D major =3D=3D 9 && (minor =3D=3D 2 || minor =3D=3D 3 || mi=
nor =3D=3D 4);
> +	return 0;
> +}

[Severity: Low]
What happens on firmware reporting a diagnostic feature version newer than
9.4, such as 9.5 or 10.0?

Right now any version outside 9.2..9.4 silently falls back to *enlarged =3D
false, so the driver allocates a 32 KiB QSEE buffer and parses 32-bit
cursor fields as 16-bit halves.  Rejecting unknown versions with
-EOPNOTSUPP (or matching a version range if 32-bit positions remain
forward-compatible) would avoid silent cursor corruption.

[ ... ]

> +static bool qcom_log_read_position(struct qcom_log_ring *log,
> +				   struct qcom_log_cursor *pos)
> +{
> +	union {
> +		struct qcom_log_position_legacy legacy;
> +		struct qcom_log_position wide;
> +	} state;
> +
> +	if (log->source =3D=3D QCOM_LOG_TZ) {
> +		const struct qcom_tz_log *tz =3D container_of(log, struct qcom_tz_log,=
 ring);
> +		size_t size =3D qcom_log_position_size(log);
> +
> +		memcpy_fromio(&state, tz->base + tz->ring_off - size, size);
> +	} else {
> +		const struct qcom_qsee_log *qsee =3D container_of(log, struct qcom_qse=
e_log, ring);
> +
> +		if (log->enlarged) {
> +			const struct qcom_log_position *producer =3D qsee->buf;
> +
> +			state.wide.wrap =3D READ_ONCE(producer->wrap);
> +			state.wide.offset =3D READ_ONCE(producer->offset);
> +		} else {
> +			const struct qcom_log_position_legacy *producer =3D qsee->buf;
> +
> +			state.legacy.wrap =3D READ_ONCE(producer->wrap);
> +			state.legacy.offset =3D READ_ONCE(producer->offset);
> +		}
> +	}

[Severity: Medium]
Can qcom_log_read_position() return a torn (wrap, offset) cursor?

On arm64, generic memcpy_fromio() falls back to byte-by-byte __raw_readb()
whenever count < sizeof(long) (always true for 4-byte legacy TZ cursors)
or the address is not 8-byte aligned, and qcom_secure_log_tz_init() only
checks 4-byte alignment on phys without checking tz->ring_off.  For QSEE,
wrap and offset are read with two separate READ_ONCE() loads.

kworker (qcom_log_read_log)        TrustZone / QSEE firmware
producer =3D {W, 200}
qcom_log_copy() [100..200)
                                   wraps to {W + 1, 250},
                                   overwriting [100..200)
qcom_log_read_position(&after)
  reads old wrap W, new offset 250 <-- torn cursor
advanced =3D 50 <=3D ring_len - count  <-- overrun missed

A torn post-copy sample bypasses overrun detection and emits overwritten
bytes, while a byte tear on TZ offset can read stale or unwritten ring
data.  Validating natural alignment on the TZ cursor, using single aligned
loads (readl()/readq() or a single 32-bit/64-bit READ_ONCE()), and
stabilizing with a bounded re-read loop if firmware writes wrap and offset
separately would prevent torn samples.

[ ... ]

> +	data =3D kvmalloc(count, GFP_KERNEL);
> +	if (!data)
> +		return;

[ ... ]

> +		if (skipped =3D=3D count)
> +			goto out;
> +	}
> +
> +	if (overwritten) {
> +		log->line_len =3D 0;
> +		log->discard_line =3D true;
> +	}
> +
> +	for (i =3D skipped; i < count; i++)
> +		qcom_log_emit_char(log, data[i]);
> +	*consumer =3D *producer;
> +out:
> +	kvfree(data);
> +}

[Severity: Medium]
Does per-poll kvmalloc()/kvfree() in qcom_log_read_log() cause unnecessary
vmalloc churn and TLB shootdowns?

Whenever count exceeds PAGE_SIZE (up to 128 KiB for QSEE v2),
__kvmalloc_node_noprof() drops __GFP_DIRECT_RECLAIM on the kmalloc path
and falls back to vmalloc under fragmentation, so kvfree() triggers
vfree() and lazy vmap TLB shootdown IPIs.  During sustained overruns where
skipped =3D=3D count, consumer is never updated and every 50 ms poll repeats
the full ring_len allocation, and GFP_KERNEL reclaim in vmalloc can also
stall qcom_log_trace_disable() while it holds qcom_secure_logs_lock and
tracepoints_mutex.

Reusing a per-ring scratch buffer allocated on trace enable and freed on
disable would avoid per-poll allocations.

[ ... ]

> +static int qcom_secure_log_query_status(struct device *dev)
> +{
> +	u64 encrypted;
> +	u32 status;
> +	int ret;
> +
> +	ret =3D qcom_scm_query_secure_log_status(&status);
> +	if (!ret) {
> +		if (!(status & QCOM_SCM_SECURE_LOG_PLAIN_TEXT) ||
> +		    status & QCOM_SCM_SECURE_LOG_ENCRYPTED)
> +			return dev_err_probe(dev, -EOPNOTSUPP,
> +					     "Only unencrypted secure logs are supported\n");
> +		return 0;
> +	}

[Severity: Medium]
Should qcom_secure_log_query_status() also reject the HLOS-unmapping
policy flag in status?

qcom_scm_query_secure_log_status() documents that status carries
encryption, plaintext, and HLOS-unmapping flags, but only
QCOM_SCM_SECURE_LOG_ENCRYPTED and QCOM_SCM_SECURE_LOG_PLAIN_TEXT are
checked here.  If firmware reports plaintext alongside the HLOS-unmapping
flag, probe proceeds to map and read the TZ diagnostic buffer and register
and read the QSEE buffer directly from HLOS, risking a synchronous
external abort or XPU fault.

Checking for the HLOS-unmapping bit (or rejecting any unsupported policy
bits in status) would fail closed.

[ ... ]

> +	/* IMEM is shared with the parent SRAM driver. */
> +	slot =3D devm_ioremap(dev, res->start, sizeof(u64));
> +	if (!slot)
> +		return -ENOMEM;
> +	addr =3D readq(slot);

[Severity: Low]
Does slot need to remain mapped for the lifetime of the device?

It is only used for this single readq() during probe, yet devm_ioremap()
keeps the mapping and devres entry around until detach.  Using ioremap()
and iounmap(slot) (or devm_iounmap(dev, slot)) right after reading addr
would release it immediately.

[ ... ]

> +	guard(mutex)(&qcom_secure_logs_lock);
> +	if (qcom_qsee_log_dev)
> +		return -EBUSY;

[ ... ]

> +delete_bridge:
> +	qcom_tzmem_shm_bridge_delete(bridge);
> +free_buf:
> +	dma_free_coherent(dev, alloc_size, qsee->buf, dma);
> +free_line:
> +	devm_kfree(dev, qsee->ring.line);
> +free_qsee:
> +	devm_kfree(dev, qsee);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but qcom_secure_log_qsee_init() mixes guard(mutex) with
goto-based error unwinding, while the rest of this file uses explicit
mutex_lock()/mutex_unlock().  Per Cleanup API conventions, it would be
more consistent to either use explicit mutex_lock()/mutex_unlock() here or
convert the remaining error paths in this function to scope-based cleanup.

[ ... ]

> +	mutex_lock(&qcom_secure_logs_lock);
> +	qcom_log_add(&log->tz.ring);
> +	if (log->qsee)
> +		qcom_log_add(&log->qsee->ring);
> +	mutex_unlock(&qcom_secure_logs_lock);

[Severity: Low]
Can TZ and QSEE polling share a single delayed_work on
system_power_efficient_wq?

Both rings poll at the same 50 ms cadence and are enabled and disabled
together, yet registering two separate delayed_work items lets their
timers drift out of phase and double periodic wakeups to 40 Hz while
tracing is active.  schedule_delayed_work() also queues onto
system_percpu_wq rather than system_power_efficient_wq, even though
qcom_log_collect() has no per-CPU affinity.

[ ... ]

> +static void qcom_secure_log_remove(struct platform_device *pdev)
> +{
> +	struct qcom_secure_log *log =3D platform_get_drvdata(pdev);
> +
> +	mutex_lock(&qcom_secure_logs_lock);
> +	list_del(&log->tz.ring.node);
> +	disable_delayed_work_sync(&log->tz.ring.work);
> +	if (log->qsee) {
> +		list_del(&log->qsee->ring.node);
> +		disable_delayed_work_sync(&log->qsee->ring.work);
> +	}
> +	mutex_unlock(&qcom_secure_logs_lock);
> +}

[ ... ]

> +static struct platform_driver qcom_secure_log_driver =3D {
> +	.probe =3D qcom_secure_log_probe,
> +	.remove =3D qcom_secure_log_remove,
> +	.driver =3D {
> +		.name =3D "qcom_secure_log",
> +		.of_match_table =3D qcom_secure_log_of_match,
> +	},
> +};

[Severity: Medium]
Can unbinding and rebinding this driver via sysfs orphan the registered
QSEE buffer and disable QSEE logging until reboot?

qcom_secure_log_qsee_init() permanently pins THIS_MODULE,
qcom_qsee_log_dev, the coherent DMA buffer, and the SHM bridge, but stores
qsee->buf only in devm-allocated log->qsee.  Unbinding frees log->qsee and
loses the CPU pointer to the buffer while leaving those resources pinned,
and every later rebind fails QSEE init with -EBUSY because
qcom_qsee_log_dev is never cleared.

Setting .suppress_bind_attrs =3D true (as qcom_scm_driver does), or keeping
the registered QSEE buffer state in static storage so rebind can reattach,
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-qcom_secur=
e_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com?part=3D6
