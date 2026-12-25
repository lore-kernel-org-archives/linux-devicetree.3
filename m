Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211789;
	b=czCDrzwufckop0ptijwbN88UYr+2e6oYuE1JwQYF79ThWwS1u3M8MFElRtc+Oifdzhnd
	 u6gvFJv13hBkDSSCOH7i+mDZquObpKBw0TkcbAXQ/WAuBSF/U8+qqMEQgLy3AecxmZB7I
	 EziQEL0cTFCYWwJHYtcuQ/Vd+bL3Li4J70LvVkAM0OTQM8S2KhJ39SO9+lKkxAohSb9rq
	 E48x99y3NHEx/cfHiYDcYTsiC7XlQj/wBttH3fj5aXXrrDcxVOS6frQeWPP8EyRdYzDE5
	 azyrjuLtSp5f66R4Fe21GQW7wIrZMaFL+2+sDNmXO/nHWOoN6Y6PRAb6b332x/RusvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
	b=rLcFb+s7x58gJFj5BNSkPfdZooXlWqi0zwtXDkgP2BouPqHDzGzk2WOf41ZDJ4RLD6zG
	 93GbgLo+SoxnbtJBc+aF1NGiv1mqMeAqA7PJ7rj9+M4WCmA80xmDldRFiY5BbKAy9Lejy
	 z/Xmcc/N6aV7/zdiwbZbc3Dw2rds/hcJr39idllK53OZqq20kgTBd5c2dOIHY6v0YCG3s
	 lepi47HIL2sEpoXKxyJmCLljM5YQ7nBVqTvWSnQ8/BfwL7xnDoHsja8C9of4OQxnvF2Us
	 Mfao7AX7vOgn5Q826Byp/208PNVt0VNrMZipbbeKl287DE/1uAL/b1DxopwuRRiY1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B822606A321
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B822606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB7dA1252559
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CG488t+JTkYB3bdlPLWTBT
	8MeXuS1EKXATZ5K1RIJLE=; b=UlvbWBktDespyqBbtOuFjz85GKi8odH8zZaCV0
	cjRD5ZVPQ0oChC7mVosAddKk6Oox4231qvrnftQcRC3oygeUPfL+TAKHGGdK7mwT
	D6hPZ/2VraQGiqt7FXU+2tJJ64q7l0GE+59MO3epURF/aniSrCkVSXm1iNmmoTYe
	5UUmJdekol5mC+xMUari/7b3Yhm6mNRHK/1yV2kLMr9FntHQ/h9v9AfEy6WFd8Ik
	Iv4Fnv+DAqwa3Jsx/aqd8s+wPndyRZWhdTqbcvlhNuFwrHayWKtj08dxozZkvSDV
	9zt3ZTKqypIaxhQtz/pyNBZ7uQ//vIhVPlJC3XTMcGLQ27mg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh07h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso4443683eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211788; x=1798816588; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=kiQ4kbmoz95/GfL+lpHThrfEWWWZ+k63s/qa+qlMeVvi6qSF7aIQFAERZtXpaoV8X9
         z3+5Gyn4zL/AbATZ0YP48NyJipju00y2dwynSGBkD2Kc2hOSMvBWYcYIQX3XsSl41z3O
         IEsrfkwuvOhk6iF6VqG8/izz0GinK61FI92C8xQROVb7om3OUqL8chOxuR+w3auHdsWG
         dzFX5q4CR/Z/mfrt9CWBfcZaqgSxbRFH4Wr5SfRJYkEY67dyEx/ZVC9h6INWL7Z9SMBb
         /hsyC3TDkWiFx9vZrAs2qCYhZdbZAoblTNzk3AbralhfukpIXPBiozV1BhEwE2pA7wCP
         NPzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211788; x=1798816588;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=d9R67CJg28xvE8XNAzcNgaRpA6y4i6TSZL345sipmGREv/ir2lfCetUGK7TzHI//un
         n6HWpavIbzY+VPj7OEMfvyNFncaqbZ8522j14mPmsGFjOT4ddYi0KTwGX+m8feA2HD34
         vGrGqSWH3VrY5lZXJCZwqwmx3JvhRM/eoPeKvEIX7LSYBzzviIeQJHTxxo+4TTDdyn5f
         3BPY1QcguBl9nVkkFhh9gZJwWVy+g2ix5cGDqh9eL0QetQX1su0+tT27jKEE75BAFATq
         K81DBUy80A26eiUWoxgPJrIdJvoE1YPKTVW5mhHeNjRDSi02HcqhKqW7SI+kpQ9OthOb
         +Aqw==
X-Forwarded-Encrypted: i=1; AL+hErFtcxD0iUx2JVsxIH2wBif04saVXennZ42F61t8roLzMzFPg4umgr6+dRKSXM6aCfhx5t9fdg7MrDd/@vger.kernel.org
X-Gm-Message-State: AB4q+uHELnbxZrDE/3/G13qdCtQ2DybjXOfpaEELG9xtsv3X99ZaEsNC
	cJOkIyiuitb3khgKC2O1e4wyOJj+po//ZI/kduVMfszrPS4qsK2FWJOwwhUAJ0jgpFP+ziV0Qlm
	KFfi+aXDPe3vShZWEaIAv+xxXHeRa9PYTC7l74tN4ZmUafwBTvLJigAnHUP+GMvFT
