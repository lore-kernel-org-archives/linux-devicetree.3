Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942842;
	b=1j+zm3xYxtTvfsVKymvOaiHk+XLDWTS4a5oiQKkBQN7EhPZstnQ9ImODqxJHMaaatmNS
	 kiapOpSBxkl7OGNpDNvJuKmtoE1JGhog8uRsJ45VHzE7JSj3iI++RtIEQG+8MiQzLBzOm
	 ZIKO2veiP/xGpd5fypzuY8/b6Xx2Et7rW8clBuT29SqOlpfUZ6O6hx9YpLdXfMlaHWDw7
	 gei8fuB2tzYQ6uEF/rTqS4ucqF2wJji34RouHA/i9LPiDyZffBZCvfHl/OfkvyMZVLbIM
	 NUuXyIsmKcqwkMu4k43FYld2LDHetQk2juiCS4Y5qfDUsdzGF1oKB2g5Es8spIn4pWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
	b=pAwxOyowP3Q+CgQNxFu7qow6XWdzWB1O8C+0tMXbsBATvjavw5ySVeSUEPi9MJ7A8sTR
	 khtgtVLe3/2viS742+Gdr7qxdXyMiWVhD4Oi8BrcK/taACmkJ0SwRpvK1QGNAjoV1g409
	 YvN0K7VGJctn6fqjR6O2foN+TxN7gd8eSQF4JN+nM4V9uBkMN9QLMb+Bjdhg59N2ywyHj
	 sp93lUoIWoUGbKNrxwvCog9YmZzw5DPklah2Yt5/h8mxjqGVt19GS55hr/qirheo1QlPg
	 YodY+juPn0lplp3LRnLlZP/zR4Ykmi6kw2WqzoLsMcSkZ1ICCWUbEz1w60Y6iBytgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNMNkAYE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5C6606A690
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5C6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNMNkAYE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so4064275e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942840; x=1798547640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=QNMNkAYEzJOBENSp/snkA7pJg4+egZFIL4876DtzZEcsZ5CBAuLKtMD5xtl3VYVmAg
         l0vNQoMUYh0TVnOI3+iOkw7bIR51CfXgnQot6YUMHksBpO3R7jw4KfULj2wxlImNpFvV
         Tlj/weLLZ5ujuqRDyVGLkvdlckXqTJKjy0CNQATxW1QgU2VogWfkuyKHyTy+rFy4s4GN
         3jBfeEMx85Fp/boj6CEwC5ESgAMJO4bOJai6XssdGPMPTS85O6Jl1XfY/g0bFDXXIqTE
         57Safr8ZPlw6coYJ0x3pjkjLP7VF9JvVpBxfvGYRg1SojJ6lXZJrZfMM0zDKA6pvBnUm
         7sXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942840; x=1798547640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=s2p2SHa2nTzxFKRK8wo61d2EsOZz2O8ig2sx6xZlaoM2OA4K66fMaBS3TmYT4AaLFb
         e9YQi+yxlggk56B6DGwIfN06vfqBHA3umcbG1+bhBH4JPRpB3W5+3LnoLiTYRQ2Houqo
         WyqK4o4s4dEEYSb4P4d53co0doEk1V4CI8dhR/zpiyPjeUjrr047Nv4KEAgxovcVKHlZ
         rF+V/1xZUq7k9kaNSmbA2iKyRzI9wNIjG/uCTum0VxrJ4GDfudKpKeH/Inp4rrKERfM9
         4LftBwMIcx1O0F/bTI48d2CoVTwmMZmxzGRo+cVjSRb734wnnsApNsKy5kYO+aMeAk0P
         sVaA==
X-Forwarded-Encrypted: i=1; AL+hErGCv+mfrscKPASLMhuWvp4QY4niiFGC4jvt5gTTYnLOGd8UuBFw0duVGVnUYyt3r7UeQc5mVFo3Pnaf@vger.kernel.org
X-Gm-Message-State: AB4q+uGWidIJCTdTP4hXu5eJlkzQrFSS7y+lXkPiq2dfHBnfm18WZG85
	UXpSzfVxU/CnIWmTiaXAV2kUPErF7ZjMKB0XY4NLklBQIv0H7YWy5212
X-Gm-Gg: AZFdTZfemrUClUnJj+li8/8xAZ8MkC2oJBKpsGoFg2Zfirzc+yCGQpXOxyQyACj19qV
	t7WshJR1NgBiYqgmQmJeNNDUbiaxAXTmIZHtSScThwIzCj9wnMejz6KwAC2LK7IassLUJXgnm/8
	SF8i+pnpma2ShAe03fzRNz7eloaA9l0MOVgfomA/QzIxz2O0cHSusej+2Zz05gbrWC4pGRwzLVS
	PPujQCHj7GeJX/S7z4n+bx4IrURamkS0hKkQkmpYfEL+Jyv6bQYvODeCUYHy4O5Rmm2jGmNNwV+
	QOwvPzfHXfV4Kzm+RLRjp5mztXa7YhRScwhZnEm52uSp5nkLWFyeMPIR/9BAXEA06Vpq+INkMwV
	ikU7A/VcmTEs95rNMxAyOqDyfqKQAhrM3vMzbvwCHoNU4QObesCDMgh9zNDBvDau2TF8nC1iz+j
	QMsrsE4Pk5X4gb0jJI53q8X0tZavWn5rqI6WU6HaY2i5+CB1JaUKnHknxGcPH+egzh/kZvIlrt4
	3eBdHJeHbUUAW8qK8+POhvAcWYnEMKnqZaIBLNs5+W3ps1zkjBTji7/3ZrZri1FhIgkj6M9rIq0
	aN7AQW9gIFfjcOXilJaZLqCc+9lF4whMpJuJNm+JBeVZAqHhFoQQfQvEmNiKwf8I3oz6cL52EjU
	yz6JX0ZdmiDzKdCzgv0gs
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr34444295e9.30.1797942840180;
        Tue, 22 Dec 2026 04:34:00 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:59 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 13:33:54 +0100
Message-Id: <20261222123354.89289-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 94ee0c6f7..a7c2fe560 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -36,7 +36,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

