Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736131;
	b=YeST0m5gr/EK4BTftPiFqVIuCZMGEmi8mgk+6XXeUoCJh/49kP+crLQmL7dt6M2XvDbn
	 y62SC0Nh1uO3PAISLjjntWzIXYeCirke5kcggw/a53TciAWUGKZa9EVx1maZlFB2PnDCW
	 SPsQ3JjcqWlXK9U8dFGxQFMu6iKoL3zc3c1z6XDljzv0lDfTZCCQoe3e5+Tlvb2iQoq3T
	 X4zrUa/lZZB2VCGCxUA7p1hIFsFJgVOXSASXPK03pUIixOfP17t5/asMN32TlKbWE30KW
	 6BhGiCq9VhqwTeHoV3jdIhnkWV2vn1CCSvdGF4FGlFLuROwiuYroIqb/I2TZHoyf9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
	b=mzirx6/gOzuBqXpLaOnONw0kBBkYoS2dIJpGNeOCsbusblTUuypZ3m8wQ1vEaW43Y8Up
	 BJxzh1Er/tLC/wG8+J0lGsR0CBJ6nQhRlZHvlx7FVnZpOkf6OYEDPnDuy0L1l5BrrzyL2
	 UfV9QsaUQ5hjXm8efFKkFfPQZOJzw5Ntj0zz1CriiTF2HibjXiPpQE9eRvn9dDZtYqOc6
	 tt1O34O3WpD4fypiflFBTiejleuLeZHWo4PghnS8issypFCXHtQvrjySjd+nTL2BLd2SR
	 Ez9Xf4DhkXoXZLQMDxlmHE0iN4VuhWWIQhqVBt3XgUQNRB3UCFlyvrVrvvKvR40AfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYaljjXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqVZI3Cr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A5B606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A5B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYaljjXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqVZI3Cr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBD4h2734355
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=; b=VYaljjXhbbEgT/tn
	pmYS3rRVp+qeOFMuoGR52+4ZmAgzpuxvriDHrQfPmhBymcCzkB7QwBg45taZgpFR
	Ls5gmG5oHI3qIKhwvmfPEMy2q1SABjkvZJAzeEmlYhvwvSUbo1zeH2e4qjuZDqpG
	3xB/fpW3s0Jxr0MYDm9irynD1lMXUcHmA4Z0efxAlAjf68QbhkBPFZ1PFk3uXZg7
	lCYZFTwOQ9uQNa9UUhwuKkCFKOja3eIoeu3Nq85GBlgLZOI8n3jUy15gqsMYC6jQ
	eKRZK6LVWFPU0E3kikI53Ll+K0HTWeHXGNRRdeXNERsv58UTK2MGEYNMBgUjNcYC
	aUaN4A==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gyrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:22:10 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921161ab1a2so14917376d6.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736129; x=1797340929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
        b=RqVZI3Crep42ALmFqQmUcWHlzpqKi9uaxJfOrj2c9tNYVQ0wcDHfNf9UGOLVB6twFA
         miy7d/r1xWJ1Scgk9wWWMNl4CI/m7+ykolEn6jGVH/CtFrfLkFuGAgXkhdJ+gnHxrzW2
         pbaJ49OMgzkNeI5gHGmuR8zfl/QRAto2nle76cdGGXQjKMpSSdmBmhpkDFk/UWAByF0L
         nJ0XK7n4zDNkwtRJDWZMu5oeMhbqY5uXKF0uWLabqsyRCBKrDaIzC1D9ga5wEDIZFuLh
         yFTk79Lii7yWZR9WIaRApQYiOYfmqOYFdHPKItPJ0VTxu+3k+FMQ3piFIm32t2NEvAhd
         tHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736129; x=1797340929;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
        b=HFbMLHglA6qTQ3PoXzW5CzWWwQXaFPqhVb8eDiY+iGgh+FpaWHy7i/czBWbP8gV9I5
         SY8IfyK2Ti06oEt1WUhuCChTPegiZIAJ2BXO6+6veFwKKqewIKcc/pChS3kyYt/i3OoN
         IOxf4whNytIuwrw1EPzPQroJXaA85ruvrzZYjIdB60R+5TKgauyMxSGYPqk6uFTU7TOf
         17W/IUZ+p0mc8U8HX2f9vnLCNmuZ90pSkwAF1jwTA/TuVJq9paGu0leHXOR09D7Aa16D
         cmFx0QytP1bkSJmzxSb0JbP3QfUKjJ7vX2cCadpmT3Iz5nRjH9nlRwjaclCKYrNnT9lu
         DScA==
X-Forwarded-Encrypted: i=1; AL+hErES+vqY0PAcetGgYE6wT9x/UKsF4GcBc0wolBLLG4ZvGWx8Ot3v2UFUjZz8QIACNLb0y2BBiIet8GO5@vger.kernel.org
X-Gm-Message-State: AB4q+uHNHraT7Hhe7/EhSU+LYV+QTasJTREcb7c0Ga9lUjKI3qX2EFCf
	KDCILu8gGCJKBMbyWeVZZhh8jPHwxN3duNScnDAcUUXv+k888WiYyATg0Wi+VQUCOCJC3aDWdjA
	z7ckJ0q2RzWg3OHqb1ndIwnOkuDaPWssUM8vxe9XK3f1WTacmysj1/OXxuiMTkc7x
