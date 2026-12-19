Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678871;
	b=VUUuzkUCyWZOa2HmFTGovZRH5C69Tb4nCsMwNlrVWORhQz7b/W6qNo2J6FgZaKSjqNSu
	 tgTAwW7dYWzxG0k8hMvsjTaZwCcie0bnxJhdHRb7Zq5RhBy0a+YN1O7e6LmPtOEbsbITY
	 31DMO71AGdH1jpg3vXwV4Hmj+o4vhESvmrm54uackWowApZ8kEzGrlEMFkkWN7hrlRpBM
	 MjLC9TinIv+z8TqsSEopodaXSpAN0Llqw2a+JkO1WeSi7WJANteBCqAkUTdWwfOurOAlE
	 RwOIfq6wv9AACFIVg27oz5zxT+agzfNRgW5LJeoD6pQQUrala2wVyphZZCVhRukHq/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=;
	b=d7RhMEnlvYTM8foXFmaISKGxk7qDI4fOUglVh7qhy5FeDvWjoPZbnlZq9VMYKcYRj/2t
	 kcFSVZOUV0U+4pdjWViVAS/P/mGtQ5e3afh40nZRxSwYV9sQAupeioyStzchi+RNf+ua0
	 TNBumjigQIMfPV31omhjkhP2FSju8WGcDs+ObQK+z1JlKHCzUImLzQgZyatgPq8quIxZm
	 dVmOd5LrTq10kRVfrHxwdbNrJOrxueSpkDCXexgWnOdAkAvshZC9j6ZUFLo2dfNGP7Wtq
	 keqnyoPEiuCs/iBu1tUb+hpj81hmxomK+fqElj39XUj9gFky/cuDwZgEFxCKImHauQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7BdC1Af;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1KMEF9g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B28606A338
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B28606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7BdC1Af;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1KMEF9g
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ujZ41582365
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=; b=B7BdC1Af0/e2kG+a
	EvbQUzFeCUnROqrUzAxQgpT1PTkSGJa95YXnU+gSz80XU7bh6rYYuSmXwRthqvQa
	nPksrCVPTQ9jHt5qwtdoIzqEgcc1Sxke3Qej9yOHg5UZRogAtoqJl8bIQv9bfKkC
	xY/70aQzXFDPr5KXM8cGsnyBzKgQLCgN24qwHk1wvRHt/YoCtDesIFd22MbLNtt7
	ylVDefoNR2kIVHveYvsPPDuEbUQEraP5jRisG8Fqqs4FMDhcvX8SAqPzIEIRFagt
	t1stK/oDMPsjaQUqhryA1HpX4JDSebxbsR6M0hnGbs4Oe0Xx861WV8QM8wFYMkBf
	EV60Kg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyguy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso641152085a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678869; x=1798283669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=;
        b=j1KMEF9giN3Wpx27bAQ6UQ1aiApCYHZHEBXz/d/yVAwBUGOgOows39OaHIaCQgHN1t
         tDugVish/Gpn2dxwHjATvzIr/L40gwaWCUb98JLLY9btmdjKJpEeh/oDmT/Npg5uhDv6
         D+Z43qv8O42oAlWfTZkEZjTXcGOrDphAHyAAHbf8BSbPxR2zBnqt7HHX6o4YFEurfsgv
         mRK/NBW2/eWW59WNiP47EM9oS+VLhqDdD1c3Luz+ZR6xhCifaoa2ArQzGMEtDM17zFNe
         OHEFX5Vjlt7WXWvUshO5ibg17BbNhS1ShFrcYHQpUppjuZp3Zw0h0wqZ1PA6A+NSATK3
         w3Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678869; x=1798283669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9bCG1WKjftBjDc5LgptlUTqOP5/PJCFmDsPZqxeOTY=;
        b=ZNoMUoEEDOAygIoyUg9d9fXlgSEKRa/FmhaPEX+sacAoNaewtzUifIWv0B0bEabSce
         Cgtmc6N2gQBPf2j44hnsnJUiWbJbkfYCS7Gq9R3yPwBzMpZFim0XMUKlhdZvqHgOih/R
         zC9Dh6WDyfl+Qf+upjZU/qWfYmvF8lPnZMuYmhNWQt4tElWWiyvTwdpFXw94bl8czaEO
         RxaCs6hCmicb34SiN8oxdvy7EH2MVkS+b/MgfFUC3q7yrVTq2sxFzSlwikn8dIx1oV+5
         pP1dqBLBW01GwYo5TUUbsYFpZjeT1oKQ+sWgl7FhMOI+5X/LtSI7d926r3xCMI/NeWSr
         RRjQ==
X-Forwarded-Encrypted: i=1; AL+hErHKMm1lmXkc9fmvWx7CqmdzHhftx1zPvlEr9RT2ml9E8wwWQnOgcEXTZBfqhn0j8lUtflBq4mNLn1PD@vger.kernel.org
X-Gm-Message-State: AB4q+uGmZjjHZ6C63djac+KXWy64BPi5vTGFNnGYAPurNpVtkBUKHc9Q
	1nGGeBw1O9LFS7mQ1F1YPOHrwNFLA/sWRScqXnZ68QpgVSmOgvjTNu4AiDU/PZxgA3cZaqad9Eg
	nbmHWyGmm7frXiwUlCMlhkJfotXjz3O0TJmBXjSQYuF6TJmBbTexXwEr1ekeCatb6
