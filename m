Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648905;
	b=FqksVcfYuciH8Z3pwb3jDbl5RWrlMzZh7lal0kSLjzxZulxaFdhdCzbkiVVveVkX+/qM
	 hTIBvYHMJz0bUp52MSSHWhWIydtO2GafO3fG/Aiq5r5p+zuVSCBvhytcd474GSy9HTuF0
	 zv3hpOmRw/gqv+P6D0SNF8nG82p7kAsqhzelGKm0XD0oHR/KKnI2YYWBjVbp7sMDHxfT0
	 VhIN4ndOk0PHcj5IovCwrwaL0bnfbc0gdcMBFhoDe6ZhL5vJAbwFeO52BCVk0j2ZaBRNN
	 bb4GHMzkfn16pkXC6hN/BHE9QZCHe7JQMVm4pF9ofnMAXo89thcnMZZdBnQDHoi5ZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
	b=FThsXr0VCfhYdKlDEdEbMi/aRkpp0O5vEgFzCswwfpHJWMjqUfb9GC7yZ9wul6wlTtGj
	 1sIkKYySlarmcVi3zIGpf7bGoTa2qsyahNJ700o2wdSUnOPeKUkf9tjAhtT3Z6pFXPvTq
	 bfntHjeGhyr9uG7Ql0M94JxuAQhHvl4VlccehoszRZGfqSRbg6HLOG14OZkbwnOx7ppCu
	 UyluxXecK+7nj9LqMlpYvIhnUDLNHjaao04M3iY++nPkAW7PaGTL04SBWsfsp9fFPqRvD
	 ZF+DP4i3tBuEREIttuo57JZC/YKzl9RpUCty5wdlHyFlvMSn6JJf2+ht6o588x8YXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633E4606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XwL3A2gI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChGAIGDE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjhL93091695
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 13:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=; b=XwL3A2gI/+4QDB2/
	WlC4k/+wbvm4TwgVjQvkkQtnlN+sNw6RrdNjsTwiQc2ZWdKMZ8C1xIBWRVNHaO+N
	2IFvzy228xx8XJJ+wLTcJFKLvzfXn7uZMk/kBT9VYtHHcPC6Bx764DmSOahEz7d2
	l/49jI6FeJLwfc5owD5sYGttJQPz3CXqEz39hZK4jJtS5FpmU40Ef7YX50lr0WEw
	pUvVh9+y3NWN4qRsv+2/deXJ23hz5wkq7a9/4TCdv2Vud1Zl8D2RMkDGK2ijL0Sb
	s6V+ue6zA8vB7hagLnsl5gcnuVsdKGmvKvqG/QITThrAZPUcgZ7qdOP8two9nyLY
	8rr8tw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaygjuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:08:24 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990758837bdso47386241.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648903; x=1797253703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=ChGAIGDEzlLq0TBxmFrs3cMVd6bcDGwpIX7du5XSJlaym/lf1sIIEvUIMAyGwoNhI3
         tDKHdy+zinOcLy8m9hL0u68k2vxX3ylbUuqXQCU2kTnBBfHzDV9QLKjDmWOiyHWaoWGV
         CiVYGe8etpvNUpH5ZvE88Dczq3rly7zkAu8Yg/IK6f7R5UyP+tsdkzvGuZV+Fz6dp8S5
         sIizHGPQkbOMBfViORZZR1xNQcTJwpwb1CLKwRpHCwcqNSIes3gN+H7VL1bpVuCMcqML
         bFWX6nHkpGccR+iOj74cSYOegTyhb1RgZqN6eHWCM7iSSHuM0910WsuumHKExAaW79JP
         HWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648903; x=1797253703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Nkis4voj8+4FTJfd5/LFnUMpF8TGDY6YuYtB8AR+Nw=;
        b=Jkqi2e/BB0/fMhU3Kz89QsAUcfXatiVAXs8hkAvDY5lxWucWQH8g96z+0jsnnVw778
         FYbGotovopCLJJAZW6BofpVV7qKp+ztEn5TK/IAqYxpVBg4X5ekNPcPwfM1yFF27nX4n
         eEt4WSo8onQgb7UAM9n/9iChmEMyIP1qc5wj9RuOKtdDUuXTRmfEoeAxPEMIOnnpumYs
         TzZdYmvgFCxNwTbN8pm4ovtb9pW1uckMzA/YACs2s40ckFmdUCJ3j8vt9cVXRfmC6+kG
         IVZD+md5gWq4g+TbL49PQaRtydLAaxTvTnDMw9e8whEbSSP6cS+t62vk22YSvS2K/Qib
         9zzA==
X-Forwarded-Encrypted: i=1; AL+hErGKcsAtcg7dOYWLek71eECuBZMniQ5zeaM77988mu6VxPzhSchwpsDokMnFi4ErBVcG1f4AiCrG+b/Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+fdfkjtsRqTrHvNVjkfEWVJcQZ5pi7se/3pZj82cAUvhv/rPd6
	oIC6bPjTwTcIZ7gBhWAlfR05f8R3f/Jq7UyRALR/T/wHg+5XP/qFMnTjJ/3vxFe4GcVwfO7YEdD
	3goJF1IfiJaP5T4t+hJA+uYe/lCwwqnmQNjkF8WDXFqraGCfF55Bt/F4Zcf9SOPlF
