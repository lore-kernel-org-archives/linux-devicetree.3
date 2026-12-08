Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761728;
	b=FW6B9dCpYKf8ve5BNVJPdYIqt7yDo82U7A/4+mHAupz0vORvudW4jjMfgkxyqfmh5bic
	 mQYTHkxvBV5FEOagQQrsIddBtH38cYt6S7YIn3mryWqF8M5tXFA9Nj0xbKIur8mpZQs70
	 tn7Zot/bsx+9LhQkEw19hHtqN7hf/bTjeWbxwLmQxnTLLEOAXH48X0vAQcLu6Gcu8ZhwC
	 qZTdJi1RUH69CMw3ywyOg6DoTf4Z78fwRnhRRwWPk55+5MQgGSQZlz8zVm/yaWMkfNuJI
	 7/r3ieuVSClc7HQe2Gw0yNNRl0fuBC9ASeLqxwP7RAViHkui2q/L0q8XIBPyQuvTcXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/3r1r4T7Bo1Wut8t79OBMIR1OdbqTFT3GwOsa9LCR8M=;
	b=FICy1nhOSL7O9eltLfLcuPi4B+EiSt7BkbTpcYKxS1k9tz7BSzoIuth4swCeR0DE06aH
	 SwjV+RMEIEGL/7PzBXtEe2Rajml3aSzTiZZhoKsGgWHPIQTKHpJ83uDybrBVxQBXhyOE1
	 kfRknbwlzfRj7gMBOoMFlk664i5XTBuJo8zqha5+gvB+EvGR9/SRUg9HfWazXOhra37Vg
	 TJ0FbYvtGLIYOlNHHT2Vhswqii/184fgxAEE/PO/SzofWp7k55o9BwKYI4jttCJRcdC1V
	 WpHMu5K5g42K7y5FS4Ov+DdNuQLsZ4Dxir84J5aaKCM2IcTKGsyN6IozUZEAX63Fq0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM2VLi5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1047C606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM2VLi5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE601F0092B;
	Tue,  8 Dec 2026 20:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761727;
	bh=/3r1r4T7Bo1Wut8t79OBMIR1OdbqTFT3GwOsa9LCR8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gM2VLi5HVU+VC3yvKEfCTH/7bumqNLDGR/AsjYpaCuZF4MNOZC+ZTVG7zGkqFaIGB
	 b7AdK5hGvw7ApK6CgqjeNN6B/72zo8+OLFsmL1onLeOR4QZ06joidD7tGpqVIaXOxT
	 spMycILkqNxK21/zsyS6msC8GbFyqgXZ/0iTeL6IG5xNNOjgK49S0jsV1w1l1hCWFU
	 tgEhXtD4ufXwOD/cbf7B6k4qFOr3oOqeGSqbrjloXCq+eK1+mibRFexef0/BsCc+KX
	 /SKE9yrAxzmiSbBiB+LyXdWr0E9I35+icQBuT6fZOAOBW2LrvOzWDbIK9dL0Vfpg1i
	 9O3te2asqmwpQ==
Message-ID: <sashiko-outbox-257416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/27] media: mali-vpu: load firmware for decoder
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-12-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-12-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 20:28:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: mali-vpu: UAF of vpu_dev, fw_cache, and m2m_dev after
  unbind
- [High] media: mali-vpu: complete_all() before mutex_unlock() causes
  session UAF
- [Medium] media: mali-vpu: 10s uninterruptible stall in
  mali_vpu_session_cleanup()
--

commit f3830cd46d9e71412c56d3cd4fa80db5bf99ea88
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: load firmware for decoder sessions

