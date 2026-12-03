Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273904;
	b=euWO/pQObScIQJL0Fx4UOGZe0FEbEKgT+PU4rA4Ipx/pMevkI7ymuO5bk8H/6DyxRVuZ
	 /Bn6xxLp/ycGVPpB59hK30lF6jam3mwrqzxSy84oTKkAaLwpRGMP35/PL/YnPwjZ+5qKn
	 BB6rzlMmoCUX3gfu+Nz8M4lKz8ripTtj8qDmNbHednj5ojTfM1MaR5mAFhR/FQahMoLH0
	 qqzC2l8pCErL+c90vdoX5Hvz7fdlAKXgUqj9ZdWlyJYnMC5rDVdhPFBk3nLltg8JmjnRw
	 30XEZEB1bHf8eh6DOk1Xnflm97pYl6GkwZvkLTdMGQy2YxPpaBoGfpB9YCI6CBiqy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fE/G37pYMqP2gu0GOt7icbe15nDdrkPC5wJQsFOpci4=;
	b=I6+VsR9RbsOLXUSAWBWy3EWpsJVn+5vuqWWNBR3jk1gw8PvV4+VCjfmT1rX5KNTexppj
	 kL/dCp3iBToyagcxRRxQkF0coLlgFgeUMudpEQPlimgu/5nbtUG+JKgaZNl5uIddJmvvV
	 ZTAjz2ZudegttVBmY6M9WpVWKbQT5+I/h5UwY0ci1cxhjmqA8g0d9WGR4J49qtlWM7PYA
	 r4wGmqBPAmFx7AdWa0J5V8QAvKUUSkR9yNeldnA77vcs47QUUJHomLaijwxGZYS+rXmI9
	 d8BspUh1bckJgSLzj61eBEurKuzB/nL5k7v7hPJUed0OkFQx+h3Pkig1IWEJVQhayrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHeV8Yk5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnZptE5b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F33606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 04:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FHeV8Yk5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnZptE5b
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B335v4t2626384
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 04:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fE/G37pYMqP2gu0GOt7icbe1
	5nDdrkPC5wJQsFOpci4=; b=FHeV8Yk5ex/Kmr7L0EsFaT294ai9azhKtZrPvJz/
	0rfnX3EF0hPOFC5dexws2igt6yhg6oLPaH34S4wHnfy2dhRtBsNM2xxokb/PXPxP
	+JF2ssllr/nMlnb4GKxt/46aZJ931YhcC4SNk2aZQ+lSNgeS3wUd9b8pnpuBZtZy
	WGficQVQp+Qpr5lXh5U4CmRpSGA08iM9IQ3s/duUYkPNLujOZUsk2wePcSVMU2JU
	WE+3mgr4E9sNIyBJjvz8ayMCfN3AN6UfyEDbLKUhhe/Elfm4x2pn6d0KVLPTDD58
	7zilKrrqjTLlfLt/vF/9VI+yZoYq2A4l97PTkBooQj9JWg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjv1p8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:58:23 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-154e9d2d94fso6099391c88.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 20:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796273903; x=1796878703; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fE/G37pYMqP2gu0GOt7icbe15nDdrkPC5wJQsFOpci4=;
        b=FnZptE5b3QFlsgtpcqB4DqyCGYL+LzVMBMSxwNCYtokLhepAO9u6ko1Iqf/Z0YWIgr
         8bAyMYGx7j1aqLKdBFo4b7UmbpitQm7CcyNh2k21Kb3J2mxm2EgshClfhTfh5zhoUalt
         nkdrW7PtANgYRjFTqcaPuy7qfjSPawtdeQo2BlT7du+5m5UvCA7Z95XjPEjsS/14CSUd
         h4TfjgYB7PxR/oc9sSPAn6K1MhVXghTJjypOyWqxDahJvukxyCYzwT2fP3oApW3CXZxl
         pn1GdHLB/e7nWQ5gEQWVSg+3RkFvr8eFUr6MAYMJ0Wq50YSMqEy2K8KAoQfTJ2jjWRKd
         u8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273903; x=1796878703;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE/G37pYMqP2gu0GOt7icbe15nDdrkPC5wJQsFOpci4=;
        b=jzUzxCDLNJOGjPRqZICBLkm7qkmcFnfTCSiG4JDN3yqAe+IVisbiKxnKU2o6IcjjRU
         1rptfI5ur977c38FWmdSbOlg7M7G+29FUtpDAhmY68k8loCH77VA7/MYlnt7yzSJI1VI
         wgyPgq6sS2bZZdjq5bZeO6rNOoCdpnnD8GhvaI8M1po1SYW8YWkBgtNULRFJDFVhLTeX
         7BzoDRAd4zJ+9JhGri+04FcO2hbMIycHtaDWU0K+KH3M8CZqQeIUT49g5cfgcAnDu0Tu
         vOiV1FgDlzPxERB6NFMbpCeXVN2UFBXrkAIw/aJTVDb+QEyCpZpgLGrXgTvclQQu0H6z
         7gTw==
