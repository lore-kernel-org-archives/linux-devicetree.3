Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602890;
	b=aOy7AUTKpuD9Z2nJ72s0jbEgi3aRwVM7VuPjaXU2mkATwvm560y8R3qn7lONHG82YoFc
	 PsBVaG1B5u1/RVooOynCjKCZZhJtjsteeGC1yapaR7JzlwQVU6aQX9nIc8y1PidCOb1AD
	 I/BsKPlAcn14Wb3ibBJE7rkDxJ+bfA4dZVACm7VUjjKaIjEh8aV2PGAU3DzDl47TOnp1K
	 ihbsetnxMlYl/sGKw42nYhGdr855QuAneyVI8tohWUlaTrjE02zBRsfPBxwNyDEihd8PW
	 gqMsWT1AMOxKfRP4hdXpQlZ9SmR2xceL+QpemHDIpH7iMSFxtXtMOqDAJHzp7Mf19KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
	b=Vu2HwNhogClVrowmqv3b76eIKGbiHMT/zbblq0mpQgTN0Cqhcb+qQ8pshiPGaYlctiUk
	 JxMIyIpIGIbo0KsABcNcBn9h/cwmmFFhZ64kLFW65KScRazVhTcBKYcto+mplBNG+zLp9
	 VGDiHdlBlRd7ciF1pjsuj5/MzZ35kx0vrTSvojwbX7jo+jIdDXIrKE3lKLoN0sLWbIe5O
	 VozTPEslCS3W2vRRgJ0Sfx0SHnh1CRvg5AUi64Mq1enXJQo1VJ0OYsoI98bBFLXwGYbUl
	 5OERBIrqSsaBaCQtGsW4Y3S7Gw7NeSUnMaSoA+IsqPJR7O3Jtj3nzTKDZOH8bPwvo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmWEpsDy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxqyOJxh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7905606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7905606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmWEpsDy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxqyOJxh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmN63460797
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:08:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=; b=YmWEpsDy1ktUDgEh
	T8OpxfAPgTi9DBhIwYG4p72ivln7/BIl/ZUbfh5M5aumrkU8yvAVaHHF2gyTzIeL
	sQXo+r2dH72WSyEzigiz+UK/Al/YOBQuZ45clbbugYCAbXzcXbODCNX+iGbsw3oh
	SsUgJ7KeA7E8RjDTl/v9DeMPR3UfBjlWelH94s1VDT+ovkArgsjxYeYxJ0jXvCj2
	UZk19HrufL268mWqE6OrgP6yl6oWs+lx2pMgpy/zpcsSkNUMiaUXZc+CPuO+MMX3
	8bARkKcFaVXqtGV7/KYBsGZl5+tDmOAsDLuib0EQ5Hqy629L5r0g44/Q3xQ8uPJQ
	AYryfA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9uj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:08:08 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1d145a68cso3275e0c.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602888; x=1798207688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
        b=UxqyOJxhcJT15vjyX7mJDLwqb/W1x36Hf4lj8OzrEqq0X7ocUx6oeSYLgyEO63/rD9
         IPn1W1dDEOl+0JINJsk8LQufQtWB3KSiwCd0EMnXFol8FLjW6t8sgu98OfbM8Fw+D7qc
         PCcQBaAS4F6+l4zMrHkR6Cs4Xhp63fsY1vpQ5ygwXEY/AITAqcwIXIW5jjy7KM/V/whA
         kMOVgHtY3X7IEQ+RS5Fj3ZC7HyomwtsSSIY8ftTx6V8ReyHaLGXutW/vzthmwNDmpBWw
         vC5XWiZBJAw5CBwtDUcb0UMDDPA6DzcVWNzVQXDLsnrdPgOpW/4UFtJBxhnprS1bA2qH
         xArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602888; x=1798207688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
        b=SxvNN9A5xyabrX8HFxFPgQD8+5zJISrLr3GFTVC4JZJ39zAWdRmSjWIMbRy8IbBgMr
         ZARHUAC8KmfhFrk60B04ccsbFXWl6z/RSQ0Je0fmiIhVZqiY97/ay8FW7JRHFMkSkxu+
         NFh+iiHYuantzhnccpg1zimna15JcoNFcDTNnCKHlk1rdefYQWPaQwvoSP4ySu64HIam
         /LN31/aEBMCyyC//n3emWc71Y4rQr3lfRdVCIdzIxbq3j/BjAMHBFPjqLkQnNX6S1k3m
         EdNwF6XjBoCrHhnrNlPwMN7fv8usjVzksbyXFoOce08IdeEzETb0fEiICuLBXLqA4nc2
         WThw==
X-Forwarded-Encrypted: i=1; AL+hErHkl+Raq76epTQ45y1qswOnvDKiKi4P/JMbgLfVliDbAgYei91hewD5gcWE+ASkNYp7KFi8XQo4sj1r@vger.kernel.org
X-Gm-Message-State: AB4q+uHEifh0oqS6W5Epe7gRRCXxKG94WsaHyOyc8czEoEbBsD/MDsHM
	VDlNrvjLLdJpgahMF/uEBnnk3GlPcB9iyjsleNIXVZrriuIdeMa1zz8yjK22cdN5PYwhEH/EFXy
	67GP5nVnbEnfbmH0yEXoP2+iAd/xGhME2LdgCFLhBUPzTf4QHXNQXKeBy0bZdG6oG
