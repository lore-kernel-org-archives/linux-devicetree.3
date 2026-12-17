Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535277;
	b=sKBAuGgXxIzVQERTBBt/ee5WPk94sn20+rlhQ6lo6tyBxbNPiy33CRgagRzgzVZKFB6l
	 /tMtqTezqlHsI/gsWze5SLxZQB13NqfvYDHgTWgbN5aawz7PCwZtRGouoybMsZ9e2JW+H
	 1jPR6dM1Qq1gzoWeDHuoaKEYfFKIWHaCY7KDthsk6+T39sWWvk60G78iPsbb6GmH4cwob
	 VXY4MdY1AQfN7i9zgn7qPDxztGmEOpM0slvmekQTRDMUlKeiedwyqpfXQb2XTxclSQy4u
	 rqWlS9DOUsFpSQhUkH1C7LGRd7ZrKJl+sRDmhl4dCX0ieLDfhfwPdQB2ZCNBBbUo7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
	b=CzeNE4tZ2TX95HzSG0E6hM2i0a4bBj5/+F/9qYPOJqZYFqigesXfrJDCwGYjgOyeEB4Y
	 K/vakuamumdcDEco7npq1/EaCgiaAlWYIEs+/5l+ydQWwWKuNOd+nq4RESSw4AV9F4L9E
	 Kv0qgRm4lZdwOQt8MkyRJIY2Rw0ucsFp+4TtnHufFbJarNksKTt8QiAPUt5nkqt0fI+XA
	 NBRwQ81QsiWfpdx80iWmkObTLpBE4yfXabHLJkrwOvgrr39T+OlZ0n0uRUkmdtO3YwH6X
	 8f9u5ITo0gkDip7BcgeSZonJNNGkdBfK5XlnIaRkLdWXVg3VAZhsQBOu02XZrBL5dlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ACtGl/sp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0741606A33A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0741606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACtGl/sp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8lvE1169683
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qmU0v4F+motVK3EzA+XCKnCy
	yP5bbzxx2B4R6aPa1MM=; b=itJNFXCSnMBJ03NRaUNq/3k//b3604y8YnuX5C7P
	p+cLNgZne54fe3vOr22Th1INKP+tMqXdj6aR9FnZRqmBJ8DCsnCFQuVy2jpJRfqU
	HEXwQ977ad0YSgQnskQp1LKpU0oIdsE12B1M+0RgSyZ2FXyFrVloCPgdrUZtFZHy
	fe4ErlgzqYToyN1eaLWwZTGZ8oWIJxAaH2hjVckrtOLGbjuLuXPsjnn2Dq1dEaMJ
	bScJSYUDTIAiMT7ygAUezKaPI9KzW3DteZTz1xu1CTMw00mc0Iqb86B5sFRsAGMc
	Z6Dd6Y/zYqVrJZI0MThkIfQsEr1cUaHk6dlMtgbOe1///Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunt6am-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:21:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so298332385a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535270; x=1798140070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=ACtGl/sp3KyLcPlasH1eGTAJ1zj84Q4Gb0nWF8NMaddLB6TMYvR4/VI0qwNwQKuUiC
         BYSvOIHGxRSaEz84a/LhzsQq7O0HUuDbt3sPNimQdWdkrZvHvkLZQWr/FdrtLVU2NYnp
         aLHj1d1XJ8JUpP5oVD3spd3c17n1VVSLFlmHD5KrmZi3Y+2JVYpoFt7BQiZaOIc86DPq
         x2ug7fcL31YjYBlTCpdRZgyqfK8FDI728RROuezdvu51YAik0H168yOgjg55KA88vRRi
         iNl/NUAJrYozfy177ZiuaKu75yHA/ZB/3wmkH0UWVW0RpDeP+XiwabVDboGBwHY/npB0
         STpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535270; x=1798140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=HN58MLoKTLpcJtd0UyX+R6v53gevL8S5mZ0YQiudezkJdYnRVUhwvZdZlO4/9dLLYP
         2tS3VDXRVvcVyaqVg4Ln972zkF3snLO37XPP7gBskDBNpkPyHC9MbYb5pOOPwj6IWRuR
         4Nv74EdEirrBi1oId/taWIIKKtJL1rgP5GVNQWarogRdfWe2NkHRFISJgb4iubTu5RZw
         ffazDQHkb7fhZzRpla8EAEO0Q+UcFM0wWKcMXIoILDlpMjCjV+xDWa1NQuzSdO3p4H8g
         x0uOKkE1Pju4i7uwg9JN6R9hRuxXgA4tGDsn7sdWOqMkgN5pUMPiNdSXrIW1GMyiNsrR
         wFdA==
