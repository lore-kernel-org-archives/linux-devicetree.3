Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726461;
	b=fgc3WiB5U5+5XwtGJm/3VN5XRbKF4SLD/fNri3okeIWL7rH9Y7Su/4CZtlvYwns+H8aH
	 7+EgpAsgSeWMdQ4Mr0m7EgF7887dI/YXU7zW1qPIcoQTwyo6PUq5zKFp8CB3vH3jgsPsZ
	 5jioBum+DUwUmugDHBL88uT20nCcgsDHLXV/64QQhtj8TFtYSKtzCRGGDHv7A08ddDqF1
	 S7IpIBkGAFqYQYastXybnr1UEYTZ/x3aznLGRcvBZW5LXrgRUoWPlWQvBcLUIztSTD2cQ
	 dqJHBDIZQOaQjvcj/H0O1VW/tCs4WCwphibXCIZ+Fq158pRAEBfYcfJSTm0GeEn/WCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eYz8gORovNEbGaiZcdtS8D1cSIFArLRhRU0TxBpFt2Y=;
	b=Cc4pYrgR5mfGTvovIcH8TCQ3wmqyPDW+bCvvUi5SCRRjJR1S43ykUEk5rDhn92HdE9fT
	 6Vs6mH0sHUTn8kRnvLewBlYXYH3+Zwic/EaE5JlWMFso1+OvrtkpsM8pRuDV3CcRtDChv
	 vsZXblqbXoD7MK1EY5IajMCYVEFdss8bRnzR0kCMIC2b0tozdismzUN0a/cOfstUG4lGM
	 xC28q/oFO2cOtPQig4DAS9hoZlKdlMt4RbyEUkp74ACNQsYzBm6942XGC4pw6ZH8S97hx
	 ZqH/G6jwyAaiHX/Q+Yc4XF9iHdLa0CEWtPN25pY39LwthSrxTrXIOzU9JViCPhYdhdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZprKcMom;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DH3K8B3E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49DF606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZprKcMom;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DH3K8B3E
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85eAjV956179
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:40:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eYz8gORovNEbGaiZcdtS8D1c
	SIFArLRhRU0TxBpFt2Y=; b=ZprKcMomYqdAOB6XFDCFJlXdl1LWIOEZ7tGdoix0
	ZiVb2gCzbzXrj9nqfXVduj+NEToqoWAh5QNJzW133VjESGPLbfqxJ/4ge8Jq0Czi
	cUuVaoqTslars0U3V9wl5DdXd6N5GrdU2yXv8uXDT3FnMADxMpfUdgkwsssjYeG2
	9EOXeWCYTR6MbHpHCcoXEPMQZXtBFPNhBfTf21RCK1ylwFI82PVFy7MLYIcBEDJm
	+oboovbgKS8zQyLCe1i3B/QVY+u+kDarEoxy6hRlGRjqpe9AE3xt41f1tVKt+h0L
	kii6BJpbEQNnn6f+bvD3K/tsp3VJ85Ir4J3CKhhu9gTUuQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctq7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:40:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso682870785a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726459; x=1797331259; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYz8gORovNEbGaiZcdtS8D1cSIFArLRhRU0TxBpFt2Y=;
        b=DH3K8B3EDpkt1grg1m09a9cTaO7BH4pRy5posKCoSVF2YZHr7QDetGq99emf4jjMeV
         pk/wzy2AhSrwhTFFlZ6c9TtOsIaCH8cC0M4vtJUqLU7e3ckD1Lnmy+roowBoJZczMIzn
         /sY+KejWd9GWA2Jr+2wKLA444wUc8fUEagOSToOsNXxIM4whZnYuP64W4c6HIlZToElb
         GhWhNoINivY7uhxcXGPzXO64IUut5tgw9leXPUCenKbsEbJ/19lYOFroS6J53vXi8ZmS
         /qpY/3eZIF1pDG5U6h9L9FmNMnS8bBgaDnKbJas4g94Oy+urCqBbxKUkSyB2/yy08PYL
         Ab+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726459; x=1797331259;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYz8gORovNEbGaiZcdtS8D1cSIFArLRhRU0TxBpFt2Y=;
        b=2ZdOt65eVXLyJqwIVrvKQRqoGuoCYjsrBBp04N62UvX9v8bmtNGbFZiH58K/yKnWax
         VFSj7m2eOdfCcvsFnMxA/MlGx+otaJE3SrSDuosSNPg+t5//L4FcgNaCQ1zdgISmkLaF
         8Ku43MNWH6IQWnCTRGZWZ+Dp+NiWqufQmC5XgxSXzW0udtsGRSg6snZ2JGLe+IhUlG7r
         3CkPqfXFcur1d2A/cYECuOI6Dq2jHoUKqyH6LJuGcU7ySvdeheO02hT+Zhvnhz0JvzYc
         edxtyooz+XXnx0frtxpqzc57FEWacPDFFpo/iZgrhiiOpcH8F2h9QnGrOgrWdGG8sikn
         +14Q==
