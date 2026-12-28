Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444342;
	b=pVjHHkpyoGlsDanJBz4L8dxGayqdSbbZsgfMlUIkUiUxv7XCZ31nH/OZwoHVRzgE4E5M
	 BARa3OrmG1hMssYRnE8isIa5MVlnw8L392h21EIXBqDtAm7QVsaItYm1pxyx9z1V3TE2w
	 uK9yJdcG3F4ZRffN8mhQBmwkPH7cPVDQ91Xj8w/0Hvz852XwW+tZe5hni+OwyoRnwX3er
	 BS1/473CxGTq1T17N9bm8KWPLDJINTdGp7ZQFlyKrhO/LEW3BydXI5oyMXpjzTC6AOS7Y
	 mr1+jlcvxKr2MBwcVL6TPfPbgCBR4OFi4K0bjTBIdKrf6bCfyfv7yP1zu8xssz7fzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ILYbdFFXIj9uUZL7dLL77qXlX6IgtjXH3iacKITzB4Q=;
	b=WfvKtX7GWfPu2enbr5gsoMUwS9QtsinfPuWxxddQXGjESmGR+UVeDHVJy3eWMGIzNeF8
	 AeLLoQLSXOVPhrpFzEX0EJqHkTZpzyenc+zPlCu2cNZ1udGBQUtoS2koSvoQc2HWpnlQs
	 MPDBHsOhWPOQh524szvoVj00Nbr4o1ieIdm6nd2H3+1u7g85fufExXpb7/tKW7MmLQWlG
	 Z+9SGLx++w+A5dJF+5K88HpDQh4tKN/Lhv3B7jZ4nWz3ThrN8PHsiCqTGOxDA5BfysvAQ
	 2qm+TUtO4BP6dMqQNr5DqHP9dZVSFb3w0p+clkjqXbdf2AJNwlml8YaLkfSj1BY/vFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLnluIoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8E9606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 07:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLnluIoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935EB1F000DB;
	Mon, 28 Dec 2026 07:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444341;
	bh=ILYbdFFXIj9uUZL7dLL77qXlX6IgtjXH3iacKITzB4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RLnluIoLWxY3rZeJrxFGw7dlzu5zeCC2A4AzWBg7mIUTVvEjKLHnTrMB/eO5SRhqA
	 ZVQNBq5eHd9VLyLhf15NZxBmnPS/6dfwPvAzAxQVlAP2C+EJsOHwSZFNY5AN7c94Gw
	 Vf8ILp1CUm0I2ppbQWB8eDD6fwhTTZHTguyGIUP6NjjsNGzlPafdfov34RhJiQJxxE
	 uNPMikzrQzhC4dXCsCXTmFmVncImG6cUwcAxp/HpQ7S4jSDLqlSKWlBcxKs8CVDKcT
	 oxqqaVczuDSgqxH0yHZLYBqUHlIKY/ZhpJaXhC/85e+7BhX5ywl480MzVRhSjw1sWJ
	 I8cK8L/lmy5Kw==
Message-ID: <sashiko-outbox-290133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] EDAC/xilsem: Add Xilinx XilSEM error monitoring
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rama devi Veggalam" <rama.devi.veggalam@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1798443135-2867654-4-git-send-email-rama.devi.veggalam@amd.com>
References: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
 <1798443135-2867654-4-git-send-email-rama.devi.veggalam@amd.com>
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
Date: Mon, 28 Dec 2026 07:52:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] EDAC/xilsem: racy stateful write-then-read sysfs ABI with
  multi-line output
- [Medium] EDAC/xilsem: raw_spinlock held across printk loop in hardirq
  callback
- [Medium] EDAC/xilsem: xsem_geterror_info() leaves newly observed CEs
  unreported
- [Low] EDAC/xilsem: xsem_edac_probe() masks firmware -EACCES as
  -EPROBE_DEFER
- [Low] EDAC/xilsem: lockless RTCA CE log race in xsem_geterror_info()
--

commit 8126733a45b38ed78f8fbfc2567dce5a0b6419d4
Author: Rama devi Veggalam <rama.devi.veggalam@amd.com>

