Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380793;
	b=ARW8p/Neme+3JUIyiq7YyZnBHNyMxPNyAVE2n1F0L6hM1WjzkNYv4kimGpZ9WFK01GkK
	 w/i3wcTSxL1yi+nFj/QfPR45JBGvLc/6ju+oDvD8hv+EA4ZTm8vVCOrPW9LWtb0xNxC6t
	 IZ7AAavAWxcNGdXKgMZ9IE9y3Wk4wXDNhSFAFk8gxG0B3iyEIYtZCZoCF37QCb+KjEmrk
	 CNuwPAHbdTQIYvTukWbmYZqDTGQ2tF1MFenTZsSRZqNdC9pCDj1Z6W+5DWNVTBAKW/A2F
	 WgzLLIKd3QTgNfp7aacueTS+1AGP3VHwWaqL3t9ooSBtzDzDxHKcmUpcoWTdQITT4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
	b=ZFeRxy3YiHFOHFfSqrcvMJcYuEaTTWw9aecXA0EInheDWhNfHlAls1Iqv4cyA/UlsJcY
	 iMbXsb+pTGtt+ggq/IQEnzV4gbBJSzQHOXOuaiEYRXSDmcGNgv544SsUYfg9uw++A9qGr
	 oa1kZ3QZaZZizNtmk+X40pXVf35zq/ux0fJEiagzFcxtnlh8b4PEl3VD4yJE5r9Hw6sP0
	 j9qjuoRaz1myiUfLglFRtfERisjBo6GjY5Po2i8HE4A6BqlL5UtInUHBDUN8+6b57G6eX
	 nOHv6/6qOpR0qZpAH0u0EG84JecHI1vForuyDA1EpPxxu9JVmCwj2u959NdgkG4b/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdN8xDCt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZsP8Pgt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71F4606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdN8xDCt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZsP8Pgt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGhjP1982971
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=; b=IdN8xDCtsUZuRODl
	Yr6Mh/Xug9z5Yjzg0V47ONFO/k2oGM94/3ATqqaJDsn6c2yHXxKB2R9XyufVFuKx
	Gjso08kGzr9/BpbdD2+F81tzdlu3UZv8jpCqiz0EEsuxLfaTb5Iz/fdhHWuP7NFL
	PpJFskMsX8/vtdcDNj8+AJVsRt3P6gWc0EAmoNtgZuxN7+7w6+aiUD7CrFX88+LM
	iBMYMh4bxCIJubu9yfBTBTEiJ3g2Sv1HwfpkO8WlwpJSp/FQmQ6v058bzUzNJy3Z
	8y5rYLdwMCwh++szeSC7hmpzMKVGuxml8S0KUM7lYJatIsdpaCoWnf5mTnsjgsL5
	uDZCpg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602a8d7ca4so23566961cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380791; x=1797985591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
        b=fZsP8PgtiBMmaXWacv2a/hY3YeQRAO/a/IXwDsjFtBHq8TqN7fME/RycnUEdC0ku1g
         AnbjKEP7tZrjh5TF3AtJRwGUvvba7WRm/MJteSBQaSnyODVyIrzM7FYSOSrHJVNS38Vh
         wMOe61Aelqfn2cqxobd3OYbJCGfgmsAgyJB2p00DYKAi5o1eHAcps61sSFP8BZGM8W7+
         N7qgNdLf6Bu1tkMbsNMr7j2p9Bgn5PKWdIcpBbcfUJXWJW7SfV7fbcgGdz1H/FKPPXjw
         mv5uI4V5umT7x78rkcXtO8zfAbmMbWFQdIqaKHLRFwzf8tOr240afGoMyM8CJteypkE6
         0A5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380791; x=1797985591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
        b=D/de3b5YdwyEfPmUL3QgQM7ydzmQBG+sS8oE2hqH44c1GlLO4VNiJNDUPTkFueIGL/
         /zqIiTIVkHzC/EJ1l7Jczq/4QotqTasZCR2a3uKKAWkPrlkhqUfup8Rc+35sk1sFt2hO
         DKHGh4cxSSKvqMDtpCk5RZCBc8z1rsMXqjJeip8Er+6RN/zYIOEYWBxhxpoUL0EEZFo1
         FRgmwP+XmcV2BgSf6BWgOVrlh+4VMNZJLNuAuKxCb8MA52c1oAdaPYK5x3QpvFxrkLCP
         20det1rg46wjuYvkMUyq5JHa0lIqa3rH8OuM72zuz866kWs/8tYBi/ppNsZwcuZO3KXp
         0BaA==
X-Forwarded-Encrypted: i=1; AL+hErHeSLOGND4/MvXoOnbKoi0tPaP6fpMnL+BDE3ppvhJMkef6ekMTmqf+RTxq/F+MN/c8ZkI8lThzFAej@vger.kernel.org
X-Gm-Message-State: AB4q+uFdWFXNRoQ81LiqO8ehiTdRj8au82DJTLUgIq0bQvMe6b76a5Fq
	oIinku4GWRu6Gnzj4Jfvr5Ip5LVeNA8Ofz2xDYjZmLA38MjWAIiwXVi+zNLMZeWIIokmvHeDrLY
	RWLgYl8YsKHcVSzSiJLZbwbeKYTqN3N1Stnlq8pKpqCz3/OK6Sz2/khpghAOb87yF
