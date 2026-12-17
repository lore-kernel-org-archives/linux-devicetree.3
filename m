Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538456;
	b=FIboIKSWscBom2zRCfXBLDQzA7TFbq04jAzeA8jm+owivbd08xAp7vTPa5HesEE4/HLC
	 Tx93eehnnPbJNxLvIEDzRc2f/uhg0WDiyRDxNPgP5mggMK+zzgWKJt4kTqVc+9FCoIROA
	 ADJ4Ok3JxM7B7dpm2ggTa0opYCUr6CNo91cvwf/Bur3RAFJfxr2zSYlGwkcpcEmaIjrm0
	 yGWQPOA/plhYZoyXIU4yWpedio3Ay0G1FswhHsCG+83Xgbctihoqf9RRmhrhrkayNR22t
	 cN30CeoCGLzKwmHJDXsCYCfIDqL7mVS80jug665am5y0EfoXnzoDzx9X0nV1BUVedXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xLEgqB6g5WYuaJ59Mr9Uf8c+ynqbHUe+tDZMdTk2Iks=;
	b=Bwz0EmB2CjUtxdN7rTyuWnbSfILKjlH42qxMQjFkjAeJ0SQ6IlVnLerPSFjcRXln7Moh
	 yt4PA0G7v3bNuTkfl5vyYWdon2o7ckXsVrfZYqUQCHNxR8pnfaISrhF4Bsp/u2IoGb8Nj
	 sv3lc/ZzFneNJLCOnS4cxDuNG+2D/gBYyZZhdP4pczq1lPG2f/ZljIc0Vo9vpeoZzeaQm
	 n/dXCyb7oXxuOvWUmniO0lQnXipjHAgygh+QN5rrVc0969tvBauI2Ir3GzVNUBOcdcfr4
	 tF+XpsjerS9snExrlsM86odf6sOGpm5Sij+fSmWMS6Es+8w87lxKkryzweI6q00rBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4JRbUyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAE4606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4JRbUyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7862F1F000D9;
	Thu, 17 Dec 2026 20:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538455;
	bh=xLEgqB6g5WYuaJ59Mr9Uf8c+ynqbHUe+tDZMdTk2Iks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V4JRbUyJzq0qOSMZUkyk0YAzAvGjl+yMlsZ1sQy45+wW0yOplID6L4G/mMWi8Bvnm
	 6p5IZEY7/4wVJLcIv5HgZh25m7tApe3nlpnik7ql91W4ebgTPCanEop2O239KK+fXr
	 gmIDHdORVw8F4YRJPvEOGjcMhNdJM1o1q2J7XJ6Qqd1bBplKWc1CDD8/VdD2Zp1qKT
	 eu5bszC+ai5wFP1AvsJfK1o/hRVxrz8U9hVSQWUNzlPS6n8EN+EWj1LwKLJ9kWqHXY
	 hW4LOSRt17altKslOxr0l5qhOgw3yzlgHBNyHW/Q6V58diZ5lngdaNfgSwKxK6nr2f
	 PfabOl8oeRnUQ==
Message-ID: <sashiko-outbox-276147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 31/36] media: qcom: av1e: Add runtime PM and system
 sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-32-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-32-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 20:14:15 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] media: qcom: av1e: race in av1e_work() allows unpowered MMIO
  after stop
- [Medium] media: qcom: av1e: av1e_core_system_restore() counts
  hibernations as resets
- [Medium] media: qcom: av1e: unpowered hardware reset/PAS unload in
  deinit/teardown
- [Medium] media: qcom: av1e: race in av1e_core_runtime_suspend() skips
  core reset
- [Medium] media: qcom: av1e: PD_FLAG_DEV_LINK_ON pins MMCX/MXC active
  after probe
- [Medium] media: qcom: av1e: av1e_vpu_is_vpu_idle() does unpolled
  VPU_BUSY_STATUS read
- [Medium] media: qcom: av1e: av1e_core_end_sessions() leaves runtime PM
  refs held
