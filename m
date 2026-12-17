Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533305;
	b=M1mmHzZp0uLnbGkX2VLvuNP1GHNoe9SxgI10I3aYol6HeJHFIhROVF523gxqqNNJIFFk
	 r3Np+Q7M27RS3z6rtZLqxuLZjmZYOFK55fyRU12NOa6ZrA4EVruf+vkLbeH4Hf61pkDZ+
	 lEx7fmI6Y0ohiJ7cJNulw8GzwcZzKkca6LF6crB/EtewulVkrr5Q/1GnN8kwEF60h/C0P
	 GuRaFJBGsGjOnxR4EX4idkE0eBGnCoX5ZV3UMLtAJsi49zmyjy5Jeg+pkXvTB3uQV4uDv
	 9uh+yZ6s0VetRwFqNvfREtrD6cgppDMphNo0FuHC/81B9xasZKw1CR5bwvx/W0zvP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3lW/5Zo9uVs6XsWgPXaLmc0UY2P2+1Y1QcuaDY2jXpM=;
	b=oU23+Yt+hSqWUv82/hKxkaalxs6mQovjE9SCUY421VtjDthkxLfiUTPgkGZ5eIY/w/Xj
	 URtMvvOZ+l4IKHUIX9gM8J+jdUABgmcf7ypDnVgvCDyd0x5MrBP5xprG4x9Pr0i1UK0Vf
	 LRYUWPyUBmJhrBNGOgfGnsVxAWeRkAm5iJ1Bxybq3JBRKwxSh9LCI9izKSGNnSQTNxsiD
	 5CO/lqeUXha5YKZXvCl7y5ZER3R+HCM5mMosUbRq9ngIrYBGDxCo3IWzc3m0z2KE1Ujpm
	 V7bY3KxEqoyrhyxC3dHI6LSpfUH+KrIFCpLmOgOm0fuI4oMnehyXXWGxpM1hMVM87jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kJ/zGXrV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX4+HZ2C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEC1606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEC1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kJ/zGXrV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX4+HZ2C
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8mIt1169730
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3lW/5Zo9uVs
	6XsWgPXaLmc0UY2P2+1Y1QcuaDY2jXpM=; b=kJ/zGXrVgAd/+IT6cIPRYoEifq4
	AI4wV6qFqqlGYvKMeKrPsppUMjZPWgPf5sYTi03k8KZAPqANQ9hskdKZshaaBrgg
	EgY7unQkFzYSxLIwggkfGjZJqMOEzhldSu5W62LqPNo+Sa54kBQm9W2h+g6CfH7p
	0HD+TlaXzhdwxbmf/bmofQhHnXNuTDoD6uIWAwTUhbU4GvIfS+TPkdlifFk7tA0y
	fPjqpbtfnUqWBp3AQNq0l/FkzFZXz2X+R3Jl5HrVGeBlpnsKEkFeXH9G2Y3Ujc6d
	K+4/kwv3mOQW/PvJBhFmLTs2pmc52CRbEC6C6dEuD3M3rqoNph6te5M3ESg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunt1fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:48:23 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso11318435ad.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533303; x=1798138103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lW/5Zo9uVs6XsWgPXaLmc0UY2P2+1Y1QcuaDY2jXpM=;
        b=kX4+HZ2C5ZWR3XTMKlTSTDwFWanngRBGHuSBX/dYmPAonPcU29yKv0aOuAjH6Yl1V5
         3EfkWLQsi0Xyim6W76E/Xe0c0aI1fC6DabGvNnqfy0zPXB50kIGEyTDtk7C17IqMC3mA
         bJVZVp0PhYYnQE9e39zVy/KPCxYjM6Wh2ouS58WVM8DthD93V0TSlnG+GGRe9jOTZpPs
         I4w/SzZhR81YdHUmRZP1xsCFQ/M5T6ByeWPoxkUAa6CaRfum0WuDY8ofeRQvw4ARm0T/
         xSRbSfJpvUWmX+I8X8Yw/FTTTkA2+wMvvIX+KMoGep9V+aMZG+v/8VsRVSBXonzI1Iyb
         /uJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533303; x=1798138103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lW/5Zo9uVs6XsWgPXaLmc0UY2P2+1Y1QcuaDY2jXpM=;
        b=ODowgXUpwUJ1Y6DJgZNyKFdhzN+4ZmHm2QEsKcXk5fadduZ8twWseSeSQ9+AYPxR0e
         GGYVFQVcpkqyFBYOcPgXjBIpy3GnWLNJNsMWQCCS7H841ZnNeWNLx4cJh85bAl9dODmA
         D/GjjCX+1/Erwo0o3i7tUA1bG82crm7Gt7UCu2UeyntUbbBsgErRcrlB0hRBrlZ3xylJ
         Q9QVjWDwE1Hos3MHWEjWrTafPl66iCnON1aoODi1LuuPD3yaQiCdA5VaFMRTYVuOF7TU
         FWCZcvmQXcXAzCeXX6cvkrysB/z73jXhrqHZRREZ2kj2PvvQA8Zt/0aJmC4VZ9JvXNQN
         Kjeg==
