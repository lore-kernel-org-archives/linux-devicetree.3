Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998017;
	b=d/hvRUcGrJ/NlXU3GAvU8SZrzfwAMKcCcPnpXZH7iJoG/qKrHvKoVwPzZ/yZAps1bIyQ
	 WiLkkBiaCf8ba3e2b/YGWnKH72bkisR2DB+xsW70q8ZYvpjQ+jv24M636tE92ehK8nqeA
	 jiIo1WkAunpeTpcz/MD0cjc7/gZ57tf0q1SaDemc6XEk67cmkRlSmwAbpcHDXMhgWrL2w
	 1FUQtEXt6Fs+Z+VpDvUrZQnDRuWLznTqxXulaSYPyn++hQuenlQvpzdeAIKO+2Zp54V3n
	 b5xK98XoLLuyg2dVmW+z38vdCcnRe4OcCAXWO4L1wWGYaphzxzDzXJ4spdI16vl/MpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
	b=A1NmXyLBWyU+jsAU7a/P0nYNDfBQXj7WH9PrARtgkGqx6IaKfUkSCgRKzygZU57q4W12
	 Ye3/hz3/KkR54dL/je84RwO8kikt3XaIXUVdruW5vDnEoRlNst/moMMw7tsWVfLPtB+5D
	 ZqsNg2liT7dQ54idDVEC0BWP3E1tagW8O9ZsZQIZbxq133YAvndFIPfLJfuOkHU8VhF5I
	 28IqfPFAgy/oASGnSb6EVN3LZtNQU66cbPXYllZcaypa/MARHgmHykIqBVSWur+ZquAYQ
	 TY4Vfix8K/bJcduC9f9jLPaPHBD2luVvwaBx9eiN3F3mBsf4l+UAEqDS6u8GtFhJlRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/M5eiIh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031AE606A688
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031AE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/M5eiIh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHYO3882516
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=; b=DCzJ1+SEl03VFKTJ
	xovgsMKK8HbDvqHvirHf8p609C1uQmoPcFrvcxD8gwzIw6jsHnx7YgV6b0Ly3pHA
	0+AU6ll3zDnMmiuaRLKmEtJc4mmkod6656i2qpXEMiGZNnYl0RiwxnFqYVRz4tDc
	LH4YFANV+r/XGzzOoHq8x4QIhZ6sUtcfDPGDXo+RtoB8Fqpm6V+LR6nBbZS/BsZq
	6fqAVnB7ILy8zXGp/iEo8vGPWHDmNaa1Xw0FQUWJl/PMdl4sFnu+WEy7pN9cH6yW
	IwHlmn/iXUSwNuqQZUSAiT1iX/AQwIFyIy5MFIylmFR5ye3InJgMpQUGHP4JNVTM
	2ST+Cw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1kbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so14253241.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998012; x=1797602812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=Y/M5eiIhDwvJCdPKZ857innBH9DmUFLM1BLVRnXPxRBDKPhfosPhtsQBmwl6RuoZD8
         IgjtzNckNlRaFiwrgofz9XHnrsVH3l7S/HEiaRIBH1qSw2Ds3Vvb/c8S/spLtCQ/Vdoo
         WKWnJct4R/2sXzY3zFiXISQ5pPRnHJUTkZjBcTmPgHuGfpt9m20J/JoT1YvIpHPKo4PQ
         YSCkp9W283y8NTQxLV1lrGYejNxLHi65CZbs4cjSajK4u0iAiNyOTrwPJt/9HCJrKsx2
         UvH4PCNYZ3Hz3C8trvRm1Mpt+qT1ecZDVsdR+ASX4bRTCBuOy4CQSgdCU4Q9v4U5GXzO
         Ir9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998012; x=1797602812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=Z2dJIZh/c+E7iQjA7BnZDy5jqwz9Jv4KqQsey7M0lPyeMbvdH2dSsBJq1oDYSderH/
         LNWnsKz2/X/aoyMpfqofAfXQtdKxkuuPv6DZlbnoQchHHkZwXyzKSARs/k4a0wj1O4nl
         yNaSkWBPySx28WCeWFLaYyAwMuZEd1jgNdX8mXuCb/rJE1HxVg5kLnG9CpWUgqRSFcYO
         ckxmNSHdwWhP6bCXsPmKf9noL6KpbWvpF/wqaXmXBsJGps4Iphm5qUGV5pdlA2VdFnvU
         xxIcbbxjnhz02eN67EXxPbDZarTw+3+LaMGaqQeh6sG5f8JnDKkMrN+5ooTkTOPPwnzI
         1Pfw==
