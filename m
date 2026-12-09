Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796540;
	b=x8gcKbNbLlEWaoLw/NPkJkngZjA2tNiXawzcbSzDTVMYCRA110My1eX4EnViMJlGFl1w
	 vuvDigJ8MCzN8oJDVVAOJLGQPOWntsRtjyJ8N4+D9fUw3EArUpOikSosW/9idPwlhfvZ9
	 ugWQGdJZrl1ayPIVZZDHnjhrwnd2/XgvUNgHrvvePR0cRcfja0PDXkjWHRfYiKfzxPFHa
	 LlBtOocrNO6USYaZSaTfQZh3/nuqgkT0kQCYj6oVlYknkGyJf3T6C2zIOBMH9R+kxpnGg
	 ociQGOxzudR0beppMB6FpitsLyUhY9mgpBiXBrEj3TGbxozFEFJ7SWMKofsCElTEpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TaznaApayaP1k2jtvCVOM7lXNuLI0FjdXRWxAXdL1UI=;
	b=QmoLuYRYUod7fyLDmV6o9dxK4IZpMI7ckbI4yctcqjDuS6CxMQuFXeDwJ9KnTxncMuvw
	 bRogF5rn9aUHYIDsTpJWrJaWPHhA09QSYTLiBBgt9326Hidsj5CSVAH4Zd6dGiLQCLKLU
	 c14bTeBIQhgQhY7rTthvUdZkUXYR+Yi5WM7M5DZiRHS9Aus2lcVdgGUliiXbUAI30LwIJ
	 B53vMGyMzzCKm1yxcPyuCkl5XD1CakQcNw/jEijDwZXBgrUXjzqa3O2IWikDjWQD4VtKW
	 9jND3CU8kdpL+8jWIe2onkFloS14AjcPE66pkqfTI3t4+JXsuD87uhWWP/M1oEpNZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RdSoSAWa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNwtJBxE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64476606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RdSoSAWa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNwtJBxE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90Eimj2291838
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 06:08:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TaznaApayaP1k2jtvCVOM7lXNuLI0FjdXRWxAXdL1UI=; b=RdSoSAWaeuZ0EtYs
	dsKt+YZa7mY7i41AjZpLChyPxztaloCZlP27PR4x0+JjWrzI3NLQZtCsd7gkn5fS
	CEtTjEt/d1hJ97lAkJKeFM4ZOfd1m18iYXoKJWHB+fU6N7C3oO9RCXQO5LdNfRri
	KkhFEufvpF2AUdBGHSsJo3IOnHWNPtegkjXiTBa450Qu6Ea2VxtijQ6Clz3EQla8
	2kh8wuD2bgqnAFe9xg2wUYfN/1+ppJZDic63USpWp6LhetYhJP25U5lqLfaYr2Fj
	spaC7gcd8p3ldi71AWvJs1xl/gJaneMKTLJGo8tkyoHIHD+zNZ+4BC8XpiJUAqP2
	guWnuQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a91wd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:08:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso423538a91.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 22:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796796538; x=1797401338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaznaApayaP1k2jtvCVOM7lXNuLI0FjdXRWxAXdL1UI=;
        b=jNwtJBxE3PGGRKI4xNokBbbLtYvnE8i4X0iMWLkDESxnPuWSvrPPNJUkMcO91Q/qqE
         PUC36gov6R2bpX8XTwdDVRm0P872JtZGWAJS8OS5WZ2UOFtsQlB84NFOZPwJJ9TAkd7b
         3S1SuvHPyzVstEL6iZnGlNTkwomMqtSJ4mnuP8uNhjJdem2+IauqfKE9vvCYV4f10+Ic
         bozNpYcTvtRrF3/kn0SzQo4FM91Jr9/SBIdclOckZzArrUhGrjcvAQ8XASwYI5HP5i91
         ivlmvsozTxCYjFxj0Lg9aBx3rJrqac29tBtFolKk3Hi2U7I+F9Ne7Dmi72BTFBPX/pJp
         sYrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796796538; x=1797401338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaznaApayaP1k2jtvCVOM7lXNuLI0FjdXRWxAXdL1UI=;
        b=KvjerdHYO3QbWzKmd6dcqVzhhXWptsH5NYNZvBo4FCSuV0HJG4mfyZia4Vo2hqpbPv
         ZW4rbN4SxjmMggLtKTreOCgLY759P8e3v+vNbdjgvwM+3qiNrfFex/rYWssVvwXaqIhu
         ct+PEsnZIxfNtdvy9fTugLuIumVJPhf1VeyRJM6ItXYHbb/rvSWnozKL4fY5Bkxs3M1G
         L71CFB5EZN+pDDtUMQS5J9sNQRuoqjWljPmnPoZGf+ANyWM71paKOX0g626rGbIWW1Tm
         apaE7B33zAgcpDAX1Hnbz310ZaLBTA0/xWVtM2m+q81OQ3lbXTawOk215bKgquuwmOr3
         omPA==
X-Forwarded-Encrypted: i=1; AL+hErFsRNXjyFQVqSjOz7bOWqxRB8BcZrohQYd0m0lxeOtIF3C0iznbY742ASQYtvagrwxk3ArPHtbB6CCA@vger.kernel.org
X-Gm-Message-State: AB4q+uEFn0lUPWniYjlGIBdy2D+bu+OqC889UQd9R9lYkF5e1Baowj69
	SieWpIgzwe8CJ4E8kk9O/LD3vAstyEP2jvZOXndG/cGY2uDjSZ2v6uY81y6AtOribSdaDdfUJQd
	J3k2H6QuGgbuL3De5ubNqkrhZKib0SUiJzjDNGrO9h1YWzvwBOIU+ZffNjsEvmCKc/Qx0+hBa
