Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316534;
	b=siEGGksRf71R9jA48jrSROqPu6/bwv/TDZHVD0lwTbi39ROgBwihkqmwAdrUVA6hem+J
	 YZwsykp3ZDJKNzgPkSb9qa7zqSNE3te+YIG3JXGmvzqeXlLhB9SV00rdYL9loNKRh8czN
	 WM2XWGuj7G8Sjp1JfqboWZS8BIYITyx17eL965orph1Kpn9V34govuGthdA2TAIzgIdVs
	 o0MUFnz9VHdBLi3IvBNaKY+n8XVkBXoDj64E3rruyno/zB16SKhJqNfiaa/bsoWGev5p0
	 OdCaj70H2xrXFpGpoByrd53sGrc77hrSHCCVMtL4I+TXrsqmyqCNb9ZQVMIdBfgT0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
	b=rK+QzlIbWesmWbWwQeuLohsiswiXLEOE1XG+a9NndtXuONR4rH++x/XOIfJIIThVLo11
	 aZp+PQGoNmroVl0LhzowMuV0emVVKEt6Xo7RwqWTigYNhrbGoBLfNzYAduMvR/hNzcW3C
	 ShBfCiwali4IG6N/2QiZ+u20gS06/QelcXNxoIf/nZjUaOD7wbc3VJwu6Dj/VjUq6wmjv
	 OAS2X5g2hLRBic18rvhDKFgpX40TN5+dttB+dtIBA9c8WY5KBdVyaDEOgIPrDWTj9DHo2
	 UVshboVekWWkgSHA3Zj1x9fQTK8zobZKjh6E7nv2sc6qCTCTi9P60akmHQ7zhiyNhzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD45606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD45606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so35746f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316533; x=1796921333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=AZrfmO0AfE57LKkIYbsbI+QJjUX/TAzSQHNtVnu33w9DHqFK04sEashTBZH5U4APUx
         Nc9jvBwhsk0fc3+GDBbmlDAlVIK8tEK7h5NVvZXn6ZQY/Z/5VVg6x9TIKgEbd3WPyPgN
         1yMaHs3rFX+h2FAp9+uODOjAXD/rCuGK0wpXR3SXJrIJbu7gifuXLJnkxf9fiLDp5aPE
         l7lU+uUy9VJsH5m8jpkB2q6Ad1cJb53O2Zt8/PDSNSFIS0lKPsUACDoQDkjxohO3srFb
         3UhsCAFOATRQoo7QiXChkDggyFdSh3k0GwzZRJeYRaRCBAuOzbH3EDgA+C22GrvmWO3r
         YNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316533; x=1796921333;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=lvz7HvbQKQJjYWRFliKo35I7B6jqWc/Oe5lhC6scKNIh4n9AjTJI4bdyS1xVycwB86
         QkxA54EHNRabSA9pWDquvj58AeZMlazBPfTdJp0vsgbDCuRH4sPIEpcBQccOVPCOOXT5
         Q9gsz7SKvcpv6Yr8O/WzBh82wk02O6OWRMBtfaQMnAAMfC6SkVPk+xY+oxtPSh7ovxFl
         esS0yO3c1vPH7OzCB08UhAq3H5MySUj8OhviP1PTaaCVtC++bsS1F4IIFtoQK1yyPlpS
         DdCS8itEn+VMxEVr1UXu0lAFm1stVjr+IfzzPo4HIMq1o/Tpkxx9t+zxnq9QL9yB+Jzn
         m7rA==
X-Forwarded-Encrypted: i=1; AL+hErEPcVSu47S+QwWjeU8j6OpJ1rUOEfk1CRcud9cxkpQech6wiYWi7OgHl0jRzU8xQQRTCr+h5phcnkEE@vger.kernel.org
X-Gm-Message-State: APuU4Z9Pth62t3HIHiY7MyuhdtKHso56oedVX94gqPaMnoPeGotbB4cQ
	B5EEa3ctSAvq3m0MSMBaNJecTlDaEZZtPBFEsewboIiKvi8xtM96Xse1YIM+/j4WTS8=
X-Gm-Gg: AZFdTZdC+sx8QcnYEc3qbvPepe62pxIZDKrpZJ3DN/juDRCK6ZqbyY8+PlAw0CMeAQV
	P0ZgzmNMrKT0Z4l6kJmpwDd5iAujlOnhUFC5UowlxMg58LeKxBMHQWJZcRymtbfJI3WdOxh0cjq
	FIxjhApdEziHT5INrVf4zhZYsrNAvINf5WxP44frEKLrzshsiSMiPQv+DS5+NdoLGHcUAdPaOC4
	usFF1vx4kh/PXc6iHfGe206bKRRDoFfjXBLxZZqfgNTRcNNd3bKHq4K9ONnh8Uo2ISWi9BKFJ29
	zb1D+sxVLO9a8SuA3yKIPM9K5NRUpXcps8ITdi5dWTC/hE6jSbCo/VHg68Va0NJ+YYMbY/u4U89
	ZH/T9fvRXocObnOEgeSSHu6fi2NeYGLD6+X/eMYJpRvONpvDOX8OnRYQPgd7lXXaXFb3jXq59nS
	Lxr/cR8hbR5L+1QKwLVECkgy3qHkTkpYt4oVep8qypA62N4NrlQqmRH5dzwvTTkYHjkpLabvFXc
	Zkn2cQLHQ2y/4sMk8exp1eZrfrYFHlw05AilSfiX9yxkKocj9ovTehlHNg08XO2AmkLuroK49B1
	WYZuJ8N25aFcuwAB8XxkVTZhyTvrevwUTewgLj/v
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr84186516f8f.4.1796316532677;
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm192315f8f.22.2026.12.03.08.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Message-ID: <cb5bd749-ddef-4939-ba72-99fb2d438223@linaro.org>
Date: Thu, 3 Dec 2026 16:48:51 +0000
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
Subject: Re: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
> The binding documented CSIPHY4 as port@3 because the initial driver data
> reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.
> 
> Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
> port@3 with port@2 for the third CSI2 PHY connection. The matching
> Glymur driver data maps port@2 to hardware PHY id 4.
> 
> Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
> --- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> @@ -109,7 +109,7 @@ properties:
>         CSI input ports.
>   
>       patternProperties:
> -      "^port@[0-3]$":
> +      "^port@[0-2]$":
>           $ref: /schemas/graph.yaml#/$defs/port-base
>           unevaluatedProperties: false
>   
> @@ -288,8 +288,8 @@ examples:
>                       };
>                   };
>   
> -                port@3 {
> -                    reg = <3>;
> +                port@2 {
> +                    reg = <2>;
>                       camss_csiphy4_ep: endpoint {
>                           data-lanes = <1 2 3 4>;
>                           remote-endpoint = <&csiphy4_out>;
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
