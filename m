Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522195;
	b=fvUVCRK+Q6yV7GsRfEWQtxcm1uK7v4KxERCNs3GDhubnbqUUKupx9gbU9GBHRI11YIT9
	 xrrQ/g+Cu5Zl24w7jvFQEIgfrxGDegbk6jLtiphjr0ifHf8z11V6Etb20XhbOc8xvwH+E
	 z1F5Ur5K6sXSJbgHtfdgzGAS6G37GGFH75usD37iOwh1E/R1GiAxYbADVHkRy+cl/5pJc
	 PYwq3wV5Q4gEXxJyMfSGgDcVeDsCWJX1XwDRdGdT+T5LftDrO4MiUhPQ4oQI0+/90nd3P
	 MAqsRP8CteFZHC8TxfHqr+iWJx8wAvRC1YqctQKRBMUsMdZ+48nKgBh3+XYUp6w8PnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522195;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=ZVbtWwI0NLXSHabZDnRpa3r+mStYqdcq8TJ+AZtL9yY=;
	b=mxO5hBAksEIBYs98m3xyu0tvc8sZjO3vasR42+kE0pymCCFn5yfZPGXgcomn2GovKOZj
	 DbovtJwsEYKHiu2PZWgnyT3eV8Tf09qvwu44uV094gGOSTsPe+Jio3OEtxcp79+TWQiOr
	 +VZJ1gsuk/oryNOS0PFFHvKrEHk9WSnxAdDGNekze3D9dd1EvscvYSIYSiA0rMOO3dWaH
	 +rvouZbKjVJF51lZnmfjIYurILiybsyo88sZfoJi6Hyov3aZBx8uvf7JYb8iz7u1jbiz8
	 iIAVv3dubTDqMNSB+0RoDMKVocbO3Ff9/8f8BmhQEuclJQK0hXvePWp6ilTTdlRO33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bjU0170K;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D08E606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D08E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bjU0170K
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8DDA920B7166;
	Mon, 28 Dec 2026 21:29:43 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8DDA920B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798522184;
	bh=ZVbtWwI0NLXSHabZDnRpa3r+mStYqdcq8TJ+AZtL9yY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bjU0170KgcaYNlHD6Yn8QL1iMQEsXug/akvvp5y0gQk5tBzxMmVN/61pOeS+iVmR4
	 hSYs9/WxXaq6xKtU8YUZL4FniYSr/y87qQsZ5iQG/rXyuXNSLnCAwY5aGih9KQFG2e
	 WXu8ji2eC1bFYJASV8SXv2PPcMOlageAjadZeOgI=
Message-ID: <b50091b5-95c2-484c-8a5d-032139f7ac1e@linux.microsoft.com>
Date: Tue, 29 Dec 2026 10:59:48 +0530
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
Subject: Re: [PATCH v2 1/2] arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for
 ARCH_ZYNQMP
To: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
References: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
 <20261228182006.1167802-2-ptsm@linux.microsoft.com>
 <sashiko-outbox-290711@kernel.org>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-290711@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 28-12-2026 23:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: Kconfig: select on visible IRQCHIP_XILINX_SMMU_CSR locks
>    out disabling
> --
> 
> commit d8d5b88bfb2ab2f5447ffa58d53916640c08d56f
> Author: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> 
> arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP
> 
> This commit selects IRQCHIP_XILINX_SMMU_CSR under ARCH_ZYNQMP so the Versal
> NET SMMU CSR interrupt controller driver is enabled automatically.
> 
>> diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
>> index 9d971965b5fb4..cefb425cc3216 100644
>> --- a/arch/arm64/Kconfig.platforms
>> +++ b/arch/arm64/Kconfig.platforms
>> @@ -478,6 +478,7 @@ config ARCH_XGENE
>>   
>>   config ARCH_ZYNQMP
>>   	bool "Xilinx ZynqMP Family"
>> +	select IRQCHIP_XILINX_SMMU_CSR
> 
> [Severity: Low]
> Does selecting IRQCHIP_XILINX_SMMU_CSR here make its user-visible prompt
> unchangeable?
> 
> In drivers/irqchip/Kconfig, IRQCHIP_XILINX_SMMU_CSR is a prompted bool
> that depends on ARCH_ZYNQMP.  Selecting it locks it to y whenever
> ARCH_ZYNQMP=y, so it can never be turned off, and goes against the
> Kconfig rule to use select only for non-visible symbols.
> 
> This also forces the Versal NET SMMUv3 CSR driver into all ARCH_ZYNQMP
> kernels, including ZynqMP boards (which wire SMMUv2 directly to the GIC)
> and builds without ARM_SMMU_V3.  Setting default ARCH_ZYNQMP in
> drivers/irqchip/Kconfig, or using imply here, keeps it configurable.
> 

Yes, true. I think this is a reasonable approach. I will wait for 
maintainers to get their preference.