X-Gm-Gg: AZFdTZdZ5LyVOJ/tXVtC/5i7MrvM9oep30FwBpLE4MTTf3JsxwPhaLebvik5g5lneDw
	oF4AOv8JeLj8o1Pr2FuCIQM3Db4QXuXHBKsm6D0ggcSFLD9UfYWoCGC4xD8Y61GdYOvte/A0hkm
	MuASxyhyaIZ/3SjcwFWpFKHyFlZP9iOuMdUZn9njQVKrI3I9DqB+eaIIrcOhYhlNKi40knf3FEp
	ptoFeYPUAyL6RUFeM68V+tjdtFcHd/YeA/D2jdT3QF0egrUmzXpFF4Jg7MN7S2ZWj4jrr7Oos8b
	e8vlw9H9EIuhhSrdW/o0afZ0NRZ+Ux055iashD0mSOzlIfiJiz7Q+tY2OLz3E4XNuSQgSl2Ze4c
	0HZ7A+9Jj8iLVMpoSRLdvHTLLimlKgf3TEyEn+S5ftro8KFBjx3YDB8SzQnn/jmrHNrt54YTcK8
	t4TNBG1H4gF6iORE9AKYULcCBHaHapJe2fFce+j5CkqiYSFje306QBUBwz47laS2wlClhJQ/ej7
	Dw=
X-Received: by 2002:a17:90b:5410:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b86f6b8849mr2091029a91.22.1796796538195;
        Tue, 08 Dec 2026 22:08:58 -0800 (PST)
X-Received: by 2002:a17:90b:5410:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b86f6b8849mr2090977a91.22.1796796537454;
        Tue, 08 Dec 2026 22:08:57 -0800 (PST)
Received: from [10.149.108.218] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf01sm976662b3a.2.2026.12.08.22.08.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:08:57 -0800 (PST)
Message-ID: <829e2765-5339-473b-9b9c-c34cf984483c@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:38:53 +0530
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
Subject: Re: [PATCH 1/6] of: reserved_mem: Don't report a freed region as
 allocated
To: Rob Herring <robh@kernel.org>
Cc: saravanak@kernel.org, andersson@kernel.org, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com, aisheng.dong@nxp.com,
        qperret@google.com, sibi.sankar@oss.qualcomm.com,
        devicetree@vger.kernel.org
References: <20261201094102.1645095-1-gopikrishna.garmidi@oss.qualcomm.com>
 <20261204224658.GA1375606-robh@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261204224658.GA1375606-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18f07b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=W6uR6rxdPO9jEa1Wk1sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: d9svSqdt2nOQ-HZ4o9o0VD5n07mMjlbz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMSBTYWx0ZWRfX7aZubR5ba2H9
 8BRQiTCa1M1oeLD5P0UXn1pzhIwBcZ6Hw873KfC+T5u9afmNl6N909pMdKYvaJn2neNLMSJ4glG
 3gMl0biTCn8fPNImgt7deqMhIKNgO7gnJllKTTfC3yXac9L7A5X16SnB5MuUeOKA0GEJB/lpQvR
 leRYfLT2N2ZLZxFf9IUkJ1DH6VCVHtML2/YTI9eohApejM9x4xjJiUbscTeEQLpMkvN75XSuiOo
 W9U/gupnuLEWI2a/4wmlHVniz5MnaxHMmOX9+iV6ssmSmW7998eqFwuWK+SvaTyKu++LJBgW9xO
 +TLt8O5ik47u64SQyvSDFE00PIwXC5grx8RIS/nPAj9sJPx07HLPuMBl6S3CgGnvS9rfVegJ49p
 q8vNhV6F4KMMxiT7AQ1Y9QZIsh30xl/waXZy8vbFuWvobA+ai68dxfPy6VGRNndcr3BcvhvQ7xZ
 tTjo8RXgoV2GgBI3YXQ==
X-Proofpoint-GUID: d9svSqdt2nOQ-HZ4o9o0VD5n07mMjlbz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMSBTYWx0ZWRfX0cVAKQ/Dlf3G
 +pvSiQXLM/uAkF1N9lrY8uswg+XHBhZLJo17HUXs/LHJr2/DQfPO/GprIFkhX0bZGW/Pfn0Bh4W
 dTQQBIDDc3yq6TP5fG5X6Osam6n7mQI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090021

On 12/5/2026 4:16 AM, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 01:41:02AM -0800, Gopikrishna Garmidi wrote:
>> early_init_dt_alloc_reserved_memory_arch() stores the allocated base in
>> *res_base before it marks the block nomap. If memblock_mark_nomap()
>> fails, the block is returned to memblock and an error is returned, but
>> *res_base still holds the freed address.
>>
>> __reserved_mem_alloc_size() only treats base == 0 as failure, so for a
>> dynamically allocated no-map region (and for the last range of an
>> alloc-ranges list) it goes on to register memory that memblock may hand
>> out to someone else.
>>
>> Only set *res_base once the allocation has fully succeeded.
>>
>> Fixes: 7b25995f5319 ("of: of_reserved_mem: mark nomap memory instead of removing")
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> ---
>> Found by reading the code with the help of an LLM.
> 
> Your email threading is broken and I don't have the rest of the series.
> Please fix and re-send. Please Cc Marek Szyprowski on this as well.
> 
> Rob

Sorry about that. These patches are independent of each other, so I'll
send them as individual patches instead of a series, and add Marek on
Cc.

Thanks,
Gopikrishna
