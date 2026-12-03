Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300277;
	b=Ofnskk4h7DbdRlI444x+VmB55JB3p64yZ/8TwBJdlXsu3m5ZO/Ije7I36Uat2kpYNeZu
	 6YiN7VdfH//fgNWq/AekJ4yFL6fwdCso49+0Bt33uW9PGKL/KUNr5R+nCgvzDTcytbQVk
	 nPGU6rMylSkAHUGi/xphTucwc0XMHlNMBPuF8H9UqpfWGeTlaObuWEH/Bjgk+rXpQUKRR
	 FnXnHK0FbSHRaDLzKfZN2PjeakfHjowV2DcVmxhEVjiPUfjMjwFFiIFEta5PcgLL+Vfd4
	 UcD5VIv/BynwgkOlf6XRmTbFWCftw4JiIyQJiqQZCry26SiGqWXD8uZgUp05MRIHOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
	b=znaMy4F+Pcy4A/dlMj1Ia2EHig2PIUqCyMpgNxh3H1I4ctMp4sPv3ADDiVmZpL0nkh6e
	 IX8cNtkmf0V9XT0l/NBXz4Gv6YQBRzDZ9ohFJxc9+QhlfGMYQHRDMljkBEuJCTiOyihcx
	 gXvISbqg7+uJtHg0dmc+1YVcCaZnpbP737gl7jCSzOvPwLA5zP+Bodk7sCVYYmjMvK6YU
	 KZcAHHSGF30QDy5je03dTzWe6z+DMTN7NldFdOGP2LJf27QbIOHjjM+cUdhEkPpSODfbA
	 BKGL5xUJbYxthjCia+rJw6Q8ZHuEM0R53d1jlCknsCR8vf2wWentlgU9W6zlMsBhc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tq0IFeEB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDYX0het;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE982606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE982606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tq0IFeEB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDYX0het
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVI3192067
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 12:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=; b=Tq0IFeEBwOgJVQHI
	xnJ7MQeojgfOcdZHtoXgf7IUFxQuctqrIOk6WKjgFo9uKtGlPTbySXRCcGWOzEuJ
	GBlaeoAK9wzxnURyfLxrd1BnNcjYY5p4ZZPjKIjm1NgGwqOfd6dLQZUyjqHe4ody
	r+7YPKcHsTbRRaky7y3u5bWqYpivSrXNumZtx9OVk6dAIggYG9+xfCYZRwb/cdQa
	TuSo/9zdaEVSSLqSr/Qw7bni/Jao8QfT4Blb7kJdNVCpi3ULbIaPSlMpraZUj2P8
	i6q7ylKfQef3165+HFQpeWq2ufjkQXwBeI0bDxyJiR/xnJzb1ww00mJfiQeMBeie
	AOSFdQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrhu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:17:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94993a54a73so158898785a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300275; x=1796905075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
        b=hDYX0hetBSPvx59wR5sMIrFGfY1221nH/xLgNWLnobaifqZwZh/KDAiTZOcoqBMe3Y
         aeaiC+3oUmgDS3SA2/O8YH1FZsfpXSYyHA7QskaG+chkU3m+fWbrAZ+SrFsQaaQHOuMA
         0QUCKHsYaT/q9jLqZ/25gCvQB0bSGI2YSyR2e0LEaTcvsHfYXKbtjwXK9oxXZg78DoM/
         NyqNZR4F3TB+qJZm6YTolS7KUQfj5AcHLw7iSYA1tXQpG46WjL3uT+ULMuQKEr4nvtMc
         qknEEKtoCSvvrhXK0nmO1grclrfBK6NuNdXMp6ehhzzyBt/0t9GkgyBOmHMiwyFQTXEI
         /x3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300275; x=1796905075;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzv+lWqIZ69qpXT4WF5bGDQ5v53z7rvgG+4SJIWWX+c=;
        b=FbAsPh3HDtjvWDqcfK+6s/fKM0Rn0t5AW//7A0lNm53KC6dijTWCqL4vIfY9ri8gIs
         xDy+w5Hbo2O0RJLyaIVJae7uAYGj74N9aLJGw2S777DNEJnbRM6nHTC+TJGxJ5nULdsf
         JXxoLf3Rhx2K3ijUK4WWdrBzY/uvgqEuI2jcfrHLfFRpAegyhkX9HGtVN474h9LSGXDY
         sCXw79A0jnXG8KHqJwKLPwakffyqWf8VcilfBp7uRIAQetXitgfxAgBmQahkQfVqP74X
         fTRMYfL9GjNZEAprgwVL6ZxmJWNboNJBOWYI6UDDcOzfu49bTC1we+pN+Z9UHYNMxxmi
         PjmA==
