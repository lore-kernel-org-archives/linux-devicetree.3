Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798226964;
	b=qDJV61jRW/XMOSbM1qVoVsUydfA0vPeYzwX56DMXUKgUm/8Kmzk4CEihQBXa1+jUCIVW
	 ufnyzEeG9vhWAVTR+NocxaYT/iU8tB0OklrYrHd3SBL+lCBXvZUFWeK92sUVU7xYZf6ie
	 7gGeqtbl+uT7E2mqNfgFQdPfRQiSGerq6qGGeuHddTsRaTpGuH1E8QlOBz715If9Tb1fU
	 MRFgy7ot9SZ39fWKRnVnDDUQLwZSKK3ro+9JlLNqa5jX109YVOBDMCWV6w9M2IXESReMD
	 fFIIE3xARSoaadnGe2Zgkn/iMufsFm0/niMmM2jsbnXNzL8jOjplVc43ARrzrskvCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S9eDtQeiLq8ZQtdxwTZJrhvoOq+sU0OXA0Di/XPIem0=;
	b=BITAImr5AdFHX/s/ObrIC/B5htXZD9JQ8HAAJQ4v6Xh0Mixh+5zBB82UtYRetWQ1xpoJ
	 Z1jpcF007MJnSdfNxpUNwQZei3bSCaT28McyCsOW/Ec7xv3Q0BPTnHSjYb+w24PCuwGpa
	 PTzDzEJGXZ5I7hUQKPFnTmtkylJTkfQpp/rvFC6fRMd9V6rdDmQP0qQrNOrcXWaHHSi1q
	 wllHpZAweHgTcpSiHU6DYr3uBh1MYtZnpxh4b7uItX4w4ax5FnYVrxJ9iDlarfcD0RDQT
	 SNUfMMyII1Lk+oRV9Eb3ANtcU6IWEa9A8nRfVthjKd28KAq3sPRGBTBpW58Z4P4OSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My9WLFiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D056606A31A;
	Fri, 25 Dec 2026 19:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My9WLFiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040F21F000D9;
	Fri, 25 Dec 2026 19:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798226964;
	bh=S9eDtQeiLq8ZQtdxwTZJrhvoOq+sU0OXA0Di/XPIem0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=My9WLFiG6Styn8I4VrFKG9t7HgVro6EdVqLrmp7PGw8oNZ1Ux8EPSnmAM1B8rbbMo
	 veKnJeM72JpqjGiSXxns4RuvIQBJ8WZSwVArwYgbqPL/vjTKL+eCAybVUKDvnYtcdY
	 d+w6L3GBmGUVgn8kt3CMzbbDuess7hvGyZvkR+bHQ1SOe7yf/IVan/oPZamEex3Isx
	 eZzVjrFsw4W0kaYxhhTglF7Wxn2IRJivcug6WCoB83XG3Nyffa4gs5vJHrCwHzZ/wL
	 A0E9qGrH2HayZjfSpwqmlRAJGeIS+oRaic3xy4YUVIRI2wsdyNPiPy0PZDIQBhXlNG
	 kDbgMqFtr8gaA==
Message-ID: <sashiko-outbox-288398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sdm450: Add initial support
 for Samsung Galaxy A20s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-a20s-v2-2-bb6af1d21315@mainlining.org>
References: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
 <20261225-a20s-v2-2-bb6af1d21315@mainlining.org>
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
Date: Fri, 25 Dec 2026 19:29:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: sdm450-samsung-a20s: spurious manual
  __symbols__ node
--

commit 95ac1eb289a14746c5a39ee14d6ee904ec52987a
Author: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining.org>

arm64: dts: qcom: sdm450: Add initial support for Samsung Galaxy A20s

This commit adds the initial devicetree for the SDM450-based Samsung Galaxy
A20s and adds it to the Qualcomm arm64 dts Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts b/arch/arm6=
4/boot/dts/qcom/sdm450-samsung-a20s.dts
> new file mode 100644
> index 0000000000000..98b1c15ddaedc
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
> @@ -0,0 +1,292 @@

[ ... ]

> +	vph_pwr: regulator-vph-pwr {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "vph_pwr";
> +		regulator-min-microvolt =3D <3700000>;
> +		regulator-max-microvolt =3D <3700000>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +
> +	__symbols__ {};
> +};

[Severity: Low]
Should this empty __symbols__ node be dropped?

dtc generates /__symbols__ automatically with -@ and runs its checks first,
so a manual node triggers a W=3D2 node_name_chars_strict warning on the
underscores.  It also leaves an empty /__symbols__ node in DTBs built
without -@, causing fdtoverlay to suppress its missing-symbols diagnostic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-a20s-v2-0-=
bb6af1d21315@mainlining.org?part=3D2
