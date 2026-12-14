Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263154;
	b=dBewjmQabAsjm0lsgfQ5Wrod3BqGFPePWlAOJPsvTT7f80Kx/f1Ty9BBVeQTZweWGDrC
	 RFA4FgZydDQjzbVE75lHn3++xANzP+tBr2aWYigQslnDAX+kRBzw8WX4sOZuxC+qdBE7L
	 TJhdXYZeXgAweQsKrSVnGaWYzhOs8J5wO2An/cwIsTEfaSFlBLfFxJfdN3jDDdtxzeDjg
	 hkczi6dqkcxEYD4kcIzqaVsbxP4pf2Sf5Lfbaqj23s26TjAcEipW7hUQgYl5VR1VcGqKL
	 g7ZxF9yrqHsBx0ZERI+OqSP5AS+zOUOCQN0AECQ2OG6FHygZwWnO8NvROqmgwsLI+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U/gNhFXdaKxsy+Djcjm5SqyzffiWjXyKVtkPQsQw/Mg=;
	b=wlPH5Lbw+/CQhfBp3YdP+vWj4NssOZYwvRKkfythtTRLEZ7cB6aqprzwNQcNiIqElI8T
	 42wo5A3fQBd/EwFMZ21g2gsW4famMUKlObYo8W+tBw/smNVZ0xB78GUtdlVm0Psd3q77a
	 ovIOv++1Zh16KkalScwTWIdz3dPQaSlnt1+Y5g4BkEDODrliYMbzoZUhu2wqHuXvCkNgG
	 Xp3T6jPYjEMOzPy1a3P9uv3Y8JbgYjULu+35zGXJ9Dzua+Kq5vIRmqCQknIAN7XcN2E5Z
	 1N+dH6sBvub92hGfOWHBrlXZyASBbq522AapTxB8xl3Kd47xkg0mM+CZdqXLDLQCzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvCa5o0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDFF606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvCa5o0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0981F00936;
	Mon, 14 Dec 2026 15:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263154;
	bh=U/gNhFXdaKxsy+Djcjm5SqyzffiWjXyKVtkPQsQw/Mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EvCa5o0QYQbPPujztXHaZXmKpqQl5JB6qJ3Sds51YSlSsptCEdpLz1Ox74Dv88q/v
	 bgmHSnrO5/rTqEum6kVAutLPeP/GMe8tpnGlzuKlDXejjXFV5fZ59o29H4yI5VK1AB
	 al2YVP/jE80BYFov2hk3jEps7itxo95piRpmNBVixEQ33uKONEWh+8N8XU2MmIVmNR
	 tsdOzX4DnAZctpLsFfCSZRN16C7kl9KYkXx1S1YkViy5GOcbjkbHA1IuhsaAw79kaO
	 X5ss6WPNfXYISUbPNjZM+YQQF4yrgqbIwN4JfBd4H0bQlA17/pr3fiu/XGZc0K4BUU
	 lkQrKoYPflAFg==
Message-ID: <sashiko-outbox-268916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/6] firmware: smccc: lfa: Register ACPI notification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andre Przywara" <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214150734.984329-4-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-4-andre.przywara@arm.com>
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
Date: Mon, 14 Dec 2026 15:45:54 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] firmware: smccc: lfa: misspelled email in Andre Przywara
  Signed-off-by
- [Medium] firmware: smccc: lfa: stale snapshot in
  activate_pending_components()
- [Medium] firmware: smccc: lfa: stale flags in
  activate_pending_components()
- [Medium] firmware: smccc: lfa: lost KOBJ_CHANGE uevent for
  non-activatable components
- [Medium] firmware: smccc: lfa: partial OOM leak in
  activate_pending_components()
- [Medium] firmware: smccc: lfa: dangling ACPI companion fwnode in
  lfa_remove_acpi()
- [Medium] firmware: smccc: lfa: uevent on deleted kobj in
  activate_pending_components()
- [Medium] firmware: smccc: lfa: race on activation_pending with sysfs
  readers
- [Medium] firmware: smccc: lfa: unsynchronized prime/activate across
  notify and sysfs
- [Medium] firmware: smccc: lfa: spinlock held across SMC calls and
  GFP_NOWAIT allocs
