Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244147;
	b=zQ5LFwRKapApb2GMzGvZZkmor85I1sdg038iWEKOzJKeAF+LUBTsYNbzWknxeJukW6Wh
	 6idd/oYrGZnQ+ceJtUemoGwhNloHVwXlg9qu/zXl1DzHCC0adWXgKu+GOlMeHrMc6gG4g
	 y+SeEqwdww5WKz/QusxYQsnn43Uo56lEAhgXsWnNtGz7Ib2omOVXwlNApFSYJxqxVvo8V
	 F+PpYzabpHFiyYnsv5MA/AVAQDaPXd2BoJSnyWF5uPMNFTpmL/fGX8HNAd0SF+IHvhMdf
	 vgFbV3yoSMaBbN3LmciI6Mr/XSmeyD18XYBvMKzIr+B6erhbCQVakY8wTUyk6Y5hvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
	b=zmJhn/daMI+EkPq4x84rbecXvNwsx6cTX8QPb7aqJscU0CVHAzcgOQu5NPNwrouG1c/q
	 m0rK39zu537VPA7jhk7unVVajuRiYUibl7/MGBZqGk5wWtFEJI4vJnm2y8ymwksJ9lOQS
	 JTnhGhsAJlT7b/fW5nf/YsnHD1gSMzYZaQAMbNgOMPcqetmLc6E+E9Jcdl7uDb27s65o0
	 sNoyrl9rFTn/MDlqaCZZ45nzWVvcnVe8DgJHo311T3D0VlsjRRM4gcxwxTujUqThrEJau
	 AY/UuOKpQaLx2zzggTUsrlmF7/mO0Ll4vvdjEg+W7AiVygdKZ/zwTVEoysYDQTvHqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3pNoBol;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYHlcEUT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E182C606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E182C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3pNoBol;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYHlcEUT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9FTk11688634
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:29:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=; b=g3pNoBol9lKQhmZJ
	MMr7NLYiUZQUBJTP0n9wTu2YJGm18p/Bh3ABf5cvl/bFnnhrjdjZMfDn+IYK8DHS
	c/LfSTK+LLZTlTHxlm+zQMjbsJ/CjJ0fW7kSyeHWNTpatk6YLhVsRDR2uI0wCH3x
	LBL++YXnZ3uS3ht+oPPpCmJfW3GyWmUlfUIWsdpzCZTY4um/DEeluxw4XdOkjVLm
	HZxUCsTEJ6Pd1X7jFOC9zYvlzO/9hhEUxU+BbUZOhc1a3V+fxLHsrbmHrwiTceRd
	A60Eg+s/JoylZDdRFP3w/qjT282+Qisp/7SyMp8LIb8Jatn2lDd1q1Bz+g6C3BLk
	X6SxIg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu89he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:29:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso5031701cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244145; x=1797848945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
        b=VYHlcEUT5ruYAKP6jfN8MUevSeegDR8OKZMzSZ8uiyrnJYTBzbcR8S5+gjwIcN/bQc
         /OqvA+J40VQ1ezoOsri0rADPiENy+1dXz1v8RYqnXp8Qo6RYMNHw6/8wemsp3xVLETed
         R/Wt7Q5n08+Q0czpLeooKMj366S0/2uCkUZWp4StsrnrIX3WykaWvZrgMEWv9Ea4CwYM
         mfevQSBOmF0yzMFQtrbtW3JgxYFJR08hfXNIe4QwUICmKVOrs+dT3jOyPpXpmGIeB1CM
         d28210X69nQ3UlW5CEyRLBymfehcds4ERy8h6MRip5Q6w+c9Kol1VL8lHZgehe+EJdCN
         koHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244145; x=1797848945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jML9VGfFOLbHUikkDVPsivO0Rh7uNeaRBuwN9kkSpqk=;
        b=Rp43QtyrJwvSlAzHvQL0E3IyU7Adp3Op//we00WR96uAkDMkySuxdieE2AyOIeLEg7
         0+2M5XRrve3yoqyInRgMeJK/CBiOOXmpviKEyvkwkBUYSM8S7LD9CC7q6U3PjF00NnNN
         ETdK7F+PiKYKoiaDZdL77i/Qo4t5Ntm8jnnPZHJK8RTKvgfXPoQItHyHOc3rXbWaHJ0e
         zeWCK/fAJO3WtQdqC5x/c0Lz/9PWSYeQDU5hYqhHMt2bTkj3A56g9bmlG3G9o+zT5SMt
         UI2p2WznK0Jn2jgIYNsGwmu8L4o8qx9ulnmMK2f0D8MK3/DmSTK0iQ+PqOnT92MtrNzz
         A6rQ==
