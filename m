Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985094;
	b=x1b7rVXi+3xxYYD1WmQsTKBft3jAu6JaxHXkH58TsWeGpN0RAlpXaYohz/i3mQZrvZ7b
	 kKKWW7WEzH92lSW7DX7nzvpiR567NbizlRv/TtSrKzQi84In00RdT8Fd/l7pjqFz1bROW
	 zTIfAbCpZP/1UKxMEmb9VDqmvOsZlPEoHZBBGz4hbRZE4S0FzNLrWTPY+q5HxcnstUesF
	 vUMQNfcLQ1lQr9bhc7aMAEU8C6r57ft9CzZ+uJJ1BSxcVfz1fyU6wjM9RhUJqqbM8rBrE
	 Bre4NjU5v5NeYzuc4/Q0hJBSnEgrAzfFFmbKQkY7MkbcdoXIPFvR8nOG5Go2Z6ZOeag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
	b=FsQoFcDQMl337QtUfRhi/KNGQ+qDjBsaP+dNw4DTOZvVdo0amR3udRCjs4T5vAfQlYTh
	 LdwwaTmvHtCDLo8k2Zco030RYKp0Oh5yAbm7uWil1LOMHfdGGs8LYHCR8T7Wai4pw9DHx
	 1ZWtB2Zao//vPSTjdTjLnt14XZ73kTqfRWD/cYNEuH/7o/BRxPL/XsO4jOLzUo8NudonW
	 A1FMyygxgzuAw9YuGc5kd8ub48yk/5XKeu+0mTPu79xip6Q2Kl9NB8Z5+mbB1iZAHKnzk
	 IKI71PoUgO/pMYLepGoK/K0/EQpyq6EARowD5ubtMtgqZYHHWUnICX8wB96GODFNxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atTj0r3y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5336F606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5336F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atTj0r3y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZvRC3512997
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=; b=RobAygSb8DzljPGH
	s9FT8FWq0A0jodd2+M+xw/vARTysKXRrwpY3c877SuWdj22CCj6b8eaM9shCGWPF
	SDDh3FDsEFoGunxAglep6CgilUNdJY+59/vOg8yczCE1L2DkMnAIfxcjpKCjgukt
	5sGTiFuEQzHbVd4Ch3lsoeGJfavn7foCkLihXPgLFz6NYtcxopBC4ic5NXHe75gD
	hdkI2hLMns/8WjHT6GLv7iEimJq4rngla0NlORLk4/kNEPbEGRN34MzMehlHzXPt
	wXovhA0Bg8cVk5EJ6L80z+mVpcZhfUGSlcgHZq4beM/LnvxE0BKKGRjrTMlT5CQw
	MnUXKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30af1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so249317485a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985091; x=1798589891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=atTj0r3ygkFSgvBzt1BybbBlvRH/IhiLEc3fFn1BfiR40xlGOM7XF55526AjNVTulv
         e6fPTii7OFU49y8K+EsoXGrm5pMw2qMAyHneqWorYOf7QtvDgDvLBOVTiqZGBGpKWSD1
         jqd5QeeLnQrbzthPQpFcJ/WJPmmIbC85BUhxSSk7NAqDtkWmBS6hK76QoqfpbIp4gRTk
         6m7W1M3drgpTS+scADwuQ4CXYzVLySaZP5DzbLK4WAUM7LIRw2oNwQi697UI5H4QMCgr
         iq4uTuHD5jKEjU0BzwA2a+nGh75wzDfE3MF44R1iKFzAhGgS4SoxaL8iKjb2oZUjd5mD
         R/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985091; x=1798589891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=2fqMD3kt4t/0jev81oMa5u+WmZui3w7KSc+MPVfvWTFI2BSyO93i5rOSdBtHZqKPMh
         ceU071tKPUxp39NjelP3P2iSH39O49f7G10jtDFwjw6/a908r9Robk/JbAsRxvFdREua
         fTz+mqfEP5O5zKWT6F/dKPjLYJUrZ+hKT9IhR5B2kpfIJ9K8wQ8FzUV5GzHObNVGDC93
         x2xifoV3gP259MaB/UGdncNc5J6F8lmAhPkHsYATbyRVMdf5o9rGB0X8yGWdDIrAnX3m
         ZZ3lTwYAbDp5yJCOIs7twuDIk53y1z/RVO1zJOCEMwRIj6iOjE7yEZYUwpNymdGdW38t
         vhRA==
X-Forwarded-Encrypted: i=1; AL+hErEMOHnkcZ5YdcLSbw/vWyzl7oubBOw/0g/LO15bP7U23NYw5vcoAkRHpcG0keUXRBNnUBnOGXvzxvRd@vger.kernel.org
X-Gm-Message-State: AB4q+uG7OBRy4hE0GcXPCY+w0MW75E/VEGLbS0bDKSrPs7w5uKZE1YH1
	io7AdqB2AIKC0nVTDNczBuO+mytlOLRv8pn85vmTmiH7vUcPA2s+GTMffLX95M/mpYijij8D2U9
	v2bHlCYuMx06wHGn5y34rw+NKb3ZttK7qz41dlcHBkexhVPGRcptkyfLmvZmIVgYT
