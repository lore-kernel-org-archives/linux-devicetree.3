Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833035;
	b=4PoCrm1F5puYTI0YSan4nXZqQPJbhFutE75A4PUMBEZCCrSfia4c5rToe9xbJU2YbDgi
	 A3zDumPJZwi6PXg55xXwwR4nJKINv10xRCW0Vz/J6fiepq1bbU/OFJaAuFJzaQeUHBsRf
	 wlzRvMkLrBLt71ugW0Hzcx5gFUzerRIfEjOHxTveWTsvcdzOPT1elS45tB7ZeDeL2mRLL
	 pzo5y2k1dUW5XGw2L98SK2jdrV1CA4PdYvNAnshpezRFSUftNOY76bt4GJHjIjG4YGLST
	 azh+5pgS2SX9rtlxcDzPs0ZQaj+kpFOpT0935UagjLNuR3A1ahJCfGiGj5fSKQB8stA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
	b=5ZoMJ1sfekEPRNYJkqF063KQv2+ME+YRLdNjDVbafwLGsTMF/qxwaVmzkIIKjAQIK6Ji
	 UUYyKa4EsWjkAl6xPcl2c2iiETPI8vQMERN9NXW7GekdkpttMLwf86qo+LGi38bAoIuCH
	 uH3nBhZT75uyRWSOAwEzy7CnWMcg+CC1JzyVpd/rIG0H1Da9NoBfdtHW5hY2xKd6ls10j
	 lu6AfjT9ex7+rtnibg13xX2Mh0gPuYp6wmQW9UwtUISdX+eWwB7V3Z/3EwLPll46ksmCG
	 t35enLqtguxoRIgWvBOR6nOlSYF75GgNlelV2nMFkdtMJkhyTRpRy3rx9OAA3cMLdcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S60V/ey7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A818D606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A818D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S60V/ey7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agLW3351336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=; b=dnQ087wmpKpBi4oX
	bEmvnb2PbaWYJ8sxps7qKGRW294naqbrUOa6+niJXN6HvbPINoJFoYwov9PB/Yrx
	X1z18mJSbgIA1CbGp0TVJuG99VZCXsdAC7t7Gg8GcW1JLwyEooing6H3Pku6Vxo5
	eQjgfTX1wDLPNIJB9lYJTMxh164spW8kYdFeCH+aNiuWerUP8VTmZmmBy6SlZkeX
	sXIFmyuXl+m9up/DEGCatdLQGMcqvWD7scwAbK7lfZO1Uci5LLewrXPg7qpDmZbo
	jMkcUzZYVKvXIcg/Yd/OTBeGzemE9UFOHZHGd539tVgtUO68itzwWExyLH9BptlO
	NREEow==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umvc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so5555629b3a.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833032; x=1798437832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=S60V/ey7NoaPe7lrFzIQe5rgN6E+izzg+Q9JRgR+DGoLYzrpsn72FscGmzMj617fGI
         mDVysY/hRN8C+8s6V3jLFVmcQdeI3VSsYQd2tp/aqk/y/q19asC4iHAM34sYEvRmD5pp
         MKjOdF9rnt2uCLsmwPW3gQDZ2Z7u2QIfyTO8eZxlOqGrOalDfq938Nrxh8LuEA9gMde7
         NrdHaBNBHwsTwJ8uQZluNOpfsKdypWqN0Xr0Mkov1fvM3Uq34GbtdLpaxXptUI9FCBho
         GlFvcohOIa0wHsgy5F4jIByHfmU2dNhCCEOFX5a0uzTADUkxuU3KoNi2G3r9kJOxso3a
         vYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833032; x=1798437832;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=D+ngXEaTeLeJ/S25QKrqIVaY3jt0XQ9lZmXfzHLj4d3CaednEENNWVkOZSip5UzhSj
         C9diM0+OFyGtyWTtXuxhUuZIVY92rWjbwF6114RwRHWxZLLjq4FL3socZmbIboYSJikO
         phRytyGZVe/AlsDdCDOnQ+m1lkaVUXcUAiyU8TQjx+XWDvatzL3xbGteJ/qQ2kG0g1Gh
         fesP9kciltOKGQnGenAJ7JY/69NVTqyhtZ8HOduTJ6pYxicN90we9NCrYTJKJT1b3OHd
         f+T0x3d1oGOFaGWdfi6Omwq3hVbQ+5m1WpXsWEOGeCBErG9SbZHeT3XHzPzF4EdAdVvg
         CXvQ==
