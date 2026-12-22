Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947535;
	b=PiknDbTCQTbECOarFt3VzAuGeKaNDPL+w1zZBnzKw63B+RDNtaC/QHWT3PEfil1iaFKQ
	 8n8s5moJLeLyQMS4FO9aEj/TJugMpXX0/ltgG+XVvqBeJ0MDTZjj2bu3agh1XWMx0wNWc
	 LInHMt2xQeJ8OPdjIZ7Fb/JyMgVOBA6xPNTZ05cLk9phHdazFn+q1mDTh+lLl9GJengrL
	 RDaZ8mHJgmla9YcJztUyjB2qbZmdRJR0dpPWteIkrIbszPj1tfhVJ6Jvx9XJPEebeoGtO
	 JTkfMPuEAH+p9BeIB4X3OqJZNh+MY3Q+C3gL8JUJ1WVVyXsMr0pyErXhXIb2qQAqqiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mUd/xDq8tYZD+O7RAG87MG3ZVfHosXXL8QBzI1QYeU=;
	b=lcHqDrYhx0Ovo/EARRdFUzaX/PPyS1q5xAUXUhIUjiyiSThx6Y3aojPXcI65FuxyyeF6
	 9OkizOkn1uOzkvHGYK8XXhZJGeD22UsJ4p1z6tECQWL/BoCL5+iYcnNupSbZkGshDHvOc
	 Xt/oo+PvRJ/z2bJkL5m0OQedwwniBIrHz58WLbdJ04z3MW7JU/k0Df8Ycb+jWWS4RMI2I
	 N6d8jTCwIF0QVygHrA5mKl3ffovSsVWoICeMBTfuDgPPC0B/vvjVIerrd3asK7utvnL8U
	 zYnohiuFtVHDrWRwO7KWDEohQxy3CRexcCgtRAj7I29i1RRLTN2p3GMH5KXgu3LNe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbYIWIKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7567A606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbYIWIKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5761F000D9;
	Tue, 22 Dec 2026 13:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947535;
	bh=/mUd/xDq8tYZD+O7RAG87MG3ZVfHosXXL8QBzI1QYeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jbYIWIKFJmachYYb7NW47ZQJ7bHsBMKjerQyTARrM6fsworAYSgL2/jWL6IpDYIE7
	 IeIex5xd2jH5YCpAcXTbLj0uBdxiQ6h3f7kg1QMTwQq/JKVpnfn82vhKC/htZYk/eI
	 4lNVKAoVGJGa/+ObHo0zJ9eMAF13H3qjZnQUyya36WE6UunRZguGGAltPx8X0rJLa3
	 0yAmB8UYMLokq3QecKMqW25BmVGOOSdw+McAd+PcMxhzfxOouHuk7UM+GkcjOJDQeM
	 nffqQZgimGmU+x4OqikuvG6mrKFkMf+jm5/KsADx9oXOR6De/1svQhNxnZ6F6GkcPY
	 +unjEsejTKevQ==
Message-ID: <sashiko-outbox-284423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable
 the NPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222134443.120120-4-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-4-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 13:52:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: commit message contradicts rknn_core_0
  assigned-clocks
--

commit 101e6daa0480090978f312891167c3b8340ae77f
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU

This commit enables the NPU and its IOMMU on the Radxa ROCK 3B, wires
vdd_npu as the pd_npu domain-supply, and updates vdd_npu's minimum
voltage and enable ramp delay.

> Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
> power domain's domain-supply, so genpd brings the rail up and down with
> the domain (the domain is marked need_regulator). The PVTPLL compute
> clock is brought up later by the device tree's assigned-clocks.

[Severity: Low]
Is this description of the PVTPLL compute clock accurate?

In arch/arm64/boot/dts/rockchip/rk3568.dtsi, rknn_core_0 only lists the
CRU clock (CLK_NPU) in assigned-clocks, and rk3568-rock-3b.dts does not
override it.  platform_probe() runs of_clk_set_defaults() before
dev_pm_domain_attach(), so assigned-clocks runs before PD_NPU powers on.

As rk3568.dtsi documents, the rocket driver programs the PVTPLL compute
clock in its runtime resume callback instead.  Updating the commit
message would avoid contradicting that power-domain ordering constraint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134443.1201=
20-1-midgy971@gmail.com?part=3D3