X-Forwarded-Encrypted: i=1; AL+hErFBIFswvFjrVJlcateTNF0W8x8tGjpg4rlsnjKIx6O0TKgF/AQehE/pWwj9mnarJFOL2yLJqzFd9tT0@vger.kernel.org
X-Gm-Message-State: AB4q+uHoPnlGtdf3AfHB8klzy7dSouhaMUjPgL4a4ml9lPDhR6R4Fvx3
	X6I55CRtOBibayYMaU13IElNmxy3HazQEYEJICNO3n7m7JB4H1tlH6THrtOmgJy2VKm+g0qrWTK
	c/c2UdGZ6tLR9yhEfxHa/2T4hRPs5pLBHfU7LoX8zbypeIt2cuzmcq+x+eFctOdz5
X-Gm-Gg: AZFdTZdaVof2aTRZgwoEIJKm2IMgp02ixLkC/SblnCWato/RzeV0BWmIoYHSqF4kgKf
	fkTMIEbFAdXs9tmWHJ70EarVFg1JiqYuMdgakpoVxhfzGPC2UcXAJP0TgcehcVW9UfZtLyIyC0A
	9o/nDTaqTiUsdJ/927rxV6bpolRCGR9btuutIVIFOC7+2CuFs5f/AboT+CeqZzwozcZyco+Lgb4
	UBqtYloUXwclCdTihe1GJn/1rgnHKrf5OZKTGOjK6cJp66+H8p38GrnPekty9WZnkNI6LldyDwW
	ibon/hin1P/sbMnN/2U+YQbibf0NOHwqdB3gvOCy0Rz225GT6QfE4zU1JaVFTfcQkNxCoQzrd28
	4En2IOzKXq77xtpSBDpp/1G83yMJ0e8u9JHlagG5kVVOhcq6x+BRoWmeSIAT0H1VlvtStur1JD4
	m0QUbsl9igeFUm
X-Received: by 2002:a17:903:1a0f:b0:2f5:33eb:ac2a with SMTP id d9443c01a7336-2f548eb9214mr25634705ad.19.1797533302746;
        Thu, 17 Dec 2026 10:48:22 -0800 (PST)
X-Received: by 2002:a17:903:1a0f:b0:2f5:33eb:ac2a with SMTP id d9443c01a7336-2f548eb9214mr25634525ad.19.1797533302095;
        Thu, 17 Dec 2026 10:48:22 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:21 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 13/36] media: qcom: av1e: Send the HFI system init packets
Date: Fri, 18 Dec 2026 00:16:01 +0530
Message-ID: <20261217184700.2460913-14-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX+Tlm+YwEVOt/
 C7OiDQmwwkhNNzP1g/AsrjzOYMfqvdbng4DF5rQRUVNENL4HpfR5EWWoirRn+jLAMFki/PDlXEa
 KuOUgke1bnUyJshSeNdW1Kmm6fuQa1s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXwVjf9+7urzaa
 IoMQRqsj7PyWSlruvI1FEp7dEla/bK9W4qSUn0A4VJt62vvHZArcpGRDO3GjNmBEpAEEdZlKOeM
 TTOKZVz4z5Sh3iPoQ07pUPPfZdJlLpUOMDkZuGddOnK3OT5qFhqVtsJXnatwlSnj4HVklLwW5qw
 8biJLuDco3t4+MgcnI86kq6M23mL7aUIOYgzZ4X03LS6GZlL++BPgR2yyAtK8pp/ioHfcrd2VW3
 HvMsGUqkGI2MclQrAATNoua8e+N72x5vJVX16HfS7ZlDsNpjHZ5qkGCiZt/yjwuWVClqlO++DSw
 vjRJPwe4CJ3PnlcxtX3H467X+5vNI/q7savTh9cyf+ORApLsT2enTQKuYoHP5gc9O1sBtniaRh2
 zs9Uu3M+u22MnhbXKrXGG67MgsdycGw9PnjnubZm/+mmXqrIQfzlU/WoGW19QxuFkogblHCnZtg
 iXCYQrrdp5L83U9L3dw==
