Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985107;
	b=IWasfMx/af7Sn0n1hIJNLBntXS4fNUrRrvZiV2BmzuofDu/MUQTJr3BMWyjSUtR6P0dW
	 hv2U3gBUWf4BpX3EWw1CQpnyGnSNZIffzwlF/FoxY4Iqh5/4CZqETN/Vs2Q5LF6uQjJXm
	 JPBAdOPf6hgX5Rafq16DR9Ypv9miGhkwWawvNE52J/9pocSaP3TkNEwPmt7ngQMdEIRHs
	 EaGP9kpJbTcaUflU5NsKRIKMmIfT9BZkXUZweVMaXDhi1hxBoozImzk/7GOX0qsMsnN9G
	 Fhim8TtyPAtcPBE1OJT5fIGFAgFMTo/gPwZOTBsMoCloOExQugbIA8tZ0sO6Vk/H7EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
	b=f4X10ib0jg4zSpjXfATi67dUKgzShU+cRm2uoZbDpG5wCo0y9ip0qQFJZXgXzMd111ud
	 nXXbuwR/RlCLpiuVWsrDkpklhvxpmtRI/HQkO6Zl24PbuekC8RyzPusaQkTpXccjkQhlX
	 Q9JFJOFrmSUZyAjJDBLWd8z4sMuK5QG82gusYOpFOPMXsJY9lRvTXyYvButiPlGuv7okf
	 uZJWPz/EpaLsUx4xJ8r44hUVHwQTtHBJ1seh0Z04FuLjoPJxik3WuNRd5rqjPCbS6VFyf
	 ES6jYnnQucHR/W6bP9w6GO9RX5UBIOABb+jB8Du5zt7KjqwKKgbNgLdKJh/KESgPZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ONV/Co90";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR5esmFc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CC7606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONV/Co90;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR5esmFc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa8a63566556
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=; b=ONV/Co90iRdatPTl
	TGhG1jCngy9PtFgLbV49itcPfL6YXtkwsFR6IgZ5PI4Cjma5tp0JTOMtE6d1jYvU
	s7ORv2fiD55TaFJcYWyoCgDaJGk1a2aSZN90qjyoS4WY7iycelbb/6nWC55LBKfe
	ulONF6Bp79ktZn04fsgG4o3LdXc0HSLPWZZ9YjYOQXxwDkCO/YbqFcwv9ziSuA9r
	1iysA1l1ptX+o6DWqmtGaCANALLcCIpotB/LNSq6n/T6b335kahHp27ZkypTWoPw
	EHwMeYCRU/4J2tdqiiyjLewK7TI0tNFp4NfeP75825xsXoUd28jEjJIOi3nz5qQo
	mwf6Tw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1s36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-954738da39bso217740985a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985105; x=1798589905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=XR5esmFcOOKTHMXG8sn3z3hGekX/doT8bbRCPqUoFULB5ErHjM3uScElKpJOXmVGFk
         hjSv2V334f16mtvRoe9h7PE8CVDUKSwqi9QshKozPz0um597f2RpH52jbtx+Rq3ThNjF
         4W4fpNOPN2LQPMXdSOiNKcbsqGn9aekl5bXyAcuDm6KflDnjBHcb+LRlDwMM3y91AZC2
         J5qC5SIn8oISIbsj9bmj79wSLIbZB6RfdIkK3EJ1lXwNstK0L8U5x2Zowli9hKZ0LVju
         CaO6XbwYoSo+cH+teIjvjsdIy9AllSsCO2zssHqjNq0a05r/OzGAHuxGwMNvUSktEOo+
         WpsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985105; x=1798589905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=YF7GqPihOiKHUeQbnEEJtdhaCmKCqKxB5xqxZe4XnUEmRjw6cdVlyg+CC8if2C6unZ
         wX+9+FV62NAS31nNmZJRnjscaiha1ql5ThJruOKRHKHBR1mXr3RpGyI+zAbjYBY7quTY
         q/Uk1sjoG7LIo2RfgKcucf6vg3N0ivF8pIlNHpr3KjTyGdez5O269IqSQ9jbQLnho6zL
         DoW+xKv3tQ6MFzrmATK8ufcR1pz5bHaYiBjxtjQx8zj56DjyOIMqFNhLBYTR//aGcIsK
         BT59OrNjQcdZ+X+Jya0ojAWTY5CkMVjlFbnHF1SX69+J0CSgVGNPGlFbEQTgnWIVli43
         J41Q==
X-Forwarded-Encrypted: i=1; AL+hErHH75iCpF1Kc7Ww8hgv7smya/P/OVu7WPWTN6ZHh6NBKJ/sCA60OqssQNdslo2bDYy3TZZmrZZoLQZo@vger.kernel.org
X-Gm-Message-State: AB4q+uG5drS/KfVbYtTmpepdlMHaS/Xb0bHrKMYllHAyqoPnh6iPHMRY
	EzskefiuLogb86jPboJlSDGi0nXE8dZqpIhEXv8fvDZp8F1gB74YNlPLAxAVx17Tt3+BpLPF+O0
	yA8qw8XXVfYxunO5phFbdUxfNZcpYctXql0nW08NctLJtJ3wyvSxRB9CDWX3GMrcP
