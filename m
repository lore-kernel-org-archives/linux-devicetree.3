Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482450;
	b=Va/tiIJ/jBMlsTejtVX8+KsmsVKGVpRzINyYo6C1wg4TFUAnFZXhZ3Ut7p/A429BYCQF
	 NvjKWgvdfVxYiJ7kaO80v20E++B5eVwqSfdL3xelEH7rCCUGt35OU8UnXU3E3n70OSmhe
	 cNQI1ZL095toN0LbE6WlxCNXVWZ7NA2ReLE83AhQ26/usvCbRNGRqk6DPlzugSqpX5z00
	 +8c+Fan65MLwQBqfVPXSvAMBqfcU5ZiLh+g7rmFDF3CQ1XUhulzdPL8nK2DYGpNbIueNt
	 DKHWoZnOwwThghWznrpjEHsry5gzgr4z56IuMygNVMwntogCpFIHVl998l/GJ8OAohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YKcVZosgr1dLuQ5tVNtJSTsa5cMs2lagsv22jCO/aZc=;
	b=QQnGyHXbkWNTN+hEU+O16ADTp5Ipul50feViKAau2lwUTuZkmUpd8lF8aQvdqTTRyvnH
	 rWyjkvN1l/dU8OuhUDTyCCmOvE5rRB993Ogxr1e/uP5tLy4xm68q1rVfLTtdKH9oFlodm
	 ulzSE4rGhr9ykb4bY+Kbs8M26GlWnmG58InTA7IAjLUJ8Owz3CVDyBmUbtv0H1PwAjWSu
	 RXWsOnFbO8krnfimidkdunkGpmsQFfeFnmCRozGkoNeQ3pvspN2mnZxYKZQTJoAODvgfI
	 ltXu6kNlJl8Ly1Rum93akWSyBc4/BEiPg1oW+K/Upf2NNTmkYzT+ul3ufsWbUihHWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCu994B7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA39606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCu994B7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05C51F000D9;
	Mon, 28 Dec 2026 18:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482450;
	bh=YKcVZosgr1dLuQ5tVNtJSTsa5cMs2lagsv22jCO/aZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gCu994B7wWCSGF5AlUNqYQss5N4PqhVGZCaEFf0PKqty10QRBBML+B9uvIFNFrhOP
	 MQXTFjeS0/RAhMfvhbBbgHBGUadzX7hO2AvfRXHWbfRVdwprGbIJ9Kmw+KKNTBkfXO
	 /qE9uENxbJzBOh7T4vYmHGa+lIwgN8NahooAVxsuFSptWqI6gd2qJykftsfwT/3m5I
	 6ikeTJ76EX/kGfJSYz93Bntad+OkFRdUfrK6ZXqXrOQ+wOkSsgsTL+jlX3x0lT68Lu
	 Mn0LJg+aX+pZkax4fR4s/WUZyOb8ZDuWmFeRIBQU1MTEU2HZE3nNsujP3Svw+fFQ5Q
	 FiT4jugmwEzSw==
Message-ID: <sashiko-outbox-290711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR
 for ARCH_ZYNQMP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanna Kumar T S M" <ptsm@linux.microsoft.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228182006.1167802-2-ptsm@linux.microsoft.com>
References: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
 <20261228182006.1167802-2-ptsm@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 18:27:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: Kconfig: select on visible IRQCHIP_XILINX_SMMU_CSR locks
  out disabling
--

commit d8d5b88bfb2ab2f5447ffa58d53916640c08d56f
Author: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP

This commit selects IRQCHIP_XILINX_SMMU_CSR under ARCH_ZYNQMP so the Versal
NET SMMU CSR interrupt controller driver is enabled automatically.

> diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
> index 9d971965b5fb4..cefb425cc3216 100644
> --- a/arch/arm64/Kconfig.platforms
> +++ b/arch/arm64/Kconfig.platforms
> @@ -478,6 +478,7 @@ config ARCH_XGENE
> =20
>  config ARCH_ZYNQMP
>  	bool "Xilinx ZynqMP Family"
> +	select IRQCHIP_XILINX_SMMU_CSR

[Severity: Low]
Does selecting IRQCHIP_XILINX_SMMU_CSR here make its user-visible prompt
unchangeable?

In drivers/irqchip/Kconfig, IRQCHIP_XILINX_SMMU_CSR is a prompted bool
that depends on ARCH_ZYNQMP.  Selecting it locks it to y whenever
ARCH_ZYNQMP=3Dy, so it can never be turned off, and goes against the
Kconfig rule to use select only for non-visible symbols.

This also forces the Versal NET SMMUv3 CSR driver into all ARCH_ZYNQMP
kernels, including ZynqMP boards (which wire SMMUv2 directly to the GIC)
and builds without ARM_SMMU_V3.  Setting default ARCH_ZYNQMP in
drivers/irqchip/Kconfig, or using imply here, keeps it configurable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228182006.1167=
802-1-ptsm@linux.microsoft.com?part=3D1
