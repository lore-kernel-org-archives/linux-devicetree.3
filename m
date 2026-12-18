Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587752;
	b=ck0eNY3z+jrtFTSamUvYSbWG5tt43MAKEEe52EyA6AJ3PS0DTkvHNslmxtxvk4qTM2Xj
	 dfsg9KFozzIiyB3PdQ7+4SmhEy5AhC+qvjC8FVs5qADL4X2ptx5oq2BgTiR0w4IISbm/v
	 eUeS3zS4zZ97xXzPEoQgnNKbJ3yb3EM0otE0ycrBHLlYHROUWZFppC2a72y0ZQ5kWS3aO
	 5TnOm+T23yJtFDkmddESwrtcHaMHeznKvwv2ft6dgkhTI5E7MP77nhpaCScJYmeGFLq95
	 6JRc2iqWjVKB3onfxA861IUmmLuqmIJLAhKawjWMs7/MFySk48MV9ckqS5jUsdPoMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=;
	b=AzxyIUXJpckipC2ww6negsNi2UC2z+ARsTSZq4ruDkuKTwWhd3rCCjZQcE2v9+DBE+Ft
	 wNEW2rD8BP0Pfn2wFRkqmNvLlifqbHonfEimjHXbTyp4YeVOGFNOOltkrAImPv6byK8R3
	 fOCAXLvUowZAOUBCnodUH7Nu0y4CyOOdxj1P/0XoJkDGhmOba4lPCTenOEDKWyHPxQ3cn
	 ljej0QIe28k+OJ40loPW7fO2OQ/jgQiW7QB5wSYA6n0hhy/1h9SGMPyiwNDPMUeoSmImR
	 L451jUK3jlWwpI+66DZ2nfBM5+xMMVx1PwlKUkJDLQOEKiN+yl4obZQ645BFQXL9GTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BU1hEjH4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK8ePLjn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A7C606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BU1hEjH4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK8ePLjn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7pm479506
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=; b=BU1hEjH4lb07TK/D
	0+EDYdDFhC6xqCQwJCfpbSDmVsb8T0MwE6JwSpGkJwIjFTI45jBZuPNH+WaFIISv
	GAIGCW4V4E21YRBFkyiE3CPibNn9mcoZaaEUytfh2/W/lWnO68DuCKkgt4VOFe7V
	CN8xOeSYMKjUQGhPo3n84dGwDWbBlgiY7MPUudtYuoUzc9SpN2IhfBhzCxFkGJsK
	G5COrLFFuHvyBW8veTgw39aKKk6xhTfH2JgIJi5J0Ne37ETj9HK2WcN4cQk9VNuR
	wbPZlF2lB3kDaMuQxHHysc3RcN8sT8ZcTwyXNQTEGAM8uWLjdZq5nYh8Dk7MN45Y
	XfDdcg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:55:50 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921de0e4f44so4618516d6.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587750; x=1798192550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=;
        b=LK8ePLjnRDkwUZA8CD5Pt9mE2hF0MmEks8ghuT0MzjWmZMeNrxKwTUqKuj9JGl3j19
         NbiuusuVhDAHoLmGo5lXJ6CtlmoH4NIQcgaficUb3VyQ6TJ31g1CCQ4ID263YMVBV6sr
         nrbXBpXkrgwuzU+k4NJOba9PGEYPEOlVL7dYuEk6ZVa4ZdViJYJP5+iA38JsWfKbNY0L
         kBcgAyD8PnAkToXDYzZCMhHu3CvB0fCHf7BXkEKaLOLi2LtBH1SMtOG01fijhYQMZiz9
         AvxPkUPG7S+/jukK78OG0OhD0knUWGVpzdhwT4jQ75ZQ8yIHBEr4Jub6+jh+IxzYNn8c
         PfsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587750; x=1798192550;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWnhQjwid2pibqN71NMg0TZZ5BT0Igd2Km4uF6rwCa0=;
        b=Zfwt3mFC9AiiaGu6QcPwnrXAUv2DLLlG/laq4KE9BNfZ4+jdFgVCW5wnz9HuiwvAkj
         mmkwzWLKhlC8NPAJOsKLEhm90xiLq3LDOl68wtst7My7jRlb9ulytRQ9pyzm6G/xJUuk
         yAQACE/j/5Q4b/z5uhDAifDDO6UduGw4a+JL4ynfZHAV20TjHFcRR5l6DrqY+nDP7DJc
         sKwzng4swRoQ76xNDA/1CCtT1r0/u6lq6OIhPv4REXtCwe+OE+etnHZ7g72pwxLGGeJK
         k0IKm7oI+67BSrPdNjcfY37QJOiDTPPOAnnE8lix84u1EY9d/TODkEJeF912s/75hgMb
         Q8fA==
