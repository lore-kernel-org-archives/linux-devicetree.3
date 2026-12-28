Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450350;
	b=dg1UDC/5ps9pGKnl4mAM7Z8OITp/Q+RTjl+9+WiAhaA38heY3f/pK/lDs20VJEOVFwaY
	 +5fWYy8k6BBR/Lzweox+3/MKh4t/y2G7g1zgqktVPX1ZPxc4CbsfP/Sf6QKpINYJBUiUf
	 GDtzqoOyNU+5NxCmFzWyaXrkAwCTj91LfC+qB5XibFxXBoMazRj3yoet0M4erb3nzSQx4
	 N2XmjB69UHNuiiT04FHEPZy1hfCeAiy+p1S7g9Ls1sDB4DYR99Ghra735sCjrO8r+nT3o
	 6R+wM8mi5JKMrZzmJ4YVxt9wEj5LVsR7bedIq3GQO87UnM7AHhsxHC7W0rLumzdUvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eDrSU+Afuq4fZG1LNM8rW92UnjPkhuld2D+vlr6CC4g=;
	b=hq2e5zfBfeHIAvtYcjcrrV6J/ZdO5Ni42khlBauOlF/Ftk5pF4BoqW4rcXAyotyU150C
	 tOXxdViUeu8DFOCcybr5dvWfsOdHcjcRQdo/qWFPJH2CQ/VP7xXljg0V3By9T6kSwyU8q
	 qBZe5B1/e7N+khVybal77ze33B6o7OgafPQWqi23vdUrqgiB6yG5AWXaIol1uAt21zzMU
	 rU/ZPw6pY7/9N40pwUjc0vezv9wt97lVFR2hGQ6xdYX6x4MOOUwkuyXb3g26+B7QmmAX3
	 2yqWDaDWDkIGrdzIqQKOU8LGBeez7XaV32+XOzWfKqvsPL+fufYNN/eAhv3gQL+mAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1aeuIOo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLjdP4gC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF43606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1aeuIOo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLjdP4gC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7osxm1537579
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:32:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=eDrSU+Afuq4fZG1LNM8rW9
	2UnjPkhuld2D+vlr6CC4g=; b=S1aeuIOoKk1SX3sgwtUX+DXSgaNCKok8IT56At
	4wKB7WLRtsiGeZJkPHyhIluL0ibDhP6HbndrFaExbDloP7pnEtIjOGbHQCN9/Jbp
	llmTNh6JsDgVWLHWhAPl56aTvwJO28ViwqzfsvROYmkclaQJJ0aXNJh6PQWB4LND
	LrGTmeNmVEr6unkGJYAp5dA+mkVkKnxaHOLtj0IgjCzR9L0xLzsXcnHadztfCW+P
	WAGXDFZfkFZZSjiZ4uc/wMW1HE7gbxlhBdqZhCJzuwajT7cQpu9Lm08yPuFlPA32
	10vC/QDy5V/J3GqSjXIwcliR2bwE4nTNmipK/0LjuAjq3+GA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vkqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:32:28 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so54090695ad.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798450348; x=1799055148; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eDrSU+Afuq4fZG1LNM8rW92UnjPkhuld2D+vlr6CC4g=;
        b=aLjdP4gC35SQ7EetDpbe3JT0zZcQ6LM3jNRFfRmBq6Bnt2Hwc5OePmz8vsE6EWfnG5
         /MaLsvw6wWfJhNLe0sDZCj09/PR10ApmUTh0PEeSYGV6f0tGVvznigjA7BiWA9IMOpf6
         TlUKFzCyKntxGh/CpKrakntq32HrG92w7meaylEu2t9npnhLzgZznTAaZ9AiTZdAcKaY
         5pO3PKPQEKowYhRcFyIaum6hO/8i9xdhgfWnr5SgPffkaQPeX3VnSkv70SERupbfnO5D
         bnMDWqCJh0ksfDfFRtP9Iust69hGJN2Yh9HID8vky/n/ESK3u3GiT3GUD87DlxED0pAA
         yNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450348; x=1799055148;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eDrSU+Afuq4fZG1LNM8rW92UnjPkhuld2D+vlr6CC4g=;
        b=Fa6+CNSq2EftadA4OQpgYWiaSeIzf9r07VSYWo5YbeATE9oHLLloUHVfa4r5PCwMTG
         tG0z1n3jbwZBVWIvjHwnevMH0v4o7hrNnDcoiEY2JyMp5RgOseH/dlOtRb4yozNU04WO
         LcL5KSBIXyvCR3/67xgL5FLvUiGMBkowx+e/Z13s4G7/VuZRxxEDsUdoDhx6JRD/pd2n
         z9HywPtb6fOMAwfPgSpej9vSn3f3TqVrpD9qg+8M6Hq4R60EonsRuvqooQYeQpKTm3m5
         CXbKDGnQzzdg3wdicZJSP5PV1Z5rRfEHDu0UKN6BDwfPlOarZikquUWgqacfsq++WQkL
         t8VA==
