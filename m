Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649591;
	b=YyCDmECv0TMQPKcclpDeJGN/R72VaEXTyn5qorYZHnaH6jhULFlq++nWEyG2OqKmpgve
	 n+RUSyZx6x4K88U/kkcUNv4OxIFeQ7W+eECmTd5dG7i6f0q57rnKN4DOTGasGfxJ8YUfV
	 tqH34ta0kbmf8hwbBm2qII/vLZjeHLIkiXFPQoGUsTsvcziq6aHGrrmEJvH+sf+qtnNfC
	 jWzP/hh1HbIQCLdrfEyWgtvr7bO5ebmGWgLGy7NSL7zXgYvcHbL1cW74saENIMNAg04xx
	 TbzEtvP2ta2DA19/PjOo2U322v6s4sBh8n7n4A8AE0YdvRt9qVzW8KOjGMXY7EDBQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
	b=02jm+Mc+vbXB/xHKQszrHZh30hNbCFrVRUgtBZzN7gAWCnNzbfzRp6lefeZM/WpVvcd3
	 oRl0Fa3ostKwQVd87nQRwSX0Nvoll26PSIE7lvztx/elIxZzliy+DwwIxTMn4BCjxyd+S
	 /6rtUBJREcc7L4PCZYvTifsonyZO6ZE4Z6uEZRzlTQphdZ4Xqc1DXLD4gYYkaydlRcIk0
	 s23PcyxN5CrrEI5ZWP8DwPHQ/vNzapDd9SaYmwsvDdyjzXqQVqEroU11O84M7V/rOgtWL
	 v99qZr4RlwQkd08VeorHgl1Uv45ncge/INDOajCijFQ6Kd+mXiCosfT4ohybdszUMbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpWpxuXv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C16606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDK1enj0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpWpxuXv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGpu1X3646821
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iYf1Q47d2cF
	wGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=; b=bDK1enj0d3ztLWQhxz4Abs/tDGT
	dIRYa2HD1raInUfri5/l63Tw6h82pBckjmdCDuqxee7Gx1qK4XtuxqHDpWcVECLX
	CzBEAAI7InPbNDNHT22OAYzE/RTqxx1We/bUoiU9T5KteDpHB2FrivjGPpI9YRQF
	rwvoIBxdyoGKbr8z6Q98bSE/sJXTJx/dN8rYhYJA5Jx0owYxwYFpGC7W1wASWUCH
	mRmA6BqSiZrqA4VLivht1iRCkVEByM7zmAq149iY6hyWHNGenKlkXENoCIOzNZAX
	NwNdx/rIY3WnowGOaLb1h0mqtCDuFNrtEwJwaH6nQmnbTOSDd+zYuCWbVPA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38d2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:09 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso5380387b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649588; x=1799254388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=WpWpxuXvv40EBazUrk5oikdeQqhBEfec1Zqox4heZC8buMSYnG8BmdFLuVxXeMuT0R
         VqQjWVoHZOU3q54/B1pCrroZylW5BDJshG471XmBe5VvYVtJbT0HQli36WOBYJ2yPlJm
         0BaZGXyn+mbIOWj8B63Yd1wtZ0/bJm8bDgS5PSgG4k5teaPoACz8RG/LCEAYCOZseCEw
         y2OrKlezeEK5bOidV8kveHMjU37D5DXKRws04izVAIjrgtywcHM3ybmePJecbV96pSNe
         bU1L4YmAPtlsQGTnClINPSqOLBcKCh3wk3TfPsx994bGiKlcamzHoBf6KDTji6es2vNB
         Pv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649588; x=1799254388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYf1Q47d2cFwGqRjXYKVQIMH7ZUgA1rlFM2JI/0l7/k=;
        b=J8oUzgLBbR+mDb0wjRJG3vIgm337cM5BtprKc/SiH79GmnbvXQiMZtRWYMiC0zgIiN
         y2YaNasmqN0/VDubWEdfZqLtlezyUC+EnImd8Un8IsIKtRRTnUjtS2bkGgBjxLpJonI3
         a6wC65f8xusndYu4QUU5Va7Lh8Bcshn0megWJDFS/P7AmOUlsIXAa3a0P0demG5m74jf
         DyPGKcWr7JN+U2HfskJNedFYo5zDSx1L7gsTM6oVyYOxDHp2rAmNTGxtye4w41Cedpsh
         JPt+t1/kuJtg+KHMBuVGUrcWmrFlvQZm4bZWyZlOJvlfpo+Hl6q/53F6BBCx0HQwckeg
         t2bQ==
