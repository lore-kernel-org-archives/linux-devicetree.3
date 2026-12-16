Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434737;
	b=BStzdLQwrP4ZzFUK+IJY6yaCClw4rPp/RWCreAzYAlEgQmVA1QlCxIVvx5z+X/SP57+n
	 +uMLdjudJdfyaYiew+7fQDsE5BGJqQyBPVigt6ROp6Uag0sW5z2iJY0hSxsn3+mWJC+t5
	 TC35xSaegVwCqEWNChoRLOkrfHYU03L9cjbYACjgZxal0GP/l3GVzJe5LI4VwRLTN6WQY
	 dgfNjqv3XeI9kZuEOWstX+0xZsT/CYXwTUUl0gfJeFqeb/P2Jo/F0Yj25cUoitnpnLaSN
	 e6PSW0Avcj2Mm2xbFWKXJgKb+ETneOrN1VFcVksLgIkJSupkTkOfVQrD3INhycIzmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
	b=I0Qrz5FzQVeBka4PByW2+Ap9QprdZtklyroKmRAKiqmlAkDSU5sNXPwDg8+OndlF89vM
	 LonFoNu1IdumVmRcT7HJNJxBIXJ/OoLeHY69DFwmFZZmIYakd5VhWFF5Z7RLLs0fwMSyO
	 SrRWbsLlyhnYYGr4PyglN0zZKpZqJsOm4hXyGlTvFcKq6pxDjSg5ckNFumTIrU4w0HJwO
	 RCtrWe4CbEu46HPV3ImPPS4cMHKkBOMxQ4o1xU5mPKpzt0Z8V1COaTk0RLcz1/9Z6lVcB
	 0MeZTlUlY95lvUoZ9Z8Ky766X8YG/naOr+K7vyuqmEeF688BZxOzW+k2vJHwNfnkScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Phlo0DDl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3FC606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Phlo0DDl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHQge2686163
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=; b=oPW85ilronEZZeEw
	gBO4MIYq3T/0sKfQnpQgxHqRI9YgKFLKtAAFKekRDrkeeq/U+IOEIYp/KYc9cks7
	Fr0p52+/VwjBJKjBv5gdRpuGP00/I2d4s2SyeOybPp+xL2yfkigsJev4ykXMTZr7
	zfaNbNtLMpG+yOUygspCeoOfUWAoii0bxJ6O2smxJCK3gADTDBj4XigobsAtWWeS
	7HNXlnvEQY9JjpZaJ1UfvLGUbw11pQJnm7Lj0DfBKniCGNvXNXVJkQ0SxWqYEcew
	mkEiq/SBvUfQVGv6QQkkdi6bZoQM75EB3tUpEjsKw2c6/VlxXue8535NRoowREz8
	5LfXAQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr8m0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so120234137.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797434735; x=1798039535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=Phlo0DDlPI4ALTsx7rW1snHnuSiwVCuqMhQXR8LjZTWFuBqeQIg8JGla08DqwAgyai
         jdChvP8gAF8vdz9RI9IgUNkoOKi10rsu2381TUMyNfg3l57uxyDp4TD9Ot3F32rcpw5v
         wDd/aDY86b2d514aYIPp6HmLst7ryT5POJ7HTd0W7mxDE8VKrPwqZYxR8dAEPGLcb5tq
         1u3O8bM4mK94kFxPBYgxrSpbcHPWJrq4ytcUCDKurtLWPnzPzXr0tIk5WyMbF3wL90k2
         8Ql1YU/5ysSjBh5Wu5pKUl6Bty0nfyfXIRgeJ6jLKEqSemy8aW3o7+/OrFIQ4r+3KUty
         2P9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434735; x=1798039535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=0P5XRJhu3e/DTm59Vs0wSvJC4B06l126QvDWnPYr293ufYPZpJIUfYJT6LrLOUIxaR
         XhFzFOc88HsWd0Nxllee769iljB2UxFqUyFPZ51os2U8VGv/D6+bGXqk2iPO/rctsrTw
         J5C+QHcDIETX8LKTedI7oWcG3ilOzG4kYSZlZ/jLzLfxvJ6gCcsIOYSQBbOE3Bj/IbtY
         0PgOJ4zz+9TG8qI+ZjfDnCnwXcvmyBleKrCqGoOegPcUTq/SDt95rfW99pNlSSkrmbnj
         /7Tsc67tvndZlHv3M3Wk1rHK++3qDM1QaeztHQ2WKKpEyXR/6FLMvXt3CNxc4s8qE/Bb
         6XjQ==
