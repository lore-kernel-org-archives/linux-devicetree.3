Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800072;
	b=RX+TUwpFzGPxVe7Jiqq3T1+GXTsCXxDm9ZTVKxd9lI/X+/2msKzwSt8PnvRrBSh8/8MP
	 MQLkwOHv699iFZBFbl1E0UN9bP0V7BppJs59SzTaGnSboDgWGHD4ippskZagoJOQagA/2
	 MRTQmJC9Za1EszKgwn8krHAiFAybo/hj58xZBDGFEDsrhz0R8tR+iM4sD6XROdAAPdQTV
	 MfpRZrgnVHmjQFws/9+AgkTLPhiaTyiPEuSohiP34MyVPVnryR1we6p73k3sLI8pLKk0C
	 tQ6Uyqgcqjsbp74S3M/mNid6z2iwWhNXAMz2vVTZuHIVZrEQwvlZzQLHMjQpA65wD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800072;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5aoJK/hkoCbHgUUeXAdplYGFj9oD/s0x55miETKRhu4=;
	b=FqBgsqxktOXPUcPwE/UFaqsFOAPAXm8+AxzKOUx7XPS7bTvbcOZEpoRIyQ2x0mfEr+TS
	 vKLJzgrZKNeG0o3T+2lAB0dpUklGy3Ucm6/OKC02ri/kPyfYnk2YOGZwYWEEHkOa55Wgo
	 iEncbecB+pm7WmfLx0Ue8Liamw/UsYOp4HCKaYqsYAKoLij3DEZIY6ZXWB5OKq7Ujkaru
	 tnyeQOF7KbE+xxJWYx2Y0/QeOkdK0EF95RatRiSxWw24hcg+2UAZPQCCB8c5u7fzJOz3z
	 bwX0UALI+lenHRV3TKY+MOWx/Zna1OIKCiBlimd0slKKlEH97gVzHmYAcJULLSHysNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=koAg5Cfj;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0492E606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 10:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0492E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=koAg5Cfj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798800068; x=1799059268;
	bh=5aoJK/hkoCbHgUUeXAdplYGFj9oD/s0x55miETKRhu4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=koAg5CfjM/S9i2AA9fINvjJD9nYI2Ddu9pq+HNZYMwPprKMej/zPFMjfssRJzeX0s
	 IE0gkIWNPSI1lsg9RbC5qz1z9yOAcyeRBHFcTJ9sTaf+vb4t8UsXppsoqod6KsXxKj
	 Lg5zaNmCLMLYrADGH58elxx4Am01UrP35Jk9Wp+XxxifznWqQ3idYnawYMqz6LnWgR
	 bAwcx4NxzuVbIWAph/vrHNQlIFz4qhuyO2fobhw0kNdJnyVwEJJpFrLGcljtwGqlxu
	 StI2FUaFTQNEkrgT/gHIOwB3HivESm1JdccKi+RgWM6uQV0rniQ25llsu2iIVworrk
	 MAdoToUdDHTKQ==
Date: Fri, 01 Jan 2027 10:41:05 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Matthias Brugger <matthias.bgg@gmail.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 08/10] arm64: dts: mediatek: Add initial MT6763 support
Message-ID: <TsuUkYD15lGDv-oYWyWDI7qrPWImPQuuX6TmPakZUd5bRwvZkqKg9Z_OHTcIYoH36UEcfC1v51tUAE7ZQLN0hrIk1JMFmVaknM8uxJedh-8=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-8-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-8-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 9c3bb0abe0104574ed9f1921d0e33628d796e8a6
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 1:47 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> MediaTek's MT6763 family spans five CPU speed bins. The faster
> Cortex-A53 cluster runs at up to 2002 MHz on MT6763, 2340 MHz on
> MT6763T and 2496 MHz on MT6763TT. The memory controller supports
> LPDDR3, LPDDR4 and LPDDR4X. Both Volla phones pair the MT6763V with
> 4 GiB of RAM. The Volla Phone uses dual-channel LPDDR4X, while the
> Volla Phone X uses single-channel LPDDR3.
>
> Describe the two clusters of four Cortex-A53 CPUs, PSCI, GICv3 and the
> two SYSIRQ polarity banks. Add the architected timer, system timer,
> watchdog and both application UARTs. Leave the UARTs disabled for boards
> to select.
>=20
> Describe the private 32 KiB instruction and data caches and the 512 KiB
> unified L2 shared by the four cores in each cluster. The sizes, line
> lengths and set counts come from CCSIDR_EL1 on the Volla Phone. Both
> clusters use PPI 7 for the Cortex-A53 performance monitors.
>=20
> The MT6763 UPower tables scale capacity in proportion to clock frequency
> on both clusters. Use the same capacity per MHz for all eight cores and
> let CPUFreq account for the different maximum frequencies. Fit the
> per-core dynamic power entries to P =3D C * f * V^2, excluding leakage
> and cluster power. This gives coefficients of 79 and 95 for the first
> and second clusters respectively across all five speed bins.

Nit: maybe say 'vendor/downstream UPower tables' because there's also
userspace program called UPower.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---

...

> +
> +=09=09cpu-map {
> +=09=09=09cluster0 {
> +=09=09=09=09core0 {
> +=09=09=09=09=09cpu =3D <&cpu0>;
> +=09=09=09=09};
> +
> +=09=09=09=09core1 {
> +=09=09=09=09=09cpu =3D <&cpu1>;
> +=09=09=09=09};
> +
> +=09=09=09=09core2 {
> +=09=09=09=09=09cpu =3D <&cpu2>;
> +=09=09=09=09};
> +
> +=09=09=09=09core3 {
> +=09=09=09=09=09cpu =3D <&cpu3>;
> +=09=09=09=09};
> +=09=09=09};
> +
> +=09=09=09cluster1_map: cluster1 {

Why is there a label here?

Best regards,
Roman
