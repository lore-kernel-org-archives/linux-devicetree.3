Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910044;
	b=vn28cU08dACz7ITLBU//OOxhP4/nIVamXa/VaEQXBiKxjgx/iNnvU13ltvmOqQVX5agX
	 D4QymJiAxedhX7O5NHUrgcKlixDahAeYkKC8JidfJJUru9D2OJcm2VboAOWJAGp9wIaqP
	 McbX24D4/eCeIWWJYcT7NwBoDSnquwn2KSr0B97eQdiyUmS3S07TeaMkF2lCf/RHPeJNK
	 FSb1MKtg+DwVY615TPjUuVN9RMGe0uZ6JrECDPRpMx3j18IihXg/vC+Yj/Z7Lo1404LH9
	 UZmz2P1pye5ABE/ln+LIyDSOLSXFJj3nELTTBDemeUrpDNNd0SgRGm+r33Lxi58d3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
	b=3n9pV5bgLCcME+aX+W8aCdhkIblEf2VYoj38ceebyXU8WWMv0VUUwdaZ71CVrSIQ7OHF
	 rAui+xqwvoXdYEfu8uuaFZ5itx7W1MpIOQQ55eTqi04bLkl7NnweNrPD/pqgCFF5a/eLa
	 OfVHSFcMud5I4CqqXa05OykY52KQCyN9jCaGFSITbY/tNKRZE0tFwYJzpCLI9ikSfQjY9
	 8ZxUtaguJyFFLkHTsQQ620s4uQgiKXhitWIo45v0ilu2xTUdBiIXt8Slsk85AtYp858bI
	 gMPvVgT+bNk1PXkzmKCVPhysbMjCHF040jJg9xHOSV4dBF+5Otq1cOFnIcisuxjpStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4YCqc0p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=go53Tl7X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CC6606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CC6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4YCqc0p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=go53Tl7X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACwoBK3900656
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/wcvSzk4dIZ/Jz8tsoJw4D
	z4D7G0YFwDAmxnVO5W7Zs=; b=F4YCqc0prmkAqMs6sNKLC5VUxQyI6ERSTFyjwr
	GU88OYLh+SxDTTmaFXe3C06/TTyk5WM6+8JpGUAFxGgvbepO8s91yUghUJh+z5JE
	ZSwDGwycdPyhYnZGTkd5b1WjKaY7LBWcmo2BHrRQw08mLybp9PTjLYF8wjZV+mR7
	xh7N99mvRPduBXtDgqY503YRp5BCZw0NUPDcYzfFB6hz9D+iJR1wDvguCHC9iPyh
	8dzV/dAYju2sGbWwNrPwLRtjueYNHNp+uDLj8i0kfxkMYUY6EDubbwsUJwFUXozO
	agumc66bx1MBqvE/qpIXoUIxJU3eJ+vEYnr6qyHTF+XJD1iQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhbve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so10006295ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910042; x=1797514842; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
        b=go53Tl7XHRop/h62h3JQdzEMrwX11jIf2WCWsdtBpkVp8FjJ864LQPQkiZDXxpTWe7
         PV7FrNQd7N/DDrEkqBH9OFwAGY4n3l0oWkNq6U+HnUiTKPiT1Ck76Q4VKdva1n17EMkW
         rzIT78Y3Oa3E5uIihs1AZtA4mYMaxiu87kPnppFo09dLs8y7Gy3x9CDI85hz961dAkAC
         IXkdYOFntypKMun1Q/VaUZlEgjdfn2GNi7LrxVsm6cZZZt+JliQzhms8Nz8crH2/0WYr
         YBcGR2+FCGGtwhLQFpQRZLGOJiCrZskTImpOB6rAcAqWedy+6tDCq63b4CUV5PQU4It2
         JjqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910042; x=1797514842;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
        b=YnsJGLc+j6cW/du9iotTneDWdBtdfpIHsfWSI2CuGHimUbcVQjOJDZaIIcEk/knxuw
         CBEVWCL2SRKNdDj+4xEgbHYRwRoaEPSpVpJwg4eZfDhHpyrL9Ua8kjZ0fzNHjNbDy+eE
         uSIBNzYeFkIsjoak37ZlXxx1jr02eksQsj1xIwMng2iFcuWc6EsXOQnjfRkReh+SPFyn
         poPv/kNmX+6+wwNhRhuJ7YYASXP7ok1PqvJsdJLpUx2sFAkU4tY/5r5BCruj9zdw4y5S
         pmAHhQFCVAyUes0Dbv7Q17RfN7WhdqLlxEv0HZ8fkYY+KA1yhi9T03+/wfqsyZCkGvgp
         JhLQ==