X-Gm-Gg: AZFdTZeIY7cNlJQZFqk3Y5s+bexS+P576CLnqnGRi4TfvxThg/GPEd1nfabg9GBVN1J
	CKbOSX5wxybHvtGzEMBsj0y4FE1Y9XbrFLqNjuRS4d5c16Kok+9H5qgb8DgEjSxVFjPlg2J9deK
	7CvuvxhmoGl1oZ9ET5Id5fcrj3pjE6zZDmAaQD9DbdbLQqAGzvRHd0jrtG7N0/V9RbUrAY6q5aI
	dfjZWaWPpg9Nxgvyk/5YxJcvhqe4TnTS9k6ggoEOwaadDx0iB0vIYVGoIBiwoZusMjUDnt0SmUv
	j2CWUdLwwYPyCBbxnHPJkCg5+tKrMGIvizGVuchQD3gZ6S1bIHJgyfdrZ/cwET7rGwoxfG/FgMh
	c/tLCwr56EAKp7LwORV06dgLBCMAAv52dXVy0FTIBSw/tFfXxgubvy8b6MU4tptaSp0W52ivm6y
	n+y/RGk2a4AzdKS7dblTRZA0XvB0Uyxtp4JuvLp+EkOweGwEPlCrsTRtcNHv2izIYJ54NnKrUy
X-Received: by 2002:a05:620a:3b02:b0:946:2a0:a11b with SMTP id af79cd13be357-9520b307786mr107666585a.35.1797678869418;
        Sat, 19 Dec 2026 03:14:29 -0800 (PST)
X-Received: by 2002:a05:620a:3b02:b0:946:2a0:a11b with SMTP id af79cd13be357-9520b307786mr107663785a.35.1797678868879;
        Sat, 19 Dec 2026 03:14:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:04 +0200
Subject: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VaTFcuCTYHxrck1ghWntgl+DT61Lm+XPLh4evyRD90A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb5acQsKolvEKLb95WdhfeGaHPl0xyxYf2c4
 MezYmuM+0mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+QAKCRCLPIo+Aiko
 1UrGB/4xNgwp9zHws8xBQprl4rtEqtqvkyxReBOpFJbxTCrcN1i1cG+YHuHGaKcdJWpgD8AyWcF
 r5BNoUBbYLS/IlAD8xVa7aCkiYlu5leWgVJ1mh0mJvSQqxhSeBTrraps58zU+r+qQoFMNi3dzNL
 sA1c1vaJKZG+j/lRw0ZsI7FtFLWpbicNdesO2K4Tj7CTrlayMTe68k37rey3nKgY5doX8WKpqJE
 PTyWZ+gZ7qJ9W1SL2N4g8nA4QKtqncRGL0e7saEwSTk2GZm2dVkZndsBbfjlxdNYC07L0oAUHBK
 htnbdqpD8rnfn6I5IriF/BAQ2vMZS2aWn0Hyzhln27/lkZOT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwEoSE+mwXNXv
 gwINZ1XLl0RlBbtich/5OaD9Gx0K1C0bFpz5MHpddZLyywMMnV8v8UJJTAKYGMRB94l2+E4uyYF
 1CjVE71DmDqPCsyqn55aSH167RHR+pY=
X-Proofpoint-GUID: rg3bkSGw30uldcpRaOXyUKek6Igau7qD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXysykeVKIPvJB
 XEdjGXkJSEHJ/M4pXmr/XbFwgBoaEaenRxK7UtAf6Bggsb+4QnKGlSvxnAXMygHNLFffON6M/wm
 OICWgBQfk/PV76+8anww8QEVmQ1rG2mVV0HWRgA4JyLBAaNkgUBa4Ok0VdiVOEA0U9TW7O7JIyY
 nZwqnfqApdt2dt4BMsAiOo2pQutWhGVsRyAUh/0PL3v11LS1Ov16KaBrif/VMPPTSlI60UpBnbn
 cSxlwUjIdnuQzDogueXISuQbd3wTwR8fqSRULk9QZMxTNgx9Wb+xDzlgLvb5C+moLsS+7O12AU1
 kZzLZX1y6COqAfR3Itp8qyDbez+eacpsSrtOALUL+1GVb2/OWmd1Rl8/ms/maOgvEfelEbpT/vq
 Zh4UyOTa2NAQltDJ1++vF/VbEOhPQFgE8e0E+XrkUHTamyExXUja+EkgEEVlTJ+1z/LjGQLc6Vc
 KFGw24Kz0Qkqqln0img==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b266716 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Xin204I64Icz2LOe0h0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: rg3bkSGw30uldcpRaOXyUKek6Igau7qD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The MMCC driver programs its PLLs at probe now, at the rates the mmcc
node assigns, and MMPLL1 is set up by the bootloader, so the
assigned-clock-rates are no longer needed.

Not to be merged together with this series: the clock patch must land
first, older kernels still depend on these assignments.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index 46c60f6151e6..40015c4894b0 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -954,16 +954,6 @@ mmcc: clock-controller@8c0000 {
 				      "dsi1pll",
 				      "dsi1pllbyte",
 				      "hdmipll";
-			assigned-clocks = <&mmcc MMPLL9_PLL>,
-					  <&mmcc MMPLL1_PLL>,
-					  <&mmcc MMPLL3_PLL>,
-					  <&mmcc MMPLL4_PLL>,
-					  <&mmcc MMPLL5_PLL>;
-			assigned-clock-rates = <624000000>,
-					       <810000000>,
-					       <1040000000>,
-					       <960000000>,
-					       <825000000>;
 		};
 
 		mdss: display-subsystem@900000 {

-- 
2.47.3

