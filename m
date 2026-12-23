Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054326;
	b=TOSqAW/JAK3uGJhQ6G6ICy98Zui6uX68I/fazcNfln9YCY8gQFQ4xEBOGuMbie2laVj7
	 NynRRoSgm1Ph86UOc7umovC0JVXMcT+tJHvQLGJ6JVc+C93hJ2+4AnIMt58+tomA2yECd
	 YP+yAXuHRJqY8FMKaRm+ZSEqwV0qn4IqolTE2EMQyjKVfs26GL++Zw5wImU4zR/vxuj2T
	 WdjH8V1KFlAcGXaIe0hnd2ybZzPDREF4FsFlXYJEwZSQ8Dh6ozDzh4V4YOJUN6LlV9T9Z
	 yL08sdmfqbbcFf8fu/gxaHp9Ri90bxZeCIvHpUUKCGSuo1VK/1mDcXYJJR2PlGDUr0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YETwwck4K0EnnWrFe2UOVnZRf/5Zsn+xjnv70r6brio=;
	b=XtDqm2jXEXxjE1U1irGPXcfA0MfR3Kd+as6zaOEs9g2UNYTRxH9/D4AxbOqYclxtxQIW
	 tLlGMRArk0dHwBWiwnbBijK+7qlTfMgYbWmRNrxSsC8e/vpFD9fZkUHF+OiSNQfghteay
	 URgQTzrTvAnC/of41AI0KbPiVbz8hobhdsNcTw7xyQJWwQPjJOovGkrQv//M0G4qDNW7l
	 nYyseEh4vNMh+Vo2AQAl5Sf2tXQUOZ1KqOB2JdSQSmP6BFIF7C/MpNJc2rWbP7ZgwdK7e
	 Vt51CVTT4sD8pTm+QYesOQm0/4y0wCBmkjFxPyd04zqHbOHSBEFmdmMhaS8PZyBxzbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbqU+odY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DD0606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbqU+odY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B04C1F000D9;
	Wed, 23 Dec 2026 19:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054326;
	bh=YETwwck4K0EnnWrFe2UOVnZRf/5Zsn+xjnv70r6brio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QbqU+odYxG2y2Q0J8yzLRy7pB+nIyzrc5BltA2l/cqfQIlQb9drFAwpCzfp5lWgNl
	 F2zu6b97+U2LPkyiI/uS7apjueqI/4wdBfIB0DcU8imS4pkJDe8E/nPNwr2C5DV5YR
	 6s2jLEUBss0wR/Hb8b1//yy5/3mNpNfyYRJLgOLKvtjsUf6dXWxj82338iA7O2MQOD
	 KXG1tFZLdoLg8AKH6x9nqHtbZfhRNpT5d9yLJytbGZAaJqfNhUjjF9phFPX8pFpQ6J
	 xHpF3jz+SlST7ItNCbx/EZ3znktjhjG+M3m2natcYvqOxCsrRjtuzNTetYyo2iEzQS
	 9ELVeNAyUaH/g==
Message-ID: <sashiko-outbox-286550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] EDAC/xilsem: Add Xilinx XilSEM error monitoring
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rama devi Veggalam" <rama.devi.veggalam@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1798053274-1419621-4-git-send-email-rama.devi.veggalam@amd.com>
References: <1798053274-1419621-1-git-send-email-rama.devi.veggalam@amd.com>
 <1798053274-1419621-4-git-send-email-rama.devi.veggalam@amd.com>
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
Date: Wed, 23 Dec 2026 19:32:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] EDAC/xilsem: racy stateful write-then-read sysfs ABI with
  multi-line output
- [Medium] EDAC/xilsem: xsem_geterror_info() leaves newly arrived CEs
  unreported
- [Medium] EDAC/xilsem: mid-read bitstream reload fails to reset
  ce_total_reported
- [Medium] EDAC/xilsem: raw_spinlock held across printk loop in hardirq
  callback
- [Low] EDAC/xilsem: off-by-one RTCA CE log overwrite check in
  xsem_geterror_info()
--

commit 6c8b8ebe7d71ae5baa995ec0ce744c9eb301d963
Author: Rama devi Veggalam <rama.devi.veggalam@amd.com>

EDAC/xilsem: Add Xilinx XilSEM error monitoring driver

This commit adds an EDAC driver for the Xilinx XilSEM block on Versal and
Versal NET devices, reporting CRAM and NPI errors via firmware event
notifications and exposing sysfs attributes for scan control, error
injection, and status reads.

