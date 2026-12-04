Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363468;
	b=VgekDrOmdgaKND4nN4cdx2FylibR440TlOBQ1Gf0qcFhks52fBP4czj3ZSCncxsVdCRB
	 dpRR4VbfKwNdwGCRjtV2TFkglc6DCTAehG/8FXMlpjKndYpH/mjdMw/FJLpFSyoAoT2u4
	 2nCJ9tgqYFc1KG5u1VNOHT2feZ5fgzo2b4GbqJBDKBhFzB7GqzrAAFyG3EO83bulRVLgg
	 rOluf72a6hxqsYy+/XPFmPNsJGU533uSSJp3HmZFyiu9d9VSvUVUmzMoKDmMMlfjH6hyx
	 jAA7mWJfW62FkeQrx9jZSOjWja9FpgV1aOimFgDWUtqr/MPO7YCCm9ppyEvVPwreIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
	b=g0F2xEGqjtUe7985zuQXQ060oSVSHWvE9M0c1HbJbzvtk4LDGWQqwq3GOWvEs4qYINxQ
	 2XkjcqyiGXWvUozqb8uHMX6Bl5Z8Mj+TknX8MvuC0EwoXbHINrcqXeZClt1r03icJipBR
	 Dk21q6Fkqn1H4CuYDpxMSeD+FTtc2ReyAAn6Qs1WjBW+e9BEIcQFW3Tvl9/xkQtiGYNTd
	 4EXyE2ZYOZmaQrwUGk3ZwhulMKmvABCpGn+l1fDdk8SElJOdZp0lC7FxwZGGO1mgCIgxq
	 1bvxjQHrb/c0TQRi+ZyAcghy6Gn6Gh2EnVE+w9g7iKAAtwptZc+a3fGIpBAzjDlcdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvzUgc3+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14049606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 05:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14049606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvzUgc3+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIlh1974779
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 05:51:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=; b=EQLdLkCIrWmOFarF
	xVUiuVunfo6xLs6fRMhyfh+6xDWbqxeUPR7jTIUcDJD0JFSMO5S6Z6L7xBmbTOl0
	DULKl7eM+6pUYexuTPrJmifkSJjGkcfVmbIXFZZChwgC7Qn4F+5trWvpOMZ5tN/T
	Y5IJ7hOzh/Qeaw/Bga1pHG0DNKq2rC2v9ZJ1AOHI6W/5iTEKnyeBIibiioDXJASD
	V0R++s6R6xk5TJDSTbKlgcPieqX32sAksh9xQtQabVG48V/vg9AUCRbXlFXQgmoY
	oAJT6vF0DCkW1qPJwa2W4Oov5o34aEgI2FJ+4+a5/KuZnslgUCvsOt1AwHpXiYV0
	ACVksg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r03aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:51:07 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so477362b3a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363466; x=1796968266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=JvzUgc3+Qm4uLYoYeuOSaP6vABpcNlJD2gBAIVtSuqQps04g+x1hsQ0htHr/16bW0a
         iexQIZVP+Khgk2D2at3FCl/qoz3TJymMdkIFnZ1VXVK29Tt7uK/6gPtb3aZ2JL1bsPde
         AEE6mTjr4hfE3PsATL51kOhVHMBdgyydGtgX2YRigu1pocMZM0WHGYVvX+M5jpaoaVnd
         mo6H/8jqJFjdAwIcLbp/VTx+ybvrTutKPB90ddyNBV5FvDj91SImLlruG6gleEAkyJk7
         nra8W6NxEL79PF+v/HXfjhWiObq7uEq9W2n6nQ413uS1gfhDnTcrjPzzW1vrhJAOZtOL
         62iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363466; x=1796968266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=uFL2peYGCmfzZFgsgiVIl0hk1fnSM8slT4TmNxp++IIzp2xoCZemjJUq2hadcwAB6z
         RzQ57XOsPthrC75OnHOCuJpeAl3gZFTlEpm30C+SdcDrGh/9lNwtX3sK7Wz6jAew4tDa
         Ayg430AkZkksYX1zdAB0RqdJfXRM7Z/0gSvKczgzgM5NtKuGQ2aqy3dTU+UXp51XagwE
         spPlOr5YztyEUzPCslBEhdTPwIuU7AXTX2OD327DDvxrUOvqSVShFjNi7Jh1M9qODMIj
         a7t00r34s3v1loCCMn77sKogwxM5jFQZMymu9QodqdqSesPCE0lZH2dk9L0hTkuQaeSo
         uNUw==
X-Forwarded-Encrypted: i=1; AL+hErHOSqmPBPBbi2pm5f9ZRCRRumfeeiBPB1hLl3lMSbh1e3u9JLD8FxqRfJUYtrMOlNrT6pFV7GKaYbdG@vger.kernel.org
X-Gm-Message-State: APuU4Z/u1PN/zpvZys9+Zb+37UTdyhW7yt/qgTfP0N6kWU6jdGDSqiQN
	zip7e2XpbujnYNForJyokXtMNtdvnRdVI8pPp/wMrA3IkK7jRclrMBDLRlnN2a0wzUg+Hpx8xGo
	KaT7WazpbfnV+Zautv1So0RrBDaqgwo6pilhFAf0tDIX+TKr/wvDQuyGaElJ4riWS
