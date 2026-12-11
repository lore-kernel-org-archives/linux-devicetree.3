Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977145;
	b=oSWrug1o/Gl6wESlTWhCCewdzKVpn/wDUhkEQigcL+aOPUuAQK3xSQkl2LJXUdMlLRmm
	 rrGH+Q6i8VGSAuG0TGQH3l8urUgQDZbHt95Y9Ui26shri5uRIQ78EBSrMz/16dKC3zN+D
	 dsGEct7q+EliqG+n1vV79AyQp2KYWB/GgHXd+R1+PQq4BuJNkJROSqOQd5WoBukbjv4h2
	 ZIT3bsLdNzA9dtcYT0rT1HYqgjzLUOvPzi0IwdeXZdt3o/qnsqjqGvTGAgSuUehAELuGk
	 KszeVReJOlC1cBFUh0Xm4sSiSI8TtRmwkHGXEg+KQrM/k0eSoBe1yo7HiymO/VEPiJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=;
	b=SylwkjAyLMTxraSb3jyaRH+eHsBU0dEOWWHHUoPiU1fehvvA1rS/4/WY0Kj/RKkwl1//
	 +uAav6ZShpN5doIVpKnLxUd1F3Qo4QPpJfooIgTsKhz4Qy0cT74brPJkAK0dmiqiutpa/
	 Idt4CTZ6u8A1o5wVdD81dkgjF21ojGmBmblZkXxfh6LEyk3dptyvaMOgLQZifhnKi0IQC
	 82gF1tW8eJyvIoOXhkAaGFTDQ9S/fxt+zBKSQzBVrdRSkD6a0SCtTsLAcvXwLPVqMuovM
	 TZRbJ7z3S2kvoF3uWQz+shJhazhAmGByDioBdIRXtaxfh2EMUZwbsJQ84sgSZ4G2dRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo+rrKYq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BxHvnCtD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42244606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42244606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo+rrKYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BxHvnCtD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uMVI368715
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=; b=Bo+rrKYqJd0umCXl
	FzKKMqA+G9LETNAMBS72+A1AVPPFrURZNVXnG9ZOPaU5bQA4pRY3DipgYyKsVcK2
	kOj3NCjF+9hugwoIojrHZ+UDuSF+1QZPX5tfFBPeU5g0MhAfsa9KqcXIQy6nqfU4
	w+pPDfyMXiVg8r6DmWk7neJrs+39UmCQ9k5c96rthHrwyX4Y7EQgjqwIDrhjJSTV
	yeP89OBHjoJX06I2eF9Joj2M1Mkvz8smc1kyMpntblP9guNVcaWDWHP0zwK8dS3a
	PoNlIYeYgd/DaDGcOjJE6f52VeysN4RtFqbGVWVZDoKSX/oL3mYsikVdRYTwsf1B
	nfddTw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9hpw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso548812b3a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977143; x=1797581943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=;
        b=BxHvnCtDMQ8xbX1QqXY3nKK2FbTQtVh/6LSzAJ8t3DA9EDLgBZPNtwvqd5b1kgx7DX
         dEaE7Oc7wgIY6Ts7K37jocv3YVZ83AYUJ/l9IeAm2eclCFlD3tlAZ9xLOKQnJCxmTSjo
         73eaDJlrMASfbu+DaZNxl3TM2BIX1iwVHTTvqOH2W6AP4LCEryxoqhdUeXVilZY5p2vr
         ijNKzqoeEJntBd1rJlseapqLOw1E9bWNj9nqaNbbk9FCZ3djq/t/HD9LoSP0ECLNXagc
         Xq9Y83rDFWsv6Q8tlmUpsxRkACde5LvDQ8iAlgQfOmqbI0X3TObogLJkEpvMG0ZE1hj7
         35FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977143; x=1797581943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gSdC8rf47Vg9xMqovgNBxNuyNdhLwvjGgseEm9ul5LM=;
        b=jUC/07XlxM1HMIzwclUEqD83YuU1kZmqBIBXKKhPagWIVu07qQmh4Dk4smCkx3ZD8G
         STfs2I/Jve940phBtKQnxEbT4FXx1W0RXs2N+xY/8MQsLQx4neiMZh/V0qV1h8EXyJcf
         n2yC2K8J82pDGPoEO+HMlouoO3QRSvMFWmbJ5/I52uN3Y9Np/O4W/cCYjMah9vb8g446
         I8mI3U3sCii9wDxMeNASEYas/mdLN7ruSTiwqB/ElqdgExD4HrnIidsqbVhfMZHTdMMW
         a5Ecu+qk4ZU+RHbVJD0QkW5O6wr4lQ2dZ8NqW7RvQs1jDTMr82zPcaS5uA5C82tmUZXL
         mzJQ==
