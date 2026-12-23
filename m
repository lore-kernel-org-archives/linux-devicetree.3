Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016348;
	b=xPvOaVZLfmPUHDEQzx5x0HQlJ1+Qxf7OsV7Df2NlaSyWcxW0I2/Fl/imZ3OzFSwqsiaj
	 j/3eljNCFvnDifxNrbUMeJywyF7EOiDYR7pxm+KstEwunhQ2L5IjbV/xHXZN7dTm8ybte
	 Uod9wCOrds4qf1pN8/jCjgGn905Ef+sNCt2Z+uOXwcYGQk8pcfr16F/JSPt/vG5LlOgR8
	 ev3CxMfc2679XLLP44QzG4sj0tyzpxZbwSmfc0HM/uxoD8Wy3fgfe6qqF+CPQOMJdu0El
	 oPfW6rnC+tGuKbGcTsGKNzs7MAFma5Dzbfgsx8OfYQTdJpVswM3+YZGl27XuzRYaZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
	b=IHUuFqJ/XEwnVP0cIVgALeERUyRcz+NCYsgfVw2ihzsLc6O1xRZzkUJM1n3T4y+wDB/Z
	 gjaLikA0d1X1BolfhfDRbbEWW3XjvHcSsC2fFhS6x5MukMKloStcsg0IQanuxkYyObI5G
	 z02bEurRMpNARS1cuaToz7fm/GO+e8uMKtb3/wfsChg5vHs9YAM6rRghZS2LZxAwaeYXG
	 is17oqIvavtNaft/uPxP4Stswc3hp0fl0RMM2r593JnVKkBf3ekoM1ztKSGUjgBeBtqXv
	 Q5LWV5afDMp7MN7wFL2gyI4tbYWX2wSBuo190bZPKpScIxwvJ7AsQhkMVRKlhhMO64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BC5606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BC5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pDkb1019912
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=; b=YZtmg08mYCa8eaIf
	KDspnqZ3culyMFcksblKUlIHjcjo3PZnRBWB8cz5PmUV0MQ0m/h4nv06gw8nR6Ys
	EBwdrRwmwxBsPnyHKfeiJ8FSMXygRetjwzSmv2K/p/wyTInMZGhZVWCEBT7iyQrB
	mnms76YGuaadnM7mHhG1BRgq0uh2J0TC4Ck0CIg/7QTkb7c3kNtAOUP8D5qyUQFK
	6FkWrFVKuPVq2Z6zlKK14ifDm7EFEFa8co/fjmmbSgbqeF273pFVrNq1h5uT5x45
	NPTM+DPb48PgglGqUY2QmIhBfveeOaFuvqivnlX26TGrmqQr0u1HAO6eFTs9Mec1
	WyGA8Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rjvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:06 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f775b08b46so13134115ad.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016346; x=1798621146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=BRS9QONMdxsIk3isC8xBZJP/1rSLR7LYo62iBVTICJrsRyldsBW3nF8c1/zFrlOXhd
         hTIwbkV/mstRZjU15Z6YCF+9+tbwBdRyci8d+sV2coezRT3oaBCrpnIMNkPEznmch2QP
         h8Lk/MD5zrKD6GH87nfk4oUu5IsrKrIQnTcpeshfjdcN1PNUCakxVmE1upz0srv4GUeN
         RY2hizF7HnwTRbIp8oWmP4I7DpJYslqPqgxT/pZHkW+i4ScZKu6ZGnuolL9v5gxKpXQH
         xOE20eYUfTNhBuXvMdA6ZC3+EA78pXGNVL9PRIxG5sZ4FQl/+fkptRS3Qzbjpo284yOi
         3prg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016346; x=1798621146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=Hi9JgtHoyEuc1uM5Tjcf3LGTE+EoYzE9lFWV97wtBfjb67K8c6ijc1lYO1Ii4uSOg7
         XKyNmLZ1II+yobM81eNwetgBW+LHvXOKABzd080Kdk1/UbyoBxHaZe8c+838C10ONvw1
         zo7ko/62DlxzA6iMwzm9GrGqdkv8zri77Vlk6Uj4lB7e9HkIlEzp/yA8N3/kzj4GhDZ3
         CpK5w4bTUnPikl2lYco6klSY3bRPaYJb4V+yEul9p+QWjoQNHp8m37/4hBfeF5KPmiFY
         s6lEa2CgV0wtgdOWDE+RZSFAdoORdpHzwI+IuMSo/13ni9N4v9OSpnIFfC/VFk4aSgDW
         CoVw==
