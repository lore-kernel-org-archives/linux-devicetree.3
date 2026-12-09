Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831188;
	b=SaCkAHTh9d7qV9rQAbi5I6Tb/tzAOKm2poZeTjWKVcfdJfxzYCjppVsjag8MKE1PK9Ku
	 yawLBEiWMiB3fMRT4h32vAWpXoVWZwJDSjhsM4AhFJ9MbNoiveUL1EQEAFIh1rsy0VzT5
	 4H/7N2an1LaHkrsjW1/xfJ4U79eGq5Ew4nVFxe3IOPX1UpPMAB7riXwCcKlKPDZyTX0vI
	 CQL8eGebV9Zfu/IYawuRDUih7vogp43oSWleytvhtx2zpy39jgqKtbYRqonAtisLlz39I
	 KlP7mKiRDS+JAVZYmR+xM1Rt4Htzkuq/d4lXGVAvCctyWFhbiHqusVCocwaarDtVPaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K8NRrHYB3XLg++FD4DwmZ9EKZ5c1GjPg+EIdmlCtrkY=;
	b=p9i4SJsHPArQP1kawaLBwQA5sOQSmN0qgTBiTsI0erBjZ+nYA6KTggrxF+BytIyUXe23
	 IRCr/OntQoAVQyiFUXPmt72+IGxla6utf/M9BtkPE8803CoLqP5M8XKij5FN1XfQ0RZUQ
	 FdYhmV35uqaQBRZS8DQgdsNv8S3QnGb9ZTODibY1Hd6XV/KHE4/hfR6g5j0Co2oMJJ+kS
	 Joc42pC2S1gmGlM53zrjE289CETd2/IpQGIVs7rf/ugbtdYAJ7fnsnBlJJtL7bk2XG1gt
	 56JcJIE9cmUMy07RcDJBVOqyDW1nDsi0r+e3qo2A85M/A0yG/B0l30AxhUzUc6R06cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmcQcWup;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13392606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13392606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmcQcWup
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a192844so147783666b.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831186; x=1797435986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8NRrHYB3XLg++FD4DwmZ9EKZ5c1GjPg+EIdmlCtrkY=;
        b=mmcQcWup4k7j7YO1JisR/PhCzZ7KEvGivz8pBLyK13IHTcmQvFCnoVBYqXr3aw8Qxk
         wh/whL9Vi8WVJ2HpGU1TIA72iTzj8Zi9vJjfSU/047MvtGOOlEiy2iXYyQhVp5L1F+LL
         lTQ7yrg9Qp/nShNpOfjot/5KHqm8wxW8QP6j5jFRh1iBoHRxdPlWimtuvvFnwTVScE8x
         Pw8g+ORpSggdHT5xKvp5AG8dNUN3LraZZGVEmtslGiQxDPGXXz3RVFIrAOklNWS6ocUS
         zQTlJtsnAiyoRvOEsXsh4gSa7mRc0x8o7ja+2eUKLjcmBu2YRIsKHHXMm3ZdKdx+4Ng2
         fNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831186; x=1797435986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8NRrHYB3XLg++FD4DwmZ9EKZ5c1GjPg+EIdmlCtrkY=;
        b=cuNdcGJ/oPKJKdxnUKugTTy7toP/I/zGEsTXI/ZD+EciXkqNdYYYM1gUh7y3E0D/LZ
         kyKstdSUR/e/peSDqjUncv29a4QOWmVCRO9qbBl2iq5NwyVM+Cw5zotWwlR7WGwCETdp
         O/CkKdb1ydnJ1ipZJOxLmMQ0O2CVoWecoCeXmQ1xKWns+XorTIHburYhTsqDShU3ZRjx
         I9Ozv7qvAj8GhFtxb5U9p/imNrOoY3sHtrCQ1iqhXKeztjHI1Z3jELYUWPae8vYYh1jw
         hEe77FKLkfuiW2xTJrFZI+WstQ/gwqNeco/1yTRHO9fLFZWBTGpaEvEEi93hc1gWTpwe
         dFNQ==
