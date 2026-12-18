Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606800;
	b=oVDtuj7lrRB3dY9WyDRV+xeDsN1rJCCevs2aOVsxqEfEEUGsSr6ItSclfC+aGIy4/iv+
	 aujlIr3U98ok8eVwHAtl8l+ItpDdr8WVvSLbaVSFip/xWBgvMcyDE3MYyOlfHvEcSkqkx
	 j6+BlkzfM/kpkWggW/v+nIOrYZ/mlRAygRqdj9ZTgEGnmKt27vcXE6lISB1rQqdb9sQg5
	 VZqYQJRZFo92zCy8YNiMvfk7/7PLsZc96u8MXKaKejoCuLAUsOQmkRSta+T06DJyIg5VM
	 KjfQNnXQx3MHLDibguLAYJnVC1ImQYqrpJ16KNOSNEPBXLpNy2QXMaua0cfCYQ9imcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
	b=104ciAgPSVDg842Kd5ALYAyZsaBbWQ14RCaoWFYFck1i30GgcUxtYproueIe1aiRWKds
	 aNXD//33G2eDUMbfi9IAwzooWzslAmqQagiXyPr/Holy+noGa33qJ3CCLj/ZmmRKkGxQO
	 8lfpUOnsj+Y1BeYy5a/XFZMQ5nuu1bLYFpnandIrepUPfP1aHCGlIcs5JyP5dfpDVez/P
	 4pDvjeWnr8CdGwlSrMwMMaEOga62FTAxhGUAY6NldQvz1n18rrGwrG2LfVpfDjIOHmxZU
	 XuR7FLS9faaJMrNMIL75dTZoGHoEzdKTPibKIBKKZn8SMfH9zNRC4f9MIz6WHr5etUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="CZjuyx/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fC2Wu7dT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416BF606A6B9
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416BF606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZjuyx/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fC2Wu7dT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEcB0s3018455
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=; b=CZjuyx/eL5tkxX/P
	TsGwg1vLweLP255IQxYtKJya6J6UNt76hyDKP8UhITRa7bhgGuvnXB64WLZkdXhi
	8C+fiHDLD7nykfPuayjdBdfFbWkFh2DqzBiyUIDIYdyssog+1PnASLv2icf7SklE
	NoajOMafag77J+wQQ6cQ570dkbB2P/dNubTpQHHUXr37PB8416oyVGhBSlPws79d
	ctfNSOJ+y03/D9xR+kGxquUZPgaFgHdUho8htH1+RfNpvpVR7AxwNmULIlmBXB7t
	53IcIIXFIBzF9R3L4gneiId201aWwhcP4xytBxsgmkloA8qIEberoGxiae3fvFI9
	suZOyQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7acajp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:13:13 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd741db23cso46076137.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606792; x=1798211592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
        b=fC2Wu7dTbq/Wh4TGyRuRutn1R92TGebAoOSgzcNwrHD+wTefoYJHDR/RiBZqCyZ2zy
         Fl1Q7ZpzVKSMEhTvKPrHl7YXv9+Ufy+RIt+y+3511Oa47wJOLie3p6SeWueN9qAwKVUS
         hlinVuyB+kDd9L/8BgFbPx0kOyxkkJMfP2vlCwqJ4SfKrTXE33pnHGYA8Tbt3nKB3dbD
         6SND0g/CIAUdG8wHwyDROn1hv5JaJ7rqi/ze+3uUGtAHoH+VQPOhycKx+fCFHl+7QPhM
         0F1dm4ht7JgMXWOFYEY5Mz7Zcba8gAVjfewzJ0Hd0SkHCx/UiqxDjUxSi8ECU4H3PKy4
         3Ugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606792; x=1798211592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKa8kWxdR/pxlJFmPjd/DN5C1nDDRpR546yaTNuiFuA=;
        b=Qg2J/oQ+s+hkuH58aiGL0BFHOwrZSxYVRLutZKA5l8GzDrj/iODhAssznBnU3YQz+6
         a8sCXvn4TDg8IonMH5dKEnT41lQlzqdTNBGKOh+CTxk+RJLEYGTqyqAgRFbf0NRZBsfX
         Q3tXYc6Te3JexGdSXqxoZDSA6ELfZ4FkzHfQr53LZLLUi39kFW62SecRcFStamUbIy7Q
         0Ln0YdTSeORCX6UT6qMHCQ9c4a7B2ozVZ4DxJc3ip4HjZbHyBauIAgl7X2Z2ogkTflCT
         MBzSTkupUrdE9i7f2j4u1IiXl7/8LHWQemB7xmEPu2D16E6uetIbF2EJWDv+20JFAPwG
         1xBw==
