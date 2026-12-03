Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280192;
	b=sEp8DEzed1fDt6YkO3TQ4kosUPbwmSNbL79l1O+1W+hkhxLnjRtvvv0CbsoU4criAdyw
	 K7Uq9N0wUUwbQMV/wsfydGRHtnKu0VDwqLymNRIIeloOzHRw5N2Oo03j5E3QQrBmNQwZ1
	 +cVWg9jzHdyaYPUhYIezci8ZHvCPD56tq+YPv6hLJKV7fIBjn4ZX0UIfpxSr26lHaAMhG
	 BHwizGmxtvYxJUC+GUMiw89KxklMvKV8j8Tazi2v248f0UqxG4tkatLW5h2I+CxNgbEOh
	 cDXUPWNtpD45k+cpv/p4lNJDmOHiXkANF2q1ynItHiwLZApAzXMcYoLv+3mFbIzeoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WcyvY8i84RvC0BlBXR9ramZRiuW4gBtZSMaQrV6OvJQ=;
	b=l0PWuEStN51LVT5y4h0zKo9So0Rs7j6qLytYiXcCd1WiyJw9SoBeRC1BHAoJ0sKldFsJ
	 3kU5TBX9evcCm40FMPxFCqgGilz49c3R8b+5jNkR1C82eHcZ1I+Ql+7rSM+JkA4nxU+jT
	 z46rkznL7SdK+CWk6XFZGfjzdAY/GRH1yIZQTBsVqLj7K1Idpp7aLJAq01UgRPc6akspU
	 Kx6072u1JPUgL1l64BuwsdgH8JvMSgIEYwBXtb9kZFQ6NHre2YXPKeWnxMbjhG1YQMvS1
	 +BYybnO5lo6HKXvgMWgThujXBwH78JsDD9Ouj1T92drCXnTOjWtvVk9Da044HRxWE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+camNGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92849606A33C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+camNGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159ED1F00896;
	Thu,  3 Dec 2026 06:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280192;
	bh=WcyvY8i84RvC0BlBXR9ramZRiuW4gBtZSMaQrV6OvJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+camNGnpSFz0SXasApI/b+AoqKPYe8tMeKEnAKCfq7k3jVPqpmgAPqqTTlckWcOP
	 4RcUnXqagsTSuEgZ2e5WfNjrVQeunIfl976ZhHptG6EU+aQtfUIKg0tuQRf9hy12pt
	 qKgfANA/96mge+vf5jn3sfe/KBga7xTRPX32fc9WkMa4eOrP7artJXZVJC46+pC9fx
	 oGNHE86YjmitHUh9zYLgdDotAqLskSVVgDRjO+BvVDiBFK2cgjSGN8XxeyCIoXGQYR
	 L2xZq85gdTKn+tBdHD/eC6GvNMQ8q/yaACheE0x5HSUV5z0D8yzkbkFsRQvrR6X/eg
	 VXm6rUG/Es8OA==
Message-ID: <sashiko-outbox-247244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: ipq9650: add reset to SDHC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kathiravan Thirumoorthy" <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-ipq_sdhc_reset-v1-4-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
 <20261203-ipq_sdhc_reset-v1-4-eaf221188ac8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:43:11 +0000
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
- [Low] arm64: dts: qcom: missing Fixes trailer for IPQ9650 SDHC reset
  fix
--

commit caff921ec8727b73a635d64eca3291a921120f9f
Author: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

> arm64: dts: qcom: ipq9650: add reset to SDHC
>
> Add the reset to the SDHCI controller node, so the controller can be
> reset to avoid timeout issues caused by the configuration left behind
> by the bootloader.
>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualc=
omm.com>

[Severity: Low]
This looks like a bug fix for SDHC timeout issues on IPQ9650, where the
sdhc node was added without the GCC_SDCC_BCR reset.  Should this include:

  Fixes: 8cef25a0044d ("arm64: dts: qcom: add IPQ9650 SoC and rdp488 board =
support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-ipq_sdhc_r=
eset-v1-0-eaf221188ac8@oss.qualcomm.com?part=3D4
