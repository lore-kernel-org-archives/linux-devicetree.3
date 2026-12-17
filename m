Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498163;
	b=Cz8rA4AehCLo9GSyjuxt2KqyRhG7gCzxjDUw69IjG28xrTEZflO8asDGO3kgUkmo7/po
	 9Aebto4LFC95WMKOHgvryLck2y/rf0PIwqf2WXo/dQ1pf6H8groLDoo7PeZRdoCcWK3DD
	 TDafGUvXDnmaUy3bMkHdBneXTn9bd1lJwFBxuGSGe921hTIYkl0r+a6mb9ZP5+Bm8PSyP
	 CMh8xtzOVMOWmGMGCXjcJ0LR29XGNxayQJU1Pg9+YeNRuhx6pziUfWm9zl0wa9LMLfCfE
	 UsxuX3vRMpqPrg281qlKZ1x7pzO5295om407AfC3p5VpSkyC2LMjW9MS9FuuFHP6mtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=;
	b=TtSXmYoWnCYcyGgQPKH4FVLnRTTL7u3PrY5sBror6lCR9a5rZfsY8XSRU8LnvY85vPCV
	 rBxoRe91zoI3Fbp77clMDzPO071Eg9ojQP4kLWp3nqhmDcJ6goujMGIzaWvG8JzoqCv0l
	 FOYHvflSkmx4Z5+rkcJDe0JXEuvuj9aWyhbRz30CTOLCwe7tGwZIy1iTWHE0cr73z82sp
	 mjyG1AoAQyahp2rMxizVDnyi3PobM8kZ9dl0xKU1kKB//7yOGu1/bmBUWi6k2xqFxD0IL
	 fbPEu5C7R1wR6r3n0AkCyll4OeSfWtZBUS0bIilZ31OWsaNHBuCpTXVuJ4jGfmCRxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU6I+955;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mc+pghuK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164D7606A33B
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU6I+955;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mc+pghuK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4Yq806689
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:02:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=; b=jU6I+955oBqhHTXn
	A3vMHhRJJJetqXCCWvMNVu96N1IkaHQYVPNLh/td+mvyeB8yCF5Z+NOVx2HIhvlv
	vV1MOkX9zBYHfGumdv8PbM+jItWqsnhQb3nonvQo8qptYFPfVXSwDl2XRleCIZvK
	rKXZhE2Yk7DKvSF1NI+elVZxlF6ygxr8+BpZyuysREPKwfAW+l7O02oA+Uusu09B
	xaM2CkddcRWpamD/Q1wXuafY5kyMYETB7XymVylx1fdsTLOfNtU+NXl90JFUqczU
	7r9QiZ7tG/d4lYusfJu8fEOAmlXoOfICpifPwCmSPys/4zus/5aVDszcs+zcOyjg
	3j6mJQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cv6j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:02:41 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so356801b3a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498161; x=1798102961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=;
        b=Mc+pghuKjYUV4MtD6x1qBxgA/G339oORVyLkdac1/XV3k6NGu9NiuKyPPfiiA3kDjj
         Qagd8PN5u4wtSXO1+R7zoukypD5uhoSNZZpHGiWkYsszsVFIKu9Ya1Y8gK0lXCIiw8Ry
         O5fqCHpf7QwqsdA3fhCYKA9M3mc9IBIEVYCMtlZ9UQm6osPgYI1croXv0k5y5v60pGm5
         wwH0oGuv9rXkpYZy5S593hhz3ig21SRvNDBafs9Xdo1jUJMtchCSldwQNBd0MemjHlkh
         +zcz3ps9U3X8vnwOr/tjuqBb4HL352rjOEwRIIZxwE4qyoP3Uury0xkb1jEg1ebJNbe6
         nAgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498161; x=1798102961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie3ZKooL22n5hjgoYw0IBTSVtrWkSz0kgevjN2WtqIE=;
        b=oz9oxJ4TNrXw6Dytwh21z2NQX60SM3risTtkCdz8ZUbU0vDxorqqU1H7UoNRh11HAZ
         L9vBUBPywnGQr1PdrNT0NOZ/kMJUWlIAYTM9ZKfBtdcDIQ18EowhIlEBd34x+HFx81cI
         kdaxh0o70GnB4eQJEJcRfCEECKV1L7RUjjYVXEELbg2/nx/25+Kg7owMwsNpPpI7Sbxb
         bIvdaZP3UG38pyZ/GRjwTq08BrV82F4B96NA1w8DtIhbH91rzcrVxkRWkw05Hb9tHd4V
         z0QAVFChGj3z+EB+FHtmVHiQgnM9pkNunNe3RBoU0T3GHfMrfKQNP2a6+6MmSqTzM4xA
         mBIA==