X-Forwarded-Encrypted: i=1; AL+hErEHdinGjcHMG7VsbxR44bTedbUQTzNwzC5M7t0bWarCZVbr/4ZCBpVyN75lifxXnZTcDebheDWpFRCR@vger.kernel.org
X-Gm-Message-State: AB4q+uFzN8yJ8zH1IO2mkPSnfvOPK9QnjONKQclxQeD6f9re5mB/DaVu
	qnoNlq3sJTrANJ0DPYzz9tPnFFRc99xZWSxwOkcea39qR3IifqhSk1RgTYBfC6ZFop5GNATHWyX
	ep5JMTKWI0HvqW5p3KzUQqpGsi5wo/GBSWSCrcSNgfGP+8nn7zvIccIaVlHtatjMh
X-Gm-Gg: AZFdTZf/xYY9vFF0tn2UdIdiCo1JfNWazZbgzc8/aVn/YNB0GWiwEhLEphCb46jCNQi
	2wOC3CpDKAuWKcU1d12PbqLiqrZ2eKDZlH6Q3fHQSxUTd+eOsVKmaNQjDgSMMcFBwZumgTaFGA3
	zydjJLXDFBRItQFnk5TUM7y6nrfSs46d9sEBy16RZvHuKqFDgUuhOznQdnhH80EK5bsHmfTdcCi
	R1423G80CCAvhAbJoHzXObBXtHeGXL5KYKNW7z+lYTfsczrHyyZ4Pj3ezNeEVoBACiX7pqpu1Pw
	KnPNZTG/YzP4CLyXlUaU2dZ/DJYL22OVdR+lrlD/muX3Pa80i9RHJZq3ySeOa06SKTjOzjCUXp/
	8PLNUGSFt1h/sIkns6FnoxkfyIQRaUOX0duDdcPWdk+YqrU/hwGT23jSd2+d0QfH1lI4Q3md/ig
	OvSnuwQQ==
X-Received: by 2002:a05:6122:e26a:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d06aac2dmr625394e0c.5.1797606792419;
        Fri, 18 Dec 2026 07:13:12 -0800 (PST)
X-Received: by 2002:a05:6122:e26a:b0:5f1:d06a:aa8f with SMTP id 71dfb90a1353d-5f1d06aac2dmr625351e0c.5.1797606791960;
        Fri, 18 Dec 2026 07:13:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm268722466b.67.2026.12.18.07.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:13:11 -0800 (PST)
Message-ID: <7393f54f-2250-4a0c-b614-39e2b7b09e7a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:13:08 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC
 channels and thermal nodes
To: Stanislav Zaikin <zstaseg@gmail.com>, devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, phone-devel@vger.kernel.org
References: <20261214172723.674944-1-zstaseg@gmail.com>
 <20261214172723.674944-2-zstaseg@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214172723.674944-2-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b254d89 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=m3LG-hoi448eENs3Gz0A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX3atHis9ip+VL
 y9lLM8A3aOqNY0HRnnJSNSAwIuz8FYZfvLp3e+jDVA8/t76CRjcyUgOQfFyrC6lsKNHGS4eTJUP
 kHoQIqrN6HTTtfwzDWm0liWzb9rOFf0=
X-Proofpoint-GUID: CPpYHaf27Soy0FNsSb-gHMNMKKBK77ke
X-Proofpoint-ORIG-GUID: CPpYHaf27Soy0FNsSb-gHMNMKKBK77ke
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX/v93KfRZNeHr
 sT4rhNM5MvFlnxB4IWBmENG3U/SDS760DL2zS2vEnNEJBQGQJ6HtgVWwqwOaT2Z3utiHHVo3uYu
 5S3zMbedwtZ2N35Qde2BU68Abm9avn6Gu0M+yh8byJ3s31JrsmQ+zP0sB8o3Mp2U5FGhuQHJPOP
 NNW/hc6Pn+Sz4Vznqidaztzl4SK2Lmg279VX4XzWG1w+VXEovvVgSUAYCY72JEVOb9qf+xagO+w
 kwa35leicPnJigpduXwKvP0dWNcTe3MqgOzqsnR3/DbvMNejmKUTVzRjb2oG7fhU9hi2lbVgibl
 RpHdavuENUGN2L4yWqecETANfTdAAo2+XLZrbpPz376b1BzrgQ4h+OjgYAO6/pAMcqBE6+hnQej
 eLpJULxZMEq6hT4P5LWDZc9WlPBtcVgyNdTeR5Ds7FTzvpIiNN7V4LLWKK0xm2LrVdAKsHbK8IK
 Ey3MOlAz6u4r3/vgoZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180060

On 12/14/26 6:27 PM, Stanislav Zaikin wrote:
> Add the SPMI ADC channels for the PMK8350 and PM7325 PMICs and
> describe the corresponding thermal nodes.
> 
> Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
> ---
>  .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 213 ++++++++++++++++++
>  1 file changed, 213 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> index 2d19101f3a51..b47d3cfcb0f1 100644
> --- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> +++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
> @@ -218,6 +218,106 @@ rmtfs_mem: rmtfs@e7d00000 {
>  		};
>  	};
>  
> +	thermal-zones {
> +		cam-flash-thermal {
> +			polling-delay-passive = <0>;

This is the default value, skip = <0>

Konrad
