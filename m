Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633186;
	b=qnOKI/mZ5fdBRL94x+yls6zQEEaTrs6yFnXQRMLD718R83B4uobrzspYY0HaB/z/W1Xr
	 LSUECrmzeJ8rIhm4XLQUsnfmkrD58YcMLIgdyFxpdAh3WEREawEnM8IbRmS42tvHam1Lj
	 nZTIlKcvEQtUc/iMCEoHhFEOVkYnzBXkMTgUEPIZ4LCt0TBUMv9x7EnVx2bprYMJ5S1GD
	 96MkNJdncdKJgQ0L4JxYUfyBd9KD5xkfQxDLsZEmgd+K541a2KEz1jocpDHR7Cxh5jzYP
	 zLpPEFDPdLJO0vke3xS5/4wfykPQrDnCLQRjusU1abXvE4Pu4mjXgbwja54z8qoAQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oAnsuT1zfKsTqXeN4hdOwi4Q9GsNkNig6IT7DtuAWTM=;
	b=0/0EqXuEC9lb9KLiNv6bqLyZjG0WBYblA4W513v5ixw9Pd4Ge9oEh44u4nKYW+MVAZW6
	 PpyaKTpvI6Hsya8z/Ybn/AsP66mSkpdYR8FFQb82ZQgWeI/0CIBnuXr/l830CtQqCbSkS
	 c+TgTn0gq+BNPc8Efi9eJz/3ZyhdLNiRWdt0AQziu0RT6JbLSg89m/0I0S34xM/kGZhCx
	 Ar1OQcdfr+MvUK5OMLO51L5xTU3qwa7CZweJUPayNRrMJeibcr25Omnm8gkDaX2C+ywIL
	 ekvsG0j23Zs4jo7KbEpz8pQe6tZRUSbOucuybaF33D0nCX2Ysl2on1ftdc5aivRIcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUmDm6lj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FA5606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUmDm6lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0859D1F0093B;
	Mon,  7 Dec 2026 08:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633186;
	bh=oAnsuT1zfKsTqXeN4hdOwi4Q9GsNkNig6IT7DtuAWTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HUmDm6ljqtMpUJ43LniH88aspVB/dC/zcqrQZWeNwnDlazPhCz+pV1UqlAvJu0XCq
	 Wd/5jlxL9iytPDSgRhmF/JVygAoN6DHgayjO0sulRTpvJIATPtxQk6z7Xw0R5X+6cm
	 eJJtS1BXv+ay9Nlv6A7Jj6uGBW/3utzYeJUguvxCzugB4sK00X7uuh9/dVq5LjHU71
	 ZRuXS2J24TFh7XnKNSR8SSSFwlyN3tmOeqI3wStbpPo18VDHa55M2ZhkaqPdLjA2CY
	 mVj7Ka77kYe4XZbG8Ad2xnP6fJ82U4SeNO8aXKZYJcN4kGD6d0O/L9K5VAMwoQecsY
	 bglhur9AS+fIw==
Message-ID: <sashiko-outbox-253617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/22] ARM: dts: samsung: exynos3250: add blank lines to
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henrik Grimler" <henrik.grimler@axis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-3-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
 <20261207-exynos-arm-cleanup2-v1-3-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:46:25 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ARM: dts: exynos3250: missing opp-shared in cpu_opp_table
  breaks shared DVFS
--

commit 020718ff0da31b942c87380c2b20f7e2f70213ac
Author: Henrik Grimler <henrik.grimler@axis.com>

ARM: dts: samsung: exynos3250: add blank lines to nodes

This commit adds blank lines before status properties and between child
nodes in arch/arm/boot/dts/samsung/exynos3250.dtsi to satisfy
dt-check-style in strict mode.

> diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dt=
s/samsung/exynos3250.dtsi
> index 43e2d179804f7..1fde1bd1c3862 100644
> --- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
> +++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi

[ ... ]

> @@ -203,6 +226,7 @@ cluster0 {
>  				core0 {
>  					cpu =3D <&cpu0>;
>  				};
> +
>  				core1 {
>  					cpu =3D <&cpu1>;
>  				};

[Severity: High]
Does cpu_opp_table in arch/arm/boot/dts/samsung/exynos3250.dtsi need an
opp-shared property?  Commit "ARM: dts: samsung: exynos3250: use
operating-points-v2" earlier in this series migrated cpu0 and cpu1 to
operating-points-v2 =3D <&cpu_opp_table> without adding opp-shared.

Without opp-shared, dev_pm_opp_of_get_sharing_cpus() returns 0 with only
one CPU in cpumask, instead of -ENOENT triggering the shared-policy
fallback as the old operating-points binding did.  dt_cpufreq_probe()
then creates separate cpufreq policies for cpu0 and cpu1.

Because Exynos3250 boards only wire buck2_reg to cpu0 via cpu0-supply,
cpu1 gets a policy with no regulator while still driving CLK_ARM_CLK.
If policy0 drops to 0.85 V (100 MHz) while policy1 raises CLK_ARM_CLK
to 1000 MHz (1.15 V), the CPUs run undervolted and can hang or crash.

Adding opp-shared to cpu_opp_table restores a single shared cpufreq
policy across cpu0 and cpu1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-exynos-arm=
-cleanup2-v1-0-d703c6e16ec3@grimler.se?part=3D3
