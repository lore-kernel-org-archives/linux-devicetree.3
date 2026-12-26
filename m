Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301140;
	b=Q5L8xWhToJnoJgSldUmf3SM2CfyGbSFl4Wxzdg6GBX7V24EC87T/Z/nZdqtH0hrxApg/
	 Ick4BtwN78givPlIVpMjojFP5BLIEGg1KU4xSkpk9ZrK4O4kk/0NqFLtI0LUrh/jE0jU3
	 Bw1mlzIsdns1c8G60KxCATNggDm2Mm5PpUVLhS2CtqaPhigrQ2OJrJSyBCmItexvnzPba
	 AIJhy6vuJQxPA7Uvyzx/kwS0H3XRqNCRObTJtpUy84I/vNtzHycg7WgnYZUe/5ICUogLY
	 c/M+6SzTC73a7/sbLmyf75AKy0/L5DD8QYyvmz59RNcqsJ2ix6GgoeXMslb75jVOsxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZI9g83BblpyZH7DDatkRifrO5Pj99rIwC4bfFIIUHZo=;
	b=NZWQ3ERyd+i1u4vFCXtwNJHi2ofXeT/BLOO6HcPkNqUwvIokWCmteB+4HDM131ocFfl2
	 emr4v7Afaqz7sO002uQ8LEw8nX9ZLH7b2IFr+xiaXdkQYyz0HA90Whdy3bjmnsbAmNv3F
	 7dYnTsH8wsKIjY3BrltjHhayKXLPydrg5zcOKWMwY+hDwLn9ncDHCvxo0IBDuhAnpQeUt
	 yJ28TPq05ydEupvauo6oFZq4GK2pFtt9y4b18gNNsIltlEHvT9WxJX7rGysoFBGMFfaVl
	 z4t8X3ijwZJD126zF8vS2I71pvqvsK8fqx1eLNj3TjioLeiolD2H9HIW2RzPYfBdakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=citTOlDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DA8606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 16:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=citTOlDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53DFF1F000D9;
	Sat, 26 Dec 2026 16:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798301139;
	bh=ZI9g83BblpyZH7DDatkRifrO5Pj99rIwC4bfFIIUHZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=citTOlDUWHhzJwx81RPy86n5mHtZ+GuDoRkbCbB60K/XHL2dSwfLT1ZJgdltdykq5
	 UY3JvA8IPJN5cwLVxfOiZJVJch7CkYFb62RsHt+XOPm6/oMrup32YGPsNNtOCeNFWX
	 FYVQkC3/RaBCZ/eziraOKo9Md8QImZdVhr7nXkY199Hr5+4GuPDn1J+7DYu8H85TJ1
	 RYqtLBGt7AGMPzqT27iA++t7hLHn/Ysb4+btK59x1IyW7CvmXX4tPHTzbYvQQh9p/O
	 pqvz2G4uWah7P0Wb/7BAyqFGTE5JXzX3IraigFe0GxQD0cmAmMyXLrIIXz/XsUV7av
	 3TWNdohzDVNfg==
Message-ID: <sashiko-outbox-289083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ARM: dts: samsung: exynos4210-i9100: Turn off VARM,
 VINT and G3D in sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Lim" <niclimcy@lineageos.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-i9100-suspend-v1-3-47d9e9d9a361@lineageos.org>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
 <20261226-i9100-suspend-v1-3-47d9e9d9a361@lineageos.org>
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
Date: Sat, 26 Dec 2026 16:05:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ARM: dts: samsung: max8997 BUCK1-3 suspend-off lacks resume
  enable restore
--

commit c3085697111ad23ddd81172ebc2c9aba80ab83c4
Author: Nicholas Lim <niclimcy@lineageos.org>

ARM: dts: samsung: exynos4210-i9100: Turn off VARM, VINT and G3D in sleep

This commit adds regulator-off-in-suspend under regulator-state-mem for the
MAX8997 BUCK1, BUCK2, and BUCK3 regulators on the Galaxy S2 (GT-I9100).

> diff --git a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts b/arch/arm/bo=
ot/dts/samsung/exynos4210-i9100.dts
> index 85e4d334a5e67..d19e52d04b9b9 100644
> --- a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
> +++ b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
> @@ -630,6 +630,10 @@ varm_breg: BUCK1 {
>  				regulator-min-microvolt =3D <65000>;
>  				regulator-max-microvolt =3D <2225000>;
>  				regulator-always-on;
> +
> +				regulator-state-mem {
> +					regulator-off-in-suspend;
> +				};
>  			};
> =20
>  			vint_breg: BUCK2 {
> @@ -637,6 +641,10 @@ vint_breg: BUCK2 {
>  				regulator-min-microvolt =3D <65000>;
>  				regulator-max-microvolt =3D <2225000>;
>  				regulator-always-on;
> +
> +				regulator-state-mem {
> +					regulator-off-in-suspend;
> +				};
>  			};
> =20
>  			vg3d_breg: BUCK3 {
> @@ -645,6 +653,10 @@ vg3d_breg: BUCK3 {
>  				regulator-max-microvolt =3D <1200000>;
>  				regulator-microvolt-offset =3D <50000>;
>  				regulator-always-on;
> +
> +				regulator-state-mem {
> +					regulator-off-in-suspend;
> +				};
>  			};
> =20
>  			camisp_breg: BUCK4 {

[Severity: High]
Will adding regulator-off-in-suspend to BUCK1, BUCK2, and BUCK3 leave their
runtime enable bits permanently cleared after the first suspend/resume cycl=
e?

During suspend, regulator_suspend() calls max8997_reg_disable_suspend(),
which clears bit 0 of BUCK1CTRL, BUCK2CTRL, and BUCK3CTRL -- the same bit
checked by max8997_reg_is_enabled().  Because max8997_buck_ops has no .resu=
me
callback, regulator_resume() never restores saved_states[].

Because all three rails have regulator-always-on, rdev->use_count stays
non-zero across suspend, so later consumer regulator_enable() calls such as
lima_device_resume() skip _regulator_do_enable() and never re-set bit 0.

Even if PWREN keeps these rails physically powered while awake,
max8997_reg_is_enabled() returns 0 after resume, causing
_regulator_do_set_voltage() to skip max8997_set_voltage_buck_time_sel() and
its ramp settling delay during CPUFreq (VARM) and GPU (G3D) voltage changes.

If a rail such as BUCK3 (G3D) is not held on by PWREN, it also stays powered
off after resume while lima_device_resume() accesses Mali-400 registers.

max8997-regulator.c needs resume restoration (or PWREN-aware suspend control
that does not clear the runtime enable bit) before enabling
regulator-off-in-suspend on these rails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-i9100-susp=
end-v1-0-47d9e9d9a361@lineageos.org?part=3D3
