Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227133;
	b=ZeuBQ1dfzNk57EP4jjwTCgRN3HgROmHRZzULuqJjEWlI2HDqfEBPDR5REMqX0L9IzIP+
	 e/cimnCD+DWWXDugBi5x1rrvxs7QRiBZqFtv33W9Inz3wna0X5xBClHlgQRMeE9v+pY82
	 Zc82HyiLE97wCwDdl1UFmLFguU6y7urWH7cxv8D0xGQiBf1wpzrMJkx8m1S1EpEDk9sm0
	 rGmDdkH8Xi6ggJ8++00YZu7NXk7dSZMehMVcGlQrC1XQBm426XtqDE8PT2EtNMro8lpuw
	 GyvIH01NZp5U7ENWzT+dSrlUURM/8XXRQnhdzgX6ry7T6RkF6mwfS+AUX7rt5lwzUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
	b=OG4ujhYdzPumHi85KNIF+MPzL1ITM08hZPk24Ej27TaUcL8xavaVkRxQgefJLj5x+n8L
	 +KuFFu6tXEBzhUufk21NbKrT8t71PPggAoj/0CYyMVpLqDA45ZNWhEJSYhRnKeEc9bYoa
	 fHx7Hxyfxjc2ehzd5yUMj7S94LEQFpj3RBTSLram69Uvsd41wW/d6saoFcqMK+5eFlMBl
	 W3cqohlNUF2fgmS8twrS6euyrLNTzmqCRlYT1ecDKXtL6kBKWWjCMgWIXxsq3ppyl8NpT
	 F/t9l5dpIkoHuPKs5FqrC2CdYKNDedQqpHszSlzIYVEqNC7t4+O7mKO71pRqFAAeBlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HX/qZQlQ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A86606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A86606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HX/qZQlQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQPeM3414344
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:58:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=; b=eZulj5d6sBmw8BhM
	UB3GcEk+MmmV66y/vDg3CI5nz6nc1xg3NTZVa6qH4XjWKm1HGWqACW+oSuFanuJo
	0aE9z0KvirG906CgixxgBHwBGZAqM3wwJuVfanRs25AepPhbwMvyzVUX5ENBZX52
	jdref1la27MnMCYzG9bIPFFhyLJt3qn6bg0TR8W8wTC4PFQ3FEhc7Xrk36SnvFkU
	PU7fzaJVaFmVOSFnt2b3xvmYTef0ZR+6ePQf9tJICFfEE/gsw7JXuW5aexBC46wD
	kWKeb0rSp0YoGwKKiVLO72E79aodz8AFy//BrCkGRLy8EKQB3viBhtY0b+F5rBhY
	fgjQxA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9egn8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:58:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495a4540f2so97835985a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227131; x=1796831931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=HX/qZQlQbMtC9r5gSetQ60Eblwx0CGZ2vr9vjhTfkRHbMFz1rJJqHZZGlbugRdu0aB
         YuWxWdzrSZVSALBQUpSwFjNQw02ywAkFTn0kYGc3G2plRXYrmGBCPkF64GKYdf+cSVne
         DsmB+adS+0hKNqICFVAikCt9e+ZWo/X6p0FnGCinkdECDs+YdL7R0v6cDgWkQ1+g4X0Z
         qTw7VCrHLThAHeTpvtmu65S4Ta4Lhpt7v4XuyeC1tWceHhaeHUt9WkQgiN+L0mfZAARL
         VX9dpgR82pPbNp02xXiaCffiZPXaIFp85U1klirXEKQzD34SeVNQV4iXNm9dMnEKWk+E
         Ymow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227131; x=1796831931;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=EIyBVLxrEY/7vooMb8NoR4vf7YbEi1S+vpWDpjE9s0aE7DAcmd2IMWC2K1E3JKvaXb
         YCnUrGVWhr75XkW58LdZNfsOqTcA2a5HnLBiDMdiRcZ36N7R/qkC4BRjLy5eIk3HwHes
         OtpbsccAGl270K7uYOp/A+qG052lrJTIJte3ImhYcVRdb19v8LBtx8xBixVvvIhZK5S2
         4ddlZT7VwR6bndZL8mJaBrQwlquDMulu+89mNePKjCU/MIf0HW38gYpQ2uIg9qiP5sSL
         +4UZSqOKAjOEfDGiSDG6Wu6F6XYJUVIBjoXrxa2TZQ8oDBGPJ51yIKRUMOLuKzDsv3SH
         eSTw==
X-Forwarded-Encrypted: i=1; AL+hErH7nz9C8juG6AMfyxHhhlA9hJe3YsQj4an1D9CLbHVPG9XH+6M24PMo3oF/Tj5ZTHVhGR/HX+jDJlPH@vger.kernel.org
X-Gm-Message-State: APuU4Z8bCRb5oaxPmRhaIyuK5a+m8NsZ2Tq1LDYAsvjxGWnVtKUT2CRp
	9r7mllw7NsERCIWmQak5SzXZAiL4LOj45rvBjIw7szEoBrClZ+BVeVtOOnpLeZQ0jSEzcyX4/AY
	b+/ECWsaCgiwn/ZZ83FR8c/9PY8JadAUJ0awhW7dL3om3HpZyU5rpD8nzslp4WVG9
