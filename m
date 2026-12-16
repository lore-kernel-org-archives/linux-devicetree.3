Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425292;
	b=Wq3jUeDPfJb9P7oVp0VAaVUu3EbJ8mR0C384ZfdgBslxYeptDgx8cLQh6m0c0HO53eZn
	 r2EUHUiw6GHLksh5AusrNzTcNJMcAGDhoJ2vmxYAQUWQFj90aDhHULj7JBDsJa4zduP0x
	 6V7GdtAw5iutHNBxjWg/ZOmV7GuycNz9gt8MV96Vyi/0MCpV1Z9FqLHP2ZWL6Tk07QMJ5
	 5xaCpalgcjGrdW3CZvoPtyp+GCrgR/rxuYZhcpNT3TVzZzT6FuHWk4ASlxwaOJM/uzd0O
	 ACeROL4zWNJHLS73OdwZBW6fJuDFZdADbpKwtNvOrZ+yGucHePF/+SFFqqghKSJ96Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
	b=5CQe8wdnsaKNR+Exg63uzoRtLWTQ6SmIz5Ns1ZH2WLE3DDOW265Og0HYMFc08IFBb7Oz
	 8YeKOqqzaHa8fhbQB2dQs+H60ECYQTMsEZ9Ww6fx+VvyRIz9iki4rKVP7kZHBcBMTiskg
	 /MK2Lc9GMGucMSCYjOPENfkxg02yNichKtLgBFL3ULOl/XkEOKr/Ntst/JDVY5niL/8jr
	 ct2HzsLmQMUnW9urqL2nlg7kCZqkF5oqm/yBRd2myQyBSrYvUqtu1PRKcfAJPC/L6S5mR
	 znPMw9agUtiE6mW1ng11Gmrl/Ribxyi0/VgrWraUsYvB36SdG93N3V9icNVszfxwisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MsmQPaoj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9KmfTK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1EC606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1EC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MsmQPaoj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9KmfTK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6aJ3380530
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=; b=MsmQPaojtfFd5Nvg
	2rTMVFCmzzPX8n3p6kRKu8yDa9wphjYlxQvcv/M4pJKzB5D8q8/Rznt8/Ca1T6+O
	RfDTWiMDTXyYkVytxemwXIUuYlP2AqGeIgtRbYuO+zAatZwPRaOMfo0ekUIs9Bnl
	LAEtVMtxVXJRrJbB7uDZTsttvtlw4FQCaB++TL2wdKwhqxOCRgdb18/kbdvOwbLh
	Y/Lv7+07Omfpeu/Q8W0RkEjE0oLafEaH7O4Ln8NPqnRtr04GiRDZMqAf4DkmYXC1
	CZ/RjLvyAicj5J/P7pyZqO0lAMHdePcMaNlgB7ctMLrqCnwkN/prnLNty8fo+D1v
	SAeucw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a94q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2676801cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425290; x=1798030090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
        b=c+9KmfTKf9hevGTEd0+DiuKPgJ6dkSEfMS+Sc5DnUt8oJJLOl93c2JL0KG3wIy2VfD
         /UIRKkjREd3PyRK+QWmbjT/MjiBikKsMVHlq1b97jFD4kvnGJZdyLPuY9nSfvVOC/XuO
         PR1542pffWjQ8pBU0dLrY0BaGoaKCscOO5pLCYWeMgJvktm6mHXVKUSQvOrjv8po0+E9
         imIqy/sE4+/74LfrfiOhGgFGZip0M0XbO9FKHWs4f2de8paONZIWYRs4awbHxifY2L5J
         vDYPwRcqdpCCSlFmWOxy6BaeORYtxXxnv3zJLmkqQ5wsX3SSyuS+815KFUfoJuKp+eRc
         K4Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425290; x=1798030090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
        b=aCmW2Q+ZoR5+fBL6rElS7Q2PbrFQ8xWxHc/jy04DVsyXIzO4lcTvF+Su7jKvpARu4n
         v78G6N2Ae7HVoPDSERMwPlUIs28+VB78sjgKOWGCyHa3nEAGZ5BMjhPnUqfPVJRkv6Qc
         koxO1KHMfJf8b3znTT959XNtIKZg99n0md1yjxxY3GIONPQzdBEj1xxqgeKr0EqczVTG
         p/+wqr+4bonDUEGyTrF2BZq7Srfc9r2Zpfy6nLHuFSqGuiX1vc6zpeTIKA9iLgrynXfr
         gyouXV6k4QQjYWhT1l73KLozo4Tr8nNHUnHnUM2OuI0j528rMYHUZzGyrCr5pY4iYO1p
         56Nw==