X-Gm-Message-State: AB4q+uGMBrpKPvvfvvAf+Lnp00a/9Ul+8od+qY00mR4LHvDSi3h3aEgv
	J4O8T45WmyA+MKFgPnMzihD2n78hr4iDr4P12ziFBLpvEJc6qbGYtRRhJohkGzrm7PtPDEZ1Fld
	72ZoaX6hPopbE8PfkMHz4pMz0wK+OtVYBjeb+72yv2+rHh9v53p1TbpgOb8/4KIcOWBEO28AN
X-Gm-Gg: AZFdTZdYyJGPoxronkjMzhWbz5uy3P51vto3ow+tJFHnxnii9haZPGzIbDwQmd01BWA
	eAMfF2Sgh2gsOQqZ8Es4sC71Jo7j70eNGfutPOottOQA0LtdKYutjlgmYa895/Qh2If/f37DIHN
	hmDabZcuWmZwgiM3zpcoijloI0kacZ/MZO8LIp1LzvAzpumr3RtdxmK1Sk021p7lUPR46rnWpok
	yeQDv60IGWFmJTHbrl7HWd4WRUPCpVxpoqMmsMkeaO+Mpi4PwwLffQJATjFCoq6q62jm/zu1itb
	YYO1MZn6fnvp6vpDSdkDm7RgLe8lXHktp/WZNZ+xR68T91Q0gGibcsVXodkRZQ+nZL5hQDTG2HG
	QwH8UJDEpNfhy4y1Nd/tjDCd7Tr6rF2oUErLfh/11lItIpGAMXTuuFnoDiYgzNSOfeekjPTdPZM
	R/gfmccicFjSen9axqCaSDDQw3Dq313xVJEa4rkvd9QQ==
X-Received: by 2002:a05:6a00:302a:b0:8e3:5b2:6d68 with SMTP id d2e1a72fcca58-8e7c69fd366mr2589599b3a.13.1796977142755;
        Fri, 11 Dec 2026 00:19:02 -0800 (PST)
X-Received: by 2002:a05:6a00:302a:b0:8e3:5b2:6d68 with SMTP id d2e1a72fcca58-8e7c69fd366mr2589580b3a.13.1796977142225;
        Fri, 11 Dec 2026 00:19:02 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee534f47sm1202555b3a.6.2026.12.11.00.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:19:01 -0800 (PST)
Message-ID: <1a809e0e-97f3-403a-9b7b-e7fa825ee768@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:16:24 +0800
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
Subject: Re: [PATCH v20 5/8] qcom-tgu: Add TGU decode support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-6-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260680@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260680@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX/GILibemaBDw
 ZgzXqiD0soS8ASW7L/KFOLZ6jXdfKgQ8NPkidgIRHHyUmXYojHPdtCnuUqy7Khft2KF/nrJAOyD
 +NAEmQKHpEidu3a58Ni/Orxt9yEKrpM=
X-Proofpoint-GUID: V1xaorVtWzKozNUNbi_ifUbnRBofGbzf
X-Proofpoint-ORIG-GUID: V1xaorVtWzKozNUNbi_ifUbnRBofGbzf
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bb1f7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VpU9EmemRY2M6mJRUFUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX7kY1n/hmdl2q
 Pz8TYmFj3Ywxw9KtOMiFKrusXXvw34Ka5sRwb/DFvMwm/vaSqmRzFJyP01+8jtaL4YEZVQ3wIXB
 czjBxMNvWFFvDlSqylLpgLpWL+HhmGZiK1oXuU5LdA14DsCKhvKrxgSB59wxzb+OwiX1EU0+Ewf
 U4s9zragZvrcPxFklthyFapJl7nJ6hVHYb8TF9BM4mqSJZ3VjTXu+/PLZn4sGAxszzuk5C6mG/c
 IQCvISIipw5ycweEiEfpp1piRz5wcQsLhegUSkji6R41Q6+IcFXy6itk4KLhV5fU0D0hAwdjBN9
 sN7NuRnyOplJjcTgqo/8ZumwcNN/yaztbbMLW+w1eh3WxyHMFvGvoCyu2Ji/pTUC9DNCq8eihI7
 EzEjqWayQL931+dfeNjfrs23xYafxDj2heUHOfLVDDPLpzAVC6CIvqPRUVOm66Qg0UhAhU7XCnn
 edZZzXjDL9cKp98AsYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] qcom-tgu: silent 64-to-32-bit truncation in