X-Forwarded-Encrypted: i=1; AL+hErF2C3cfrRIZ5yPguePawHi6r6tJM+sM85NMerqishgKYuz+Nu/sxPsRW4iAL57Tzm8CMcr2oUrxCxNC@vger.kernel.org
X-Gm-Message-State: AB4q+uHmDu2OKlX1kHM+S2CRtpxpcZBRh7u45LC5H/mgAQsNpQueo0A6
	EO3psaAvdQiifUlr7bxOE/TWTNJXZUR7pv8Eg0KqFVU1e7lGVXODfW2LKlLJXbMiy+t28OufMGk
	skHNT/T8ugXTLxj9ICRcxXp82UPP3dC0Uw9nqQYx5yJ/nLbYGIo7jCEiMeAiyfaxY
X-Gm-Gg: AZFdTZdnncELiBUxzsXOO6+OXbwbewWHCLZbakVIBgk+hj6cVBTIiknO/TD+51/ouV2
	gN/JDj9mR4o9fs+3WRtjfBwx/pj54PD6+4/dGQIkf9YO6n5kzGG25AybrHn8OvrpjOxuvioZfi7
	uNnCjs7Op0L1lcflQTzn+/lkzav0zVhFqBfAlP0lF8MSN/JrDXJymVR/c4itGn9PsGX/Hxge3nv
	i2pBsyHKdKKbQomhgb+B+umUb16LCvnadgIl6RPWqHoRCHEfoR44qOXnmyHI+bZc0yKY0PKbD6z
	7U+7aB6F1NCtlr32zQFYW/TorvxrZ+dpa5rFQALKI62mGu27PBXs7QqO4t7P+RDrUCLbrBWNk7r
	+TblIpl9CioFGF67TlWQ5E85LzlkCEW6N/yOu+PelqGoE9s1SmAyNyOc7DMJcHoN96aUeJTskSk
	foMQ==
X-Received: by 2002:a17:903:26c5:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f457390ecdmr21943085ad.43.1796910041650;
        Thu, 10 Dec 2026 05:40:41 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f457390ecdmr21942945ad.43.1796910041142;
        Thu, 10 Dec 2026 05:40:41 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v3 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Thu, 10 Dec 2026 19:10:22 +0530
Message-Id: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMarGmsC/4XNTQrCMBAF4KtI1qY0SX9SV95DpKTpxAZsokkNS
 undnXbhSnHz4A28b2YSIViI5LCbSYBko/UOi9jviB6UuwC1PXbCc17lDRfU+dC3MA0QHEwtrnu
 IVBeyMjUrjZCC4PQWwNjnxp7O2AcbJx9e25fE1usfMDGaUyOVZkjXUvKjjzG7P9RV+3HMMMjqJ
 v6xGMYPi6PVlF1XMFWzRtdfrGVZ3m7DrZ4LAQAA
X-Change-ID: 20260923-nord_ethernet_serdes-c486f715f383
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=3150;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=G5jBtSpYEDLe+DfAcXo/JE9MjKhEYbMh1k3/LWoAkCU=;
 b=9p8eqLywrXys/bPEwM6GdiBwoNfBNPv5z7eiAQXupgcJp5gdQgpXZHMR+olvUZtdKA9ttWE9O
 4lEbuXjJAp6B/u/w7rYMhpts3GW2qck0/6Rr2b1AoPJvkJSDnGgdrjw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: JLRhqVpenlzzuv5UuHJvVfdecJUUdESN
