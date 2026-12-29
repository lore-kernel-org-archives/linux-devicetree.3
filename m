Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552312;
	b=JckcIYUUhj6cvV5QCK/sWEmb2wy/INFbskthv2cFvpbWn9/KtKu6HsGs7Ldy6R7lrAl6
	 aV+bcrWOD2cxkt5XbXo+Af8gotcyDFisfEGXPVgxpd/7wPUvFsXH4oXCVs5I9vrX8mWRQ
	 E+HbdC2sG5ZkeXFg/NTJZwWIjcWnWnr5JSxdLprIM8UvDVtAI27I/eLDBnGXCx2t1Ru1l
	 BiatVaetl+vjLbwkMxHediGOc8nOTuLWC25/U1dXBc2QKMT6VgjzrBK60JBlY2HFuQTMG
	 RDf2vroo8CaSemUjCtPwyLiWURPVHsF57K003+a+11+c+oW2LOfI9WlOuGAn8xE1FWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=CVQtO+BPgCuZo+5Id06oMMQr0bH3OF2uunW7c2lYbBqBoFjOe37mZamuBgqCqcBsaZUp
	 nzA+xEQqIe/D2CDEYgqwT61ECq0SrgqbZsxXe7MYGku3HwnR1DDWUKsMamKt6nE+HnAFE
	 g0/wtyfJWYBgXeQwcP1uxkA3xQzp54lVl6WSAQhVfne0gAQiMQ1SZzQaj6SfDIxK3EebG
	 Yj/hhO7d0ARiW/88QpHls0SlyQd+nPAufXMuGzkeUlSFDhPuJweUHaypbJLSUFdcQonMA
	 +gad91vO+Gn4ctX3Ixjvs9TFNdqU8JifX4E+S8No4Hc4+vb+NeJgLyvdP88E8HCVGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="mu/Y1C6d";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246BE606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mu/Y1C6d
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so9634315eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552311; x=1799157111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=mu/Y1C6d8J5xfyfB2AvKT04UVm86DlaHTwxKIxBR5UQjUx5HyqrDDZHZdtv9D1eAvD
         gigws61rGYHWzSmr/UxMrpgcwLVHQBzV0KDIOQCiRaj9feIvP4y9cMzX0HW0CuM3mFGv
         ArlGnyYMvrTP6NJ9JYKWKEdWEJB4gQiLuKNHOOeemsorU/f2GvvD96aVsQ4UyEulv1KF
         rGI5ZRiJRED4NOrFHCiRAD3ne6mmlwj0BR4wG5AQrAxABnm06V/DMWAl74QHk32XxvMT
         4QxGssDO3SUur7aEjNKmfexGKlTKyL1hIJ2MZd6ml62GocIW/bSMFxnW39Cv5Zd4K18X
         afWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552311; x=1799157111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=vjRKlU1mSDhPUi+1ymnxygTjfT8THUdLsX8ZSXtUK52PBJLUmnxUz/e0m/6ytuFSQG
         jA7kDuBb+9/sgp2OjNw16HXU/6qGow8k8UHewKs0EzCBC5+OCUj4COqgVFssdS+935O9
         6rpw7tFJBxRBGlEUNkGUqnSnNt3RmVw9xff1L8dNWTl1ir4NDNGM2iLY3SeWW4FTEWcg
         Wfl2I1bb+UltxWtKWOdfNBDhp9PjGQ5bGwIv/0mF5dzxC+VPvlfBxs52nZWpQV4ET1jb
         +JbaWZ605hH0ags7zpNS92QAfemPM5NBa5aZMOhiTfI/Fs4iI1tX3XDb0mKrZGsHBrUB
         auUA==
X-Forwarded-Encrypted: i=1; AL+hErFhB26ILBAdLOZgIu3YWZILQ3F8XG8WPU2NWRV4bpPeqLff3mby9IpEFgliOn1XM9jwzeS6RojbowNV@vger.kernel.org
X-Gm-Message-State: AB4q+uGFX03xmV6UZiERia6PSK88y1HRah4DyUxlwDW7IeXalYpo2NSh
	RoDxcrAINCloB8UWn5n8/NzqBASDKQZkqdmw3oDiwH7IJqVnb77lg0MyHuBxsxmjZMc=
X-Gm-Gg: AZFdTZfUs8k/i6Ngx15zqvM8VQzf07TRkMBVe3LxzKSS3eqEd0Hd7iXtoYtYlaLjMuj
	7sEPAJ9vKsqpJ2477A9gju92rSo6Qr0iYUG75W4YOuxOlqBzfx8l1i+RpZN7KPXekKCakOoiCch
	RM+SFAFBKgGENaKQlLqrjT27AlDo8Ekd/gd3wo1na8IkNQW1V2KN3l7UP4JF3o8YyoNTtpWlM1U
	Ag7iKgBH7AUCrX9nGfvuKAP6CMAqkc5PH6t0o7O9cecUBAVrvNiz23+JEqkqzulVRswsVACGGfU
	f6cG46nl8WSuYHpimLPDALxrQPFgCNjUT4jDzVWOyTYDngsW5BaLjsgYDaW2tZmWIU4aYuUHf2X
	okdqUWyNoC4aHc5TC+fUD/mGc8kFYnsf0Oj/YtfbD6MVQR6wI5Q/QlV+qDLL0+FtWF7lkPs8QN+
	Zuk36xjeKs0uwPmW1xLve3w0B/pHfOF7LZ6nLB3+icCCQMXcnI35Z5B1mY2t8b57hZ5n+oqdDai
	ddumog+UkgEge3gR6p9RyEzhMv/vDU6QE1fM1auFjpTh9+dqDLggtEkPyI/mqGageDLqfr05bHW
	N6KxV2L8VPyLKQavrXfZjYwX+ghxRUeFC3Xg0qW3q1I4Biv0FyMVqp7GMN0hJPnfAKgFDnxEu6H
	ZkpjVF1f7rmI2Gg19livnm6qgjA==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr35060827eec.5.1798552311237;
        Tue, 29 Dec 2026 05:51:51 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:50 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v8 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Tue, 29 Dec 2026 15:51:05 +0200
Message-ID: <20261229135107.209293-5-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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

The SP7021 firmware implements PSCI 0.2 via SMC. Add the psci node
and enable-method = "psci" on each CPU node to allow the kernel to
bring up all four Cortex-A7 cores.

Verified by boot log: "psci: SMC Calling Convention v1.0" and
"smp: Brought up 1 node, 4 CPUs".

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
index 493d32357e4e..b73cfde7ace4 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
@@ -24,27 +24,36 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu1: cpu@1 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <1>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu2: cpu@2 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <2>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu3: cpu@3 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <3>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 	};
 
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
 	gic: interrupt-controller@9f101000 {
 		compatible = "arm,cortex-a7-gic";
 		interrupt-controller;
-- 
2.53.0

