Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039207;
	b=yZqAEYeDcqA9+RJ47ctvFasO0Vf3BC5Tx5fjccumsxnoMyo9g3k5oW76CLqi0leyo9xG
	 iBtiNcYNyD/aqLl5ozcLdAEW7KXlxTqtCuf2RTqylvkogYhpuHM7UlZCN6bVyTvRLULn3
	 BX8SkWfXlbklPBjOQGzps982fADorMMTkhEO3FziQRoCnxsT0u5XN0F591Z2YhcMCWe9m
	 xA/cOTJserc9906FuRQppVN0LPwhzcyg3bdcujfhsLlklY/JNGmcH8QFECsd2Gu2En1Og
	 vehgm6n8TzA4Fz2d9fkMXyMN73KLZQspdhCCamRwV63g9qdl+rT0riisRslGrl0NisQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=62IVNgsBCnSxuHof/WM6MEK1rotOkd19GLQ36/elvLQ=;
	b=x8eLCCHtiCDXIXppBtDvpcPstK/KH8YupC76Zyo+gaP/kfQU8wcahoy7AaaUQ00Z1KRr
	 pmpTVEt0+R9NcfLzfpIFHoqKUVAFuXzTXKsKFSHboU0EVVsAypRujTXgPzV6rayJeQ9in
	 B1qPyFFQyftHDRoFpzo54vf0tva/m7b6Yf5XAxFR5ZCdzROZobKpnsoD/VWj+3qT1rRnH
	 NwsR2TcrOmA8c6EdoIk3CsVD7s5dZOPDBsnmX5xw6YgVm46N0jDnO46PDGbWnMeF/kFuU
	 8QrBxKWCxU8uZpen+krYy5wW0FId1HAvaVv7jMzsn+JNQyNQMEX2faLfNqVpnQ6SSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSiQEGF+;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A383B606A330
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A383B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSiQEGF+
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5198302d38so956902166b.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039205; x=1796644005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62IVNgsBCnSxuHof/WM6MEK1rotOkd19GLQ36/elvLQ=;
        b=lSiQEGF+dLrEKe6SGHOlByXP/K2giZXyX5l/Ef43Zp/kd2SwBtQv+s7IGoB8Xg2Fvo
         +ABna1+lacwzgsE3rlVIMKKRVmUkyRvxQ2QLmgo3Sns3APJVZUbNpfnL4QtQzUzxxtfl
         /OHZKyG+rTk3IOSp+DHd/064uts9SBQWVsTElICSlkq+hSs0bUfEeiPaspUWFOx0//Bp
         F6g4sm2W+PH5CJRfbjCQjbi/QFV723j6gP+8P6A8m3stThl2zDgA5gm6qgV4ipO/wUbE
         ydlSgTaOwbCkkYYLKlilwYYOd7e3kEKiXxK2ZJJJf6GdcVqYcFFDVJl9VmvD1zV5rYmL
         gPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039205; x=1796644005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=62IVNgsBCnSxuHof/WM6MEK1rotOkd19GLQ36/elvLQ=;
        b=lRRy1GxDpKQEFZphvcniVJzhGK+nRmA6W6+ezhHZEQSijDZPVK45RzgAYav6yR5f7Y
         55iDZb6vO7q1ZQbQI4zVQEevQ8G6k8YjN7sTsQForgBJMh7chDIf29ZJCVLBnCPZGsDY
         qYJy6sgOPrE7mGwIlOLN2ZgiSdO9y8G+eAarXTTqXCGZRQZTcjDCF8U4hHGcN1QaZeRt
         2gM0NblKvIvF/iEnTK/MX0NOvPz1G+fGOFbLQOom/sa1XgtgOJFwdtEY9o4Wqc11HtWr
         BP0c7JzqlbxiSQp6v0cDizpHGzckkLGowu2v96OqsvGF1sCGhY+Us5HuljQhw7CNuH6V
         iD5w==
