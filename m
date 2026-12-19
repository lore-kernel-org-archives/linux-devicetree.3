Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680976;
	b=ZVFugCzfYkvt+3t0aPfBigt0Pn1cPM5VujvBjRIyw4K5+I6cHOBZpXCnhEw+XR05lH0J
	 vgzvvjZTZGNT3b2fQMZnWyzxqa5BfAwoyCoQ7srk1SbIc75s5VdKnE322uAcvWBe72zUb
	 eLD1syA3QMBNPvz/xfmyD2xyyeyq3N73KZcMDzBRZFBr/fCXm4Avhf/GfXpibTVoeQ1zt
	 O8Gqa3N9vndybXiWX3djEqrT5phoq4xtHNt1xtFM9PSYCJEmbuFcLdnC+cLWKgy3Q1aOr
	 pEgw+1Z6jYGyXfxTNcPnR8Cff4d+GaQheuP2dVjxxFQV6vVvXZYZXStmTyIO9iQavZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
	b=oX6CK8WkLjmClRcRu3yV5eyt/F7VhlL2q/PGSyw/9tovu70lgFsZ2CyC51cPBFr2PvgB
	 94/tFuqgPkkWE2uxkwsluFQZ8AZ7XoDVZFyvCIutr2X6YnofVFkDLAAgfnJGD29qAdygP
	 MwReseKUzizpFzuFUF33zjyNGDehKx8KDiFSz0cZahVKF4o9hyOVlvLK+8TK97sUrHtYT
	 kj/IHAo4LT/5W5hB8x+MklsmusSZiVjrGTDIYWMaAmiSKEdCD+4HopXEGlP3Ks8VJVx+G
	 NYYg0WUBkXdZ3MqpnkfK11r544a/xlJR3ukrECm/cIePVygH+xIsnK+tPPY/HjCEtYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnuz8nht;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ehlzHkiZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF48606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF48606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnuz8nht;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ehlzHkiZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uSVk430326
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=; b=Wnuz8nhtYoLApEeB
	tQN7sDFRNX9fSTg2j2kV1Ti+MsXhri5CS0SyxTCF1hY7av6xbngwBLpenNPAt3os
	ZyeDzJjLh/H/zNefTRZXcfUpQb5pmpVh8N7fe6LahKQld2trYFFk6CAHGJ/6fFMw
	PsxC4a4qSZ/dEP/Vw1am8bTyg9v8Yhhx0xnKdqS2pxNGF8ZY7wiPVFrJdiVDrFkw
	xxz5b20GVePKmMUi+XKaI0aR0gVAeazOG7/TZmR9XuU7A3FF1YmS2yZ7JTrfOFZ2
	NF3x7PUzcRkYcSK5Ory8ic6eFa2js4kJE60f34GV8ioT6Xoxa8qswrabLLY0q0fn
	JUGo2Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0xg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95275a70b81so19533285a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680974; x=1798285774; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
        b=ehlzHkiZYdhChaf3mHhjVs4af/Hv9CQWJ1FyIR8SZZF+oegIJBHKGqlUc0BQ3s3X/8
         F/8eMBr8qN9K1Zk8+b1hxmzm3pR/Q38k54PiM38yNX0lLuqfNI4C9ICz0lRJ+nFCYT2f
         Tq3iUFYejQ6AZ8LzEeD/GYuudajz/UTQ5vvaohr0l4RDQytLPqWnBWsdhTzLGRyGYORA
         xcFp0N3SapyMNnXxtkBDdiroiqK92U1BI+pA4g9WgVeRrzPGLoWxYU+8xIV7oxuWI4b4
         A+yE0IZaFKtilvxqp8zRUG/2qPzC59dDGuI5caOMYMAWnhy92p9+5qT4w9Z25IIorBd1
         c9rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680974; x=1798285774;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
        b=xcT2MviTEN3vON3fMX8oDnugFYMNDuYebKWPEQf6E8/F/HjXlFEKFHhXSDpFIPw1Z2
         WGzT09HJwm+b2mQfx5LWyjxi5lHeg1KBsU9opM8Qwr4zRvIN4zrO6W6n4+GlfV0hJnNV
         dBKeqk5yCXZSm7g025hS/xS+8iW/MPpMKPextNwb9JE1rY/wVDpRRjtfrn/Sqy18VAtz
         saiBayiu5BIBwgZoDZPFNQgwsTYAXcwVveZJyZ0f5PivtuhEQJx5Gle0QTISYqEHYWv/
         q7wGMNcXtYy2ppUaKdvtOlwyKyrCMXdTgZ0PfIzqTjKtps/+gKpI3TPUy/vL1kTvBL+U
         4I5A==
X-Forwarded-Encrypted: i=1; AL+hErFgRPISpEJwrIHpsNH5Nki6s7Dynmr8VADDzFTBpEOv28XUderBf3AD94/YPaAxyXwLnwFu1KxqXznL@vger.kernel.org
X-Gm-Message-State: AB4q+uGHsrtawNorwcqZUrvOT/hHXgFDAehMoEb0Gi8srpAO5fofN2yN
	AZ32jdXto1JaZ6O+0g0vi2wKL1YjEqxWH1In/VrXCh0lOd1X/Bc1sdJq9m4XJ2karnzoGK7ULAy
	0HFaJp+S7+aBNYmYlgjQqDx6PqnO8+Gkdjp086yR8PEJCMEdOFZs7jvyzhv54zrwg