X-Gm-Message-State: AB4q+uH9vcE1pzUDbUeZ+DKAUQh8NPWisnXvTA4eX2cKqj0//HTQVSH/
	CSjQC1wFOLtkNQLm7qQENYZ1XRqry5me7CxbcBnv/gWvXrKTiLzu3cdnousRhb+Le8+la5n+Eja
	/mP4uOyfCRqITO6Ij1VzEfb3Qen20U0dUQLxu28alUiyirIRAoxFrsyvcrOuxV60Z
X-Gm-Gg: AZFdTZdV+ty6miVyc3iWge5owOmcbZJhnUr/qMgdQxs2Q/0ivfqpbFjtSMbDE3Bt83z
	DBfvzHLmdic518Va2525fEe5QPuWEx3Lm+/gL+kaBDkQa95iFODY0VndT2vasWJc8NujYMv0GgW
	s/saKCM0EErpBajit5Wtw44Khl8tG0jsHG22AOEvewWt8jOwMumSiUTFNYQkXgkKi0R9IQ3CU/8
	yA+Nw8ijTPqhpgC7f2PnXgJfZoHMT0WGW5FgdZbFenwWFjzvldck6YYqZo6lI5rD7FOBhhT2mxU
	EcggMkDm/D0w4PWMMy+Tiq7p7f6sILsujShDv5G7bX97Pb40NSB5kV5zvRaIKlDGNHMYNb2Qau7
	bUaS4QW12eHEI5+X5yewFhWURdM2wez7IUb8Grvk0Gwd8L+tjPbR6xAw3FTLsWF03I5m90Jk=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027961e0c.5.1796998012189;
        Fri, 11 Dec 2026 06:06:52 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027879e0c.5.1796998011465;
        Fri, 11 Dec 2026 06:06:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae72bsm85251166b.51.2026.12.11.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:50 -0800 (PST)
Message-ID: <19cd05c9-f7f1-4292-8239-68e87ffa20bb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:48 +0100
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
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250-lg-timelm: add SW42902
 touchscreen
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qgVdiXBQ-MmVaC5WnouDS2fjQ2c56IKV
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c037e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=Y8ln4-QtFXwO-0fGEvMA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5dVsPzKJDG6d
 TVWKJlD8nsiRpf214abypTwjIRtwa0IfDTFSMNNly8QZbZ/ObDCq/68rk3giY8V+2gK5uVDAvLO
 nBmWn7SdVRCVW335BAfcmV3UE7Ww9043NE/G1BqcG5qeL1uu+OUvxrdnjM+ipmHnqPn15DO0c9k
 7gt20kuo1hi/X94wCe6rtz9e0NpSQSE4kvGgNtKDtmMLFKbXUGYQRxttpfg0esVw+oBzdSOmjAU
 0jQ3JKLjjd2fuoynPAqZSKiYWDyfzn21bI7rUZ0bWk10DkjyIRDPZMdLlBri6tz1eBLk41jWMSI
 ERMreGYF2uklzOysCBFzOeKjS4kIPwMH5ZN5Nxr8Xqr2BbAXyKwxchZjLfZ24mUBipr68SZuAKh
 g7orW847UfjH2xNAwE198ekZDu13jjT0MV5Lt7suTna9GexckSQJx+vCx1RWq4zwNKsajrtPr2E
 0z0kmoLFQbwSzdguk6A==
X-Proofpoint-ORIG-GUID: qgVdiXBQ-MmVaC5WnouDS2fjQ2c56IKV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7C6BqU5EyQJ3
 muZgKj8CAMqznKaG2az1D3CSHJRWG9jqu2Aku0qxACI694wQkZRsnOJrsnSALcetOPXq9RAE0Wo
 ZeRb8i3zexEfqD1RWlNWZrilvHHbpz0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the SW42902 touchscreen on GENI I2C13 with its interrupt,
> reset, regulator supplies, pinctrl, and native 1080x2460 touch area.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

>  &apps_rsc {
> @@ -461,6 +479,29 @@ zap-shader {
>  	};
>  };
>  
> +&i2c13 {
> +	status = "okay";

Keep status last, please, with a \n before it


> +	clock-frequency = <400000>;
> +
> +	touchscreen@48 {
> +		compatible = "lg,sw42902";
> +		reg = <0x48>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <39 IRQ_TYPE_LEVEL_LOW>;

interrupts-extended = <&tlmm 39 IRQ...>

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&ts_int_default>;

property-n
property-names

in this order, please

otherwise I think this lg

Konrad