X-Gm-Gg: AZFdTZeaBJoAwBrlQRSkG72nMc6yVgtTLMyl0LlPwAGcXIqzHKwmUzOKAAvVGgroV0w
	5KRb5j2YHIiTgZ9tpQpN5RXpb4ZIa1DI6KaAcLT9juruBV1I6F4QwWVCV2KVLOPII1uFae7hQXT
	IOVQ2bmgdQObqpYn3/br7+xbOQOieEiY/rreEkdW0KhblnrVzgUVC/4P8xH5kWyIHWrQUz2ye9O
	4wXAaSjvj8rpskOrUNFlR8G8UYZCZgQ7PgDS+z0+kPb27Ui3YcLZtIvQkyBKIJ0Gt+DpzyzQ012
	0Y+yKX/khy+J94MApUevqDZG7Sm+4SVtHJ8N6QRA0Y+ahLQrAhv6s1eDlQtrQqcAIyoYAa1Ne3o
	5AhMj5a0IKKaXSyMxOeohDfNNIvGjmQ5neB5TcI+vabISHruYwMzSaVO8vAE99kEkQIuxiL5Uql
	JgwnZkfYRySJ1q310Tnd6/1Rdfs12B3wyjScAI3llET0J/gH75n1S3KUEuXGQfzU+Q+EA61agp
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716922985a.63.1797985090597;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716918085a.63.1797985090064;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:08 +0200
Subject: [PATCH v3 14/19] iommu/qcom: allow faulting transactions to
 terminate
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-14-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2254;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZjgsZMLFfAJ4pgfwF44SfuM1k/7Apfvf1OCPCljgMPg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMEdMLQsKBDLYVdImz3kDphHinJD9OdFEWAC
 ca7GVMx5KiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBAAKCRCLPIo+Aiko
 1ZSgB/94zVNJB/iIoSKWQh1rAsGPg8YEofJnERmIxD6d/anKs+hsQh+LYU4OstQielBN3MLwG3b
 /Jhq10GiwUl5wnZ6h9KLXeUkNBYFHT7TvnHZZ6jLPaoCKJEZLB7FikUlDxMLc/984KpCdDJQbwv
 prQ/wqv3DJHYHVrebp08oSbMxJotPgItFraQCJ8bJHxNwhBMRVYu3brwYoEhoksfYfnertJSLrF
 Z+1K9/HKrQHRP2WaGJML3UFcwQWPiVh4QUkiee7pdMm3ax2oAeYfv6mLQB2zmbi5UhFFKn5iPJq
 GFjprr4l+5LOjjvTax11/S2hupaI759z9I881dtoYv4CSnE6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: hOXrmtpK0juOYIpcYpojZU2Fq5LUT-mR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1FGwXQ3/IVzM
 IYMbucjm7czL9sFFhK04XA042pfkAS9TdF2AdTHHs1NPcwoA0QGwpu5DiETglQB8JqG/2hgB8dy
 Z4scu/lPnwmhUkXSmJs7bavUEWJnSSc=
X-Proofpoint-GUID: hOXrmtpK0juOYIpcYpojZU2Fq5LUT-mR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX13pBUrwb2zzh
 aoNA/5z81DP2QyUVndDnzYTQzHkZK0AKqs9pDAG4kKpc5aaz96ZrZnXPYs2QAW5E0LAgyp6qWAd
 KBsJx3EvfMc0P3jNBxQyIVHxyHNA5DGZL49OWkoWD00hL4UNstskHWgkufXcFnSTIMNJ5rXaA2U
 FXy9kJcI8jp8Rtt8qjlnNE/7H/BYw4fMX2yb3xYly5eKizXma2d77pja4FBShOLlak9l1S/DsTX
 d0tnPbZFKORx39ZrWTKiitKPpJP+mDYnBxnHyZFPOyfgWUIvXnL+N1gUhO+PhtIXoI3AFbO81Kf
 8VniatLAPnBCdUbQVMJIQSFSdldzwONVCLVLXdCiTa6nem04yMZ1QlCVvTzERvA0tUlY4Vcs5Az
 n8+OgcL/yoBZ4TprDgjPBvDsTwgo4bjNZ6i6n44BetJjsR+17YlVEKeFH5jpb7V8XgDQfuoThMt
 8OwWIT98l5Dx3joLZyQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b1343 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Context banks are programmed with SCTLR.CFCFG, which selects the stall
model: rather than terminating, a faulting transaction is held pending a
write to CB_RESUME. Held transactions stop the micro-MMU draining, and
anything that waits for the front-end to quiesce - the halt handshake, and
TLBSYNC - waits on exactly that.

Not every instance wants the stall model, and some cannot tolerate it.
Add a per-instance no_stall flag that clears CFCFG so faults terminate
instead. CFRE and CFIE are untouched, so faults are still reported
through the existing interrupt handler; only the stall goes away.
Writing CB_RESUME without a stalled transaction is not allowed, so make
the handler write it only if FSR.SS reports one.

No instance sets the flag yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index af4159ff0d99..011d9ce408aa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,8 @@ struct qcom_iommu_cfg {
 	bool				 ctx_restore;
 	/* the micro-MMU must be halted while its registers are programmed */
 	bool				 halt;
+	/* faulting transactions must terminate rather than stall */
+	bool				 no_stall;
 };
 
 struct qcom_iommu_dev {
@@ -252,7 +254,8 @@ static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	return IRQ_HANDLED;
 }
@@ -447,6 +450,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