X-Gm-Gg: AZFdTZcNGLh0fsuqvqb2lKOo51FhtwlAUwM69iBRgZ4sgdwiTBvaQbPbghBrSSx1sDk
	a8V2NNV4cduigrQzQv1PaoHVcf0KnWD/2Vnm+B2vqt/yVkxAaSXJraNq43hoyjPWsYuGhxmmVeH
	hqDdg4UV7ZCDiegfI6ZeSZdggq7TddSTUPMjakf+saS+7AaSrUe6nTWnDCD8TRaYla4LUEs0Wcn
	5+eDy2SvscCu80Th/RCiFlWKYedtvDiaDqRaFYYwshPJOYrAZj3xpjmTtQNypVhxJvp76X4UYvC
	vE7XkgOoyKF0ryZpZOz0ZgZ6oQhq6aRoz4QC4xH+FA1DbXYTCTAFboy6SXKWx8SIcNoRdKpZra4
	lMe1K3pX0Viy8uPwvEH+2sCoxIa/2+bB9HdqpkGI6ZNPUZVl6ZJe+bnxQds9lbHe67UZ7mSHQ6+
	/BMWpyefct0TC0x/qlBzhVVVQ6F6+pJmaBC1ys39jLKxuLQf/R9ta+UiGaLvyn2GOq9hF8Su8a
X-Received: by 2002:a05:620a:f0f:b0:949:7da0:af86 with SMTP id af79cd13be357-9515be6f1b1mr508297385a.10.1797680974119;
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:949:7da0:af86 with SMTP id af79cd13be357-9515be6f1b1mr508294485a.10.1797680973621;
        Sat, 19 Dec 2026 03:49:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:59 +0200
Subject: [PATCH v2 12/18] iommu/qcom: halt the micro-MMU while programming
 context banks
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-12-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4754;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OBVqUBwoSGWvif9G/N98BY9PDfJgxbg1psqOdocJQH4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tDWyP0diKV9TljwVaRpxs7qy7eTqvBf1E9
 pouTbd/y+2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1Vx2B/wL7f+vluFY72zWG5u5xP6K+fwgatMNglH7VUGrRIFz1NXQ+4i7u5cfAkoYlejuwsPlfI5
 awwrJJMOnGJep5zwC4kWmHtDR7oz2plCa/xfURRqQzmNa++ul2aTlbUdHiJkqOzzRcvsofMjAqn
 efUSYzGeh/8C5kcUVOka7jH7Z9hUrpWhvBH7jTdj4gnL9GbK2ZPpVqtcGeb957odSu8PS0EJoDB
 aUyMtDtZMc+mEW/9fW9PG6lVD3oRKEKvC9aIMi8fiUYNQZAn5oCmnw87UCx+kyZtuM7KqgKEAEU
 H+WVSIMyodp3poBp1bfst75ROvGbHfA/p7h3aSmuRiOwF/QO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzUcnPw0jgZcH
 +6oxKbd2gZUa7qfwMfSKSOruKpL+vxQojbMPsE98x/d/YWTVzsTaMZ/u3+b+F3Lq1d+EZhnAMSZ
 PrXQHldZifhR9Wp+8/fSmKFr+NoL1pZvynWm6EhO0JyEROW6z+OXiM3QO1xGAHFxnIKWujorngr
 n9a2lUwkzRpKclS9xqWkRViv9f4bEv2vbgNNywlAUOSHM9wS7GlndYGqF2TNmlx/YqA89yHfKTx
 +PfymlBNFUDHF4ixQyRaJ67zqPrmW3g9Dodk0ti6KjGapeCtnqGzHW2QD6n715IsAF0Qv4nLyGL
 FZmmFRD6pfHkUPdBkSXkJt8kQgqC3M4Ygn2jD1reLMwXcAnUMIp2/8NneHp/2SH+qLw8O7+xQyv
 +5pTIk/GjsAMlv5yIvq+wvLY5JnBEmb1fQSqN32W/7mRH53DrNA5PmJ2jn/rJlwJlu2OMa5MBZH
 1SY4k3sOq6dVZf0H5fg==
X-Proofpoint-GUID: VipntSaIfrhH77oWt2JnZvhexboKYzda
X-Proofpoint-ORIG-GUID: VipntSaIfrhH77oWt2JnZvhexboKYzda
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5jgxM+/6BYst
 pbCsgrYmM06z0cEICyD3Hh8tSsZ6tJUkoPA4uaRxtQ+QaUPM/TA4fKqPw/ws/QzF0L7hJ6w89pS
 zxm1J5kKvaCthdnWb5e8ZdDGwbe+l6I=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f4f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, and again on every runtime resume
for instances that have to replay their context bank state after power
collapse. Rewriting SCTLR, TTBR0, TCR and the MAIRs while the micro-MMU
keeps accepting client transactions races the in-flight traffic against
the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance, so serialise the context bank programming around it.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2e4c48028c74..2b0c53d73d8b 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -62,6 +72,8 @@ struct qcom_iommu_dev {
 	void __iomem		*local_base;
 	void __iomem		*global_base;
 	u32			 sec_id;
+	/* serialises the micro-MMU halt around context bank programming */
+	struct mutex		 halt_lock;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -248,9 +260,44 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->halt_lock);
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
+	mutex_lock(&qcom_iommu->halt_lock);
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -275,6 +322,9 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 
 	/* SCTLR */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+
+	qcom_iommu_unhalt(qcom_iommu);
+	mutex_unlock(&qcom_iommu->halt_lock);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -890,6 +940,10 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->dev = dev;
 	qcom_iommu->cfg = of_device_get_match_data(dev);
 
+	ret = devm_mutex_init(dev, &qcom_iommu->halt_lock);
+	if (ret)
+		return ret;
+
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
 		if (qcom_iommu->cfg) {

-- 
2.47.3

