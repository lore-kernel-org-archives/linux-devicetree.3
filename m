Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320806;
	b=1vTEdcvjBBwU5p+6DtYoeIMQc5JMnCisD5w4S+OI5ZZ/ZvweobuJem1CcUyQashsboaW
	 WQiKl6sIeDKVZiEZFrEeSn+ioElTsQ4cnyEPjzugLseXy7INuFuEbMJCU9vnB1GAP7bol
	 vJDZGhOSOqw42GR2whJeJWVDV2+XEtYX2SrPEf7uPjbT24WAT3cYPqBW0BOlk93HdrT99
	 kpVAyM00wQlXVwPPtwN7w12y7FPOkofLQ3WPICPjIMil/Dj2FQuVtoJXGoFxHDR0MjVHc
	 FowT224nr0WQDOuibc0oBGHfdvEkBLX1z3Yes0Ah1V5eaRwNwORgS/CKpQ5o6QQDExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
	b=0EklF2xRvKEbUo3hLhz5sYXoysSW5T/2i4/RIVOVim5YvNy5oYCVI0/jhlVyj2WUuKV0
	 qMeXJtIF2e6B/de3xDzAQ72B3rWFDPdM1ukGbx+hCgD1aobT6MgAHYD0hFc/a7bGUI9JN
	 jxBK3O/Pgkp0tpsfaFGCgfwI51sgm5GwiTOfC95fBhdFyLeRxDMgBHcha8ufLCx0ZkNrW
	 E2LB4YAvxrAFjyU23mpTpTbsHmPsuTpDuo6Q1oQ5hflTBL0nj/YCSjd7unG/fbJhffF1J
	 pT2w4RmuyP8xjqEtncdSi3d6qc6lRD+Roxm/52VOzfUXJikFLWXpBaGbMorTRgGjweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Af/rYTBN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9s2lzQZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856D9606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Af/rYTBN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9s2lzQZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7curS3917746
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=; b=Af/rYTBNmTobhy4f
	PlMYE2OkRTqVjvvXYbqOBgnMdkbjjuw1NjcrJHipf40A7Q1A3nNHhluCuwG61ldv
	4PqpkyYJiVPHOK4MbONSNGi5xp+qW5wNLmd7XuAVSmppYQyigQ5SB3DdnpQznqFm
	GMfR46w+AyD89B0VEBo0M77VmtkmjlgNx02R7NG7/GDBq/dtlyMv+fyGm4N0bRmf
	ln3XIXVEs1f2eNMj2snYb14L/kZXlisIngMuzGIFQWkHzANO0VH1nWH97vqZ92VA
	LtcNu+Ov3VObimZzIkldNiQJfqQaiAfyGjbcO1vTYPcnDNgRhK/jgAMpNG1rtx1w
	v2ZetQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr10f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:46:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso404889a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320803; x=1797925603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
        b=U9s2lzQZ0R4kw+hCaMweQqu9C5p/pKxh02N1VdQVDr5fRSqQjMd+fNnb51RSGWZhiM
         GtfjC9bUY6PhY2g5yTKA6oFDudiY8Iwy4N9Z+AWge8fpBGfD3x+naT02xoqZO90NBFNu
         TZPAgfq2+WgzqBmYPYLq+B5OW1fiV18rrqPMmzVh+cgOliqRt0IvG3JsGpVQsXnpQ5Rs
         J1VdOUwxMEHB0TpxpJVMGmB/twIEk/wIlY1YI9lPAb10aABQlOkNXrq0UcDxlmfN0yMw
         m3YEMbGrmq1TIux+jtBX25VHxR9NEhDDHesxYEMbqXVPHrVbfpSqGhk9sU9tPScRpjCR
         sG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320803; x=1797925603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZtOiBHYKtz0yhBNVdmmte0tEJB1pOB7ylM3zvIbhMw=;
        b=jjRwVqWmtSsS8y9v2VFq1dyDClMO5AsHKqwnOwNzd+22GgMIsSPVFNvwjHStHvDRTU
         anJ3zpuyr/U5z0jlNLlVk5kihUw7kMoe39xB4+4iDdexUSq20QIEuw6cYqO5jmRXABbJ
         sheFiupnXev2TXFXPuNwU+QhUdCZT2L8SGfMs0J0RmEw0lYqMR63AL6aDtPISdlLCWEM
         N7B2VvxLJZcvZMbtgb585GHY9cnukF7sbRwmkswvQsLcJEP1Ms+VGwQiDealyylSG9A2
         Uw1gs3q7QX55CYvjfZko2AK3O/sdUSO0/u79RWzSBXwuNTv83oxj5cpHvEtLqd1l+K+4
         edQA==
