Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041791;
	b=wzk/XCzJuK53GsKzfW/u9FaiD9IE5o1Ghh6Or9sbtGvA6GRTKcmRoUnT5fMJA7fCTfF1
	 3M8oqDzdtMkTr3ZfL4nbRSOiAt9DOu1EaElVkc9/ygS0qeXz8lXcp0sydeBIs6Pd/uZda
	 ND34M7x3WvGHCE28RYVrl14CXnTmGwV9XLgQpr9Z2M3v+rV41sivdcgoD0o1ic6T3KjFh
	 GLVhivdviy+9sao9fNgv+JSxNRkJHNth2f9Q/VbCoT/j6y5O3aKfIS8fR/Hh09YFbdXNO
	 XYDOesns5//ADrW/fqxbwBdSprJ8tBKuuHDu+ZiHe/3kq9fobZ3xzcFT1u4P7oU1p2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
	b=NYE6r4khrux8Gz5sMTYgXDxafmqqcDiM++1sbnoX472+vZY235xlmao8lPvqdYIXKBsl
	 VfcDJ+svJtZEwfqKIbZyusTBPkgA5ndgvu/FlRwPdV+3JDtpexHNGkreYnP82rDrRq/OS
	 xEc0FABMnDIlHTZY+GMMK0yngjlR6JcMIIze6sB474bheqnm4z9TU139yFHWV/VgLmiXY
	 yhK/1/DQ6Ywz8jBCwXDNsa2iY8bm6hJVXxAa4DDKVP+0kOE94nxRoxkotykHLSXnEfuan
	 Tn6/Y+YoW5EVV8xWZEUKmKHCkTIa4e0a0JiAWku4icvRacMRby3XHoZJDrr/AmHfQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEVIc+N6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTcirGW6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591B9606A689
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591B9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEVIc+N6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTcirGW6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4aPN3431560
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=; b=iEVIc+N6hPG4GjvB
	CR7grvdtSHje1JzptDFNPdPCOipo9oD5MXf5u5xFXyxzS8rBayAUFOwE4RT8t50F
	Y3quGShRODPPn6GebIpIovoSAxz6v4mEEvyGKZr8yQYlmAl9TarXl4U5t/MHD3VZ
	i3OW1d424f41dFzmhFDvJ4uzupOavt2jUd6vYoG0h4Dy81m3esaX1RqERLoOriNg
	J6QMzU/oFLA+xGUROTHxF1mKBWlJa+ulwh+qn6rg/L/5jv0Yd0py100kzr8X0ihP
	pRRPxb2RqnT2Zc0u4ABu7EtQXWGfwV54GUiMwgkPc+zTb/bkxdZp/QMPJQnFH6E8
	++TGtQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyga62-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:29:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b52b35b4e7so848917a91.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041790; x=1796646590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
        b=OTcirGW6ilfs37aJGrhluvB6fGShlZJIB1lXhOwG2gWpPBsUcOIAQqvOAbRZli7RZx
         qSPQKxRGtctwgXth3XpQrAgkxFj/BVHXMoxUaenGA1hsp2aM5BZ/Y+apJxVaKn/KMyxQ
         n4dbTGBTIYjv/yX8hIC7k1pUWh0mwZYqAmrjPdBWa75C0G60BCytDHao3FPpT6arxwC+
         UTQ9phIZwiP5lnfCKj8J8PvodiZqVf/4+kT848DvYSmjFRNCZod7ffb1Q9ECsCwbA3ZO
         OpJA1yyYBAYIqDe/X3tVyDwOojUkryzYtw6mQN5dpzKji+6UDkFX4E7wB+c9Sw1Tk7Iv
         ZQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041790; x=1796646590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
        b=PtWtko+0N6VyJFkdeIpXH3Q7Pd30UuLMogWu1Juj3YJsHKOEqvULyLCs7tKGSgqOfd
         eBMegtnMwRJ/OSJa1taEO+nksr6+dgOEKIStVUtjoSfXo5hAQ2lMP8gObdNv7ohQY6ol
         jWD5DMpHzKKwBysit1W9wim6WALwCL3Evr6BLJxbGh/Kbojn1OHSzTiRe/cZ1G+qMdKw
         XDR1puBCzxIA1fYPwDC5Cocpc6VeXR2WGj4+R8P4fUCthExurzPoTBuN11nh1H8NPYma
         uOR4uospXHu65MeU9zj6EMDt0evAg0S2z506089BEe4ShgzF+pNUAz4J9gWpVk1DMGvX
         lrpw==
