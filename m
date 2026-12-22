Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950858;
	b=i7zSXllFfFRnyCt3JNWnFLJSFvdr0aeOW51sZ5qL4c6gWdWF/cPcmKTovRs7TsGpuBja
	 x+eErG6X64Chm7d4QCjBoAWoJV2fjusFuRVzkwmHJcTJRKWx7zAuIagNdo/WVVCo4r1BQ
	 Ciz5/1sxZVsnbTyMntFzcnsUnYVwkFlImG21bXJqyldZ7PewL92TUYR1C+wCCUdabjK9w
	 yiafpdQFcMjMiqzdx6tfEwPCQQk9f06NlqYoZNF9TtLOfwtX4H/mdVox+tTht2FxtKjO9
	 2/bWXMAlp5Ycb2QiWth3yAhwZ9bmNQbiwqFjJWcSfhuHILX4gfGzFSnOE6YTYfkUaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nzXYzfDt0xPQ3RRjd1L63sDDySmbHwZSeaQSDwxKz+E=;
	b=EX5g34q2ZDWwEyQrlKUQrGOhTQ/63nSh7RaBjt2Gigfzw1sDF2YU5/yHrbfwENwuIoGY
	 HMYV1qtkzhJwTuVaTMtUj3mcGJ7coWcL5VyQJ8JEuJK2p8ydvcsZdWSxv+bLeVWlZ03PL
	 +bAQ4pGABQDHWd3XANLX9KLD7ExbBeOGb9d10D1YDLYwqk+kL8Cq231BK5Whq6swuXQTs
	 SCQtKRyarXrU+5ANIptiKAck1EcFfzZa4yqzCBZsUgafoL58Yhggla4ucIy7+VXrzOF6L
	 AC/cxRAex0OMLjMnUAWnRuBCG3rbjaR321DIfvssAWtDl7ZQeul1kSCb5pEcMyHFzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cuwXexmW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JerXg8IC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91009606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91009606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cuwXexmW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JerXg8IC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELcq0465083
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:47:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nzXYzfDt0xPQ3RRjd1L63sDD
	ySmbHwZSeaQSDwxKz+E=; b=cuwXexmW9cne924nkA3F9LuiiEzRgZJTGNQxVpSf
	oGSdH2c/a08qBMs+q/Np0JuAFF9LuNXjDNIdkXPCCa7V9XtVF1pYqtC1XTm05+j4
	huntTjHs+LfkFCDKfIRSbiAedVJAoZ7oeP+UC0zNgmyJD6gk9BFKICzqw1R9UhvL
	WgXFTe5rXwf5Gons4Uabe3KHcK/E6T0Lmb3AY7LSP/l6+hQ4dWPR6gBCaWv5uRel
	a1/NcpjeYs0S7nt+JU6zVtMy+2+qFCNZB17+60tPXaVhZGvH7/nJ5cs4fqoE2R1F
	JqXHjR9MOjuUfVwHTElVaTcRRh2jCdPiT7+4b9DXmlbveQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thmm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:47:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so142316885a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797950855; x=1798555655; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzXYzfDt0xPQ3RRjd1L63sDDySmbHwZSeaQSDwxKz+E=;
        b=JerXg8ICgdii4v3sTPfLTNl6gFMbUZOKnIgOGsA+qZyT4wMutTygRB3RzKDQ1zOXqm
         JhLAUhl09IC17K8QthlaljRUbUcEqNab6qc4/gelKC9dTxLLseQ9/3IcNZBiHD3X0Ltw
         hurUTLZbZNSbXvrOUjkzPND+I9Itas3yD5UaRgeRz5yiAYayJ1ftTAsljWrscn6nviA/
         sDhC18F8f6wwsXjdaO1XW+wH7rKlo10W63rcvhYwfm3Ljx/G4hroapea72LzIJs06Cf3
         vdoF1VWq50xHj7hRE29me540KQNgPeSRM59OqTKsgD44hAXML9hp7IfnQOwOiXxNjcOx
         y9Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950855; x=1798555655;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzXYzfDt0xPQ3RRjd1L63sDDySmbHwZSeaQSDwxKz+E=;
        b=LOPYqmazemInCBGiNRKmGw+fY2ofe/m1mb/Hl9DUr/eLpbWDQ98aM2JB9+QlxZDNog
         x3imVc9eAq2QTcrR2lgYA2KFlrOhwPbnF4LO9ASvtqnw91oBR4UPD64feSZtAaVP7duS
         T8Y7+WQKmZ0h6GnYAGeB9LF3hr44O1PEDklhjoZW9amKMFQ1Ohh1qnaE0e6189JXRC92
         xlC96MQ/yMjjIgmZ9tNsZzPQqcY4E3EwJhrm9SiS5/w6wegkGxFrh9AL6cQLy40LurQa
         8kutCi05vF8ionoQdaMGqxqvYnLWyWBRxcRYuImE8YtNV00PMFWKKLi/q6+UV6rv1QgB
         2aAQ==
