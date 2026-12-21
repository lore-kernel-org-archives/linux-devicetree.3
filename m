Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854945;
	b=mBknaS0Ia7CE0oeT8b+7kQJ4OZfbZaY4hdY9FqQBQ1Rb4L5Q88q2DBAmvKv0nxjPEywb
	 +6O8F/1vSSexPfPNBhTBCarVmUU4QbiW9MpqOVw+PMNwHraZfDPBVARDrOhgqEMPJQ3tN
	 wq2g2anU6s5AueEt83Y0I0M4VXPDAgEtZA701eQI4O0vYJltcTuL2LEEMk3pg9kcwE947
	 UDEWFXsGJLe2dddG30XkERKnU6GZZ3vHE5TZNAaWH0lV6sPGtqsB7tHZgtk7Ou03lSHo2
	 kddZ7x3mgSCl1uFjucpg9mRloJtF9JCd8myuyesJ9JdqoYuxPD30fG5kzclilxAUVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
	b=3uhM6DtR5NrEp+DOvF+C/U/33CAUpzE7jqUk95uTUxJeApvekU3JLvqkhhyvwyFC2FZu
	 hcJVHARIu51tH8SPzDDGBMmhwAFJaMvTQI7Ec2frDFN0YPsC1kLdlbO0thTao2Sw37eKE
	 isxXrz0j9U8pw6Ga1c1sdDDfRIiv8VkLupZu6LZtjQ3ol29MTRkSAAyd79kJ0ehXFc+r4
	 Gt/kI7OVP2b16H337CVF48XbRq59lRtyEeNxw58SWLbCsbm1Ri1+JYL2K6iw6jWH5Ctdj
	 qNstk+utkUe9ucWdyDdmZH7h0OR/AodkZWIVaB3FyAs6QSxZnljNsFnz8NI8CFEgtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDE2606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhuEb435813
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=; b=gUnfIa71tYpl5N5T
	9S6GPApFCbeyv7ZdkF+sZvp7qd7Q/Ba6ENyp7dInLfLrQv+wg9ZMvxgQJ88Y6ctZ
	saBDvzQ85YQ95/Rl8Kvlee8pe8JZcSMzDFFf9uKKS6SB74D2ATNcn2MQL0vZTpQ6
	rvqrF8PISNsVU/fA7wf3SvJY9Yp56CIDGT2lhuGPyuhWoXIXLFzwA4UQaHAKkTdp
	+8e4H5rux9jwzp4aitC7aUez0zHpXHVQnaybDKq5R2GGx79GTYXr8lbToUkX/Khz
	zuxh+nPdQTmAO/HSO3Am2DRK8FItgRIweVPFxU1KvLOobvLgY5xY030i4pQbcJij
	t/5uzw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge82hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0636d859so157335137.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854943; x=1798459743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=c1pVrt4Sx3gH3b8PNEFNx8oLXGNGcaX00bToCClgtc0vLV57pB+S1ScS9Ql+tYqD7V
         PcX/X6k9rcUPSWHfRuNIelqkJC0UUKbRdSkMXntS53RVS2BFqAZLP6KFWGp+mH1C/ON5
         p8tVumNWNRa5pEC6p5V3hCbakQ5U5Ho7m4l5wyDLxadTn+Cidz4Ri/MSwFNiwiEr47tJ
         iUVv6jV3xOUC0GXS+lWr618XknrqhwqjxCIiUwEPpyqqNM5JWve72VvL/OC4fLJ8y6Tp
         ODbVVm11IkFU2TK3sAeHDsYiCwhEHkt1MDMe++B1hDc0mc4GAIsaJKj/xINZUZomKVug
         kJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854943; x=1798459743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=piBhswAdVMMey80kwkVGo9fNGo/sRYg/F//JnxhWFMjlCEE6BDez00mMnT9LVWBHvW
         BmCuW132zUTH6xFDFWAwl+f+A0DrASYowfNv8WJL29OTgyDe9PgyWgnEfP+rZXUoDEoh
         1bijLv0E5nGS1HxB1q7GClbpulep8T84gjQf5sHVKrs7RUeT9L6BqeU2EDBrvslJoxdA
         nF0mgsfR+hBLAD2t9iDFGcCmMXroSB0SWKHmdXhNfBQgnkP5QBInTacWWH+eNerL/yi0
         yN/VHfyQUcKruX0krH1FMfVMdxtYPGkzGwZsUdyGtyHMdIhVrKLh9esL98wCyBojd3Gx
         YPmA==
