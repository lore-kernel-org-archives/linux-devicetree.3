Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262390;
	b=0CvHyzbRD7f5ntYa4Xmw1d6L2NMejJUme8iEr4XzV6sNgiMieZ4Gqkkg3Gq4i1pT+Uc2
	 e1OcxLRINTy+S9kX0g6nqKKlmPoyaZB+G2h4o/oj902VV1GMKvfyIVJW8LTilTNvew0S3
	 lMKfqKV89KfRyJnwKjz572ZyPrYlMCUAoniOnJ7rRiLJGyRWziVSDAtTiFK0Rw83X/sH6
	 22kODYNYlivWuEyzONqUBrprkQqicwqnnSdt1tUqbz9tOstZWsw74/tqqI3t+yIod5cAd
	 57+THFDY5sdLs/K5/csYDCZG6zhpYqcEly1Z7Ge0PL5wj2LZrFQallkgonWfhE+bzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0EbGw6JGfjCMCmwHmyOuzgKgpQJ5ebezwjImjoiA1Pw=;
	b=alop56QP6ocM8+9lN9ZPQtWWQ6PA2lMrUHQsvBQfettNzqW1q7karnhNusmwsb4o/P+S
	 wbZOjn1mUFTrUcT/9MqbmTLy99R+6B581gKiih/v2sKQ2SdRFF2G9T28axqfU8ypwgPK3
	 M6gGd83UT5L3iTmTtFygjmr2ef9qYgqAl56rhNAwUsXbHk0CyPOgiAEf8H9ptC4kLzm1Y
	 pug3LTXpYKcrKkO8e4xkgP0E2TE+9mRd8EsV7GMPNcokcRCWT9h3jw3GCBBF6Ny0PmZNI
	 Ovh02+5txe0+45L6mJoLMPTfFZXBln8hpIX1bsdMmP0wm182nD8Zuhfs/24+bfyIDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBFl5gN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561F6606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBFl5gN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 917301F01564;
	Mon, 14 Dec 2026 15:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262389;
	bh=0EbGw6JGfjCMCmwHmyOuzgKgpQJ5ebezwjImjoiA1Pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TBFl5gN84gjIJNPf02igX/t9rrshUJYyRGDGK57f92KAfjBqOWajaQZe2S15FYWp/
	 ohii/biuGj1Lz3rFerY9v7SxDdzuEIJV+Q0IzXdKoxCY9KiFEvywyohVFrVPWW4isb
	 j2fPCKrEyirafllYo7CX2E7izI0OwPVrgE5K6AWnU0eKkNdvsBw6fWTnAUijBhlrlh
	 NMkyYEoAlEN9E6BOh0xBoHa/peQqZoZzkPKhm4LNaqaxdGRa8WglaE2zWR37ev6fxC
	 nCBjMVrIC9ZDdL89TgwgVxdTqiyPaxsWMXW7N2INbVNORPTOF2+3L7jpliKpfnmhj/
	 d2VTjphe2+SXg==
Message-ID: <sashiko-outbox-268881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] firmware: smccc: Add support for Live Firmware
 Activation (LFA)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andre Przywara" <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214150734.984329-3-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-3-andre.przywara@arm.com>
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
Date: Mon, 14 Dec 2026 15:33:09 +0000

Thank you for your contribution! Sashiko AI review found 21 potential
issues to consider:
- [Medium] firmware: smccc: lfa: unserialized concurrent prime,
  activate, and cancel
- [Medium] firmware: smccc: lfa: stale may_reset_cpu and cpu_rendezvous
  flags on updates
- [Medium] firmware: smccc: lfa: update_fw_components() leaves stale
  sysfs on 0 count
- [Medium] firmware: smccc: lfa: update_fw_components() skips cleanup on
  add failure
- [Medium] firmware: smccc: lfa: skipped cleanup work on
  add_new_fw_components() failure
- [Medium] firmware: smccc: lfa: stale fw_seq_id left active after
  refresh failure
- [Medium] firmware: smccc: lfa: silent GET_INVENTORY errors in
  enum_fw_components()
