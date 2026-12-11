Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977138;
	b=MjAG4WStiD4OOlHEsABNi+ZGxuB2QDEkNEwGmeNCTNypTQblDCVMseZIqg596A79Rk5y
	 go17TXW+wQwX7EcT6dDr2iE5mTSRg2A/p098AYK6ST2MdkRUNWGL6Xxeual0BBsQmYkQ2
	 E2llDx38vAmxlE12aSiwDAJUg1r1+Q4EgfOUyidP5dxWiwkzl6p1xXShHjcR9BM1YHGSX
	 AWMFpsErGR9mhOSgUM555MtHWosWNsl3gfWoxXAssjRfY11uXhyvXUJbaLkpWoSGGGErz
	 2BJaUedUJJUTMoGvzpGyHYga0l/RERymlXr0Y2kmq87/jW1J6izMe3Aubh8wOLYZHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=;
	b=ZUr+L/qgpQByi9TAtiQ18+VFRMVeZTx2jOWm35Ebe9urXgsoBmISlVetzwTwxOUGXBMU
	 B2DZIsl3U8IOdOVV2oLj27tqCIF1vrAswOpKsQhVjWT7qQW1G82TAlSmK6XtuXMvMPAuA
	 IZoQoqXy/7cTg3RetsRrlZ1eLsz3dUXK+XgIbvRHDOXwV5iVYrH5OdRk9V4C87K6WaVSW
	 JmczXcmRc4Qpo2s4h6QUpq78s7IfFwMdiPMl57ZFHeFVC2DHadfIdEG4fcXxIRoe0Il9f
	 7G7Pc+q8nLZIPOJdFbI/FXqVV6BAQRg593W8gkypzPHjmt022+vi1VO+sOQhkDiAgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ScqPV2MF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KojZZGI+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83558606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83558606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ScqPV2MF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KojZZGI+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6M9501148079
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=; b=ScqPV2MFSPLX/3sS
	DBN63pQlYb9O6Mjlx9hriy2l0SxuCGVj0cTjI8Zm0fbWuAKD9g0mTtIybxulXVFC
	tPGFT4newBa81R8aOlMx5iCnfcvxaffzoVqbCQdazfACioOJ7KHETSJiu4wVGCD4
	MyvFrMKps95hmt3yLN9xUdc+wG6d2fZlHpzZ0EwC11BJb/2Vemv09r+xhB64+CuI
	i4iIkYHQ41ZYjFTgEL4L0pxxXaxfajYAFwI0vWhsov+J3My3qnWe624DDjjC3DJm
	jaOktFEpSWsY9LYKXvCTlSwotl8w7Los7J9fh3pcvDUg1Qlb2P1MW6kEb2L3ZcuR
	5WG2mg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgchv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:18:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so820381a91.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977135; x=1797581935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=;
        b=KojZZGI+AivFJl4QctxDBLBQ5wegw80P/0N1sLHujeEUodIIDo8vEAkMuBzaO3KYGy
         dhR8I2xFMGn7OaUzw1qD+osetR3RdKAzTfsDRjLQQfj0SanSYONdF3DyXslubtaeJnFr
         Z/0/ARCmhRfOjpKq5sRZp9yjzg+U1y4cagnlSSCOooKdP+UzvMP51x0H6mmasnIgTQQD
         Ul8umeNkgN+TXSE/YSUG8eGvPyaDpYVYAz1z3Lp76wG28w6drSTsXh8N757DuyxVq2LW
         vy4nprJ4oSlfRurlb/8MpE2hfDQS3vA5iXApAYNvDlmM215eF7VGvNEbmazJ8J5ab5IT
         CZBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977135; x=1797581935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6mmjBheFyfTQlm6LVVeGIHUn510aALoNRc+ice7cRw=;
        b=MSYIQMNNH/O4Re7zwuM/u9bpQHjrvd1jf/xrrI91LE3m5RnxFxZDxIeGk9x9Mxj1Hy
         uonhLSg++Qy8nz07zqB/EYUuA45YSTfeDkqQFQzZqwMAKMEDtfdWwqimCzZx5Yz4sVLh
         4Cv044NwRmHU/zeWGbCK5f9KgqGehDk82QzRITK5egmmDN0OruyzcFhvH/T2/wHGARVf
         RlnPYGUKmQolM3OiQ29TLZm+GJOXJaod2vliefTsxFe5vuh3MclKydnkeZRt6kUCuIiX
         yZ5TjF/ANq1qB/HLiHL+c48wVgIOC25ZX5pqxHvD/aFYdl01bAqm1WYjaiL7Sa4DOn/W
         Umzw==