- [Medium] firmware: smccc: lfa: blocking activation on kacpi_notify_wq
  stalls ACPI
- [Medium] firmware: smccc: lfa: live activation runs during
  suspend_noirq and s2idle
- [Medium] firmware: smccc: lfa: async removal races with re-advertised
  components
- [Low] firmware: smccc: lfa: unused activate_pending_components() if
  !CONFIG_ACPI
- [Low] firmware: smccc: lfa: unused DRIVER_NAME macro and duplicate LFA
  log prefix
- [Low] firmware: smccc: lfa: commit message contradicts single-pass
  activation
--

commit 5aa27e45b616ef355d9b3fede8937ff373c0fb97
Author: Vedashree Vidwans <vvidwans@nvidia.com>

> firmware: smccc: lfa: Register ACPI notification
>
> The Arm LFA spec describes an ACPI notification mechanism, where the
> platform (firmware) can notify an LFA client about newly available
> firmware image updates ("pending images" in LFA terms).
>
> Use the SMCCC bus device to check for the ACPI notification description.
> Register this when one is provided.
>
> The notification just conveys the fact that at least one firmware image
> has now a pending update, it doesn't say which, also there could be more
> than one pending. Loop through all images to find every which needs to
> be activated, and trigger the activation. We need to do this repeatedly,
> since an activation might change the number and the status of available
> images.

[Severity: Low]
Does the commit message contradict the implementation?  It states that
activation loops repeatedly because an activation can change the number and
status of available images, whereas activate_pending_components() and its
comment explicitly avoid re-enumeration and snapshot candidates once into
all_comps[].

> Signed-off-by: Vedashree Vidwans <vvidwans@nvidia.com>
> [Andre: convert from platform driver to smccc bus]
> Signed-off-by: Andre Przywara <andre.przywar@arm.com>

[Severity: High]
The Signed-off-by email address for Andre Przywara is missing the trailing
"a" (andre.przywar@arm.com instead of andre.przywara@arm.com, as used in
the rest of the series and Documentation/devicetree/bindings/arm/arm,lfa.ya=
ml).

> diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa=
_fw.c
> index 085c08dd6beed..49a380fdf7111 100644
> --- a/drivers/firmware/smccc/lfa_fw.c
> +++ b/drivers/firmware/smccc/lfa_fw.c

[ ... ]

> @@ -51,11 +53,13 @@
>  #include <linux/stop_machine.h>
>  #include <linux/string.h>
>  #include <linux/sysfs.h>
> +#include <linux/types.h>
>  #include <linux/uuid.h>
>  #include <linux/workqueue.h>
> =20
>  #include <uapi/linux/psci.h>
> =20
> +#define DRIVER_NAME	"ARM_LFA"
>  #undef pr_fmt
>  #define pr_fmt(fmt) "Arm LFA: " fmt

[Severity: Low]
DRIVER_NAME is unused throughout the file and patch series.  In addition,
pr_warn("LFA: LFA_PRIME failed for component %s\n", ...) in
activate_pending_components() duplicates the "Arm LFA: " prefix already
added by pr_fmt.

> @@ -895,6 +899,148 @@ static void clean_fw_components_tree(void)
>  	up_write(&smc_lock);
>  }
> =20
> +/*
> + * Iterate over all FW components and trigger activation of all activati=
ble and
> + * pending components.
> + * Since we would need to re-enumerate the list of all components after a
> + * successful activation, and this could trigger infinite loops if a fir=
mware
> + * component still appears as pending, we create an array of update cand=
idates
> + * first, then activate each one of them.
> + */
> +static void activate_pending_components(void)

[Severity: Low]
Does building with CONFIG_ARM_LFA enabled and CONFIG_ACPI=3Dn fail with
-Wunused-function under CONFIG_WERROR=3Dy?  At this commit, the only caller
of activate_pending_components() is lfa_acpi_notify_handler() inside
#ifdef CONFIG_ACPI, which breaks bisectability until commit
"firmware: smccc: lfa: Register DT interrupt" adds an unconditional caller.

