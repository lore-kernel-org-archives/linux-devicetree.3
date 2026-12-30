Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622162;
	b=RSNlQK3pC4w3DazzIOKzrCaUDUHw4Fkhtuj7Hb9Arnq3cgkytvSi3oDe1Z9pYJCmYEyX
	 SUVMZs4Z3epObgJv4reuJEwNIx8UaDh+otMR//lbdRi24oxNXC6WxqOFu9Q+pBM4MX4wD
	 +/5iqIkMpBscoNbVf5HgUOSnVAkFtZXWc0PIFKkRy5SUa0gYXO8Lz5aEKaux5b7SWYed2
	 La8RMGxCsIntaHiGK5UYw79e4+czTeND+KCs/jTDb2/uytnzh2GB5HZWG6UNjltI4QaQI
	 GMsFHuBdp9Is7NKusd3P5D4ms0kZek7bMdg9/yXQE66gqO1ZKIuULfnEL7KywfwRAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
	b=cFjodm4FUu4jV7CDDwyHfkDcRySzIx2cUFrEl69KznYLFBvGCLdvMy8BS/CyxFm38awV
	 nGGDKe448QjLtF9R1QqbF7O6q39iwRVX6L91Rryd6Erfjhg+YAZoU3R3rftYbW9U/XZU9
	 Ma2VDjsEv4JiYVAWko8Ne6/KckReTA6a9acG0bLZZCbKXcB+rvjLSv/xxnI1vDJGUkNqz
	 hzXV2YPdXQZkrxG6H7KZ2wp9R5vUqrufPyfvYSia+GkwucgcmJpMovadmh16AGrAXdPhn
	 wB/a48RYde3TjNDyD9cHQTv2248Atqlfc7VtMuXlsFrLq9ZUDkb/gpP5n32jZkvUS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGsovfFS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8U7YMns;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC63606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGsovfFS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8U7YMns
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aAnN975004
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:16:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=; b=lGsovfFS3UBKqbsd
	5glq+VYcgBNl0BTgjt+gX1SSrIZmzxUZVv3v3HoXzaXyVrx2T+htCcJNmwLIGDC9
	SNW983ziNmeI+9u4YMgfQL7Fxi4EAg/BMdjsGalNRE1QMPmr3xbkf3VMjUymfuq4
	CIUpjb5GdHrzHf3WsVMah+EVuR7xYYLSo7udD0lSRo3bTovVkHjWn5oV62YfvNJK
	KhuvR5kezr9My7hW2+cEqWY8QW89lBiKVL4s4qmxnE2qxdvfYzv46Dk4ADwlzJk6
	v9ZUnkxrqaF1+rkgVSKJs4yI5mqchdqk7NEXGz5AzuwG/dwB4d1Rn9C04l/9gLR1
	/2KNFg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrsm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:16:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso4479394b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622161; x=1799226961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
        b=N8U7YMnsLHviC8mT6VNILCUADoG7yLRTwM88Mc6i7oMTZKVgu1ByD3xnJWjLJXKjqQ
         KtVM1MnFd/fWUYnBdFjMF5fwMRrau6V3j7tbmIF8HQ7PWo0NhM2it93eqq0w/hI7ijlc
         3PCDiam4hLdsaDO1j6FhXtcpfX9Xest8S3TSIaxX/11m4Wmfu6Sxy9ejA0byaXzW/8rN
         ZVmnLDKl/JqNY/SsShb113WvT34CHfaTEo6seVen+WVQbYiN11LRc5pJZfmOqrAPNU03
         t94f0EI3JnBrn/XxL+mOXSzqZ4K7OK8WbAj7XoyfjNSqr87dG5VtfpJ2mHHVzUVeSzmf
         UDWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622161; x=1799226961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3q5JZfDvv5IElaSHpy6ptaPkA285ot8bFfWSsefEVw=;
        b=LEqap7gGij8r7jusXLdjC04Sxmldt6LoA7kh6sOPbESUtd/A+q2P/t0tFgjEYxhWNB
         8F2lhq79ClwDaTlTg9HuN+ii+Omw5yY7tvV5DkJbI0JYpnZGqvfuW1ry7tul71gcVylr
         wkX7kbl6Rk7e0HOVzVfwXNQH9FXqartmIRAKRurTr3XfsjNLTvlEJO5293hox+b/ThTM
         ug+i9SrklMuCvABXRAqtslW6djz8x6gg6LLp7cZVbXAuT5BjP7eZ3eN3YN5h8cuSZt0W
         40Hfzo5VC4kSg2MrDDtoUSNzpE8XC7IVq05ED/WCEtPhjoqz1ADj8yScWsgutaEeNQVd
         1NZA==
