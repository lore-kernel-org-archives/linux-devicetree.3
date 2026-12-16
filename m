Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438398;
	b=NScANvyklhMjfc8/jZnv3SwWxEyPP+ZYUNhraF/9dQp1uUh1i5Z6wCkQLNHX1pdo5ORE
	 fg6DA270GZAqn7Uam6L5K5SsfiDb1vtXMsuDtDj5a6ZrqXPC5WDbE03JFNysrlIwq/Lt8
	 g7EAzIGjvCYNQuFG41dNErwtsQXGu36Seqz6X3AZMCnR6b0/qxT7qTq/TUSpeQpHtUuFb
	 bd7pLoNZM1XBV0vkCRDuAfSe8RNppY+923qB7bj1ACicqYbruvQrhb+KL5hwI+a/QxVl8
	 TAW5tA2Z9i3ejU1RUTrONVIZXrSsTMNDH5kPb17pjj3nxbtZzCx0qKYHGoQsW85N9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
	b=iuuvnQ/pH2+bTNJ9YBQPy+UQQMUpGXdKgqtWcqwVw3Cy1QBHS5nNEeJgG8Q35AB1P2i8
	 4rTPODbVMC9qD4JXg9S39epvqRLAtgAp+L6hXgRXdcBEwrlPeiAOMNbMyQAG6K2ZrEkL7
	 Pf0smGqIf1i2tHA+0obZwhHEN9CPforclWCuOUcWCpORSF4+oab5UBFomgFhRtTfSm6LU
	 29+DBcNfIUUUyf4setEa76/+IXRIKRhKeddQ4cYPAv49vrQnMLAd5AIcYQVTdSUhUVMv3
	 lVyeHupVfHhhOko6lAYrHruA8xp6ieGjPZl0BPusDgYr64b6wzQl8T9PHTkCpgeXvKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPNUgaGP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRCDZEBy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5E6606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5E6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPNUgaGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRCDZEBy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPrY4076766
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=; b=VPNUgaGPFK3cr3J2
	arveynh/NKGWT1Gd8r/9dXIMaXVaeK7B8uR53VFCoC5c7nNZI4atLalTtI6k+4jb
	XR8EzDXaPpg4q2acFBd3Yrpxe02fGRsHo0ZQF4uS6anz5m1zue6JUs/FqVCmGcaM
	FXvxTHj04FxE9I+YCn1NQvktO/h8wJAvKOO72LItd3huWb+1QNuwfEE1Y3rT3NP3
	DEg1zC8oymOsdV91rL8aXyHagV8/MTCE1etLAvQur5n+PFBxu5XiQUEEmYa8uPkd
	34NCyKtlv8I/Zj+KBbHoiowIZ+ynL5lf5qWVqYKFSpNH82Paift/Nf5TkqNllyrG
	b6T+uQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7uxbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:26:36 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so128441e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438396; x=1798043196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
        b=VRCDZEBycjlK2ymIyQ9qKsTClpy47x9xOvZ7k0dxGL1VbtbYC1kF8aL4fz0f0oLmiT
         MGZPD11bC9O5H9y5YjoVMDLIy9v7s9DgcBu/PrdxR9OPTZvVOe8deTphsFwPpY6gjJf+
         ZoXWDFemt1YJwxsezr7PJ/92UW1mN9Jc15u/hPV7DZfJcgET51WOUUUAD0f+m87QQ+bW
         bHAlSulaWzXNZYZ9BFLcmhpjqUdJXBABnj1Egk3wGj9ZUapSziS5DPGhm7N4vRh9a/2w
         q+ny3CSR4a9iXtrNrkU7xecQEkZ/Qe/sNoNmrbrPBCJquuGPI+Btq7I9xalBXyyD+064
         J8zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438396; x=1798043196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
        b=lBeGIxH7720xqSr6wznGO8BdOmBvD46dH78XSmwKliWEKN9g3e/FjRC6P55e6CvKQA
         9jjM3k82E75cEiOsmZlL/AqMmNtrmJGlen2ovVKSYwzrOct2AVgWvLYMHgnyB8TV/PIJ
         69fFuJsAnNRY+TlEixlPDKPZ3Xeu0br91l/he3lW4AxRRHXrIdKabKcm31LMpNPzSzGN
         ljy0oMAPEVfSvKzPKGPnYsEugJnMhI2gOtaY7WY06uv5UcIq2FXu53TYKaDIxfc/sEh/
         d3Pcy3aDLKswRSbm+EME68SKf0TeM6uRutHXaiCaMMYqMg0BR1Et5KyI/OKYwjleDCNy
         2S+w==
