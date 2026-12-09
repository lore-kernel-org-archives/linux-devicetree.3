Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798581;
	b=ophbigcITEDPMtA0+/4Dht6WRIHxOcmwwXkLc2p2ANQjYhKNauXaq/LugiFqCueDmiiW
	 s9TG8dXyVJjLuymO1C2uGIbP9Ft5byWDUMyL+cN/GYRy51IAb7S8BJTcLRsFTkb2HW7Pe
	 fr3WtFbc762PjWR7ZMKwK32IXlZmNAdjI+EBtvCl7Qdla+VZA1J6wmb2r3Blea67YDWej
	 t4imRAAvZYC03oyXlnVVNOi5RUzrZZIQimgw+ZpyNCrqHXGMHWmiW3J0pAMbu2L6FG6Hq
	 ucyHrH1d3t5y2O1w0xl4rLj3DwYMhEu3eECBZtj/fzl2gpoa7uIcmqU93KeXxopZO8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+r9P9O1DuVIfYgJ3tWuInpFLUWL5QirqvDcDxiA4QXk=;
	b=pNCOzAFJkvmny4ICbqeE2vNAHxztpdQC48I20XYJVpZdWZ9KMpxdyriZo33kKWSQauZs
	 JVt1z0QEOdvcs3RD47qxNv/OrFfVZyiwS2spEzVQgpue1gYAV+3Va3q+b41qBA4esgjxb
	 VwjRv0u/d3PTYDDSFwuoRdDENcx7ZZ/xLYxEiXf7oErdBYwL28Py/3od9uOOd9r125D2I
	 UsRXhoNBdEKoV2mtgJHJnz1CWVDiWnnphJ+fhR1qfubzbPxDP4u7NiTvLfOYfSzwtb+BJ
	 FvWxmTWxRFjlW4sA215LCV3kmz66/tBaThJDA5GvIaC+wI1RFl+elNi5XqVJFkhTk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZehuPcB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67459606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZehuPcB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA3B1F0092B;
	Wed,  9 Dec 2026 06:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798581;
	bh=+r9P9O1DuVIfYgJ3tWuInpFLUWL5QirqvDcDxiA4QXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZehuPcB5xB0Yo1qAuUuNMUMaXsSkvWLQ4ufFXhZysi3IvBtQVHu3dPsw95rB0rdYz
	 yp4fxhcd6SeYKZo7bKbnA1aPrrLjQ3w8m7V/JWHoNVk4DxBiHxjZhfjBnKoHRtFIGj
	 oUA6bgL4EAKFp5ROZ2CnD5KX/Pwv8+nmsLO07GJEo/DklWeWo3BJEWGRxzu37dWNCC
	 TLmWRFeOtAC43s7FnSmgAoSc4VR7GUa0XCpay3hwiKC5V8O/DpipH1kaPBT6E2MqVW
	 y+t8L18lFSUfk2q8cJRqtVLSeJj7gh/p9H9hmmspWY14sbYdHMMxndn9QOBuDZeyoQ
	 xt/SklbJbkGow==
Message-ID: <sashiko-outbox-258151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: thermal: amlogic: Add compatible
 string for C3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-c3-thermal-v3-1-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
 <20261209-c3-thermal-v3-1-cbf64958257c@amlogic.com>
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
Date: Wed, 09 Dec 2026 06:42:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: thermal: amlogic: c3 wrongly requires
  secure-monitor in allOf
- [Medium] dt-bindings: thermal: amlogic: c3 clocks allOf forbids
  CLKID_SYS_TS_PLL
--

commit b59cd2067d5851e374ffde713519100cd9347a58
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

dt-bindings: thermal: amlogic: Add compatible string for C3

This commit adds the amlogic,c3-cpu-thermal compatible string to the
Amlogic thermal binding schema.

> diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.ya=
ml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> index e72cb39ac635d..ec9fc0399d4c3 100644
> --- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> @@ -24,6 +24,7 @@ properties:
>        - enum:
>            - amlogic,a1-cpu-thermal
>            - amlogic,t7-thermal
> +          - amlogic,c3-cpu-thermal

[Severity: Medium]
Should amlogic,c3-cpu-thermal also be added to the first allOf rule?

Right now only amlogic,a1-cpu-thermal and amlogic,g12a-thermal match the
then branch requiring amlogic,ao-secure, so amlogic,c3-cpu-thermal falls
into the else branch requiring amlogic,secure-monitor.  Since C3 uses the
sec_ao syscon via amlogic,ao-secure, dtbs_check fails on the C3 node.

[Severity: Medium]
Does amlogic,c3-cpu-thermal also need to be included in the second allOf
rule to allow two clocks and clock-names?

In drivers/clk/meson/c3-peripherals.c, C3 registers both the functional
clock c3_ts (CLKID_TS) and a bus gate clock c3_sys_ts_pll
(CLKID_SYS_TS_PLL) with flags set to 0.  Leaving amlogic,c3-cpu-thermal
in the else branch enforces clocks maxItems: 1 and clock-names: false.

Without CLKID_SYS_TS_PLL claimed by the DT node, clk_disable_unused()
will gate off register access to the thermal sensor, the same issue
addressed for T7 in 8195b945794c ("dt-bindings: thermal: amlogic:
describe bus clock for t7-thermal").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-c3-thermal=
-v3-0-cbf64958257c@amlogic.com?part=3D1
