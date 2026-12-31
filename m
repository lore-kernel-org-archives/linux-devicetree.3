Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706842;
	b=p+Ikha0cSQFDHgEGTwEA489Uku3Raup6UTnp8Y6rFewmrlUr085rPKdOThkPZjp8MtqR
	 xCmog47snfkPxpoevF5Mgx/S9GDsI3tj4VPfhkJVCmbYHw5XRiJgspllVi37h9naLmrf1
	 dGX+9XwhhGvi993eU2vkUYd7pDEgKKcK1JlP1NdDaNYYYS8cMyPeOrRywkkP61mFXtNrt
	 tM0zvxNi4vR03nntzPSy43cOHFba1dNU4/Gv4B+WSmLNUlER8QuR0AkLJMGVbWe/ctrNT
	 HVgrWNM9j01dVbBvk2M2sax9TBaACMyzQggITep4HSmrltW6bsk02yuYsc+rOfXeXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1vXLBLgOCwc4T5K62lwtwxAlpgcKpNeqme6s0BhjP90=;
	b=EUrZeemC+QwmA7QT9zt8fXjof+YzwyKHbCw656FuhMBSXrSuP7USqfWPzcyQsy0qejE4
	 +is7hkDW/nu8Mjqvjw3/COIAdkOdAtHX+wveg0oeNArcqbR37EHw4WK7UuRLd6QrGTdAZ
	 wzLm32Kv5/H2OxdET4y6c6nkAYLsfuttsB1zRAgJvNGv1hesrKF57F1jFtLVVPR85pw8d
	 JWGV0SakbvAxStkw243kVel5Y1D19I+2iBZwd7WEzBoF4JWMy0AmTzn6R4UUGw+URZ/Zf
	 FqNPKgo1s9cSBVSMMzKHXH3fWwUUOTQxfrPJzLo+dGxgi4+MGtja4uCBsiLwVktz7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeLlbRMy;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E388606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E388606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeLlbRMy
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f77259413aso41438265ad.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706840; x=1799311640; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1vXLBLgOCwc4T5K62lwtwxAlpgcKpNeqme6s0BhjP90=;
        b=WeLlbRMybr75DRAW5On4r95W20C3OYOWhnF88X1N53MGfDdvtjzYv83IZSsevX/pdm
         g9FD1uBdb+3PxjKvpwRlfvnX18UrY2fnignMkhbwXH5/lt1ZK8V2KelUsAyNo0/51iiv
         p4qlYTmPFTFvi7jdNHZW/CTuC1XYvIkq1oTdphBCZyJPD/bwdHadCBdl2rLau8J3pPDT
         oo7pMonsrV/HDHdhUb9eOAcGa5ZTbLLlo6/aB37VmmMwn75cg3euMK7IAtUyYm8rnHVw
         mZOp0UUmeA7Q8wkUmX0haSaYOKxqdUrKNLol9iplUb4tGDFrAbAiwCd5fVxlKCCsI8C7
         8jMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706840; x=1799311640;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vXLBLgOCwc4T5K62lwtwxAlpgcKpNeqme6s0BhjP90=;
        b=xsW48mUW5byW6rSpzuhRyeFj3twuTFmcrfzS4MFYmEggfI3QnqRZlGQSWG0H1vVINH
         qezzjslncBdLyRq4vzU5xAqYPCvA9lDiYki44GjZexLxrQMaU0LA8Re1FsRUMiPn9rzF
         tqNK/ykrNyBH8g0Jc78t6b6pQww8Z3cVaSlzo4GZ+Pl3p5KxUcI3EeYFVoFsALgH2jf0
         HPH0dgBsntAFqvst+uAbZpem881gNYEqZQGSX2tpWxZN0fVgV8Zk23rZMJnFVc4glsc2
         gBmJp9eOp36sPv/G+5MgMcto4CygS1X90DMjVPQMzQk4P42t7GA4nH+PxPsUESZt+xmb
         q8UA==
X-Forwarded-Encrypted: i=1; AL+hErG0HGV4xt/uIaCEALkKZComDKWocTAHHTi3ROYeR8F3rolB6qIsOQf16oUemxyDBhLKPt0OSaByEbtw@vger.kernel.org
X-Gm-Message-State: AB4q+uFHHUASziDTuGKeGaUdlsNnBen2/hCA1dYkb4fe8+w22ssCKZVZ
	IKhtaJJHoPxIUzHTjCCmsxL27mQ7PRBrhmbzvbHOKRl/Oy50CuIHddm/
