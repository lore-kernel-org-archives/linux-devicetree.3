Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599481;
	b=kXOTYO9lMykwPhG8gcZebhOsk1rfFfqUsHgjJ+db7is0tofgC66WTgXv+yMn5zxmoRKu
	 99xDGClrc5H01WK+NUpWG7pzfz1YoObu0+Oe8GWdB/aVKaJQdbGg4tuCK5hOxo2xcgsj5
	 H5hy+cKrUf/19tsVOjdtEBw1eU+8qqX2764CNWGZhM9FSR5aFHVBuQ0eOC+53P3oYZXa5
	 0kVvlpTjjD4FKSYSIqxZ/Ogfu9Wx9mmv2ZM/YR/k6tyYjKJIq7UeEEkya052V/8BRE6KO
	 kI1iPEvKwSLAHTekzqJrX69c1mNh2gsS8L8IfV636XyeW1Ee5ePo/cjGI4JFlRSwaLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
	b=WAdlQR9z87GqWHVMSHNyyzI4it9LhXmLrw+meWuE2LWarw5+A+vJLlFf691J7/vVRmaE
	 Y6YmjlO/a3sTeHt8EMWKL6C8d9HjCoaKzXwTPA62SZnBxQ6zQn096gNXrC4FJqtbVn6Ne
	 ikz/B9PqLgyKK7ItefjpdzxJT0QASzl39WrSlAi3DEls3ZKc65JGvuVRz4ni1Z6aP97vq
	 aGHdCiyOLVR8JkdrVGAyQn2Ap3zG5AtHCVfTjsF4QV/vEmYfAB9N1CRGNBX89EH2he9UO
	 LN6MnFdYBUASm7f5B0ShUquEyE9KeEJ1o8n3CBgF7nUGacCCcPxZlcbMiQZaDjqtNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GiwWWFHr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY3BJ6oU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04605606A68E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04605606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GiwWWFHr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY3BJ6oU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx6Pn3972076
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=; b=GiwWWFHr343/W5ab
	4B7X00RKtLOBPTyaQ4Bm+c7K0fsoGns2YyDs1E3q4uq+YeCWUq1Grr4PIJ2RW+88
	S7AsXJNxGzy1ar+2a3Ueg3aRq8u/AptAdCAiuhfjrRKZi3agwdBIV9hQlL4Of+zI
	qZNidstEIqtt2bJaa677wvUJTzIEp8mTrWuVnAtexqlRBKIpY6rhkWyIIQa/37fJ
	Ps1mnWVE68EDWMGge/NtfVRbhEFK7nePiSD63j/CkEeNjTDzPhaK4wQ+dUB5sMMd
	bNw8fOmQbqM5x5TZMRn4312e59No7s851/oMG9dazB2DpaYxVuGahHruBSwCKptG
	wuxe4Q==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang1mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-73a1cf1638fso39763137.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599473; x=1798204273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
        b=XY3BJ6oUNqQkN46lTQaB1TvWKHHdw8dLopLI739/pyQrtzNh7nRl63WWr9POsO7RoO
         wzVOZjbGpMLSzSR48YF6djV8zs/0lUZaZ3RTP7TNZ84a05LYpCZIywrjy5tc8rMwGWQE
         QVQPPQHURPawIMZJdOBV1cmZS5tyAamnMTouz4w2RTTSxt5vLtw9TtxTS+K9goy6pPFk
         00Ekr502+wUQLlTHgOTSzqDL3MfJ64SxuXBXE5+/lSaLlKwo/zkYbEOZOFWuTyV/Vzcl
         NWQ6/2Xtly/IZRpfTfC2y+izA/hXIh9EEgmse/G18bL7CondimRpOiO9BwLxI3Pn7l0Y
         Z8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599473; x=1798204273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
        b=MQlCZrvN7YYzdRNFZ3/iGJyUHblSvLBvyiVjaPB48Th2hgZzV+x+911ux6qJgY1jyk
         UNS4XyaJRwJ4km4Pn4tiyzx/+kApndDBww5xVScRk0ic1Qdz3JrkHihpO5WxJObVMz6H
         TddxKeEg4oLuZYewNjQmWhLXyC8jIaWycEgF5yV0VqVlqHg3p4qy1ab8W4IaJ+1icZci
         lnojgoUK8B0SwPg28wF2Shm4ZiGSWqDHAV8MqMGfuRwBUC5FFuLjnRsJ6or6V3lEfp2y
         xlmT0jfYp9i+9zeX5ODrE3D94XK5GlWSonK2Uh6dV9gKI9r/I22EvCe741ZThJo5Ae2D
         dwig==
