Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268105;
	b=boGwP2x95Y1ZoWi6d6bEx+UeZHoFhDd/AIYcNsu+XlO6IcHCTKm0byBbcFuf3JbSfOuF
	 pwUM4wNmLQzWnfyxPXCCvkG43WYXrVqKbyj/khaY/Q6CEajWlCCckMw3YT6O4Pz796tEV
	 Rg/nDOx/0pmRMZwzzkPFnxe1HJ2QUGO5KOAvL583yCj4zndBj8NZqJl9rFvV2KQkFQM2A
	 uD9mdL3+X0DS3Cbn8M4qtXJPDnUYggo1KmSzpkkZKU/tg+9HUeTadOsJOmYiohRsa8xmc
	 rVbaQorosMSIeIvC/SSFEOlSBreOOsjAQo3Gqgi9jzDLdGpyAxxJvtBkjU/WTEzkEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=;
	b=2+S2SBr7VduvbKbbBMpXnd6OjKrZz9wLuczehaZaHQxJGncPQddSes4ANopI8hNC0zdb
	 /KI2D2Ql5OzFKAfl+0WgdeZoO81pxc6HBu4o+XN3jL4E20C4CDKtf1zbcjKKPekRw9Q0w
	 ZDKHmsy2Cog/6o2j+NPAFbAQdhfV3uTIlRJBPMNAy17FK+VJA6n06+jcQFmvYy+PGgbzH
	 s/GL8ncjTnHcZwihgald0mC0tHrwmWu53sc8JG7gF07lRRtwo99Wb0HPKuZR5g6o1ixyk
	 7F84k7+XzY+fqZmHItdXYp1t7svjrbuHuxAMd3WbAaDwcNfAB0GYoubR2k60DE6Q12w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SGPFnbQ5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpAsCzkI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F68606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F68606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SGPFnbQ5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PpAsCzkI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3364N02727178
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 03:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=; b=SGPFnbQ5SENs38da
	q55JbC/tbqiyonT1vWCD4CqtLDRfgMe/MgDfetL23g2jzn70BzcOY18UFBdYv+ne
	ITu0nzciV2ONcaQeGwNbu0JntGCoAUe0X3glFyKSPqnUsO1cADNZrfvk/oVwi5ba
	hrFbGWcfpcCZaneuWfaEHCRhfaF9rxyeNSD2qUzPARa3DdXn/RnTe8WxqYBQPjJl
	wybgbBlEbxt8HeYyH0uDR5LUPaoipDRUA2j2iMV2cwMJXS1M+yP4lOiPEVfaAMcF
	j9wbiZp9T37/mdZBMcjMnQrHqP2Nw+dU60P+NYPYCWc5zdbz0CHyhc2DciSfk7Xn
	hT2EUw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyu33t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 03:21:43 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb869327e7so10969808a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796268102; x=1796872902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=;
        b=PpAsCzkIQPQGLZJ1LY1dSjh0SW6BTTdl8Dx+FILCctrNdsLdWcIKxIQ/3eKSUVdEQS
         XkHLUuLr39QTWbw7NTe7NGIkSkWdqx9GYCUUWe9VUDhNap9n0WJECLP67bPxi2j3hyQ1
         X8w5MTv3AAyExIf3YrrqdoGClxmCSjEinYCd2MKEdrpkoPGvuB1yGJ4LfNCT301edmRO
         S5LWACEJpTUexrlOvISiGgN4cFYYKDpvaytAn7zz7/xjnRRlQJG0Pg9SzS9g0TPYD9em
         CUUX6P7t5X7/O9oTtacfcdxvReCvjhx3lqtDJnd77QU7hLry6kOD+an3vu4NXIr9xy/z
         kFDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268102; x=1796872902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=;
        b=tXNbU73U4i+8qNhCCOScpTzvozYK+gtiM++xuReN9hcOLwNbcB8dkAZB2+ogmtFBdZ
         6PbOTYTO2OBOJomkcqwZ/f1IB1hAyx9uDQOSYZ/NkBTB+VwqK1PD1394idqFbmUpyuBA
         Kt6BvWfulCBww9gEG/Pgg+G2DNNE0sjdjZpii+2by4aVGKp74ycvwe3/k/xX5jyO/zko
         fN73QyygamzFkRDf34nZ8wboE5qxbk27UokdNwjoM5qpn4KZTc5GJa0NFmxxp7bgKQ5r
         sWZC9lULqVxICHoKHORG4a+KcQ9RF7J2ORT83ix9iR9fsnDBnjb+0qgVRLgxJn4HXy2Y
         jWeA==
X-Forwarded-Encrypted: i=1; AL+hErF2EatH4vY3xs6U2APVrYxrC9PkZgmjsVSe3FjApNw/1YTOavll2DIlUKKKMEB3lfukltUNBlzceD8K@vger.kernel.org
X-Gm-Message-State: APuU4Z8l2Us+cb/8vXDFJn6lDM4Z6EQUwfI5mY66sTGzqQyCVg13dzZm
	Xp1RoWMg6N+fRKqDOw5vBPQ0D9JMccVWmsmc+mpxJtB63F/TqAtp9Af5mKJXSS+Zg2xMfZsju6f
	0Bq0Jvavfda58Ws47aVKMsFlU3skdAO7Iu9GMO6ckf71UmBwWErdE/y9gQ3TMBmhy
