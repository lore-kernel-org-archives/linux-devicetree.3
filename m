Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030446;
	b=K7IPh7zWHsj2iK7TUtJxtP/cPDo1t6GvjJl7Z3eBuuB554MRO5RLk8QEND3hWASSQFWm
	 +FPvlXzoeRrhktYZACFiWI0abVaFCruSoKC9rRBHC0D8aV/ZbLje55y0hoRfYDYM/DK78
	 EoRwYn9tDg2RQrSou4FGW8w63R4mGqJNaRyCQipGLenR2hUbQ123auAuaozAf7LqT+4+j
	 WFlgtgKWu0gaM7V2jYqAwIPkSs8gAAt+5u9v+jsxWq+iRVtMe7UxXU8yCaoEfmS5VFEir
	 xJjp/4u6IXc557b4WrUQCGnzMcgSIc2jPNVMGCo07F7JnVJ9t6gIt+n8bZaUq/f7UFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=;
	b=TLkVDmM9RZq3lwxhEmg5XTF/5v1rAj8TZ6xGOh78lDJEcBg+IV54aGpyMw1iUhd6/WhQ
	 jtsqNw9wmEKRUtwrBeEdxjLE+Uzt+lcGw8drbJM3C2NLqXroYQovyomkoYK2hPzmhgzUU
	 sL3neH7oJROUIauCoGVYBfTJGv3bwZx6qouhYJRJgvmpQPPo4k/C1yhCqyp60PPC6716j
	 xxDXwa1QpeSG4H9xNRikokOA31OgFub7GmJJNX4TxHoDUTAN483DtGCHqq9iHqcX/EKC+
	 nFTa6SD5UQ51toTnFn29ErOw+ffkwLjxkpiqQWMFx24eMsBS4hVcadi1eseXC1v4TuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eX4TOrc9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWGdQTTf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81DF606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eX4TOrc9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWGdQTTf
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaQcf3452338
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=; b=eX4TOrc9sZzpl4S0
	Qv4SG0jtN7oC67uwIMbYw4pFcNu+jSO0UFhrWiruH6ZZa+9Q0laUFOLINWMyWMwk
	QolkG5UzNYRpkrOP3ymV/1t6YyCUJbkNV+0Hj8sgGJpMeVtDkg2nQlUNd4w4irzl
	bHf2Ic9R9kdSISd+LqfTBIwjtwzpA2Xi92bCon8myUTVGP551iluvZC1iGPJ0n1L
	LsYdXU18UeriaZ2CMYIH6JDnfUI7c4Tqd7fWLWJ0f0xeaGeSjU5u0yanEkdhKQAf
	kzaxH1H3T63ppxevIOqaOb4QWCqwBQtIrdA+qr9+vFEoQ26t8Q4XddvyAs1KwJ6O
	ItVzFA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5swcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:54:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so2576602a91.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 04:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798030444; x=1798635244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=;
        b=BWGdQTTfIdMs3wmHkoRqmXE4FniAPlHjjq3JmVPk7Zk+ciPf2p1OsrW/wK2q/4nc42
         +xKRlFO5mFp7YOFGmFWXNEXe92+qu8OEH/QcFmKcNVN1Nsufo5KvllyqAmkas9mhRieJ
         ThzU2CwKolU942GRRIEzmtksJ7/YwpmBD+5M0CUjcEGX7/95y7GeMBqyLkYCHk2gmQns
         APhZJD3r4xxC6+9D99ip+8gr8JFsqgLxBUeDFqQO8f8lfEz+74UWQqJChC+izSX7GwsY
         nelDFbWqCgzAWSXnzOV7D7Q1o6jNHagS+knsNEOK1kFFZyuNvPrveqfovgv57J/ZuE/d
         yusQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030444; x=1798635244;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=;
        b=G6q1rM6/soxkYMuorfLENWOpr970uItkVqQXdBxi2nRlHIDtt3wOv6+XEn17+d35Qx
         +nMrWk396JIjQXze2GMkEz4NtpqaEcEYWvbPLwKfggptNYw9ABFRZYNjuYd+xEK2Tm90
         NJPzCor9+ZSWC6mQpBi7OFIBEeR1adW3N8UeQ0WhMJte9+kTCtxFkseIRRo8ZITdt/E1
         mOwCSJJ1yx5HtuAVkBhVHCtZchVRpV9b+Nuj/R5w4u/4wLbhfF/M6tV/9XlMZeIv1kAr
         vRm3+VFjfTj6nNyjkrkUEYwoTdrzA7J2IDQPNZT2aZpI9+4TebnygT074MPD+CQXnge+
         YLdQ==
