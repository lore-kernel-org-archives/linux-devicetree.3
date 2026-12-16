Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431179;
	b=jEpIsCzNvReZltKusYP0M0v/w0M+JYBHA9qGlVKSld7IobiJSaskr3JqeVtQ2UVpMU4j
	 cl8bC/+3Gs2QkhahgZ037sUtlBl3AJ3IKMWcIcAON5EnO8Qo6uIvbxFbfS/JIEcWbnzSJ
	 gpkCfwC0+oQYKbK6JLoaTiHtcPUsIMhdUv2EQxYkCvsAQ5a21zSxCXA7dTYTnmKgxR5PA
	 PLeS6rAJICzic6DD51mNFp1hf3SKCi9rJtSurPZzQ4kMVRxG5FymWQlxHefTh3xwtpnav
	 jThqynRKyTvIdsdlc1XsQ1dzkOjGvOBNV3UZoNivpUsFt6jw9bwT4Ud3BPLaGg+WYhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=;
	b=jayAsYSkxyUkFNbjZXtQJi/+yLNbc8XeS6sM1MF2PM0Xc/o6Ti/neT+YlU5HchnpCjJG
	 /AeabOSZzXk9cxplnplTCHiToj/efapBO1NTTAm01xsQYtjKR6bpj66vtM5SqZNkpYSDm
	 rtjK+BBsfhvdLRUwl4yANT+mYjnhIsJOheq0pwVWlZ0Sbqy4WHSxGKdHx1Iipf/Zv1ED4
	 n7LTR7ud4SCPWleEQvYAm18g+JUmfnQ6LW9CLmF4feqC6lSofFgNDrhqItGSMFclFRewD
	 r0oOedDWlZ1CVtJ0CwkDP7tmUErvlpqCakf1Qb3YqjQzSYkpTUt+T2vwM0TOlJN3M8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF7iHFiR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK6SG51q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B80A606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B80A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF7iHFiR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK6SG51q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHaNa2686243
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:26:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=; b=GF7iHFiRLf5QiHV+
	e06sITvy5DmVQU8T5vSztpSyQAkccZkxOovkpJlUrsxWuNPQB32/+fW/j5nGlyRY
	LyghtMUGpJL1uhV6PYmPzHGwDDDdc0nU0iwmu457XMe3IhqdGsYMAUGeHrkp7rpA
	KovIegbBVvZOWldqcClTs1w7Gfhx//sAFZsB7DuKOhw8TgfECsF2Yh1WIWUtXbc9
	ZDpel6GYtYNY50rQxq2rVXrnSTFY9W8/2QtubBPK6WSp9wfZXiov72lGSEHuDERH
	1ni+KtB44jHt9OesWT3rp3iLCj4Nlq8NyLia+sKm+7YDZ3WH5wu/SFh0z/Y+++BI
	xgXD8Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr179-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:26:18 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01662579cso137731e0c.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431177; x=1798035977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=;
        b=hK6SG51qAWEpUUT8u4WWVqy/MzjR2EEjO8BDGMolReImodeNU1vu2GzkzdVHbib08s
         lixAo1jUKVRA/1pMy2rS+IBOyM3Tvpf4Y3qORFjlwBYBjQ/TyhBLtIfEFO6FsBMQBZCq
         dxvthoj9B6Vj9qfwkcdg/CyI1f6ReQDYJsraL7d1x5u0QqjBzZaRuW4rQ2jDzt5D/K7K
         9pjM7FZFmyb0Hs5KkNScUrDlL/liKilibM8Gb9ocItb4BwJmRcrPOH9Dqj61WlTz/+ae
         +O4oS8C9rBi9WURmdyfwYUPyyfYtBYFfnzdJ4s6P6gMIpthwGbzAwLpuMgd42+e9/7xc
         PjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431177; x=1798035977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pf5llhA+8ubeW9FIZrBHKK47rbtE4THvDjh1zqwSQcM=;
        b=J5/iIVK3WBUulK2EAU8J9PITSjQCEpRqrdVHBb1KAGiwEQL5g3qmNI4cME2XfMYKxw
         12SEaFsss+thRSqqABhIa6Qwv3W8rsUeixHVdCWw9ngjPT5UKMfUjcTT1BFY4J7rlI0V
         j8Mq8tPfFrKeVbxxEE3af3zheocY3+tpycFsPX4J5QyOPCwKXSFyFQA7qTL/tx166stp
         pgng5lbuStjU9NdwfmvT5KwB3izAkX2h6i15yzve0paywaEXrcygxJR39HuULCoZ2W9u
         GRDUXNWVmKAPlqGUva6BtEswPKagJyvOly7oCZRjlZOw2ihaqPca3FWVmEnSvg/9bRZp
         WBlQ==
