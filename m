Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678375;
	b=hDY1BMeHaRCMCtWs8pMxJphV6LI2+4aaZ2PbdsTzF4dGrXrQ+F5sfXjWZvOgUNcR8gga
	 /HeekkTmkoV3kFTnSjUUXUqzW630IH0jmmO1hQRBwOKNbE/E6S43ExXWQeChpbaavzUfV
	 vV8uvWEwjqyqiFY+7G1UQ6y+gDgMG4+Bn3SrpbkOo1XS4gmgOMoRUaV+482ICuWUb2rxg
	 DIq33e6Fo+9IWJx8Qqrc1EkDY971xZpaVGVDsDaC11gGZpN56hhxF1DXzM0vDA4CoSI0t
	 VdkO1uB4wo8eo9AOPIof+PbDIFsvwDO2suYBLXFqDpfikCtDfI6bcXG9M/7qJN7p7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TMFjMJf9KWUN5kxhP/pIyJw53AU0s8NqX5x4O+bJ+9o=;
	b=N6RYTV1M0oOChP/yyD1yrqHH4SwkEWixekrl13ulPXyq8QB3fjCFNLxKzx8ACYj5xM5T
	 a8CIvAJQEJ5g+NsWDWh4AjVQVumnLCcKKw3xzMcZsBKLdaGqUPcIVDEMBePMoYUbBNIRQ
	 AzveKYYiiHNfhviI35rW2Mz27c93+hErivc1PLqw67ZVdPVE1hThAvMLFRhmzEobjj485
	 V6eh6HJyV2Xtvse6XGrFZyinB0kdzOVvIU8C+RNLW8E7nZEhyEZRGp1ydcNPw+oUvfvN9
	 A44zVByrTslogCLlClRviUzzx6XQwfcAObYuHAfW9bzLIWBtqx8E2Xv3hCifm0aWWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb+etFPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5531C606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb+etFPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43BD1F000D9;
	Sat, 19 Dec 2026 11:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678374;
	bh=TMFjMJf9KWUN5kxhP/pIyJw53AU0s8NqX5x4O+bJ+9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hb+etFPnFPe2PhHgsOx6sBm4SW16wNU2ZyDx8Pl2igEsyragichJbhmdF7Sp4l253
	 Q7oYr8LzKsxKMeT4E2Z8ZMzLcuextTYom+XN6XYu7SLlWI6VBitumokqRddYelEckB
	 vFDv49pWcXUIOeylPMialT4Z6+NWQcMCAE3GyKba0k+Lz410dgIAzQgPBpwUD/SLc8
	 vADcwbAwASNHFV4cPuz9vl+53rWsodJecTtxndX10z6sqJxS6IsmIghEkmp4GZXRJ3
	 h48zU/n8uyb4VMCMqyr+kB2WT/dP/VMKfOg6XQcgqEO3KmuJFAGjpiPbfBwamAXk2Q
	 TnqWIfpLAYLEA==
Message-ID: <sashiko-outbox-279372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: amlogic,meson-reset: Add SC2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-reset-v1-1-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
 <20261219-sc2-reset-v1-1-74419932c585@gmail.com>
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
Date: Sat, 19 Dec 2026 11:06:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: reset: SC2 compatible omits
  amlogic,meson-s4-reset fallback
- [Low] dt-bindings: reset: SC2 compatible uses legacy meson- infix
--

commit 0355eb59662011485e05257b7329762366472a42
Author: Mayank Raut <msingh2127@gmail.com>

dt-bindings: reset: amlogic,meson-reset: Add SC2

This commit adds a compatible string for the Amlogic SC2 (S905X4) SoC
reset controller to the Amlogic Meson reset controller binding.

> diff --git a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.=
yaml b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
> index 150e95c0d9bed..6b8e36dfbaf34 100644
> --- a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
> +++ b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
> @@ -19,6 +19,7 @@ properties:
>            - amlogic,meson-axg-reset # Reset Controller on AXG and compat=
ible SoCs
>            - amlogic,meson-a1-reset # Reset Controller on A1 and compatib=
le SoCs
>            - amlogic,meson-s4-reset # Reset Controller on S4 and compatib=
le SoCs
> +          - amlogic,meson-sc2-reset # Reset Controller on SC2 and compat=
ible SoCs
>            - amlogic,c3-reset # Reset Controller on C3 and compatible SoCs
>            - amlogic,t7-reset
>        - items:

[Severity: Medium]
Should the SC2 compatible be placed under the items fallback branch with
amlogic,meson-s4-reset instead of the standalone enum?

Since SC2 shares the S4 register layout, keeping it standalone forbids
amlogic,meson-s4-reset as a fallback, breaking compatibility with
existing kernels and requiring an extra entry in reset-meson.c.  The
items branch already pairs amlogic,a4-reset and amlogic,a5-reset with it.

[Severity: Low]
Could this compatible omit the legacy meson- infix and use
amlogic,sc2-reset instead?

Newer Amlogic compatibles in this binding (amlogic,c3-reset,
amlogic,t7-reset, amlogic,a4-reset, amlogic,a5-reset) and across other
Amlogic bindings drop the meson- prefix, and compatible strings cannot
be renamed once merged as ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sc2-reset-=
v1-0-74419932c585@gmail.com?part=3D1
