Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260025;
	b=GM08k8ShRYIzdsyH0Adf99GHHtznSJrf3iNimsIOaxha/WtIO1R4Sve4/MB3lUQfT4mH
	 PCuE7WrFCAVoND2yqxzFKmPhrO74bggv7+Qa23sxUMSFXchV+3S7KhO6OUMn4yevtjsng
	 hPOjnBWa9HBfEYgaQKsz5xLBSVJtAm/5zILN+5BIE6qXz6W1K72eFSlHM7sbUi8RTrztA
	 KMRGm/KW2DYy2G32yCJaVTMKKB8ENs5DmfQLh85XcCpAvTEHyfeqF85dNachb/KPPTScm
	 HKbbuitbR/e7U2XCLypFwGAGVA4SXWUmx5as8+29EZdopdnwlfVLxSfB84Ows4ePkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
	b=3vArIZhscCPgzXytBssSKeWmz3CdLNC8HfYN+AXRv3GqILFzJkbNFEV0ctIHsHZK8KJG
	 g6NFgWyQpT0oB36ZqTzjGtA/oOrTvRjGNNa75gagA/YYZytFoHiQpna3uVGpRorqQydZ/
	 BqlRq0psj9Sq05eQk/NW2I9eU1eMxkIIvGcTJKs4/Sg9C1Hry0+44hw3xdC8Kw1Rlnqu6
	 KDX0DvEBYuUl40+apQa+ydsZ2y8f3iyeO01/k9FIBCpoyoAZPXTxyFnM4ilTdhxnnNx5v
	 deruOcySlMMu6XwTlYmM+usyAIhBAfuKpNXRWThWIGAU1m7ZaVyfxTvG5ERJ/A+81sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="c6/hokSL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaIZ8nb+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EA7606A6AA
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EA7606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6/hokSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EaIZ8nb+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx1N962933
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=c6/hokSL9TvCctnF
	zfp1++vNu3kNSY9hlSGIFu9xeoNkuC7IyNbDh6FqVXnuBiAHee7DyGOuV84Vf5Yq
	0QfIBRqZtQ0zq8jneowZFGX0D3z7cTEmZsnTybdvYOrXdXoUDCyyzW75Qvq6J788
	eQBLgTH4s0nviRjzagdFAKsoONjZvTamjiOTCijwrw9D41sd5TGelAYV22UA0rvI
	10b/oaUSFR9PzKmkEb0MJFXIQR1JGWZtpP33eX361KnvfljOLu2RK+cM+9OE7OJF
	jTlV1a45avb/rUSxhVJVbojDpFDcACOYs6t5ZQMLKxm60OR1q2vugP/J+6J0wsJD
	8NxVNg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjq6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:53:43 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso64668a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260022; x=1797864822; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=EaIZ8nb+qSZtPfwM13u8WNwTF09NaiDodWyWzDD5wHqUjNkGWt0tbWbPA4XgGDVEvN
         PFvdrc9QRA7iSugfu1qKsuhgHYbSvtKpTnpbEWFR6CrU0KQYo2GMDpRRIp08K0uHHyXH
         0YfEuyB8U8d765uHZVHlG3WP+cXbDBKdVF5zXblP343e1RshX/cODXR/O0fI+h1U+ThV
         jZaM3XE2jbuKTK/MEIhSFI4DFDfRvEFss4z+hcabVuCinCpF27iueSQK1LXlIqgJaKlw
         OC+5I+o+puk+cnUqADRf6sg4MTKW9q8Y2zxNWe3d7K2wxVHBtVaUDAJ6emsibJd+ApNm
         1FVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260022; x=1797864822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=cEab6bZ9uXzf1ts0qlmmbLdPCV2EvqnP4tIQnrAy53APJuNvwLw98k8z4onnrWBk3+
         kRCUPhl9t71dv9ilYXas62TUiso/pyrhB436I3W9nQWJ1hWPMQ60RbKrKrGWCf1UqJTI
         h1AnHjSoK/LVTZPB98SLON9yK23wUI7C3xAE+rIdU0aHTnS5PXQbJhbMxu3l4VI9XDX8
         I+81qrm7l4gsC0sJ6oSZ8gadjYeVdJVdjuWq9qmsheUvKOYDTUtREYNkri2vu2H41FQw
         9YMzFhZ8egC3sTwIiiGw6W9BFRi2IT0K/uapTLSrVeZW+pKNiewEOEH132M9hKZklIE9
         Jl9g==
X-Forwarded-Encrypted: i=1; AL+hErH0rvfGCyPnI59709SON5rkHi7zKpz09/ZRAt9NBTACUKlStD5G8QYDRfpuTjxAfdtp0xlIyZaH3jqt@vger.kernel.org
X-Gm-Message-State: AB4q+uGWmItCBpvRVZtAak7dIPB72ERb7CQQyEUr0vo0SWIfnfcLdiXo
	GKhJl5T7IEToOxoe5MAQM2aQnmiD/euRwyE0rJUN5rcHnYqSVxzvnHMwdICYexEjbCt3LCsHaov
	j8Cml16mt1WzapIpqotflsIs4TphB6aSjyCXad3Jt/vpIQ7vA1M1uuRxE5lXJBJqNUZ2VXf4B
