Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772200;
	b=3mj9oQIchLMabaNLBxjPyAyQliIkv8um9mdTuElZl+RXCXXM2WSGtu9kZU9ol7TPS5eu
	 c/dS/m//5gZkyF0XzFWurH9LsI+vWWwqjDXPT2aBjLMbU/EY6VX9wBOod4SD1ZL+8/aKX
	 UcwTKJRIpwWsgfEjMqhlhIW1Ed/yrHTj8GpTGllGycNlbxmM/oPKnHWMY9t251EdYAeCu
	 TI8OVReW8tPyJLNQG9utDTgiUFqXXjaqKthVADKTSNfdVNULjtLubvgrdYtJj5GKJw7VA
	 ekRGB5BYVk5YfLNk3uVz8InBEHZ+srfciZmQUJjlPNOiCONA/w90D1Ft58EP19Epywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=wvW/U/ul6jv8C637pdDfGgDYoQBh8pztg3R2PT9+V2BxkV34yrkwoV3M+A6BjKxJ1RqI
	 vMwi7XZSSf6iynC43Tu0zLYpc52bnJlb05EvbTAbEiYSqniwt8uCCtJcyDxd1rgPvJCKf
	 UrHJVwRozGXKWBoaSF3c47aOLuqVpj5y8+FMdA0/wedVjq0VU8lFsXibwC7Sbf6Rh17Wo
	 /2iCo6/QY7HGbOjg5u6y4AKz3M572+UMvpAmlCpmeszbhZ+21iGCozu9q8fmOnIw3ss3S
	 IeeNw3ik1zLCRqxerRs3Af/cGSzktfC8HzEzzOO7TQBga6h+scmFh+nX1l4+Cl4Lubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CAE606A6A8
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CAE606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e07f81c279so154235b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772199; x=1797376999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=nFFEsNEx+fZlzy5WJuRqZUJQNfO9yWdelhLLjS3MYrZdszJ/HfZQgkF5J78zfCp3yy
         DAlXAP8PxP96dYVPu5ctAUnLHYbWlyZvulcnRqxysDBj3zy/pYdU+L/mv794JYPz2OBE
         5L/4YKBKw2LbE7U23eJVHa9wBhJs+aPI3VZPB3pMei8cwqx9Bp9hjWIGw3GhoD2uKq3B
         d5yYkJ35LvUZt+AE7eaUxZQaQ/S7mimSGbous7nAJr0TM42R4tJml5H6YqcKRJybuzlY
         UdTlGFyWxT9R2Z3knOkbPe0KJgH0pstYHl87O5togFVLnujOoA+lVciPlvaZO21zPWJ5
         wsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772199; x=1797376999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=rknAyd25Hzzw013K6mGyV6wTYy58LCXwpr5/COKNZZk0kiuGrcQhYcWh1vGX8RxP/Z
         iJxVALNayH48kWXbsPL1k5Ne9Y0BjFqxG7Rj50vZowmIt4Ybn4H9XU8LcGnwscrjAZ+K
         ahI2FXny9+Th00WuRhUXwl/85NGqEJtzzuQuodVK2PsVvgfjaoSklNSF5f2jxn84Mra8
         5/a1s6QJEmKFjzO/7bwIVPjitBSbcTHUSh2i3Wjt0ol1cWLH7TSPC6ETNV0X4T0wX5g3
         XPLXjAdDBo4mrw4ZCbMbdxwrVXcx26btCGGRpFeDntok7CpcyQaiqlmUYhnYp7bRxqjo
         FGqQ==
X-Forwarded-Encrypted: i=1; AL+hErHm23WyfhnmuIw4zvNHPu8CKqcTlNyo92hgycgZKGQDM8JNKmgRKot5AYk47IaaE3w+1FcgjH4+qX27@vger.kernel.org
X-Gm-Message-State: AB4q+uGK7vQ52BzvtAmPHOkyniv5SMICTRlTpg66gHv598gzCYl2T/JA
	MIUer4Fn3sAgzVlxmEsEubNGnNJ5UmJ9XbN6ePaaSNvzHzlMS7VoEfr5
X-Gm-Gg: AZFdTZd3qu1Pj4SPlWz6EPE9HfM6U1l5d/7IY/R+U7LcPRTw2gz2a+xc9u2P5Nz77vH
	RPPY6gXa363Z2WYZvr8zsodmOdvEVhjZna2NVU6iWJzTYqb+Z07tBahvnFicH79EsmFT26n7fPr
	uhBNkwPv30AsSmQFcBtDsXu+bEVrwfzy19J4B7yR0ssyWQVEg4tSxN3XYc8ISVme/49F2Dz9Ovk
	EE+AXI+YOju7l/Y0/DWrx+RoXgx0k8LCPU1y08D1WXRQVrpaIpmNyb16jqG4uQ6zkR0wrcwnt4+
	fHxT3Rk8sg0oC5zL74277cxk9jkZUwxhnXanjOc07RM70MtTD5przWOzIhAXHLiZIt1IZe+icay
	5ZIpTHtuYY4yoSR8YhgU+dd7OzCkWvLWyjZOBzvnbHlo05NciYspzyVqjnmnR/34Np4qaRr5CsP
	AkGzxmenSubrEfsKBLU9NxEAfXuP1nm8cQpDpjQM/jG5E5qhax3iMmfck2o0sfghnKOZwnT150P
	Zyd7Of5lrlUNhIUC+1rqUyw2FlkfD38liCK66bB2uO+rIQui4pOjcxxceRsxWPC0qYh2il0A4OT
	+gVfJggx02w3f4FHj5+mhO2NdD6/FgaOB9Pv7nPU1vi8N3Pv8gElOSHgbL1CpywfLnK2SZlcDht
	vUyFEpwir/Vi3uE4cSk8CbOPwnIL11vrN8vVT7COd8+8lk1rtMK6EmhCI9DP98srC4TgIZy7F0C
	15Tg==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr1233225b3a.25.1796772199448;
        Tue, 08 Dec 2026 15:23:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v6 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:06 -0800
Message-ID: <20261208232309.156415-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

