Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546123;
	b=vBoF7+eDvJ9kvZx6aOeWtWIbuMnM8fW9k0Orrw7DyD6ptlEnGUif0qgrVw5UcgxFMmJw
	 GMuV6aJebrWxMDXOtdBzspu9kgSvGKa62lTkFI3ZLtykkcvEqgMHbqGZXTcO3YTIHOJRk
	 EMoRKVSCsMO8oe8DuXtlGkHxw3IsLu9dPlhmJYwPxdjs8J6BWcVtNE3EhRkCDIhbgofen
	 Xy33rrrv2l8UiskCbW0mgToDERa18+zuq8lbuuoYw53MPnM8CGt+LFRv8cqNeIvP9FYaK
	 ARPdUKclda2CMYCxrIQj3KQNk2vOY+8nHqLFt50Mp1omtmwTCXxfGHEMCi5LYzA58Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
	b=eUnUg83cbw84M0OKYvKH6u7xMJ850p7RD/i5CCUi4FUqoz+FU/fLcCGb2qYDAwrgV/vH
	 7IYU93FJRSvE1yTFWryVf4AmXyfsM9fA5SHn6F41HG9vE4drX+62dQEM1nes8wpScNq5e
	 m1+XGy5igyRdcFZnUVz9aGCren15dZkZMGoRlNJTvEPhLaD7tudCyt8ZotJfDkeH+Myk1
	 5KHYCFz7koCLy8clSlst/5Zvgy/Mj4aZCPMxv+GzxfJluCylZyQ9OLCeLSdbn2x9yaruG
	 hLdQ9Og/SBz9cWDXEszHCcrpbukqByBTzZsnNzGqcE6/4F8rOTrXWMzaNAnMgoKajMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KS1ukZEr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97D2606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KS1ukZEr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkSxC978464
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:08:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=; b=lMcDdPAju+Hp1c3x
	N52NfzGZKBGKhzmiNRW0M9LOicpRvJbVz/1elP56B/UK6D0KF6UU5lKyy8FWzcQA
	cpQ1HJcyrBSt1UBs8EhK3Ih3AOClafTyDmL7GIL4ikTdTlGU6XojF7hFCXHbhPH9
	Cd396RwMRsdp6OemLuDY4DS0V21tjmR6aiFVbeMeuOV7sR2IX/5fPPV7vvFN5wTD
	1pT+9jLKxt70HB4Uyw2msUrCWJCLVL8hUPiUvv7NEs+xQJW3RiVy/mFtLL4I2NGX
	XLXwJg6BL1pCDpOpiHMOXtHpradQSmLFi2Pz9KRlOU4JSXTLuW81J3lDzTInhPcJ
	GEq6wg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58jmv8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:08:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2843553a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546121; x=1799150921; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=KS1ukZErz2XL/pPUjMc//SHF6MH/xIeTZ/t0Vc/I6gL4LkxJynXSZ3Z1HGxvwTVNJZ
         osXKaCvURK2pDJf46n/423FTYdK0mVJJoi6FRQaufEFloI4ZiD8w5bjyCIYPq9D/CjJK
         5Zw35YdDR/Lg1GQhohTplm08AibVNLkAIUzTgtQx+YySbZRH6QGZgkw6zFymx6lQLYDK
         tt8B3TW2GeVOVHAGfXI1OKBiyQoZVIFBBG+Q/m9MbmROa027Rk/6GAZSdCWK2+oXg3v5
         +Smqf2bM+jMzAG6NbgfJp3SNmBiFfmsR50K+W0OKnFhO1iliqEYSIWqlkpHVCR9MqbBZ
         qjgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546121; x=1799150921;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=vxMAnfrUKS54gKzpsrQ8NtfMy9yxQXmn+RN/SiD0QnFl3hBfVEDOT74YNU8AAiv+n8
         89AnxnUDYZjA5IdIzh9woGlVtH1mzA5ytkAmBfHZelwxMMzlTYJ4EBZrMVysw+PCHanN
         DJRK72WB+JEz/xTobVvnXcUm7mKUOACTXditE8aw2Q1+L3pkYTmsAmarElviRgiaHznt
         uxqok+2Kckzmj4ktuzJYrvyiBQjPdBNeP0g4b7RQWE+5/ew8WC6Rme3ylgUGgpxdffax
         aWyjGDn8KuAfZuW4vwnPhYb43LERUSaUychu9KK9ohOpM1r48APikVFnpdYYhp6/bzix
         bZMQ==
X-Forwarded-Encrypted: i=1; AL+hErG1npiyfMpL18XuTnf4cQEtgtaMRLVS5MacTdSudaVHGjjB1ZokV0DetqIBmPdZ3NyYxmUSMgDtQAXh@vger.kernel.org
X-Gm-Message-State: AB4q+uFI986sn4mx3y37UTG+iV4jnpEitH4TIXwgRyVYw4RKuL6Dk4hb
	PFkT1QAahbUej9dXI6OEAiut0a5TU2KZQcKUh540+gPYC4pMORCS58nwQj3t99mloAuJMCZMs3A
	clVzQzVJeRA2g1P4+3LUjqTcgcascbaRkTxZTU7K0zotNg4ZTL8+axOknD6dEezNW