X-Gm-Gg: AZFdTZeYj1jIolhQldqNFoaEv0G38dM7bDvBGGAoOzDmYKB4lTDhymxADFCZM8XCd4I
	Nh4+lMxwgVWM6EyzyjzyIAy7X48SGPRxRCHrpojPypXwgh0Ijb/z0vTRnZnhHt7bQA1bqoKC/DR
	MN8if7/HIrnneE1yqiN19PgSzrpj8FFp86MsWZnEbLrRw+CHB6LfQJuYE3PYQJYYxxYgxHTiiTd
	Xm4Owj6ZNPohp3C4xm3jFgcGzXft2OXQvKz8kTebIDYttb8q4tWB46Ez39464KYMp9pSMmbjZwz
	3dTdwDgQcGaZ7jHo1LkhsQ0amF5gTYT3RZKQ6p3Yh9Pmu5KcWGDzoWFDlL+RXhNjGdoMh7SjFqT
	inYmRN9l2T8ysszyygboppU6nPVmCtW3PjKf+n1KGf1pynChK4Y9UO50OAJHl1IDpOvujW1hMo8
	ibKzM=
X-Received: by 2002:a17:90b:4d84:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b92b2ec5ebmr156893a91.27.1797260022136;
        Mon, 14 Dec 2026 06:53:42 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b92b2ec5ebmr156869a91.27.1797260021544;
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:09 +0530
Subject: [PATCH net-next v5 02/10] net: phy: dp83867: add regulator supply
 management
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
Message-Id: <20261214-shikra_ethernet-v5-2-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=IXqQv4xl0/ArNumQjYsAxpR5Ax3hikOHh/mkvfVG5rMwQrwyRh63NE5tdvq6okJuEFKROYNXO
 5s7OZDFhW2wCSWqmk0l+b73kY7+oYTVmkWD8YEOB/VGblcRSdvLGOgA
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX27kewEzX5eDI
 THL/rcGDPe4i6y9FI5mY8AccN+jxLS9a+dR0BiDsh42XC1iZnbG+3FA9HsJHyU31NgLeMdVEE2A
 5JEss9+CQiML5IJGkgUkmvxlK+i+R4k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX4UJPV8Ijczc7
 NX4WafrxxDDSgygNIIV9uigonKZnzwhi9S5HzqizkRgrjcqPmPinxliJXGq8dkmt/6ZgNh8IBqf
 U2roLUekKiincCaLCQSBJ7Wr+bSzvyoNhUsCE+PeUDJmCtG64528kA7mUGW4UT27gm4/UNFRWAP
 H4GkF8L1zgWGFOyKp97zG4Jn7NEQ/1YThGD2gOeqZl4RgncH3JOFNlgdC0+c2edWDIsEyYWvK3p
 NaTRxf17HL/hLrm9ChWBpORcKWQfK5EMUBqhLAN8MxZ6SWRPwmwr7tozHOQWfvnOoW/ztANl9yY
 3D3MQZvGIq4ob71PpWS8Otj/nBRHp83uGXfRP6WfrHJR0z1QZ2jeSgxJCA27lfUxeFyQH8dTjeF
 +1v5f7ufPCTT6vz0qM6d72PU1KUGxwbhhWyQlLNhlCY24QhRAeevqWCNGxai5KLMjyC0aktBLC6
 a/qYNDhCVU1HImzBDpg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2002f7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: jUbpxNm_I03TmExiYjwCFRqrp40gERrv
X-Proofpoint-GUID: jUbpxNm_I03TmExiYjwCFRqrp40gERrv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

Some embedded board designs use GPIO-controlled regulators for the
DP83867 power rails. Add dp83867_power_on() to enable all four supply
domains at probe time. Absent supplies are silently skipped, so boards
that do not describe them are unaffected.

When any supply is acquired and enabled the driver sleeps for 200 ms
before returning. The enable vote does not tell us whether the rail
was already on, so the delay covers both cases. This satisfies the
post power-up stabilisation requirement mentioned in section 6.6 of
the DP83867E/IS/CS datasheet. No delay is added when no supplies are
acquired or CONFIG_REGULATOR is disabled.

The PHY driver can only enable these supplies after PHY discovery.
Boards where the PHY cannot respond on MDIO until it is powered must
provide an explicit PHY-ID compatible so discovery does not depend on
reading the unpowered PHY.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Andrew Davis <afd@ti.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: made the commit message more verbose to cover concerns around PHY
discovery and supply-enabled delay which were raised by AI review.
No code changes.

v4: Sashiko suggested adding a check to skip dp83867_power_on if
CONFIG_REGULATOR was not enabled, to avoid unintentional delay due to
its code stub.
I have kept the Acked- and Reviewed-by tags since it's a small if check
requested by the AI review. I can drop them if required, please let me
know.
---
 drivers/net/phy/dp83867.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..ed8b3089e8e0 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -16,6 +16,7 @@
 #include <linux/etherdevice.h>
 #include <linux/bitfield.h>
 #include <linux/nvmem-consumer.h>
+#include <linux/regulator/consumer.h>
 
 #include <dt-bindings/net/ti-dp83867.h>
 
@@ -730,11 +731,45 @@ static int dp83867_resume(struct phy_device *phydev)
 	return 0;
 }
 
+static int dp83867_power_on(struct phy_device *phydev)
+{
+	static const char * const supply_names[] = {
+		"vdda-2p5", "vdd-1p0", "vdda-1p8", "vddio",
+	};
+	struct device *dev = &phydev->mdio.dev;
+	bool supplies_enabled = false;
+	int i, ret;
+
+	if (!IS_ENABLED(CONFIG_REGULATOR))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(supply_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, supply_names[i]);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable %s supply\n",
+					     supply_names[i]);
+		supplies_enabled = true;
+	}
+
+	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
+	if (supplies_enabled)
+		fsleep(200000);
+
+	return 0;
+}
+
 static int dp83867_probe(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867;
 	int ret;
 
+	ret = dp83867_power_on(phydev);
+	if (ret)
+		return ret;
+
 	dp83867 = devm_kzalloc_obj(&phydev->mdio.dev, *dp83867);
 	if (!dp83867)
 		return -ENOMEM;

-- 
2.34.1

