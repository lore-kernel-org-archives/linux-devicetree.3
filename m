Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567335;
	b=StrL8pJtEGuiQpksajcdGXvLlN1nepjwH9qHEBR7DQ/tKbuegCtx8jGJqJJkrwfhahc/
	 CuZNyttuM5uzJvWyX7CoW03aLWoUjYATejMMbqb2Tiipie+EpnYWwdRFSANCCSIHd+yin
	 NJtDEq1zi0/UXFM5zZvUrfdGX29svePN94CQWxb1ljRlPvzo3RKA6hXHSAAV6sfS2jn5m
	 16rpQ63uDDa8jEN+73QX9QUtMhnw0PQHnaWxusxZd56W+LvOsNLQ+YhH2k+O0XIlT+yZ5
	 0GZmVEGLDVi5coZEFQVpz/IVNE1MgJwaQ1IDcctkAHulwqNn+9EqrTGskT4sCcelt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dOpW4HoWPLfQr7F9qIciUCvYojrGCIkA1xEaEQ7gnhw=;
	b=GOATxOPszjcODDfVnk2h1lW04Fdy6BYZQOr6vs/9tcP1FPSOQ8T8bJZWbCbSjJvdxxbT
	 OlTnvK4sVC5kySytYojFuBL4AcUhlMxZ7KNHrUHA93ua49xXGbLa5gCnVl+e4w1C0ysbh
	 URHXIgYEJe9BLQTefJnuMUDzfV7agO4maEOAWyBiHPZNjixumYd0plHBe1fPmMPB8+bm1
	 ySuyGIPvDEjYiCUjK0C73h3jYBS6cRpU0nFdFsDNQo9AJSC1S4JXcRrSNwQ9GktlLRiMo
	 Q7xMUnTMWx16+XleGEjM9ybt0l52/UE3cvNjc0nu7/Fj06f4dIwWcjOpGf1Jnx3M6Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuAzmmrx;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96BF606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 14:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuAzmmrx
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1355684f8f.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 06:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567333; x=1797172133; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dOpW4HoWPLfQr7F9qIciUCvYojrGCIkA1xEaEQ7gnhw=;
        b=cuAzmmrxmDK5/Iht8U5veprAw4MZnohiJT4GeZ/4MsCyM9viU6jDEhX6qB4VUXq6S2
         pLebA+uupU05OMWh62eGlQBJKuUg+Vney0djUWbCNcCtLYlhOAZX4epgmDX0/Jx75ohi
         9ZbgqG6lEQdSeoIB1x8oAS5KJa0e25p/e1G57X2xyG9ALx3iDlXdycRDVYhyR1NMdy8t
         NQPk3I6yIInURhTEfm1Q/JTerDKzXTk6VYfvZMyc0JmLLSxMUuBiKKjatj9YnzDoFsX5
         5bKFcL627Z/nFFlMezl70LOixp+0Jf3wP/dSX5M+WgdYFYeX98MHjCNCAf03iWUbj9Gb
         IWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567333; x=1797172133;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dOpW4HoWPLfQr7F9qIciUCvYojrGCIkA1xEaEQ7gnhw=;
        b=O2t/axXuCJHwc6PEfkY5UZOeEdrm7eWidPhveEmicYdxLgmpVCCFEKyOZKJ0t3531G
         8KuaX8QHgyPwY4LgJKL5aqX4cdrph3YkNSrBp7Ecaz3n+o4bmADry9JKJd97dIfObcCi
         XbNe9VO3QtZzcUXi9Qw+N8YdxVuZGj5Edr79C9Q20TCpqYuGR4avB7kiqEkk9SNSZ1Ae
         pivSM7Ufaz2YrAQOoskMLbfomNmT3ut0I8pltR8RQZy93qbeM0bGse03YibeehPjMEbv
         G4csTe6BtPx6uHoc6bu3fpF6FKMMUg1+LtJRJOHlNLD+8I3DlKWjYC4Rre4cgm1EDQFc
         o4Tg==
X-Forwarded-Encrypted: i=1; AL+hErFN9vEXzhwD5iPuEi+AI0Xctx/i54kl3Akj0BYNJbtO2w8TFW2Dxa1ehcnVYwoH0oWwpjXMtbSa33Fc@vger.kernel.org
X-Gm-Message-State: AB4q+uGe3pz2MVBf0DceUe/1/qQaSyviRBGeMdI1a41QJpN0W8JqoH5B
	eQhxvobEttGcDYrJXQKAWWt4i/tuu3A1fbE9EnvgVpC32xNvhTpZSdmF
