Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555280;
	b=LH4BupYEq6h5sURuflZry0x42epCbXIQ6RkJnTVsWJ7bNcmNQAzavpIrLu7knQfpb/21
	 YkpzqcaQIOUl2wozMrmEkKbAk7x737COS+1a9bYHG7ggrbxFRaSZfSKep8YqNK7PZ1zWd
	 joKOwea6BRXwdrfUgclUngk2llhQlaDrmC3ZiuErhsONI1RgSBRkXeCRtleeCJvN5jz6A
	 6v1Ger8La2lP3fuXiAev21QkndxLEuiBn+KdMtxdsAiSYkuWuTIfg3Eb7h0su7X1mPHZ8
	 Ubu9oTOTwKMvEKhdDkR3fySFN1VrptnTRn+Vjsg4FZqbjn5kSwQy/wpP88DRPBqc8sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
	b=IvTQdY5kitUHp1Ad3qfTI+eqnuH07pJI/U6Uw0d0dt4l4WzphX2Vo3ov1uQcR64sFDLn
	 TVHBnXPE66OHjpBlf7aI7oORQIgAeByPSb+B5ZboerZJep9NCJfz7Nnv02iTDtkSw8+0d
	 HkZAZMaN3nwZWAyhR1rrFl0tukXA4oC/9Aq1xVsdVonagLsinRhreNWjcefxL6WiMlRm8
	 IV8CV1zwLez1IezN0o2njHXCk1bUy/g8GXj9TMuNZiqM5Tzp5E/BroflqeyoEZMw9jMsP
	 kNGxnO8g01tpCl1uKnCElYBCxPQPjiY8lpqLFYs+lpJfv2QV1Yb2s/IRTLTCSl6gf/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvE3e5zN;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC69A606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC69A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvE3e5zN
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13206175e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555278; x=1798160078; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
        b=BvE3e5zNKBo/j0uDEFZnbn3mEAIdJi7/Lr9egxYbhU5NKlRZrOk1MS1KcJZLyntDWx
         G41XvZYeTWZ9NLbAtKhCTkJ5hCvSECHcq5/9RRBW5wiybDN1wb9WStxXkTQT9n50UAqH
         vZvf0iBrzKa4LkPkc3diu0QlDz+ZVKp7aI9RRdosWUMx0PtEjRDfTl/87g5D6jJ3m3G+
         GCnDvPsGWGEJvB8QaCg9eXxUxRnGkUlf2PiVsOCDGMYEysTjXKMv6uRh9KbD/0whk41W
         S2ZFNtoCJbcmmj2Vrv2PFcS8uYgwsuPhd2YbqMQ7pzNFpJHTiK/8E0NB1MnOx7MIe841
         zKnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555278; x=1798160078;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YnBhrVPucG9BARhuu6/3xqjoi9b/EkL6kOX1VI/002Y=;
        b=s6Ga6/6XfwfyCnh0bgJRy2qlWBoBFVPzNUoS8GgbE+FE0T/gdXxruMihjoTvuQKeJA
         WBy0fyDQZr86GNhvKk+8B1nt6cjVkNvKgqITMkiAiAUgA47ebbfJqy2FWLdoQbe1es/p
         h61SBUcDaH6KLEebkpuSHvvl9RWDuj/Kzd+eJEkX5KjjVH+GraKvMLCgub5kPMGx35Xa
         ttYu7hKT719lyntAX38zeC905mTx8Ez/10AugP+f7xpMDt7lSrlV4ZndpGy0Zp3ZT4kV
         PFLbkxS94i+KDqA3LU7RRMUoL5EJDDagekXHZuoQ4LQ9eDvcVUeJpbYvR0g5La89GPdO
         rreA==
X-Forwarded-Encrypted: i=1; AL+hErGMguZK30iS0alkYgzP1Xoimkp91ZsyyjbU/isHLXswZRx44M6/pWlMMCrKmh5GVmIeYDadNoN/NdOs@vger.kernel.org
X-Gm-Message-State: AB4q+uGXbsnzRIVsrhByeh2VNz3T0wsRfrBhdWNIRiX5+vsx4qiD9AWG
	QbFV3vzPqOlbcgIUkt6fJapqzgoFajmmbc3sKDStSPn83z6sFK7azM78Eyw0Ju/V
X-Gm-Gg: AZFdTZd91NDSVPD2GyPQ/EqVuxeNdPqLA2EgfG61DxcOVZMR6gATxqCdWM21Qs1nx9F
	nCv0avoNsFlLGzkdLj5kGUr/YC4WD6/4qAM2i7ap3FbZltn3yoD6ilWrEV+HNqT075GaPBCLiOu
	IOYlvmlxK1xbaaNqw5i416KlZXDYtFXYvtMtzsUvlkogLpMAgGItdmAXCSFufl5xExHdHu+qwTi
	JgShEVHkwC6kXSa4zhGwikDK9voRMoDvzYAq4hTCt7piflPf/wf+gVm/j+rbpxqWsSJa99h4IhQ
	ZgEEbdkOVjpLxY29EafDyhScG9Oy+U2xDYnbLXm3o3kkZwFRcLc/W+iJPznGDg7FDM0PZjFrjMx
	ZXfL8qOj7hgbo5vjPlmigK+a2jqEq12USlqMY+CHmOfQf9w4qGtvRCiLY/vTvzMUdMSlcZGLIIP
	Ya3OQqGjtheA+jb0VA2gBVWeRmFOaIowvD29Y1Duy8Inhw8A1zgXJQ2HPi56p2XH4Zx3mRbHPBg
	NT521+Mj+jL1tiwgw19rmBavV+ogJEcCqgNK+eRNxRFjJt9QfRn1b0LQ+Pr9hmc1Q+HWCDh/79N
	YMfK2pmas53ox26qD1sd0hhWpFAzOL39rSy6yoEoyjAjzxr5prqchcHhHzQMDNcigWCUoid3cjM
	14QdK+g==
