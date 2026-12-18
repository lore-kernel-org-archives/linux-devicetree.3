Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594998;
	b=OchccBWelzYaFtymgKUZMSJgY1E7KtcjbnqwI847C3YJiabMDaxezIrauCjSZqAyM/3D
	 3HABp39O5S3UbbRYmM0MGGreg8JJ1hWRtDQxgB0u4NQoE4zjUr8i8Xjf1aKNB1RIPOq5C
	 XPqSnFq1ZEmkiJvTkiMsBsGBaM49Ha1curMV3o4IjwJXpoj5HHT8IcegFB/uWGC7tQS6/
	 mzJ9+TKg4RZmWkSYKmzRMMr+BQDDFxo/Am9Puy7JjoqUfmc7TXlIhh+T/9rYk5dC7gagl
	 Fq2UJ08+Tk06Z2Kfd9Lk84KpTB/EiPMqhhsBNC+yV1Vof1f/VdFou/xMEQJEy8GlgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594998;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=PGPUaynZ8tXZAbzgcpfYJHyrSGUIMDcYnvz/U7v4iHc=;
	b=Stq7b7gQ/ttZnyGUz3rbBndEA3xT3fjW8PFPCH9riS76NRevdhaw1LyLOZAqeq6pdhi/
	 +/L+lLJqRBzqrh6vgP5i8++UI2wcsOx7Na34cgqNCaBdzPyAmTh0L8UStPdHAaZfUgcwd
	 1sFy8/Zf/S2zpc1e0OiIsuzzcNSKgkq4ktW0F2+8FmHxG1fX6bPQ8aPJOKe4wDSQnaCa9
	 0ozZyAbAmUD+5xhsEmfYQomDgVturC5FXav+Bo3stem04o+cDtNX65x3UiHTkWmbd32zy
	 LaaDHWQUwxwN5wm8eOHzzH5BTYnQP3nKtWp/NxAL+3DvijJGiQ2scAqMwmIuaWz/kSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="rTcz628/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6483B606A6B0
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6483B606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rTcz628/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EAD731476
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:56:33 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 67D803F632
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797594996; bh=iHwDJLuGl4HwkHgZP11qhSigAcEIKSqTTZuUCBPbwCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rTcz628/8LKIbrpV2bc2C2C9G0V3BJu+yr72Q3d+NDKEcg36mQ87ddxT6KVJOQ59q
	 bcLC5mJwbz/cvT9WFwJALYylKpGR2VSU1ocSEnRKlS1yQg9QEH92zZIMuKRkJpFTOh
	 G/DMUbzBe3c0ojq1vsGVgPvaZ/omb11vDQ3VL9eg=
Date: Fri, 18 Dec 2026 11:56:17 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v6 3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
Message-ID: <ayUfYWPJV0vq85YX@e142607>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-4-cunyuan.liu@cixtech.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218113245.3008548-4-cunyuan.liu@cixtech.com>

On Fri, Dec 18, 2026 at 07:32:43PM +0800, Cunyuan Liu wrote:
> Describe the Mali CSF GPU on CIX Sky1. It uses core and stacks clocks,
> an external reset and a GPU power domain.
> 
> Add the compatible string, resource requirements and an example.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
>  1 file changed, 51 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b..a93acc6d91ec 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> @@ -18,6 +18,7 @@ properties:
>      oneOf:
>        - items:
>            - enum:
> +              - cix,sky1-mali
>                - mediatek,mt8196-mali
>                - nxp,imx95-mali            # G310
>                - rockchip,rk3588-mali
> @@ -51,6 +52,9 @@ properties:
>            - stacks
>        - const: stacks
>  
> +  resets:
> +    maxItems: 1
> +
>    nvmem-cells:
>      items:
>        - description: bitmask of functional shader cores
> @@ -146,6 +150,34 @@ allOf:
>          - nvmem-cells
>          - nvmem-cell-names
>          - power-domains
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: cix,sky1-mali
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 2
> +          maxItems: 2
> +        clock-names:
> +          items:
> +            - const: core
> +            - const: stacks
> +        power-domains:
> +          maxItems: 1
> +        power-domain-names: false
> +        mali-supply: false
> +        sram-supply: false
> +        nvmem-cells: false
> +        nvmem-cell-names: false
> +      required:
> +        - clock-names
> +        - resets
> +        - power-domains
> +    else:
> +      properties:
> +        resets: false
>  
>  examples:
>    - |
> @@ -196,4 +228,23 @@ examples:
>          power-domains = <&gpufreq>;
>      };
>  
> +  - |
> +    #include <dt-bindings/clock/cix,sky1.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cix,sky1-s5-system-control.h>
> +
> +    gpu@15010000 {
> +        compatible = "cix,sky1-mali", "arm,mali-valhall-csf";
> +        reg = <0x15010000 0x480000>;
> +        interrupts = <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "job", "mmu", "gpu";
> +        clocks = <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
> +                 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
> +        clock-names = "core", "stacks";
> +        resets = <&s5_syscon SKY1_GPU_RESET_N>;
> +        power-domains = <&smc_devpd 21>;
> +    };
> +
>  ...
> -- 
> 2.53.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