X-Proofpoint-GUID: YxCOaGwFsKA5V3r1hDhzf3bERvivfoOj
X-Proofpoint-ORIG-GUID: YxCOaGwFsKA5V3r1hDhzf3bERvivfoOj
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b242e77 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=XEJgHt2jMwVA2pDN-P0A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Once the VPU is booted, the host talks to the firmware through HFI
packets in the shared queues. Each packet is an HFI header followed by
one HFI packet and its payload, built in a scratch buffer and copied
into the command queue, wrapping at its end.

Add the packet builder for the single word commands and properties and
the command queue write, and queue the system init sequence right after
the boot: HFI_CMD_INIT for the DX architecture, the host HFI interface
version and a request for the codec caps. The doorbell is rung once
after all three packets are queued.

Packets are built and queued with the core lock held. The responses are
read in the next patch.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Makefile     |  2 +
 drivers/media/platform/qcom/av1e/av1e_core.c  | 18 +++-
 drivers/media/platform/qcom/av1e/av1e_core.h  | 15 +++
 .../platform/qcom/av1e/av1e_hfi_command.c     | 71 ++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_command.h     | 16 ++++
 .../platform/qcom/av1e/av1e_hfi_defines.h     | 78 +++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.c      | 96 +++++++++++++++++++
 .../platform/qcom/av1e/av1e_hfi_packet.h      | 16 ++++
 .../media/platform/qcom/av1e/av1e_hfi_queue.c | 68 +++++++++++++
 .../media/platform/qcom/av1e/av1e_hfi_queue.h |  1 +
 10 files changed, 380 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_command.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_command.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_hfi_packet.h

diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index c5d04945dcc7..2659a931d108 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -1,6 +1,8 @@
 # SPDX-License-Identifier: GPL-2.0-only
 qcom-av1e-y += av1e_core.o \
              av1e_firmware.o \
+             av1e_hfi_command.o \
+             av1e_hfi_packet.o \
              av1e_hfi_queue.o \
              av1e_probe.o \
              av1e_resources.o \
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 44c29ab43910..27173bc6d133 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -14,6 +14,7 @@
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
+#include "av1e_hfi_command.h"
 #include "av1e_hfi_queue.h"
 #include "av1e_vpu_common.h"
 
@@ -77,9 +78,24 @@ static void av1e_core_vpu_deinit(struct av1e_core *core)
  */
 static int av1e_core_hwl_start(struct av1e_core *core, const struct firmware *fw)
 {
+	int ret;
+
 	av1e_hfi_queues_init(core);
 
-	return av1e_core_vpu_init(core, fw);
+	ret = av1e_core_vpu_init(core, fw);
+	if (ret)
+		return ret;
+
+	ret = av1e_hfi_send_sys_init(core);
+	if (ret)
+		goto err_vpu_deinit;
+
+	return 0;
+
+err_vpu_deinit:
+	av1e_core_vpu_deinit(core);
+
+	return ret;
 }
 
 static int av1e_core_power_on(struct av1e_core *core)
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 24a9ea64243c..5ae396c1c5d0 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -19,6 +19,9 @@ struct icc_bulk_data;
 struct iommu_domain;
 struct qcom_pas_context;
 
