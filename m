Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978682;
	b=WkbbtQI9mW1arRkuHrikDoVlEsytcfzaVGklp/xVZSU53c2FUT+S1hWap08saboxkDOs
	 FEqM+NSv0EqElbHl/XBlILhBeOeZvvr7/rYplPDxhgNB4KlT3YhB3Xf0BP4SZxHeAmA7b
	 ENex+iL/3MvMs+6MrwZsy99jz8FyKTNRV7jepajapnubpSt8XBjA5F8QQcvyfsZ90J6i5
	 dvdPFptBN35wd7oEi3rJVz1BBVdSdfmH8SsLlafW7eu8vXxREw0L/+xwZWMtxYngmYfyU
	 Zom8WPbGEjsUxlf65BP8+FbHASs/lDaUoMeaQDofXwseGlg3hu4vljIxc9p+tuFGDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=;
	b=H2ZocBDqsqqiH4ciibhk0DJZV3/XL+2Qr6Iu9IABoNsqjxGPghmoIG+h+nMwGvC2uzed
	 FWCtVYVHhaeyXXSYMAOUXD/igNjBrIDzZk8/ITQAWlO/ZptPB6lLCPe5n4QRfDK2t26Ht
	 hl/2+xYUpEnRN3wbleqI+s95C6nZd11cury4Qz1qcjoXakSH5VPUiLADtSUaHDgmvVqCV
	 f99+dRpu0TtULXqdpPpNzmC7yhpMGpAcSED5fhdP64dLBUXTDp9xiDZdc1/hvLtKbClCW
	 vfQTDtzWs9jRM+kT2aYMWovHrFSjLX2u+isw+QZCEiMg0ozBzuqOcWHusfWCK3b6iYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLfAu1pM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J7dS5qvb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C69C606A689
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C69C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLfAu1pM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J7dS5qvb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ubGi1486850
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=; b=cLfAu1pMjmZQFKqN
	D8KLjJwT7Y3YFcORqS/W9Gi31z6/MMrVCp6MoUpG4e4M3B7w+cmNu4e4a+IKKKhS
	yKMl1FYVoyJKChP4y3RuJ89IiGFIJ6gexv6zq+shq7KitAcZBTYWNqS0sa8n0Cld
	WVtjZj/NMQRZeukw73f2h+0wDKT9XnZLZPvBXmDJkJPGazohwCh7N/kuXp8GraQg
	SGdIslWFhaR2sXve06PAKaJ2KR+3swiB92wbVdR/dsfPSZ2wWjLgx/s6bGzyseCF
	qsrW/SCxnQwFAdnyPCJ4EPHRtHrd9ug3vkUnSiXMwGvqdL/zXuNnQOaCmMj9MoVd
	dKZy4w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1th4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:44:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso460640b3a.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978678; x=1797583478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=;
        b=J7dS5qvbMRM9NKmboilrj04U7A252WWpCc9gGOkUMOHRxggf7E6iSftTNHwgK13Knw
         FefjGFE6nNgQheye9tE99dWTH6j55dx/g2PRirScH+JFXhjYORawK54n9KWgtI+4ikkZ
         D4w+Eoi8g8o2FGpTgUK5mt2KeLLgykT4s8OjfvYBVpazpl+S0dEurk9hrL7Kv1ntk07x
         wph5jjgVYPcq0ws2j3emXrOpkqVwWUbw+e69vOv4HEUwdvSzrJIc49eiou/fA18qCMtS
         Pn+LKR6QPaBZxqummUnh1ZIvY6TSm0DxKvyrGcJarcyuVd931Vw33J/H/8Tl2odLlWFY
         /9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978678; x=1797583478;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdr9+0TVkoIyq5AUpWJRILBrF+gVzOy7HN91wbDjAM0=;
        b=RBeLf1hKV97te0TZijrVI+giNkfJ1YswSviLC85oNIIP7SS/n6bDjQmDdQDIRbx9Is
         f7OhiZZnEOorgzfwYWBkGcSubhjboR5AYb5OBhCpw8xinktGBHWwR/fKGfhKtt2dWZMa
         jQTZWpRG3JTCf16icFjCLmJHEQ61PVOVabM0tTiL5pwzAvdV6ftboi1hfKUXulYbjTXK
         QIpk7BtdGCasHUwbRhxXPOKqHTJ1Rucs0HNGVeZyjXx8ugsYW89Q6xg8fwUsPeCkP3Ey
         wT0DXAlWxgPFbOjbucGPHVhKQQu93c5+RmbnOb98A+CcxIDL1zAjRtWdDaq7pXmG0jzA
         0mCg==
X-Gm-Message-State: AB4q+uEZLxKW7W8A471v4LNzLjwZx0th8C2Vlkugq2YRM/ceuWy2l2uK
	qRB/ERjMq4xx3fH4PbKs9sY1THhMpo2OByQhHmvhWWw+Hhtl/ptyOhs3ld+abFZgqEG3a0Ofy+d
	tnjQHhbIelQRAPvvz/lZ/jE9CgLSXgxENhCFebB6eOul1HQesgvZiWkb9bF0iOKKzJ/1WL+CrFn
	o=
