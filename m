Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894926;
	b=N7PUJCCb9zaPWa9XukZz89wdfmDsZOiDxkAeTT5lVBXPN3Z3tudV4LvdfuDfuMyRD0BB
	 i3WrQDytS8MV5Q1r8yJsKiD8Y+J8b4Y43LIDhNHs/L2WRdonVXiE1aoscT9obX/zI4Ljc
	 I9N37Tnk7awloTgv+7tvbTFShEBNvXU4ctgZ67KbqtUXbQbDqpTbBAFwzOs2UjUfRgP/O
	 ONxP04hK8dTKNgQ1PAD044WM8qVxkLKTWMwVtbWgS7xEZE2ijxMWNelkO+YuXr/ABqUFI
	 O8YolK1kqZ4YEbQcT7a3ZGZ7A2HPpxE8PmZ6IKSXr4OOhl31S0jsFJY6p/rBxcBla/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
	b=hGB5KHdfp5ZeiBcUCbh7i+fYaXo0bn3WLGvwE8LFEKh4GJoQQO7r4YANFcGm0e6NrmpE
	 hR9meSmnsJaBkYGXJqAbh8N1VTQ8ToVauRWzxthSielVU4TnTgliawPdyxV6mXZwG4P0g
	 Y1hXTLEbXyzbuS/YYJZTEpNk8Iz870NzLjxB8KiJeBMwdSoJGy9Mg9ZJWp9iFT/BJhAOV
	 50qLlK9W+/2lW+v0Ja1Clr5jsIFzoVa+TSj/8PLk8T9Gi1iUote1JkvILgTQ0aS13TZeE
	 +mYA9YPBzwcSjx+9SetJuzsCoyUlArkD4dSwA8h9hTnFJh2pb/FysSZduwJbRtpKYDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G2R/ruIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9fFl84H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7454606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7454606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G2R/ruIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9fFl84H
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6SBkF3135541
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=; b=G2R/ruIH0+dmkjKw
	iePbB7osz1NwTeoMsRgucQbLj+5Aw/ClguRsEZlB2n3BEeRBGDfDVjSDAe3ngv7A
	w/Qj3VkpFz6nC4s6r7l4y5qZ1iPqwRd1vrb8eeHe7fZa/Ja1HSccIKUNrxRCSk3m
	2QhKi8CuIQDTktib++72XzfiWxKLHd1reVeHJ1TGbKpDxOzBHWl1NqhZBn2FC6fj
	+Fl8nh3Yf0m40bpWJoOu9vLopN35jxZPi/t02DpZPMoSsDZFSpZuqs38Qixirf7u
	mXFti16+rBYipxajDqnDqh/Ft6RkV4ya2q1Hw3c7i98lbFGfmI7Q8OFimF07oCHF
	KbMZaw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523fe9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949664eec1fso45540085a.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796894924; x=1797499724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=D9fFl84HvUtB97VzQ5kgmPaMcC1t7sdi+kopdtf01UtalnUL7zdecWQL+/N5aejRco
         tNasz8quWAYrVxWdOVUpMv29cO9wtklVXWEJud+RTWdY3A4ruUdjeKmxIyVG2MgTb2DB
         T/zxUEgmRfD38CG0ty03R3AVgYuukFodipEFR7/VF0sNsT7un9F6aDt8a51Ir4EKlmXL
         FFgpqouO6tBYFF68xY20GcHUC95Q6TcJ4VZHNMFR4Aju9Og74ONeEaEZEowcfRvoMwAS
         Zj8NAdZ54MQpTj78FW2+ErnrHh0OMc1nP4QzUVdPitL04yoBXU0Hvn29m3rZf5gzhjI5
         oCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894924; x=1797499724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=g33MkT3OUBcPOd4By+fSUhynpxTGMtLUdmPTSW+htFHkzv9JuwNrBHCgy0AeAoFUfC
         qJNB90eWkM9XEh2kTlxRs16c2u+Gb+SaRmAEpNt0hCFe5BmMXIdY1pvudvKEVark9SkX
         OsQslTj+k+7vhn+NwCRAFQq3lj1TN+mw2tPvZnVa2wyBhCescdrwuT0OCkGbfiwGmGWg
         4CEcqhb4QOHTivgx/HFG8olUdo+7c0XzCzbAxE/mpC46JpG8Q06MHsV0CvKovdb4mNIa
         XP1DKBr/YPY3+al3lspex5O9o/G8DRm5AoWkEJ31M8D+D4SCLO2gr/SM39YVFF1ykVM1
         OuDQ==
