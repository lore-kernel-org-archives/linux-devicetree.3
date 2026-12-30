Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622129;
	b=zEfCBYpZpKzDA393JcvB3gxk2JI7hiLsoNEqj6wR5aXgfEp30+airV/d3VrQHLwRTdjX
	 0bJfqqrIZxcSkjM98Kj4elbz5B7jdzyKmiUG9DhIObzMCkNaQRi343PfIwx4QLl+/JR4d
	 WesegVyGQT3JIYTN1CLHF/VTb2iYQ+kEQQu0CmuA61O5wdwFM3VD+L73SinetkagI1UYy
	 HcuhZoGsDclSNOUGUoF07VU2Qs+cntMJbXJid6le9z0s5bFQ1+4n4B2rfBkGi6Lhp6kJ3
	 4A5sJNJrbLQr2s66t26IOS9c+jNEiy+MeKJ658ZVwQccsJlRHZFGm8Tflio6bkwQQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
	b=0oayVZwdpIzmjonRHwEMaglOJfazOMdDYok/ftAcNSaYlLAK68hhpkegEhNLkmGYf9JK
	 MHRieo8uddu7pKToMGNYfmhZwoFmMCYQ6c9YnJknJSe7MhWKcAMss8nYQ4j4bPw4Kvgyu
	 Wh0a5+CA7xtmt3acNQOSWdI/CC77host5+ZCpkDT/r6Qhz9gwEjluQHOHZgNNrrTBmHrp
	 6I3dFiB2c0BegGD8/ID6FTAGElSUfJonHA5caLfcNFan+2tieRRmCfl/zLIsy2qt+O+fT
	 ZVd6Ve+7xdQ5IKrjb7G1iRRKYCiRl+chKEexNvEDqiZczoEHrwKaGTHthf2SrOiDoyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YmYm/54r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kr7eJson;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65768606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65768606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmYm/54r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kr7eJson
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6agWW3308002
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=; b=YmYm/54rWdPz6In2
	4uDKGfIpRisSajw4Xo1j+C6iWgxvI2BskQNw3Ghszp9ckzePp434QoIv9OqRUjX3
	NEPjjUFhxt3CP3yAAgPNQEd51FSSjD9hOyxAZEC6M93oF4jB3MS3PAQ58RemWm6x
	XYZrff7WrmKCkS4yKqsYE2LG5CjIBTP6YE7aNQuqL7fD4jcZrSW1PQ7K65aH1lu9
	HMo62cq0H67EObVaauwpeNDge3PtmMZ2G4kcsnxwmSXWqN5g3rU7gMSZMRXnQpn7
	d55BG+fB2KPG+XcAb8JcxtVxqubL/eaR3DQJfKe2ZsnKkexyAPlLOWNFaBBbJcVC
	g+CfmQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt6t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:28 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so9591815a91.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622128; x=1799226928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=kr7eJson0iiuk74nH7FOcSinh2/JFzXPw0MSdhnTUj64NIFGk8QQmyR3/1ooPkUAh8
         URUDq43NwR67FamFWgcIwMjf89vmr9zTgfU9Ir6vv/LSZE/y2i7l6j4i0AiMJzfLuFOp
         iDZ6xSOHn5jjqE2MDX2XT7pkJ/mxgNVpUM4O9Rlp2a1p10Xjg8+STVny6D4JpXM+RRDk
         wGmxHmkEFv/0chmqPYld70NFP6tIoD2xMAQ7k10+ngLa1TI132dyzWy8pbiaa+ElkudT
         S3cA/2a4BDxMySkvZ3n880Nrs85NYr/vawqTKK9fpl+AMjckFLJSCtfkxaOKU+jPIOBq
         TZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622128; x=1799226928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=dlPA2NCjQ+KcVXwbQkI4rwgjjCdaTdd/tZU2R96mMW6EoV+MuWtcjnfMZq2NLswgEW
         W+5E6WCBrjCGNkE4EP/lA1gLOmrNM3Bi//4I18ZI1O2vLZtL6ipJbDhvR5XkK/PUn9HC
         BaWlq1lcICXN0gcR4oJWGHQr2eo2y+/eA2ALD/Pa42odwkO6cuatSBnufwrjnM5Eh8Iy
         idDP731daOOMEg0oWP07X8pX2VeZIJdrnban1SVcJRFYchdoBxR2KDl2EgfBheavLnSD
         FqK8wSRGZxJSKICN8n8T1TuXfeEoXY191epRm7CqMxc/MaQlkdpBGPzii9SlEfAWgKOt
         wUUg==
X-Forwarded-Encrypted: i=1; AL+hErGYkrw9UVA/j2f00F3zaf7x9+OeVZI+o/n8f0AqFOW4mZlOFDlE29HKQ6PPwyhOMTMYGXZE8g1X5RR2@vger.kernel.org
X-Gm-Message-State: AB4q+uHLBAcKOPMOCdkNp2MWICjnOrjTwQ0Ygj+WOeBGBFjCKOInFZ0L
	qdwRFSFlisEYh8iND1QuD+7qy0LOZpVvpOZq0Qkh4iJ4DCTJ2cFLffWM2fXYPoSdZpxnsvbN1et
	zwLF/pl831OwbUY6X67ajjHPnB/7NiuaTHhUHwV59aoeTjSW3IbeESW7vunDj5iLj
