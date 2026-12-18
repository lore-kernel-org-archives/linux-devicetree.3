Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555639;
	b=Np0z34TyeT0n1ZvLcQNER7gQqhdAFMmanO3Tu9GWZULKMUfDHnjj4ilXj/FgYcUWlVg5
	 9VDv1DaJavTIb5xewa7ZIwX1IpfjxZlTgMf/eD4c1CBxcHRDOCGbCnK+u8LWwQRx3T/Zx
	 dWA8Z1NYIN8CDP3fsYHni7hczb2nIknr3YRJiXlkojZC3Xyc6TsO95w/OtwSp/eNH8CnE
	 GAQRuKJ7A9K/aTOiTqAQB88AbUTY+LpdKCnY4YyMKTRgBRjtUSCZZ1lS0YCdNaJMPY0Rg
	 XairWwXGwPs0ezTD8P48XldK+k9D+fO47CrWWIBYesAe3JCrPV7RtEMPlBQdFNw40Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6vieQvOEj74V5urk+VKI5rb6HG/WDygivbfnhmP9AQI=;
	b=x4EHRH2h/tgbkpyvfabSY56BgNpqiRvMH4rU3UNngYs4B6mlcWNyYy2EO1gaxOaErkIY
	 yD4t/uVwWvp8aR1YfL4pq4IkuovR6CmoYaxlBKw3jceq7UNmJSrhEsbHta+Ka7zHsRuj+
	 tTDqyWE/hhiJe6R0Eqp3e1mafaxZfbbe60L0DsuwmAJWoNJGYG3mHGObf644ctu6V9mnK
	 68CvqVpFG0GLAQoJi62eH5RDgroVUs5YVmupri0VCHNG9Q4Fli/iB/CBHpnuLewCmUZGD
	 DQwaEIBmCjUmi/qECOIHEbr+SclS/luD4plglQCMdiC0mQKk6/s+45t8F0O2UJ5sgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvOQR4Ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229B6606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvOQR4Ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95471F000D9;
	Fri, 18 Dec 2026 01:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555639;
	bh=6vieQvOEj74V5urk+VKI5rb6HG/WDygivbfnhmP9AQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvOQR4EeRXDU/1nQsWkFWLupLUX4Y1RHT5Egbzk0+5rNXabGxx2j0KidbpkySiu/D
	 HPX+YgWAYvcia3qQjYn8Q/EWZx+HKzFOQKInybz7hQVIu4O0KisOJX20lkq82btc1I
	 bimtMG6PrXMX4SCWZRvZJ/vW2QAm3/QzMlL7bybkv6RbjWrFpjpCTGk5ufkVmKoaR8
	 Eo/UyqNRElEUEUahg8JKNDQhKbj8MzE9lDpjK58pKQALxwfVTHzWy/gQ+XXgpCETDQ
	 Li1F3ENYpYxZfKJG7LfWygtkKhaqMQ8hKM72bp7Jgr6yGkzplQhoSIs30v435R8QOj
	 +Y3X8rM0tKlgA==
Message-ID: <sashiko-outbox-276501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with
 fused-off cores removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dale Whinham" <daleyo@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
References: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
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
Date: Fri, 18 Dec 2026 01:00:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: missing Fixes trailer for
  x1p64100-microsoft-denali.dts
--

commit ee8cb850e45db5aa0c65e39b0d893b6a4dfae905
Author: Dale Whinham <daleyo@gmail.com>

> arm64: dts: qcom: Add hamoa-10core dtsi with fused-off cores removed
>
> The 10-core hamoa binnings (e.g. X1P64100) have the last core of
> clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
> Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
> them via PSCI fails:
>
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
>
> They also show up in the cpufreq policies' related_cpus.
>
> Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
> their idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
>
> Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-=
64-100)
> Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
> Signed-off-by: Dale Whinham <daleyo@gmail.com>

[Severity: Low]
This fixes PSCI CPU bringup failures and invalid cpufreq related_cpus on
the Surface Pro 11 LCD.  Should this include:

  Fixes: 0d72ccaa1e84 ("arm64: dts: qcom: Add support for X1-based Surface =
Pro 11")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-sp11-x1p-1=
0core-v3-1-35f3aa6214db@gmail.com?part=3D1