X-Forwarded-Encrypted: i=1; AL+hErHptYxSpN/Sb4DtlHs46yDjYXUzIFZrQAGaEjlnsSwbHc6itZ/cmmPsfJVldRvNRS94Gu+NV8ng+muf@vger.kernel.org
X-Gm-Message-State: AB4q+uEA/k5GR60Ej8X7qKQE9J5iG/xs1yRVdjw3rW81g1tgI+8WdMFA
	0QTRcv4dMCqQQY0h2/s4zIOpRwkI+Rz11b+5fNdsBn71oOW6Das0aFmMSyl9/aukgxjB9uAmgpJ
	OQqTfDHoIbbM6gGiJ2KfVVfV5maKT+1LRLyj1lzrEwKo5XhAv6m4hgypWI6sgvBSg
X-Gm-Gg: AZFdTZfG+KkKxz18HMLfOf5fn9oMRNwnoOzUiBIi42xJcxY9hScXl45c+PyvuPTPLWD
	6ItyPsHyky05vdrnkaufxCfQajb0KTkk5k9c/PXNTAHrt5dT3YiGTUR/Yy9WNhTjKVKig6tatmI
	spnApEz8I5yuOrFLsvKTmbi2/+MTAMnNUtG58va5fRHs+V10JeKHvcuPrJhzdQ/zxCVeydrqqQm
	Q5lsKEzAGT3LbZ7qYMj1vC5kPuYEeCtqNwxXxIh4P9GUVXlHmWVAzrtBf1bdLKNcG4vkwmHZz9h
	AR8diXbVIwdPDOEWIgdEei8tLHvRpHr6WmTZRgcpYDcA0fOSpoh/F4B8Sexzn0GKWo2bCrfxCv7
	FJQDjGtqIZi8EhWpKIA7R1wfZAsUINtKL2iON0FjGITewK/R0+dIfaxHMQiHWok5ppb19XwPk4n
	q92er47RF83mHK6VYOBCc+
X-Received: by 2002:a17:903:1a0c:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f77228d1e0mr163899545ad.9.1798450348226;
        Mon, 28 Dec 2026 01:32:28 -0800 (PST)
X-Received: by 2002:a17:903:1a0c:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f77228d1e0mr163899365ad.9.1798450347643;
        Mon, 28 Dec 2026 01:32:27 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm107466695ad.32.2026.12.28.01.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:27 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v7 0/2] Add Qualcomm I2C target controller driver
Date: Mon, 28 Dec 2026 15:02:15 +0530
Message-Id: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJ8sMmsC/3XNy2rDMBAF0F8JWldhNHo6q/5H6ULPRiWJGysRC
 cH/XjmFuuB6M3DhzrkPUuKQYyG7zYMMseaS+1ML+mVD/N6ePiLNoWWCgAoUGprR07Pvj7QcbI3
 Uc4MpiWhUx0h7+hpiyrcn+Pb+k8vVfUZ/mZSpsc/l0g/352JlU28Vr4wCNQ6s9MBSl9RrX8r2f
 LWH1jlu2yHTRsVZMYALBZuCWknOmElWyxWF/1EYXyi8KSxwLTCiDUKvKGJWOoSFIpqSdGSAkLh
 zYkWRvwoDkAtFNkWhFN5rDybwFUXNCkK3UFRTOmm55U4G48I/yjiO31QD/IcjAgAA
