Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117315;
	b=xghY5W0XGhUZAAiUqP7M/NN3/1GexLBtLlcBa6Xip/f06EhmenKhKXIO1ESEzzvQLXov
	 o1yrLb3UpX9CxoH+OFo4VbUXeA2fY0neYiWg3pwlMmbu843j9DcZzAHHl99Az4p6zLFSJ
	 DDLpvdhS3l8o8/5aeSUuA7IIg6D/5Xx5m8C4ms5aDvFnoCRIjkKAVfY6hvOx8FbKExA3m
	 EU5YZi1YPjzqKV/YytWDA0BIUc7KdN7ryqjvMGE9YanObl3txFWrZvP4NPZTHv1jb7HF7
	 y660e5loAH0pzVHLsQ5ym9fLLX0XDEbS7TpGaLXJQ/Ej7fDxAnkvb4DxWjg5XqCQPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=;
	b=OoSqH2nFroBx9ubTH4j0E3msiyud+K4eaxabTsLflBOg6K8s01oZLq7q28XqiKR/FkCN
	 4GBQrgcLxch9a0WwjXRuMWjbM9vqiCheDkmAoAXHAA/yvy3YfWQ1noYU5QCWgBMZYxzzZ
	 fqYmDgMqqMF4dvnMisZv6J/fTrhmIi2bzlBVFaIhzwLkXtr5LRNBnlgP2uCKrkqGDmaJW
	 sUCR18awpP804sIFNF2E0lN7dKWYT2ATuCMDahZaLt6K1bR1RurtSHG5+1ta9mHTabf09
	 YCFa7Y2CuCSim5c7Ce1H/pEibfyHlQda3E3ChX9ngJRIr8vZshGeukVuxNbE5qmkEJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BM5yN3rd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V+Syb/bY";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65584606A32C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65584606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BM5yN3rd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+Syb/bY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B183J4B1043687
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=; b=BM5yN3rdylqQLykd
	4p25By3FbwZMsPOFaW7w11ysAPMaxTBkU72CAA6ZLSB5Ik0uHYvVWZ+FYpWUgBSk
	34KWmg6Td5COwmXbIuL6BQ/D4vuMnQzBApom8pYK1KkUAHGZ5fQd3pvlkud+M4PM
	8ZytiIoMJp7uviCwdgMuauA93eZO/wmH58tG/IQnq6yw4I8M8iaocLVhYRVSNX/P
	J+7K1WO0v5m+Prd/oMIm2mX7HpYMc4nW736SRV4nw0HR4FcesptTbZAEigFIzccO
	4ORPJrmuY3YLiDd60uyZd/IHXGzFLlBzZvbkrEFNqNba0n8K27mQACfiEBRBI3m5
	pFc0OA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31yqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:28:34 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5a36efd01so660098c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117313; x=1796722113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=;
        b=V+Syb/bYJi1FTB8aT7QaQnpql1Q2UuW7RwGpfKdCOMVT9zYYK/pi4uR+dqyo+l9O0/
         8vkitg2dT7f7UOjLM+HFcIuXSZu4LAZg2J89BKTfMMHObebeM3vL3wUJIFEDzaSQTlrr
         CbB5k1DBCUHYVsSvtdQM6a0lbxp7XGcrbpCBKFjIiZVhr+uztubmgNHF52Kr/j6UUn6q
         jp/gMaQhMa98cyzCCwVKOJmQS4Jdy+mOtJXeI9Gckde1KYTKRGcTWGHTPlgwXlWmA5Hy
         8sSoRteklTYPhvNNIhCTQPqL1TJMWGzG9QgxWCRoUvI8f2jbJtXzR4JdQFPUoA/ecTaA
         Stig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117313; x=1796722113;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exTdDCGFowFxBYqL5raAACA6Mez7ZRA7DUgwphZEd6s=;
        b=nSEptDgzAm0mwCnEaIKZGjN7rayWf/xJL3jeyRVK4n5jQrwnOYZayAAoH6wOb9uviy
         ikpwUCw+lGYp/a8xKxPvaMBjPc2PDyteYnsm6tAhe75FQgC37TB2hWL4Tmh4NCF+twBa
         MBGOR4EaGw6UggZas2ykT31g3gu36tuTkZPnNuUuHaDmgdmLmF8kIDWcylPJxWu0weWn
         XC77NrcuKgDjLCa94AHS+JgHUu1Af9s6SpiRooogMMr1vzE6ScSTMWi2ZQaPECc8Z3si
         5aIeQYUhCn6sgnLaL3BNX2i0uSoBxIn4Ul8W8xVge0uBF68FoUbSg0TjK12a45BpCFv0
         E49Q==
