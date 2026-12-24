Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121339;
	b=BjlhIllzBijdq/cg9yJUlfu/26OHRyD0eHA2eYhDU4QljmZPlK4iNl+OJ1B+a42T7iU9
	 3o6g4UPGe/hc4BG2v2ZUIjeCweLxYGwYOEizqk/WqcQDNeNCmU2rABmXHnYk4XvLc9JFg
	 eTMj/+euwDv/Fp9RceajiMHw47RDVmAj8M8FFRVMKRu4F1HKEpkjmev5Acp+autAHXzq6
	 XVBSJzoA+8vK0h1NgiwTpWdHcS/5jjg/g2rAoxTnWlNrYvvLpIeL82QEfw8dCJyILLJ1r
	 P/Is37a/PqxQ5BdQaEh8eYUz4ZeRbPryaPqn3LHXu3f8PzJ9btbfU6+J8KYmHgn+LLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
	b=fyXqISdcYRAvhTff2upeti1gjjLutaujXjBZM06JHBz2n3knFJx/ECgVygLHABSaNxQd
	 5tkU3Y5w5ldjy5w8NCsSGDMneIqeWRtjX3+wG9YE52es+22WHsgeU16B40lbEHsvzw+K4
	 1NgUlzrDNzn7JipVP4vWpRkrAV6duscbLepDSSqhdKb2W1lMqjNamUCrKc72kbOzm7WQk
	 e3JBBLrLKBvdjDtX1tPFLboTR2MLI/UloK/PWaOmrMH+teezrKQelXdP4p5osxYF+kMbO
	 RHf2X0cplz4OILd6PfGQ/5b1qiQb8IGYZOXvj5UQx4D26hkcRcYLqQDXQeHOvb93zLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXEsO2Lm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1647606A321
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1647606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXEsO2Lm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Jm32701685
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X4Ld0eZkfGA4Mz4XcTQjqgKd
	9fPWsX5wk8ve1VkNVjI=; b=hMt6GmGQItjPGHf4zHG+kzPjjwIdj8nF7x9pb47x
	dGfHQgl7cDKli+ab05E4igXtbe5vyouVLcelGvzYkDHTWbuw+RLZ9Uof3hC/DVbE
	H5BjrpQUzWEGBEWWgipBw2rZCrm6jysVyWB7X2ALohTgFQnRR6KrQot7LC4f6Lu0
	U5yRWPoBjIJz0wbOB1QcZXw5pQw/FYlEYAIQ3lCas0lKd3BKCg7hFrTEwUGf8fDK
	mhlTIKp9tADSgq4vEwlSd4JqWlwjVsrOrEYTQ1EN77VViUr/5F49goSln1ayQv3X
	+07oTvf7+QfpGKyku5RMy3rHyAaCgkFPcYO4m+G+q6FywQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndgj1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-952cd9b0194so572333485a.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121337; x=1798726137; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=QXEsO2Lms7OAdB/I+yL/kOYGZXVT1fjJzdHmIsOuxIWp1PHYr6hmlqARC7w41SuAd7
         HiRRUwV3Cw7WqLS2bsMCmU2KftSRcPasOQ93asMAu1i+y2MVDsNahyNrzKUfrOJHMyOk
         eN+Ou6372LcU0T1TxqNVME7e3CviEp1NShmYk7jVhbTqdN9rj9ZoepQeYu6ELCE6UJAL
         yy3JhNlAmhbMnZdueQwQtW5f6Df2tk+riQvrOOm4xhNufpa1akvE/yUc1003XD27e3i6
         G5hvnlfRsAY5PeVFYPOnxS0PHuhF5mwSCAYCcH3gBcJ+vkXZweU73Qevdpb6tzv4JNbH
         dAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121337; x=1798726137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=OYhjRDtmxaCl7hxE/piRWEH5av78hoWDYp74EsZnVuJ6JSvZMe1RJ/BSHtrihwAhyM
         5YK1q0wabROCGOApAfFtqzG19CIMyq6imTz1f0JXliq6LythOZsrnjWWs6mddY6ol2zi
         SfbPvQJOW9XrrDr0X09yuETGwuBu6v0C43QAWNBp63poX/enhINsf6QkfeRPG32m6c0y
         HFy+szlOwwftauC1cJnYyyPjD4704tUQMSQqAq32GgDs+jLgw5Yo+8OoYrbkN/G9qcXR
         hZcgJEFrKglc8F7741mJQnwrzrEH8FxmDKdHuU9OWKxoE1UXWC3f+UTmiOQ1x+DZIYPM
         NUfA==
