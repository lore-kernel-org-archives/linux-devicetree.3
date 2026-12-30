Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622124;
	b=gC9usD+a//sOmXogxLhaQNx48fxSnAg8ur1/83uFsI2184fP7YEDDHLuIrz/H19QuQLf
	 FcbTfXXJQyQKsxztWBE4TMTNhAfovomBWKMdaFxWpOFyReWWhqx/0gvZgFEPe1vk8F9tw
	 hPPGS2ObQxISvfMpblNYo6rm82CR5v0n3koX2hGSYYoRMFq340RJcLU5JeKVARQNaLi+A
	 glyTJFi/ObWnwK/KV7lgzBAjvP7cdOV57BKFAl2aF5Yv6fcXclzofpzy8L01VF/bLYLuf
	 ZV7Tye0OhsjRpgMM+ug8Pg4LZT3fb59aWCyeRtlJU63taTRr+MPSY8ZOwve3P41jY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
	b=0lKDg3AtzV51xknkSHoRBXFIhy1Sozarpd3HX1+Fw6Z926SJMvqwLufUV0z5OprNeELi
	 2gTMmoJKt3gpR9MOtQN0G0e1dGvKFWwa1R4Q4SWkH92QH783Jx/x10T3DgYg5om1MWPk/
	 Kq+0uC1W1hK9/skbloE+gM9yXI26RWlVxnkpHvw+xCTknY97sOmOmkI3fW+s81ZqocoL1
	 9/wHkOlm+QGDRa3Zvs88t/su4AFlmCwIsya4DCNGXvRtC/fNZSeSInio/dV2ibcdYMCp3
	 vVIRx0ccoSnXeHmMzPBKNxGV+o03AcaskAnrNS+8dq6lJG7XaqkABEIQQpcvgbtCX9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIzvzV0G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B040606A6BC
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B040606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JY7D2Tdl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIzvzV0G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a6Z9974958
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=; b=JY7D2TdltW2ipoYb
	VjIFsyBTVAktUaF4UDzk7mrbY7rKFNC7+fW8YLgTkKgLgoZZV2rm2eVv0xCFiFmn
	N7wCLHPYqD9XiaUwuB50i2VZkN5NX1vc6a4SSH4kWdwM6xJo7rfS44CcoN1/4b9M
	4mSY+R7ovgjA64/yMSJ9EnZKDutdKaMiwYwuNL5Y0vXzXKLSUIW4tlv7rn30OXGE
	XYkti0tqRnELtvhc7DdQo2VW/pRLxXD6lbkUrm9RBd1Ejuq4NU/+/hkz01xin+0u
	3oqRmuW0tJxaXJ2raKLdv9JLM9fyEKpDTTWu2o/zb7l+9RvsaJAMOojdft3qfbuB
	7sDTtg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrshe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso9326789a91.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622122; x=1799226922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=jIzvzV0GUXU0w+UUS/dC1yKF9ppH0DdYpuz8rMg8damTOkV5p/P3HsYSX5jRrPdoXF
         WL5ILHmYh+jq+IdMCy7ymBL+r9iSJPd5aSUJ3NybOSaiLTZCW1b08O8+rleJ2JO6suNk
         uVO8w8XnDjVa4NuXguFwu5OsZ4WiWmadsLObNFNVCpig/NRf2NrqU255Vy+Fhcg2RLrk
         mTEE+nKSOAPujJSjQ/KKkhZKa8HT6egDVNLO/oj+F10wOlh2jSkubfFxXvLOsN/Didix
         jI1CW2MinY81BzI5v12LUsM+CbeeIgVAM9scMw2tBwBWWLrxJu5f7SRwBVzAm9eSYMpx
         Yy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622122; x=1799226922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYLVt2tvwBVZr7mAbmoFBTNEwusZxVEX6uvpU1TrPKA=;
        b=QjI/C1cqsOMIB25nv/4IvTZifwmFGSJx6YJEBwG9tZwMtfKWg/LsZ65pOs6c5Zodx1
         MduMunWZUe3GRz41wQO0rrkXb14a5kToXOIsP+lg56PwJV62NgExDTRSeFrsewPvS8A2
         K2M7pjRY+BY7/mbkQn/PCNK93xJqKdGOQhR9yyBVkNhs4StpCnL4dnyTpDzObNvKpsZZ
         tY9PxHD3OlpDSwEetPKjL2KAlFL4b3Wn/e+w5h3DIg+zxsQKJcZ5/+ErzZkQ2mH11Axf
         vSCDNFumyj6yIqV34dfjNoyWto1KC1VmBObuX95BW5LDGMj7cJCvD9JZk8uvG5J9D+hq
         A8wg==
X-Forwarded-Encrypted: i=1; AL+hErFQqoUDOqeBICu/zFRoRYuiUAfZnLPGT6atiSHrSzVr4I99nmAKsPOG67QTSFNGqo4781buLsHg+FXI@vger.kernel.org
X-Gm-Message-State: AB4q+uEHte2pHOhZWwckraipVHMspSim3rbrutYZpofDSydK6/9gSabr
	QBdTNVEamVJCa3+3W1O4iuc2EAtAImX7uUW+GKVqDhYsoX+rNL5qQnkG4KHQTzaMGOCTiAGUYYE
	A7gEgjx+A3ijPYGHHh2lPb/Vh6Vs1EpdESSlmL+LaWckKES6lj2BdyzV1S5OF4vWtawHPth0n
