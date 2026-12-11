Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970736;
	b=iROqugKKIznSYmaQbUs0U10jS5ur9DA9Z4miVefM4HLD3KF8hHOtwZJh03BV9v8q/Lrl
	 M2VTBWmvvBXG/gfWg1C0ollgD7bvRGob+w9TlvTaxVlU8+iu+H/rfJN4dX99b2+3bTyyo
	 OczdX8+OKhExCfKdl3D1yMmvjmMUWX0v5vaKH5ylJuoSGf1Nyvv9qGXXQ4FpA1AADKrpY
	 eDwOuhbYXRwLjyn/Bt1CZHcWxd6rUCrlYPoAeBW72KjWZJTcaFnB5VxEzZouokVYwK6W3
	 l/Gn1s71/kspkhn3kVfZXJ15/gCEE0SWaEFdcqluu8Lp0nv6vQHqEAyc55cMGCzxYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KfzYFlFzSWBDr/IU5G0w3HoZRSrXmdLxoPMUTTgqcCo=;
	b=vNhjxvHB9+4qDkzKuwJQcAnzpFS3xSvSQj+CZsYKrhFhiPIqUXge4khrMpvf9PJkN2RD
	 +wDNyZw0/mS3yqx4w6bCNi/aOCK9nrJ8HGV4ZDQrBGSbB5kYNxPKGSckL6UsqzMf/ShgR
	 fSa+0rI1JLltdKH2LmtqH/a0+ttkXga44+eBCQlgxCagdnD93JYd9s+ovlyKsGA5AfzqP
	 i6tJtcF2zcxDhGq3W6Pk/HcA/TA1htS5pEZexGbpGONu8K3jJWY8eLS+22hBX60PIDa2b
	 F6yPzS0Auae/5IN/h1phvmR7A3FVYWGWctiso+LG3sCXZL2zLYxBLaq7GNKh2iAnwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cgss1P/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50255606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cgss1P/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585D51F0093B;
	Fri, 11 Dec 2026 06:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970735;
	bh=KfzYFlFzSWBDr/IU5G0w3HoZRSrXmdLxoPMUTTgqcCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cgss1P/qXP0fQygndc8OklRQ1RJHx35rcm8Pl1KI7hpKWyY5QS29L4mAHPjp6etum
	 k68cxeqMjVW5ovhBXllkt9zgtzCjPpZxhBnqCcDiyL659xpzkeEyJXSZ8VYs13zyiW
	 NQBW7vqIxguBQwNoTAtB/l4NfK1xvpCmgfov1IDLMqEGpY2BNK3w9QXYum18Y6J2vx
	 KxA9AOYT7YhMJwDvifQvJvK2haEe+xwY73Bf8k+ZdTS5tyB8cB9UK/9YpHHx08s4X9
	 lM7V5pwP/cGUF/cu2GWXyG5f9aReYOuoJ6zk1USlMGlS+QYawfkddwRF7Nuvta3ooS
	 VjlXgp2t2ybaQ==
Message-ID: <sashiko-outbox-262700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: msm8937: Add ADSP remoteproc and
 APR nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
 <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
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
Date: Fri, 11 Dec 2026 06:32:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: msm8937: use RPMPD_VDDCX instead of
  MSM8937_VDDCX in lpass
--

commit b1b47be4c3604b1eabe1d8e12508488f4483c63d
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: Add ADSP remoteproc and APR nodes

This commit adds the LPASS/ADSP PAS remoteproc node along with its SMD
edge and APR audio services (q6core, q6afe, q6asm, and q6adm) to
msm8937.dtsi, leaving it disabled for boards to enable.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..3ad4cef11c216 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi

[ ... ]

> @@ -1840,6 +1842,114 @@ frame@b128000 {
>  				status =3D "disabled";
>  			};
>  		};
> +
> +		lpass: remoteproc@c200000 {
> +			compatible =3D "qcom,msm8937-adsp-pil";
> +			reg =3D <0x0c200000 0x100>;

[ ... ]

> +			power-domains =3D <&rpmpd MSM8937_VDDCX>;
> +			power-domain-names =3D "cx";

[Severity: Low]
Should this use RPMPD_VDDCX instead of the legacy MSM8937_VDDCX alias?

include/dt-bindings/power/qcom-rpmpd.h deprecates the platform-specific
aliases in favor of RPMPD_*, and commit 16860aee5003 ("arm64: dts: qcom:
switch to RPMPD_* indices") already converted all other rpmpd consumers
in msm8937.dtsi to RPMPD_VDDCX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-msm8937-ad=
sp-v1-0-769130a489df@proton.me?part=3D3