X-Gm-Message-State: AB4q+uG887NXf6VCqEo/ApEXZCz6syu35OcXEB/2THAQmDblzopGxaPb
	p92BRnpEXkrybtzPTflqeWIl1tphx0pzV0jSCvSUwZPUmTVoO7k0pUzMzgkl/bmYFcvRm81590W
	DmMomQ193DMxfGVEFIls3zTauK9k9DXzT19VcjVPq2x7g0AIy48uYgjsF6RLz5a+RuVKOgh2c
X-Gm-Gg: AZFdTZfwQn4aQ8oX8c1C1K3IYSijM+dYZSurMWtCkmWofVwmTwn3pLLrHv7rFeSfYv8
	aKGN1h9J7sVPnvW2xVjT4cTdKgG5YISBg0lMbdhg4lANwi+zQdizTK+GBEys1BV1jvbbkR8toag
	zJxdtXLGcROqO7z2z7gYSAIEdbzLAFcEBmLe1pjGlN8EKfANXfCWgQ99gcwg6ItDVMIUk3bKKTd
	Y/lpkMY7wblkl2SrgL9UcuvRgG0ygF8uR/LMnrHop0yiGGthtEut7kf0JRq0myoQOdHzrSaNDbW
	BBe1lXeip+eoH4MF8DwcM1fb6ypPn3jbZsbvzA1cxGA0ORzy4BX4yaHeROI49UNtaCR8AI3HlDC
	wjCFudn75bHEEQyU+dn3PiUYF9pmv7RVRr4HHKJ0fn0neams3KUH23NNcIhLEFMLOgfeZBhWX4p
	w1laiH1h6LJJ5Lllc3qhDb54dO2aCT2i5eiZORmU1/kZpGUeFuRFbg7CEzPowzlW8h8SalPhtpx
	cGJrBWDQGFB9w==
X-Received: by 2002:a05:6a00:2e03:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f210609597mr1152179b3a.26.1797498160435;
        Thu, 17 Dec 2026 01:02:40 -0800 (PST)
X-Received: by 2002:a05:6a00:2e03:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f210609597mr1152141b3a.26.1797498159958;
        Thu, 17 Dec 2026 01:02:39 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm7380139b3a.4.2026.12.17.01.02.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:02:39 -0800 (PST)
Message-ID: <99dbd251-e7e6-4fc2-8f46-527bb2a5f1f3@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:32:36 +0530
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
 <sashiko-outbox-272366@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-272366@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23a531 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vDOcSIIOjpO8EeLAapoA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX5R5L+BVRKofz
 k2fXXWVMAVbJe6X9e3bm/cv0ydcCTPee6T1L7QrHQYoCGcpzRe06kHc8QwBXz9dmBR14fq0lPX5
 3QvKMmlZ1CMgMEyOaIcH8En1ijTvgi8=
X-Proofpoint-ORIG-GUID: NHMMlYScXnjZ2MIhOU_s8MCfUTpvOO_A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX0kAgdlLTB9l1
 72zsxBQDcKaZdrvfZ67BdzxR/FrKL5+CUlmxIdam9ifHscOBiQYn68bAgb38qmtXoFzbcOWIK6L
 9NRr9FORlUmFpHlk3gSsIBV9gcFXak+WGJ9/XPWRWpszOO6UnX39lH12uhzL/hDi44Qg0nxdDas
 4rhNKcQimWixvlxDGlwxOdaUWk26jiYBfAGRQg1nd0/mS1QHh9KgKP41JIO3aGRd4Y0V/aCwxJ5
 a9rG4GNz2uQNsS0lBZe+VWqAPRam79ydyckG8l8m4duGo4+X2TM+EdBt59bglKjVe8LlMvyD7Gg
 4n+LywEigLXGA35dvfqKhFHwsAT6OYfIVJDFE2Gt5EAQjGXHDS03Nr8eTLkwfdonlE3j+1Eae13
 mniNn0/Kp1FR0nhS3BQzlZ4Q+3FP61R1mtdPN2JiiGG4Td6ayHdbOyI+mhLnu35YgbzefEjHeF9
 eiGuKlVPIIV8AoL721A==
