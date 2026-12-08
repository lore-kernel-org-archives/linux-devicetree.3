Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734980;
	b=UxfvgiOnAoTn6RyVTCN1GBTX5PehtdwD/wGKg8Nr5CPoqAlUccS9XctjQtTWY/PoRQNt
	 4F76+ejoY+7p8DaYztL00rGeeWg6ysacE/AmAM5182orys21+lWplAe1U/+MPZK3nBitG
	 ROcdVS48hZILLrIkM0DrtMSb+dm5BBLMKIeDETaignT2uz7sfob2z2NHarFoG/a+btPuJ
	 mgnpl4MdQab3e3y+AM/JFdmeSjFS1eJT1ZOIGWxaF6f/wwnI9kQe2w1y4kPJJq6un/XrV
	 NCFG7dKCtXMvMup2s8iTO8dD17gAWDRkq/BJmFDp7yABm2+ouNVcrYUwb6AUMXNZYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
	b=dc2OqubXx5ne0Pzb7H1XMRKoYodWIrUJBDKBquFbcoOSWTdbpyCy7jFsaMxqxON7M6TZ
	 E8dSS/pT9ppnr+gHt6id5E2WSPgFfSH/3U4wenxeXkoMDTiyqSWy9ojqjXmJ+oXQ2rFdV
	 mIHVhF/tZCfunGwj13lkB0ZyeXiu9ibTTK6k0TzI8mZO5MvgaX0uCDUABoMgypAUpeYjC
	 i2n+N9Jr7FxitAMkseV2b4u6Hr8GQdSkKOtfWEDN0Wlr+FKFNFCpqXhNyo9rH0Ys8glQI
	 CQkOIghJ+nZOkdS39IFRZcjqyaTjN7lvIMVFpEs1V1XngA6uRqpwA6YgHrR7pJLrJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03950606A33F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03950606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQKFL698402
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:02:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sF7LufwiyboyrRiIjIw4U0xr
	/CBc94R4wvopTDWgofI=; b=fvLzZdsgwKNLo71tCs2mAtuve8AmBD2o+2KZCupQ
	4l0svrCkfwaFcHXJDoAG6FRqMijvzQyTK3ApFCtQpOIrFZQDDW74wR+avZHDR0qx
	5+/98XWgv8McMGfmm6YMfrg+j21S77ImvNTuUaBU9MaTiN7D76pVcN4PdKTKWqh3
	3xXcM4bI4wvbcwgfjQlrlhN+A5CErvPRxDZUlwamCPG40iC+ZJ1Z+W1wuW6K56QE
	uKyHZHy47U07DKHRi3EtpxLoZCrrP2Cxucq0bWCkVtsxhxSyf5MjPFvJI2XaLRH3
	/9XDmMTltZbF34qZpNe/+Ua54igd1K1sOVvZuAb5Kx1dNA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890ym8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:02:58 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4d9d2e261so64470987b3.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734978; x=1797339778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=Z1GLrws0akHZ297SP9CsJ/oR57P5yGN0ccag4VHtmQpWwpOGwd5qpd1RaZIG8Kkmxx
         TtYJqG4nD6SdHyyVSrnf5oOEXbCLE3Pd6F62P1LZ80IqifO4Dbzvr10/rCMml8JsqKjP
         r7Lu9VkdsiBCr6w7jnTZlsEFI8oROCULDoNTz39/sC9xnBOb87HB0JoAxm7uw6/EDhnw
         qg0ow8KhKXTSQLnSR2NPPI8pQGPTOiwzM6OKxOcWclI2orGeR+3eRuGtV/GcZFmoPXXK
         cs7Yw4Fik0dgDCrHAggLkoTiAA1juUUFtAjFL+sivwPgLpjLzHByiG7m7D7M9E4CV6LT
         65OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734978; x=1797339778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=mxIKWo6GOW/9t2fzYVeF5The741kZCd1NhYVgls67jjuXmEEiNG5Uap9Fqf0vsfkwy
         Gi4y3dueUK5m9oNf3o+RQEca2/43AdjzYh6hdP87SCtyYNS3osFLujyksJ0N9YSNoBHS
         utT3Iyu0f4tXdRgjlrOLEtmIB9iQvOY9Ti/9mhW6n3daIn0mrVnoEUwDfMBkJYqfpPq3
         BBtm+DSFGUjTG4XDJ9NBz9HZqreDGSFFAeUkm2iqIbI0cDLqfHruVcUBPzQA2ksQhAdU
         4iY8ni4b63Edjj3sFcrxskATZhFldmuDvh+9sj07xWhObzo4D3AO4Zjme/MRa/vlIAl0
         QegQ==
