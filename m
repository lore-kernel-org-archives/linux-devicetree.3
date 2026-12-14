Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254446;
	b=a9FliVQwgpcqPIbSlSE4EFXk6lMxtU5Sf0iyZMkmi+egrv8AFNsq4tuXJGUaY+Pm5uVb
	 bZao14LFvpDLHxgB4dNkLsFN8OotAOZdA11xSa180dHzqnsLCIZYsnfmtLampOZU3OxHq
	 c+8HjtGJYowxoZ9lCkEMSaNHmVTBZobAoPSvJOFCg7wPFuNb50wjWArdhU9bKj5bVGg7J
	 xXDBbzrQMtkij1sJBioIZe4lBLnxXJ4RWf3iCbiZXI5jK4yY4i6ueJYVsLLPdbiCYpVUv
	 FAkhX6VyJLsvovtBVLevoqPjpcZJ3DjoDBHgh2sPWAf5SPr6M9ZxP+r4D+cX55rNsZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
	b=q9klrvQh2mToaKgfL32x+6qCuWeVSRSJU1hJpeNlLLaeVyrWjLv2EHdtokHi6pJfsJnv
	 aHr5f5Jlz1yKEl33u068ictIktcnpiu7uPNJvi7M9dSr/dIF++boA5qCchQL29zBqi50N
	 H+gRVv7KTy1gYBdGqnRQjFKDjpmMf0KOcEysh3zcwlp2RRYDJ9SpoJVkGxXBeaC1DYuWx
	 6psSNaOmKtt6ug25KuZ8Pp3feXqh7m5PiY3V7tZJtvgsI23tLYTLN++ACq96HgQ2+tOHc
	 insPBpV0XEN5LlZoicKNfP6HHqYchg/YgI3jDyKgiq4RTa3tbZZrVv2/WxEeVmkabOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B8F606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHeLL634078
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=; b=ZXFT5AZ7Wf09Rt7y
	pvvq+ctuQOyKe9yyK1gwBYc7FJthpVtVSVB1OxTzayXA+OaT/6XKJPCGnjHxzReH
	+6W23FLFiSPBCjV25tYqjPGuHTKwHs6/kfkMqxLWxutHQScSE+zefFHTOTZpxrOD
	qahzWUdkLJVE2mfE0hsJltS9M9JJ720ERy1TkpeQBZQo0YmGNGkpIN9EpNM5BP8X
	XukG2St6H91ksj63fbm+S/1Omk+O58JHUpvKRia1hbrhf6nBijzSbiVYndbzqONy
	0nsumSHFs534+bCPZQ+l3OtFsPTATWvRVFEbeFev+XF0bWjXLAIzyceXE2/vB4YP
	La5YCA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjbna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:20:44 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0636d859so122209137.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254444; x=1797859244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=aKXBB0TgbnX0WcNKtUaUW2meis/rzBXRK50iUPiLDmlo4CRLlgJp7xJjYI1S1Uk5kv
         Yphnp+f67PgSeij3WS5ZQ2Rs6++MyiSU5tGJRkjcFCQ+dgI8N6hHLXI9HllaPT9vtAzs
         +GK1ClpFLDQfUKF367KEHo0XQ8cOSN4KaMXrD67IDa/bnsQaa1OOrYxH0DclkXJzN86v
         Ll/eYd5SNhkOveLrZkjMrOhE7YuOjNfZhMkAqvwB2jzG8GQoPW77PCa2Xz+fcvRDO389
         vgCzkBJH+/ynFqx3axiA94+Hic+XYrsKFM2Ob3cV7YRYlKq2xPk34D7rIIrqZMi4T6rS
         uSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254444; x=1797859244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=S1edjVN8w2S4QEIrPYpEzWIGhUxsnDLF11SYr7GBydie3ddbYE7fOS0gBky+SmKjX5
         uTj97U5W05KohEbLCr60vwt7RWhMTmswTbl/X9RzLxoD0PIoj8I3tua4aRy55ndK01Dd
         GqeGqd5p/Bq7HzMgdFhYVZNPiJg4Aa7b99iXLvux0okqRAAdmlMaPITNJ2HiZzYLWFpj
         xuqIYbocS3wsoZF3/dLpj0Mp368rXvCbPsqV7ZzpIFqU+6Bvyjo+4uevi/JkpDeTAVLP
         SddqXKKYYeYbHpS43gxBiCClwqXVcHlPiBs5GlwBbj1IHIi2TcxfzlWBsMc7TAxZJrzp
         FENA==
