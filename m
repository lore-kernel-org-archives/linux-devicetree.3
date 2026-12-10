Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913134;
	b=nC6TgtILEKVei8t0QCMDRLHyGq899tgvIGmDbPx+cQ2tTyBU0iFy5uQgi2taW/UC7Hej
	 KbxWT4Ett4M84mqoIYmDeKVXLkgZZXi6Qa/9nsLtfNj2WlQP6bl1DSFKSDlz10kDV3UIs
	 0mCTe7axvgHhjWCD2Q0zGZTKTV8lkg6F9MElF+v2F/Dbf2Xgb/nvRgL4MC/UjaItj6b9K
	 50cxmWDx1uvjV9VSnaoWI8/LYB6zypSVe4zS/fVeaFSxQxRsi3oDUAYoyyjw4tEbswlhW
	 VInjajE6k6fcidPf+VN7RIfgKM7YqGB/ma4VelkIxTQlvpieb8pD/aZs9Ffy/DdZp9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
	b=c1yDNKycCMr6JiHw3nz9GRgkCsenlM5NIoOVQYBzuK1NWCxJZIEqaUHjEEz3PVunKN2i
	 Crkrw67FfFslvljxaxlB80P1qozNnV/1thsHWBaBTryG5Zxax/hMcxsnG0QsadA/KFjL9
	 Xq35LEmVAPJltKyiyLeKY8qTm4Z4HtRtyZIdW05FGwHK6WtWXtZaJ2ub1oZOZtthFNfPQ
	 24jnRzCw+pNcALkWlI7DkY4PxgRA+DAoYUYZuuCOk2ij49lYR9nEKlnlHsk+AZTTdOe9i
	 qXSZPDbAnO40DAspE/anSWrgHSKffl3256bf+xv/cIRPHKdWzi30jl5SL+/kRWrZ3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKoHJI//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FF4606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FF4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKoHJI//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA6jk62397330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=; b=AKoHJI//ix7l6juW
	11GCWF2Wl5hB15b9Xp2NvQtWXO0Lq1YXlv7rNMGYqP2pZq7PxmouMP35uL/yhZV1
	Wx2VZq1i+PapzVfiv6z7rO2WEFKCBear8dyIXamZfxGQvZBCZzSspNcFP/qOu3mk
	yAme3VtjDqbv+N58Aj69an4+DSHAaDCvmdXA5RGIlnM6+gS1+PaNzL1M93ohxp3m
	I6lH4aJLvVcjh/e+XHddKC4q6ohFn7IkHlvYeofkHPFeexcVAWRDJhptdaFc4CpF
	LsuvFwbine5tnYfJ9hCvn4rXf/+bKnEy1nfcuSAWHDw7Inr5RG6hHq9UKisi6ReT
	yFdsdA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2na4um-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3b7d66416so26792867b3.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913132; x=1797517932; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=R2H75flqJ0HfypwMVuphaIpTa49WIhZIlFBTI/tBQL+pZ2epxvDssJbhO7vIEUtein
         ivrdR/1DkX8wN8WsAc6+QGpwSzZk1d74ukZ2tIo07i3r+hRPOG06cM37vmBBuHFaY+ND
         vHZOwEHU4dxVj6xjNiCEoZoqwP5xY/ZlSzMCWQPf6IZ9qG+rhBDlg/GyFK1o6O9MFo9T
         tib2BKOFvJWH/VzgTjHLiMApm8Ik9XAfUwI7XanKB1akkEVcMthtd6JWLS2V84BvAQXj
         7fBZgBW0P7KKkCbmM202Tf0wOawHb+h4S5TrkHJbRbIBtlCoZ254xgdLR8J/VtsLXlrO
         tQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913132; x=1797517932;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=NzT+L7KDHnVS/ANXdO0L9/igTQ9JPbioMO98akZceQ41zit1He2dBEAg4Zd+wx1vQD
         l7T3VSpDGTy2itoMnAktoUy7brHCwjAbHmeMSrSKKBtlJzsG5Ngl5Uz79lzkXohIvsa1
         2bEd1+JRGF1TyMhMnd4bisW/MktrJfaUjSbEcs/YPbqPQHponSCcwDoo2s1pNmrJzIQv
         +nk2YkgHpsrkLVsikQDF/5Lwoay6AQClSCG31A2KWvM0sLwokgHA/UbAQLlsHgyGlYY8
         Sz+4s61GKbONZEWvVYWnC/bzFMVtNmmM0aK9A2RYBscNq+NbcG0ZNxg1ICtWkpl3YDZw
         DMFQ==