> +{
> +	struct fw_component **all_comps;
> +	struct fw_component *comp;
> +	struct kobject *kobj;
> +	bool *need_uevent;
> +	int nr_comps =3D 0;
> +	int ret, i;
> +
> +	down_read(&smc_lock);
> +	spin_lock(&lfa_kset->list_lock);
> +	all_comps =3D kmalloc_array(list_count_nodes(&lfa_kset->list),
> +				  sizeof(*all_comps), GFP_NOWAIT);
> +	need_uevent =3D kmalloc_array(list_count_nodes(&lfa_kset->list),
> +				    sizeof(bool), GFP_NOWAIT);
> +	if (!all_comps || !need_uevent) {
> +		spin_unlock(&lfa_kset->list_lock);
> +		up_read(&smc_lock);
> +		pr_warn("automatic activation failed: -ENOMEM\n");
> +		return;
> +	}

[Severity: Medium]
Does this leak all_comps or need_uevent when only one of the two
kmalloc_array() calls fails?  The error path returns without freeing
whichever allocation succeeded.

> +
> +	list_for_each_entry(kobj, &lfa_kset->list, entry) {
> +		bool before;
> +
> +		comp =3D kobj_to_fw_component(kobj);
> +
> +		if (comp->fw_seq_id =3D=3D -1)
> +			continue; /* Invalid FW component */
> +
> +		before =3D comp->activation_pending;
> +		ret =3D _update_fw_component_pending(comp);
> +		if (!ret && comp->activation_capable &&
> +		    comp->activation_pending) {
> +			kobject_get(&comp->kobj);
> +			all_comps[nr_comps] =3D comp;
> +			need_uevent[nr_comps] =3D !before;
> +			nr_comps++;
> +		}
> +	}
> +	spin_unlock(&lfa_kset->list_lock);
> +	up_read(&smc_lock);

[Severity: Medium]
Should lfa_kset->list_lock be held across GFP_NOWAIT allocations and
synchronous EL3 firmware traps?  Each _update_fw_component_pending() call
invokes arm_smccc_1_2_invoke(ARM_SMCCC_LFA_GET_INVENTORY) with preemption
disabled, causing latency spikes and lock contention while GFP_NOWAIT can
fail unnecessarily under memory pressure.

Since down_read(&smc_lock) already prevents new components from being
added, taking kobject references under list_lock and doing GFP_KERNEL
allocations and SMC queries outside list_lock would avoid both.

[Severity: Medium]
Can activate_pending_components() prime and activate a newly staged image
using stale cached flags?  _update_fw_component_pending() only updates
comp->activation_pending and discards BIT(0) (activation_capable), BIT(2)
(may_reset_cpu), and BIT(3) (cpu_rendezvous_optional) from regs.a3.

If a staged image sets may_reset_cpu when it was false at probe time,
prime_fw_component() fails to block it and call_lfa_activate() invokes
ARM_SMCCC_LFA_ACTIVATE with a zero reset entry point, risking an
unrecoverable CPU reset.  Similarly, if a staged image newly requires CPU
rendezvous while force_cpu_rendezvous was disabled via sysfs,
activate_fw_component() skips stop_machine().  Newly added components and
cached read-only sysfs flags also remain stale on notification.

[Severity: Medium]
Does this drop KOBJ_CHANGE uevents for non-activation-capable components?
_update_fw_component_pending() overwrites comp->activation_pending with
true even when comp->activation_capable is false, so the false-to-true
transition is consumed without setting need_uevent.

Any later read of activation_pending_show() then observes before =3D=3D true
and also skips kobject_uevent(kobj, KOBJ_CHANGE), permanently losing the
notification.

[Severity: Medium]
Can a concurrent unprivileged read of the world-readable pending_version
or activation_pending sysfs attributes race on comp->activation_pending
and cause an automatic activation to be skipped?

pending_version_show() writes comp->activation_pending after releasing
smc_lock and without emitting KOBJ_CHANGE, while activation_pending_show()
and activate_pending_components() both hold only shared down_read(&smc_lock=
):

CPU0 (pending_version_show)       CPU1 (activate_pending_components)
arm_smccc_1_2_invoke() -> BIT(1)=3D0
up_read(&smc_lock)
                                  down_read(&smc_lock)
                                  spin_lock(&lfa_kset->list_lock)
                                  _update_fw_component_pending()
                                    comp->activation_pending =3D true
comp->activation_pending =3D false  <-- overwrites with stale value
                                  if (... && comp->activation_pending)
                                    /* skipped */

An unprivileged user polling pending_version can also set
comp->activation_pending to true first, causing
activate_pending_components() to read before =3D=3D true and suppress
KOBJ_CHANGE.

> +
> +	for (i =3D 0; i < nr_comps; i++) {
> +		comp =3D all_comps[i];
> +
> +		if (need_uevent[i])
> +			kobject_uevent(&comp->kobj, KOBJ_CHANGE);

[Severity: Medium]
Can this emit a KOBJ_CHANGE uevent on a kobject that has already been
deleted by remove_invalid_fw_components()?  If an earlier activation's
update_fw_components() marks a later all_comps[i] invalid (fw_seq_id =3D -1)
and remove_invalid_fw_components() runs kobject_del(&comp->kobj),
__kobject_del() emits KOBJ_REMOVE and clears kobj->parent while
kobj_kset_leave() leaves kobj->kset non-NULL.

Calling kobject_uevent(&comp->kobj, KOBJ_CHANGE) afterward (or
concurrently) still dispatches through top_kobj->kset and emits a
post-removal uevent with a truncated or empty DEVPATH.

> +
> +		ret =3D prime_fw_component(comp);
> +		if (ret) {
> +			pr_warn("LFA: LFA_PRIME failed for component %s\n",
> +				kobject_name(&comp->kobj));
> +			kobject_put(&comp->kobj);
> +			continue;
> +		}
> +
> +		ret =3D activate_fw_component(comp);
> +		if (ret) {
> +			pr_warn("LFA_ACTIVATE failed for component %s\n",
> +				kobject_name(&comp->kobj));
> +			kobject_put(&comp->kobj);
> +			continue;
> +		}
> +
> +		pr_info("%s: automatic activation succeeded\n",
> +			kobject_name(&comp->kobj));
> +		kobject_put(&comp->kobj);
> +	}

[Severity: Medium]
As reported by Vedashree Vidwans on v5 [1], can activating an earlier
component in all_comps[] invalidate or change the remaining snapshotted
components?  Each successful activate_fw_component() calls
update_fw_components(), which can add newly pending components, mark a
later entry in all_comps[] invalid (fw_seq_id =3D -1), or clear its
activation_pending or activation_capable flags.

Because this loop never re-enumerates or re-validates fw_seq_id,
activation_capable, and activation_pending under smc_lock before
continuing, newly introduced pending components are never activated while
invalidated or no-longer-pending entries still receive stale KOBJ_CHANGE
uevents and spurious LFA_PRIME/LFA_ACTIVATE calls.

[Severity: Medium]
Can back-to-back activate_fw_component() calls in this loop race with
asynchronous kobject removal in remove_invalid_fw_components() and delete
a freshly re-advertised component?

remove_invalid_fw_components() drops lfa_kset->list_lock while leaving
the dying kobject on lfa_kset->list across kobject_del(), and
activate_pending_components() does not flush fw_comps_update_wq between
activations:

CPU0 (fw_comps_update_wq)         CPU1 (activate_pending_components)
remove_invalid_fw_components()
  spin_lock(&lfa_kset->list_lock)
  find comp (fw_seq_id =3D=3D -1)
  kobject_get_unless_zero()
  spin_unlock(&lfa_kset->list_lock)
  kobject_del(&comp->kobj)
    sysfs_remove_dir() ...
                                  activate_fw_component()
                                    update_fw_components()
                                      update_existing_fw_components()
                                        matches dying comp by UUID
                                        updates comp->fw_seq_id
                                        kfree(new_comp)
    kobj_kset_leave(&comp->kobj)  <-- unlinks re-advertised comp
  kobject_put(&comp->kobj) x2

Because update_existing_fw_components() matches by UUID without skipping
entries already marked fw_seq_id =3D=3D -1, it discards new_comp and
remove_invalid_fw_components() then removes and frees the valid component
from /sys/firmware/lfa/.

> +
> +	kfree(need_uevent);
> +	kfree(all_comps);
> +}
> +
> +#ifdef CONFIG_ACPI
> +static void lfa_acpi_notify_handler(acpi_handle handle, u32 event, void =
*data)
> +{
> +	/* The spec explicitly mentions 0x80 only for the update event. */
> +	if (event !=3D 0x80)
> +		return;
> +
> +	activate_pending_components();
> +}

