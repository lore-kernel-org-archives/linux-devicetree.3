Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587778;
	b=P2m68tsRVTX6aXk9QrPGEAfzosGQoAlZpsHGNeppulk0g04OLlfuJ/XXgOFbmNZmXUIy
	 RrUJ4bvhRuBk/iCeD4xGm+gghSWSATEZy7HelrFNzNHmYHpA4GD0qySUc3V4F5lKG3y1m
	 8bNlrogczCTtd72uoaSKUMkNBxn0fFJxunV46gHTJjQpn2E56WCU1i3uRCy9tZTiNydy4
	 Dl9d1OfAhjNt3FOuYCloxyOavR8wF0h6XzcRFfgUyBGrXhFTpg7uJUH4VFGGg9aKRSD07
	 3opGXNB/5zc5Va8yWjNWf86Ke9gVCCDv1bSohYA+xg+Jn0jLPaDik/MQSshbuxBeI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=;
	b=uryFge6Ms5QfaAEG7G/vm6FXrDApp+B2nVm4QqTG6VnovZhSAZ2qtzqdN6YaoBDBR2ad
	 ZkQMOCpD0bWcPimd2Nnf4+b6HmITVY/QHroVKJPlJWZes7cDHlRclWrQXB8kupf+wXLlo
	 5sHbkwUV4sNxIilkFQJJ8o4x1AY7+i7PGOTcabcDplIzqAVPKPDzCjdjzBdTTtYTz3qqo
	 LCxdSu6dejQhmlNKbH2c5/rmOLUzK3B5pcX8J/1KzNZd27Cps8AjYog8gDL3KE/epOtBq
	 KzRQgcfFuiqRJ0Z5P8hO4wVj1nK7w3/d7GmeZsSdirjO2OvdcAEVz3KHaZjumJ2HrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXt2vhmG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d181tlk7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBB6606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXt2vhmG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d181tlk7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgpT3768032
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=; b=TXt2vhmGp5gUeZP/
	VRWcKm8e1jUJLvjm4lZYxq6Wq0BgWnvJGCmF3RJdw9H3Kpf2GoRpM6g8TZMMDZl4
	zRBWO7BxjDjHJiH0mxHNC2fb0ZQFmRokGmRdKLGTtDfGpeQSINIL5JOB4VPdmNDk
	uml6w0SfVoimTcDOLVkOqRkMe/WriovqV994xfDQvF3caHcm4lzPkQFrcqomWieZ
	Gz6rvT6bhhBibHUC9GYvvX8B491wn8T4ud79KwoN/dNrf3T7raGVfNm+d61m1/+2
	EfjerZJZ5pQF6aotrW6DYAlVQAYH6+y0XnU5la/9x82ggwURFsgPH3+QBOnWuEMx
	Vgzh9A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2443924a91.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587776; x=1798192576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=;
        b=d181tlk7kmnAjRYqaD3/O1KndZSUi08oPsPrMzF6Yda371TewotaSgSN39WTxpvOaw
         1dx/EnRv2uvjlHuVyUQAPzJNP01d7+o/LKJbEFz9NJiwIZNZ7rIHAo0IVvxtXTbAPrIu
         oLv22AKx/MXP2AA3A/fK337pYdHAsOZMWchxr8mxJU9oFh+c3cKgRPCPhIkbx2/wvYR/
         epE1KBaEeBue4vGg+ZEhldJt1iSNMbTBQmMUwEZjeR9L5tVuTtkdgWgoGzlqHImsWPl5
         4a153iPsX1ikDJpCrNrE9ZHTO75mYkH5i4sZ6y1KOJS8ShHIZeNtgCM5Hqd3+i18aqh5
         SLuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587776; x=1798192576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=;
        b=mDU/zx4K/ha0cmsEGA3Kl38mD6hVrmYW5c7jH68DiiOquEsjUyAIDCit+0bjG4Acfh
         Kp5Dj2KyfpWzTJm5HeXcUPynPBUVhOzOKkqIymAfk5LgzrdkJxqqUgWSnElKwRWnQHhw
         i2sy5PP0oZIWpMq1bXz28DfRpfr0DS3vgym1jE7fvvLQ3bYhMVBbRx1btZ3Q5w4Ti1q4
         jsOBN74TtFOBp3twjBuh9hpXvP0Q8iySgFO/raau+Gs/1l71YvYZwSuUGQVNm0AIeoBC
         6Ll3xxmDQqBHQJ69/W2J1l4pySXYTpT4y26ezYZrQYMMvRM90C28FJWo4I1pNGm6e2xY
         +qDg==
X-Forwarded-Encrypted: i=1; AL+hErEjHylblz9tZayX63DqLPXKNJjZ/rIEMWstgXLgdI+m7jzM3vg5sVn71+xS35nkX0BqBHuix9S4IIEX@vger.kernel.org
X-Gm-Message-State: AB4q+uFtcLCPyekUo2tg9QoLeeaU22vkMExhN4tKTOY3KYxJOQSnYgRU
	CFPNcSwdIyz21jwJeLJYv6P4VYF/5P/Aix1Jx8D1jiAJBo3jfnFplNVlp/E67xHWz3euWOvD/IW
	NPPIMWSafTmYJKMzD6Bnxje6s6XpmMxzTOgF1V+oZtNPiUuapY4omcyL2LCUzDHXh