X-Gm-Gg: AZFdTZcvg6AWmCfFPUf0PlD9UWPKgjMkG3+ZLbLc5fdPSH79wAPHsJq8SBSTzDs4NRr
	742JH4IMNgYk41LSS/4o7M7SQrxCbG4DRAjQVdebU9dNsSUya1xcyuuvenHvsJDOeOMFy4wpy7T
	PqOeRx6wgNT6evXkZNsShWS9R8zI554MBr6bvWZdzUZrhHAvN7sQxo2QUDCqA35tNC36jL6Xwl3
	UNvy8ybDDj3RS1azPCBOyNuebrke8G6bfvKkMoBytNSJfH20KQNo9f3heMS7b172PwDfyyt/L0n
	OOgkfgDnu10ay6mqO/Wfw2K4bZhK1BQkWjK6Jm6zkqC65IqHwRx2bHPwLVBrzYpViiCMc0UVKUi
	GlKR+AFklQgfUvytStYJ56rmImn3laPlvUVXawetq4k+ikZmrRr4VPLXh08RwnfHIjHVNaVBr6v
	nek4je8UKo6gvZEZYlp56NqB8XQQho+W0sa5ji3ERIX5NdI2va9eFXFBlX4HsH+Cxm8yGOCM+x7
	1hxES46ys+2gGmiZixo073HmIe3tM5yaOno9oBR9DYKfyWHHB+Uj0Uy2sX6vehm0EywGPged+lz
	Qv/VsRhZF7IYhEd05VWsiKTNb+5m8CqdDJe16OQ9ICjqVbOK
X-Received: by 2002:a17:902:fc84:b0:2f5:7e77:c149 with SMTP id d9443c01a7336-2f7722fced6mr234825535ad.17.1798706840202;
        Thu, 31 Dec 2026 00:47:20 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm242719145ad.46.2026.12.31.00.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:47:19 -0800 (PST)
Date: Thu, 31 Dec 2026 16:46:41 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azYSsanfGTmMOXjK@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
 <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
 <azTwk1M-XmHQinjb@inochi.infowork>
 <DNYRKBM9CSE1.1ZNQ6AUM2MFF4@mailbox.org>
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
In-Reply-To: <DNYRKBM9CSE1.1ZNQ6AUM2MFF4@mailbox.org>

On Thu, Dec 31, 2026 at 04:09:55PM +0800, Shuwei Wu wrote:
> Hi Inochi,
> 
> On Wed Dec 30, 2026 at 7:57 PM CST, Inochi Amaoto wrote:
> > On Wed, Dec 30, 2026 at 07:47:43PM +0800, Shuwei Wu wrote:
> >> Hi Inochi,
> >> 
> >> On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> >> > On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> >> >> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> >> >> receiver sharing a six-lane D-PHY.
> >> >> 
> >> >> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> >> >> ---
> >> >>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
> >> >>  1 file changed, 220 insertions(+)
> >> >> 
> >> >> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> >> new file mode 100644
> >> >> index 000000000000..ad99a71934d1
> >> >> --- /dev/null
> >> >> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> >> @@ -0,0 +1,220 @@
> >> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> >> +%YAML 1.2
> >> >> +---
> >> >> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> >> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> >> +
> >> >> +title: Sophgo SG2000 MIPI CSI-2 receiver
> >> >> +
> >> >> +maintainers:
> >> >> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> >> >> +
> >> >> +description:
> >> >> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> >> >> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> >> >> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> >> >> +
> >> >> +properties:
> >> >> +  compatible:
> >> >> +    const: sophgo,sg2000-csi2
> >> >> +
> >> >> +  reg:
> >> >> +    maxItems: 3
> >> >> +
> >> >> +  reg-names:
> >> >> +    items:
> >> >> +      - const: mac0
> >> >> +      - const: mac1
> >> >> +      - const: dphy
> >> >
> >> >
> >> > NAK on this design.
> >> >
> >> > The mac and the the phy must be spilt into separated devices.
> >> >
> >> > IIRC the mac can be also seperated. Using the same device abstraction
> >> > of the vendor code is discouraged. This will make the binding and
> >> > the driver unmaintainable for newer devices.
> >> 
> >> Thanks for pointing this out.
> >> 
> >> I will seperate them in the next version.
> >> 
> >
> > Before you do something further, I want to ensure whether you understand
> > the vendor codew fully? or just rewrite them with LLM? 
> >
> > Even for me, I  can hardly understand the vendor code because of limited
> > documents. If you just do the rewrite with LLM without any document.
> > Please stop doing this and try to submit the thing you can ensure. 
> >
> > My LLM scan told me that there are multiple behavior can not be ensured,
> > especially in the CSI device. So I am very curious about how do you
> > write this driver.
> 
> I did use LLM to help read the vendor SDK and draft code, and I
> understand your concern.
> 
> I did not try to port the full vendor CIF and VI stack. The series only
> covers linear MIPI CSI-2 RAW capture and leaves out SubLVDS, HiSPi,
> parallel BT interfaces, HDR, and the ISP pipeline.
> 
> For the CSI-2 and D-PHY driver, I checked the vendor code against
> chapter 19 of the SG2000 TRM v1.02 [1] and tested the undocumented parts
> on a Milk-V Duo S with an OV5647, such as the D-PHY HS settle timing.
> Since I only have this single 2-lane sensor on hand, I could not verify
> other modes like 4-lane or dual-camera on hardware.
> 