X-Gm-Gg: AZFdTZdOq1fCIyp4MeC3N0/IN5O/emqvp+xdtb9W651ZPCInKCKsT8u5MwyvGqQY4Aa
	/2mkQxwGfOO9je5cAdGF55b/k7mhDvUaT7HtyXME/3uzOrbnQpaImx1SQsJbJcdvHkbgZT4Nqml
	tgny2WGG3t/sQ5B1GLM9CC0itNb/gg59Gd2iqS304gU9apkcm9rcbRAkzPWQwoRPWczwKx90XHU
	nXXFIb24QPtpIEs6qrPGnjXMruBmpyBLjv5sAkBpht9C+l3X7dvAe908shFVLNuD7WD7MFFVIQw
	5YTDGRo3lGV9iIwQ2wvgvQkaeE9iUsI0xfE7ns+wkyiELJbF+sNHh72RYMpnbIVzB00GzBXa6BC
	i3/aOSJ3eT93ZuCWROfjqFsQpWqU7SYU6YFBOFYOLKh1ejySNQcqVRr978UQyLHJ98NQIGw==
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269382785a.4.1796227130705;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269378385a.4.1796227130165;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15953867a12.32.2026.12.02.07.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:58:48 -0800 (PST)
Message-ID: <e1f73277-9f5a-4afd-9e53-6bd75059b725@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:58:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: shikra: Enable CDSP & Modem cooling
To: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        gaurav.kohli@oss.qualcomm.com
References: <20260911-shikra_qmi_tmd-v1-0-96c1cca82f30@oss.qualcomm.com>
 <20260911-shikra_qmi_tmd-v1-2-96c1cca82f30@oss.qualcomm.com>
 <372be891-fa8b-4d17-a9d4-2d7becf1ad8f@oss.qualcomm.com>
 <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX/kAlO/FhuMFR
 8VTmF0YiyDtaZKkPcosvaD4NH7vFeMJFBB6tx35YwvsXtl9nJp0WO5nzhJq1eb4kfh9d7Qgrg7j
 2Sd7+rH3Mh5eVqCdBjvoGnOsgrm+BM4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX0HwLrSk0dyMX
 MAP4skJQ5acdCjb5t8AyW3DSnKxVrymyPYcYEOS64oCpxb8lSZKCJmqn3wjxvId+SL1H4QhwPHC
 jJ+OWXylnmcgyEiADM7LhZeBedmnBDj6p3r8bAUo5SXHXs3Bp0EUMp5xPD/H+OzlJZe/4HOR85m
 hzqCoKWPDr4JpoT5wKiJhlnO/u6fgal1hmue56qsy7FaUc+92jZ/TQhg88tv93lj+TTHEXDmUVL
 mxYoik3IeSzY4G1ZNqPS8pzupeP5suRaiCmOtbB6pnBy9xNxjOFhoGSjVTRBDM7+57Y6daMplS/
 wmIPyM6vrbbRJI5SSQeQZj6CP/dq0iHi5dJ2JCkY3m9A5la1kxrUcRN+1j9JCD/9KHU6gZJF44o
 oZBbTpDGJ1180kKn3PkVyyZWaARkt825l2p1pg2awEfvMZBKHg7vXs0fZajV8PJvQLIytKrYkoD
 73dSuDOFLDXm3ZeVTBw==
X-Proofpoint-GUID: nYLtUcFyXD3LAhjvoBPXCLTIH82GDF5U
X-Proofpoint-ORIG-GUID: nYLtUcFyXD3LAhjvoBPXCLTIH82GDF5U
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b10403b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=8IBfM4BFXQV3sICbr7wA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020063

On 11/3/26 10:45 AM, Dipa Ramesh Mantre wrote:
> 
> 
> On 10/20/2026 5:29 PM, Konrad Dybcio wrote:
>> On 9/11/26 7:03 AM, Dipa Ramesh Mantre wrote:
>>> Unlike the CPU, the CDSP/Modem does not throttle its speed automatically
>>> when it reaches high temperatures in shikra.
>>>
>>> Set up CDSP/Modem cooling by throttling the CDSP and modem when they
>>> reach 115°C using the QMI TMD cooling device framework.
>>>
>>> Signed-off-by: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> -                nsp-critical {
>>> +                nsp_alert1: nsp-alert1 {
>>>                       temperature = <115000>;
>>> +                    hysteresis = <5000>;
>>> +                    type = "passive";
>>> +                };
>>
>> No "hot" points? And no throttling at all until 115?
> 
> For this target, no throttling is required until 115.

Lemans/Talos has 110=passive/115 trip points
Monaco has 115=passive/125=critical trip points
Kodiak has 90=hot/100=passive,110=crit trip points
Hamoa has 90=hot, 95=passive, 115=crit trip points

Surely there must be some reason for each platform having their
own magic thresholds, but no one so far managed to clearly convey
it..

Konrad