X-Forwarded-Encrypted: i=1; AL+hErFv1QSi32mTfsVFQgKwyheSv2aEVNjadS7TSXAIGyERmH1cANdmRp9dWoB3DJLjpTixSu1xPiixHTH0@vger.kernel.org
X-Gm-Message-State: AB4q+uGTnDaVKLRCnLnrf2RCLn0G35O6UBf8hRt4KKY8QFKgrj/4jDrY
	aKaMEwbsi/g2pVfy5jqArNvn1Jw2d1WqEYVjkSv0flNp4KxpHaxeGTuptYeKNm7gqRCWVu4YyZ7
	WEOqEV2CJevLsLZlO0VyvsVAi6f1JcmbpxWqQPaDhoUzj+U6DtQn5YiRkdE3i0E+p
X-Gm-Gg: AZFdTZdHqZzN4gn+snIgi9GHbJ9/+ZHIqHQhQjHx+r3HsqICOi8YqjgeR3IMTkHjVuV
	aH4pGGGeY9MLesmb1rZF8r9mAOSqg/2YYfAov9mIdqprRqiS1P23YZyJLraG5hFNrGflaVXdMuW
	E3mJcIv8d3YqNmZKh9kW7omOkQEiFhkCGQx9CyuDabjxDhGcci54oM9wkCsGmZ+BEBc+yjICYnW
	jCykz5WZmrZhYaJfqwWKY55QcgCGo9y/YIbQO18KDER6sLrOGuUpo/9K8TEsd4gnFE+QgIPxzp3
	vIcV3BgMSpDH11xoFMpZvfLje4iM/hYSzpM3NLm2kvisjuHjMmq9b/oTWsVT/FpjqQlWQfC/PBi
	AjaaQDyujX5AFXvdIfvACe+tXrBsfLt2opfb4Vdzy0JOJZY5b3m0PsEjFgvwtQcAwVKfkZK37Np
	uOQ+kHwbsdJGdKNuM=
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr18283511b3a.27.1798622160949;
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
X-Received: by 2002:a05:6a00:929d:b0:8f2:2b71:6da6 with SMTP id d2e1a72fcca58-8f274d70715mr18283502b3a.27.1798622160485;
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm23845424b3a.3.2026.12.30.01.15.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:00 -0800 (PST)
Message-ID: <4aadf693-8a70-44f3-b370-e2872eb5705c@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:55 +0530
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
Subject: Re: [PATCH v7 5/6] usb: dwc3: qcom: Support firmware-managed resource
 states for power management
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-6-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290509@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290509@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX7ByaFf+yKcLz
 GA0Ks/pFvm1HFEeeXf6C6i1wZUUwe+BRdobUGGsWctfZ9ZBc45YPWK5VWC5m4NcBdwYIBTj1t3v
 nIPb2bJwtfW1l6gUOoyg820A30yBhYE=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34cbd1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=21kyl6Tx6I3r1r0pf7oA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: JMA2cxwY-oQGN5XhKK9jwMWqlSFWQX7n
X-Proofpoint-ORIG-GUID: JMA2cxwY-oQGN5XhKK9jwMWqlSFWQX7n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX/fCiV2MEJhEE
 1dKWg2QMSAPyH8LVNk4HCeiyq9hmjIkUgpZnSw+WyabHo0DdpS/tWU1ylHVZdi69VFALXXdHcUR
 5/asXfaXPlc4erbeAIGAIc5orU+qr3hiJMTdzIeJ5xj6y3M9DOREKEdPKvXza16L0ViQRty5ua8
 f02Ti2KTZknEz3njywGjfWyKr/QF0tRvzAp+uz4gzMLs0M3hK2nVj4IQyBr2lQcgjzE8n+Uc7tR
 +gqrpysHwMS74vmbCsmzoAC7vFOqT2fT+badFl8QvnkaJtNpqTrZOaNr/oZHeQBpB+dKA+zQQ0s
 H+kSSDtOabrf+h63IIAjkA/Hj0s0HgM8oVXgRQOXmHMwK1rv87mRHls3EtQ4QmE1zgWxboivo/A
 aiJHtWxLXMBV5eXh0WYB6PKiO3U12FwDhWsZRRwCqsAYRrtQFoIp5U/s/gE8Y6iOubSsHvbfioT
 fNqEyRyIcx46oeoLKUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>> +	}
