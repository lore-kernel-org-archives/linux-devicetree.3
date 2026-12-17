Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514556;
	b=BJ5+702egN6qpmVxKtn6Q9F9OEY0hPCRG6+2h1wLzOTdETqTWTDLluIej1JWMUUqgbd1
	 Gl7Od1Bp1bCic1eLYJk776dwMdAPaTMg1OwisrdjteoPXtDzGDKupna7IT4Z7K9wVuJZ7
	 9MtQgvX2UwLD5cEpgY1rITgmShHVPiRiMrBOpStX0L1Wv0ihMMF3s1na6fqIiMeuIB8OE
	 Y9IHWtXxJhTNsDBy3KTxUBwAA5fo86LY1icfwVIO108xoUV1fyjPYE0AZHtVknqlU9gj4
	 iFH1fk7AOCzFbnqI52y2IPTaixWQQ2SLPICeOGOY5EdwxLylnY5/mSCXspmdhS/yR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
	b=BTWi+poa1VQQzC9DrDQHYhkvaeM6GAurSNeoceIocatM2GoAC47NgTmxB2+Naj9azwYB
	 8ayjOumb+y3zAbdSKS37jspr0utoCGX4MurqwZ/3SPLxbiekSBxMC85k1l4gHzFiuHteG
	 fdr2jZV/2rz2VOPaF17mdcjJMmsPEu26KAiHl7HcluYNyfXfThkWNlN/SZgKuyLEIdyXm
	 hhYVGEFQV8UznGY0eUZdZ+isSidKqHV4K+dYvi9alrhkKHkY2N4zpPfyogAmxbgLkgDGC
	 F/1cxKlNbvMQ3EczMzDmAWCgyfVQV485boQ0tfkf3RbEx/1NoRJtl0jB/SMcdPi9d0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11399606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11399606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQglg3295527
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=; b=PQ8rTjhNxbjWJ2o/
	SQ+An0AOCB5rbQSgJqLNa+bIX4DeCK1CCZXdOm80Yzq02j/5gU2OJV1nofdxO//p
	sLHWF4hL28h3+a7cEU1AZ8H24imYW3XhhSCv0zhRkUMbAaxQQvn6KEVSCj6dV4y8
	BCLsB7esD1UFBMbYwF/07QkurLrihJkQpHTFSMASioOYmc/SAwe6RhTsiTNPZSUJ
	aIQVq+t5f4WALwPmJJFyISKdq8PZ3TBlZJANcXOnkti81WWE+jxID6SqU6biW/Az
	kkgfrzKz9frnCz9WZXhezV38BK9kpDMxnBcqRJ/iwWGPohDkQfsXDjEB3dlvjohT
	4AfJpQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94960131b4eso158860385a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514554; x=1798119354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=RLFb5M1UK1PszE5/LIzau6Wsz38/fCGjc/d2rVR8Sj73b6POnW1vnkKEXtUrMZzcOR
         RitQoedMBh6U1xFJPmnnN0IeMcZtwVP4ycOjrhpm84dro9yWgeT8i+FlhI69cjtxfxSo
         tcNt/gG/OMPbG03DcscrFQBKSgGFofGqGf+cqUfQVWr05+gyLfGHzA0Hw8O3C1+m0d14
         h07Ou34C036CloyytT6y7hXzTBp1NUHxjkzUL6U3uCXctY55vBpgapycti6l3CImFftc
         Nl1angP+G1cvt2Ukv9rgm1K8XK1oFBkZK8kZmRIPTdaLR5qHx5GrwA0aVXDeyHXCYcIp
         A9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514554; x=1798119354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=ml2FKaDaEuK57JpsHhV9/eFTInW0Fa7tEXglwddbZcJdOw1WuI0D7rjT++moJ+6bXe
         uZPLa7qsm+3nMIFsvVo2n8cX0D9zuo7ffmtRi6DB5WS3IieVRtuXuPXJt9gHafd2bfn+
         bO7ELXFUl1NEB37yWezjdN2V9mGmPetT0/ukqXkbVLmgcjdE3NQQ2K1pHkL/8Efb+Bb7
         Wy3k2N7Gfz6xba9npSeBEzgaSuG9UykXTeQN7bx4WNSdiXfH3s2ay6yg8BSaQVIBPeG9
         1XuZs3u/yIjvNT46QOF3oL8PtOYOXgKQPYjBzAYnUIpNlWwG4xxrg0H9vuRYMQIa7MxF
         eakg==
X-Forwarded-Encrypted: i=1; AL+hErEpm87i0W4wuoBpwzjq6RNi1m5mvc5JtAh+6QPa1T5mbmeQUMZWePxfune5bgXv+CcAlzATLS5fxCHQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGARm2LFG2Yjm3P+uRGT2QSriWU7/HeHAtLWOlWxVafIoYOSFME
	gSkAklIbzoBbwhXADmR8k2AuR42LwjRJN5y4AvmFR4AigUAufK5y1ocvmw3yP746tOcklTmIIme
	Xksf/DPIvh1UfvzC8/ZW8kBAtb2yRoAKMJtBucSo6cFlYJw5h0g+caqUaa/M0ZS/0