- [Medium] firmware: smccc: lfa: unlocked state writes and uevent loss
  in sysfs reads
- [Medium] firmware: smccc: lfa: world-readable sysfs files trigger
  unprivileged SMCs
- [Medium] firmware: smccc: lfa: race deletes revived component in
  removal worker
- [Medium] firmware: smccc: racy last-writer-wins error aggregation in
  stop_machine()
- [Medium] firmware: smccc: repeated stop_machine() polling storm in
  activate_fw_component()
- [Medium] firmware: smccc: unaddressed objection to
  force_cpu_rendezvous_store() ABI
- [Medium] firmware: smccc: update_fw_components() skips cleanup work on
  add error
- [Low] firmware: smccc: lfa: incomplete LFA_VERSION and LFA_FEATURES
  checks in probe
- [Low] firmware: smccc: lfa: pending_version_show() suppresses
  KOBJ_CHANGE uevent
- [Low] firmware: smccc: lfa: get_nr_lfa_components() truncates 64-bit
  SMCCC regs
- [Low] firmware: smccc: lfa: unlocked sysfs accesses race with
  component updates
- [Low] firmware: smccc: lfa: kfree() called on embedded kobject member
  pointer
- [Low] firmware: smccc: unhandled duplicate UUIDs in
  enum_fw_components()
- [Low] firmware: smccc: driver-private LFA function IDs left in
  arm-smccc.h
--

commit 50650459586610d451b1da1259c6c19e6940a3d7
Author: Salman Nabi <salman.nabi@arm.com>

firmware: smccc: Add support for Live Firmware Activation (LFA)

This commit adds a driver for Arm Live Firmware Activation (LFA) over
SMCCC, exposing firmware components and activation controls under
/sys/firmware/lfa/.

> diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa=
_fw.c
> new file mode 100644
> index 0000000000000..085c08dd6beed
> --- /dev/null
> +++ b/drivers/firmware/smccc/lfa_fw.c

[ ... ]

> +static void remove_invalid_fw_components(struct work_struct *work)
> +{
> +	struct kobject *kobj;
> +	bool found_item;
> +
> +	do {
> +		struct fw_component *comp;
> +
> +		found_item =3D false;
> +
> +		spin_lock(&lfa_kset->list_lock);
> +		list_for_each_entry(kobj, &lfa_kset->list, entry) {
> +			comp =3D kobj_to_fw_component(kobj);
> +			if (comp->fw_seq_id =3D=3D -1 &&
> +			    kobject_get_unless_zero(kobj)) {
> +				found_item =3D true;
> +				break;
> +			}
> +		}
> +		spin_unlock(&lfa_kset->list_lock);
> +		if (found_item) {
> +			kobject_del(&comp->kobj);
> +			kobject_put(&comp->kobj);
> +			kobject_put(&comp->kobj);
> +		}
> +	} while (found_item);
> +}

[Severity: Medium]
As reported by Vedashree Vidwans on v5 [1], can remove_invalid_fw_component=
s()
delete a live component that was revived by a concurrent inventory refresh?

kobject_del() leaves the kobject on lfa_kset->list while sysfs_remove_dir()
drains active sysfs readers, until kobj_kset_leave() runs.  Because
remove_invalid_fw_components() does not hold smc_lock and
update_existing_fw_components() does not skip entries with fw_seq_id =3D=3D=
 -1,
a reappearing UUID can be matched and deleted:

kworker                             CPU1
remove_invalid_fw_components()
  spin_lock(&lfa_kset->list_lock)
  match comp (fw_seq_id =3D=3D -1)
  kobject_get_unless_zero(&comp->kobj)
  spin_unlock(&lfa_kset->list_lock)
  kobject_del(&comp->kobj)
    sysfs_remove_dir() ...
                                    update_fw_components()
                                      update_existing_fw_components()
                                        match comp on lfa_kset->list
                                        update_component_flags(comp, cur)
                                        kfree(new_comp)
    kobj_kset_leave(&comp->kobj)
  kobject_put(&comp->kobj) (x2)     <-- live component destroyed