X-Forwarded-Encrypted: i=1; AL+hErHC1w4uzwsKf+FiubIXC+HoSzmhZJb/XscmH9rJyanYh/UuBnuun8CIwL5T74MAqg3GYrn7MNMcE03d@vger.kernel.org
X-Gm-Message-State: AB4q+uGhy2Y9OI2elnD8qznKukck6mMTC54tojel9bxjhtwwNiY6kIiI
	oRX5qj/c2khKoLLu3654FTEPnK/bk/PzCbAbjvAqVxN5C/Gsd9oPzYaj4oGVLKZIoH6+m6/gWbp
	2ZNVPyYYkIE7j54eno+imgtWGDj2HABSF+0BYlHOeXIlIeTH5RgOIam067vN7AgKW
X-Gm-Gg: AZFdTZfH+05M+wvXhZqWz+PzCfEQ1ASevWdvioMsv8ql03AyjH+yHs767oMi5GDikgT
	yC3ekAzYtXqpRyEjZqUXh+h3e0P56rUoRRR85ZSm3/5sz7FmV88lv0uW2Q3W1jGw5C9oc9BBbPm
	9iINvxDdL/RLa9EwbGkSiWQvyAWvvxzcK05pMc7d2izTjXeCcZQEFM0BMc07wnODU7TyW8mO/YW
	QWIQx0M4agAKygJLSIbrgDoloGq/By2NrA5DWDpnSw9cBNe80bNYcHTqgB78+bnIwaVqrmuOfk6
	nOATGNdqyzTkaPpfc1EI5g7rAZT7fyVXtSKqU8ftFI1m5I790BtFxwpssbOM7o8b1y0P5oEk2er
	PQrwmFvn9dspg2ikcmpxcSo0lkMVgem2HIDrK4Zc3PtrhrmP2D+F6mbSDr4LLjMeIdDOouzY3Tp
	xjfqMRMGnhqMQvCmUpXcnVVSG1FUXSD/16b2tX3D2ZINH08+gil3N48uGJGcbib3vl1alWOyqY
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558695785a.3.1797535270029;
        Thu, 17 Dec 2026 11:21:10 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558689885a.3.1797535269465;
        Thu, 17 Dec 2026 11:21:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e108sm1934599e87.77.2026.12.17.11.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:21:08 -0800 (PST)
Date: Thu, 17 Dec 2026 21:21:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
Message-ID: <w7sl75ydo6clel76mijfj2dgraru5eldx5cukilpi67p3edc4j@yhp7dshvzuab>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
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
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX4LzzZOEOewuI
 e9OHZMSYWzPtymr84OCjcjkpqkRng+MjOCrzCp+XBmk/jcI+ErhqLsrkkKiFEgRAv4YhK9dPmqM
 fKClqURgtvt6zk5y1boGlpq5brRvpeA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfXx9gVgg7DDbEB
 Qz5OO20Jw7NtJddCKco6Pgc5FTFQhl10075HkQ2tHuytvAz8ynS5tPW5yux/d5W6b7TK7fWsVvY
 oWmzPX6If/oj8uNuS77CAcxQ2ggD9QfasLUaDm4nHai6csBzS+WeaTQMRH7WhBdp+kwB0OEWIqk
 UAxpKegoef21+PFGGudJnQSB5B2O7HihNbWasFHUb5Ohs5w44X/5vOeyKZ1dX0b6VE1KCRs0NoG
 c6yxqTeDQYNVgDpxNJw6wmrPoa6aIZuKptW2bmMmuw0ASF+VAVwf9786YwI8RtnJ9GeG2+LQpeZ
 HTL34rvKzNcUpR0hh7XnBOFNyNpLe9gVvsAa9kx45CT5y6kD3K73UEedLK9WWxY/Kxxi3jY3VnR
 ZVZ1T0eTiSWFjEAHu3DSyNeTymu0yUmMr00RJdzuOOcAz6dEnnZlzqlJJrB5L6XNKZ3KXISjbpO
 /qpr0wnaKyEvnSb0ZLg==
X-Proofpoint-GUID: 6TxTo2mN3vAHaDYGH0kmDunTZ_D9jzYF
X-Proofpoint-ORIG-GUID: 6TxTo2mN3vAHaDYGH0kmDunTZ_D9jzYF
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b243628 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=5LAVbCyrXFFUw5ozb9MA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077

On Mon, Dec 07, 2026 at 07:58:49PM +0100, Robert Ijtsma wrote:
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 86 +++++++++++++++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..7d18b430fb5f 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2943,6 +2943,92 @@ usb_sec_dwc3_ss: endpoint {
>  			};
>  		};
>  
> +		iris: video-codec@aa00000 {
> +			compatible = "qcom,sc8180x-iris", "qcom,sm8150-iris";
> +			reg = <0 0x0aa00000 0 0x100000>;

0x0 instead of just 0. The rest LGTM (modulo what Konrad wrote).

> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
> +

-- 
With best wishes
Dmitry
