Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854156;
	b=Qa7we8O7BDJ9ScgrPK9YPi4uIBeSJNz5EK2zmjBN6Ser+xxejngAQS/7LvFpqT5sBmS1
	 wBnxiePd3JT1j+ptrHmzqMivoNlePgNMr0VJziNrRBMauzjywY4gbhhZkU+STTPTS3Iji
	 y+6rPYofIc1m86Kusvuke73Tu6XH3GnX146V36bClMoBFcYOCboQuogFPxQW5s5SvJ8WE
	 yHJtwsPhbbmGmPvwaFEFX4zAXiiv/vZioeoOkoG9S73AZPc7o43gR1jZ9qvrSBDJQwtNy
	 Vj6+jp3AWJfocXDt9ZwGO4r/+RSSFrt6Wa+RbNAFnnm4et+HFq4k7DYr5u4sw+aichQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
	b=qGLA+R99y5gzXh7MzQqaXGpDC5smdU6VqWt0gsNB+UxSqmBEHXp8gupUYNFTvb0DJysO
	 A5lS7/ZOjrkN64eLZ2er8ABhkvMHwmTaJ6Zo71dfn+HgsIUFicrNIRZT75wwYQADISXnd
	 T5UjuZS5ErGFxgBmO3ugkWEpgeXrrVeIsg8FhdDz3uBxX8w1qGNeY8B6xnugW0NzQqFFM
	 2Nqi7F+kpnsc5ZZae6rT+yEjEWKGJNXLDItrVWkl898HFXsGbbVjXNRrxfdYNfsU/Cubs
	 OKls2WF1I68KaLd0KKVsnLvN8Ed2IJuESRGdz3tHnuZjYrEqN1n8jnXHCDal8Unvu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3dyOxfb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fW0sYTxw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37EE606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37EE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3dyOxfb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fW0sYTxw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVC3M4068142
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=; b=T3dyOxfbP38mEu+b
	+Vj2BAh1e7I51egvuLwlcEnVnhH48vgj7XEjUAhuz0gs1cYBa8kL0McXJIyTAJ8C
	jZj0TVK42hRLL+lpIIt8jhL9n83VwxWT/8Ws0enXmRo8B5R6YvmjMXyhi8/vHu74
	r6KEQhFn2186SkJnKgn9nZnSJadipbdvqCSkxgKxiag31XtGjnPjOqEStVwsDBGp
	Lz4P4lLIfCbg/K+5S7iDNZGLMYAxmPEWc9CnVjdlQCndz1k56VGZeA292WqRZWnx
	37vQHodXAATHWDZ87WsTPM68KPXK2lTK9i8vbOh7Uk05YF6z7kmvR2Y4+Ffaaex3
	M2TAeA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s6ru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:55:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso229338a91.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854154; x=1798458954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
        b=fW0sYTxwMERqLPvOB7vwohz0MJoZjdCLL+W7xon4E7L79lzNdFbuRzrhPkT1Wci3LV
         /hs7c3lTA3nlV9N2WccPaQfFyIGsp+LyGoYC8NE3JQDqWlvCIvEtJ/5SPyMqV8CYwZoZ
         3KsRHkuKbGBHXGoEc7Mn54uveDT/ZCbBkK7dPIFn1Jk4s8Vn1O2d3f5RijCU5zWWqJL2
         CVuTTHYvRqWxZE+/kqMFwEP4sT9qXUyDeUGVjrVYL5iGcCTVbN26X042WH019s7gdHDR
         Ihonf8lOpylxUwgEoBt+C6qDhNld9QJWfgzxijIgCbf6D84FuMZEVTowwADd9EpLEcH6
         /bHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854154; x=1798458954;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
        b=fSD9Hu3Mji+CzkEqlfFmYzwvYKLDwKZW9gdLAvOsNwDupYPYP/z1qn0pioC7R/IPUi
         8qDaCskKCIqSXHwNk4CxCaWzILIqYEzumvVZyM5gFGv4IWtZ9gSeo6fkOikcheBetxkR
         lo/H6SYnLTpfAyXVX7goFEXZSyP47cijM99EfnTPUy51mxe5hbZAQIIk3bzw4ORh3EIc
         VlJurboBfiXw0Z6pU29MFwDwNH1Llj2JdK3wW30nJKQ5AFQYPopx4qQce2Vn7ncJaFqH
         wNJb7aL4vYUo39XCOwoEusdfp9G9lK88crqJDZ2FtWonUEJdnNrsAIR5gviwB9PsEQ/6
         xkxw==
X-Forwarded-Encrypted: i=1; AL+hErFABAFbzJ1MecUA9q+tnj0LMpvfcSm2fLLgGtlqcXVoHyXzqYBUPB8lCS5+mG83+ty8QxzKSUJsxhg5@vger.kernel.org
X-Gm-Message-State: AB4q+uHcfnqo1R7T2wTXPs+J2wZoyUsd6LFCgyoerEzFe0XWMYmpOpW4
	ULan7NLcsRmrMesACsCfVs2oQfF5sv9uvnta7u2kWX4mDKYQ0YK7DpW04wfuFSfKBkI2CgDdha/
	4N3KhzGKzZODxVtqnoBZH2f7LeU8fdUYDtlNoUHUQ2hIlaYObC4h94nj7RqhzvktB