X-Forwarded-Encrypted: i=1; AL+hErHPxJfhwMxApnzUi6IHkEOO8V77EXWur+qwVlG0U2QUH26wjE7i9/no5dXHyJaNVmj3sfIVZlRAHM2m@vger.kernel.org
X-Gm-Message-State: APuU4Z/TmJ4CeHgUyZGxR2LHoAKDFYHq48mwsty+90ybRcq8PG5xjLL3
	MwvDaK/+QpGqoeIWjb0766E90KH682GVN/zFKdYkgeVHDlCb4NpTnXtQI6dafJyx5lWjae1i38v
	3Zz7+p2fI8a/SDWV68tcPWx3SsrQWVjNBIpCiczwwZx+WSHr7RBi88jYJTuVtfRd8
X-Gm-Gg: AZFdTZez7sPO1pIjQ/Iaz1QtVJorBKpfeKOBxy6XSzNg8JYgGYpmTo6cAKmK5ysVynE
	9yAqiu0SlcbFMozyggFFd/xPFTeZsGRj8verEGuTsliGfkZ8nCJaevnfsc7xaE1ndA47bEDkls7
	0gwgbTS37lcnt7LGNOCGngvWB0TWD0BivDLqHa7KfDcZYRLOkU9X2fPn+OU04NQj5RPN0Y0kHvp
	KFuLXwq2rt63TUMWy0xIszIBq4LthtRmbJL/JEca2vUiNaNHR7+8cGuOV+2HTmWCMbYCtUO6J6A
	2DrxwFuOzlerrJnMIDRHpryHDGnys/7mUfm9RZbX2rnC7zRLvodaRrnGU1JG4EW4HSR0tab+eNQ
	TAPrI9zCo3EYDKzCWb9rsRi4NmknhhJNL/fp4qPejANn9c0TIVCSb8v71gc4sMZ4RlKth0JqUr8
	enWTQm
X-Received: by 2002:a17:90b:48c9:b0:3b5:4208:81f5 with SMTP id 98e67ed59e1d1-3b542088567mr15390720a91.3.1796041789829;
        Mon, 30 Nov 2026 04:29:49 -0800 (PST)
X-Received: by 2002:a17:90b:48c9:b0:3b5:4208:81f5 with SMTP id 98e67ed59e1d1-3b542088567mr15390688a91.3.1796041789350;
        Mon, 30 Nov 2026 04:29:49 -0800 (PST)
Received: from [10.217.216.194] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm53237682a91.13.2026.11.30.04.29.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:29:48 -0800 (PST)
Message-ID: <1fd73960-577d-4a79-9666-05175997237e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:59:40 +0530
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
Subject: Re: [PATCH v4 2/5] arm64: ras: Add Device Tree frontend
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ruidong Tian <tianruidong@linux.alibaba.com>,
        Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Peter Zijlstra <peterz@infradead.org>,
        James Morse <james.morse@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-edac@vger.kernel.org,
        Avaneesh Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
References: <20261118-aest-devicetree-support-v4-0-936587251e8f@oss.qualcomm.com>
 <20261118-aest-devicetree-support-v4-2-936587251e8f@oss.qualcomm.com>
 <20261118192543.GA261024-robh@kernel.org>