X-Forwarded-Encrypted: i=1; AL+hErFBJmg56mpb62lmkZax5dKzS0pfXnIvC/sUybtoP5NbAA5U4LP6MyNcxyrbobdeO2cTIpJA9ORJgp8z@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zlb6ufcq28hczsKzjyUSZ1porzTmYrWzb5AU6+vJHtHaOV13z
	cHV/fUarzGhQJZgKImV3cR96wCFZDPhTSyl8GbdfqVe33dnDUnX72xqEW4ctd7AB9CuPVWHjDqH
	QRujhDtGeHM777dpUvXq6gObT83n48LUnEofmq/b+peEzEkG30KKCB6WjNVFF1Leq
X-Gm-Gg: AZFdTZfIMYrfkQ8d/BTxSIXyV30UattbQ6zEHfhoApuGYfDgmDsmzpDJ3HxMkK6mCZS
	+G2ow3Egv7ie3wNF/DOq0TCXB4VfJToBdmuFm4ZYYldDUmOJW0KlNmUm4kt3jaF+XtWbjB9BTsw
	+Bn/9RIYOWbOPt7kZlRD+v5FmMtQ7XcSM+IpNw93qQLFo4Lbom8M1mfmo6yfbNkPoQDHEL2Sh1O
	mshQ9MWgnbGs0bIME23wEPM+BXEsCRR/JYVic2cfG3A+mINvQOUk+srrkhbwmqKlCX/1M/2NYDI
	YbjfeWE5SUNrTUi7StY4Gr4aIH3QPgPD0JMnKmt/XHl/GbmTSX3CFwQDmTXD12lxdI3UgVzEJlb
	6iZEV90TtZRYxT7Vs7SXn2u3KSQUQUQFxJssIOd/dPLUgzm6ombxaFeQN2BJ0wCab8gfz9Z1plg
	cGGOxaGJqbXvvCvpvHxEoG6vBwkChApJ2QtQFmXdDPPHCOXVpS4lkTr7trnRwamKpB6fo9n3i62
	DBbDQ==
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr46427154c88.40.1796273902790;
        Wed, 02 Dec 2026 20:58:22 -0800 (PST)
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr46427132c88.40.1796273902319;
        Wed, 02 Dec 2026 20:58:22 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm160602211c88.9.2026.12.02.20.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:58:21 -0800 (PST)
Date: Thu, 3 Dec 2026 10:28:14 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100
 MHz
Message-ID: <axD25nO2XhD8iBxv@hu-varada-blr.qualcomm.com>
References: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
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
In-Reply-To: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: F9Hj1TbfdTf8rFbbZBaXb5JZWHtfz5ed
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX7wfWClz6lW0M
 HTyHGzhYWm286OF68knDIz2aR+MI3hhTS13KQwVVJJ5h+QEcpbkxUdbRzkXn/j0K78GlVe8kWw8
 PwsNYKeBVQI928W95BlqEHgUBTXYAqo=
X-Proofpoint-GUID: F9Hj1TbfdTf8rFbbZBaXb5JZWHtfz5ed
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10f6ef cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=6FQ--iJK7xekZ_wa2bwA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX/sXXRJt438O0
 X1Guh97cwoG6TeWuE2mDF7jGNvZywGNHb3BiHCcPj6yHfeBhxJNmxqI0rLigECtFbHal3pBuOr4
 5y5BpWzkft+RIeStVs1+sXq42RGLrLgtb3STfKKiOUqZFc2P8kVpZp+mVvsH6+c2vA8ECymF7Ss
 8Xf0VKZ/G2ddqVXRW+Fc0AxGTmcX61GF2DB6rZkCgHXqfYsYxAjITtyB1thrx7lO1X/8wc7YNLP
 uZQ4UCMaDJ3vGVaBosHyv05te9AW9pGRI9/xWLhRiN4S1rZuCvfxi8zL4Uyx2vazjf6UYZgYfhr
 /3VO6+/C5hx1ExV/XlXsbSilq3Uqj2tIDT8iAs1CsgIm58FIIgbvm2/g9OIz7ohDVmWs66EsBTA
 Umpfa+xVqG1XT/3uGM4u/I3HH/3h+549JK4ClamEtKtqa/GxjHjh7+Dv4Fbn2GjGq2DnnUGba71
 YtKGJNpymgYG9yzFTNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030019

On Thu, Dec 03, 2026 at 10:23:39AM +0530, Kathiravan Thirumoorthy wrote:
> PCIe RCHNG clock runs at 24 MHz instead of the expected 100 MHz.
> Sometimes the PCIe link becomes unstable due to this mismatch.
> Fix it by setting the rate to 100 MHz to align with the frequency plan.
>
> Fixes: d6aeb78f093f ("arm64: dts: qcom: ipq9650: add the PCIe support")
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
