Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216094;
	b=04lKTENFzo96U++oxilq55jkEuD9vQguFDrAlo/e3uZAEXKtRDVjRhWFcch0fuyPvG/k
	 YXKFLQENpxl9OBJ5+zm4lo6KG3ZcZwifP+vgEp7lwk1nEy/muUSd0aex8JMigQWtTKKhT
	 firdDPUGoc+uk60V3fMw44cysk+sLX9A3NR4zot8whS7IZglAUs01XTtTaO1IL9RLrnKh
	 GU0no1pwWWubW/8L2b1TFXOnreAvXsUjuN1j4MWP7txmEUjH9Zzw7cs6pL/KOIJvfAVgG
	 rrgeFDLC65qi1Hv5kFjTncDevHISJqZBCtSGLM6IRKw0Pm8Vaaf/0MFpRwoyHEsXZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
	b=phPFF7qfZO07UCjwSVLGaddRZcNpbX/OiViQwGw/UgytG51KIOdAhBcVyHcZLKhoE5uO
	 ByavSt1Ax9c00uTArNPrjdgqpxJSF2I2ZNuoReZcUsH59ucHwV4PY7/GCO4IV7jXo7Fwd
	 hX+5RCzPUuYPDzdUm6/iesB4JkcucTJWJV5BZja7G856bjzmsGAYQBoZhURB1tE9QzURh
	 GRN18SvpW97arvUPbRLyBJosh18OQcGFT+F9ju7NyzfQWAhbWjAqX6DE+Q8+Q1O8usoC/
	 2ENcIMGv3PxjqxQrMMtjbJ7RBjPF/pDztL1vrcCIO3Nf8SMefoyFe+Io56jtSJ/7aVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKSoBxEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRaTfh5Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D4F606A321
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D4F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKSoBxEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRaTfh5Q
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1KEp776942
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=; b=TKSoBxEaTczn5CdR
	9SfkcgXfYQxnNuc4Qk5blW/dR7cAIH0Ul9fM5K7UUekzoIHgwRGC4JbC5XhcZlB+
	V5bVb0MSoyRHQ4Vplq+nEpEjI7KQUXl+TJKg6JvuZXSvVYWEQOe8l4qb7IcqGsTB
	q2AOfcNZnhBfDaklZtGSULE0zlJ0eQIUCm9rsIIJ6XkETQqI+/8AdOfCbagyGS8e
	FaAV2VaM8XVWBylk3YA6K3qg/lKUO4Enh8jMAvu7ljDjcDxWhT89ThFpl178PMI6
	nnxZ35ZRmrruHEaeOBZ7TKKgpXB6XQD+6SksjvKsHFHucfR7apB+qujOMYOpChJ7
	2PNSdA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v94nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:12 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d06971444so3266157eec.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216092; x=1798820892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
        b=QRaTfh5Qtgorcxgm+jmSyPJ0JpDR7Gd+pMfkQDCOVUSGzvane6WJrmpaBopi45q31N
         NC3I0XBOWOuA/0Nn6RMlWmrcr/+2Tj+iHnxDc1DOxgsKOTmVR9mSTZLRxBkdVk/w8ifQ
         UTcVWQxqR9IhB+rfERdSBe0uzNKcmawZC1hRTNdY/zrgTAgrqC5JROFC6uuehYD5JrxM
         r9ain5e/7t1F+uowU6uKIFnuqjhjSzFLDMb1Fqs4M6OMT08HxgxfnlPdvYU06A9koamy
         qDKTr/poYX+h0eTBFdUTJe6yJLlqGnMy8VrHC/etqtWhUq+6Hu3Tg9pWTK48/g26/C9Z
         6l9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216092; x=1798820892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
        b=VywgWu666fQxUE+GlB5/HcUJBYhB049hn+MZTEYLA/3cyi2TVQTPa8jMvZpU6o/ndn
         FTNR13X0OxC3Rk7GVSpCvqp6ZN+Q+G+PA5TUJIM76VwajngOtwXxNE5e9VMDoNmb/pyw
         WwYTokJUbwTTkcii0AhQqZFavMxcMmqaWpAK65O1sE5uLyofX4V2hy/BeDrBB9yZbOwk
         MwtQBq0oiTiHiKjZnUkV7wiDnx3iwKMR+EgzqtGClrzQFm5dUs33txe5pwp9cTyTyjYJ
         fy7Au9MisJEEebLs+z94hPF0XZs3yytJaSwiRUmqtPMM9KaI1xfTcFnL4zpUmGlsECEn
         zRiA==
X-Forwarded-Encrypted: i=1; AL+hErEjuHnzUJT80xHqR+aPyG9WTyKE+9Q4cOZvUbAxujmjGhCX5wntdNW7JB34aTlxrp3KLFDRknZw3a79@vger.kernel.org
X-Gm-Message-State: AB4q+uGln6VoZJh1VFZ1J4mLUFH71uhXex6dPhEMrAUarBvovwI3RggH
	L2GpPlh8+Oub/CfWqU4fSVoNrhO5HtlyOxCenuDEDtfTSz1rTbVBkAzZW6k1yO48MP0Hh5fqhoF
	LNdGBfkwRTdi1IWKfjcua4jtOg6U4JqfRmifkG9V3e0Igoy9GayIdDVU62dhtqdIY