X-Forwarded-Encrypted: i=1; AL+hErEinLmKBoFL1b0WQTT+2aC2ha2lDdUtRweDKP8PSMZUMfB/+ycoi3/r79Pua1FYyYtDxTUYDshq4FIK@vger.kernel.org
X-Gm-Message-State: AB4q+uEqwjnv1n8xw9P49/P7Cio4y1s6YHmPezU0Mu/9OrVC4zHnYjKB
	nV4B2ZxYogkTygJZhGClYMXWsyLZVZw+mheLMGZ7LUyVnPbcJBNljQEdkpWibT4/joG+t3QAC4Z
	ngKhevsNigTrO55edyvIxUDDGpd/xgnE+S/Fc5GxUbhTvNBVD3XST7ZxJCyYFBnh3
X-Gm-Gg: AZFdTZcRM/IU0mxUX7I5MDhLKmgQzOVYLbuJtKn+Yo6OvzmRlJrHJypczdk7v+CkKmN
	fsc696NHG6EB1QSLEhcVAgU6tkFLDpi9E4PLrRyDJB3MFaHu5Ow3ctQRIYNsThyAx+mtbJdWZdl
	Vbxw4+QyYFsHuyGofCUsNXI2lPPjqvu6xPlq/8NZmnqTA7rqYZJILUdaIMWMvkAKMCaC7aXXC4S
	rObG1R1Ao1ZKzlW4oLknFWllOGVFMsW2F/LlOrVoVXhMSeQ5O/8tcd1/kMqkV4u4Mw3YR8yZaUo
	vedNQGMl4jBLHaPHB7H7y0ObjgYAZdL+Ftyhc2KPNhk5okm8eMWzwvJk0dxWj8Eb9xq7wd09NHP
	F+VdDdt8QK9QuPxVIPibtPYmKzFlmvaRn0PEPknU58BB1tIM26d98Ke/qnZrvh7fmTeHH3RaHHs
	t6mUZxWhOXiKubT9e+cWs+hJw+7nKaRnxpTSU1ka671klv+a+QPFfCQUNihN/Xw1K8Gw0MSx9V
X-Received: by 2002:a05:620a:f14:b0:954:a8f0:60b7 with SMTP id af79cd13be357-9562b93c2damr381756485a.63.1797950855245;
        Tue, 22 Dec 2026 06:47:35 -0800 (PST)
X-Received: by 2002:a05:620a:f14:b0:954:a8f0:60b7 with SMTP id af79cd13be357-9562b93c2damr381746785a.63.1797950854559;
        Tue, 22 Dec 2026 06:47:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada2e80sm26248311fa.13.2026.12.22.06.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:47:33 -0800 (PST)