- [Medium] media: qcom: av1e: unpinned dev in runtime PM calls racing
  av1e_remove()
- [Low] media: qcom: av1e: av1e_core_end_sessions() counts stale pm_ref
  from old boots
- [Low] media: qcom: av1e: data race on core->removed in
  av1e_core_deinit()
- [Low] media: qcom: av1e: av1e_opp_set_rate(dev, 0) fails to clear OPP
  vote
--

commit 571dcac5f187762ed167f144f2130494bf19b229
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Add runtime PM and system sleep

This commit adds runtime PM power collapse using SLEEP_VPU/WAKEUP_VPU and
system sleep/hibernation callbacks for the Qualcomm AV1E encoder driver.
Streaming sessions hold runtime PM references while started, and driver
remove drops remaining session references before disabling runtime PM.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index fa590150d75b3..2e437ec7cd3fc 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -380,28 +414,37 @@ int av1e_core_init(struct av1e_core *core)
>   * close.
>   * They see the core leave AV1E_CORE_INIT and stop without touching the
>   * hardware.
> + * The core is off afterwards, remove then disables runtime PM.
>   */
>  void av1e_core_deinit(struct av1e_core *core)
>  {
>  	enum av1e_core_state state;
> +	int ret;
> +
> +	/* Warm boot a collapsed core so that DEINIT_VPU can be sent */
> +	ret =3D pm_runtime_resume_and_get(core->dev);
> =20
>  	mutex_lock(&core->lock);
>  	core->removed =3D true;

[Severity: Low]
Should this store use WRITE_ONCE(core->removed, true)?

av1e_core_init() now reads core->removed with READ_ONCE() without holding
core->lock, and av1e_session_pm_get() reads it under core->sess_lock.
Because video_unregister_device() does not wait for already-entered open()
or ioctl() calls, those readers can race with this plain write.

>  	/*
>  	 * Claimed from INIT with the interrupt off, a later av1e_core_fatal()
>  	 * does nothing. A failed core is reset as av1e_core_reset_work() would.
> +	 * So is a collapsed one that did not wake up.
>  	 */
>  	av1e_core_set_irq(core, false);
>  	cancel_delayed_work_sync(&core->hang_work);
>  	state =3D cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_DEINIT);
> -	if (state =3D=3D AV1E_CORE_ERROR)
> -		av1e_core_reset(core);
> -	else if (state =3D=3D AV1E_CORE_INIT)
> +	if (state =3D=3D AV1E_CORE_INIT && !ret)
>  		av1e_core_teardown(core, true);
> +	else if (state !=3D AV1E_CORE_DEINIT)
> +		av1e_core_reset(core);

[Severity: Medium]
Can this fall through into av1e_core_reset() without a runtime PM reference
when pm_runtime_resume_and_get() fails?

Because av1e_core_runtime_resume() handles warm-boot failures internally
and returns 0, a non-zero ret here means runtime PM or the MMCX/MXC
supplier domains failed to resume.  Falling into av1e_core_reset() ->
av1e_core_teardown(core, false) still votes OPP, enables the GDSC and
clocks, invokes qcom_pas_shutdown(), and pulses ARES resets while MMCX/MXC
are not resumed.

Similarly, inside av1e_core_teardown(), if av1e_core_power_on() fails,
av1e_fw_unload() is still called unconditionally with core->powered false
(clocks and GDSC off), which violates the requirement to shut down the PAS
while powered.

[ ... ]

