Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421594;
	b=gwJf5e7sovhuA36Dfhx3XXpUvh5wNg7DTjzecLJTCq5HWwJet1BdTnFPjRRIXWLlLXB7
	 TS43UAYJaF6rZfeuMxn/TxPCsTHeR1pQwPC7ZAhIau6GLH2iEHlUPUqoAfkWc9hBfc3P9
	 MapYSqn7WxpV/xcuX+Tc36WJbabUiQvywbgnUHkHEZIkXglhxphiziX2qCg4hRFW7MOn3
	 601X8LnO9s5Lz798tkeDfJ05vcvjQCPB/Jucqz6nCjlrAf8dGb6VGS6/5IBevl+yiz4vx
	 2UkmJIB6WyykLzc6DTZTa26SXiDjotOk9SZJxhyQ9cTXhMP76Y9dFo8n/OVKbwEfkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
	b=ho4+0pL3SyMiUQGMcgJnM8isWZHZpZ25DpqRXY+8rgKAQ5kHTbPiifxOyxVUG3g8voVe
	 +dI+MbyJQRDUaTU4kRJAFVlZKt5Q64XhQqRD+Rh0yQAP3CYK4st6npyGSlXT60C3oboXb
	 kA2NpVb/vcr41P8BgPCWuFUavi4f1URbM8k1IIVCpuygGcID06SKg4SFho8CO7cDqPB24
	 2D3WBmzd9CRjaxS8EkVcTMeZbXwL4Ik2RMnQ4AJ0bV7px9sEY2xkHJmAdUXVmx3xeNzde
	 yKutpmyHi1zZpSfX3+CPm67Vngn43/eJAk/Zse32PWkao6uo976quqAmQWX5h/i/5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJmOBlOV;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B863606A331
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B863606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJmOBlOV
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso11100805ad.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 17:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421594; x=1799026394; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=jJmOBlOVdKQSzlr0EmUpzRuK81OMgIZvfEWWe9EuYxb1kpz8fJAHkyIxLdHwylcXZ+
         O7J3zxj9onIXdg5HoY1SrwM39zXHMxUbJS/5qTmX47xscsxZVDFTXOS2Mj3QHxTNOp8b
         CJuKS0tND44QaSHn39f4ZDWXd6jYixE5CYx8ik3aOPNDvlDK00dHKd6r5WsFJYZuuD0G
         gcVtrYQoYe/sAh2IC/rOex7XWeRBCt2T+NMB4hIaISbJmRsCxgGXK5PA3EGcOJSBLR80
         Y7S7yVO5L6vf89mm4ac6gatndlpX7qXSevnDYnoikBUugRzHRowlPmJeiTIvpoj+Q+EL
         ZZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421594; x=1799026394;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXdJ/OJn4dvgrSQcy/iluX39qTkYYMLqCYh/1MFKwS8=;
        b=wywfD8tu+i1CMs3gKnO2RKZ0GfoeJ5U22O6S5isQgdpHhiTslLRH98L1DgbNy/hM7J
         Um4zZ3wG47NClObIx09wvFXJnfowWaM/nFOhlYGJ9ieaeiyOioEDE/pUDAUeS3diy1nE
         L/x3wXKVvVm3xBT0UX2mQc2BosIeIKmSN3FeHjaXYAn+xpOJlk9caCNdj2VPmHV0HFNK
         /qdHnViSg+cHCUojxOuvwU95aLi5B845yi1hNYRNzrBJWZqqyIezRJrQDsMmCYkpm+G+
         Iw/SFrMfk3kb/s+IluX+702y86NesLV/AtfktIpoohgzGRMPZ1COkp43KhIyb8s4u0zv
         VtiQ==
X-Forwarded-Encrypted: i=1; AL+hErGihSQyQ4KmnhlJ4oVFmoMrsC7DklS6KQshmn+oBjm9H9vOGNK9yvzHcLviYPwxlMvvJNWBWoSp2Cs7@vger.kernel.org
X-Gm-Message-State: AB4q+uHLgX3SXKE0GdCl4ypxq8ObdgpiuFI46Lk8kRyJWFxvxoQiOowI
	HGbODEEzRLzTUjh0sMcXMn6EcEiGFUsLzPPW1q5nJhQZQSSAfLWjxzVz