X-Forwarded-Encrypted: i=1; AL+hErEYzps0yvgOMRrFqk+J3ZfPcB3QnZoVDK2m3cXGrYJlJb65ePAOURT/baG7PUXW2rABT7PbKkBAZSBb@vger.kernel.org
X-Gm-Message-State: AB4q+uE6GCROGoKFJbSdo1wSsSJVKJIUBWTW60jDwJFb4RUrT9OsIqo0
	Pe0NjtKNC6WB2yWEqWUdPb29VSRtrrEPHmRrVXPvTtV4aJB8gCtWeZe3D7czQ5T58x9dUmweUNh
	PATVmrJzMak/Bvv+QIcP8skhxlDhFkcnivMgcrLwHsCRskznAwtzbfYCvJbmOpgrAktFh5CbTz9
	4=
X-Gm-Gg: AZFdTZdleqzmlrklF+j7ogBzdnFX2u7beFV1SqcThgp3aWVu94RcSdXvN1l1F5INMS2
	qNrF/9KixUrwUqtD2ZOWHXt/C0EwG/LwqgBAdKAi93HoOgUI/PWfEfEBEisTOeAnqkV6xWg8eFF
	e1hADr5d5BkydLrbKJjtYTMdGO1Cb5Pu0Tv8J2ByJopZpM4zOtZgq5IL/UHlWDBJdVqOb4RhyWN
	s56/IQ3ScbYarhZw1Bw2HlL3Dq9KQDP0vM0QdGLe60fyp4wonkOalE7AlTpYBMSLBY63acpDJvR
	I1uopE+rujjn6ivzgStBLyDxgrpYo3YY9PSVZt2PrnVAez44eRiaSMjODwUOZuKGCdwsvgrFHi8
	BROIpd0T4xedEyimLBLuHhIVUmNNsx22SacMCrjzytFcdKv7U+zykDibJGz5GMbL58Jh2UEjvx2
	tzaeCX7jng7xwzgqhk8IRrYqzolpsUW7ZjM9XOFrg+dPPCzwjxZg==
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44178105ad.23.1798016345748;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44177785ad.23.1798016345251;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:04 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:06 +0800
Subject: [PATCH 5/9] arm64: dts: qcom: kaanapali: Add dump-table node to
 SRAM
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
Message-Id: <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1225;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=dX+ONVtHhdZaEg5nqjqDNbDtrskqRG0uwdvBnVroMTg=;
 b=arh4UkGRR3FmaiOBLMYhuckKJ7wdy44dFWiimhMiVv0xjr1+AZhXjreLwFSlGrGL41BvELLi+
 Ic91jVdO0uODxY+VidR1Vu8kH1BqcY/WYfgsQo6e4JHtGSo+0aytYTQ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: n980kF5_PF77sFCl-_Po7ojeivzfpIoc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXz50PxXYuKB2a
 GmqfFhxncof4oVr1cpv5eVopEeKOzEcFTgHtc8BL1mAWOdn2pejhwCf6H6hfOKV+3UNUFh9kVYv
 tox47oTac6DLZcbT+/4dUiMvKFh/zWU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX6Dp/UGCMtmSO
 iSnDtPv0KRFKCxbcF8dbFndP3KGfiHlQK1sdYMSSSmA2DTjonnWK93bjR0qzbMHbAAgiOZtIyQo
 /asRS7XbXVt1LC61jGhuLuop1501QSYXcSb37v3omfmyFC/3doPEKcihVdfMuojKy34XcNuX2oU
 7SjP7qLusQ9MZnOVh97OaX1QkHzvI6qCvYQPgQW0RQ1iGp3YJOySnpvPlXKBrpBK8XeDJpiaXqx
 96KZkXsUWYqW/jAlY7aj4/n9c5txvOUHNv1+tWSqfElj/i+g8aNhnu1WmdjKvc/4vnwe4yOiAjj
 39iN35f2LuefptXCuTgrmfduThPwviYQMq7qmJwYjpSF07cniFvYK6WyWJ9hhTcXXk60JALr46h
 gafh9tnZbbuWFLmhTm+94llOYwi6kI7uaElK/GZNDYu48LA1AX12BHZ9ThemBqc6cf2jCTt4LEo
 tFFBUbzxqJU4MMJMz4w==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8d5a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=wCtTkUWZHO12G19cdbgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: n980kF5_PF77sFCl-_Po7ojeivzfpIoc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kaanapali firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..9e9f9710d55b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -6809,6 +6809,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,kaanapali-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};

-- 
2.43.0