> +static void av1e_core_end_sessions(struct av1e_core *core)
> +{
> +	struct av1e_session *sess;
> +	u32 started =3D 0;
> +
> +	lockdep_assert_held(&core->lock);
> +
> +	spin_lock(&core->sess_lock);
> +	list_for_each_entry(sess, &core->sessions, list)
> +		started +=3D sess->pm_ref;
> +	spin_unlock(&core->sess_lock);

[Severity: Low]
Can this loop count stale sess->pm_ref flags from earlier boots as active
streaming sessions?

A session that errored on boot N keeps sess->pm_ref set until userspace
stops or closes it.  If another client opens the device and cold-boots
boot N + 1, the next system suspend counts the old sess->pm_ref and forces
an unnecessary VPU abort and cold teardown instead of collapsing the idle
core with SLEEP_VPU.

> +	/* Claimed from INIT, a later av1e_core_fatal() does nothing */
> +	if (!started || cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_ERROR) =
!=3D AV1E_CORE_INIT)
> +		return;
> +
> +	dev_info(core->dev, "ending %u streaming session(s) for system sleep\n"=
, started);
> +	av1e_session_error_all(core);
> +
> +	av1e_core_set_irq(core, false);
> +	if (core->powered && av1e_vpu_abort_vpu(core))
> +		dev_err(core->dev, "VPU abort failed\n");
> +	av1e_core_teardown(core, false);
> +}
> +
> +/*
> + * System suspend: stop new submissions and let the FW finish the last o=
ne. An
> + * idle core is then collapsed as runtime PM does, one with a started se=
ssion
> + * is shut down cold and its sessions fail with -EIO. A FW that does not=
 finish
> + * is failed, the core is then powered off cold.
> + * The ioctls and the work items are frozen by now, only the m2m job que=
ues
> + * frames. v4l2_m2m_suspend() waits for the job that runs.
> + */
> +int av1e_core_system_suspend(struct av1e_core *core)
> +{
> +	int ret;
> +
> +	v4l2_m2m_suspend(core->m2m_dev);
> +
> +	if (!wait_event_timeout(core->fence_wq, av1e_core_fw_idle(core),
> +				msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS)))
> +		av1e_core_fatal(core, "submission pending at suspend");
> +
> +	/* The started sessions hold a runtime PM reference, the core is on */
> +	mutex_lock(&core->lock);
> +	av1e_core_end_sessions(core);
> +	mutex_unlock(&core->lock);
> +
> +	/* pm_runtime_force_suspend() re-enables runtime PM itself on failure */
> +	ret =3D pm_runtime_force_suspend(core->dev);

[Severity: Medium]
Does leaving the ended sessions' runtime PM references held here prevent
MMCX/MXC from suspending after system resume?

Because av1e_core_end_sessions() never clears sess->pm_ref or drops those
references, core->dev still has usage_count >=3D 2 (the dpm_prepare()
reference plus the ended sessions) when pm_runtime_force_suspend() runs.
pm_runtime_need_not_resume() then returns false, so
pm_runtime_force_suspend() skips pm_runtime_set_suspended() and
rpm_put_suppliers(), and sets needs_force_resume.

After resume, core->dev and the linked MMCX/MXC domains stay RPM_ACTIVE
indefinitely (and block runtime autosuspend if another client boots the
core) until userspace calls STREAMOFF or close() on every errored fd.
Calling av1e_session_put_pm_refs(core) before pm_runtime_force_suspend()
when the core has been torn down or failed would avoid this.

[ ... ]

> +/*
> + * Restore from hibernation: the SoC was off, the FW and its TZ state ar=
e gone.
> + * A booted core is failed with its sessions, the reset and the next
> + * av1e_core_init() then boot it cold.
> + */
> +int av1e_core_system_restore(struct av1e_core *core)
> +{
> +	if (READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT)
> +		av1e_core_fatal(core, "restored from hibernation");
> +
> +	return av1e_core_system_resume(core);
> +}

[Severity: Medium]
Will calling av1e_core_fatal() on hibernation restore permanently disable
the encoder after AV1E_MAX_RESETS cycles?

av1e_core_fatal() schedules av1e_core_reset(), which counts every reset
against AV1E_MAX_RESETS (5) within AV1E_RESET_WINDOW_MS (60 s) using
jiffies.  Because jiffies does not advance while the system is powered off
in hibernation, 6 hibernation/restore cycles with less than 60 seconds of
awake time between them set core->gave_up =3D true, making every later
av1e_core_init() fail with -EIO until driver reprobe.

