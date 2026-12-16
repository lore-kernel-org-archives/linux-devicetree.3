Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419570;
	b=5sTjL8ZyDSXuy/eLOPo1gIe5nbmgIwJ1bd1pa90EX1SxXvoFTGC8dZgW83isPcgYHpR4
	 XtNWTDDDunelOXHNXJaZQF76zfmD0DdDvNZQH92RLCYH+gl6QbEA7ug9wyV1nNW2BhjGd
	 B0fUCu0YzdDYv7+RFP7QD+wdZMkJ0A+c/2MUkZLRt4HeGpxbCrW2pi1OjuZvXez8u9oZn
	 ti4ol1ZoDn6f4MBcAQV2fwYDeCu5BzZQ98Me9rMiIPn7gbqO9qmfpbOTNMqShf0Jy7Ktr
	 RNts1mbwPm3zYhaNB10YdhwCbzTwcUvPZQVryGBanXwNjVSJSy0pBhQry8v4OE5i/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
	b=aDkMrttizWrjV3aYHa/QJ2bvTB4sHiIrbbXNeF1e9nytK0x9lFmTE9iEPzmHGbAoey24
	 XfKHq5TBdRA3a/UiKOSU5olo3QxqW98X7KtJO9laRefUf3WQi5NuE+m2XbkbPE68IGL/r
	 BzTMmefyJUR8IfxF4WkKjoiih3z0ubApa8yzuk689SnR9fbFdR2Cq+c5fepl45xAYWuBJ
	 Xa0e058uwzA9mvS6hyuSF7ZaqUeRomYG3hS+cNMjmCHFfVABmVP01nhCcfpiFTzYyN5S+
	 uZkauljpLhZkg8wxg/n60vlU77Bf6eNdyk5KsZlwFQ3liFB3XkmiWWMpa9WE3w243Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACFB606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qBQj009098
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=; b=H4fOdToUckDXN9PZ
	bk2JJKVLdf8pLjHIWXQXWP/IBJtwwgsEk6gW4MSciMxzZysQ3K4zyMGIa2tCAw6I
	5R34cYvkkUyewpT3sokBp7egQQZTTVfFDSzT0xf1Ito3LENJ/ppcmSXblItYay9h
	MQFyzzqmuwQdGmMHvoch0O65NxinAsdOsbUlSIrZzHbus+C3mC6LunJaq6EPtI0C
	fZ00ejH2jX3/4cawfzF0k9vAI5Uf4LoLlj4jFY01M3Vtj2GKjVLh2jSr+2Eo1lJQ
	xvtN2naidTWOzDR6MkkeZGRvfmHZ2+I8Hs/myfnln2R1l+ixovQoimvvObexbf4c
	zVqQDw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ge2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:12:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso2518471cf.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419569; x=1798024369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=dIjmu68ax6fpF1foJVHsZPKVJCibiwI6emxGz++91pSjn+bKdUI1IVAe5UiJ7o5oUj
         /g1C6zqdQclwaGpV37xbA0TMUfnxTEOcTzvNajJbqk6Fu6PqrM0UjClNgTddlt2lyvs/
         qtZQSAlofbZkiATChFoDm1+Eb9XOjdR9tVd7PN1wEYw4nThh2ixcjbCprsSlGmc5ozTq
         AKifs46S565XrueJjLc3zBJGvnRyK0GLOqNbSCDD77ee+rUQOYHIwuYdQcjod0TnjAkI
         V8xHevWV+WlCxl/UUr44foQpBXeMsfX+usZcy7qHzR0K1xvm6Eo0tagd9XmZ1U9ysXvW
         Fdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419569; x=1798024369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=uTVnnTOI/cQQ70PKEh0DtGRaUY8wXdFUGxfZzwAA6+sysvxH1zEY1LLj6/RAeHt5xY
         5AyWHfCGPSGkaJySm7ToYTsuSdbZRUTGUCbBjduEefx/mkZy3aY3oRb91Y5O9m/NNHkP
         w6QY2Kb09moKe0C/ksgSGUROD9J627erxEhrWgEm+Rfey4ymX7h1PkspCtPCjWMVpV0f
         /g5D1ffOUOwJrvBsPLsNjR2kKhEheWMYbwikOWIm+Eu9o2PDTR+ZUAEd596GP7QMjNay
         chT9rk7zOoQVVUss6O8BNzANnDXM3SMWS0ZzdM8NvHeIJ126nuuvx1le45Fv/ondQw3b
         aCUg==