X-Gm-Gg: AZFdTZd4R3SVojTNvl3D3eLcSayb8svBen/EME7FN+VT2Bpzszpf1Ww41JqSWKtotyV
	W9Z6K8HinNtHXeAxPPbGQ9FI9IDso//r9AntRb6U1/3me95/VqG07a+kGMWgBu1Rl9JYctUB7/p
	cvV2qaGRSsiLn+V297QC2SVAhpUfb+ESq5kjCcRgnS+orP94oVEpUgdoFCATM3wLH21ZFBupsvd
	UoGZv9Aq05UG7lnBD5z2brRRklH2tgY5I8zx+e7m/ZZxVev/I/5pItfs1wTDG+3S/bVtgWusmmv
	egD352UNrhrt9JT0pxLlTXdCxaggAQvc/ll+r7WTB6RY4pDb3RGKxt2mbw6bZBSG7P0+pDYxj8+
	2BwjsyAu0WbbHUwd0BUf834JU5I807OcEGyltgiDYIMR9FXdmc7QU8SkAxEtKe3Lk4gqDnuZLvW
	ksUO+ooGxtj/qZtYXUyIiHNKobM5d1JyJSFMzqUzP9uMrkSw+N9XrhMFo5PrDjssX3V98FDVumC
	eLsu8fPlBtfx9f7BcVOd7JKVsQFKfQIZ4ke+CrvbDlolctEX+UfLFx+uc27hr1VbVSahuOnqZdt
	NjkDm0JpIXWsn964fVf7YOyslyNyTIbMswSw1KQIniawhTfypIE/p0ysmk+BRj0e6r75GWuet0t
	vdK4/HQ==
X-Received: by 2002:a05:6000:22c6:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4d1e9b20852mr16411548f8f.18.1796567332812;
        Sun, 06 Dec 2026 06:28:52 -0800 (PST)
Received: from [192.168.1.4] ([148.252.128.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm18281799f8f.53.2026.12.06.06.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:28:52 -0800 (PST)
From: Dale Whinham <daleyo@gmail.com>
Date: Sun, 06 Dec 2026 14:28:46 +0000
Subject: [PATCH v2] arm64: dts: qcom: Add X1P64100 dtsi with fused-off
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
Message-Id: <20261206-sp11-x1p-10core-v2-1-31a62d0eb508@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CQAxFr0K6tmY6AhJX3MOwwFKgRhgygwRDu
 LuAa5cvef/9BYJ4lQC3aAEvkwZ1/Qb2FAG3Zd8IarUxWGNTIksYBiKcaUAy7LygsFxMaeK0kgS
 21eCl1vko3osfh/fjKTzumd1oNYzOf47LiXbvf30iJExqqTKWLE75mjddqa8zuw6KdV2/oqW/V
 cAAAAA=
X-Change-ID: 20261121-sp11-x1p-10core-ece30a046de5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Dale Whinham <daleyo@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796567331; l=2852;
 i=daleyo@gmail.com; s=20251214; h=from:subject:message-id;
 bh=QGST03WBMLSrIIHZJi0UWxjlpjiv+nSQNQDmeyYAjNA=;
 b=x5CRoaxLFUCMlq/TN0N/Pml60gERgDFIso/M6cB38YJVDIrqNz0rvC4wq+pV+9l/yAxUMECD8
 TN07dRq9ZLoCfadOU+RRrRumYEioj7rfqz0CtaWlEu73PETmBRhPB79
X-Developer-Key: i=daleyo@gmail.com; a=ed25519;
 pk=M4mvgx1TB2TniKaedTDsO3PbLKgFosJuegXRXPbn2Ds=

X1P64100 is a 10-core binning of hamoa: the last core of clusters 1 and
2 (MPIDR 0x10300 and 0x20300) is fused off. The Surface Pro 11 LCD MADT
marks these two GICC entries as disabled, and booting them via PSCI
fails:

  psci: failed to boot CPU7 (-22)
  psci: failed to boot CPU11 (-22)

They also show up in the cpufreq policies' related_cpus.

Add an x1p64100.dtsi on top of hamoa.dtsi that drops cpu7, cpu11, their
idle power domains and their cpu-map entries, and use it for the
Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
can be deleted by reference.

Signed-off-by: Dale Whinham <daleyo@gmail.com>
---
Changes in v2:
- Label the cpu-map core nodes in hamoa.dtsi and delete them by
  reference instead of by path (Konrad)
- Link to v1: https://patch.msgid.link/20261121-sp11-x1p-10core-v1-1-5fed8ce846c7@gmail.com
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi                    |  4 ++--
 arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts |  2 +-
 arch/arm64/boot/dts/qcom/x1p64100.dtsi                 | 14 ++++++++++++++
 3 files changed, 17 insertions(+), 3 deletions(-)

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
index d96202e2afc6..cbe2c1a4adc8 100644
--- a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "hamoa.dtsi"
+#include "x1p64100.dtsi"
 #include "x1-microsoft-denali.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/x1p64100.dtsi b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
new file mode 100644
index 000000000000..6f3ffdcaf246
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1p64100.dtsi
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Dale Whinham <daleyo@gmail.com>
+ */
+
+/* X1P64100 is a binned hamoa with the last core of clusters 1 and 2 fused off */
+#include "hamoa.dtsi"
+
+/delete-node/ &cpu_map_cpu7;
+/delete-node/ &cpu_map_cpu11;
+/delete-node/ &cpu7;
+/delete-node/ &cpu11;
+/delete-node/ &cpu_pd7;
+/delete-node/ &cpu_pd11;

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261121-sp11-x1p-10core-ece30a046de5

Best regards,
--  
Dale Whinham <daleyo@gmail.com>

