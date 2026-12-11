Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000697;
	b=LnC5+5ck7YyXPUlFz3mOiuONj3bzhsLn3jqf0FwMrLn0YhK9jTpr2p6nmLCISLZlrhJv
	 2TsmxgEzKv/JUOGnI3c3MwcDrhlNWCoQyHzPm0t4LN1NFl+9wVumRyl5iGR5RiHJjjc8U
	 TfCnTXnb7iBp3TlDaiER8SjsHdCuBg13sjMf5HrVTnk1ZkJ5Ly/221QsnGDAMvxu9chnT
	 ME/0dlPjwKCmk59voZbATe8Ga1pACCVwSf7a5kdtHaVsfA+SoLbARwmBVwiT4kMn2jTST
	 4tRLvdvLibeF6SZeA+3n/oBoDAjmAKkbzmMEbJkG72BTQFe9QYLoh+SM+T3TEuA1SoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
	b=2l6N7YdvUSkUSo8B5NQ70PXEOQklMKB4bWUtJNjUMRU/6+OAizkiDvj+MSGDPzU2NOYn
	 +9sfYzWsDbOTllyW9tKO1NrrKPiwntr+WbYDaNREsx8sqt1s9lb37JaSHnxefFdP6Jqas
	 b+ykSyhWONnWt9Zf78DI2bjvB3Wl+LgRqhFVx7F5SbAqY6ERdqGpK8lJXNOq6yvoibl0Z
	 U3MrwK16S04kHXe/XXlVICf3CCySZy2XoHXrwoKLJLzkja6tT4YqJnQkK5ypM0GRfy05N
	 BBO+jykpRhPOSdjsosSsDFTufnRbmaX0QP9zeLSRhbU9Qy9HIxxi6PFpuj7k7vK+HEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM1J7N4r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C892606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C892606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RM1J7N4r
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCxN074219
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=; b=QLdqNSYgKCmZgsuh
	3NsehKZ/STLTjdZvrcAsC5Sgq27/PHeSRM/PK8gAS5eVHLVsIcQ+jdw4PbS7QezQ
	euEsW+IxNeIA+ZbTcMXd9u9KvMWFz5DOuz4exPV1+C9s+bYuerTgGGEsFQyg6ekc
	dmzyY9hOzKwESOjYYuXIgm1q8vRSVubbr3PAGK/Cs0ZMGGb82c/bD+As6fk85vLQ
	B4tdP/euJokEGJhoF3HqcjyrL792iKfu/mYZiFqsmHsAEt99lNqMCDJ6+iQIfVre
	8sSSpi9FvH+X+awLKVd/LnwIVi0hjHr2wQDKoknd+p4Ul5e2ZmjmXWoXPz5Poc+s
	BbhFjQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91rc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a39a014daso4021485a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000694; x=1797605494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=RM1J7N4ry9sF3nXxgWw1VNraUTR6txpziLO8RpTHhy1EV6FUqT/NC/tKfQrdqAgRTM
         klLEah8lHjcj1lxbZm4K7WRiH+bo0W/a4T0266Xp5JlUxEE59sdq1LtgEdKFFpbvRKNK
         IrCgcBavZJZ51PVlDfhXYdEDlssmOhAENOj6OO0Vo5hKEiKahIhlAycnDjvtLLG4fB9s
         HPftRx9cXK7jTRG/9ztvgrIxMOFYpTPfwTH+PnSApGaK+Z/73LEmEWuVbjLU0yPon6uT
         lttUflyBoAKYQL2Ekt1evUuhK/vhgchwSCCEBvXA5h9Qo5V5mnNVGpw8i0L3kwK97rlD
         HxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000694; x=1797605494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=1vgxWGuESjAiogIXuC5MR7bQVWvAO2eljJgUg1710D7SYVmud4wZ0mIVZ2Eo6wo0xC
         2FJ2xXhQw4TCqAzVQqmDMbx2EH2E1ivWQiuUKCrO2W8i+BnOIrdH3qOTgGvha+r8DVI+
         NJonGdO+J197YKtCDXerDp8e1IdfF8csjcLIf2PaV+Xde/AYsOYdp8yFW0vTJIrIMQvA
         gAAMxd6tlpEr5E7s9RCK+2Q7uhwubgw5CekbdExZqEULJeHgzkvO8ojFV22VWGD9NILI
         GdbViq1mqBzsbAGBEJc/I/0IY7hZHoGKL0//kQ3WB4BzkYhQvObdmO7dhLdo/o1x9uoy
         p/ww==
X-Forwarded-Encrypted: i=1; AL+hErFdIBGXSG8dhp+JZp3QjMt29Ff1hHTN7HJZ7t2FeTFA3+jm3BWoAzFeAGj2VBJXXmVB9zQRiZuQn9gz@vger.kernel.org
X-Gm-Message-State: APuU4Z/XjJy+45DRh7OzvL8dXl0kAvXsUVpkzJFme0c+E9UmMbvpbUuB
	Ma6lJxZeHP+FPRylS32BFVK8fYpRB5Ijb3ljSK0xIiS68ft7CKO91E50prgvlms2JF5FVB/ukuP
	Zf9EHinPFSOd34n8bMSy16thIE8QLoUKULR0Im9rj7TuS48/IfKXReCs2AGZRv7uN
