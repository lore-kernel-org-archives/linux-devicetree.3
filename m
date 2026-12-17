Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527457;
	b=diNIRId8wpYqOUiv9J4GIlbILHcSoqfKqB8j/0vnHC7d6LouIM2dlXblEEcnExUCIer/
	 ciLB637ZaEPh1gTSQ2W8RGD/u0fmcTTA7A54bvJIdvh74fhbp/mXh9Y4AJD1BPQVLU64U
	 nSKJZBZ9hPy9ZEi6A/o3D9YiaPv8iLvoaoVsglCbK5zZPKdggJ1rEuBXgt9GK7A7c/t1+
	 vqGfmc7eZ5w7qlaibDvg9YYRCmdEuIUGzrvFrHDaLRjBda42R1QxbWDo/7lWFQMZhhsX+
	 9e9P3F7XR3ldy9rcWF8MbeV+/jj/WZOp3W/UfjXR3DLWsD3yOWhpe9kHaxD3tBFi22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
	b=ulSz5/wR0RqLtIcC7rVoAhBCAYNQQDp/X+Pm5KbISTg8rOEkzXgq4FSM01Y3pGtLqaaN
	 u06U8pjiBTUuuV5BEcpRGzylwEFqJvQE9mw4oQq4h5Sv4CByy/YST93P8AaTYV/Y9VCpL
	 UnZoPXTwAtNjTBQoGgHIWr+akWOVWzAFnNRx7Z9Y9Dzh8YKZHj3bGQ2kFvq0hRUgJ6Hg8
	 3AqRse7zI0vgN5dgtxKB92tSOHDwCQ9hNZRFHVfnzUCUXtqAySWNpMzbXifnZLZCGcT73
	 5Awc/UIJ8xILpyK6M419T/L456OBOxrGLcBb4RBlIDS8EcJES8K4oBR8x3wtlicrtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBILOPo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ft7G56UK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA936606A337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA936606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBILOPo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ft7G56UK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8lae674034
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=; b=gBILOPo6Y1lpHUaU
	u1ZBL2GKP+ziLMvnNe5XsPibMGUDUWyeR9APAc47zJ/8hhddYjXVhqDPy1LLJAbH
	Y5d6XdG0jcq2SGUIC28kaDJA+bWUH1BogB4p7yW6gTIrH47hqZRaFpg3s+qCXn2P
	zb74xkA3V6wQUmOa96Thjc7kbAxbvKqrRYg7Va7lafOaCn15aG4A7CClxxB+TkIm
	axHcPft6/gc6AiMb9NObsRbjhESs4fS9kg+dgHZGfcKdsghbi3Rb+PnOL/zWOdwg
	bdDx+stcONgZLAMsSdQODHeCjOlAm27ZZKDwBZyon1H+sNukvf0ygj2L2fQVuhSQ
	4HTjVg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9rxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so65506e0c.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527455; x=1798132255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
        b=ft7G56UKFu0ieZbho2QsUgffkxgtmLe4ghuqmL/keF3x+Y5n+OCsNIQibKTtCnkxod
         tjSzDd5oBoTQIyWDe4Vdzny7QFcCeQlGjHP+bOoi6qXbk/37PcxadLXZrccboFRpiGDr
         vWOJu7AMqVd/vrlWidmag0SYInUshvobqLShXaPtmLkitwjWuMFYNwszrQcSHi2RFjF9
         WGeivcEXZNp1TIaaPgMhPDm3mq20YAtDdnhqvxvsxFQO3SjV1iMCPvuwI0gWVqoc+RD8
         NrhJRrN3RInkCSplr/srkBsMWuD27/P5tLAPNcbD7jfvPf+R6/ndo+49piC6ydkU+ocF
         IWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527455; x=1798132255;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
        b=sna13dXZda6cuICMEk/UN1493fSN2IX8d9VYzevnMWfljNYuIs5UqnuYuldX5hi7LU
         K4jsUYSNyV6s+nTpleNQ2x5KZ53/hNl6EXjBjbkmE3+e4uTPqqWbkOOXwUQiFVqHYnpe
         z6+oQzJgcvJaETlT5AEjrh6yZuQkDa+kxXbhFO3pEEJzBhOlhOhqag+vItKkUI810hAm
         Q9vmNWQ4doT3MKpFzzAtBYiK0pqrXvlR87BGMwzetOaULIaQbEfEpKtMIVM1JRha0Xb2
         heo/F/vclIjmuitKnCCzolKQYF2v3kOz/MQwJtSMjYn3zqGuLuYNoASEHmmqLupNzKlV
         AOig==
