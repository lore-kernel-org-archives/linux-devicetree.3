Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209658;
	b=QYnKXMW8urQxFvBfGCgwkp3aMW3VxqV7b1aVGXG5VnHs2q9/cnDdksFVpyqgFBgYA2qe
	 XbW4GICZBuMMtKaQbS+cjdNUbmG3Amrc3lSr3H75bIGyTyqm2uNcTpGGzBPcbpEFqpNRQ
	 0bw1+ErffEHvL+KXHgab+kUrp1zrVv6Lzovagul7FNqFqQH7SNybnaEg60uYVdDsra3mw
	 I3UTdhthW/MXq3d5fQWQR3Rx9icywjVjteo4uSG7m4OF3guajUGhrRDnW5OfyQAAWRSvk
	 eHn4mqZpnaciztGAnNwWgmQKn+oOfZQpB2v/faWUZLtb/MSzZb+qH/CSRTXWRwkMlvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
	b=iMgnQaehrzAx6QRgRtm9QiR4X3r/4+pZVDWrejqCm/xaqHNnFvc0NSQO5CJbyM69JiJm
	 SmucG6TbcAAdfWAGZs81zLDUm2JUSsZnYcLluwLS5zUrGeQ6QXBFPVNFA1RKHZkPRLtOO
	 N4Un7ImtQpOvF9kaKYmECIXjf+Ig2T5VFOzT9oB42i/dwUv8M4bsxBaSYr0EdkGvpWd/1
	 yoB4WxfjfxnXGv5MMsf9YG3iFuDmOpxeunK/Vm0w+03U3YhQVQGwMLbD/3GT+MtbQJlKM
	 jiejJ1tN7+InefSr5JcxDN2STNTzYNWzLhL3zLaZL3a6q/kLGnx5rDzCA+8i1Zkw5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8166606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8166606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2dPu848594
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=; b=oBx15SaWDdABfNZJ
	HO9sWzXk2nC0PQNGBzDpM1n0r0UWl4lkMHwRDeLdOCNcOoL1cAeOTRWfTBmi3He+
	Kht3WQGqOrIFg1enrXWkOM16P4JDLlaAEYwpkGlB5040dk0+ZAY+A0k+kv1rfhIG
	mwGy38KP49E/MS0D6VGCfZ+y9GLZC1+NGiSOZJoZsfLaoesAIF1U/TqyOFYHbrXN
	fYwCcF+is3/LoLBGC+7QNi30I9jOukPOVHYyEvLM2Fjp1Z/+zyJHeWqz38eLTvki
	zj98eNut0r8Uh/lMLY3QkYqhAxMZxjHh+GcB6mxyO1W5PeSQOVSHR0bhxqJ9weAJ
	FpaIuw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4300sx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:07:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso202898921cf.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209656; x=1796814456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=Qu3KUzjAcMYc8Hlz8drwQa3/yzqO7gLFqiBXUC3Mk9+7Euij/6i/hjHdOr2Nye4PZ8
         MZKflZay+m9mr9eoQablqxeneTaksSkb2rDAb38PgmeMOBIpLFLEtTjEf2ItM+AgRNO3
         xsSDmbnjymEc2BKmnOxIkiL5C5HyVIKfOOYlKP55SxTI2fDMHHFWRXrl0IC44KaqDAti
         iQODDHcY0GpANNUjWUq38V9ytENx9S7yjHgpOfsQiYoEqZEFfweHTrXTqcyf3UPjc7De
         F0UT5YAuGhJhV+Pod9lpAkEsJeZmIPmcZYAfOmNGroSmvdv343j52tLYf6xkJPeUeaDp
         eyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209656; x=1796814456;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=gdWTHjXWQvYIqQeH5lSvcbtf3+77seoJHraytE2etAE4QVJLhKr3tfVuBr19gQ9Ir7
         FE+NjTPi4IJuu4SJgD72YeSxKAvllaX0R07A4NMANSRGl4B3092U6s0/pJnHavYL75W/
         KKgAoNEmK93LRL4OM3nja79Qi6pCsh9qofBkHLJq2QA74eiGMNLM5psa/mYgoO0UliL4
         V613oIyIhSBG92JHxShCo01/KtskO2WhvHXluGbDq4Ym2LOiOyJtw2RDgPVZFfQRMjgj
         J+eLX/8eufyxNf4SNps7PpAagPL7TA4fbsBw2ZgV89n39z2shMOlgd6N+tV3pnqsNsfF
         j+Aw==
X-Forwarded-Encrypted: i=1; AL+hErGY7rObUwMhbYvq+JPPOgchvHhmWrpGu68yHCxT7V+rBOE/RJ8FthvvFmQZVAerp+6NXRXr46z1EVyn@vger.kernel.org
X-Gm-Message-State: APuU4Z9XLn1Ca1XY8IPU1NjPBZuiVg2ETBK2yhlGf7K2xrnblTUXyG3f
	2nifgwyiQtAzz3os4NSWVsYpqIVJp6PjGK/vRIIUtV4lRKwgjqKiSMuc4yY4hMRZ8gMnwLkyB8Q
	4jGFGlr6M80U+3m4J0xjfr0pTYbGuiABoPePaRup+dbyqwSM32K4WaDnOoJw6Cdm9
