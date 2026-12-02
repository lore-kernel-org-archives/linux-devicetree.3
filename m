Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228555;
	b=BVfice71Q9Eg3nBdKW1/6YYdNQNS7FoAyMUbT2e1JD4qu+NU5Uh9s/aNRcDVt06mOP7v
	 dBnKyvbkDk1d7LnpgSnQjczm2O81SUwAhJtUHK5cXvb42BSSep/bzUj4hmp42Jt6iiUKd
	 W3S70k1h9JxOwM6U41AXw6q7j0Y2gO5qYmYIHM5CGBZ9zSqKXMj8w32nKgyemvKneujAz
	 MRL5AeA26P8Bsq5UJnNXJGLKQVSpjYzXyyuRSg/m19LtGsOSadAct8OQLldg9fWJrvE4G
	 RLV1lNFkQEm6qLDRn9yX3pe3GwJBrw+oqsC+3fOE5qc+k7cy+s5E3qAfWf+Jg1tupVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+LGKANYgDJP0eGcT0+BPLU96Ou2xSixFUXNMnkLypKE=;
	b=vhIfEhPGqmrtvXButf1rRBaL74WVLLcS9/UKD/6akXko66C1s7/n9n/4nFTPBpn5QykQ
	 Qy0mfYDx1Nacc6ZgIVxkrsosNB7A2f3PqfYSrO0M0k20hcwMLnoUBldpWaz0PYXNyoKrV
	 V2M/mQF+ZbEygERiMKCnTWlyhKfyWmIvCfAjs8rEomIygdY8HT/+7uaPg69s/nnzCgvHC
	 23GMGgBf2FDn5HcYqHpnI7hqKHnNvn4tXZUmmXhj1Ihl5MDkeoGuuNV5jgwkqgIx3ZOgj
	 HkXADrrNA+T5TCbSrJRLWvVTBH714/gqehe83FZXQ/d6wpwOit6xYkGH3FHuh3YAAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZIF1774;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9F6606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZIF1774
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CA221F000C1;
	Wed,  2 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228555;
	bh=+LGKANYgDJP0eGcT0+BPLU96Ou2xSixFUXNMnkLypKE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LZIF1774jb8g2O9dbH6GpCqK+Jn2RLptkabFNzt97ON5cKgZe7nR7NCKTdyxKe99U
	 WGVPVyEiKskZYEO2wwE270sNIzEhhvS2KfWqv5I1eYhd0cZq203IWxUr6hQKrVss08
	 CXFAvkMlWEG8vY4LL7Wo5oEzxsPgWVCtWKTQPd3RyKnnQKr5SPQTvxLSduZGoc/40e
	 FQZs4IbLgS/wD3Q3mnKc5wzPQCAJpcSgSCl9S4jbT92uCT9GOV753ituyCWLCuPcKi
	 krzahe2jWrineSjehd1ncXYmyqD88+LusIPdFHrWCfjdIKgy1iPqXKVajPFWjkqHN6
	 xSej6lzktblrQ==
Message-ID: <sashiko-outbox-246205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] arm: dts: novatek: Add NA51089 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evan Zane" <evan.zean@fastmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <92aba2aa1f27e27fbc32afbb1c3a8f6b9041cede.1796227386.git.evan.zean@fastmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
 <92aba2aa1f27e27fbc32afbb1c3a8f6b9041cede.1796227386.git.evan.zean@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:22:34 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] ARM: dts: novatek: missing SPDX-License-Identifier in Makefile
- [Low] ARM: dts: novatek: na51089.dtsi violates DTS property order and
  blank-line style
- [Low] MAINTAINERS: duplicate ARM/NOVATEK NA510XX SOC SUPPORT entry
--

commit 0c9db8c75849875d5572d37dbd9b98770adfb928
Author: Evan Zane <evan.zean@fastmail.com>

arm: dts: novatek: Add NA51089 SoC

This commit adds the base Devicetree source for the Novatek NA51089 SoC
 along with its build directory and MAINTAINERS entry.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 42951d66a72c0..34ed78c13bed1 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3369,11 +3369,18 @@ F:	drivers/rtc/rtc-ab8500.c
>  F:	drivers/rtc/rtc-pl031.c
>  F:	drivers/soc/ux500/
> =20
> +ARM/NOVATEK NA510XX SOC SUPPORT
> +M:	Evan Zane <evan.zean@fastmail.com>
> +L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
> +S:	Maintained
> +F:	arch/arm/boot/dts/novatek/na51089.dtsi
> +
>  ARM/NOVATEK SOC SUPPORT
>  M:	Evan Zane <evan.zean@fastmail.com>
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/arm/novatek.yaml
> +F:	arch/arm/boot/dts/novatek/Makefile
>  F:	arch/arm/mach-novatek/Kconfig

[Severity: Low]
This isn't a bug, but why split arch/arm/boot/dts/novatek/ across two
MAINTAINERS entries with identical M:, L:, and S: fields?  Using
F: arch/arm/boot/dts/novatek/ under ARM/NOVATEK SOC SUPPORT would avoid
the duplicate entry and cover future files added to this directory.

[ ... ]

> diff --git a/arch/arm/boot/dts/novatek/Makefile b/arch/arm/boot/dts/novat=
ek/Makefile
> new file mode 100644
> index 0000000000000..e69de29bb2d1d

[Severity: Low]
This newly added Makefile is 0 bytes and lacks an SPDX-License-Identifier
header, which causes scripts/spdxcheck.py and checkpatch.pl to report a
missing license identifier.

> diff --git a/arch/arm/boot/dts/novatek/na51089.dtsi b/arch/arm/boot/dts/n=
ovatek/na51089.dtsi
> new file mode 100644
> index 0000000000000..90071e53aee4d
> --- /dev/null
> +++ b/arch/arm/boot/dts/novatek/na51089.dtsi
> @@ -0,0 +1,76 @@

[ ... ]

> +	cpus {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		cpu0: cpu@0 {
> +			compatible =3D "arm,cortex-a9";
> +			reg =3D <0>;
> +			device_type =3D "cpu";
> +			next-level-cache =3D <&l2>;
> +		};
> +	};

[ ... ]

> +		uart0: serial@f0290000 {
> +			compatible =3D "ns16550a";
> +			reg =3D <0xf0290000 0x1000>;
> +			clock-frequency =3D <24000000>;
> +			interrupts =3D <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>;
> +			reg-io-width =3D <4>;
> +			reg-shift =3D <2>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Running scripts/dtc/dt-check-style --mode=3Dstrict reports two DTS coding
style warnings here: in cpu@0, device_type should appear first before
compatible and reg, and in serial@f0290000, status should be preceded by
a blank line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796227386.gi=
t.evan.zean@fastmail.com?part=3D3
