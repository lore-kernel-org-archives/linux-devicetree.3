Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711454;
	b=n5D55krT2BelWaekHzbRDHx3w/QgEJVqeyjek8IiHQyC6HFlNFTYTqlRMpQN0WVauDX0
	 FITVwj7gODXWOJx3/d3RpgZlz4fhU5S6fnwdNmXRHbPBXlrluy7vDIICTMraNNi8JEgnq
	 Iizn5IDRXHhlCY0O3ZnsHWTYl+WWTXltpeV/vK3vyVvJ+3sutSamhXSENczTetjlhAVb5
	 bXWwg9cozwoIjzljWbO1esHZLfNj+rkVw+3EFSdQ3p8Q9sxdi7ay+t2v1D/fktpz8VH1u
	 lewXSj3We3ePnp3nq4azmR92i0eAAcKJBTKVTV1ih9lLafzqcXm8hiv3a2b5PATdVgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NSPr6v/WyZd3EhMNB3nLv1MOUwQFzmV/H70BsOIDdIM=;
	b=GMp+3rXwZpyGMXKPxsWOkfS8l9aFpIQcYY5wC8R+JPPGYDsgtqffD9IE4enVUBroy4mk
	 ee/Vs/lPkN8eYX37dRwO7SCHru4UftQzyADxE5ozT/UuZwuV9aMyGNSmLAd6JvWevxqyS
	 vmFhrXnLkj4G2AQzOtZC4CSk75/xS8sI7nLiXgBNNlToDLjk5VSlQgJhiEr4Wg5WQY5xI
	 hw1I/w1FLVkAChcxuabTQ4aTXgCslLk7NpjkO6mdaG0B82gbuDovdjcw9oNg+56xGVtHS
	 1GJZHStoQYkf/WBODdSkWNbLZfnKf8wHYcifsayXbwuIDf67Al7OKuiawwfL9FdsNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwJZ5IR4;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09EA606A691
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09EA606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwJZ5IR4
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so996682166b.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798711452; x=1799316252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NSPr6v/WyZd3EhMNB3nLv1MOUwQFzmV/H70BsOIDdIM=;
        b=SwJZ5IR4JnU+Ty8Hh1EHoahlKCkzN6PHG1esKrpzGJW7TK61wTqGxirDSe3+CQlvxP
         Mln1pq7lI0dllxqRtrrDAPBcNP/F6Kw4DSP/H7RKBtnrquh0m3A8bbKMIG98RhfYp2Fp
         8REFBvNsVBJW8hCkcqWcj7mAOJShAAJNiQ+TYgLhUctk/OJm2W/XaetRiS4ttUAfKYZ9
         XPNJvnHcW1mjyWu3xUTmUhgNzKcrCtHdevF4qtV+M25FweGfDFSLgAYFuzOD9OwGxyr9
         bvXCX5A2EtIERIud9qDSqY5/MfCuoJ310Q8fJvQuK+LGtIqBhoyuTh+z3w/yyslnyGRw
         qxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711452; x=1799316252;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSPr6v/WyZd3EhMNB3nLv1MOUwQFzmV/H70BsOIDdIM=;
        b=FNOMVrmKolOL92B3Q3BI5mhMpnQgGCXRHdnEBufat+nqhp5euESQoXW8BEaRvmzgAA
         6kyiSk18cXvy69ZFHOQH2MEPzMHe6A5KxNq0tHKp5rZe32fZoMZ9WwerZYu4ZvCU/zdU
         gAfaFrt5lQg+2X7vY1EP2j4VcpXTrF17BI/A3ZWU7wGEvo78sJT1t31eh7jtf+awvpuk
         Jxcn3Sd5b9umUpi4y2AKXLmWNWenrdaJJOtW3nVAUKw18fErLk3Mtif39A4Kny0nefTt
         +k67SNH9K9xrrI+0A7aaKtZHW9kXU7zQ5bevWsndBuQTwVon3RUcvyCD4olnxqKHfpUl
         Z31w==