X-Forwarded-Encrypted: i=1; AL+hErEhpZ49KRGTb9ebXn74M+paXanDm6XyEHH8yWXJe91lVsRZcOia5atUzx0hMzej1WqJX9fNBDO9+hkL@vger.kernel.org
X-Gm-Message-State: AB4q+uFLR1R93wO2fX4i4ltKJJc+JkMFzQR6e1J0T2WX5RNTeYH/xTAw
	eXpC89MW8OysqOmsBkUmxURyrDTgjNskodhHcENN4WhDiHXRMvNZnyJtXSEISAGcSIjGNrTrP4p
	eWNUmrWqP1R8qnKDFLNYaXOxFUVG5XJrMmHLCasNOSNvWHOpb3MNmOOOQC1mBTb8l
X-Gm-Gg: AZFdTZc2rcljK5N8K0ZsAoSv4o6F99afriVlq6yyCYjypEOqYM916Ag9putAOWwCmAx
	YXqWU3UXQPVotB7jfqT+AbohZFve+FhnT7j9lyrXUUih8bUspO2KGXa86uFSzcJm9UiesEAZG80
	yxqXNYHSfiDrnH+a771+FPs56jm1BLTWrWP2YaXYAR1hzqWX+yIFo1oxk0NdFt2gFteLbEZfcbq
	VEB2OBCSTY2ZROM0Vddbw8EvZwXDjHC57mA3zEza1uwoSvF9oyhJsDMkrrm5wkPMWh2ip/W1/nM
	66b8vQffYMJY/PfBLlmr3yM8VdBcV5QE7SMd4VP54+BJgQX1AscORQgzCBWNKyy3UsSzneF6zMn
	Zs0zCqiogxt4Yzcf9BJq+6uCYVGwpUOLHRdJ50rMQANCtoxoLQoBNLVfJDjOBAX7RxhyOL/o=
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118989e0c.0.1797254444103;
        Mon, 14 Dec 2026 05:20:44 -0800 (PST)
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118965e0c.0.1797254443676;
        Mon, 14 Dec 2026 05:20:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168125csm179435366b.3.2026.12.14.05.20.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:20:42 -0800 (PST)
Message-ID: <17984956-f65e-424a-9c74-c3289dd7f0ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:20:40 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Dang Huynh <danct12@riseup.net>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX2fNZGtwfHcnM
 2p4VvtorZgPkwdNYlZ0w62k4dQWd5MWxvS4JDHbJdta4uavv1FJokTqqL+edjuNlExGzVL3lvnB
 Q/YjkMtFPQpGUUw+J90bidwItOMXODg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX8wI1b00bsnB0
 a6Icj7VcH6wCAcqIzSAR24Gn5oxTpnHLG2QfWLx689YZkPdlxVt9Atzs4yFQm3rBfUo53o+wsy4
 twpIhB5YMH6LOixU0IRjOQgywFXx44mkJ9j5lZ/8iVI8QAI1tAu3MNBfraqTLh+5Ghqhnuvu8/x
 uIqR5rxvjlg5vy7s1ayFUOI//rZtKOFFKWvNE5R8Yp76E1u9oHPE/dvJ3kf6vCeapu5rxV1v+pm
 GH9uej0AesrGlyM2TGTmQF/Lqt/CBtGxNt6HuiqVrwl/G8B+36fPK7P3ahFtCeihi8vmC7GOBoy
 R6f4+vJ9qPAciLjrvna0ncxc5ny1K7SbxYG2n6tk60TLHMPAs4798UddK2ZjpG6QdFDp+O/Xs7J
 F4ajrzdXMRPJK1RZG9CVdTsBuARcq7XEorravU7fAw+I082ZN6H/Vt+D6leZvYZe/DVAXlPwMn8
 hkQnpK9lLrT+uos6AlA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fed2c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nT8EIW_gvmIwDm9hc3oA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: pndmkz3diU4qE-9yRJmV51xh6Rx6eiCB
X-Proofpoint-GUID: pndmkz3diU4qE-9yRJmV51xh6Rx6eiCB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 11/12/26 1:00 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
