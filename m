Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027885;
	b=zutQu444at95klldlkYZqJ6jBDFaQileAgnbEbILCUfa9DuIW4akW6KX/5czsSJXPH6F
	 V3ee1JI5PemKsKHTWUE01O4tmiOWhsPid4sP77KZDJ/QJNtttSXPC+q3sG+ztR3BNtDp0
	 YJbVdeoocgKPso0zsMuWg6mW6tJ369yjeKlk9Cu7/hlMUUGEDHqwDyMYuOb+nB4Jy9Wb9
	 3mWK+eTeoilcI09RTGUhBG4cxACbCIgajFDKayZofJVPqNrDYFtjNqtP2MLV54uljTxD9
	 960id9rAKUc/GQpuZsIrmoewwDBhqoMkHIrAQAwgN0LC3rvF/i242uSplwv3gy/uGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=;
	b=L+Q6PGFLQ7cZeBofrgAvPRpiLioSj9K26FbEcQFMPl4BsaE4TNBFcH6UMp4IOLLkGkKE
	 gycNIvFWpbPQpshEtoFNuAQBkYVCQ8F1mhEL5NZHYEcRlDvR8R/8rs+F3LMnnXDKQz+Lr
	 H0YGpchskxuJtyokrUlQx1IuSjSEF4CtL+nQ9PbvHTSdfmbUdjm9kWJqZJBs7rqwxNtHf
	 J9NsHfU10y++cgk4NUMNLVm/c6A2ML02XQBZygTDv1x4/Qqjb0qE4dqiYRjr2m02xVe68
	 KgfFV2D5jbAvpRhXbDHRy/nswIUuwwpO2CZ7meW4JQJmrZfWXep1hfYYz0bVOrJQaUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4eoUWhx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzsBQixy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC35606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC35606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4eoUWhx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzsBQixy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7acLS1461744
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:38:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=; b=i4eoUWhxGXOzceIz
	uKrVT/Kwgds+oDwHY5tkGEYUNhJ+Y36rw4lw8QG9HFaAobQPX+eBfEXcoYL5jKb0
	+fjNX1wTyQ/2MUvli2EedyrixvW+FHzFFabOsA+wQ5pV5pLsFDaaoXUaSVZGwPjM
	jqiOvTbuBlwRR53d+IROAlmubLB7G4f8nzAv3fYpeHiynxPruPa+VU4gKgMHn8Ry
	1fu/KNmRJ+i4t49v4M6gvJTVXrmE0XxBbXUWD+WHlespc8xzKr2el6vRBRYPtx52
	Rz6rsM8GqogezldDf5tFGmIqkhx+qEcXa5wlCDBoIfKcjptc8NV0UDSPng4YkN5w
	9kX+8w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr7fb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:38:04 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso15848371cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027883; x=1796632683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=;
        b=TzsBQixyHBUlUvLYYRl5nwt6fnbPn5svpt8+Z3wQr+H86Dxp89P0XXzPqA2E12RBKw
         TMXv8Ru3jU8u3rJGKGY/ezERzqVDOjrp5Ghan6DiNm3UHbEcXN6xeJ6mJPpLK/bLZpkX
         LhbSXcx+ZNRPu7oXQ0x6sG9+YK5SWg07/qjOJEL/YHp1tVkDJ3WJsTn1mOmqveCLyi9Y
         IaxUVXuEXgDmnl9xJr/Anr7cQbEsGLXcP9CrsIXoW0L+8NSqreEraMZ6Z7FvTyqMgw+T
         A/OHIOTRTx+J0bo+xTnkN25pvGa0PqpePyh2WbgumtYuYrx805Uj299E2hkTZzf9b8Oy
         ZVeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027883; x=1796632683;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qsv2rIgT8QJdEu1Hjbd4T1spjfUWnti1MrrA85MAOsY=;
        b=suz9e35Fz5vjf9ddIL69fNFxypM7adBCY8j/fTG9VoJNRaTX/Q/kQNEpcQXAWwfhHP
         Wuo+2y6G6w6o7e6IAqYv2l+8LRiOX/HqtR3QDtv9a+6Z1X3fWAaGvKpZPAdU+0Aw9164
         yxCKHXOCwDm3xWK8SGkEVGf06+5CiRE/Qva3zk9hg7dqoGzENwHl9HddvkOHGzTv4/OH
         AXBt7S8AzEX9p92dPO3QrwcYlHdEp9bH1NZbgUknBSMvKWB87J5hTtzlCArSFLALn7A9
         CP9bkIvptqS0MQGP6vmdCvM8/a0Thm562SpLwAA3rKaPpF58uxDNL4oRAsxiMqDcp26F
         luBw==
