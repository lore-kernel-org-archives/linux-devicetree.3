Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002901;
	b=y4gD1khIuLsjOuBKPCpmWiEY8hmEGHUACVENC1+5IuwShkT7uYnaVPzJCPQtCQgnedih
	 5DPPdTKAZ3BaoVWctkL4jTOC69jpGUAKe8FophAQRAHcvnFB5a/MMN2sbk0ALmQ/ZLTmS
	 IekdnkBovZbDWCSgXfs6K9pP7sxMdDGEndXwxBwu53mAg+IxG9M1GmdjkrNlLI81X1tzs
	 6MZZ1YTw+RqLg/tTyWvevacibffJwGmy+SG6bBNgc4A7gSKy+LW6Q4o0mOrMV1palFjWz
	 2D4PHVuDF/HYHF7y3ZcTSpHjgylBetR32nN7jkRmgEiAnHz7Fv3CVRtfcamH+xjATbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
	b=rag21AkLXePzIsR8+rOo6hmZHx2Ll6i0zHreZ5+W82AdnqAmIF8F0XbWiSWyrQXvPsBf
	 O73cRsDnBJRCeB8TQ6U+jWYBXmxN4JzqhNK4xzY6depswZy8SsVZbKn0LWRa1hH6uDEqP
	 AuAG6/qQLk2HprgVNE9YhDdgFoFqr5LUqzl3tYOx0Uqu+W4jskpVvbR+qyZI9XgKNJDr4
	 lLi6jvkrYuQAwRVf3j36lLJbH3/DigSvgiGefb5bJS4HTloPM0YuYAWRjsia8wYaSmiTh
	 uRHZb/Eb0PWkaJ+YedeeNCW6BE3PE1laCm5VcY3qJL87MjZOPqk2CP5QifnwsqID96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIp74VGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8EFoeEy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98323606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98323606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cIp74VGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8EFoeEy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvtHq141686
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HaOzPLMEqYH
	vTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=; b=cIp74VGS/PNFdvXgqaX/7o5kHaF
	kaok1rV0hqE39W9Yt3BmelB6NT9lqm19xAtOuVBEl9t8xS2gNjkRxPZMWC6Qthud
	V/Hc3/aIDoJwJBY94IQGCHBsX11PZd2FWnxj4SIogcOHBiK1mjFcsXOPOS6TIg1B
	/4lv6uNXEk2/xvFLvbWNUWRXfQ+5jxWywDkhJEi6GcJVDF6gqLqCMkvc9GDWbi4Y
	7+9CRV0VJHYVgVDV9Gt9u0DmjyjlRC61NoYu8AJLa2f9W5AoR0Y1zVsbqjsfJhb8
	ZTtxvvJV0EnDaTUNlMd/IajeHsyS+lsm8GC0sUrbqCX8UjYabREVgWphNNw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbuk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:19 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso931153a12.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002898; x=1797607698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
        b=c8EFoeEyg5SrWb/oY+PHsLmUS3Ymg6CihmXhAgyZYwerhrbtDFTQAFCUgt9w3s7SQr
         wBrc1Mpvq9VgT2CDpbsfrVaWPHrxxzMjRRnfog4E44qeS5C0Hey6dnEBJmdYBb05H6Y4
         WikpSVEAIkBtTEh8sfmHcsmL46ty1HCMeyY2HeaeTsGVed7+LZQdhUs7n3uoC+Upkdns
         Qn9f2P1eQaF5/o78dESmnTNCDGOJmmntfAE6k/Z6aflRAkwLPix1rc7KLXT78MIy6H+G
         3idLIigb+v8EuFzDA9tt6MqqWSOYfROCEe51yKBDwb1ATlHChVarbu3nJz/Ws2e37YLe
         ZUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002898; x=1797607698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaOzPLMEqYHvTZobDI7OoVCm5jdgzqMLK+mRTD+JygY=;
        b=r0PPwccMOprJ2XRaqaln2pyZQznJJ0T69DgxVc2XzbyRlCicSEhOJ5nxHVsEQHlPTN
         kHpG7la3Cey1wbbMfu4tsh5pkEsTnfpXmKwfQ+q7NPdm6dj3q4x2C1QeJ70Q783poPEj
         RR9v3A1OoDlI3suSWU6GI4yrNjK8cuDufjrrIsFHk/GbJzn4MJZUKX34b++CGiVi9zHW
         kVRBraF9y3rZhczapc+IyZcch1FgD7QrOW+Jf/MuyxweoTk7BfuYUky6K01zIKTcVJSa
         Ym0hUiwnrFR53KpVlpq1AwqPZRvk3IkXtLvwyp8xvpCsEaQfiqYOR/GkBWqqh8QSVwnN
         A+fg==
