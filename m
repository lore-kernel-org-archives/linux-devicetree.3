Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832383;
	b=30vBfnQy5gGRQ5VAs+1MZwUJHZcO13y8sTosAqqWPPHmN5VBYV3bh9Vmd9ofU37L40sf
	 ldIYSONArlQnZuLfmddXwGtuMzQ2aRQIKQHECiZIg/ILUhGNdvHbDjr5UG7ivYK97sa9Z
	 rBiKDLl5heSKnPWt9r4jWmn300BxnjFMc6NzjvNKQLcxrHtW2lwGrjHszzT7KfyTyWP5/
	 foxvDrkqos+iHQhvPV2TMSH0gABZIqSjLW2/+SnBL8WBLTZvqKKaUk33aOfBozOtHuaEl
	 9dhD5VYM/n/YNVHmcaGPugQ33YGAMdvwjOTpzDW77SYNtKthtdRsVtPh97Kf4vpSKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
	b=f/POp0RmTNt/2AX0t2x9949aryfP70bGf6pqvsRGBqKeGOv13K97XLJgdOo69Te58wrv
	 BHRmYJy0ocTb8TZBSEMxL9hIsAyQUii1wzbcREH8NT2O9+A9AQY3S+VQbAG4EY4av6Hpl
	 QSBxw7uj6+7mrXySixlSt8C9WFGiFX+Ej6GPi74S+NuYsVaqz686CHp9M86Xt+unEMZRS
	 uN3DoDCDw50OqQ0AMLFAoEYNXLscikXSEoLbU/1FCkaXRYlESxGqYQMrRTR6cmuKCre3Y
	 GkABXZeI3Q2sgm18LRcOgE30M+UyDtnR50iiQ4/MB1yyVfUioeCRcxaW83hUB5ox9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UU6CgM22;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C3F606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C3F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UU6CgM22
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agOh2355133
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:53:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=; b=N2stc2NmZQ0FNH5H
	Drulys9r2ZW9RLFnwCECSVjnV1JjnqzXIHcTPdXzJhi+ejjJ+WGtKSqcP4/uhFpq
	rCXzK4lf6GZ9OkTFQZHC4hCCsTSsvMuIQVN1iXRxjGX22eX7VqedOogiuyoFwSwz
	prj4DLat4haGXhvWluv2msGb0pvzaW6GX9YzqXn4xpNvUVUdzMWU5e3zRIDC0bba
	/tZjWil7Lxc3AbjtUuVcRrADt6PojQcxMtsWPhHD50+a7r6wEiI9zyH8lSTyH4bG
	TrudL2vvQVCykErS/mI8XRPCcoCZ5pxeKbeGoRSciqD3dKFmefWnkGsLdHfXqUuw
	9p1mSA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mxrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:53:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso36044255ad.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 21:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832380; x=1798437180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=UU6CgM22TQjs+MjZ1m+yO58/131/sljFMwODpx67NbUnPZvrfPyhpTmA4PkHlgwyJh
         qVP24s0blflEZhHbx0+i+fgNWzTtz+2lZnNNruPz75tw32hUCuIQv85fRdm7RhLnZbRp
         2ViJ47K0dJdl+5rKkTo2kJWiUQSYuKCxe/qBL9WJeP6L2hZMtFmjL5KpebLizwIfRVo1
         jluyzTEHvHjsd0w9b9kAy7jzKKe2Gs8A+XNhe9kMQrLtlkyWlDDjugRE+UOb9vG7z/cL
         4TZc8HJi7QE8zZQwnhj9ofFn5Wi9PaqBXVaaiRb22BZPUOdutQK31wJ8aoL9CpBkSHlR
         RaEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832380; x=1798437180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=aRuf/J5dpwdvjKLO9vZ/AjHwIXhO6Qi4OgKpMNzuKs3CoQeyqEPdR43Awd21wt/ASM
         Zi7KkX+2z9H3IPq3pTke+mFXcj4Hp5YPYIXxw3JdyfL10Zqml7ru1zFxeo+AKqFLZ91M
         afrFlpJKh6JMe8ykX8/Sb2VKnJ6EQHg0ZLHuqWYSrKSjBUN8OGS5aJoE41lXn4MDEIKb
         PR1XTTWQn7I/uNlHUkp1qbZ8s7OPohe+OvjzhqIkRxjVeRXHB+NzFX5ewWIquYf4qjrt
         2V3R5XaN+DxYxjKGiROXZE8FhuyuDQWWe3v/zohDuxVe0y64Geodoa2P1rzCP/6wgBXf
         yhvw==
X-Forwarded-Encrypted: i=1; AL+hErFVRyPKpRwVDcvoH37odxb18FxhdWG9O2f/88gzXh6aPaMAC2kVYSzhYI2j0l2J6beqlp8Q+tK6qIE4@vger.kernel.org
X-Gm-Message-State: AB4q+uHgjxuYMp88AexR/eNV2xYcvJfWujhCzAVcgBe18Mckti8+hX4Y
	dCJfY2bG1ncfVqKqFBUicG9stGT1j/GHk9+Fo+fiuoh8yVk1bGITz+/Gu7XHrs1PFWfEUunaxSi
	f3onvS9cL8C4lsGUsX6ctkhRQaJaQ73ARL392EcmsdqYmEWNIyZ2LgI793hWP4pc1