X-Gm-Message-State: AB4q+uFvcsqAKxs0W+va+NDRQRNrIYVpcC3eNOnCAEXLmWAYvKZPoRLw
	Gj0zvo5qPjfUdlUNFx2ZRQadjD2mP7Gbrnn8Vo3tgQ0F4LNLBpAMp9BLcI4USe4ASD/BT9KMa6S
	rdktnaqN+Q7oaE+Zefqgx7fvXP5VQhEgC+G8UzebG2PsqApf04P6UVf7EWBZxTFpm5RaExqtMLP
	s=
X-Gm-Gg: AZFdTZcOykocnrlXnr9W0gKF/D6RAOTPFJZUdWyRTvoC2J+5y6mS7RslWVZqPVDIFb5
	gjkHHbZ/TbbF9jqTjrwkb4ds3FvkO4xfpext3TgfyJB0FzIxetQhstnaiHBL3r+MA4mZyFM3FeO
	6SZ/vtBe/zpmsgbkSr+f+8EaOq+TElV++GXB273Y6CQHA98RXdKFcbgwYppih56kHb6aQ+kTYwf
	U7SwFQJ8z9nvrO0zdUL8GBUQSLGwHblvZojIX3fwHgZ7Z+YmKTc8RYY2OndHv74uVX4xmRqlJIQ
	HYsnZ4QW1aKf3EPF/kjHG8Udiaf8KpdyMwOw++gmPPjUK5uMiPScWhV2uNAefpvWGLRXWxAkweK
	LwaIfshY8lisDZgqwjjfWYct6GR9QDgl4vhVaMBQQnIXEJtUoEnIBNZamh+FkrbzwpnCG1CGmPq
	m3rINmcvIiJ3D/+26qDuY/iINHWRd1FPcb0OmDfV1vd2MDL/6e2CQrOouLHx6PqS98QSEROSsY8
	Gk=
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606243b3a.34.1798649588212;
        Wed, 30 Dec 2026 08:53:08 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr21606219b3a.34.1798649587754;
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:07 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:35 +0530
Message-Id: <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3536f5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=yMJL7SNBTKvOXhvp9UwA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXxsIvwgapSo6u
 nceTpzV3SjODN57bjaqCVL+s2SrhM8DxOTyt2L81L1rYQw1oVBzlJ3btnyM5WkCD++2znlv1vII
 PM/Ps5toLkUFONE4WMPWWS4XCo9trvg=
X-Proofpoint-ORIG-GUID: WTVBXXT3Sh9UBjatQsJaM9CLUaRVVtZo
X-Proofpoint-GUID: WTVBXXT3Sh9UBjatQsJaM9CLUaRVVtZo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXwHzaacHs6SoH
 ewQjcJJfu5KYuiiNxOJ4g0TO27W8ewL5xPMguHBsxynYmCdIaChyNW7dMQgZFHhpi2sQf9xgkBf
 YSB2gPnzTi68Auds+IQUiVhD0atCTBHHqIEcODYxPEPUy0kyHKXJIzmav8LSB/Dn4sLGtFyGndV
 j4RcbJTqrsMWqNRrDQZL5R332rx5OK9Us1TnVqxS2wGQ/AqPH1ShXAtdBx2sY7BsPe1MuQMmcz+
 n3y6XV2HyCtNiOouxaLED1czNpoRiDbJu1esAkNgrCZj/kBJpCZGT5r0yIhKYd8OLhAJjfhf4kN
 6d0xSwnngJro5ybeoajtXvsQTiD1OqS4yucCplt098MuEPzV8O6scDkgvB/Sc6RPyYNLR1cY7kS
 k5hBgAe/6iKafspw8YXb22KRFS5Zm2iD6ypukqqSYn9mxA74smhzETyG5QtmTqbljkpyX/Q1TBF
 6UMxuUqARhmyH2RtFQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The TCSR hardware on lemans includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 88db1863e306..7d915023814f 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3106,7 +3106,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,sa8775p-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		gpu: gpu@3d00000 {
-- 
2.34.1

