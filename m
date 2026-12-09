Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836445;
	b=UhxwTWWdmjYgKlJf7cl5lYe8AEHP2KdodglaSklfIpg7A5BpGFCDUfb9+/DHTA+5sNrk
	 ekh5WQ4SaeOdJl5UfTE2ZGa0ksQyuYZaRmxNul1Ok32TnEMO4l+EIhrxIr6xIAir5n3Gx
	 i+vJTTMlpKI/vnAn9eeTHtNxgdwGzz6KisSuK3k58EB/5M3Ee05L81PLVcoWwAXcI8711
	 4SEXujVfWD8x+TtLroMsEtB/8quTEB6hWfyDUpCOyWU7ikh9Qn2khbYZTUR5FtE5AErby
	 KO2QILUtTVzyBbUpJV69VR4e/5KSR/tE/Zt23q5WCNFVz1zXeES/fHgQveFO/5ki1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cIzamjdNj/Nisb7OG8wwYBTGEsvfNylJENcVYGPGExw=;
	b=fDFJP9PK9qcAVDI8D5djF1vGamu+OX8euiLsVpNtQdxZJ0M2n+E/VwOgfa+FSDSZAYqe
	 CUbb0GJDci1dYAIotTftmXhaWIO78eFjZvvs7ekdAYQYrezxs/oHr5LfvSrXXOm8JnOW6
	 HZkV2UixjcBZGZuaFrVpflyYvP/wazMboCBadMpfWCIk7The+tsrU9Uonevh9fxAFq8Dj
	 bMEkzUvDq41UwfjH4Mm3KJfoarg//wva7aooLyOkJAvhGTubbNut5z38CEnop0+3Z4exi
	 WcQgXHP6GJldqoo31N5z6iNMLAcrzhN7n6wkTtC7OyJpUQFCjcQWlI28d9dWKcXA9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxVQULHo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqWjBYta;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0D606A33A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA0D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxVQULHo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqWjBYta
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FvYtn3088203
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 17:14:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cIzamjdNj/Nisb7OG8wwYB
	TGEsvfNylJENcVYGPGExw=; b=LxVQULHoUdhsrfRhP4cd5XE1q/MoF/3fj5X63o
	JmetgUN9zl/kHZsIe/QOcSQa8fzC4wTU/Ht45vBo0ZkGk8BWnFWAHObnhhvXcZQ3
	vu1GBL88vsoNwpffaj60Go7qDBn3q2AWofV3WqyxvR5QCp6IHWif1zA2RFyw3S3X
	2u58jOb6cRqR/BWG5Q0+2s6HjKdGco2ulfG/X/aGs11jvKJVh3WIlbkM/WViIho2
	qA2ykQr0QCzkCy7deobMuP51BFCWCiBPVgyMvz1Dv0CfJkA7urvd9x5Gx4VQasO3
	rP9tfcK1qHivFqwSsie84EIsyJGbv7HuednKorIMVOEmB4jA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173tu91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 17:14:03 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1398900b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796836442; x=1797441242; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cIzamjdNj/Nisb7OG8wwYBTGEsvfNylJENcVYGPGExw=;
        b=iqWjBYtaAxOR8domaTvDL05GveRi4w6ZY+Qg4e2zN/MAGfiXL77bm1h33/hC+fRSrA
         laSEy9Hl1T93r4rYr9Pz1RS1B5TR126MbCKPqZ6Ua+szxyTamtSF5HHnStVjFKv7f+jB
         2ElLC5NLueh5ZGppRRKTNNMPewSKJExZTVyjJnC3dgqPoR36aarrHwr+LawUJDKoa7Eg
         ogaiwN6zUfuesXW0h+cJ/j9ul5XElIJS24W65SOS7D7LT0JqZdcnIaMYnaBQ0ORrsFBq
         gfjdGF7XcXjoxHkowXktvSDuGQNXdMRRzIDwEppu11TH8EBaLVHz1pg/gG31IHzZl5O9
         k4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836442; x=1797441242;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cIzamjdNj/Nisb7OG8wwYBTGEsvfNylJENcVYGPGExw=;
        b=NIbjhvotCuNGah8TJuiDK4ixFzA1TnOdu7lCUwdfVZaCx/IaNixFAI8187kwmp//oH
         H12oN3U3Le4M127occoFksohBNSC0++hFkAWZET1it0a6+zP1IDN7rmeScnGWbwRWZGh
         pUyhzGbWUeldyzhB5tq2jqSlM0agSHDsf/+e/L806qV6kjAUoFw9BA6tkDaD6aJxTkD6
         VL2axDQ4l/YwG80YMY6PuQbq/qznZ4KCgjgsxN5ffD/MYA8U5E0Y+48oIE6paD/J8CEo
         q3Vi6MOev8Pc69QzyUFn7HnGZDmi2Qml2QMv0+wC9sdlPE8dhU+poxjxXBDe2I6o7+Gz
         8qFQ==
X-Forwarded-Encrypted: i=1; AL+hErHuBjbSAvheDcNmXxWiaUZgeXTX+458lBpeUhfcqKw5yW37KygzQYo0oaUo+Y45p6K5XbKFM+g+HLlB@vger.kernel.org
X-Gm-Message-State: APuU4Z9oR75m44NYz+pF3dladn+6xobSJf31MfGdK/YHUdCAJAOciwUA
	WAMotwcFUMcE8rVPab2HDvvLm8p8jFt1+1oXfAAEG8mjFjQ2m8Y7PsC/B1ijnvdR2FMxj01YuIB
	YXg/xQqNIytHRVjjsrzRlxn4jJmT7kixmyN5sGrZT/q79vpImed535hp71CXCncG1