X-Gm-Gg: AZFdTZdy9N49apLXRfdsfKnP32wk1smUgjYmTVvt4JZov2c2IzAvDNkv/v+GlxQm0bo
	c3UgsTMyyU/TaJ7PyXHkZafPgYDR4b7lbIpFrgDVDHd06sCwsTPva/awavUOxC8hVg6KoMc9C0y
	nKrrUvlG+4XQD3iY/UdjgyTcHw5MTXOGzRAxPKlru2NPnAsy1SwdTUUZM6wIF9dldDzHhJaDvyh
	9BiR9LI51SICA7mFGNDTgOAQPLRxWcplhvVEzjh+i6nCbAYcVOziSaa2Sph7WmNwYDnfSwmLPM8
	S8vybAv2KJntiCZHLLqRxfJhu7YhFu/d5a7tlXs+GHrhQe/R+GfddNp8Wc/d0ALqEYnQF5LNHne
	k2agkwlCp6JEiryc8vuRtVODQbe320O7yfgj4V+67RjYwHQipJC+g0N4Bz5pHDBWarfY+0Yeofg
	JAREQirQ==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2931119e0c.0.1797602887980;
        Fri, 18 Dec 2026 06:08:07 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2931051e0c.0.1797602887394;
        Fri, 18 Dec 2026 06:08:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm264028666b.57.2026.12.18.06.08.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:06 -0800 (PST)
Message-ID: <98a78821-4403-438f-8d03-afc70033b3a7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:04 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: sm8250-elish: describe the board
 keyboard MCU
To: Jianfeng Liu <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com, Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-5-liujianfeng1994@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210025628.3190701-5-liujianfeng1994@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: onGH_nlm3RMXEP1tKPqgBjzYSMTDFR_R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXxXukIDcEgwMi
 xBTy3rkB8TOEDwsBMOR8O/COqZ2/aAnXrwYN5nRYo3oHA/d6vBGcNacEcXhw4FEFZjDvdG9sqm5
 SQCQzcSpMvC8BgJdZnFueHTJlrJ89pA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXw53mQVc3c1Yx
 diRZ7FPTSYMy9POI0OInO152ppV8jZjkUNzSSssIoFZLu/8+cVCSRRSp0c7NUvSmo307TWEpF2p
 GTrTGZr2QuHK3noVTnMAEfw5pywJuapuGkfdIaIQTrBbKJIoGVOmFtKpJ2gNFwxVKNEcyqIui3c
 1A3AOCxRwMZukHlSLFKLkBf0Vi7D0FhCxt7i7vp8GUG5O1iuSmPSiapXuhdoJfkEVsTeY89K8WZ
 a0/9c06yPJs/XTjFCRav5o3k3OYD4KUpNCpB327aMKigKpjlUkNQ3o1o+lUQYJ6mzPYN1SrL1ve
 xRoHRBts0E733x0wPERNbfLysm9vpo0lqYks47nJVGM7qx7M0OEVuR2l4AsDoZ3YlzwKQK8fx/1
 Mhb63wgPY+lNj6OG7/pUHrpRK9aejSyLD9SOu8nJNWBtX3emkZkIz7AEYkDt1TF0GUlrDiQFWSB
 YKfasd0QZaGUJTzH6CA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b253e48 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=iW9w0Dh6Rr2iKeqXR0IA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: onGH_nlm3RMXEP1tKPqgBjzYSMTDFR_R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

On 12/10/26 3:56 AM, Jianfeng Liu wrote:
> Enable the second USB controller in USB 2.0 host mode for the onboard
> keyboard MCU, and describe that MCU on port 1.

[...]

> +	/* Both MCU supplies use the same KB_3P3_EN signal. */
> +	vreg_kb_3p3: regulator-kb-3p3 {
> +		compatible = "regulator-fixed";
> +		regulator-name = "vreg_kb_3p3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		enable-active-high;
> +		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
> +		pinctrl-0 = <&keyboard_mcu_supply_en>;
> +		pinctrl-names = "default";
> +		vin-supply = <&vph_pwr>;
> +	};
> +
> +	vreg_s4a_1p8_mcu: regulator-s4a-1p8-mcu {

This is odd.. please find a better name for this one, perhaps
including the load switch you mentioned in the commit message

[...]

>  
> +	keyboard_mcu_default: keyboard-mcu-default-state {
> +		pins = "gpio155";

The pin nodes are roughly almost sorted by their pin index, please
keep that

[...]


> +&usb_2 {
> +	/* USB 2.0 only */
> +	qcom,select-utmi-as-pipe-clk;
> +	status = "okay";

Let's keep a uniform \n before 'status'

> +};
> +
> +&usb_2_dwc3 {

Please replicate

5b3529401d8f ("arm64: dts: qcom: sm8350: Flatten USB controller nodes")

and see if the board survives a suspend/resume

Konrad
