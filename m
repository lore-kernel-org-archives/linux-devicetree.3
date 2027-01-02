Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900440;
	b=ObhTMn+lnfjwY29DYj/NiRiECgilSDBWBdPDUNMRYKGpkrVusbGTJJNgHAbImhRwKobZ
	 YaB0gwfuHgXwg7z8ZHmO/T9jYmNVb+srhaqHqp6LQ4GFl8RErkqE+3s87jUeGu5AAuK/A
	 tjWXcGK8KBqqWohnsO3qPs2MEmM6eP8XUsuZ1BH5we1DbaoqHNMz2luqRSS8mqdoiFyqk
	 A6HmOYIxuLLgsq9jpUpz/Wbymot2tXyO4wNoxrscvrl55cz6MbKj3Q3lZVpYwAKTPfbEN
	 0/W7cjWN9P21SFcVvlfqjIAs21KwShrz9YiGyA8CrCJyQzx6YhsaqoKKTltgpn1JBlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tEmMRzMCfLefCpj/VxqYGs4gjk7nV7JraKiktlCZKI4=;
	b=y/vRGCO7V4j/N4X3y6PV2uaOUbiAgLFD/MqCL6cQsmncYk8c4WdM40HXjmZ4ErVwWimu
	 iY/4PG/iaQ75Z34Hq4xdUQOD+ysih0bJk/lupiY07CSamBuxH5Irobm4ha0MzQTWWTNsr
	 DPLtYT9E/UUhfb78PW5kw6hwgux2bDnLV8wOgT1ZsoVkI9QA/5HZq9Z5qLHT8X1Cn3Usr
	 XVEt7fVaXgoSljlh3xJ0y74txSHC6QiRp/XksV1bu9DhvQ9ScwIwppukEQpbCa4F931ER
	 21lhY4d/z7urTpbKAVZDXFLaUtCjp/SgRiLe9bKCSE6xBcf63wMEXwElz372l/7QSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTYYifoW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59619606A685
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59619606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTYYifoW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so67072055e9.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900438; x=1799505238; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tEmMRzMCfLefCpj/VxqYGs4gjk7nV7JraKiktlCZKI4=;
        b=gTYYifoWe1q3MfrrYtWcq3463kqEMw3dDCQ05F8ILaX4Hab3ZlsMRWLt6Kkhq2VGh5
         6KGPMhUQfs9D0BcZiWYt3MsveWxat9ZSA2ehVYpda4n0Vk4tC+pDqnutofCZaaH7otim
         5+3GFd4hGY+PwKIHKcQw8uw5+L8JZpctIde+n43JDHu86AH8/WP+YFmTlILpqp6d3iWh
         ltKd0yO6xuiUwCISyRUkjrzK0GUZYaPCQDGSXMxhlXp5yxEHv4GQgS4nxkzlVmFFyLSm
         VN9UQBp72yGWv5Of92lGXfswNKrQTdgZWiGcUXdq5sNNMxaZQQjKELqpNKC1pDMBFk4H
         mUsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900438; x=1799505238;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tEmMRzMCfLefCpj/VxqYGs4gjk7nV7JraKiktlCZKI4=;
        b=EGE88wIQqqwtST42t3v6lUBOWhpmjxCf96lou56y43d54HEVUPhcjN1VKl20eWyEuX
         L0MXEzjbr85T9WrdcNZhTYQyBsEsajP2rUEO8ths9xA9z3Ll6CJdQhkczEUHPEGh1nKa
         so3TMwDyMkOWLF+sV7IqPCa71C7NuJA95XDvR/oDXj44531atEK7zAIxcYlNOoRMINlk
         rle3zKpiQkntv3FjGrIj0ArdZ5tUe+3TPc0b8AD9RN99VxZSqo1EhhF121961vpy4wt6
         BbaMLRCXZ+zUKZX5oDYqBC07IHhoVoPh+tij1vynHRrAyCM3GjfG5CwkBc1U6bqFUifA
         +cjQ==
X-Gm-Message-State: AB4q+uGeKZe8glrOkKz4ZALNvqp9IEqTgLr1kc4+VxEzXOurEpJaynH1
	dlmfpaVkoNiCGdRHC4rCPsVeaTu+9oJzxyZFy/sUvRLnENZzsTluoNLy
