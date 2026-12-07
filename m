Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641522;
	b=KWFl83/u4mYYD8ZNXnAKUihVNiZsm1iWypl1zFQucm/38b72bgirPHg0sOsPSiqPya+m
	 yPSfsgqB/KuGXQtCwgdzd4Bdxr739zO6X1pjdlCvMGbe7FpMSXl8S8POmCgPBTACcfzLf
	 sz6nq4tz0sRIeP5VY+onkR1CEhZ45v6hcmhF8+epwtPxWP0OhFBNVrWEuNAnjLYVL0P69
	 WojAErphAqRwJbjJ+2puCs90yX7Cgzr8Z8Z8OhwGLMwSO+28MLfavilr2A5efk7oULusG
	 dToTbKOD9nYMPVcjQnlSOXYJRlsSyrCl7dQzupMKLEHdHpOsZrF1P97wG4TUuwhwo+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
	b=CLvxRYdqyku9VBHZYJLDKZmcqby9TCkWhUD9EbF5wzEY3o6oLDIfjkGXlkXwVFwKkPnd
	 29rYUeXAw+0DKEkFrQ9d724ZfzUthJ4twsGLMz6Jpkl9ThRIMQSTyoCR77bWwEkCQR8xz
	 mHcv0cy6NEecljHzZHMVRTJxRdM4QO+qmkK2pcR9c0KY5DdOMklGg7MVyqxooQGQ5yHo5
	 VMWZIbw7SaGelanZL1CZqnyC0y30595D576DGlmQpH7Eyum1XldDlC+whc4wvJnDK8nsU
	 2zKAXP5QxS9LYPHA/HsbyDvo9nuGJpIwwojJLQU5+t+5N8CSX07/gMNMYLejk12lkWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sc9FC8VJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIu0VCN0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06BF606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sc9FC8VJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIu0VCN0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ7tj3437403
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 11:05:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=; b=Sc9FC8VJ7VpdSeGo
	Yg9VV6hWEKXW2c4g1spDwCuoibYFM18uc7L7OoHA3G6rV7g2NLHahUIjnw2vD/3T
	1gCr/Ik+nU1injZ8KeSgHLePcayqgvECgWJqVxRHTPoC3WsE3dSKDy/v10i08Jya
	O6YoPHfUjOoojZY1G2wIedXpPLcOlXkhXuRUYrYHf88z6sQ55mp1oM4UiQX0Ovxj
	4dX2xSuuvfRBSAZcDFPoHYh7OMpjk5L+C8uVqZRSlzBs1nRQdv/LyiepLmI/RtF9
	9GMpxUunsq0zwO6ErUD1G+usfJVMg4Idfh/u8BQgv+ZiJ5UjqRioPkMgvQBtGn8/
	1bJNRg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc76vh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:05:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5070113a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641520; x=1797246320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
        b=FIu0VCN0cX7EPkFuJ0BWKji4o4a42KFgxecIcZjpJhqdVumg5irN94AdDNRmnaEzB5
         e98IEQSvLasfk2bZi9ZXjk/YYpEdN2jJLGgxvgcjzbMSD6HBiXVEBbZJpQJVYSJ2BAMO
         Ig+v01lXk5p+D/cSbuESA5bN9QTOCZGnp7rh7rFAQlIDGVJVIdsqa5EGkaB/zSUxdRpk
         baylFPWbhKVPzGfF7GTd6qqyoifs+9rOB+tT1xQ4Bgb70iDylfBliVFSDBW50d2lz5rv
         oWPjTY/k9P+BfazG8chdjUQ5REzdNZ/dMQcYkAipkuIUZqkJQxosqBZRan2J2g9YvXA7
         e8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641520; x=1797246320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
        b=nbTNFAAim9ktAHYC3ppxQXtmC303FBQIfbvQ7Y1NEgyxvq/ptiMj/Ho8hMFemImSY4
         PYMEZ+nglkSAwkb5LtLKH4th9lUc7dZLzKH/UIwzs78nUncMjzwv6egZOseZlViLVRwE
         2juhHvRXYMZPvNYqdOwTvk96dizlV1pWlb8l5qim+3oCWaHoSXhLV4iyQSF7mtP7dRzu
         VTc5mRWb4XJ5MaT2mm8Np++7CSjwwldGbYuFT8fJBRQlUc96UuPWmAgMM1bvmv1w9pZv
         QgbwuMkOqkLea8DMvnjKYcZKTRkfxZghXVq4wsxLhbB7VYFjEzJOXEDJlOCdVqiqGwPR
         aqEA==