X-Proofpoint-ORIG-GUID: JLRhqVpenlzzuv5UuHJvVfdecJUUdESN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX9uAYWn5/G/rv
 PXD03N55Cj0A/zaz6yAnYbbSbb3flQZ4Coe47picV5miIKnvYAXKhCaffFuICWZjDh7/QLTNNhG
 gLxHtzvdPpmT94wHs2Q39YgpEai2Ugc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXyOrk+o/Dj0Sn
 rjagYceoXor693nlRSJjMh5crTt/lvvnq/fM7r8Oi4wSc07qO1XaZFMAB7XCqaKOedywTHEkwSt
 LHQ11EA4ESTa6Nz0dyxfytXlCrp2n7dkSc50CoYa5hW0CkSJdhu8RZ5Cyij3JjhWkDJ9/+Un9RY
 Fg2MHumca+TpveLuPOcaJoYX2S3e1Nr+ri5aAO95T4AYEyRjPifmMfad4PiyJV8tNl9CAqad35V
 +i79NkPoUZqhZpb51y21KeoyDgGqdFes/qQcw+/GFCrx7b9CnJi3APgtz/fPqPNKTwxjImmEjNp
 gBYXHMVcREaRZpYERZWlYD9f1M1310ltJzl+fQDVEHzqA0JVZ5DIpwQ1f/pO6VqnWILKOavfG5/
 sl8ctUCaWS971PYHopjzAEobATY3vZiijfGveboNj3nRHD6lOkYahwoTlyLnT0KSTiKqJu5RMDJ
 ZPLjUVGWUnS0PjqOuIA==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1aabda cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ZKAgzfahkg70Vzmw0csA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

This series adds support for the Ethernet SerDes found on the Qualcomm
Nord SoC.

Nord uses a QMP v7 SerDes block, which is an updated version of the
SGMII SerDes PHY IP already handled by phy-qcom-sgmii-eth. The driver
currently supports the 1.25 Gbaud and 3.125 Gbaud configurations used by
SGMII, 1000BASE-X and 2500BASE-X. Nord additionally requires the SerDes
to operate at 10.3125 Gbaud for its 10 Gigabit Ethernet interfaces.

The series can be broadly divided into three parts:

  1. Add the qcom,nord-dwmac-sgmii-phy compatible to the binding.
  2. Prepare the driver for PHY modes which require different SerDes
     programming and readiness checks. Existing SA8775P behaviour is
     unchanged.
  3. Add the QMP v7 register definitions, 10.3125 Gbaud programming
     sequence and readiness checks required for USXGMII and 10GBASE-R.

This series has been tested on:
  1. Nord Ride SX platform, which has a MV-Q6223 switch, running in
     fixed link USXGMII 10G mode. It has the QMP v7 SerDes block.
  2. IQ 9075 EVK, which has the QMP v5 IP, matched by the existing
     qcom,sa8775p-dwmac-sgmii-phy compatible.

Changes in v3:
- Patch 3: directly call the matched init function instead of returning
  a function pointer; and use the presence of matched init functions to
  validate the current submode.
- Patch 5: adjust the patch adding support for USXGMII/10GBASE-R to
  follow the same pattern as the updated Patch 3.
- Collect review and ack tags from Lorenzo, Rob and Bartosz.
- Link to v2: https://patch.msgid.link/20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com

Changes in v2:
- Group standalone compatibles into a sorted enum; explain why Nord
  cannot use the SA8775P fallback: Krzysztof.
- Rename default_interface to interface and fix alignment: Lorenzo.
- Rework the series to separate out v5 and v7 support. v5 only supports
  line rates of upto 2.5G. v7, with its different register offsets and
  programming sequences, has support for upto 10G: Mani, Sashiko.
- Link to v1: https://patch.msgid.link/20260923-nord_ethernet_serdes-v1-0-f8ac1c487882@oss.qualcomm.com

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (5):
      dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add Nord compatible
      phy: qcom: sgmii-eth: rename QMP v5 initialization functions
      phy: qcom: sgmii-eth: select init functions through match data
      phy: qcom: sgmii-eth: parameterize readiness register offsets
      phy: qcom: sgmii-eth: add Nord USXGMII support

 .../bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml |   4 +-
 drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h      |   5 +
 drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h |   2 +
 .../phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h    |   9 +
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 304 +++++++++++++++++----
 5 files changed, 264 insertions(+), 60 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260923-nord_ethernet_serdes-c486f715f383

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