X-Gm-Gg: AZFdTZdz4ETD8qyHDJvFSmeFxk5i4oFQ1n7JzC6zKTvsbl+hWxjwLO9gVc8mEI2FfWK
	WMGmVD2sQniPuXqKT7OA6Wq0GNtu3GDklz5vaCyyKBQNaXfP57kKOi+TLp9ZUZ6sgP6MSJ1iR2J
	clSzqXQHcSk77arP/LjFXbxIuDsAokQ1rtwHbOEVyWITWnpsHvdR+SMXew5SQjNeFVT4yE3Gf+4
	C1q7AryVTMKihq2+4RgiSLDgCJUSgm4tA9Il7ZS8NoVg/Gz15FiLxAYpa2iYyXfjeN3k8v8S5Ci
	uSseeKWr025eK5tG322OdsGYA9HR/fFcHxRSn4rlnKznmK/h2YVDRPuzhRsekHF2iHelMOe1pSf
	CKqAuqXMoqj0eqYISTlq45dHX4WWLGaIB+qbt6+O4sNyl8Y+MKzejjaR85+qytiNIDbKxWZVbIK
	3gtugEzLzxOhnEge2TXB1ElhEYA/XyhiRBeNuQ
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784257141cf.67.1796209655842;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256571cf.67.1796209655330;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm342719056d6.45.2026.12.02.03.07.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:34 -0800 (PST)
Message-ID: <6b9d0449-102c-4373-81eb-68abc87122d1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:07:25 +0800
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
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
 <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX+PP/bgbSP6Yy
 SEPX58g6BR/6YXMFQi1nSJzL8JPD7yCFCb1ZNLIm/gYBpTI9/Sn8x6qQiTnJr84KDVRZckXMwKf
 ENvpQ5QTQq5VBTUzSBok+wI1YMKgqwgQtlVT3J9Wuc23xc+6sE4KJoe+yjui+Pm0/WzHAe8aQWX
 triG93dCQjPUNvypoxrPdo4alvoVGpdz58vVOSS2tmBAHnk3ynMotvs0pNzHtjY6WxPLTOBll1v
 yFh7X4kMf9qbq6nGoVuTitZYczp1a+GwKLTswfjdLCaj7rV7VQdh5EZgbQ4FcV3+zdImXsQ3P5Z
 4lyJFzo/cTWxhJBDse8gSY5S42U+n/i2PzR8NJtVpN5L86x1TTXlzeNmpr34pP0H4wUbk5wt4GZ
 kUKmoFJS/HF7nNwSrK6aTxLrMVZsA/fgxoEERPgLl9CAya1dSuXjy5+T/4nMnDK3izHHaUKuC7t
 y9b2ns4+Xfz6i57yeKA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b0ffbf9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Gt2iTHt2idzIfhRJ4fgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX0tR8xT6DViZz
 Y8CbZBgfiHoMm6Y94eYKdp3v249IVUwM4+LFcQlo+TSzY2ZNO3Z31JJ9ChD5WGTL1fmme0hoGzQ
 8qz3J6NIWLlkojLpLtOrqvQkeGesmxk=
X-Proofpoint-GUID: d06VeIp_waSNzCQXL7lVS67YZYng3q1y
X-Proofpoint-ORIG-GUID: d06VeIp_waSNzCQXL7lVS67YZYng3q1y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

Hi Vladimir,

On 12/2/2026 6:56 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
>> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
>> connects to CSIPHY3 over a 4-lane D-PHY link.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++ 
>> ++++++++++
>>   1 file changed, 71 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/ 
>> boot/dts/qcom/sm8750-qrd.dts
>> index 
>> 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> @@ -7,6 +7,7 @@
>>   #include <dt-bindings/gpio/gpio.h>
>>   #include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>   #include "sm8750.dtsi"
>>   #include "pm8010.dtsi"
>> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>>       };
>>   };
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy3_in_port {
>> +    camss_csiphy3_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy3_out_ep>;
>> +    };
>> +};
>> +
>> +&cci1 {
>> +    status = "okay";
>> +};
>> +
>> +&cci1_i2c0 {
>> +    camera@56 {
>> +        compatible = "samsung,s5kjn1";
>> +        reg = <0x56>;
>> +
>> +        reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        vdda-supply = <&vreg_l4m_2p8>;
>> +        vddd-supply = <&vreg_l2m_1p056>;
>> +        vddio-supply = <&vreg_l5m_1p8>;
>> +
>> +        port {
>> +            s5kjn1_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> Drop 'data-lanes' property, the sensor does not support any other 
> configuration.
> 
I wanted to keep it for better extensibility, but for now, I think it's 
better to remove it. Will do it.

Thanks,
Wenmeng
>> +                link-frequencies = /bits/ 64 <700000000>;
>> +                remote-endpoint = <&csiphy3_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
>> +
>> +&csiphy3 {
>> +    vdda-0p9-supply = <&vreg_l1f_0p88>;
>> +    vdda-1p2-supply = <&vreg_l3g_1p2>;
>> +
>> +    status = "okay";
>> +};
>> +
>> +&csiphy3_in_port {
>> +    csiphy3_in_ep: endpoint {
>> +        bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&s5kjn1_out_ep>;
>> +    };
>> +};
>> +
>> +&csiphy3_out_port {
>> +    csiphy3_out_ep: endpoint {
>> +        remote-endpoint = <&camss_csiphy3_in_ep>;
>> +    };
>> +};
>> +
>>   &gpu {
>>       status = "okay";
>>   };
>> @@ -1081,6 +1145,13 @@ &tlmm {
>>       /* reserved for secure world */
>>       gpio-reserved-ranges = <36 4>, <74 1>;
>> +    cam3_reset_default: cam3-reset-default-state {
>> +        pins = "gpio109";
>> +        function = "gpio";
>> +        drive-strength = <2>;
>> +        bias-disable;
>> +    };
>> +
>>       sdc2_card_det_n: sd-card-det-n-state {
>>           pins = "gpio55";
>>           function = "gpio";
>>
> 