X-Received: by 2002:a05:600c:4e12:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd9e0aedd3mr63583935e9.5.1797555277965;
        Thu, 17 Dec 2026 16:54:37 -0800 (PST)
Received: from [192.168.1.7] ([148.252.128.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c673sm15075451f8f.26.2026.12.17.16.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:54:36 -0800 (PST)
From: Dale Whinham <daleyo@gmail.com>
Date: Fri, 18 Dec 2026 00:54:50 +0000
Subject: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with fused-off
 cores removed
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
Message-Id: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBQFr0K6tqa/QCWuuIdxUdoP1AglLTYYw
 t1tcaGJcTnJm3kr8egMenLOVuIwGG/sGCE/ZET1cuyQGh2ZcMYFAAfqJwC6wESBKeuQosKcSVY
 IjSWJ1uSwNctevFzf7B/NDdWcMmnRGz9b99wvA6Td/3oACrRsUVcKq0KoU90N0tyPyg4k1QP/+
 JyJX59HPwcpuGbYlKz69rdtewFFDuYMAAEAAA==
X-Change-ID: 20261121-sp11-x1p-10core-ece30a046de5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jizhou Tong <fqwqf@fqwqf.xyz>, 
 Haipeng Lin <jimmie.lin@gmail.com>, Dale Whinham <daleyo@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797555291; l=3209;
 i=daleyo@gmail.com; s=20251214; h=from:subject:message-id;
 bh=nKgRiJXTqkX/4v+Inrewkqu2N1ODFHnSgIfyCXGUmus=;
 b=3w0v29A3tVBWskTpDi0IR+A8c+YzwJ1ZgcUaKCoQtAQmtp2IL10q61PovwJBCkqmN5V1Fz/QP
 2PLBseuKHWpDJ+h5kmyyzvGJ+PiewfMkOsjpIv6udNepizivouTVnTY
X-Developer-Key: i=daleyo@gmail.com; a=ed25519;
 pk=M4mvgx1TB2TniKaedTDsO3PbLKgFosJuegXRXPbn2Ds=

The 10-core hamoa binnings (e.g. X1P64100) have the last core of
clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
them via PSCI fails:

  psci: failed to boot CPU7 (-22)
  psci: failed to boot CPU11 (-22)

They also show up in the cpufreq policies' related_cpus.

Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
their idle power domains and their cpu-map entries, and use it for the
Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
can be deleted by reference.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
Signed-off-by: Dale Whinham <daleyo@gmail.com>
---
Changes in v3:
- Rename x1p64100.dtsi to hamoa-10core.dtsi (Konrad)
- Collect Tested-by tags
- Link to v2: https://patch.msgid.link/20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com

Changes in v2:
- Label the cpu-map core nodes in hamoa.dtsi and delete them by
  reference instead of by path (Konrad)
- Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
---
 arch/arm64/boot/dts/qcom/hamoa-10core.dtsi             | 14 ++++++++++++++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
 arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi b/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi
new file mode 100644
index 000000000000..106ba41c8ae1
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/hamoa-10core.dtsi
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
+ */
+
+/* 10-core hamoa binning, the last core of clusters 1 and 2 is fused off */
+#include "hamoa.dtsi"
+
+/delete-node/ &cpu_map_cpu7;
+/delete-node/ &cpu_map_cpu11;
+/delete-node/ &cpu7;
+/delete-node/ &cpu11;
+/delete-node/ &cpu_pd7;
+/delete-node/ &cpu_pd11;
diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 48f47aa6ba3c..02e1e2c80c3d 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -250,7 +250,7 @@ core2 {
 					cpu = <&cpu6>;
 				};
 
-				core3 {
+				cpu_map_cpu7: core3 {
 					cpu = <&cpu7>;
 				};
 			};
@@ -268,7 +268,7 @@ core2 {
 					cpu = <&cpu10>;
 				};
 
-				core3 {
+				cpu_map_cpu11: core3 {
 					cpu = <&cpu11>;
 				};
 			};
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
index d96202e2afc6..93bed167157f 100644
--- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "hamoa.dtsi"
+#include "hamoa-10core.dtsi"
 #include "x1-microsoft-denali.dtsi"
 
 / {

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261121-sp11-x1p-10core-ece30a046de5

Best regards,
--  
Dale Whinham <daleyo@gmail.com>