X-Forwarded-Encrypted: i=1; AL+hErEqEKb8y5oFTYBHfOJrz9dyIu1s/ns7jS3czBA9q/kR8xq2e2Tr0WJMvIUBLE7MQWgWmkfz1LcEMrj1@vger.kernel.org
X-Gm-Message-State: AB4q+uGcJCvGobkjcTO2uBsAYNmQjTnnFuQSfQ6u5/Z/V9uT+PU53p2A
	CyXoFDWq/yBSvK5dbUKDY0jnA0rtZoNWuBdQqpoWjh5SYrVqOsZgPcqYU3AOtfUgFhajO1z3bVO
	x40Qoxrur3KDPUAMMHlLq889F1bA6foL0P5vWu/xehFUPZHySc5xRDBPa4MG46WEl
X-Gm-Gg: AZFdTZdsCjQWcb8CblTi0hv86RxmqPQX1Woj/BR9GzlFC1Wr+qerzOBZpsWUXHS5qQ3
	aj8gSgVzwUaKLwte2hwoIXb5cKaK78KL+Yb8YDGiaUC9wnZi7SIupFL0pmtABNAXSzbtgCQ6MuI
	Aea5pEJTtgz8UFXdNNgoJMQAM/U6v/hR04kaASXjgAN5V9tWHWQN5HCr98XM+qfdq3Vw4PhAEXw
	Kixpa2MtnL1NJ4xPYqEnQW8V+nv32H9WMGpR/LjDSibV5tOdTmM8FMncwxJaEugnaQH8YA2bumO
	kTFAWe0GDUC2xW4gdae9iO9v1wMgMhlo+RZneB6QB1TnU/MX9q3PuytkwjeHPqnAtSABXy+Qbub
	RSnqL/I870mJ4zLo5Gbb/IA4fIB/EeNBZsgoUWB/Y+dmhnzWHm+abewVvkttcBS7BdbcDfvjkkR
	M/K7M87g==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640571cf.3.1797419568656;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640271cf.3.1797419568125;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:47 -0800 (PST)
Message-ID: <001391c7-fa83-42b4-bcda-7ac44a633e61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:46 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 splash region comment
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: qWD06lFk_YwlqIu-ntEA4vLg3ppbR4Sz
X-Proofpoint-GUID: qWD06lFk_YwlqIu-ntEA4vLg3ppbR4Sz
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227231 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ScJsT_1EkTnALdG0PkQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX0J6CyXce6QwC
 RlM5JcHpuuCLlJx2hXlQCN2idwuupxVVZEKcRje1Qw1dLizqG8/XvZaT8giFDNpLVxz0f8c3cfZ
 p/GMmyDIO8u5AvXbQt5SbvEvdn8bV0c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX2emXcRqXUAR1
 lSmGRIhbLyjDqwMIu+v4QfuHZDlbkczULn5uxT73vzURjpVCosW+lUPcU5utRv2VsYQJ0NianWq
 y8na5wroW0ksnywkLsONcI/m6gwISN+24StKxkcUNyrPNcnIe+orcoz7aTi0hWLfhrTBC50DzPj
 0LY0FzenHHLwKHAJhAb5spNlhsHzlBL7H/HxuMpRovtRgYMHMx/bD8X9vvwtj00SyFxy+/TOnfa
 +QvmXtEZDCWnRoanr1+InodTXUSS6c03YuRlw3GpywHLgMwBcnYTI1kj+iIV2Rlo62T2k6eaFf4
 Vjje1Rw4Ks8VQTDbA+e0IcjCyV8Qicn7mq3DLv27XCgH7IfKDtP3ebexjhwwcGmb6gUiHKxCNqT
 ElstxXhf9oeHMJACmn8epQXb1zga7tSltbZDIeRrkXZDi22YoD0WUz8zaSJAjAJDFYWAI7fhBJy
 JEzRpmfoD0iJJPgg39w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Drop a comment that asks for the splash memory region to be named
> "splash_region", which its node name is not and does not need to be.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
