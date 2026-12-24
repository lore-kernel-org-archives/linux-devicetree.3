Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110072;
	b=bbGqSdaxDkP1cBV8Mz+F0vGmGFGirmwDkEwkNZ+vkdwa3qb8MMZjoYw5aieZ1JL1Z/xt
	 sRA7GZVQsbKkVGol2IMFgkWsdxMZ8kFiCvTv78EZVvvc+7qj7whcM8BN0VxjDRPfFlBAU
	 mvBMqdyNEroz5HSchhLjo6JEaY4ZEJZXBf0y3IBYNKpvZCTdtPYpG8aGJRJ3zxKq1yjBA
	 moaz4dLjp7HIzfg2rpkRX0RWGIZPVc+e3yVR7AxXD+lumop1KhqfONcpRpKtpzNEg6ocy
	 UV75aduQ7gE2n0grShUgqBYzMaOhkqOQ0d7j9VIjoAkffbPgVkqCh6XRSwMblunF6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110072;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zgGIOEfZjzXBSIIjV4fJD1b5VWTgA+Y8d7Bo21DONYE=;
	b=ljXN6JukWcEOA5+V2rCxf7uMw2Jt34THI139LuyySW5CdxjFt/RJhbdntW43PRebzDo3
	 06/o+BgF83PReKkzvWcURLUw6dHnOaC4Ap9dO4UdWhHfo7nASALtwfBxphUx2bkrVxUO0
	 MWsOWx8d19h21r+SeekS66TwZ0XNX4fcI6vB2YInt+exm8Shgy+RWlQybbTvimhI7sUb5
	 yftl0/kJC8Isi/khWmMKk4ibmKF4aW6g29lLn3JjSVXI+PVvKC3HZNG9dkjRIUBPS/Wj8
	 0RMiBK5c2XHK6eFKWrPACIUUgmufiO+LzA71rIwpvXp6CIVAHo0SPGOfbNcyop/P/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAr3MGMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E1B606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAr3MGMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46DD81F000DD;
	Thu, 24 Dec 2026 11:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110072;
	bh=zgGIOEfZjzXBSIIjV4fJD1b5VWTgA+Y8d7Bo21DONYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAr3MGMpZ8iqALyptrhCnC/CVpnkoWyNpDBUuktkWQ+8j+sT83dnOYykqhGsyCwV0
	 5O6ikjkiUyMwW8eJqsAjClGSWHQ2V05Mffvm1jq+PwWYzzON7TL8Hv5HIMupQ4vD00
	 U+a+r4PT6sdhdBTf00r+4bsPp1Omv+6c5Ba6lNSe0HoK7pyxsGNsj0/NysPWuZGw4v
	 Rv+VL/Dc1wywpOveEjELy8iIs/g58x9HvDjOhCA/pmdY7bREHnIpSnqfl9FwoknzEz
	 uKZIEmHojsAF3dq6WCM/3JoAwwnH/fFE4WSexf9qCdqBAVXF/k/YRjQPUA6Gv9OWhr
	 2K/AcxNiJbHrg==
Date: Thu, 24 Dec 2026 12:01:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF
 and UMS
Message-ID: <20261224-spiritual-turquoise-dolphin-f8155b@quoll>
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

Please read other commits first, before inventing such stuff. This is
never part of commit msg.

> 
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Research, binding/header drafting, and static schema validation:
>   Antigravity CLI.
> - Independent cross-vendor audit: completed via OpenAI Codex
>   (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Neither this.

> 
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
>  Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 4 +++-
>  include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
> index e94c83d7c138..b781f8a7189f 100644
> --- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
> +++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
> @@ -99,6 +99,7 @@ properties:
>                - rockchip,rk3576-ioc-grf
>                - rockchip,rk3576-pmu0-grf
>                - rockchip,rk3576-usb2phy-grf
> +              - rockchip,rk3588-pmu0-grf
>                - rockchip,rk3588-usb2phy-grf
>                - rockchip,rv1103b-pmu-grf
>                - rockchip,rv1108-grf
> @@ -234,6 +235,7 @@ allOf:
>                - rockchip,rk3036-grf
>                - rockchip,rk3308-grf
>                - rockchip,rk3368-pmugrf
> +              - rockchip,rk3588-pmu0-grf
>                - rockchip,rv1103b-pmu-grf
>  
>      then:
> @@ -246,7 +248,7 @@ allOf:
>            patternProperties:
>              # Negative look-ahead to disallow unsupported modes. The '$' has to be
>              # part of lookahead group to work, instead of trailing outside of ().
> -            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$))": false
> +            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$|ums$))": false
>  
>    - if:
>        properties:
> diff --git a/include/dt-bindings/soc/rockchip,boot-mode.h b/include/dt-bindings/soc/rockchip,boot-mode.h
> index 4b0914c0989d..6d4f55613474 100644
> --- a/include/dt-bindings/soc/rockchip,boot-mode.h
> +++ b/include/dt-bindings/soc/rockchip,boot-mode.h
> @@ -12,5 +12,7 @@
>  #define BOOT_RECOVERY		(REBOOT_FLAG + 3)
>   /* enter fastboot mode */
>  #define BOOT_FASTBOOT		(REBOOT_FLAG + 9)
> +/* enter usb mass storage mode */
> +#define BOOT_UMS		(REBOOT_FLAG + 12)

REBOOT_FLAG + 10? Upstream u-boot uses upstream bindings.

Best regards,
Krzysztof

