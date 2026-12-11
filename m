Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998294;
	b=K9L8BGqHLfsW8kZmRxG77cfajOIKy3gqMD49PoE4AHLRuRLzWf3xrJDYa4AjpCmnZFlP
	 ZsPcf+Gtn4n9un9dDE26XvnhAeIgCAdfJLDvh7B1Wg/tnivESmLXZwvJ6O+aAohgn75FA
	 az1MuhBgYC4qUVOm2iPDOqGeNkYMSUDxMoeuqGRdhX+aMcuIEw9jAl0GTfTAnvQjP9E8Y
	 CCtVZsNL5jtUPS9NFiUMJH3Tz0gihyWjP6bOqt7uLcDFhZiib342AwKM9/EKZNDtPYAo1
	 +xE1QVlYfDbejiIG2CAwZKmyz49MbOvY2O+zLmiJ3hdnAokDDNnI70Zz5HH3TY3axAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=;
	b=U9Zm9Df46p0WkaW4EviXOTlMYKpDrOu+BjXojo/+/rnUj2tQfBrCa4KlxqwkciEfZpq/
	 uWHs9FvqPgkaimsKVrYYzEw4IpFBg0Hh+eaSAXgcHdGmDNseoxoFXnE1qe1Itytg67o/U
	 B7GQGmTLd+UA2K0nXWSEjXyhO4crqzNm0vrNSgpZ/qYNop0AzMjARqXaRde21VGKvjEGh
	 n/e4H33uAx2QtC/U4ECUCBu5cbJqwIIdmB4To09KjYkWUo/L32YwVdFj05VdCrrbLbhLU
	 mEJXFUCtFHlitQnCJ+BCNqYmgPpWyv2QeMg38vwI4W1Mq6oDxZVRzRYZjrHpIm2dqog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8UDQjMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNy3bUWS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29605606A68F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29605606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8UDQjMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNy3bUWS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4MR130731
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=; b=R8UDQjMFKUem7bLG
	LuT4Nomp/KFs425jDLXT/CdF3cg2wNAy/G74yjjCfvqzXFzwHw+txGzOMz/WkMy/
	BgKDR1cA4sAGR1QnnJXwaaPoLt9Knk+DHrcEpNcfDB/y4roCTExbRvhBA/RjalVm
	I9CDc35ljIyWoS/NZudDPgUQQ+e6dXi4WQnKag94ebVOaDEVkgQutT9BXKLHZK1T
	Y3LQO2QXSgW+sF/aFy4PskB7oGTeqzSqB0zp3D/xMRONuCFEMFFfOFEo4h3d+8K9
	7y261uhFadHeFkWb46dq8np4YBR74cdRXdyIV7KOMUT5dhq3SAkKmDB4AyCee3r5
	2eNkFQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hjqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso10096585ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998292; x=1797603092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=;
        b=MNy3bUWSDjl+ykmCxBp/3A2DSZkVlYm9Q60tIO4jf+HKiOezV+1Veo7Z1GfOXBUiR+
         G7lB2gPTW4oY7dFKjFot85NTsoT/rZ6bREDZXuAbE2B+sDhWADuObSQM7TzYfnOuDT30
         itHDgMh8CLKUQxQDQQ41Hyqhdfivtjh4U+zzSVTdbVxvjhUoAt0Ix9SqZRiHrPWW8uYV
         Lx/LqAaR/IjtuvY6bx0EiVWPQ3Oia35JhReN4rgoHRiVEH40iFhp1zhzWU2msAb+x16G
         0BoshLxHlYrnpyMysVKmhyr7K1Oxnmr/V9FNaZwzJ00hAzmOl39NB+vNx3vAHBeupABN
         Sn0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juthbt+mhd57alspX75adgPVZcRdmPZXsnw+YtRuujQ=;
        b=xQwjkrSQcyQBiZ5PlbKlTdErIVzf4PHfEa8QcSmERN1nmdLnwKCzQgwwl1XWtmcWUv
         TtYunekdq6AlFA1A1jkjhqpkWYfoUacVWu4AqCf/XlLyd1ejMoNjSTZamT+VUgWrC1I8
         3lPGLZ8RDhefgJN9BfzYGCZCtt5IE8AsdO9wf32GxCwPc7Iut8xkD/Nn22SMOKNTXjp3
         JVyZIDdoP4fwywVAVI747LtDrqBUnKHBCgVF3G1Zr9EYcISxs+NQOwjHOl+6j7VMOZxQ
         ctKS+Ke8nWvvyvVUmh5u0LQS+fE3l1aOwh13nIYA7CiBR17VciG1cXezrGIsO8gqJhPl
         tGrg==
X-Gm-Message-State: APuU4Z/JSaC+8UWAUPa/9JKzaAhEkiVYlr9JkpumqDTYxPe4OTAPBz3j
	crGUpp4SIR/HdACj5xhTKW78LEmAYTeFt2KL9ELOqcdZ/zSWYcibfveTQv0cBumR3P2VWchvUUy
	Rs/1+Kvxtdz7THGkoeZZWuNLMV5lGEMwzmm0dIhGt5quV242LwrfYDeQ6626uxVI2zAgSdrGU