X-Forwarded-Encrypted: i=1; AL+hErF7VRdpexCLJjNMlTc+SNI5OB17GXS3RrkZW3EYdtLdh7xB0x/vSZO3Z3Z/6s9KyJFbRVTCwbOBY3Zv@vger.kernel.org
X-Gm-Message-State: AB4q+uGirja44R+NacZxu+e7nJy01Yfm7u+SSvJCGUywO8cPyOgW6UqC
	FH+wZTFBLXam60U8ayGDXpjNIH+NCt3NXScf/bgZq6JYmsW3Yg67uph2tpXj2mGD8tqYZm96jRH
	V2pqQULTeSk0HcrjsWaNM4TIszU54t1o785i51LLNEOHyGqlf/VyrLTrWvkJlw0px
X-Gm-Gg: AZFdTZe1UuMm3IXNxRXpj1vG/GKEuUfCHoS8TKBrIqbzaEW+bYR/v68G2OoQRCvp1Hz
	mWvGd0EpOF+SraUDcJO+EHlDoWb+kFzWbftsJUEVMFAPHyrr7q9PNIqdqM1hpwj4BMqgIrQZE1y
	qc72znL6NlcApzuWgPFotGW5HthGiOkA5E3UP+uRlc8pvUqhRZx7E7WWN5ZeeHadv0w5PiQ5HcU
	fJS6vne2/P1y3QpgvFYhhFictttTs3e8R3QK/XjzpaQnSotYP3XXF33soXG6ECGEzR/NMDGHKOt
	skkg3P6wSpARgGkHsMTk0eJtjS2zFDVrvDvDwklfvzS6e0oHLdFJPKwDuAQeMxT6fDUqbyfIc3x
	7G7byKIWQgMp3HcbSzSQU5AqyPKYxGg7j0ZkXdcpYgd3yzUcrxaiZEs3JRYXzSueLDR2CfTQ=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603428585a.2.1796894923608;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603425485a.2.1796894923159;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1551009a12.16.2026.12.10.01.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:28:41 -0800 (PST)
Message-ID: <994349f7-a759-49b3-9095-2faea7d1415d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:28:37 +0100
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
Subject: Re: [PATCH v4 03/12] arm64: dts: qcom: hamoa-pmic: Enable BCL sensor
 node
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-3-50b9a8c730b7@oss.qualcomm.com>
 <43a57f69-caa2-4943-90a5-729e0f378b21@oss.qualcomm.com>
 <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Iu4Pr1VDUyKSSP09-JXk4cEegF04QjwM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX7Uv1POpKTiuB
 pnpsv9FokkRR/esSlxo4R6FpUGGwZW2s6U7AOzmq+IVJ991S43hWCuRHY4LVI3V8iINPzUt00JW
 7oe8QTJMXVLphdhBMniyRLKG7i66+iZFTu3kipauVEhQigheNQlcBm/+v8iw2sbf2F4v6Waf9r5
 o4RsE+xT6O7a9CDBgsDb6zsc9hRdo+agzFq1v8ei47x4ijimJRRGcDM31Rj+8k5D6JETvuzYdwc
 SlZ8eAFMqfr7Z6KxVfeBiBzI3uW8YYDXEni/DDBcKk6LzN3F4LD3seMeoYIbgrXpYhE11elnWPg
 T4hyY+Oz77CkI6/KLwOI8OZE4f64sI9X/lAiyM/PYoXSvwCmOfyK/lYFqkZ1nc3iFnyS8sxNQ2L
 xWVM/4h4moVthDaoiZO4iM4XfTkcmFxHpi08F+vWEQ35TK8peeW0snsWuMDIjMDZqbdu14U7KzQ
 kf8jRMXrUuEGiPupeBA==
X-Proofpoint-ORIG-GUID: Iu4Pr1VDUyKSSP09-JXk4cEegF04QjwM
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a70cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AW15i_MncHusRlzj4UIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfXwXQ3H7jNr7BE
 z4Y+JTRvuyxTgtxbJVqWpnmioKPYhajbBOSDl0jPvCNEN+P3H/zqEKydWysx5B/Rhvn3nOzJ+Kt
 0iC0hniJEuvs9omupF7u2xP09LwcHOg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100037

On 11/4/26 1:40 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> On 10/19/2026 8:21 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add Battery Current Limiting (BCL) hardware monitor node for
>>> hamoa-pmic. The BCL monitors battery voltage and current, providing
>>> hardware interrupts when configurable thresholds are violated.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> @@ -674,6 +685,17 @@ smb2360_0: pmic@7 {
>>>             status = "disabled";
>>>   +        sensor@4700 {
>>
>> Is it not there on the 4 other SMB2360s?
> 
> No. The BCL peripheral is enabled only on the first SMB2360. AFAIK, the other four are used only for USB functionality.

But the hardware is surely there?

What decides that? The hardware topology? Please extend the
commit message

Konrad