X-Gm-Gg: AZFdTZeSyqYw4s1LLMwNRwNeyrzgBdO+XC/ctJb9qxT2124P4c63mRBZUglG8pmE02y
	LGyZ45IFMUBvlV3kWF8R1CEf1UO0KmoQlv/t+I0sdq8/JYoeW/sbWMuLagGEBXQPw9hfkjpeBZ6
	DEfKz/VX8NwWCf7xbSjxcgS8CmE42h8eHyjs0LKyQ58L+7z2YUPQFcUopQ3RYWFZhknxdtTdpvK
	yExZEWiijDNHppLWCR1ZEJyjoo3P/2xWngqiOIH8LWJprMm6h2cxAVdL7Utj1HJj5S16eFELIx2
	SUWLDdgQ9i23wJP64d8LWjxks+MhuawQ5tFRxacTTC5gHmij5KwZqNDpyCeQYANgu1+A0z21GJe
	Q/S6pAX7D7PJmFW/B5O6snJtRdy51vtLAGuRYZEMgkkQ/54WOmm1kqp9vrntAFJ1Yq6w5IozHXb
	k3PC2O3o0FIHSuSm4=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926200a91.49.1798622127811;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926183a91.49.1798622127279;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:26 -0800 (PST)
Message-ID: <26548e89-dad8-432d-8d4b-b68364df9df5@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:23 +0530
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
Subject: Re: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290508@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXyCY/pI1KFolC
 3l95BX5wTfbfDxIvNdlSfWDLCSkkHwD3gINTKt0JJEy1766vh00tmLOF0nn0yZWeVH3P7h+RdZ3
 zhXs+/clYWshRY5mR00fOF3hMqtrR+0=
X-Proofpoint-ORIG-GUID: x0d2TQi1Fnp7yaS7JSZf1BmGyIU0s6Fc
X-Proofpoint-GUID: x0d2TQi1Fnp7yaS7JSZf1BmGyIU0s6Fc
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34cbb0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KgLFhj1lbkuSEzu9UogA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwhCP74Mt4Yre
 AzueU2O51KzKgNlPVmVPovqHJftborfYJtJDFAwpZ9XkakEOyoRFsFyWNzPm0N/0DnjawKpm+Ve
 oWe3QVkSNL1vAhF7RMWabV5+W5dD21LIfSKSR5j6MuTFnvZkmPXxymK0KCfiylKAwOcI7yEPc7A
 v9ik/iAGKliepHchkLouyUXEK/iFWuUCgBPbT3lXRuN/G+5ZozzDWEk9QxWwe9FWMfojJMo5iUf
 5pFxxhjD5kZPusOPdrKtTmQlbAtwWBhDlKtP2l5HeaPChgUxoIt8Z2Av0z5MckcpoUeZBofB5bY
 J0+9RPmAfRQlLcvdrXiz9mdMDsKrxX88KiEP4DKe0oNaDkyWoXTTqr7nQhjm7rFTUKmRSuyIhQq
 wv9Bekm2IA5TPQF4fV/ZUodudOmregbV65H11dbRVAB/HUkgd7HCr9cBR5GR5jS3TqzBBUCW10j
 5CiO5szwZiG0CBh6Nyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>>   		return ret;
> 
> [Severity: Medium]
> Can runtime resume actually recover qcom->state_lost after a failed system
> resume?
> 
> When dwc3_qcom_resume() fails in system resume, dwc3_qcom_pm_resume() returns
> early without clearing qcom->pm_suspended or calling dwc3_pm_resume().  The
> device stays RPM_ACTIVE with clocks off (and possibly in reset), so a later
> runtime or system suspend can access unclocked DWC3 registers.
> 
> If dwc3_qcom_runtime_resume() later runs, it resets the controller and clears
> qcom->state_lost, but dwc3_resume_common() skips dwc3_core_init_for_resume()
> on PMSG_AUTO_RESUME in host and OTG modes.  It also leaves qcom->pm_suspended
> set, so qcom_dwc3_resume_irq() ignores later wakeup interrupts.
> 

A failed glue resume is not recoverable, as in mainline; it is listed as 
a limitation in the cover letter. The recovery here covers a successful 
reset only.

>>   	return 0;
> 
> [Severity: High]
> Does dwc3_qcom_resume() miss restoring QSCRATCH_GENERAL_CFG after the reset
> on controllers with qcom,select-utmi-as-pipe-clk?
> 
> dwc3_qcom_probe() keeps ignore_pipe_clk in a local variable and only calls
> dwc3_qcom_select_utmi_clk() at probe time.  Power loss and the reset wipe
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW, leaving dwc3_core_init_for_resume()
> waiting on a nonexistent PIPE clock on high-speed-only controllers.
> 
> Saving ignore_pipe_clk in struct dwc3_qcom and calling
> dwc3_qcom_select_utmi_clk() after enabling clocks when qcom->state_lost is
> set would restore the mux before dwc3_pm_resume().
> 

Known. The restore is carried by Filippo Falezza's "usb: dwc3: qcom: 
Restore UTMI PIPE clock on resume" [1], which this series depends on 
(see the cover letter). It has to run after the reset added here. In the 
next version the SA8255P HS-only case is derived from phy-names rather 
than the property, so that patch needs to store the derived value.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
