Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977155;
	b=kZzcNFXIIDfziRFRtB+SQAl+IpQXifUO3US0qG8cIVimA1VX4HgI6emVzPuycD1fxwrx
	 qksiqYvGFzXdjP7Tcg9sUc9hVPIr9GUvPl2+RW341A0mpytl38PMUKV6U9M+CY2/OmDhe
	 Y3coLiPUITBv6CTWRU5/7DRPuGloq4TmbThjnSe8r76M+H/FO9r3IOkv8INOx4XVkPLuQ
	 N3iPO2ns+Zjz8UNqrtDuVHuM7gKoSJ+FUQwI1mLKUWhEconsR12xvhZgwjux+Rf/OpjHE
	 u7+4x/A/8Owam4Jp3k41ZRVKjBPWicYORPiRM9G3TxQh2jC5Su5Z8zYWnGZ5Grbd9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=;
	b=MxV08faBMhC7E0gkuJqVC5EdyuYkNy5XQbIhoGxfR0gg7GiBp+isKvcp4J8dklwa1xNi
	 PcTyGtAl4bQQAyc1IFVwtgfOk6hA3Urr0E9I2mPp29eJnqZfiVbCh3a2e0udFbtNrwOuk
	 lBZE+zLONqc5eM4MmxueICTxWEHZ2cyQmuMOwQ7pOsHOpaA9yRJyymS4NAJFcBaTL51A1
	 vYl0HGhqrEda3aviv7UX3qUMHOHbhP1oayZDAeSL3JS0rnqcYLEShrwWMogIBH05a4xbb
	 JvNu2u2huf/4iC7k5T9rpB+X5s2PaLEHOaISsiI61kqYHsZBc6FRij9amZAi0kZsrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMCn1eby;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hm4znZfD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A89606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMCn1eby;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hm4znZfD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uhtV2576934
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=; b=lMCn1ebycs4X8VKt
	4p3DgUkcleb6kQXG8dsMIOmceLZPWwCDIVrpvjqzHM7KkKU/7T7EbKksw8Yne8LR
	aXrDZAvB6MuUJnss/+u3NpDog6agZjbsx49dyq4x5xAWWTKiY+52+h3WRciLPRae
	fDe5+WEzLdwAcNV9jK3X0SQVsZkZN12RCdZWxqZeMa7K18GoxRV7/dpd3YPD8sBR
	jHRrF5moxrjIb2uOXCDDY3blJl4drSPkwrG8KYxCZ9F1SdeBAcLp4f/UI/GEUsOx
	jsgvrotD525+W/Ja8TKZJt2+AsybSvgD0USFYhhftz/x9uMG6Np78DLkRcX3mhEF
	mrrOOg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htj4f2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so946859a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977141; x=1797581941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=;
        b=Hm4znZfDMxjJSNpjfMrjoa8HmoaDekM13l178vukQGvNNbcIphrrCpBTG/9kusvFA/
         a6qlXlQ9psAbJcTs5MbrHrIHqvApF+yp7ry3wV0UsKg5T05pTCQSG61FISIEpJe0KSd4
         QpSk+JHgY3YW+vXGs9GAHucxv2hpvypSf2uYn4FQBEUZ9+Qvc7D6dOmYNLchhTiryMC0
         j8XkdRaMFmNi79dUE1fH9dnqq5wjRhmb7YE0tNIQMYfeirJ543malF032xodvuiXFmRV
         QWIpuc3BrXgtTDYIMhAn8o/U6A9OMKVgrjKlrJc9dKyo4ss/0tIVvcEc3/XRR2BDRuUK
         oaGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977141; x=1797581941;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jIalOmb/ohVuMNmJw0J39j87bdEkhLcICbo+ahAUIw=;
        b=G8Z0Sbbj+Av5By+AB2FNsifxv5FfiVZQo8W7wIJoPhlUXJ0Xit0wlByhtkeX3HSbXb
         AyUBNUZ8kimSKr6tx2eijOqjE+qItTa0Ze8loRXXbY6PoEjN+0xIu1rqh0AX85JY9F4r
         U+gTezK4A5NhxaRPc9eKUL/c3RWJxPmkn3vbL1+gqhY9HrSxprfpUvB9HBOl6rmPvbf/
         fPZFZx644yC3CCDf0I/HBVsTOlDxji7mbndiyOSFfxQ39/RwzrTs+1Gx7deb6z0zimgp
         8Nh82pSzZEI4cpgPrnCKdEVwmjw7yo0cuVsxl2/VkGRu2IlqrtMbLvj2hMpWNNttRG7n
         Doqg==
X-Gm-Message-State: AB4q+uEzKssP2Z+0g6iA17jUs5HMo6toRCsmMURtiYoAhPyCB3FOCxBi
	7MqTpzPR+bybEFn3I+8nP9p0JYM+a90VnfHRTjwwBhLIKgRu+QxANAt4dEoukh2hh+ohVcRUHoS
	Z2m4GYzHa4KInHe3xY+UdRUvvFOTOaxvKVlwIW0EbBgc9adRklKkY1LIaAMdjxGrE