X-Gm-Gg: AZFdTZccNwWVKW/6+iGZOV8WpxU6iFJGst9BByC0bBFatASARetHn5ikzwAYa/QKqNV
	/cJrfhGVCVZKJWYd7AOPTjCWpL6Q7myP4OZ87osSvpf3XtXLFIs2QR4JBm+r0uFgqzYV6TnusTR
	GWm+chCCJpafRCCbWKBnLYMvUsylvAFX1sx0kmiPsL7n71Txw8li0tJdXgYUA2cKD/BfrRkwPvR
	NB4G2QrQflvM2zLpBbd1URelo4Ac1yYzA0YYw0Lns+bfcTP7QGdis7XpjSDn/vzv/DKG0o2r0gW
	E/1dv9RP0Nh+FNVn4r1zbHcyXIIOJqXGRcHsIwJ96YRl/MJ9ycML46ByBDSOV4jNA3VY2Uaoqr1
	J62725gaQRjzTTM8OialdGCLoloKzxSj3/2/Vq3HFFEI5cyTMx1oZ0x4jF27dooS1Kex60g==
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484860e0c.1.1796648903419;
        Mon, 07 Dec 2026 05:08:23 -0800 (PST)
X-Received: by 2002:ac5:c00b:0:10b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f026319eccmr4484840e0c.1.1796648902994;
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5271778b86sm342506766b.58.2026.12.07.05.08.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:08:22 -0800 (PST)
Message-ID: <5af63cd1-031f-415f-bec7-af9866718111@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:08:19 +0100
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
Subject: Re: [PATCH 02/16] net: ipa: refactor GSI code
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Vladimir Lypak <vladimir.lypak@gmail.com>,
        Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-2-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXyECcTTooJTUu
 9ScHs4V6NJh+zH+3ydj1u0TKlzetBdR66plCliRlYqBcowgc21JJR4fY6BLWi8soV0jOC7eofbf
 A9UBJq8FuX5t3zXj/BUWWSOeAlKonkKHte+RxIWRBc/jxZ020g9aDiTf70kTe2WcVStAIqWn8fX
 xgiBviqvVomv2K1Zy76Y7djHl/7KXOW2W507q57kNJSQjJC5jvM2WZb2XBGXjSkWTW0j0LDKJjX
 jBFMP4vvkaDod3F6MfpU5gzK92eZgwt74sMNKhFqGaSRndtEhnKDddKFVe0Yh+6rZYKQA7wx45o
 jSXavfoNviG9HNz1UpeJUMQXlv5Yx9AYuuemwOtgBgH8eSmdZIa94J1Yw6+49k5X8dhglaQERi2
 uscekFYABW3KilBvsJGe+R2JARYSfCKCdalXHm1Egozt0TnFrnoJjv7OIdseynz4633/6mK5pEn
 /2MVfsAf2+RlsBBHt/A==
X-Proofpoint-GUID: cvLkLRt7ZDBFAi5zR2NDEiC8mcGqz_0o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfXwBzzQSpFGtbZ
 AZtBsR7nqk4AJlX47SmB2G5K4Kc/en7ogNtHx/O8YvwT3OnCg+ZVK3uS5edPDPxRjjZj4dZfBW/
 9eTWU+MQ3HHy9S3iVgcY2UblhywtMao=
X-Proofpoint-ORIG-GUID: cvLkLRt7ZDBFAi5zR2NDEiC8mcGqz_0o
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16afc8 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=Om024kZWvubvkG7QvgIA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
>  drivers/net/ipa/Makefile                           |   2 +-
>  drivers/net/ipa/gsi.c                              | 319 +++++++++++----------
>  drivers/net/ipa/gsi_reg.c                          |  12 +-
>  drivers/net/ipa/gsi_reg.h                          |   8 +-
>  drivers/net/ipa/ipa.h                              |   6 +-
>  drivers/net/ipa/ipa_cmd.c                          |  78 ++---
>  drivers/net/ipa/ipa_cmd.h                          |  20 +-
>  drivers/net/ipa/{gsi.h => ipa_dma.h}               | 183 ++++++++----
>  .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  61 ++--
>  drivers/net/ipa/ipa_endpoint.c                     |  74 ++---
>  drivers/net/ipa/ipa_endpoint.h                     |   6 +-
>  drivers/net/ipa/ipa_gsi.c                          |  18 +-
>  drivers/net/ipa/ipa_gsi.h                          |  12 +-
>  drivers/net/ipa/ipa_main.c                         |  16 +-
>  drivers/net/ipa/ipa_mem.c                          |  14 +-
>  drivers/net/ipa/ipa_power.c                        |   4 +-
>  drivers/net/ipa/ipa_table.c                        |  28 +-
>  drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 185 ++++++------
>  drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  89 +++---
>  19 files changed, 632 insertions(+), 503 deletions(-)

A 1000+ lines of diff with no commit message doesn't spark
confidence. Please describe follow the obligatory:

https://docs.kernel.org/process/submitting-patches.html#describe-your-changeslore

and if possible, split up this commit into smaller, more
digestible chunks

Konrad