Content-Language: en-US
From: Umang Chheda <umang.chheda@oss.qualcomm.com>
In-Reply-To: <20261118192543.GA261024-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXxzFN6fAWnNby
 NNO0UQCxwDV3OCayZEnALYa+OjX7HgtrammQbMErNCWJYfzSqsE/u9E3I4nkHgqhJQMznDqxf5v
 TkxPGVRUQhgMhSYpSbYbPtFDE/63336i4BUe5fSzBit5HVhBHk1VOn5bM3UTCfS3jsfCgMDrGZy
 HgeZl1SyjMSIUfeEeuSwDmfFRtcddiBjGfs3gIbSg+I0Vno0b1HjhohDE4Jpzix4AVzuM2t1ypl
 hSFbejQ9RrsfWFPSLh+/lLYZUU7z9555dk+7quQ18QmbrsNwDiSMUGi+Pd+ODl5qiIxzKHz8cHL
 CEH8ZBei9RqlBGOgOkeYoLW2o9jd1k5ZGOxR9vVtBTY2IcnXGvOz/0WsxbLoLSCUps3QIZcnvVx
 QrKB/ZAJu/NzpF5t6g0VG8+crmiEk6ZQvqlx0SzQN///tYwFY9dz3rcYxuH03BgIzRbyGL3/UlI
 HBnym13RCYiIIDN42Yg==
X-Proofpoint-ORIG-GUID: UXaPOoAlPK3HfAXg3lzA4KFzhJVT-aD3
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d6c3e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-iMsp4SClMSE_NrrK3kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX421IbgbsAPxg
 +7Ow5b/lYhj1jT4vB9vOgI3M6osM6ENVlSqvWYPKvFbsPxQGSJlv8GIpzMB4THu9or1tpF2SONS
 YWT7KP4+saX9fthqI1xu0nJyi2LymGs=
X-Proofpoint-GUID: UXaPOoAlPK3HfAXg3lzA4KFzhJVT-aD3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

Hello Rob,

On 11/19/2026 12:55 AM, Rob Herring wrote:
> On Wed, Nov 18, 2026 at 12:48:21AM +0530, Umang Chheda wrote:
>> Add a Device Tree frontend for the ARM64 RAS driver, allowing it
>> to be used on platforms without ACPI firmware.
>>
>> The error sources defined in DT are registered as arm64_ras platform
>> devices at boot. The frontend produces the same software fwnode properties
>> as the ACPI path, so the core driver probes DT and ACPI nodes identically
>> without any firmware-specific knowledge.
>>
>> Signed-off-by: Umang Chheda <umang.chheda@oss.qualcomm.com>
> 
> [...]
> 
>> +	ret = platform_device_add(pdev);
>> +	if (ret)
>> +		goto err_put;
>> +
>> +	pr_debug("registered RAS node %pOF as arm64_ras.%d\n", np, pdev->id);
>> +	return 0;
>> +
>> +err_put:
>> +	platform_device_put(pdev);
>> +	return ret;
>> +}
>> +
>> +static int __init ras_of_init(void)
>> +{
>> +	const struct of_device_id *match;
>> +	struct device_node *np;
>> +	int index = 0, ret;
>> +
>> +	if (!acpi_disabled)
>> +		return 0;
>> +
>> +	for_each_matching_node_and_match(np, ras_of_match, &match) {
>> +		u8 node_type = *(const unsigned long *)match->data;
>> +
>> +		ret = ras_of_init_one_node(np, node_type, index++);
> 
> Why are you rolling your own platform device creation? The DT 
> infrastructure will create devices for you. And likely you are getting 2 
> devices for every node because you are not setting flags on the nodes to 
> prevent that. But setting the flag is not the right thing. Moving all 
> this code to driver probe is the right thing. That probably means some 
> refactoring have a common probe function that the DT and ACPI probe 
> functions can call (assuming there can't just be one common probe).

Thanks for the review. The intent was to reuse the existing ACPI flow,
but I agree this is not the right DT approach.

I'll rework this to use normal DT device population and refactor the
common initialization logic so it can be shared between the ACPI and DT
paths.
 

> 
> Rob

Thanks,
Umang