X-Gm-Message-State: AB4q+uHfDYjJ7YxECDBk5mmJY4fRaFrDBIRIXC6Nbg6KsMDohDSkNbgA
	RA4vHdCV6ldFcwfb3d35WKPSHzL86hTSUYxwXNGJ4GJ+Z0IRhgUA6ryDTkCHBMzbFpfZ6iNAZ2P
	TRhRpBOoAUuWktTGNB84xZtcbvhgHXS927erS8dapF7Z12ZsGfZTMyAIu8Z94qXBY
X-Gm-Gg: AZFdTZdFp/KxrqFutMpQyzVLJQx/harW6S1AYKJrFyXLuhcmO1sLr22MYfANimsWaC4
	Sbq0ldLXu+j6N7foz9P5VN0D25s1krgHmCvrYoDwaqv4BI0n/iwbLJlRH0DmOJ4nL/fLbOyR5ld
	1reiCgqJysj2mGAWJfvtgePUn0JtGzijDJW3ncMccdBUwH1GFJsm6nzUvFDW/54XRUB/JOcB5TL
	y62To5yQsXtSBtUGGEWOixqj4Lea+U7Qdd5XbK6n1FMtL9ArONf8z6rgtouC/WA+vYvW9GLRhe3
	E4k8Ng6ursEdpdTQofKrH6huW3RuEnMroM2kxk00SYY/bAqkmz0GbqPY5/mKZBL7D08Z6du6PkF
	gsW2kO66gwaycHgp7cfKwtPftlUfC6s43qU1M7CRVOLSdKZrd8/efriB0gVtlJeKtwGKgT8ROO2
	N2WWaXdYEdAxHVYuq5Br9gycBXQXO9z7UKIlo1covXKg==
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr1541725a91.20.1796977134547;
        Fri, 11 Dec 2026 00:18:54 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr1541704a91.20.1796977134047;
        Fri, 11 Dec 2026 00:18:54 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee534f47sm1202555b3a.6.2026.12.11.00.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:18:53 -0800 (PST)
Message-ID: <710124ac-0760-4f24-a8a5-caaa3da6172b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:14:31 +0800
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
Subject: Re: [PATCH v20 3/8] qcom-tgu: Add TGU driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-4-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260694@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260694@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JF7qGyVaGfXNWMzsShEsP9KMZ7bDhVCy
X-Proofpoint-ORIG-GUID: JF7qGyVaGfXNWMzsShEsP9KMZ7bDhVCy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX62C/CRUxz9Nb
 nptLcpfc1kn5YHu5g0LiSWSzTlCl2mtGwfb5bxkTG6puL85tHS1WDdHwiUxUGuiYW5CNyOXGyKb
 OmS9kAfQYa1lPwbK/kDLmyI+niFYLXJSgri5uREVUR83tygroch3+552v78NMJ0e09ppbmRbYz2
 uJgT/gMX+NUI/iYZ7prsn6RkZFlHvNn4dh+Si65DboTAwLtQgtSYls3PGYMztB7wkjKbYzKfnRJ
 IRAtJpgG5LzBOS9k8tkegtOejVU592eKix1qx/ocR94SRzlxrn8ps0QMWGCREFynzF98JI0yf5U
 qtsM/s9eTWKwqjwJd0NNpYcTNgWt2+pjzt8Ny8TKrL+H40klQ6E0ANzGXIPM/KTtuV4CPpmJVir
 yERyPFQ4PSeQDq7CxIudwYmf0LAs59JyzbjXrMAl4tDO1crGUCxsjPmkQSPYDru4ur3LJgP1s6I
 IOuDel8HUlGTK1vYe+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfXxT/c3fsx9+7g
 jH4k8wG4B4mVQT9Q4H9UI63e7+OsSD13FNP6es0CQnlSwT/LDH+FOXtDa8Qa7ZnZNFtTUUKXjq5
 L+BqoqXBDTxbSonYTQ1msgFscIZFjmI=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bb1f0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=Fg0RhxNCWBxnfPFcJA8A:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] qcom-tgu: missing pm_runtime_get_noresume() in tgu_remove()
