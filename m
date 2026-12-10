Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883275;
	b=eQTduVmNMS+r2dTWt+lmg9tx9pwQTzonVrCyz308NxZYNblkCnDr7RBhRfuwzEDvI7Or
	 zhdQO2bUd7HfnZMT3GringlJXhGyzqnq4CBy1p/AxBFaAxf3vMSzsDIbiRkMMFsTRihu5
	 Y2e6EUvLvajzxE+wddTJPYKo/l2TDPXpe3tG+cSXh6egix9Vvrq5qStkf7Zkq7LXtsygv
	 B/q2tYZZ8QpxcNbV3HRRXF3gttR7as7xJczNZeRyNys3NZFsumV1UZzJsy6CM9aFwt8Bq
	 R260txCydJ8KehFz+jTybSej3jacbdu//wPFsn39wltosXBDu1pu+W0sv40H1q0nZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883275;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=/zcvGK695iCBNURTRP9X3qsQdizshmC8WKGCGN4Z9pE=;
	b=D69MVes7pVfuVRF+ayJ62zrhYTJyJwSbUg+0Aw8WfdYDg8HCx0z+6AkHneWR0fxNdbMY
	 7WTiToKyIlqV7ikDsvBfjl9hm04ygnaGY+q4T0MskgZlCM5dCCrvQZLFgtumXzzZmxJDW
	 /m4CuztJFovYU9GaL4ZevTgJFG+WatB/dBItpWxCrdBPUw4d7q92fyOyGL8UwRN0ZyvoQ
	 vRxTUO8pkOAoCkE0BnNmBrmnG9AoaYcvldiII+3TWh2Hp5vgtF0gARYnKfTLAvYmlcoqG
	 ufRJasD0/sAFertv4TC4Jl89MDFBCJvENwXeXYCpCjTBUtm5vFj2GIyo5Cg+8kwqykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=lnbh96Vt;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF70606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=lnbh96Vt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=/zcvGK695iCBNURTRP9X3qsQdizshmC8WKGCGN4Z9pE=; b=lnbh96VtrF8s+wJnxVEt+7KW0R
	kYUcI0Zq7O+8Ux0/WFUQaCa68jCaSsh4hHkDr6Vpl37N9YSjPNU/VnGI8YuWdnYHYX+Q2NBhsJAtW
	Dxq4XicIc9zWlVJogjaSWHz5cLcqdJBzvH6Z48v9jcErAqzsu3iRu6Xp07bn3OafiAi3xBHOOT3Mx
	Gmdole8BbGsJxrv2EWSLcKFmD1d8+h9ONZxynizkhez1AX5WBf2xH646kOi1dDnUPXBBlic1wkOX7
	5ezQVZZZ8s0LdbaC08FJXWrypltJnaf/h6rGBf+FJCbuMRONpc8EFkxYF5+WXp/GlNjKY8CIYBvU5
	7sCbMAEg==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:58066 helo=[192.168.69.52])
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xbXQB-00000001VUW-1GxP;
	Thu, 10 Dec 2026 07:14:27 +0100
Message-ID: <28038d3a-630f-4ac9-8d8f-6457ea752e67@norik.com>
Date: Thu, 10 Dec 2026 07:14:26 +0100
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
Subject: Re: [PATCH v2] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN
 powered in suspend
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261208123514.1960035-1-andrej.picej@norik.com>
 <sashiko-outbox-256539@kernel.org>
Content-Language: en-US
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-256539@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On 8. 12. 26 13:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: imx8mm-phyboard-polis: reg_nvcc_sd1 omits suspend
>    voltage
> - [Low] arm64: dts: imx8mm-phyboard-polis-rdk: missing Fixes trailer for
>    bug fix
> --
> 
> commit ad64602efc476aed4819fd2ff1d78d4725fb506d
> Author: Andrej Picej <andrej.picej@norik.com>
> 
>> arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
>>
>> Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
>> suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
>> mmc_sdio_suspend() warns and the card stops responding (-110).
>>
>> Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
>> NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on in suspend.
>>
>> Signed-off-by: Andrej Picej <andrej.picej@norik.com>
> 
> [Severity: Low]
> This fixes a suspend/resume bug on usdhc1.  Should it include:
> 
>    Fixes: ae6847f26ac9 ("arm64: dts: freescale: Add phyBOARD-Polis-i.MX8MM support")

I don't think so, the DT was fine when ae6847f26ac9 was added. The 
problem appeared with brcmfmac commit 8c3170628a9c, so a Fixes tag 
pointing to the board introduction would be misleading.

> 
>> diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
>> index 6043e7d163069..c010585862a72 100644
>> --- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
>> +++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
>> @@ -218,6 +218,13 @@ &pcie_phy {
>>   	status = "okay";
>>   };
>>   
>> +&reg_nvcc_sd1 {
>> +	regulator-state-mem {
>> +		/delete-property/ regulator-off-in-suspend;
>> +		regulator-on-in-suspend;
>> +	};
>> +};
> 
> [Severity: Medium]
> Does this leave LDO1_STBY_VOLT on the PF8121A PMIC unprogrammed?
> 
> reg_nvcc_sd1 is ldo1 on the PF8121A, which uses a separate LDO_STBY_VOLT
> register for its standby voltage.  Without regulator-suspend-min-microvolt,
> of_get_regulation_constraints() leaves suspend_state->uV at 0, so
> __suspend_set_state() skips pf8x00_set_suspend_voltage().
> 
> If the PMIC OTP or bootloader default in LDO1_STBY_VOLT is not 3.3V,
> NVCC_SD1 will switch to the wrong voltage in suspend while the WLAN card
> stays powered at 3.3V, risking an I/O voltage mismatch on the usdhc1 pins
> or dropping WL_REG_ON.
> 
> Adding regulator-suspend-min-microvolt = <3300000> and
> regulator-suspend-max-microvolt = <3300000>, matching the other regulators
> kept on in suspend in imx8mm-phycore-som.dtsi, would ensure LDO1_STBY_VOLT
> is programmed to 3.3V.
> 

On this board the OTP default of LDO1_STBY_VOLT is already 3.3 V (0x0b), 
so NVCC_SD1 stays at 3.3 V in standby. But I agree, the DT should still 
describe this. I'll send a v3 which adds 
regulator-suspend-min/max-microvolt = <3300000>.

Best regards,
Andrej
