Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432057;
	b=lcPGDtOEhuRn9aHbwljN25bPCtWmJn65xrrS1y95+XHXkGQLPCqsAnpqpXnGGkQ6/+CH
	 5oJYFk8T7nJT8uZ/lFj9cLp0szVl+jf4l0StVR6HxOVQ5zRvApBKg8ONZ/DFboVtnUGG5
	 JRkIQdhVb8BIZLrZaNuHLxn0dMp/INFhIgJuxain+D+t+Brs7watlQNzgstDZaj2/7YBC
	 vsem2ZEog1L2q0ed3tv3It+hhIvgN65BX8EY4sngbGo7FtCDWChLGbBU3MRWnYlyrnMH2
	 yc811pHxAFBQYSkgViQ2TR2FWDNn91UEqcOUnLztlNF3dZEDgdHfKAoAOaxEe4vuusw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=;
	b=5STZy8X4qwQN1dQAbs/OsQBjIO24o+45m2tuAX+hA4h2arDfabgLUcrq37XZf3wfB9v1
	 1BGynPwF5EG5NKIufn9WwqjuH49Us6L7MQA92HzgwiopPrIJjQ/jfB00L1b8zUZjMH4As
	 ZrI5rUnLfIgpbXaOTbqmzU8AF3KdY2OHCULJJH8q5JM38b9hDmYF8NkMk2fDRX3nHuxVv
	 7njL96AeIQVVfNeWRVUyIHG6K1rW1HCWEv/KbOrMQn7a+XtXvBYVq16tvXowqwPxIcLPY
	 +IVSWS4yILQiDSw5fNSYbnC2Fcl9HvbKhL/9/+1gL7Gf+cwHs5JOEn+zfyhwBAKiK2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ox3/CMpJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfPzxd35;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB118606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB118606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ox3/CMpJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JfPzxd35
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHoD258828
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=; b=ox3/CMpJMHXWgDyX
	Ty05yUbbtXjfZuNBw3TXM6hAFSdcSUaM71cU2smHomdPZLK/KwWyD4EyGDmMVcs/
	DHmcnYCy9/ds0r/ZaA68vyDHaV4xO1BdxSdMJIPFe49zqz4h3GYxToGN0tas1uQE
	CzhTGqJObC/6FVhaCMxgIzruY1i0Ts54QPd1vCI1KJ3FO4s2AiMxohyAde/MOrOD
	rMKMlBnx/Fw7qEs1n3y53uIqt7BUx59d+J5puiZwEJUAbzi8mBBTDcD3FZRkvE5a
	JWtXvKNqiDwfEmk5jUuELohwMuvOaz9Ma5OZaMRVZlsVhZagPPQylea58VaMuBkE
	1MTrBA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h7pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:40:55 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so1580791b3a.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432054; x=1798036854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=;
        b=JfPzxd35OkbRsmvsRoZMWJDGcQ6DwEncqcPkDMyot90C+p65iBbVTV1VpX+hr0EJZ7
         yiB1TP0GW5qOG+1FPag9MdSEkChpApDNrjT7Pvtaocg6RW/Q074nPygiJzM6Xikna1OK
         fdkgWKVEW3h1Qq2Ba6rKL99SeTd7Vu6q3U1ijE28dYl6PcEtTaKL3w2XaMEpy6YkW8lW
         1u4l0x6G02RztJE09GzM72iiNPGhsLSQqfvN//X0mS2mRJ+CKJnemyKxN0RzDlcfZKoZ
         3Xr+HthvzUPKeAJLT1l2GGz3IWEVfzu2vdAjhYNLnqHGWbo52MfRmsH3eWFiwwIKEPSV
         G+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432054; x=1798036854;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9vGW7BcbOsP/GvwNHYafZqHk71Wmou/tCpWBJhNowI=;
        b=e5MDe9PpGba+WT5Yt8EQZremchYZgi2Nl5FOE+k3+ULjlACVJVVJFqH8My+b12IhAp
         owreShaGflDtxjTy7TZU5JQK6TuaceS5d1EbP5lAl48h2jAAWmmBN/s3FisNx3FrhPiS
         NpYXysxdKW+Emm7oygSf7+ek8S3YFSNcK1Fe0iDDETaF6JUd7fRFiE8TwKnarAgIPDzJ
         j/gV1wbTG+/mImN4AzIQeQpgoZekVHAnBpxIXluFozTNwdZb5peMMP3Fbcdb/2g+5yqs
         wkzA2nq+IlHMeBhHEwmkM90yphceNpkfc/HBNM5hdSR3afvaDPmPA/ak/fUtVCoyVaEJ
         GV+A==
X-Gm-Message-State: AB4q+uEpx0BfsK5JinhU62w6O+GOAnQgmV3sEshSHfAYrNDvPdU94RJ5
	MwzaFxzIv+uVsTmcoLFS7l51QF1tokbtq6e+C1b95+mImr1Sq1WvmcEyxMASAYAtGPczyG8dOAN
	XAh/d6bAqQTklUf0PngfUQm7mnqNn0x7VlLEyBx65SEcaZDHW7V2QL8Z9g5RV87cX