Date: Tue, 22 Dec 2026 16:47:31 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
Message-ID: <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX5n9CHS4idMGP
 If2nYfvtKnY2xBmYRB0ueXi+nswTfWgV6/aUBz6YIXX0O6m6XSSrS5nUN0iwJMVN52ZDQtumJ9o
 xbH5t3zDy+5bNDQboFM7bALR1ZzeBjI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX4HFmFu0mgEcm
 DsD1oZHa0btqPFNdY9vuXbqx5ZFUKp2uFueSXv0B0qc5+nQfEfsdqax7X3pIEvUn+D90V1ob0S0
 u8Ehv6tCrGL9kkrzYy2nooapT4PiSpp3JF6aMUc6SRjkw+TKBxB18oqn+lOEG4hTfmzqB3Xre1h
 D6q0fg7W7xFqXAJuNB3Rm8pd7A9S4iGL6aIRt+q24dRgwG4LxfTZplOIwhtLVOdcyHNCZH6n5uy
 W2JuCvB3XfqT5K+QPmqvU5WsShi3H9LD7gu5vagRICL3Rv0m+JsQ+cVhPxt96eAYA8ER7l19EcH
 3Vr2mZD2Zjc6HtxlETqXKEJeNetG62N9t+6FwhuNmJPW+ySrPLyGwzorxO9r0w7W+bx3yRarxT8
 PjrBjLyRGB1TwzFPb7QY2mhdecGjBSvzBDCfs8lp1INAT7dnHrfBOhrmFuQn2S+T6nHwyvu+M/F
 SIxHmdYl9nlXD3zEgLQ==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8d88 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=6H0WHjuAAAAA:8 a=vpHIoSyp-nF_qcTwX9oA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: _kmlvbn2-SibnRFIZDanAap8I6sjAby_
X-Proofpoint-ORIG-GUID: _kmlvbn2-SibnRFIZDanAap8I6sjAby_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220042

On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
> The PX8618 is an IC that sits between the SoC and the panel to provide
> adaptive tone and brightness, color accuracy and HDR upscaling.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
>  1 file changed, 118 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> new file mode 100644
> index 000000000000..34334fcb9896
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> @@ -0,0 +1,118 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Pixelworks PX8618 DSI bridge
> +
> +maintainers:
> +  - Luca Weiss <luca.weiss@fairphone.com>
> +
> +description:
> +  The PX8618 is an IC that sits between the SoC and the panel to provide
> +  adaptive tone and brightness, color accuracy and HDR upscaling.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - pixelworks,px8618
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: Clock connected to XIN pin.
> +
> +  reset-gpios:
> +    maxItems: 1
> +    description: GPIO connected to active low RESET pin.
> +
> +  wakeup-gpios:
> +    maxItems: 1
> +    description: GPIO connected to active high WAKEUP pin.

You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
how to plumb those together?

> +
> +  ready-gpios:
> +    maxItems: 1
> +    description: GPIO connected to active high READY pin.
> +
> +  vdd-supply:
> +    description: Regulator for 1.8V power.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description:
> +          MIPI DSI input port
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description:
> +          MIPI DSI output port
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - reset-gpios
> +  - wakeup-gpios
> +  - ready-gpios
> +  - vdd-supply
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        bridge@26 {
> +            compatible = "pixelworks,px8618";
> +            reg = <0x26>;
> +
> +            clocks = <&pmk8350_clkdiv1 1>;
> +            assigned-clocks = <&pmk8350_clkdiv1 1>;
> +            assigned-clock-rates = <19200000>;
> +
> +            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
> +            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
> +            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
> +
> +            vdd-supply = <&vreg_px8618_1p8>;
> +
> +            ports {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                port@0 {
> +                    reg = <0>;
> +
> +                    endpoint {
> +                        remote-endpoint = <&dsi0_out>;
> +                    };
> +                };
> +
> +                port@1 {
> +                    reg = <1>;
> +
> +                    endpoint {
> +                        remote-endpoint = <&panel_in>;
> +                    };
> +                };
> +            };
> +        };
> +    };
> +
> +...
> 
> -- 
> 2.56.1
> 

-- 
With best wishes
Dmitry
