Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263774;
	b=DjJB/rfGB4W8GcG1w+hVlLIUwZTLk35aINdDMsvxOgiag8i7nCxvIYyKHnBMfMmldrSS
	 b5iPGaQH60A87xic8U6YH77m6IcSaL0W8c4zYJ5HFVQZ1l9JvGdDFBJ90SpW0ySTkOFVG
	 mG30aXye15Lf+eC1EPtFGWKYoNRldntwSjL1BVFhhPu862hqeQTlF3cBLwRrx8TLkTMUL
	 pPWb9KGgAYljnlrdDaPnRqqyKkwUpRKbVCWJZyVvWnAWouPjSKS1Yfz84Fro0gUQOC5Bm
	 Yr4dkB79jUuQt8sLQgoyZLukcBP0YKjtfbzVHhq2FmHeqTty99DsPhZqa795LUXLS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZG5RBFvluGVFz+lSGtX8dCN86pRMPMTJ+yUIMFCVBBs=;
	b=YT16Pa4dQTipRokjQZdaZaqL6/RLx9cacOGm8iDVg5orwpDG7XIMxAMM/8k3XXoX3j/V
	 2BtPsYQ73YeATGjkTTxkGv3Xy4tU2pMxtmjxB1qOrhwKuwFfPAFLxarYfGRUeVsvaYs9z
	 lmcTOm6+KiEmRX0+Z1o+mQ78LZtDZWu1tn5XmnQTvQCwlGdvvwIzYIceCOM/PeUaZtwdI
	 2nDAbh+TlV2oRT94DBLbQlrwXKEgcjWbllpK02QziMxCdHF7z/IuBPGljtbACnVeSgvV/
	 r+rzK2KOcJfYLR2Bwh4HTIywzdL66vWDxmWb/YQs7JrbEKz/f0CLdw4KXz0NV1BCGMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgUjtCI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5C7606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgUjtCI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8101F01564;
	Mon, 14 Dec 2026 15:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263774;
	bh=ZG5RBFvluGVFz+lSGtX8dCN86pRMPMTJ+yUIMFCVBBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LgUjtCI+DGpz/NF+Zx3PBeaBZWLZ3oCYX/rD+H9gamAVEU2gSkw/t0lDOmyKoS9qi
	 kIfMqM+ZicC9NHB+DFhcRFvmKs+6JcYZIlWlV4ekGFkS22cYYbzUTpDzkJitC8dFip
	 6LO1Nk5xieo9mwgJQv17DxRm9OqCSs6CrKCEuCjbIjJUz6OIZfEw0xL1NzNJnRA9Qg
	 jacB35lYWGxucNduvoJEOyc44fdM+2NCDbcoW/hR+KJngDjBe6p1jMeErg09rqV1Sv
	 E7p0aG8Dk0JWvhHWOe7lapFIX/O+gKOWsWpy45y1MvqqVnzVRNVRopzGU9hM+Fy4l4
	 uBI0p6e+FSQxQ==
Message-ID: <sashiko-outbox-268938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/6] firmware: smccc: lfa: Add auto_activate sysfs
 file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andre Przywara" <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214150734.984329-5-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-5-andre.przywara@arm.com>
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
Date: Mon, 14 Dec 2026 15:56:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] firmware: smccc: lfa: leak in activate_pending_components()
  on partial OOM
- [Medium] firmware: smccc: lfa: skip cleanup work on
  add_new_fw_components() failure
- [Medium] firmware: smccc: lfa: data race on comp->activation_pending
  across sysfs and notify
- [Medium] firmware: smccc: lfa: pending_version_show() suppresses
  KOBJ_CHANGE uevents
- [Medium] firmware: smccc: lfa: race across prime_fw_component() and
  activate
- [Low] firmware: smccc: lfa: unused activate_pending_components() when
  !CONFIG_ACPI
- [Low] firmware: smccc: lfa: unsynchronized data race and TOCTOU on
  comp->auto_activate
--

commit 3b87f091d00901abc48df38d7a63296e3729a477
Author: Andre Przywara <andre.przywara@arm.com>

firmware: smccc: lfa: Add auto_activate sysfs file

This patch adds a per-component auto_activate sysfs attribute (defaulting to
false) and gates automatic firmware activation in
activate_pending_components() on that flag.

> diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa=
_fw.c
> index 49a380fdf7111..067747c3a320c 100644
> --- a/drivers/firmware/smccc/lfa_fw.c
> +++ b/drivers/firmware/smccc/lfa_fw.c

