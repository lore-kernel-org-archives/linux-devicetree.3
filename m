Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211442;
	b=Haybc5/M6YOwfC2jY8dMlzS6v3V/MSEolpb/nCfDBTxU5HEvYRa9oqfATOoKly/Uh9xm
	 U5OQlDcNl61OZLUQTVgQbaZzWcbOe21O6Ej5x8nGoK1ocyt4aNsexpnzMa5kFQSi/Um3H
	 COBlwa0jLEB0SX3iyg4iYsVeBkCiahsM5kBz9GMALOS6nFohYk3jFPxzDBXPU7OIXHBsm
	 Ek8xWTLVEK7w6kNoEiy0pqJZed4y6frEaUMKCh4Smr915rFjiKSRj+i42q6+vN/uE4N/x
	 7mnrZzMa6WIWSXXsgE3dS/gwGCK3qWI89ya3okeuN/CLd4lLazmwf2vc2TdtgDIz9kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=;
	b=ehUIvh/YbjXoQtdjLxoC19FyzHN66oMEUK1wmTF85z/eauqxgBniGY4VeZ5R5tIci5IA
	 m0qAYMZi3aZLYeNMCAJwRsttlPNiWQbP/8XLjWL3BBbcFJv6emkzgh7SNSkoJXpjPOdjW
	 O2w39uLtmYUtsAskRKjNvyxNRuxhtOyUTI2rkB/oDH88dPHpcKgjMF7tZOXNqkI7N+vCF
	 Wp8vtdlLpZt0/tO3Tqs/CO4a/PC8wizs5/Hydc8zNKAJn1ewg9cQS3FUeWeV1NTs53Tbq
	 0JrY0vR6WzxJ2HDrDV90nmBB2kdAwzIrfTG20MOCXKIrNh6tZH0UJ4HnCONtrIw2tvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aTW/jYZA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0eNXKec;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62831606A331
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62831606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTW/jYZA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0eNXKec
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B54v72143984
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=; b=aTW/jYZApDyA+Lb+
	f3ObhqrtpuAnAUuoz2INTsfxQOf6hmxuJN223Vctz1sG/mBFdUnxqU4sPLjiUykR
	n20OwoVq3RdzKGQbLIz/IPaF5ZO13VpNOv/9cWhpdQrFt2JtCNOU5CAqmTLZmn2j
	YTcXyLHnwsyjI0abLDEkZlrJPbvv0cgxX4opQsCVQqGQDXCCzhvqC8g7wuag5FYK
	O8U6To1OpI8ILRSNlk3c2FkhDGUZqi5uov/07n3rhNjy/KrTvYu/fgO3CA7EztmI
	smo12NBAU1jvqygzTgDix5khyBMaEjgD1NVQwbownJ9+lPnoxdy8Bit1IR6rtTjf
	6gIZkA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g3b0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:37:21 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91f2f304414so6487696d6.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211439; x=1796816239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=;
        b=D0eNXKec8JmDqfFXSIctmFLwQ0ze8YURS48TRktmfRcJZ3w1ZQZb0K3/+sg8r+CeTX
         pGsX2GRjXnJW3x96DXXlnzaUQNVJ5kUIZj4OHQ5/0T6OW/Zww2gqjAZrcvj2DCnEOusj
         mzIKI1qE+cgajIQQaxTF0o1j5N4OwJ+UT3h9Q3u7cvbBrHDOxVIx1jp12tOBc6qBczO3
         IRS3ZybVk34eA6jyVUr2uJVQrp38IDIn9BciGUmyZxJfysPEf5zVq9+fUe3Gxso3W7wQ
         YpankDHqEtbhmeHJLKxNllpE2FtA3XaCkkMVVMd1ecs10qItW1sSVkgSuBGbQvSvBqDf
         zlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211439; x=1796816239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=;
        b=Bh7VG+XaOhoZ1f2aA+TmmJYVuYfAYwS9KSCR7dVv8LSdZ97h6dJKzvhpu2ijE2zPWw
         ATYzj5Bc4QSCw+sfsxT+KIUlYS7YdkzmK0myPamGSFbuOgBIBHzaNCfp1fqRIsew9S8z
         S8i9qKUb4mKEjzPmeUdJCnOCvjLRqp4SvcOCI1zSyIrbiYrbR1TjIbUB3vMhiReJjPAa
         ejDAUrhiea8o4Rb9AR9aUQ8JSLxhm3yoYHZqZQ+qxvkV2A4n4ayVD8JeQaZ653NNF0xa
         ujeI0OGmcq/wFBTpAlXpPgB4w9ukdyls9gcqYv0OfyoV+KMi0dqMJCQRM+igYP820xTT
         GOZA==
