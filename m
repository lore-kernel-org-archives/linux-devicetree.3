Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351037;
	b=Q4L2I5uz5yCWWWtQbr7cwUJQLvXQhp9uOJS1m/X/wacS/TNmIBqjVOhlNQ2kjbMdd/G1
	 jxVypVQPuQ/vl0XQZ+l+Iu8nAfMJu3RqvpIhhvLNEZUXmmNDJ9a5FQG00D1f7b0+V9ns/
	 +c8vLEcCG6qP9hb8B9oGdE/O/40VpdL99wmykZHMUpHNyHA+8/grOJbelikF1TnnGwn7S
	 1cJwG4Gnte7ElSQptrQCwsUfVzwiuQexxYbWRtTu+fog0+4wFE4t6Ap7G38dw0cvk8fQL
	 OgQN4Q3fk77UVKSqaUg6ej6Pmk0AvtUiIyOKk67EUpc3iNsFviBJPcDJZ7IbNq2pFXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=;
	b=lk5YyrP3UOSZlU7B1XeOsfpmvLMJIhdON3ChrKGXPj28sy1OdVt315EWhQvpKFXyxZfZ
	 zF41ym1iOsYkrC2R4htKEpjbAvumZ6vzwLTenhr8D64M4X6R3vaIy3k5uIYr3NK+FYHsN
	 KXEmiiat0fdTjd4ns4OuSGiEj6aPImcCqLRzLp5d071T5sRi8VBebHF2GeocZaGze2Vkv
	 YZfq6f0NK3r6Fgq8O0ZxaHVBeIk4l+gOnMRbUZyIvPCwD9XAP0NasRWjXwk8JAnwGbKgk
	 Dpg7MB/afZ4JsEhEU07nDmhiDoNwMtQk0Qlu2pIpTK+8XEG13SW2RpDsuOgvF5wnQWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYx6iURJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MX1imuK7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328F8606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328F8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYx6iURJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MX1imuK7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DLV2602872
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=; b=pYx6iURJuRKU9Tmt
	PzGKUAJZyFGGh0x7G0wrjcFXoesVCtIKSzCLb90hUQpITuZ93FJO0ErW6OE5KLL9
	iegLx29JbDqpab2XjXT7TabngNteXTjDWjHa+N2/gquvXaAAK6Tk1H32Yps+b2/a
	gbZVMABTrUldVHU4t1g6gKuBrt85vkPQHIAEjkgBBIcZA/ZIBg4ZRGXx95WklGk5
	N3zwt5ZPB9mEEdImrq86+P2kvkBa2fe2T/IOV5Eqw3wMtkEejQVIC4GD4cng8abj
	kCzLI6gwN7B9i0S9zhOTYX3xjyzphSx4OlndnkFwrFmnDtysaXb432PGY+X2wKp6
	YN1uvw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma2gb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:10:35 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f04417d2a9so116667b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797351035; x=1797955835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=;
        b=MX1imuK7d+k92hGLfEOVwfLttyyqzkpVbx67ur1XzjA+TWw6yO3XOXgjiR4+IrDi3+
         1uia5WltxjnfcuBFOkPCYHVK91cwHx+URH6890W2IpVZbM1DqoMRt2Uv7spuNOz07L2k
         M0p0p/5lLSHN+7jPddfmv2GMDlrS+NnhFfSgo6anyrkl4DcA2BS7PJQNDjqUYMMqayEw
         02v5reji2EAuvjQX4BA59Ok289eq/1cMNp+q37+pSJ98K9l1TNMa2SbjXMZ9GOwOPHka
         P/bki1RvTo1K+lHLOrQp0iSSWWNOyTZkch5ZtysuiSlGUURf4jb7IsdKG3Viov0uPwZr
         9QTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351035; x=1797955835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1s+vvx8SALVwJPtQ72znrJn4CK4VIEax6U/q9EzHqs=;
        b=hWfkYDBk6jy8Iz3gN2kk67exhJK45ZAWDeFQekWgN0BNaw4wghHU987vkbnhrSxMjW
         j+ekP3K4lcQXGM50xA9z3l4sQsvjOxvf2MYKPu2mQHRPJ88qA4/O+OXqHoBJnTWy3Vle
         VSgFHuqffYR5WU6akOBqhvv2IlYLqj2ns/KS3TUcRPz582zFZdfQq4UTMnSuv+Cvt+kl
         Bh85q/MyX1PLvQbLOxkYgCXFCbeY8INBej25qFTVmdMgzgzJGoKfhyv9ns9tzUe6K36C
         OOEsYWNoft7EMsX7I7vNbmBY3rSRnZIZwywf9bU2o2cf8REFwn/eorEzYo6aVx0YJGZz
         mmHw==
X-Gm-Message-State: AB4q+uFYlBz+IhTPpgvj8fCzqbOmpc9fcXU5/6+CDYcHAgpdomh5aank
	q2LKEkqgOOCyyNsOGausAaQTOTZMa/bEsDrLx02a+cOX+tGJyNsDUGN/j7SzizGj+7cGHqaA6K7
	SYWwjXDLn0buFgsvtbZryQXgjxSg30zZ/h4yZj/SqByWf6B1ECnUA4pS0A1vNIdlY