EDAC/xilsem: Add Xilinx XilSEM error monitoring driver

This commit adds an EDAC driver for the Xilinx Soft Error Mitigation (XilSE=
M)
block on monolithic Versal and Versal NET devices, reporting CRAM and NPI
soft errors via firmware event notifications and exposing sysfs attributes
for scan control, error injection, status, and configuration.

> diff --git a/Documentation/ABI/testing/sysfs-devices-xilsem-edac b/Docume=
ntation/ABI/testing/sysfs-devices-xilsem-edac
> new file mode 100644
> index 0000000000000..df3fd539a623d
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-devices-xilsem-edac
> @@ -0,0 +1,184 @@

[ ... ]

> +		Note: Reading returns the last request and its result, shared by all
> +		users of this file. Input rejected by the driver leaves them unchanged.
> +		If the firmware call fails, the result is cleared to zeros (a valid
> +		result has a non-zero header). If the firmware reports an error, the
> +		write returns -EIO and the error code can be read back.

[Severity: Medium]
As reported by Pandey, Radhey Shyam on v5 [1], should this stateful
write-then-read protocol be committed as permanent sysfs ABI?

All five attributes store a single shared request and response buffer in
struct xsem_edac_priv.  priv->lock only serializes individual store() and
show() calls, so a concurrent writer overwrites the first caller's result or
-EIO firmware error code before it can be read back.

In addition, xsem_read_config and xsem_read_status force a privileged write
into shared state just to query read-only firmware configuration or five
MMIO registers, instead of querying directly in show() or exposing stateless
0444 attributes.

All five show() callbacks also violate Documentation/filesystems/sysfs.rst
by emitting multi-line or composite bracketed text via scnprintf() instead
of one value per file with sysfs_emit()/sysfs_emit_at(), while
xsem_cram_injecterr and xsem_cram_framecc_read parse multi-value writes.

Finally, xsem_cram_injecterr and operation 7 in xsem_scan_control_ops put
hardware error injection into permanent sysfs ABI rather than
CONFIG_EDAC_DEBUG debugfs (as in versal_edac.c and zynqmp_edac.c) or a
synchronous ioctl.

> diff --git a/drivers/edac/xilsem_edac.c b/drivers/edac/xilsem_edac.c
> new file mode 100644
> index 0000000000000..835d93788e675
> --- /dev/null
> +++ b/drivers/edac/xilsem_edac.c
> @@ -0,0 +1,880 @@

[ ... ]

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
> +		if (ce_now < ce_total) {
> +			/* A reload cleared the count, restart from zero */
> +			lost =3D ce_unreported;
> +			priv->ce_total_reported =3D 0;
> +		} else if (ce_now - ce_total + ce_unreported > XILSEM_MAX_CE_LOG_CNT) {
> +			lost =3D ce_now - ce_total + ce_unreported - XILSEM_MAX_CE_LOG_CNT;
> +		} else {
> +			lost =3D 0;
> +		}
> +		if (lost > ce_unreported)
> +			lost =3D ce_unreported;
> +		for (i =3D lost; i < ce_unreported; i++)
> +			p->ceinfo[i - lost] =3D p->ceinfo[i];
> +		p->ce_located =3D ce_unreported - lost;
> +		p->ce_unlocated +=3D lost;

[Severity: Medium]
Can xsem_geterror_info() leave CEs observed in ce_now unreported?

xlnx_call_notify_cb_handler() invokes xsem_err_callback() before
re-registering the firmware notifier via zynqmp_pm_register_notifier(), so
CEs arriving during the MMIO read window may not trigger another callback.
When ce_now > ce_total, or when a reload and new CEs occur
(0 < ce_now < ce_total), this code only uses ce_now to adjust lost for the
earlier batch and returns without draining the newly observed CEs.

Because dci->edac_check is NULL, there is no polling fallback, so those CEs
stay missing from EDAC counters and logs until another CE arrives, or are
lost permanently if a bitstream reload clears CRAM_CE_COUNT_OFFSET first.
A bounded loop re-reading until ce_now matches ce_total would drain them.

