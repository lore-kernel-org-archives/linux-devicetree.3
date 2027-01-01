Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762933;
	b=Afuq+/+H83OtaW8f/rQQpCAA1onYv1D/l46ni5BjzD0RsC+fYE9MeksG/SKgmKMnqfff
	 yzwR3ckg2c/aKYGCSd2Nuwzs/qJNdWBPKuIDkGd38vmdgh4e+714oP3nGgrP6hnjAJh9W
	 AgX+YXMeWJrUu+4Ljd6GifMbuGAU0mlxIQTARVFbaLIyFvxxQHsIRdKUIgC8otwDj3thy
	 MXQw6uswh8YAT/sAlU0waMiR8CDvNxNo1oBoM1/lmmh4U7iul7VEoYrmJOoM9vq2rknUh
	 Taxxgv4Wf3IN1OeYbGBxDhZo2552yHHXxyutjizBiRICvmjCBoNswhUdNb3PzHupQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HtnrTWj/TmAsgiGvHVnMy6GhOtU5E4q3WVa31VnFrj0=;
	b=mOJBMa0Ch8DT5kJ1FPpbw+y7aNPAhPbt9vUqGSJUILRjIjC5H8P2+dAu44scJYzVyVXU
	 9/JgdEfej0tyN83MKVtdVrusCX7A4In8vtjXNEIn7kUZUxuwAM/Y8yso2AxYjlUk239Pe
	 KadLRyj9IYc3vQdHBXwfH99ACLSvVEj6cN61opVp22nTseUYtVyjxQa3BNMUsXaO57lce
	 kcW5uEfDLFYTKuaavTSV61h+pNF5H4gtd73RHkI4DpuDAF59IwHuVDG7yrFt1VjGzEe0r
	 /OZ06VkFZBbnkZUo5JjQ3AT3dxWIJqvDFKgPOr7g9mfcq1jwsdZXiQbkHNOucKUmXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=echxXA6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D518606A68A
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 00:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=echxXA6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AB51F000D0;
	Fri,  1 Jan 2027 00:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762933;
	bh=HtnrTWj/TmAsgiGvHVnMy6GhOtU5E4q3WVa31VnFrj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=echxXA6F/h+qBggBX1fZe+jiGH29DIV9dIJ2DdraDS7aFqUNxwz6wBsIuZqt0z2jp
	 bxnFNksfIvIVkfPWRp8Ttuas9sGi6Czi1bg7sA5/sM32O84m++EFt2xc5cQ0vjp4+k
	 /g3pq8lDnn98KtZzxl/NxLmDBGRbDy63fvO7oI4zRUQaPpjwLl9+w4gqZ40q6frdGo
	 IlATsgbUeQcV9vD0aqwAOnUkAbGxLNeSMsmUEFLgEEY6THBuaPVFYoDUgFBF26YhoV
	 oxqxKIaC0ThRckt/Ivl/IjZ78JlyE8C+7AM1SViPzeVFuY2TVX1clDQErL2BuoaP3O
	 96U1vka4AFCMQ==
Message-ID: <sashiko-outbox-294365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: mediatek: Add initial MT6878 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-mt6878-initial-v1-5-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
 <20261231-mt6878-initial-v1-5-6f23e4566dd1@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 00:22:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: mediatek: mt6878: identical min-residency-us on
  A55 idle states
- [Medium] arm64: dts: mediatek: mt6878: local-timer-stop states lack
  broadcast timer
- [Low] arm64: dts: mediatek: mt6878: idle-state names exceed
  CPUIDLE_NAME_LEN
--

commit f3a3a39591f0438cf3344068cc8cc16f4747e011
Author: Igor Belwon <igor.belwon@mentallysanemainliners.org>

arm64: dts: mediatek: Add initial MT6878 support

This commit adds the initial device tree source for the MediaTek MT6878
SoC, describing the eight CPUs, cache hierarchy, PSCI idle states, GICv3,
architected timer, watchdog, and three UARTs.

> diff --git a/arch/arm64/boot/dts/mediatek/mt6878.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6878.dtsi
> new file mode 100644
> index 0000000000000..6cb4b62edd64d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6878.dtsi