X-Forwarded-Encrypted: i=1; AL+hErE92xF59OabL0SK1Y7+8aJjZDOY/Cf+0AeJOaITLxRAOTjjiFQqXEoleIHIzrNry6rt9MmHHqlDEEME@vger.kernel.org
X-Gm-Message-State: AB4q+uEfZDygswevpdj3E50AAsKcvYPW7WsbQIVTFa7lHrlB9rDwQ0rw
	uDIG5vpuiMd1PaGekpckE05FO2L/lCPXqH3+ICKQih5ZLkoAjquIo7KRU12piuUMsHjUOVjoRa2
	H3ruOd8R190T7MuYqzVLHnKM0c9bQdlV8Zllslfwh6TK8wQVBzx55AD7mAqKWJmdm
X-Gm-Gg: AZFdTZfhTu0fsKHQEJHYK3mih+Oc0crbau7GEV3fp4w8xB3IiBZKysHzzuqcRrXVIzO
	v3W2XKVUUOQAY7sDYx4eOMbKCaE4dT37NuoM8ycpsJy7XAJJ1vXtZvM5l663ejtp0EEN8tTNj9V
	4qrzvACXyZ8JFW2KOLRtCq1IRpucVcN9Ot4eRZ+ht26/84hYm1MjOMtd3UyAjjB3/I54uQE1Qyi
	Wsuu1kor/GcoIa8yXnpJLYFKOwDRmiKN9YkPSw8J2cyWhJC2Pd03TRaadbHcbJhBRMMKKqmxqpt
	4a4cgbccq+nQjSUfsgnSTs9hAggftnike7nKurYdtIZ8tGSnDLjTK1fxZk4/OmhuqOx+rg++CMw
	Drx383ZQ/+2quF+2VMV3mvmv4aMTUoocOywDC5+DpWfr3BVTZWlUDaOlnftSS/E7ZnR84gJ0o9o
	10UUtZxw==
X-Received: by 2002:a05:620a:658e:b0:94b:3ad:634c with SMTP id af79cd13be357-94f1374d93amr769813285a.6.1797587749634;
        Fri, 18 Dec 2026 01:55:49 -0800 (PST)
X-Received: by 2002:a05:620a:658e:b0:94b:3ad:634c with SMTP id af79cd13be357-94f1374d93amr769810985a.6.1797587749142;
        Fri, 18 Dec 2026 01:55:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm3667331a12.30.2026.12.18.01.55.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:55:48 -0800 (PST)
Message-ID: <2ac0ba66-e853-48e3-a9cf-973dab42fdec@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:55:46 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add the lower
 panel 1.8V supply
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXy81/MkFAeyAK
 Tybsf1VgCSkwTkg+Y+JEiPEzaQmH/Mb/ymXVAS5D4HOgWoDAy3mgWJLxbqr6fUvnd4j/3Sk+nNT
 zhsggAOU5M3kq1apINaKcs//6PbM/HkMnCJM3tkLslpoEScvxotoWY7A+Zs8jyaaJkayPYta5Dt
 /Img89efeEuuPOSx8d20cYXT8E1SBb+89Hoc5ZfTWWm0DP4mYvDn9KUYPDbtw8EmClebaCZlswL
 YSOjxd53GfE9Yco+zwXzoPUTgQkF/0kw0edJXOPt3316Z3G3jVOsTQ9EwCgjXFSKVvWlBgFC/j8
 fsD0WjTW0tbMyLf/2+5QtORbO0c44I8L/BKT9xykvR19T2iCID67gMe//59No77E1+sixPKBqxX
 lm8LbcIS08HjcAiMsoL7KcK8DFpDbhQ3FsmL+p6fUiTb0CCdz2Gkdtv9Q/1KqJOs0Jl8NJ4k+4H
 ahV6N7RjywHaPsMStZA==
X-Proofpoint-ORIG-GUID: il1hsdCN67r9PdizXINTvBiK-zWjTb9a
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250326 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=KXzRxIleJwlRCTj0rukA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9wmMUOFUkFQS
 U6R2wRF9ySWaKHMO/zLa+mJjmtihRwfq+YkE2M9TjUX73gqy1btKRQBUa3J4sOTeFnbNKvOy9qv
 kgHqsSSgR4WJ/GrMFXPWRYegmthDrAY=
X-Proofpoint-GUID: il1hsdCN67r9PdizXINTvBiK-zWjTb9a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/18/26 4:20 AM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> GPIO 41 switches the 1.8V rail of the lower panel, and the TCA6408 does
> not answer on I2C when it is off. The bootloader can leave it off, so
> describe it and keep it always on.

You wired it up as a supply of another regulator.. perhaps it
should just be a supply of the IC?

Do we know if the panel itself has more than one voltage input?

> Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
> Assisted-by: Claude:claude-fable-5-2

This tag has been deprecated for a while, please drop it

Konrad
