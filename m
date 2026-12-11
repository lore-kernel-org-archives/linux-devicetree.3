Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963746;
	b=yTA+42tpN6npxqS6DDUufZk5MZhhrVsvkaOUGbUGCyS4aN8FEftT/C6RgYaDXqSUzG+i
	 akh4yHcq2hnj5qCecr05jH9f3dy8E84zuxSMXfgbyW2z6sP3SF7+p2V0JwXGjysZiVpka
	 /u3n50TBvsDfNbUaTV1evZ1E1Qs2xMvC2Slsd/wyEWyFOEtR4JYZDT7vbizxIZQvWU/ZH
	 pdITBCYzQXMEoE08ypRH0EhDm6WbjLlYpJHwHKEkVNSWPZlHHsI76hhWbyR53jE9jQoEO
	 H1CWsOIX5P8yRL0+KNxqdXz7T2Yx3FYi5QmgaZBEwyE/8baKpF6p3h2KzwV7cb4+6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TJkcMQxnwWc5E/biuza2TB8BDrQ1AAGjPeIEC5tvQQk=;
	b=Zako97nN0HHML71ydZ2Y3cBCPY2fQQ2fW5YhhaIN/sYkMnZfNJs7d47T0ZPpmdQBaf7N
	 LGqnRt9GOhEWRgTqYfyTP8YM8wn8bEQg7qgn6hR05YPkxvi6txKwua3sKAaCGJzmObLME
	 UdDQbUnH0AENB2Vtgc4jzlinNThECEQzu41ayoRb/VDlf5y+KpD7DiWFkzEhcGSGJJ1mt
	 6GI/4HkE2eXGZ1djqryUJzFWiayyvpqOCGVjDA5fe+naNTRndcyWlV/PnjBA5qwPamCSW
	 owpsanUrBZYW6k9GrzwkWY0Ou2mh11aAkkgup6MeKmbi75f09kPYL3jRbaMKQCx+UYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHwG1H+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D55606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHwG1H+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2708C1F0093B;
	Fri, 11 Dec 2026 04:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963746;
	bh=TJkcMQxnwWc5E/biuza2TB8BDrQ1AAGjPeIEC5tvQQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RHwG1H+N63Byxxwm0Sla8oGIaqvYRrnKcW5NJNanj/gyfcCqQ4k93ir97+bejvckN
	 ahLkWtj67Y4co3i/jviW+TAw+Lz2tPAo1nWyrd7BzvrDj9ca4uhjRQFtPnH+7i76hc
	 KFD340lCVHS8Jdt10ivvH3IWSlll77lYiz92pwEuLAtqwViil73H6Qw3ZeJuCKwOWI
	 d0Qer875kVibKJuIZVDnkuumyK+9QEBQBsE+1prqNg9sHzV3iY6Mmoz5omXU6qnCFn
	 KyCovZgAsZP9vidr5gne6Wya0PbxjTlitH4spAzRslJ5ECKyKTF2JWqWhC1S+uVAwL
	 rcn0CVf2hJrNg==
Message-ID: <sashiko-outbox-262577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add MPSS remoteproc node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
References: <20261211-msm8937-mpss-v1-1-bbacd589f4d2@proton.me>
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
Date: Fri, 11 Dec 2026 04:35:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: msm8937 mpss qdsp6 reg size excludes
  QDSP6SS_STRAP_ACC
- [Low] arm64: dts: qcom: msm8937 mpss uses deprecated MSM8937_VDD*
  power domains
--

commit 638595e23e85379b177f556b93891ea9d1b224c7
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: add MPSS remoteproc node

This commit adds the Modem Peripheral Subsystem (MPSS) remoteproc node,
its BAM-DMUX child, SMD edge, and the mpss_mem reserved-memory region to
msm8937.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..acc538e22aab1 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi

[ ... ]

> @@ -1436,6 +1449,71 @@ bam_dmux_dma: dma-controller@4044000 {
>  			status =3D "disabled";
>  		};
> =20
> +		mpss: remoteproc@4080000 {
> +			compatible =3D "qcom,msm8937-mss-pil";
> +			reg =3D <0x04080000 0x100>,
> +			      <0x04020000 0x040>;
> +			reg-names =3D "qdsp6", "rmb";

[Severity: Medium]
Is the 0x100 size for the qdsp6 reg region too small?

For qcom,msm8937-mss-pil (MSS_MSM8937), q6v5proc_reset() in
drivers/remoteproc/qcom_q6v5_mss.c writes 4 bytes at offset
QDSP6SS_STRAP_ACC (0x110) inside the qdsp6 mapping:

drivers/remoteproc/qcom_q6v5_mss.c:q6v5proc_reset() {
	...
	if (qproc->version =3D=3D MSS_MDM9607 ||
	    qproc->version =3D=3D MSS_MSM8917 ||
	    qproc->version =3D=3D MSS_MSM8937 ||
	    qproc->version =3D=3D MSS_MSM8940)
		writel(QDSP6SS_ACC_OVERRIDE_VAL_9607,
		       qproc->reg_base + QDSP6SS_STRAP_ACC);
	...
}

That writes 16 bytes past the end of the declared 0x100-byte resource,
so the qdsp6 reg size should cover at least through 0x114 (for example
0x200).

[ ... ]

> +			power-domains =3D <&rpmpd MSM8937_VDDCX>,
> +					<&rpmpd MSM8937_VDDMX>;
> +			power-domain-names =3D "cx", "mx";

[Severity: Low]
Should these use RPMPD_VDDCX and RPMPD_VDDMX instead of the deprecated
platform-specific MSM8937_VDDCX and MSM8937_VDDMX macros?

include/dt-bindings/power/qcom-rpmpd.h directs new users to the generic
RPMPD_* defines, and commit 16860aee5003 ("arm64: dts: qcom: switch to
RPMPD_* indices") already migrated the rest of msm8937.dtsi (including
the sibling wcnss remoteproc node) to RPMPD_VDDCX and RPMPD_VDDMX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-msm8937-mp=
ss-v1-1-bbacd589f4d2@proton.me?part=3D1