X-Forwarded-Encrypted: i=1; AL+hErEKTnW5kudXlLcsLv8e/ZX1nz/p8CHBYhm5O9GZnQoHjL8/eondfFmA1iQJ7o1fbn9vXCvUimK8N8kK@vger.kernel.org
X-Gm-Message-State: APuU4Z8xZ/BrQBasN7FLj4QeGNhLxzybmbkJdNZsOU40uIwncokNgUxF
	Yw1f2QItOn1AjCHJRYIL52mDPPgCNxVzRE3LDzk99XLPcADuLBr3TNA3iaGEa4U4VlttR8Zs3qD
	+gmi2xxYu1chQxi8plpSepLG7VOK1VSB7z4sFpp7+4zb3635gVLod6GBQrdiIbEK2eHAwLX5K
X-Gm-Gg: AZFdTZehe0ijCY1Uxq240rUzXShy0scki+gZr81++wXSWSMKCV1Nafc7Vwop7Uyc1WZ
	oMM6VLj29NL0HCIyUAniH0O6xeyj5g4HpYCD/Wp6TV84+JENu8aNvA6ZfW1RLwqNJuWKQ/75MJw
	c9FCKU4pO1sIIGMnBOm5ne5LeucGhA+Yct8iMKlCE6O9lT5fY6WClh3X10ZecR8+9Hb2gKG8kwm
	MBrk5k9qNR8g+zPPcwc6Leb9t0VsLrZeCJt6FvT93E2BYdo5/+IxDlFvDL+DQlpjbkFek9RvlmG
	pZNWFb7hVgGmbgWSTi4r+xEVI4GGi+kcFV/JJ4S32KAEsaZ7Evu6eAAlHIeL66te0rAHWoOMnzf
	6HCuWiTuOt2qiBkATGatcFfQ2fKy6fyQTQSmFx6CujQwYS21vd9IsunJyEdRBafnd98OE3Q==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr908700606d6.2.1796211439316;
        Wed, 02 Dec 2026 03:37:19 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr908699796d6.2.1796211438809;
        Wed, 02 Dec 2026 03:37:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1403872866b.9.2026.12.02.03.37.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:37:18 -0800 (PST)
Message-ID: <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:37:15 +0100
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
Subject: Re: [PATCH v4 0/4] Add Glymur OOBMSS support
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX162KndBLXYYD
 DQ4o1TIzmfqLMqSM/5/7GqLqGkR99rmyZXdUDt0n8XErtv7y24lHpZCXuASTs4g9606eF4DWzbN
 jn9o0IDiUDg+g7j3ZPNA/lnzwnkccVz4Wg6CurEnHdHPU5XWqjAOWIBJ6/Zn7HFY7J2NBNiM+hR
 i9ZhunRUSnI9hyQPxnDZ1gCuhFGCsCjJdcwu6uYN4BoC5SwIPtQAt+TZpJObKyOVGgcI3yPn89w
 DCZI0JZaNxOzls5cAeG0D6tpo07/sNjMdAUWG5MjBC/B/OBIP4JB2txwT6LUdpN7daqRscXL0vh
 GRx4JU+jVCoj6dwXsne2jE68bdY/wPXWDPfGfI9/2AuXV2PVsEYLztKgm/fdZlSKBHnjQQfeN/R
 MS2VR2am/Q23Nkzc2XsvzJj34v/d6JjdwCaF14RLo/7MV3WeE4O0DPNHABd7pQvKyQMz7yygc25
 orrz73yigJ0qzcUMjug==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1002f1 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=kGaQliG76vO1HCYMjaAA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: PvJj2K6i3WBuB_HtWM8m4mGvz40Ju9lA
X-Proofpoint-ORIG-GUID: PvJj2K6i3WBuB_HtWM8m4mGvz40Ju9lA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX9t7O+p20xuIg
 6OdCx7MiWOUH8WvgEUqiXHBP8LShqWqA2N9/N9mchaETF0HKYwMBJtXD51PDfUj1naJa3kb6DZR
 vFG/DN3Jhe3rAIXiQjV8XoL6B8Tn3eg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

On 11/26/26 8:13 AM, Anvesh Jain P wrote:
> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
> processor and consists of two Zephyr subsystems:
> 
> +----------------------------------------------------------+
> |                         OOBMSS                           |
> |                                                          |
> |  +------------------------+  +------------------------+  |
> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
> |  | Primary processor      |  | Auxiliary processor    |  |
> |  | Primary image and DTB  |  | Secondary image and DTB|  |
> |  +------------------------+  +------------------------+  |
> +----------------------------------------------------------+

Sashiko has some lifetime concerns

Konrad