X-Forwarded-Encrypted: i=1; AL+hErEynTWo1YXmaFsKiMqTdMWXMTszfgnZP64nM5SUZfiDaUGFtO9pwEjweeuvRNsag0LSr21Meu/Bpfw2@vger.kernel.org
X-Gm-Message-State: AB4q+uEQOOhgkolkdExdUDy7rmCg4E3JlHVrmvjwovcZpt1wKXk84es2
	T2Eqawle0RigrYA6hyG/d1NSwfuI1Ob3YzmhZNddGApp7/+klP57oHGY+T8wB3FNhAlXX8yD+Hn
	EHMBWHVkIZe4ntkaPPmFxhpPcu8a3iizJ1MLVk8faX8rYaxZVwflYEEojnqp8NLJd
X-Gm-Gg: AZFdTZeqYR85iFzw+TovWppEdI0qmPzek/yxC0TQ5QV9v0BSxQFvkQHHc33JR2Go0+L
	gogmcvft1N6Ucuas5amx6SV1GrZJfgfvcjolTsvnLI25a+mmT/q1NV4xJGMiwsetAwea/zUvm7c
	Hrdwyk1b+qVdoHTN1rW/1bjSzT82Y5t2a4dwCogwwUTywzqGJ1L3KwBsRmadkhoUVrHvFbSeOS1
	OA5wWJgMFBckcCf6A5peJeZfeT1QwIHqyk/u5XJym0RZtIICsRF+AJ8pRhIHnbwm/5WhhD5xg4F
	ls6zMtC++w8WZFrDDOI8XglZZmARS+w9DQ6sUfB7iKC7IDdGe5rGz8LFVCXiiZeBvw/EfyaCF4k
	FwrYt80O52ye6POHMCU/+DX+I69UZN8WDEDZ5FJcalYfnI4Vi560TNLvkKkWg
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548697b3.50.1796734977807;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548547b3.50.1796734977088;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm72571235e9.14.2026.12.08.05.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:02:56 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
Message-ID: <424jd4kjgqzm7c2oobm5lijicl7426xlo2wchlgoiqqhhuknm6@s6zkhinjgv3m>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
X-Proofpoint-GUID: 0-EeTEz-So7Rl1qRiwYgy8SECcySTQEk
X-Proofpoint-ORIG-GUID: 0-EeTEz-So7Rl1qRiwYgy8SECcySTQEk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX6EOLfgLZIzr9
 wNvOdHqiI6KQCwiqJvnSWb93k5ebxofIuFMUPHY19v/fLNyUNwBoLYmxP87aeAMVPvSjB/oPTz0
 uoMa+5UHtkMSUo+q6RymQ3WYqa1LwuWCgO/YbW5OABW7DKdghi5Sv79nbBklza8KSXxmmW7+0yK
 aiasJ3o5oKPd+RBTGsh2HmLmo1plFMnXMue2xzHSLXAskyBxlt4jTk4TJxQHlwwbo7eFFZgODYJ
 kZHJCLppgjgZF87ikYRA45SYwiXd7CtFRmWFSvjEl+Abx+zAOAeE9l6Uzz/JGdQsO4Lbw6D9gxI
 JVOOe0DvLHHQXCKj604ObocaOGpWyyJRHc01gBgiiWvmdSsnHLSeZyYds+pJOByWxVWDITfk5gb
 JrOK4qdTnGVL/T/FhliBqQktvf0PVtkK2N50/qrD61UfoVMgkqFAfvoGybOlyxmalwJeJyaFzNM
 7d0sNC22bc4hQeU6vZQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b180002 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=CjuIK1q_8ugA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXw4HYv0BIIpHw
 ScmsF68oeizEx+6aOxXi8h8r8p3AGGpiLsQx9tKyBhp8ARMKPw4JtQVkZlpCEPUCqJGhqAZ18uH
 n8NuDCD/5RS0ctnOrNIek0TXZi+sQDM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080044

On 26-12-08 12:50:28, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