Routing hibernation restore through a non-fatal teardown (like
av1e_core_end_sessions()) would also avoid logging a spurious fatal error
and powering the block on to call qcom_pas_shutdown() on a TZ subsystem
that was never booted after power-off.

> +/*
> + * Collapse an idle core: SLEEP_VPU, then clocks and GDSC off without th=
e ARES
> + * pulse. The FW image, the HFI queues and the sync buffer stay in DDR, =
so the
> + * fence and sync ids carry on after the warm boot. A core that is not r=
unning
> + * is powered off as at teardown, a failed one is reset now: the reset w=
ork is
> + * frozen at system suspend.
> + * At runtime no session is started then, at system suspend
> + * av1e_core_system_suspend() has ended the started ones.
> + */
> +int av1e_core_runtime_suspend(struct av1e_core *core)
> +{
> +	int ret =3D 0;
> +
> +	mutex_lock(&core->lock);
> +
> +	if (core->state =3D=3D AV1E_CORE_INIT && core->powered) {
> +		av1e_core_set_irq(core, false);
> +
> +		ret =3D av1e_vpu_sleep_vpu(core);
> +		if (!ret) {
> +			av1e_core_power_off(core, false);
> +			goto unlock;
> +		}
> +
> +		/* Retrying a FW that does not sleep would keep the core on for good */
> +		av1e_core_fatal(core, "SLEEP_VPU failed");
> +		ret =3D 0;
> +	}

[Severity: Medium]
Can a concurrent av1e_core_fatal() from the IRQ thread or hang_work race
with this check and cause av1e_core_runtime_suspend() to skip
av1e_core_reset()?

CPU0                              IRQ thread
av1e_core_runtime_suspend()
  mutex_lock(&core->lock)
  core->state =3D=3D AV1E_CORE_INIT
  av1e_core_set_irq(core, false)
    disable_irq(core->irq)        av1e_hfi_isr_handler()
      [waits for thread]            av1e_core_fatal()
                                      cmpxchg(&core->state, INIT, ERROR)
                                      queue_work(..., &core->reset_work)
  av1e_vpu_sleep_vpu(core) -> 0
  av1e_core_power_off(core, false) <-- skips reset, state stays ERROR
  goto unlock

If SLEEP_VPU still succeeds (for example after a corrupt sync_id or
hang_work fatal transition), the failed core is collapsed without an ARES
reset or PAS unload and left in AV1E_CORE_ERROR across system suspend while
reset_work is frozen.  Disabling the IRQ and cancelling hang_work before
re-checking READ_ONCE(core->state), as av1e_core_deinit() does, would close
this window.

The unmarked reads of core->state here, in av1e_core_runtime_resume(), and
in av1e_core_reset_failed() also race without READ_ONCE() against the
lockless cmpxchg() in av1e_core_fatal().

> diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/medi=
a/platform/qcom/av1e/av1e_probe.c
> index ca738607023fc..869831084964e 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_probe.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_probe.c

[ ... ]

> @@ -221,6 +222,12 @@ static void av1e_remove(struct platform_device *pdev)
>  	/* Stop the FW and fail what is left, the core waits for the last close=
 */
>  	av1e_core_deinit(core);
>  	av1e_session_error_all(core);
> +	av1e_session_put_pm_refs(core);
> +
> +	/* The core is off, drop MMCX/MXC before devres detaches them */
> +	pm_runtime_disable(core->dev);
> +	pm_runtime_set_suspended(core->dev);
> +	pm_runtime_dont_use_autosuspend(core->dev);
> =20
>  	v4l2_device_unregister(&core->v4l2_dev);

[Severity: Medium]
Can in-flight V4L2 callers still invoke pm_runtime_*() on core->dev after
av1e_remove() disables runtime PM and drops the device references?

video_unregister_device() and v4l2_device_unregister() drop their
references on core->dev immediately without waiting for in-flight open(),
ioctl(), or close() calls, and struct av1e_core does not hold a
get_device() reference on core->dev:

CPU0                              CPU1
                                  av1e_open() -> av1e_core_init()
                                    av1e_fw_request()  [sleeps unlocked]
av1e_remove()
  video_unregister_device()
  av1e_core_deinit()
  pm_runtime_disable(core->dev)
  v4l2_device_unregister()        [drops core->dev refs]
  [platform device freed]
                                    pm_runtime_resume_and_get(core->dev)
                                      <-- use-after-free

The same race affects av1e_session_pm_get(), av1e_session_pm_put() (which
clears sess->pm_ref before calling pm_runtime_put_autosuspend()), and
av1e_core_reset_failed().  Even on plain driver unbind and rebind without
freeing the platform device, a stale thread can leak usage_count into the
rebound instance.  Holding get_device(dev) until av1e_v4l2_release() and
draining in-flight PM callers before pm_runtime_disable() would prevent
both.

[ ... ]

> @@ -301,15 +308,26 @@ static int av1e_probe(struct platform_device *pdev)
>  		goto err_free;
>  	}
> =20
> +	/*
> +	 * Adding the firmware child resumes its parent, so do it while runtime
> +	 * PM is still disabled.
> +	 */
>  	ret =3D av1e_fw_init(core);
>  	if (ret)
>  		goto err_free;
> =20
> +	/* The PM callbacks run as soon as runtime PM is enabled */
>  	platform_set_drvdata(pdev, core);
> =20
> +	/* MMCX/MXC follow the device, the callbacks collapse the idle core */
> +	pm_runtime_set_autosuspend_delay(dev, AV1E_AUTOSUSPEND_DELAY_MS);
> +	pm_runtime_use_autosuspend(dev);
> +	/* Not devm, remove disables it once the sessions dropped their referen=
ces */
> +	pm_runtime_enable(dev);