X-Forwarded-Encrypted: i=1; AL+hErHUSXIWYaz62DUWE+9TnBt7Y1/OHk5frbkHXnqw7RLWqtTuSns5OE85RLAcr/qPNY/8xlKTA2K6PncH@vger.kernel.org
X-Gm-Message-State: AB4q+uGnkZYv5lvO0+u7eI7AvBtD+ptKfJSrr0JiGekn32N+ph/GLP94
	uUI5bUO5uWLa4gpkUIBJald21tl7YkgT9IhPK22JnUwDYKDHnoqC63KMEBOapjEdE3HDeiOZdJS
	jtDNlO6WrN7Ys8zL9srU2SgbR6aE3McrnDquF/Cn4pK5yfSieN/B6wV6UCS7gxGvh
X-Gm-Gg: AZFdTZfTONHgmyE6AhQAqBYTaFe27NSwECcum2D5RdIbSL/uSsDXi66ZeSjX0Ku/sYb
	rBruhqX+khj/N4Lomf1MFkhppK4fk+fHDV0dq/KRMX9C4be5/I7VFh35J43acEkba4DqF/rzhFv
	Wgk4sGJeLTx5VyuWdu7g0zTQDa2LgxDFhkF6RRV6kHXL0mlXk9QPcJLzfPgOp5c4ofe1yjsmYRJ
	zgUoOrOegoHhtgGNDWn4AEUof/eo3L/hRnYzM2lH607elBr5Ys8LnSGPISFOGX419VBYeuPVH41
	rGHq88ywHVhvgCaiT8X9r21SLZTHwk9NkM/xsQI956EK6qGPZCs6ijzdyke4xmA5ZF76eYOs7FM
	pbUrnzuaFYdJIF/MxdfL0dpv8dQ/ivDKgyOMujxHWvXScooDSYnXuVCIVt3kS6F4V5DzXvNGa1K
	zUBLA=
X-Received: by 2002:a17:90b:1809:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b5e06781b8mr9484663a91.35.1796641519568;
        Mon, 07 Dec 2026 03:05:19 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b5e06781b8mr9484636a91.35.1796641519137;
        Mon, 07 Dec 2026 03:05:19 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm22164432a91.6.2026.12.07.03.05.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:05:18 -0800 (PST)
Message-ID: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:35:13 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX5Uc5npkFUQMQ
 ZiLRzM6BBghwbVtIYbD7Gc07tz6rUzArBoVGGvcOeiawbz2B2EK/m19RoRnmnjG7he6hgXmmpj7
 bphwjG+bjP3oQ7ED3HwAfjtaEU4R+Xg=
X-Proofpoint-ORIG-GUID: dSTngBZCn5GkHyOijKogzEZ6vOLw3JiM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX5vXVBKdedz/Y
 KIazEF2H83tgMvo1A0qq0ZBBQW8ZJqW5h9oNU4ZinRtlLWlhlhHTIOCv9ya1H29PSX5y9okcqOK
 Bu0tLuBQpyK8eWO06cD2cOTOdaLadU/q7cmUeSNRepdIsg5T5Ljnpq5ivbJE+22sWom3Z9p/ezA
 pvUJpNx9Mu1em9LbjifmGe8pb+oyLd7wM+0P1GGhkCkDB+dgdrdGL6VuSkVlR8d/cbR8sxrkkBi
 WCHggvarkc9AA1djeLhaRoD5Q8sUY4EofLdpIqBGnPuK9eaCMU55U9z94YrFPLrQzGXzfSMnXJT
 V8h/o4cFLFqAwPZSl8oQVzMi/2DNZW7Tq3p8FvqxEEtZvLBjtXdP7qNJ7TgSl7CuwIDbb6/74Ve
 xh0YVCZ9nV15AEXlZC4itONKcH3JJJ4OsHw/WtcKSesGRHBgxYUWwVD9XSQcObGXKRUCJLrITAi
 htXk3sPI7ooPo5tsi9w==
X-Proofpoint-GUID: dSTngBZCn5GkHyOijKogzEZ6vOLw3JiM
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1692f0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=PK66LPlzr0EqA1_EtBMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> On 12/3/26 3:53 PM, Anurag Pateriya wrote:
>> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
>> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
>> describe the firmware streams of these remote processors as well, just
>> like the ADSP, CDSPs and SoCCP already covered by the overlay.
>>
>> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
>> apps_smmu_0.
>>
>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>> ---
> 
> Why is patch 2 a fix to patch 1???
> 
> Konrad

Patch 2 isn't a fix to patch 1.
Patch 1 had already received Reviewed-By.
Since the adsp1 and adsp2 is enabled now,
I added those as a seperate patch instead modifying the earlier one.

Thanks,
Anurag
