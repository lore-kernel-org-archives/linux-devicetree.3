Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463884;
	b=Yqqf3gKd8Q7FOY94bV2bwnmnkdkQH50aoPpziIlOCF4zHkYx9US4oTtOoadQX5jdd7RI
	 7hO0QnCY1wy/E8Ao8GWBMG2PS1mLkHvw/titq8scUYjYrC0eDckO8jVeEmukSj4Dkzid8
	 O/T0OMdldgppBIKlkmJ4b1e5GyhKWPtWLxAJrWrCSYniF4z83PPrd7b73QQPd+9T0iO/S
	 PtfY4AFCKoTE3KTJWBUbIeETqZGLAsBrBUNIiXLlR3KLHaUtwoMCsMUEbCA+RUoFAGY/f
	 RnBvDn+WWxzKQidEwlYZlTUasjdpBEZAFGOkLFPOwKwSUQiXBQNe12OIbrMhJBiwl8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
	b=m3w/gq7NgGHTFJm+w3ME6abVbaA5lqYDMYxf/Wv/2Qcx2vWbafbacKRbHA+zK7ZoXEZN
	 LlB65W17B9JzPFscx3rhGoOzaLFjePY5zDFsV76IptajrTbMGNOJnHI7VxHZ2nw1gbg6F
	 UNrN2whomd9v7kVz3dtEwjWSoyKT6zQzBHUOzKEiTk4Tnqa2ANXeRkJQ+C4Rvg1kerPJK
	 YYETQBrdCSTQhFWImfsWhExrB0uNoR8MWULGa3atH73W7k9DySPDif8PoyKZZX+1OKYy+
	 Auv8mUIrBsCMBDxQNaLdK5+WIKbWfJ3u/TBxLOlIUaN9ZrNwHIBQixKchyD1fbI15qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lP1gc3CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIMhekZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1327606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1327606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lP1gc3CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIMhekZr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpXc3085264
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=; b=lP1gc3CT/aoA266V
	wX3Cx7bjPgUiii1gBYfGy0Ovv/ApvljDEUWL9YNuUuuJckU/ktMccRhxNKA/6i3L
	+Zt5U76tbkKEMQzYwlrVlRe5j1yrrJMFytxHVqZ1qHSkuSZkvTZIMynAhJM0IpE6
	tICJPWXZpag5swOs7ii31jny7Bp4RqlzLe455wtNzfLrMPNf6ItHqKZWuk0+y74T
	yEUge1Z1ClKsdryZeRoXuwKWTRvztq+Up31VsbG7/dfV5k+Y1haWbUm8/2Qto0Gd
	lhluPh+jyolHz1xkoYUZ1JUDaJ+iG328JatCd/DZno3t6BAM0mY8BVlSKUfPvynI
	93DJNw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh5bc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:18:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso3397775b3a.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798463882; x=1799068682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
        b=aIMhekZrzGURNLgnqOPjJMmRHKa01EVZcpOMMUITZmpH7kCoYBhxVvph8uS7RDTE+E
         yPXGKKcUW72Ghb97XghheStky6WlWZ8C/tC2/CtNZmoUuPtsoeTpgI2tim31bZgoYfue
         Pynan1yqctXERsNPxPUO2Kvind87FhqYaxJGT0fKvFjPhgaBPDLwK3HDySBu6Yp+gFqV
         ZTUsHrCKf+XHGKhPuHw/vj001yZhGuKin4qamk1eT18/fjzKAOIGGahTUENKYepzuY/O
         lrGGAIIBsjuX59vexhSp224jvAOfYVuT26QbRH6pr/MVGxh0/8DUp+043EMxCbVUHqt7
         khRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463882; x=1799068682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
        b=q/qrEIuLb6qvqHm75Z6gdFrQUOUW4w4LZQjF5QhkcYSdzSGg8fAGn9X+EavpP9NMGh
         0I7UIVRhQVFnNM7E0rUA/QkjODVhIFL3JjwkmH+TIWG1yONs0N0bY6yc3XSoJNX/ODrZ
         S1C1lxe1rK8rL+s61H9SLoYmj3pY5D9P40z7FljHdnc1es8nS5l0mFFmyWlwHnDVLaxx
         3VJ0EIUu6+OC6WWjBY/rLDUZhU+0jnbvqLCVlC1FokOSZPBGjXmXL7Gx3j+hJEBYWLiX
         fNzzi7zKdI9brZLda1IXmuddLtQFhcGaQqiDo7FwHec8YBP6UOEVUr4ijhBsFd0ysx9G
         rXaw==