X-Forwarded-Encrypted: i=1; AL+hErFO6nSqx8NPM9v1e08hB7vCEzoAt3FrJstQq2AGs+yzVNRCFyUHaF2dnzr743yjxVnVokDUyGIag163@vger.kernel.org
X-Gm-Message-State: APuU4Z/EYtHxP+biKdjzzpSssza9yMBgmNWPMZwXFRQE+tFeEQPYzL16
	SgT4R6nqe91FftYFZmnpA/gduSzJVyR3Kk6TXvibkdxkRsrWcd4aKHcNwyFAe/pH/rrHUM1SqqW
	LruMJ521aVUkSf17utUvx3FY0CKRll+bUm0iszHfdf/v6WF8QlND0OOgJCeXMPlQcz9g0vHkX
X-Gm-Gg: AZFdTZfFbxEO3V1rpA3bVXtM1+CDVp4Agkitxh11vFvlS1cEqp1S5LhxQb8aGKzcKt+
	8La8Y2i7pLNWspplWXWMh4hpQxeow6nrrwIUOInCL32WoUiiuxGlizkIutRmEAu+h0l2QPvLnYz
	U+mNfBcNd85rmefPrqm544dYEh+QGoldl3vlsl7TIsnE51zaKqqA0+MfS60h2Hl2lUADFMBBqzd
	5EGZNbHtqGqULJm6VPEGhSR4MnD6C2d02Fj/M5WMAKLGLy0NpQyZ+M5O62e9q+GSZvAADAYbtAm
	gfiS89Imfo2JEOuW3A1REW2kBvBpt8kInmxJmExQ629Fc60B757YugtB2v8U5XbJbgw1R0hRQHQ
	zW6PWGM+FUJJmiRGvQlwBsLcivuI7DudVxwuhy7DqVVvSnouDo+SptlnNQmOah9KDqa3BSnHlLo
	3rnRdwUqR4Ifq8aefd47oV+13ammLSFo4wL5BdCLVIpxWZ
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr33954054c88.5.1796117313171;
        Tue, 01 Dec 2026 01:28:33 -0800 (PST)
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr33954032c88.5.1796117312598;
        Tue, 01 Dec 2026 01:28:32 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:a43f:8809:44d9:c69b? ([2403:6200:8872:d30d:a43f:8809:44d9:c69b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm84175007c88.12.2026.12.01.01.28.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:28:32 -0800 (PST)
Message-ID: <7571bc8a-2394-4597-8474-99b63d82aced@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:28:28 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
 <sashiko-outbox-242850@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-242850@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: R8YPLQ25pFDfBu-H5E8e3W7Jjll2hsdY
X-Proofpoint-GUID: R8YPLQ25pFDfBu-H5E8e3W7Jjll2hsdY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX/awBLWLs3Z/r
 gBE0bWB+eWT62wXpTHJ0zcXxuqtaxSS+CoXfvp1bnnILTdX7cVmO61ifWzIWOpXwVcn8kgnj5oO
 La9veRKiLAehWAk7+vKAhbOlvq7ZyF0S2wkZb7zftFFtTcLUmJw+KlY3W+Tybaepb8WHnCo8xYr
 dA7ed7Y4eEIUFCBLsGrk09DxomENlhZOl1dlddjkozOJu/hQr0yRIbqSjOJo5iVSr9Q7bBzemg9
 WyR3ixyqTy2JFldCpKlAp3I+WJ5ioOhso4s84vItZ1KUUlIp2MaEHH+AyfycgGwRVl5uT6Req4+
 15SY7EzghULqZHI9Hp/S6MxyQUAJKXI0YOUbwwc05FbtLr7Mtx/kmPNKWuVBfDRqQ+TZ0IRySxw
 /5Ei7U3np4/aNsx/RgbwQ5BF3+Y5396J3EbXOqM50n9n8yv0hBFbqyzKga3SPKvuQKikj772rNs
 Cud2PkXtgiILKw3IFGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX6PhfRWdQ04Ug
 GyvQ6PdshqRL/KBU/NEoxcknT7zvpUkUHpoQoCu3hdYBJ03ub0t2r5lUEjXp8WVxoFZKJ3bwOXK
 /h/bqmQlZaYmuUa9N+Sbmgvks3bnSZ0=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e9342 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=ILJRSiF5bNiaQORTvYkA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037

On 01/12/2026 09:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm64: dts: qcom: undocumented lontium,lt9611uxd compatible on
>   hdmi-bridge@41
> - [High] arm64: dts: qcom: unconditional mdss_dsi0 enablement for
>   optional hat breaks DP

False positive, the hat is not considered currently optional

> - [Medium] arm64: dts: qcom: undocumented mdss_dp0 enablement with
>   unused sleep pinctrl

I should make DP separate.

> - [Medium] arm64: dts: qcom: swapped vdd-supply and vcc-supply on
>   hdmi-bridge@41

False positive. I see o schematic for example VDD being sourced from
VREG_1P2 which is output of VREG_3P3 which is from VREG_SYS.


Best regards,
Krzysztof