X-Forwarded-Encrypted: i=1; AL+hErE42xseCJOQXlOe9lHKzzoDWio9xG5/GqNaMeMf40i1G3FRT+zsJga34iOMsGemKfbSg7Wo0RLdKNL8@vger.kernel.org
X-Gm-Message-State: AB4q+uE7vx+qr5jDpd5xOfG4bV8W7BcRY0BOaxiyAZ8hHEymFzoT+GXF
	mLurTo47RUugTl7ewzpiTUN8ST1Y9bn+jDCbN7K2pFlIPEU7FME6mU0f
X-Gm-Gg: AZFdTZe3LIXlTI1LLe+1HxMdxNkRn9lnaWynBtMMaEc2n+UB5MwkBeFb4kkRxX9ZEKo
	2gqt25Jb27rfMSte681kLKrPO+qZDvD/4IRFi7JML7buBz/Deu+jN5r51aiH/uyORvFMC2kdmaC
	/7mQmeZwgCB6zcdilPN0aqKmF4bX9lSCqXCwp+/Oik7Nsr+S+J1Dj6hGj5BQLfimu4tNiNWHsWJ
	+TrD4mbZQ8EZ2r94b166UfdjCbEWzvbg/QN3gmoP4OdLEGoDfPR1LYjT04p7BTStHED4Y7N8+yp
	HVDdHoyDOwjw27Q2Mjdw/pscaOQIePGBGIJwob4hRZwFYPSWv1Mo+/0/2nYMb7xu+Pc7SodLjkd
	8pdAI7eC1tAyBsxHQ1AzrYP2t+bN11U/76+sc0CdLjzCfV7FtH0F82iW5yov8crLzKKtp0KgbFs
	4Y/k/b9KpGcFDuhu9GaS/y+SLHIV7SFT6Z9f1+ddK09O0L8SmOdGuAu0WEnKIWUpuu1QiJx+UvO
	crRaa9/aoUsblbxQdMVSPgn/D6bI1xF53O4Fgt4vwTcA06+WF6kLUVL4UI3GOdwQog6e1tz9QlR
	cTgrHYr/6Pw71oXb+WYAHHxJ/ygaqqex1nCBaewzlgZPZsj3a5gEsW0=
X-Received: by 2002:a05:6938:e08b:20b0:c5a:7e4f:8d7d with SMTP id a640c23a62f3a-c5a7e4f8e8amr293902566b.3.1798711451823;
        Thu, 31 Dec 2026 02:04:11 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1038501166b.47.2026.12.31.02.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:04:11 -0800 (PST)
Message-ID: <91ab3261-d3f7-47c5-ad64-fba09b3e0348@gmail.com>
Date: Thu, 31 Dec 2026 12:04:10 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung-a52q: Reserve hypervisor
 memory
To: =?UTF-8?Q?Miroslav_Mr=C3=A1z?= <mraz.miro@seznam.cz>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261231014816.267301-1-mraz.miro@seznam.cz>
From: Erikas Bitovtas <erikas99876@gmail.com>
Content-Language: en-US
In-Reply-To: <20261231014816.267301-1-mraz.miro@seznam.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 03:48, Miroslav Mráz wrote:

> Tested on v7.3-rc5 with our own A52 device tree, on the upstream one only
> compile tested. The A72 probably needs this too, I have none to test.
> 
I can confirm this is happening on Samsung Galaxy A72 as well. I have a
patch for it in our sm7125-mainline fork:
https://github.com/sm7125-mainline/linux/commit/991a66fa5b356c84e35dfe19ae9fdc099678fa23
I was going to submit it after the merge window, but oh well.
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> index ecba5be81..e97cf037f 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> @@ -15,6 +15,14 @@ / {
>  	qcom,board-id = <0x22 0x6>;
>  };
>  
> +&reserved_memory {
> +	/* Owned by the Samsung hypervisor, executing from it hangs the CPU */
> +	memory@b0200000 {
> +		reg = <0x0 0xb0200000 0x0 0x1600000>;
> +		no-map;
> +	};
> +};
> +
Could you move this to sm7125-samsung-common.dtsi instead, and then
reserve more memory (0x2000000)? That should fix it on A72.
Also, since you're fixing a bug, you should Cc: stable@vger.kernel.org.

Erikas