> - [Low] MAINTAINERS: QUALCOMM HARDWARE TRACING DRIVER entry out of
>    alphabetical order
> --
>
> commit 4c3ce9bdeffe92df0aa3c0483ea59554ec0af30e
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add TGU driver
>
> This commit adds the Qualcomm Trigger Generation Unit (TGU) AMBA driver
> with basic probe, remove, and sysfs enable/disable support.
>
> [ ... ]
>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 3ee846e37066d..b815cc39a11a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -23174,6 +23174,17 @@ S:	Maintained
>>   F:	Documentation/tee/qtee.rst
>>   F:	drivers/tee/qcomtee/
>>   
>> +QUALCOMM HARDWARE TRACING DRIVER
>> +M:	Songwei Chai <songwei.chai@oss.qualcomm.com>
>> +M:	Jie Gan <jie.gan@oss.qualcomm.com>
>> +M:	Suzuki K Poulose <suzuki.poulose@arm.com>
>> +L:	linux-arm-msm@vger.kernel.org
>> +S:	Maintained
>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/coresight/linux.git
>> +F:	Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +F:	Documentation/devicetree/bindings/arm/qcom,tgu.yaml
>> +F:	drivers/hwtracing/qcom/
>> +
>>   QUALCOMM TRUST ZONE MEMORY ALLOCATOR
> [Severity: Low]
> Should this entry be kept in alphabetical order in MAINTAINERS, between
> "QUALCOMM HAMOA EMBEDDED CONTROLLER DRIVER" and "QUALCOMM HEXAGON
> ARCHITECTURE"?
Ack, will update.
>
> [ ... ]
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> new file mode 100644
>> index 0000000000000..faa2658cdedbf
>> --- /dev/null
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> +	pm_runtime_put(&adev->dev);
>> +
>> +	return 0;
>> +}
>> +
>> +static void tgu_remove(struct amba_device *adev)
>> +{
>> +	struct device *dev = &adev->dev;
>> +	struct tgu_drvdata *drvdata = dev_get_drvdata(dev);
>> +
>> +	sysfs_remove_groups(&dev->kobj, tgu_attr_groups);
>> +
>> +	/*
>> +	 * If the device is still enabled through sysfs, disable the hardware
>> +	 * and drop the PM runtime reference taken in tgu_enable_store() so the
>> +	 * usage counter stays balanced. Use the synchronous put: the driver core
>> +	 * disables runtime PM right after ->remove() returns, and the barrier in
>> +	 * pm_runtime_disable() would cancel a still-queued async idle/suspend,
>> +	 * leaving the runtime-PM state inconsistent.
>> +	 */
>> +	scoped_guard(mutex, &drvdata->lock) {
>> +		if (drvdata->enabled) {
>> +			tgu_disable(drvdata);
>> +			pm_runtime_put_sync(dev);
>> +		}
>> +	}
>> +}
> [Severity: Medium]
> Should tgu_remove() call pm_runtime_get_noresume(dev) to balance the
> pm_runtime_put(&adev->dev) in tgu_probe()?
>
> amba_probe() acquires a runtime PM reference via pm_runtime_get_noresume()
> before calling the driver's probe, and amba_remove() drops that reference
> after ->remove() returns:
>
> drivers/amba/bus.c:amba_remove() {
> 	...
> 	pm_runtime_get_sync(dev);
> 	if (drv->remove)
> 		drv->remove(pcdev);
> 	pm_runtime_put_noidle(dev);
>
> 	/* Undo the runtime PM settings in amba_probe() */
> 	pm_runtime_disable(dev);
> 	pm_runtime_set_suspended(dev);
> 	pm_runtime_put_noidle(dev);
> 	...
> }
>
> Without a matching pm_runtime_get_noresume() in tgu_remove(), a
> probe/remove cycle leaves a net -1 usage_count imbalance.  If userspace
> writes "on" to power/control (pm_runtime_forbid()), unloading tgu steals
> that reference, leaving usage_count at 0 while runtime_auto is false.
>
> Writing "auto" to power/control then triggers a "Runtime PM usage count
> underflow!" warning in rpm_drop_usage_count(), and reloading the module
> allows runtime-suspend despite power/control reporting "on".
Ack, will update.