X-Gm-Gg: AZFdTZezaNNekx4Rf3ppVbuaLaRWUFkXy0ea+7RjMZh/JFbrmHVt9OSr4v0Af2yTqr6
	2whmIwC07vwvBJLFq8FNz9yckxUSz1B/HAoCYzUyW+D64a4EErwJwzD3g+O7H6m5MBX+h6AxKQH
	JQURWsOHHZbJF5OA5RjTggz+dzgjMb6iTec+sdhWCs//P9b9fNtB9pUuPAMdjX1tOSpoBbA2EqV
	rWZ7J36T1QwIa7Rp93k1WwqjdE/l7yrbgtcQGZfMJ2TotZl9JIlF7x4VhgeZ+tVu+Of2TVDfuIt
	dFtA4VMi7cLMAGbTAxoY7tk4QyzAScrZz+cqGvqJUBv7ssqLlzCF08ggUkP+vGgGKacgm6HDFil
	qi29u3haV/tAhdDZRTa9iteimpXYdja64Okn9bwO2NRjspf34ZTpojj7fcddutrA67ICzHt7udG
	KYSNoTOVfalzUu8Q==
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806438a91.20.1798546121330;
        Tue, 29 Dec 2026 04:08:41 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806411a91.20.1798546120861;
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27092087a91.3.2026.12.29.04.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Date: Tue, 29 Dec 2026 17:38:32 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Adine Vikash <hello@adinetech.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
Message-ID: <j5tiepuuriqtwjuqqtjk3lhevkxmrw74acrsay55rusn2ukv6d@kkcge2xmdcmr>
References: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
 <20261228131825.26162-1-hello@adinetech.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228131825.26162-1-hello@adinetech.com>
X-Proofpoint-GUID: MpRE0Jo0bYFKOPHiG4QuBip50f66WmMl
X-Proofpoint-ORIG-GUID: MpRE0Jo0bYFKOPHiG4QuBip50f66WmMl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX1tZRCvdOfQXl
 X1aNaoIUHwtX10OH7JLbPuBpIC8zfHm3tfk0EaTmni9hQYN3DmhhUoThjgp1JYF6CVhGXIrj7c6
 HW5Ra2ZNtqjh5ExqyxxmWALgmbNDOK2Bw/QbtQ2SA1FUPTmaqyFN9VSpXWhlZIWPO016+JFYw4s
 VpK0LkxbHNyv+Md760O3IFJwXtvjZgiqny2clG61lwtWYr5rLeXiugruspxLum8u2q0yz3uz+vT
 cRMbCEKZGzVUoQYaP33mE+tluGmEtUeSCgrj9gttpdedfb+EO6hJLHfcvnRI7ITjRx4hPm+SqOa
 F8D+F8BWoIXF/ncCFAI9XNiN+aGH9lP8NguI2F38SN/IPcqk6+zYTKP6Zvabs2CINMYfJKHxkEl
 lAOmBbqEsJ6gK3pLixrfmrc+xhsyitunTEPgcBH2ZguFZ0xdc61c3s9z/LtBv4VppugrBJag7bP
 BsSHCbYJIPeqpWTEPRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfXyELTnYn22Tg3
 SxdfxJc8HiOuSlVRwTKt09WYX5kDbPecROPMQWDnnHVOSrA6h3I8NHst1KqbQ9B0D/dKooJRov7
 2zXy9rzAzpvMqtm45oOkG8JKY0ZnJs4=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b33a2ca cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=BGDOunw4AAAA:8 a=cAZxvivzNSbeYRfRGcEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290048

On Mon, Dec 28, 2026 at 06:48:25PM +0530, Adine Vikash wrote:
> On Fri, Dec 18, 2026 at 05:14:06PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > PM8010 is often wired up with the interrupt pin tied to ground. Only
> > register the IRQ infrastructure if we have a parent irq.
> >
> > When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
> > cell and its IRQ resource, since that cell depends on the IRQ domain
> > created by pm8008_irq_config().
> 
> Just adding a data point from PM8008 hardware as well: the Realme 8 Pro
> (RMX3081 / SM7125) wires a PM8008 solely for its camera sensor LDOs with
> no interrupt line connected, and hits the exact same probe failure
> without this change.

Thanks Adine for the independent real-hardware confirmation (Realme 8 Pro /
RMX3081, plain PM8008, no IRQ line) — good supporting evidence this patch's
approach works beyond just the PM8010 case this series targets.

> 
> I have been running an equivalent regulator-only no-IRQ fallback on
> 6.14.7 on RMX3081 (registering only the pm8008-regulator cell when no
> IRQ is present), and this patch handles the TYPE_PM8008 path cleanly as
> well via pm8008_no_irq_cells and regmap_irq_get_domain(NULL) returning
> NULL.
> 
> (Minor note for completeness: on TYPE_PM8008, pm8008_no_irq_cells also omits
> pm8008-gpio in addition to qpnp-temp-alarm, which matches skipping the IRQ
> domain.)

There's no pm8008-gpio MFD cell in this driver right now — GPIO support was
dropped in already-merged commit 4a1d9b4fa4d9 ("Drop GPIO support")

> 
> Reviewed-by: Adine Vikash <hello@adinetech.com>

thanks for this!

Regards, Kamal