X-Gm-Gg: AZFdTZcjoODEIgkuuKnhxwH3i6+pjb2E7xsZRsbY/4tsM5jqG1eJz/foLPdzfzff4pA
	e06gfKAsmwThXCLtZFR63602MOx+EiUMxLGIaJk+d5s6hix3c+nFL1dxpbF9PCy36jL/s+WQ1pU
	P1guxPOaEVxVEcVp1VDyCRVHRHcmU7KzytUZPiU+gITg0DJvvB04KIyll8B9y90V4bERtVACyUm
	yRZtei/4L6yZIgOzGfYPDdDcGFvu3a4BqC6GGBIBfb5o6vyRASMdG2uJxd9mtaf5arwMavucHBl
	gX/1hZlA5VhHwrOfCkAHcigdJF+yA1h2vw/Pxc4qVe4bGSIMoxKYYNCMSAONzm/8lPdmSJJKRiA
	U2IaWSmSxP9dDuOjmjRV2Xc+yQ/CsygCHjbE5nsO95RyjTwbafRd8TcbqEL8PyRW1Ji7lavICGC
	XJ4SMA2+Ir0CIpShX7ISFN4DBrsgVXZKAsuFNZ0GM00+KIwL60Qdhm3RKumxZtIGhkbPJYMsJ0
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516817785a.83.1797985105370;
        Tue, 22 Dec 2026 16:18:25 -0800 (PST)
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516813985a.83.1797985104981;
        Tue, 22 Dec 2026 16:18:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:12 +0200
Subject: [PATCH v3 18/19] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GqwDD/KS3JisOJyGf0Y19YuwHEK2IFbdjSXxXpx407g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MNsL/p8NXQ+83ltNWNEucjt15Unu2YvM9t3cvYbza
 /Mi9i33OhmNWRgYuRhkxRRZfApapsZsSg77sGNqPcwgViaQKQxcnAIwEbkz7P8L+eKYDCX9cvJa
 ZGIeJRjxLVhw7djSUrEeb6uSIw2ODkdWe35pdpUt9rv0VubTuQ/fI0SOr3Q6oj+PbYm0Gpczl4T
 XfykGJ8HXh34ylkvdcZnmyT5XqJ6/ILt/U7Tj8xnnHx6ZUHVUwNXsDXdU1dbFGc3K0RLqz8Iu6f
 Gv7Zr7kKOO3X1/fo6ztGp0SSrPpFkbCuZIHNXcKWm0ef3Jw5FCeaaFmh7ZzzoUa+oeK4XUiFkc2
 PLFpEJ8nu7bDsVj829qajWxbasX1nwuf1f3XFaKXnXVWllH7QMCql8Z9Jhv7VXpZEzTbXgV/u0T
 7zozx1/Jjy/0RF5U3WI02SBViH3T599Widv5UzwaOH4CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b1352 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=5sZhapnqkJNf6wfi_7gA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: gj--EHN7wkUTmt2-x62jcaGdVb4onDCh
X-Proofpoint-ORIG-GUID: gj--EHN7wkUTmt2-x62jcaGdVb4onDCh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7MWwgVYaWsNC
 /HcBJRL4Acu/zobhPyPrDmqQWreYpmXtRF7lu/hIDTZSjJ2OQdCsAjs4oawmwrnn3aPrKzs1NIT
 NqqJ9qEHSCqjcACxi0JjAaMVvcuWpKY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5WMY0YUWp5tN
 oboqgm0laCQswU7GdwUrRWlb3NMuiKEjEagF3CHv/dcIC7V0RxJ4nxcgcjLqIZUBMS+tBNpdw6V
 DlYR6W7/l9uO8IvtY4eqdW+RmPTXGlroIb9XNXUO6zFL2jKsPsw7odwlrHS+3hGl3WvekuPhOK6
 ERvkwHqkvb9SeRZt7ZlPMvMTl73g6fpSMq9rtsd0bnyPGlOgyj1NOBygO53BCoHN4WTlBhVu2/7
 Qn26pIVbW4c36iBXmyx7LB2jvlraCI3rkqgtnvUk4V6qRQ0OVNEBUUItWaV21HZDIuqTIjfwe1A
 HVMfo4lf/N6Jep+kcfREyDMPsDzCxcA/4qBr/gLkbCFK2LqhmvXxcro3XimdQ77hEL+or+XO4qV
 7zjgyyfiZnKzzCcdQimksstPUrLb9p2CnXdrGwWW8GaeSZHmFtmMbZY0hQY9mac+CggJKXu+hQp
 uTmDAFG5qOYZm7XDWIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. Clear the
hardware control and software override bits on the way, as gdsc_init()
does, and leave GX on if OXILICX fails to collapse, as genpd refuses to
add a powered-on subdomain to a powered-off parent. MSM8226 has no GX
GDSC and is left alone.

The firmware also leaves memory and periphery retention forced on in the
GX core clock (0x4028 reads 0x80006ff0), so the memories keep their
contents over this collapse. That does not matter here, the GPU
initialises after it, and gdsc_init() clears the retention bits right
after, as GX is then off.

Fixes: 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until sync_state")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..8dc2d5ab7564 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,28 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_OVERRIDE	BIT(2)
+#define GDSC_HW_CONTROL		BIT(1)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static int mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				      struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr,
+			   GDSC_SW_OVERRIDE | GDSC_HW_CONTROL | GDSC_SW_COLLAPSE,
+			   GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+
+	return ret;
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2785,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		if (!mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc))
+			mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3

