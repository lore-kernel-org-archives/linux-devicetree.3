Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269017;
	b=Xapug+J7F8rvyKqLU9gS7fCOvpG/HrLSbTtGgX0BIafxEOlNnJ50Bm+yGG/+SL6aaz6d
	 /HceWh/V9hBUay4IteKCQXMLJ6jq1QAxm0qjRC/xs/QoiofJveRPIW6ewk9xFNQ64IfqE
	 LPiPRX2AkuwSzTySnkDyM1FnZkCCKQgwKUoG5KWq7XcdkhSNKWCyNoVS0PXrwhxFq8f+e
	 n5mdHDdy0a1R5js1HNqQWXw/8CBPtKZ5FDXBVfPtfj5ZsdlYBEf9bjla6UVnRvgUj7vmM
	 /sN1NSCfxwiZGL/iZcU4q9SjU2nh/A2Ws3/43TvxFXLAE2N+5zQ/IT5MMioCY7bDytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
	b=Cd/0mAtDzc9XyRW0gFM0S01uh6b2vRyy9oTQ0rH5O4N7C/WgO/z8lK24Mmwh7xOfLS1F
	 oY0kH7f96SAJL9lhx89HF79qZftJW97KHSGRzZdFGlqPzI7fRleHsWjotRiKO+duDLsbh
	 vBKvjsfMxw+HJiLM8kfJbKvv+nsHFoKlxxzSQ5QlGf8MUJ/B6tXOmjnv8VpuydaWo8cM+
	 j54fReGzFlChU8UXaI5NkRJJDEY5WwQhvFFzQQbcvuC0sZRT+VFvfGYYjwfTBRsOTKnoZ
	 EsEUBRQKmEpJvzRGU2h4OiYfPBHee1KdOpcA9ESyRIKv0t/HPPtSaAUbw9LhNpudfjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljtyDyAG;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BF6606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BF6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljtyDyAG
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd69954c755so10054050a12.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269016; x=1796873816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
        b=ljtyDyAGY+4W5fGzZFQc/D1/esfs1tcOC3lrVs/aB+in+DHKvVkVbzpb4yx/r7PFS5
         NNM25wQLnL6B5YwF2ScJbBFj/qGB6Abd8UT0miP5vpB6KRk+qleSfi7UMPh2yElM21mJ
         29pqYHI6qb4R8Y3l3FTGgK+33ICefi9hHLMCYH6QUfiAD1NDdm7OVKqeKwSZZ3tVmVf/
         XH9Vy6xVcux2jCSggU46M3EJXqjy60l25vpPLf2sPGyhsTCng/bQ/GfXmcQFcq35k+WR
         wy4EwiGtQAp1261dQIFxvnP9Y9G3sdtjvi+yy6YjLB+5HnZvnALoelm8/jOoWWDUedUd
         X7dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269016; x=1796873816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
        b=YoPFCYvI9AQleEZRFn7mG0aTWyG5uBnRnqO7l1MGEVoHhcTETlM7ndp9I6q/VJVHud
         PI+KzYv1Zq3Jg+kuU0xJ5KkS5ru5xPAGGdNv/5aoJcZTK6Fm+UXiq0llxeCIItZmQyFT
         VRyL+P1gY8m+Hw6NbA18OVS6KS3EngyyJUqCX2HGwaRUWJ7QYdGHDqDjCwhpfNSJ3uj3
         +6oKfMESVUAh8IRfKQe406wvkQLRNIAYCjWFD/yWqNUK19okIzOztAWw8q7n5PKqPOV4
         xJDmgDOsM9cvajb/WOI/yfb5LZM2OJONhHpHQgksvpRuT8PpfObnIJ23snB1b2q09Q6y
         Q7SQ==
X-Forwarded-Encrypted: i=1; AL+hErGS1Ze1ew/FAUkgpDDOL2nhUzE4tTrXJQAb9JStnIcDu9HSujoeAhy8Qojmt+a7iWPCnrY4R1tYB1BP@vger.kernel.org
X-Gm-Message-State: APuU4Z/0leYoptuHhZXOtabUcJb+VJOxQa3PptsHm7t1xwch2Jf4RIAA
	7amBiwQ5v8RnG9wHaLb8ysG+pSEFectaPeaQrldL7pcDSFvnaNZ7Z9PG
X-Gm-Gg: AZFdTZeTWPVWFGV5G+S6sdPJ5tOuYXkqewnUDGJNhdiSU97TZpVbM6B3MT54DjV4kGO
	PTe+G0FD7eraEV25NiT32nTS5diFfrKgArwN4rwN27kjK9NdFSzU+QS9fZ9goqeRja93qqEK+Fp
	p7PnnR6s3WKWvpfWksMzPRakKUe/Sb1iQ8vZWVHuESSnRXqEynEMoNB6QjNSv8u6DxCJwi5OS0a
	UbLSLDmJpXTjhhwxpTSo4VflQKjjy8Ry6ETJXJ5YuIsBoZbu5YXO+fvvGA7eSpvvKU+T9hOGk8Q
	Ni05rCMOk3v/7Xof+udPDxqV9GrhyFY4wVgt5z60Eyf74VmdCjCL+ghWkHQNXTDsCKjD8raJOzd
	nmcg7TIodtmpVgbPGXg8qMoorCkVsbbqBhBZc84Jqpfn/Ar3zCUwkzL0nrIAUoaAT3pAxIDePwo
	XCDuHvVJ71/zf8NPuLA3ZmD0fWhoqUAAXUW2xtHN0FnvU5TabAIwK7pHLVpOYsiSWmjigTiFQb0
	C56Dp2c2Obv4Z0zJU9QvMeLtuVyMFSzdqt3IaoPOw3L+L5Jwu04090rGx/oSFI5jRXlRQj11wO4
	Hx0aZVaFiiAAaarpBz7MaqN/rSPnUJn2pnr4H5MBRKdYr5ndEA8Rayq2ESFbRQ/kAg==
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id 98e67ed59e1d1-3b41c9e52bamr42719190a91.34.1796269016536;
        Wed, 02 Dec 2026 19:36:56 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:36:56 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 1/4] riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:19 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-1-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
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
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=954; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=G3jnu1kKbMX7PWZfKZrKHcVA2ktYce9jjEmqxKm/8X8=; b=64hd7sH+P+g4FKcaV81HRCwAy6q5bJEP6q/LEO5YlPBTrII5T58QpYAU5ihYvUK+9LzM+m4V1 mY85vIZRtajC/aLwGUI9RP2F83qkogRcia2pMkoX0X3qKOG7S4gECP6
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The Banana Pi BPI-F3 carries a Giantec GT24C02B EEPROM: 256 bytes
with an 8-byte write page. The device tree declares pagesize = <16>,
which does not match the datasheet.

Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3")
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 58035d886bf6..1db896536256 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -195,7 +195,7 @@ eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
 		vcc-supply = <&buck3_1v8>; /* EEPROM_VCC1V8 */
-		pagesize = <16>;
+		pagesize = <8>;
 		read-only;
 		size = <256>;
 

-- 
2.56.0

