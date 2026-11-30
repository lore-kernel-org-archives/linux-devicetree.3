Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043571;
	b=4MoqJd0S11CeNxR4AKlLuHlYyavBffDPTsCKyleyCCDxtOAa+F5B4aZJV/xnRhD98pTu
	 DAKpFY4AOoTU4x1vJzcSv+BimLtAEOKvL5O9DwPlm6dxn5mDzNKrBFHejmRokEmLuS8md
	 VdBC+y8FnCSKyVPaFzWeL+d/attfrDeqfIlfUa27GKmpa/bbRKugKkBranBI7mBKQdcwe
	 jh0ZgqKdOkpwgkciKsXYuH+cKqebYjxASoKIP3iPnQxidSSg4t1P3N8po6SXLIa6wpM5x
	 cFATC2PnmAZqQDFJSp5t1GKTuYcotanol9lLs/lYiDTDUfrjQQpwinXtFfZLduLlrag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
	b=u4EXNRmIsHZjpOho0U+/9HneWRDc85FA3UCNjFBP9ftktDtTcadE4Xgs6EwyAkrug06z
	 PVyejW1/Q7yqcd9T9RNaK59lwZNT9W5BAAFdJErqS682tHCIKK34zrFvx6Xa5FPP58lM6
	 65GINtMHI6YJsmmXt55zhjkwtCLHBU6iCprKqxn0E2xd9YHI8GsLSKhr+oOAvps91vJDZ
	 J3yojeSDPTbII7C7r4HsZHm+fOwTDxYMlwzbUjI3VjH7rhUYbaHCic3hQNFVTvivSkLVq
	 DvV32EB+ZSybMillRjasaIJ9n9ZeED/9Gi96r0ETt2Olmb5pYnFW4/dA5XK5D+iwvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A4C606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A4C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3oTK1431454
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=; b=JIgyH698NOHuFUk2
	Zgu8+bYMq6xvI9kxhR4UFwAti0HgZfKT7gg20WXMNlpEGJO9as+IMyQ/2uPiwXhk
	GXwTDCLz0vNRSDlfmRrMm/+is9ew9FKegDelCSOc8wUgmdeYmocW/HbRI/QCo7Gf
	3jrx/o7GvcnaPlxVQ1XLcE3UNSdIaTU5j10yq5Y4VQpSpLjkrsjRtd3j94M55hNe
	hBnQx/L1w4RLXRlizEG3BaYg/Y4fO5Qfo0p/LqeS1eXHumWDP18areWQajVJ1EOT
	kzrW82diLeobbB4DNPGybR5kcnIq2ainU3eNiPP021nwUwNssmL8pETZ6yy3Pbui
	o/RfzQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drn0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-86c3a053d9bso136054847b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043569; x=1796648369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=R3oZpqbMg05SU+I7pH/CxgelG0Ok9hWDMlgEthoJgcoLHBkHzal1h66O6DPWLEDw1e
         t0PFQtRV37uJlT4ItYK/9DQiQdAZncKDeyfdCyJviZUgxApg3a9SIy8HOuCME5jQWAUV
         v6PydoBubCg/BPybKwzFbswgj3C/zDFK899Cn1jqDR9bsvkJ2COsg1Wfl0C0CJP7NHqy
         MnMqT/D4+iThAR0doeV5yoQQdMHfsXtQTAzoBM5ouTHD10vTkaP7r7uGeI/XaVx6fGyB
         uUdPfn63llFj2TyOCCc6NwZsJJaOS+VU2ePjy+ZbLsPKgci7CZi09sCMBTdh+un06xgu
         ByGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043569; x=1796648369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=S5evRk+W9MGLaSP3GniwojS0BFRSE00ty56jx2qe4Vfmabcd4+OBRvCdCMf/+JGQVL
         qRUZAKfABdQAi5s8pRHZD8ZAZkfLV/4TnhcYdEhQNVVaGjva0RJ1gNmM+5j4YQjVaPt8
         cvJwk5I7PlOiBOcgilxZKBHC3Wtk3m0EVE9NBerRpyyk8PpgabOGrh1njR9oJtg1LsDT
         0JQZY54rXLR04DueoXsk8dIbRmC9hpJUBrqZZfz/0MXsEFEBhXzkQQHPr480oIRvXdCC
         BEZX1tVTjTWYf++JjJi1yTZGvo0nQ08y+kbhvgSbGgTwlBdDRKbCJ8o3bBrXaQoxgM4z
         I2Vw==
