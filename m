Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305956;
	b=y78EU0RsQcq0sKc4HldxxIfiMpz4F8cyc2nvdkoxaACc1GLYM1SPHctl+5somchXEE/l
	 LE2lcOTUJL46nclJtfXcxlm15FydgCrkGlBhLEio1UH6KBS5d/Ho8RH8+2Vtknef9vInh
	 L8cjp10uSkcUlJ+N9s0X0Mgp3C3sSbhEtbXcv3cWaXSpUNU3WHANCj8WtWgK7/Ui/7Kck
	 fukkVSqaCtBNuxVXa9aSfBNGgqoauox3z4doFxGBtzsIlK7tgg+LhOXwyaIj3pGo2xUlk
	 +eO1qSGb9HRPndK5Ef5XuY37dYC0KvWN1mZRn7NTnjPI7jYYKHnE9EYqlt7oR0oUDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
	b=1R80xQNg0LU0Y6EyPLLTOwPYiSQcoitpngxKztQjtbEt7YVKFrw7FSQaGxFmQ5HxT17l
	 esBt55xJyA4H6i1vNiylwrIIxoGeOBxdlwXYmNpt/NixngPTkoXKGk7hu0D4KCfbFCfDg
	 4l2cbHtWyKaGHukMSL7Lw7pNfDkZSpvpEJZ1RVjQQHw7pNY/TeP/bz0Lxhproy7qaZu9N
	 F0M1c33Q3qupradS7+qhRiEbwp452qq4+M+qkCl0SV0n8l88IIIgnHqOgpyFJG4BngEOH
	 lYU3BZiReRO+j43LHibVqrLRNu7A7MdRSy4g3jkl155dQV3yGEd7y35sDg8OzxvPkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e96t3GJi;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A9E606A695
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A9E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e96t3GJi
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso76855945e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305954; x=1796910754; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
        b=e96t3GJidlLWzCv5/D/VACu29VGi41VhZyJo89fyMEXgREhBO2YZlXfxEHxWWfpB4k
         1y2kyYg3zbRAoOpnkqNzPkKHKmKU5JU4Gnrdlgb+lIu84JJWAIjsXytEgLKDoQQLU2d3
         gMG95Px7T34VtXarTMSIv0J5b2SmJAe2Sp+ujUAcDwlKToZFOpFD1l5Ptb9VatGTaLnz
         4Tci/geSuMnMCGlBHOXu5cW5MPrR/kxhVNJqVDFmaMUgmRK1loAcm/ud06Me/1GAln01
         NuozbV0liiF87oGJWqpefExWU0ncqsAxFjCOx+vxX/o/MXduPrmHo24n1IEOAONoPtz9
         IC1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305954; x=1796910754;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
        b=ZkJo11g3Xhrl7iPJz2SwoV4InSbIIWi6nqS6Nd/Hn+5jKtSrvUtjOuyl+wcWW3wSWc
         DajserjK129tMAv3GPMsP4bokfWJIx89HOOL2a2soxdAmNWdb5hE8ukmL1RzsJXJZulh
         x4lUCLy4Wjh5g0vvWxUhlRnv82G0CpRD7xSyU0e2PPM0/p94+qd/LUWh8kmsNO0GX5HH
         g+OVW2cg6MCIncCx2sbNrwX0OdBFp93gu04uHArILSgqegV8GXEItSEtkG4bx0LbWVag
         xxek2UEOuN6t4FwEVMSKQiJwduB+9rsl37Z50QmU1Q8lUb7VCHbKGivuECddOYRsYGrU
         vl5A==
X-Forwarded-Encrypted: i=1; AL+hErE+zksIJVuS2V38ZumL2LaOixavAAz2fGKP8wy+IPVycM5CbOO6RKsROejf7Zogu9Jq3Ff99fnrWCa2@vger.kernel.org
X-Gm-Message-State: APuU4Z9e7NYEGYUmoonKkolXAMBGE8a3Cnqy+n14hcw3ICsLP6datk7a
	15c5PNnA6hqjsfpwc2AAX3GznHLtwpsaPUvs0iZERNPUUjdifPoDSr9+2f1LEF8XdtU=
X-Gm-Gg: AZFdTZfL8htlfaHaQ1JpVBz9RiuELzMPoVzu+tH79rkuFxkVeY5tl04t70mIZySLvIm
	FKkYDcjhwDqlgg+gTYqrOIdm6d2x12X2uYsAVJNlpSpZr2oghWRrsEOAhq6UmR+SwIsuESWfi+s
	rE17XqdGMbt98JIJbmZQl9PrpZwjS20eM6dsHt5Q2zWceCWaKZSP9tx6b6e8ttTWLvEPBFVczmg
	NvNffBaSeg5h/zX9jxWQ5OurAVZ/1UValyKG6eRSH1tyEg7YX7Sk0ZuVy9p+Cauv6TL19SDlDX8
	w2Uj0WG6aC7CDTQ6hx+VFjsTgpOuTczBSmlz02P9AUBluFqYcOB61aN9nTrwvt/UfI7rF8x+O9c
	1f5WjbugZin3QIQ+WoBN+e17hJDtMevxd91yklup3lD0baICBmEqBogsKdcvsbDWS4jaxLnkmyi
	vhot6QchweTW7JYjFM7I5ST9UZk3mtAXG42GZGHtQPOtzb+9OMVxYtV1Cz7qdz4h/BesLskpaat
	0eX1RqNPChBpxI4l1znkNe+HgxTtDsDVXBveWrxgofXmEIzaltRzEx9woDAZHUrpraxy+9yQa4w
	9vzLJ3Hy3l3R5eU/esxukGOxw6HbKxEsOG2n2xc0qgp2wRdT
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bba5e19362mr413141285e9.33.1796305954356;
        Thu, 03 Dec 2026 05:52:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c77sm84047065e9.2.2026.12.03.05.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-2-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.13646328260055227206.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7027; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QkabBnUNjbWUcyoXoLnAaQQojDgABLRKKxPLmTLzP04=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfLxBvlzjlzQ/hfluHx5wo1bFVGypfHbPU7mW5+rs
 +m691yso5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABPJF2X4p2F96sfiB8fmM8Sr
 c/x7XvNEsIAhKHzXkXvTHOexKiSf+MDwVyIqlCXgqU5qgjtnRMyh2zeE/5eLSxrr9CcXPumtULv
 MCgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Define the binding for the clock and reset controller present in the