X-Change-ID: 20260628-i2c-qcom-slave-c382ff4e8691
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798450343; l=6606;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=sjs6gT2Ey4bSR157L6Keay9IRnBnnCq1xk+fOTbhzUI=;
 b=6D54y0b69+sNMqZXKfOmbmwSOtyySQycYGErC43jxqZobXhS61i84XPS/T1pUg7mterjNf0ib
 ULm1/xG+zOTD9rRHrROXgZ4Wn6uPHemzS5/fPJADq9xP/Xo8jV6tbnE
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b322cad cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=quMfp8LRcofe_y87BmEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: zUJiBfc8vLyKthdLmPg2_EqyBNVO13Z9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX0j70JOuK7QPv
 RkOYISOVc9GY9Sdw6VKyZIMMIcZSBpCFLjje0DoGUaCPiUsfJ4alcoC0F1Y3ChHX52iPw4vES6h
 R8dNUP2TFRNayLLjn3FldEAWvGeM3ry0u2lByM27Ju0pEZX6Vy++RCVn6tRQdwW+LVhEKX3PoCE
 33KDpRgQ77/1KWL6NKX5fniSuN55hxPaZ71xJLn9j2z30iWSY9x1FjFjgO3N5bqIV8l5j+VNNpK
 ShkdzdGxXh/BckibV/gYCBeBKsK4xreH0ehOWLD4l/QaIRRqf6W2gU1Z50EHP+qGQH9EA8ysfbq
 jTohLwW6hJ1UsvRx8rICoYRof4cNILtuF8y9atVAfPhgUDHrRMYok3vj64EDhIdhQMUEOzHqUle
 U+BDHQaePuR8kQVA5y9vFWH+X10GgUAgbiBsKkhVH45QiRY9m6ximHFz8QZ64O5W0ZsFpcDTzXQ
 PkgkwebhrSELkB9FtvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX9HB0K0xBuENr
 VqsJOqh/+XPNXlJdLzqY19W2+x5CYzLyEMIXZPbdCvPWqIS48c4aBCx+ZhrIsjJrpy3Xx9Lpl3a
 XU339ykkhwtpVi2ud6ZDoI1mHDhIkEQ=
X-Proofpoint-GUID: zUJiBfc8vLyKthdLmPg2_EqyBNVO13Z9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode and is not supported
by the existing Qualcomm I2C master controller drivers (GENI, QUP).

This series adds DT binding and driver support for this IP. The driver
uses the standard Linux I2C slave framework (reg_target/unreg_target,
i2c_slave_event) so any slave backend (e.g. slave-24c02) can be
attached via i2c_slave_register().

The series is structured as follows:

  Patch 1: DT binding document
  Patch 2: Driver implementation including Kconfig, Makefile and
           MAINTAINERS entries

The driver has been tested on QDU1000 hardware.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
Changes in v7:
- Reworked repeated-start handling and RX event ordering.
- Clear stale TX FIFO data on STOP and read-to-restart transitions.
- Prevent stale-client unregistration of the active target backend.
- Quiesce hardware before registering the Linux IRQ handler.
- Serialize PM, target registration, and teardown paths; add
  suspended-state handling.
- Fix resume and suspend error recovery, including IRQ, pinctrl,
  controller, and ICC-vote restoration.
- Flush the posted software-reset write before controller
  reconfiguration.
- Log ICC and pinctrl cleanup failures.
- Binding fixes: correct resource ordering, target IRQ example to
  SPI 77, and interconnect provider to system_noc.
- Link to v6: https://patch.msgid.link/20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com

Changes in v6:
- Addressed suggestions from Sashiko.
- Latch WRITE_NACK after a rejected received byte, preserving NACK
  behavior until STOP.
- Quiesce the controller during target unregister and reinitialize IRQ
  and FIFO state during target registration.
- Drain pending write RX data before resetting state on a repeated start,
  preventing old bytes from being treated as a new transaction.
- Link to v5: https://patch.msgid.link/20261005-i2c-qcom-slave-v5-0-6254cc7c08d3@oss.qualcomm.com

Changes in v5:
- Handle errors returned from I2C_SLAVE_WRITE_REQUESTED and NACK
  subsequent write data until the transaction ends.
- Use target/adapter terminology for driver-internal structures, members,
  callbacks, and comments while retaining the existing I2C_SLAVE_* API names.
- Initialize the I2C adapter owner with THIS_MODULE.
- Express the interconnect bandwidth vote using the ICC kilobytes-per-second
  units through Bps_to_icc().