The revived component then disappears from /sys/firmware/lfa/ until the
driver is reloaded.

[ ... ]

> +static int get_nr_lfa_components(void)
> +{
> +	struct arm_smccc_1_2_regs regs =3D {
> +		.a0 =3D ARM_SMCCC_LFA_GET_INFO,
> +		.a1 =3D 0,		 /* lfa_info_selector =3D 0 */
> +	};
> +
> +	/* No need for the smc_lock, since no sequence IDs are involved. */
> +	arm_smccc_1_2_invoke(&regs, &regs);
> +	if (regs.a0 !=3D LFA_SUCCESS)
> +		return (s64)regs.a0;
> +
> +	return regs.a1;
> +}

[Severity: Low]
Can get_nr_lfa_components() truncate 64-bit SMCCC return registers?

regs.a0 is returned raw without lfa_to_linux_errno(), so a positive non-zero
status would be treated as a component count while negative LFA errors are
all collapsed to -ENODEV by update_fw_components().  regs.a1 is also
narrowed to int with no upper-bound check before kzalloc_objs().

> +static int enum_fw_components(int num_of_components, struct list_head *n=
ew_list,
> +			      struct uuid_regs *uuids)
> +{
> +	struct arm_smccc_1_2_regs regs =3D { 0 }, res;
> +	struct kobject *kobj, *temp;
> +	struct fw_component *comp =3D NULL;
> +
> +	if (!num_of_components)
> +		return 0;
> +
> +	regs.a0 =3D ARM_SMCCC_LFA_GET_INVENTORY;
> +	for (int i =3D 0; i < num_of_components; i++) {
> +		regs.a1 =3D i; /* fw_seq_id to be queried */
> +		arm_smccc_1_2_invoke(&regs, &res);
> +		if (res.a0 =3D=3D LFA_SUCCESS) {
> +			comp =3D kzalloc_obj(*comp);
> +			if (!comp)
> +				break;
> +
> +			comp->cpu_rendezvous_forced =3D true;
> +			set_component_flags(comp, i, res.a3, res.a4, res.a5);
> +			list_add_tail(&comp->kobj.entry, new_list);
> +
> +			uuids[i].uuid_lo =3D res.a1;
> +			uuids[i].uuid_hi =3D res.a2;
> +		}
> +	}
> +	if (!comp) {
> +		list_for_each_entry_safe(kobj, temp, new_list, entry) {
> +			struct fw_component *cur =3D kobj_to_fw_component(kobj);
> +
> +			kfree(cur);
> +		}
> +		return -ENOMEM;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does enum_fw_components() silently drop components when LFA_GET_INVENTORY
fails for some sequence IDs?

Because the loop only checks if (!comp) at the end, a partial failure
returns 0 with a truncated new_list, causing update_existing_fw_components()
to invalidate and delete live components from sysfs.  If every
LFA_GET_INVENTORY call fails, it returns -ENOMEM instead of
lfa_to_linux_errno((s64)res.a0), and the cleanup loop frees entries without
calling list_del().

[ ... ]

> +			comp =3D kobj_to_fw_component(kobj);
> +			update_component_flags(comp, cur);
> +			list_del(&new_comp->entry);
> +			kfree(new_comp);

[Severity: Low]
Should this call kfree(cur) instead of kfree(new_comp)?

new_comp is a pointer to the embedded struct kobject member rather than the
allocated struct fw_component, which only works while kobj remains at offset
0.

[ ... ]

> +		if (!ret) {
> +			kobj->kset =3D kset;
> +			snprintf(comp_id_str, sizeof(comp_id_str), "%pUb",
> +				 &uuids[cur->fw_seq_id]);
> +			ret =3D kobject_init_and_add(kobj, &component_ktype, NULL,
> +						   "%s", comp_id_str);
> +			if (ret)
> +				kobject_put(kobj);
> +			else
> +				kobject_uevent(kobj, KOBJ_ADD);
> +		} else {
> +			kfree(cur);
> +		}

[Severity: Low]
As reported by Mark Rutland on v4 [2], what happens if firmware returns
duplicate component UUIDs from LFA_GET_INVENTORY?

enum_fw_components() does not deduplicate UUIDs, so kobject_init_and_add()
fails with -EEXIST and aborts registration of all remaining valid components
in new_list, failing probe or post-activation updates.

[ ... ]

> +static int update_fw_components(struct kset *kset)
> +{
> +	int num_of_components, ret;
> +	struct uuid_regs *uuids;
> +	LIST_HEAD(new_list);
> +	bool remove_items;
> +
> +	num_of_components =3D get_nr_lfa_components();
> +	if (num_of_components <=3D 0) {
> +		pr_err("Error getting number of LFA components\n");
> +		return -ENODEV;
> +	}

[Severity: Medium]
Should num_of_components =3D=3D 0 be allowed here instead of returning -ENO=
DEV?

If a live activation removes the last firmware component, returning early
leaves all previously registered kobjects in sysfs with stale fw_seq_id
values, and makes the if (!num_of_components) check in enum_fw_components()
unreachable.

[ ... ]

> +	remove_items =3D update_existing_fw_components(&new_list, uuids, kset);
> +
> +	ret =3D add_new_fw_components(&new_list, uuids, kset);
> +	kfree(uuids);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Removing no longer valid component directories cannot be done from
> +	 * within a sysfs handler, since the kobject_del() would wait for this
> +	 * handler here to finish first. So postpone the list cleanup to a
> +	 * workqueue.
> +	 */
> +	if (remove_items)
> +		queue_work(fw_comps_update_wq, &fw_comps_update_work);

[Severity: Medium]
Does returning early on add_new_fw_components() failure skip queuing
fw_comps_update_work?

update_existing_fw_components() has already marked removed components with
fw_seq_id =3D -1, so skipping queue_work() leaves those invalidated
directories stranded in sysfs when called from activate_fw_component().

[ ... ]

> +		if (comp->use_cpu_rendezvous)
> +			ret =3D stop_machine(call_lfa_activate, comp,
> +					   cpu_online_mask);
> +		else
> +			ret =3D call_lfa_activate(comp);

[Severity: Medium]
Can stop_machine() mask a fatal LFA_ACTIVATE error when CPUs return
different non-zero errnos?

cpu_stopper_thread() stores each non-zero return into a shared done->ret
without synchronization (last writer wins), so -EAGAIN or -EBUSY from one
CPU can overwrite a fatal error such as -EIO from another, causing
activate_fw_component() to keep retrying instead of cancelling.  Aggregating
results in per-CPU or atomic state with fatal errors taking precedence over
-EAGAIN/-EBUSY would avoid this.

> +		if (!ret)
> +			uret =3D update_fw_components(comp->kobj.kset);
> +		up_write(&smc_lock);
> +
> +		if (!ret) {
> +			if (uret)
> +				pr_err("LFA_ACTIVATE succeeded, but GET_INVENTORY returned %d\n",
> +				       uret);
> +			return 0;
> +		}

[Severity: Medium]
As reported by Vedashree Vidwans on v5 [1], can a failed
update_fw_components() leave stale pre-activation fw_seq_id values active?

Because a successful activation can reorder sequence IDs, an early failure
in get_nr_lfa_components(), kzalloc_objs(), or enum_fw_components() leaves
existing components intact, so subsequent sysfs calls can target the wrong
firmware component in EL3.

[Severity: Medium]
When update_fw_components() fails in add_new_fw_components() after marking
removed entries invalid, activate_fw_component() only logs uret and returns
0 without scheduling fallback cleanup, leaving those fw_seq_id =3D=3D -1
kobjects leaked in lfa_kset until unload or a later removal.

[Severity: Medium]
Similarly, because activate_fw_component() does not schedule
fw_comps_update_work when uret is non-zero, any invalidated directories left
behind by an early return in update_fw_components() remain exposed under
/sys/firmware/lfa/ returning -ENODEV on SMC-backed reads and stale values on
cached attributes.

> +		if (ret =3D=3D -EAGAIN || ret =3D=3D -EBUSY) {
> +			if (ktime_before(ktime_get(), end)) {
> +				if (msleep_interruptible(LFA_ACTIVATE_DELAY_MS))
> +					ret =3D -EINTR;
> +			} else {
> +				ret =3D -ETIMEDOUT;
> +			}
> +		}
> +	} while (ret =3D=3D -EAGAIN || ret =3D=3D -EBUSY);

[Severity: Medium]
Can this polling loop cause a stop_machine() storm on sustained -EBUSY or
-EAGAIN responses?

Every iteration halts all online CPUs with hard IRQs disabled for up to 10
seconds at a fixed 10 ms interval without backoff, causing severe latency
spikes on large multi-core systems.  The fixed 10 ms jiffy-rounded sleep on
every CALL_AGAIN in both activate_fw_component() and prime_fw_component()
also caps cooperative chunked progress to 50-100 SMCs per second.

[ ... ]

> +static int prime_fw_component(struct fw_component *comp)
> +{
> +	ktime_t end =3D ktime_add_ms(ktime_get(), LFA_PRIME_BUDGET_MS);
> +	bool prime_pending =3D false;
> +	bool retry;
> +	int ret =3D 0;
> +
> +	if (comp->may_reset_cpu) {
> +		pr_err("CPU reset not supported by kernel driver\n");
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can a runtime-staged firmware update bypass the may_reset_cpu check or
mandatory CPU rendezvous?

may_reset_cpu and cpu_rendezvous are only refreshed during probe and after a
completed activation; _update_fw_component_pending() and
pending_version_show() discard BIT(2) and BIT(3) from regs.a3, and neither
prime_fw_component() nor activate_fw_component() queries fresh flags before
calling LFA_ACTIVATE with a NULL (0) entry point in a3.

[ ... ]

> +static ssize_t force_cpu_rendezvous_store(struct kobject *kobj,
> +					  struct kobj_attribute *attr,
> +					  const char *buf, size_t count)
> +{
> +	struct fw_component *comp =3D kobj_to_fw_component(kobj);
> +	int ret;
> +
> +	ret =3D kstrtobool(buf, &comp->cpu_rendezvous_forced);
> +	if (ret)
> +		return ret;
> +
> +	return count;
> +}

[Severity: Medium]
As reported by Mark Rutland on v4 [3], should the writable
force_cpu_rendezvous sysfs ABI be exposed at all?

Letting administrators disable CPU rendezvous when firmware marks it
optional allows other CPUs to keep calling firmware services during
activation, which can break kernel drivers that depend on those services.

[ ... ]

> +static ssize_t current_version_show(struct kobject *kobj,
> +				    struct kobj_attribute *attr, char *buf)
> +{
> +	struct fw_component *comp =3D kobj_to_fw_component(kobj);
> +	u64 current_version =3D comp->current_version;
> +
> +	return sysfs_emit(buf, "%u.%u\n",
> +			  upper_32_bits(current_version),
> +			  lower_32_bits(current_version));
> +}

[Severity: Low]
Are these unlocked reads and writes of struct fw_component fields data
races?

current_version_show(), activation_capable_show(), may_reset_cpu_show(),
cpu_rendezvous_show(), force_cpu_rendezvous_show(), and
force_cpu_rendezvous_store() access fields without smc_lock or
READ_ONCE()/WRITE_ONCE() while update_component_flags() and
activate_fw_component() access them under down_write(&smc_lock).

> +static ssize_t pending_version_show(struct kobject *kobj,
> +				    struct kobj_attribute *attr, char *buf)
> +{
> +	struct fw_component *comp =3D kobj_to_fw_component(kobj);
> +	struct arm_smccc_1_2_regs regs =3D { 0 };
> +
> +	/*
> +	 * Similar to activation pending, this value can change following an
> +	 * update, we need to retrieve fresh info instead of stale information.
> +	 * Update the activation_pending status on the way.
> +	 */
> +	down_read(&smc_lock);
> +	if (comp->fw_seq_id =3D=3D -1) {
> +		up_read(&smc_lock);
> +		return -ENODEV;
> +	}
> +	regs.a0 =3D ARM_SMCCC_LFA_GET_INVENTORY;
> +	regs.a1 =3D comp->fw_seq_id;
> +	arm_smccc_1_2_invoke(&regs, &regs);
> +	up_read(&smc_lock);
> +	if (regs.a0 =3D=3D LFA_SUCCESS) {
> +		comp->activation_pending =3D !!(regs.a3 & BIT(1));
> +		if (regs.a5 !=3D 0 && comp->activation_pending) {
> +			u32 maj, min;
> +
> +			comp->pending_version =3D regs.a5;

[Severity: Medium]
Can pending_version_show() clobber post-activation component state with
stale values after releasing smc_lock?

CPU0                                CPU1
pending_version_show()
  down_read(&smc_lock)
  LFA_GET_INVENTORY -> pending=3D1, v2
  up_read(&smc_lock)
                                    activate_fw_component()
                                      down_write(&smc_lock)
                                      LFA_ACTIVATE (v2)
                                      update_component_flags(pending=3D0, 0)
                                      up_write(&smc_lock)
  comp->activation_pending =3D 1      <-- stale overwrite
  comp->pending_version =3D v2

Similarly, _update_fw_component_pending() writes comp->activation_pending
under a shared down_read(&smc_lock) while activation_pending_show() reads it
unlocked, which can also emit duplicate KOBJ_CHANGE uevents.

[Severity: Low]
Does setting comp->activation_pending here suppress KOBJ_CHANGE uevents?

If pending_version is read before activation_pending after an update becomes
pending, comp->activation_pending flips from false to true without calling
kobject_uevent(kobj, KOBJ_CHANGE), so a later read of activation_pending
sees before =3D=3D true and skips the uevent.

[ ... ]

> +	ret =3D prime_fw_component(comp);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D activate_fw_component(comp);
> +	if (ret)
> +		return ret;

[Severity: Medium]
What serializes concurrent activate, cancel, and force_cpu_rendezvous
writes?

prime_fw_component() and lfa_cancel() only take shared down_read(&smc_lock)
around individual SMCs and drop it across polling sleeps, and
activate_fw_component() drops down_write(&smc_lock) across retries and
before lfa_cancel().  Concurrent writers can invoke LFA_PRIME and LFA_CANCEL
simultaneously, abort each other's activation, flip use_cpu_rendezvous
mid-retry, or bypass the unlocked may_reset_cpu check.

[ ... ]

> +static struct kobj_attribute comp_attrs_group[LFA_ATTR_NR_ATTRS] =3D {
> +	[LFA_ATTR_CURRENT_VERSION]	=3D __ATTR_RO(current_version),
> +	[LFA_ATTR_PENDING_VERSION]	=3D __ATTR_RO(pending_version),
> +	[LFA_ATTR_ACT_CAPABLE]		=3D __ATTR_RO(activation_capable),
> +	[LFA_ATTR_ACT_PENDING]		=3D __ATTR_RO(activation_pending),

[Severity: Medium]
Should pending_version and activation_pending be restricted to 0400 instead
of world-readable 0444?

Every read synchronously invokes an EL3 ARM_SMCCC_LFA_GET_INVENTORY SMC
while holding down_read(&smc_lock) and mutates cached component state,
allowing unprivileged local users to flood EL3, contend against activation,
and suppress KOBJ_CHANGE uevents by polling pending_version.

[ ... ]

> +static bool lfa_smccc_has_all_functions(void)
> +{
> +	struct arm_smccc_1_2_regs regs =3D { 0 }, res;
> +	u32 fn_id;
> +
> +	regs.a0 =3D ARM_SMCCC_LFA_FEATURES;
> +
> +	for (fn_id =3D ARM_SMCCC_LFA_GET_INFO;
> +	     fn_id <=3D ARM_SMCCC_LFA_CANCEL;
> +	     fn_id++) {
> +		regs.a1 =3D fn_id;
> +		arm_smccc_1_2_invoke(&regs, &res);
> +		if (res.a0)
> +			return false;
> +	}
> +
> +	return true;
> +}
> +
> +static int lfa_smccc_probe(struct arm_smccc_device *sdev)
> +{
> +	struct arm_smccc_1_2_regs regs =3D { 0 };
> +	int err;
> +
> +	/* The LFA spec requires SMCCC v1.2 or higher. */
> +	if (arm_smccc_get_version() < ARM_SMCCC_VERSION_1_2)
> +		return -EOPNOTSUPP;
> +
> +	regs.a0 =3D ARM_SMCCC_LFA_VERSION;
> +	arm_smccc_1_2_invoke(&regs, &regs);
> +	if ((s32)regs.a0 =3D=3D LFA_NOT_SUPPORTED)
> +		return -ENODEV;

[Severity: Low]
Are the LFA_VERSION and LFA_FEATURES checks too loose and too strict,
respectively?

lfa_smccc_probe() only rejects LFA_NOT_SUPPORTED (-1), accepting other
negative error codes or an incompatible future major ABI version, while
lfa_smccc_has_all_functions() treats any non-zero res.a0 as unsupported
instead of checking for a negative error status in case future minor
revisions return positive feature flags in a0.

> diff --git a/include/linux/arm-smccc.h b/include/linux/arm-smccc.h
> index 4de81848fe2ee..381d527c16a4c 100644
> --- a/include/linux/arm-smccc.h
> +++ b/include/linux/arm-smccc.h
> @@ -304,6 +304,21 @@
>  			   ARM_SMCCC_OWNER_STANDARD,		\
>  			   0x53)
> =20
> +/* Live Firmware Activation (LFA) calls (defined by ARM DEN0147) */
> +#define ARM_SMCCC_LFA_FN_BASE					\
> +	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL,			\
> +			   ARM_SMCCC_SMC_64,			\
> +			   ARM_SMCCC_OWNER_STANDARD,		\
> +			   0x2e0)
> +#define ARM_SMCCC_LFA_FN(n)		(ARM_SMCCC_LFA_FN_BASE + (n))
> +#define ARM_SMCCC_LFA_VERSION		ARM_SMCCC_LFA_FN(0)
> +#define ARM_SMCCC_LFA_FEATURES		ARM_SMCCC_LFA_FN(1)
> +#define ARM_SMCCC_LFA_GET_INFO		ARM_SMCCC_LFA_FN(2)
> +#define ARM_SMCCC_LFA_GET_INVENTORY	ARM_SMCCC_LFA_FN(3)
> +#define ARM_SMCCC_LFA_PRIME		ARM_SMCCC_LFA_FN(4)
> +#define ARM_SMCCC_LFA_ACTIVATE		ARM_SMCCC_LFA_FN(5)
> +#define ARM_SMCCC_LFA_CANCEL		ARM_SMCCC_LFA_FN(6)

[Severity: Low]
As reported by Sudeep Holla on v3 [4], should ARM_SMCCC_LFA_FEATURES through
ARM_SMCCC_LFA_CANCEL be moved into drivers/firmware/smccc/lfa_fw.c?

Only ARM_SMCCC_LFA_VERSION is referenced outside lfa_fw.c (in smccc.c for
device probing).

[1] https://lore.kernel.org/r/705b63c3-297a-4bf8-9eb2-b826e280e7da@nvidia.c=
om
[2] https://lore.kernel.org/r/aq1XmaBemuGybxp2@J2N7QTR9R3
[3] https://lore.kernel.org/r/atJpPoYAsUECh7p0@J2N7QTR9R3.cambridge.arm.com
[4] https://lore.kernel.org/r/20260717-bipedal-courageous-alpaca-4fb54d@sud=
eepholla

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214150734.9843=
29-1-andre.przywara@arm.com?part=3D2
