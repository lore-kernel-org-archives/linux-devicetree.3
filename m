Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547409;
	b=VFmSxQuK+Hpr3uKvl3hKNXJirrM+tQ9O7jLDkMZ9r2+LntEXEw3ZLO2gj31+AgjT+RHj
	 sd4ihkyh02DDlFdGi6tezaDnzuRxV5q10D5Ll1L3y/JdcfPv5Tx8Tbug55tgcVRL7T592
	 9cwqlhIr7h+X4gYkvf2rQYqbFX9lg5SVterofKmk2B6eKEMH9xNAxzefTRSfBvajamo1i
	 Q1D4yIobBtym3P60mA2qFBBc7KdyerfnSMVGFnd5dK7jJvml8hakznRM/isPbeHNgHQAL
	 a37y/jPKE/ClM4MwfZA4NlmU8Sa1Jr0wyET2zTXabEO+WLlAn23c5Mi6gGM/p5PZIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
	b=joGElgyIVyAtxuqyc61EEU1Pp20LAacTxmhIKKeWbk1ELgHpICrpVjLBtttu85Z6RHjR
	 jP48nBcydvYS5yuP++TQ6C7IU3zyidluQfYNeiSepqdjsp/vyZIPNfqFpsRgIuku0hwGy
	 iZMhW4gS1X6vcLa1ZBTMjA/6RlMfF2zzGWR1FD9WfJfAPDiRx+fc8/0nRTKEEwCSb/9hR
	 8GvREFjcbhNFA9IjVRIO7QED7ANrbwQYVjv76yZuI7o+0QKRsSGZe+Dv8vJpdvGhzWZK9
	 kA8qaCWStUCsL0WbpnbvxBQ839SYtDyYz8cyxMMLve7muWa3lsAcCcIiCJf5senMJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="f/7K2Y/t";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1917F606A692
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1917F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f/7K2Y/t
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1886608f8f.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798547407; x=1799152207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
        b=f/7K2Y/tdJ/TLhJydDkfRY75RQ2RBOXx0maXnvAj9HaWRr+nNTdAMUBXLpQVZnMc7y
         Xs/tn1pK7eXD0PdS5BvpKeEjPgxLJCOOD++E+6gaOiHZJrvXsg2vyCoHoX5JypCfNScM
         JBfkakFgoLCz6oCAf6vLpkExwJ2BiiY4Ihu5MI4UieS6GrpkLJm+iWkpLkFbNXfWWXkk
         UatjG4/zz5daeuHZR562/rff1gjXz6rENHrPHk56TUgpvGO8e0xAMafUXuFfSH73uuXY
         WrDF6wnPcxUvs12S7WrAxXdATeehk2WtDjOABGxHXINDR0xDLc379M7VC688cpKrbwX8
         dDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547407; x=1799152207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
        b=1BVd9dRvKCM3AO5kZK6/8zmDhK4JAl2YHEphbHb+Hs0jvLCCVctwL5wL+lu2bwfYAy
         wTsVsndL/RUYqNjHpoRuhl2RXlsTDkFwSGvBhuyDkqdK7FubuJDPePQhTXCOC+PYdZBi
         O6KvCFcRcPhUQawF8YHlrhAQPVqjef79e9QDjzJS8HRbwz/RVDKkdd4qz9XaKUfO6iHp
         iAqXoNPrcgKAqFGscMn/f/4apWaSx175zHyCdftCAyu9vFZuYDNOm4KmkAogerPeGW94
         vD4J/8DXGWldgqjHZ7j/D/620GWyq62CsYNlpCC1cfhzNX5TNcMAuz4N6e77jVRr26GT
         5srg==
X-Forwarded-Encrypted: i=1; AL+hErGIsqc3aI/ej5uYbv4TIVtz3GmApd5rgEdLtBEYmA6wsaPl46Ds3IrSG24bkBI3lGESqwrwWT0XbXtE@vger.kernel.org
X-Gm-Message-State: AB4q+uH8xqaMEqwON33anAYDjo5FdGwhWY5i5wVvTcM4V8MWtYx6iijR
	OrFbAs60z2JXD8fPe7uvqVfjb38+5pfnOvnd+yWU7+dnKTG5TZ5cjJdclJMwLMj5rCU=
X-Gm-Gg: AZFdTZfSgb1R0Y90KfP8SpRiAk716A2YqBMNdpzn8XDP/Zk8wTqb3Wb9gZt7FqkSvDk
	TbIFepq+q+GzeonT2LmDL+rchqx3vHefspLfolZEa9NsY3Jl43LR/I7nObxWqpPYDXZlqZ9Ek8x
	90A98mFrB/T+6cu/OYqRijLyvEKGK1E9LPNO41Do5vvpdttJXiWj18KvTQhteu+2XxGfVLAR6uX
	brCIXKzu3fUucae7uiH7Mz/dMR+8OGbvWc4bFOgf1N0yDI+h4cNAlMK4l9yQX+bhTfYiAOyMXb4
	V9hwatyX4s72DklfldK75AqyX1IrFNassHreQGx714C+TtUE084nZUNgd9SDgapMD1lfDUXU7cM
	8Adj7Vhc+lHm0dyJROLX8aBYYceQUX26V2yyK7CXHAIFs6SRWefhoH7GW0Vppd1Mesg1bD3RIAY
	fz4rOjpdvLyQnlJFwbnaTlzeCE2Ip0OMKsYdptvO6E8nwaAbXx1VuohgC/ocDQafBO+0fveXWHO
	8FnXb7Ps9tbTamYWCa2TbEY0upRJaF1lN548QMiFDV+vhbv9pH0FE7qNk2IMeUuFiYwrZqgHj1l
	Bf+AXLCNRBRNwQVuz2P1XsCPMyBSaA4o8qYDlTfbmWI2u1zIYc1EzQZEyIBrV+JK
X-Received: by 2002:a05:6000:29c8:b0:4f1:6ffa:1d0e with SMTP id ffacd0b85a97d-4f16ffa1d58mr3409478f8f.8.1798547407333;
        Tue, 29 Dec 2026 04:30:07 -0800 (PST)
Received: from [192.168.0.167] ([109.77.140.252])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm65270232f8f.19.2026.12.29.04.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:30:06 -0800 (PST)
Message-ID: <761d3e32-6bf2-4bd1-ab18-25d1eb9ee585@linaro.org>
Date: Tue, 29 Dec 2026 12:30:05 +0000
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
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
 <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29/12/2026 10:15, Rakesh Kota wrote:
> Add the wakeup-source boolean property so the Type-C port can be
> marked as a wakeup source, allowing VBUS and cable attach/detach
> events to wake the system from suspend.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> index 84ab93e70d99..1b16e32555f9 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> @@ -86,6 +86,11 @@ properties:
>     vdd-pdphy-supply:
>       description: VDD regulator supply to the PDPHY.
>   
> +  wakeup-source:
> +    description:
> +      Type-C port can wake-up the system from suspend on VBUS or cable
> +      attach/detach events.
> +
>   required:
>     - compatible
>     - reg
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