X-Forwarded-Encrypted: i=1; AL+hErGh5OEqH0FJ8WKjrCFx3qACTm0HZbsrHtWyx8qD08Iwe48NuiAtqG7ZQodW3uE47HcmodsTgB/SeLPX@vger.kernel.org
X-Gm-Message-State: AB4q+uFQsy/gOnTLOp1ujPZ6QN9q5nUBlgUkZ6jpRgw8jEEDBiFhjv6Q
	YQ7h5gsdM63IwRjgLD2JjRaNjKLpCV9Q86mokpF54s8U45+/+DKn2tB7d6loYxIqGkWr1KrNl0n
	yQu0RKT2ly09/aru0yQalTU1HRvvexr1czvQ6x5vlyl4wt07XPnw+z0elpFmU8w/U
X-Gm-Gg: AZFdTZcUm6YLMJl6nIPjBbWQDXb//4VoOalNly2li4GEqYrQM1E8/F3/PDY+3EZwMsz
	h/LsgX/AGbSKEeM58HtH8jGa2j3xhaux6M/SKRRG013ZK/Vkow1Sfz5VH6dSjT4479i7lcRfUrH
	ra4TbU1oX9CJNsAYDwUVzj9vtc7RVhlSxIXcElB20umgPN00La08Sd1xjkjOytPjbAS9W7ujQG7
	PxyK8DQDkvztt4bnqodb+K16EFhIEtlBsEj1Bl1ugPgj3sWmUclHzsDW+Q2PL6+5QGUq9czrwYD
	RHAVj2xGq/zE8IYYfllXwBR5tPNEQI8gYdYxwuHNMXw2hWPG+J8nuHoX80t/GP94Dt94qrF5hBD
	GbTsoZJ3kIgL9pzIrH+9Fkt1B1tlbEVgFLSEG/vSHdj+h7701sFH7OohF1iPeh9lyGSaQ686yX8
	3JyZrm3g==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48028671cf.0.1797425290374;
        Wed, 16 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48028301cf.0.1797425289931;
        Wed, 16 Dec 2026 04:48:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm76149066b.45.2026.12.16.04.48.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:48:09 -0800 (PST)
Message-ID: <3ea44c05-0536-4072-b9ba-23bfeaa3cc1e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:48:07 +0100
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
Subject: Re: [PATCH v8 05/11] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106-08-dts-v8-0-d91401955039@oss.qualcomm.com>
 <20261106-08-dts-v8-5-d91401955039@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-08-dts-v8-5-d91401955039@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22888b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nrBEOW1yvF5CWuHdwYQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: nIkP9f6OZhGEdC7HOiFMP_vbUTDegIOp
X-Proofpoint-GUID: nIkP9f6OZhGEdC7HOiFMP_vbUTDegIOp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX3jNt7imcfdbR
 CwPWpxQrEfaB3Ivrc/DlmIUwGPbFRXiFrZIqvNCIR3hp9k3eq95IQXe9emjX1CQoVE3grpmJvHV
 f0xH/7/bV7BONRpqqVUIZIY72+/aWzI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX4Zk8I8dkk7wJ
 HX+Hh+vWA4zL3nv5GsUxZsXyZDmQ5lxtcd2YWSYQ19yXMVkgNKQu9Wm0XsKbOKxb/5dJ5wTAsfD
 hSfJClxnV51s5Im4zHO4DKF/F1yidSB/A9w6RFntWNXQGWqDfITTJZBn674EKrRytYldhmOwPTd
 mJr9/qNXk+ddgxyrW/w4pDZK0YHwoQt3Tizu8aS0PlBCVSTPAf+6L4CFkVdlaKaBoXA+Eb10K2/
 4QXfTFXNFZYdCHe/Z9yvfmGvqy0VKqa8US9dy7zmqbQwZp65TKAt0fhyndcVVBqBy/Qef+u2O3K
 +VxS1gxCZSF8Km7cF8L/RLauw3UCCfJl5RV0fnol6C/V9nHRfvnoftud3yuXK0H6azm6YA1/EV2
 BBzSnv0IKjhrDFLePUdJe5SPolU3NAglINKGu+d+zFEmmbN6V2C4w0ERWFeVQN3HLuW1dnizF3E
 KeTgwCdZcWwNlKrFNbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 11/6/26 10:20 AM, Varadarajan Narayanan wrote:
> Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
> all CPU nodes.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
