Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140490;
	b=joNvsWlqk2/n5y1adCnW/pbRDv0/k6CgcCsHz4QHjcHynr17G3KgqwqtH6VSjMspNEDM
	 GgaU7Y5eYw/Ty95kIli8Z4+0xR3cEf5GqNTwcRGt3lfvwRB2b6jzp0udkEzvmD1YnI9CV
	 WD/F0xVuQeN4e5JgKSdsy+tz51+/sIjT015gQIBoNICWQpy8xGFV/XRQLb8+k1LUukjeL
	 tUQkQR+daYpO7oHWj8g1L+GlSUSIAptWc7TqOsFhsd9d7AXSDV5ySoQUmF5OPwir+K6rw
	 vvCR6x+i+dZizA1d7blIv4SXXSGeAphIMCAAvSxa2SYcPQutP5NUu06XcBOVoUvaVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
	b=3EmFKzrosFUKP/uD0iOEDtGYWuKuTmIHJNWLbCBW4Q+e2sULFIwfDRLiKkupGOOwojxx
	 gXrTEIyAHt+yMikV/IJITZj44f8xY4X2bKYMcYVwBOk9WH4eO1M9mYMv3QOkt0kxj9Cjt
	 bLNdlMJInD7W0VuCe0zdoyKcbCVgFGoq/CsnXbBEcMUXSY0opdPN2NVve0zYzaTTtrW5E
	 6pEa9zHJn7C/vLwDUu63Rvbldc/9cc/1ySLb51RivxxwXu0OUvyH7VhZhX0XuPea59bHC
	 W9Tuu2m9MRFEISup0O2VbTAT1/rF5gzHzlk4Bw9qR2DSo6+uQWYoN3FzMXS5BzouRYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g5rXfgj8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="J+Ob/Eyj";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F99606A322
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g5rXfgj8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Ob/Eyj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F70DC1451605
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:54:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=; b=g5rXfgj86B8uF8ZB
	8EVwBquvGdAuDsFLlL/dmdBHEJQG5zUQT1p/VgURNbKSO6sRiRrbKd/t8MqvkF70
	G8XAgD8tgc7cg+3fBOcbvZCkrMsrOsFXX3Jd26FiVmYeaaf5mBZ3Zsv4W3p95E2Q
	MpVu2W1V7c3ATZD2PT40a3AQV2iZn35afr8lwfEJRFUH0n6z2D2l+4+DnA0Xt3Lr
	J0GZHeKp5iSh6C7eyXJp6kCG3B2WXitmVvR0ei0TfsebhVoNPNNHcc9EzBaO8cYY
	c1LZ8RFOFvs2Hq75dqGGgCGF9pA+Qb0zZnHGoLEpEYNUYgwJmu2kb2+iy16MzEFX
	ACy3Tg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2tg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:54:49 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc081f3066so449487137.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140488; x=1796745288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
        b=J+Ob/EyjnnA8aNuvVk/l/EhNNdP/TG4/5OXjWC9wWBf5W3I+Xhkf1cKRb/wlck3+MG
         JzJwT99o4pa3VcUJsl6toTWSae4hhb8Epd24gIUtni2biAMrgQwSsCT5SKwR1GgB5WGp
         rFDxmu156UN89ku41yM2geF43HwyW++gpKdWgJ8o6596RqmHZmDhsUCmpg1Phq9fUzND
         lHpEWIfrcjSgceOrRvO6LGM01NomdkFHUd6XzapnJl6pIIP/lQviVxgAH8YWZMnb6JGO
         OJC6b+FnxcLOK5/pAI9Gaz4WxMwaWFKpB3uiG+r08VpWLCBgL8P1214O2YK8P1zs4D1d
         FoMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140488; x=1796745288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gQwsrGuPlTuh30RRSxUhHJLb/bQcTiP71xNENNtbPk=;
        b=Br5TsApcVNXnlLSPq8G36mgaVGaD4/nHcSv3HAWZVWFwXfXQlzLkQVPO8f/ibhVdER
         COjoc/PUn6OSCUyMoKUvjQKLmXOMLN5SOj4A9L1uqJ0M5BwpbICU0SZgkn/QbxWdMOnu
         5jfTgoF2GJ6iKtrNiu2ItWSIaDrzJ07rtBn8HpDnO18vfxtZCVps6mSgwwJP/vWCiNgn
         020Lp5ulIs3ZnQ22CQlctUGYG/1p5XD6aHI3eVBy6ovk4Yrt0HaxbV7Q/dBuTEiPIdVr
         KTJ3cIa2HNvlwSQlCCycZOScuqTEqN3dtV2inqder2AxyHQ9NL3oeyjwZAy6xJILVudU
         XL/A==
