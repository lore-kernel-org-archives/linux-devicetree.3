Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036526;
	b=QYObYRLEUedsXWh4IyrutaeLrnSwJik6yA2INIgtBA4nskVEvLx2uKXJvPnaRcESbb4T
	 /pivohHKZaSZpYdq2gkqzgT052CQpRZChPHrORPDl+0JkTdgrLWD7HDlLrHThkJoaB4hu
	 /hhjmsAsSnNpFUTOY0oOaVZ+u4laRactOOlm7JeGrn4eETBlPVpA8PTa6BiEKM4JA13M8
	 MWW+7uX0tnjmeSrsh201JNilfMpUVExsZi8lSPrxSGIsoQrLAwPJLFbpq2wyuf4LgRjxI
	 U2HGJTIpMUw+RrL0OFpxehX7Th95+QYiCgUa7IMlovlIkBehzsHu3RS18hiyyYM2X9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
	b=fGlDrxushhUDAKgWkSEwrUnoCQ02gkpwq8H1ywee+2atz/v5KRtQFYP/FnoGlazMJbKW
	 t5PatE5UskbSXFYYGmoIxwyIZzPj3G4B7ITbQo0Ttkvd8reef3+owvVymlaNkEdAFnrWd
	 F7J2D0P5l/2Ig1h9eCROAUY5bQFAyVGOTuuwPNz2m362waiVjR8vTpioW65z+Y/tXfvJ3
	 W/jLfhqzoI1eM7Yb9fZQlovsUnkZuQl9LlnE4kWZSeVXGljZiWEeD/IJHNW4ambjazh45
	 Bor/E6OcsR2hV4s1NsEctRhrtFMwNtYgUwnFZIuG4FX6lU5PtR2Uc/JPlst+DuYLkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gfB9hpyY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DLjbcoli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74362606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74362606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gfB9hpyY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DLjbcoli
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Up7R2375729
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=; b=gfB9hpyYyrnBJ21k
	/2W9/h5NqAxaXiyFiYPnPcwq2JdTr673u8qE0uXMCuYHAD3yn4nULbGRNdzvQGPI
	DlKEkfeznTn/tf6NqV9ze3unZJiBbzlmGaPTL0BEF9nLvnawek7obM3res0UzViE
	f0FcW8PaayLgGIRFgsYINNtV66oLe7q4BYFVfH4IR8w40xixhIJkp8ZJDK7l8hot
	SWGrMET66omYbs4VR1DO1BO39OycR/rWPua0O4ISgqcQE825Ajd0ZLJUklwmHE+b
	QGBvcAgRNLbmd5CMomYLMl0XugQV0QwwQh+LsYcNJRUaNUrRqAg36YjKmtDHwFhK
	y3Zrkg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0re0t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:02:04 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d1f86515so361814137.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036524; x=1796641324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
        b=DLjbcoliOLWR3TRvFnpGmaXxPcWN4/DF1b4JVp1l7Mu1X15p1o6/k/Vcvn+JccODda
         6cP/RCTUnT+pB1NQApBdLBvVKXebVaXk04XO/9fQz8N4KUjY0koBT+/ruCXFYUvvqgsz
         9k1Fya9bN+v34HzuYGw+zZDZSz6pWFmmziT1WShXf8LfoOsqGImUXjJyarcyPDwxElwk
         ahtXkWcENRbhDxPGtPH4MU066nC3NJrIbZYhaghwUunnjg+xfDaQkOfwQqraMPqfBVkF
         fQbGm94rSbw7tueQDM1uBR6i+0sc6kQK4ZzOQVOoxo2P8d2PpShyEEPhtGJ6DmPe4B8m
         hmpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036524; x=1796641324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9Vm+3dETa8ZAAUe+w01iyPyeiTpFPL3AT6fQhk0QNQ=;
        b=JCWtALZ82bhByEyFQZRVelljbDuyZ/Gked2wGTRSrK4PZ4R+85QSQDl+EpWkrxO2Vg
         Um0RJzyz8r/QAFejydq6nsMp7CVRKyisC6u9AIS6SfoAMkaKiB/eiylQjnky5qN2IMTd
         8slkRKMMfmSLM4emlsyWvinEWaqP1h1Me+ozn2NZW3yCaW69QkSGjI2buE76hNpdiynz
         D+/7Bl5b2Hp9JogsP61HWuXE+H1mFOqobPARxiDcGleuv0QVHFdMcAVVBw0A8y3I+57c
         4NDQCzvVsivtLLycBfPJc9wGXUZPIOBlrW3k1Nqqyn96XO6hygwVJG5r2DnjP/5eGPWu
         uoAg==
X-Forwarded-Encrypted: i=1; AL+hErHlJQ+8XVq0tkJR8hVL7OJ3uqOZuAYIs7Ixvp9Ipkoj/DxJLkZZ0HACR5bavRdpCIOILUtulCQZlqAf@vger.kernel.org
X-Gm-Message-State: APuU4Z+MTX8VrdUIDutrWXdeIH/d9Jp4/cnyIcg24puWh4pF/xQVmkmc
	zOXiT7fVtWgYNasV8EHaEVV2Sz95GYVP8bfmW3uVSfM05oqzOCsT6yewxhXvvlD39aSuEcWU/Lq
	HmERaY7BPQBuFx1Fv2wJbeQ89QoH7eoUqBl1vpKQpo5XtVT+PW2jGOhvV/z62BQOo
