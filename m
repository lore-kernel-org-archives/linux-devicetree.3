Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243174;
	b=HlessqoocIPaziphL8kP5aNPb3wNeZUTzt1wzFQtXXuteA5WGWBz5QPfjYQq8CjuGY9A
	 5w8+VF0xPR6C57GentBXX83QGn55ABqfUwWX5JPBel87VbczIs17OZgXYftAAe4u2bbhV
	 rpchxvPnLldqAwePpJIGxvAWa+xgEXMIt1ML/PvYBl6jI3hAfwniS3zJMrteD5NhCcH1t
	 EiaGQc6GlRBTpqEcEZaVIBifWpF6f9lGFHiAV5uoL3bE1PnWuhbJ6LNakw573okn2oTyw
	 ubj3sqY+xfeel8FcY6AhnG2ZuJoa6EJvUPUJKFRmAQecKYbyb+28+OO5LTx2GiRR8OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JaNLK/5rwg/nw/dT8nsaybAw0ih748qdFEnGbYUAbqs=;
	b=NhNYu0O0FLKCWZIMS2BpAYGC9/ofwQh2yEuyOn/7RQj0U4dEZx02pmnPs4byb0bsKl0U
	 LKlRayEeF3GkJb6EmJiOzJWCsIniHmU6UCLv8pw5qeFLDugKQKhqCcoYmmwYCsG0cfdCS
	 +q23LEkOjzGUGI5wPagssTnYoIdS0YJz4l5qtWVn5171wigZYPyjsZLrropuViMHMGMJN
	 mOowTX1plvMJXEb/OeQiZnomLBzNSzRg5vMH1CYqeFhlQyzIuT8RBVE1npSSMO+XZmVmA
	 /z9jScBCYSlwAeI7UnoDaWJ0H8pWb+cR2xXl10VdKOek1LEXbbSu10t4caJsCHcxqYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F42rAKC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9B1606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F42rAKC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95BFA1F01566;
	Mon, 14 Dec 2026 10:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243173;
	bh=JaNLK/5rwg/nw/dT8nsaybAw0ih748qdFEnGbYUAbqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F42rAKC1uxJf+6RotxVharITqfnpiWorRmIUVo5Wvtu2h1Iu4QKfa12YIQydrE1xG
	 BLBauLhzVgUHDsnOM1GC9jZ/WtC+9jdMe/ieIpEoI6pk9QEqnTEzp1YC1sMU7xpqNa
	 xslF//9iZumY6lr5xQmCjuHB1Z2xbwZWALkdCokcbikhJgpKvTF6BT2sFwxDDzTojB
	 kN+4wTmgpR6l1k3jtp2yH3zjOn443gdwMvgJilKVizshVipu+2Gy9jfjuKCJ9YIGP+
	 /3nhkXQudG6cQaSGNbQe5qzDx8dj5jd06gjlmd4+rgaHBbALn0v/n9NRDjBbmv54MQ
	 sB2jKQIpSoYPA==
Message-ID: <sashiko-outbox-268274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] riscv: dts: sophgo: sg2042: Add ACLINT supervisor
 timer compare registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-sg2042-stimer-v1-6-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-6-1b6fd4be939c@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 10:12:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] riscv: dts: sg2042: clint_stimer nodes unconditionally
  enabled
- [Medium] clocksource/thead-c900-stimer: per_cpu() alias for
  non-possible CPUs
- [Medium] clocksource/thead-c900-stimer: leaked of_iomap() for unused
  clusters
--

commit dcd0b58b50e8948b648e5e4f42aa0a781d57f1b3
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: dts: sophgo: sg2042: Add ACLINT supervisor timer compare registers

This commit adds 16 ACLINT supervisor timer compare nodes (clint_stimer0
through clint_stimer15) at offset 0xd000 of each cluster's CLINT timer
bank in sg2042-cpus.dtsi.