X-Forwarded-Encrypted: i=1; AL+hErHGDnUQ47RXKGt06/jWJhqQza8DkGrVaJYRR7TwedXTJPZ1AMcwSH98Sq/fOWcwF78kTf22jgm/xBuX@vger.kernel.org
X-Gm-Message-State: AB4q+uF9wbs9DrbArp2dx34nvwyDbXp5qRsRAqXTw8hJ37IGcd77B3Gn
	9BpKfccUZi7v8TyeI/l8HJSJ3enkaonBF8N4d44fkddGyupyDHFQlrYeaNTKspoYgw59do7xCyq
	ugaqtR+p5qYW6dg1pl+nhveSKzVY5v+VABdi66dyEZpnkLZDqD9qTTSbmJ9apajk3
X-Gm-Gg: AZFdTZdGnuithIE/jO9awttJbcgIz5Kjd4aChy6yux0MksU6q/V4Ixt7SHILFLxBjp9
	aCnvjuORuSGJUG7+f6axA+7jO1Nc5JAl7jgTaQ+z9va33Ki/v6F5gKCgU381dp4eQ1PXll4pMIu
	/sO+bUQpatPbaNcEwC4vu3BuVE7vCfKUuFqbDYLGBWjjM1WVDNZ+gx+zroZbbUg1QS++XcmSjyM
	3AogIGlo9r+jln6HtIlD7LPJuh3Q+HKKi2kVcPKHvpCMM+fH3/MphR3tm4hbBtYI5Qz83cEDhaV
	c2fh9eF1uGhEw/P8zYs6sHExrniLANOsjdq262pylAgNgTlmjLs1MF/1ekwOUhkOhzjCgHTAUE7
	lxnQu/mk4ybxdEvrqbTvnctgs4YCZXbhT46kSznMY/q9uV5O+P9PhtG5BDxgSqUr7+RuW0LGXo1
	gWQldTwGHBK9Iz8OwSSFEibgI7g8pB+XxfdWSbK5VeAIIaEn9c3OH8
X-Received: by 2002:a05:6a00:331a:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f274b9dbf9mr13195905b3a.6.1798463881730;
        Mon, 28 Dec 2026 05:18:01 -0800 (PST)
X-Received: by 2002:a05:6a00:331a:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f274b9dbf9mr13195874b3a.6.1798463881167;
        Mon, 28 Dec 2026 05:18:01 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm20220041b3a.30.2026.12.28.05.17.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:18:00 -0800 (PST)
Message-ID: <528a8272-27a2-4af7-8b26-1f64a8127728@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:17:54 +0800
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
Subject: Re: [PATCH 01/14] cpufreq: qcom-cpufreq-hw: clear hw pressure when
 throttling ends
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
 <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX/+6n9Nux6vor
 YxvN1YRm6vbaJxw9dmiQWUH5QL6wAdHAruR6Ip1F9r6ai+HGzk+iWgyxy+rRyqvNB7s+Ve86EYa
 tcyvC1RSTNU9dgjyMi/Mw50GGEk32v2FWhreeagerY3FeihHe1oS9Zuk2tbtRb3QQdyosHGrhay
 a2NRaNBKq8HixiQVqd8A9ti0+AyPdKDrSR/vXQFBxz38T4sFa/HmFsURQwDem9CKJ+tWBGaRAQX
 akafbUvw3fjSRoV/tBT9gDmhMofWevw1RKfKFJ6wu9AvVmxS90RNFhLG0IZzpJTcaDCIGStNFT1
 W+onMNQNZ7d+ocrs2GFNTCtNwvsrc1owQD3Ijg3ebsXXvswpi5YcRT9rzRvVBzgFS3tHJHKJimh
 078n6lkqFHmUj1XIGu9bvhOjwkeRN39vzC8QMk+FBWozZh4NIU6kYh1mmL1XdWxJgy2r41mDvHr
 KKvb+1zsydvspCKxPaw==
