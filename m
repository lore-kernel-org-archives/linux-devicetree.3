Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502355;
	b=P9j4TjzfAHElyCfFok+7CI3vClP1iZkTMV4fyvHmFlhGt+koEuTViBj2sCe7///pTtQV
	 c0nysWjiH+3lUblOiEbajYJF2vxunY2+3bzfNb8buj9u4NMXWTA3+Z12QiVFjzRCm6L3v
	 qDpNZr/wQQz119aKv25IGbSEkvzzjrzJi3azhaJeqPUe40ztsPxEVnZju9RHp7bwkK15P
	 ihKR5wcTFCpEN6CAt8Ef2SKa/JB1whRwhE9j/N2BekStHVP0+WK+tV683HHxhg6qhSDKD
	 MqKPasU4se3c7KoCFOjYX6+UddxFwdk3VZ8V3xetWhvwOZM/yC1WBTyG6PJ4mlw1ivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
	b=pupZCtV2wWyyIU6sAanBhhIyuDDMleuqw3PuqpdLia9jyep/3L8Zk0o7QTzKQ3nlpztJ
	 Z5Vh9tuPe5JNX4xlNICdKv5/Yxi5MmUukgBHaI5SFYuQxu38g+oDkiETB6mmfbXmdvMDa
	 FIWp5+3mAdH29yp07wZKBQgs/Ch1fncqRmeaAFPasif264vjmvreAGPiZOAVzVuR2+WhU
	 LJuc6zDbCGQvOhuAnYIF3VZBjLEDXq58MK2JDGZU9MevG8Fzpwc6d3wCL5tyA8e8WWFsx
	 /VS5qH0Xj1hkhLZ1pQsbnzaB/FjmURqGP3FA3DQwC+DEUJxIExm14CAtZkh3c0683xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Fy+/WO08";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahQLGZZn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAAA606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAAA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy+/WO08;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahQLGZZn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c56G2772892
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=; b=Fy+/WO08JjiWiqZT
	G2vXHukfy2nYMBDcRAuWlrj8zAe2hQ258yfgie5h5MG96YCKx5IwBPSUPWMM/uoc
	FPPR6KqH+7jV3auFyguA0B+KoM3Seuybf2FiKlrqMp0sXnuJ0DWsiV9qvUtIOkWt
	dzSnq0XJaHunnk5MiKbzjkN9TcqLSDwVXZmy835C8/Dvy6gdfz+MbiamAx5IgrVp
	qrWZiEbgvh4zdc2ZJRxnUJK/kHRIihoweIqO4OAfGwkvW+VHAYPugnf8Xu+0g8e6
	fBOgwScEq5fiNHnsIeOmCBsW+1dxmU7J+tnWT5f9wQ8xC1IxDp5x75TGQ7KKs1xu
	i1CQcg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3daq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:12:33 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso1305071cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502353; x=1798107153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
        b=ahQLGZZnSy+f75lDCB/9mGLlwKbJ5hnSt1jxQMDgt7jtmm/Yqoid+y/O44Y2gBdd2s
         sHzRMuMe5KccH5h25aROa4yWUFwc0gF3YstbsGB+dLdSKuBa/tIF4Y45evk+bG8qFyI7
         FrD7l4diOPrHhV3zQRbLuZEE6KTn1tF5jlul1S2ruviIPEXuegxUBBIfRfl8svKbOhzg
         MSCpECEZqKN3iXRApPLklespZ6cyAbszAQBldJPySsCYCoMFr1Y0nyWqMdg7wsyZMaQt
         KFSmZkQNzo0jwb7M2VJXTyQQhVkGQYU7RpLKOEbmmk37XgOGBHg/js7tJQ0z42JLK38T
         H7Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502353; x=1798107153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
        b=gVA3LLVQgiSmBNQ9te/4Rg7R98YMnLbHD4xVOJrQg1zjtG6eC2iZoFHva8ZFo+ihjz
         OpDpFC3epMWxowtaIDbDmZweXFBaizynHUPoFTsOb08DoNL4NYfdiuy0+nV+Tp5nuduO
         9Q2uBDDWYCMCacUZirHRBkMMBT526M+96MXJzWOmzxsvHy4nIVDfLUfV0V5r3lcd4xit
         26FURWfsPUK87Lv2/z4pd1J+6iGK59tRpHnIH1HLyBgMxOSjDoEkuymwi3ngUrN97eYn
         zNSXdONsH+rKESWiJyHT0qrzWu80WfqpzubUwZyxaRZs7imvY/IdrxfmTkycG0GgcXTw
         9d2g==
X-Forwarded-Encrypted: i=1; AL+hErFnx1HHT9yy6/70w+jutQ5aRnBt0pp7sUK0+lZweaoxaMCjv7X/XcP1OjWePr68f4oYhnDMe8q1P5yW@vger.kernel.org
X-Gm-Message-State: AB4q+uF+TTQoDHr4KcxNiR9MzoAF+AN9PlO3Y98fwPllVKCXGy2XPaLR
	iGPcShSiIIkqxTDGYlV5GQkRemAbgjpx8phAghSLuaBJ/PWXnDVLsY/xzfcQdhF3R/oAwdkDZdn
	q61vZW1Zp0cteFUSopPiOXH5Slz0hM9hjl2wxiKheWtO4R/Dgl0soKY6eRFP2ydk9