X-Gm-Message-State: APuU4Z92bbglRF8SHBYNd6tG8r6I+DUC+C0KZ4p7NyABdKlskcDbLaP1
	0Lkeb3vskBQR3gEIdSRwAUpQP6LB3uTeOItf45Hveqta1FXiOangryzkskezzbEba9ibTOrJqbh
	u8ZK3JDXXM8P8htfhZu7OL1xZC0P3CKFxJXATyD9dEf//YQP223ynmKL1oqP43Jj4
X-Gm-Gg: AZFdTZfgh7GtYfE2kaLlsXvZ4Dkm45E8+Xudd0+WtQUYMxL2qXMvSQm0UuzX1/LYAa+
	Sc04ll8kMXNe9iJYyfTxr5eGqdzntvWDBWn7wZs/uZYVvLfZjdfqbyHH6Hf3B2hAr28fmagwJRS
	x7d+xl7532XjQRdc/yAifAYOkuXnJlDCESCqMhdwdD3ntGVK73NX5SK8/IclfB7D+TCPmIIDkAE
	clK8lshonae7xt2blHq3CyGZ/PniTbJOaP5NYx8i2G/3/ufa5hVYkFvVHYT7XS12Ih5Dg3U+bTV
	FJe6qc1c1hAML/ivGIbR8OVjGyjPRb8WFEWhARfX/KymS8/VMLMp8tR5UhbdfH15iwDupvwDB14
	mf3BKMCC96bVpo1VEpvt6zmG+ZbepMawiOQgvIiqh46/21vF5XXlQMe2+uZsqeeNwHfc1mRc=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr197006791cf.0.1797244145054;
        Mon, 14 Dec 2026 02:29:05 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr197006491cf.0.1797244144687;
        Mon, 14 Dec 2026 02:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm162384266b.10.2026.12.14.02.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:29:04 -0800 (PST)
Message-ID: <a533fe7f-0c16-4493-ab6b-344f7b4a50be@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:29:02 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: Add Razer Edge Wi-Fi
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
 <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-razer-edge-v2-4-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX4D6Uun6Q/xNW
 zZjN0LJjg2YucSJ+Ft1oQWzOA5Dzov2tzwXJ3fvhzpwMdjgH0AOoSG8dkAgKsF52F3ayhrWV+Xz
 cf0/+g+4pD8dxa9UH0dmaOdpu/O/IhQ2fWPxOICLeBN/tMjj3stUTv4ordMylXjBWc5Vlo1X4EH
 2TtXzF556g6kbDtKep3BLKgeE4lH0EyAOoUPWez/y5Fk1QvMLWxZpfampGS0EHkBKpm1WkJgmej
 IUWPK3eyor6gkX5pxJ++BtpIijQ7aZtO5nT4urrYfWaJalOygs272aSHDKxheI4/w71izg/Jczi
 Xot1qjgDw2iXe4YPSaWxc9iHoWKd9ftKOJA62aRPOy1/LfYt6aWMtPMDWsHanHGhXUELWUOQjhc
 VQy8NxcoYmCAgxEw5KZ3tTcHfypIAgARAEe0CbQ2I4riRGzriSMF6D6DETDag8dVJdzs85ydpi7
 TUP0iAJJ4XR1pa4F6Yw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fc4f1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=jTPh-tEl6ofEGjcJrwIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: EaU5Yi4DVIi-aqzG0Ke2-bYeZqDFQDlt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX7Dvg2+OzFA3N
 fKjlQxYzFP3jASAz9uqSWHfNg/8qPPXukltYG7ldmCutK99nDPmxH91meT7OLrvcY0D/u6JY/wh
 aY8xSiKuvaH232VKo18WfumT+DpTyn4=
X-Proofpoint-GUID: EaU5Yi4DVIi-aqzG0Ke2-bYeZqDFQDlt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

On 12/8/26 12:34 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The Wi-Fi model of the Razer Edge (RZ45-0461) is built on the PCB of the
> 5G model. It has no 5G module, no M.2 socket for it and no cellular
> antennas; everything else is the same, so its devicetree is the common
> part alone.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
