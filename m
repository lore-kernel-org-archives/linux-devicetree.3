Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331431;
	b=AmMwKeKcsyYiM8cg5fwL28wy/bwL3ne6T/7Ys065MJ2TBPBqaBq2LrgIOo2vRRuUGNmf
	 Cq0NO0eF2fceH0mfGeRDJU0tbnzGpFRGx+ye8ylgry7AeEmxDydXmcbxklgSd+B2p+fXr
	 Y34jX1yRsLA+qH47m7N4TVRZxjlp0zGibmGvVliET+RSguUJGRbdnx9RP3Cg/MShtYiQ3
	 0LpgidE/Y5kxaghmRExP4bRLwZsupEFg+yAgpfsq1bKp/byIX2oRnIYGnKcLi+x/Beoeb
	 b3Uwfo4SHnNqD0MkLNnGUy1MakJSDEnbr1O6nzqe1gb9vhqEM1i/wHQo6TuoY1sBHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
	b=O672EFKhWSsxkybZzfWyWmeMIIqN2vw9LAE6k1KadBcJX8K/atN55bs2B1jushuWpTWF
	 XBJ+78mpwywW/SMYgU4sCBeCnao9SJYKqU9ynWkeP8ZQFiCQze/j26kE/gRP5uZb5Arah
	 Swduv6sWTIB2FOn4KW31vAZBER8HiIpyvAOEaoJkAUeorJQpLxuWKB1aeCi11uhEl2v6V
	 nvxRx3w8E2z7nK7FNxd5daxQsew0q+8Gv6pQUphjToQnoHV9Jsuem84DL41MAjM28kMIR
	 F5lV5Iub9niwZfZPetIGCSuGHQzCBj0LUOAFnVRIO1pJVQV5zRZCGdVODIQ8ssUALDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggQx0R9s;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8343A606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8343A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggQx0R9s
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso477426f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=ggQx0R9sp6jMJOtvrCwbZD379XIBk8UC2U3fF4ioec6JoCIK3eTcXduMyjJaWGXZpK
         ozcVqz0K0Z+kik7Q7eYZUsHdZeKTTkUuAK12QO8Z6bSqAGGyNRZYOuzW/rkq/0aeE1eF
         Ouv7c2Zk7KgZJTjuUjwrnccc0PwOMvIfDDQCHMaXVq6J1KAzuhXJm4f/dv+TnsXuzaiP
         AdzeP2IUCyLXs1ijKa4oPHlhbQh5LWOAgPKW30a+wTzf5c+oI/nKqhmzpyxaZNzSL6yc
         w4jVkiBkyNirJ+AQswXAmPnoqbSHnpz8HtSf/iwm9gzP3TyvHrvM8eXFLmyGgERJMGHI
         /FDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CX+zzRmlJyDx/jGHfy67Zij5l8RFSJA4T0nG29e6K18=;
        b=C0eHmGOAf2yO/ORK/QsGDsI41HspDmUKf9Y5IH28wkOGOG2RT2p8C2/Jo9tFmN9qjz
         LLYitLE2Jy/wSEyUfhye3w+kJdFaQ6Wzur1m1n83atvKIjfu9e6tuTo5PGYoHiEdyADK
         eBjWh7V03lWJLCdMugQmkuh0JT+P+GySUQZ/tswnm3PsKPkssT51N9t6tPG/2PI4EKxG
         kLf3I6DMf5FH7rEWKcTXDEJPlSgMplWj3vM+I5GmZoTr1Z+UWMJwbf7YIUutuSOuiQl9
         fGPze0nBDjv616I9QCxCVo+mixMtdpdbwlGBBomnma7c7OAprurtS0Bem2IcUYU5HgCN
         Tcow==
X-Forwarded-Encrypted: i=1; AL+hErGkAaMOsBvglTE1NchfBv4UnujFkbNZrIriDzpbydzp2YgtAR1SAumK5sN8H3nFDT4UBOVk4q9YJY8Q@vger.kernel.org
X-Gm-Message-State: AB4q+uGQsmtvYizqzJw2aOlndZcbq5pOSLXl+gV33LMgeHual1osbQjA
	qFN795HVtP/D2uVZ6BAtqRkfpGYRV9ZAIWoZ0eka1RR8c1obe4E/4KZD
X-Gm-Gg: AZFdTZfV5nMuXhzkV6buAVyuGxrGl7SylhnT9ME9mQ7Cm1jpwoQ2IGDb9Ia7I84u62Y
	7EkKkgiCGvlUMoO5LaX0I8Neiv7q2SeL5ZjjCf7k7pLMJdBqGhMWpJTXb+UKUH0goluCUR4GESw
	QvGrhWOXPyeNygX3zaB45dFfwr8eGcd6Yqy6NublVNV+iLgSsgqWLBlNidyWp3dGo1Kl7+aWjPl
	kqGJYTD3qH2hEGztBdZ2RZidfvulc0Im3sPsLZSXo9snSEQqdtkBKVbtOD5NRL+567PbFEfOSKa
	WzIICSKpxPNT+wiXmXl7cbYZRBjOqOWqNEgII5fvZS970pPdnsaizQvs3elIP39F95WakvVsD6u
	rmWm55w8crRPPotQNNs9ABHO/znyAX2i1peI6uzvjghn12oxvHcvUCkvNgdGvxZ6WYrLfhSqC4R
	ZqrprZ9eY26XUoxTsdWWGp2hgl0noCXNfH6ylfEjgz0zH3B0PW0ZoLFtorcRViIObVKQyGAYWrV
	Y6DijPFKcVkxzRiDo9FVMtbgTOUn7s0Vo4lwZBAOEVn9QTvX8VE5cazRUgRZcIXOBtQ4NQxbMVg
	3yhf3tzfr8b7wcgv5MrR1ruT9+XgWR+O42cWxodSI6I+b9vN6Gg4iPNFucA4yzwZ4ttRhBKSeFm
	s3EdBNugQZIfb4qucCTxr
X-Received: by 2002:adf:e001:0:20b0:4b3:e605:163c with SMTP id ffacd0b85a97d-4e55a30706fmr11716228f8f.42.1797331422916;
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:42 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
Date: Tue, 15 Dec 2026 11:43:29 +0100
Message-Id: <20261215104332.1959585-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 NPU power domain needs its regulator attached so genpd can
power the domain up: without domain-supply, vdd_npu stays disabled and
every NPU register reads back 0. Also give the NPU SRAM the same rail.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index fe5350f2f..95715a450 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -860,9 +860,16 @@ &pd_npu {
 
 &rknn_core_0 {
 	npu-supply = <&vdd_npu>;
+	sram-supply = <&vdd_npu>;
 	status = "okay";
 };
 
+&power {
+	power-domain@RK3568_PD_NPU {
+		domain-supply = <&vdd_npu>;
+	};
+};
+
 &rknn_mmu_0 {
 	status = "okay";
 };
-- 
2.39.5

