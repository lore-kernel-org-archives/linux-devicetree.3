Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678797;
	b=kNHWL3D2eaW/Vm6GL5HC9PxsNk2cyTQlGhBAruLoEliVwtSFOPD+/g22eFGQAZwF9bdm
	 D71wjo2lwaHJ8Hy7YIgAr0NIzNOPdbuMBLhOZbglJ5ueRTL9zHUi/ZfAYJHAKtiD9wlEe
	 85iCQ8zSHm6SuytZLS0xG+J5QtbcawD1AxLO7sDy+1GeldV84FcetS0a9cCI+i9OlNZmo
	 BM9DVWTnK8LuoSncZdgySIc7mShWoi/mIVe9D05E+rS5Vh33Sg6bL6cQoy0rRRxOUPD37
	 WGMXcY2wU2b3n5UK7nVPkyIXKKuZifKOepCFqDNcQcsiBel9IOT/dsYYUMmsQgXTmAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=YmqgNPIJV9hseK0ni4xEIeJb4n9RE6fMzWAgCRhqE3TIpNHTC9Rl4K9BaqMlu0+rZtug
	 I5yfoDg5T2iR1Qj5BRXj3ZbEZD+mTAwfx57zsFEmiORPuS6Rd1w5/b/CtEJlyBtnZGiWF
	 YXF/1zpeWvKJgvnGh/s62QmHePC7A8wb9E4TFNf9weGTliSpak8feHGYMSQh/iFPyi5XP
	 QVpsL250jOfd9WKn1q1jDvKpuYh6wkCfdKvMl6NHIcCQVV7wxjXRS/nfV4GtByJEda+wX
	 n14Pq8hgIDojSCTb1zC3Fimb4vF9/1AHZfDQZyGAi9F+UL++y7JkyC1dVGWT+ryRC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/O2Sum7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C33606A6AE
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C33606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/O2Sum7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ursZ959118
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=jP+5XXS9ocE09oUR
	146tL0XLyanBHUs8O9dVFq6UqPFQjMdLHTYb+zbyKPzPKCBPcpZPvpcf9W93cQ7V
	1FagA5nPlbBxuwdGRXg+FGcZKimIn+f2KAKCnX7RaKuS3ZmaRcSJTfahJbBFzJRN
	hEs07BdzqbTXkHjrcOynecIQXEuhlCtPl5enG6ksJFzPLE8nq6CPTgcohY3Jox9G
	lFTbsFqGeHbSxO7GU/hTw83OLdLct3qfATjfkYLw+NVeBRDowqWBfpEOaK0aveJe
	ZGSIeld2pkUrtCtjYISzyInfUvjtTmLF4/cSW4ERxeuZv7YHSEQlWuVvLii0JfPO
	FyAOLw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrw6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cf0da7f56so683966485a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678795; x=1798283595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=O/O2Sum7f5Um6m38G7zYTvuYGlZ5l3NbNnzt+QyadQD0yYGZbWaa8yABO77xzBd+xa
         QEoK7zcJumD4b+E2i74CsC79Fo8B8kBlBZi62QE+slbUVdD3CqX66lqq6IcGDJlqW7ec
         Mg8G8CUYiOs0IikLSWCZZQrqQPFkQdwvYpEi1Hr/pqKkcgcWDk3BlS1pCstRSdJQ6gqb
         ykgwWSN6fcmgO1M99SK8dU+SFCHWrZhNT3NUeQMRgZy+iyqLuwUfKLtCJ96oc+aJHyhe
         NeC5M1WmEUVlX/ggqO0T8F+khOmeYmknNchsD2mAJWHDHkSQaJJQb/iEckyvbjjGGLAh
         hGow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678795; x=1798283595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=MXQNLBtnWRdOL8sE5L5GXsfn0ylEZ6dOjnhWlOsgOWyHBHHggIUa44bT4t7x7NUlaz
         hpFXWKQMEIxebvPm8W95djXW2kczi3swZWHjsKiHbCVwrICYn4JyrYLFucIfj9PmVySI
         yybE9kg3s6nQFeK011EPuUI7CHVM9Pyn131sov+t7rTnjg1SXkrUxwx3dNjKSvEuB+BC
         2PJLT93hahq0GQMt8jc467j02vfXiesYQlKin7ntLaz5J4cBB2zw4Zg9WJztGTumdxVA
         POix8Huf2VmF1QOiAU6Hc2r4xfdxfjMt2u2QfOjdQooL5F3mcxyzZlizyH/q1B0WlwBG
         KMdA==
