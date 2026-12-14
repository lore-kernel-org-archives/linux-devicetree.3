Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246205;
	b=ruGE61UrnQqPvP47BsYjXLhV5e1PspxqRAZJHmiAG7U+2Rt7Z+kr6n9Wvd5y9TLjjGkc
	 oBV7oxAheaE+cRk3xwr0GtIVJRw9dn0whXXi1ZXlIg5RXmkBmjShFt9L/yAPXWo1N+kBR
	 OxewysLDpWBps2u9OCpxJQ48O5aFYfeS4x0ItMh5DKDB0w7S5rGVK2Xywb5X2DrdVRwTh
	 yEnJ1sq0Y7LDLyAxuHQr9kYPfVgem5QYTqdz1Hopqb+Xon6PznUejJtG5AxnMJZalmYWL
	 eeBv7re556Ef6Y0gnXnr7x04YS/LlP56PYF4Ng/R5NAggnUbc5pOHBFquH47q8Ue06Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lZ27KpbnNu0nagBdBXY85vA2+Eij59Hln3KoMCX4WZ8=;
	b=5P7FjvET1U9+KAqLSsr6bRRUiLmIMFNVGN2XP7SKzB5SSZrlD6HLo49Ku5bWPFfKTKa5
	 8//PUP313ZPOh/rOgU65TRK8tNV0VMeWbqkoCtQ3zQcZRfnqluH2mcRBQgcVPnkb+INwu
	 KTP0MYZFiRzUVPwEbO6p0UXLBUyXtnsrfzQcDd3hQ3xZYBueTS7glBS6TWj9NdmeJL/VV
	 7bnHCHzKHe5MbJPhDtVqCZOMiOiemryjnzuLx33Xy0TcmleO6Tonsomp4xnt/WmYJ3NpI
	 WtfK9P4KP7dMALmCkZw7SDk34Oi1nMWhHs+QVaIQqPa2GG44exR85gorjUzUKhxy7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mC4txwZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9491606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mC4txwZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37ECF1F01564;
	Mon, 14 Dec 2026 11:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246205;
	bh=lZ27KpbnNu0nagBdBXY85vA2+Eij59Hln3KoMCX4WZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mC4txwZ0ynNN2EI+3ggneaGv7jWM1KM/ZT6LfhQenHwPGWu1cwvmWbfPNeUop8F68
	 mS65B9SBYAbVKpn48Igra70WFGsZQ9my8U7Z75ajQuXDzFR9DayvsYCTIweShnN997
	 QnuZrecRobQPKdVZcMNTAPDEIXzt+cOFIRIUxXnMiq2maGsJsH6L5S/ATlPCsefLUS
	 zfF2sjbCmpRF6FPmTChGoDiuE87zSnnBIXagVn4Ruoi+aQYWP1p4dKyW8pDhyUn2bE
	 asXEayjBIjrSDhrQ0O9QhWt0N1NBdNiNDUTmbDLP6V3usc6YKIcLi2Q4USFgOROsl3
	 aJZnXJDejaD0A==
Message-ID: <sashiko-outbox-268371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 3/8] coresight: tmc: add a function to switch the
 ETR to a free etr_buf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-3-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-3-3b2a3b132149@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:03:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] coresight: tmc: ETR_MODE_CATU not rejected at list creation
  breaks byte-cntr
- [Medium] coresight: tmc: tmc_etr_switch_buf_node() fails to check
  etr_buf after shutdown
- [Medium] coresight: tmc: full-buffer DMA sync held under
  raw_spin_lock_irqsave on switch
- [Medium] coresight: tmc: missing dma_sync_single_for_device() on ETR
  buffer switch
- [Low] coresight: tmc: data race on drvdata->sysfs_buf in
  tmc_etr_get_sysfs_buffer()
--

commit f9f70b99950611fe67e68683b24fb82a35dcb85a
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: tmc: add a function to switch the ETR to a free etr_buf

This commit adds tmc_etr_switch_buf_node() to stop the ETR, switch to a
free buffer in drvdata->etr_buf_list, and restart the ETR under
drvdata->spinlock so the switched-out buffer can be read while tracing
continues.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 03eead4176d25..774f02898545a 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
> @@ -1224,6 +1224,77 @@ static void __tmc_etr_disable_hw(struct tmc_drvdat=
a *drvdata)

[ ... ]

