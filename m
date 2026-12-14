Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241525;
	b=BlcSz0RudGn386ZoFYEfbLfobWI1ufpyl1hkhW/d7I6ZhS+FJInosnCuE/w4cjg8izL0
	 Ispoa2oX6Ds0Jntmx3qj15TnzBt1+HaKvtrey2H2Bn1NcuvdvqFf+9ujC37yNQeKNhQ7B
	 4VGWa96wq/NbJqs/zP6PpIu0bWT9qcs7g1NKO+B0MsBVoi+7A1kAp4jnJmZGMkPBJjT5V
	 4FKuZRsDXN+mAZ/4SYqaNyATn3cpCkigq8EqpgIlhs+KJF5epl/YW4BqckDBvxw3VwEGg
	 MhIUB7/bMtZfv58Y1qJEvvtt1drB8rxO9l5EWmB3Yt52IHMlQ9C8KXxERWqM/nJtv8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
	b=KLTdd2FOFxOutVkCyNeYk/v3vi717b/bHZdjk3umlMFZusts0AaHY2lFuOuNaIZi21Sv
	 sZ/ou2+KilAfWfCaVJSsr2xkvQxydifOxViCQC1EBFVp66JC+DIUjOK4clp5ezSgvSiMz
	 SH66loqET/oAEijFW6j6iUpmrSwxmeSv2OfiOTiH2Bw1CiVDQfYx8/M1nFpk+dD/wO7Qt
	 8Kk3hywJB54ImjEeWi50aSuKbZn4zf2bl7JKmoOq/DgEM1XFPPBQs38zg1xF8yFXhG/Ps
	 EFE2eS+vz1z3qbwPIn8kgHphEnYVYYvViDeE7ByRe2+rmZFjkYF5OOhHYqFwooixFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985C1606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V7bS2831902
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=; b=Dbr7gIJKDlZsYpmw
	X6S8a8TQsEKau/sjFJvIO4ymqw/xKgczd9VduKxgTIAesKFmBO9XfF9vZ8XKvjRB
	4ZintldO1Ls7ZwJQJ/GER74EaoocUubZYfdfaJg3uGqu+aEZgEdtI28EM57hOdk3
	kL78Qme033IoNkumS1QoZDIV2zBPrWx+N1/0zgVvyGt2mKdcKFHdmYAzU1NM1Rrx
	JL2579kaSGULuUbWqG3+EO5iT4f+ZrXHt2Cy6CH5HWKpLvhBoL5k4R6rToB7cbhV
	a4ojQehoSGm2i9S5Q7WUnsP9b0smkSPYoU8IiRXP0UMC2Nbym9wm1Zm8yBeERMvf
	cWdRGg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrnc3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3960dca5so10118885a.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241523; x=1797846323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=G80PHmxu3wGTUyLxoWoP241UQW3FAUeb8lbnuIQskE84vvhuDVaE+kxE2oL6CyhmAK
         /oZsTIFPq2xR7OjddgFAaHMbXmFOspLtyds+aqiEYCYrfXVsgkhwqQFc3qoPZAX8ff15
         zgY81aJbjqiUnZTCZ36a+UNqC1nGGJRCT6REzXb5QLVbPx/posloTe92Xq/3gI4xJHrh
         sG2gGuDEATLyR0aGg3vyrckuRRG8fzMUgGi8VYzyAhdtxdXBk3fV11Cbb4HDDZSgwpWi
         jhkWozmis3xZ6AoLDqXPJ5TyupJyYYdAPqPf0jtf/op43p5yV/Q9KM14wnqRWiMjuluD
         oFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241523; x=1797846323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=VH3IHTMCZ1JWpE4FWrwxs0iPx8ptTkt9bCxOwj43Rdw2de7j50J0atsA91IQg3xdFG
         3x4d4Rveh6RF+iPP+nywxdeiP9KuxLXTFN2FOgoLHIzft4A/mWGtGj6Jxix9w/jp5mbf
         +UiX8f1JKPn+oOwFSMHHmvKM3t0WyuO/Z2hI9xODq82+pO5ecS42mN/XO7PoD2L3C86/
         9Y8J2Uuh92MrbavifFiDHcnc5Y2N2NK8CijcOjxr6SWDEiHnMevv3c1Cuc7Pmq+geNnl
         L2+9uRm8kHvXCo9MZczviSCh7hWPoxJOdkL+zFD387gzaL3qWYSE1H0fIkRPjFq1jjO1
         zzuw==