X-Forwarded-Encrypted: i=1; AL+hErE3juaZQMyfcrwLThCx+PtioKl7Vtle9oZJPwfYtXUXY1KB63rEo/LjWm8lde3u/rfzbTqDnyy5MzFG@vger.kernel.org
X-Gm-Message-State: AB4q+uGpcdgKDeNmePGi48Z+ATdqAyZFgE2rPj2mClu0cgfFq5W6Xu7C
	fbDxjEDseitN5zkbqc96xMgT19ZwnE0kZgZucFKKTmv5OBUfJlJdnRMZXyjmFeC8bUsZyNm6VfS
	aZE3Scjg07bLnSrNWrieJBDNow9o3IF/calS3YtEQlQ7eHpRnJKfRg9mHWUI9k3rY60I64mfL
X-Gm-Gg: AZFdTZdRdWocnNOgMVhDf5ujOfMgD6YmygY+Voh+NAr5gsMwt0B+yyu4E4VlAhnR024
	ZEdBAlbVjLAeJCkjTB747I2+QLAHj5dOsnus9NuSEhosbACbB5AZtnjoN7beiDwrDWOP29BtyiW
	NnM3jKkJFCSGjON6FHYreZWn7OvDWMafMMp2zTTBElalIrPIoR4ah6CgRv/ipFzNkOLuWN5s0ai
	xP1bzY/CCAJtnidXyon/LiDfOwzmGycsVvBJ5NinVqm3qhkNgAyVeaGiWRQPN60Q6xBp6qUcZMu
	OIHMYim0xVIaCRUKJIQz9gcTVyQGPECoAUPQdE2y6V7SlgvZdJT0v+KBVBlWEjbKojweWoi/dL4
	PXFxONUFIPuoVdse+oN7+66n/ucyLBh5hVRjhuGdM4+c9IuogbY4nw//z/vzkKHPce6DR1rrAfQ
	cOldzSUM9EQYloKsaqsw==
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr5016856a91.10.1798030444226;
        Wed, 23 Dec 2026 04:54:04 -0800 (PST)
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr5016835a91.10.1798030443694;
        Wed, 23 Dec 2026 04:54:03 -0800 (PST)
Received: from [10.219.2.40] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm22100969a91.2.2026.12.23.04.54.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:54:03 -0800 (PST)
Message-ID: <c33c329c-df6e-48e3-bc32-08224731c066@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 18:23:58 +0530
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
From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: add TSC2004 touchscreen support to DLC
 panel
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
 <c06ff9d8-436e-456d-834d-dc56c5b876f3@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c06ff9d8-436e-456d-834d-dc56c5b876f3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX97z1tJGITe42
 trFyn8Ruln57Zh8mfOhn6BaZSfDhIf7bk0WuKK8ZmJEfygW2WWETSp3FpWQGW2FIP7PL0dpV5ms
 bByXobASaF8+m6yF8o2jC6vemUsahEAuJubC1t2R1/JuG30TIrT9bHs5ZXFNbtXa1embyN9rdI9
 sMgs08vNL8/l2vuwkgwddbX2sRdo4Xnfu8gZFz9u6hdaxuVob56Yi9mL5IaFv3p9/WfA6OWLxA3
 OeXgWTJ5udMS+RYztQpjGQTYipia3dgEcRFeZT1MrSY/q3C4OeC1FrZDbt2RYdInSRJSUTLz75l
 EaalkTRrS/HeHDdE3v8X8YECU65keRrJ+CzmbCl7XDIiMf8P8+TUUWP9yDprG0up3098UE5ae+W
 TBEF497gyOARQzDOi7JmzQrvq0r0RwKLjcreye22KTJrPkslwNGkEJCFIAVccMzXkmZ2mZb/qNW
 vobN1rFOnbG72KuCwRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX8wrroJmyXn5K
 Ry1+eFLAsj8/PlSZ6YSvuM7I8nLyWGS94iqIXThgPn5R7RtIyognKDrBjiMnmCYVq+3OaoP4az6
 ThA3jrshqatM1Tv4Xk9a/U6iAmyoEH0=
X-Proofpoint-GUID: -0ZUxu0WFp67G_vhGwK2ChrUrEAPOtrN
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2bc46d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r1yAk5_sCiAG5-hSgHEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: -0ZUxu0WFp67G_vhGwK2ChrUrEAPOtrN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230049