X-Forwarded-Encrypted: i=1; AL+hErHewYYgfrFDC4cxo/ewb0zwGAz1UlebY/ivsi4p6RZNBpVS4l1w2qVoPn7wz3Qb8hzyPHjVCfk+THMp@vger.kernel.org
X-Gm-Message-State: AB4q+uFJzK+I9vutQDq0Z2S/PKPcQCKYm+Gj4N3u3u5ab5GfxQe0UdZs
	+qoT6umtyV7wLkceogCpwWyRhKAsKB9wgBh6ScXFNei3y14jf71kx7rVkQFqEVDV/k4135/C7AN
	BQccuMXSPBsrYzbTvAT8nJ+diEMqe4Heeu/BedzCCmJgtjil7gVGUhCJQ/UFkGMaV
X-Gm-Gg: AZFdTZcWqVY7gv7+8oQ/DXUprgm9896oyj6k9GSe85wwf+3L0Kdaho+uexVznV+UFv6
	GxiSjbeDTBG/opxnXM8eIngajXDTmum8BWLgj3ZM2VgYHCV2yAKfevr2kGM0NYz52Lk6Wc2Udj5
	1QP7fZ0SnkYFZQ99fXrQPK1T0dM62dOddItNWnU5xIkF5h7I76w3BnVrK6Ck9warAP7//t2OjEM
	x8cbERiI86avZCuLbeE/ytqySNTFprrvpVMmfQyZ5Dhc6VxfnUoywYHNI16PzdXt13vVVH2BOtA
	PmwKaC6B0KmWRgTfjE5+es1QYLiBG5XouGYaVuWnra3GGuqBXDe82fWxvEsbvacp2W3UwRADyK+
	MReiBiAwRpeFHBiEI/qedqBLJhBW1t1+kMJFj7Am+nHB9sAlwmWoAqk8lhAntKq+QV/pRrkDoXu
	Yy02j85w==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1597773e0c.0.1797527454773;
        Thu, 17 Dec 2026 09:10:54 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1597726e0c.0.1797527454251;
        Thu, 17 Dec 2026 09:10:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm188147366b.28.2026.12.17.09.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Message-ID: <cd3e7349-c1fd-47f1-8b8c-a4a86b08d835@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:10:51 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD"
 SKUs
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
 <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b24179f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=3N3u3Bh3kxdobwIFldIA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: BP82O2hrd7bSIKjeatiGEcwWeMbtQsBy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX4lHJVuyRf4up
 pgMyPziln7VT57ypRnvYnSSJubDeXBZuLMk9lm6VhowsnOLXaxt4m+gPNARFOqmWkZYWJPMf8hj
 dQWJTAjPrAyMRtLF6jQfMM7hFc56J4I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX73an6HBlwwja
 ZHsGck7Glux/sx8//iOeAYSZsnmc2uklxTVI/9cmWZmF+acR7OO790Ya5zj6EYE1pAJVjYFr7Fr
 esC1/iToGObC80+hCHAEqhsdkH/0V7MpvfD7uVwHKXwVPRS0kl/2hz1HXstV60rTIofMbp5FJlS
 UQvFgQpKo8YkK1saS3uaCvP/ZPRTblNM+AixUlRooh/E528U2DOvAKlqRTkDQKMHjIB1yW6E9/8
 e8DWHkx/McgAkYQ3CwPla2NZCmnm0L2AlnAU55kaHYHB7joe8SzAKDhgtsk4ydGnDRx3untj9jm
 NR+Jr17T0KaE6ufdnPFTrWiTSO/2/YLdWoFcGc36Z5Av7IzFyE94H4K2HXSMn+BqXI3k99iAtY2
 789lJrJo0MD7z7H5AnUkZNKEZMLLOIZLMpmIiD8jrI0gWydIMjT8OIuez4O8wTJ2swxBAJeCVkl
 p3QYVzOM+5eXELmdLOg==
X-Proofpoint-GUID: BP82O2hrd7bSIKjeatiGEcwWeMbtQsBy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

On 12/16/26 10:46 AM, Shawn Guo wrote:
> On Fri, Dec 11, 2026 at 12:48:18PM +0100, Konrad Dybcio wrote:
>> On 12/11/26 8:43 AM, Shawn Guo wrote:
>>> Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
>>> have NSP2/3 fused off. Booting them with the full feature DTB results
>>> in crashes when the kernel tries to bring up the fused-off remoteprocs
>>> and the NSP2/3 CoreSight nodes.
>>
>> Is there a QFPROM fuse we can read and deduce the state?
> 
> We do not want to deduce the state in kernel, do we?  Kernel should boot
> with a DTB that describes the SoC correctly.

Right, I guess that's true..

Konrad
