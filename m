Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648444;
	b=CJUmw+2w3kxDqUurW+HvoeW2NGoXrvo1VJWYHqwvu3zPvx+Hj0nrxD0bzjRbUsuwTyCr
	 92w+ug33SCxxdKrkh0bQwAkAoc9VtWLT1uu6AHNakjqXuTYNa25Y8drLn9pCwlOJiWYcU
	 Uq9fUZ9s7qnOX5HNJAqBAzbzsCBXIQq3/WYmhorZUgfNVvVjbbyhSsOwgoc+V4ZgjyEKW
	 Oq0JKzOwHUkbse+E8o3U/UTMCLqFbxAewqcDDZP1DM9ElniWL7azFyK/qsVxfL/adp9+h
	 3HsqBAeXzP6RyOlibzaJS189Dj7wnnjAMa8qDmKonsYHdjO6TvIsbonT4HRFrunLRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=;
	b=pjMKhnHhnmIlh9rOGODAlP+rUIzmoIbz0/0L/ZyCX9By5uMn58+399jmrUZ1GN7yoPW+
	 OC4Gvd+pYoYwN9daejmmf1m3E0nQ46KtZj3NyjXuWNq69ceCjh83KlPvweYZG4e2qjmbL
	 xjNE3d6p11LYfMyytd1ePzrOFGVjp+iSf230//yAtk7tWiFugDjPQm9JICP3Z8Ij9YZRk
	 eHVDAx1nTNZGhIIGQ3oP6hiS9BEtooeaIMjYgTeu/yz+VS1mNn+eOeIPOTd6BlgHKffdO
	 i6JAg8QcG3pnC3UpkUh4kkTk8k9dBm8Bbuc1sMmqxEpdwmbh69oaayur1xYoyqkjfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnxpEAd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HHK/e6cm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C28606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnxpEAd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHK/e6cm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsOU02889411
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 13:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=; b=iMnxpEAdYEoFAZpi
	qrbsqERoen8PQAMGkvdeH/ZineZxpJZqxszg1fVZMN7jVzC9O1KcKEvzI8LtdvCP
	invrVL7fhimARgGEDtueN506dDhzjN8JAeX53e4XSTMQ7wOA3/yTlo+CMHNssLq/
	LViVkynYCjaFaQvl845yJ+AN9kkEPZ1ZC0EtFU2clLmwhLf8NTs0gUMcoum/epAL
	Ky4Q/FhwaMQxGK4v2HAHJ/HK6Bi75r0ZzDS0ZdxDFTyo0H6b4IgKMq6TsQPZsXDo
	akq2Gc4QuxZvDtGLuwN5ALmXPRdDVfGHPRPQej4qcvX3vfTDxL+PRb3M0nRvJBZj
	7XcBdA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40ear-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:00:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so5401061cf.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648442; x=1797253242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=;
        b=HHK/e6cm7b9b8R7WulYYo5aPsDlB0iWAe6lUeGIjMdwH1w/xzzdsyHy9mxz++wwZAL
         xdXgkgC3G9uHYqbrYOFynJ2pIWQk/SF43UXnMU/nv54T7tHY5QIS7SpGPAuzWwfxUj7N
         UFbAPlF62InT1yr5No/mdcxJz/aO/16YBafP+5FeNcVYp0zoSyCmxRVnqEjKE0fDg9X7
         hkbOiljm3h4y6WRP4Xi6OlOnh7r0f5xV1xb8hF8zWBSiNVIxhFOrGnIuU3/C5jrnZ0RO
         W+yMMbVFlp6u4zsuL9ZnJ9FCY1ZmomdGL1Srt6kR4jUf0/kWQtM3CHikAzEuG6tNcvGZ
         w4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648442; x=1797253242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFnJs3QIrxqxm5MpVcway3+CnubxCHlf5WDY4BaoGQE=;
        b=PPsxKxsyb7M6kX40SpmS4vyTsDxWt0tw75jrUjpveC0bKUX/xgcSvdA8qEDNV65xsF
         buK3CYpcHvQCw4FrPriEfD/5WelnTRjw3z65tEVnnWr9t/bg3T2EGV3xjrIvzWh2soCs
         f0fA66s7BMJPjUTOYqpKXlVD72VPJAXe/3PGaHVFUaEhROdWg50EjuDm/LesG9cx/HR6
         03kAXaJ2s5+MZmyJatFQjp8voQDN4Q5BC3nlMzs8Z3fbgm9uH7Jmu3gaMikt3EaGWOlN
         grWs0+OHh5rs5ODCaMPGyMisxYsSBsqtIRUV4HR52ldSxgXDu+vVFUBRbVSvpWsid5Vv
         XNsg==
