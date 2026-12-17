Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500421;
	b=tN3qbLM31JhAfZHVOPyvbD5scBkJ7xg/lG2W7EUmbyN/XhXKcH/0XVDwjl7usA5yZIme
	 n9TXXCW2k6Ois4j+BaZUIivvn8gK0WHf/2MwvTt/DkN4PSzE8brNabCxI5/RoSfduHr0l
	 oFxA9av+IpHaI7NpV46Kxw/K3q3cNciDudlcdEiUyjGPqfBo+6guKJYfcEb2u2ZgcypYK
	 QM7RKJ2oT1UcP6Adc5qW3V7AtaG9vDB/0bZ+LRBiwcXrjEjV34wiutZ+0baXW0zXCWb80
	 FZopJtNIoIfxi5LWVIJvbeQOyhFSFuZPflDK93YfM3RIBc5mDxHFV2Z9f0eVXlv5Etw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=;
	b=rtquGxrxkWskwKnQhOyY+Ni1U+5gnRYLbwPZsak3JSZr3o3jwuJ92mW+2o6jQtdZDZ1s
	 XE41yqFmC7XwGzJCvVCXXPZgdoLh8EGhBSChPztF2mnVuQfeU/UHZZyFiat2F71msKAik
	 pdVVQyUijLVbkkGHmr+TmVA2AmblvAUcS68lS0lskVvl9Y/EbwR1UzvINCFIn5VjEE4kq
	 k2UWhGwF+PLh+E/L1XTKZ9gsj9Z6IrWo7/c4s0fLJoGbcO2zYbGLd1LSaKWSXNUuGILS8
	 yHKnie3DqwIKYi3pcLHDSdlhtioVFT8p0vSva4c/z043sKVK3D1bKyzW6NpvMkBZLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOrvdPI4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/NXVpO/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1998606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1998606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOrvdPI4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/NXVpO/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3TM4071325
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:40:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=; b=cOrvdPI4l1PqyknG
	WiPd99qDPv+3vxgO5oEkklf3OqBGEr+AiM5ZLd97oNLP0bGLHyeutQZdxRekVBz5
	ggSV6XykHAP+nCGdBWMZ4FJW+EcrTD4qEVxKTIr9aAnA3m5gLmbc37gOu9yWNvWm
	hwniMpXFXXVoNb5IibAj77YknI2/pP/Y0Dl0+ooW7sVb1oTMJyV/EvDb5ukTHxOy
	aqzai9/ypRMBWvPS/TPAwLJD6daVlNcvgaW+f+2Oqpc1It69ER0J0Ll+FX6dR0MW
	opxQXCeTuIpk2A+ocwgeeiVbEFH71sFhyNBPvGkl/bq3QT4UZ5vlEycvOGyhrCBf
	wq931A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4bx5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:40:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so1494111cf.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500419; x=1798105219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=;
        b=M/NXVpO/4qEWGaPP3Slex8cd9TrcKYZ0SKQW4JQlQ97Uo3MYrHKv0KCiTXoIgvNy7i
         ejfJCIsNBU9LrYaswaIcWmn+Ov8IL5Wu6AjoDDl1+MgNsH4+Nj3480jJLTcZ2A2xD2qs
         ZzhOdnQ0QXB0xpALC1lIdfj1MEGx6W3EDSlZckirjCcltJUvLusvIZyPkB3N7tD6Lj25
         VNrMefBpOmLMc1lQytB4f/FOg0NXAkeTaeNs8DKrBEeQwnjiFK8IWqkLwrRx9eF99sL+
         xynbz7OcGd5i62XzvQ8ERAYVLVdPSeIIZK6Wchw6aL03dGp1VDzGoNJONlIdr3Z1CANJ
         Jsrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500419; x=1798105219;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=;
        b=GtqpeqecF27MwpF2TXxwZt7KrNP2YFVEqxLME10E5p5SJE/Glu07eXXFIsOyei57Op
         QYznLuVDTyEyl5HC07CnOG30zAHfvyMxCUcXoLN7ddivsEH7dOiRLTjlmNzKSU/b6PyS
         WSgZcmdCl9AEW4jzBJV8ojeYjNMLFzK2HnsNrjA6FlY3vgGYIXGSxeWKPPD8McJIH7bi
         eM/a+uqhS9RLGUJitcloEwFc1/xxJs1Pk6btrkWBz+6SsxlHWX5KLwpafsHworccTVmH
         r8w5yt1fTglZiMuBLWIq5/9+FeHtFJ8V8L/il4DKEYi6qG2FPD814uP+t5qclWkoItbQ
         eIBA==
