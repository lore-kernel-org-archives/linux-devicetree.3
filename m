Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639720;
	b=HovvkmteYhgDFRWTwwTi+rRLwou100YTzVUe/5HbeDB8TiQrm5FL/uPqD9OpJTpuL8BV
	 XWoKNjhB8bLDOJaAHRYvOhOeQHd5XGqtrcvR9hR8AQz3RBQV8MXeJFfIdkrvMEOuHj999
	 iJFKdG1CJ0Lbtj23RFLCTI5fRoEyvSQW6+mdcZfM1mgKCuK+RLG54lHq0n6T7i020EiUH
	 FZYQ2wkAkN107bTRums4WQ8YAq/7LvdgHIRFqsYK1cD/tlLYvR5JQ7DnS68BZMfV8haDN
	 35Mk0EZ1yz2LzJYaZdSmaiqbyRM917yo6tB4ImXhsLEj9XlWcR50eTex0dbdB9vyOdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=;
	b=qPXYMyeHC5UHJzGXziNe7mdjlnu24HmDKNcmCmHskyFrStrbEQ9Ae4A56RLLY323Rjqm
	 pYA/bc/JcyoNSPWC8pju2Kb2Xe8guhCuvQdYFFZQJggF1K5wGbum7FkhNTSjVhwea3dHw
	 8ab3n+N+asjqWFy9AIut1UIlVt4AC14Quza3JX1WZaIH5tPs0PPS79G6g6OpXCV//+0Fo
	 EkCVDXfG2ie6+Mg4j52VqdNTs94ASOEpyQBNpuIv8IzeNYFdfQbqJUtAUdy58BBi3FWSw
	 aZ9NLim2rtIoGkJ39D+5QNT7aHHOtaAR83KCX8arLBTs/jWaL+z0DZry5nGGcM8BPRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPZER3Mh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e5gE9bmR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42280606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42280606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPZER3Mh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e5gE9bmR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APt7k3779238
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:35:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=; b=RPZER3MhJzWLxNK6
	sBimeStWl63Mx7XVEmDLfB22q7zpsAbRaT8fmSCfeu+A9wVbg4Z3gAl+A3r1Pl3z
	j8EyPNrZFHlWiompdwGZVftwTvXb+cZF0CWb62f7ehcVTgqSYo5BjmAZ/kmi9YKK
	pxttivf5zJg37+BxFbNI9hKnsCJE85EWUQvDL4wD2S7NiqRE6wygJ0t73aempu+L
	OOQMkPacpCXS50pjTSRwsZSrVCD5m6rFQOlBYmaLTxkF8Z11S6fyzoZ/daqHmCqC
	0AFpDnlk6Bb68WY/RqQHwaVV/cvypCP/m6vdk1u23RUdhdcrKjqvj2tRSVecRf07
	gmF0+A==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y4k7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:35:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd7f7065so4266286d6.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639718; x=1797244518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=;
        b=e5gE9bmR5Xe+8exrMAmrB7A1pd3w1wgw4ydYIQfZ2W//EIoxH6Zum4s3JnlqvBlAuR
         /9H84egOjTH1/rcYh8wKgFSe0uupbbO2S4YbrUMYqf3BbrhVTdSdFBh4eASqdNRnBj/y
         4VHqF1CaknXbFJdjfqM0VwgKHvyV4M7prwv4xD9PCfzZXks7K00JtbaIBrtkRZ9LAsye
         4bQ27Wb4c3RKgroK2tdIA5m8cZFL7ae92zW2zJcqNbzTKj1iAPo7GZj1JLctMalV1dMS
         duNRzivPJ0YkSFo/FX2G24QbMQmh0Y1WM3nXejSYgIFtZNuGhjcwkX4I40nB7ry5wHnF
         5g3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639718; x=1797244518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0WT2NNUmAd+iEUlPrGGj8zEm2U1NmabIivtIlU42Gk=;
        b=HTRJDK761OfX/Vb4KYGjiYPGktJ4m/826SJslGNjlN+5TBDK+5QbaOkYmzpPm23VnK
         e22MjmENxu1Df+b4UNPYT0jag+LYrYFHRRCxm/Y8uEINEICmoqrYm9CnO3gAREb0QZ80
         orFg5W48ptOw/AY4rjcGSgfRyy6RtIaUTfgvvEqYkYvvUQIbUO6TexjA6enV8mAXvxxW
         Z6kj4MqAFOsEA2OjHTFkgvhQt5j6C6iBQxbi9vZWue6CQpDfgx1uEotgyWFo5KDuSNIZ
         ZtIQTks4jsIKIh8jH3eFt61TEm4ue3Aa1gGffR9ikOE/va5ZHCb7YWtF8Swl0yYyMkpS
         T+HA==
