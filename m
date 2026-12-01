Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130195;
	b=RhKvCeYJ/VZBbR4PyUj9OARTOm0mxAChOU2JeAxmCrCZ85yBDZ5mIGM5eoAuaE8Xgf+6
	 I/yChykIkrj3fkH8VcOyO3T3bC0gBQx+TeVoutsj0BeZ1vRjoWCrUBc2f3qWOve/uWSl9
	 wY//k4NcXBrp4bIZpGJrgYYn8IELhnFxFV63jXH6JcbFRcN84ycqXbeRV9WZ8iLdPEKZ4
	 lnkMRnF35zI6ZVTAIP1Nt+clMMabkKODq03XYnJMd1NtXtk+q4ktKbsAny+AvHBNpjXya
	 w3jzXszaBGcy1tdiLWugMPl5vP/2FNQqkx0eR01zpkis/Nm+5lb+Ix9izmRFdkI3gVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
	b=ttkkFam+1Lp1DfwRqcjVD4ub2waP8CWjSq0x1q3EzQ4vTSNIB7MB7G+lNshfb1NnAiAd
	 U/LWzFP0rzqVXlihIGpjsdH6Y08PNQjBC0YeAUcdP9HnAt7hEF9LDroHS3ab2ezhlNWHM
	 u5nskOo6vj3Sy/86sWWtsU4UgIiGnkRbFPmW0xcfWAG8T3FlEdR1aOZai2TtmvAPKRXyM
	 EKILnGsggZw8vV4r5UBsHTnVUYSi4sT9XfzcamPSQHZnenZwlsm8Y6rutR4IxVQKnintr
	 QXmCKEZHns/OOrRJymDRWl+1TxEYg4oxCxPo6/Za9WvLcoZz9fsiRpsSbH40ZCZW4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtJPOwMZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74411606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74411606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtJPOwMZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1c2d007044
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=; b=eOcBs8jAGw4M2pzb
	TOm9LxjUqzlHfohDztxvPnYYTRrEIVgjeTA1xFdLrF+P/CiQXIig89+UqCysS+Yb
	ZUWJ05iS8g5CQGldj9Q87o+2I3JEUDKOsc7LaMBVB55B5Xe7ml9d8+ILxgf9Wfc9
	E0pbMwoyQerHHhNgLkAkjnkYM++P7B++LNgobJhNrgG3p1+WBNv9M13zAb78MZvx
	23fjSjmQSOwjhBFx1aMDX+z0hPLwNJJE3SugTcD37qgtPeS7MOB02Tcu1VethZsq
	D/ghTUIc23oZcFwiOq6n4GKIxY3pVBevXmRwi8i8uPdmEmpmWxDiU+YTdrXWNvLz
	drbVbA==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng16k9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:03:14 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6e55fe73466so379266eaf.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130194; x=1796734994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=CtJPOwMZsRD/0YeDRJQH+R3XaHoZsftyrzC8/Ej2QoJTeK9+pxS0CgGVz9Id14A/m3
         Y6M1tqs11P3qu3i7v9UbnYL7SAVdQBcnMa5w3l4qhSlDovLWySGZP5pmG3QPplcFyu0H
         7Xp20Xa/aKnXNsgAcwR2owjdmJ/Gzk1okvfUQ316MnReDlcRohFrGe/xr1orxUji4WSA
         mUqC9Q3wSSerpMxWKzWXch0Lf+7ryXOvD68LOkeD/rn1XRXGq4FzECehWH5gl7PWnXH+
         7C2y2nMrfR+N/6HXZFDfZ7q5oVbABO1i6vXQhNYAr+BY+UkG/mGJiWF+ec1Gcc3kzKsk
         /bCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130194; x=1796734994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=0zoofgentfa6ZM3Hun11lKrcNZKKtyEhoBovI9+9rF87oi9HK5Pp79/kTZwpHRsqmE
         TwEmBudxTPhWG2JLAaz7/LLVFcGOK2pU8TayGdASfdG+UpXyMW8VEQKjwCJDnVuTu7bz
         IRWjYydtqQ9lC4dp+dW8a0FmIRJ2BHHRZuBQbYqmvh54D8waQxg2kz+FCJd0bJAzeLtL
         bYD7BTwN2PB9d/wfx1W3LAfPHRMQxvv+FZGcvXDwO0W1lVrpEjvraCRTHHsA7OwT9/rC
         1id5yfHjV8gDLWHD1ZHlWUH8fX2zvVyn/neRz04PTOvZMkrB+n9F8gvKaBpDoCRGqujX
         3JbQ==
X-Forwarded-Encrypted: i=1; AL+hErHipsOKTRZUiznhHjaKPvMangnVaWKM2t4bcSPKW3Au3jhGhoDp8Cd1JgHRuhliLZTrKkrZU2+56pGv@vger.kernel.org
X-Gm-Message-State: APuU4Z8YAths9ZqcoWgx13ghnJr25TQmHxlSyKS4XlV1yHyDet/1UlKC
	tUQ+lp/ZWjawobuVys9Sj3vCtHxBxPKd4wTBVCHbHUxXFXnm1v1+6HZjku7DvXykT1wPkCm8OqF
	4+33Xre/IiXgB1oXP2vODrChAOau2TrxiuBVKRoKUWoLp6QwKGv9gwwSt57oGQiAN