X-Forwarded-Encrypted: i=1; AL+hErFYuKOuZNyVyjxlvd5hWsEa6evxhYJS0lGrFTTRKHQyjtHa0wAATZ58jC4QBSN6dOnL+JbDWGxFGibx@vger.kernel.org
X-Gm-Message-State: AB4q+uFvrQSebhsnPGhQ07Io4AhvR9TP+tlylhf/oYbOz+BsByMxbYWz
	ywcbOeJJ4vXDcmYE7wb5qk3zhZQwfsOWYB2XAeawKsUGPg7GCrUI18qDpRAOV7kyOgj95cvBQiR
	0gc2h7zyvIJqpSnv9D8+XTVUNEyZUCWB48LrCXGYxUpkCT0SpYMZNvqUsHFPcqLtcvz5nNPnn
X-Gm-Gg: AZFdTZd3fLfw1hpChB9NVE0Qkg3hgmUNev8dYBugn1krDxzmafaRfRyzdV452FfaV6R
	tI72V/H3Fc2VbBmqSMFh+6aMnysEgFk4iDFxEiTrGyvtNm5/czqZbkP/CXtGBTP1m1kLRJHqlI2
	DXaOPuvwP6rPXQ4er/UZdfL5EEGrTUlo5qJPNVuJwg7I6x7UrMy6whKNXk1DJsdplnDsIN48uZt
	G8PLTjUw7nkWT8X6mdwmBQBbAnPyiQ1M/eT9WntkePnf6xdmdQdn6dlZAZRgaB6ZuirKk5DNB4J
	gSnYfskyZQt1u+RGAXfVWEkRAgTOZnjYII4NxP7oKZXWrc4oID6RomW5F2M2I52sHk4GrOV1yZr
	V52siu6dHcVsRpa+T+l1Fh3mdXGrIGBqBzCipBNmlxW/ZM/popZx0RRhVPKHGORVZwH2vSi2RZg
	o7+pa2hg==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2724146e0c.0.1797599473260;
        Fri, 18 Dec 2026 05:11:13 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2724121e0c.0.1797599472838;
        Fri, 18 Dec 2026 05:11:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160134366b.23.2026.12.18.05.11.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:11:12 -0800 (PST)
Message-ID: <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:11:10 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
To: Raj Aryan <raj.aryan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <8ddb1fcb-5d16-4a58-8279-a8f574021626@oss.qualcomm.com>
 <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b2530f2 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fnr9FNEcw7MFidiveuQA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX8PPv63XtYnYp
 uAqcBLyt+X2cKPdeq+HQkVlg8FnJK4FsxuxkUXaHDLrdcdLeL6NwiHwjwRh+O9vrRnHxkfaK+9Z
 KNrS8q46CbW3PKAT8r3fD7Rcb/eqn17YaaCFF01GS4ZuCBT3rd/3lQ791gmc3D9/GVDAFj/Tjwe
 AuCxNysG4X4CdlQdTcUwezM/U8ZqCtTZ4nPfqx8kqPoso/f9oCqbCnzoRLEKcyM7P53g14YSQXW
 K+LJxwV+AslHag/XNKDRvjkS4/K+LFFawMCev7twQ9a9XkFgOEzBKGCuY6GBcHWhnox289FZxYv
 RqvrSYl8hxVVn+M5Er1u/+2X7/EszfMJIhVJH4s2F547w6it358gnA9u6YWiFFr+JnUqYWXWRBq
 q4ZZDSh/+ACvYcyTcFnehXrQa+hQ+HEejNZggjUcbXe3mmtevW3LoAmaeU2Gn25Od7/7bOL5pSD
 dO76puHAfAXRJM0l6fg==
X-Proofpoint-ORIG-GUID: TGyWFW8IqqxkUfrcjvVzGyiAQkWkB2l5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX7mCmDhslzBV9
 rS1usdL5PVtiplddf3m6f85NRzKFdC/yHtdI4srN45O3qqTRNrIaRr0SydWDLR4zyegAingHJKN
 cT3QHJutR3bH/wvN1xiX7nBDl7QT0w4=
X-Proofpoint-GUID: TGyWFW8IqqxkUfrcjvVzGyiAQkWkB2l5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

On 11/6/26 10:13 AM, Raj Aryan wrote:
> On Mon, Nov 02, 2026 at 02:06:27PM +0100, Konrad Dybcio wrote:
>> On 10/29/26 2:47 PM, Raj Aryan wrote:
>>> Add ADC channels for msm, quiet and xo thermistors along with
>>> their ADC thermal bridge nodes and thermal zones for PMIC
>>> thermal mitigation.
>>>
>>> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
>>> ---
>>> Changes in v2:
>>> - Moved XO channel into pmic DTSI file. 
>>
>> You only moved the channel, not the associated nodes, please
>> complete that.
>>
>> Konrad
> 
> This change is specific to agatti QRB2210-RBI board, if we move the
> associated nodes in pmic DTSI file, then it might get included by 
> other board files which might not be exposing them.

But that's the point, the XO channel will always be there, no?

Konrad