X-Gm-Gg: AZFdTZfuOfp7LbjBS5YyhqPWtE+dEE7GsTTfQj1cWgNE4IHgA/TkYmEZhHgnXjHYoTm
	K/DaOf+KunNZhJKxLqQHMkOgA61UJd5I9Amd4WmVYIHHfl8YjhsG7/q23dLO1eS4X2IROarHpBG
	9v5WAxRIEdZlOSBecj1RcuncJqVK6GobRo0/6oTk0qkXTEQeXpHrB2Ur6wIWKuOlAakkpqJP+Uv
	n6pbWJ5IVjB4+UrPcZ9E2BevNj225L1JPZxP1gc+7VcetAg8RkFIxqAX88AmUM7N9+dcha6Wo5Q
	KdrlViqErWjQPNkHqrObLPf5Xra2yKq8JL5NpGu/bmnG/kPH7vo/cedq/3rUJGjkcMjH4xj9vgN
	eymQHLDFPnm+JeRo5LHjCMZ33PhWXDOluWjB4YuAOIHyZdlIZ2rfHPPBrTKuH+QWx/3h56818lm
	7/7IrkhwNAL9+c
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr14314015ad.43.1797587776483;
        Fri, 18 Dec 2026 01:56:16 -0800 (PST)
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr14313725ad.43.1797587775983;
        Fri, 18 Dec 2026 01:56:15 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:15 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:44 +0530
Subject: [PATCH net-next v6 01/10] dt-bindings: net: ti,dp83867: add supply
 properties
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
Message-Id: <20261218-shikra_ethernet-v6-1-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2038;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+zJoU3A0vAWp9TnJxN3cVvpw1d0u6gRsDrFtVG/xAX8=;
 b=I9JAd8cPVYW5nAs5ZNAcbv8A7sUC9yR++eIEFC98+lrDt515vs3RjJNR6FXyrXGmpLdELl+vh
 fj/5Moi2HJyD8L4WBrrSGUhHkE6T7j74emIzuQ0XSIeTd3iSlJ1tDSM
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: r5H9-S9et3OBTFmPlpciymZJJsgarahU
X-Proofpoint-GUID: r5H9-S9et3OBTFmPlpciymZJJsgarahU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9BHydlH3bJ38
 9Q/Fcwc9J9weQ7z7x0QywPGi5T+0UHLj2Da8aGPzhV4X+SptdQqHn56qsF8Uq+lKSuVdCllEyYg
 /TDKfThA6GUKT/QndQeVnwmmBviRmK9/CU6KxQO8WpDA8zS3bwNeUopKwQshWVhWIJMVV4//SkP
 eX2vm17xIeCILCq9usmcAFqEJpzVorYG5BCgyhIRBpsZM84Whv2gtD2XTBr3/8e09MYsL2r6/l/
 3cF2qN9GLWW+GGjDMpjRyILagi+duxhF5NJRFTOXeaM+FMSeNdSJJ+96DaUkwMGIxdvGPr4ozeg
 h1jl0n6iRBJFAahp1d1vGKcIalxZtTUee0VCQQ0/iilwhEAA0cILB2V4u03OAFqr3hFliiqxjJi
 vBAliIpKhFLpt97AhBUMHNTEo1fenPJYiKxLzM4mK8Kzz4bGDmjlwWBroDP5Zb2l0KxBcJyv6uC
 OBX9JXPhjYlpwzYLDng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxL6OjLNKUA35
 nxfmUE6hddJnP32/pu01PYPoERXI9I6Ocr25tNvqFlmKLLII2IZj5T9nsPzf0M5uGkL5FbKn2/g
 +Znz/ZYCE9iTZlE3qRhiDtcHrdPOiWA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250341 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9lbML-Ic3bjincHAjDUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

The DP83867 PHY has four distinct power supplies:

  VDDA2P5 -- 2.5V analog supply
  VDD1P0  -- 1.0V digital supply
  VDDA1P8 -- 1.8V analog supply
  VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V

The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
configurations - "two-supply" and "three-supply".

  1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
     VDDA1P8 pins are left unconnected.
  2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
     connected.

VDDIO is a separate fourth supply present in both configurations. The
datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.

Some embedded board design expose a GPIO-controlled regulator to control
any one or more of these supplies. Therefore, document all four of the
available supply properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
index 4bc1f98fd9fe..e78f08ded3d0 100644
--- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
+++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
@@ -118,6 +118,20 @@ properties:
       Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applicable
       values.
 
+  vdda-2p5-supply:
+    description: 2.5V analog supply (connected to the VDDA2P5 pins).
+
+  vdd-1p0-supply:
+    description: 1.0V digital core supply (connected to the VDD1P0 pins).
+
+  vdda-1p8-supply:
+    description: 1.8V analog supply (connected to the VDDA1P8 pins).
+
+  vddio-supply:
+    description: |
+      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
+      2.5V or 3.3V.
+
 required:
   - reg
 

-- 
2.34.1

