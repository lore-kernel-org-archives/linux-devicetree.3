Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727606;
	b=B1H8inGvLLxVS1hboAbXwbvlFzdfCxJPfojtTfHhm5ZIMBOM9wMLEBxyN0l19U8K2Pyf
	 PYHM6MveY+nvEWLNfHgirQhvOLIMDkkjgTsA8kZ18H0FL89lXttuUR5S8D4Wq3B3wWczL
	 b2Lw+Ru9ppgf0uShdlO3cJn3zLrw0MuD5W1R1oU0jhQKX4pVWionRmU21YfLxQbwqhOS3
	 /qR7jvKO0K2QN6AVGsBqsdjUiUZfVXRT1YGWzuqWXVBUkVp7gNpWOFTABtjopmquN1Nof
	 LymeHzkkoxxa3G5H/HZNXzRdz0Kv0ALikBkhfrA+I5TlJIR+2BCdUhE9BwZZW3AZaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dI9LpM6rqkCkUnzOqXqubDEfu5squNeoCWjeGK/yu88=;
	b=O56MfLogZ2PSzHuKWdpbrrRzeU+N/1Aa6gtH466ErOXxtAvESp0+00RodC36D7ulgnNx
	 TaKwbaYt1zIqN+QWbopbUPIpXW5uCoIWaXdSSsvkgKONxhSsPMFVfmnjPVFtD6jf+MJGt
	 BL6nOMl/XnuUjWJ/rKzQls3fBsSI7ZEybInSmFVHi/plJQ25wL19Nag5y2y1G0ElqZx5i
	 1qZufkFj5BB/XDz6senOsAgriYGSUVdMSerTlvEQ3OaXEoPI6j4f/VxGwu7wP1kw1a03z
	 W//yhv8urbDGwa83bgCFDJz8mYE24XAED4Dy+R8xxIDiqKOFYIbUG11dJ+Z4zxaP7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YlcfYxR1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQxyOGgk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721B3606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YlcfYxR1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQxyOGgk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86HPZa2547690
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dI9LpM6rqkCkUnzOqXqubDEf
	u5squNeoCWjeGK/yu88=; b=YlcfYxR1p5qglkzWP0bXuhJes2G68+GPObdHZxLJ
	LFakkUPbyH70WJ9v5uKab1CCETU36tCTlmoZU1kcz/Hz3V5Z4oSXbv/x7FFR8BiF
	ICRpCa/q5hd+nwN4yA8MWmb1gVsayoOjQ0Cl/KEVGd/k/KH2cdcmCjrAf2gG3ftb
	OMvb8dsI+/gm6JVx5N6aRR7eU65RCbGQOSVQtlLHDT8VM82ke/D+P3Vm1sbcFtKC
	XhZtbgoKiQ3OC+s5gSX0UmcMUA1JzEamNl8eqdc3nusbbLzWCzLnHX/ioV1xv3hL
	dRwaAGwWBOra7oY85QQlWldnpQbxVL95UMW/vSVF+nOaJw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3ba2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:00:05 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99063f4065eso816642241.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727604; x=1797332404; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dI9LpM6rqkCkUnzOqXqubDEfu5squNeoCWjeGK/yu88=;
        b=IQxyOGgkFdUC/vsXKh2Z6Ppxv8nRJ0rI6PwFsWcGda8D8KB9XdqZLyd/Ds1QHLWeiW
         UEOagD6NzQ6eQGXm8l9xqcYt9NeOinrpOkVkH1BrroSGuGpPgxwwZEO1ZXaiQRTLU/UR
         EI/jmnDEcLscoMhBsffWY4/IMDZ4HfvHyvi4MEZBdJ9F9L296OmoGjPbFca5C9YA0PGY
         d3Gt5041IPYfr4ZesMWQuIqU20oJ73LcwqTe0w0BNYOID8ZGcj/X136bduwy5F07XmaH
         TYPg5Hh5YfBm7QlyeHX2M9X4ZwkE8D7AtvH6UGRDlfrdZQENFVszTAofKSTbTvK6C0MS
         Br/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727604; x=1797332404;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dI9LpM6rqkCkUnzOqXqubDEfu5squNeoCWjeGK/yu88=;
        b=u9JFGo18/clD70uhfom/MG9Va8TrgB6QDBcBGGSaMfXCQT1fe/E9CHw5wOu051Cc1o
         NvlYDDqrD7i3QKsXVqS4xrc3P8zgrdNa+/18+yvEKdfWk9GU4j3R9PVqDZOwq5URN17h
         AUC2gFXRP4LSQ3jHYgH7igf0Thx9U7Ap0fGH82mmC4jVAXM/uuxHBnY91mJXBkHnyqeA
         rUM+qSbYo6Vm9sEO7RbIgSQmePahcmkm+Zjv9fZ/c5aSJ4zZbzpLHDxJ+hnkuVJsrF/Z
         bVZhk5I81eVIh3/K7rSme/AjbMLQxG5Te50L8lRA5vJWGGMNFLd9/REeaa/D/jrCGhcN
         qfVg==