This commit requests the decoder firmware binary asynchronously when
preparing the coded VB2 queue and tracks per-session load state.  It also
adds waiter cancellation to the firmware cache and synchronizes session
teardown with in-flight firmware loads.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index e213b6d2a42c0..7676723f22f93 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> +int mali_vpu_session_cleanup(struct mali_vpu_session *sess)
> +{
> +	struct mali_vpu_dev *vpu_dev =3D sess->vpu_dev;
> +	int fw_load_ret =3D 0;
> +	bool waiter_cancelled =3D false;
> +
> +	mutex_lock(&sess->lock);
> +
> +	sess->src_port.stream_requested =3D false;
> +	sess->dst_port.stream_requested =3D false;
> +
> +	if (sess->fw_bin_state =3D=3D MALI_VPU_SESSION_FW_BIN_LOADING) {
> +		mutex_unlock(&sess->lock);
> +
> +		if (!wait_for_completion_timeout(&sess->fw_load_done,
> +						 msecs_to_jiffies(mali_vpu_fw_load_timeout_ms))) {
> +			dev_warn(vpu_dev->dev,
> +				 "firmware load timed out\n");
> +			fw_load_ret =3D -ETIMEDOUT;
> +
> +			waiter_cancelled =3D mali_vpu_fw_cache_cancel_waiter(vpu_dev->fw_cach=
e,
> +									   sess->fw_event);
> +
> +			/*
> +			 * The waiter was not found in the cache list, so
> +			 * firmware completion may already have claimed it for
> +			 * callback execution. Wait for the callback to finish
> +			 * before freeing the session and its event.
> +			 */
> +			if (!waiter_cancelled)
> +				wait_for_completion(&sess->fw_load_done);
> +		}

[Severity: Medium]
Why does mali_vpu_session_cleanup() wait up to 10 seconds before cancelling
the firmware waiter?

Both stream_requested flags are already cleared before the wait, so if the
asynchronous load finishes in time, mali_vpu_session_fw_bin_ready() discards
the binary anyway.  Meanwhile, closing a session fd while a firmware load is
in flight (for instance on slow storage or with a missing firmware file)
blocks uninterruptibly for up to 10 seconds per session and logs a spurious
timeout warning.

Calling mali_vpu_fw_cache_cancel_waiter() immediately and only waiting on
sess->fw_load_done when cancellation returns false avoids the stall while
keeping the same synchronization.

[ ... ]

> +	/* Queue release invokes callbacks that take sess->lock. */
>  	if (sess->m2m_ctx) {
>  		v4l2_m2m_ctx_release(sess->m2m_ctx);
>  		sess->m2m_ctx =3D NULL;

[Severity: High]
Can mali_vpu_session_cleanup() use vpu_dev, vpu_dev->fw_cache, and
vpu_dev->m2m_dev after they have been freed on driver unbind?

mali_vpu_probe() allocates vpu_dev and vpu_dev->fw_cache with devm_kzalloc()
and does not set vpu_dev->v4l2_dev.release.  When the platform device is
unbound, mali_vpu_remove() calls video_unregister_device() (which does not
wait for open file descriptors), frees m2m_dev via v4l2_m2m_release(), and
returns so devres frees vpu_dev and fw_cache:

drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c:mali_vpu_remove() {
	video_unregister_device(vpu_dev->vdev_dec);
	mali_vpu_fw_cache_cleanup(vpu_dev->fw_cache);
	v4l2_m2m_release(vpu_dev->m2m_dev);
	v4l2_device_unregister(&vpu_dev->v4l2_dev);
    ...
}

Closing an open /dev/videoX fd after unbind then hits a use-after-free in
v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job() when locking
m2m_dev->job_spinlock, and the new timeout path in mali_vpu_session_cleanup=
()
similarly dereferences freed vpu_dev->dev and locks freed fw_cache->lock if
unbind completes as the timeout expires.

Allocating vpu_dev and fw_cache with kzalloc() and releasing them together
with m2m_dev from v4l2_device.release would keep them alive until the last
file handle closes.

[ ... ]

> +static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw=
_bin,
> +					  void *arg,
> +					  bool same_thread)
> +{

[ ... ]

> +out_complete:
> +	complete_all(&sess->fw_load_done);
> +
> +	if (!same_thread) {
> +		mutex_unlock(&sess->lock);
> +		mutex_unlock(&sess->vq_lock);
> +	}
> +}

[Severity: High]
Does calling complete_all(&sess->fw_load_done) before unlocking sess->vq_lo=
ck
cause a use-after-free of sess in __mutex_unlock_slowpath()?

mali_vpu_session_cleanup() waits on fw_load_done only while fw_bin_state is
MALI_VPU_SESSION_FW_BIN_LOADING, then acquires and releases sess->vq_lock a=
nd
returns to mali_vpu_release(), which calls kfree(sess).  Because
__mutex_unlock_slowpath() clears lock->owner before taking lock->wait_lock,
mali_vpu_session_cleanup() can acquire sess->vq_lock and free sess while the
asynchronous callback is still finishing mutex_unlock(&sess->vq_lock):

CPU0                                  CPU1
mali_vpu_session_fw_bin_ready()       mali_vpu_release()
  complete_all(&sess->fw_load_done)     mali_vpu_session_cleanup()
  mutex_unlock(&sess->lock)               ...wakes from fw_load_done
  mutex_unlock(&sess->vq_lock)            mutex_lock(&sess->vq_lock)
    __mutex_unlock_slowpath()               adds waiter
      clears lock->owner
                                            acquires sess->vq_lock
                                            mutex_unlock(&sess->vq_lock)
                                            mutex_destroy(&sess->vq_lock)
                                        kfree(sess)
      spin_lock(&lock->wait_lock)
        <-- use-after-free

The same race happens if mali_vpu_session_cleanup() enters right after
mali_vpu_session_fw_bin_ready() updates fw_bin_state and drops sess->lock,
skipping the fw_load_done wait altogether.

Reference-counting sess across the asynchronous firmware request would keep
it alive until the callback has returned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D11