X-Gm-Gg: AZFdTZeBRtMqZwIsfSLoFlufbfB8BN4bs6hgK9InXEa7Q6PPqFtVO2xJFyIdd54oHrn
	oBWzG0BSDNgyaeY0LBsTX5xrMquFCi8mkrV++Y0Ud8gcyZ5zVE1bh7NaEgarV07nM43nQ4xE/O+
	RzDIARjyQWxo1sce/euFTx+eQkcK/SEC25XfVQ8AL5LgUQi3fnnbqsy8klizy21yYh+ceZCXqKH
	7QQ5QxCiP0W53+sFq7vj90Gi8HulX8XdOVXBXI1S8jzgheJ/FOuuGR8Bsf1xRPy4AzSZVUXBXd1
	KjnDRNtksRMrpwcxh63KjglyctcLeTQ+9aWeCiSvDv0O4E4ytGuGLpQ3sCzql0Ce8Csx2tmow9J
	afZtQ9nGwIMV9h5bguQO8A7Gic1sHo9wn1rlCjlSmmZqBnOMClq9MPPcXdrRaZBU4nw8K5U5lMk
	y+Gy4w7Hx2BDqC
X-Received: by 2002:a17:90b:4f:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bba7c0078bmr328835a91.38.1797854153617;
        Mon, 21 Dec 2026 03:55:53 -0800 (PST)
X-Received: by 2002:a17:90b:4f:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bba7c0078bmr328808a91.38.1797854153076;
        Mon, 21 Dec 2026 03:55:53 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm4967216a91.1.2026.12.21.03.55.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:55:52 -0800 (PST)
Message-ID: <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:25:46 +0530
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX0BUxa/PK6TJZ
 2Umz6BqhbPDwBazKCaon+m34EZkANy4IXjKHGjU6751tIkdg8tRwiX/INOvTQDtp8sDv2jUHK6K
 p2k/U389AUvSabk+hwSwVUGBOOIwFX0=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2913ca cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cHuVoQywFmDqXmExK7AA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 5DYlFxJPS3k1WY8MaYTqQA8uYL3Tsu7x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX4pFAH0ma2JeA
 tEGzLpbBDDzw2tRDbsS1A/L12OvAOowHOXrusuHr0cXf3W6eSgKtTOUabuFJ0JpuED6Le8Z1uJ6
 jki8huTFsL1u4fEoyFHfAkXAXV/gPvsB7QVNBUSl/6RF1ag+q4bUZDOHcuV8k3X40Dqk8N3yO7n
 PZOSf4zUyUGieCJR0xhgm94V9LTRP7Z54w8VNZYuzj90tx4wua/MjnvdQDn7zTgIm3QrK+vByFY
 fp28J6aFovLathdkVreLntYiLW0giB9NDs+KvcryCdffjeu98q4DarFIRkBmKHBwoBV3rxkuiEy
 pWpIn01EdIK3j4NJkhLv6iK+Di7mqv/FfFQGHAJnbO4o3BfC8K/OjXj9korJDAYEBnGBN7C6N3o
 0lrQLKywKjI1Ivev5kLqsyXXddk86qCJzAEzF+xpg2LzoF8lSZw90ll0TLrCviGsMHeOdidmNPS
 WaeeCLARl1MWu7URvKw==
X-Proofpoint-GUID: 5DYlFxJPS3k1WY8MaYTqQA8uYL3Tsu7x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

Hi Tyler,

On 19-12-2026 06:46, Tyler Baker wrote:
>> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
>> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
> It sits on QUP i2c9 (gpio4/gpio5).
> 

Yes, agreed.

Hawi MTP has S5KJN5 on QUP i2c9 by default, not CCI. As mentioned in
cover letter, Hawi needs rework w.r.t. to CCI.
I will move the sensor node under &i2c9 and also keep CCI use as an 
overlay path, similar to Kaanapali.

>> +&cci0_i2c1 {
>> +	camera@10 {
> This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
> strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
> pinctrl-hawi does not describe yet:
> 
> https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com
> 

We did not hit the strong-pull issue in our testing. Could you share how
you reproduced it?

For the 1 MHz QUP i2c9 bus, I will add bias-pull-up = <2200> on the
i2c9 pins in the next revision.

> With both, the sensor probes and streams RAW10 4096x3072 on
> next-20261218.
> 
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> Outside streaming, runtime resume of the sensor fails with MCLK2
> stuck off. The MCLK branches need TITAN_TOP powered, but the
> cambistmclkcc node only votes for MMCX and MX. Should it also take
> the camcc TITAN_TOP GDSC as a power domain?

w.r.t. MCLK2, this will be handled as part of the QUP i2c9 patch.
The issue is that CAM_BIST_MCLK_CC only votes MMCX/MX today, but it also
needs the CAMCC/TITAN_TOP vote, similar to Maili.

This is not needed for the CCI use case, where the CCI path already
has its own TITAN_TOP GDSC vote.

-- 
Regards,
Nihal Kumar Gupta

