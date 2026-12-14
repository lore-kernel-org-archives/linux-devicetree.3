Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243253;
	b=vHoXSrVgtKL3RyWvO/NmyutrmCiAi1V1R50R7LpjizPDrU6/e7c9tmZs4y/dsBBEYxKN
	 WoCIS53a16NHJ1aVq9nadl7Ag6Y5HDchHs/BX2tyHoItuwvlAe6TJAmNjgpiqTvY0GqAq
	 X7rSgaLK7wrcgYhSdW/JjNlefE3bktKMzZbtDq+tqEq+thz5JKtXMIcdOqpgF2IUZkVkm
	 FU1YccWBaVqhctAxx1HFhPys/iIrVBIm6QLHlmgk0kg4qUfuI8V9xuGqkU6158X4WqRCT
	 yvdumwES8+oqjNFGun2wGP/qYih8/R9DIO7878/2tnpio83fZtV0xntDPjY+jR75xlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4oTtB/8wt8OUDetP3dFGdyfg/4MM0kLUprFmj1vtXr4=;
	b=SUl7n71IJlvJ9dEROaYp3dqNSpt+sDt9uWrNaEZnLeirLdCkHq78exS3MEfgWqHpgg90
	 mgDEZ4YcBIZfQxd+YHktgq4KMIxK59M5Mc8h5i0uKufR7X1LgF9xUtD65rDHPedUQJMwF
	 MNljAMhouiz2oaxtdlC/4qGkm6zpwyBysMMHWmi2+JBXpAWRqsLtd9pFQ6yGUxZZskExi
	 2pjMGaRiejz78jr6WWuHtSB9bn0L+lcDip++k4S9x2aDmzwNejobtEOd2CW1hod0YVZQ8
	 0eEX4l+jl7ojDfyC/zGD52xl5+ggwcqVC/F2T1fFmqSSPk+zpY8wHgJBriuKxG0S3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9bZxxUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8AC606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9bZxxUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5180B1F01565;
	Mon, 14 Dec 2026 10:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243253;
	bh=4oTtB/8wt8OUDetP3dFGdyfg/4MM0kLUprFmj1vtXr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9bZxxUvH1F7lwlx4kWHA/92GgWruBbP6YkiOYNTBZOsoNPaa4uCLbBkwZAlVUJHt
	 yn/6kx1G0yjGJjBXagLcpuqf9OWbdydew1MC7yU4xwGY3NJSs1PPVqvT9ttr5bXQlm
	 OsMYTJsYvpO16GjVuFv3FQm6KwIzVj/SYhQ4S/zlZGSsnnde+d1ktLeZiBM6xgwIfT
	 ubl1UNTsrRtZ43VcYQW2kd8tp3U1594A6hVjv1P645FA0mVDac0sO/aoXLGfCeT14U
	 qeUic+Swlj/19VooScLloFZ5CpZi6GVYfKDbgC9FFvLpjocB/UXhGVnQaUrx1F+7CH
	 K9Uo6SylEjEyQ==
Message-ID: <sashiko-outbox-268279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] clocksource/drivers/thead-c900-stimer: Add the
 supervisor timer compare driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-sg2042-stimer-v1-5-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
 <20261214-b4-sg2042-stimer-v1-5-1b6fd4be939c@iscas.ac.cn>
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
Date: Mon, 14 Dec 2026 10:14:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] clocksource/thead-c900-stimer: probe order vs timer-riscv
  crashes in IRQ
- [Medium] clocksource/thead-c900-stimer: of_iomap() leak in
  stimer_map()
- [Medium] clocksource/thead-c900-stimer: missing cpu_possible() check
  in stimer_map()
--

commit 187324223302a51b6678c9fc453cd5b2a7c80231
Author: Han Gao <gaohan@iscas.ac.cn>

clocksource/drivers/thead-c900-stimer: Add the supervisor timer compare dri=
ver

This commit adds a clock event driver for the memory-mapped supervisor
timer compare registers in the T-HEAD C900 CLINT so systems without Sstc
can program timer events without an SBI call.

> diff --git a/drivers/clocksource/timer-thead-c900-stimer.c b/drivers/cloc=
ksource/timer-thead-c900-stimer.c
> new file mode 100644
> index 0000000000000..b89a323bf1ff4
> --- /dev/null
> +++ b/drivers/clocksource/timer-thead-c900-stimer.c
> @@ -0,0 +1,221 @@

[ ... ]

> +static int __init stimer_map(struct device_node *np)
> +{

[ ... ]

> +	base =3D of_iomap(np, 0);
> +	if (!base)
> +		return -ENOMEM;
> +
> +	for (i =3D 0; i < nr; i++) {

[ ... ]

> +		rc =3D riscv_hartid_to_cpuid(hartid);
> +		if (rc < 0)
> +			continue;
> +
> +		cpu =3D rc;
> +		if (per_cpu(stimer_cmp, cpu)) {
> +			rc =3D -EEXIST;
> +			goto err_unmap;
> +		}
> +		per_cpu(stimer_cmp, cpu) =3D base + i * sizeof(u64);
> +	}

[Severity: Medium]
Can per_cpu(stimer_cmp, cpu) write into the unallocated .data..percpu
template when nr_cpus=3D is smaller than the DT hart count?

Under CONFIG_SMP, riscv_hartid_to_cpuid() scans cpuid_to_hartid_map up
to NR_CPUS, returning CPU IDs >=3D nr_cpu_ids that setup_smp() never
marked possible and whose __per_cpu_offset[cpu] stays 0.

A second excluded hart in the same node aliases the same template slot,
hits -EEXIST, and jumps to err_unmap.  That unmaps base for the boot
CPU and leaves a dangling pointer in the template.

Checking !cpu_possible(cpu) alongside rc < 0 would avoid touching
non-possible CPUs.

> +
> +	return 0;

[Severity: Medium]
Does this leak the of_iomap() mapping when no hart in the node maps to a
Linux CPU?

Under CONFIG_SMP=3Dn, riscv_hartid_to_cpuid() returns -1 for every hart
other than boot_cpu_hartid, so every entry in secondary stimer nodes
hits continue and stimer_map() returns 0 without calling iounmap(base).

[ ... ]

> +static int __init stimer_init(struct device_node *unused)
> +{

[ ... ]

> +	rc =3D cpuhp_setup_state(CPUHP_AP_THEAD_C900_STIMER_STARTING,
> +			       "clockevents/thead/c900-stimer:starting",
> +			       stimer_starting_cpu, NULL);

[Severity: High]
Can this crash the kernel in hard IRQ context if a
thead,c900-aclint-stimer node precedes the boot CPU node in the FDT?

timer_probe() runs TIMER_OF_DECLARE callbacks in FDT node order, so
stimer_init() can run before riscv_timer_init_dt() initializes
riscv_clock_event_irq.  stimer_starting_cpu() then registers
stimer_clockevent (rating 300), and stimer_set_oneshot() gets -ENODEV.

clockevents_switch_state() ignores that error, leaving stimer_clockevent
active with riscv_timer_handler still NULL while tick_setup_periodic()
arms the hardware comparator.

When riscv_timer_init_dt() later enables the IRQ without replacing the
higher-rated stimer_clockevent, riscv_timer_interrupt() sees a NULL
handler and dereferences the NULL event_handler on riscv_clock_event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-sg2042-=
stimer-v1-0-1b6fd4be939c@iscas.ac.cn?part=3D5