> diff --git a/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi b/arch/riscv/boo=
t/dts/sophgo/sg2042-cpus.dtsi
> index d084f0a424fe2..62c56eb006cc2 100644
> --- a/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi
> +++ b/arch/riscv/boot/dts/sophgo/sg2042-cpus.dtsi
> @@ -2344,6 +2344,15 @@ clint_mtimer0: timer@70ac004000 {
>  					      <&cpu3_intc 7>;
>  		};
> =20
> +		clint_stimer0: timer@70ac00d000 {
> +			compatible =3D "sophgo,sg2042-aclint-stimer", "thead,c900-aclint-stim=
er";
> +			reg =3D <0x00000070 0xac00d000 0x00000000 0x00001000>;
> +			interrupts-extended =3D <&cpu0_intc 5>,
> +					      <&cpu1_intc 5>,
> +					      <&cpu2_intc 5>,
> +					      <&cpu3_intc 5>;
> +		};

[Severity: Medium]
Should clint_stimer0 through clint_stimer15 default to status =3D "disabled"
so firmware enables them only when supervisor access is actually permitted?

thead,c900-aclint-stimer.yaml states that an available node asserts
firmware has enabled the registers and allowed supervisor access.
stimer_starting_cpu() in timer-thead-c900-stimer.c only checks
THEAD_C900_SXSTATUS_CLINTEE before an unguarded stimer_write(U64_MAX).

On existing SG2042 firmware that sets CLINTEE while keeping M-mode PMP
protection over the legacy 0xc000 MTIMER range, that write traps with an
unhandled Store Access Fault at boot.  If CLINTEE is clear instead, the
driver leaves 16 unused of_iomap() mappings and logs 64 boot warnings.

[Severity: Medium]
Does adding these 64-hart nodes expose an out-of-bounds per_cpu() access
in stimer_map() when SG2042 boots with nr_cpus < 64 (for example nr_cpus=3D1
in a kdump crash kernel)?

drivers/clocksource/timer-thead-c900-stimer.c:stimer_map() {
	...
		rc =3D riscv_hartid_to_cpuid(hartid);
		if (rc < 0)
			continue;

		cpu =3D rc;
		if (per_cpu(stimer_cmp, cpu)) {
			rc =3D -EEXIST;
			goto err_unmap;
		}
		per_cpu(stimer_cmp, cpu) =3D base + i * sizeof(u64);
	...
}

Because of_parse_and_init_cpus() maps harts beyond nr_cpu_ids while
setup_per_cpu_areas() leaves __per_cpu_offset[cpu] at 0 for non-possible
CPUs, non-possible harts alias the static stimer_cmp in .data..percpu.

Under nr_cpus=3D1, the second non-possible hart in clint_stimer0 triggers
-EEXIST and err_unmap, which clears CPU0's slot, unmaps the region, leaves
a dangling pointer in static stimer_cmp, and causes clint_stimer1 through
clint_stimer15 to fail with -EEXIST.

stimer_map() should skip harts where rc < 0 || !cpu_possible(rc).

[ ... ]

> @@ -2354,6 +2363,15 @@ clint_mtimer1: timer@70ac014000 {
>  					      <&cpu7_intc 7>;
>  		};
> =20
> +		clint_stimer1: timer@70ac01d000 {
> +			compatible =3D "sophgo,sg2042-aclint-stimer", "thead,c900-aclint-stim=
er";
> +			reg =3D <0x00000070 0xac01d000 0x00000000 0x00001000>;
> +			interrupts-extended =3D <&cpu4_intc 5>,
> +					      <&cpu5_intc 5>,
> +					      <&cpu6_intc 5>,
> +					      <&cpu7_intc 5>;
> +		};

[Severity: Medium]
Does stimer_map() leak the of_iomap() mapping for clint_stimer1 through
clint_stimer15 when none of a cluster's harts map to a valid CPU?

Under CONFIG_SMP=3Dn, riscv_hartid_to_cpuid() returns -1 for every hart
other than boot_cpu_hartid, so all four iterations in stimer_map() hit
continue and return 0 without calling iounmap(base).  On SG2042 that
permanently leaks up to 15 4 KiB ioremap mappings.

stimer_map() should track whether any CPU was mapped and call
iounmap(base) when none were.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-sg2042-=
stimer-v1-0-1b6fd4be939c@iscas.ac.cn?part=3D6
