Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335706;
	b=E0LJQFez4deqKPllpPQ7xZL60xIVCsxr9rZ16G/Mgbjv9RZMDeS+LaFcwZ8QQxFxJbHb
	 l2Jw4ctk0HHG0UgunQqhtD+umCSrRJHMwWOPmvteVgCgsEyG3r7pmTDZ5sV6pXslTV+Ak
	 EN99Iet/7iZPDEZi+hCt7Z9St1g27HyeTkFDg21wKYd34xcxd7rvJt8mbUfb7eUrrlyUk
	 /K5Sw/mK1mvedqkNNePvn6Sxr6gukpb09fCOv0uwU0+9xIxZgat4+v6D4fmoJL93MOohI
	 FIBLep56Zp0Tceg/GZzEOh9JlFF4sYJQZyaKfh5+NKMI1tA+c7cuZ+ns8zEO3+V/g5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=;
	b=0d0ZjX2iUgDV63Ysmkq99vNV5FSh2gFSH2vwNuMbp71bG32XEdEyV9R2JpJ3nwMqaGFB
	 qLw0zAn28eJcIOMcZjIaQaK5vDDNutDfM3T5K1N2Roa9HS/tNrZo8hj7jaO+kVdKN25IC
	 AMzJflhUqzCjQCcvj919IA03tE/Gc9cEnpdkeQULZX7IybtkVGaNJlhdiXrxVLrzC+Ti9
	 pJIFo+fybEfThritsjvMV+34LMfGVmoqwmyPUCSGNAqswUPd84tO14E3KUKkL2+Ed9SB0
	 fRdQhUDnA2Zhr5h1jDPohbFaEZVEv3UpoK25+wfjw+TekF1AcfXC/JVoYuuM/32CUyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axubQz8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0oveCxv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFE6606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axubQz8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0oveCxv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U3Qr2434005
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=; b=axubQz8leisPccFj
	zCj61ljz3/r/WZUct41tg31z7fQKFm56aJEo5FnthTN1sSp691JzgaKMVPXPv82z
	80vGdccwrKhK7VcUhz1e0ilgUNeNps+UFXLPejtNFT/6ICfxPnfF1NY62zMe+Q6d
	OoUyXtF6GSheBeCuUBy9SWAPpuekiCOmx2rSTaq/7KGjrCea0kU/WoIPALfNlTRh
	X/KMKzenVuuvZGSSQv2DjrRuvVHjS+2dYYdDMNiifgpSawmsA/ICV6Gn1y2KEAMX
	O7Co7yvLeV+ntN32LBMOTDMxlw+H/crDqzzpCUJnbbN1Qa23xLvrSuK/gK9jAM1B
	+9dVYA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e16fa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:55:04 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso447156a12.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335704; x=1797940504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=;
        b=d0oveCxv2NdJn5jFvduQtLJ95XJfMn6F5nanEvRNpJIITznY6oyVmVQOjnUyitKW1M
         uTqK/uz1xRbpGpmh3Z6s9iDOUfiUCU7x17HTqEqPVxADXkAjQOub5VtLJXZI3JnqXhmq
         SxXK6WY5kCRrp5m1RnW59l7D7i4bDtd6lm44CAQYrJLhCufheEihi0UZ1MOBF0zgPnLZ
         iNfdAbfrjSEnyGv1ya+vGLl34YFdI/GFYumeTj53NNcWMJfCzsfYyI+bVHzFQKXA6jnZ
         F2d6Qua4B+k+Vp5FoUlA4sXq8DJA+BJsPdHmMhhdIMpt/QdBKdgU/vXb/TeHBtt6OKAz
         ef0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335704; x=1797940504;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75Tq/QE9IL8h1bKLydtH7GZBWi2bWQNDc0mRaS/q1C8=;
        b=wjk0wXOrU9/Xlnai11djfTDVS8DyC0kx/imEwG7jH4haEf3BDGdl/r81tJiUg1WM0I
         JrsYGHxUaeLO6kclgwvN4wl2XHxC4clWiWMsIqvr+6yKaZmRiCD7HOvdBpTKKEMUzIyZ
         /2zecKoHsZItP6ol+vjMRc2/em8l8BF6tCgOUmLEVxeo5fi4q5U3NqVthCkFgXqRBCds
         DHXTywFqG27+iRXSgCypHKUzsHdzAUIjdHMWtWxvFBUuvX6yM7f1fvksU5uVYu0g8JAE
         8mWL3/PkQJYBqIogaVXD58QwcKQ0rKLMPLrhn+H/LSheN2sqFueoOA4/lM3FRJl7tfNL
         EWMQ==
