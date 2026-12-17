Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504488;
	b=oo9hT+48ouQ+zeYeO8KXaiAhg6zpPP8lm5beKsPUhhVyxBILmYDcR3OxumSusD2VfJHk
	 bUWfoxFex4N2PdoRVk31Xy8CeOTAoeUkYOs2v7hXmBtqLk9eXDeEgsCeMDAyRTrVkiFg/
	 7XnR4wEL1E24a2tRWPlC681G7Ms8ygUdhGuaA2836JebwjQKu/MRt5NvUW+Gud9B94Hci
	 LQp/hJT0gEpiCZic/fCti/w1O4Hqsw9+rP2WBwCNROoQk1GrTXIeyhhFNQNsYyxyUVePZ
	 HmrrrLmq0cjk/PPTzDkISCs4kjmdbj2LoKBYnqhcakP6LODIy7CkCR2dkhx9XDNyKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
	b=gjwcJpe3M3cqenn/iCQgtXqqMvqbleBagFAJnNdBULrVwxysx70Kjxd3vIXIV9l/E4zL
	 Wb+f18qgyiGag2iInzckLifNPbuo+9P9tF0CmVkpwym2X/4LIJZPkmmcyss7t29WSJYA/
	 Y7PeqvYUGsnm0BbNteZMbY4r2NaBJwCgFA6VA1mMuxXll+tEC4KwXkDKH9n3jRi1afJ3D
	 ksaAzsWunNOHMFJhkXC92phJEhnWh/tr3TErG6HyzEXMNvSiiyzZqP8P1xxnAhMwEvqYI
	 OGEeZ75Se+UvZHX4q9fwELmZYSZH/iKLksAsq1J97QOiunMW/VdYCOehYNdFVXM1OlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkXX5Xeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DA8z5s4x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9873606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9873606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkXX5Xeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DA8z5s4x
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cAqv2395666
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=; b=pkXX5Xebocci9NVd
	w7GacqvN1ATeCVMqOHZ5rt6ToRvTMhkuFA5deQKpvAWDls+A6GHlZ69Y3bcsvaUV
	VGECRjQEDkjFcXCMeLhGQSDKMyHQwoTZtpic+b5lfTVJrLdXJBC94jjZWBbon0lm
	9yh6l0l5z4TwizKl/Lyg3c04ThPXgDMNj3LKmgl4elJxysN/rAual2OZMqjMMuLD
	e0iJxVx9Oa0z//OYwG98RCcwV2PlmL8UBDEN1Sz+U+JgLETlf7hEsUakrmS6gLN8
	rowJl34KY65u9+6lKM/B+PN0OR2vgcDe7vEP7Osx6Z5EHjO5854XQeSQotJXMVix
	4u0jQQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkvvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ca150e6f0so18524485a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504486; x=1798109286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
        b=DA8z5s4xLnioDNnINTFr8FWIxS7Ir1jzQRGccOLE8c7xUeELSwC0eP4k0XQrKQ0NTX
         16wEle6j47njJznpujSxd3AG1Uzy8Elxfcsu/YxrzONgN6dKuDaT3UJUnV/gZkSzZr+A
         GhsDOEXJg93G/VIA0fp8vrJIfBGQlaxsFl/Qt9erUl4iXeO0tAmPNKD00OdeUINtBooD
         2P64kbMC0E4aYQ9oo2KmAoNbnpNpdWTBjDgEvQWFaHXkDkoa7/bbo23JqOHrKgzvPkHv
         b5RCZ4fY4LFEHkIMXEswsvi+QJuq+HyPw0JnmMI2AszerfZxYkhOXPFQbcLIgRfvAVFR
         3Rvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504486; x=1798109286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
        b=thimOs1rZC/NvI134Qbz4h1iyAyUSoBJqLOA0mlsr807pMWTZtYtknooW3lFEzQOHV
         XtajeFMoH+dvuJOskP0M1Hwj1s4Bq5iN3CNoS9MOegOoIhxwa2H8L9lR5nleYC3h81ps
         9/9Jfofct5oGJIhMC9XsHjTccRbckuqDhw+AWO7tC26iMYlCfq5R7IczHTDu+A9VQE9m
         CkQrIM7DGiQ74HWOZwDt0TiJHL7bzoHGSP/e/A41ROXezdbmaHeclh4gL6ziNQHIyu/z
         2YIVu9cOyeC+j3bVjo07xK0wDlK9nQzzctvf8yQFZALMKJnNC00XHFldC8Li9nFW2ELR
         RU1g==