X-Forwarded-Encrypted: i=1; AL+hErEpPtPu1i7jgUwrziIsKMOsA2Ydg0z7WhNgyGL6NSJ30CxIEKZ3Z0TnMeFnH+ljhDM3GFsUxjKrGQ3x@vger.kernel.org
X-Gm-Message-State: APuU4Z/JCFp2qwXilvvqW661dMuZo5aFGCsbIp8AwSz23dJbabnj3iVV
	E29Nt3or2CgK7UZnIqQZ2RPSQQ7cWDdJIT5CYfb1zoW7rdZem49niXp/SAPs5YEB/olA+C+kjjK
	CwbjWiYPU7VH916vMq6bSecR0pCdcxZmVg8jRzULtGldDAyjfdfko/HeBUDp4PF2C
X-Gm-Gg: AZFdTZcHHRo9yj/WGCC6hGsCF8ZpbdDHPy+ukO0coC+kfTM8nZUM9uWFCyvFKerjZbM
	X8oaUclK3vT4GAgM9zhxRGTv4wg02+4zAcZxiyOaL9zoQmeha4/thS/CV+UEiPYHNZWdhqihe9x
	WnZw3c7vQAXo2xW4lKu2IC2NTLcUUu3xHXtNG0w0aAHqgiuGll7jkYCWs8sHiwyAfy+zLRoDjBZ
	OXee5+GaZVPnXAgUUaG3Sy+rLVmp5xjzksyYOGrI5/lVAmYn+vUvOKPW2pCapPAnhWYDfDpqFvr
	R5pidzXqNO/5pwm+LYu8KRoamnaiyoOQ0DnHkiXhFjql44TdY3xCTLqjJCu7SaWMBUoRUH//Lzl
	gAwSQJFXEWdcX83C4twB6m7Qg3fi6nGs/J+gFpKNRkA9bN2oIBazQf/S/AVnWEgmVfoRF7D7Pnj
	/NoFCH
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783667b3.4.1796043569179;
        Mon, 30 Nov 2026 04:59:29 -0800 (PST)
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783397b3.4.1796043568695;
        Mon, 30 Nov 2026 04:59:28 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm62914365f8f.38.2026.11.30.04.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:59:27 -0800 (PST)
Message-ID: <890e6033-dc54-4025-8d08-b0eca8fd75c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:59:25 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 3suxz-Gf6FE8nNZGdOlDpArVxqjcQJZr
X-Proofpoint-GUID: 3suxz-Gf6FE8nNZGdOlDpArVxqjcQJZr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfXyWJjNVv/2Uw8
 A28YL/v90fcwN8cz6+cwlCqLLYZyi8nbM4gMz8jXnN7x+l+nHuLVbzLkyrrAtMPF3I4yotfQTp3
 kLHbIJQQbp4Fp153BLorxk8xRIU0NexRkHSEfM5xfkL3aH24fwIAPLlsmE0M0L1WDspgjQLOjiz
 0mKtiCfjVEEoxexwuZa6cB+Mv8Ggw4pbJUQUqeXjsnyimxICgwfp5OfH1rGtVDXiWKDPJ9yJzL8
 7Yzta6D9Tf7SefbFO5Mcb8v9TKdeI2cOLaQxwGwK7exZVS8HzfDjTygsBptBGodzUtlWfG8nOLU
 ZY7ubNz6N1QvvWi6DEukFbwhasdfqSZW/kuDThHQXoQxWlJSz5+fYhxpLbh2u+EGxj0ygtPO+Xk
 VaDCS5/I/CMeIwJ8yx7R7C8Vgaq5vHw35Upm0Cdmpw3RVV8AMrO4WRIvedRWeOExCdHAbLhEmXe
 SVFy45VhLLupA04oDvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX3ECaTJ+2uhBx
 7wKI4bzB34f2DCU5VR6abxvnUoyJX/iSb/UAS8pz/3eLEnpWr9xGalOCpvkQImRbdmq+VAeENpv
 juQa2bqyCb3dSNV5gjVBA5R4qilNTys=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d7332 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.
> 
> ---
> bod

I would say that mixing these things is probably not a good idea, at 
least in my opinion. I created it based on the existing code, and I 
think it's a good starting point. Of course, I'm open to hearing 
different opinions and suggestions.

Regards,
Atanas