X-Forwarded-Encrypted: i=1; AL+hErHQ57hw4UNm3+s+tNJGPgy034Nj66ob3n8uwqYGfCNod/tkaX64q6Ew4ahbLsC1ai+tyR9/ggEdwgXW@vger.kernel.org
X-Gm-Message-State: APuU4Z9lZFgcWHZCZchBnQaT7J7es3ADcjxPgYpWFkLcDfJj9HlKttn0
	fQYHYm4mrsn0XXAPUkmFYc5LA8sNytZDz8bEBqS3vqHnzxPZMDIo7yad
X-Gm-Gg: AZFdTZcUFj4K5srWJo+CF3WA6jYPJkELNtqD6YKHIwzXSe78RZ1XXmYIiPCvnAru4ce
	WqbLILyrre7c3Dgo2lo+Nh4fDwFMr1bYUvLkxoXUtO58F28pW2CA4QqAB4qu3bx584sQzxkIW3f
	W9Js33ljOeCLWImR7GQ/mqQyvVdwOMP+EwNYlqwiWvc/84PzHkd/FLLyVVhUy98ntedJ4QPUyAE
	5FleZ0/lDhCW0ogJuqLJ56jMBkfYBpOL6IkAIHjtBOR4XLZ7tXtvSi1eKhu0+dNZinhlkCBaidN
	JdkiZwdj7Pbg3uepyZOYxHtsa1iyenanhHpS2f2OI+mKQxUwHLqY4lZayLyHt5efaXztGoZ/zM/
	oq7BlKMgRpYPYbElZM6T3065sSGVG526/jb4fm8SKK7bA4f9jv6ML9VO/HrrpfcBscCQuXoBcRs
	5IhPelBmfjHXkI8tjnWXzv0AKlKdC4VXhs7SQ7X/RNlnXTEMHGFobhBAG5DB4N/jsQgqgIovirz
	KMYdVyNb8H1oYmb1pkWyrVi6jRcgqPq5gZDAQZZbw1S2jPpFuLATkq4b84x1NUUGb/oHBfRIbf3
	kS0jzOQxt8uESpXmWH2sIDTcUnnGzP+T9SxeQ8EbGB/uzoAwwUfpOF1eGHe+lCWYDOJXCsDu1cC
	3Am+Duxhx/VgBnNScHaoxnUNgA+rrLbot3N9cf7dyEyVRRc4MwwS0x9xPGLa+596OVwuG8TenKv
	0=
X-Received: by 2002:a17:906:d14f:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c513aaefd6bmr2117250866b.49.1796039205077;
        Mon, 30 Nov 2026 03:46:45 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:92f4:b3d7:efee:dbff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35093838f8f.12.2026.11.30.03.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:46:44 -0800 (PST)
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
Subject: [PATCH v2 6/6] arm64: dts: renesas: r9a09g087: Drop GBETH filter properties
Date: Mon, 30 Nov 2026 11:46:35 +0000
Message-ID: <20261130114635.2828952-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
discoverable from the MAC hardware feature registers of the GMAC IPs on
RZ/N2H. The stmmac driver does not parse these properties for
"snps,dwmac-5.20", and derives the number of perfect filter entries and
hash table bins from the hardware feature registers instead.

Drop the redundant properties. No functional change.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - No changes
v1: https://lore.kernel.org/all/20261125121448.180847-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
index 68c8daed557b..0e8ad031e14d 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
@@ -568,8 +568,6 @@ gmac0: ethernet@80100000 {
 			resets = <&cpg 400>, <&cpg 401>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -724,8 +722,6 @@ gmac1: ethernet@92000000 {
 			resets = <&cpg 416>, <&cpg 417>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
@@ -880,8 +876,6 @@ gmac2: ethernet@92010000 {
 			resets = <&cpg 418>, <&cpg 419>;
 			reset-names = "stmmaceth", "ahb";
 			power-domains = <&cpg>;
-			snps,multicast-filter-bins = <256>;
-			snps,perfect-filter-entries = <32>;
 			rx-fifo-depth = <8192>;
 			tx-fifo-depth = <8192>;
 			snps,fixed-burst;
-- 
2.56.1