+/* Size of the HFI scratch buffers */
+#define AV1E_HFI_SCRATCH_SIZE			4096
+
 /* enum av1e_core_state - core life cycle */
 enum av1e_core_state {
 	AV1E_CORE_DEINIT,
@@ -59,6 +62,7 @@ struct av1e_hfi_queue_info {
  *
  * @alloc_kva/@alloc_daddr/@alloc_size: one DMA buffer, laid out as drawn in
  *	av1e_hfi_queue.c.
+ * @cmd_scratch: CmdQ packet build buffer.
  */
 struct av1e_hfi_data {
 	struct av1e_hfi_queue_info queue_info;
@@ -67,6 +71,15 @@ struct av1e_hfi_data {
 	size_t alloc_size;
 	struct av1e_iface_q_info queue[AV1E_IFACEQ_NUMQ];
 	struct av1e_hfi_buf sfr_buffer;
+	u8 *cmd_scratch;
+	u32 curr_header_id;
+	u32 curr_packet_id;
+};
+
+/* HFI interface versions of the host and the firmware */
+struct av1e_intf_ver {
+	u32 host_intf_ver;
+	u32 engine_intf_ver;
 };
 
 /* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
@@ -126,6 +139,7 @@ struct av1e_soc_data {
  * @fw_iommu_domain: @fw_dev IOMMU domain, carveout mapped at IOVA 0
  * @pas_ctx: TZ PAS context for the firmware image
  * @lock: serialises core init/deinit.
+ *	CmdQ writes are made under it too.
  * @state: written under @lock.
  * @removed: the platform device is gone, under @lock. The core itself lives
  *	until the last file is closed (@v4l2_dev release), but the hardware
@@ -154,6 +168,7 @@ struct av1e_core {
 	bool removed;
 	bool powered;
 	struct av1e_hfi_data hfi;
+	struct av1e_intf_ver intf_ver;
 	struct av1e_vpu_info vpu_info;
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.c b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
new file mode 100644
index 000000000000..a02f3b7d000d
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.c
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Host to FW HFI commands.
+ *
+ * All senders build into hfi.cmd_scratch and must be called with core->lock
+ * held.
+ */
+
+#include <linux/lockdep.h>
+
+#include "av1e_core.h"
+#include "av1e_hfi_command.h"
+#include "av1e_hfi_packet.h"
+#include "av1e_hfi_queue.h"
+#include "av1e_vpu_common.h"
+
+int av1e_hfi_send_cmd_prop(struct av1e_core *core, u32 cmd_prop, u32 payload, u32 sess_id)
+{
+	struct av1e_hfi_data *hfi = &core->hfi;
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	ret = av1e_hfi_build_cmd_prop(hfi, hfi->cmd_scratch, AV1E_HFI_SCRATCH_SIZE,
+				      cmd_prop, payload, sess_id);
+	if (ret) {
+		dev_err(core->dev, "build HFI 0x%08x failed %d\n", cmd_prop, ret);
+		return ret;
+	}
+
+	ret = av1e_hfi_cmdq_write(core, hfi->cmd_scratch);
+	if (ret)
+		dev_err(core->dev, "send HFI 0x%08x failed %d\n", cmd_prop, ret);
+
+	return ret;
+}
+
+/*
+ * Queue HFI_CMD_INIT, HFI_PROP_INTERFACE_VERSION and HFI_PROP_CODEC_CAPS as
+ * three separate packets and raise a single host interrupt.
+ * The responses are collected by av1e_hfi_handle_sys_init_resp().
+ */
+int av1e_hfi_send_sys_init(struct av1e_core *core)
+{
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	ret = av1e_hfi_send_cmd_prop(core, HFI_CMD_INIT, HFI_VIDEO_ARCH_DX, 0);
+	if (ret)
+		return ret;
+
+	core->intf_ver.host_intf_ver = ((HFI_INTERFACE_MAJOR_VERSION << 16) & 0xffff0000) |
+				       (HFI_INTERFACE_MINOR_VERSION & 0x0000ffff);
+	ret = av1e_hfi_send_cmd_prop(core, HFI_PROP_INTERFACE_VERSION,
+				     core->intf_ver.host_intf_ver, 0);
+	if (ret)
+		return ret;
+
+	ret = av1e_hfi_send_cmd_prop(core, HFI_PROP_CODEC_CAPS, 0, 0);
+	if (ret)
+		return ret;
+
+	av1e_vpu_host_int_req(core);
+
+	return 0;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_command.h b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
new file mode 100644
index 000000000000..79953a1dd904
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_command.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_HFI_COMMAND_H__
+#define __AV1E_HFI_COMMAND_H__
+
+#include <linux/types.h>
+
+struct av1e_core;
+
+int av1e_hfi_send_cmd_prop(struct av1e_core *core, u32 cmd_prop, u32 payload, u32 sess_id);
+int av1e_hfi_send_sys_init(struct av1e_core *core);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
index b9be449b1366..cb9864ec26a9 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_defines.h
@@ -16,6 +16,84 @@
 
 #include <linux/types.h>
 
+#define HFI_INTERFACE_MAJOR_VERSION			3
+#define HFI_INTERFACE_MINOR_VERSION			0
+
+/* HFI_HOST_FLAGS_* (hfi_packet.flags, host to firmware) */
+#define HFI_HOST_FLAGS_NONE				0x00000000
+#define HFI_HOST_FLAGS_INTR_REQUIRED			0x00000001
+#define HFI_HOST_FLAGS_RESPONSE_REQUIRED		0x00000002
+#define HFI_HOST_FLAGS_NON_DISCARDABLE			0x00000004
+#define HFI_HOST_FLAGS_GET_PROPERTY			0x00000008
+#define HFI_HOST_FLAGS_CB_NON_SECURE			0x00000010
+#define HFI_HOST_FLAGS_CB_SECURE_PIXEL			0x00000020
+#define HFI_HOST_FLAGS_CB_SECURE_BITSTREAM		0x00000040
+#define HFI_HOST_FLAGS_CB_SECURE_NON_PIXEL		0x00000080
+#define HFI_HOST_FLAGS_CB_NON_SECURE_PIXEL		0x00000100
+
+/* HFI_PAYLOAD_* (hfi_packet.payload_info) */
+#define HFI_PAYLOAD_NONE				0x0
+#define HFI_PAYLOAD_U32					0x1
+#define HFI_PAYLOAD_S32					0x2
+#define HFI_PAYLOAD_U64					0x3
+#define HFI_PAYLOAD_S64					0x4
+#define HFI_PAYLOAD_STRUCTURE				0x5
+#define HFI_PAYLOAD_BLOB				0x6
+#define HFI_PAYLOAD_STRING				0x7
+#define HFI_PAYLOAD_Q16					0x8
+#define HFI_PAYLOAD_U32_ENUM				0x9
+#define HFI_PAYLOAD_32_PACKED				0xa
+#define HFI_PAYLOAD_U32_ARRAY				0xb
+#define HFI_PAYLOAD_S32_ARRAY				0xc
+#define HFI_PAYLOAD_64_PACKED				0xd
+
+/* HFI_PORT_* (ports are not used) */
+#define HFI_PORT_NONE					0x00000000
+#define HFI_PORT_BITSTREAM				0x00000001
+#define HFI_PORT_RAW					0x00000002
+
+#define HFI_CMD_BEGIN					0x01000000
+#define HFI_CMD_INIT					0x01000001
+#define HFI_CMD_END					0x01ffffff
+
+/* HFI_VIDEO_ARCH_* (HFI_CMD_INIT payload) */
+#define HFI_VIDEO_ARCH_LX				0x1
+#define HFI_VIDEO_ARCH_DX				0x2
+
+#define HFI_PROP_INTERFACE_VERSION			0x06000002
+#define HFI_PROP_CODEC_CAPS				0x06000003
+
+/* struct hfi_header */
+struct av1e_hfi_header {
+	u32 size;
+	u32 session_id;
+	u32 header_id;
+	u32 reserved[4];
+	u32 num_packets;
+};
+
+/* struct hfi_packet */
+struct av1e_hfi_packet {
+	u32 size;
+	u32 type;
+	u32 flags;
+	u32 payload_info;
+	u32 port;
+	u32 packet_id;
+	u32 reserved[2];
+};
+
+/*
+ * A single-packet HFI message: header, packet, then the payload.
+ */
+struct av1e_hfi_pkt {
+	struct av1e_hfi_header header;
+	struct av1e_hfi_packet packet;
+	union {
+		u32 payload[16];
+	};
+};
+
 /* Queue indexes in the queue table */
 #define AV1E_IFACEQ_NUMQ				3
 #define AV1E_IFACEQ_CMDQ				0
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
new file mode 100644
index 000000000000..2e876e478b8b
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -0,0 +1,96 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * HFI packets.
+ *
+ * Every packet is a struct av1e_hfi_pkt: one hfi_header, one hfi_packet and
+ * the payload. The layout is defined by the firmware and must not change.
+ */
+
+#include <linux/string.h>
+
+#include "av1e_core.h"
+#include "av1e_hfi_packet.h"
+
+#define AV1E_HFI_HEADER_SIZE		sizeof(struct av1e_hfi_header)
+#define AV1E_HFI_PACKET_SIZE		sizeof(struct av1e_hfi_packet)
+
+static int av1e_hfi_build_pkt_header(struct av1e_hfi_header *hdr, u32 size, u32 sess_id,
+				     u32 *header_id, u32 num_packets)
+{
+	if (size < AV1E_HFI_HEADER_SIZE)
+		return -EINVAL;
+
+	memset(hdr, 0, AV1E_HFI_HEADER_SIZE);
+	hdr->size = size;
+	hdr->session_id = sess_id;
+	hdr->header_id = (*header_id)++;
+	hdr->num_packets = num_packets;
+
+	return 0;
+}
+
+static int av1e_hfi_build_pkt_packet(struct av1e_hfi_packet *packet, u32 size, u32 type,
+				     u32 flags, u32 payload_info, u32 *packet_id)
+{
+	if (size < AV1E_HFI_PACKET_SIZE)
+		return -EINVAL;
+
+	memset(packet, 0, AV1E_HFI_PACKET_SIZE);
+	packet->size = size;
+	packet->type = type;
+	packet->flags = flags;
+	packet->payload_info = payload_info;
+	packet->port = HFI_PORT_NONE;
+	packet->packet_id = (*packet_id)++;
+
+	return 0;
+}
+
+/*
+ * Build a single command or property packet with at most one u32 payload
+ * into @scratch. The packet is queued with av1e_hfi_cmdq_write().
+ */
+int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			    u32 cmd_prop, u32 payload, u32 sess_id)
+{
+	struct av1e_hfi_pkt *pkt = (struct av1e_hfi_pkt *)scratch;
+	u32 pkt_size = AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE;
+	u32 payload_info = HFI_PAYLOAD_NONE;
+	u32 host_flags = HFI_HOST_FLAGS_NONE;
+	int ret;
+
+	if (!scratch || scratch_size < sizeof(*pkt))
+		return -EINVAL;
+
+	switch (cmd_prop) {
+	case HFI_CMD_INIT:
+		payload_info = HFI_PAYLOAD_U32;
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED | HFI_HOST_FLAGS_NON_DISCARDABLE;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
+	case HFI_PROP_CODEC_CAPS:
+		host_flags = HFI_HOST_FLAGS_RESPONSE_REQUIRED;
+		break;
+	case HFI_PROP_INTERFACE_VERSION:
+		payload_info = HFI_PAYLOAD_U32;
+		pkt->payload[0] = payload;
+		pkt_size += sizeof(u32);
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	ret = av1e_hfi_build_pkt_header(&pkt->header, pkt_size, sess_id,
+					&hfi->curr_header_id, 1);
+	if (ret)
+		return ret;
+
+	return av1e_hfi_build_pkt_packet(&pkt->packet, pkt_size - AV1E_HFI_HEADER_SIZE,
+					 cmd_prop, host_flags, payload_info,
+					 &hfi->curr_packet_id);
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
new file mode 100644
index 000000000000..47d7c33c7f76
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_HFI_PACKET_H__
+#define __AV1E_HFI_PACKET_H__
+
+#include <linux/types.h>
+
+struct av1e_hfi_data;
+
+int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi, u8 *scratch, u32 scratch_size,
+			    u32 cmd_prop, u32 payload, u32 sess_id);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
index dc2c8a4216c0..f05813f73c68 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
@@ -23,10 +23,66 @@
  */
 
 #include <linux/dma-mapping.h>
+#include <linux/slab.h>
 
 #include "av1e_core.h"
 #include "av1e_hfi_queue.h"
 
+static int av1e_hfi_queue_try_write(struct av1e_iface_q_info *q, const u8 *pkt)
+{
+	struct av1e_hfi_queue_header *qhdr = q->qhdr;
+	u32 pkt_size, read_idx, write_idx, empty_space, new_write_idx;
+	u32 q_size = q->q_size;
+	u8 *qstart = q->kva;
+
+	pkt_size = *(const u32 *)pkt;
+	if (!pkt_size)
+		return -EINVAL;
+
+	read_idx = READ_ONCE(qhdr->qheader_read_idx);
+	write_idx = qhdr->qheader_write_idx;
+
+	if (read_idx >= q_size || write_idx >= q_size)
+		return -EINVAL;
+
+	empty_space = (write_idx >= read_idx) ?
+		      (q_size - (write_idx - read_idx)) : (read_idx - write_idx);
+	if (empty_space <= pkt_size) {
+		/* No room: ask the FW for an interrupt once it reads from the queue */
+		WRITE_ONCE(qhdr->qheader_tx_req, 1);
+		return -ENOSPC;
+	}
+
+	/* There is room, the FW need not interrupt the host when it reads */
+	WRITE_ONCE(qhdr->qheader_tx_req, 0);
+
+	new_write_idx = write_idx + pkt_size;
+	if (new_write_idx < q_size) {
+		memcpy(qstart + write_idx, pkt, pkt_size);
+	} else {
+		new_write_idx -= q_size;
+		memcpy(qstart + write_idx, pkt, pkt_size - new_write_idx);
+		memcpy(qstart, pkt + pkt_size - new_write_idx, new_write_idx);
+	}
+
+	/* The packet is written before the write index */
+	wmb();
+	WRITE_ONCE(qhdr->qheader_write_idx, new_write_idx);
+
+	return 0;
+}
+
+/*
+ * This does not ring the doorbell; callers raise HOST_INT_REQ once after
+ * queueing all packets of a command (e.g. av1e_hfi_send_sys_init()).
+ */
+int av1e_hfi_cmdq_write(struct av1e_core *core, const void *pkt)
+{
+	lockdep_assert_held(&core->lock);
+
+	return av1e_hfi_queue_try_write(&core->hfi.queue[AV1E_IFACEQ_CMDQ], pkt);
+}
+
 #define AV1E_SFR_BUFFER_SIZE			0x1000
 
 /*
@@ -61,6 +117,12 @@ int av1e_hfi_queues_allocate(struct av1e_core *core)
 	if (!hfi->alloc_kva)
 		return -ENOMEM;
 
+	hfi->cmd_scratch = kzalloc(AV1E_HFI_SCRATCH_SIZE, GFP_KERNEL);
+	if (!hfi->cmd_scratch) {
+		av1e_hfi_queues_deallocate(core);
+		return -ENOMEM;
+	}
+
 	return 0;
 }
 
@@ -105,6 +167,9 @@ void av1e_hfi_queues_init(struct av1e_core *core)
 	hfi->sfr_buffer.kva = hfi->alloc_kva + qinfo->sfr_offset;
 	*(u32 *)hfi->sfr_buffer.kva = qinfo->sfr_buffer_size;
 
+	hfi->curr_header_id = 0;
+	hfi->curr_packet_id = 0;
+
 	/* Queue headers must be visible before the address is given to the VPU */
 	wmb();
 }
@@ -113,6 +178,9 @@ void av1e_hfi_queues_deallocate(struct av1e_core *core)
 {
 	struct av1e_hfi_data *hfi = &core->hfi;
 
+	kfree(hfi->cmd_scratch);
+	hfi->cmd_scratch = NULL;
+
 	if (hfi->alloc_kva)
 		dma_free_attrs(core->dev, hfi->alloc_size, hfi->alloc_kva,
 			       hfi->alloc_daddr, DMA_ATTR_WRITE_COMBINE);
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
index 6ecdc09eb102..b0169984bab2 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
@@ -11,5 +11,6 @@ struct av1e_core;
 int av1e_hfi_queues_allocate(struct av1e_core *core);
 void av1e_hfi_queues_init(struct av1e_core *core);
 void av1e_hfi_queues_deallocate(struct av1e_core *core);
+int av1e_hfi_cmdq_write(struct av1e_core *core, const void *pkt);
 
 #endif
-- 
2.43.0