>    tgu_dataset_store()
> - [Low] qcom-tgu: PM refcount leak on sysfs_create_groups() failure in
>    tgu_probe()
> --
>
> commit b8eb4c10ce82e0f758d21d00e973a8f4fc88b2cd
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add TGU decode support
>
> This commit adds support for TGU condition decode registers, exposing
> step[0:7]_condition_decode/reg[0:3] sysfs attributes and programming them
> when enabling the TGU.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index c3cfd0e1e009c..99bef7f94026d 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -73,12 +103,30 @@ static ssize_t tgu_dataset_store(struct device *dev,
>>   
>>   	guard(mutex)(&tgu_drvdata->lock);
>>   	index = calculate_array_location(tgu_drvdata, tgu_attr->step_index,
>> -					 tgu_attr->priority,
>> +					 tgu_attr->operation_index,
>>   					 tgu_attr->reg_num);
>>   
>> -	tgu_drvdata->priority[index] = val;
>> +	if (index == -EINVAL)
>> +		return index;
>> +
>> +	switch (tgu_attr->operation_index) {
>> +	case TGU_PRIORITY0:
>> +	case TGU_PRIORITY1:
>> +	case TGU_PRIORITY2:
>> +	case TGU_PRIORITY3:
>> +		tgu_drvdata->priority[index] = val;
>> +		ret = size;
>> +		break;
>> +	case TGU_CONDITION_DECODE:
>> +		tgu_drvdata->condition_decode[index] = val;
>> +		ret = size;
>> +		break;
>> +	default:
>> +		ret = -EINVAL;
>> +		break;
>> +	}
>>   
>> -	return size;
>> +	return ret;
>>   }
> [Severity: Medium]
> Can tgu_dataset_store() silently truncate values larger than U32_MAX on
> 64-bit kernels?
>
> tgu_dataset_store() parses input into an unsigned long with kstrtoul() and
> stores it in 32-bit unsigned int arrays.  On 64-bit builds, writing a value
> above U32_MAX (such as 0x100000000) silently drops the upper 32 bits,
> succeeds instead of returning -ERANGE, and programs the truncated value.
>
> Using kstrtou32() or kstrtouint() would reject out-of-range values
> consistently on 32-bit and 64-bit kernels.
Same as 4/8.
>
> [ ... ]
>
>> @@ -341,6 +471,18 @@ static int tgu_probe(struct amba_device *adev, const struct amba_id *id)
>>   
>>   	tgu_set_dev_caps(drvdata);
>>   
>> +	/* Initialize all condition decode registers to NOT */
>> +	for (step = 0; step < drvdata->num_step; step++) {
>> +		for (reg = 0; reg < drvdata->num_condition_decode; reg++) {
>> +			index = calculate_array_location(drvdata, step,
>> +							  TGU_CONDITION_DECODE, reg);
>> +			if (index == -EINVAL)
>> +				return index;
>> +
>> +			drvdata->condition_decode[index] = TGU_CONDITION_DECODE_NOT;
>> +		}
>> +	}
>> +
>>   	drvdata->enabled = false;
>>   
>>   	ret = sysfs_create_groups(&dev->kobj, tgu_attr_groups);
> [Severity: Low]
> Does tgu_probe() leak a PM runtime reference and leave TGU_CONTROL enabled
> if sysfs_create_groups() fails after a concurrent enable?
>
> tgu_attr_groups lists tgu_common_grp (containing enable) first, before the
> priority and condition_decode groups.  Because amba_device_add() has already
> registered the device, enable is writable as soon as tgu_common_grp is
> created:
>
> CPU0                                CPU1
> tgu_probe()
>    sysfs_create_groups()
>      creates tgu_common_grp
>      creating later groups...
>                                      tgu_enable_store("1")
>                                        pm_runtime_resume_and_get(dev)
>                                        tgu_enable()
>                                          writel(1, TGU_CONTROL)
>                                          drvdata->enabled = true
>      group creation fails (-ENOMEM)
>      removes earlier groups
>    return ret                        <-- TGU enabled, PM refcount leaked
> amba_probe()
>    pm_runtime_put_noidle(dev)        (only drops amba_probe's own ref)
>    amba_put_disable_pclk()
>
> On failure, tgu_probe() returns immediately without checking
> drvdata->enabled, disabling the hardware, or calling pm_runtime_put_sync(),
> leaving dev->power.usage_count leaked on the persistent AMBA device and
> preventing runtime suspend if re-probed.
>
> Unwinding drvdata->enabled under drvdata->lock when sysfs_create_groups()
> fails, as tgu_remove() does, would avoid the leak.
Ack, will update.
>