X-Proofpoint-GUID: NHMMlYScXnjZ2MIhOU_s8MCfUTpvOO_A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170035



On 12/16/2026 12:52 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: qcom: routing connector@0 via EUD breaks UCSI
>    without qcom_eud
> --
> 
> commit 4b21518dffbc4018c80ce403793cb580a3df0bd6
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add EUD node and route USB connector through it
> 
> This commit adds the Embedded USB Debugger (EUD) node to glymur.dtsi,
> enables it across the Glymur and Mahua board devicetrees, and re-routes
> each board's primary USB Type-C connector high-speed endpoint through EUD
> instead of directly to usb_0_dwc3_hs.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 2e347c7e8f432..357457ac20645 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -2550,6 +2550,43 @@ mdss_dp3_phy: phy@faac00 {
>>   			status = "disabled";
>>   		};
>>   
>> +		eud: eud@fd0000 {
>> +			compatible = "qcom,glymur-eud", "qcom,eud";
>> +			reg = <0x0 0x00fd0000 0x0 0x2000>,
>> +			      <0x0 0x00fd2000 0x0 0x1000>;
>> +			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +			#address-cells = <1>;
>> +			#size-cells = <0>;
>> +
>> +			status = "disabled";
>> +
>> +			eud-path@0 {
>> +				reg = <0>;
>> +				usb-role-switch;
>> +
>> +				ports {
>> +					#address-cells = <1>;
>> +					#size-cells = <0>;
>> +
>> +					port@0 {
>> +						reg = <0>;
>> +
>> +						eud_usb: endpoint {
>> +							remote-endpoint = <&usb_0_dwc3_hs>;
>> +						};
>> +					};
>> +
>> +					port@1 {
>> +						reg = <1>;
>> +
>> +						eud_con: endpoint {
>> +						};
>> +					};
>> +				};
>> +			};
>> +		};
> 
> [Severity: High]
> Does routing connector@0 through eud-path@0 regress all USB Type-C
> connectors on these boards when qcom_eud is disabled or not loaded in time?
> 
> Previously, pmic_glink_hs_in pointed directly to usb_0_dwc3_hs, which is
> backed by built-in CONFIG_USB_DWC3=y.  With usb-role-switch on eud-path@0,
> ucsi_register_port() -> fwnode_usb_role_switch_get() resolves to eud-path@0
> and returns -EPROBE_DEFER until qcom_eud binds.
> 
> CONFIG_USB_QCOM_EUD is an optional tristate debugger driver (=m in arm64
> defconfig) not selected or implied by UCSI_PMIC_GLINK or USB_DWC3_QCOM.
> Because pmic-glink and eud mutually reference each other via
> remote-endpoint, __fw_devlink_relax_cycles() relaxes the fw_devlink order.
> 
> On -EPROBE_DEFER from connector@0, ucsi_init() aborts registration for all
> connectors on the board, including unrelated connector@1 and connector@2.
> After 10 seconds (UCSI_ROLE_SWITCH_WAIT_COUNT retries in ucsi_init_work()),
> UCSI permanently gives up and leaves every Type-C port non-functional.
> 
> This also breaks booting the updated DTB on kernels predating b18b71f3f5f8
> ("usb: misc: qcom_eud: add per-path role switch support").  Would it be
> better to keep EUD disabled on boards by default, or avoid making UCSI
> depend on an optional debugger module?
> 

Thanks. The EUD node is already disabled by default in glymur.dtsi and
only enabled on boards that route their connector through it. The
dependency of UCSI on qcom_eud is intentional and the same as on Kodiak
(CONFIG_USB_QCOM_EUD=m in the arm64 defconfig, noted in the commit
message), so I would like to keep it as is.

Thanks,
Gopikrishna
