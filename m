Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032159;
	b=V9x5qAIHoVkmDwYHCAYjnDejhCooMWtLY/X0qLTTu1+HEJhwSORJy21NtxkZ1oPZBsuz
	 fG6fOeG6S1y6aBJTvVg/pkSpsjCvZnZfNLK5eFo1Qvh7ZA+awfB4kyq4GgfN2FwwlQwbZ
	 T7CEyT4k0lvhOaoZk4PNadabuUBcK3hz6XMVYM/h0bvaxTLgT0aqLawBtEWfwduCriOhE
	 dwoj9qYODiE5hi6VDckHqoyuVplkeZ57fKMcgt5XgI9JwOVj6jYK+9ztauqwQwXjGdiNs
	 QSU+Jn+wK/hy8fzXFcgDQdz0Z/YflDTsDSjPlYtycgYhMxWFnriut6cu9LrEKJGR/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
	b=SNBqYePY3O8ybUF87h9ssCkzF8UmZiP7cFxsV6JMdTIQKxZR1zi1jbmKTIeFdvNVDKnR
	 8z7YCiXpEZuuuN1NGSJ0KEY2Xpl9+z1/j16hrf2CngBWOzIJ+XYowgqWzW5WBIcCs/O2J
	 GbZsFruaRxuSd5WcvJWxndvzsRyAHJjvaB5uPDgIedL1YT6ZfUCzfrx6SVTxq+Waa6Ccy
	 NcxX5ojY8Sn1/t3d18Xz1V7z9JuaJA2E4qa1w+fknOyv/uxO64WR9QrkafMXgsfdPFuDv
	 oleXXfDGT7S1MKRifTizl7csUYGtnSrg9higu7HQvk0PbRK3g0eZXlKsqRCyILOWv1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3FbhVkI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D4D606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3FbhVkI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V1au2004107
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=; b=IMtTuz0PuZC1KaNm
	8lOf0zX6y/JWH90j5uuKqElfr0bgKQsZ9wBsNmmujd8oPXUGBnt+PZ+9w/+0MA3l
	FKCtil5DK/FLKyawDMoOZvzJ8BLPPGU9nT1Rlf/vq1EWFFuaGZrWHECwr6rliZVO
	Y87mreHpPhdfMJ1dLDf7Db3FdDBiyKlh3VHHVx454jjr02Q3w1+wYJR9RwrxKS8w
	MLrTtCmttKxHOggUE4mGMk7YAgzJn+mT/kmBjua9rAdnwEqUVlgtReDPHYe4txc6
	FZB9VmFwfLkTGPx35yA4DgjwHNhBn0KT8xMqqlQ+rI9zuyqNBiHg6WAMGa6UFfqV
	NH9esw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gq1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949d87937d8so46797285a.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032158; x=1796636958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=b3FbhVkIeS3SmFEJxjeSdlxTjMz4AC2JQhTlsysYczkV8hHmrp6eKstje7uygsQ41W
         2L2ncYtAHphQmPnzv9XjeQYr0LDAwCSz/V8iX3ReZm8Iy4ZeYJU1JecIdtQufptp3mWt
         DukGE0IplMhlbiDRk5Oz4sFmC7nCAkeaLwGn7VYNrtwt7CGTf6J5nd1kGRTz3GPH6r47
         rRlmxaMPDJWNljX6woV8n6Vqy8ftiRPeU42K4guogZImIyIXQ/wMD66hj1j7N14ypiYJ
         lQLooBaS+iYOm/lGArU/HXEhveFhwlo2MBmq+C3lhivMuwPfXXlNDFDdYQlJyjF07Wn6
         bnvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032158; x=1796636958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=E68LDXLrFCBmgiXrcjEMc2VvR5dAeLnCWHnW+MVrcm9BcwhATLlIz9fZHjAR7Dwf0f
         IbEUKdgGR68CrweMRUherY1OnzplvPJ/QA7rgsdgaTEJc8UsNcB6yvAWYYtsM7PEP3Sp
         V+y0wdC27ed5yIdUA3IismZs94tm9Pamcow+wqOZ5/3Lno1VBWUxHGfDGAOFtZKQt2hH
         zGn1R7xKQQOwBpVsMAY08H0kXnfXGaL/b/d88tm3sePwVhnOawp7ReQo+tlgoePQlr9K
         4AruPELJeGUmTNWtQpNBGRaaMNld16pzZlJnnb+Dwt0ikm0xPT96qsZ2Kvi6gboLbZXq
         A0Nw==
