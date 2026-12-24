Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110086;
	b=Dt1iEM/SpGzYWJ4HD6kdIGSk1gD4hr6dz2ty29g4ogutCoOT2vC7hpAyOmcjZRWuXh4B
	 oB4VvPRdas6NDOo9+seo6sc0H5uSZeH+s2d3cq6tcofogXxcIlysxLXNwRqrvbddhQIPM
	 D94v9wtj0ZdQZFMYRM5vt3mg3OC5eVM6luFJVcF/SUf5cGNgedHhqoiOIHk0tCYu2OHq3
	 VKIp52i06OCbimNCeReQ4Xpi86g2GvX6hjbXxbsuntZgpjZl0tUekeR+FrCxmzHkHSHNB
	 4zP6PbY+e+23gsF/hD/lHD4F80yvPMwlKMylhIg/ThMdckNp28zEq+ZnKmYIivPCe+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110086;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/pwHFAXRcMVh6VwoARl6EWu77aw2ncjrUswBx+VXF4g=;
	b=ItJTqC7WomDSSCEOlXrMI6k8fSHpDNGtELjRpnmQo695xe7/O1h7h6e/dn7DWNzupG9n
	 ZDZLSa0BUO99MgZCvUYiyIvsP/zJ08t/CjdsMkPcuAKyoL2b5SNxo8RK7Z7PHF5mA7lcJ
	 n4yteYZ/EDnbIlD3c05usS5wD9m1W9QvZcZGBUCEU/DgpCqDdpTSKV6NzCSZCu9kZ3Tv7
	 j+IVWA6P8IxkgvjPL4Mx3gTwOApPErtVlYqqkSgLANN5ZVumFGCpO+W8T49ssyFVk0lHQ
	 lR8vuHQm6BxXbRp2pweMC7U1y2dstNODlHnSPidTkaS02ls3TyAQF1UofC/YsrDaWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzQXjjqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF6F606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzQXjjqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56391F000DB;
	Thu, 24 Dec 2026 11:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110086;
	bh=/pwHFAXRcMVh6VwoARl6EWu77aw2ncjrUswBx+VXF4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SzQXjjqqb1voVUCefr/vioZO3Y8/1mTuW2Gij+Nq2aNcVU4Y8KWr8YWBKF5cWZGNo
	 huQPFY6+kH3mH2jNsytocwZd5eArF5kTZ2sG7IW2KJ69J3l+RIWMJTWoaoWAvK7Uri
	 Xt7hj+gViWVr+bOSSrMjgyPFeeT4bicyiUhveT0ahCF05gzmUvxjV9goKLTLwnq6GU
	 e2O5q7V/o8cskPlMK8TeuaSYU/d1Ro07gXcULXNeTzDU4p1gzTPWWy7+YF0mdoSTbI
	 y02Nq34AXppRRMF2bL7RnbW/fbbVqbzUY5emldYCMpPRp1DcA+lpK6GFWJBrAL0Hf9
	 olgJCrXD46yZA==
Date: Thu, 24 Dec 2026 12:01:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF
 and UMS
Message-ID: <20261224-sly-chowchow-of-glamour-3bc344@quoll>
References: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>

On Thu, Dec 24, 2026 at 01:27:58AM +0800, Ruiqi Liu wrote:
> Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
> General Register File syscon, which hosts the persistent boot-mode
> scratch register (PMU0_GRF_OS_REG0 at offset 0x80) used across warm
> reboots by the BootROM and U-Boot.
> 
> Also add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to
> include/dt-bindings/soc/rockchip,boot-mode.h and allow "mode-ums" in
> grf.yaml's reboot-mode patternProperties.  Upstream U-Boot already
> defines BOOT_UMS with the same value in
> arch/arm/include/asm/arch-rockchip/boot_mode.h and handles it in
> arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage recovery
> mode on "reboot ums".
> 
> Testing:
> - Verified with "make ARCH=arm64 DT_SCHEMA_FILES=soc/rockchip/grf.yaml
>   dt_binding_check" (0 errors, 0 warnings).
> - Verified with "make ARCH=arm64 W=1 CHECK_DTBS=y" and explicit
>   "dt-validate -m" on rk3588-coolpi-cm5-genbook.dtb and
>   rk3588-coolpi-cm5-evb.dtb together with patch 2/2 (0 new warnings).
> 
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Research, binding/header drafting, and static schema validation:
>   Antigravity CLI.
> - Independent cross-vendor audit: completed via OpenAI Codex
>   (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).
> 
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
>  Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 4 +++-
>  include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)

And this is 1/2, so where is the rest?

Best regards,
Krzysztof

