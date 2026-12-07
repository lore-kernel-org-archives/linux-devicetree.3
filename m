Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640260;
	b=PWWCyIFzCK0kX4Q1nYH8vSJn0veZkhm9toW91xrmaZ0haPMq1sOyHSKD1X1lp7bNk2rK
	 +JqjcKLFx875w1yX3xMCYAk58xLI31J/lC1JniYCz8aAag27HmP6xGDEIlYUTSXje14F9
	 g6cA8CFwTrOam8jfce9NgnmBLG+F5KPvN0dUzPsWZVpzXgmWDx2j6oMc/OO/NjEEa/FvP
	 AExAW6Q3oRy7pSYpDasXYrGzuE3jLaXqy2xE7QR4Hq2o3l9JBRL5J8z5c5b66d2HNTEVx
	 v+Y8HaSz9GaqwSZMovDutXoXV1QkRd92ihjvtCTVN1qBzfpf3FU1MF+YPThBbQQDElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
	b=Y8vdopfq3ygTFN/FhUDP01bjZslcd4ZJjvmkRcVhiYjQjXt1rAKF0oh1u/6L9he9kNY1
	 Uju49/j9vbt6vJDFwvmFSonjLstmPPlBjl9FGH7lfbkHov+kcoUF3L4wkd+7JKR2A16VO
	 byt3isw1IVgooTrMv3KEDIGJ0Pzwmm7ES5kHDI9jb7qB6Ad1U9fCbAQRljyHoJDrhVfYk
	 PFvTeNS3hi+xMWqfoE9FihjIZus16XN2zFna1wRAJvwOGuhwHFsM8rmbrAQN/q8cksCWM
	 Vz1Kfd2N14UIZTINS1EwY8zDfupqED00O2FerledB/Z3XYiUdmnNe5T6qlQK/BcTRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22721606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22721606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ4j12876572
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:44:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=; b=aC0bJL9d+EvL5mj9
	3wALnAWcKEPASMiRamSvpeagEgs9jsao2GWe53vPJKdwODxsxbo8WM6nv3X4AZ70
	WxaaM/18JXrfQQFcA1cGcYM+A0PlEAHP3KZ6Dg8tABDkIdol9vMGvcllYRBweUjP
	SHEMr5zdNJ9Pay5XfS1siP1ddtloyJ9dA2KVnRcmeIrYJjXmaZdiFvKKYmo3O8j+
	qkZXk/F1hclaEjecDLrfFDLqyyCVLcQYk/GdRvmb59b2neaEZoTk88VzB3UPZu/8
	/nZEZ3KIy8uh2O1EDAKwp8KTtSH/O2ImlCSwaaUgrH18+eGaHunefyICbqTT3TjI
	rOgYGA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau87a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:44:19 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-91f2e2c3482so8167986d6.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640258; x=1797245058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=Vf3nRH8cKMEhnfIb1wJX9xfiF3im9fHF8utTA65dRLqDm3IbruxQeAMQZvcnoo/RMs
         qfYF6wvCcqiioJzBcqUdU2WksFB9KmwJXZA1ZQ+O9seCmP5yrOK0MI9JHIjm86EPdwSS
         RvXqgoe3fQkXWNIvDTvtGcsNvDjnwgCbhVoikklEqpG1nFLdMuxyDWXpa29wGQS1iVEL
         /0flPbWKNr6hvMzwhjDv3EM+LH44y81oREAGeGdzQzGhO8Ip3eGZ8Gq6EEambbazIIy+
         AwOjz6yntR0Pe59daZ1okZzRXuZ+v3osSAoXjMdU+bUZzQFOwOlCmfi/vdcGkLNwgOEP
         9KlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640258; x=1797245058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=e8XP9zDNUH+cggGqirpubqVvltjz1mCWs0UuxKK08xFh9jc82BuTWFiEwRH6resmy+
         0bEMqP9lCbVf/rd/60fdQMV4spCYNm9nW2PV2h2W8oK5IIz8fjsVL4zHLyIee8TmaiI/
         o7V/uOzLylb44P9nmLzpnXloX0A7v+o2iFqSsFP5qvU9P86LitvHeGu3foi1zelEj+aw
         UtTcTrDT4+Bel+71qbnuTNkVWt554Tt/uTFYeWi9x2SogAExBymL7qZaF+0mdgcuqSQw
         zF5d+ARGgxWShVAF9bhJlNcISWHgbbFhod1Coj/AkLWqy+8vLX5/MW7Gvkc8c0hOQLYG
         fWTw==