X-Forwarded-Encrypted: i=1; AL+hErEKjlDeP9cH9mAE+obpZvbPTw64MI49cBFsWmbFNXn1Ei3YxkIzIO7Q3uPHr6yHWLo8gO2Tr7kemHi7@vger.kernel.org
X-Gm-Message-State: AB4q+uHdmjBp6tfOyE0AH46Ii3e5b5yObMiG5YONl7TQZZI7FTyRTxIh
	PmdWr8kI2Fke9G1suxhigQhvqE8S+HIixrS0PpHdHTIq6MQZDfTnarhCIzSfqhorFpXfHtCCeSE
	LJqBVnnYIq5Y+CG1CWoXBzw3Y9RhY9EMaP0bh8w+mD1A4LOcXW2tYWAhMWC1G9OLQ
X-Gm-Gg: AZFdTZfnislByYoOukb04yiQxbblryYy9rvhtx+E1XtVSN1CLG9Ch5PUJqLdYOGioLX
	HTkcuu2fszkcegorMMEoJ8Jw5Tm5QyykjJ5ZvO8123jy8AU/53tMc7rCRB9pX51V1XTajI0JtJM
	cymgRz382M/xljCDuBPBijG5P69lh5ujlfgmtI08L5qMa7djA9oGiYPdEMPpAzeuNxB0a5TwQeX
	4zABP3QI8d1IrHwywZkz3DiiTUdR2igwOn7xDG+vhPPCsEpEi1xFlh2vNRUc9qBRZ03nvrsHjsu
	9+zG+TIx/LqglJEOhnjZxdIYrrV5Ndx1+4ViBaGTwwCJXXNxnZ+UkL7Of+hLZSD9h/YQNXpEnkW
	mtYC/CTq2UQ34PwprV5uA9mYVFAtKnaWcCZUSl7bc3AjxlIU5gElHG9GFhZzUdQ5SHAQZtcWq0Q
	w87MUMAQ==
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr182039985a.4.1797504486057;
        Thu, 17 Dec 2026 02:48:06 -0800 (PST)
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr182036685a.4.1797504485617;
        Thu, 17 Dec 2026 02:48:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm1684426e87.26.2026.12.17.02.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:48:03 -0800 (PST)
Message-ID: <f79a6113-7765-4c27-8910-032e9b56a3f3@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:48:00 +0100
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
Subject: Re: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: u-Ko7DlymtJhozTkew4YFuLsvXmqXUw7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/Vmc5TApWuN/
 vofviok+bDIgKPSkwB9LkwOUhVhCncm0CS0RUIoTRX6+8GlovQQPt7iP3BiClmsb2ImzEie4muQ
 40KHOntPWN4zNR1wbEsLnUn9pN3rxr4=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23bde7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=oUkHkm2a-HuKAs9eKCgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX668NMLsdb4Rt
 nUooysn2TdtVyA9IIPtggbm698NiXbQW6xpW8qXISKwrOdDmC8/rdDsOK0k7oljtVA1eWRFy5rV
 HKmlKmb35KFUwEFPgbJVggLvtYX473LJcZee4YMP2OIAMYXvLHlBJD9vox1kcQOPgR1VoZi40qx
 hQC3y0le9W5ojuC9L/sfz7wMAF9wfCRrpkeXvdDpTGxw/AEU0QhPL9GHWdjVCKD2t1AnYghW5ir
 EEGTVeTBBlSE7oTgyToK0iEcdhsL1pTb9zE+EJLBbyVQXGeaIkCZZIqXNCSb6Ok+UZ34iiVkSLt
 XRK1QvRHSS8XDZkfDNAuF+95B6WDacjrM/94g/PR0N2mV4gfSI9HRqbCGbz56MIeOnm/EiZhj7E
 SbomoTu7JpWaD94FZTDblTRjHKolVwxybHAF8jGJxYGspAnFhHkqsgToIfUd3UDzNJm+uWRdt5L
 dXnt1TWRStSxdQ4yodA==
X-Proofpoint-ORIG-GUID: u-Ko7DlymtJhozTkew4YFuLsvXmqXUw7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
> Purwa IoT EVK.
> 
> The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
> streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
> provides the 19.2MHz clock and GPIO109 drives the reset line.
> AVDD and DOVDD are supplied from PM8010 L7M and L4M.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]


 
>  &tlmm {
> +	cam_reset0_default: cam-reset0-default-state {
> +		pins = "gpio109";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};

Ditto

Konrad