X-Forwarded-Encrypted: i=1; AL+hErFvrIGXLPA5rXKPgQcpZjBMsJj0HFuRVUrjGHdE8lsx5vCKD/bAx1l8Da+pt8hEKamWmP/59DZ+btOm@vger.kernel.org
X-Gm-Message-State: APuU4Z9AitpRRb0oBFQ1SZjbpi3C/vtivIw6+xwXqXWMVUoNZ8Da46/S
	tFGX2P3Ts1+dDn1MVU8X2Y5rGEe+gSTYaMY4YXtWLAUAcNFduGeFjZ3v3wdWHD4hsIm0nZLGxES
	SFcjQ/E0T3Gpp8YwG+Xfl5wqd9aBDwVeu+wcthXQKvXu7HzZcpfbIQ8UOlrWnt9Rp
X-Gm-Gg: AZFdTZceXxglxVcyfM5tRT0umDEhs12UNQbLksPUtixjhxt3mQ2fPJTcY20DneMBwAd
	xiUskEXRMcqIDbbl564qxMYf4+668whOR7sHVklp//Lii5TAIyMuF7nk6S7ZfjxW7NMXXGSS2bf
	Nyi1hLlZgJyt5K6ZAZBHQMHmGsGtoBQYNnQBfgYfxCs7mwRGknVYg5OGb7Ofjyg8fgaWUC9mIrn
	l5G8yv8S3vHLA5XsV8yJec40Tq99WY0xhuGM305+gscELm2Fm3SzjUTODVEO8YLENR5wGfQ3PUS
	fNC5mwF5QB3uOaSaXSwLz1fNXXEoCakfENPeNbc86BaCALUbRG/uH1EiJKEdJXprByNnl4lAYiW
	mW3WR6EgM1gOcEYEFYZxjCXbO6UIQB0691ynnK/UbetLma69ig2GZUgFgJXohBc4It8dbUQ==
X-Received: by 2002:a05:622a:8d05:b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e45ebf6b1mr154815841cf.0.1796648441561;
        Mon, 07 Dec 2026 05:00:41 -0800 (PST)
X-Received: by 2002:a05:622a:8d05:b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e45ebf6b1mr154813791cf.0.1796648440518;
        Mon, 07 Dec 2026 05:00:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381e91sm422725766b.18.2026.12.07.05.00.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:00:39 -0800 (PST)
Message-ID: <936415ef-9164-4a51-8237-566f302e8e99@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:00:36 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: lemans: Enable the Inline Crypto
 Engine for SDHC
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261124-enable-ice-sdhc-for-lemans-v2-1-0bfa9ed6b4bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-enable-ice-sdhc-for-lemans-v2-1-0bfa9ed6b4bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: G3vlskZklFFKxfaApIAVmN3_AstORmHD
X-Proofpoint-GUID: G3vlskZklFFKxfaApIAVmN3_AstORmHD
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16adfa cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=qZkeo8UN3jEFniS6j9QA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX8CT5IDN1DC9A
 yRrE7omDV68CutDNZwxW95DwysCJVEW7Xue+ILZKyE/mKx/BT1o9cCaOwSNBUJJOIcI2z0FFI1q
 W/WezxzvibQhZQpbebzOoE37Rgv4Ebg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXx1f3rvutLcyT
 FbHCSHKfpvtvLqeXfr9IxFPULx3F1V4HYGqjVBvXp4GhCD8ucHVvycSD60j/cOPCXvZEE38CKqU
 YDLw0L+owKoUC7gGYL4dXeJq33ciDlmpKEEtfozh1GeNFj31XXx0Qh5hxeLyCc3ko9NghAhzu1V
 WKpBurOR8dXI5ONTjP8KslIbBX9qxRfhNuYptnZYoty5klnw73uOwvjo/idn3H9c3uFKIESeSSA
 Gf7WECeOR6+mYllsW3+7mr6OZqK1TBHkbdY4zfSHxsHqfXRU02pYc1RLBK21JSenniaxnGoFbD/
 pztvsiRXOH2OH3Ykv6cQLSGqC+fPx1dz+BYno3K8HB33NJiRgt0nRu/1N1dDv/DOrKoxmIgTydZ
 PbwPKLvzqG69tgR6Qiwxxkxrdpji2zkRC45bJObsyZEFS7gHXt9gw4Dqq4ZsUWnshdoMGMkYFB7
 cvAFX44MpdSHr/JgjJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

On 11/24/26 10:13 AM, Abhinaba Rakshit wrote:
> Add an ICE node to LeMans SoC description and enable it by adding a
> phandle to the SDHC node.
> 
> Signed-off-by: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
> ---
> This patchseries enables Inline Crypto Engine for LeMans platform
> for SDHC storage.
> 
> Testing:
> * dtbs_check.
> * Validated on LeMans-evk with custom Mezzanine board for SDHC support.

Sashiko reports (rightly, at a glance) that the ICE isn't considered
since lemans.dtsi lacks a cqhci region under the MMC controller

Either way, the ICE node itself is correct so..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
