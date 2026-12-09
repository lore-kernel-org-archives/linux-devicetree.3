Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808409;
	b=iwHkEaHCDooVtOGVciHbA3+Mhhbmqs2dE2HuUkS8WY9xV42kO37Q/Koj8lBTNbX+iJ1H
	 XBzUgKWwawnt/+VA+JJy0CpCJ4eKR+h+Wl83EfpiMLG+kRBevwicIJmLAqfvfJFSG05fY
	 xpneXsb59UuKfRLhR2vOYLzL50xe1bvkHhlGsQbUlaFYjBuYnM72d3D3Arbb6d8mVn70F
	 BzK4MXdU/ytyoiXUlxY2T4WUlyNxMwaXAZ6Cyb5T0dsf2MtW0B06HqGWFmIYvH/42hrBd
	 yqCUtQUk61eNcF5P9A8uHkXEVDoSRE74Tn1OhbYq8IUqJIzEwSjmy8SKrRbdQn5SUSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
	b=d534z5ldxZSXWsBGSEbvL9LT/Fhitn/A9OYww5ZppTFsilhOAF7WqqvZxDZ1fd9Sw3hI
	 Kd2TECBn0k2Wgzc77BOICw1zESITfOEqTzcn3wXkJ8va0zOKWEgW/vlNzTFkPlmuHJRp+
	 5CIiiXrlapzn22Qcx2L5+s1R4XiWuS107O7YaFTENGXOUk8k+/jFM1em7cyYOGIeSKni+
	 B3KZ4TAL3b1+W4I3DMbc5fVcDjcDN5EvU/YQb4FeO83Xq4mHhi29VXPJncbjD+X4IEh6w
	 QyZH7DS1PqxBZDqMc08vWrXSeoRZFwdOFIcg1N7XczO/QEfODQtWRCQYUhHjPIE2+5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL5bsdfZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F98606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL5bsdfZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZsqI1929100
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 09:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=; b=Rrj3VuCL9ml5rCpj
	pJo1h/yxt7bbsyNW3niUqUIZoNX5oqdnbvGb4R53CRmS4cQW2aHYrJ/fRTRWLBcE
	iJn6EmBQCepm88FBb4UlEldrYSh2gpTVfCj0+zMAgJrPSnglP9FLrYIfBdyVshtk
	w4iEt7CQisfloH5VQfqJ3N1wvqHMVSW85wPP082CEcXyOwsq9/TgQ11PChdmq8cw
	pePa2XDSLwchM3YKvISkBtr7PBltPtFsda41DZSa/BJGT6GhLr+XkWAHn3/VI8KH
	Oj2Kq1gF0ECWa58TVUnie8IQzCa9j5Ojlyjjn66nG/+jJ306DxAzTmwTi2m2g9Jl
	3y338A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amggrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:26:48 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f052777c7cso12696315ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808407; x=1797413207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=JL5bsdfZGxXscI30V90G5nNCj9BbQ27wusI5Nd0TEQBjnPmMsEIbIjSDQZff/lplKS
         JpaefLJRBNVd8AskaipwR2/17LoSc0OGbYdDkz7m/uQ5v/GdHpii2bUZ18TOenzGKFHW
         R3qC0OT3TS5TcpyWFdVwODig5CNUT+CNTygbmqucJfh4fjX3iTPihMP/QILlEyfMGQbs
         65kS2oexRZdbeSYnLi/fFkkh3v2xmipj3T2HczAi2PssUABTGYaSJKovF3zmr+kIUvM2
         VpQoUQADY2q2VVIlFqVh1LlIPbkq02XJyS/oo8LBUJjXQSnZYWn8NyxxzNskclt14j+7
         OqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808407; x=1797413207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=0jFRGMizSU7Hhas5h9pf3KGmah+348EQV7IRPsWfZ+SJr5gaQ/OIdYwc42EEPs3kBJ
         tzCoiwGuSMl32cEjZ6/tdhj/sPH9OD4Ud+SzphiXsRhNm9YYBxspILboZ/c7Bf7T+9UM
         e5EVoV5184Dc/tmF9aSv78n9oHHkXJMFyvCkXYWp+jJ/HIrquOAWnbBsFG1le++j10ZS
         l/LJfaP0Wri/vn/YjkGmjRc3y/cn2Uuw+HBxGawITCmS2daAFdrESMtQcGPhE4bh6obg
         g/KFUWE/nSmXkElDOkP1AVcJruHAexl8B9VV3usiYKHN267lAcGhn+vLCfBkIxhzA7IS
         /k3Q==
