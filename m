Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374862;
	b=XITPsRYTRYKGgUaWzgLwOeJwIMSymc82qAauPpyh7tWdnX2vkQVOea26Dc+bSHs17ELu
	 kAjKx9bypbHpbQspIQNxN3WSaFtegnF+CroF/P48LFqeNeu5cJvjGbo50tN1YocdfUZw0
	 msGsQWf8Jeme5YJh9nzgQ02kBG4fiNWwfg0CDAI9p1slwcPuCORI9jMVlxpnDVixu7z/p
	 dTzN4BBPjVFAosmL86hZjDdO5Xnj2KcwHjPdrmxyykWYvYe62N6/so/7mGmt7Dd3lj6Lz
	 K3UJaHiILlnKZG486hKI6/ecF9xxVguerDWHxwqaEA9hEi8DTyjEC/2Vp43JTaTw+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IuHownUEaeOBaMuRHRQx7aqrih4Guar+0rpJz91PiWQ=;
	b=QaSzYmVrPJKWVTnmxJvb5eYk5L/krMkYX4xhO+Ru+ab6JnsjcRION4e/tInQehk3vbZn
	 Oy/rkjc3GqD017Uxtw9aqwg1+6NS6trSgyXDFuW5NSp1G3+HY1Jo+yI7YGa2Rm9dnEaxB
	 0avkxZWTceEAhaAC1OP6/c3yF/2xNRErnO5QoPJZUVUeTwVg3LdGNMeYBAAW4gEfTHunp
	 Acylg1JRG0ycHZ9TnFrWG2oDnAgMLdUrAcUWjqAS2oXHDh7auV/2Hg+LNZSp+ae2srqjO
	 LDo8OesVgoA+f2WcWl1dAiIR0a0aTH3SA22R8QTzKqHCRvOt4V/zA5BJzfz3m9DKVFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsZpqo+6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332FB606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsZpqo+6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso858930f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374859; x=1797979659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IuHownUEaeOBaMuRHRQx7aqrih4Guar+0rpJz91PiWQ=;
        b=IsZpqo+618fD/Cou6gBWkaBobf2NeVmSVPZKsYiYz4vy5CWPMVgUJOFO0NksrgTM99
         B+k3slMsmMQdDgaUA/xEqt9/3qGRaT7phYzav8o2h27uv8+oEB5tll/EdHiPew2dQXse
         +g2Sh4EaXp1+ScbVlK6yg8qgEL9ETvlig89UWSmkQ3wsX6n/Fw71H3d5d/JMEgoJzPJd
         KQBGaVmtyVRGZq7mptJ0uKporXRPzOwn5nv7omHVX93QgHE6G9jnFQSrWKas9SFgbVTq
         EAa+GlpCFXtOxnoKIpsbbxv/MF7p/JmuFz1XLjXCcKcWYq3aO28SIM0q+IM7tu/naSDS
         Fouw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374859; x=1797979659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IuHownUEaeOBaMuRHRQx7aqrih4Guar+0rpJz91PiWQ=;
        b=Ztsjj5Yc5dnHySvFpTRLdP9d33Hiu1SbkQEKupY/l/dnLt6QJWDL00TNm8rmYCxUEo
         aNo4Fpk2SEXDFeJpOgR+jbhSn1MseKPtxVah5dGjTxatjYXwPQkMmYOk604MvEK3gr3s
         yu3aaLEGPTlRokM0emckruc6yxm0mTsZL/YV2eBmv9TVWaezH5Jd0DI6mqZWk9TSYqkb
         Up+CAVR/SUKbLD5O9uShPi0lDzlXkCwrJGdmc1xnYBUdwe8t6w3KtArnoFsMFqJa7Nbx
         vegJlVWJhHdNamiMpVT/wNmkxiNkmx9wYMPga68tEIyidsdnnItIVxG1qfvSiPj7cSbO
         XjqQ==
X-Forwarded-Encrypted: i=1; AL+hErEkR77me68cDrYaqLYCFOMW+E456ON3HE2qr7duDR54Eoo/RSoORz+SyHxGJqE5hyAHqG9Y9zGDhv+B@vger.kernel.org
X-Gm-Message-State: AB4q+uHgP3B6ZDvA9l1CFxrsia7vm9490Y05qEJwiA/r7PdpFH46MzEK
	WoiWcMJQAccHRiPwpnjZ6Y6SCA7yKMQC4tFeFBQR1erq+wTuLR5ISgl7
X-Gm-Gg: AZFdTZeKrfKF0JcB0yYlYap49Axo2mx/bbDvzkW2Xzxj66D1oYd2sXFmKc96bchrbS9
	JWhjXYzV4IqeAaFehWtmvYP1jfzLU/pHwPBB83sPqL+aGOKihDyboCO6W8Fjv0CQadk8JvAfmWg
	spKoq0ivYaqjS9Yg9KoRTCFlkPXLBDk1zQFbU5bhb/2ECfgSkX2CNIu3Y+hI3lXgj3KoaETvZ1v
	Bnb0eDwUtcg6lbdjJ3Df/L4p5rELyWMvmwcxwNVm4z50n+Jev7RIfZts7kuTid4lYSA8ZQxA7kQ
	/MT7rclOE7b9VdMFy+zLPcy/UwpGifEReKoHnQNouPwT8kTXUrM4t9W2gapIhLeeIHpyR53etm4
	+YwbrZqW596VU/SjHS/X7SsWWMcSYEov2a5NB1GIHO8OsAw5mpfJnjgW8C0XUB4iPB7K0+W0uje
	eqfnET7rvuyPsouo1cx7l9NyML7OxiGtjOqEn3B/E2s4y7cbzkHE/ZFjtKtjJ/BAri+DvhHU+RU
	/dPPkUXk000FV6/DjSLFGIaSE/Y2UQfEYf8Q4AIGGN+QtDCRenCd3Q1/QNY/nh3Xw+aLwydakF/
	1I7h4q9GUFEcX4r71aiIpBFzeUw=
X-Received: by 2002:a05:6000:1884:b0:4e5:f447:426d with SMTP id ffacd0b85a97d-4ea7c9483bbmr675409f8f.8.1797374859391;
        Tue, 15 Dec 2026 14:47:39 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c756sm1379683f8f.25.2026.12.15.14.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:38 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:35 +0100
Message-ID: <20261215224738.191955-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family), based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], it is applied in the watchdog tree.
I tested with it. The WAN port works with my netdev series, its node
comes later.

Changes since v4:
- bindings: own entry for BCM6755 based boards again, the two enums
  allowed wrong combinations (Krzysztof). William also prefers an own
  entry over a compatible list with two SoCs. Board compatible stays
  "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca". Dropped William's
  R-b on this patch because it changed.
- add R-b tags from William and Linus to the dtsi patch

Changes since v3:
- bindings: add RT-AX56U to the BCM47622 entry, no own BCM6755 entry
  (William). Dropped Conor's Ack on this patch because of this.
- dtsi: the watchdog is its own node at 0x480 like on the other BCMBCA
  SoCs, not a child of a TWD node (Linus, William). So the brcm,twd
  binding patch is dropped, the series has 3 patches now.
- dts: reserve the PMC firmware memory, CFE loads and starts it there
- dts: add author line

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v4: https://lore.kernel.org/all/20261212125311.1494299-1-wafgo01@gmail.com/
v3: https://lore.kernel.org/all/20261209080629.24676-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (3):
  dt-bindings: arm: bcmbca: Add BCM6755 and ASUS RT-AX56U
  ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   7 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  13 ++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 4 files changed, 171 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1

