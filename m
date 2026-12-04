Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394533;
	b=LU51AIkPiTpr4aYkJgt6T5XmNgTCb6+jLqG1lzSl3sdhyFyXunPXOhOn3PwxkgI2L+xm
	 3LXzCFHQniKtdv0TP90JsggafyaYMKdRpkfljsoDJtd4UFj8KSlzsIA5vKVWubWMUplte
	 XLCNt8WWDyW/ZeUiMp3wdfdVp+ILhKhvRm0oc2zlxVyAs93N27QXd6QJWQ6mKpwyh20Gs
	 8IykEutkifURwYk+0+e9MYd+B6ENX8oXzEpXKUY4J2YD0+go5KLyogYNlaUu+ZSa2t2cN
	 Ml6x15Uv9ZmsRhYo/jb1rW28kfOsmQSqKJGbWahIZ8R6JNxrQ/biVDJVzYSzB6Y+Z6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394533;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=kzXVAyWbPKOQ0Nvu6ytm9UohTm6nO9mSl5COSJVLAXs=;
	b=XG7jMD1yBVEDCQ7xz3tEFv/kgJFDee777nAvHBGT06CoyzW+Jpeo+sWgY8DL5d/bM5hA
	 LhktX6HTU/XUZeHRuLJ7sThhSTWCUs36ODXoyLBxE0VxAgyiyC5qaQ/tAZsxlNkqUg/jr
	 u0BeLcszcgXrUyOO0vQlBLWvUMaJUMabOJP0OYsOp3qWDn2ASvtc5l5jxs4hQitImMil3
	 DL4gVVGUPj0x8k8z150fD/9ZSQctHy8SvSUfJpPHHLXOzu77HYyP2wYV4bYF7tOFjz56O
	 SGhWs5aqnRLIFu6q6Z+rO8ZCNFu4dp+XlHZVtjYu+K9LL1FsAookVrmTPH55dhnT55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdlJaZhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5909606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdlJaZhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD131F00936;
	Fri,  4 Dec 2026 14:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394533;
	bh=kzXVAyWbPKOQ0Nvu6ytm9UohTm6nO9mSl5COSJVLAXs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jdlJaZhg1RSnirqI0rfOUPkqgknN78Nvi0MCoEgqVXCnkmeUXp5MF0Frw/1B+QVqG
	 VUZ3L2krC9ferK/nazuBulLEiRrA8ioPl+jDCwZgShOaOqzgwA1/p7Mvo1ILzZv5kP
	 R4pw/tBbhu1ls4cLnA8dwV2eNfime2fiR0+XUBeqDx/3lReGnCerJ5l8QTYOUzDuaX
	 n6ENy4oEbPZvdoKV5NjcP0uzgm6l4DvgyhigPGlkEXVirnl6iRU+L38HPtdl+AGl0E
	 V+VbHGZqwT0kn+gZMdw4F80KHDwpN/3gokYjEH5XDV/2Zu5ZFUCvRbty5vtgIXBIsB
	 AWhAEoCaNpzCA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:46 +0100
Subject: [PATCH v2 02/20] ARM: dts: ux500: Put CPU cooling properties in a
 map node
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-2-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The thermal-zones schema requires cooling-maps to contain map nodes.
Place the CPU cooling association inside map0 so the thermal core can
parse the association. Found with CHECK_DTBS=1.

Fixes: b786a05f6ce4 ("ARM: dts: ux500: Update thermal zone")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 967444e4a618..2682e250b23c 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -98,9 +98,11 @@ cpu-crit {
 			};
 
 			cooling-maps {
-				trip = <&cpu_alert>;
-				cooling-device = <&CPU0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				contribution = <100>;
+				map0 {
+					trip = <&cpu_alert>;
+					cooling-device = <&CPU0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+					contribution = <100>;
+				};
 			};
 		};
 	};

-- 
2.56.1