X-Forwarded-Encrypted: i=1; AL+hErE4LxJuUMenjcHibVeEdMcl3I5Xw5C4HLy6LlQOZaVltvXBd1882gu1Fstgsgmof/O47TVmawWaloHs@vger.kernel.org
X-Gm-Message-State: AB4q+uHF7OF+X06xZnxKwdMU5N4srcuwwLmKqzHXNqVBlizOlpN0oz40
	mlCZ1n+uaFKFdL0riVL+cRYeOGdFhnPgx69uCq2osA3gaREw99chPp/iYZz6xUCFTqxVIkTO8sP
	Hv8nS6Tk4IFkLyC3YtA2qNFq0ak2umWR3+a9PhwBVFCwkJvLLwFbyogWT1OQkW6pV+700TJA4
X-Gm-Gg: AZFdTZfD3CMFgBgF5GGafq9XfgKW7UBQfS4gRABP5QkWncy+KSYQAhKTkfENzQZf+ok
	7h44aFULpcy8IqMy7LyFiZL2PsjEr55Is2GR7AmdWS+Ig7QcRXwiaNNuZQJEyNR2oh7/FEo4aQc
	6Akv6Iq29fvTP6wEXG/qYpUrqwYg2bUx5h3XM31bLdvnK6WV4ZWfTcQXbbPxPAEaxv7uJ7thneI
	xEcrQVy8tqgdrA73fKh4wiTuyA1lyEhs/ZidDC/xScRVprlXPurXbWVjq3spw3ckDJ3azn43l9i
	OErMJzYYCTOWsmtFjml+ib2cROR15Y0Rt58DLpytU0UZWFFnrydHeVm3aisfBApK+MEQYiQ47tb
	b0vypJU/wf7olrRVZexrA8NtBZMia1XJUkkU2xcn8Ftv+9kn/FAHVLTmfcuikwyqyMKM3Mi1olB
	pfX2Lsow==
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1562368e0c.4.1797431177557;
        Wed, 16 Dec 2026 06:26:17 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1562317e0c.4.1797431177018;
        Wed, 16 Dec 2026 06:26:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb165bsm84444866b.33.2026.12.16.06.26.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:26:16 -0800 (PST)
Message-ID: <ec5bcb45-0c79-4836-a7d7-b25dbc69fb4c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:26:14 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8450: describe the CDSP path to DDR
To: Mingxuan Guo <gmx472@qq.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b229f8a cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=S_s41_PRzDP_ZtoqZIYA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX6+LsDyKePb2j
 XvwlKZqcMHg2/Ofp+6Ix4/nNpwJQwydOqrUbHQ44+Pu79J3kpNOXRn116lf9Z96btD22noH5dyf
 Zve5ap7kIEETu94ohyrlAWVrtZGQ0S4=
X-Proofpoint-ORIG-GUID: zKX6mSGTYg62FbrvL69i_uK8ti3uk0C4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX0wiuthNdHZM0
 jSXlrHivzgPeO6WNTm0xe99McoYxocxdMFeauKvsIy/9UtvDebeUj/1pf3vHI4vakqQG2fTNDYI
 GxIPLlInGYx5NJzfmWtvt9GuVJrzPjnqIfH0mPGk6Oq3bt9Mv69Uog4CoZ7n1toHPWsPw3ArV8/
 MfB5oC8yyMa0bnsULSTAG7jVMpHa8MCg0k9K2I1QZ2SPQKxd/fzfuJKtNCKv66upd/3jWhRfUT4
 edB89mvxhN9VtkslpK4u6OgZSY2cIq4jFWpj65oBAfVpJMxmUZ6oIZ/+5zJfLv4NliAqvJ2v7sz
 WH72PrXiq1FZMYvaRMzmeTsXw7q1NYe/tJ4QoHVjxvvm/1FtD1CXKQa2DXT904caRm9EFWZv9B+
 LVYujcUVv0bQgvtGTcwU1W6JQkR7FaEH7voHxewKiDLbh+9XrzBG6jeA++dXOv3jpTjo8gsBE15
 n+rYO3OjKNxsGiXI+LQ==
X-Proofpoint-GUID: zKX6mSGTYg62FbrvL69i_uK8ti3uk0C4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160057

On 12/16/26 3:05 PM, Mingxuan Guo wrote:
> The CDSP needs a path through the compute NoC to DDR during boot.
> On the Xiaomi Pad 6 Pro (SM8475), firmware authentication succeeds
> but the remote processor does not signal ready. The wait times out
> with -ETIMEDOUT when no other consumer keeps the path active.
> 
> The SM8550 device tree already describes the same CDSP-to-DDR path.
> 
> Describe the path from MASTER_CDSP_PROC to SLAVE_EBI1 so the Q6v5
> driver can vote for bandwidth while preparing the CDSP and release
> the vote at handover or on failure.
> 
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>
> ---

Fixes: 1172729576fb ("arm64: dts: qcom: sm8450: Add remoteproc enablers and instances")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