[Severity: Medium]
Can overlapping ACPI 0x80 notifications or a concurrent sysfs
activate_store() race across prime_fw_component() and
activate_fw_component() and abort an in-progress activation?

kacpi_notify_wq is allocated with WQ_PERCPU and max_active =3D 0 in
drivers/acpi/osl.c:acpi_os_initialize1(), so multiple 0x80 notifications
run activate_pending_components() in parallel.  Because smc_lock is
dropped between LFA_PRIME retries and before activate_fw_component()
(and comp->may_reset_cpu is read unlocked), concurrent callers interleave:

CPU0 (kacpi_notify_wq)            CPU1 (kacpi_notify_wq / sysfs)
prime_fw_component(comp)
  LFA_PRIME -> CALL_AGAIN
  msleep_interruptible()
                                  prime_fw_component(comp)
                                    LFA_PRIME -> LFA_BUSY
                                    lfa_cancel(comp)  <-- aborts CPU0

A concurrent worker holding a stale snapshot can also attempt redundant
activation and lfa_cancel() on an already-activated component.

[Severity: Medium]
Does running activate_pending_components() directly on kacpi_notify_wq
stall unrelated system-wide ACPI operations?  Each pending component can
block for up to 30 s in prime_fw_component() and 10 s plus stop_machine()
in activate_fw_component().