X-Gm-Gg: AZFdTZepfL55vHhUVyH61Y2ylDp5YyUjmW2ML5K+kuia19GdLpVW7+OlIU57Cw8A5An
	2yN9u4NlIRzShVP8vYXJhCR1JvLsahzNUTlEAqpnE+UirNDKHLnKn69arMV7x1bQJ+HWzRg8p9N
	da2bZwtZ97ffHGa5bazPkzXNbZGULOQL/3wm3Ynt3AOdoDuMCRw680mANUaxcYF5LuWCy4iaHMS
	j0cJUXw9PXN7zaVDjVVdQTO+cwx3UOeMJfaunFuyov/4p7YHCb3mHjVWJjeixBoAXJCeFF4Jlvc
	JmQ66AL0RJ5XZoCoP9yjLoMjzi8lm9h8itPdFRjhSJqPDxHwTHZ4cbgNazAE4EXU7o53rjI9fMK
	vm4jGFvW3wV3rtECGTmb6NWoSeFa5cGRk3Tmvzsre8vjBRZYa/CkmVZ2mc95aYAgW9Bs/RyNM9k
	65D/RuPw==
X-Received: by 2002:a17:903:350d:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f47bb17c80mr25183515ad.64.1796998291633;
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
X-Received: by 2002:a17:903:350d:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f47bb17c80mr25183225ad.64.1796998290965;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976634sm19091575ad.21.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Message-ID: <ba4cc75d-eccc-4bac-ac9b-20a8704002a7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:41:28 +0530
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: glymur: Enable SPEL powercap
 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-3-168697736e95@oss.qualcomm.com>
 <sashiko-outbox-252397@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-252397@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXws3FI/c8zO2X
 w6N+q5SsUfEYlTzogzdzehsti24F0rTvcj8lrI9TccuCVrn5uHzjGFdfjsCHA+4ahIa0H+Xh/9Z
 tJpv6/roHItgEd4Tqasws4uu9B4AM17228hNNy6Oba8EGSt3gdL3HIq/9K/PGodIE1fgs2P6MCe
 OnmDNSV8VbgvS49JtKO3ABHgO589Paohi4C9KF2sJfNlefIETg//L3Ew340NBOtsSDI53aKSjPY
 wSFoFLC9wZ4LRIZtThxMJP4z9+jfwH3gWzhTp+suBulNApNfh+2fHDKcr1I8+61weu6oG9fFne9
 bCnXkhgnVj4iyFIr4sJvMN1vGZPqQBO4gMgyplpdKbYEr6obIyCOXBU8SAMTZdeR8pLPGVgu8pK
 1uGWE6Yi+vHkw+/ko11VfWzuco+ee5cUIfH8JvPMFIDRbrvwjF2S2DGveFwhZ+UTojZjNt0CkqN
 0n89FzxTFMATOXzmx3w==
X-Proofpoint-ORIG-GUID: MXrabLvxhffpsd9erDKL8q0CzKlH8dfG
X-Proofpoint-GUID: MXrabLvxhffpsd9erDKL8q0CzKlH8dfG
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0494 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=EUE-iT6pL_2NRYl0G2MA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX9JnhuKrWV1Xy
 1QoYk6xavlHOBvxK//KQlKXX/hcvwr4lS3CsUbeI21xcvkZeO0Hh+oD8w5JMXuyT2HH8qRD0nqs
 cHOYB4Il1hPB4aZspFeyZ2Q7J9uIXQg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

Hi Sashiko,

On 12/6/2026 5:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit Glymur 3-cluster
>    SPEL node
> - [Low] arm64: dts: qcom: commit title and body misdescribe adding SPEL
>    DT node
> --
> 
> commit 93629abacfb084bb47c17ce980cc267a7fbbec50
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
>> arm64: dts: qcom: glymur: Enable SPEL powercap driver
>>
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems for glymur.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> [Severity: Low]
> The subject talks about enabling the SPEL powercap driver, whereas this
> patch adds a new SPEL hardware node to glymur.dtsi, and the body only
> describes what SPEL is without stating what the patch changes.  Could the
> subject and message be updated to describe adding the SPEL node?

ACK

> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 9cb7506656fba..a4dfa01e55f0f 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
>>   			};
>>   		};
>>   
>> +		power-limits@ef3b000 {
>> +			compatible = "qcom,glymur-spel";
>> +			reg = <0x0 0x0ef3b000 0x0 0x1000>,
>> +			      <0x0 0x0ef3d000 0x0 0x1000>,
>> +			      <0x0 0x0ef3e000 0x0 0x1000>;
>> +			reg-names = "config",
>> +				    "constraints",
>> +				    "nodes";
>> +		};
> 
> [Severity: Medium]
> Should power-limits@ef3b000 be labeled here and deleted or disabled in
> mahua.dtsi?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and removes CPU
> cluster 2, while kalambo.dtsi includes mahua.dtsi and also removes CPU
> cluster 0.  Because this node is enabled and neither file overrides it,
> spel_probe() in drivers/powercap/qcom/spel.c binds on both SoCs.
> 
> It then unconditionally registers all three CPU clusters (cl0, cl1, cl2)
> from glymur_spel_hierarchy_nodes[], exposing nonexistent cluster domains
> in sysfs with hardcoded offsets for absent clusters and risking invalid
> MMIO reads at 0x0ef3b000 until Mahua and Kalambo have their own support.

The SPEL registers are outside cpu subsystem and those are still 
available on both Mahua and kalambo targets. It just report zero energy 
counter for removed cluster powercap domains.

Thanks,
Manaf

> 

