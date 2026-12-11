Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004867;
	b=MwuAx0udF/hlU3uJOz8J1y0OwdyLyTTLMw2okyiH+zkAVYzVjzVfujGVhYRBCdzdxx0h
	 dQynEXHIdmQxrP/Q6G/S6zlVkbWowPJBl2U/vSeMi4g3n77gpOxEDbQXhj0cB/KDW1tqT
	 OdmQKsLnH109v8EhExBWhYr5eCTdUORjdbLY7qWaWZ9bfKB495/Q9fyzpJeNTyvqX5tXn
	 zxUXbxH+OYL1Yu3l9GLaxTIUioW14+QzdrPfQqtwl6jsvGcJGzczF/X6oAUKYzNEOsxCw
	 kTQQ9iybzf3/LYDzJTjxRMoj0vu5lqeRwkswc4hTFYChdazwT7hLXrw2Pg8v7nPKNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
	b=I+fY4IrKBmdanhrx12HBhQs2pK/NPD/LJcm/KwcXMAk025mV1xbk6PSKV8AGdmIG2Svd
	 5TNm2J3cpb/beSKJ7J4yITkYBHwHH+fhwvlWkzBH76YMtuV2H2oPpw0CBGHozcrA31cgV
	 PXXGrv09TTSA+cGAtKrdX8yQ/xnD22yjIvyTkC9x0kdOMcBKnDV3Lq8ahzZRuTXOdIttl
	 J192UtoYHB0UVRTchY7vI0zCGlEd3YlOaCULHMduo+bMoo5Z4wJj1dgRGl63bSfvM657C
	 THM66aGSASJDzWXlo+a4o3/BSBKEEH1jibvaMf5PuB+KnDyvxW5Ljo98gpCmXCchxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D5Ty/y7u";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C3E606A334
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5Ty/y7u
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMM5026556
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:01:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=; b=OsRNlKLJICQNtsXu
	T3HBruqpGsmZ/+qrqJWjj8ZijMHRJn+//p+s9i2uRQd7YmYRdlYbC4DUt8N8WjoO
	CG8bIEJhUkO0gwx2ujTe4H7kGMEXRyVKsCal3uc4B2MYLziXAXLui4BqC25zkeCf
	/GkJGe7KkEg6R3xwFxakeEgStd+EiZya8G1u0W4odzR86ndGrXb37/+ykXP6jdqd
	89pAzkmivat6gJDEZthICL4bdb4Zpms3QDNZA4recg2AhU/biLoTHwkOKutWzl+3
	nqBd8yGohJZ91apPU4BGtdmrhcjXutJEkUMKFlTE8GhkWUz0ChxuPQiBd0WOb+mj
	KjkUjA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbaya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:01:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a39a014daso5403785a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004865; x=1797609665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=D5Ty/y7uYczzZ03ozlDkK9Hbka7xMpEJntPvX1+OGFCANMcZ2NUBCmu987jyYo9UNi
         a8oKFUuc4uNNTRkwCc/z/FsCQOBRK/KLgxTTyjLXriDmSEl4oeRi+R7qWO/hzuOytaRV
         HW8eTXDbFZ6mgat0ltCdFlNwHXEGMI3E4Wv+ZAYUfrwCg68bTFqdqI6Q4xPq1cPGlcWz
         PwbIyiWQ6xvM7auPSk2e1u3JoIDmIdh8+ueXU8OFnkRbchPSuNZfzdmk5uvcgRF2P5yN
         eYBBBVUal6dKjWaKqpWj6FAhJn1ZYNqJAj9V+CdfiW0vDMCBbZnGd/oJEqx187kRiSvp
         zo2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004865; x=1797609665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=xrPfeQV6VRHS+mYGVCQfAGkI5atmSlTGESej3ejuXnx+z8l2qT/wOTuXyN7BCPzLZd
         57LM/H3Cp96VU5Fu6VHy9c7rh1HLqf6GxpMAJrgai2zR7Noa1orOTFnBTQKQcqhhcYUk
         yOB6k6BOdNrI1MgVKLel3K+00KlM4vof2c4pv8PO/JOhzvMPr8Y2+1fq89hC6xUiuz3J
         KpLz+54ksE1nb3YOd7f/k/7X0XNCu0rGQBlYZjD0MM5BYn5i1CMkLoiwJyJrimZFVfJ4
         SjK2vR3n0YUlqAeGk28y0fe/FktsWWc2cQiAz0BPhGgt3mTCxlgAFIWPDnkKwlZhaAZn
         Atcw==