X-Forwarded-Encrypted: i=1; AL+hErFIYPj302I98fJk6Rrf/g9FuNkcbwyZt+iHZvQaJaA6ysyA53Ga9k13r/H3QOhWB5K9gc3on9kjH6m8@vger.kernel.org
X-Gm-Message-State: AB4q+uG69OprROvWkKlEme3lDtGbox8r1XZuo+i3Y+7oIwv0LbasshGC
	jqkjXlTZDjb1SasHGC3qxomQAJLzzPgZeaaFZ/XRuVv6PKIo2eGNoorQq3p0NwQcGeiOqIQ9hLv
	ay7Wy77Vco4kQK2XeACu8wUGuuNlPaU1zcsl/b7rMctUlXl+Wg0DS0O4YsPkq+Eyf5gt66Gzq
X-Gm-Gg: AZFdTZfpMMkxLs5NkgbBcfX0uDFM0ljfLvfruXXV4CIEeXiyrYHsmQgkoy+HR3nvOeI
	4jyOze/sXllDj3Q2Dd/u6CwokUU2tQJ+5jOknqBNB8kYKfuD754KqaRh2mUAXMgmSK9sZsNfVYb
	jY4I76553J7pSwDF06aEP4QkaibDIRTJv8yAW2bEc3M3IW7HIYbRRtyXfLAbuRTGCQMaAeR7O3K
	QvUPjciom6imw1TK7vzmS+NpaJ11z94t3FD+PTqSa9Of95KWb9AFZ2P1E5SaN+H0KY/EHKUnirz
	tl6qiXwkqI4TAZhsBB7/2tqAb76UIoquo4U/Or7Pe6sTlMMYChsNFgDBSZytyoQqx9bJC4L17om
	pYwrmjX+cYI9ND6Z72QYtsQ6+TFa0gkyxP553yfr8b3yNTQG/Jw/lh2rAOnqq
X-Received: by 2002:a05:6102:914:b0:7db:305c:90d8 with SMTP id ada2fe7eead31-7db305c931cmr2372406137.12.1796727604206;
        Tue, 08 Dec 2026 03:00:04 -0800 (PST)
X-Received: by 2002:a05:6102:914:b0:7db:305c:90d8 with SMTP id ada2fe7eead31-7db305c931cmr2372355137.12.1796727603331;
        Tue, 08 Dec 2026 03:00:03 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm30014915f8f.50.2026.12.08.03.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:00:02 -0800 (PST)
Date: Tue, 8 Dec 2026 13:00:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: maili: Reserve hypervisor-owned
 memory
Message-ID: <fxzi2fsmj5p4ummsjfvogpklyjawtazgyvz2diu5qinptz52xo@gw7oapshd67u>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
 <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-2-c8c894a2ef68@oss.qualcomm.com>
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
In-Reply-To: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-2-c8c894a2ef68@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX1ACiw3Zc4/Vv
 1aGisvCCSRQE5sjmFE5A1EibRp9qsfgq39gtok7vw68oBQA65ufPqkVGPiM5NMvKMKeN4hvNlvN
 IUQE+QbvdOq8EQx0Tk8qAlmyapoN07j2sPw2WnnJGKHAoulprb9ksMQQMALmG1rR1rylkCCOgi1
 z6amOCRonw48Tqfur+eT5pOdETdUDpYgwFniKarx2/2NOnhHGjFZMSVvzQ0+eVT0R0TYnUb2Ymg
 YXH6jgdT+RQJTvS2ZvkID3tXyePPbTxg6sm5qoj5pwdrWdD2y6NwFcbj93D7i74csfmhJ2QzJZZ
 SjTTwpQ29RPDevUGwpAjL5mtSStr9xS6x26Puo9kRk69s11u9z+UxVaaxoGiUQ1exB1B+xaxRuy
 SSQkhgqkiOSxl8pfqX3hDQp03PPKer4/ivPglz+wHhDQB0AISp9JjWFySKrDIX4qVNzTFiug7sB
 FRTxrMwT1xupyqMJTDw==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17e335 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=vp2ninHUcunBqbk6lwEA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: lVyHdlSWHoM-JJ4mjMj1-sWK6_GnoGn2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX2RotszOLGrmN
 HDQUSefbZEowtt/zviKkqSPVoZ1sOKHSokmzhviZo5CDtXFoX5r8AsRfCYiO5f+5iSAHBGeM4Rd
 doZwI+PYfXB16b/8euyrED3S4+T3dgU=
X-Proofpoint-GUID: lVyHdlSWHoM-JJ4mjMj1-sWK6_GnoGn2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

On 26-12-02 21:25:40, Nihal Kumar Gupta wrote:
> Qualcomm Maili MTP is susceptible to a synchronous external abort
> (ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
> zeroing its reserved memory metadata. This fault is caused by the kernel
> inadvertently accessing hypervisor-owned memory that is not properly
> marked as reserved.
> 
> Add the missing no-map reserved-memory regions.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