X-Forwarded-Encrypted: i=1; AL+hErHbFzknrF/cH6PjiqteDBTHXMAtHntvuELPLZ/BWzjoiy/zEL/BII9T7h3ncW8/GM+o+B7DF+8jVteJ@vger.kernel.org
X-Gm-Message-State: AB4q+uF15YnAqZPYnVp+EZO4us0yRGAw9ziCP/nzjRz/y0Ajjtg7BFCu
	0lfGuFPOvrKtF9OdRuj+u6jPkzvA84qADb0cQAXLbHi++tRdnxuFsE3GEKtVjXdsvPrV17F+tBB
	KvEeTtoKZ8xDENbldJTu+0bR51CVKgTTXwZuOoUOHigpoZXkug6nL5SRV/+Ka31vK
X-Gm-Gg: AZFdTZcEe5QupZHQo7dwe5cQA65/lzgLebUXn/P0w7GS4lQBK8eKdGMEb1eMejJG45E
	YH02bjLpD1wC1k5Ij637wdFCKX7An0KsjO2OMRxLTvklaOcOSLSyEz8NScv7qrpm7dYzAhkZS2z
	yM6kij6f3j6xu2IPyu82oTpI1vqcLKsUftOUyKGuFILimX6bYTBxMP7FiVsFCNDoLE88dRupDDh
	AUWHw39NmNikSg/KZyGbkVRPG8HwfmwgD9Ixo29bMdqVMP0nWMipv6goPBOjRNqLuXQCGp9O8YR
	RWY0ETPcPtwV3wWnyFFQxVZ8yIS+6gISvMgnxH5UHOURwtKK9cm8vxXDUND4KZisGRII3B1ScoN
	9GJAFNwpM1ED/M9c6Mi/XAJCDN61oobJDph+MEOPfa0UaYKNDRpdEm4yE15w2hVX1T/++NiGRtZ
	z1wuPlpyOS8EYKfyOsmw4Jn+43bSt+4w6Wa8iP21ni6Ezp6FiLGw3i5uw=
X-Received: by 2002:a17:902:f790:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f47ba00939mr29005155ad.37.1797002898369;
        Fri, 11 Dec 2026 07:28:18 -0800 (PST)
X-Received: by 2002:a17:902:f790:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f47ba00939mr29004945ad.37.1797002897923;
        Fri, 11 Dec 2026 07:28:17 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0ea4sm21326005ad.1.2026.12.11.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:28:17 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: crypto: qcom,prng: Document Seca TRNG
Date: Fri, 11 Dec 2026 20:58:12 +0530
Message-ID: <20261211152812.1302297-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com>
References: <b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: _xW-TWMHSRTXCsjBLR93bDlQyBQi4Zr6
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c1693 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XaBKu9dhVShpGIRw0_YA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: _xW-TWMHSRTXCsjBLR93bDlQyBQi4Zr6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyDgo9A6sBS8B
 qghpt8Vz6aHR4RctsJNZBMjCCzFWdIP5qSgAG2U48nK/vKxvZNPYoQzSqMHx7gf6hqLb4JW1te6
 yi5ByHczIHgLQjpZUWAzJRs5tnZuiVCuiFNBP7cWrUEha9AdkWuotT3xOrextrmzt1zgXZT8B12
 kYxHw/PhhW2t7oplFeEygfoNmw6LGNl1frjk4zvtO6UfmczcTkUGxGNitdrt75cHOKCJS0CsVmR
 xptB5ZtyTTuW2G1ETZfmzVcwTJYy5pQsTwaoRgkfme25zs2+UF0anE4nHgEca1SEwGsfuNU9DIA
 Y0V1+Ae8vqhxjqRnKsgSJWlSWrM2HVaNz3I+lMzjie8sIq/QYqPC0aTf8v1ye9PGE0eOU6wL013
 hz8MgM0bu6YvvMUvqeFX+pMdApYmLEd/BgABkWB489MN4CcUeCfRrF/F5WN+UJ7X/g29cjuOACD
 O44A/1biTQgvhehlxSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyeFWbBLThYTr
 EpqnRWe308rapeiiP0QvbMF1FoKevvQ1veObQWoRyVYnoiUneHIwMnRSFiZkJMGj2vCsBiUi2YJ
 UwPIPF2LiHqIT+ma87DOXy5mf3S2cPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, please drop this one:
https://lore.kernel.org/r/07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com

Yadu