I do not think you got my concern, After my scan I found some parameters
bind to the OV5647. As for NDA requirement, I can not open the register
details to you. Because I am not ones from Sophgo so no right to share
this. And I think if you did a LLM scan carefully. You can find there
are many hardware function gaps in the CSI-2 and D-PHY parts.

> I will hold off on v2 for now. Any guidance on how best to move forward
> would be much appreciated.
> 
> [1] https://github.com/sophgo/sophgo-doc/releases/download/sg2000-trm-v1.02/sg2000_trm_en_v1.02.pdf
> 

In fact, there is no guidance for you. Because even for me, I did not
have *enough document* for this driver. This is why I did not do this 
by myself. Because the code is unmaintainable and will because a mess.
The TRM is not enough, because it only contains some register name,
(Maybe in a wrong order) and no behaviors and no hardware restriction.

My judgement is that I will reject any patch set for ISP/CSI currently,
as it is impossible to review the *correctness* of the code/design,
or even ensure it is workable via different camera/boards as this IP
is totally a black box. I do not want to got tons of fixes for edge
cases or RE bugs that can be avoided if we have a enough documents.

Regard,
Inochi

> >
> > Regards,
> > Inochi
> >
> >> >
> >> > Regards,
> >> > Inochi
> >> >
> >> >> +
> >> >> +  clocks:
> >> >> +    maxItems: 7
> >> >> +
> >> >> +  clock-names:
> >> >> +    items:
> >> >> +      - const: sys
> >> >> +      - const: be
> >> >> +      - const: mac0
> >> >> +      - const: mac1
> >> >> +      - const: rx0
> >> >> +      - const: rx1
> >> >> +      - const: cfg
> >> >> +
> >> >> +  resets:
> >> >> +    maxItems: 2
> >> >> +
> >> >> +  reset-names:
> >> >> +    items:
> >> >> +      - const: vip
> >> >> +      - const: cam0
> >> >> +
> >> >> +  sophgo,vip-syscon:
> >> >> +    $ref: /schemas/types.yaml#/definitions/phandle
> >> >> +    description:
> >> >> +      VIP system controller providing the per-MAC reset controls.
> >> >> +
> >> >> +  ports:
> >> >> +    $ref: /schemas/graph.yaml#/properties/ports
> >> >> +
> >> >> +    properties:
> >> >> +      port@0:
> >> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> >> +        unevaluatedProperties: false
> >> >> +        description: MIPI CSI-2 input port for MAC 0.
> >> >> +
> >> >> +        properties:
> >> >> +          endpoint:
> >> >> +            $ref: video-interfaces.yaml#
> >> >> +            unevaluatedProperties: false
> >> >> +
> >> >> +            properties:
> >> >> +              bus-type:
> >> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> >> +
> >> >> +              clock-lanes:
> >> >> +                maximum: 5
> >> >> +
> >> >> +              data-lanes:
> >> >> +                oneOf:
> >> >> +                  - minItems: 1
> >> >> +                    maxItems: 2
> >> >> +                  - minItems: 4
> >> >> +                    maxItems: 4
> >> >> +                items:
> >> >> +                  maximum: 5
> >> >> +
> >> >> +              lane-polarities:
> >> >> +                oneOf:
> >> >> +                  - minItems: 2
> >> >> +                    maxItems: 3
> >> >> +                  - minItems: 5
> >> >> +                    maxItems: 5
> >> >> +
> >> >> +            required:
> >> >> +              - clock-lanes
> >> >> +              - data-lanes
> >> >> +
> >> >> +      port@1:
> >> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> >> +        unevaluatedProperties: false
> >> >> +        description: MIPI CSI-2 input port for MAC 1.
> >> >> +
> >> >> +        properties:
> >> >> +          endpoint:
> >> >> +            $ref: video-interfaces.yaml#
> >> >> +            unevaluatedProperties: false
> >> >> +
> >> >> +            properties:
> >> >> +              bus-type:
> >> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> >> +
> >> >> +              clock-lanes:
> >> >> +                minimum: 3
> >> >> +                maximum: 5
> >> >> +
> >> >> +              data-lanes:
> >> >> +                minItems: 1
> >> >> +                maxItems: 2
> >> >> +                items:
> >> >> +                  minimum: 3
> >> >> +                  maximum: 5
> >> >> +
> >> >> +              lane-polarities:
> >> >> +                minItems: 2
> >> >> +                maxItems: 3
> >> >> +
> >> >> +            required:
> >> >> +              - clock-lanes
> >> >> +              - data-lanes
> >> >> +
> >> >> +      port@2:
> >> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> >> +        description: Video output from MAC 0 to ISP.
> >> >> +
> >> >> +      port@3:
> >> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> >> +        description: Video output from MAC 1 to ISP.
> >> >> +
> >> >> +    required:
> >> >> +      - port@2
> >> >> +      - port@3
> >> >> +
> >> >> +required:
> >> >> +  - compatible
> >> >> +  - reg
> >> >> +  - reg-names
> >> >> +  - clocks
> >> >> +  - clock-names
> >> >> +  - resets
> >> >> +  - reset-names
> >> >> +  - sophgo,vip-syscon
> >> >> +  - ports
> >> >> +
> >> >> +additionalProperties: false
> >> >> +
> >> >> +examples:
> >> >> +  - |
> >> >> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> >> >> +    #include <dt-bindings/media/video-interfaces.h>
> >> >> +
> >> >> +    csi@a0c2000 {
> >> >> +        compatible = "sophgo,sg2000-csi2";
> >> >> +        reg = <0x0a0c2000 0x1000>,
> >> >> +              <0x0a0c4000 0x1000>,
> >> >> +              <0x0a0d0000 0x1000>;
> >> >> +        reg-names = "mac0", "mac1", "dphy";
> >> >> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> >> >> +                 <&clk CLK_CSI_BE_VIP>,
> >> >> +                 <&clk CLK_CSI_MAC0_VIP>,
> >> >> +                 <&clk CLK_CSI_MAC1_VIP>,
> >> >> +                 <&clk CLK_CSI0_RX_VIP>,
> >> >> +                 <&clk CLK_CSI1_RX_VIP>,
> >> >> +                 <&clk CLK_CFG_REG_VIP>;
> >> >> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> >> >> +        resets = <&rst 6>, <&rst 99>;
> >> >> +        reset-names = "vip", "cam0";
> >> >> +        sophgo,vip-syscon = <&vip_sys>;
> >> >> +
> >> >> +        ports {
> >> >> +            #address-cells = <1>;
> >> >> +            #size-cells = <0>;
> >> >> +
> >> >> +            port@0 {
> >> >> +                reg = <0>;
> >> >> +
> >> >> +                endpoint {
> >> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> >> +                    clock-lanes = <2>;
> >> >> +                    data-lanes = <0 1>;
> >> >> +                    remote-endpoint = <&sensor0_out>;
> >> >> +                };
> >> >> +            };
> >> >> +
> >> >> +            port@1 {
> >> >> +                reg = <1>;
> >> >> +
> >> >> +                endpoint {
> >> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> >> +                    clock-lanes = <5>;
> >> >> +                    data-lanes = <3 4>;
> >> >> +                    remote-endpoint = <&sensor1_out>;
> >> >> +                };
> >> >> +            };
> >> >> +
> >> >> +            port@2 {
> >> >> +                reg = <2>;
> >> >> +
> >> >> +                endpoint {
> >> >> +                    remote-endpoint = <&isp_in0>;
> >> >> +                };
> >> >> +            };
> >> >> +
> >> >> +            port@3 {
> >> >> +                reg = <3>;
> >> >> +
> >> >> +                endpoint {
> >> >> +                    remote-endpoint = <&isp_in1>;
> >> >> +                };
> >> >> +            };
> >> >> +        };
> >> >> +    };
> >> >> 
> >> >> -- 
> >> >> 2.55.0
> >> >> 
> >> 
> >> -- 
> >> Best regards,
> >> Shuwei Wu
> 
> -- 
> Best regards,
> Shuwei Wu