X-Forwarded-Encrypted: i=1; AL+hErFjoP3IQ1hodp8W4nV/vG5hT4qbnF+/qS4wkPE5FLyr6CRzB+4Szp5tABDjpJXfdzmwAeu18ydm3aNv@vger.kernel.org
X-Gm-Message-State: AB4q+uHQQiD4KAo3lK45w9OahKSsfvFwYOnBZ6YaGK2N8N48vsA2/skL
	BC1oVlhjVpaQL0LzEqAAYE1lNfqG+DH2Qb6TJwRwQczhNDOTuCtKRAyntewWcV/twzXOc6HgZXa
	VamxSjpJG/a1ci42GaY2t2g4fx/g6LvoaUxEPLnAuQu/Z00xhMbe+h6l6CXrYii8B
X-Gm-Gg: AZFdTZfM24EI9o8JQd9LixILGtkdgL5H8PTb8fitgdKCA0Qd7P16tQYkCugASEUXZKD
	Rk0169BDrhC98omTCMs+BvYputLtGKzGaXfs3Oixt+KKRrkmi/vREn/A5jMYoEfS0fiRrwWtY25
	EoqGnqXOFOlEBgS3qfguFkPSJ6VxU9snD1zMs7MMgc21AK0DZo70I79M0DpYahE4Rk3esJpPPxr
	xd5GT18kfDryganyAfKbd/rkvyfkLpFzK5XsrROjKSILg/TbryDBO40a1NHARL8tNCArSBHVJSc
	/d9iisNpDlj59FKzKBzcZ8SbMh1NNarB3VVsvRA3bOyCN/m0ojVdFC6+3XixpiN5DSOOxiJS5lw
	dv7XDm04pCCvTiL2nDwdhOMcE0QtqAt9AgJGFC9quY0/2XQ3/8rwnB9XibVGGNqsWKhUaoA==
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473706d6.5.1796640258349;
        Mon, 07 Dec 2026 02:44:18 -0800 (PST)
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473436d6.5.1796640257909;
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm413146466b.5.2026.12.07.02.44.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Message-ID: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:44:13 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX/2mQ5vxxVryF
 Ku4f181D3WJNfExUIGKF8thIcmHZBNnaagCgO4rImSIJum8FrdW8deZ/W2CSGJO/E/QIOunFvBC
 bXihB8UunhK5ZdkkQzoMFVunJw18RDA=
X-Proofpoint-ORIG-GUID: s0F-zrbaJNwbpDgutFTsaQtDUnChjECf
X-Proofpoint-GUID: s0F-zrbaJNwbpDgutFTsaQtDUnChjECf
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b168e03 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=3sJBi7i2N7GZoAgoC_EA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX2A/iIOBiFNLW
 4HRNR4hS4bKM8qNouted9ozkEZ6AYzZ28rqnIuz1Hj7jdjQn9N91eezFWJmb34cTConFBXyMcZt
 fQktqgTxJBs6+whZMLw8T4DZFqfGPgSmUfTUXlIQNNlKkvpI98NlE8ewxpTobY3RjyRUBFt7Y/+
 BDJee0Qj1/HC3ORJ46+tmSmLyjA2NnPJEumnBCDqD2TLIv06QLJiknPtC9R8awrzdYAGK7iKBQN
 IYwJCqgl92spbuDy9KKpxkNJ+5UPNi+Ofim6C74iQG46Cc2w0v7R8ktd0o7McDIuaRaQvBZ0px0
 RzCvxCSPP9B+pgQDBmAYuNY0SHi3ayJMn92pP2cjInhzm0fnIWTEQmHJl1Slp53WY7Rd+2YO1QK
 0AtUJ05nqw3+K/NR6K9ADn0hWKV3nAys+msBRpBFt1xvwtTaR3XAKOuyPQjnpTuWc1qdaWE81tX
 k58CKDIAXhp8+uXEdaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> describe the firmware streams of these remote processors as well, just
> like the ADSP, CDSPs and SoCCP already covered by the overlay.
> 
> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> apps_smmu_0.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Why is patch 2 a fix to patch 1???

Konrad