X-Gm-Gg: AZFdTZdm+EF0MlkMY8mWhdrAWGQoXGwphUeuuSq+er8oJ1bs1ut5UIJqPJLWAXcsRxV
	U4AVGpRCvuzXlQW1TiAxjjN/JCtV0bmwcdLSJfY8voQylc5cC9y4BQK4DJpB7GWObH0/FPUUJa/
	MU0i3z0GjqiOCyMrmRLgYg42ItKvtLxW52ApSVoSrLNOMc8BwgrEq14iS5vTFs5oAHb8rvSrTUg
	H7abyNOXM9Yv1KwV4jE6gOaNMbqMXrdYuoVPTXUg5qXhEbZq4ES5m1BMoggydsuxz0MEAtSTIJ7
	5y/05/6729ZXn+ySF5qg3gmtYThCk0i0X+7xvKMpjG0+YbE1QPwIqr56ccDGVwvmff1ugGCUlDO
	1437rPIyT0xK0Hq+yg45kTpDC5ZjEMf8Hkqw7zOzR/QUptKcD/INuyGgwNFVP5iiYv899Bg==
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809228eaf.2.1796130193430;
        Tue, 01 Dec 2026 05:03:13 -0800 (PST)
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809151eaf.2.1796130192761;
        Tue, 01 Dec 2026 05:03:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14780595a12.3.2026.12.01.05.03.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:03:11 -0800 (PST)
Message-ID: <6e93821d-b095-4f1c-ab0e-b9d1f66c64e6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:03:09 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: cGhKZ8H-RA6tM9bERqAb94L-cz3fPBJU
X-Proofpoint-GUID: cGhKZ8H-RA6tM9bERqAb94L-cz3fPBJU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX2ZfEpVjoQZOI
 woMAvTVB5Lw54BIEcT1Zlv9UC/Thw2CtReeZCmTejRLkAGdVbIQOddyMFv41xjzaXNacKYzX+JV
 alsqfQ7IWcbVwzU+w3nvXOvnaCe8PjVtpLSdkQ7pY2ilkC5O58M6gDJyKFd+bPPDIuwJnO/9JPa
 yLgRx1qLmyLdV71dW2/jWhJYUYv+Eiu8oFCN7wzD+2rJ7tcMWBFMtINv5Di6E5vlcKKzKFoQoVZ
 4QZQk9vzGuQbPqW10U76viN7yf1ufpkmXE5SLtntITZM6sliYTvS/+eZcn0Kc9YA6Lz2Xqqlvhw
 F0AFhxsrWMakDqWmaa78RQXK726q85hxbaOgbmqS5x+rS/G0k0pF09maTCq/pHESBWqla4OPPge
 ocimbh5Jg6zkOndkxlDaVSEg4F8eygWjyukxETuB9vUT355LLzWriHc0jzTynTEy+v7XNolivev
 Y6SIYO4vSj87raXavtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX0FILIQJgv0Yb
 9OSacJetu6nuA9zleEJUde500AVRY1RQGHrOiyE4S9GViR1zIkA9q3hJswXpaOANjLni3c4aRSD
 PcdAHcmdEqoTQI7sd7A0WV3Sn2iPHE0=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec592 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=yTDt9wlbDo4IZDgJe-EA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Add the LPASS pieces needed to bring up analog audio on Glymur:
> lpass_rxmacro and lpass_txmacro codec nodes, lpass_audiocc and
> lpasscc clock controllers for the SoundWire RX/TX CGCR resets, and
> the swr1 (RX) and swr2 (TX) SoundWire controllers (disabled by
> default).  The swr2 port-shaping arrays describe the WCD9378 slave
> topology shared by all Glymur-based laptops.  Boards enable swr1/swr2
> and wire the WCD9378 codec on top.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 165dfa11f17f..e3bba14bf36c 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -9,6 +9,7 @@
>  #include <dt-bindings/clock/qcom,glymur-gcc.h>
>  #include <dt-bindings/clock/qcom,glymur-gpucc.h>
>  #include <dt-bindings/clock/qcom,glymur-tcsr.h>
> +#include <dt-bindings/clock/qcom,glymur-lpasscc.h>
>  #include <dt-bindings/clock/qcom,glymur-videocc.h>
>  #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
>  #include <dt-bindings/clock/qcom,rpmh.h>
> @@ -4669,6 +4670,73 @@ q6prmcc: clock-controller {
>  			};
>  		};
>  
> +		lpass_rxmacro: codec@6a70000 {
> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
> +			reg = <0 0x06a70000 0 0x1000>;

Please match the style of other nodes - 0x0 for zeroes in reg,
one compatible a line

[...]

> +		swr2: soundwire@7630000 {
> +			compatible = "qcom,soundwire-v3.1.0";
> +			reg = <0 0x07630000 0 0x10000>;
> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;

My robot claims this should be <&pdc 16 IRQ_TYPE_LEVEL_HIGH> in case
we need to wake up the system

Konrad