X-Gm-Gg: AZFdTZd2URODYiKtq7g0xpNzXRdJVNP3K6CE0QeO5NYVPVIs5nYgtgjgAB9863SomBd
	/keW5KlHZHNG69vy+CrPfnbHAvi3cOadIf/c5ghImjJMgwyASCktPTyHvffYYZULdtVXxcwhxZu
	Mb9LN6/sHIVD13/qfAFMx0p8JEQPsCPpOq1ybRPxP6GZlcQGI6LGkwWly90VMRewMCKxg1r6D74
	WSEjWRXhbNsColgI12KfsNEIYbKPXgpk+s0Jv0R+HdyH1WFBtQj8qStbPHnymp9sqvdKPx+cc2o
	vlKjXwQPcysp8jpi8UrhXF6vsw8JK3u/EX7NRUiOND8LJWdmXlepC4s8569UuEzHRTBjy6czeC2
	jswYK4AKlCERulxL1QhvhJ/cBn005oEH1CdBhJhey9gqf8eMhtim0kDAjTWq9Lv67KfQGc5c=
X-Received: by 2002:a05:6122:25d0:b0:5ec:2394:ef94 with SMTP id 71dfb90a1353d-5ee8ad0fde5mr22261228e0c.0.1796036523308;
        Mon, 30 Nov 2026 03:02:03 -0800 (PST)
X-Received: by 2002:a05:6122:25d0:b0:5ec:2394:ef94 with SMTP id 71dfb90a1353d-5ee8ad0fde5mr22261170e0c.0.1796036522657;
        Mon, 30 Nov 2026 03:02:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1147210966b.19.2026.11.30.03.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:02:01 -0800 (PST)
Message-ID: <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:01:59 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: v-S3odUHM3ykFnxpRX3Ur_8PVfa1aRvi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX1ERZdNQfDRtF
 /UgMiiLlY7LgBlo9fRAgL0D/2jzZ4JxBClTg2nuCt1u/jKJkZVSa46rvomJfbetwbseUCkn5/zq
 lnTGrTR7hF8vQgIaVBeU0FGVGcq24Uc=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d57ac cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=v3K7HLyMXAJWFF0juRgA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX4B3Tkev/j+hZ
 7R5y58B+pP8D834FMnF9tYvP2AuIj/Ugel0IsHmglOy0EjReFEmLkKMllSQoUUy8WMYCWzaaDw8
 YXCvYO+Vqxq46arpo4cczeZ3xY8XxGroRPB4P134sRW/o/BPmJRZUPE/2Ty7QpOVfdzDMgxCD5H
 ioVMg+kEp/HuKiOsZvw7ysfSvZvM13tYRFoGbQyCZb54krtZU7bbUjTM44mvdszQJYzMOe8CZho
 k6bbH5gYylO35C6eYHW3p3ZU0ANyydastQVbho/WPGQTzZxxYYjbmUq41zFZX3XFO1X7WhXtykP
 uHO9j/6JYfVJG6yfguYOZt89Vv8psAyJPB2jfXu+P4NgpkHbcxtnoShwj8fp7WvKoiBC2GmfDpB
 +U0X0u6tlAMFOL19hTbDUxfXppgBZVpw85ulGC4WT7vhnbxWP04iU2HiRscoECY4zp7dhKjl/TX
 4iM6Rv1MWgHyKaYKclQ==
X-Proofpoint-ORIG-GUID: v-S3odUHM3ykFnxpRX3Ur_8PVfa1aRvi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043

On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
> which includes a fuel gauge as one of its features. Enable GPI DMA and
> I2C controllers, add battery bindings and enable the interface PMIC fuel
> gauge.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC which
> includes a fuel gauge to measure battery state of charge. Add device
> tree bindings for their lithium-ion 4,500 and 5,000 mAh batteries
> respectfully, enable GPI DMA and I2C controllers and enable the SM5714
> fuel gauge.
> 
> Tested on Samsung Galaxy A72. The driver reports the same SoC and energy
> as on Android.
> 
> This patch depends on a currently unmerged series for SC7180 GPI DMA:
> https://lore.kernel.org/all/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com/
> ---
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  4 +++
>  arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  4 +++
>  .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 38 ++++++++++++++++++++++
>  3 files changed, 46 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> index ecba5be8164e..cd58f1449290 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
> @@ -15,6 +15,10 @@ / {
>  	qcom,board-id = <0x22 0x6>;
>  };
>  
> +&battery {
> +	charge-full-design-microamp-hours = <4500000>;

This binding:

Documentation/devicetree/bindings/power/supply/battery.yaml

accepts a million properties. Does your downstream tree give you
data for any of them?

Konrad