- Make clock enable and disable ordering consistent across probe, remove,
  suspend, and resume.
- Keep the interrupt disabled when resume fails before the clocks and
  controller state are fully restored.
- Mark system sleep callbacks as __maybe_unused for configurations without
  CONFIG_PM_SLEEP.
- Reject 10-bit target addresses before programming the controller.
- Update short-write handling to use the common write-request event path
  before delivering the STOP event.
- Link to v4: https://patch.msgid.link/20260920-i2c-qcom-slave-v4-0-f7e1020f3bb4@oss.qualcomm.com

Changes in v4:
- Replaced usleep_range() with udelay(20) in the reset path, since
  reset is invoked from the hardirq error handler.
- Avoided releasing clock stretch on RESTART_DETECTED when STRCH_RD is
  co-asserted; TX FIFO is now loaded before ACK_RESUME is written.
- Added cleanup for both clocks on all probe failures after they are
  enabled.
- Explicitly freed the IRQ before clock teardown in remove(), preventing
  IRQ-handler register accesses after clocks are disabled.
- Replaced noirq PM callbacks with regular system suspend/resume callbacks
  and quiesced the IRQ while clocks are disabled.
- Link to v3: https://patch.msgid.link/20260813-i2c-qcom-slave-v3-0-1d3742e2ad47@oss.qualcomm.com

Changes in v3:
- Rename file to match compatible (qcom,qdu1000-i2c-target.yaml)
- Remove interconnect-names property
- Remove allOf reference to i2c-controller.yaml
- Remove #address-cells and #size-cells from example
- Add minItems: 1 to pinctrl-names
- Move I2C_S_CORE_EN out of hw_init; enable core only in reg_slave
  and hw_reset
- Add usleep_range(10, 20) after SW_RESET before reconfiguring hardware
- Fix RESTART_DETECTED dispatch order; handle before STRCH_RD and
  Rx data phases
- Use test_and_set_bit in write_requested and handle_strch_rd
- Loop drain_rx_fifo until FIFO is empty to close post-STOP data race
- Disable core before clearing slave pointer in unreg_slave
- Clear target->status on resume
- Switch from devm_clk_get_enabled to devm_clk_get with manual
  clk_prepare_enable
- Remove unbalanced disable_irq from remove
- Update struct kdoc to note I2C_LOCK_ROOT_ADAPTER serialises
  reg/unreg_target
- Link to v2: https://patch.msgid.link/20260802-i2c-qcom-slave-v2-0-27653118fa75@oss.qualcomm.com

Changes in v2:
- Rename driver and binding from "slave" to "target" terminology
- Use SoC-specific compatible string (qcom,qdu1000-i2c-target) instead of
  generic qcom,i2c-slave; add allOf/$ref to i2c-controller.yaml
- Replace SMBus layer (smbus_xfer, I2C_FUNC_SMBUS_*) with native Linux I2C
  slave framework (reg_target/unreg_target, I2C_SLAVE_* events)
- Remove qcom,slave-addr DT property; slave address taken from the
  registered i2c_client at reg_target() time
- Remove staging buffers and spinlock; bytes delivered directly to backend
  via i2c_slave_event() per STRCH_RD/RX/STOP event
- Use SET_NOIRQ_SYSTEM_SLEEP_PM_OPS; PM core quiesces IRQs at noirq stage,
  removing need for manual disable_irq/enable_irq in suspend
- Simplify clock-names (xo/ahb) and interconnect-names (i2c)
- Replace icc_enable/icc_disable with icc_set_bw() vote/unvote
- Merge MAINTAINERS entry into the dt-bindings patch
- Link to v1: https://patch.msgid.link/20260628-i2c-qcom-slave-v1-0-8b0a5c01f9f6@oss.qualcomm.com

---
Viken Dadhaniya (2):
      dt-bindings: i2c: Add Qualcomm I2C target controller
      i2c: qcom-target: Add driver for Qualcomm I2C target controller

 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      |  75 ++
 MAINTAINERS                                        |   9 +
 drivers/i2c/busses/Kconfig                         |  15 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-qcom-target.c               | 782 +++++++++++++++++++++
 5 files changed, 882 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260628-i2c-qcom-slave-c382ff4e8691

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

