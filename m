Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609526;
	b=vjkDsjPZeUiDsSgRrXmX7vVg8E2GW0ZKY+1BPTmoiiKBWujHig/iSSO7XWasK/d5RWDb
	 rYTxseHB+hNjJQTwOHPwJ+tAMnb2QcWHUnE3PvE/PFIIfBrHLYnKRk8rod45bRfyU63y4
	 nhOBiKCPVjT1h2ei5BTZ/w6dcVFcFA39DMYR1POKGRlnUyORDnLUroVYKm4IuwsdnhPyA
	 VqYTetyMal9Ak6aWfvAiE88qHhWio4aJtx4UA8A6bMkdN7hTcxtwbedIAdwaRWSuV2was
	 jxs1H+1lpehBFWgpj7UTIX8EceqENaDgWfCPqeFmTx36g6aphBPqLMxs7lPLoQXlhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
	b=2QSAKF2dSKMU6MYOlv9iNrK8BdixUaCEJpD6rZX9Kx8REI02mDEcZ5N8ZDyTmKiuWKXf
	 Sp0QYyX7pIMY4LrF//1XeangU8VyeO6MFnGlLvXcQKkj/aAyGKh40wQwa6D/7iz1TXj0i
	 4qyUts8MCWz2s7of0+J19jE6iEdJmmXhFmbAe9LT05ZlXqvMSgzdEvKxMWiMuZPrbvfLa
	 Dyo9E/Hehhey1L3S1+yTCTVirzLa03IplZypuHMpF70QlG/HngStTCUqb3152BX6N9D0h
	 0LFGczSZ3wRkTNlbO6njaaYzEBPJDoxV42DK2WQKMW4m6XyXxQ5G7QI9opOsBAGAtzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqjJwwz7;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3678D606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3678D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqjJwwz7
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53664b4860bso30609671cf.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609524; x=1797214324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
        b=uqjJwwz7G1MmjprQehNX8ABS/oPp+NOB7Um3D4FQm6vOx56xGpwCw9o4BU2KYX/MsY
         SQqkgj/VWKp3Yb34r5ZccpAcLa35M6YfXjsOUgftAcymLYjTyRx2C5m/x0D0aZSARJTN
         jG7qOZSIcVXkNTMItJnCQng72eSBIPrdNtNYfEqWCKeq9ngITgusNAAHG8KlbCZ4zaXy
         ndJPyobL1phMcFw3BKVSmCE3ne5lV6QumNXQ+JV1RSke4F6/YruhpjsV/o/FUZm6P3gE
         aNmCjb91W6umd+WFSG6gIw/GWrjnv85MiMcQQT3OiedGkPqgRJ7OPryTCv6YgcjqjTVf
         y+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609524; x=1797214324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88Sp0DiZWgCFtHgTAN1CdLg4BCU/0ZiNucpH4+AJ3EA=;
        b=i5imOfNHCWgS/kX2mRQD5q0vILoXg3iSuzUc4VglhwXThHgLhq0l7mcK2/ZhBs0uI6
         kzhaFppBpYwhlcvfCFQvgKovGHLvDBp1BkhJ8nry9LBcW1kMIlUZLi60nD0Q0q6seWvK
         tzncqn6gwCpjcuuIEZCP/roWFJsv95nm1sCD+8leG3/wFe4Z6OEs0uMSLXjBCPec7uQA
         fsK3S93lju4ihfVnIEn95Ht6OsKg8Uugp97APBP25JPq7kEHgvE2NDq6Y9kO5nl4lxDP
         1r1KciahVYBpgh8SXF2Xb1lDC+0KreGFxW+Vpk88hobCiX7k5mlWHlbXupcm9C48l+xx
         dOAQ==
X-Forwarded-Encrypted: i=1; AL+hErEeWUfrqmwA8TnrFdrvVR0ae4wnOyDediKMQ1lsCUzzxJ9mduWvo72NgnRGuJKXSckjTrgVVXCyuTv/@vger.kernel.org
X-Gm-Message-State: APuU4Z/mHVKbZGr2xNSjv6WR8MjEnbzuyn3ccyivvzkuhZwdlsOxDm2v
	dimXkICxjWRIZF/HQu81sfvzbkdwljngoqhVcfgDf0sxH/ToOqnqJRlq