X-Forwarded-Encrypted: i=1; AL+hErEAWowRLbSKVfXe0g4N3VYAvXZchg9zrUwVmzsvg1hzYTNZ+MWnRR5AXMcniwloLNLXpZmYGf213v4o@vger.kernel.org
X-Gm-Message-State: AB4q+uHxu6sxtNnBlzpeB65A4+1sU+enMTOi+1KnITokJoJ4cWd0XVPL
	kf4UwZYF2oyAFMTvECMX0qwD3JrPvyeoFIQUcfa+mFKe9dQwMGQpgwT3t1yfChddGHLlYxiaG4x
	rgThGrzp86OebRzt6ZRF9KwGYLMfjGRETFtCH9i7o69hrhW2HsC/qiWSxVLYk57JE
X-Gm-Gg: AZFdTZe2ch1034miSV8sCDJ15tqeB8DjDmxiO4yPHgb+bujhukNPcjEyCNzzYFTLeYs
	odVfcRcJWcnbgGehO25wV+Ch69/YNQy73IIz+uAZEOSiSsOEa7BCqmSDROty0u4DhHsYKw+e22C
	BYNcG9CjHwXj/eVboXUaajLA7Aizr3dwN2ne7wQal4CPGL41BmhMgozulSKdbFksY2jcpu0e4vF
	ZYqsN4dDmIooaYJuSffpqe6j2k4/+shdQQwolQKQ+FtIHjX2gNYjM2xF+hcoBVoNJxLEOGdnk/d
	rkRcTz6YP/MdTvtP9doI6MFWlLAh9VhH1VMetsSxIFapW7Udm8ZrGi1OguFuzA+XIPMNWY+UgYJ
	tahsw7hXqq1QghHE13jjRxYz/jwvX4fnj/B1RLs2JXmU7NVH80AMn0itiZJAHU7sNchri1iKaV8
	ms+gg28g==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr16924311cf.2.1797500418816;
        Thu, 17 Dec 2026 01:40:18 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr16924071cf.2.1797500418298;
        Thu, 17 Dec 2026 01:40:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm27884966b.58.2026.12.17.01.40.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:40:17 -0800 (PST)
Message-ID: <483fa7f1-61b6-4014-b2c9-32b0ef882636@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:40:16 +0100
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
Subject: Re: [PATCH RESEND v3 6/6] arm64: dts: qcom: sm8250-hdk: Add PM8150b
 LEDs
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-7-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-7-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX0c40ZFfARGVH
 6ZokQddWs1EZi0b3FuelchNaqcJzA2gM1K4aMTBb8b0LM/tlcB8Sthbl1hesTH4Ml7+uuAiSOl3
 DARQK/Oyasdyx/CPKO3DjDv5HG7PlKGgQd2S00fd5a31L8oRjv4J4JGndsj1tO/mFpLr2RaIhcg
 vcTXvKWKesTiZ1KdztrutkDm8qmb1BUhI3DnwejvS1Vt2+j1pLTCqBwO9sjLZrELW8p5Wax99Kt
 YfPTTCTaZ0sI53M7TKlqslc3gru/KJyjHrW3Clup9W4PcTVd7FIL0qms10KNdnvvwsUWX+W0hnb
 allfhC/e+jQWmRx+MbBYnc9I+ISWlcEn+cn5KpoiHgERtvHf3tvH5Jh6hn7+Zt72NICwEft9z9V
 5f/1b6YARMcREoTzTTa5WVbtiCcfs05j16RHTQzSHFGy3CnEuPzJbJWA44b5GeTm7ZWhQDdm7QS
 1Z/LeZDmopn8zWc98gQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX9iJtMdslr7ps
 dwFUfOBMok+tVAa8DniohKRamyqCVVYyOcxTJxtZdC4/2NyBotlE9P7N85/qGeDQoVXV+dZWRgR
 GeABaGBRid28WvCX9g4uNeliRv7Ze4A=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23ae03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=CPBvV9PWOSybyMQt19YA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: sdzzVDZUdJUF212NWMZLx3mnpvQsmIez
X-Proofpoint-GUID: sdzzVDZUdJUF212NWMZLx3mnpvQsmIez
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> There are 2 LEDs controlled by PM8150b on sm8250-hdk
> which are not added in the dts file.
> The LED1 is for heartbeat indicator,
> the LED2 is for wifi activity.
> 
> Enable the LED controller of PM8150b,
> add the LED nodes with proper triggers into it.
> 
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