X-Forwarded-Encrypted: i=1; AL+hErEDRQtXgM6SxzmXPXrr2TRoXHC5FCbgUQ/SJ9QD1JqtMdZQkwHRZunIe1IRYecS/YhLw8Gl/zmkzq3Z@vger.kernel.org
X-Gm-Message-State: AB4q+uEC52wn5F54bWvobM3criOfsj7H5zjy0C3+nBaSgHVF3I0IUNCK
	yT7GAlVVsrSGOrXWoixwRe31Tqkwe47jdHSullYP8sPx75azzhuu98iR8uz1anuty4qEAMqahMM
	WQxDzO6Uoan51B2DNkEGk8jKG5DhA82/jmrVl2DXvmYJJbcUlDPvcydksCIIKJ4zo
X-Gm-Gg: AZFdTZdGANz0atVYmNOV+o4OoIYKns3w29AmyNi17C0Xs25x1Nl9o72EXUdKAtCxMlv
	9fJUZ0nGaj9KKSz8DV0mliT51t1d/5f5uISIeoN3E73jxVmpbQwj+rjkBclzGX07AcRW8yAh8DC
	KNJuBhkNnQJltK/+hJxnBAYhIOt9VNOfY3Ql/z/TrRcfLoyxLVvZtR9o+Ry+HvjTFfGHQkRSFKt
	Iz8bY9ex+SxFEJbxta8PMXwh0vYhYCxt+6m6xgaanR5ARIK7Mk5L+mVOGESkPIuoOah/1SXsufg
	W/8rdnxYCc1rUcbRRzgzIBMKjHz341r61UcXStR+v1o73NX4EHLEqLUit+DCzTw8PUixYTxVvQj
	tpuQwHbOHDXHhV12ZC3X3pDnQH2KaWxUqJ/gEqotBakWbpDVMSkh0z37/AT1Z0lnuF3SwEw==
X-Received: by 2002:a05:6214:f6c:b0:91f:2208:b686 with SMTP id 6a1803df08f44-921eff14124mr151851546d6.5.1796639718462;
        Mon, 07 Dec 2026 02:35:18 -0800 (PST)
X-Received: by 2002:a05:6214:f6c:b0:91f:2208:b686 with SMTP id 6a1803df08f44-921eff14124mr151851136d6.5.1796639718051;
        Mon, 07 Dec 2026 02:35:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe56d8sm2854391a12.21.2026.12.07.02.35.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:16 -0800 (PST)
Message-ID: <4e054d40-e75c-41fa-b49a-cd3f0d485fcb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:14 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: qcs8550-retroidpocket-nova: Enable
 panel
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-2-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-2-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: rfhqhmaiw9oAIMXWyyGbOD50WaOuaWf_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxM1KyDy8RFQG
 MQKXzS/38N8MhaUm/5jDPFW6v/5Yy+wwnBRM5woAefw27X/NbHLLDFB7LXATC6+HBncjigyrB9u
 IAR/V81iBhTo+BuRLpQYGaMBVeiptUI=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168be7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nzrgtnP3axMpPohIfhoA:9 a=QEXdDO2ut3YA:10
 a=J4saplWpJU0A:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: rfhqhmaiw9oAIMXWyyGbOD50WaOuaWf_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxF1yVA87MF1F
 /ZS3qCufMpZqqOpt0IcX1HBLfkm5o2m9JqKZYc9tk3xNcLuklagxGWCIyJ56fhrXlWYiKafL6N0
 GwRB8ATIz5Xm7dNZHPIEQRKaTYrGjQ8KTsWRpqGYiyv8nXsOq82MboryqtViRL+hXL9UzxGdsXI
 GSQyzxYsVqoDc2s/hJ8ausm6rKNNXwFi9NQWsPLMhVsDUZKMfLhLcq0x8altMToG6XaW7DNymNG
 YSiys6DPxv8lo5FXv9LiKVebto2sxQITvRFkTC8TmX0DHMIvXUAgfAq4nd2PQnvxgPYzmA1V2GG
 +m9gCGp9tAqYdC7zvfl+a6yNat1NQ/Buh9YrM0OHNNBL9cuKRoyIjpDC16k4M2QaHVuYbCBYtaf
 YP7lpmcil9pdd3KAab+No4RRVNTWhCamTy/Y9JD7Y6/E9yfYTloiaHqSBxCS1NUxfCwaXhFcCU1
 08Ooev3OOJ8cxSW3i1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This is supported by the Ilitek ili7836a driver.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
