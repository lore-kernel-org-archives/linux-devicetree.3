Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129663;
	b=gS3hKOazFT3u7GqYPClW7Ax6ABbm11r6kO2mNc4Ut1jlD8y40PWMe5zd0XA1ENDv2rId
	 lkXfqAi10XuqiaDDf7DLmio0HS/epkFIUpfvEMXsHHSqz/Vay2X7D7/qSLfAObeijWj/v
	 Hc2aqlmf/Y6UsBgErsSyhnDFafOyqtRUmU+wDmTE8r3/TK5k+u+XJexCO46bB9r28ryXY
	 ZTEIXfPH/oqpi9SGiZetiEMsjzs3VRFYK3UHEAXeipkfdHw8xwTQeg9pEjGGB4HW3GnA/
	 lqGDpWy+w/LuERnRWvo4PS5DaBLZChGemqP3YN28BmuF+1agA6h+kxqwkvAQG0JBHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q0R7oaGrHvb6UW0gKjPZOhpfrCMUa+GISFihE0CArss=;
	b=jZdCBZZUcT7fi4RPoMHbQvQrOtMopwkApxhwDUM5bvqQ2MkGN2lpdyi1qiuOo+SC9Wng
	 VsNuVC2Rz6ZnlxyCXx5UaNDpYX4CRWTcxGXdtY/u8LjUFiDHmRRycBmPoU0O95lV9Aq7I
	 D52jDX4baRgLlaCgtYCrzrPHosymvKqXz0e8b2p3SvJGh4mTg0mCgxJaFWjeIzh2k1Dra
	 cdfnUZuWhAQhWO6nG7BP4bFdgCDXK/yuk+wObbvzhtMwmk7SAsOhW3MSZVhr7VPdna30F
	 3U0yqgJjim3o2q7z7C6LtAumII9rB83MkbfV4RgQD5v6NGG9XWsmCquu89gqqNEMvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TH2Bucai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3638606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TH2Bucai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D381F000E7;
	Thu, 24 Dec 2026 16:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129662;
	bh=q0R7oaGrHvb6UW0gKjPZOhpfrCMUa+GISFihE0CArss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TH2BucaiedlhPnVNbk3yJ/0KwjwMKuI66BX/LdV+4Izd5Bcd5+LKr0AG5IJ4OM0YA
	 DAWU7AiTlBWrOLiJOjtqBulE7dkMcPcVS75FTVCT65yiuHTJBQy3sewDUEAQnWrshp
	 mfNDBlf9SzhhoWdD1tTZAcBEqqY/30BbDiCfIKd/UK5LUXYyE2gADwcwl8WUvEdCZl
	 bv6Y86J4d6LlCZcR/gFaY/szInJg/w3eqko4VgpwLJTZ9tjX+Nej1N4F6VmEJOdjTj
	 wqMLPl7hmcPxPQrZNMu3fHBT/6BYTJj4k2ROVnghNjRbczi+aN4FqXBw7DAghBagBV
	 o4Tpb8C0+VZgA==
Message-ID: <sashiko-outbox-287508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: rockchip: Enable the NPU on Cool Pi
 CM5
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruiqi Liu" <Pnut@vip.qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-5-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
 <20261225-b4-coolpi-genbook-dts-v2-5-ecb1fac4b5aa@vip.qq.com>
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
Date: Thu, 24 Dec 2026 16:27:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: regulator-always-on on vdd_npu_s0 blocks
  pd_npu gating
--

commit 036827d5e3f9886895053367bce89e75c5af08e8
Author: Ruiqi Liu <Pnut@vip.qq.com>

arm64: dts: rockchip: Enable the NPU on Cool Pi CM5

This commit enables the three RK3588 RKNN NPU cores and their IOMMUs on
the Cool Pi CM5 SoM, and wires the existing vdd_npu_s0 regulator to
pd_npu and the NPU cores.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/a=
rm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
> index 1791de390961b..3c7aaddb739e6 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
> @@ -284,6 +284,10 @@ &pd_gpu {
>  	domain-supply =3D <&vdd_gpu_s0>;
>  };
> =20
> +&pd_npu {
> +	domain-supply =3D <&vdd_npu_s0>;
> +};

[Severity: Low]
Does leaving regulator-always-on on vdd_npu_s0 prevent pd_npu from
powering down the NPU rail when idle?

When the NPU autosuspends, rockchip_pd_power_off() calls
regulator_disable() on pd->supply, but _regulator_disable() skips
disabling the regulator while constraints->always_on is set.  The RK8602
buck rail then stays on at runtime, wasting battery power on the GenBook.

Removing regulator-always-on from vdd_npu_s0 once verified with a rebuilt
DTB would match vdd_gpu_s0 and allow runtime power-gating of the rail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-b4-coolpi-=
genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com?part=3D5