X-Gm-Gg: AZFdTZcUgcWE1h/G6qB3hRErCPa99HYvQpWMA17QiEQZx+wiVO8uB++mWY2o5uHPYSa
	kYk45khvy1GwmL9LtvwSZLoGyJJenKVIpFiEn0J257IiM+qpFk6Q2vBAWbU/msmc5g9edEFyPbb
	YCNfUfoTTIz9pVzGdf4soyz4cqN9z+7MsEMIAw1dVGPib0HeVMgkuBFwaVGGu/qLgn4UzkkOwbr
	zFacM+Z2F7qq/gs7D1KFCM8QqFieUZk+AFX7jhSO+PwCN0530MtxiZqhp1gnJR+mfYwmqIz9ajZ
	3eKf7FgfHQjH9LfQVJo/pFws+GzDMFJVs59qhVK/Si2Fi4wh3mmwggWiIZZxC/0mDJbh+x9Xvvm
	fkriEGoNcgo+6RPFOgAAQFleeSuFww0SNBsN3XJNvFsXD6OgJS9HHggRmKDlgtUkvxNDrm37dtG
	+wAS9Qjw==
X-Received: by 2002:a05:620a:398c:b0:94e:49e3:9f2a with SMTP id af79cd13be357-94f0e97fac9mr186605085a.1.1797502353278;
        Thu, 17 Dec 2026 02:12:33 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94e:49e3:9f2a with SMTP id af79cd13be357-94f0e97fac9mr186601385a.1.1797502352748;
        Thu, 17 Dec 2026 02:12:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2663385a12.20.2026.12.17.02.12.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:12:32 -0800 (PST)
Message-ID: <53c9e29c-d561-4e4b-9da2-c8e2f2085ce5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:30 +0100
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
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
 <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b591 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=MnevhTvgH1cmTkAC0FMA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: IDji9Q2hdaLjnMem9kupk8TIx4VAqDFV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX3x0R7H0VEFkD
 7foBDPKBjW22P6S5FxqEWXWgl2yAXd6i0HavEC2tarB5d6LKxbRK0+kmfmb1LFNMFfO/dlS62S1
 U1MTMbvFw1fxLl7KAblUlJieyEHgDpE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzwZDxYCfqCRz
 Z+0Nd1xtwns28rAXuVAXHGfwq0AzlMgfDPQWRUe2p2zVxvMX9FdH/xd+2K/nOBHzGz0WPtuC2S1
 60PoxL8bVodvdnYa2P5G9Sbeu6/lR8Ba3QghD8eawItR092C1t3yxEyLpEeb+UiD34mcpp8F2JG
 01K9j9D0Wr4LW0VYtgNQdXO/s/wFK58k7R6jtG7ju+Vq1I6wfVyWq/W0EAM8wBJjeUfJxbumdFn
 477IF4ummjdPHon/AeqImHccWsmg/AquTHTlal/syEksd/KIrvY0PTab54Npxo76rcvQK+j6WWA
 jDpY/PwyDt6E69NWP0+Umof8us05HVKjBgswQiRzksldhVmMh24deALWwYA5rvbwLnqLlaoAKAp
 /4HAU3PvZVL7JN2vFzzMigK7eGlezwdbGKj3FUDwc/lVK3/yozfCxtFyqwl/27J+vibQHglypRx
 tnjleOP3SE6EHdqmmLA==
X-Proofpoint-ORIG-GUID: IDji9Q2hdaLjnMem9kupk8TIx4VAqDFV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/7/26 2:33 PM, Jeff Roach wrote:
> Add a device tree for the HP OmniBook X 16-cp1 laptop, based on the
> Qualcomm Mahua (Snapdragon X2 Elite, 12 cores) SoC.
> 
> Supported and tested:
> - Keyboard, touchpad and touchscreen over I2C HID
> - Lid switch
> - NVMe SSD (PCIe 5)
> - Qualcomm QCC2072 Wi-Fi (PCIe 4, M.2 key E slot)
> - Two USB-C ports with orientation switching, USB PD and battery
>   reporting through pmic-glink
> - USB-A port (usb_2)
> - Webcam on the internal USB 2.0 host
> - eDP OLED panel with DP AUX backlight
> - DisplayPort alt mode on both USB-C ports
> - ADSP and CDSP remoteprocs
> - Two speakers (WSA8845) and two digital microphones
> 
> This device tree was written with the help of an AI coding assistant
> (Claude), starting from glymur-hp-elitebook-x-g2q.dts and the laptop's
> ACPI tables. I reviewed it and tested every feature listed above on the
> laptop.

FWIW this paragraph would usually go below the --- line to leave it
out of the git log

Konrad
