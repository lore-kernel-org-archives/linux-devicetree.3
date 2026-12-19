Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695680;
	b=PNSCS5WbA7qGekNi9RjNevyt3CRosse348i6UipU+JrDr//rJgSfP7os4fvjF65L6zNi
	 l36j+HLytZsw9Ru6fysFoznyy7Qnmnn3Jfl2OgwEIl62+owFAb3cl7Ie5eKagFCg/eGcQ
	 7rm7oB1PcGrseYkhq4tGUWwiroTyt1KEwGfiQVXT7I7Ldlk88GeTdgtQuxO3mEHc1NV52
	 wpjIzwN5aAni/yoFSxRqej5q4R5BIFUa6mi58oM6YAyFa2wWU8QCE6U9Cm1fYbyahFO3s
	 jxSIZvOvofAXd/p2Y/JEn/1jY4ZneYZY98D7g8M31rWIZK5PZ7m4uu4h7KhzAwwYnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
	b=EYRDSKMYcnaTBkdWUIvAiTrxI/4OM8L6dqk864c9MS+7DDEp0vGXzBNTpP9PqxryLhWk
	 u5jfCKxZO6+EbQe910+HWdGmEq2S2ZaldZAklBCdrg3RBmrqEvfoRnhIg3PYvp0jloy41
	 7fO+4nu9A33w3DDDylOQH3NttAWHA9csRd1xiMJ+kFF4C+1c9PMwEZcmxe7zSC+89kYIv
	 zCTOel37pGkZ50lbI5r1V13wNATrA9z7z7dLkHpcTdxjeD1smwq+AScDTWbdlw6EnVdtt
	 TMObINqS2kVxgRCd9MrSf2izARllrdsUG2lLDxZpy/uFzp5pvyuDJ5WsUIOk8nBuYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2UytAO5;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDAE606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDAE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2UytAO5
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1512428a12.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695679; x=1798300479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=L2UytAO5bGVUOGAhryXYcQMMbz0zLHOzCPvCdNw7cFFdSUNrkt4DqjjDaQ4nHfrQEQ
         e+pyTMGVSPA75fvjopTUmc83KZRJjeuWq7TiSgkZXpz/7s1I8CyOfV/ibllpeGP4hOGJ
         /4IyOkOy+QU83ycg6s4NkiSZoJBQ/R8gQOZtW3boswhEdQBJRgkcF6kzMMHXRaT0bfqq
         635DzxJJlUZioL4Ryp1GHq3JBbMgnGulIgxTXdpzObc7XWbHscFACNbrTwJht8IG4LHY
         +ELIvfmjZGsbuxhN1/iWXTwaUhS7eaJVB2y0ilHOr7TVP/q2x4ZojBbyJTB7lYrjxJoJ
         T51w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695679; x=1798300479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=nQv+U8ZjbirrMGuLmaWDjt6Tjeb++KjT/tnegpw5EQp0ayNuW96dahnfYUgDE1sINN
         MIUbpeKH0yoXjmzMFuQq94KJfdQoKPFKtE+urrIBGIlm8CWNgNec1RuHS24dySBo5yF/
         2p67HxCOS+UnMec9PgOPHeedD9gsn3FKwrLZLYI8nlqMRG3anf55tdZAki9coL3mm0Yk
         IA3HGr6EHe1yDwyknpkxMN/etwx6SU7NlpGGVMsxL2QUHgV2z4SC4OWdgCHViXzxvzbh
         9odcLSXU3VfpDOU+JGiQLS5Cl9j4QQpvMiC8rgK41P35OPdoy8us3R/puWPuCQomtIDb
         LwMA==
X-Forwarded-Encrypted: i=1; AL+hErH3yJj23b9jd10F99ReO+oN//7gvMJvzgRW+dx1WG4pkV5u3pe4WZ9yG0oQW189c4MBhUjhuMzIJxbC@vger.kernel.org
X-Gm-Message-State: AB4q+uHK1eIZV53J90tCYJLe5NL3hCzt2fn5cInccsiJ8R3P/a938x6D
	uEeJNRdwYx3nkQkr8a1qm+hXD+vo8H4BtMoepEhCfe5CggyPR9Jwbr/Z
X-Gm-Gg: AZFdTZc/2DZ85cWIHAIyQc8eqXpYI0twUdQ+ev9eebWzMAOg7kffLtgqqyv5sfXvUpM
	iD4S8ChfXDLBTpzOV4a/Hd8JV04djZPGdr5cvAptifH+wVdetS0If1gTl7OwOA8ZzqXmco08MVl
	ZyHy6g9hiE6lPpSTZdduivOs78u0pnfGgmV7xSrV3flbUJBpC/CmqTVa7n8PwSc169UTqL78/KY
	UMaPcLbBcoDb4qPdIGp/Sm9rMpcYI4hBmLMDt4Oh8ccnzIl6kTPWdGQlyJfxdUKZoj3bexqqrAS
	El7kcP8/8bp+4ecTFpfl2kP1CRbFERUaFMzxI72cJ3KJDfc0ImnwOZM6Wm9uL7X4BmgTNYtipio
	C6o4Qp8FacIcKlkdmfM7Oeyy50Wsh3fadthhXYNTNwjD9rt8M1m8cecdqeFYxoLcRROZYTmcdKa
	9dt3vCUEcq/mZnhsR69nxOxB5U8TxOh1FtvS+JPOxcIjh6ETeQqzTPQ0uv1b1HJ9nvyt12nnFzR
	r+1b40jQ9WhZNPwvk7PoV92YntE/68nXK4LRCDNS594zSKx/ORLaB2GQkX8IwJVUnOwBVQ77Xni
	JpAWh0bWu2GyXS4/4cM9KOi6FhZgBp62XW8q698wjVO3JHlkmEXHIKTWROgRWML+6hkxQiMLd1o
	5n2dG
X-Received: by 2002:a17:90b:2643:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3b9b6a89014mr1562537a91.63.1797695679011;
        Sat, 19 Dec 2026 07:54:39 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:38 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/7] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Sat, 19 Dec 2026 23:54:00 +0800
Message-ID: <20261219155405.37268-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..658da1fdc4ff 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.54.0 (Apple Git-157)