On 12/11/2026 5:07 PM, Konrad Dybcio wrote:
> On 12/11/26 11:52 AM, Phani Sahasra Akkinepally via B4 Relay wrote:
>> From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
> The subject doesn't match the expected style (what board are you
> adding that touchscreen support to?)
Thanks for pointing it out, I will address it in the next revision.
>
>> Add the TI TSC2004 resistive touch controller support on the DLC
>> panel overlay so touch comes up together with the display.
>> It sits on i2c4 at 0x48, with its interrupt and reset on the
>> TLMM and a fixed 3.3V regulator for its I/O supply.
>>
>> The touchscreen min/size limits and the Y inversion are taken from
>> calibration of the DLC panel's resistive touch surface.
>>
>> Signed-off-by: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
>> ---
>> Add the TI TSC2004 resistive touch controller to the DLC panel overlay,
>> so the panel's touch surface is brought up together with its display.
>> The controller is on i2c4 at 0x48, with its interrupt and reset on the
>> TLMM and a dedicated fixed 3.3V regulator for its I/O supply.
>>
>> The touchscreen min/size limits and the Y inversion come from
>> calibration of the DLC panel's resistive touch surface; they are parsed
>> by the tsc200x driver at runtime via touchscreen_parse_properties().
> This paragraph doesn't bring any value. For single patches you're not
> expected to add a cover letter, since it ends up, as you see,
> duplicating the commit message.
I will remove the cover letter in the next revision.
>
>   
>> This overlay applies on top of the DLC0697 panel overlay, which is
>> listed as a prerequisite below.
> The discussions on that series have stalled around 2 months ago and
> they doesn't seem to have been restarted. What are we supposed to
> do with this submission?

This touchscreen patch depends on the DLC panel Device Tree overlay 
series, which in turn depends on the DSI/HDMI (LT9611C) driver series 
currently under review:
https://lore.kernel.org/all/20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com/
The dependency chain is therefore still pending the acceptance of the 
driver series. Once the dependencies are resolved, we will submit the 
next revision of this patch.

>
>> Validated on sc7280.
> ???????????????????????
This has been validated on shikra device. i will make sure to rectify 
this in the next revision.
>
>> ---
>>   .../boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso    | 40 ++++++++++++++++++++++
>>   1 file changed, 40 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
>> index 2542abe59d34..c254af0f4e7e 100644
>> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
>> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
>> @@ -7,6 +7,7 @@
>>   /plugin/;
>>   
>>   #include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/interrupt-controller/irq.h>
>>   
>>   &{/} {
>>   	model = "Qualcomm Technologies, Inc. Shikra IQS EVK DLC Panel";
>> @@ -16,6 +17,19 @@ backlight: backlight {
>>   		gpios = <&pm8150_gpios 1 GPIO_ACTIVE_HIGH>;
>>   		default-on;
>>   	};
>> +
>> +	touch_panel_extavdd: regulator-touch-panel-extavdd {
>> +		compatible = "regulator-fixed";
>> +		regulator-name = "touch_panel_extavdd";
>> +		regulator-min-microvolt = <3300000>;
>> +		regulator-max-microvolt = <3300000>;
>> +		regulator-enable-ramp-delay = <233>;
>> +		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
>> +		enable-active-high;
>> +		regulator-boot-on;
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&touch_panel_extavdd_default>;
> property-n
> property-names
>
> in this order, please
Thanks for pointing it out, I will address it in the next revision.
>
>
>> +	};
>>   };
>>   
>>   &hdmi_bridge {
>> @@ -75,4 +89,30 @@ panel_te_pin: panel-te-pin-state {
>>   		drive-strength = <2>;
>>   		bias-pull-down;
>>   	};
>> +
>> +	touch_panel_extavdd_default: touch-panel-extavdd-default-state {
>> +		pins = "gpio63";
>> +		function = "gpio";
>> +		drive-strength = <8>;
>> +		bias-disable;
>> +		output-high;
> Drop output-high, the regulator node takes care of that
I'll address this in the next revision.
>
>> +	};
>> +};
>> +
>> +&i2c4 {
>> +	status = "okay";
>> +
>> +	touch: touchscreen@48 {
> Drop unused label
>
> Konrad

Thanks for catching this. I'll remove the unused label in the next revision.

Phani Sahasra