X-Forwarded-Encrypted: i=1; AL+hErEjkzdNqtAH2Xwkiwh9h2egAVWTB/QaaUAnHzx+ovRSzB+lKb3ls/tOoRYxylA7/neW7q9X/YpJrlhM@vger.kernel.org
X-Gm-Message-State: APuU4Z9yy6C1hsmbGbq8NRtwRIJNOv+rMYbth6bQr5TswZJdPwVyMcQb
	oo8SWh/qbHOq91Ts8UUXpuvWXsBlltLhuiMajvxQBNRQ1B0aZoLyGK5hs1ea8uDZSBFya6n0UoY
	G/4VbMeNvtDj5agYtSHko646WvGU+zA/ZZr3uSa+DwxBuFuss+K1uFWr5KvbDNdcw
X-Gm-Gg: AZFdTZfIP9kw8Df/4pR98ojwxjSWhfrH15hxTlnOfJbq1viuolocjVrZ4HZ9B4f66bu
	SKZFLgnmvZThiVjCQfOj6O+N3+642m6embJiI2x3ahm0ZpATXuR3OoFk6EEGc1qqM/M4lqZxvs7
	cCa+VFvNpxaCppvQN8kIAj5EVUawbsTwHMEUcm/CzVzor3MYmFHGiqsyjvlJwN1BTVd8bqNJ+uu
	r2+NUfeJuvWUMnfuG2MwQ4FHMP8aMw6F7vtixgQ/J9GeU/vlRK1dVn8XiQGcPTNKtV0MIMWk6Mi
	/22ptiJGti+uWgu21icWMCafbRiKajiHnNLJlHYYUYFil8DMTpQtrNmbmUPVeAsSu0Brl7o5FFH
	hiW4xdtzByOVNlt9qrRJa0A9ndAjc8jUo67fFzf8nVbFySymfIyFB8YAJL98F6ORzoyaEGWI=
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476777185a.5.1797241522626;
        Mon, 14 Dec 2026 01:45:22 -0800 (PST)
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476773885a.5.1797241521967;
        Mon, 14 Dec 2026 01:45:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f190csm1825953a12.29.2026.12.14.01.45.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <a66d4f82-dc95-46ba-968f-8731102a1e8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:45:17 +0100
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
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX5M6eUvKaXWjs
 Olhvs0NNE6IHQzShL5WvXWUbtcF2Ifm3/I/qgCF5nVFAQYkHxMS/fbJA25bVlD5GORBzu6QQmqj
 fTnMyLHJS79wVe9+nG4Kh22puMtYcfXEs+ea2IL6CYyB1Z21wj1Y66CikefV+mz9/qVnxoY30P0
 aa1LyBQ7JjfPJUsQJHI/j6gzOwWlnUtPdcCTeu86QSCLS14UX7IbMFY9Utg7sBxH7MrAZsgC4IW
 0Imaku5f04qYQkaUzkQw7jLJm+E5VEBresfcs1fi9E522kIgrGLFaqOzhAEVBMcNLZb58VFMQia
 Ab95PVVJjUG4nZDHU4W5RkfU8lVfL7EPLYlzsE+ox46jjD4o6gDsfvoOl1CNevdMKunKtI2kLHT
 vARzl/lUM0ZFEyk7u1cv68GlnmTQX7ySQO6+qbdLcG8f4/q7Ha3IncO63QzHnCTrSSjHxIZ9pwH
 KLysZ3b8lOhwMqSN/MA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1fbab3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 7lf7SugWAJVZvqpxJtzfZQIYQ-hXIrz-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX+aTt53A5aBZQ
 MOaW/uoIGx3VSnlSfBslnOoPw51Uxms/TgeiIybINCTnYOmIMmZu4fhYknfBNcRMOuPDXsv++YZ
 1vAJa6JyZDnGReULCUSg64IQG8JWLOw=
X-Proofpoint-ORIG-GUID: 7lf7SugWAJVZvqpxJtzfZQIYQ-hXIrz-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:17 AM, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
