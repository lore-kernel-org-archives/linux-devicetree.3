Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392260;
	b=PmNd9pn71TOaIr0UrGEBVE9/4w0MOww9F2CfW+PI/6GhCmIsfxWu+iZIJfgBZz81Fhs2
	 sj9+UPciI/P+1wnwl9eGoYUrEmiMq7g0lmZk1fnXXpk9BHAc28I8/aUwQGn9t/N2hJg5h
	 onOMVyx+O91uhRqDagRd7HGonXdN20vUoNSH//kXD64DcxMnFYfzv8HP7m+0ExtC5f1UB
	 xa+yKdLjlGAaeh09BZucJLAuATlh65u5sVmaHVyKtJ+O+7LIYpyUJvnN9Qjfk9BjKFHzg
	 hlU/33/nEauvnediYS56/edQTp9F+E6LxvqVzJFZQUZlDgjt8m98bNseCVPx6+2h7Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
	b=mSU2jgRc97lSIZgaZkwrklnC9cfqAzukeJJnzwik+HgnejkGbATJiKiOs9cBdIcj4776
	 ccu8QD0b/QeA2QuLk72rKwHHB10omJ9OBi04ei+CMyMQCJnHs5noM2WXg4Cn4VhNO/4Tr
	 GNd3SiGklDh/AqgKtCmhat9Hl+3VJ4j+H4+nqgbHwwSLnYi+JV1ntDeP4BNttaNzaOvpf
	 BeTmjpUBq2HGCm6ShkqB0Hfyr6yER7kfJ/3KBuL3HG+Z24lGlB0er4/OtiQWYSCjfp45t
	 E8vwU0Z/D2FoHY/rRwRbp9aD3FevJ9z2eqQy+GT1ZpleWAf2DY1hHwIdbJAS9fGAjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJqRfyKv;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B30606A329
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B30606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJqRfyKv
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so978904b3a.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392258; x=1797997058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=UJqRfyKvoC40Fhir8B/1G9y8mparmmzuGKcR4jE0hdJTjRQBIbPMKlhxN7kFcRd2s/
         AvV1sLPiSpa/FG7DP+BbBjEWsxrGSYsm0HmPCHEAlsUJDG5Uw5t7VS6fdaaGa1pWHujq
         AINgOkA/kQkUKfHVYbOJa1AQz5/LQAMqvPmoq3HrVXnWfcQXkd1oVkyjDyV0By4CmXMw
         7QxOpy3SJAZ5s/KD/VZ71SjzbTsdt65MvCaB7FmzQW9KWc/+/JVXXH32owA3sC/iOovq
         qTzKb5wi9+Mz5jL/JCUfrSRPW7M1vywtH/kpTU0bkZbX1rZTOuVMPb7qxmPVUM/ixYw9
         W+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392258; x=1797997058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=vfz1caip3u9KH2lCfVC5oGGl7KVrATj1V0RgMSATNFe4xRqQGTt5H4p/Jy5mhS0cy7
         FMqWbcvCHZhY2jlwwsckLoWC2Tg/aBYn2euDAno/FRIKpqhYqoS3KWnOXPzW9pZS3nUd
         FtX/FngTfU07GDdksUKYdHHhSgwzGm1FkJQTX3KbHQwAz0OWBlgcEXhiwfKwq0q9VMi/
         vLd5Ejr6iKmrJLTQqdDVH1MsSKkcSblrYzrHrqODisiNi2YqpX1WyK5Rczypjs/PA+Os
         02hr22dqyT0o7547LYiqQF4yAZvN0gS+PSGvnASBy+AzOVOz/tkPCDbYhEtNbKv9HuSc
         V1Ag==
X-Forwarded-Encrypted: i=1; AL+hErGE2k/oCmbdNZH+tQ0NK1U1lhiUE+PLeRZYGL/bhicULTeJSAnDQiTT02aZyAWv9Rdvhp5xZm1tSZgi@vger.kernel.org
X-Gm-Message-State: AB4q+uELk03S5xTvPwI/1ns5SkcM3Ezk1kaCuq/yNiw4YBp7XbC9LmZ+
	wVE9o22CVNKQm6vJFhdQ3s24m2VcMExqjZqWldNHuvIPX186OHLTLsyt
X-Gm-Gg: AZFdTZd7T/mnQ+chsy/gJusY7vCt7HasMb0dBiyTeWkSBMTib6p2KN/JtHm7CeAFLPF
	3xpg3vPunWDkeirN1DIiET/VkloE8ETEX4G4VLvyeoJyfPm8ZHQ+Bm8JU68ZCsjmuE6PI9csSbS
	KfeLBv+ENYnhldFmpwTgps0IGt4aNr3zHvyqQTh39Ku6mZXkRBIXsAJUQjOoSMCjx+VEcmbU0K9
	b8XbivFm5FQ05ZlhWqlKXsfWpqkBN4n3Z+S+c2XmMCiWO0BQtrXB0p5cXOv4Tna7AlfqGa5SMv7
	vdYtTfwcYva+cmf92LrnrV7A/yd53gbY31I6b9Y4EdwfiQa2uXvLGJVjvgDDtYVKhhWMvZswcbW
	inrCy9Fywu8z/ARV5HVhdAaDrOe/YARkc6FIeY+orZISK2QAVEmWOvlLu3sj+8RjCFAh01eyRWD
	m8LgjGMEmm+vls/XleMKPAFdbPeDGO/aKRRiZJymVsFoLPqJ/ZE41CcsF3z14XrrhNTNTqEQHwQ
	Kq3fisx+u3tb0JHs7W4gnx07vi788k/SuSkbXx8p03whdaFiCzlKH4nnTOB+Xip2yHSG6e0zhLL
	2MRC2PSCrxIxrpfBk7PZK9ElBbEHAnWG0V4O0GLTw6K4X1RmdsjHQlJFt7aiguubsXXf
X-Received: by 2002:a05:6a00:1819:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f08d6c5616mr935634b3a.35.1797392258079;
        Tue, 15 Dec 2026 19:37:38 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:37 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 3/3] ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
Date: Wed, 16 Dec 2026 09:06:59 +0530
Message-ID: <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The SWVIC address and Cortex-A7 interrupt routing are fixed by the
AST2600. Its SSP also has fixed SCU controls and can use two of the
doorbell channels for queue notifications.

Leave the SSP disabled until a board supplies a dedicated DDR window
and opts into SSP ownership.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..3b2e66c2460e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -72,6 +72,35 @@ timer {
 		always-on;
 	};
 
+	swvic: mailbox@1e6c0000 {
+		compatible = "aspeed,ast2600-swvic";
+		reg = <0x1e6c0000 0x80>;
+		interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+	};
+
+	ssp: remoteproc {
+		compatible = "aspeed,ast2600-ssp";
+		mboxes = <&swvic 0>, <&swvic 1>;
+		mbox-names = "vq0", "vq1";
+		aspeed,scu = <&syscon>;
+		status = "disabled";
+	};
+
 	edac: sdram@1e6e0000 {
 		compatible = "aspeed,ast2600-sdram-edac";
 		reg = <0x1e6e0000 0x174>;
-- 
2.47.3