[Severity: Low]
Can this lockless CRAM_CE_COUNT_OFFSET check still report torn or stale CE
locations?

xsem_read_ce_log() reads each slot non-atomically across two 32-bit MMIO
registers, and priv->cnt_lock does not synchronize with PMC PLM firmware:

Linux (xsem_geterror_info)        PMC PLM
readl(CE_COUNT) -> ce_total
                                  writes ADDRL for slot ce_now % 7
xsem_read_ce_log(ce_now % 7)      <-- torn ADDRL/ADDRH pair
                                  writes ADDRH for slot ce_now % 7
readl(CE_COUNT) -> ce_now

If PLM writes the slot registers before incrementing CRAM_CE_COUNT_OFFSET,
it can already be overwriting slot ce_now % 7 while the count still reads
ce_now.  Whenever ce_now - ce_total + ce_unreported >=3D XILSEM_MAX_CE_LOG_=
CNT,
the strict > check keeps slot ce_now % 7, allowing a torn or duplicate entr=
y.

Conversely, if PLM increments CRAM_CE_COUNT_OFFSET before writing the slot
registers, ce_total can read n before slot (n - 1) % 7 is written.  ce_now
then still equals ce_total (lost =3D=3D 0), so stale or torn words are logg=
ed
while priv->ce_total_reported is already advanced to n.

[ ... ]

> +	/* Callbacks can run on several CPUs at once, so the lock covers the re=
porting too */
> +	raw_spin_lock_irqsave(&priv->cnt_lock, flags);
> +	xsem_geterror_info(dci, &stat, event);
> +	xsem_handle_error(dci, &stat);
> +	raw_spin_unlock_irqrestore(&priv->cnt_lock, flags);
> +}

[Severity: Medium]
Should xsem_err_callback() hold priv->cnt_lock with interrupts disabled
across xsem_handle_error()?

xlnx_event_handler() is registered via request_percpu_irq(), so
xsem_err_callback() always runs in non-threaded hardirq context.
xsem_handle_error() calls edac_device_handle_ce() up to seven times in a
loop (plus unlocated CE and UE calls), each issuing edac_device_printk() by
default because log_ce is initialized to 1, which can stall interrupts for
tens of milliseconds on serial consoles and breaks PREEMPT_RT latency.

xsem_read_status_store() also acquires priv->cnt_lock around read-only RTCA
MMIO reads while holding priv->lock, causing sysfs callers to spin IRQ-off
during error bursts and block all five XilSEM sysfs attributes.  Dropping
priv->cnt_lock from xsem_read_status_store() and deferring
xsem_handle_error() to a serialized workqueue avoids holding a raw spinlock
across printk() in hardirq context.

[ ... ]

> +	/* Register the event last, so nothing can fail once the callback is li=
ve */
> +	rc =3D xlnx_register_event(PM_NOTIFY_CB, priv->sw_event_node_id,
> +				 priv->cram_ce_mask | priv->cram_ue_mask | priv->npi_ue_mask,
> +				 false, xsem_err_callback, dci);
> +	if (rc) {
> +		/* -EACCES: the event manager is not probed yet */
> +		if (rc =3D=3D -EACCES)
> +			rc =3D -EPROBE_DEFER;
> +		goto del_dev;
> +	}

[Severity: Low]
Can this rc =3D=3D -EACCES check turn a permanent firmware permission error=
 into
endless probe deferrals?

xlnx_register_event() returns -EACCES before the event manager probes, but
zynqmp_pm_ret_code() also maps firmware XST_PM_NO_ACCESS to -EACCES when
zynqmp_pm_register_notifier() is denied.  Rewriting -EACCES to -EPROBE_DEFER
leaves the device perpetually deferred, repeatedly allocating EDAC device
indices and creating and tearing down the sysfs hierarchy on every retry.

[1] https://lore.kernel.org/r/890ceb8d-cbc2-4ef8-a8e0-5b3d242dfbb1@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798443135-2867654-=
1-git-send-email-rama.devi.veggalam@amd.com?part=3D3