> Toshiba TC9564 SoC.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v4: - Reset IDs are now defined in a separate header file
>     - Clock and reset ID symbols now have a "TC9564_" prefix.
>     - A missing space in a guard #endif has been added
> 
>  .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>  MAINTAINERS                                   | 15 ++++
>  include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>  include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>  4 files changed, 139 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>  create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>  create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>
> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> new file mode 100644
> index 000000000000..0f55d18c6119
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 Clock and Reset Controllers
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Alex Elder <elder@kernel.org>
> +  - Daniel Thompson <danielt@kernel.org>
> +
> +description:
> +  The Toshiba TC9564 is an SoC accessed by a host system through the
> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
> +  an embedded PCIe endpoint that provides access to various peripherals
> +  within the SoC via its BARs.  These peripherals include a simple
> +  controller to gate internal clocks, and a reset controller.
> +
> +  The TC9564 chip has a single input clock.  Internally that clock is
> +  multiplied by a PLL, and the PLL signal is divided internally into
> +  a set of fixed rate, always-on clocks.
> +
> +  The clock controller exposes a set of simple gated clocks, which are
> +  controlled by two registers.  Each is derived from one of the internal
> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
> +  the chip, but support for enabling and disabling only a subset of them
> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
> +  to make it clear that they should never be disabled.
> +
> +  The reset controller uses two other registers to control a set of 13
> +  resets that can be asserted or deasserted.  Here too, only a subset
> +  of the resets can currently be managed, and the I2C and PCIE resets
> +  are treated as critical.
> +
> +  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
> +  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: toshiba,tc9564-clock
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - "#clock-cells"
> +  - "#reset-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    clock-controller@1004 {
> +        compatible = "toshiba,tc9564-clock";
> +        reg = <0x1004 0x10>;
> +        clocks = <&tc9564_xo_board>;
> +        #clock-cells = <1>;
> +        #reset-cells = <1>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..ed55ac25ac4c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
>  F:	drivers/media/i2c/tc358743*
>  F:	include/media/i2c/tc358743.h
>  
> +TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Alex Elder <elder@kernel.org>
> +M:	Daniel Thompson <danielt@kernel.org>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	include/dt-bindings/clock/toshiba,tc9564.h
> +
>  TOSHIBA TC9564 PCI DRIVER
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
> @@ -28339,6 +28347,13 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
>  F:	drivers/misc/tc9564-pci.c
>  
> +TOSHIBA TC9564 RESET CONTROLLER DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Alex Elder <elder@kernel.org>
> +M:	Daniel Thompson <danielt@kernel.org>
> +S:	Maintained
> +F:	include/dt-bindings/reset/toshiba,tc9564.h
> +
>  TOSHIBA WMI HOTKEYS DRIVER
>  M:	Azael Avalos <coproscefalo@gmail.com>
>  L:	platform-driver-x86@vger.kernel.org
> diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
> new file mode 100644
> index 000000000000..540fef71016b
> --- /dev/null
> +++ b/include/dt-bindings/clock/toshiba,tc9564.h
> @@ -0,0 +1,26 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#ifndef __CLOCK_TOSHIBA_TC9564_H__
> +#define __CLOCK_TOSHIBA_TC9564_H__
> +
> +/* Clock IDs */
> +
> +#define TC9564_CLK_I2C		0	/* critical */
> +#define TC9564_CLK_PCIE		1	/* critical */

"critical" is a Linux driver policy (CLK_IS_CRITICAL), not part of the
ID ABI. Drop the comments from the header; the driver is the place that
documents it.

> +#define TC9564_CLK_MSIGEN	2
> +
> +#define TC9564_CLK_MAC0_TX	3
> +#define TC9564_CLK_MAC0_RX	4
> +#define TC9564_CLK_MAC0_125M	5
> +#define TC9564_CLK_MAC0_ALL	6
> +
> +#define TC9564_CLK_MAC1_TX	7
> +#define TC9564_CLK_MAC1_RX	8
> +#define TC9564_CLK_MAC1_125M	9
> +#define TC9564_CLK_MAC1_ALL	10
> +
> +#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
> diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
> new file mode 100644
> index 000000000000..942a284b0d2f
> --- /dev/null
> +++ b/include/dt-bindings/reset/toshiba,tc9564.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#ifndef __RESET_TOSHIBA_TC9564_H__
> +#define __RESET_TOSHIBA_TC9564_H__
> +
> +/* Reset IDs */
> +
> +#define TC9564_RST_I2C		0	/* critical */
> +#define TC9564_RST_PCIE		1	/* critical */

You WARN() and error out on those 2 id. Why expose them then ?

-- 
Jerome