X-Gm-Gg: AZFdTZeyqFhZ8OjyrN/OMxdpHxaWbYftAwweP4VQI2JNp4i4wZty+N1cWs4l/1W3fWg
	J0zQRPaQcCMzy2OggJkIH/WKjK4SPXPzpS8OaNT5Zcr6jY6q86QdhyHshCOd5ZL4fYTutcQ4pWL
	K9pxzx9bLpP9FnI9VS5Fp/MdUNG2ez6gC5KBGulLM8G4O4bix9hjy+tmV7kp9sOVRiuTFHS7NaH
	lr1xtTF/t9EKOgxUOXCk4zW4MGcwzi1epf3fvTg2bJgvR21rf0eSMHO/DI8tBEHiMr8uRlgcjR4
	PEmxHE6Pk5H7Rft6l5lPzLy+zURWC5s3lLBdXuo3ZJqzUtdA+H9U+YIxJC9vvXfR0LLdS89Zp/H
	MzGFp61df8j+BAQ6LokaKgUKAFRXRGmcr3H++YxLPWyg3A2rsaZO4gi8DR2TDxlWW2716ybl5im
	ZYyJ5LmOmqxNMcOuE2OFAd/wn5soHMQZRXaqc=
X-Received: by 2002:a05:6214:f24:b0:921:ded6:d1f5 with SMTP id 6a1803df08f44-923b4880e95mr36446606d6.12.1796736129241;
        Tue, 08 Dec 2026 05:22:09 -0800 (PST)
X-Received: by 2002:a05:6214:f24:b0:921:ded6:d1f5 with SMTP id 6a1803df08f44-923b4880e95mr36445996d6.12.1796736128578;
        Tue, 08 Dec 2026 05:22:08 -0800 (PST)
Received: from [10.111.160.67] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm113315706d6.1.2026.12.08.05.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:22:08 -0800 (PST)
Message-ID: <b4876847-1db0-4677-90ad-8392c3778f16@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:22:02 +0800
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
 <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX/oVsEIUptf3c
 hIjGNFdOrHgBUOgydrdPAF6PHQRM9GJRiUstEA5fd73bSqw3LJG3cVpX2VZR/RPZFsWpZlkm4g9
 oaCP+cjVSVaKjOPB9cXAjBPO98ZKYC8=
X-Proofpoint-ORIG-GUID: jwhWMV3tgm_6cT6ey5spAjvXIQM8qlxj
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b180482 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=5s9V_fkmAsUg-sF0SRkA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: jwhWMV3tgm_6cT6ey5spAjvXIQM8qlxj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX6FtXyljeoy7r
 DE09vBS/t9hp4fx8cbjoAm4cu/DTWo9IVMgk99uSunaCLfHkw/yKVtyDENLT3GLrO0gDZIRfc/d
 K+YM80uyD4y3n8HQwZ2Pl4atEut8/nV3DKW44v+/wsV/eKCce6dL7f3Y1F7xLeTCLLaBP4hnUhO
 w5cqYLOGWXMrFBIe1gfX/pLGzepWTrLTGU0FB9Px3OaUxLzhI1Qr6TCMSqDmplKQHFeW+hHFe+X
 CT8WQehldehTAQRVRiAI/EiqT5nFKYpsvkeVyfMCp8hWz+Hv4Lg/1v1tbm9465IPT/1CMfJRGLh
 sUkGok8ycnmlU5q813nrmApSWjWhmULtQhboBSYFGrTIIKk30v9UoykDmiYRrH2qFEoEY/mbj+f
 2uRaPauHLQqNeWwsxXZBxR3Mm0VqSeXkqRKLURr+2q1DW4FrYp8FxlJ1VHPmS4XFBj9Q8MV3AF9
 AHy+wLjNyU6+HURFf7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046



On 12/8/2026 7:42 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 08-12-2026 15:53, Wenmeng Liu wrote:
>> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
>> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
>> pin state, and add the CAM1 reset pin state, so that camera module
>> overlays can reference them.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> @@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
>>   		};
>>   	};
>>   
>> +	vreg_cam1_3p3: regulator-cam1-3p3 {
>> +		compatible = "regulator-fixed";
>> +
>> +		regulator-name = "VREG_CAM1_3P3";
>> +		regulator-min-microvolt = <3300000>;
>> +		regulator-max-microvolt = <3300000>;
>> +		startup-delay-us = <1000>;
>> +
>> +		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
>> +		enable-active-high;
>> +
>> +		pinctrl-0 = <&cam1_reg_en>;
>> +		pinctrl-names = "default";
>> +	};
>> +
>>   	vreg_nvme: regulator-nvme {
>>   		compatible = "regulator-fixed";
>>   
>> @@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
>>   };
>>   
>>   &tlmm {
>> +	cam_reset1_default: cam-reset1-default-state {
>> +		pins = "gpio110";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
>> +	cam1_reg_en: cam1-reg-en-state {
>> +		pins = "gpio19";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
> 
> Can we keep the entries sorted by the pin idx?
> 
> Rest looks good.

Agreed, will do.

Thanks,
Wenmeng
>>   	ec_int_n_default: ec-int-n-state {
>>   		pins = "gpio66";
>>   		function = "gpio";
>>
> 
> 