> diff --git a/Documentation/ABI/testing/sysfs-devices-xilsem-edac b/Docume=
ntation/ABI/testing/sysfs-devices-xilsem-edac
> new file mode 100644
> index 0000000000000..0cf69990166a8
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-devices-xilsem-edac
> @@ -0,0 +1,181 @@

[ ... ]

> +		Note: Reading returns the last request and its result, shared by all
> +		users of this file. Input rejected by the driver leaves them unchanged.
> +		If the firmware call fails, the result is cleared to zeros (a valid
> +		result has a non-zero header). If the firmware reports an error, the
> +		write returns -EIO and the error code can be read back.

[Severity: Medium]
As reported by Pandey, Radhey Shyam on v5 [1], does this shared
write-then-read sysfs protocol introduce a racy permanent ABI?

All five attributes store a single per-device request/result buffer in stru=
ct
xsem_edac_priv.  priv->lock only serializes individual store() and show()
calls, so a concurrent writer overwrites the shared result buffer before the
first caller can read back its result or firmware error code after -EIO.

xsem_read_config ignores the written value and xsem_read_status only selects
between two fixed MMIO register sets, forcing a root write into shared state
instead of exposing stateless 0444 attributes that non-root monitoring tools
can read directly.

The multi-line labeled output in xsem_cram_framecc_read and xsem_read_confi=
g,
the composite bracketed strings, and the multi-value writes also depart from
Documentation/filesystems/sysfs.rst (one value per file and sysfs_emit()).

Finally, xsem_cram_injecterr and PM_XSEM_NPI_ERR_INJECT lock error injection
into permanent sysfs ABI rather than placing it under CONFIG_EDAC_DEBUG
debugfs like versal_edac.c and zynqmp_edac.c, or using an ioctl for atomic
multi-parameter RPCs.

[ ... ]

> diff --git a/drivers/edac/xilsem_edac.c b/drivers/edac/xilsem_edac.c
> new file mode 100644
> index 0000000000000..f5af4f7c5e634
> --- /dev/null
> +++ b/drivers/edac/xilsem_edac.c
> @@ -0,0 +1,876 @@

[ ... ]

> +	if (mask & priv->cram_ce_mask) {
> +		/* Read CRAM total correctable error count */
> +		ce_total =3D readl(priv->baseaddr + CRAM_CE_COUNT_OFFSET);
> +
> +		/*
> +		 * Report every CE since the last report. The PLM log keeps only the l=
ast
> +		 * XILSEM_MAX_CE_LOG_CNT locations. A count below the last one means a
> +		 * bitstream reload cleared the RTCA.
> +		 */
> +		if (ce_total < priv->ce_total_reported)
> +			ce_unreported =3D ce_total;
> +		else
> +			ce_unreported =3D ce_total - priv->ce_total_reported;
> +		priv->ce_total_reported =3D ce_total;
> +
> +		/* Locations older than the log size have been overwritten */
> +		if (ce_unreported > XILSEM_MAX_CE_LOG_CNT) {
> +			p->ce_unlocated =3D ce_unreported - XILSEM_MAX_CE_LOG_CNT;
> +			ce_unreported =3D XILSEM_MAX_CE_LOG_CNT;
> +		}
> +
> +		/* CE number n (counting from 1) is logged in slot (n - 1) % log size =
*/
> +		for (i =3D 0; i < ce_unreported; i++) {
> +			slot =3D (ce_total - ce_unreported + i) % XILSEM_MAX_CE_LOG_CNT;
> +			xsem_read_ce_log(priv, slot, &p->ceinfo[i]);
> +		}
> +
> +		/*
> +		 * The PLM can overwrite log slots during the read. Read the count
> +		 * again and drop the locations that may be wrong.
> +		 */
> +		ce_now =3D readl(priv->baseaddr + CRAM_CE_COUNT_OFFSET);
> +		if (ce_now < ce_total)
> +			lost =3D ce_unreported;

[Severity: Medium]
Should this branch also reset priv->ce_total_reported to 0?

priv->ce_total_reported was already updated to the pre-reload ce_total abov=
e.
If a bitstream reload clears the RTCA counter mid-read, leaving
priv->ce_total_reported at the stale pre-reload value causes the next callb=
ack
to subtract it whenever the post-reload count reaches that value (for examp=
le,
when pre-reload ce_total was 1, the first post-reload CE is silently droppe=
d).

> +		else if (ce_now - ce_total + ce_unreported > XILSEM_MAX_CE_LOG_CNT)
> +			lost =3D ce_now - ce_total + ce_unreported - XILSEM_MAX_CE_LOG_CNT;
> +		else
> +			lost =3D 0;

[Severity: Low]
Is this overwrite check off by one when PLM is writing the next slot?

While CRAM_CE_COUNT_OFFSET still reads as ce_now, PLM can already be updati=
ng
ADDRL/ADDRH for slot ce_now % XILSEM_MAX_CE_LOG_CNT before incrementing the
count.  Whenever ce_now - ce_total + ce_unreported >=3D XILSEM_MAX_CE_LOG_C=
NT,
the oldest kept entry is that exact slot, so a torn ADDRL/ADDRH pair or a
duplicated CE location can be logged.  Leaving a one-slot guard
(XILSEM_MAX_CE_LOG_CNT - 1) avoids reading the slot PLM may be updating.

> +		if (lost > ce_unreported)
> +			lost =3D ce_unreported;
> +		for (i =3D lost; i < ce_unreported; i++)
> +			p->ceinfo[i - lost] =3D p->ceinfo[i];
> +		p->ce_located =3D ce_unreported - lost;
> +		p->ce_unlocated +=3D lost;
> +	}

