Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581495;
	b=2UfxoWpoyT94RhW6O/8gCwd5bnevgh1zm2oA4QNpat9/uHToTv3xXKrWqhA1e0MMI4vs
	 GYlv9BVOG5Vo5RrasP/qERZCmebwwwUfrNE82p9mHQvGugB2BonUWlXZAXMoojYFK53Qg
	 Q1Td50pvU9RP2Hr0lDRJJHIRp6tO8XEV8k9H+fCQw24Pq6QMeZj3ecBI9RAbv995WLwQ1
	 wNUfTySbpV8WhMFNZmyph9OGPYiZIS1plhNRV/p1Pbggn/cAM1/x20pGyHlZXwzRrbIiV
	 NJH5DbFq1261cKH2jy+Uutla0mINcKwnb2RfHnvVnbBDmoA0r1kRP52VyKK/Gm71KyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
	b=YOUxpDmXXa7A3LOSOBVaHMkKa/5BkMyd7Rl28+DQRnPHOMQ6tDqLCPBA1cXocOvIQ6df
	 3JS19J9zWmr/9qt4GOkYIwJzYTbdwhOoPk+eGTgELnJ3BGtOad6PKvpk6bcFnKAU2+CEj
	 2XDfHB89OVPw4AJ2qkrnPuEzVfCPyHnj8kEBlI7nceGmvXkW9D2teMdkDYZ6SDKi4izNM
	 LESEwRfq4PNgLlidLwCvDx3UpbUWypwoF3iX4drUi8RW8XJUP+umc8fn4aOhDqY4Om4X0
	 a1dRL7O9EFRLP0MazELC6COjNYJ7ydA0QJdsc4vSmnQsd8bt3XDU/+zWZuWM4L+vQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75428606A326
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75428606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so4693052eec.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581495; x=1797186295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=SNK5Y7hxpzg6dBAOgD3C/NU6LVZpbS34Rwr7fbnjs/f7OIOipBEKTS/8tal3Egit79
         TTiDTcifCQhiJYT7nUspKEzJBCWY7WNXrN6yID0Fy0eyp9Nif1iAADp0oNFpCX1cDLBN
         82CSd2TcUWb6Stc1p5TwwPVVQIMhoxOkFwve9fzqPxsh4g6azlVa+eRVJga6fflXC6Qj
         DBhGTpKEZTpXuIvfJD/gnofPtxwpvrYG/x0bclZStHPejR6BkyifovK/euZD7vPmKuVf
         5xJb3cpfd4Uj8y3ZoqS10zpZY5Ao7nzkwCWfI0kSGbJjLOW2sqyIDgrljT/JPcFPoVk7
         YoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581495; x=1797186295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=W6o1f5KrnYbv3qHgm6ZH+nyBT3kp+9vyoyTGD7qXsk6IupRLcw+z4TwDyLGhlR2whV
         B+yXRcu0vBKUUqmO6BpgdnK2Yco7ishCtpReB2wza9GYhgQlCt+ZH5VRLYEYhx4XotWo
         XVPccn8nlajhVfzX7/8unyo8Z4mbzimoBAOlDiQPrpXS+OhOXTA371Abgv9ABO6CfZjG
         +D5qNP25fRaJ8tCYr5c88OM/Wh0/z+W0bpy6QVReS88WUsD/VVTbY5yDCK47uutZ7XhB
         wxdt9SNKJF+KF5pEAyOTGkFoNQ044Uf4mT4GVNEHaJpDWVMOMQF+sxw96Y4IBAw6A0mk
         LzJA==
X-Forwarded-Encrypted: i=1; AL+hErFN9dpLrT1ID/W4DHxRfrqaFOtq38VDOLLaqndESEcuKTDJDETayZYqw1Og4+BiPcQu+bEq+kk+h+EN@vger.kernel.org
X-Gm-Message-State: AB4q+uFUe3UGMnfiK24W85rK9Hy00HgPnVYzUTmWKToXh2kHP44EfLba
	NHuRT9s/nrkS6cFqQv2dDrukjcU7QDP4aG+uUwe5PiyfbmH4lL5XdbE+
X-Gm-Gg: AZFdTZcee2BpOjb/2e8tmjqwTFUzLtMLCHNA6GbxRgn8A1GVnQfx4jRAhwK0jSeIYdX
	pSTr3kshtCSdoYqtrLnBse+dvvN/Ie9bCWI+YobQVntkTR/caDWyoyKAP4B0GDBu3fJb2+K+rNs
	aEwkzwBSw+XOLINRowB+dAEEnIyatIPqEzQ7m9TNK3ACAbvY5AFAolpCn3Kg1L897ZENH4kJLtK
	7rCplS7cktrEaVT/nveluUTTX+JdweF9ybq2V4PdoP8mPi4J545Eblj8NMYbdwDpp2YzeA9I+gG
	LxWjugxfTXCdhdxrb+BWYaukf7lKr+GCHTOV2/ghF4ZPdr1COR8m1IuvLCYD1vrLuB8JgXs7rat
	Yx96fpphu8QHRWZpPmXtg8OB46LsF9tsDfrD70I3WGOMKd0pefhQl8CzrdSdfAauiXv5c4dvdLK
	d60kFkYeV01HfAZwdX2nYH69vwRUC6CnC0rscjgk33qgENTiIyZLCEXZIusF1yeEx7nqP27Xl3t
	XBO834SergdygD/VOxmFBdS3lkCYBjV+NBUSUW3KDkBtuw4saeUPy0UOqLnukraoElBZabDIMUN
	q0bQMPMXX7alG3+wNI5yTaeXHbR/74XOLtPlOiOPGrA9GP4=
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr9425800eec.23.1796581494501;
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB
Date: Sun,  6 Dec 2026 23:53:04 +0530
Message-ID: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Add an explicitly built lab DTB with a dynamic, no-map SSP DDR
reservation. Keep the search window below the CMA ranges observed on
the B650D4U and let memblock select an available base.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
new file mode 100644
index 000000000000..c4f96953fa3f
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "aspeed-bmc-asrock-b650d4u.dts"
+
+/ {
+	model = "ASRock Rack B650D4U BMC (SSP lab)";
+
+	reserved-memory {
+		ssp_memory: ssp-memory {
+			/*
+			 * SDK window size and alignment. Keep the allocation
+			 * below the live board's video and graphics CMA pools.
+			 */
+			size = <0x02000000>;
+			alignment = <0x01000000>;
+			alloc-ranges = <0x80000000 0x1c000000>;
+			no-map;
+		};
+	};
+
+	secondary-service-processor {
+		compatible = "aspeed,ast2600-ssp";
+		aspeed,scu = <&syscon>;
+		memory-region = <&ssp_memory>;
+	};
+};
-- 
2.47.3