X-Forwarded-Encrypted: i=1; AL+hErF1UQpEmabg9RE3wH4BTr2gV2R75LMSM6aYqi6BRALMTVQ46Ff4VWcMjD1KNej/hLVACzif4llzA3Cf@vger.kernel.org
X-Gm-Message-State: APuU4Z8KNA0y1DWryPYpDbaXt9RyE5dC+gyadGmPwJO/z9DrTBFeQ/Va
	5kiCHemahgkyNLAmGQzDmLrSm+q94pmyp5bAYyNt1LvmFPWShsoa/+qnOB9DGmFiqiAGcn4AXhb
	eSwkobco+dkzn2WhWF6wB6GIBSU2Qmr0m6ZjibNK75jjfMsMC1A8cVTcztMMhYbju
X-Gm-Gg: AZFdTZfMQq63OMJpTVqTMSswV+G7SpfG6PNQnWap4+3nE/zLD5vsCcyhXo/L8frJXla
	Iw7gpQpQfrXZmfy1DOIE2UoDvzOMoVcB4vcfJG9IP/OGN00I27qjMRVtJJw8U394kgT5e6IL542
	rCNOz7usA3hmBVzicF4glXIC7I0QMAPyDCt2pSehmpRZ5Zw6ebPMWLAiLWmgB7tWD8Cm3SBE8s9
	oDZPyHcXykCxNAwICk8Um/gycd3m1qvqssPA3lkH9EQz7S2lQA49QlMFvEFwolOZ/M+Jcwpuw4d
	9ftm1qvdVEIFM+hgGS5l2h2PHjnlLL/KzTetUZBcwnBhn7XpmXhJJ5Ovts8QFIx5NdxOIgTEYpY
	RwStcTq6262FZW6FFlvQqlDVaQb9FWsGJx8zkOH3aQxVedTWRnmVSOrVKpHvibi5ayJJuaw==
X-Received: by 2002:a05:620a:1283:b0:94a:55f9:d164 with SMTP id af79cd13be357-94a7484b996mr204500385a.6.1796300275041;
        Thu, 03 Dec 2026 04:17:55 -0800 (PST)
X-Received: by 2002:a05:620a:1283:b0:94a:55f9:d164 with SMTP id af79cd13be357-94a7484b996mr204495985a.6.1796300274515;
        Thu, 03 Dec 2026 04:17:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm10377890a12.7.2026.12.03.04.17.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:53 -0800 (PST)
Message-ID: <3a979cf7-d86f-4d4a-acf0-31cd25ad5dee@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:17:51 +0100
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: D11Q-P4I84wvURquB-9Zj5dn1reIGtWi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXxees3paxPKk3
 4q7i27QcOIT27GStLYqyO7bptMl+gmhPLSAMOArGz7ORjC36vzStHaErD6qY3vlBlkfsbDH7a0V
 gDMGrEcveMv0L+0qoExpknuWOPmsPJM=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115df3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=g0wsQrKs602r-7zcE-cA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX2MuP+qMiS7Tc
 mUMRAXDkTY3BXDFyEnG1X9kllADBwKkI2AhALrmRdkCoyFvi5p6xtrXqi9xTlt4Gm6Lba80ybR0
 2JcAiefCtpGUmEoDZ6r0GR19ft88orW/ovSq+lHgzgJ0B4XzGy844CCPOOacgLvftpEcLLgwn91
 jieJ6RiBT8LdgFvGqpRiN9bDeWv+0WmgOCnqH2kHRlG6RAyvHi/cvl4LAtj+Pde1O5QjdDcbSms
 UlAPYbuw6tb4DaNR7wU/sF+iox+tGf0lG4qfmNMtea9J6Guf3HEO1pBzpZbd8E2oLQxyoNHGlN7
 QB6maIW78JqSA3Wh7I26lPVI1b7H+Br+Q/K12no/rezQ7a5OdnHQoaPs6e+K9kKIFHg4WJX1aKq
 NcQ7kSxIErnc/E31b3ZOjsTUm7jlgvo1fvF0J4MW/k1b/XWjFCt0LuQ1y+KNY7zNRB2Ia2VtlQS
 EscmMlZD46IWHI/Oixw==
X-Proofpoint-GUID: D11Q-P4I84wvURquB-9Zj5dn1reIGtWi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) SoC node to sc8180x.dtsi with
> its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