X-Gm-Message-State: AB4q+uEz+KFxkIVuEmwxILzVDNRa3IW3NnwP7mai47G479S2UTa4lm+K
	AdaHqxG2wUJPa8LtOGFFiotdBoHqGCVD74PIUXbzP6xaYVMU4vJ5RmL+0xV1tH9ozglfR6ozL/X
	7LGG+IV6UH1P9HmlLfybtG3mGyMdkVsgW7hmzAfqTL2K/oZX7twBhaTEE36evg7TJ5EppYCtV21
	0=
X-Gm-Gg: AZFdTZdXKfodEDJfqxv0WK2rypsURxRJ9lSIY/9pKkdBkp1yccmIpSprzY80Kdhf9NK
	hSyO/+oe+aQ5kIqaVdedCH2t7QPLfT13gSqvUnR5BrpqhFbdgDnVlKcOeu6Ca5VduYQGDhjrzv1
	0XsZS++jUFUjObXNVnzFzE+tfhJ13V4hcCyO1DljwI0I8UpQjq8k2TBSs+9ZCzn3sO46mrOBPOG
	c42hOXQWKOQchKlzi0GXjRQlpPYlkQyVoD9+2MUm2eaNhB+nspHExVEOdfgswmZ1K6ma2lPaZaA
	lPvhRNKsfTi/lxY0jLVbJiZ88KUtT1V6M2IX5hV9IGZTvGP9aI0v/zOh0vzXuhToRoD+/5vDFrc
	5cSSzBjfKW11vWKmNZXeELAhMRwHT6DHvzoDOlmTb37KNwM1W2DXgrly2UeqzSei/FnU7InZzJA
	DnpKzL5Uc3NnLPkBxHX3rOjk722iTQsO0+jaRHP9yxMGuJBMSEca8VvA++EsT4kc8BRem6iCxIp
	iU=
X-Received: by 2002:a05:6a21:ed12:b0:426:6a79:e68f with SMTP id adf61e73a8af0-42707bffd44mr2028569637.68.1797335703754;
        Tue, 15 Dec 2026 03:55:03 -0800 (PST)
X-Received: by 2002:a05:6a21:ed12:b0:426:6a79:e68f with SMTP id adf61e73a8af0-42707bffd44mr2028548637.68.1797335703267;
        Tue, 15 Dec 2026 03:55:03 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c84360afsm1503406a12.5.2026.12.15.03.55.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:55:02 -0800 (PST)
Message-ID: <e5937926-647c-467a-a861-600583a7724d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:24:59 +0530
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
Subject: Re: [PATCH v6] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
 <sashiko-outbox-270385@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-270385@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6emyNjiEgPwU
 XxpAx7FZaGGi/iLDBK2q1ud7yUwJ6rvmDq2mMkrImkMJWfaJREB+aOF+le4Wy7ofM7UaHzpfAVT
 1GsXrjhFZ7kwFwGl6QGDWErGhp3hRtk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212a98 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=3zGHjvJxtzpjfU0zZ20A:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-ORIG-GUID: adKKIsA3L69HtdjsoPB9eRGoVwcRjrTE