X-Forwarded-Encrypted: i=1; AL+hErE8mwH4grnF9thbGqXHKOCrqK/2qMKmPlRNLIbDIo66ONdzYxcXGSCFn8/A1KYen1ZVR6wsDRm6FVkS@vger.kernel.org
X-Gm-Message-State: AB4q+uG8hA1SyjcusdNrS+PPhXx24Cc8sZd2WgSLaxUpE0IlwuXJk2P3
	BDhXbw82ErtpMVtlZk71wPQRhKwROkrxDeMVZg74XZ946M8CwPNH/RWOhedjgAbTot2rNC54n5q
	WDWjCajKSlfFS5dY1o2+pCkhIjrwA/Gsp04YnteyDh6X8Me9MPNIrvqIXTT1FU5mO
X-Gm-Gg: AZFdTZfV7IH76S2QbsOT6V0/rUhUbdSWi6WQT6JmAspRDxUshJBs5wm+1qg8870h/zp
	XWRKbf1oZZgG3/T0US/+OwOIhAJuMMgwn8CV6SHZlI7yyfshAHV8oyA/8ketPjFDXaAkZUgzmS4
	7RtwzpbbyxB7aYD+xo+e2hn9mtuPLRcdXjCEp/v9jWv4ff7hnazNDisB8/LX/1oWUx9M1tH/1eX
	6FMjwe7nEvSTnaHeyk4Izq45RiTkAc+rLwudIr0nT2BfnShefwq473bDvLNj92xKcuNnAIRCGU6
	4Xbkf0sVa5q4bbWik1zn3JbJuhvEpL7sqJ+xYTW/xoWePiV7t884oUgHWdmSAeWi7TjYlCqPQCt
	Kc8N/hG1axzon/HiRI8BmumBANDyoL/KuqVneo+UDBLAkYPMyPsQm5YgDI5l9AFkwIWHjkYND7H
	byY1dJRRQg1a4=
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233681b3a.59.1797833032512;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233647b3a.59.1797833032089;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4479132b3a.55.2026.12.20.22.03.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:51 -0800 (PST)
Message-ID: <45f09d1c-b9c3-461b-8f6e-695857e256d4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:33:43 +0530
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
 <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX/L5BX2XF4Tpm
 9g++yVsPkv6W7JsznPC2oI0Vt/G1Dh5qPZIVlt6fUW7Nu0K7jHqy3rB19VSYZB8X97iVvrn8zs7
 WeZixr/n9mddbr8yJ8uNbeGEo2uxzif+IbOAXcWU8x0tk7h/YhsR782+0drd9T7wpnrP0yEp90E
 UCdkY7ZWXyMdbSZUVdpFaMaCJt2v8NIqDjmPv8MQjoYdYzYQ5FV3NNLl+WIWOC4p2yLF4ZQJtGA
 IBEcW4WMIf5YMuD6BipHD/9J8mdfYNZJQKlZX6+1nBsXdfTLpWpnamHHGb+CQ7og7hY4m2SVqgD
 W7/F6GXAkJvVRIF8vdU76gJwRg3V49fKAvq3xEM/HdJ7nluiB/nzNI2qYm/bUrPlLfKKrng9bb2
 nccxzEkEqwSgXhMPokjdMoM5yPqaD3unkWJTUQuyITGdUkwRBQ/1dMtf1pvLg3ti5UmLRp8pvJa
 4ShQRGkmsZZaGEQ8JRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXwmOQFjgimK4U
 /Df5m1yufvlq6l06qtiCCsiIbm02Io0gr400paIT+reBU+a7vLLsEAxe7yeBXNDeiweT7HSyNus
 M1anMHyq05Tf71UoKeuWS0OkQbXjvSQ=
X-Proofpoint-ORIG-GUID: kaFHs9xg-JYKz1VbbBbMut4Lba_35ek0
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28c149 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=tBlJTpjxwcjxoTm78QsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: kaFHs9xg-JYKz1VbbBbMut4Lba_35ek0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210016



On 12/2/2026 5:48 PM, Konrad Dybcio wrote:
> On 12/2/26 1:15 PM, Konrad Dybcio wrote:
>> On 11/23/26 8:51 PM, Taniya Das wrote:
>>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> --- a/drivers/clk/qcom/gcc-shikra.c
>>> +++ b/drivers/clk/qcom/gcc-shikra.c
>>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>>  	},
>>>  };
>>>  
>>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>>> +	.reg = 0x20028,
>>> +	.shift = 0,
>>> +	.width = 4,
>>
>> My robot found out that on shikra, the register reference claims the
>> field is only 2 bits wide
> 
> And on talos
Yes, my bad, will fix it on both Talos and Shikra.

-- 
Thanks,
Taniya Das