X-Forwarded-Encrypted: i=1; AL+hErGDJRDOP+s00G8NbDs6+7iEXu60QbG9mL5AJt7cNqrg9ULd2xTsXoN3+ZX6YjQOkHuIpMAmXqLyRHtX@vger.kernel.org
X-Gm-Message-State: APuU4Z+dSgxRJROa4FCXxj4JfpfYWlIFfkmwNn7QpiaDYE6T3Z2/g1Z9
	M4ei+fI0YYA0yKSPIM8ivguJcXuPt1ETGG9HiZ8rsXe2xSsLtzgeumwHOVL/NLXf1rLp+rKOYuh
	sWwRJTDkLnEztMIPWvG3tVutCTfBkVkxQyfiV4iChDg+aVC+2ot6s3LvTSGgKDR0C
X-Gm-Gg: AZFdTZfgiBtE5XD+XmUY8izQj8qc8UaM5nek4C6KtXyLOT6IWyPn1KwFAkNUvRL5+JP
	KhDPpdzoUhUmYD00iRjxP2IZ4ucocqa6AjIijdnsxgonVQ6sNiCp/4JyPKgIEqCH/4PTqDVzOni
	Sjn8MbLyPs1GviFPYUiCID+FJsdCk1UCaffjtAZcDvQx317DFZGXL0ZbeqNRJf1z4Y41+Rb6Ke5
	sziPEI0kUNr+NOc7KLNfORVt3WbISt5LcL3U7OZ+UQpppyQpsyYXaxjUs5qh0slJM7bqjDMGTOg
	mpyMys3Id2JgJJJTJzOSio8tlTzDeiGRm2rKqQr5/QX70zvCrY0Qfpylc0o/udOSJanIyzMCcHk
	qKknOjytt+V+JwnL+e7YE8a13qYT1KrMWPi75wIPbcZ4+uMXrm3GZd6Bn3GCCtggCzz82GAE=
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416742785a.5.1797004864795;
        Fri, 11 Dec 2026 08:01:04 -0800 (PST)
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416661285a.5.1797004858620;
        Fri, 11 Dec 2026 08:00:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm95348266b.72.2026.12.11.08.00.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:00:57 -0800 (PST)
Message-ID: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:00:54 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: tagIo2gxXNlHgzFw5-WTrmE6BgBlVaEX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX34U/DC7Iw38C
 paDrWGkaXkw2LrThCPDZWviLHnNPX68MW+84AYE7+TRxY3sB0QU6rPczqRQONCEfZ8nPlfY1d9B
 ou/D/2vqrawoJNFPAO5cW2v2A8SKBY1ywcXKUgD6/uR881GpSmw0fpX0u0KlOud9r1xzcEaDn8j
 huVl6BeJmCxXLBGb3QrvcFdk0bO8FlvdF7a23Xv09jhW9wLOLIzzeIkFdlgigU2go0RvMALmrvv
 8b+UJVLXUK7/EN3Sl6tVSO2WdVxLRH/Bq/wLcMuQG5hPXdKQGHwUClg9+Jte7gaDj/zzY5v7Kih
 kUWv0rUrRO6WmXUJlDzffekSxkml5mKcCsRWMY6aeL/4aI3mVZFbSJfz9Ez07xkbhqktoh7UjLd
 b3j6vMabTCVgtZRC/CNeJeuo2GuRKBhFYj3dyo6e35UpP+Ewr6CbewlTKdx/xwgB5H/XPnA1NJ/
 onJ9V2VR2dyHNBcYEBg==
X-Proofpoint-GUID: tagIo2gxXNlHgzFw5-WTrmE6BgBlVaEX
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c1e41 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=IIRzOrr3bYH70qOWrVEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=mxCLXI9J2Rxn9BLtpMwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXyE4P45qooUFE
 0pAB3ltLYhZ10MeNuuit4Awvu3NFrqKbr+aWta5Hw5geMhXmbyvN7I/CKso4ap/9TwbXtEEomNi
 fn7MAEqu0it9KcTRxRbWVNos6kbCQp8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> Add per-CPU power collapse states. The downstream "trinket" low power
> levels use exactly the SM6115 numbers (silver: entry 290 us, exit
> 376 us, min residency 1182 us; gold: 297/324/1110 us; PSCI CPU mode 3),
> so reuse them in platform-coordinated mode.
> 
> Cluster (domain) idle states are left for later; their PSCI parameters
> still need to be checked against the downstream levels.
> 
> Tested on a Xiaomi Mi A3: WFI and cpu-sleep-N-0 show up in cpuidle and
> the usage counters increase.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

You might want to add the remaining ones (you can ask an LLM to
translate trinket-pm.dtsi into arm states) in a follow-up

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