X-Gm-Gg: AZFdTZd6lgFvKMI5JSum6qDJb0aWI3y7hzJzows+lW7ghtrD3wX+jYP0o4W8jUUV7sJ
	WGXNYixGg/ibgHmG1/xvFTJEuV2Q9jDgDpWWKKla27NGXqTLrligoptx57Vc41LW1vydrx6eNpK
	z17LoTPHMPDYdygmGmz8reaGZkiT8SNS7sGH08rrO+bNCXqTXM9XMY23xMPc1YomiZHMugWDDD0
	Jp4siYgBP6Pcfz7qM+Ac6Lw8cCN3h8+iC3DcJHH9ohYJ8u+UH6RLNd9DQVoXxRu2LcVz0Yp9ZMt
	O0QOCkfU9Q+1VWbtjIJtJ08TN5iBcaJ18auXKFO6p+KEmCAEEBm5x9KKCrK6/hdEUbs4IyYDL+O
	rsUF96h68ZFl5iRmjIcau3nX0LPpPUJQqA7jYRhd1FTS1EL1ntJPwKOvCcbAHLSWEDOVASFiNSM
	UPjejDWEmK
X-Received: by 2002:a05:6a00:22d5:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8e4fcd7a466mr4164417b3a.55.1796836442346;
        Wed, 09 Dec 2026 09:14:02 -0800 (PST)
X-Received: by 2002:a05:6a00:22d5:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8e4fcd7a466mr4164389b3a.55.1796836441736;
        Wed, 09 Dec 2026 09:14:01 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm835896b3a.24.2026.12.09.09.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:14:01 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
Date: Wed, 09 Dec 2026 22:43:45 +0530
Message-Id: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEmMGWsC/3XNTWrDMBAF4KsEraswM/p1Vr1H6UKWR41KEjdWY
 lqC7145habgejPw4M33bqLwkLmI3eYmBh5zyf2pBvu0EXEfTm8sc1ezICALlrzMFOU59kdZDmF
 kGZWnlDR726CoTx8Dp/x5B19ef3K5tu8cL7MyN/a5XPrh67444txbxUeUIH0LwUTA1CT73JeyP
 V/DoXaO23rEvDHSQ/FAC4WqQs4ahehTcGZFUX8UVAtFVQU75TQxhU67FUU/lIZgoeiqJMcIBEm
 1rV5RzK+CAGahmKpYMjpGF8F36h9lmqZvB/+/wd0BAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836437; l=5794;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=5umfDXtxV4gxRfMt3q3Q/fDiL8tuPy7MmiwBVhQeSR8=;
 b=lzmPoEfNOsFJvxgmqdcEn3hpYS2jPynQnbbh2YReoSMok7TBMBV7vWSCEgngEUCTao3VR0jIZ
 CH7CXkp78QgB154RAkv3wCqY4W/lGUf1t4mn6U8bTSU1VvjFk8p+lGZ
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-GUID: gI4L3axRMVg8SLTXe6o0wbu0S0pIBaFx
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b198c5b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=oWxMlBoAAk1XZI7vwbsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX+Ad/YOVDQca/
 TWSGyA9FZYnqP4VoKwsMrqZbDg3N70KSc+GnYSwWckTfZWirdI/sbqiD/CG39xlZNVbRQ73ca5a
 zXHUYcnt4aWtf9D4PZldWfBZpv9PtBs=
X-Proofpoint-ORIG-GUID: gI4L3axRMVg8SLTXe6o0wbu0S0pIBaFx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX6px27oOhNZ+x
 T/+3HID4Ifb1a+O8fASptOJWp/YGmylWQfgaXS6CBc/7c03NWUcrFxNxSmzle9LHuMcV61Tkdwk
 B5FZ9vtLpcKQMqL8nwTFHM8gcPXJyBtY6LK095XT5QYk+omMH4fNoyAxlnnn8q4HGCbyDnnxp0Y
 GaPq5F3VXQ5DY1nc4FWbZiBCtFl0GU8xHFTriW2INt8D8bsawqdgxsuRqGnTUWl6ymKc9il1D4N
 97S+JqmcDrPeh7jmgWwHnXKl/YXs1YWmXcHmLzcG2fTwqZj9iEWSJBjoQ6d4twbYpInOaHddPcL
 K7rZfXGVkj1WJeLxVMJYdR5jvTurJVgrhF0NCDwH86lb3MtOhDtPYtUJhbVWGBauHFrP8yH41k+
 vVLCJ5Ltdf1efwKDRWmEE0tno1NCOEHs88UwD0ZPQQjySV43mtaXhWIAJg4wtrr242aXAIltvzo
 9T0DJk8NplShhUoRtJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090064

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

 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      |  75 +++
 MAINTAINERS                                        |   9 +
 drivers/i2c/busses/Kconfig                         |  15 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-qcom-target.c               | 678 +++++++++++++++++++++
 5 files changed, 778 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20260628-i2c-qcom-slave-c382ff4e8691

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