acpi_os_wait_events_complete() calls flush_workqueue(kacpi_notify_wq), so
suspend/s2idle, ACPI hotplug, and any driver calling
acpi_remove_notify_handler() will stall for the full activation sequence,
and bursty 0x80 notifications are not coalesced.  Offloading activation
to a dedicated ordered workqueue would avoid both.

[Severity: Medium]
Can an ACPI 0x80 notification execute live EL3 firmware activation while
devices are in suspend_noirq or s2idle?  kacpi_notify_wq is not
WQ_FREEZABLE and this driver has no PM callbacks, so
platform_suspend_prepare_noirq() -> acpi_pm_freeze() and
s2idle_loop() -> acpi_s2idle_wake() flush kacpi_notify_wq after
dpm_suspend_noirq() has suspended devices and disabled non-wakeup IRQs.

Running prime_fw_component(), stop_machine(call_lfa_activate), and
kobject_uevent() in that state risks hardware/firmware state corruption
or hung suspend transitions.  Deferring activation to a
WQ_FREEZABLE | WQ_UNBOUND workqueue (or synchronizing with PM callbacks)
would prevent this.

[ ... ]

> +static void lfa_remove_acpi(struct device *dev)
> +{
> +	struct acpi_device *acpi_dev =3D ACPI_COMPANION(dev);
> +	acpi_handle handle =3D acpi_device_handle(acpi_dev);
> +
> +	if (handle)
> +		acpi_remove_notify_handler(handle,
> +					   ACPI_DEVICE_NOTIFY,
> +					   lfa_acpi_notify_handler);
> +	acpi_dev_put(acpi_dev);
> +}

[Severity: Medium]
Does lfa_remove_acpi() leave a dangling ACPI companion pointer on
sdev->dev?  It drops the reference via acpi_dev_put(acpi_dev) without
calling ACPI_COMPANION_SET(dev, NULL), and device_unbind_cleanup() does
not clear dev->fwnode on the persistent arm_smccc_device.

If the driver is later rebound when lfa_register_acpi() returns -ENODEV
(treated as non-fatal) and then unbound again, lfa_remove_acpi() reads the
stale ACPI_COMPANION(dev) and calls acpi_dev_put() a second time, causing
a refcount underflow and potential use-after-free; acpi_device_notify_remov=
e()
can also dereference the stale acpi_dev on device unregistration.

[1] https://lore.kernel.org/r/e5fb0b57-0304-4989-94af-9432115c7cb6@nvidia.c=
om

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214150734.9843=
29-1-andre.przywara@arm.com?part=3D3