X-Gm-Gg: AZFdTZcM3KpnMAg/Kb1U+CKH4itkvOE5akOLf4lal1YamX5t2RPtlys6GDKe+8twc9g
	Xa+acFo9B+gTjowyH49DH1vGHosHS1aF4XrDGorb3LTkC+ieWvnBKc4FCdamIeF4dN4FUOgUBMZ
	UutJhxGg+/NhOPnbLzki0wnAHbvOrWzvZPRpVUs5YF6ErpRyQhf5LPjm1kewCfPcJfDR8pQG+9q
	mGwjZKMDXZDDpmOBXSSnKZuDKn5krcKYfMl716gklGdu9hOnrCQbn/W+cIBRD773strruWJJkm7
	ZX1kAvb3NbhiYuxIlnK7jMewPnHR5mTh+djDB2QNhhi9+RPmeH4cAJux95kvSPJPsJFpVbXjyGK
	HHUnWvFv1AfmnoGMmp1P4SjJax730kQRomguNyi5UUg53Iwb7zXR9Se+iw59EqqU9lnXNjWzGgP
	3fGriFDe4=
X-Received: by 2002:a05:6a00:1301:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e9ea2d62d0mr8459198b3a.46.1797351034861;
        Tue, 15 Dec 2026 08:10:34 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e9ea2d62d0mr8459142b3a.46.1797351034206;
        Tue, 15 Dec 2026 08:10:34 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm2546121b3a.11.2026.12.15.08.10.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:10:33 -0800 (PST)
Message-ID: <e595380a-727a-4342-869a-fbd5c3eaa812@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:40:29 +0530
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
 <sashiko-outbox-270939@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-270939@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXw8Z7WQgQqNya
 2CCtHw/ZgALKpmY2sciwDuiwwEY0FmLeHDOhexwUz5DZvKDsYhQqxYfLXjQOXC1KTHFR6ZYWd94
 DS2F8maWq0Ur7/8g1dDdyb8mWRWnNNU=
X-Proofpoint-GUID: kUFE2PzcGOCyTnx_CrqMFvkwqa8MsKrg
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21667b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Hafu9sshlxINttLeiIsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXycxyhy7TDBCI
 9FzJZEO/jsqTnZU1AS6K6Nuj45/tqleAbVkq+J5LExWtOvoVMGbY7k6nM65cdvIj20QtJwZB5p7
 G+wPWB8Pt4FcinmJRYQ0DFgnW1kf2jQP0pC1n+RDx7QI0LXui+ZgRi2xAoBHUMVjAioZtDyuBYD
 zuTNDobgAQEQqatuJN9A4RvVfx3pd7crOeMDcpSQvVVOb8Gdg9I+z5Z3MQ5BXHbSWoKOovGR3Fh
 +XXvySf7nwHu5MImUEwbPX0kuUl4xBqEFrMT1djDG9zcC6ROHQ4ZoVOcyWXv1Wt2pvBIwDSWZGi
 F0q0691UGWPB9GE17+Az9eWNobM7LTRHzedNCWCVz+GwNFPwUPGHdYdnQwN3yrHpYMt+Ks9p7a+
 6d3zxmHUj0z/DzCgzz+r+elp4lotUexQpiev/ZXlqn0CTqEy0B/ZrqgLuAXnF1XJ5zFYEzMDlKz
 8eChdo/WCQi++g9woHg==
X-Proofpoint-ORIG-GUID: kUFE2PzcGOCyTnx_CrqMFvkwqa8MsKrg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150064

Hi,

On 12/15/2026 8:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit 3-cluster Glymur
>    SPEL node
> --
> 
> commit c5f8291433c285eaa143ab10e506e6659d47b613
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add SPEL node
> 
> This commit adds the power-limits@ef3b000 SPEL device node with the
> qcom,glymur-spel compatible to glymur.dtsi.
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
> Should mahua.dtsi and kalambo.dtsi inherit this enabled qcom,glymur-spel node?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and deletes CPU cluster 2;
> kalambo.dtsi includes mahua.dtsi, deletes CPU cluster 0, and remaps cpu6-cpu11
> to cluster0 in cpu-map.  In drivers/powercap/qcom/spel.c, spel_probe() binds
> qcom,glymur-spel to glymur_spel_hierarchy_nodes[] with all three clusters.
> 
> As a result, Mahua and Kalambo DTBs expose nonexistent CPU cluster powercap
> zones in sysfs (cl2 on Mahua; cl0 and cl2 on Kalambo), and on Kalambo the
> surviving cluster0 maps to SPEL's cl1 zone while cl0 reads the removed
> cluster 0.
> 
> Adding a phandle label to power-limits@ef3b000 would allow mahua.dtsi (and
> kalambo.dtsi) to disable or delete it, or override it with compatibles that
> match their CPU cluster topologies.

It is already addressed in 
https://lore.kernel.org/all/555093f9-f3d7-4553-83c6-c01e7e5a8364@oss.qualcomm.com/

Thanks,
Manaf

> 

