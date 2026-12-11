Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977165;
	b=0t580SYYvZje4mxrarx/e2mwzZiRPpfL88zbj21ahLMB8w11AUYoZSPZV10NJSIlO64a
	 eYb3xSQmeSqzPaAJo14inMSIbcVGB1AzfBRMXMoBLVjvYQaM62+19848/o1Cqeb/3C9hj
	 hTVw2gm8YGCGhmstGh2aixzE3XZ70lvTlUMTgnLMEUB4z8efwtc7WcycPUl2UvTgFyM2B
	 3YrgU0bcW/wMdJLplZ+mXMGAfpUziAI2qU88LIIGp3gCk30bX/bCy/T6RytKgc6QZ3Y5e
	 Mntp2w4sZge+Jmd220J7ee+kgRos5gdkQ1dis0m+MEFfrX9/uM3n3AfBtXCrf4wUeBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977165;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=;
	b=RscXYEimUDe2Y74XbAM9WbyhzZ4fGOpyLIlsAwEtgVAragHFowEHDB+uS/Vd1gn5zg3g
	 R2+Af5vR9ZbLlfaeLEToEk1VE7MnsfmbdchlZSzib9+jgkJqcjaEANRK5OO+N67+Jzpc0
	 V4Ek0UvIysd9rwNfHDLjbkuOTUcE4edalaPaPz/or7wln4bfdt/yKhYO4TlH87FjlDuLQ
	 hwf1GQERBJbK6NERPct9T5PY7XKIHCmdM6FTPaQenA/eHN3KKHp35TtlHkDwH66dJTMDu
	 M+GCW7LuHnGmLI7uYj1zbuTo8v1wmKvFS6q4EA5kRwm4pRysvIwgKKnUkW70VOEDblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIMXAg5j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bw9KbhrH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44770606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44770606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIMXAg5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bw9KbhrH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u2or2870304
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=; b=jIMXAg5joKnu3jqo
	d18XM9gF8gu1mrIWuHiP/45tW2VnPgnbJxqIGpFp379ksgMR/OgvEDAQ9YYUXSFF
	4kcbRTohnF5z43jBcGdd1BxkkX+AYbJ7VLz0XQDCgzFNb8lkok3q1J5Ua7JdZiJW
	gihR8v4imI6FbB41QgbHVfycw/5+fO89KTzAOl9O11xE7wO8k+CGfAfsWIiNUEFv
	NlnLfnCzKKYmpMdKsHtFD8nA5T4873UqOv6sKCFEJ7xmkXAivYWqwmzdyCKVxMVg
	QF3rAQWIK/w7FiZ/d1r7e1bnc9hXAZ/8/aBrpTbiznrr7LuCqOVzRVLd3nhv4k3w
	uYbLDw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9mt3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:24 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso986051b3a.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977164; x=1797581964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=;
        b=Bw9KbhrHotEsf2WQbttjrKof18lkC2wr6naW+yuBMbkCnLG6PiCnP3acQaiouLBAWl
         UYEG4JuaSKULZLf6XahHlEIDBV/bqb1D4/gxcOiObeH1z7lTz4FWmxfz58NxFti+vS9W
         IKAQOBX3pDs4YC5sZk+S8WB03HFkGwZopPQ67VIwzqwBYzTCqx5g3G2sczwEHNjFj2Es
         DV++a0ubiN1ZTuilicS2wNqRw2dp6VTOi7P57skvgHss9xbKk+fh4vmFWCDnjt0cO3eq
         dFelnEd9koNVf/SX1WagJ//zxkWIO+a7T9YY9+e8TW1Fx2KO+f8drT5t7dbb/PUyNSK+
         gxmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977164; x=1797581964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tFOE0dOtsyCNvs50yWHmC9xIxAmpJNQ6lrvAHvUt6U=;
        b=bejzGMD6DhHwaMZv7w17m+PJUZxQTzD50LzMlKwkzAkG4DbR3gxme9snq+4dQBuhu9
         g2fMbGxGIU5Q20Mh9rSu1XOpTQoG2x1wXDC6emwHixmSWOOTy4q/3POkYyKCbFi61MKy
         kxThO+CQiIWzQuke096tkZFx9WNv4k7Vy3SYSRWU2brEnaA6pq2hGBUMmvwnER4gMDii
         J49NKFJAU+jFIyuxR3hg0tGVN+o9AW60JZHwgFhX/2HQ8aQgmBJF1c3LysUH72yWJz3r
         awrmzxLbDvydrQiR/b6WtkEs15MdLTeHbVyDGprotCRhcUPH0a4b7zxEJjmqMvkDs6Xx
         wSxA==
X-Gm-Message-State: AB4q+uGfPgSphDw+JWsNPWZBKfURACyxSNjMxqM1Rprey0mR4uR44uPS
	vYDamrespB2vHeG275mV6GOdmtbZcAKV5v0g1gCikKw/jzQFPTyFMSxuYU+j8d63wdv14LRGy3a
	u5dZTS6z5mZwHXejK8AKbSLaMz+iUJRyDjyJUYZXJfBQTdlX3bumQEjN95byMBoZe
