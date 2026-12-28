Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421783;
	b=UH0454RLRlVudFpwjrYO70uvZB0q+S5CJfGLdQcy8ft+8uzbUW0ui9z9WnGB0a3rh6mh
	 i6YhjS7/9opedF3eiPIc6YAv2REAccum9ywYfuBMfDfRUTsxzv4zVo332n2By0D1qUzDz
	 c8KXoOeliYG5Qp6Ynms2kHU/MBrqm/Vqx1bivQpegnVaWhzHY6vwPqNwRdDvQICFBLs8P
	 owHUIvhcfmmNr0aXCjZvGAlF1qTzPKLVWJpYwh9yEkJ/OfQBUDPjuxkCE/OmjAG/KyKAM
	 dUKBfWFDvh+7S8qysQJc2kL1vTSXRxDYlD7zqLIG+jxbl+JuW05ME6Hd1PoQuLVvyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
	b=CTUSCkzzZol7LZ5khtJA2OYXaO47dtUtRl4vCMrHauoadUSwEx5heraNp2N8H1Yi2hhE
	 5PImGAfFRoV0d3SnyD4jiT1+fhzL40HHXDlS7g4I18IVSnXCcqnV2VX2zuYjr/RkOUeZJ
	 TvUKdIJId91BjyZbxHpSqTAsLY/Gi+XoPbO4C+84KvMrJUtMx8GUstQ0ZXxt4TMSfDWrU
	 ttHjuBRVywQWV1waWIZQm1OsdA+csh6ORVrL2JKe3Ioq+TjZR/2em7NG69Nc4zZWtqRgx
	 aptaYHX/ILHdPHYyKsAdFVXALrOEGAH4VEGfNlinIKWyxVL6jn/GlqY5a34tOTpRzOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWeGPDqo;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03996606A32C
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03996606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWeGPDqo
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1949791b3a.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 17:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421782; x=1799026582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=fWeGPDqokG2G7Htptkmx53F9vyYjj4EcSLPtPY0ZsDN/ieLGSco5Xuff9loVcep9X4
         ycF9qEGepxHO+cf9zpYESBFaXcGGqx8pYkzDjODm41rQ/8QgY5r8WoOJv4+3utEedsdk
         ae+nhzma3z5q2j7BdaKsf6t4g895Dj4OTkbw2m7oY3/idiq738XjhAWToTJ4ULAdQpC4
         JM1B/OcF7Ok0sd5chCU8CzOuKyPqVv+jpfxSQUd9w0YLk+vgLKHhhIqEawZcZXLwT3gU
         ocl9nkWbuW3tsjCG6KQHzlMRzQxpDTw6z+TCu8eQtBVYD1q3lVtkFZBN8wtA6yFDLZfS
         +iNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421782; x=1799026582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=fLUUh9xUiju+dUFdnbnooMDWX8fSwFDPgRV0/ozC4wAFY+MMupLEACb/doangG2X7v
         Kx5DhF/Vrj3t+GqncYqNBApbFlr+cZ9GBaXW+rePw0wuCZqGD9mQSpxKqNbOE/tn2GzQ
         SYKVPmmLdxFtQcMvIcEjTiAi/fStHWkNjebAW0yUtJYcyip+cZo5uITczUunsLxFdSkU
         77YqneZ2kQ/PaGS+Pp4xY+ieF470v4qo2gHPq3BUyFur/b7rNElbymADxXpY9dZKiZn7
         xpuOhdcKTvcEufrkHwMX+4xb/OZwdWvIzilPtJ0ZCqjz8pyo8a6gRk79A6NrDBf0Yrso
         z48w==
X-Forwarded-Encrypted: i=1; AL+hErGCuMwS6fT9XTFp1T0dIJ6n1Yprm6fGfVzGnmBBImF8furBgGa/jW1U4BWeBxIu8NTsMctQ0gxLAkak@vger.kernel.org
X-Gm-Message-State: AB4q+uEfb7k09n4DuwlZsiAXrZzTFmHJmtD5MRix0eoFwKhtORrrECX1
	S0Jp1Oj4mYlcl+GRzXQ1prlS5x/Xfztu9KUr/Z9vCa149Y2wxIjoj6jW
X-Gm-Gg: AZFdTZfCCbSweK9Wisc7XfKH8+NRig/ckF2D7YrkX5NSIedA1OZ8vC5uID+70i1Lnhi
	HyFPyJGXS09I39ip/Edrku7SNaYb95agk3FJOdLAmaTMQaIJbxNzkOpzQFHGazC2ORLgxge3EEM
	WH3uhK/KV+IiStG5tn+NjYqsN4eufN2mCJjtoRC8HzrPWXMfmYwDjYr/sIlfLjI/B/4treOWYfq
	Cujlc0bshQpjfszlMfXrRs09Ey16P/yGYQ7xlccEILioKDIrAeLN6ev/0jGyOr8oAA5VY+FmMw7
	ay8dzJN4u6Fh5AZXEPwbQUMVr4wLIyxrU70jM8Gw8egDK0kjJ5jnSAjsxc5JdwjTQW9spDLD5rZ
	akmaCK2i1KhmOFIeOWYBb1nx8XVu7ZUk2uSmD677W8JpXlTTK7ydEfd9b0RuEJQCOFL8MRQ6lFw
	1BlP0bfbSFhkqG5kXikM8dD0H1Ku2uxmCFrhJRnD8RrHWIleZK/G73CEW6VpCwLuDEhV1jChr9x
	yf2BLDiOA7GnDrS0+2IJOevz2HXIi42PsvJF8hh0zZzSkkJ18EhnU5DdleqTuFJhed5IWy0ngbQ
	+84487xOtZdWBp/vWs6E4VsRHQ8QKlTysxd0Ubz4crkaIzEI
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr15159721b3a.52.1798421782301;
        Sun, 27 Dec 2026 17:36:22 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm18818315b3a.47.2026.12.27.17.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:36:21 -0800 (PST)
Date: Mon, 28 Dec 2026 09:35:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
Message-ID: <azG8XqWf0WR9D-B_@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
> streams from the two CSI-2 MACs and writes RAW frames to memory.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> new file mode 100644
> index 000000000000..bdafd7707c88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> @@ -0,0 +1,101 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 Image Signal Processing Unit
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-isp
> +
> +  reg:
> +    maxItems: 1
> +

NAK on this binding and patch 5 too, the same reason for the requirement
to split the device into small, maintainable device. Submitting vendor
design directly is not accepted as it can be maintained across different
sophgo IPs.

Regards,
Inochi

> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: raw
> +      - const: top
> +      - const: cfg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 0.
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 1.
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    isp@a000000 {
> +        compatible = "sophgo,sg2000-isp";
> +        reg = <0x0a000000 0x80000>;
> +        clocks = <&clk CLK_SRC_VIP_SYS_0>,
> +                 <&clk CLK_RAW_VIP>,
> +                 <&clk CLK_ISP_TOP_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "raw", "top", "cfg";
> +        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
> +        resets = <&rst 6>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out0>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