X-Gm-Gg: AZFdTZcyRCNdK6mt1nPAJJqeoVWlk382vy345P3QATBih6jVLOhLdIc8kuVdL3Itm2G
	QguXw7pjDNNDzRNPqizm1PJFlhM+7p/qsVrWN9cpUj+gXhML3LtLaCN4zLerRkpSUjgIVr/UJnJ
	pLcleFzHIN7Fg6keMHbtZearsRimRRDOZq6z2sVldq6a9wSD6n9EheVUDcT2mgIz2CH+73W+5H4
	J599FUv3vDDOt6TiH53GgvUHfbsCtlVIIm9wnc1TozK0I8MbWnwZHWDYUZcikt+mBHOxa0zVIKq
	LYUZcopjaivE3NRQvrTcgj2rObSS4kquNzgaUiecFUKui1rYi2oVy06QWP7/HWmXNTLnuAochl4
	GNCLawNHh1fZiwlk+7ub+/76/ckmii5RZY0KAPPks0HeHXTTsAea0ueih9XzeqCapyLTtg7I6p9
	LgxkBurFWEIvHAYkCZ+BhZbwNyZBEETy7EEpCtz6TXNQ==
X-Received: by 2002:a17:90b:35d2:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b8ba86f7ccmr1342222a91.60.1796978678242;
        Fri, 11 Dec 2026 00:44:38 -0800 (PST)
X-Received: by 2002:a17:90b:35d2:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b8ba86f7ccmr1342210a91.60.1796978677694;
        Fri, 11 Dec 2026 00:44:37 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm2489386a91.8.2026.12.11.00.44.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:44:37 -0800 (PST)
Message-ID: <540532c2-98e6-4c2c-ae36-ef7ea85d1941@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:44:31 +0800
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
Subject: Re: [PATCH v21 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211082115.3718471-1-songwei.chai@oss.qualcomm.com>
 <20261211082115.3718471-8-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-262889@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-262889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX5LPBAjc/qvRE
 rdsyiUw0O4JZ/brWN7DPAvPF7XwKdMaM0TVcd7OUk6qV5JRDReqqOh5mTR4H+S33CjJFcwiRN5m
 fPXV/kuqLykTCGFJroxBKgz25kwa22vFvLeQTI90fn88BjmPlhWiNHuxNY3MXlk4B9lRz+2IDxm
 V4bJ0FFC/cFUX5S3rAu79wFLfEtFqYvi0xPASl9Dh1Xtn36EfSH+WXvjFPAyR4BgkNyIkznwm5V
 db/2UN0ock2MqY/WRdbmOGZu/MjYWmJ9Za9CpBA52UQZ3AyAiIzRuF6P6Qe7JpwzNeFrCz3UXn/
 Vc0+86e0tJ9BEL3f8KqmXYiFXet9QlbKeyh/fxpzcGUUm2Qe1bwfIKOxkfTff/k+Rp7ezJP8jui
 IrOFBeF+46S6nF4wY9zcwOWgmlsYTZZGRdhplh5aoX5qLzd4oEhO2yduY3LtVYXYO9bNeJXUhRy
 YXI6+AtvIFjCSxmpT0A==
X-Proofpoint-GUID: q6i4VsjNnM7FVAX1nx1w7sjR2bVOASTZ
X-Proofpoint-ORIG-GUID: q6i4VsjNnM7FVAX1nx1w7sjR2bVOASTZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfXzUiB/TYKf/dM
 MamR6bxGIZ/BVR9a8dplMV/lhH5GIo/nh2k4eqOtUFI8gJv1m8Y8cJJBGNWpQ9irifCJjsFxxL4
 5nnJ7CmVruGqpAMu9S/256yQldSjfWk=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bb7f7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIXfx2tL4FwGucmeWb8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034


On 12/11/2026 4:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] qcom-tgu: tgu_set_dev_caps() collapses DEVID2 timer/counter
>    fields into counts
> --
>
> commit ed4a6a91467710f7f8fed592909bb3a8b8a2dcb3
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add timer/counter functionality for TGU
>
> This commit adds per-step timer and counter sysfs attributes and register
> programming to the Qualcomm TGU driver, discovering the number of available
> timers and counters from CORESIGHT_DEVID2.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index 520d1fd3f26a8..a0896fa338e3d 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>>   		num_condition_select = TGU_MAX_CONDITION_SELECT;
>>   	}
>>   	drvdata->num_condition_select = num_condition_select;
>> +
>> +	devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
>> +
>> +	if (TGU_DEVID2_TIMER0(devid2))
>> +		num_timers++;
>> +	if (TGU_DEVID2_TIMER1(devid2))
>> +		num_timers++;
>> +
>> +	if (TGU_DEVID2_COUNTER0(devid2))
>> +		num_counters++;
>> +	if (TGU_DEVID2_COUNTER1(devid2))
>> +		num_counters++;
>> +
>> +	drvdata->num_timer = num_timers;
>> +	drvdata->num_counter = num_counters;
>>   }
> [Severity: Low]
> Can collapsing the per-slot DEVID2 fields into num_timer and num_counter
> program the wrong register when only timer 1 or counter 1 is present?
>
> If CORESIGHT_DEVID2 has TGU_DEVID2_TIMER0 == 0 and TGU_DEVID2_TIMER1 != 0,
> drvdata->num_timer becomes 1 and the slot index is lost. tgu_node_visible()
> then exposes reg0 instead of reg1, and tgu_write_all_hw_regs() writes
> TIMER_OFFSET(step, 0) while leaving TIMER_OFFSET(step, 1) unprogrammed.
>
> Tracking implemented slots with a bitmask, or explicitly enforcing dense
> slot numbering if hardware guarantees it, would avoid silently misrouting
> sparse configurations.


Clarification: There is no hardware configuration where TIMER1/COUNTER1 
is present without TIMER0/COUNTER0, so this comment does not apply.


>