X-Forwarded-Encrypted: i=1; AL+hErGeISBYOVONH40Sg9lsdKCtmvKsvq6QzozvfjFhNonSfM+57tvhoq3L6385iV6NYuk9EFYr1rKfIlgW@vger.kernel.org
X-Gm-Message-State: APuU4Z/ebccTzyQ6kPNPzFzb5jwSoZA7AvJgtQg+pKeiKlVEpk2Hn8iD
	/g2RYPZkGObJWL9AuH5vDH8MEm3dVUx14fXAyYrxKsEHPYQdB8oJ57hKRCKFTe3exlwSBi1s2ui
	JaQcXeX/tFXKcMydesiIUj/UXzGDxvKkqZaksHpa53WVEokxK+EVJ6QjIdebQVRpc
X-Gm-Gg: AZFdTZe0oT4mI4gd6uQ6slrNu0FG8ZB3WHTD1NyqyFg8ww6wK483MCzZE9vQZqA4kRw
	hm+vQOYTVX0KHw0hHOGXO/WFS6g0gw68rDBdA7CTDnlh+Jg8J2MBt9kMMtLw++57G+56csk9W12
	V/phK5Lv1R0RG7Yvfp1Z7IDlElGcCbw2wh5wDb+Y4I6+hdXGvlEspwIznmiOev9oJmc9MxpRPYZ
	KlWlVDGPvr8QlhOwLC6ypmoGzmbHIxLVGUR+jSq1mQEY07EA+1eTz9tmgUk56ko4dyZISARzWBy
	Cz2iKd6h3xT4hpTpU/GdTLlzLwnWXCT0FYo/tHmBtUuAeNb2VtmFec1aR73ZDHWFAp1c353RzzW
	wkZkrJnUDL/JW6E1W76/GEjGDVBCWpu9yum45FilzIeBeGHNE2CDYdpwyMrHDopCxYrL2VQ==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29334855e0c.1.1796140488187;
        Tue, 01 Dec 2026 07:54:48 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr29334809e0c.1.1796140487669;
        Tue, 01 Dec 2026 07:54:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14935664a12.3.2026.12.01.07.54.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:46 -0800 (PST)
Message-ID: <7a6d9659-1f1f-44ab-956e-f7c61d1a4f79@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:44 +0100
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
Subject: Re: [PATCH 7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an
 off-by-one bug in GPIO count
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-7-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXyAAYA/9QVChO
 nWHXxyB/FX1QJvWIn74CdK6rs+u6VWt72igV8cQ2BaiqAoAITTbufew63eCFX7fscRlRErzR9Fo
 NmoaOsbTy7O1ZEZcFZJZpuqMhCHt9J7z6XO3ICgJ8wvXGZLDXrFMoFSd3WO8W5VgbJgbN8LtEsJ
 fT60QP+dpDgLPffJ6VLYuvuWAc9AOFZ2aZDctzTNw5dHsZGqXLpLegGPmzcwVfgEvFB+dNWztvd
 kMnZrbq8EDgoGWH+iN82UuQU7vvRSEjJbIgXOsmQKxmla5s10FNuwa4gKIfctohJMtTIxRP9dVz
 GXlGy9bHCn5zDN5myzZA26O4KgZXwWnSHbiW5BMXIN9sTdClYJSPO4n85Km0zbvr0+R6TEp6sOn
 CNjouGexrQVZgBlmPpVA7LLeq6DH6Gtzzq1rsoQ4oD1cJ1GOP7lr/A+LwFzjuh7aBycDKId6aaF
 m3ybMgTh6IxhVEN0lEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXyuVozZHJw7u+
 nzLIQhRMSdYYKqUvzZe9gvFoYOeL7vcBo5ocPBGmFgl0dFG8ckAUwJNYJWSGvyreIMzOuMMUAE1
 j00DksvY1dUX4XJ23ifSeHqseuZlf2A=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eedc9 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Jpdgf6RZNxHbweXrBr0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: uEMItIg6BXp1Jm58nSROzD6M1ze2vDRD
X-Proofpoint-GUID: uEMItIg6BXp1Jm58nSROzD6M1ze2vDRD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The SA8775P TLMM has 149 GPIOs (0 to 148) but the binding limits
> gpio-line-names to 148 entries and gpio-reserved-ranges to 74, the pins
> pattern stops at gpio147 and the example uses a 148-pin gpio-ranges
> which doesn't cover the UFS_RESET line exposed by the driver.
> 
> Update the limits to 149 GPIOs, allow gpio148 in the pins pattern and
> extend the example gpio-ranges to 150 lines.
> 
> Fixes: 9a2aaee23c79 ("dt-bindings: pinctrl: describe sa8775p-tlmm")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
