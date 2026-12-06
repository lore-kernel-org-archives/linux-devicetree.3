Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796529270;
	b=D6cPtQKuaqLDi9/AU59UtLarB8YEZiDl8rMqY5ZQwdmPgGy9tE9ezTEElKQ7iH4ucR6g
	 sEfxopqs/mfiyCCKwPZycfgNo1pLQp5I5Zjp6+iQ/m7EV7L1DzrkWJ+Lu8NlHHZWfdyjQ
	 YogN8hSwhqU/Zyygfqxzweaj/RbzPog7YdTE6yEC1LXftxxsp8SOJCkE8r0mgI+kHfoMP
	 8cBxeD7RC3EKIXlPM2Qu3Qw0KGt03YQshTwAzzrG5ixx6XJGgmpVnNVqTocATFumEI5uZ
	 SprtI8msx4i6VaCZMqRgr9Qnvg+jdlaTx1NNLj09fXspgqPWpaHQ7RkZQ42Y/jPqg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796529270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RQy8GEH4/yllClTSHDqXUCvg4TbXY6Rdzadl/bV9LiE=;
	b=OvS/mkgr2UCJ6vRCQ2EDrC38ZkkP3/uISXoAcOHpMrbU6V4DpAV7puj7HuX59fNQ6JOt
	 Q+3M1pqzgO8Mb+lL+j586W/PKRjfn7T4JXfRw/qNc8rkOQ3q1aJDaKZ4x1y47rrVkyqHY
	 a25aordeyKIRdLE9xUFgxTXuzJrDKWen1CRqH6HFeQv96S5UNOPOPQbPjoZejZfeSLGOr
	 9esLTaN//wS2QfJ2j3OTI5wXGjJSpdbcRGfvOMXtlEgYlWysmdEa8KhrKnl6mXnghsTic
	 PIgwyoZtWiAKQrqUPU/OtnLNQYsfUeIBPu8mq2PtWKgPNSem9V5uFj52JPjhrDRYgtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3g+gv5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA14606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 03:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3g+gv5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB771F0092B;
	Sun,  6 Dec 2026 03:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796529270;
	bh=RQy8GEH4/yllClTSHDqXUCvg4TbXY6Rdzadl/bV9LiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U3g+gv5BDGkOFPBThanlydge1MbX8t6LixqPBWruzeK7gq7pGeHjughV2bDLEUHKH
	 pscV3eRvl/O0czxo++c/Bw/h3Avq5jonxiiEnQ25YNOef/GdTKYLxE3FTEh8Fyu8TK
	 Slz+vDP4/8O426I3F12vesswiXU7zWmYMBeK5+v8PnD6orsDPiTQqve8Ety5Mff5sC
	 OFr2BJL9YGEEF/63+0EbQxSA3dxluHOedjLfiIIfJm49/gPasBvmsNVToP/u1jlJqn
	 q17yIiKJKrxp+cFqbtZ9lLATHvZr/aqVy/Z0ZASep3CCk60q4y6OKFGi7tnsgXtKri
	 4DJFWQrOLZMlA==
Message-ID: <sashiko-outbox-252132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206034545.183825-4-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
 <20261206034545.183825-4-jerrysteve1101@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:54:29 +0000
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
- [Low] arm64: dts: rockchip: non-generic node names for pwm-regulator
  nodes
--

commit 8bb07140d254e6908863fc0ab0faf94d9d045227
Author: Jun Yan <jerrysteve1101@gmail.com>

arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

This commit adds the devicetree for the Meibeike BeikeYun P1, an RK3328
based set-top box, and wires it into the rockchip dts Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts b/arch/a=
rm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
> new file mode 100644
> index 0000000000000..0748ee148d8aa
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
> @@ -0,0 +1,258 @@

[ ... ]

> +	vdd_arm: vdd-arm {
> +		compatible =3D "pwm-regulator";
> +		pwms =3D <&pwm0 0 5000 1>;
> +		regulator-name =3D "vcc_arm";
> +		regulator-min-microvolt =3D <950000>;
> +		regulator-max-microvolt =3D <1400000>;
> +		regulator-settling-time-up-us =3D <250>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};
> +
> +	vdd_logic: vdd-logic {
> +		compatible =3D "pwm-regulator";
> +		pwms =3D <&pwm1 0 5000 1>;
> +		regulator-name =3D "vcc_log";
> +		regulator-min-microvolt =3D <900000>;
> +		regulator-max-microvolt =3D <1300000>;
> +		regulator-settling-time-up-us =3D <250>;
> +		regulator-always-on;
> +		regulator-boot-on;
> +	};

[Severity: Low]
Should vdd-arm and vdd-logic use generic regulator-* node names, such as
regulator-vdd-arm and regulator-vdd-logic?  Devicetree conventions require
generic node names, which the fixed regulator nodes earlier in this file and
other Rockchip pwm-regulator nodes already follow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206034545.1838=
25-1-jerrysteve1101@gmail.com?part=3D3