X-Forwarded-Encrypted: i=1; AL+hErGGwxG9NYUhevVQsfoSTwaGl2ixihaN+UDk34pPe04vswKA+CJgvHwU+UzRbLrrqsbJW3ltZ+l5byph@vger.kernel.org
X-Gm-Message-State: AB4q+uGMXP4P5miDjJ5DclCWaxrlFTu3qbmgpv1+kFRtne9XL2Bsk377
	g6E8EdFnEOUQ0Pkb77dvldJykIwAzBcImqvhDczbT73Ku763Y8CZ2LJh08uCFnU8Wug2irxnRxx
	bH9tLIb6pdvEjZaSd6zo8HTKZQqKC7zzg44b69hcZ0vFzZx+r8chJm61Iptk7HPjw
X-Gm-Gg: AZFdTZcuJB3DmC6lbXAvhb4a8Whlov90W5pEh7zdVoIF3sdHBmNk6uWuokX/d76gh7F
	zUIKj+TkniSwhtfghaxI4657lVdorha5hp60x56uYrx4QRJy70jmKVilw2RyTpETQ7Akzp39BBA
	Mu8sm4l/ebm/XosWQSUe/T2UUp8yJa0+OAf1j9ADNFALEqu8kz/UaQ12xZY8LolFubPYLE6kQNT
	EN8alhCSLWTTObqirhAoHQK9yQdnXiaX4S0KSVMseWQ9C6cOf87Wy4ZMEjRMTOqapcTrY8rNjBd
	1K7rKbpMLHnHVvL/q/u7nJl039ccgKv5/kXJpXHS1eeSGm15sHdBBuhpX+/FGoKJodgZwGxzuqO
	SxqiT8iQ7SjZ9uMzHqZaDcEURnFhVnjsJz2EQxQnnh0g/uzmWlGNr6T6YoBYzv1eWqfEt8o3b43
	0ZaC211WLU9ZPgNa0uwKAwd6mSDjq4IsGdFmKMCypEUnvWit3pc46mJNiAAl6tbIbQfs/7WgiJ
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159714285a.50.1797678795383;
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159711885a.50.1797678794976;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:00 +0200
Subject: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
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
Message-Id: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma7/X94c9OUPZz3MQVLvZ+yNHECngcIKQXwl
 bizArU6tleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuwAKCRCLPIo+Aiko
 1dc+CACmZ7nkOEFdo0/RLieGsb0l+vDTY2OabMcsQvWD2e6MyYkja/O+RRZQpZl/UptdFWZ7IxO
 ZWadK9mu9sKKutX+pnwtbO83Ug6nYGkDmyX1QXPrJaSSLREKnM1TGIeowMQWnUX8+cMZgu5jycl
 RCuiYWeE1/g1Gcv7anGh3t1hNKhKdLTJ9Qg5t3d1KmsQBa4TLtYvzWcCWFbqv9vYiiK0FFmEttZ
 8KPo48o/WbW9xPV39ptTUS8sYAkHy/4F6IUlMnCVG3EqZIEUozL0d7hyiYFH8DJdar6k00G7YLH
 mofTqsoVKMeGWJH1k6SxERGRCHTxHpkubPQpWvNIWi1w7gmH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 9wjGpvHGlhBEvunJkNCVsAlgd3pGae51
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/CvdBodkQoiQ
 aFQ0RJWXdo8a7nSMZKZkYYTPhapqmXpDL3Oll/OdpCKoJ8e6mFTtbI3lfN9Hmp290VzRjwG0r0R
 J2eS2IXP+krtVwZcMC19YYCHEiFVfpI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwrzZr/BugUDq
 iw7A9LmwzdHRaijiy+XB5CiWs2mirJBh8/O4rCPAdOyo0lBvSuReR0eGlsGRdf+XVA5tzz5A+9d
 kwLo6/81Kkn2TWzy3OsMSPtzTBZhp7IRwXfskbdIasX1R+yqmx3VZszPIDos7cReXYt1859qHsc
 OkQedKBUaGJH8/bq4WQYXYm8dQzheRTfAaMIpSKQ7RJZROdcXNIMuDiExvV7/OJnTEjSB98zdMO
 2/K1XRasZSbV4cZ996c02jlWk6lPtBy2ApOXN7buZedLGVHagiKZMbhahw2Mg+BgZWg9IrQKGYQ
 iDEADoMwnl3JSc7dyZqTXxF23eBfcwVD4AHw8toaH6W96CiEjD//Ok+VixWkLWnv+qsVmcXD2Jb
 +QP+NsTRobBxzKeyS1ND+V1t8sn1MsGK2hj074AKhQahoovSpjA5MGX6yBqaYVkRulrrg7YVAyk
 Udsvwsq1hLcJOPYkQgQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2666cc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 9wjGpvHGlhBEvunJkNCVsAlgd3pGae51
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

