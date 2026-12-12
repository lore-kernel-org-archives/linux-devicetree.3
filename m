Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046473;
	b=k/yE1Rh6bOzJKKUa5f85/nPqIzDAvCt2kv46Y+iqEfcOz2/KCVNFmNDvZORCa5wbhuZ6
	 FsDgpTqgJPsIM2H6n7EfleNZztxhjCMCBQhkzhaZbGTdQ3trwea1TRKS/lws5warT30+E
	 zC1OBtJPk/8To4gMaegoyyZ0iCmX6EAtaLkxI8cf2wv9m6caWR1TbGvrrQEERZfC68efN
	 enMSZAfcJ/jAknT4qo+bk9SK2y9BIpZ+gUZFUKjygiVLzJkfYvLcpiNYSIQFlD+mtvtia
	 hH204VyINGeIGHMi2+Rq+iTU4mziBBQ7QacKYciu8IHBwGLBnUZqEsN2etBElgUPZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EKvSxgdA4nhmJXhJXDptAPQrj4THSFcJ3dbs/dWulH4=;
	b=U5WpJTDJ9/xhGfI0bqyPe0HUKcG1kFsvOXgZqjyiZuq3UpXVDl122gmlqrlgT+4Saa84
	 rK05d9LyZ25gaI9Yki7Ka83ZYEI+8oBOWbHCbUhT7y4wALaMg6wmj+iPsqAneRV0BHEc1
	 AqR8B27WYcnEss3AqneZul0lk39p2VAIXgVmsMVxqhbFqaf3+V74CypqMsVa+LafKh3zF
	 NMYn+B3Q+JGJcEfcj0hJXRXyjZUjUscsLESokyYkp2RqdFe7jIs7atAXjlycrLIyvGk/z
	 94EEcU5ygAUtXAoITonOcUWL9J29e+kEyyGJ13oLSfrOW+8SPQiSoEiFx3+kY3ZHjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf1rjvOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AF6606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf1rjvOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF73D1F01562;
	Sat, 12 Dec 2026 03:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046473;
	bh=EKvSxgdA4nhmJXhJXDptAPQrj4THSFcJ3dbs/dWulH4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kf1rjvOvpYh9ZqktZlT0qBwfqjeGUVUd2TOZHDtvoiIgltwsC+s2YvaS1/Zw8VMrQ
	 d0gaP4yhuSet700HgxSOFO5l1Z3ldojMRE807o1Sp8RIvmlvPv3lnHN/iMBvcs8RQ6
	 I+gwwO/driUQOLVsQY2bPEaZz5X/6QT2rV7M68LebN2BeW39L/kplujoEnc5TUpmAO
	 o/Njs+s5HDQ+boMMA0oRkkuZl47ZyUXKD0iLK/XXHq1w/9dxGkC5kRQR5MTcAyGR5H
	 DsTaBsTnh2F4jI4io/caP2jDnayIggihS46SOwo2ZOB8Bm6AqU3/X8voj89ic1cFRF
	 DyzNe/Zp/5IDg==
Message-ID: <sashiko-outbox-264939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/5] riscv_cbqri: resctrl: Add cache allocation via
 capacity block mask
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RHJldyBGdXN0aW5pIChUZW5zdG9ycmVudCk=?= <fustini@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-2-bd3fd85c9eff@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-2-bd3fd85c9eff@kernel.org>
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
Date: Sat, 12 Dec 2026 03:34:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv_cbqri: missing smp_mb() between rq->curr store and
  __switch_to_srmcfg()
- [Medium] riscv_cbqri: resctrl_arch_set_cdp_enabled() returns -ENODEV
  not -EINVAL
--

commit 7a17f0fc6c4716d2989be472c281b621a814493b
Author: Drew Fustini (Tenstorrent) <fustini@kernel.org>

riscv_cbqri: resctrl: Add cache allocation via capacity block mask