[ ... ]

> +		idle-states {
> +			entry-method =3D "psci";
> +
> +			mcusysoff_b: cluster-mcusys-off-b {
> +				compatible =3D "arm,idle-state";
> +				entry-latency-us =3D <648>;
> +				exit-latency-us =3D <1172>;
> +				local-timer-stop;
> +				min-residency-us =3D <4570>;
> +				arm,psci-suspend-param =3D <0x02010007>;
> +			};
> +
> +			mcusysoff_l: cluster-mcusys-off-l {
> +				compatible =3D "arm,idle-state";
> +				entry-latency-us =3D <863>;
> +				exit-latency-us =3D <1237>;
> +				local-timer-stop;
> +				min-residency-us =3D <5700>;
> +				arm,psci-suspend-param =3D <0x02010007>;
> +			};

[ ... ]

> +			clusteroff_l: cluster-off-l {
> +				compatible =3D "arm,idle-state";
> +				entry-latency-us =3D <57>;
> +				exit-latency-us =3D <134>;
> +				local-timer-stop;
> +				min-residency-us =3D <5700>;
> +				arm,psci-suspend-param =3D <0x01010001>;
> +			};
> +
> +			system_vcore: cluster-system-vcore {
> +				compatible =3D "arm,idle-state";
> +				entry-latency-us =3D <2400>;
> +				exit-latency-us =3D <4800>;
> +				local-timer-stop;
> +				min-residency-us =3D <35200>;
> +				arm,psci-suspend-param =3D <0x020100ff>;
> +			};

[Severity: Low]
Will cluster-mcusys-off-b, cluster-mcusys-off-l, and cluster-system-vcore
be truncated in cpuidle sysfs?

init_state_node() copies state_node->name using CPUIDLE_NAME_LEN (16
bytes).  Both cluster-mcusys-off-b and cluster-mcusys-off-l truncate to
"cluster-mcusys-", colliding in cpuidle/state*/name, while
cluster-system-vcore truncates to "cluster-system-".

[ ... ]

> +			cpuoff_l: cpu-off-l {
> +				compatible =3D "arm,idle-state";
> +				entry-latency-us =3D <25>;
> +				exit-latency-us =3D <57>;
> +				local-timer-stop;
> +				min-residency-us =3D <5700>;
> +				arm,psci-suspend-param =3D <0x00010000>;
> +			};
> +		};

[Severity: Medium]
Should cpuoff_l, clusteroff_l, and mcusysoff_l all have the same
min-residency-us of 5700?

Unlike the Cortex-A78 states, these three Cortex-A55 states share an
identical target residency.  Both menu_select() and teo_update() pick
the deepest state whose target_residency_ns fits the idle duration, so
cpuoff_l and clusteroff_l are skipped under unconstrained latency.

As a result, A55 CPUs stay in WFI for idle intervals below 5.7 ms and
jump straight to mcusysoff_l (2.1 ms wakeup latency) at or above 5.7 ms.

[ ... ]

> +	timer {
> +		compatible =3D "arm,armv8-timer";
> +		interrupts =3D <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
> +			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
> +			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
> +			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>,
> +			     <GIC_PPI 12 IRQ_TYPE_LEVEL_HIGH 0>;
> +	};

[Severity: Medium]
Can the cluster and mcusys idle states be entered at runtime without a
hardware broadcast timer?

All seven PSCI idle states set local-timer-stop, while arm,armv8-timer
lacks always-on and no always-on broadcast timer (such as systimer) is
defined.  The kernel therefore falls back to ce_broadcast_hrtimer.

When CPUs enter idle, tick_broadcast_enter() ->
___tick_broadcast_oneshot_control() pins the hrtimer to one CPU and
returns -EBUSY for it, so cpuidle_enter_state() demotes that CPU to WFI.

Keeping one CPU in cluster0 out of deep idle blocks coordinated cluster,
mcusys, and system-vcore idle entry whenever any timer is armed, and
adds cross-CPU broadcast IPI wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6878-ini=
tial-v1-0-6f23e4566dd1@erikinkinen.fi?part=3D5