X-Forwarded-Encrypted: i=1; AL+hErGL2/FVH6pgxHg2Lb5Fo1Ul75olmLaV6f8XX+LsWIXy9VR4W/B1UjmlqoNqM16s5VqWU69rQfiLXvwR@vger.kernel.org
X-Gm-Message-State: APuU4Z9ol7ciTbeFx2tQwmrz/UsSczFmSMndEyiBHQW8mZk0ts+YYukA
	afOYZzcru7SLn00lggR1X+DE0wFkMzqXygTB/SuZGsSihDceeKmAXhW/c808YHhBUJPYk+7jNyB
	ifJnwA4EIp5yvSmYO3qXGgq1c02LG2CyS+3aRMa5AYXy6/XZY5WHneXZUkQGMFy+G
X-Gm-Gg: AZFdTZeD104IAAMIrWYcv5DqOQ5ZhS48DWMmMSc6ul1dCznR6+701hx28irFHw68CQc
	tXV3Ptnob5L0aE0IVR0o6N9pgWTc1MoBHvqd9of25nXZhpsRMuDESojTlJ/s4ek069U5cxdwcM/
	uDHm67WB0leet8uT0NeUMGaaioPX8fSqbwOmDyvWQn8kyq250t9ryDcayQazaJnn5ROU285CLPs
	yCn7+cYILwHt1ToVrA5e+yv6TcbdoTUJZgO6NKLa/4mgAIe+MGL4sdujfM+Jv909eGBN0ftnf6X
	V0nQrB2iPyTbDp5eKdbXwe3Dv5ChAUxed3+521l4Lvg3RxCyr4O3RpkZHHH71loBro0nL+YB6M3
	tcuYif8AaX5CieHpM7cYoQ5eSJrlBO47PH+N/cdOSEJVjW59eWQBPk4EdLCd/
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr2054273585a.38.1796726458715;
        Tue, 08 Dec 2026 02:40:58 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr2054270685a.38.1796726458084;
        Tue, 08 Dec 2026 02:40:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c4d1bcsm63805745e9.11.2026.12.08.02.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:40:57 -0800 (PST)
Date: Tue, 8 Dec 2026 12:40:55 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as
 always-on
Message-ID: <mik6yfqr362dpgbvno6xglp4uehlyax5722c4azgvj4hdhcxqz@ukqnebg6yxmz>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-2-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-2-4af33e89ea9e@linaro.org>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17debb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=jaQrMDTVTzrF6laTFPAA:9 a=CjuIK1q_8ugA:10
 a=3Q3lADbaBCgA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: DGmIVGmlt76GL0MSBF29b4uEfffWUFlM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXw93fnBbNISp4
 UChk5gGzUs88je81Ya9Y2pdIvBoSfEuWPcrAvEjBYcqeJfAY0Ui6Aa2Tt+jQXkLy9UotMAyNaCR
 iq0AGnLvjxRkmUzSqMjJJ5WABZZaqFDWLbm13NFvV5nrXXZOOf0qXuHRheRox4S2jmZ4OhcnsIe
 8pYNbLm/7yHKEvDUe+Y/A4PrhTn8pI1bEDxV6uG7Csy0fLFa32wutHkBi7nmNpwqtqyKKrNbkk+
 43saQCxZd7Nwk0e8t0Cgxp/x8pRApdTCeBi5VukmsoEgJUi6FYe/EV2PE1VRe1/cW6GvAUtaAF3
 QS/DCwUJHxnDCxtw0VS90AjUz26wdVy4Gt9jZwDE4MwKW5/h/22pXuWm+k1dpN6Mo38jG01BERh
 DNBTLuUJpJKV+6i/wM0M5sd4VGrQtqr/2pWW283IniQuSRyjuY5AjvztErIpqD51PDinQ+qjcn+
 71cN1jcyDRSVQ89K6yA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXxPBDNvFILyEZ
 +Bw7LtlCua7EWToyX0KCy74u3bhM/+ZFXWiT6z0cC27QLFYTxmmLRkKYsXWwO7b6r9OxXSA19lo
 b+ngZv1L311v8eSoWcnpU1kzIEG3T9I=
X-Proofpoint-GUID: DGmIVGmlt76GL0MSBF29b4uEfffWUFlM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On 26-11-25 12:54:07, Neil Armstrong wrote:
> The BOB2 regulator powers some always-on USB components, keep
> it always-on and expect it to be enabled on boot.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