X-Gm-Gg: AZFdTZdYCUOc01+Z/EsVOG2hx2yrwo5kLd1uK59DKVFrwHWS+uMqP+lDqWYa2ydxNM8
	D4hQW8EDKPhvPKRkPgcQvGvBpQ0Sg4GcXv4TG/qj/HHUuXcRULrOb+b8hJZ7D1b9xtAAM8jeXqD
	jDmP1dgpqwgvCIN3Ip/tRsNivhPQvXk/2FPquGsTk7Z8KbkCBKlJQstacjon2cL+GCr70P1W6nM
	IHRZ3fjO5fFFCzabZQTQRlSbNS3/aPR4xCcHh6GdG/VOQRsX7C8Jhxd3naurYb1AQbJ7tPuYydd
	o24YFBYo2zDFC3YhPckBZsCgNFKZZXNra7tb7t+8gMcLBBStzUzfJFAwGHKE4LVCyp1acb5jxNd
	I3KeoX14c83O5UdpfHtuoRuEk8hAKV6m1AR/WLtZNK00oLSM0Ok1/6qy8kEWjm4CJt4vipbPhSd
	Bg+cM1HA==
X-Received: by 2002:a17:902:ea01:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f03f1ed55dmr450144465ad.26.1796268102376;
        Wed, 02 Dec 2026 19:21:42 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f03f1ed55dmr450144255ad.26.1796268101921;
        Wed, 02 Dec 2026 19:21:41 -0800 (PST)
Received: from [192.168.29.63] ([49.43.231.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm213536765ad.23.2026.12.02.19.21.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:21:41 -0800 (PST)
Message-ID: <31488efe-ef47-4f5b-b9a4-ddd155383179@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 08:51:36 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
 <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ix-BmB6KYPNLIbuXzqzG-yWWH99KdLCV
X-Proofpoint-ORIG-GUID: ix-BmB6KYPNLIbuXzqzG-yWWH99KdLCV
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b10e047 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=8ef0zXpqeCA/JTMSCZudzg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3OiUcujNGQWxO1q5BaQA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMyBTYWx0ZWRfX4zRdjlTdpA6E
 x8whzw82hhZTS7tllbpuG24J1C0VWGzk4QWnClwn8PiqIMQhm1e5PTpUwZ9W/rfxdtFKqRkiwVM
 SrbNsgxD28TQ2G8IkrJBmC6cXZzHmiI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMyBTYWx0ZWRfX/mlDDpeAJ+9d
 d8U4WU0FDDEswCN4tA/dFZfnuvKTAVyevLhQfEe/MTBkyYwm+BFYPn1pUjAz8VqDaVpxNsjzOcK
 0uNBHUd8qyoeIYbWH8eT0iuPd+ACK1twZBxER7qOsk8JVvW0SX7N4L0Qel6aOicoAL1ODaYJQ+1
 1Hj9ijZXYQH1+5eqH0cPw/3gZnbo6QEaAMWoWHFM3JHdmqjZSE3ly+8vorTXJvkjDDKN4fNrein
 Vqw2lgVPC4k3cOXySs7DBBARZt77zVht9wdR1SAUtmBprsLgrz3o4UT8xWadFSecCy9zmjgj/UF
 pB6An8Ql2ox0+YmMlRT1ktov8tXbxeSzkSw2AWSG3vrhMYq/b/Rn4QpSefLBXH9j0HZchxTGgkM
 0t7mM5Et3xIhllp2UHqt8uvX5Sl/Hf8sEADCFTs1pPLOzi9Ks6PGlCblt4UAerM7tuyNKQmP/B9
 ckELJKzampmmrSW8iUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030013



On 12/2/2026 3:04 PM, Konrad Dybcio wrote:
> On 12/2/26 7:57 AM, Krishna Chaitanya Chundru wrote:
>> The link between the PCIe switch downstream port and the USB controller
>> behind it reports a large number of correctable AER errors when ASPM L0s
>> is enabled. With L0s disabled on this link, no errors are seen.
>>
>> Add the aspm-no-l0s property to the switch downstream port node so that
>> the PCI core doesn't enable L0s for this link.
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>> index 940a03732eef..611e3c226d83 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>> @@ -549,6 +549,9 @@ pcie@2,0 {
>>  			ranges;
>>  			reg = <0x021000 0x00 0x00 0x00 0x00>;
>>  
>> +			/* L0s on the switch DSP <-> USB link causes AERs */
>> +			aspm-no-l0s;
> Is this related?
>
> https://lore.kernel.org/linux-arm-msm/20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com/
>
> (please also see my reply there)
It has same signature but both are different PCIe switches. And we are seeing
only correctable AER's that means controller is able to recover. i.e when we
try to exist the low power state, the other end of the link is not coming up
in time so the controller will try to replay the packet so we will see AER's
saying timeout, replay timeout, rx error etc. Atleast on monza the switch and
endpoint connected is 3rd party switch we don't have any way to fix this.

On the indus board we are seeing AER's in a cascade switch(two switches are
connected one by one) here the timings going little out of sync and we see
this issue, on single switch we are not seeing any issue.

- Krishna Chaitanya.
> Konrad

