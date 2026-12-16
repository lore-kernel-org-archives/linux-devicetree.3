Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451169;
	b=trScfPFntPFncsesNI4VhNpcWzPsZ14Uphxdjimi8C1c/uEcArXnTEqo1n9jTcEV2rDL
	 xcD8izNSulbu8PP4rN0TdDxQ/K5nFqaXB7WoNBk+Ev4vXpgxNVvS0m5l3c4mUwKEFtgOP
	 uzdvzfzljMu98ZqO549vzqu1pgc7ttJulsUCSZzQQRhEvcYbBH2xdGrl43KT5fRgo/x9V
	 XfDDkBliepoG+g1G1Ot5JboucDOKwcvzHytJeECvys6O2kkz/9RUhGxWjkQ6sLnuE5Cjh
	 7cf4gVtlDbpe8MNOYd5NKV1zN0WzLEoCglYgvsXMxNFGB7CO9wfVWZ1sJ2i5rfoeDbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=enOH5QCYWv9MDdl/GPn7+NVn3rGIkDfT06W9StAJ7gM=;
	b=a37ux1dQd/z4wvDef6DRgEfVwOcYxVOUMZv16sJpb1EoE2vFgc0ufv/DWXrGwvonkPkb
	 zUPwePPT/u5hwPiKmxOyUgcSvXafRYqfU3QwGwFPvYaKQD8pSaK8ju1nQGRrf3GFcxATm
	 QTSaQPctCY1G1sxgyDquijlCkU0NgTwPUWBLu56b2jiXXkhEuFqyHMv2tzurqUD6XbIYX
	 PNVakFKPmGklkVSCm2cDJn35U6kWVRJDxvohfHyfU1Rue4YbvBEiVqLI71gFvVpkF435U
	 /gtJjxuCaUMNyxKsiOTq1qTFJE8wFbhw4ZkNhpgGuzLSqge3zGh8FW1flfxEqSUuy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d0R30u/+";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60E3606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60E3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0R30u/+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so437415e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451167; x=1798055967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enOH5QCYWv9MDdl/GPn7+NVn3rGIkDfT06W9StAJ7gM=;
        b=d0R30u/+x8a5s7JD2YlhFOp7pjdBk9ZDWHWNLGlqcAHq7XIPZS2MmzZpGCVVJqs5at
         xnzZ8ly058M3C1rb21pT4sUvohb3MttOPRw4h0M+kmQJWPc6jI90tBBC7MicjFD34CKm
         qnsxT6K+xRYrPWojTT8Z8IENGZH6lWQjYi3T8Nmpp4fCmLKqCVPxOka4VRTSEtjbVUlg
         n7RtDJuw9vwvuUic5jOCARUHuhXx/2Sl87YCNROYxfzYVAcZfFn3AANW9o4ec6sRObvO
         oX29wFbaQt8tGyHG//Z4kO+sknnMLa76zSp7wSo3A/8bwRuQgBqDbDcP9cNj2E2GwBaP
         MnEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451167; x=1798055967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=enOH5QCYWv9MDdl/GPn7+NVn3rGIkDfT06W9StAJ7gM=;
        b=SI7/tKejF7Lr9i7abPPnOvdjg5lU8aGUfc835NfRVdbp6R17FDBmIp8ZMJfosjXYFv
         rJhpvlICvGjCwNf9VgJtO4yIv3dUdv5pBZ7JFoqIgeoMXWGwauHoVLsK3lP4sbhBRimb
         lKkPFkq8QYUgcBXcQCI+QHcEMei+o4bTNY9JOgJX53+eSFj6Qm1+1pKj4k9GPu8vbI0y
         bksLW608CGDL3FzNo2VjUpEE310BBOauEFolcRJsmG7QervmhHeZ5sC+rJtBFF2rAOib
         ICQtoBznPwSHB+TNXdTBp2quF2K+kWjyJrMXThXN9pEcB4FIG5Xyvha8x+lrH8BvjX/5
         aTOQ==
X-Forwarded-Encrypted: i=1; AL+hErG+plJaRYjusrzzv7g2/LO0lJBFnvVoJeMqe0UrPbbUvs/i9GMGzjO+Y7h3vrncDu78w0u0UC63IUVc@vger.kernel.org
X-Gm-Message-State: AB4q+uHv1EZgvuXAHXVMEqhqfMo2u8CrUCe/yrgWtkXRteuRjLubNd+t
	kGAHncQBJ3DYiLVPoCnmU44M3bzO9w77lbvlOKnRI0SoquSTFYgj4xxM
X-Gm-Gg: AZFdTZeVnkAhwzHIXUwgbswIJue+cmZFHrM6TygwLSGo7LKvvQVn60/ladIuvTrKW5G
	+cI+dkcRNbt5Z3nCU0px5+mUK7ETN8MngOmQ6tqk8iydBBSy6usdGgB4OFf1Kc3WI9FkIM+pw1a
	8DV+en4Fvmla1IMN3aJkELMPhp73HFwe5dIIFGQnQX3zUsGFxl31s0QOGWyDt0KazAWsQmr2TNy
	W5wdbcBi9TsSs3x2MdQYy6PACY+Jjqeb1vNeHeZL6oDZa6KcqBGKugygIQEMFm/grriRg8BEKeW
	6pEXwAVxucnl2zuC/HTWMwOhieIlJLCvajI6tG9HY6l2ZSV+J0L/s5XuXHovZRLWC45MQXtsSAk
	kNrhfLBMMi2QAnrAuaaJTmEVQONBMllFElp23Q27/tbKCzqzYFlTICcfnK7OI9Rldg0TtIKmCAl
	357pCVGPqZp/HFY9S6cgnu914V16sliGQgQvVnhvLJPtVusIOD9FDhEbDqJOQ+3fscm6HUTLMYK
	0VddqQSHz0bKcU5F2yM2TGd2xtkthW8L/ym40DtXxU8QXuux1OBRlvtpf6577a9teDAVBPSJ/1I
	/bk6qYCsLMmPzAO57aPfcFt14ot/0nXYhbhS4iPI7aV3XtoujYWb0fcUl/Dxgl4nHX4Yy/+YodA
	+5DMybfQLAIml7XCs7VyW2vrIDFQrFEoTqjp9prjSDq/xdTccDTW/L6qu6bqmwEM6I0HB9qOY9n
	26XI7rNHQk6drcJ9RQbD/QaUFoHKQ=
X-Received: by 2002:a05:600c:5020:b0:4bd:867b:6940 with SMTP id 5b1f17b1804b1-4bd92d08f74mr69355835e9.12.1797451166702;
        Wed, 16 Dec 2026 11:59:26 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec0fsm32242835e9.3.2026.12.16.11.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:59:26 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 2/2] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Add ISP and IVC nodes
Date: Wed, 16 Dec 2026 19:59:10 +0000
Message-ID: <20261216195910.3028043-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Enable the device nodes for the ISP and IVC that are found on the
RZ/V2N SoC.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
index 5daad7f37e3d..b7c8bed73a70 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts
@@ -277,6 +277,14 @@ raa215300: pmic@12 {
 	};
 };
 
+&isp {
+	status = "okay";
+};
+
+&ivc {
+	status = "okay";
+};
+
 &mdio0 {
 	phy0: ethernet-phy@0 {
 		compatible = "ethernet-phy-id0022.1640";
-- 
2.56.1