X-Proofpoint-GUID: adKKIsA3L69HtdjsoPB9eRGoVwcRjrTE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6eGVBwKa6hXp
 KVgqe/tQ5stYUHp/g19wq8O/z9uJTFPfQsu3eAPwHHTbF5jjrTh2DXe6jbgpEragPOfoCa4LKAQ
 RYs1UXBDe3LO5zncOCjQTMHDdQr3GPOeLotN+1pLrYSIeEIJrxRsXl1xWjZjabodTFyKDwqDCul
 0nJOO/Fhn8s/uItu8w8NQdns8QrIW5uDS3rgApkxb/Vq11OnSoP2w9YJhx5dEC7E+5SOFiGEmfF
 Io8MBxe5lLb0ydGE8ANKDfaLcp/JTA3M28xfwcik/1YdflwtMdhGQBwu3OM3Fe5wISD0zi/dtZs
 DSw0V7fW+pfdy4G+3IuHHFCy8ivWzKdYH5P1e4MMk7lQEK6X2GqotfFaqwF22mJi9EiqrhejNL5
 s9xVAt/snK9Ara+1SurlMg4YHtLIZCftu97Ysnm1up5cL9zo5+PvLYd12LfTi14EoEaf76oeaXN
 dAtkjDgJtGFiMaDnUug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047



On 12/15/2026 4:02 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: qcom: touchscreen reset gpio48 left undriven
>    without output-high
> - [Medium] arm64: dts: qcom: missing qcom,uefi-rtc-info on pmk8850_rtc
>    breaks UEFI RTC
> --
> 
> commit c31dfb58d65f5120601740a9bba6b752d93e8d7c
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: Add Microsoft Surface Laptop 8th Edition
> 
> This commit adds the device tree for the Mahua-based Microsoft Surface
> Laptop 8th Edition (13.8 inch) and adds it to the Qualcomm arm64
> devicetree Makefile.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
>> new file mode 100644
>> index 0000000000000..635b99f5909ee
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
> 
> [ ... ]
> 
>> +&pmk8850_rtc {
>> +	qcom,no-alarm;
>> +};
> 
> [Severity: Medium]
> Should pmk8850_rtc also set qcom,uefi-rtc-info?
> 
> Commit d3daf22e99cd ("firmware: qcom: scm: Allow QSEECOM on Surface Laptop
> 8th Edition") allowlisted this board for QSEECOM so Linux can access the
> UEFI RTC offset, and pmk8850.dtsi sets neither nvmem-cells nor
> qcom,uefi-rtc-info.
> 
> Without qcom,uefi-rtc-info, pm8xxx_rtc_probe_offset() leaves
> rtc_dd->use_uefi false and rtc_dd->offset at 0, so pm8xxx_rtc_read_time()
> returns the unadjusted PMIC counter and pm8xxx_rtc_set_time() fails with
> -ENODEV.
> 

https://lore.kernel.org/all/awfZQEs2PmbPtcHM@hovoldconsulting.com/

> [ ... ]
> 
>> +	ts_default: ts-default-state {
>> +		int-n-pins {
>> +			pins = "gpio43";
>> +			function = "gpio";
>> +			bias-disable;
>> +		};
>> +
>> +		reset-n-pins {
>> +			pins = "gpio48";
>> +			function = "gpio";
>> +			drive-strength = <2>;
>> +			bias-disable;
>> +		};
>> +	};
> 
> [Severity: Medium]
> Does omitting output-high on reset-n-pins leave the active-low touchscreen
> reset line (gpio48) undriven?
> 
> touchscreen@41 has no reset-gpios property, so i2c_hid_of_probe() gets
> NULL from devm_gpiod_get_optional() and never touches gpio48.  Without
> output-high, msm_config_group_set() clears any pull via bias-disable
> without enabling output, while vreg_ts power-cycles the touchscreen rail.
> 
> Unless boot firmware preserves gpio48 high across that power cycle, the
> touchscreen can float or stay held in reset and fail to probe.  Since the
> generic hid-over-i2c binding forbids reset-gpios, either retain
> output-high here or use a device-specific compatible with reset-gpios.
> 

https://lore.kernel.org/all/f8b20d50-795d-4068-ba29-af75fd011825@oss.qualcomm.com/

Thanks,
Gopikrishna