X-Forwarded-Encrypted: i=1; AL+hErFc41VTJVMnz7Ikmnk85PjL1MDZFncUb4vWi+fUFgJYY7CINFXhbHhzLsfe01ZHojwq+QtTlMjNwrSE@vger.kernel.org
X-Gm-Message-State: AB4q+uEgrNi69vzGzuPGBKTGPR0uPafFFQZ+JR8+Y3DRWxcJq3DvolI6
	f5wejNYCrHSS+QJnaz5pip12rmeBMnHaJtr26NaAMbFZbC2BrUIkJt5bR+vvR+C7bJBUFCJRmYT
	7H4/HPYasBT76IGQmbxxIdzZ/rEe5Ii3qsuSpud1Y5Gg3RkeQMSb5SCICBqck0u41
X-Gm-Gg: AZFdTZdThQtiCpKpfuiGRoPqiIgTkKgVP6BVnIlCh8kowdU1JWM5PsRljI8GnSgRDhV
	d1dRBSDqxa9kB0hTL3Nb9J1h4lGBGYsc/4zqevFF4Q2l6QSy5q6RRLPbBfRHcMeohd3XqEJTTnz
	xfarArQMyTJiawlSgyxyH6T0eh1E1jTv52lykK8q4XydqZ7kxtsOA+s0Sxim1/NTwUp83T7RZ1s
	aG3wC4u2g+Cp7RUn9ka+40TfCvZb8VMEZnnS+H5K5FBT06HHLIUA7rH3RuY44lAR6SeAMjkYDUk
	CS9Uj+uUIlsU5ykMpALpiUoZDnJMkb6zwKcuo/CIlOH9DYNxKFp7pYbNjg75o03XcccQQnX0ysc
	bNkUr3zt+iTNR34A1FkqPVYrjyWFsLvU8ysjiBdhj985nTrBypuAQYJRxnu3guoYnGsvLXmXKZ8
	gQ
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592158685a.15.1798121336783;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592149685a.15.1798121336218;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm35636948f8f.49.2026.12.24.06.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:55 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <sqbeys24ikuyrpziukaag6yyhdybexdg6lravmm4i7kaewz2et@n5tgmmgdy3ta>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXwmdq7uCACgmA
 1aHLZ5djuYOf0cnAwK0LzrGHV+nXnSYZ2boFFiXIRDWLGjvxBxHM1BuATM+i+hXliIaV4VxulNY
 NEaIliqHJBis53LsZjTj4B7y1kqs++o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX86ZbvQVL+SQ5
 GkTjfIUkk6GgDCE8+sk+QGE9r167HggzV4n7qOnxCC80mdQ65AtmCLUJBI7/2Y79VuFf89AfiuO
 QnecfmMDXP4W6r6Tc0iLfgzXrpR1W7jMLVHV9ULEjk4ZWVmTWFbrl4Bdrd2lWco6ZpaCElPPPBG
 YThkCA7CTa92lI5Fj+rjSnAqnbbs8q8HheI+dM5gcYpWnt7ZrVRqJYslrtDNKLUQfq3orsNKNJ/
 EaxUic9TJNrdr58aim7K7EOQiuM7B1FeU+Mbzx/F+zLPAJk+S2QItA/xIewdQWXTTHbBeIhliCv
 lWwJ0Tbf8voeGEp92cM0cwVsSXaKMQaLICFjPk9mWDkSTttWiTMAfFnu3Spkwk41+fXcTqKgH4B
 OT/ZkcHTPpQMCHcDsGNJ1Fd9M+9/uotoV7aIXzqG/YvQvQitjLq1PgxiUXf2cV90DRmE4wTrgN6
 +JWc1jRQiGFUOh4JJgg==
X-Proofpoint-GUID: _QasErTWMb3Lqrz_BEBJRLPx2IlgoXIj
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d277a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: _QasErTWMb3Lqrz_BEBJRLPx2IlgoXIj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-01 21:01:51, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
