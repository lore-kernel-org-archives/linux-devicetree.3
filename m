Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375498;
	b=TJcyCwf1GD+BHJS87CZBoMapyuV7aDNPNdQjbn/Zy8FRCNNrIDXVjCAmEdx4Cnjx6AIW
	 EFtf0712+YlNZkRuZKIDjx/Q0PbqpNDNSHnc5dwGWZLgDKJUqgvKw+GyMM40CvC8K/nMo
	 PI5JiWYcr5cEqi6bBo8Y7Nk1ukX5bF6hgH+5H2AAwCccNLH1KeWesjb3MI0shQECmKVxt
	 BQSgVk2Qmzd9oHLUgbSFrtMWUH1ieK5HCSviOKnOnSHx8/x+MiseT/xqMtEeaYskIJUOd
	 4KKDx4ybsqqz/9s8qk6cHDoai7xQ9FW3Q7h58uO8UD0M8cXYEEx1HiXPsIyWf0dPvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tgHRWgP9IdmKOrxi9sLknOhS/K+rBICVdKVLatVvHj0=;
	b=YUZEnI0i7qQciPy/TKkaSMpcSrhSaNCf+LPsrYvaPg2D2B4mXCvcgn0/Q6yIPjzRx0Xe
	 4WF2AL2RtJeg3JWA4blrlRKP4DnI07ISuKfGlOuPYgpx8MO7cFNc9+S5alN0HJZRgM2fJ
	 AC8PfLyboW3jZI7EnAnvlx03B7OxdNZ5KxUPlZ/uuRhs1AcphmNzu3xO3vBr2vNs8gWT0
	 R1CtrMjikZpstq/FHeEwGRlcgjzYD15nxc5KPlQR8u6wXnWQxeD4aSVAHtNs0bpECyvfJ
	 ak8u6WQ4Kqm/hcRpuIUx5kfVdT6uSnw8BbL2ctgAPcsDHlRq+UkKO1LhJS3NuhiAv6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI5VsrUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B04606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI5VsrUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D151F01565;
	Tue, 15 Dec 2026 22:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375498;
	bh=tgHRWgP9IdmKOrxi9sLknOhS/K+rBICVdKVLatVvHj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EI5VsrUNdicILanP91wRiIV8nxJTu/fTnPbmcLPPjxBcIYlMXMKo6PXV4OhM8b0Yj
	 kwL/NeEzOpHojVCsKnUjdoZnTq4k+XfwhpDFHGKSUooH5ZiDFhXMDxJSoQwGjzUULT
	 qZ6R1IpLRgkGGetBYLq0KZzAUGk+GtlUVUChF3GQdHnt9jtC1ijV6Z5OhCHrspa3jb
	 m0mEQLQbb91SbakjoW7IMEYnrrx82X1626vpM40hRCX7RFL/upXLF7kmoKLylXU8Ni
	 JSIafoXmcLwj8m7Zlb/wVADAXAlZlfFO5CIeUca466rDta3zOy7HSYD/vpWndzcS94
	 I2J/GQ3AJlMvQ==
Message-ID: <sashiko-outbox-271556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215224738.191955-4-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
 <20261215224738.191955-4-wafgo01@gmail.com>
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
Date: Tue, 15 Dec 2026 22:58:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: broadcom: missing nand-on-flash-bbt in RT-AX56U
  nandcs node
--

commit 84c86382cdba55ed922e4d28fd1464f1ee58fe8d
Author: Wadim Mueller <wafgo01@gmail.com>

ARM: dts: broadcom: Add ASUS RT-AX56U

This commit adds the devicetree source for the ASUS RT-AX56U router based on
the Broadcom BCM6755 SoC and adds it to the Broadcom ARM Makefile.

> diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/=
arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> new file mode 100644
> index 0000000000000..329b79bbcb1ce
> --- /dev/null
> +++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> @@ -0,0 +1,150 @@

[ ... ]

> +&nandcs {
> +	brcm,nand-ecc-use-strap;
> +
> +	/* stock layout */
> +	partitions {

[Severity: Medium]
Should &nandcs set nand-on-flash-bbt?

Without nand-on-flash-bbt, nand_dt_init() leaves NAND_BBT_USE_FLASH unset
and brcmnand_attach_chip() skips NAND_BBT_NO_OOB.  nand_create_bbt() then
falls back to scanning OOB bad-block markers into RAM on every boot instead
of reading CFE's on-flash bad block table.

This causes Linux to ignore worn blocks recorded only in the on-flash BBT,
risking reads from bad blocks, and would desynchronize bad-block tracking
from CFE if partitions are later made writable.

Every other BCMBCA board DTS enabling nandcs (including bcm947622.dts) sets
nand-on-flash-bbt, and this partition table leaves the final 1 MiB of the
256 MiB NAND unpartitioned for it.  If stock CFE uses an incompatible BBT
layout, a short comment here would clarify why it is omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215224738.1919=
55-1-wafgo01@gmail.com?part=3D3