X-Forwarded-Encrypted: i=1; AL+hErEtF+y2zgDy/kfKOnG2mgaDicFpKqsLJ4m+PKebb69p394ZFHAwiVwm6Su76y07bY8iSk2mt3vEB04Z@vger.kernel.org
X-Gm-Message-State: AB4q+uEplqus6DaRJdCrZRWe3DG7kpIMFF3aWXGB5f8KYKmDWXuomTY0
	QXZmvf2WCzPALqcy7+8dx61qFoWNxVmJiK8Lr0TAdGERdzy2fV3RG+r92cxuf62nHzJZ0RzuPa6
	4sDmXoBTdjpqm2FcQUOt6g5iMDn5ADk3dcJH5O3/vpP0OrLa9CqJz/1zpz52YNdJf
X-Gm-Gg: AZFdTZddwsKytAwSxKPqWsjm6XY/9yzuHkq++90idKH35zvJPbQoLnFqsTdGvtMgDki
	11Dxw4QDS8H2WyEC5DLWPG+UFN0E0LJDb7EWBzmjhBc6BPJCYFts1GyF1oDAKq0sRTvWe2e3VsS
	mhi7gJliJBckg5zUX28q8IFpl5Gry2k6bOBP/sTmf5mSlbx0sYDcME5h1N01/15FZOuohFA/WAq
	+A3yR5CIpkGcIOz6EHYr+ZCBtn958+8B3TDzziVUCGv7PaBJsP0NZjPZG5xaZ+FGQTrnZ9M2Oic
	LVS4/nGHYKauabMjLgpQ03Vai05K2AynfUpVVwhLSp8/w6g3JCl2v/NUUN2ZytBmfoH0ob+M8KF
	FUFLL7WlA6/CT/kvM4LNRsFqo1CdJMMb79eFFqLLBdzKKbNtoOFtDoTHCsU9iPyPawIntNjnMJF
	sqw/tqCg==
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674314137.0.1797434734514;
        Wed, 16 Dec 2026 07:25:34 -0800 (PST)
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674229137.0.1797434733723;
        Wed, 16 Dec 2026 07:25:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1855824a12.20.2026.12.16.07.25.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:25:32 -0800 (PST)
Message-ID: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:25:30 +0100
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22ad6f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9qJJKydTBXxuUsxtbRsA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX8c1cwz7Cyi06
 2Dm1XioRFMZr44+pEwhhOMDeSFaO63QmnEKrg5vAIFtVPMZ7deS/IKvqARQdP0ZSBtqgCmckRz+
 oxHE12IhZ6RAJQ/ak8QZflkoaOvszjA=
X-Proofpoint-ORIG-GUID: 5i_Te3YTkCwZgJyjNSgrYJ1s10t1JKSy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX1MEy5LAs0Tr+
 mnIS2a+7evAqihqykOt1Dvz2I1LOPRNhfIQPVXsB3ANDz1o8e6i9SirEOdkPd6DXhcHOFvaGMvV
 rxFjNihuq7F80TvEiMnsnsBsJzpO8ppczGi2r35b8eCWaA/sOmS+MH9mPs7wvfIYam7toNW70Q2
 u64JN5FEvRt/PzDDakhX75efVy3cfVf/2IrxG3+X2NmmZ91mkK2Xwr5Gv5OpyCVSohw4eRcOuj6
 6F3KO4eMWbZ3c0otggp/G/xlbXqtonjJ1239n+cOK/ez6oYo4rBqeGFf60BA0tNUSDsiRz7IA3E
 Gb0uvKSwC3Hd/UZJTxYMslfzSRBJET0Lgr46BA7DUPqDd8HnMYJ/YsIrvIhkZAk/0SFcz3KwNw+
 aHJy0wloOIlAx8kIcWZBkKHJdHLtJFUX3ykYZvPmAv9JCchBeCi9isWzndor0zu7DKOZ8N+8tGB
 nqG8/QqD60ZS7P9teFQ==
X-Proofpoint-GUID: 5i_Te3YTkCwZgJyjNSgrYJ1s10t1JKSy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160061

On 12/14/26 2:10 PM, Anvesh Jain P wrote:
> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
> processor and consists of two Zephyr subsystems:
> 
> +----------------------------------------------------------+
> |                         OOBMSS                           |
> |                                                          |
> |  +------------------------+  +------------------------+  |
> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
> |  | Primary processor      |  | Auxiliary processor    |  |
> |  | Primary image and DTB  |  | Secondary image and DTB|  |
> |  +------------------------+  +------------------------+  |
> +----------------------------------------------------------+
> 
> The primary processor is the Out-of-Band Trusted Execution Environment
> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
> that depends on the primary processor and cannot function independently.

I was thinking, can we reuse Shawn's work here and just plumb
the driver data in?

https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/

Konrad
