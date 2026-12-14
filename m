Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264362;
	b=4grL2tYWp3NXcdEtcy75lfEL7i/OzlUgvqWgg6mpGsJ6d6xs20Kl2W7CK/H/21zfDGZs
	 ErBYKuu38scKEuDD3uHQIxerlrdf3mvTC1WmtW0WQSl9kudO0odRRcBTdX3Th0su6CXJN
	 7T8N4w+/lqQRUTbJEYtTPUzpWByymaSakeh9wj0RatlWjDCafMvP75tt82NQxIkvVZnHG
	 vx3dGNU6+e2IACadhn+mV+6rQVuaoQsIfXGoQNOGDmMB8wCn4Oq4m5M60p0QbJH3teo6Y
	 /K8VnUl0o9TLae224aam4BpefyQ4aznCC81gVHgeZtzzxzGZfHczvGUfAUuQWsE18Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=asMdjLgLv4dq5jXvbPAzxUJXVfh/cXyBtWXDTkn8cS8=;
	b=AUYnZS6xuE/EaTXwMBHXd8OBBnRQHgbigO8CKsNg00WVAU8C0Zm+Sp32Hu9/Vdq2kwYQ
	 cJ2I4321GRlio73lErvvJoiZ0bReafWJ2swHoFzjpfCsNml4sHTlHzoqxj9lr9hdNNtIU
	 g0tj+MpKGsYc4FyfkWtzZbtqoN9bJMR4y07IwsNT+LXbnUo8ji0dDp2G5zZ4ILgGM2fT8
	 yTi6Hf1iFJZaYtEhV5c+ze+YVm1dJ2n8O3ReuIL8HtO3VFRrN/7TJsDHZmn6J9bGIq2Sq
	 LrB9Y0PQzIuDfzpV0LccFIHBCCxFUE018OxxW3Ryy72KV5inFKV8J3/xOK1XdFntTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+cojsV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AB4606A338
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+cojsV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A67D1F0156D;
	Mon, 14 Dec 2026 16:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264362;
	bh=asMdjLgLv4dq5jXvbPAzxUJXVfh/cXyBtWXDTkn8cS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+cojsV3Iyf1g9RgCWvsJJ2hr9ztxxtD75iTZ4E0W47NrphcRD7rHCZJmdsbd3vrs
	 sX5xBWLcvds5Rsl2y48+sD85NHHvun4tiIkLaz+Lid2IuG15wEg/233PDK5SWUAGeK
	 rUY0i9qXnloMQWF1d96qUAyhPZ9+qIQRpra4jzkIz3KerTmtznMCT1FoNRMUay4g8B
	 YkG4vdg5UmhpxiO2YJa333d8IX8vClK+3sWCxK6s842EkM/k3EPXPrCVsQEchdsIM+
	 6at2mKPKnfo2FwrQ745G5H7II/tzAMrj0Dpwu0oUJ0NMBpxggAHzvHi5hufaCvgOZL
	 0AG5RVMGmEeSw==
Message-ID: <sashiko-outbox-268960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/6] firmware: smccc: lfa: Register DT interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andre Przywara" <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214150734.984329-6-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-6-andre.przywara@arm.com>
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
Date: Mon, 14 Dec 2026 16:06:01 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] smccc: lfa: lfa_register_dt() drops -EPROBE_DEFER and IRQ
  errors
- [Medium] smccc: lfa: lfa_register_dt() ignores disabled DT node status
- [Medium] smccc: lfa: lfa_smccc_remove() does not reset lfa_irq to 0
- [Medium] smccc: lfa: partial allocation leak in
  activate_pending_components()
- [Medium] smccc: lfa: data race on activation_pending across sysfs and
  IRQ
- [Medium] smccc: lfa: unserialized prime/activate sequence between IRQ
  and sysfs
- [Low] smccc: lfa: NULL devname passed to request_threaded_irq()
--

commit fdd7cc93d18390913798f2ce40454c0a8b4eaed5
Author: Andre Przywara <andre.przywara@arm.com>

firmware: smccc: lfa: Register DT interrupt

This commit adds devicetree support to the Arm Live Firmware Activation
driver by locating an "arm,lfa" node and registering its interrupt to
trigger pending firmware component activation.

> diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa=
_fw.c
> index 067747c3a320c..4951e28bfd4fd 100644
> --- a/drivers/firmware/smccc/lfa_fw.c
> +++ b/drivers/firmware/smccc/lfa_fw.c

[ ... ]