[Severity: Medium]
Does PD_FLAG_DEV_LINK_ON in av1e_init_power_domains() pin MMCX and MXC
active after probe whenever the encoder is never opened?

PD_FLAG_DEV_LINK_ON adds DL_FLAG_RPM_ACTIVE to the mmcx and mxc device
links, synchronously calling pm_runtime_get_sync() on both supplier
domains.  Because core->dev starts in RPM_SUSPENDED and is never resumed
during probe, pm_runtime_enable(dev) (and pm_runtime_force_suspend() on
system sleep) never triggers a suspend transition or rpm_put_suppliers(),
leaving both domains powered on until a future open and autosuspend cycle.

Dropping PD_FLAG_DEV_LINK_ON (dev_pm_domain_attach_list() already creates
DL_FLAG_PM_RUNTIME links without it) would keep MMCX and MXC off after
probe.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.c b/drivers/=
media/platform/qcom/av1e/av1e_resources.c
> index 3cc90ade16b6d..db20183f9a75b 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_resources.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_resources.c
> @@ -77,6 +77,9 @@ static int av1e_opp_set_rate(struct device *dev, unsign=
ed long freq)
>   * MMCX/MXC are linked to the device (PD_FLAG_DEV_LINK_ON) and on while =
it is
>   * active, the OPP votes their level. The AV1ECC core GDSC is switched by
>   * hand.
> + *
> + * The runtime PM core resumes MMCX/MXC before av1e_core_runtime_resume(=
) and
> + * drops them after av1e_core_runtime_suspend().
>   */
>  int av1e_enable_power_domains(struct av1e_core *core)

[Severity: Low]
Does av1e_opp_set_rate(core->dev, 0) in av1e_disable_power_domains() (and
on the error rollback path of av1e_enable_power_domains()) actually drop
the OPP performance state vote?

