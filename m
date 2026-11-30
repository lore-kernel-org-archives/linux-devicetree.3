Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042006;
	b=sQWEcBJnRbDQ8nG3l+gFmccmqRBY7ojFR9BzBZwBxiumSee4TAEIY+kur6fr/s6hf0c5
	 spcjmaRN7P3t3ibs6t8R3ngzBjHCj8qoMKnFLgch2HGHpHQyIfHg3u/QB7iMuvoartGZ9
	 kPYqawnivmzVUQYa7SaLeT0jo7jmzIRc+kPpr2StLNMK8QE1zOtBGhttFtzZ2OSyktBmO
	 vPoIUBlqGa6+mkv8D35AU/jnnFuKcXY8lmxhQeEfkK7Yn/ajJlZ8uuFHPnXXpDRx3m3Sn
	 hM+buCiQ0Ku2YFzaaRyBwjUnVE23HCHxQ6Wa2tYbMIcgLFYfghtvRrRYr6xcPmYiO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=;
	b=pGFkS1m9UMpld86PEEiegwc6ks9+LttzZ/XVWndmSg9DZ7oHG1onwLyTUQpMoz/xx792
	 +P5LwFR13XAp8HY2JxXy7D9tY5wluJRNrAgf8yFlMfvxhdDgEtrGAsV/xbDg3gi0IcECC
	 ElKs4hqHVJN+d0Pw/r5HmRlKy8D5QS+ndUfPBkK61eVu3pm7hBT81SsxxFRMLS6R7M918
	 yQdqSX9OVxXlQoXT6yIJIgmUTeACG38gIqBsMsUXkRoDzsZkHx7XZHBmgC7ZYatIksDA2
	 ZNJcoxqHJuo+4c6qvRocNYIDHGGNYT0VDpuOxXiXQ6RxK7q4Aj+CSs0/IRlL5Z+WTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqDQSwIE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NGGz9Y7R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B69606A333
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B69606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqDQSwIE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NGGz9Y7R
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUC5CMM2955525
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:33:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=; b=gqDQSwIEUn0swTWE
	ZBTFaEVGAOWRe+28pOOxSnwlS9uqsOPCyvPxlh8xOk3FghMHmqw5O+zrcu2RxHsM
	pm+2udmMhfsOECfAKFhpMlBnumIGglrhVeXQYSdRxmLnOn4iw01LRgd5xhStXPso
	p7ON17lc9G3f7sEnpPn0Vzfv10X6FIPJA+8rvxwMnXJN9TqSJw2Zvnx8QbvwSTlp
	ICzuf7n7RYtbITbqB8LvVw9GKt9Gfw/kvZGJrlMFB3k9C0uReVLtGJnnc0ayAohg
	tbrR8iMzZJRpXIj9f10yC+d0haqM+33HPEFaCiDsdvcbSO9jFIlAQaXhdTYfYRnB
	YsKYFA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud836w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:33:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93edac5877bso133391985a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042005; x=1796646805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=;
        b=NGGz9Y7RZu0SwlASdubUQhfLSPuFVqHq08ORZTso7OOjUT3ywHp3yKw1ejsT5wmE85
         1taMBYOkuUDxzjzzV1c06TDO/MjqVf9OZD0oCGueqbs1pLVjqRSgX9Mtg12D92ngg7QS
         0wj6FRWiy252/wf+PihxUTvkP0Kb9Kw0BG2naSfwHulh4b5VT1aLdH4yzNHb2ziAy/jk
         Lah6Fm3B+2AFuGLfpvLijmgDZDSInY0RyW4kaR0Pn5XS0PNft9gbdMsLob1K2pATRGkJ
         eqln0kt9lsVCSWCAC/BBRpk93vbn5iIXzxp3TGBejwUQJ7BF/VjrUEAA8JB184ybTZRh
         Lg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042005; x=1796646805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=;
        b=z07acIpaL6ZNF2KfyXp7uI9ShXFFZf356VTlrLXRDy5mj66IICi7Z7VbJTM83S7RBA
         wURGpFfBiH0YCf2Df527CbvJiYxeWXPjMkjdROf4UpHazdSQ+/sBip/rWu/qWcgDhF5U
         TzEjj9Lqc9APOMH/kQ54/yWgCZdoYn/p0EvSPEuYzGba4hUFjacGVFDfIXPygyNz2l4u
         piCedyTkigU35hFcpPHE/cY/ki67LdPRsmnbGhuHMPERpBTRda16hLJjtpSacqC7aUjp
         gx/u0IQi1G84rYmm1wUFxJhGyP8s33P0pPfUWsT6BTcb90ZzcEPQ9JKilqBD901FjZ/j
         HY4g==