X-Forwarded-Encrypted: i=1; AL+hErFRp6AlrQrr47ogNYzfYrB5j3PFrUTc3EBvivDv+K6zmBHdg2dRPjq71n6IGgS+IW+C6jgfiOo2JrVp@vger.kernel.org
X-Gm-Message-State: AB4q+uFrFHB/OgKxUEor8avWhzGTKYq10TW9XuB7j2VtXiSFm4/QzYZP
	IiyqSGqz9wclFBmuhR+qm04JJ76wz9GgvCbD8QYoSHqvKF09cZj2lt5/OW4zTZrhUikt4w7fCtI
	s6b2GKca7v3x3jbIikFCmoJw+SzO1xd4FAugn1kS4K+go4xBsLvBa3O/akxz9LfLc
X-Gm-Gg: AZFdTZccVVnpMgxISShZhjaBPBfy565YdAQ/GS5rCAzNE0/el+eFafupI9eRGfuSYVM
	dBjjfRjORRpp4ixAuWD7y++LLJzMdenz9JMsIIc7mSpBl1gyb8Noi6F6ZHm1PmNSUghMdQDLBkk
	ChQkVzlQvren9RaKGy/R6wh5I13mxhO2N5uvBgKeo9D68Ye2uQV7NanCia3vZ+/7gfCKoFKCbS2
	GI2QhHyRrUXU0ElAPY8m79zN8HO7qN4XXSt8AVmDAMBaSjEKH4ruGf2gfeTSsBh6wqbyQ3qEyRq
	WhU0wFG6N08QJz2g76CUY8nzvkN9P/QNwGJP22dOK26hFHUTaQYsbImJO/EnT17Xmf5auJ/iLHF
	if4J4d9dJeQLU8StfbAs6aRa5bJ4sTQzMTLzKwDVzpvjlf/XBIq0njkzcOaY1XNyYzzC4T6WXZj
	3oVfgiPQ==
X-Received: by 2002:a05:6102:a18b:10b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbd020e398mr1537851137.2.1797438395984;
        Wed, 16 Dec 2026 08:26:35 -0800 (PST)
X-Received: by 2002:a05:6102:a18b:10b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbd020e398mr1537808137.2.1797438395484;
        Wed, 16 Dec 2026 08:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm666753a12.23.2026.12.16.08.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:26:33 -0800 (PST)
Message-ID: <4223fab8-13ea-4bfe-8ccd-73dc75b5a4ec@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:26:31 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU
 thermal zones
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX8SKV6JOX+7Oo
 Bsdm/OWuNoJZ6IlMG2b6AApGD2Wh9+PpZJ4reUmQHJIb0KyoPq5S8V62qZ3gI1zkGjnFAMHAZva
 fwacwNqNUNS7LvW/q9w0kPG8SA0zT8e7wmNALNQaItjQxzW2eRAOjhzzHE4xYG2ny0E6vaFfsn/
 bYHu4FxRR68UsE2iqMkve5lACeAw1RO9g+2UMGPRy3HlKVYE9841nBq0YnDvzlBqzhG4u5wketH
 v9/Ik6E/H/I94jJla2F7jjQDOLlAdLRhrNJaqR+ShL2qqfZV4aiAiL7e5kNkNbNSd2ZE7KERr8y
 1Gbt+P+g6YD0TK3IvSe4yxycXMl7RjaQpJ4jtVQzNy36qRMjebusHnyFOaDf1MJ6Kvj374qxB/e
 T6BQKFSEuSkOqSNHzAHZ/abOzmSGVWYQvk7VXM3ZURwaBDzDoCMk07HewpFpyXJTIkiJYOmGHa1
 6gSG7hUs3QPyLfpPtmA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22bbbc cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=8KxdPC1K-hfj7rwQTngA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX4W71x7kg2ovy
 elNHsou6oMw/g/1NgGQPguAfdHEJtdj2o2yiAE4a8KESZVn61DXBu/kVyIQCOMjclxpAsDVc+yG
 tCDvjQKI5SL2XggZWzkhCuaORtFfHzg=
X-Proofpoint-ORIG-GUID: KBz3-sWqKwqwktsPOTCllGLx8QL5qQtm
X-Proofpoint-GUID: KBz3-sWqKwqwktsPOTCllGLx8QL5qQtm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 12/5/26 11:45 PM, Ingo A. Kubbilun wrote:
> Board device trees that add trip points or cooling maps to the CPU
> thermal zones currently have to reference them by path. Add labels so
> they can be referenced directly.
> 
> An AI coding assistant (Anthropic Claude) drafted this change; I
> reviewed it and checked that all qcom DTBs still build.

This is something that should go under the --- line to not end
up forever in the git log

Konrad
