Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310787;
	b=LdO7yqRJVMcj72UEXNeVWSvgrldBfK7L6PgUuLB7bowcYQL80XxuncAXxF/EJ8wriGB8
	 qbhH+44C7azxd4Rcpp643gMz3gWM8aDr8td9QMd7EICikVWu1lCsnb+opSJ3Tly91V6JA
	 vZUJiwQaWvzDPD4y18nAOrxZzIcYSniqbxIMhGZR+FnbQv7fZFyX3rvEksKOmj38QgmAU
	 xLZTZl/wavh4+PW7oDKrrQ+KA5jjEYSYjDLklfKGPUhSURWr9fP1BA0rfUOZ08JHRv8Ie
	 ZNH/ZTiBddo0oMzCkuWH0Ag5VQPSoqwIJV3ZH/kZF3S+U7axWxMAzffQYsmfUR77FVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9Fh8qTxvcmVJxcG+HLAvDtimbg6Ddn3r0RKROGnL6ng=;
	b=2CXhixZ1ZXNrj3Y+Flnw8pHUi52CgfgdinPAqZxRbK/62Wh0FvEybc8NQVvHt4uLO9uc
	 1bOpZdeVTRoWGHpV2Sv1lk4YTnOaFYZmPAnKYtldqyhm2+CE3bsxZ5+xloFBZjQR2xcYY
	 FHYJaSciW4fXFEiGLDXGbmc+/zDOieARa8IJPVX6ft929A+rfXqq6lHj9ACV/s4PHFMqi
	 r6FlLgJSBVnG/HWnps42IhyE/3TOw7PRnFmnL4q9rcJ4zk8DVYONjYumgTMNIf7A1NAuc
	 /W4ahfx/gNx3XIZXgkKxMFu69LsxTBM4GclpgbqDdAflKrkc9ypmxK/220p9ED16V3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/hn04cI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4A3606A682
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/hn04cI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAAD1F0089C;
	Thu,  3 Dec 2026 15:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310786;
	bh=9Fh8qTxvcmVJxcG+HLAvDtimbg6Ddn3r0RKROGnL6ng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/hn04cIxJEIzKZT4EQklgZRtVQlOCugm6c7fmUrhbsfseMZL8wcitANNfbfGAF52
	 muA0lHhl5qIpTM8SQW482EkEk/EyJYErfdG3rUpsa3ehGEzi5F12N/1bJtrPUw4eQb
	 EFYkaTyKecpPtUsoiQZNiwYTmsAuht6bNmCvumaKOWN4ZrV/XjEiYaed9ydPAYlYye
	 sXWUD+Uj/fUyd13S+JwpgfTZsZvos1LWetxjH1/TVxh2ZGH+krjTLFxST6zLrQGDMX
	 yLmaEbheBV8VhnpdnP1eqaCpZEDCqaaNiWmBtKW4KU/hX+f5WOlu106CwW8AH3hvnT
	 L18KKFOVGtm2g==
Message-ID: <sashiko-outbox-248083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID
 of the DCC TPDM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonhoe Kim" <26rote@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203145953.1889-3-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-3-26rote@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:13:06 +0000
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
- [Medium] arm64: dts: qcom: false periphid on kaanapali DCC TPDM
  instead of status
--

commit c90eec4913452e0ca019a7af233f8e46ca823786
Author: Joonhoe Kim <26rote@gmail.com>

arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM

This commit adds arm,primecell-periphid =3D <0x000f0e00> to the DCC TPDM
node in kaanapali.dtsi to avoid reading its CoreSight ID registers on
boot.

Link: https://github.com/joonhoekim/tb323fu-linux/issues/9

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index 132577d540bfb..ab87d6b7ad295 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -4761,6 +4761,7 @@ stm_out: endpoint {
>  		tpdm@10003000 {
>  			compatible =3D "qcom,coresight-tpdm", "arm,primecell";
>  			reg =3D <0x0 0x10003000 0x0 0x1000>;
> +			arm,primecell-periphid =3D <0x000f0e00>;

[Severity: Medium]
Should this node use status =3D "disabled" (or status =3D "fail") instead of
a non-matching arm,primecell-periphid?

Hardcoding 0x000f0e00 in kaanapali.dtsi misdescribes the hardware and
breaks coresight-tpdm binding on boards where 0x10003000 is accessible.
Commit c8ea5f41b421 ("Coresight: Narrow down the matching range of tpdm")
specifically excluded 0x000f0e00 to avoid colliding with other components.

Because tpdm@10003000 stays available, of_amba_device_create() still
registers an active AMBA device and reserves its MMIO region.  Binding
coresight-tpdm via driver_override bypasses the ID check in amba_match(),
so tpdm_datasets_setup() reads CORESIGHT_PERIPHIDR0 and hangs the bus.

Using status =3D "disabled" (or status =3D "fail", as in shikra.dtsi and
hamoa.dtsi) makes of_amba_device_create() skip device creation cleanly
and lets working boards re-enable it with status =3D "okay".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203145953.1889=
-1-26rote@gmail.com?part=3D2