X-Gm-Gg: AZFdTZemvrJNpN2qCjvo7kAshkjTJ52ROGTgKvFUdi4neNSYNINVSX69UWuq0YOl+cS
	kQ82WOvQrcUghgYzL3G6+lTsw9exArIhUFcZY15jKYM9rq64LG714sjkU8+fKMbow7KkbBhIpuu
	1ICsXZwk5CNKq659IBqw39rrcRiPDCFQbjZV+brlNjtbeaMFUAdB1QbPR8/7v4lVksjkXeK+QXY
	C/bdUVehON0NgwmIFveXCDgmbeITnN5/m4aoH8RREWuXieYSeDwClw1eGTRn7QsJxKMjjDimxwU
	TfswFVerLSVaHyEKW5HiVLeHXiN4sbNgqWy9q+CTiXB2ivVVT7vCxcc9c1q/KGpk14ISno/p335
	7i+F6J5EYvshL5e2kPOIBJGPbThxAK0UBpDexnD4/tOvYSa1n0cm30AzEWWCzHmw15fZOQYgoN7
	8JOjHmFlxIJQtOVZk=
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr21310551eec.8.1798216091614;
        Fri, 25 Dec 2026 08:28:11 -0800 (PST)
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr21310510eec.8.1798216091026;
        Fri, 25 Dec 2026 08:28:11 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:10 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:38 +0530
Subject: [PATCH v2 02/11] dt-bindings: clock: qcom,sm8550-dispcc: Add
 display CESTA support on SM8750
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX9ePtbFKu0nfx
 uX970zmyqnm8ARxmbnBTCq1lqbKNyseSoEOHUTAJ6lqIxXZr2UJrQ5eMMG9WKdEZ3pUUrIelJBN
 /pKxtXkIVdYLHuKpDwVsWAwnGW0vR64=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX1ayDTZZc93es
 4auZM9C4dB0haIREfJIngfQsyyjhX8zAkyxyysu2LOH8ALL8tREcSDRi+5GByDt5wlvBY453BbZ
 EdQNxY0hBCmlOW9bZpfMGA8YdFyo/w8OLyQ2XBNbTgu0JgRUiOswKQqse2y+BXUwYzQaV2OTuKH
 Y1aRtCPEaP8+mJfg/qB4gNQ38dnSLF+y6FiWMWCV2FCOlz2FuDxkx7U0FpKfY0+upvsDdb1AngY
 VIeWw+1RkbIdGTPPHErdUaElaTcyVwkleWGSWJ7oW9dCxJXfNESOpvxCZAr6t9K+2IsDlARkHDV
 c3Fsjcn1HGTwRDBT8YNjuPUMQav60SPUWo0oHrjAgNBEwjMITutk0vaWSUWQxd9cY97mbUXsD+X
 9b/AX+mkljqTFouMjL10Bph81J4+VhKgVapog/1y5xzcQK09ZPU85btnZNSrEWPPZHcVclncDNn
 31IaAx/vPsFo3LUjqGA==
X-Proofpoint-GUID: EwegzF3hs5vQxexcD2vPnzbpYew2HYWN
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2e999c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Bd7kHppF4c2EC3bXB3MA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: EwegzF3hs5vQxexcD2vPnzbpYew2HYWN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, a subset of DISPCC clocks is controlled by the display CESTA
(Client State Aggregator) hardware. These clocks can be scaled to the
desired frequency by sending votes to the display CRM(CESTA Resource
manager) instead of programming DISPCC registers directly. Add bindings
to allow the DISPCC node to reference the display CRM node for sending
votes to CESTA hardware.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sm8550-dispcc.yaml         | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..ce77dc946cf37a14030c899aef66bf34f0384cc8 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -63,6 +63,12 @@ properties:
       A phandle to an OPP node describing required MMCX performance point.
     maxItems: 1
 
+  qcom,crm:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the display CRM (CESTA Resource Manager) node, used to communicate
+      with the display CESTA (Client State Aggregator) hardware.
+
 required:
   - compatible
   - clocks
@@ -103,4 +109,39 @@ examples:
       power-domains = <&rpmhpd RPMHPD_MMCX>;
       required-opps = <&rpmhpd_opp_low_svs>;
     };
+
+  - |
+    // Display clock controller node that controls some clocks
+    // using display CESTA(Client state Aggregator) hardware
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    clock-controller@af00000 {
+      compatible = "qcom,sm8750-dispcc";
+      reg = <0x0af00000 0x20000>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&rpmhcc RPMH_CXO_CLK_A>,
+               <&gcc GCC_DISP_AHB_CLK>,
+               <&sleep_clk>,
+               <&dsi0_phy 0>,
+               <&dsi0_phy 1>,
+               <&dsi1_phy 0>,
+               <&dsi1_phy 1>,
+               <&dp0_phy 0>,
+               <&dp0_phy 1>,
+               <&dp1_phy 0>,
+               <&dp1_phy 1>,
+               <&dp2_phy 0>,
+               <&dp2_phy 1>,
+               <&dp3_phy 0>,
+               <&dp3_phy 1>;
+      power-domains = <&rpmhpd RPMHPD_MMCX>;
+      required-opps = <&rpmhpd_opp_low_svs>;
+
+      qcom,crm = <&disp_crm>;
+
+      #clock-cells = <1>;
+      #power-domain-cells = <1>;
+      #reset-cells = <1>;
+    };
 ...

-- 
2.56.1