X-Gm-Gg: AZFdTZcKrGqknmfAnkXLhfs1GAHQsn9Wf3s16MZEmh/UQKrK49pqrgjFAHw9UoD0bLQ
	0IfDryPGfM+wna6kefXl5pQvNgbS7n5MbMFt9qEHugqbDhn0KN8N7Ma7Wipr1Jm3+KnKLqOlAZN
	lbfPJom+TI8JoSxQ0AFYeOaNgO5nhGQupjLkh1zr5cjKndGg0T6VI18mMk8sbFxGipygLDMZr6n
	zq/aqgyAMnIH9r8z47Iwl53eFlVfE1/7IsUiLU9JRP9S0rGag70UK3IvmXreqerBiew7JRdbYA7
	BxnXZBcQ9pAIkX8JMpgBgLr010RSTcgw/YD/YQft8UNZbZAkO3ftxlRC5fF48aFID16CDI8o5I8
	WYdinDNHlUjpVarUnctM1RRi07XqFTqJ7JHx/pPgL+DV6z30HaF01jn8PkgjoLlsH/rAkDLXTUG
	f/kTX7v5XWkxjK0uqSWvAHHWuqdNeN4BAcRC4bOfCAzFoM5532IdDaZNFTAywaZA7mfVYW+IOH
X-Received: by 2002:a05:622a:5d1:b0:55d:3682:d238 with SMTP id d75a77b69052e-5603fe01a1emr7353141cf.16.1797380791131;
        Tue, 15 Dec 2026 16:26:31 -0800 (PST)
X-Received: by 2002:a05:622a:5d1:b0:55d:3682:d238 with SMTP id d75a77b69052e-5603fe01a1emr7352601cf.16.1797380790705;
        Tue, 15 Dec 2026 16:26:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:11 +0200
Subject: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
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
Message-Id: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1613;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IjpANmTie0Ukm6uvP6M+wKNryzMBpS2XIqZv514/CY8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqmm1uiwNtIF2K1TmCTyXAy7KrwnNMaKgFx7
 VojvH+dwBGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapgAKCRCLPIo+Aiko
 1ZDBB/4p2sDHJ4M5xTIlD6b6+CcZxvsyboaGL4PwIQhcPJTKvb24tEIIEX/Kiro0XtpQALpeBJP
 JahrMcTROPV09DAilLLiVwq+G5XuSOPweUfEAeFdyATGO0gQ6gZWWM1ocd755nMUOZ/fyDWRIbB
 J4sQ8gbOSgI5Yt1/Jmp9z3VPJu61ZbPQi8p4vXt/FoU9Q2XjsEk6WbbyPybb8zMhyYJYUztEAys
 V46C0EO7tG7fy+P2l0hlW1tryTD2ZOMu+z5yLHlUoD+djK3gyd/9IrQyPDH9/KwD9+8FZmgioAY
 8CjwH/utNDlN45uD1ZAwyVwRFggwr2FS9pCUqz1gPk52BF5k
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXyROU10oC5cFg
 3lCVu1GjD5jpXkF81253/elqR31246BxWOkc7HLncOxWTSVleg6m/v6O1C2pbvpnFZSYm9zbEzx
 7eWoBeHKVNdbXegTYdWYzKK68YtivimTFljDveN7twTZFlBwwBUeyk5ugiMtj2CcyRbbazQjZ6Z
 5IdDQcvN3z247Fs8l+504rZfI1OZaUlCveO9Qy66HYZjVs2XBElW1XJMc/gobo1Sefj7Hwe0tg9
 qt/qBZtIL0TqJ/a7j0mbl7gf0/8BpJ332B7WHj5SMjZAszT+5Ri7nyLJj9OJKa3k6STU/oNqMAQ
 FtTgL7fkaMtJJEBRv5R+jUCfvkOs0Xf1L0Agpbptd2GQSDlKfCmXdjoFkBDIM4aBmRaHJKPmxZ8
 kZof1V8EbIRlB1DAIPzbDthWCIHpbZCgPrZBGjRZhANjo54tWEXM9+pA005Dhv87vy2R6aw9GjQ
 FEjxNOJSsy0Oby0/0Zg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dab8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=LEMT2X68svS8ouk4hoEA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7ZMIIElKGx+H
 TZ14xaNJQnFwvG04PnkumpI/XQDAifaFbHvBqyJYk/pXLQYPwTDdYRhjIhl3WB0cId0XhoOAQoy
 HKwsXAzy40qGO83BCvP9Cvffd+BaMww=
X-Proofpoint-ORIG-GUID: F7r-P3bd8DSds2uWHb-qvj7CbIzPgxfB
X-Proofpoint-GUID: F7r-P3bd8DSds2uWHb-qvj7CbIzPgxfB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 SS PHY has its own block reset in the GCC
(GCC_USB3_PHY_BCR) and is powered from the 1.8 V analog rail supplied
by the PMIC, but the binding can describe neither of them, leaving the
PHY to rely on the bootloader state of its block and on other users
keeping the rail on.

Add the reset and the supply, required for MSM8974. Neither is used on
IPQ806x, so do not allow them there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml        | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 67f86521c580..d535f36010ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -36,6 +36,12 @@ properties:
       - const: ref
       - const: xo
 
+  resets:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
   qcom,rx-eq:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: Override value for rx_eq.
@@ -61,6 +67,20 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-ss
+    then:
+      required:
+        - resets
+        - vdda1p8-supply
+    else:
+      properties:
+        resets: false
+        vdda1p8-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

