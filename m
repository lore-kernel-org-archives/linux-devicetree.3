Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576780;
	b=yKO1g09t/yNi17CYU5XZxM5rc1AKNbLIBVB+06SXagvRUuFcMQNYXDCq8golY3aYqq//
	 Vh9Z5+5Q57k7VKiyDU703vxsnjax4o4Q7rNNxPrig30uvc+6ieF0QEbfx6SsdhF/AWIv0
	 9R/UeT4xWYubfNiKp0Ye8QKSrfGFESZzjocMMA+B0zzxVFtUUWl/qfkGNs+tWgDCJfHxh
	 VkfCt5KBgTlkFW20+b/o4kI4Rn/vuPCDf3kzAcN1fqy9vWHZgsDulbpII5ivrjg04QNDL
	 dWWmwozVBnpgXbBNMo5gIoit22gw0xEBQlZTrZ7WmgESn3Up2M5ABw+sSsHrad0QUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
	b=xuBo4XSubSweQRz4cKFz7WSipqsUTIZv0O7boYEjRTnqhwPWPogDokXczjFgEKboacBR
	 FA5AYGlG+AW5/mU99q/bJP6mOPHLFyvFtLXl/HTgqiKgkyVm2rxMuNscTguSdDK74/p8n
	 WNzVGMXNAMaWlx4kM49wDexn9MDJhWHM0dfq/Iub0PI4KNbGBTYbeO3DTZm/3TQRsMm76
	 A8QLlsXUAete99oegPKcW9wGWjsnvQK3KbDz1nfOD3CL+lD/1M3Ob0d3ScqwW0waZpFcq
	 WWMUZGi0iZ5GEe3S1sBoMNhsPHpv9Abk675WZ+SiRNfK8A+Zrv7PFNn6H1nuplHkrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvQdy0TQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVoarq6H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2511606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2511606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvQdy0TQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVoarq6H
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KD1i1692319
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=; b=HvQdy0TQvoygW479
	d6KBKYqr5b7B156ZySFIsyoKgVTeMBK+29Fjgr1muqbriWgdqvSX1+QhDmjGsrIt
	H0zRUr48Y+O2YJu3Zh3wInXLbvJUGum25fgGW1ZNOrqYEwSIFIJYO8rSIp+K5psn
	i0l3UvAy/jOx+YXWZWDtEONJ4BLJj+ES98Kyc6uWbE59JLIopS4SnB6f+2zMBKkx
	odjyvFXCMc0MWiQ54tW9n078zooEKshA47Cee4LhDT2inpla2D7fIjBqlEIJRq39
	bHSJ47afhMv8Uy9vVZ4w4XI9ONLeqGe83d5kOoA9WEJknkK5zkYWdnGqca1JjjJq
	Q4OWFQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp03rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:52:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce3e8479190so1749041a12.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576777; x=1798181577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
        b=UVoarq6Hx6zzKL4nTJmWDrghCcXvn+wv6qLCzZYJhiXRF70Ij2qmYs+uFBH2f0KkNX
         w8QrGMLA67xgjDw+3glxooLcheUNHIV+npmSLzVLDcrCjsQQNyXcYd9mEp15VTJBcZXV
         kdR5pN9DjLB1p9BLHNNqhtGCccU0SsFWBx93UTDZt8RAgiQobj05PrzlZWrDzKwcznoU
         mM8YtrbDKMdu/37FEKpcXry4eOIsmyn6RHlMlkIgZNlV+0sZne23X6/TOQummlUyNw/g
         gBcCVOdoWVUukHVaqUh6YIor7mmOzR6HJRupHB1QO5p+w78t+DzWY2vVlh/IZHV8Zf8f
         XYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576777; x=1798181577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
        b=kAmBmjpYKzq3NNXbcIbYWOBN7CKuyJzxVGI7mMxUyQnRqhdNxq5tbcz09gJ5C3dCB8
         WbjAV9duh6J95qGExgDMBhnEaAIum8AMHVrXe92BHhnXzCvJEhaPi0yO67gtbCTBzSGM
         /5T03RvAXYHNni7OTHXHUam613jvdjtEMqBxDvcpR9QLHRsbaPAFCwASsktkWo+1RjE8
         8hnr4q4x8Uw47WKpTafHDUa1gxU1SIbDHJLGAdDOPySWIyoJMwnrnCIrfJwVuo/rb74N
         q5AuaJqlhbfax710+ds2Leld810kGorgZA0APW5jNaGS///0QAP1mbkOFWaJU7pLIGGX
         PUSw==
X-Forwarded-Encrypted: i=1; AL+hErExvCh2oVXyRAhbZrG7hB7OBKByPV3hm27PGyQxko2Z+BSNRTW+q5IxzmGE8KQ0WIAsHaoGNf/aKHwJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHVtv4l4pslt9s8anuCoZ1H4WWboOxvAo38Av/VufGg92p8y+4r
	4sfVMcxT2va8niUh2xUqa++IYjGiOtFa7cZhkSJNeKd0AzrvP/WjcjjZ9CHha6XOroqBzMp2hgK
	xmDA5N47smZ1uwQ42IKQ8k4ueAy4ONMHpaZ/mktYawiGzbYtPPo+pSAmdCeuasIDa