> 
> [Severity: High]
> Does system resume lose the QSCRATCH_GENERAL_CFG UTMI-as-PIPE clock
> configuration after the controller reset?
> 
> sa8255p_dwc3_qcom_priv_data sets power_lost_in_suspend, and
> Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml requires
> qcom,select-utmi-as-pipe-clk on high-speed-only SA8255P controllers
> without a USB3 PHY.  dwc3_qcom_probe() only reads that property into a
> local variable and calls dwc3_qcom_select_utmi_clk() once at probe.
> 
> After power loss and dwc3_qcom_reset(), Qscratch returns to power-on
> defaults, and dwc3_qcom_resume() restores VBUS override but not
> QSCRATCH_GENERAL_CFG.  Without PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW
> restored, dwc3_pm_resume() -> dwc3_core_init() -> dwc3_core_soft_reset()
> can fail or hang when no PIPE3 clock is present.
> 
> The !held recovery reset in dwc3_qcom_remove() has the same omission
> before calling dwc3_core_remove().  Saving ignore_pipe_clk in struct
> dwc3_qcom and re-running dwc3_qcom_select_utmi_clk() after
> dwc3_qcom_reset() would avoid this.
> 
> [ ... ]
> 

Same as the reply to patch 3 [1]. The reset in the !held recovery path 
in remove() is covered by the same dependency.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

>> +			}
> 
> [Severity: Medium]
> Can this early return leave dangling registrations pointing to freed
> qcom->dwc memory?
> 
> Platform .remove returns void and cannot abort unbind, so
> device_unbind_cleanup() -> devres_release_all() still frees the
> devm-allocated struct dwc3_qcom right after dwc3_qcom_remove() returns.
> 
> Skipping dwc3_core_remove() leaves non-devm objects registered by
> dwc3_core_probe() (such as dwc->role_sw and power_supply/extcon
> notifiers) referencing freed memory, causing a use-after-free on later
> sysfs reads or notifier callbacks.
> 

Pre-existing for the non-firmware path (early return when the runtime 
resume fails). The firmware-managed path only adds the reset-failure 
return, where the controller cannot be accessed. Not changed here.

>>   	dwc3_core_remove(&qcom->dwc);
> 
> [Severity: Medium]
> Does the !held fallback enter dwc3_core_remove() while host wakeup IRQs
> are still armed?
> 
> If pm_runtime_resume_and_get() fails before dwc3_qcom_runtime_resume()
> runs, the wakeup IRQs armed by dwc3_qcom_runtime_suspend() remain
> enabled, and the fallback neither disables nor synchronizes them before
> unregistering xHCI:
> 
> CPU0                              CPU1
> dwc3_qcom_remove()
>    dwc3_core_remove()
>      dwc3_host_exit()
>        platform_device_unregister(dwc->xhci)
>                                    qcom_dwc3_resume_irq()
>                                      if (dwc3_qcom_is_host(qcom))
>                                        pm_runtime_resume(&dwc->xhci->dev)
>                                          <-- use-after-free
>        dwc->xhci = NULL
> 
> Because dwc3_qcom_remove() is also wired to .shutdown, where devres
> cleanup does not run, armed wakeup IRQs are also left enabled after
> shutdown powers off the controller.
> 
> [ ... ]
> 

Wakeup is not enabled on the firmware-managed setup, so the wake IRQ 
thread does not run there. The IRQs armed by runtime suspend are not 
touched by this fallback, and the .shutdown wiring to dwc3_qcom_remove() 
predates this series. Making remove() and shutdown disarm and 
synchronize the wake IRQs belongs with the patch that enables wakeup.

>>   }
> 
> [Severity: Medium]
> Does this early return leave qcom->dev in RPM_ACTIVE after a failed
> system resume, bypassing the recovery path in dwc3_qcom_remove()?
> 
> On qcom,sa8255p-dwc3, dwc3_qcom_prepare() runtime-resumes dev before
> system suspend because power_lost_in_suspend is set, so qcom->dev enters
> suspend as RPM_ACTIVE.  If dwc3_qcom_resume() fails in
> dwc3_qcom_domains_get() or dwc3_qcom_reset(), returning here skips
> dwc3_pm_resume() without calling pm_runtime_set_suspended(dev), leaving
> qcom->dev RPM_ACTIVE while both domains are off and state_lost is true.
> 
> When dwc3_qcom_remove() later runs, pm_runtime_resume_and_get(qcom->dev)
> sees RPM_ACTIVE and returns 0 (held = true), bypassing the !held
> recovery block and calling dwc3_core_remove() with the controller
> powered off and unreset.  Synchronizing runtime status to RPM_SUSPENDED
> on resume failure, as dwc3_pm_resume() does, would avoid this.
> 

Known limitation, as in the reply to patch 3: a failed glue resume is 
unrecoverable, as in mainline, and the cover letter lists it.

Faisal