X-Gm-Gg: AZFdTZe08bL5Y+UNguHmMxPHpa2s5WLJgqUnlMLbxOubobkimjCxopn8yTsvFgaBzZr
	n6qUT2mw59Jc/VgT163F12RCluuBbKeBTe3IzkfPFoGX9vpI3f6WFN57SxcoivKrCdeH84tf6pJ
	4pyK5Jp8pUpO4bkmIE5Py/bhJk2sSNRBmYuTJ0fNXaRSujbMR9JeZRudIsN5i8+63T+HQsxkk9s
	p3SRznNjbMNEQNKlctwcEkxRR2SsTyVKCwPUb8pWf5Uspr1fWFAqWteckf5B2I1WdkcBpR/PuF4
	Pl98HGvwuWkYAScjbW08uHm7j8SmKIzOIi/pNgcSezHPo2GQARqtSTjT0e4RVE1m/aC5V2FJ2/T
	hjBsF4otSQphJT9AWpDGR6YDbctjssXEgotwz0gnHzxphe0qoon3Iz3AopH+dpCCX9M8G
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811801a91.38.1796363466500;
        Thu, 03 Dec 2026 21:51:06 -0800 (PST)
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811772a91.38.1796363465759;
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:06 +0530
Subject: [PATCH v6 5/8] mfd: qcom-pm8008: Drop GPIO support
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
Message-Id: <20261204-pm8010_i2c_support-v6-5-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2884;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=p45ltCTOXmm25G6aHTO3+F2gbZklXBgNcF/v7eXUuOk=;
 b=MhKwp1U5nBzloKqEGU30UFrOCNexQ3Qva+YZtgHHsXT7H+TDWDZ2rM0nkwk3iazmVPzrqw50h
 p5dVZD7XEhcDVy0pXqsMPNwm085jyDTGE4JmpeWaVc3cTWqjOtcOWhk
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXwhJy45wXFJjk
 KGYR6MbQnur/TjbOPv2AdDBrUcrANwAyuCn8pXjCgzyGw2CVw06yswEPH4krnNdiLkRVgbLyprj
 IOONjsit51qQ5+zJAeKp5C/0MgUVrf6RsxwGxkZGU2swiCSjZ5sPJWccAPO6TzK+VzrOdhawanx
 /J4JE1+gTN2gOIdQAg7mjfYG8fPiaPr5WmXaSVfy5R18eThSaAoY+pJNwnKUFvUeMSj007aik64
 Tr//tTu1Vr7KJApftDNtT+Z5nw2pGgCwKklTjAMsZxiqI/QymUVJ+MPePm91phWGCIYOolRS47k
 hBIz5Jl6UmWCVYx37e9AUoH+DgLh1Q+45RjEdUoy8qDLayol0iOxfZhlpyx7UBrawOEFNW4qQmX
 Ps3PdsAcHsWAJ0XBrCxKIAw1BXe2zccBzGtUs7V8cY3lEnxtYNjV77eCBlyeHdk4ikfzgcZlTmi
 /1N1Z/STrAAnFfIowjA==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b1254cb cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=-NFQ3DzUh64S9De9z5UA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: W--mGftyvQ9y_utjsVpntyJUVtAQyt01
X-Proofpoint-GUID: W--mGftyvQ9y_utjsVpntyJUVtAQyt01
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXxO4SimQRgWFr
 jTZ4mFgBCWR0xHZ11mmn9x0uIvbGKAyiv3B1AkhvD8vnYE31Jusptmiz9/Z0MbTrzf1AORFUvvW
 ZGZPAXFDYsSQLGZx2vTV3XclaB+DN/8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

GPIOs used on PM8008 and also the upcoming PM8010 have fixed
functions (reset and interrupt input functionality) so it is
not useful to expose them for general-purpose usage. Drop the
GPIO MFD cell and associated peripheral definitions.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index c1d522ecc938..8cdf4fa5423a 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -31,19 +31,13 @@
 enum {
 	PM8008_MISC,
 	PM8008_TEMP_ALARM,
-	PM8008_GPIO1,
-	PM8008_GPIO2,
 	PM8008_NUM_PERIPHS,
 };
 
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
-#define PM8008_PERIPH_2_BASE	0xc000
-#define PM8008_PERIPH_3_BASE	0xc100
 
 #define PM8008_TEMP_ALARM_ADDR	PM8008_PERIPH_1_BASE
-#define PM8008_GPIO1_ADDR	PM8008_PERIPH_2_BASE
-#define PM8008_GPIO2_ADDR	PM8008_PERIPH_3_BASE
 
 /* PM8008 IRQ numbers */
 #define PM8008_IRQ_MISC_UVLO	0
@@ -52,8 +46,6 @@ enum {
 #define PM8008_IRQ_MISC_OTST3	3
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
-#define PM8008_IRQ_GPIO1	6
-#define PM8008_IRQ_GPIO2	7
 
 enum {
 	SET_TYPE_INDEX,
@@ -84,15 +76,11 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_MISC_OTST3,   PM8008_MISC,	BIT(3), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_MISC_LDO_OCP, PM8008_MISC,	BIT(4), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO1,	      PM8008_GPIO1,	BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO2,	      PM8008_GPIO2,	BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
-	PM8008_PERIPH_2_BASE,
-	PM8008_PERIPH_3_BASE,
 };
 
 static unsigned int pm8008_get_irq_reg(struct regmap_irq_chip_data *data,
@@ -180,7 +168,6 @@ static const struct resource pm8008_temp_res[] = {
 static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_NAME("pm8008-regulator"),
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
-	MFD_CELL_NAME("pm8008-gpio"),
 };
 
 static void devm_irq_domain_fwnode_release(void *data)
@@ -252,9 +239,6 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 	}
 
-	/* Needed by GPIO driver. */
-	dev_set_drvdata(dev, regmap_irq_get_domain(irq_data));
-
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
 				ARRAY_SIZE(pm8008_cells), NULL, 0,
 				regmap_irq_get_domain(irq_data));

-- 
2.43.0