This commit wires RISC-V CBQRI capacity controllers into the resctrl
filesystem for L2 and L3 cache capacity allocation, including CPU hotplug
domain management and task/CPU RCID/MCID tracking.

> diff --git a/arch/riscv/include/asm/qos.h b/arch/riscv/include/asm/qos.h
> index cf19e8438bb93..33ee49625a6ab 100644
> --- a/arch/riscv/include/asm/qos.h
> +++ b/arch/riscv/include/asm/qos.h
> @@ -24,7 +24,7 @@ static inline void __switch_to_srmcfg(struct task_struc=
t *next)
>  	u32 thread_srmcfg, default_srmcfg;
> =20
>  	thread_srmcfg =3D READ_ONCE(next->thread.srmcfg);
> -	default_srmcfg =3D __this_cpu_read(cpu_srmcfg_default);
> +	default_srmcfg =3D READ_ONCE(*this_cpu_ptr(&cpu_srmcfg_default));
> =20
>  	/*
>  	 * RCID and MCID inherit from cpu_srmcfg_default independently.

[Severity: Medium]
Is an smp_mb() missing between updating rq->curr and reading
next->thread.srmcfg here?

In fs/resctrl/rdtgroup.c, __rdtgroup_move_task() and rdt_move_group_tasks()
update the task via resctrl_arch_set_closid_rmid(), execute smp_mb(), and
then check task_curr(tsk) to decide whether to send an IPI.  That Dekker
protocol pairs with a full barrier between RCU_INIT_POINTER(rq->curr, next)
in __schedule() and __switch_to_srmcfg() during switch_to().

On RISC-V, switch_mm() is skipped when switching between threads sharing an
mm or to kernel threads, and membarrier_arch_switch_mm() is conditional.
Under RVWMO, the load of next->thread.srmcfg can therefore be reordered
ahead of the store to rq->curr:

CPU0 (resctrl move)               CPU1 (__schedule)
resctrl_arch_set_closid_rmid()
  WRITE_ONCE(tsk->thread.srmcfg)
smp_mb()
                                  READ_ONCE(next->thread.srmcfg)  <-- stale
                                  RCU_INIT_POINTER(rq->curr, next)
task_curr(tsk) -> false
  (no IPI sent)
                                  csr_write(CSR_SRMCFG, stale)

The task then runs with the wrong RCID until its next context switch; during
rdtgroup_rmdir_ctrl(), closid_free() can immediately reuse that RCID for
another group while it is still active in hardware.  Adding smp_mb() before
reading next->thread.srmcfg on the switch_to() path would establish the
required pairing.

[ ... ]

> diff --git a/drivers/resctrl/cbqri_resctrl.c b/drivers/resctrl/cbqri_resc=
trl.c
> new file mode 100644
> index 0000000000000..661d3e715253e
> --- /dev/null
> +++ b/drivers/resctrl/cbqri_resctrl.c

[ ... ]

> +int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
> +{
> +	struct cbqri_resctrl_res *cbqri_res;
> +
> +	if (rid !=3D RDT_RESOURCE_L2 && rid !=3D RDT_RESOURCE_L3)
> +		return -ENODEV;
> +
> +	cbqri_res =3D &cbqri_resctrl_resources[rid];
> +	if (!cbqri_res->resctrl_res.cdp_capable)
> +		return -ENODEV;
> +
> +	cbqri_res->cdp_enabled =3D enable;
> +	return 0;
> +}

[Severity: Medium]
Should resctrl_arch_set_cdp_enabled() return -EINVAL instead of -ENODEV when
CDP is not supported?

rdt_get_tree() -> rdt_enable_ctx() propagates this return value directly to
userspace mount(2) when mounting resctrl with -o cdp or -o cdpl2.  Returning
-ENODEV causes mount(8) to report that the resctrl filesystem type is not
configured in the kernel rather than rejecting an invalid mount option,
unlike x86's resctrl_arch_set_cdp_enabled() which returns -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dfustini-a=
tl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org?part=3D2
