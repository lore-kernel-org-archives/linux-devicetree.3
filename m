Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940602;
	b=uFgXcO0/z9SCo9KX/mCBzfK/T/pRLXAGEw3lk1ThucwRPwI3ngYK5YnE1F8FHXuU+lzo
	 52Y6rfnjSpr9KJHtM32Gp6MuFp/UMO8LKfaRP9n3Q5ikqIxJvpzcWm5EGDjBVPyVbhMN+
	 EX/vGUdnMshoTCNkGA+IAzZYb2ogJqphE5ZhYqfVQVoH92tV+rgh80CxN6MZ7GzpNAyiv
	 9L2WZ/svg7wgPwApgmzouT1D5jIDmJj2XV9I+Jbevv9+EQJIJIST3nNwYNc650qlBSzGD
	 ZjJQKK1frpv02zqtGMh1J8vb1UPJYj7E81nwIIp7JmUu7qnUBFL96YN6hvqrw7klQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cxwAoHUp8vtFXx6FIdDmA0ho6Hy/RuUiPBQ9OqvbKpY=;
	b=1IJu/HNuRqQbL47Ua5AoPUHIrIxgfUHi1TNVld0G76lG8yS9BzG8c3+z61AbI+M+aiAA
	 nbgscsi6SFvlqdXeYiboFns7C8m8JbTkgknslHjUGn2H1RYyk4IWQhC/vlMh8zrOtJnZ/
	 442vjYdB/dsEL5xqfSYFvrd/0Hx0c5PHVYvsGg3BbMOjDe5nK/xXdsJyJZUvIapekw2rb
	 PJ21CmclwzmnEqC2oQDKMQmu8D71uw3t6NV5h47rITnN0EewykXS+Ri/HIfPVbUUP6+vB
	 ZOz4//qGUksw4zlTOJmKmlEQZXSwQc+jrFu0lao8Qs1ZCbH6enIrOFb6sKk/ePpomNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6AR3yVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48FD606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6AR3yVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4121F000DA;
	Tue, 22 Dec 2026 11:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940602;
	bh=cxwAoHUp8vtFXx6FIdDmA0ho6Hy/RuUiPBQ9OqvbKpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h6AR3yVJLHS3L3MGIBeZVW4ycD6HZ/N+I96TdPDywnyDkm2ncy1mdyUt7pxMdi/Mp
	 OuFOshzUw/7SeS16nqlp5qRRchAEP9qIkzIf7YwTNfWtpgwzkeMmxtlRviNAhRg9mB
	 LPAdRFCOohkk2wS4KZHkhpriJL/ByYYHxoBkFqodZc30/hGUThhSRApkCjpT1eM56z
	 FPdb4BlzPw1vxQy2Iy57f0tz1WuPxqnRFP6aC5oJzLAVzvuco88p9a/OpqYHpKwZ02
	 V1jIDsIJW4jJBupFfCALkLCUBm0m+JlKiO8UK4MUl3IX7iWFe7at8oU2NJuAsZkvRk
	 Vmxjy3RyazlPA==
Message-ID: <sashiko-outbox-284232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: ti: omap: overo: add the CPU supply
 for voltage scaling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Vyetchnost" <andrey.vyetchnost@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-overo-fixes-v2-2-8543c7e5609c@gmail.com>
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
 <20261222-overo-fixes-v2-2-8543c7e5609c@gmail.com>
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
Date: Tue, 22 Dec 2026 11:56:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: omap: missing Fixes trailer for Overo CPU voltage
  scaling fix
--

commit dc9934082a5b6db8bfb26cd35cc7cdfbff5dcdfa
Author: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>

> ARM: dts: ti: omap: overo: add the CPU supply for voltage scaling
>
> The Overo device tree gives cpu@0 no cpu0-supply, so cpufreq switches
> the MPU between the operating points of omap34xx.dtsi (125 to 600 MHz)
> without changing VDD1, which stays at the 1.2 V the TWL4030 starts
> with. That is the 500 MHz operating point: 550 and 600 MHz need 1.27 V
> and 1.35 V, so under load the CPU runs below its rated voltage.
>
> Link the CPU to the TWL4030 VDD1 regulator, as other OMAP3 boards with
> a TWL4030 do (omap3-beagle, for example), so the voltages of the
> operating points are applied.
>
> Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> Linux 6.18.67. VDD1_VSEL (TWL4030 0x4b, register 0xb9) read 0x30
> (1.2 V) at 600 MHz before this change; after it, it reads 0x3c
> (1.35 V) at 600 MHz and 0x36 (1.275 V) at 550 MHz, and the regulator
> summary lists cpu0 as a consumer of VDD1.
>
> Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>

[Severity: Low]
This fixes CPU undervolting on Overo introduced when omap3-overo.dtsi
switched to omap34xx.dtsi without a cpu0-supply, and adding a Fixes tag
would let stable trees track and backport it.  Should this include:

  Fixes: 1e633d713b64 ("ARM: dts: OMAP34xx/35xx: Add CPU OPP table")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-overo-fixe=
s-v2-0-8543c7e5609c@gmail.com?part=3D2