X-Gm-Gg: AZFdTZdMIlzrZBj0KW1E6LGb79KVhlzc+TBW+hwxzgYfiJI02BZFoQZ2yy5b2hUimaa
	idlCTdqHyfvavnVJzOAWYt95m5QYcfrstGYX7Mdyy8uzQKKE2Hvx8P1mj3x+G1zMJN3XKlIrb2q
	dVboROXlg8VewKszwY5q2OVJqoPmnouAOrs2c512NBPFPLKOEu2m2LJuSmhGjjxlvGNUqapHId6
	GxHkXEVuqWhTTZuhH8JDJuM0/x3VY/6KWLAwnkxmNEJS3gG2eu1aXnU4gc6JRpIS4U7jrNp4RSP
	qhP52tvYxc5mApMw82pELehRVOCZsNrbyeLqLAmrcdcMRhnzaSh6fzP0wyBYpViqRSW4COpvKz6
	yn6mglyHT1sivm1haxmejLo4h+YszKdjkJvsseBkzqaqmfz+SputAJYogBM1+Cj107pBKWgtiyT
	8cWe9HEYU9lGaDf30=
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498281a91.21.1798622121898;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr20498268a91.21.1798622121397;
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:20 -0800 (PST)
Message-ID: <e6c3272a-1e90-4f74-9871-edd358ab911a@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:16 +0530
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
Subject: Re: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290513@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290513@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX76ApzynhLG2c
 N3N/oyB4PS3vCy8yrJarf8yI4rRn4/CkEd2NqbT2hEnfwphYG3LatKt6174zBxS8zWsHDVVPLOg
 DEpgEPSwAhUfD4iGOiEGwhSSSP3MV+M=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34cbaa cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cPc_VquWGQTzqMiZBr4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 8dBhubHv0M5B6nGPrC1XGYsCifNiudPC
X-Proofpoint-ORIG-GUID: 8dBhubHv0M5B6nGPrC1XGYsCifNiudPC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXyMfAIUUYJTVU
 rfEmXuYbGykQP6JiVjQTo33XUeN51C4R3XdvmMg+xS2Lby+Ji1qqykzCPW+9JDsJkZdst+pzQcU
 XfZh9ZwviRMqV47asEVsIDn7UcvinE8dTBKEsK0d1TZLb2M8SBz+3wVdbShFYYBmMXstpaU6nT5
 Bu/9hC6yyM6fQ1d5BXTJzLJAtV+xItXAXtRcM7T21CPyapEgTPLHgnvOXCqy9Xth1x6ioqCSG1A
 /BaDZQyhVaG2NORYZYLNCfxoiLDAlXrWLR+3OJH4t5pBIrY2etWMsy57Ep6Rz+dJgxiJeiMBmpS
 4c1KhbVMpGwcB/HZk/b1jmoABk2h1eWjRBn5gbMLJWtth3Iepl1NNbxuEHvLHpLUhVRqW/Uy7Rd
 IEYDE+feTk+Des3SwHdKb3rSxVArXIXrIE8p7rjFYAi2RaWjqtQR9f6sy+ybAYcJvs1kAGqrkgz
 igHQylMnxOCt2bZHJPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:42 pm, sashiko-bot@kernel.org wrote:

>> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a bug in the original wakeup interrupt handling in
> dwc3_qcom_resume().  Should this include:
> 
>    Fixes: a4333c3a6ba9 ("usb: dwc3: Add Qualcomm DWC3 glue driver")
> 

This only hardens a failed-resume path, so I did not mark it for stable. 
Happy to add the tag if the maintainers prefer.

>>   }
> 
> [Severity: Medium]
> Can this leave port->usb2_speed out of sync with the armed DP/DM wakeup
> IRQs?
> 
> dwc3_qcom_suspend() overwrites ports[i].usb2_speed before calling
> dwc3_qcom_enable_interrupts().  If a resume during __dwc3_set_mode()
> skipped disarming IRQs because dwc->xhci was cleared, a later host suspend
> with a different USB2 speed updates usb2_speed while returning early here.
> 
> On the next host resume, dwc3_qcom_disable_port_interrupts() branches on
> the new usb2_speed and calls disable_irq_wake() and disable_irq_nosync()
> on a DP/DM IRQ that was never enabled, triggering an unbalanced wake
> disable warning in irq_set_irq_wake() while leaking the old DP/DM IRQ.
> 
> Moving the dwc3_qcom_read_usb2_speed() loop into
> dwc3_qcom_enable_interrupts() after the wakeup_irqs_armed check would keep
> port->usb2_speed consistent with the armed IRQ set.
> 

Agreed. The speed should only be sampled when the interrupts are 
actually armed, otherwise it can disagree with the armed DP/DM set. I 
will read it in dwc3_qcom_enable_interrupts(), after the 
wakeup_irqs_armed check, in the next version.

Faisal