X-Gm-Gg: AZFdTZfp82IYSXPas0gxSkfPxCEui++Nx3iuPnS/5V7HKbnRewfD+qy9logl89cOgSM
	lFm0krHP0i4vs49U4Ke+vshcUV11iw67ynH39KeN1IDsJV+PAdLKXlf2ACMNQ1IxN3038yvzC7i
	6SaIESiJ2jTW/6Ood628XIL5fJvsIw3/FnNgi79l8D3qFbIhUT5ucXWt3JaBYgft7Yb0R2hmWzs
	wmiq2v3UX9HhWsTXGwOrqgnC0oTIJh2MS6QuNzSAnReh88COuBbgFMDkfpPGGrMF0Tz2TAqO+hI
	tUQVueyAn/sF6rSTAFcuXMnFI/R9QBhvFCa+eNRFTB4PRW2gJ54zGnP9e4cH3jI2Wk9oZE1wdUN
	fDfNqSd2f+Iu+ZFcugbaBc7/lBhEDVJoOT6MtzhyQONWPN+SRv9dw9lnRSk2Ls9LhDK7ki+axOy
	ohNLCmthwh7LqOW2YrWg==
X-Received: by 2002:a05:6a00:4605:b0:8e2:9858:6e88 with SMTP id d2e1a72fcca58-8f0a3af5710mr2485226b3a.43.1797432054134;
        Wed, 16 Dec 2026 06:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4605:b0:8e2:9858:6e88 with SMTP id d2e1a72fcca58-8f0a3af5710mr2485169b3a.43.1797432053499;
        Wed, 16 Dec 2026 06:40:53 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm5516235b3a.20.2026.12.16.06.40.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:40:53 -0800 (PST)
Message-ID: <b48a0b7f-7ab5-42cb-9565-d02eb0e95b1b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:10:49 +0530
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
Subject: Re: [PATCH v7 3/3] arm64: dts: qcom: glymur: Add SPEL node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
 <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
 <sashiko-outbox-273080@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-273080@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l4t0HU4uGEgGxpUmoF6xyBBVLrHeTTb1
X-Proofpoint-GUID: l4t0HU4uGEgGxpUmoF6xyBBVLrHeTTb1
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22a2f7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0gy3c1Q2rcq535x9TM4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX2OIyzxdAi5X7
 vGCRm8mZXqOBNBwJmwEgCWReWVZx8mmcP+ROb/o6JD/sKsxfVngynwWp6IeIYMKD1gSsqwT91fM
 bULyl1mo441FfHqxPmIN6ZsvjXkvkBo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfXzLds/L0r1+gy
 gSjn3nP0Wpdp9oY/1ZPOKwEFxRtgR4/QZcPtmhsnexE6JEEhgqHNWZD/CC5m1AwnnO2rrWwFiQO
 sF6WcDk+Nr0tRoQo++7fbEkC67OMxpaZJDbhwuGwe+cXzJAj0y41uTVBrFt9KHGFZzhfS0pjZdq
 ka9iq6hLbnGyeos5oHilr1HZVuoeYMJ0gToShIXas62HSUi4Y7DE26QL14ji8V6dFxBb+ojpXEt
 0B3xLq7R2mqBEoTCF3K/wsiqNTf44l2KVnk3c3PcfCgbkWOIuFQkT2+TCREFSmN+t2JedFYoS8v
 eID3BtKCkYJAHT7byR1GB6p44YbJSoMshBTR8Yon+HONWdbNBjSusZWn8okK/2SdTYv1C3JkLi1
 PeCFL9Wz4l5eZXmVbgBH0DTynfw9YiLJKPjKLuhkSBR/0f71Qt8pTfNcGFOCCh6F4JoDrQAjMZ9
 AlmNPgjkqn2pHZaBMWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

Hi,

On 12/16/2026 7:09 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit 3-cluster Glymur
>    SPEL node
> --
> 
> commit d3fd4ee37cc6bf0b1b2674e07dd578f96f020955
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add SPEL node
> 
> This commit adds the power-limits@ef3b000 node with the qcom,glymur-spel
> compatible to glymur.dtsi for the Qualcomm SPEL power monitoring and
> limiting hardware.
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
> Should power-limits@ef3b000 be exposed unchanged to Mahua and Kalambo?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and deletes CPU
> cluster 2.  kalambo.dtsi includes mahua.dtsi, deletes CPU cluster 0, and
> remaps cpu6-cpu11 to cluster0 in cpu-map.
> 
> spel_probe() registers all three Glymur cluster zones (cl0, cl1, cl2) for
> qcom,glymur-spel, so Mahua exposes a nonexistent cl2 powercap zone.
> Kalambo exposes nonexistent cl0 and cl2 zones and reports its only active
> cluster under cl1 instead of cl0.
> 
> Adding a label to power-limits@ef3b000 in glymur.dtsi and either
> disabling it on Mahua and Kalambo or overriding it with SoC-specific
> compatibles matching their cluster topologies would avoid this.
> 

It is already addressed in 
https://lore.kernel.org/all/555093f9-f3d7-4553-83c6-c01e7e5a8364@oss.qualcomm.com/

Thanks,
Manaf