X-Gm-Gg: AZFdTZf9P79eXHYXQaCanLHSHEgZbYckTYqXz8V6yXu4RmcmiVPYulk168bF/wXsrwL
	C+6zL2di6ZMzCUgSXNBzWqUBVGrjtHrsVdUSuBB2wKmjYixeTG1i4YrN+wBJRD/Y/wSicgJho47
	u2vMyRh+X9y4JDd6e9ZQ+Ofi6GA5TAWz61usJE64TdD7XW//FyBFxkRenrHHm8NJC6czF7uUYDT
	8Zp4j0JCY3Zd91TPov7M4SbkCoDJFZMY1lfLZE4xWuy/nGqRNEFdaS8Od1wWN6vojUMXZ7qvuVZ
	5eHj6FIXfwZToh1YvMeHMwFcv8FqPg2sz/pbjXhvarXGNFxJ9s8BnJxfHvo2zM7JtjyhAfmjk9U
	N91h8owbarQs4l6K7KTz+c8rfPv+RHNgvTBsSIg4B7Xdu8eCJIfb9NtZ2mJYHhU4riF1JBWrIo4
	WbEWPB4nHsFmAVwawwjULwcRKx4jDAWEPW6ph8pJyeS9HxLl/jh9iNDGiXVFTjEyiyfNqF6yVaS
	mCb1Hl9TpMajUuN/7RAJ33E47FBEJFcHgyb+q/uoVcjtuac8J2szoQq1t7yP6JcXFSli0ZNfMT/
	kamgOQSjtugrM0rfMgx13aL40mcwV3zkVbOOX8Krl/mpdAoHm9DjBKR961F3qorJrxQUPbbzlL8
	cvWY6IOX+gzcoz2i89RERyLmdnmUfPDjwaJnguKnNL1iILsmaezoC
X-Received: by 2002:a05:622a:5e1b:b0:55d:666e:48fa with SMTP id d75a77b69052e-55e38956749mr136128051cf.23.1796609524184;
        Sun, 06 Dec 2026 18:12:04 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b381asm77871046d6.41.2026.12.06.18.12.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:12:03 -0800 (PST)
Message-ID: <77265beb-a687-4f18-a757-a091e96fe614@gmail.com>
Date: Sun, 6 Dec 2026 21:12:02 -0500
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 9:28 AM, Dale Whinham wrote:
> X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
> 2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
> marks these two GICC entries as disabled, and booting them via PSCI
> fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
> idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---
> Changes in v2:
> - Label the cpu-map core nodes in hamoa.dtsi and delete them by
>   reference instead of by path (Konrad)
> - Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
>  arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
>  arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++
>  3 files changed, 17 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> index 48f47aa6ba3c..02e1e2c80c3d 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -250,7 +250,7 @@ core2 {
>  					cpu = <&cpu6>;
>  				};
>  
> -				core3 {
> +				cpu_map_cpu7: core3 {
>  					cpu = <&cpu7>;
>  				};
>  			};
> @@ -268,7 +268,7 @@ core2 {
>  					cpu = <&cpu10>;
>  				};
>  
> -				core3 {
> +				cpu_map_cpu11: core3 {
>  					cpu = <&cpu11>;
>  				};
>  			};
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> index d96202e2afc6..cbe2c1a4adc8 100644
> --- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> +++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
> @@ -5,7 +5,7 @@
>  
>  /dts-v1/;
>  
> -#include "hamoa.dtsi"
> +#include "x1p64100.dtsi"
>  #include "x1-microsoft-denali.dtsi"
>  
>  / {
> diff --git a/arch/arm64/boot/dts/qcom/x1p64100.dtsi b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> new file mode 100644
> index 000000000000..6f3ffdcaf246
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
> @@ -0,0 +1,14 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
> + */
> +
> +/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
> +#include "hamoa.dtsi"
> +
> +/delete-node/ &cpu_map_cpu7;
> +/delete-node/ &cpu_map_cpu11;
> +/delete-node/ &cpu7;
> +/delete-node/ &cpu11;
> +/delete-node/ &cpu_pd7;
> +/delete-node/ &cpu_pd11;
> 
> ---
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> change-id: 20261121-sp11-x1p-10core-ece30a046de5
> 
> Best regards,
> --  
> Dale Whinham <daleyo@gmail.com>

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