X-Gm-Message-State: AB4q+uG0w5yL3aRuTSDHcE7W87S8D2T545iuEp3rlDxvPr8nLouh/Jje
	pT5WupVkZIhimIww3KHA5GUGKauh/5+OEoTbOLQWRjDPQBhDb66qgPfOvyngs/D6
X-Gm-Gg: AZFdTZcjFMuIN2/p5n20enYDuOv126zjkhAxuvIfe8RkNppPk+Y/qlJZz9VJ/6+jkLp
	LUs96HUMwXxbgLsVN7OUMFVXuK5Nz1lujIyEm98R4EeU+aqxtzTSq3NBSwzYdSOn9kL6/G13MmX
	MCeC/4Yml5SZE6XX+/vaolcCEpHf2pYn4wrkTKjZvwXPuDVSj9bwVsXx6Bq1qDzM9s3uMsVQdEF
	flsyGdc8eD4+LajMXAlAlW52h8sC+1pmQjVILGEJAJAD0RtvRqPQjTkSx6yrs2csov5PY+P08au
	0wM88akq5hp95IsD66KmKRdhLMEYmy7hn0oBLn9eBlpra3QSQ7VcgYHqvNxBPIAH9lbrx47XcNz
	ysYxTIFudlGGuihgYwbqgZRLj94I8qzoGhr/g1cB23WMTq5X+LAGuPMztDdUslZHwEOGbljBfyO
	SBN/RpTdO5zjLXNA4ij5HJhqn4I7GBBtxUDKhLRDMvNtTlyWWifv0MECjgHEwm2MQwxARZb14K9
	pllz3sGClXJWkKOo3KcW1p9PTaMUtHv9RPJzP+F1t3Janr399PxaAaDGcBVVvrkXLWpMUSsyylY
	b+yfO6bBCYIFScKhyg6YKcIATFLPjAt6sKex6C4XyNxPpQQ3pGVX6vXdmnffNMwehmG4EpJwTtk
	aEfoXceZNPmO5CLBjzQS5q+0It7MSqNhU
X-Received: by 2002:a17:907:a288:b0:c55:9a54:4059 with SMTP id a640c23a62f3a-c559a5442e7mr199663566b.1.1796831186102;
        Wed, 09 Dec 2026 07:46:26 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98646sm88442466b.79.2026.12.09.07.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:46:25 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org
Cc: Lars Alex Pedersen <lapeddk@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Roger Quadros <rogerq@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH v3 3/3] MAINTAINERS: add entry for Kamstrup boards
Date: Wed,  9 Dec 2026 16:45:58 +0100
Message-ID: <20261209154559.19743-3-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209154559.19743-1-bruno.thomsen@gmail.com>
References: <20261209154559.19743-1-bruno.thomsen@gmail.com>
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

Add an entry covering the Kamstrup i.MX7D and AM335x board families.

These boards are used in long-lived products that are upgraded to
new kernel versions regularly, so keep the device trees maintained.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
Changes in v3:
- None.

New patch in v2:
- Add a MAINTAINERS entry for the Kamstrup boards.
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..2503a59a3b78 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14352,6 +14352,12 @@ S:	Maintained
 F:	Documentation/hwmon/k8temp.rst
 F:	drivers/hwmon/k8temp.c
 
+KAMSTRUP BOARD SUPPORT
+M:	Bruno Thomsen <bruno.thomsen@gmail.com>
+S:	Maintained
+F:	arch/arm/boot/dts/nxp/imx/imx7d-flex-concentrator*.dts*
+F:	arch/arm/boot/dts/ti/omap/am335x-emperor*.dts*
+
 KANDOU KB9002 PCIE RETIMER HWMON DRIVER
 M:	Andy Chung <andy.chung@amd.com>
 L:	linux-hwmon@vger.kernel.org
-- 
2.53.0