X-Gm-Gg: AZFdTZePgjIaLPZGl97+PY9+h2CKzCFCLYCUBU+gqDNbaLsB2xd9rV71NE4UNBYhnxy
	ScDhd4MnEfbnJwEnOlmeZWYygJkLymZ5sh+FtlLwqcIDWIhulzybDV3/BtflFFWFPwHG5rAOnok
	BjkPVsbecD/Su2v/+hlu0Pl1ljBdsjYvvFip9ULpn7CPrRUogsxLSt0W2mVlTW1L6BOovuB+yh2
	rUxc/eVkuY7OLyCi3pnn3u/W60p7cpXXku6wwa2NmD4ybAX7bdgkN5al21gqFfxd8sgVdImJR8W
	XNLyBdWDMDjJJq6R/HD3zNjyWgfBgp7sX+qXWXNQa7CMVonomahVDxPLn1g8Z+un12Lt2E9D7eF
	snk21OT8akwh8Rs4ARlHNMZ0CfioFivKarqX56Wpk+tOLAeHyJXjuw2Sg5Kr6zRMa/sePDwpZnR
	VNKCzf7qVUtlmIG5i8dJo1xWFJl2Slc2f2YeTCb8Bza51RbswtB5wXcu3QSRR4TCpPqwWlmp+N2
	zzWPjJeW7D6ri383Fp4Jryq8NVn7W34xkyqYZ2S4o4C6NVj5tM+zOPqSZYRYPFuIiD7Wv1JkIcl
	KkODozCi0OcAgEVw9JFZqa9U82rSu+Dtx9KWQy4KUnyxrTiZCg==
X-Received: by 2002:a17:90b:288c:b0:3bc:453d:e2f5 with SMTP id 98e67ed59e1d1-3bc453de474mr5125090a91.30.1798421593745;
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm37917200a91.15.2026.12.27.17.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:33:13 -0800 (PST)
Date: Mon, 28 Dec 2026 09:32:40 +0800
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
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azG7gB-h3DXsCGtY@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> receiver sharing a six-lane D-PHY.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
>  1 file changed, 220 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> new file mode 100644
> index 000000000000..ad99a71934d1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> @@ -0,0 +1,220 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 MIPI CSI-2 receiver
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-csi2
> +
> +  reg:
> +    maxItems: 3
> +
> +  reg-names:
> +    items:
> +      - const: mac0
> +      - const: mac1
> +      - const: dphy


NAK on this design.

The mac and the the phy must be spilt into separated devices.

IIRC the mac can be also seperated. Using the same device abstraction
of the vendor code is discouraged. This will make the binding and
the driver unmaintainable for newer devices.

Regards,
Inochi

> +
> +  clocks:
> +    maxItems: 7
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: be
> +      - const: mac0
> +      - const: mac1
> +      - const: rx0
> +      - const: rx1
> +      - const: cfg
> +
> +  resets:
> +    maxItems: 2
> +
> +  reset-names:
> +    items:
> +      - const: vip
> +      - const: cam0
> +
> +  sophgo,vip-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      VIP system controller providing the per-MAC reset controls.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 0.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                maximum: 5
> +
> +              data-lanes:
> +                oneOf:
> +                  - minItems: 1
> +                    maxItems: 2
> +                  - minItems: 4
> +                    maxItems: 4
> +                items:
> +                  maximum: 5
> +
> +              lane-polarities:
> +                oneOf:
> +                  - minItems: 2
> +                    maxItems: 3
> +                  - minItems: 5
> +                    maxItems: 5
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: MIPI CSI-2 input port for MAC 1.
> +
> +        properties:
> +          endpoint:
> +            $ref: video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              bus-type:
> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> +
> +              clock-lanes:
> +                minimum: 3
> +                maximum: 5
> +
> +              data-lanes:
> +                minItems: 1
> +                maxItems: 2
> +                items:
> +                  minimum: 3
> +                  maximum: 5
> +
> +              lane-polarities:
> +                minItems: 2
> +                maxItems: 3
> +
> +            required:
> +              - clock-lanes
> +              - data-lanes
> +
> +      port@2:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 0 to ISP.
> +
> +      port@3:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video output from MAC 1 to ISP.
> +
> +    required:
> +      - port@2
> +      - port@3
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names
> +  - sophgo,vip-syscon
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/media/video-interfaces.h>
> +
> +    csi@a0c2000 {
> +        compatible = "sophgo,sg2000-csi2";
> +        reg = <0x0a0c2000 0x1000>,
> +              <0x0a0c4000 0x1000>,
> +              <0x0a0d0000 0x1000>;
> +        reg-names = "mac0", "mac1", "dphy";
> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> +                 <&clk CLK_CSI_BE_VIP>,
> +                 <&clk CLK_CSI_MAC0_VIP>,
> +                 <&clk CLK_CSI_MAC1_VIP>,
> +                 <&clk CLK_CSI0_RX_VIP>,
> +                 <&clk CLK_CSI1_RX_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> +        resets = <&rst 6>, <&rst 99>;
> +        reset-names = "vip", "cam0";
> +        sophgo,vip-syscon = <&vip_sys>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <2>;
> +                    data-lanes = <0 1>;
> +                    remote-endpoint = <&sensor0_out>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +                    clock-lanes = <5>;
> +                    data-lanes = <3 4>;
> +                    remote-endpoint = <&sensor1_out>;
> +                };
> +            };
> +
> +            port@2 {
> +                reg = <2>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in0>;
> +                };
> +            };
> +
> +            port@3 {
> +                reg = <3>;
> +
> +                endpoint {
> +                    remote-endpoint = <&isp_in1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