X-Gm-Gg: AZFdTZfYz1flSskdrlACv0AIAAjL1jHtrfGq1UAui7W68W65kAN7nsqM9gVRe6++lDP
	wkMZFniK4cyoBIfQIRakV4AY4WO0Qx02coZsKipGqXcMXdXCqlUUSnh6SDlwLYbzTcvHUD//3Xu
	zl+tNHlpC+jXEwduTwlRkTHAgeFULzhu8OlnW/4cuTbM8kuSSfbWA7s2/xmdmlavp5WanYRayT1
	ta7vvNMV5QjF3lV0iCnJEbadzJuoM+kFCrFUJ5nDyi/CaRr2lWySKlPx0KE6adOl4Q4gKN09Uhh
	uhBkeGB2SD04TrNwIkWlB/7Joa50yAvdJewGm//70st6vJgPO17Bpx+kwX4jz1OZRZ6KvU7GPFm
	FkljcpL507yMs4C3BRfyMTR9fFfyFWvyM+DXZ5Eg8XzxH5mdPwVo9zJ3WhFJxoUffaffAByA=
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356615485a.6.1797000694318;
        Fri, 11 Dec 2026 06:51:34 -0800 (PST)
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356611185a.6.1797000693823;
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda2fedsm840663a12.7.2026.12.11.06.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Message-ID: <f2362350-cead-4289-9a6a-80a1392c5ada@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:51:29 +0100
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
Subject: Re: [PATCH v3 01/12] regulator: dt-bindings: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfXx+Fkn37eSXo3
 Pn+xUL9o5u140i3W9Oixeo5w82PJit37MsKI49MVaLmo/nPU3jVbhCVT85PJA5zcd9RNBQ2Hjhr
 es0CuCGCw0txxmz2htXAIn3Ca5Gs0uk=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0df7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=gOHhlT8vcA56tdrtdkkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: UNoM0NLhzskEUVU87aKoBApn-4uZQjzV
X-Proofpoint-ORIG-GUID: UNoM0NLhzskEUVU87aKoBApn-4uZQjzV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX0cx5jBwe5B8x
 KAVGRAIAIYC+bQvW4409R0eSSWj38c2YkrCk3gIUv1MgW+nXplHKO5eZBJVr0wlIgzctEkil8V9
 wa4oVJDFOGCx7eguKnUgaE+Vq5jh3yI8gzKmUfE8b6eyp3AdJr+ASSA76nFS2Ww+3p5fgfedyk+
 zW6z8686HUyuNzCOvWDP8Ns5dYtR8rc2+e8Ka+deGSx2GdG/tg99DIR+dp8MmRyD2SjVI6QRAxZ
 hB1l5R5om9+vZUNMEhEDsEvnhsUcHaBxyv5yfZdwcWhksoDThrCk8dgsEuiTJsk1X4J6Qm0H5gt
 6vR/zs4D8r/8/SjttsKODbd5iRRbMDl+c7PxtFkGzhWbW/cVygyFZq2/XHTWGK+fJDGU5HQwyza
 7uM73l5RZDjqj7jT05/0RQ0ZA5B6Z73TAlrqW92BRSgGnsQ2sj8IXEurvOW3CL3z83GDlt2P5b2
 HiXfaDVIWPlbVNB+j6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The VBUS register block on the PMI8998 and PM660 PMIC shares the design.
> Define corresponding compatible string, having the
> qcom,pmi8998-vbus-reg as a fallback.
> 
> As a part of the definition properly define existing chips using
> min/max/multipleOf properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../regulator/qcom,usb-vbus-regulator.yaml         | 56 ++++++++++++++++++++--
>  1 file changed, 52 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> index 024b34d0eb1a6..7e984ab9a1474 100644
> --- a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> +++ b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> @@ -9,35 +9,38 @@ title: The Qualcomm PMIC VBUS output regulator driver
>  maintainers:
>    - Wesley Cheng <quic_wcheng@quicinc.com>
>  
>  description: |
>    This regulator driver controls the VBUS output by the Qualcomm PMIC.  This
>    regulator will be enabled in situations where the device is required to
>    provide power to the connected peripheral.
>  
> -  The pm8150b variant uses an OTG current-limit selector, supporting limits
> -  of 500 mA, 1000 mA, 1500 mA, 2000 mA, 2500 mA and 3000 mA.
> +  The pm8150b and pmi8998 variant uses an OTG current-limit selector.
>  
>    The pm4125 variant uses a different register layout with a 2-bit VBOOST
> -  voltage selector supporting output voltages of 4.25 V, 4.5 V, 4.75 V
> -  and 5.0 V.
> +  voltage selector.
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
>            - qcom,pm8150b-vbus-reg
>            - qcom,pm4125-vbus-reg
> +          - qcom,pmi8998-vbus-reg
>        - items:
>            - enum:
>                - qcom,pm6150-vbus-reg
>                - qcom,pm7250b-vbus-reg
>                - qcom,pmi632-vbus-reg
>            - const: qcom,pm8150b-vbus-reg
> +      - items:
> +          - enum:
> +              - qcom,pm660-vbus-reg
> +          - const: qcom,pmi8998-vbus-reg

PM660 has some more features and lacks the FLASH_MITIGATION register
that is found on pmi8998. But I guess it's merged now and the removal
is not that big of a deal since we'll probably lean on some phandle
reference to the flash-led controller to use it

Konrad