X-Forwarded-Encrypted: i=1; AL+hErGJw8XCWvx0EC7uET82G6MAk9KB5zPX08T0xF4RkLrbLJkVA0HobUwTg2xJ0pPoBbzpQQgVCytyswKs@vger.kernel.org
X-Gm-Message-State: AB4q+uFOQpE2DO1wRB+DSXXz6rWMXbgewBYH8goX+xCXre2Ir7gyHnh3
	VGGrtIFHbe+Dv15Q/J19/6dJkaelcgdBJ9dFeWG/VGCbO054GoivKjk47CMOzOdTn6MeTig3lMA
	QEN1H52uY3G7cUPvL4aejPQAyYlRv2WWZjKhC0kW+2ase57k1gByfLalNzSmoe50j
X-Gm-Gg: AZFdTZexvP4MZ0sEsBHFD8KB+bGLRDEZtS2Ck5FbiFRuWGJRoqrMqkJE7xn3WbwbHU7
	DcfsLLgrtel9cwbnuBiNcCBPNm2FMzcy51vOWgvPfKc1YvDG8ioPfWMXpKwVR3JNaPhYxxeKx8V
	PTDqkHY73tXfbXmf/GoVnZG4YaqbUz87Qi4XWXiPDYxY2syvqmPuaNMPwuGFEv+cJpgsNLA8ese
	3RNYAaJ2a1jr2KJINMU66AObAEfX38QgDPFBDgdNm63rCPmeCNTLv5V4yK032IMrwTl8jPZ2EuG
	i+3XBhN97pF+X3Qjec4zz2W1LG0agdXwCu2VvPkX+NFm75QCwFeASwBuwwPoRRMNQ6c5jEmem5I
	LI0p72OtG7WF/usVxxMPpessjyRGs/3rI55lGmHETEGQ86djIiSLnZBP6bvRsc/RDUEq0nhA57U
	XuKrdxiMcVNs1Z
X-Received: by 2002:a17:90b:2d07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ea02da92mr6726036a91.65.1797320803210;
        Mon, 14 Dec 2026 23:46:43 -0800 (PST)
X-Received: by 2002:a17:90b:2d07:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ea02da92mr6726019a91.65.1797320802695;
        Mon, 14 Dec 2026 23:46:42 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm2296564a91.1.2026.12.14.23.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:46:42 -0800 (PST)
Message-ID: <ac7036e5-5b36-481d-a139-0021f17e2c1f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:38 +0530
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
Subject: Re: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XfMz9Aca333C-u6A5PmFeWTXd1uc3g62
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXxCpCiAQbzwEo
 M1Toqb743VARPb9/NX2MyUkP5aIY0DzdnWyk2nEEIQZCVkxfmgW47Nx0vQVpBiPNaGEZOJvGOXQ
 pBrljJKKorx35gF8aYur0+i1PTZYNxs=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20f064 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX0D0i2y0F85IA
 KoDWmhawNEv3hUD9zo+XjFf5YMWjtwJQDpTIRgdN+ndAfYiOScPbXL0Jri6n8tlsSithO3s+dRh
 Us0UPYHyb1LVW6uuKgElnZNIVnEyiVhyqu4fVRdlscNN88Xbh8M7qQEEBt8iKBNoLhZGufUg6Kq
 Uq2zaArxxA50R6hK4HwMVqr8HryqoMkRc5nY4U2tAs6y3WIBek1vP+vNBIYS0CSsCPQWzuloxMY
 YaMaGOpPDS6PcHQVbwpVjCnOz5vo105VWgELLoeDZaVv/LTBxYnY5roR6OAPQFNWVmGSDplHrVw
 26moA+0EItsZkqE3M/oLRdPT/RPwwj4DwmwtZN2I8bmzvUPKx4OnczEzIafSCyE/aKtLxVNQtE6
 7PRaj91R55JXeZBKPkrOkRCMkG79TVAaid2u5DhPtNBBI3GkyBS0BEyxn2xv2FfBhKH6G0mdF5B
 DrWdD0prL71j6u5xstA==
X-Proofpoint-ORIG-GUID: XfMz9Aca333C-u6A5PmFeWTXd1uc3g62
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
