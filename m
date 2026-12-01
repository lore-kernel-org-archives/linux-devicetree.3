Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141729;
	b=dnQeEafYFQwoVQy8qk2RQdWWWrLTmCK/MFwtNhb4CSJIo+tKk4c1kEOhVLXoKIPUvnne
	 PYWWikkcU0kkAtaJMZVOdXS7QFFpoV6pfFSs+G35iCXdjrnHMCQ9Z4Eolx1vOjzQ5lFtS
	 Hp9bLRz5L0xorpu12A4fyLMxNIdHjGbvuS2UAhKEisQL2nOxM9BoJaXVrLG7TZE56zpQv
	 DUdrUrLQGNJKyyEXj/NpgbVadk5is93kc5myM9FPZ7a7CSrGw0APqXnKIvB1cZO921QAH
	 y0a4vnyQFce5tnYrbbZ3PUZyW+ClGKDV773RTCC83FRR5eOT6o/O89QckAJORKgfCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
	b=Fa+4jDz+Oi8tJK3xerD9T7W9PUNwQwgEtQU0t3QBbFEktk+KmuVluXPv1vdw8gjCKVck
	 40PG44KIExFnexIuQh2X69NOTSUIIrYOEpkVB7YBNftnsYn4qtiObNuG1zju+TuZ5FbON
	 gcwUObmNpkUdenXz8K5wOxXfXVdDqbknF7innE5+6wDRW/kvC3K0wOfc4DSUIKE0RwuGr
	 4yO2BUz24dtA9bfUOyM7gtsYGgMnhglbOSlQJTv5kfzNY7JQq4167xdBCOu51fHz4c7rD
	 gUTbAJrhignForIekFpQWy9EE8lrwHU0QM3a3VTLelXl+tLO5MwPhH5W2m4iSo+IJSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E954606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E954606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adef2bf7acso9431471fa.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796141727; x=1796746527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=IH3wJUfYcyEGtKX6Ev8z9T5AyCGpubkdmFCZW8r2nBVLULxSOrcMCUk2QNh3YkR1A9
         ekY4chpNzo4nJ0rkiTqs5Qd87VltoB8KJzQprT7J6iN+2Cjzl0kCdt9NuIyrCi5IXY/V
         xb5s5ENcLYMn9WB0bP+TRKHiA1EP3UIba2OLjflDfYkM78Yjh7mPlBzFoechMg+0Z3Z0
         JPA9p7EBWiP3xFi7T3xP4GtcYc8Tpx02ZSFFFEG+4+m2wY/jTke5azksQpdF00DSCxDZ
         padEm6wdoDn7ks2SnwLJUkrzQuhWJVJ0TirjZ4TqJklGxrCM3LRJsRE/1PAM5IlXTARb
         3p6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141727; x=1796746527;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=yCLB1wol82OzeZApFtoyLIcidaO9y8A2H6dhKVmkr6KA5/KMQIz4hcKau07GjHZite
         B8uYKaGMt9QLq+vfpY/uCONxfiM8GqZlMT2w0bsNP1su5xZPQ87Q3T3DG3QQ7nRx2GF0
         NWCPFutGvPDnVLGNLqGz0Z4Pk81vxc6GspBpOqlF8oi/jyZb2irtawz6KmVgyzRwpILV
         MM4UosmHC2gQHMJGG+ugcCPt+aFJBdTqo9dH9U3oNyCsnuL9NMYyC5VjF2QZLzSTkjk/
         GHr5jfcMZOm3eWxkWWmbgdwFGXOzDx8HmZeSFhgbZ08jQaaMCh8F2s5F7NE2OlS9wFwk
         pwdw==
X-Forwarded-Encrypted: i=1; AL+hErGWzXacaOzpp/a9OGdPf4zuEel/VRnj/HxQ4he3+iGa03P3RD1eCW0WFYpYCu+zr8KWsq04mDVJ/Tgg@vger.kernel.org
X-Gm-Message-State: APuU4Z+GNJsgXF9Gz/BCgQB+J5XObVB8h6xuTPqV6LfBUsr5KmkogvOE
	pPkTG0CEkUodIG1+v+MmfNy5tBF7q03r3e6Lgfia1mI6y2LQZFQv2TzmidBBxcBu8R8=
X-Gm-Gg: AZFdTZc6XQnlbRyaGHcrqS3BsFFfk1EmRRGSP0tjKJRZaIhyaHbpL0GJsTGYqhrJoiO
	4g2pTLeFNzyfcXmQocLK2zQ5yrVZgr/iRhruN2kKGdvev4rDhg6OONOve+pHs/+5xuNIgwKWJpL
	zJASqt7xKaFb6uj2Gn/rhqQfOGgWEn8j4iSAaRo2d0N5xZsGt1OFLLYmV75/eebmAPBciU4FEeB
	Kjw6ODibTAsbohH5K2TthkcPnPICwUgQ3B4Y5BVh1SgxsK7Pmt6YC8Xm7A2VZBdR9LK85Hu0MBH
	XFmjr+XSZwk00LLBKwiOE1OtoZmruhkVWLmrnQdgAOL226cJTeaNLAXOKPGk8rKldA+A2YbzoPS
	GrKLD2cBTBywHttB9AkTLAz3WwRd7TbTw2xQlDIAvMVIJXUMR+SII6TDiI+eeB0VeDdaXdYf1tx
	WMnWd/rahFHCpklo9ZFiFc6/J2286331xjUCKCH1e4suHX55m4s2dIaJKFvghNirh8Xahnngkd/
	vi84TbF2KnefnoS2Etagni+kWgNOf6QhkN75EHNcTg6BpzLIMYXV4BK8a/5d/MsKCQ6gB5ve0y6
	ajDovXjgCEOj6ZN6MMEsuTp3c6EmDy7BxFaUJ3773BIFzDqhoX0HpqCt8Q3/X24OEuR7iVgFVsd
	3+rVDdw==
X-Received: by 2002:a05:6512:1320:b0:5bf:cf6d:ef1 with SMTP id 2adb3069b0e04-5c1bc5767fdmr13897265e87.0.1796141727367;
        Tue, 01 Dec 2026 08:15:27 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm9295426e87.20.2026.12.01.08.15.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:15:26 -0800 (PST)
Message-ID: <9e468f1d-0744-4670-88a8-bddb3f7fac99@linaro.org>
Date: Tue, 1 Dec 2026 18:15:24 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
To: Luca Weiss <luca.weiss@fairphone.com>, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
 <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 18:01, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> index 9c8de722601e..4d9f37915196 100644
> --- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> @@ -254,16 +254,16 @@ examples:
>                        <&camcc CAM_CC_CSID_CLK>,
>                        <&camcc CAM_CC_CSIPHY0_CLK>,
>                        <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY1_CLK>,
> -                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY2_CLK>,
> -                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY3_CLK>,
> -                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY4_CLK>,
> -                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY5_CLK>,
> +                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>                        <&gcc GCC_CAMERA_HF_AXI_CLK>,
>                        <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for the fix!

-- 
Best wishes,
Vladimir