[Severity: Medium]
Can xsem_geterror_info() leave newly arrived CEs unreported when
ce_now > ce_total?

xlnx_call_notify_cb_handler() only re-registers the one-shot firmware notif=
ier
after the callback returns:

drivers/soc/xilinx/xlnx_event_manager.c:xlnx_call_notify_cb_handler() {
	...
	list_for_each_entry_safe(cb_pos, cb_next, &eve_data->cb_list_head, list) {
		cb_pos->eve_cb(&payload[0], cb_pos->agent_data);
		is_callback_found =3D true;
	}

	/* re register with firmware to get future events */
	ret =3D zynqmp_pm_register_notifier(payload[1], payload[2],
					  eve_data->wake, true);
}

Because priv->ce_total_reported stays at the earlier ce_total and PLM will =
not
send another notification for CEs that arrived while the notifier was
disarmed, the (ce_now - ce_total) extra CEs are omitted from EDAC logs and
ce_count until another CRAM CE occurs, or indefinitely if none does.

[ ... ]

> +static void xsem_err_callback(const u32 *payload, void *data)
> +{
> +	struct edac_device_ctl_info *dci =3D (struct edac_device_ctl_info *)dat=
a;
> +	struct xsem_error_status stat;
> +	struct xsem_edac_priv *priv;
> +	unsigned long flags;
> +	u32 event;
> +
> +	priv =3D dci->pvt_info;
> +	memset(&stat, 0, sizeof(stat));
> +	/* Read payload to get the event type */
> +	event =3D payload[2];
> +
> +	/* cnt_lock serializes the register reads and the EDAC counter updates =
*/
> +	raw_spin_lock_irqsave(&priv->cnt_lock, flags);
> +	xsem_geterror_info(dci, &stat, event);
> +	xsem_handle_error(dci, &stat);
> +	raw_spin_unlock_irqrestore(&priv->cnt_lock, flags);
> +}

[Severity: Medium]
Can holding priv->cnt_lock across xsem_handle_error() cause long IRQ-off
stalls?

xlnx_event_handler() is registered via request_percpu_irq(), so
xsem_err_callback() runs in non-threaded hardirq context.  Because
edac_device_alloc_ctl_info() enables log_ce and log_ue by default,
xsem_handle_error() can invoke edac_device_printk() up to eight times per C=
RAM
CE callback while priv->cnt_lock is held with interrupts disabled, stalling
serial consoles and breaking PREEMPT_RT hardirq latency bounds.

A concurrent xsem_read_status_store() caller also acquires priv->cnt_lock w=
ith
interrupts disabled while holding priv->lock, spinning for the entire printk
loop and blocking all five XilSEM sysfs attributes.  Deferring
xsem_handle_error() to a workqueue and holding priv->cnt_lock only around t=
he
register snapshot avoids both.

[1] https://lore.kernel.org/r/890ceb8d-cbc2-4ef8-a8e0-5b3d242dfbb1@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798053274-1419621-=
1-git-send-email-rama.devi.veggalam@amd.com?part=3D3