X-Gm-Gg: AZFdTZfEJipeSVtX5icVw2iXMrINVjwzSjWdQ3+HvaN/yLgnv2I9bMM+Ap/l8ddmiji
	tCbO5QzoQTxOUxzuC9aXeOxW98Mlja7YaDrNJq91nloiLF8WrEnjPlLnOUd7DNeHLhuk+vFXVUB
	vQREPwazRtHjUuX2h73aiACwSYzggvMNyg95BHUOmNS/MPFM2ZAqQ//zUwIU2r25CNrtyiMx5IC
	BMrGQGVv56jmo7ooKO8PHo2TeBnAJ2rK5o3cbOqS/XaoiyD8dkqOeo85/xk2p5EbDmNCa2tiPrV
	xfDIM/5sIzGokNLOyxbEWuILg/xHnEedBHTucvQ3PFf5f70xPdgnH5CybM3pSm9OrEVTQBsPaTW
	YvckY4Y9lRVtQuwM6pgsb/Cx2YFR9v4EgULBnTNLZureQnE2nv2xPFZJqXHVZ6J314isioXpmLT
	tDBiOixI6BxIQt7Bt2crynSsAh8gf8J1RdIZpV0ej5H5KwOo7lPWWRsLUQV0rQYYpsR54E5nluQ
	gRkgltt4UMZm/3CsOOrMAJ9fP7FDfqcr+LQya5CJ2U5hpkRdwzXu6SMV5fMZx3xcpIoQmlbigJm
	dG4LaYYzEdlwmcrhwCaC9aHXVcuwW/2133JaVX63YQn5qM0KhQ==
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr480134755e9.15.1798900438221;
        Sat, 02 Jan 2027 06:33:58 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:33:57 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Subject: [PATCH v6 0/3] Add Magicsee C400 Plus support: vendor prefix,
 board binding and DTS
Date: Sat, 02 Jan 2027 15:33:44 +0100
Message-Id: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7ZhSoEZX3sOwKO0IY4CSDhAN4
 e4C7l2+5P33FxCKTAK3ZIFIMwuHfgNzSsA1tq8J2W8MWmmT6kxhZ2t2QoQuVwqHdhIsrpVPbap
 JewXbcIj05PcRfZQ/lql6kRv30m40LGOIn+N1Lnbv78FcoEJDJr9o77OM6F53ltuzCx2U67p+A
 ZwfkGDGAAAA
X-Change-ID: 20261230-magicsee-c400-plus-59bd1a12e2d0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=2116;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=dFv55BYZcKLowAVRWVZN3I69pyxOG37NCEz8VccaPEw=;
 b=VvdzVA3tvIPktG8hT90DqIxMRzaZmDVnmAzYJvLPezIO2Rp6iBKCQw2F3XbGnq48L1fnMMLMb
 3Kp8WY+C+AaCmqsSHc1SQuDPjt5KB9drHFQkKqL8fIFovdlvhyNSxyI
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=

This series adds support for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box. It includes:
- a new vendor prefix entry for Magicsee
- the board compatible in amlogic.yaml
- the device tree source for the board

The DTS has been tested on a physical device: Wi-Fi, Bluetooth,
Ethernet, GPU (Panfrost) and SD card detection all work.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
Changes in v6:
- Use full name in From and Signed-off-by tags.
- Add missing version changelog to the cover letter.

Changes in v5:
- Resend with the full list of maintainers in To/Cc (no code changes).

Changes in v4:
- Fix alphabetical sorting in vendor-prefixes.yaml, amlogic.yaml and Makefile.
- Clean up DTS formatting and comments based on review feedback.

Changes in v3:
- Split vendor prefix, board compatible and DTS into three separate patches.

Changes in v2:
- Add dt-bindings documentation for Magicsee vendor prefix and board compatible.

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Jose Manuel Delgado (3):
      dt-bindings: vendor-prefixes: add Magicsee
      dt-bindings: arm: amlogic: add Magicsee C400 Plus
      arm64: dts: amlogic: add Magicsee C400 Plus

 Documentation/devicetree/bindings/arm/amlogic.yaml |  1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 ++
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 4 files changed, 44 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261230-magicsee-c400-plus-59bd1a12e2d0

Best regards,
--  
Jose Manuel Delgado <jomadeto@gmail.com>