X-Gm-Gg: AZFdTZeoYOOnkDIoT/vvI10dqGaQ/3H2HVRda1OD1EsVMWqj3o1WMwzIs7zx/CFqhVN
	zer3QdB0ZTSx1199KOFK+xZmTknPs9RIex47fheFOpBTDEq8g6/JajPYYInEEoOi4WnwJZPY5RU
	TJd95k6qpW0C1+1vZrPh3bpziz1WWO7wrbWYrIzPnn3/vcrBV2V1oQ8WbtK7DyF1YkWIE03X4Az
	hMQfx9HD93BuBDOeiG/NYjQ4k+2xQJE1Ilg/o3WoILPnanTO6gP+WZAIhv4wUxjpL+yHolSu1mN
	I+5LPWKrgJNskbT6XI1vwtwcnQNgyE/qHFoXCD+COfNEx7kDqphvjw+DrK1in12S7DKS9ho7tT/
	MF3zOpUEWAP09dbibgN587X9aL4eqVuG7i/Xut47bIe/nn7RImIjfG8X9j4RUdepqSqX5cEkZQP
	xm7nHXPEjrB+g6wJw=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304710eec.32.1798211787625;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304684eec.32.1798211787116;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:26 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v6 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 23:16:19 +0800
Message-Id: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMOILmsC/4XPy07DMBAF0F+pvMaVZ/xIwor/QCz8mFAjWqd2E
 oGq/DtO2bBoyGakK82cq7mxQjlSYc+HG8s0xxLTpQbzdGD+ZC/vxGOomaFAA4iKX701utPcjbx
 Mw5DyyBF66wGUDsKyejhk6uPXHX19+81lch/kx1VaN06xjCl/31tnWPf+LZiBC26FpNCREL43L
 6mU43Wynz6dz8c62Noz476EVWo8AjTeWdPoDUnuS7JKqmulcgiByG9Ial9S63etpNYYFLIJG5L
 +K+mHkq4SKdNr1ToRDDyQlmX5AaOZmM71AQAA
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=2958;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=FxXA28/zDiP8fXXvluPjA0lhbSqdHvh5I+IEDuYkOgA=;
 b=QU+KbqIRufDQmNeY4DEgfPeghJamK4WqEeY+mcVFyzgv9621TghKOH9cn9Hd2h+TKknvaaZWU
 NBU0tzBlTe9D4a+04Jx6qCeALwx5b/AHISYURNFE2fs6CHRCfZfZB/u
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-GUID: 1UYwSWxwGzulBR5_ms1dnbUI6HJ0rZse
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX4NbINt9I8ODi
 KhXOApvGjQeAW6T72uqbaJvZ2NHC6AyYuEakx5wK0B54s58BHSceVayc+Co+/eD9CB0pt5b+vFH
 jLPiCfo+60E9wtR+Yz5SETDtKuZFgdBis5OE+lczB5doY41VJMFi8F+dF3oVKWDGjFAaSHFxrlm
 fM+eo6UgZaCa0ooAMmWQno8elQFSEGF9n08L07wvBLLQhSlWlsAODc7D0+h59K+zcLYGmayKEsE
 KSyH5Pmnd/n/q70Ac+6yCsJ9zc+ed+pHWGpuL7UtWP/aMeEJS9+spcG45g7K455IuZJajDM1mMI
 39RVhxXJiW2WY82YWKu1g2dLAzC+LdlEf+iauvqAkatxqO5yKo89xQEmEaeWrqUtLQEPnnlbVVw
 3XXiBG9pEPt6aqnMWVlFhHLIQ/66qo6T+WbqbG9c52enR6GUHySbsRm6g5Q29tfjxSLuDNivtVC
 ZfX97d0JPOKffNH43AA==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e88cc cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 1UYwSWxwGzulBR5_ms1dnbUI6HJ0rZse
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX2vOWSShJPnby
 VKjOWsMkgiHMc5dsaJkuOVXPG6094+EIOEAMaUqGO3XxkzwSs3eNqLmKhLqxe0lYKwAfK8KN97g
 lmMOZUQsD5m+8rgDC+RWd48U7QKoTP0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller,
a UART-based Bluetooth controller in M.2 Key-E form factor. When
the PCIe device (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2
driver automatically creates a serdev child node; no manual Device
Tree configuration is required.

Patch 1 adds the DT binding schema for the auto-generated serdev node.
Patch 2 adds driver support in hci_qca and btqca, including firmware
loading with the "gn" prefix and wideband speech / valid LE states
capabilities.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Changes in v6:
- dt-binding: add description clarifying no regulator or GPIO properties are needed
- btqca: add explicit QCA6595 no-op case in qca_disable_soc_logging()
- Link to v5: https://lore.kernel.org/r/20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com

Changes in v5:
- dt-binding: fix subject prefix to include "Bluetooth:"
- Link to v4: https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com

Changes in v4:
- dt-binding: remove firmware-name from example (driver auto-selects NVM by board ID)
- btqca: read board ID for QCA6595 only when needed for NVM name selection
- Link to v3: https://lore.kernel.org/r/20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com

Changes in v3:
- Fix hci_qca: add QCA_QCA6595 to baudrate change event drop/wait switches in qca_set_speed()
- Link to v2: https://patch.msgid.link/20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com

Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)
- Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

To: Bartosz Golaszewski <brgl@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
To: Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Junlin Zhang (2):
      Bluetooth: dt-bindings: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 15 ++++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 +++++++++++-
 4 files changed, 79 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