> +struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
> +{
> +	struct etr_buf_node *nd, *curr_node =3D NULL, *picked_node =3D NULL;
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
> +	if (coresight_get_mode(drvdata->csdev) !=3D CS_MODE_SYSFS)
> +		goto out;

[Severity: Medium]
Can this run after tmc_shutdown() has cleared drvdata->etr_buf?

tmc_shutdown() calls tmc_etr_disable_hw(), which disclaims the device and
sets drvdata->etr_buf to NULL, but leaves csdev->mode at CS_MODE_SYSFS and
drvdata->sysfs_buf non-NULL:

CPU0                              CPU1
tmc_shutdown()
  raw_spin_lock(&drvdata->spinlock)
  tmc_etr_disable_hw()
    drvdata->etr_buf =3D NULL
  raw_spin_unlock(&drvdata->spinlock)
                                  tmc_etr_switch_buf_node()
                                    raw_spin_lock_irqsave(...)
                                    __tmc_etr_disable_hw()
                                      tmc_etr_sync_sysfs_buf()
                                        WARN_ON(sysfs_buf !=3D etr_buf)
                                        tmc_etr_free_sysfs_buf() <-- sleeps

Because tmc_etr_free_sysfs_buf() frees the buffer via dma_free_noncoherent()
or vunmap() while raw_spin_lock_irqsave() is held, this sleeps in atomic
context with IRQs disabled.  It also leaves curr_node->sysfs_buf dangling
when curr_node is returned (causing a use-after-free on read and a double
free in tmc_clean_etr_buf_list()) and re-enables the disclaimed ETR during
shutdown.

Checking drvdata->etr_buf !=3D drvdata->sysfs_buf under drvdata->spinlock
before switching would avoid this.

> +	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
> +		if (nd->sysfs_buf =3D=3D drvdata->sysfs_buf)
> +			curr_node =3D nd;
> +		else if (!picked_node && nd->free && !nd->reading)
> +			picked_node =3D nd;
> +	}
> +
> +	/*
> +	 * The CATU is only programmed with the etr_buf of the CATU mode when t=
he
> +	 * path is enabled, so the ETR can't be switched to another one.
> +	 */
> +	if (!curr_node || !picked_node ||
> +	    curr_node->sysfs_buf->mode =3D=3D ETR_MODE_CATU ||
> +	    picked_node->sysfs_buf->mode =3D=3D ETR_MODE_CATU) {
> +		curr_node =3D NULL;
> +		goto out;
> +	}

[Severity: Medium]
Should ETR_MODE_CATU be rejected when building drvdata->etr_buf_list rather
than only at switch time?

tmc_etr_check_live_buf() and tmc_create_etr_buf_list() currently only reject
ETR_MODE_RESRV.  On a CATU-equipped ETR using the default ETR_MODE_AUTO,
tmc_alloc_etr_buf() can select ETR_MODE_CATU, so tmc_create_etr_buf_list()
succeeds and populates drvdata->etr_buf_list instead of returning -EINVAL
to fall back to generic sysfs reads.  With a non-empty list blocking
generic sysfs reads in tmc_read_prepare_etr(), every subsequent read()
calls tmc_etr_switch_buf_node(), gets NULL, and returns EOF with no trace
data.

Separately, the loop above picks the first free non-reading node before
checking ETR_MODE_CATU, so in a mixed-mode list with three or more nodes a
CATU node ahead of a valid free node causes every switch to abort.

> +	__tmc_etr_disable_hw(drvdata);

[Severity: Medium]
Does calling __tmc_etr_disable_hw() here hold raw_spin_lock_irqsave() across
a full-buffer DMA sync while the ETR stays stopped?

__tmc_etr_disable_hw() calls tmc_etr_sync_sysfs_buf() -> etr_buf->ops->sync=
()
before the ETR is restarted on picked_node.  On non-coherent platforms with
multi-megabyte flat or ETR-SG buffers, dma_sync_single_for_cpu() (along with
the SG offset scans and up to three 100 us udelay(1) polls across disable
and enable) keeps hard IRQs and preemption disabled for hundreds of
microseconds to milliseconds on every switch and widens the trace blackout
window.

Capturing rrp, rwp, and TMC_STS, switching to picked_node, and restarting
the ETR under drvdata->spinlock, then syncing curr_node->sysfs_buf after
dropping the lock would avoid both.

> +	/* The switched out buffer is free again once it has been read */
> +	curr_node->free =3D true;
> +	curr_node->pos =3D 0;
> +	curr_node->reading =3D true;
> +	picked_node->free =3D false;
> +	drvdata->sysfs_buf =3D picked_node->sysfs_buf;

[Severity: Low]
Can updating drvdata->sysfs_buf here without coresight_mutex race with
tmc_etr_get_sysfs_buffer()?

When a second sysfs source enables the same active ETR sink,
tmc_etr_get_sysfs_buffer() sees CS_MODE_SYSFS under drvdata->spinlock,
releases the lock, and reads drvdata->sysfs_buf unlocked on return:

CPU0                              CPU1
tmc_etr_switch_buf_node()
  raw_spin_lock_irqsave(...)
                                  tmc_etr_get_sysfs_buffer()
                                    raw_spin_lock_irqsave(...)
                                    /* CS_MODE_SYSFS -> goto out */
                                    raw_spin_unlock_irqrestore(...)
  drvdata->sysfs_buf =3D ...        return drvdata->sysfs_buf; <-- data race
  raw_spin_unlock_irqrestore(...)

Snapshotting sysfs_buf =3D drvdata->sysfs_buf before dropping
drvdata->spinlock in tmc_etr_get_sysfs_buffer() would prevent this data
race.

> +	drvdata->etr_buf =3D picked_node->sysfs_buf;
> +
> +	if (__tmc_etr_enable_hw(drvdata)) {

[Severity: Medium]
Is picked_node->sysfs_buf missing a dma_sync_single_for_device() before
__tmc_etr_enable_hw() starts ETR DMA into it?

Newly allocated flat buffers from dma_alloc_noncoherent() are zeroed on the
CPU without a device sync, and overflowed flat or ETR-SG buffers have
16-byte barrier packets written by tmc_etr_buf_insert_barrier_packet() after
dma_sync_single_for_cpu().  On non-coherent arm64 platforms, those dirty
cache lines can evict to DRAM while the ETR is actively writing trace data,
corrupting the captured trace and triggering CONFIG_DMA_API_DEBUG warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-enable-byt=
e-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com?part=3D3