Unlike dev_pm_opp_set_rate(), av1e_opp_set_rate() passes freq =3D 0 to
av1e_find_opp() -> dev_pm_opp_find_freq_ceil_indexed(), which resolves the
lowest active OPP instead of calling dev_pm_opp_set_opp(dev, NULL) to
disable the OPP table.  That leaves a non-zero low_svs vote on MMCX and
MXC whenever core->dev stays runtime-active with the VPU powered off.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/me=
dia/platform/qcom/av1e/av1e_session.c
> index 8443d74c4a7ad..b7f8149ba4e69 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_session.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_session.c

[ ... ]

> @@ -877,6 +930,8 @@ int av1e_session_stop(struct av1e_session *sess)
>  	mutex_unlock(&core->lock);
> =20
>  	av1e_session_set_state(sess, AV1E_SESS_CREATED);
> +	/* Last, the FW is done with the session or the core was reset */
> +	av1e_session_pm_put(sess);
> =20
>  	return ret;
>  }

[Severity: High]
Can av1e_work() ring the MMIO doorbell on an unpowered VPU if
av1e_stop_streaming() drops the session's runtime PM reference while a
drain is in flight?

Unlike av1e_close(), av1e_stop_streaming() does not cancel or flush
inst->work before calling av1e_session_stop():

CPU0                              kworker
                                  av1e_work()
                                    av1e_session_drain()
                                      sess->state =3D AV1E_SESS_DRAINING
av1e_stop_streaming()
  av1e_session_stop()
    [FW closes session]
    sess->state =3D AV1E_SESS_CREATED
    av1e_session_pm_put()
av1e_core_runtime_suspend()
  av1e_vpu_sleep_vpu()
  av1e_core_power_off(core, false)
                                      av1e_session_submit()
                                        av1e_session_alive() -> true
                                        av1e_session_cmd_drain() -> -EINVAL
                                        av1e_vpu_host_int_req(core)
                                          <-- unpowered MMIO writel()

Because runtime collapse leaves core->state =3D=3D AV1E_CORE_INIT and
core->boot_id unchanged, av1e_session_alive() still returns true; and even
when av1e_session_cmd_drain() returns -EINVAL, av1e_session_submit() still
writes the close fence and calls av1e_vpu_host_int_req(core).  Writing
AV1E_CONTROL_REG_VPU_HOST_INT_REQ with clocks, GDSC, and MMCX/MXC off can
trigger a NOC hang or fatal SError panic.

Cancelling or flushing inst->work in av1e_stop_streaming() before
av1e_session_stop() (and checking core->powered in av1e_session_submit())
would prevent this.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers=
/media/platform/qcom/av1e/av1e_vpu_common.c
> index 8764d321d93ab..4ae8e8f786f23 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
> @@ -62,6 +62,19 @@ static bool av1e_vpu_is_cmd_succeeded(struct av1e_core=
 *core, u32 *fail_reason)
>  	return true;
>  }
> =20
> +static bool av1e_vpu_is_vpu_idle(struct av1e_core *core)
> +{
> +	u32 val;
> +
> +	val =3D readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_BUSY_STATUS));
> +	if (val & AV1E_CONTROL_REG_VPU_BUSY_STATUS_BMSK) {
> +		dev_err(core->dev, "VPU not idle (0x%x)\n", val);
> +		return false;
> +	}
> +
> +	return true;
> +}

[Severity: Medium]
Should av1e_vpu_is_vpu_idle() poll AV1E_CONTROL_REG_VPU_BUSY_STATUS with
readl_poll_timeout() instead of doing a single readl()?

If VPU_BUSY_STATUS clears slightly after VCPU_CMD_BUSY_STATUS during
av1e_vpu_sleep_vpu(), a transient busy read returns -EBUSY to
av1e_core_runtime_suspend(), which treats it as a fatal firmware failure
via av1e_core_fatal() and av1e_core_reset().  Repeated false trips within
AV1E_RESET_WINDOW_MS would exceed AV1E_MAX_RESETS and permanently set
core->gave_up =3D true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D31
