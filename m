Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205345;
	b=kzJT421pCVkV1vEhNdhEDrGtAVGUO+Di+2gPhyMBkFHmjwNZoV0rBG1Zk/xMaabKXKSl
	 25d4dUWE16ikL+RHP7+dv06Hl6+Mybgmo+D8TqCOUE1GHcPGCPAZEMp9y9VtN7exjFpdc
	 MYiyC6wSSkNRU8FJ6TbzXFNHaLyTCV/SHzCMvVEoBdS5x2HMyj2po2G7T8qcisaFudJiB
	 0us/bf2112cBw1bVlVmm0azOe+9u6uhJgEo6igprIFwh5hJCAuQLgJQxUIOwOAObnT46A
	 V9BvMiSB4eW2wqaJ8CPATLMXY96SCtZG0QM4rtVrcptcbpW19pqF9807nT2h63Ontkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
	b=dysZXqgLlQY2CdjtBtnJUOPKScc4qqOaFNOH900nEMWQNP5ordREZZGF5hqjkvF1JUpb
	 ccOyDBsKkDDJnOwknut0FVd9hWsth5RwQZ6Ys8BVWwIE6+FsSOL2l837eI2djrB8xqRTI
	 Eiwo4P8x1kUu1TdtMO4wALncCrLvkZzeuUrVNsA2Ql7h3GwY914VIsne8gbl9IRia1P20
	 +lp8SAcA6SEF18mqzkuUUm9yUziGIZO6HWZMbMiAt63HZvoim6Bk9X7N+JV1eYqtH/O4K
	 xn10Yhl1vXLpBY7oCwknTeDEH2FdT4euwB1cHdFWIMEiS1FqXRtKVOp0RLm8mly/K4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KtwVo+R7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wb/+KIJG";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56658606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56658606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KtwVo+R7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb/+KIJG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8Qn3576326
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:55:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=; b=KtwVo+R7ji5747RO
	N7la+51NWPO8Uod6nmkzRUptYmFMxP8N8qTxPkutQ/I8GFIKsLyoEN20MVl8ZkRd
	DoKqKpstg3PMR3lvyUY1YTRs0hydPpIoST2/iV1QDcrfJHK457eR4BMabMleBPKz
	Kjc1vUFwHntmovA9AzSF22Pzu5NzMmjo7eBtq8JmFjy+RVI9upO2/wdUEQ9UmlPt
	p8b8nHaCllzKhU+/JeAs5fFUsPDj3dRgdUfKrqTsXnyot1riUO8uDni9GTt9uRtk
	osS+Sxaw2SGBuqmBuYsyJcwO1mykKms5qD+pXvs5rpzNRVi6EnExb6c9SrtpkJOM
	RF1VoQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3a1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:55:43 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92137a5944fso16896276d6.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205342; x=1796810142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
        b=Wb/+KIJG9K4dCwitkOB5vPQ+mW0BCEsCDVYUkawplKDoCCpJ3pwvgD1O6PdcV86DDL
         cC0lr+rgPo/DXTe97Ki50WhuUHlhSz9s4ziZ7doXJwYk4YxHBBjv8Jm/y3Gp1Zf740Wd
         NmqDkZzEbJTeiupNmzurQNqHaiSnsxQ6JPuwAKK0BpELyc54WSxfVjGaNKVcDrCmivnA
         BiCGvsganuQKwSmNDwaRK3Ta9IvnGVT40xslD/XPSWj5fOnUeZiMFuAtOpaG27vh6DxB
         i5fwIQky3cp1fpvHsYeak0COQW2zcBhDuA6/7h2FLD1DnFE3Q9MG5a8X2ZvUyJmJ/Vgv
         GifA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205342; x=1796810142;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZXU7nrK7Flaw1w8tnH+VtzRvtia5rg07+Jw3v2EJws=;
        b=oJFxMAu0gnaysQ6JeKwHtXRmracqCuDMP4KGpngRwcS3oA2RBVxXACG2r80mTll5nW
         LCbkjgb7mMN9UHPlsuu7Pwc9cvYSgJnuYK2GHw4FX8TBe7zJVMsKqiSNriy+Z1xhWsrl
         JiioiEIPP3xoNHodMBgZKVRA2CeyCyfaakzIXVaORr2WBnAJFQ1PODNwAHNKyoFVV4yw
         pYZwBuDrYf4NQ0RNN6GsnBY1+3rY+D8g0mD+CLhAV0PonFJG6Q8vymNi0QMKbInJ3qMy
         BqnFiBWzk1T8XNRG8QapQW90sJl4okvH0Ne300JkmA3d5M7gC6pHKPZk0ntdVXEwWOCk
         JA+Q==