X-Gm-Gg: AZFdTZdfiIvS5cIZd+kzZktfW4QTbrmG6Wpr7+7JQ/76WFEIzeZDnNI9LBbvXgMXgyC
	IR5Sfczp0B9CO5k78igaVxjtQ24OZ6SjF82FvoDpaCqviE/XSghdaED/kb8Fnp4zGXBATjggGnc
	+SSePYz8tp8xPl2POO4TD17UeOsWZ9FWquRZ/hP4d1FhRdv52gSKFQn0wF31ok0+71LZ2QSXZmv
	vF+BiBz9reCA7dput7aZji67DMjrv0ZxaAQCgk69mlYz33GumlWx/4CdNzTs1Tj4ILw21J6yo1L
	znK4qLLFeVr837VwFCDrMZkbzxzfYaII7tdVcP+bwu4Btn5tFTs1EQn6EtD/sCr2g/h9H2TplPy
	kiGWaPtrYdkaQtbGTYoSbuqpzoFF4jBh+2WWxaa+shGcdYW+0u07A4UR6qon7b8xSawvm/IBqva
	nR+6XWWj8rUItMKA==
X-Received: by 2002:a05:6a21:32a1:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-429e9082082mr4572912637.17.1797576777025;
        Thu, 17 Dec 2026 22:52:57 -0800 (PST)
X-Received: by 2002:a05:6a21:32a1:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-429e9082082mr4572890637.17.1797576776524;
        Thu, 17 Dec 2026 22:52:56 -0800 (PST)
Received: from [192.168.0.7] ([183.83.143.116])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm8146495a12.1.2026.12.17.22.52.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:52:56 -0800 (PST)
Message-ID: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:22:49 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com, konradybcio@kernel.org,
        krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, neeraj.soni@oss.qualcomm.com,
        robh@kernel.org, sophon@radxa.com
References: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
 <20261214121305.3289635-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261214121305.3289635-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VdcnwHCJw15zmLEW5qj0Gz7aWq687wVB
X-Proofpoint-ORIG-GUID: VdcnwHCJw15zmLEW5qj0Gz7aWq687wVB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXzDIo+EpxE5KL
 AnEX4ENJwqIXe4Lg5j+DIvKdPLLy3/m8Xt8h9FOQG5Wqe6FQApnpo9oQjDXEJ7u8+05+Nzm3+Jp
 bRgtqaWba9/SEV6FMpyGAQPpHwjxBg20G+1M61ksKV3LVsyBzddate1MALRE/cojSciXni1MfMM
 xvDKpyswJv/w/Li1ypQh+rJPTkx37LpJVaMICKSE92DGweReiCK8fsLMvlpxoXRaKNq6fxh1qck
 mOdYxZCznjuv5V7bai7G/8GymUbqN6rl3A0OCXY0MrS2rh+EBkD+LpUWswpo1nJGw4hmB/FAfF5
 OtnK9ugaJ220xC3FZvcuWVgHuBkRSJDR92sJrYU+Xgw0VPIaViU1H8swHp39keInwmVWLP8nJGD
 mPcpSqbHv68CAd7e+SR2t0zAxBVVwe9txGyCLtfMUMt7I1ODKv4ZHdB7duABjhnK0rhmJzTB2qi
 FOm1HUZoblzZBZQIh4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX6yCNzxSpfb7c
 bmgCJY0Qf0F+SP0lg1Hc73dgIxmNh8xViilLXtc5io3Ubd0b1O+CB0gC22tGJQvKQ5kZtoCpiYa
 4SER+gXfILJuFsfIogXJ5lxqygQenVI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d849 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=XzOezUabs8c3tTZfMsHh1g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3PXqKgVaiWb1JZKr758A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

On 14-12-2026 17:43, Shigeaki Asai wrote:
> On 14-12-2026 15:36, Kuldeep Singh wrote:
>> Seems ice driver initially deferred due to qcom_scm isn't available and
>> later probed successfully and sdhci-msm try to get ice handle but seems
>> unable to get and device reset could be due to noc error in QTEE which
>> might be causing this issue. NOC error details are usually captured in
>> TZ logs.
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569
> 
> qcom_scm was probed at 5.08 seconds. I suspect the ICE probe deferral was
> due to waiting for the GCC and power domains.
> GCC and the RPMh power domains probed at 17.05 s and 16.75 s, just before
> ICE succeeded at 17.38 s.
> Also, sdhci_msm remained at -517 until the reset occurred.
> I don't know how to get the TZ logs, sorry.

+Wenjia too.

I went over serial logs and seems ice probed late but shouldn't be a
reason for the crash on emmc-ice.
We may need TZ logs to check QTEE behavior and infact debug tz build
might be needed too.
For fetching TZ logs on device, I recently posted RFC series[1] which is
not complete but I am going to post v2 very soon(by today or coming
monday) and that can be used to dump the logs.

I don't think I have a setup with spi-nor booting combination and having
sdhc_1 also enabled. Will it be possible to repro the issue so that we
can fix in firmware also if needed?

Also, can you please share TZ.XF version for your TZ bins?
strings tz.mbn | grep TZ.XF

If yours device is non-secure, then we can have engineering tz.mbn also
for more details.

[1]
https://lore.kernel.org/all/20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com/

-- 
Regards
Kuldeep