X-Gm-Gg: AZFdTZf2yQlLaqNbSP1dhUcmS914Uovc6dR7Kt8YydQvvqB7UruAQ2aKkft+km/EP4c
	fRkz+I2V3YlCE3l55gTI/aqSBm7ctKssWeJymt6XPGuSHNqHalNhU+6wWeB667IIbWunyWjMmzZ
	o6X/bYflcLAmOiRUn0MsRCFwrqU5Lfnk6hORHEzw52cCgHNqxiDcJZtYlCAnncCmK4HOaKQrsTp
	2n7TR0Ev3MZCX8qF2LKY5lp3xsYvNHIvg30N1gKEWYz890duzhslvDAaq4lIN80u0bZyKIJL59r
	nOc3Qjhh+Hxt0bDwrKcVWAxJt6883GklPzLKZPWu9urH6L2FJmDpokTt3/XRZJvZT3Ra3tUj+zp
	ppGiV7HOQPk6mJn6Scu8WFHvS/W5vBZ64S9IHNDFp84HONfmlpypEyvV0XPWObTSvcXOpDWEFFw
	kUUdAI3S13tSV4WFPKWvuQ4qyUcF2RBVTaRJlu4+c3V3mSeSE7C7IV9HAfIsh6vBebA8IqqSHL
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315524185a.23.1797514554240;
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315517685a.23.1797514553732;
        Thu, 17 Dec 2026 05:35:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:24 +0200
Subject: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1676;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NZLzug1AtdiWzmA+gc6jcl+TbIlN/C7C/+IYeSVHRtI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uurg+zEFE6Pettwgp8FidImxkmnHaP7iogM
 Tf5ZdcyMU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1S/ZCACqPAJOBhLu6gaGCG4owJKbHdb2bbvFmWFJ4PXsFsjyoH2Hbqb5OZupd/hbVPxCRd9udx7
 jLO3Mx2Af8HrmEei93g/24xDCJQvpYyFpCU6ssh/Hn9tSx97nvRD2eN/6813dhoWdEOWAZtO7a6
 /0v/sOneSPKgYlHMxgy4OK4sNuJT2Ro9w/oW3ORDon2vlZpJxNosPI5M08HP3YDTlHFrQIQB5eZ
 oQ2dwXstttjgcfLaEO75+AtUOZYMOnc7ePW4vIHLHN36EBTd6EIgBmtgtt4DT1e9EmGNA0TaiOa
 Is8BUVxae8NX56QYeurJ4OtYHWUHlS1R9h00NU05ujQ7Cutl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e53a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=OD9OQa2TYl_rHOvSf8EA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: iwMs6hmX8JzkIZvBizt9HiYNgc6NhwFP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXziBbrPKoi8fh
 TOLqej/bNtW/1bFZX9eZR4OsXjp1KXXyYbTbTxZqqnemmxZeX6JaK5lteT+tE/Z+Cvz8xCvDXtR
 CWCFzfqCGZegQJCflPvq/33fByQ1RZA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2UjKcnj3/vDQ
 Shts19lXIUsdOUj0gWelfQMw/k3lIWB//OU9FT29LuEWoOoNmS5CPYpRm5PIlyCxSAOcHDprNx6
 0y0TOjMsgA2tlbJ2aIUiIWX9qmTLXWlAzTjBQEzTdtWZx6EDS/fIVN2Lccyo/gCC5brvVl8fw8I
 eOW4n9xm2AEjKOSzupZdySE9/R5V+QDUpCcBruDZGYO2J3c2EafMZARjS+Ytev+FcOaKW7EMhfs
 Q1sXDOpXm8v8Vb+3/l95LhQewrmXk1+evL66YDY66yy4B0D9GlV6UeYJ48I6gKkJ0PZ3xbKnHif
 NJjIa8cdNYevGy4l+7l5x57WrRrV9AU1ngGOGsdNJK9LMBdSKaM/49OdGJblXHUBwbgw2ESMig6
 ac99rLMNaql+gvqGDyOm4vP9OdybxoR9XuN80wgC3X7/OF4z2gLfnCdfcMYlJxZCAfC1howWNjO
 Bfsyqb1HVda/TDgznlQ==
X-Proofpoint-ORIG-GUID: iwMs6hmX8JzkIZvBizt9HiYNgc6NhwFP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
devm_pm_opp_set_clkname(), so the OPP table stays empty and
dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
clock is taken up to 520 MHz for 4K without anything asking for the
corner that rate needs, and every genpd in the chain reports a
performance state of 0.

Consume an operating-points-v2 table in core_get_v1() so the OPP core can
translate the requested core clock rate into a performance state.  With
the MMSS clock controller made a consumer of the CX rail in the device
tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
a performance state requested on the venus device propagates
VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
MMSS at all.

-ENODEV is tolerated so that platforms without an OPP table in the device
tree keep working unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..9e1b10063fbb 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -343,6 +343,10 @@ static int core_get_v1(struct venus_core *core)
 	if (ret)
 		return ret;
 
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV)
+		return ret;
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 

-- 
2.47.3