X-Forwarded-Encrypted: i=1; AL+hErFqQihMEt08aZERzin5oY2paDmfa54d1C9FRksO7XG0BR1ojSJhizqU5+sIyIVtNso4AQZs3/W/JvIq@vger.kernel.org
X-Gm-Message-State: APuU4Z88uBZkj95rX5armmZnBUg+rsbd3tMMoK+29D4g5XWMzQLHsBY2
	JwN1NCHdhuY0cKYCRZVGl6RD42Luj0eKYL6oK5HFRm3eVCjFJ/11ksfkniN02nNurDTaSgr9JJs
	Olmcs66evwpqtF7Wk4Q221iz+USxSrpU8viQWsnNw7OKxr91e0bYgdq51S4NcIqLQ
X-Gm-Gg: AZFdTZchjrffIYaFUG8+L/CeDbCGHN4NUw5lZENsCES8rvVw5E8NACQyUGm9rWa9x0Q
	GbVwAVJ5y9H77ykfSxxIbw/DXmzIfl1c1a6qZdtmgoDo8QeAkpvik/A/rGi3vE8xg35mX4XDg+L
	XQbuwCFc47Kphkol4ca+TP2Q4j5qZXb/DlqYQMUmm71bbsiHds1TXu3af89PtKUG6Tfbb5UqDKD
	Nda+Zh2NBVKe7eo3H/i1fLFf4JZ38wz5fi8fss53aGMqaAkfAm+K+M+3/jMkod7RmEmeFU1Un6/
	aAsfQtNC1vb9S2Sf4s+m3WQt2o3s45gDOe+4dr2tYr/toGGGFXX6aeiwUH1viSoLuW6em6tXsv2
	bp3/F3FPR937CtHRXOVVaABCEQVRK/jhvY60NbV2zgAbBwCJ+1E+BK2wPBr8kjNVRZpg6nQ==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589674876d6.1.1796205342426;
        Wed, 02 Dec 2026 01:55:42 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589674476d6.1.1796205341969;
        Wed, 02 Dec 2026 01:55:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1341791766b.22.2026.12.02.01.55.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:55:41 -0800 (PST)
Message-ID: <79588f4c-a1d2-4fe0-8c1e-19a059368051@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:39 +0100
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
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera
 PMIC regulators
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0feb1f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=q0w6nr8lbvhb3H5qoIUA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: P2iVIL-CcQfhMBUDmOQM7sMiL8j7nufg
X-Proofpoint-ORIG-GUID: P2iVIL-CcQfhMBUDmOQM7sMiL8j7nufg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/tHmPQPSpEnc
 UaEEgqQRHIBUUw9rkwoeQw3mGnlMtkf0pk8RpDMEPsHIGWNhtV0jyGkC92CX63TX+nlpjQIjEqp
 SZMxrGpWNizV3oaeAabOZ3TuUphSy/A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0HVVdUIqMFo1
 kqqQjfWnn7uCcigMv9TM+SjLBUQzcB2793c6YwXLhX5sh6WjfqN65ZSk8ET5w3Hav+V/xXEh0nF
 xwRWgFrO8+oXLMhDlIeEPLLqmJNEPVO1mhMMxFXTLZzArnFYsE1tJ9O4waFnuTUc7MFJnANlbHo
 1Bw2bkvYeShcbSXbna5XzdSFANVPbe5ysTMt6z4TRAGYrL+Y8ozjKG9+YV3zu3yYs0SwxgY72xk
 mY6DNiJwZ7+0MRnGIREEPcplcjPF0CcKjh3kMomUoLC3m56VLCPuxyXQnxHPDCmGQs5tVKR8/WG
 BEnlS02YxOUciDKStfKpCCL0yt8yZtZMpg89xiGMpfk8QZUa5ks98CvFZCWlTQZS+wm9lQN3kwj
 cinsZQwTsC7BFJeVzupUAVjToNgiwQs/7aBDFtwyTUL9/WyOMx5uuAYnrGV4QCx1uMb9dZvF8CX
 kIngwzY2u9YQlCMAeeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On 12/1/26 4:26 AM, Wenmeng Liu wrote:
> From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> 
> Add the PM8010 PMIC providing the following voltage rails:
> 
> - vreg_l1m_1p1 @ 1v1 camera core (DVDD)
> - vreg_l2m_1p15 @ 1v15 camera core (DVDD)
> - vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
> - vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
> - vreg_l5m_3p0 @ 3v0 camera VCM
> - vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
> - vreg_l7m_2p9 @ 2v9 camera analog (AVDD)
> 
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