X-Forwarded-Encrypted: i=1; AL+hErGW00sCt5Kj7jeO5kyjTQpzLYOgLSSSP9J5ZxGFOeMMAe8Jo38qRvR0o7z6HjfLXRkBvVjBFqnS0cKy@vger.kernel.org
X-Gm-Message-State: APuU4Z8YDR+AODN22KvHCcV74aHuXlkt8lmvYRvbtU7bcxT91bn0XskF
	HUzuwUTuK3xvOAHD+PzAHquf3YbqBcNZ3+8tjOhm4logktIfcUGAzxsfoOrhbzooLAYG1/YiyhL
	zVE13BP00c1Mn3Oz4C01KjeiDp13OIEMqgsr+mMCXRpKNNr9PoVd5oW5TyDq660n8
X-Gm-Gg: AZFdTZe7OQxQL6TG39P0aP0wP84+7LEQSh5IbMWX4VYCrCvYtuE+mfnVZDmLEBFzNal
	hL8SPuPxOlkkCT38MV8iOr+/TtkLnFLxLNVdpeyWXbRHhEsnLy7SgwW8rwfEfnqZ7Vk+hVnoZO8
	0KXw77Rq7jZzHaIXysjN+1horISVKkbryxQfiE4Qid6llu3Ih/VtKBO0CLVCpky8YCj6lkyqoSG
	52C26Rnga4mcPEnDYQGcuEeVN4iDTF+eO4iAOOQGHp9uM771H1qKIQK7xBW3hcI34PuyVMcC1/N
	nYhgsYGplWY5nDxCKdxg6YBFGjVCjFtFYXLtkyJ8Q+/499+a+Cts+BhynG6VKw7i071BkIaMLR0
	Ux5NsKnUU/o9nl8BNsH5u3ESuGq8KHPpAEJhxWoU/U/RNy8bSbMR19AfmuxfstmK8XZsblH4=
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366362385a.2.1796032157776;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366360085a.2.1796032157376;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:16 -0800 (PST)
Message-ID: <1d0a932f-8f7c-4b45-961a-49fcd6ffa5ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:15 +0100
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
Subject: Re: [PATCH RESEND v4 05/20] arm64: dts: qcom: monaco: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5wMr6dcf_fjulAZ485y-IDsV_UmRhDZF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXxgxmc3ChIniP
 IsO4d3V0GTrg97cFzHjxl0gGZUQ8YZngfv7a2P712o/t9527y3StSpO4qS9W/5ZdcG1MU4ELp9D
 PvFM6A9NPaGbLFlItXvJq/5kvpk+aww=
X-Proofpoint-GUID: 5wMr6dcf_fjulAZ485y-IDsV_UmRhDZF
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d469e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qhVLKEijZB0Jjr3FI-kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwGYZFyksoerk
 I5IsDly23tS1Tjv86tAH8UvSmVJ9ZQkooQ6CEWXDfDJojkz1Fn7/gstWZI7uCUcbc2RdvXAUHpX
 Oo09SZvX43yKvtQ2s9a0V4czY4U0foDO9b/i0oJeW+J6+tl5DdFGS9iVXGvSO1BF4I54dPEu9xE
 VcrQkcrJN2kdq+r36XxFai5heO9ATEeMyyDIjtga/Cu+aQIYh2PgFjhqUrsXAwqGQBKfKfljXcp
 wPVZa9FYwoNXThwpXPXszbVD8t4gZdRTlBHjfnxfLEPEcDrOKguJKIqH1ygVmS4Aj5E6WK8QtAT
 k8rjF6huX5ngf1zlznhRhXEnfIlk7OOOZ6jm7TyILBcAOGAVxBvTgySNSCBED15+zlVni1LqevI
 CWGvXwoFC+tuaBeHV6/apQ3UdAAGj7yT6fhvOB4Hq/CRT7DIJwDQIHTcBdOw+HhZ1BQOXhxpJb9
 96XHKnwW3Xda2vtm0DQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