X-Gm-Gg: AZFdTZfHfDs6MQNghKJABthhBFZII1ptn3mpRiHj6TZqroM+XFxcm6i4LBXhi2m64fZ
	H1mh4suN7MbaZLJLC+gM0H0qVqC7BJcRGHSVd5D5jpRscddVBXGLz4olLtHXuJX7z4hpZaQ7daV
	FRzmITXnomKKrqj5Anp7iLZTtN/ZkAIWxXjVdcIZwqpLd91UmyNFxHZu4HZ083i3XLMKtul7iLe
	bioxnGpNPrIoKrokZV09tdhZkuaR0VFjdx5GuttuCdJzuVsnJbSQvvTuBpXPnW498TuQW8ZyITD
	Brij9UreT66eYyMvXUUt+BjcPaq0bE1UacOzgDZushDtNNzASaAqVw23OMQBvbW/dYTYuMHuv2V
	f53MBDEyNdyFpdh4Z1mJtO24CTFfjDCBDIrUsoQ6yyAt5GP3AAMcJBtahs8VYQ/OgGgA89CO0uI
	Xcw+egCMoGog8ysUl81sVJjF91akegySkHDkw0aqoYPQ==
X-Received: by 2002:a05:6a00:a90b:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8e7c469c298mr2358224b3a.8.1796977163783;
        Fri, 11 Dec 2026 00:19:23 -0800 (PST)
X-Received: by 2002:a05:6a00:a90b:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8e7c469c298mr2358208b3a.8.1796977163338;
        Fri, 11 Dec 2026 00:19:23 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1144591b3a.10.2026.12.11.00.19.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:19:23 -0800 (PST)
Message-ID: <752e0ee1-881b-4133-9073-42ae79043a0e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:18:25 +0800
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
Subject: Re: [PATCH v20 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-8-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260682@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260682@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dIA9ED0Po64eg76mvW9ztYhu_QvZrZU5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX6AW0XOrTED3m
 HtujylZEZ6ltiZ2jEKD9nzhar/3nn69fl7CX8rURbZAvrQhcCAockd66wrzqdHb3liGPYCHiIF8
 r/QUEyyqH6L0NSwAtn4dB5TNkdfWjxc8eJ52IrBVK2BL3Tw55oOTZ1WjXVjPkLbMvxesX39ib2A
 71K8xVdclNAwDSl7UGA6XTvVoK8tFCFQ34LOc0iBVhmpD1LLik7LP03j8QShIzdLVUKOpM5JJAZ
 xdRHjyP0nzeRkBX6jmYgOLiV0SdKWesJreymQXXA4V0za+EFJIX7O12J71UkNpgmGAX7VKknvj2
 Wa790dbYgolFyVRyGIQUDTgY3t+vqqDF9DFHAlYIZnwH/wnVGcMVm30NIT2WsqPBB3eg4f/kQdV
 sWI1bL0uc7WhAu1HX2aa5QWtJ4lw9Q84lWTS48e0m2EMKz3Pnwbfza9IjylTdqOPcWejbQZIbQd
 Xh+MhS1dh3l16dkubiQ==
X-Proofpoint-GUID: dIA9ED0Po64eg76mvW9ztYhu_QvZrZU5
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bb20c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIXfx2tL4FwGucmeWb8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX/TopLmzOFRwa
 sNavZiao0wIxUncReC2HweTguA+9aWRDVA6bSPws+HbM+2Rw3fCRheeHNNUA40UVOtGNyXhcbJs
 0WKi/89AUvrGBKoaoMOfkYnTwlFWc6o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] qcom-tgu: tgu_dataset_store() silently truncates 64-bit input
>    to 32-bit
> - [Low] qcom-tgu: tgu_set_dev_caps() collapses DEVID2 timer/counter
>    fields into counts
> --
>
> commit f15be7011caa3a1c6c24334e487c8befcaf34a39
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add timer/counter functionality for TGU
>
> This commit adds per-step timer and counter support to the Qualcomm TGU
> driver, including DEVID2 capability discovery, sysfs attributes, register
> flushing on enable, and ABI documentation.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index 373b7d8865a2a..6ec8373762bf6 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device *dev,
>>   		tgu_drvdata->condition_select[index] = val;
>>   		ret = size;
>>   		break;
>> +	case TGU_TIMER:
>> +		tgu_drvdata->timer[index] = val;
>> +		ret = size;
>> +		break;
>> +	case TGU_COUNTER:
>> +		tgu_drvdata->counter[index] = val;
>> +		ret = size;
>> +		break;
> [Severity: Medium]
> Can writing a value larger than U32_MAX to timer[] or counter[] silently
> truncate it on 64-bit systems?
>
> tgu_dataset_store() parses buf into an unsigned long with kstrtoul(), so
> a value like 0x100000000 succeeds while dropping its upper 32 bits when
> stored in the 32-bit shadow arrays.  Parsing into a u32 with kstrtou32()
> would reject out-of-range input with -ERANGE.
Same as 4/8.
>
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
> Does collapsing the per-slot DEVID2 fields into num_timer and num_counter
> mishandle sparse hardware configurations?
>
> If CORESIGHT_DEVID2 reports TIMER0 as 0 and TIMER1 as non-zero, num_timer
> becomes 1.  tgu_node_visible() then exposes reg0 and hides reg1, and
> tgu_write_all_hw_regs() writes TIMER_OFFSET(step, 0) instead of the
> implemented slot 1 (and likewise for counters).
>
> Tracking implemented slots with a bitmask or per-slot flags would keep
> each slot mapped to its hardware register.
There is no hardware configuration where TIMER1/COUNTER1 is present 
without TIMER0/COUNTER0, so this comment does not apply.

>
