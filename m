Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543495;
	b=anUZUkpxdq0VaZg58VaEVLTTArMbmSDPnBH+OVzHCj09YyNGKLg4H4Cea7sTAa0DFObr
	 5+z9RZuyTtzgFx9oebM5tF7AG6izToR/LWEAOHzwg5pty1g66sjG3pb9aXWlZY9OjZmHi
	 hJUNqdNah+2TlnMScVgDF1anujuI+1WN6aVwJFFrcY71auoxaajQQXUDOXa8AjtApxqmr
	 qiY03x3wRDojZcF7I/K82t8pxSU93tLumWNI5AozUJzYyvmn4RC/RsmdQ+GS6We51sBHX
	 1JdaJmgBbptxTLnGnAAVdw/YsIZ1cKWLoHOGjCsn7jm7akQIkOJt9nu55f5bUzvk4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
	b=GDsr83N38QhppdobGWiCseIgpCyjrVxVNd0pG+qtU5+4cdfgYqaPStLRZjfbcazsgEap
	 FS7ufSoo50SZsS9Ngyvxm3yNJ4tBsEldZiDSnaq0De8ct/p7/1pZhT5xu9czMm8L1GyE/
	 jaa+qjc9M+cXtW2pK7edR/PMOeI1qeSNjUsidaxwrtZQl/akAGmnnxUnmZ6GjJkmmzEKT
	 7M92jJT5cYsqw9T3TBPqkVt3SY8mvdROtEOTddf2Djg3eo0+MBJXZGo5cGRyVl3dyCnwM
	 GJjp6VML8vssrXVcYSZdPk2T1c8lpwHsnuivED598voFn4bm3J+xndhVvi0MbxBXb5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXPXgL2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIJ7Lb0j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FD1606A69A
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45FD1606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXPXgL2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIJ7Lb0j
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBMEjH3142327
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:24:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=; b=LXPXgL2gaD9drRiM
	+lmBex//9meZNGN4oh6Hej6cvJmD7b9jAIqArEWB/0buiQ5GgpWBGg8mAOHMhVji
	QXY+50bJU6b+FqvyKLBX1hHwWG7wgfZ3cGY3KXEYE9sawRIia5XbGCJPuxqOTBan
	i9FLtBmh5s1VfHYY8Kp49uS+lIojobZYn9f+gDh9mQOkMaOnbuBq09djTfAEdY0V
	SJsOV73VSALPTDtwZGKWtQ9JZOo0p/LzOFD/hp+bgSy5EbVy5O/3V8Z1W1F7yQ+Y
	IJl1MPLmJX1SOvU0ahmXEA0WnIztVU8Xkedvrk8Yn1eHWgaiB0V0F0UyTyI16Prq
	ffSu0Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7jnkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:24:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so2231989a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543492; x=1799148292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
        b=hIJ7Lb0jiPihMikJBtiInWhOgJRiZ/npv40d7jDBE5oDe4T4ye6/51aAMRTwcw3MNS
         GXInurb25Zs/GmcjvOGRGcQvU2RNUvhn9uPoO+mZ46b//XhQdTqqbQeNkNXqc533U4x4
         iPIU5fQS8giic92aP2bPeoNP5XKIA3mN6KLl6R0SXFKa2yDx5eIus+KNYSKbMWR36ipY
         2Mj2mkEFYPHg8peWyaB5Uh0fHHt1rrL5/mBo6tzzMVPJs+ZsSSZNsyyUTH0sM2Bv7/CC
         eOoBv9UU+zKnWSnWRC9sm0oUffdEHkqavzi+QFzYZq7RZcJNlFBj2kmUTPro5w5LmkBH
         ntaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543492; x=1799148292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
        b=FyQFgNEv1h63VJo+lAIcmqQZSGrYb+c3R8d+2ASXAvyvn43XDGGkeKvcft3SdQIAci
         hV568GexgnRTM4KQiA1hDV20KnswuuLLwB43bUwhE1Qp+JC/hc6FFWqQP+BjZQsVJagH
         SqVPbPtb7WZNb3+7pKXEbaQCpYUjdriklYN1jLRJxx2Lyyurnyt5ru8Lscnhl4dJ8H54
         b5mPst11f7aXVU8e9+IMfD4e8PM3++UxnFiCl1jzjrspz1oYM4EnxbAKnJDcAnBTC79K
         ARqPAnFlP8uqycIfobIh0MFBtMuD/n+TGTt3VFTMF/6lMSbk8fhNS+O7gNdF3bYafa0R
         afrw==
X-Forwarded-Encrypted: i=1; AL+hErGdaa8O3Wm1SXywGkmGEc2b9DfjA1I2hlpKRUxSBLKErpR94s74KMDLXUdB8v3Do1SPtKIeOOKPdr9w@vger.kernel.org
X-Gm-Message-State: AB4q+uEw77UO5OhJzfO8A93PM3oVsqDnKLCpLxStH3AWDcWvvOT+HOMN
	PrAm3VsQqsSXTKvgNZBqdHOY7g5YPQnZi7ijv0zcpJWnmO4jxBQrcYvM9oqQL3b9zCuOlvTUXwd
	PnGuzizH99aHKyk46Hr1Rew3ua2LJDrdc3oX9ve+rObWD2r5NaVZyiOXk6Q7pLmBF
