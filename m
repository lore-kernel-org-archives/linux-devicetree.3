Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060287;
	b=zxcg1WWSdPdzLHlchGDVdbSqUjjYdJMm9ouPEFdPTgHhGqScu7MvE6kyvZq8+Sf9RHOR
	 w/ZzhCewXGMelRK0fC8lJ2VgVQr4Pih5AI+FmuIwuhUbCH+niujPwXQLlSEMAgKnnG34J
	 SDkFo78jJWnq0YNcEE/mh2V76JdAsPExJ83lFyHpYXKAqLiijPeAoA+j7NhDhwgGgMn/I
	 SX33/X5FfG8o0/NnQa5dfaFhq6cy7IaRmITH2uK06Q5cxLHU7qr2c8aMrtqf/ptOHqpe6
	 iSMlICMYYH6L+cY1to+FSRoqynqKUHPHgp9g9iMXhiSRBVbgtJ8CUkOix1zxpmy8UFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xy/27dfyuHLAo3nhv7FcyY4KGMSkQsz4q9uXu4kHG0=;
	b=sUgyQbUX2xPJtb7IvFq12wbF7C79r/lxxdgv8jt7NjMtjscj2NCm5QB+JulLuNB1zZFW
	 JGmoYIFGlyRRJTWxkWLFwx6jdktjEj01gRDM1OPyiYfR6yykLD5b41wTdg7vHaidBWpaW
	 4dZ74rvrbt5K1wUbQrxS2ofZKxKtLQAYluUa1TgiBAU7kYf7NcXAmd3B9Sid264ozeiXO
	 eP5/WpwvK/09AaS6kJZQKQ+kPTz2A/KYZaS87TMRnySrryLvQy82xF5M4ohxTaqHNvIas
	 gvHtr+LF4HI9FzcdPRmOrEwVJrQfp3zHWvWi+ZxguTYbfkRc8Djf69/68RHABgcPUKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht0aGTxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD3F606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht0aGTxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945AA1F00936;
	Sat, 12 Dec 2026 07:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797060286;
	bh=8xy/27dfyuHLAo3nhv7FcyY4KGMSkQsz4q9uXu4kHG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ht0aGTxssZWENbNPKuH/KbTZhypAJ0OdUe/drC7A+COOLiKQ4bsZGKdOcPGpOR0qX
	 ie2iydCLnFo1abmkUyeS3MPINaRLIjD05XL49JHegQxgczGeTOt5Szk/OePDNYqshY
	 AVp3el62DETtIOc3gaLS5Kia0xI+loYu+L6B1GqZGnxjW7iT5FvuNjKs6HWx6nyae8
	 cu06ocMlFJ4piBLMyibxi5xnCJKJU81QL4KP/GSLi5Vx8z2dauYATdnIaDJiscNXDM
	 mKawfKPAptX2blBjeaCws55z6ZyXdhthbhAXVKKG4ek0j4/nGX+O3i8qv52X9uEwjv
	 KDNpuErO2wroA==
Message-ID: <sashiko-outbox-265164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: Add MPSS remoteproc node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
References: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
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
Date: Sat, 12 Dec 2026 07:24:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8937 qdsp6 reg size 0x100 excludes
  QDSP6SS_STRAP_ACC
--

commit 670258d76066b47646d82911465cdba9a11b7d71
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: msm8937: Add MPSS remoteproc node

This commit adds the MPSS remoteproc node along with its BAM-DMUX child,
SMD edge, and reserved-memory placeholder to msm8937.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/=
qcom/msm8937.dtsi
> index 7de6447de48fe..ba977b0b29b42 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi

[ ... ]

> @@ -1436,6 +1449,82 @@ bam_dmux_dma: dma-controller@4044000 {
>  			status =3D "disabled";
>  		};
> =20
> +		mpss: remoteproc@4080000 {
> +			compatible =3D "qcom,msm8937-mss-pil";
> +			reg =3D <0x04080000 0x100>,
> +			      <0x04020000 0x040>;
> +			reg-names =3D "qdsp6",
> +				    "rmb";

[Severity: Medium]
Is the 0x100 size for the qdsp6 reg region too small for QDSP6SS_STRAP_ACC?

In q6v5proc_reset(), qcom_q6v5_mss unconditionally writes 4 bytes to
QDSP6SS_STRAP_ACC (offset 0x110 from qproc->reg_base) on every modem reset
for qcom,msm8937-mss-pil.

That writes past the declared 0x100-byte resource and leaves
0x04080100..0x04080113 unreserved in /proc/iomem, even though Linux ioremap=
()
page rounding hides an immediate fault.  Enlarging the qdsp6 reg length to
cover at least 0x114 bytes would match the registers accessed by the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-msm8937-mp=
ss-v2-1-f9bff8b76f5f@proton.me?part=3D1