[ ... ]

> @@ -858,6 +861,28 @@ static ssize_t cancel_store(struct kobject *kobj, st=
ruct kobj_attribute *attr,
>  	return count;
>  }
> =20
> +static ssize_t auto_activate_store(struct kobject *kobj,
> +				   struct kobj_attribute *attr,
> +				   const char *buf, size_t count)
> +{
> +	struct fw_component *comp =3D kobj_to_fw_component(kobj);
> +	int ret;
> +
> +	ret =3D kstrtobool(buf, &comp->auto_activate);
> +	if (ret)
> +		return ret;
> +
> +	return count;
> +}
> +
> +static ssize_t auto_activate_show(struct kobject *kobj,
> +				  struct kobj_attribute *attr, char *buf)
> +{
> +	struct fw_component *comp =3D kobj_to_fw_component(kobj);
> +
> +	return sysfs_emit(buf, "%d\n", comp->auto_activate);
> +}

[Severity: Low]
Can concurrent sysfs writes to auto_activate race with auto_activate_show()
and activate_pending_components()?

auto_activate_store() passes &comp->auto_activate directly to kstrtobool()
without locking or WRITE_ONCE(), while auto_activate_show() and
activate_pending_components() read comp->auto_activate with plain loads.
This causes a data race under KCSAN.

In addition, activate_pending_components() checks comp->auto_activate once
under locks to decide whether to queue the component, then re-reads it
unlocked after sending KOBJ_CHANGE.  A component queued only to emit the
uevent can therefore still be activated if userspace flips auto_activate
right after the uevent.  Parsing into a local bool with WRITE_ONCE()/
READ_ONCE() and snapshotting the flag alongside need_uevent would avoid bot=
h.

[ ... ]

> @@ -901,11 +927,11 @@ static void clean_fw_components_tree(void)
> =20
>  /*
>   * Iterate over all FW components and trigger activation of all activati=
ble and
> - * pending components.
> - * Since we would need to re-enumerate the list of all components after a
> - * successful activation, and this could trigger infinite loops if a fir=
mware
> - * component still appears as pending, we create an array of update cand=
idates
> - * first, then activate each one of them.
> + * pending components, but only if automatic activation for that compone=
nt is
> + * allowed. Since we would need to re-enumerate the list of all componen=
ts
> + * after a successful activation, and this could trigger infinite loops =
if a
> + * firmware component still appears as pending, we create an array of up=
date
> + * candidates first, then activate each one of them.
>   */
>  static void activate_pending_components(void)
>  {

[Severity: Low]
Does activate_pending_components() trigger an unused-function build failure
when CONFIG_ACPI is disabled?

ARM_LFA in drivers/firmware/smccc/Kconfig does not depend on ACPI, and at
this commit the only caller of activate_pending_components() is
lfa_acpi_notify_handler() inside #ifdef CONFIG_ACPI.  Building this commit
with CONFIG_ACPI=3Dn and CONFIG_WERROR=3Dy fails, breaking git bisect.  Lat=
er
in this series, commit "firmware: smccc: lfa: Register DT interrupt" adds an
unconditional caller and resolves the build error.

[Severity: Medium]
Can activate_pending_components() leak all_comps or need_uevent on a partial
allocation failure?

drivers/firmware/smccc/lfa_fw.c:activate_pending_components() {
	...
	all_comps =3D kmalloc_array(list_count_nodes(&lfa_kset->list),
				  sizeof(*all_comps), GFP_NOWAIT);
	need_uevent =3D kmalloc_array(list_count_nodes(&lfa_kset->list),
				    sizeof(bool), GFP_NOWAIT);
	if (!all_comps || !need_uevent) {
		spin_unlock(&lfa_kset->list_lock);
		up_read(&smc_lock);
		pr_warn("automatic activation failed: -ENOMEM\n");
		return;
	}
	...
}

If one GFP_NOWAIT allocation succeeds and the other returns NULL under memo=
ry
pressure, the error path returns without freeing the buffer that succeeded.
Calling kfree() on both pointers before returning avoids the leak.

[ ... ]

> @@ -941,10 +967,12 @@ static void activate_pending_components(void)
>  		ret =3D _update_fw_component_pending(comp);
>  		if (!ret && comp->activation_capable &&
>  		    comp->activation_pending) {
> -			kobject_get(&comp->kobj);
> -			all_comps[nr_comps] =3D comp;
> -			need_uevent[nr_comps] =3D !before;
> -			nr_comps++;
> +			if (!before || comp->auto_activate) {
> +				kobject_get(&comp->kobj);
> +				all_comps[nr_comps] =3D comp;
> +				need_uevent[nr_comps] =3D !before;
> +				nr_comps++;
> +			}
>  		}
>  	}
>  	spin_unlock(&lfa_kset->list_lock);

