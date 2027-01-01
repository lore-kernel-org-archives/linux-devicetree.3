Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763011;
	b=O0qqiL0uaWfizV+UF5qovA8D5RaVNBHrvJcUpIM7vX415Ls2BGiUsF+9CWwIbqngs/Gs
	 NlcQB9L+Prj22d8P3OpnNeHo+61EPEmjjmfI6A5GoEckVVpToauFvd5h9NOKDTcAuJ7+x
	 VvpJcX5llmhxFAoi8VjDU8qqRD/dOGMogsDfZfPkxk77+eGsIHHZL1dYDWia4ms/GlPoJ
	 CA15duNF07+ViDLW5lXLG8ZmqbG9pyjOnROhRPWAPkS+bMRlYwigLbpUcFpKC76GQQp4A
	 ceUzbzDZo/tyBofKcl7mdg1Sr7Cxn/iwVzj+kAF9hDDTJ1EY3yXwyuOxgHu+ImBLPjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9dLsINEjB8ds3uBHFLA7pW7c3J7SwPp0Enb/TVb3yvk=;
	b=hw/0bbzP4ppIGOgoAFMC3U6SLU0RHxFY7Nex+v20P/B9Jb4d8wca+IdxFYyEcRv3g868
	 YZMTrASxSHGhwJgiOHwS5rT/RaMB81P2Lg8CKq8KIkAn6lxGfuarB3KlR7e1E5XNend9S
	 JYohUKr/pJE7qm746ChdnHsA5Y9KVf4kI5wXYFhfI3h65aUQ4IX71cd4W6x4UbIkwkOEQ
	 KSd8BYAnb1Y50ux4V/J6GNLvo8XgzAZAM7dKzgTldATkMHJUAzYXGdZb5qHHjveIeJWBZ
	 B6RRgHSogUL9Q5BX5FlEQp1dgGPfukCDWmwoe65zDam1qupm8tM7JsdhE4vX7fD+dCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTEiFrGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B00606A685
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 00:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTEiFrGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 997B11F000C4;
	Fri,  1 Jan 2027 00:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763010;
	bh=9dLsINEjB8ds3uBHFLA7pW7c3J7SwPp0Enb/TVb3yvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LTEiFrGql0r73vpiYFlhNa3NIoSoB+hri0z4gH7MnG+m7sOcwW3EF5Be54ldbFtAN
	 xHn8KanadSzPEF3FBtieB8E7JTheLSzdF904uI6T0BxZsK5kXYtaG8MJ7rO+355GrS
	 YZe9idqA26GaYe9d8YUrOq8PaUs6sasNdM6QjF+nRrmOGoyQ4Id/wrnx9/37N92H7x
	 WFdQQrmDXMWDYNQSsTojXkAVut1ZjNH3RrMAJCnTdHX26wqSjBSREdCWsdz37QNZoB
	 fiE5O7CKhZZY9kzzW76bC1E8C7bjjvDQ51h537DvHopXXnjnhQbJz7c52jwc7PXr6x
	 m4DtkVOtMdGUQ==
Message-ID: <sashiko-outbox-294370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] arm64: dts: mediatek: Add Volla Phone
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-mt6763-initial-v1-9-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-9-5511d03af302@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 00:23:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: mediatek: use status fail instead of /delete-node/
  for cluster 1
--

commit 624d7ac22a2837d2a13b453bd8464d60814344b6
Author: Erik Inkinen <erik.inkinen@erikinkinen.fi>

arm64: dts: mediatek: Add Volla Phone

This commit adds the devicetree for the MT6763V-based Volla Phone
(Yggdrasil), enabling UART0, reserving memory for Arm Trusted Firmware,
and omitting the second CPU cluster so Linux boots on the first four
cores via PSCI.

> diff --git a/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts b/ar=
ch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
> new file mode 100644
> index 0000000000000..17818a1cc3f6f
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
> @@ -0,0 +1,48 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
> +
> +/dts-v1/;
> +
> +#include "mt6763.dtsi"
> +
> +/*
> + * The shipped firmware requires a separate cluster power-up sequence.
> + * PSCI CPU_ON alone hangs when bringing up the first CPU in cluster 1.
> + */
> +/delete-node/ &cluster1_map;
> +/delete-node/ &l2_1;
> +/delete-node/ &cpu4;
> +/delete-node/ &cpu5;
> +/delete-node/ &cpu6;
> +/delete-node/ &cpu7;

[Severity: Low]
Could &cpu4 through &cpu7 be marked status =3D "fail" instead of using
/delete-node/ on them, &l2_1, and &cluster1_map?

mt6763.dtsi already defines #cooling-cells =3D <2> on cpu4..cpu7.  Once
mt6763.dtsi adds thermal cooling-maps, cpufreq, or power-domain phandles
referencing those nodes, deleting them in a board dts will break dtb
compilation with unresolved phandles.

Setting status =3D "fail" on &cpu4..&cpu7 keeps the hardware description
and phandle graph intact while giving the same 4-core bringup:
of_get_next_cpu_node() skips them so PSCI CPU_ON is never called, and
parse_core() in drivers/base/arch_topology.c ignores -ENODEV cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6763-ini=
tial-v1-0-5511d03af302@erikinkinen.fi?part=3D9
