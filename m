Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085313;
	b=XydvhMRGchnhprnwYWaDtBZwunrf1NG4rvpN9kruNQbT8KifykU3Iq1YFv1Efw4txVTk
	 tpB4140MPWLrPWzfJwCuqJEO6R6ZT691A/NMXs/paB63a4mIFNnGOjbdE5S0Jsg8VUcbJ
	 YuSKCROBj5xaByYUWpkY12vMpNZYScPv3KQF7hbH0I1poPTtGSh81eTdNWym7g83+BK/E
	 0zeSx7hFjeBa6fi23qFUX/mBfWiGWqMRPHvnu/JHO+2AWCzHpDkk8mbWJ9EZ0zuYkN/iB
	 m9Accw2o0Kyi1AbPk+df7uMFa7Nm1h2nPPQnFiJ8Cno9VcVTB/MKtL//emNM5wxsOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HjxkVDDstMF4kGIeH8M1x/HRCCPxjQm7MAxVzXDuVYM=;
	b=O7PZ3YkyaHimRErfGUCBl1+z95Xw583Y8V36k4Q53t1Kmd/uigIDqWCAdXAEs58j1FoA
	 ceaa11n07JVcP2ux8CWp+QCxU+pvYebvj60WuRQrYUpAa6vQb2EahepQ+NbksLNG6hOxD
	 bXMdmY5PQVZ+XnOmXOq8Jly8QVCOhrQp3LSY+HJACc1Utxj0e0kTKzboP8wtv5nQnPdf4
	 LU+8q27OCCEeHz3OTy1Ll8OtTuYUM2qDBPBbfd8GB13tGsXHojhc82WfeSUjrsm35B5KT
	 chIh+n0Qt1JLzriTrj2l3aXBD4ERu1zEgf5IvK5HSRPQhFSqeEhyYJpfOtzb8cCr00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm+OL26c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1BE606A31A;
	Thu, 24 Dec 2026 04:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm+OL26c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636C01F000D9;
	Thu, 24 Dec 2026 04:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085313;
	bh=HjxkVDDstMF4kGIeH8M1x/HRCCPxjQm7MAxVzXDuVYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xm+OL26cOYOOHUBk4oPEsT9l6sgBfWTNgxhNUBf3g/z8Wjhua9GhFs/e/NJldT0Qf
	 pa2IwShmiEwgP4YcICAfKJuldNvo70DT39HkFNcYsyIVECM6dWGbKioWvbZ5V6pZ7C
	 s9NbA+D+KJ6mfmSOGTSROLsNVe1NjcrR8o3XP42EMFNc1yflIeQH7tzDaRiLkN6+Eq
	 eSrOxFu0VhgQGrA23puzaa+mvab3OnGjVJ4B0pMn5IgoheuUxgoQTb4Ekve2RjQFjd
	 5qX64Fc781ymPdJTSpaQ0Lbotud2eZnsdwhYR+qq+tZG1BnQY76lwOTm4p6UJ/J5Fr
	 jWjrtFEAqKUlA==
Message-ID: <sashiko-outbox-286846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916-ufi: Enable GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224035858.3782329-1-hjf3108@gmail.com>
References: <20261224035858.3782329-1-hjf3108@gmail.com>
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
Date: Thu, 24 Dec 2026 04:08:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8916-ufi: enabling gpu leaves OXILI_GDSC
  powered on
--

commit ea5f60ef35fbc09d8be8e141c185c6f6ef09757f
Author: Ho Jie Feng <hjf3108@gmail.com>

arm64: dts: qcom: msm8916-ufi: Enable GPU

This commit enables the GPU node in the shared msm8916-ufi device tree
include so that headless MSM8916 USB sticks can use it with
msm.separate_gpu_kms=3D1.

> diff --git a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi b/arch/arm64/boot/=
dts/qcom/msm8916-ufi.dtsi
> index 5719933fa8e01..1224235ab5e38 100644
> --- a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
> @@ -83,6 +83,10 @@ &gcc {
>  	clocks =3D <&xo_board>, <&sleep_clk>, <0>, <0>, <0>, <0>, <0>;
>  };
> =20
> +&gpu {
> +	status =3D "okay";
> +};

[Severity: Medium]
Does enabling &gpu leave the OXILI_GDSC power domain powered on permanently
during idle?

When the GPU device probes, platform_probe() calls dev_pm_domain_attach()
with PD_FLAG_ATTACH_POWER_ON, which powers on OXILI_GDSC via
__genpd_dev_pm_attach() -> genpd_power_on() before adreno_probe() runs.

In adreno_device.c, pm_runtime_enable() is only called lazily in
adreno_load_gpu() on the first drm_open().  With the default
msm.separate_gpu_kms=3D-1 and MDSS disabled, adreno_load_gpu() never runs;
even with msm.separate_gpu_kms=3D1, it waits until a client opens the node.

Because runtime PM remains disabled on the GPU device, pm_runtime_suspended=
()
returns false, so genpd_power_off_unused() -> genpd_power_off() never powers
off OXILI_GDSC.  This causes an idle power and thermal regression on every
boot for these thermally constrained MSM8916 USB modem sticks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224035858.3782=
329-1-hjf3108@gmail.com?part=3D1