[Severity: Medium]
Can concurrent reads of activation_pending or pending_version race with
activate_pending_components() and firmware activation on
comp->activation_pending?

CPU0                                CPU1
pending_version_show()              activate_fw_component()
  down_read(&smc_lock)
  arm_smccc_1_2_invoke(...)
    /* pending still true */
  up_read(&smc_lock)
                                      down_write(&smc_lock)
                                      update_fw_components()
                                        comp->activation_pending =3D false
                                      up_write(&smc_lock)
  comp->activation_pending =3D true   <-- overwrites cleared state

pending_version_show() updates comp->activation_pending and
comp->pending_version after releasing smc_lock, and activation_pending_show=
()
reads comp->activation_pending unlocked and updates it under only a shared
read lock.  Since both sysfs files are world-readable (mode 0444), concurre=
nt
reads can trigger KCSAN data races, lose KOBJ_CHANGE transitions, or leave a
stale activation_pending value cached after activation completes.

[Severity: Medium]
Can reading /sys/firmware/lfa/<UUID>/pending_version suppress the
KOBJ_CHANGE uevent for a newly staged firmware update?

drivers/firmware/smccc/lfa_fw.c:pending_version_show() {
	...
	up_read(&smc_lock);
	if (regs.a0 =3D=3D LFA_SUCCESS) {
		comp->activation_pending =3D !!(regs.a3 & BIT(1));
	...
}

Because pending_version is mode 0444 and updates comp->activation_pending
without emitting KOBJ_CHANGE, any unprivileged read after firmware stages an
update flips activation_pending to true.  When activate_pending_components()
later runs with auto_activate left at its new default of false, before is
already true, so (!before || comp->auto_activate) evaluates to false and
daemons listening for KOBJ_CHANGE never receive the notification.

[ ... ]

> @@ -956,6 +984,11 @@ static void activate_pending_components(void)
>  		if (need_uevent[i])
>  			kobject_uevent(&comp->kobj, KOBJ_CHANGE);
> =20
> +		if (!comp->auto_activate) {
> +			kobject_put(&comp->kobj);
> +			continue;
> +		}
> +
>  		ret =3D prime_fw_component(comp);
>  		if (ret) {
>  			pr_warn("LFA: LFA_PRIME failed for component %s\n",

[Severity: Medium]
Can concurrent calls to activate_pending_components() or activate_store()
interleave across prime_fw_component() and activate_fw_component() on the
same component?

CPU0                                CPU1
activate_pending_components()       activate_store()
  prime_fw_component(comp)
    down_read(&smc_lock)
    arm_smccc_1_2_invoke(PRIME)
    up_read(&smc_lock)
                                      prime_fw_component(comp)
                                        ...
                                        /* timeout or error */
                                        lfa_cancel(comp)  <-- cancels CPU0
  activate_fw_component(comp)

kacpi_notify_wq uses WQ_PERCPU, so back-to-back ACPI 0x80 notifications can
also run activate_pending_components() concurrently on multiple CPUs, and
neither path holds a mutex across the prime-and-activate sequence.  Because
smc_lock is dropped between retries and between prime and activate, a
concurrent caller that fails or times out can cancel an in-flight primed
activation, or two callers can activate the same component back-to-back.

[Severity: Medium]
Does update_fw_components() leave invalidated component directories orphaned
in sysfs when add_new_fw_components() fails?

drivers/firmware/smccc/lfa_fw.c:update_fw_components() {
	...
	remove_items =3D update_existing_fw_components(&new_list, uuids, kset);

	ret =3D add_new_fw_components(&new_list, uuids, kset);
	kfree(uuids);
	if (ret)
		return ret;
	...
	if (remove_items)
		queue_work(fw_comps_update_wq, &fw_comps_update_work);
	...
}

After activate_fw_component() succeeds, update_existing_fw_components() mar=
ks
removed components with fw_seq_id =3D -1 and sets remove_items to true.  If
add_new_fw_components() then fails, the early return skips queueing
fw_comps_update_work, and activate_fw_component() only logs the error and
returns 0, leaving stale sysfs directories that return -ENODEV until driver
removal or a future inventory update removes another component.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214150734.9843=
29-1-andre.przywara@arm.com?part=3D4