X-Forwarded-Encrypted: i=1; AL+hErHmOT0lW60PbsEU++LuHCt/qfbIIgIvJ6Cf7lpV4cyQb8jEA3HwnKEOcgQ0Yymvl/QjyHXigQNdyLVV@vger.kernel.org
X-Gm-Message-State: APuU4Z+osk1+sBV2u0S0H5loYURmqhrMXNkBrTxtQb2utl5TtLWmfu15
	1XI6t1C3/bGnh+YqkZxCMAYYLNM2z2k1vt/1R96d8ppTfQYbSYE/FtjBJ7Xtsg/vqna32WVooYY
	PYF1bjMZhDNhYBOX9vvG2XAqm8l/CBst3RIsEIHVujPlpi67guri8QhpOAdQSaq5n
X-Gm-Gg: AZFdTZePn9VqzrtTZyZnNodvhUWLiREl38Cu+Fuld8gh+VrmqEiOILGhK4GzXBL7Nlf
	oMZ0LNH7o3S90nzBPwe//oMhBo2sDef8FRV29qLu66qwxHNVSfDWiLOiDSdaxS0+EwBF9HwOb0A
	+Ho1qt4jDheO5zM5Pqp6LTsZsueICxBI79mSABE+XLcA6yWHmVt7V0gqQnVvqTjWQre2pK3Ww9S
	0InQQkjr5kWxKHyWSQSni35LHTcsWhUhBuVIlz4B701ErwiRW2bC53GKd8ZTD2Y94HOVwFSYjq6
	vIUonEOhaesWOHM/6V9L4AlPG1DNTfnotK4brGsls0kFtg42WD4qTDgSBbqEHPcTV2gFgV/glMK
	Wyt8sMIa0p6JCLFlYlQJmqBwfKZM8teQ7fNcz0XA+YaEpvDPOzVyeFPNNE64tafikqsSy2g1Q3o
	wVkVXvRgAV6t7O4VQkJmVUFHCckrU6F/KFKCSTwKo5TxTm
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974677b3.58.1796913132027;
        Thu, 10 Dec 2026 06:32:12 -0800 (PST)
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974527b3.58.1796913131410;
        Thu, 10 Dec 2026 06:32:11 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bad39sm25261637b3.27.2026.12.10.06.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:32:10 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject:
 Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:32:09 -0000
Message-ID: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX7f16pdCXrxFb
 J/DX6NRxOGakpqHVkAJ8bFJu3M0qcXCuVZ/VRH75/ty1T3MPYkChjyuaxDY9pLOPFDpAJKx9sfD
 X1a1fzDt5lwOxZkSxKHxpZB6xbAGtNVorEsGtKUiyEVN+6Q3pfLT8HkB3Mma4Qym8vlN62sfhmb
 rW3CgzNVWpcnixJBzo4M2G7PSq99FuVnNNvDyMsMfOUlZu6M+yslkg2QCtZuW81mP2vMAL4EXcl
 qF8jhuNlk+zuHRpJ6kLibMcf0SPlwNRqt/CtoblBiEFxbXz/CJq/rnO247UQEGnDR1Vv28dpsEQ
 Eji8iQlEcJ4YZXArE8NxHsY9OKOCddErKiDlx7voyqz3IN7sMZV5N5FKU+/vFFA+RbFt5fxceNv
 GYkD6U+HPmdxAJPNgKJeC601sv2eKWm221uqkii1o67pGXXuOVqYJycJ45quh93cbk307YljkTC
 NLpp5d/joiXknYcqPWA==
X-Proofpoint-ORIG-GUID: AtQayWthIrfkRHChhOKIrXSnRtyZ4Irj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX39tvq9/pjKeF
 wEPmc3RY/b6t6MJl1FGvLF9NqeFR1MDtwATv4FwqaYS3MKlU/Ns+uJ1FZ9KGfTbpXUOcBgqJxcg
 516X3RUyhIpciaiYm6vmQoewH4yWRnI=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ab7ed cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c-OOIIv4HYnJOzxZ69UA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: AtQayWthIrfkRHChhOKIrXSnRtyZ4Irj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
[...]
> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;

These are the Kaanapali example's interrupts. On Hawi and Maili these
lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
and 441, in the same order, which is what I used on the Maili MTP.