X-Forwarded-Encrypted: i=1; AL+hErF3ds6w1M7qU+MvH0KJTuksK1B7eQXhqAHpxmNg/tYcgsjn0YzfBGzBYTGT7YhVPv+XIIFQeDzFrht0@vger.kernel.org
X-Gm-Message-State: APuU4Z8HcDAsDIpN9J8CrAd7cHSzWKXju0aEJ+6JaQ2Iw2WfLvSAUSu/
	PWnNHiHcTFIGRW+mdqbP26hBsJBGjCqhRxUqeWDKbKQTibDP4tnw7ZMRxhCaoA1Tezj9dh0vuY4
	PYXg/6IhB6vDZtN8BNGKHeo0RpiC9URo+0Wu2KzinQnAskQkVXQf4FyvxVbvH5Iow
X-Gm-Gg: AZFdTZeHVhxdWtWZzF7zEI1/r23B5CEkYsqYworu8o0mZFHLm6KV2ad/JPoyeRpCSfv
	nDG571KRCqt8UkjCVAmVSLvTVWHzj2IyT6OiBZcbkgsg6plv35OQ7qV61gX0+NZAk1VsTaRd+ha
	4jTX67uSfik5xpAG7v/hJy6n7bH7d8N3o6n11R1yDrSDYWmfp6vozCGiuNsmgWUv/kN/VUvqYPH
	Lg0u/llUOvjD0+gEtdG5jxZdP06KWWw+0tYEnTq4Lzt92WdzodfBW2q/tM1CVQ6+GzsW7Vkqdd8
	vKzJpuR90rC/Ui1G2rYt/YfcdOSB2JeWCvWqEsPQqElzaKUL2ai2Lfvs8IX8sXpMYXSR63JsV2N
	TD87CpIC27Cci9KtVpmgJ1iS4Ttrtudyqj2ev094R3GrmR9JH5VPx+IBRk8uWyBg1XAaSfro=
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr681569351cf.4.1796027883408;
        Mon, 30 Nov 2026 00:38:03 -0800 (PST)
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr681568911cf.4.1796027882912;
        Mon, 30 Nov 2026 00:38:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm994276866b.66.2026.11.30.00.38.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:02 -0800 (PST)
Message-ID: <2a4dac8a-ab6b-41f7-bfd0-d96f51471727@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:37:59 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: x1-denali: Rename firmware to
 adsp/cdsp_dtbs.elf
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?Q?J=C3=A9r=C3=B4me_de_Bretagne?= <jerome.debretagne@gmail.com>,
        Dale Whinham <daleyo@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX/OO31uhQesxt
 dsDl8JUong0Q3VmkdA3VL9Exc5LA5gcoi/I5VjR1M3/kz58Bh8Azvx3Bn1a50qD3aKsy28cgWCU
 J59/hoAha59Dr6Be3ON8uuAxinxCG84=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d35ec cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=beBk2P93olMHs1OQ6Z4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-ORIG-GUID: fYjEAUfq7uiV2a7YC4xRVJMHmZrXIb12
X-Proofpoint-GUID: fYjEAUfq7uiV2a7YC4xRVJMHmZrXIb12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX/cRxE02Ib1uo
 EY4S6YPFGAEaEOG6Mr0Cgry3FEb3qpo7fMKrwcO+M8ip+8UAfolo52B7ki1stciYfqR+kqpCT+f
 Q3OEdEgpeGBU4Cccofoocmw+YHZRhccVhbVGZoPymKLQU3PWgavmMWWgEM08BSrquQ9HUFWT9CT
 Uj2599TdbZ96BQ2RVCcd6NlfZZL9VcZhfPy6ZDCZP+oe6u/zQQBSDubbp3pMlk7RV9nIiV8WOsK
 xwrSQFcVReyH82p0q5ecS/nPOzKIDkNP4xPmGdxpvjvqJ0gDtoRj4wTaT27BqjlAFjB3DhofHCk
 tiULw78vhoMimHIdpO4gwrYmKVo0uw+/8eoR1gXAjFJNLN7VxknYCIg3NfUxsE1MLh7OeojbypZ
 ufZaIim/ukr2VG938u+3Rv5A+N1JnGjF8S/ACf9eMz4oKmzuly9E0CF4Kwjy2I+0f/VcLU3c4/P
 5eI1rzVyJm5ELGJSHcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On 11/29/26 7:02 PM, Tobias Heider wrote:
> Microsoft Denali currently uses a different remoteproc firmware name than
> all the other Snapdragon X based WoA laptops. Change it to match the
> Windows firmware name as we do for other devices in the tree, see commit
> 983833061d95 ("arm64: dts: qcom: x1e80100-romulus: Update firmware nodes")
> 
> Fixes: 0d72ccaa1e84 ("arm64: dts: qcom: Add support for X1-based Surface Pro 11")
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