X-Forwarded-Encrypted: i=1; AL+hErE/k5MDm4/SDiEKbvBUo7Q4KKnhe8QbrGZIgl/HA3d23Y8S+404aLMUtlujR3VQIqagaU8BLH6H+C5l@vger.kernel.org
X-Gm-Message-State: APuU4Z/PRVOViAPaidMRunniIIoB/cr5PjZqrCm8s6zK2iCG8jSYNttv
	W+trD6/1hiOMtq4x9p3mhTWFVKe2xsEYUrB1xZDq+COI6bC2ruzd6FUgtlZw+pcjYBLDxiEII4F
	/p74EfanAVdIwzsjd0tZ9J5IY81a5NZ8F0vA+iogtL1pfycGBEmuNuCHcikYr/4GZ
X-Gm-Gg: AZFdTZdbLJC6+5HQt9kvdUx0DfKUleSgblX3fbDc4qU2xIlugEgBgsBT6HMWg9V3ibp
	HCilTSsxOhcrkBc0bq266C9nIYiOT/RwukEKhWZC/gLDVlzhqZdgsj5Te6jA3SsHvPL8Dmimgpt
	cHpzaS6d5hQfWtNt35qk3lR7H3npo97de6rvNNZm7r1smYb85zruIEy+2SHJGbxAdgFsT339jZS
	SD5h9nX7Q6gslDhct1k+2Hay0XJiiQR8Dfk3ARyTV5FMmTaEdhK7PmONGxZrWj3XFkYTY4LBw9E
	1iQDj1pAkUkl/ESXussZFNbOp13WrfDVPhPUAffZlubn3G14LPzNxr/4Ac+ee3ptrZuDM35I7/0
	fM+HGEI573BqeSr+YwlAMGamwLHp38gjBRX6ZzUBI72TFFIMnapCNRRu1rTZLeky0kX25YcM=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5544673685a.3.1796042004790;
        Mon, 30 Nov 2026 04:33:24 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5544669785a.3.1796042004270;
        Mon, 30 Nov 2026 04:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba7b9570e9sm12577385a12.36.2026.11.30.04.33.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:33:23 -0800 (PST)
Message-ID: <8ed56fbb-525d-4948-84cc-cde5196871da@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:33:20 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-1-3ee862fec57a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-wlan-bt-v2-1-3ee862fec57a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX4r2b0iyUv97/
 LNbRJZkim8gGVc+2Pivq4ItmXD+IL9tkQtmpiadRuvMounljaMHKyWCoI9vTiW0Ngbe/T+/sJOp
 Z/HLmQC6j9Ro8hmNDu5DxOW3Gswgb20=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d6d15 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QnvI2x9H6gc__PVX6ZAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX/qsvNhPOAo/2
 dYPimSPZQ1PqzhadIOzOlX6qDNQYR2RCUxoLwFTxpSCRoLDVS0anuW45CQZ7IHtjj81H5je4KGF
 iW/qgRxTWYAVV676x0lFZe0rG2WIQdE/PCcEu4rFVocfPkJzVn4cktrSXCzYyqyz6CRk5wUfYWy
 1XzGQkgK8pbIQnXObSoSwlkA1Ix1MprJm3Eb9SMGjsVHWqp2JKIqfJj8bYXqnu7QregnpNXmGvg
 m7qC45AevhlRh1V9LnznetXsTt6FqLHMVwU+rUvpWJ/KbSJGCqv+61mHtDvRgF6yLTo5J03z1vr
 DQ1KSZEEg+bQQWm7N0ovRwVVlKRKiY/9unTdDUg+ak4aHSaxbHckVRdj/MxK2z585r9AVw9VYCK
 +0gv9apJKUk3k73iLB4n7/cMCwACyehnf3xE5f4/8GjAXEoLRKyhUNCMpkCv2r45feqYWjRF4Ol
 Mmhvb5LwHsGS0QtX6hw==
X-Proofpoint-GUID: ze3u0oJCmzd2XMJ6_H9rcmemcHdjIvIQ
X-Proofpoint-ORIG-GUID: ze3u0oJCmzd2XMJ6_H9rcmemcHdjIvIQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

On 11/25/26 11:02 AM, Yijie Yang wrote:
> Enable WCN785x Wi-Fi on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

[...]


> +	wlan_en: wlan-en-state {
> +		pins = "gpio7";
> +		function = "normal";
> +		input-disable;
> +		output-enable;
> +		output-low;

Drop output-low, the driver already sets the output state

Konrad
