Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134311;
	b=16ZSYfzjbkIysTIg0KqFAhCA0mnimf7gQ4EEbDN4VzZyUHEE2p/I4eRrX2tUPhe48urP
	 UtwbUNflz4lV/q6FEx23mH4AzeT5vyH3InYcvLJDCaGh2gmteWmXxLgdyOxS3bGxexbHJ
	 QIea9Zkizobd44X1NX0zxqiS2FaRVvc1b/V8zLTrE2/gYgkzYUBpXXmGBIkeudoiGfsnq
	 F/okFXi9J5vxGDCyDTph97AFARlBCUeneKBBzDq9kn7+BamFznGiOXwTCPia4e5bChflG
	 edbO7EYidWPp2zAHUCaacJVfq5gwV8U1C2lAZb+QLwS5L1vul6HGyafVmaV+Qoa4q0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
	b=RZTvH58JjuySZpptWlQkf7WJucLFg8nYwklI5/whg7qccRN74RGTBwQ6MTQpG95LkImY
	 WJW6qja8G3gmE5wXIb2UKN5jCvyAnOUpeQKdceUnFckRvOuHIvnsCoCVQR8SNH4CRrDvz
	 BO+M2QCBvbPBoLKNeRT0hpypjd567u7AZvWLLdP6fMknot5fL0PdEAKbBc+vewnD6LvOh
	 4uVMWskFiYFYjyFN2lI8caycvvfB7xdi4GG5Yy9NmIS5B8S4oS+lypTDKRVxBYlOCIhF7
	 mbzUbRb6FY7KJ9JiPMAu3MV6yu7LgIohGAxjOmAluojU5suufYF/EhfDXpvxD4+ACYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vASr3Fq/";
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18C2606A33E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18C2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vASr3Fq/
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adfb0c9e3cso10554901fa.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796134309; x=1796739109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
        b=vASr3Fq/c8gc64U2iHco0C76V1uB+VxfOA6Tt+fzulccoTwWjBfFQK5syx7PSleFO2
         56nzPCmd2kNh5osAROLdcuNhXZdkVxrrVUn+wTHpCCwp9ToW3N1CyxofupEtgIITeHh4
         dElWcbyRnFGt4SLcM1+kc+rGvRbHMwThsWawfiCx6HnKITa0PWYfC3GqQcBIRJyv+dwn
         SXajyb8mvTSDOTyXsx3xtL7iKbW28m9SHNuMFbQlm9Uk9qIC1Tqmq/+csdUhNn4LDOTU
         CV5Oa95lEj3NaLz2jFNtGC3H0VVI6dY1BWbtRTPaZHqSLaSS09+ZtxqdjyvoCuO9kUNG
         e5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134309; x=1796739109;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
        b=PazKSL3wQHWcRfbVIftGAQ5NDUaEX++7CFbqrAF6V1ytYYO93U7KgNLghS2mfeEhX2
         MtGSzmF6ulBxFXgpn8hJnuXhzSaSA8lqx8Kr5lvs9oUfv9cn90asQbVhlItmRbEsBOSF
         Du1WDOMKtk7dXX29LpOAhjDHIrs4bxWS8eGpSmteug9mERNXoSDQWH5dVl1gnu1BtLbg
         kVzCyLCe/7UeZj1HbaGdhumbMBNOk097D5c+7XxkBtA/Mi3H6paWHgqIJ9lqvC7ZVpK1
         2StOIHQ9lKG52zUHUsF22AluoHY1HwPB88+X2LiK5Tu2DMzc8RPGr2n4NfzYNfqBHiPr
         0izw==
X-Forwarded-Encrypted: i=1; AL+hErHyW4MP9ElQf9EOZTIZK3Zi69Xa9MHiZnx/WlI6z+m03cbwVr7kKvE6/uEuIQeLMBm1LEzoIIR/Fgsj@vger.kernel.org
X-Gm-Message-State: APuU4Z+TF+xh/jGJZ9qJnTsq0k6RB1IR+IVLgp83vOncxnobFUT7mAuf
	aClyubkNHC8TnZ4vYCulfm2GoOrPSDD5/hioQSBFPQStM+Syxi7ihd5uxumNAQUJ6+w=
X-Gm-Gg: AZFdTZcI8DUS48oMQFvrqYy6yRxBMrphqMBZui6BEhJy2JMDwE2hAcQqNE7ZSAjXVOc
	HFObWotOdsQ0jsnSJj7/lCyUcM9l3d6Q3Qvw2RDzks0qcw8gavEVtjNqLKMuRmgu7LwfgjWIT4z
	0rYNrk1NgyYfV/YBa7EuxQOR0+0sYPwUjB51XpkMD++GNB3OzvtUzFhCVXZBENRcOvHjGbYiPUi
	HSZeAB7EWIsYTyx57py/9zWE8elI9W9U5QQCsgMg0MKKpD660kBbteWgeqj+Tp155ZuNaIbxnZw
	JPwjgzL5AjxnzqVEfJ5sFSS5gOP3PdrdEKFJBJeekMRXivXOtrRHzMs9wEvZphlUOifGnYjMAS5
	X/7hW2HkdD93sTa3jKaDNsPx25gB8x8oSmyvp2W5E/+wPWXKcXHbyvhmTNfHfJLRkim0vwfbZSL
	n/EPxJGvuVqr2g7geLueqXvfJn2IOudYOrY/hPq26tW5BWvO7Oom1gOIPsN4rTzCryUBRBLhPt4
	37KBDMW7+wePiqeDpfyNjVcUK5fbuO08KRcNGY2GdOk0oODVkJxcjDXeAgDExcBi4vMnBxSjTrF
	irgMf0H0PNor4IBje/rlsFn4Ym/UBj1TUZ7ac9WcHHO8oBZCO64ovCYpYfP3zdAZVQ4PuWNEx8b
	5b9Ke9A==
X-Received: by 2002:a05:6512:1048:b0:5c1:4e17:1ed6 with SMTP id 2adb3069b0e04-5c1bc80fd9cmr11475576e87.6.1796134308969;
        Tue, 01 Dec 2026 06:11:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf3392fsm9280880e87.9.2026.12.01.06.11.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:11:48 -0800 (PST)
Message-ID: <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>
Date: Tue, 1 Dec 2026 16:11:42 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
To: Luca Weiss <luca.weiss@fairphone.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luca.

On 12/1/26 13:09, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
> Not tested on a device.
> ---
>   arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> index 86fbb0fd6472..bb771c95c3bc 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> @@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
>   				 <&camcc CAM_CC_CSID_CLK>,
>   				 <&camcc CAM_CC_CSIPHY0_CLK>,
>   				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY1_CLK>,
> -				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY2_CLK>,
> -				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY3_CLK>,
> -				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY4_CLK>,
> -				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY5_CLK>,
> +				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>   				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
>   				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for finding and fixing it. Fortunately both clocks are
enabled/disabled together, and the issue has no impact in runtime,
anyway it has to be fixed, and also the example in the dt binding
docs: Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml

-- 
Best wishes,
Vladimir