X-Proofpoint-ORIG-GUID: 0yD_aKVKDh2DBprdhu1bN4ClxZA3A3WJ
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b32618a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_KkHUdeVJZvP9sD4_NYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX6pE2OOWPB+0S
 FpXc9/YYc/JTK7zrd2cf/ZIyNE9f/FcleJQrJSz7SMw/NpINwyIKzuaJhFgENXhGeWaiwSSa/PI
 AktGKYZiSgiLWPS7B/FyaWgBg0cS7Yo=
X-Proofpoint-GUID: 0yD_aKVKDh2DBprdhu1bN4ClxZA3A3WJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051

On 12/23/2026 9:19 PM, Zhongqiu Han wrote:
> Hi Dmitry,
> 
> On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
>>
>> The LMh polling loop updates the HW pressure with the throttled frequency
>> before deciding whether throttling is over. On the last iteration the
>> throttled frequency is only known to be at least the requested one, which
>> may still be below the maximum, so the loop exits leaving stale, non-zero
>> pressure behind until the next throttling event.
>>
>> Report the maximum frequency once polling stops, clearing the pressure,
>> and update it after that decision.
>>
>> Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt 
>> support")
>> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
>>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++-----
>>   1 file changed, 7 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom- 
>> cpufreq-hw.c
>> index 2f731ec31774..8c9e5017278d 100644
>> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
>> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
>> @@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct 
>> qcom_cpufreq_data *data)
>>       throttled_freq = freq_hz / HZ_PER_KHZ;
>> -    /* Update HW pressure (the boost frequencies are accepted) */
>> -    arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>> -
>>       /*
>>        * In the unlikely case policy is unregistered do not enable
>>        * polling or h/w interrupt
>> @@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct 
>> qcom_cpufreq_data *data)
>>        * If h/w throttled frequency is higher than what cpufreq has 
>> requested
>>        * for, then stop polling and switch back to interrupt mechanism.
>>        */
>> -    if (throttled_freq >= 
>> qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
>> +    if (throttled_freq >= 
>> qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))) {
>> +        throttled_freq = policy->cpuinfo.max_freq;
>>           enable_irq(data->throttle_irq);
> 
> It seems that this makes the exit branch report zero pressure, but the
> exit condition it relies on is pre-existing and broken when the first
> CPU of related_cpus is offline (cpufreq_cpu_get_raw() returns NULL ->
> requested freq reads as 0 -> always "lifted"). Before this patch that
> case still reported the real throttled value once; after it, pressure is
> always 0 while throttled. Would it make sense to use
> qcom_cpufreq_get_freq(policy) here (or address this in a preceding
> patch) so that the new behaviour does not depend on it?

Besides, on OSM 0x704 is the LMh limit itself (see patch 2), so
limit >= request doesn't mean the cap is gone. For example, with the
cap at 2 GHz and the request at 300 MHz, the pressure gets cleared
while the cap is still active.

Should OSM keep polling until 0x704 reads the max frequency again?


> 
>> -    else
>> +    } else {
>>           mod_delayed_work(system_highpri_wq, &data->throttle_work,
>>                    msecs_to_jiffies(10));
>> +    }
>> +
>> +    /* Update HW pressure (the boost frequencies are accepted) */
>> +    arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>>   out:
>>       mutex_unlock(&data->throttle_lock);
>>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