X-Gm-Gg: AZFdTZfNCC7TnU7XAI5BGKt8sWyglL7MkafdbUSnUsgFzbD5ASH/zPcvvBGkzQkorPP
	+mxpo3C56FkJIrJoA/FRRoIOe0XDdxUbQm75oMpyK0+COVHyBTVacRsPoOkXNOIE4Mb7Y08VkB3
	1+fRv/H08imO68paQqF6QxiVqwYENOxaX2vMoEZUtVBLrrOfMjX5izmI6OJbyOWVfqwAjQUvWxS
	85B81KUIOY5OKoGDleqc7TpInS0AGVHwJeAKeIsDJtcFQB4UMZo8VcmD0V/ABMtaoxpsWJ7zIH5
	WydTVCBNN0Ep9VjyOXXakkhn1kZ9HzZCfD3i9KwPrSF/t1Z1N5sY+zRbVgw49S3KPmDUtmVZr/k
	SHSkFcoO5wY8PZ3p+McuNlfFDNwsg7yWb3HSNScCqvUjCEVlx19Qmm45hKgD7nQwnFRm1DjruDk
	TCx5InOS9HI8PuMA==
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr10100831a91.11.1798543492056;
        Tue, 29 Dec 2026 03:24:52 -0800 (PST)
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr10100804a91.11.1798543491541;
        Tue, 29 Dec 2026 03:24:51 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm22034846b3a.3.2026.12.29.03.24.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:24:51 -0800 (PST)
Message-ID: <6fb5bc9b-aa3c-4bf8-b38f-37591378c5ce@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:24:42 +0800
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
Subject: Re: [PATCH 04/14] cpufreq: qcom-cpufreq-hw: don't report boost
 fallbacks as HW pressure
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
        Mike Tipton
 <mike.tipton@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX9hwB6yFHFmn1
 tBB9tfGMVGj/V2lgXPrqhdW6ax2YPokxblqIlAQ04+bi4phfZhqzZKu6x8AGzHGaJTj5mzWIfEp
 oJbMCVgeIs6hJFQI8uBRfCPSl1zfeqA=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b339885 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DlOzDobEmnzWI167SCEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: -uqH1b_5d8ENkMH7nOnsAU5jdw-YEHoU
X-Proofpoint-GUID: -uqH1b_5d8ENkMH7nOnsAU5jdw-YEHoU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX1NM9KPctpiRc
 1dmrBJgttpeQQWXRTDEHzUDnNazVNAgDw47ZfeKgpH8xrkPfxNrsBEBOdfbu4N6Cmr2PXyLoy4G
 xEx+0EjJ0ULzpddCU2DRhcilaZiJ77FyKWWLl/AE4ZjnW3NRfdJT3jcwF6d+MnuJc10N0L+AwJi
 2xTt2PACbRCTSDg57OBTAUFs+wiz5zamIBkTqU5rU53C9wYfvQuuCiliF0iHMD9kSPZxKdRij3m
 NRovyBbIs3G7haND+WTCsOxkb8a8VTtlhNo9HvST5tK7v1Dh7ho/9IkHkFXMYqOeTMfyyGcfQfA
 jFYn6tBMzkPT/dKfstj/cSKV45EDebLSam5rHcIZ2ZuEKTGeRAktnQO1877ggDHCyyo0qWddbie
 r3sLjEnEdB/h+PXKIysrCCcGHo93rkc7PPzXfv9Bn7WDT5M9OSQcbCSl/k9KPQaF+HWI5IRG5El
 7Tji3cx5ny2/hykA+Iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The hardware grants boost frequencies only while their core-count
> conditions hold: on Qualcomm SM8550, CPU7 runs its 3187.2 MHz row only
> while CPUs 3-6 are idle and falls back to 2956.8 MHz otherwise. With
> boost enabled, the LMh polling loop treats such a fallback as
> throttling: it keeps polling and reports HW pressure, reducing the
> scheduler's view of the CPU capacity although nothing is thermally
> constrained.

Does this depend on Ananthu's "seed capacity_freq_ref with highest
available freq"[1]? Without it, capacity_freq_ref is the highest non
boost frequency, so topology_update_hw_pressure() already reports zero
pressure for the fallback.

[1] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com/

> 
> Apply HW pressure only when the frequency drops below the highest
> non-boost frequency.
> 
>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
> 

> @@ -387,6 +394,9 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   		throttled_freq = policy->cpuinfo.max_freq;
>   		enable_irq(data->throttle_irq);
>   	} else {
> +		if (throttled_freq >= data->last_non_boost_freq)
> +			throttled_freq = policy->cpuinfo.max_freq;
> +
>   		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>   				 msecs_to_jiffies(10));
>   	}

Shouldn't this also stop the 10 ms poll? Otherwise a multi-core load
keeps polling at 100 Hz for nothing, right?

It seems a real LMh cap at or above last_non_boost_freq looks the same
and gets hidden too. Does EPSS report the LMh limit separately?

> 


-- 
Thx and BRs,
Zhongqiu Han