> @@ -1074,6 +1078,37 @@ static void lfa_remove_acpi(struct device *dev)
>  }
>  #endif
> =20
> +static irqreturn_t lfa_irq_handler_thread(int irq, void *dev_id)
> +{
> +	activate_pending_components();
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can activate_pending_components() leak all_comps or need_uevent on a
partial allocation failure?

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

Under memory pressure, if one of these GFP_NOWAIT allocations succeeds and
the other fails, the function returns without calling kfree() on the
buffer that succeeded.

[Severity: Medium]
Can concurrent sysfs reads race with activate_pending_components() on
comp->activation_pending and comp->pending_version?

pending_version_show() drops smc_lock before updating those fields with no
lock held, and activation_pending_show() reads comp->activation_pending
unlocked and updates it without lfa_kset->list_lock:

CPU0                                  CPU1
                                      pending_version_show()
                                        down_read(&smc_lock)
                                        arm_smccc_1_2_invoke(...)
                                        up_read(&smc_lock)
activate_fw_component()
  ...
  update_component_flags()
    comp->activation_pending =3D false
    comp->pending_version =3D 0
                                        comp->activation_pending =3D true
                                        comp->pending_version =3D regs.a5
                                          <-- stale overwrite

When the next DT interrupt runs activate_pending_components(), it sees
before =3D=3D true and skips emitting KOBJ_CHANGE for that component.

[Severity: Medium]
Is there anything serializing prime_fw_component() and
activate_fw_component() between lfa_irq_handler_thread() and
activate_store()?

prime_fw_component() only holds down_read(&smc_lock) around each
ARM_SMCCC_LFA_PRIME call and drops it while sleeping and before returning:

CPU0                                  CPU1
lfa_irq_handler_thread()
  activate_pending_components()
    prime_fw_component()
      LFA_PRIME -> LFA_PRIME_CALL_AGAIN
      prime_pending =3D true
      msleep_interruptible(...)
                                      activate_store()
                                        prime_fw_component() -> 0
                                        activate_fw_component()
      LFA_PRIME -> busy/error
      lfa_cancel(comp)                <-- cancels CPU1's activation

Serializing the prime-and-activate sequence with a mutex would prevent
concurrent automatic and manual activations from interfering in EL3.

> +
> +static int lfa_register_dt(struct device *dev)
> +{
> +	struct device_node *np;
> +	int ret;
> +
> +	np =3D of_find_compatible_node(NULL, NULL, "arm,lfa");
> +	if (!np)
> +		return -ENODEV;

[Severity: Medium]
Should this check of_device_is_available(np) before using the node?

of_find_compatible_node() matches nodes regardless of their status
property.  If a board devicetree marks an "arm,lfa" node from a SoC dtsi
as status =3D "disabled", lfa_register_dt() will still map and enable its
interrupt, and will not skip past it to an enabled node.

> +
> +	lfa_irq =3D irq_of_parse_and_map(np, 0);
> +	of_node_put(np);
> +	if (!lfa_irq)
> +		return -ENODEV;

[Severity: Medium]
Does irq_of_parse_and_map() lose -EPROBE_DEFER and interrupt parsing
errors here?

irq_of_parse_and_map() returns 0 both when the interrupt parent domain has
not probed yet and when the interrupts property is invalid.  Converting 0
to -ENODEV causes lfa_smccc_probe() to treat the failure as an absent
optional node, so the driver finishes probing without registering the
interrupt instead of deferring or reporting the error.

Using of_irq_get(np, 0) and propagating negative errors would preserve
-EPROBE_DEFER and report DT interrupt setup failures.

> +
> +	ret =3D request_threaded_irq(lfa_irq, NULL, lfa_irq_handler_thread,
> +				   IRQF_ONESHOT, NULL, NULL);

[Severity: Low]
Should dev_name(dev) or DRIVER_NAME be passed as devname instead of NULL?

Leaving action->name NULL names the IRQ thread "irq/<N>-(null)", prints
"(null)" in /proc/interrupts and /sys/kernel/irq/<N>/actions, and skips
creating /proc/irq/<N>/<name>.

[ ... ]

> @@ -1171,6 +1210,10 @@ static void lfa_smccc_remove(struct arm_smccc_devi=
ce *sdev)
>  {
>  	if (!acpi_disabled)
>  		lfa_remove_acpi(&sdev->dev);
> +	if (lfa_irq) {
> +		free_irq(lfa_irq, NULL);
> +		irq_dispose_mapping(lfa_irq);
> +	}

[Severity: Medium]
Should lfa_smccc_remove() reset lfa_irq to 0 after disposing the mapping?

smccc_lfa_driver does not set suppress_bind_attrs, so sysfs unbind/rebind
retains the static lfa_irq value.  If the driver is rebound when no
"arm,lfa" node is present, lfa_register_dt() returns -ENODEV without
clearing lfa_irq, lfa_smccc_probe() succeeds, and the next remove calls
free_irq() and irq_dispose_mapping() on the stale virq again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214150734.9843=
29-1-andre.przywara@arm.com?part=3D5