X-Forwarded-Encrypted: i=1; AL+hErFTAVuGIbR+MtMFIQPejV5+uIq/VuLiplpEryhFLI77SUtFm+kXir2TaPfWKO8karN9WWSq2I6P55Zt@vger.kernel.org
X-Gm-Message-State: AB4q+uF7i+a7wPFXer3AnwfQv+BEmsftHo1Nat9vcExZOKJ7lZxmp+Mv
	clsQOzQSBbRIUr0xazpecYMXgZxLv6CAcyak+aHEedcOJNTW4cdxIJA4a2i2qiTZVAT2cOtIxz8
	EZlCrIGSdBcMeQ4g0XnyIZrJLks2IRm/aDJEx0Jzy7wJppW3/0gFjNrcwwpgnmFPL
X-Gm-Gg: AZFdTZfgfZEL0RAzsTGLCcWkagP0BSzLcLVu2+UmNSltflzmkfxVjIPn3AhWqR85h4+
	aGQePVkGSsGn8ovjpZltvJDEiJ2WGC1G3J5sdEPTstgy+y68aiQewEFSmJ4bReLk6oXVaKhHL9H
	g8mhQ6t+pp8RAe0MywLjrnyhP8HhQu2FMP6eBBoTcGNHprkuHPHTupCEQ0R0hPotKBdaavYdSG2
	leqkpHIs3C45hE+J6RIC6KrcsVDfSxgPcCltLFuAyxyKF7TBoFKiLFw7emt3EKFYhaVKoGI8PPx
	LvbxYZ0C+3ZIszsz9UIqOLR6Hp1l+DeFfeO9g/N5Y9WHJyOnfeN70+n3hOTCXAYo+2hIIM8rIOb
	70dEQRZZPGbm+TyiZB+s8TdDZsBIvDSslJDupRFCYorLdd+/Lr7ReCbn9lXh1eOEssvP3K9WO2U
	Pod1Wkeg==
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791583137.3.1797854942975;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791561137.3.1797854942540;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1025495a12.5.2026.12.21.04.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:09:01 -0800 (PST)
Message-ID: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:08:59 +0100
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
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
        viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com,
        broonie@kernel.org, angelogioacchino.delregno@somainline.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Konrad Dybcio <konrad.dybcio@linaro.org>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: qyF7KoMCfhIx0Y_DvFeh3FnTNZvcc60n
X-Proofpoint-GUID: qyF7KoMCfhIx0Y_DvFeh3FnTNZvcc60n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX2ae4BC59rnPE
 JWNYJe2isujls4ovQ242OleHFFIu5Syt+wXTIEDk3O0GcI7asIvasK8HZduOdDF/yY71cf9rRMa
 Y/zlLSdbBHTWe6yOfCYB/KawJv+++w20MWmcUEY04Ee6AXtzz6IpkmpLA9iV9z61WJ1COm8Of9O
 csVPFsuggwsgBFYqTAfZ9Q2G+cxu8O1/0ysBfHhyq0WAwXX3Rou+i+cqFvxElJPkmz7c1Gvts2t
 lhMFQDzVG80oRyWyV+1fOudnJpPWXxzxi46eVh6w+RwSQJ596cOpz03oI5PKRJay2kdADRi/rQv
 2ec1y3PjMqUmcMzj1ASmwq+jL6TNiSCZlpKxUmCje2yF4ezfHV56b/ixtpvHfRpML/GryyndBfp
 PevmAEUHnTEElApr1FLIdeXef2a4qdyowmyBBS9jRTyDMalwdpyJpjPbTemx+LrAOFtA+CTU96p
 QQA6lyAtbvHajKdWpoA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2916df cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=pGLkceISAAAA:8 a=C5EPxrfxtHPOhalRblkA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX77mzEfSdnxW5
 /irjiHeeVuRwLrW7LZUM7wV6baOc2dbqeYjcKtwgmTf6oofK3JKYn0DSsUsizwd+yMsZcUMS9F8
 FA1hToDuL6vcShXUgnqjMtNpyhJ9FSc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

On 12/1/26 10:34 PM, Robert Marko wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Add a power domain driver for Qualcomm CPRv4 controllers. Read
> calibration fuses, map OPPs to voltage corners, and handle CPR
> interrupts to adjust the supply voltage. Expose the corners as power
> domain performance states for CPU frequency scaling.
> 
> Keep controller and SoC parameters in descriptors, including callbacks
> for SoC-specific OPP selection and array power mux control.
> 
> Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> Dybcio.
> 
> [Konrad: rebase, a whole lot of cleanup/fixes]
> [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> 
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---

Dmitry picked this up in parallel - can you rebase IPQ support atop
that?

https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/

Konrad