X-Gm-Gg: AZFdTZc2WfUKx8VwGXLMhGgnDGgVsy9AuEHuR+X4hXWEt/QC+6XXtGtgiEkNrzVeNNg
	mmoXrxv/npIDTEt9FO2LV5TSbkSJh45tZqZakOBlRIWwRFEfuvFctrVtFALqZZLBZjdSGAXhTDQ
	Kp1Yzlrf1k8JFtgKwkA9x2wrvHDvhDK4CPQcAnkRuVkD57yUEVl/V85MKc6SPdhCWvUMaSv0VM2
	LsY9fEjC3Xetyuu46plD4O8PuhtYQJXosQ5yqM0vDnBklcLvUacWu3uHCJkRFHaDNz6IlANeEMf
	kO/Ybd6BnuEFohc3aP/WNO7sZTfJMhltv3KIddmUWkCneeguURBQUN1cpZT1GbD2XGsOrjXbOOv
	dZTHlU1j6KHCx4l7ooe7RSLed526erPgdKpOi4cSzEpTcxbQl9tfDAmLeUUXPUnG1sqKN2MobTY
	ylYduXu08lvQ==
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841815ad.59.1797832380413;
        Sun, 20 Dec 2026 21:53:00 -0800 (PST)
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841555ad.59.1797832379888;
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Received: from [10.218.2.197] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm29469695ad.33.2026.12.20.21.52.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Message-ID: <81bf0b76-65e1-4e53-b719-343b99bac0f9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:22:52 +0530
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
Subject: Re: [PATCH v4 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm
 for RPM notification
To: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
 <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Language: en-US
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
In-Reply-To: <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX3Pm9rkDNQEDF
 JBq2g6+JIJtbPd9UXGUw7NXm8q2j454DR+pUzZThrX7GewCNyf0J28bINF0MAq1lp77l6FKPQ30
 MQxeUggrAgn+xK2wMlwgHWbhv9o3w2DyTJJOGBMFW44iPT5WKsrBpPgG2li/fKoOW991+rwosRN
 4149c91Cygm9+Em2yjdIQaX1VarDtkFGaKlzejAzRyK+c8oH9JwuLypLrs16d+99ux19YY9ZAau
 rZGcNWzfQtyRhm0jjsMZjIAieZcEb8p3BOU/Wl1NShC/KOe92WYDsZWLXEoAiNQeX41hrwCzUue
 9ZJ3eFYjY0T07P6atKXNkqqCBF5tu5xzGxI3jvS9ZTgbomVFx/Ewm6huOgQhyoP/lIE2wL1M6Tr
 ZbyjHDmeFK0EGFOD7U/HLtD5gkA3IkTKNO6k5GDrXrx1qaB4XQuj/CczI6M+w1lReK+6ZVo7O4y
 dmK7US3OgSrWfOEqGpA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28bebd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=PQ0hFc4EjGqxCFXBQIEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: cqlLkUGjHkAuOt_RX9X8vE-U3evUEQcb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX7WgxYE8G9iBp
 n7dMvLyo3HnIrUM5890k7xWhpT+6qQzypmuHxiu1iab+288u5maN5upPgGaWEQtMKw82f5Dshs+
 qI769mO166/rlu8kLDYpHeAEJHJjk2g=
X-Proofpoint-ORIG-GUID: cqlLkUGjHkAuOt_RX9X8vE-U3evUEQcb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016

On 30-11-2026 14:41, Maulik Shah wrote:
> [...]
> 
>> +
>> +static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
>> +{
>> +	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
>> +	int cpus_in_pm;
>> +
>> +	switch (action) {
>> +	case CPU_PM_ENTER:
> 
> 
> CPU's exit notification decrements cpus_in_pm without a matching entry, for the case when CPU is already in deeper idle
> state when the register for CPU PM callback happens via MPM irqchip.
> 
> To avoid this, one possible way is to have additional cpus_entered_pm, to track. 
> 
>                cpumask_set_cpu(cpu, &priv->cpus_entered_pm);
> 
Sorry for not replying earlier, I have taken these inputs and sent v5 for this series.

>> +		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
>> +		/*
>> +		 * NOTE: comments for num_online_cpus() point out that it's
>> +		 * only a snapshot so we need to be careful. It should be OK
>> +		 * for us to use, though.  It's important for us not to miss
>> +		 * if we're the last CPU going down so it would only be a
>> +		 * problem if a CPU went offline right after we did the check
>> +		 * AND that CPU was not idle AND that CPU was the last non-idle
>> +		 * CPU. That can't happen. CPUs would have to come out of idle
>> +		 * before the CPU could go offline.
>> +		 */
>> +		if (cpus_in_pm < num_online_cpus())
>> +			return NOTIFY_OK;
>> +		break;
>> +	case CPU_PM_ENTER_FAILED:
>> +	case CPU_PM_EXIT:
>> +		atomic_dec(&priv->cpus_in_pm);
>> +		return NOTIFY_OK;
> Decrement only if enter has tracked the CPU.
> 
>                /* A CPU may have entered idle before notifier registration. */
>                if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
>                        atomic_dec(&priv->cpus_in_pm);
> 
Implemented, please check the new revision of this series.

Thanks,
Sneh