X-Forwarded-Encrypted: i=1; AL+hErHTvctAf65CgvMIoE+98ahsaHpbqPD1wLiGpJsaKZBasGDUJAbhbJiAGqplx2E2f1UZu+CWmmHkT88m@vger.kernel.org
X-Gm-Message-State: AB4q+uHImaG6swsv0C7bP8mTH1IH9FyeP2hG6RRv+WBYZ2VJclhkvfGe
	7W+IncylDalh0QA/ySt3POlYyUQ4oyl3mt+zK96ZGWPsf1T9L1WFPMPXc7PM0n0ZAmN+HfT9pMN
	HpxQaf40ka96nR9wLIHjTfOp2aYtV4TMz4DDlWfs86tV3lXByvPg1yPwIfZUQhlrR
X-Gm-Gg: AZFdTZeKceF/yIW3koMCkY4Ijz2u23uETMx8lsU8uNp6GgyvDoKPH/Nl1uEVBWRdwv9
	j8ZxCEvdtqPv1F+K+1Y6BdfzDZSf5ZCbR+YB4JjsIF5Pi3CpY+7F+0ufmVrYJ+hOGZXUg/P3rka
	+3CqP1AG+LjwuaFsRj58cGgzrNb84VHUlF8hDMnz4wUcfpAKEtN3Re3KIeJswl4rr58PiJM153E
	ygB/inKVGyohydxfkxSgs8SpgFD3U1u2onMbvHucxbQ72UMZ9l42q6kbrnp/aHy8vd9voqfVHzN
	t8ouiI0MShCHzWAlM/ftzZMLXva7Az3OORetJUEBSP5yCJb3lZAU80HtwMGVAXZ+PGIz4gKNSYz
	+oIlye+XZmtlrtRINyadEQlCS6d3y+7ptJOsSpP6k5pYP95NlSkIjhE77jI61EDL8KqU=
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129985ad.58.1796808407428;
        Wed, 09 Dec 2026 01:26:47 -0800 (PST)
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129695ad.58.1796808406917;
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Received: from [10.64.69.165] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm12062455ad.60.2026.12.09.01.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Message-ID: <d5bf1890-1b43-4008-a9d9-b646b01ca8c9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:26:35 +0800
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
Subject: Re: [PATCH v5 1/7] arm_mpam: Fix the RIS index range check in
 mpam_ris_create_locked
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
 <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: I03XwHj3_D3X73qvkTg7C8JBltYqICbe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX49BI6TFIkZOG
 crBEV7ifVK8hgDw57v7E8KyjiAxTKB1K6BN8U9iuhEzDsKDIT7LQSj1AfKyu1umUdmHizFOQCxw
 D20RZdmLJg2/TCLlH/UUerVV/fDph70X0zLp41ikXhBFwMmUJ12fEc68ARiohaBqd413qLknWgv
 8fTjMcXT0a2LkLJ2T/OkZuN72YBOLXmq/06sI5CTn0jbe+laCi+p413LqGq0cdN1jpIBt1VPA18
 iQlTUii+6lrgFjr2fR+J3pbny0aDSrHw/pwFWnSTzN4rY+AwsQsufU7XPCKE3X2B1yuGpErqvAV
 N2Asowfd5Hu2A7nJxrrOIiJaCnEreDklW6TQ5Sy1BHuVmPQiYP3EVzaDfnIoBKPkXBdmt3DR3SR
 O9Mif1zwQ7kFeMjW+h9Pt1GvOQOO+1PJMjMjttM425b/WPDbJ1K1sb4dWXkWpF6g7S9Yhj2EJ9Z
 Jmf/6oy1/9Kq8Y/4abw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b191ed8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=-jf5B0n1RJ56b120GPgA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: I03XwHj3_D3X73qvkTg7C8JBltYqICbe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX/usa2teE1sGm
 36Hkqn87AlD4YL6kCPGwFcNayVvrBTou/nwRaQfvNwZduh2vDxSq8QcCybQb8pTaamm1/isPiST
 Lmynzum2s0zevDv5YOoukrhMUQ3FbsE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034



On 12/9/2026 12:39 AM, Ben Horgan wrote:
> Hi Yin,
> 
> On 09/11/2026 10:05, Yin Li wrote:
>> The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
>> which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
>> is defined as 16, so the check should use >= to reject index 16 and
>> above. The previous > check incorrectly accepted index 16 as valid.
>>
>> Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures for firmware described ris")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
>> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> 
> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
> 

Hi Ben,

Thank you for picking up the two fixes!
Looking forward to the remaining patches being reviewed.

Thanks,
Yin

> Thanks,
> 
> Ben
> 

-- 
Thx and BRs,
Yin