X-Gm-Gg: AZFdTZen9e0mb5lW/4wxuFOdcry7zkUorurpFVBUtx1E5NnkaGPNeWO3ihmpwR9ogun
	3RbM+lgaxa2dsE2QEn851viI0GlmDykBLKOQ8YTx+yPsXerAEGHo6tVQePDeR4bk3ziCsZZhVcT
	ILDMgjmhqfFn4QuPySw7CgW3B26+PBt0rVoVSTKMf4HWXarJcVF5AD7ZuadiYmk4eFy+CHRF5lo
	WAg77d3VVSkoTRAxlT0eFvKjHWTFHqbvAtmU2zdQxNj+qwobCYxPTjk/3Du/jcMXWSDbOLuSc3C
	lHFPZi38/rlmps8Z5J4wsAUWlDVWFXqvBMZyK+sR7yz5RLWflp5spHybbKNf2wIRsggt0ssa47q
	J0IngmqyDDzartbTQ0wi3hJluitsrKahRBDgvNQBP1gswdpjMv2ZB+jshDfcAIWHuZx8eSdYaKr
	ZWOB29GFbUiOQH1lZwrgqxUgHxDbavd2n049VKuIvO1g==
X-Received: by 2002:a17:90b:53c3:b0:3b5:35eb:5ea7 with SMTP id 98e67ed59e1d1-3b8ba6bcbe3mr1509861a91.33.1796977140544;
        Fri, 11 Dec 2026 00:19:00 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:35eb:5ea7 with SMTP id 98e67ed59e1d1-3b8ba6bcbe3mr1509830a91.33.1796977139841;
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee534f47sm1202555b3a.6.2026.12.11.00.18.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Message-ID: <87231a1a-1290-48f6-a817-6047ef0a2e3b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:15:38 +0800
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
Subject: Re: [PATCH v20 4/8] qcom-tgu: Add signal priority support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-5-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260685@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260685@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX+OQEwb7tVQp1
 HcE5FNrF2ri1pOsWrqKnhGFECgHcC6Gwqjda8e8/O6wzuarY8hqbC7MxUolXuUhADAA9lFR6emM
 s7HcgNqtfC3he0V5hZlJdZ55xsZataDWuwLQhFvylb642YdNf2AtqMwXnjVnqWrbAzMl4nNTxDO
 CpzC76F3g9B5s0Rp2q0m/wuq9f9a5y1glFlPpmu50pbOAP0L+rkP0ASm+nNRPwc8U43hEFfGFyd
 DdZ2UrMIWJCuNNBaRcDSU6gnWFWGf/51Er0T5swzz3BktXx5aQovlVZ5BnFMGrbSFzEoT9iLGIN
 x+RfZt6cfCWMMKXEoxA6u8Dg8h6UlTWPAulIk+/R392ahPQ+YBUZhgKJQBVZClpPBBDPAUgdmbG
 4SdpHmqKFK8cr9LzRsy+YwpRpyxLI5q1vmVjz6z2+OgBgqzXv+LEebGzPgTlE4m9vgsOQHeA19k
 qfoW9BrGkJch57UM7Yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX5CPoVZuBaXsa
 HmrKPG/fzoDXM9yZlvC5RWIskZWn6FW0iOv7OgBni/YR8HwAUn+yZ+WPzgbHO5svpw0YlrawAy3
 t4sHs7+kT5A4RhLi2+BApVYK0cA4CTs=
X-Proofpoint-ORIG-GUID: uZ-qQZDqL0fzXEG0xK2Dz-kGmHKY21YQ
X-Proofpoint-GUID: uZ-qQZDqL0fzXEG0xK2Dz-kGmHKY21YQ
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bb202 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=izmIFmj_nZrDIDAOVggA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] qcom-tgu: tgu_dataset_store() silently truncates >32-bit values
> --
>
> commit a259b97b3577e60d8b05daa0f58ad30b668d2984
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add signal priority support
>
> This commit adds sysfs attributes for configuring per-step signal priority
> registers in the Qualcomm TGU driver and writes the staged values to hardware
> when TGU is enabled.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index faa2658cdedbf..c3cfd0e1e009c 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> +static ssize_t tgu_dataset_store(struct device *dev,
>> +				 struct device_attribute *attr,
>> +				 const char *buf, size_t size)
>> +{
>> +	struct tgu_drvdata *tgu_drvdata = dev_get_drvdata(dev);
>> +	struct tgu_attribute *tgu_attr =
>> +		container_of(attr, struct tgu_attribute, attr);
>> +	unsigned long val;
>> +	int index;
>> +	int ret;
>> +
>> +	ret = kstrtoul(buf, 0, &val);
>> +	if (ret)
>> +		return ret;
>> +
>> +	guard(mutex)(&tgu_drvdata->lock);
>> +	index = calculate_array_location(tgu_drvdata, tgu_attr->step_index,
>> +					 tgu_attr->priority,
>> +					 tgu_attr->reg_num);
>> +
>> +	tgu_drvdata->priority[index] = val;
>> +
>> +	return size;
>> +}
> [Severity: Low]
> Can this silently truncate values larger than 32 bits on 64-bit platforms?
>
> kstrtoul() parses into an unsigned long, while tgu_drvdata->priority[] holds
> 32-bit unsigned int values written to hardware via writel().  A value above
> 0xffffffff is silently truncated instead of failing with -ERANGE; using
> kstrtou32() or kstrtouint() would reject out-of-range inputs consistently.
Ack, will update with "kstrtouint"
>
